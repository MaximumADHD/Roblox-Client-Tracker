--!strict
local HttpService = game:GetService("HttpService")

local FFlagRoCaptchaTrace = require(script.Parent.FFlagRoCaptchaTrace)

export type Chunk = {
	kind: string,
	index: number,
	format: string,
	version: number,
	payload: string,
}

export type TraceResult = {
	ok: boolean,
	reason: string?,
}

export type Dependencies<TPlayer = Player> = {
	ServerStorage: Instance,
	traceUrl: string,
	-- Returns the HTTP status code, or nil when no response arrived.
	postTrace: (url: string, bodyJson: string) -> number?,
	getJobId: () -> string,
	getPlaceId: () -> number,
	bindToClose: (callback: () -> ()) -> (),
	generateGuid: (() -> string)?,
	delay: ((duration: number, callback: () -> ()) -> thread?)?,
	cancel: ((thread: thread) -> ())?,
	wait: ((duration: number?) -> number)?,
	warn: ((message: string) -> ())?,
	isPlayer: ((value: unknown) -> boolean)?,
	getUserId: ((player: TPlayer) -> number)?,
}

export type TraceController<TPlayer = Player> = {
	startSession: (player: TPlayer, challengeId: string) -> (),
	endSession: (player: TPlayer) -> (),
}

type TraceEntry = {
	challengeId: string,
	userId: number,
	recordingId: string,
	uploadCount: number,
	attemptCount: number,
	holds: number,
	ending: boolean,
}

local BINDABLE_NAME = "RoCaptchaTrace"
local MAX_CHUNK_INDEX = 40
-- One successful upload per valid index, so the summary still fits after the last chunk.
local MAX_UPLOADS_PER_RECORDING = MAX_CHUNK_INDEX + 1
-- Bounds requests from an experience that retries failures without backing off.
local MAX_ATTEMPTS_PER_RECORDING = 2 * MAX_UPLOADS_PER_RECORDING
local MAX_PAYLOAD_BYTES = 16 * 1024

-- Mid-session, a call's worst case is two timeouts plus the retry delay and jitter (about 22.5 s).
-- The server can start shutting down as soon as the player leaves, so calls after that make one
-- attempt, letting the final chunk and summary both finish within the engine's 30 s BindToClose limit.
local GRACE_PERIOD_SECONDS = 30
local REQUEST_TIMEOUT_SECONDS = 10
local MAX_ATTEMPTS_PER_CALL = 2
local RETRY_DELAY_SECONDS = 2
local RETRY_JITTER_SECONDS = 0.5

local ALLOWED_KINDS: { [string]: boolean } = {
	chunk = true,
	summary = true,
}

local function defaultIsPlayer(value: unknown): boolean
	return typeof(value) == "Instance" and value:IsA("Player")
end

local function defaultGetUserId(player: Player): number
	return player.UserId
end

local function defaultGenerateGuid(): string
	return HttpService:GenerateGUID(false)
end

local function defaultWarn(message: string)
	warn(message)
end

local function isSuccess(statusCode: number?): boolean
	return statusCode ~= nil and statusCode >= 200 and statusCode < 300
end

-- No response (including our timeout), throttling, and server errors may succeed on retry.
local function isRetryable(statusCode: number?): boolean
	return statusCode == nil or statusCode == 429 or statusCode >= 500
end

local function describeFailure(statusCode: number?, timedOut: boolean): string
	if timedOut then
		return "timeout"
	elseif statusCode then
		return string.format("HTTP %d", statusCode)
	end
	return "no response"
end

local function isInteger(value: unknown): boolean
	return type(value) == "number" and value > -math.huge and value < math.huge and value % 1 == 0
end

local function validateChunk(rawChunk: unknown): (Chunk?, string?)
	if type(rawChunk) ~= "table" then
		return nil, "bad_chunk"
	end

	-- Read untyped BindableFunction input as a plain key-value table before validating fields.
	local fields = rawChunk :: { [string]: unknown }

	local kind = fields.kind
	if type(kind) ~= "string" or not ALLOWED_KINDS[kind] then
		return nil, "bad_chunk"
	end

	local index = fields.index
	if type(index) ~= "number" or not isInteger(index) or index < 0 or index > MAX_CHUNK_INDEX then
		return nil, "bad_chunk"
	end

	local format = fields.format
	if type(format) ~= "string" or format == "" then
		return nil, "bad_chunk"
	end

	local version = fields.version
	if type(version) ~= "number" or not isInteger(version) then
		return nil, "bad_chunk"
	end

	local payload = fields.payload
	if type(payload) ~= "string" or payload == "" then
		return nil, "bad_chunk"
	end
	if #payload > MAX_PAYLOAD_BYTES then
		return nil, "too_large"
	end
	-- The payload travels as a JSON string, which cannot carry invalid UTF-8.
	if utf8.len(payload) == nil then
		return nil, "bad_chunk"
	end

	return {
		kind = kind,
		index = index,
		format = format,
		version = version,
		payload = payload,
	}, nil
end

local RoCaptchaTrace = {}

function RoCaptchaTrace.mount<TPlayer>(deps: Dependencies<TPlayer>): TraceController<TPlayer>?
	if not FFlagRoCaptchaTrace then
		return nil
	end

	local generateGuid: () -> string = deps.generateGuid or defaultGenerateGuid
	local delayFn: (number, () -> ()) -> thread? = deps.delay or task.delay
	local cancelFn: (thread) -> () = deps.cancel or task.cancel
	local waitFn: (number?) -> number = deps.wait or task.wait
	local warnFn: (string) -> () = deps.warn or defaultWarn
	local isPlayer: (unknown) -> boolean = deps.isPlayer or defaultIsPlayer
	-- Default reads Player.UserId when TPlayer is Player; callers using another player type pass getUserId.
	local getUserId: (TPlayer) -> number = deps.getUserId or (defaultGetUserId :: unknown) :: (TPlayer) -> number

	local entries: { [TPlayer]: TraceEntry } = {}
	-- Retry sequences plus engine requests that haven't returned; BindToClose waits for zero.
	local activeHolds = 0

	local function hold(entry: TraceEntry)
		entry.holds += 1
		activeHolds += 1
	end

	local function release(entry: TraceEntry)
		entry.holds -= 1
		activeHolds -= 1
	end

	local function sleep(seconds: number)
		local thread = coroutine.running()
		delayFn(seconds, function()
			task.spawn(thread)
		end)
		coroutine.yield()
	end

	-- Returns the status code (nil when no response arrived) and whether our timeout fired first.
	local function postOnce(entry: TraceEntry, bodyJson: string): (number?, boolean)
		local finished = false
		local statusCode: number? = nil
		local timedOut = false
		local invokeThread = coroutine.running()

		local function finish(code: number?, didTimeOut: boolean)
			if finished then
				return
			end
			finished = true
			statusCode = code
			timedOut = didTimeOut
			if coroutine.status(invokeThread) == "suspended" then
				task.spawn(invokeThread)
			end
		end

		-- A timed-out request keeps its hold until the engine call actually returns.
		hold(entry)
		task.spawn(function()
			local ok, code = pcall(deps.postTrace, deps.traceUrl, bodyJson)
			release(entry)
			finish(if ok then code else nil, false)
		end)

		if not finished then
			local timeoutThread = delayFn(REQUEST_TIMEOUT_SECONDS, function()
				finish(nil, true)
			end)
			coroutine.yield()
			if timeoutThread and coroutine.status(timeoutThread) == "suspended" then
				cancelFn(timeoutThread)
			end
		end

		return statusCode, timedOut
	end

	local function startSession(player: TPlayer, challengeId: string)
		if entries[player] ~= nil then
			return
		end
		entries[player] = {
			challengeId = challengeId,
			userId = getUserId(player),
			recordingId = generateGuid(),
			uploadCount = 0,
			attemptCount = 0,
			holds = 0,
			ending = false,
		}
	end

	local function endSession(player: TPlayer)
		local entry = entries[player]
		if not entry or entry.ending then
			return
		end
		entry.ending = true
		delayFn(GRACE_PERIOD_SECONDS, function()
			if entries[player] == entry then
				entries[player] = nil
			end
		end)
	end

	local function onInvoke(rawPlayer: unknown, rawChunk: unknown): TraceResult
		if not isPlayer(rawPlayer) then
			return { ok = false, reason = "no_session" }
		end
		-- Narrowed by isPlayer above.
		local player = rawPlayer :: TPlayer

		local entry = entries[player]
		if not entry then
			return { ok = false, reason = "no_session" }
		end

		local chunk, chunkErr = validateChunk(rawChunk)
		if not chunk then
			return { ok = false, reason = chunkErr }
		end

		if entry.holds > 0 then
			return { ok = false, reason = "busy" }
		end
		if entry.uploadCount >= MAX_UPLOADS_PER_RECORDING or entry.attemptCount >= MAX_ATTEMPTS_PER_RECORDING then
			return { ok = false, reason = "rate_limited" }
		end

		local payloadBytes = #chunk.payload
		local bodyJson = HttpService:JSONEncode({
			challengeId = entry.challengeId,
			userId = entry.userId,
			recordingId = entry.recordingId,
			jobId = deps.getJobId(),
			placeId = deps.getPlaceId(),
			kind = chunk.kind,
			index = chunk.index,
			format = chunk.format,
			version = chunk.version,
			payload = chunk.payload,
		})

		hold(entry)
		local attempts = 0
		local statusCode: number? = nil
		local timedOut = false
		local reason = "http_error"
		while true do
			attempts += 1
			entry.attemptCount += 1
			statusCode, timedOut = postOnce(entry, bodyJson)
			local maxAttempts = if entry.ending then 1 else MAX_ATTEMPTS_PER_CALL
			if isSuccess(statusCode) or not isRetryable(statusCode) or attempts >= maxAttempts then
				break
			end
			if entry.attemptCount >= MAX_ATTEMPTS_PER_RECORDING then
				reason = "rate_limited"
				break
			end
			sleep(RETRY_DELAY_SECONDS + math.random() * RETRY_JITTER_SECONDS)
			if entry.ending then
				break
			end
		end
		release(entry)

		if isSuccess(statusCode) then
			entry.uploadCount += 1
			return { ok = true }
		end

		local message = string.format(
			"[RoCaptcha] trace failed: reason=%s last=%s attempts=%d bytes=%d",
			reason,
			describeFailure(statusCode, timedOut),
			attempts,
			payloadBytes
		)
		warnFn(message)
		return { ok = false, reason = reason }
	end

	deps.bindToClose(function()
		while activeHolds > 0 do
			waitFn()
		end
	end)

	local bindable = Instance.new("BindableFunction")
	bindable.Name = BINDABLE_NAME
	bindable.OnInvoke = onInvoke
	-- Parent last so ServerScripts never observe it without a handler.
	bindable.Parent = deps.ServerStorage

	return {
		startSession = startSession,
		endSession = endSession,
	}
end

return RoCaptchaTrace
