--!strict
local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local FFlagRoCaptchaTrace = require(script.Parent.FFlagRoCaptchaTrace)
local RoCaptchaTrace = require(script.Parent.RoCaptchaTrace)

local TRACE_URL = "https://apis.roblox.com/rocaptcha-service/v1/challenge/trace"

local function makeChunk(overrides: { [string]: any }?): { [string]: any }
	local chunk: { [string]: any } = {
		kind = "chunk",
		index = 0,
		format = "pointcloudtext",
		version = 1,
		payload = "encoded-recording-bytes",
	}
	if overrides then
		for key, value in overrides do
			chunk[key] = value
		end
	end
	return chunk
end

local function waitUntil(predicate: () -> boolean)
	for _ = 1, 10 do
		if predicate() then
			return
		end
		task.wait()
	end
end

describe("RoCaptchaTrace", function()
	local serverStorage: Folder
	local now: number
	local timers: { { dueAt: number, callback: () -> () } }
	local bindToCloseCallbacks: { () -> () }
	local warnings: { string }
	local postTraceMock: any

	local function advanceTime(seconds: number)
		now += seconds
		for index = #timers, 1, -1 do
			local timer = timers[index]
			if timer.dueAt <= now then
				table.remove(timers, index)
				timer.callback()
			end
		end
	end

	local function makeFakePlayer(userId: number): IntValue
		-- A real Instance keeps its identity across BindableFunction:Invoke.
		local fakePlayer = Instance.new("IntValue")
		fakePlayer.Value = userId
		fakePlayer.Parent = serverStorage
		return fakePlayer
	end

	-- Holds the first request from userId open until release is called.
	local function holdFirstRequest(userId: number): (() -> boolean, () -> ())
		local held: thread? = nil
		postTraceMock.mockImplementation(function(_url: string, bodyJson: string)
			if held == nil and HttpService:JSONDecode(bodyJson).userId == userId then
				held = coroutine.running()
				coroutine.yield()
			end
			return 200
		end)
		local function isHeld()
			return held ~= nil
		end
		local function release()
			task.spawn(held :: thread)
		end
		return isHeld, release
	end

	local function makeDeps(): RoCaptchaTrace.Dependencies<IntValue>
		return {
			ServerStorage = serverStorage,
			traceUrl = TRACE_URL,
			postTrace = function(url: string, bodyJson: string): number?
				return postTraceMock(url, bodyJson)
			end,
			getJobId = function()
				return "job-id-123"
			end,
			getPlaceId = function()
				return 987654
			end,
			bindToClose = function(callback: () -> ())
				table.insert(bindToCloseCallbacks, callback)
			end,
			delay = function(duration: number, callback: () -> ()): thread?
				table.insert(timers, { dueAt = now + duration, callback = callback })
				return nil
			end,
			warn = function(message: string)
				table.insert(warnings, message)
			end,
			isPlayer = function(value: unknown): boolean
				return typeof(value) == "Instance" and value:IsA("IntValue")
			end,
			getUserId = function(player: IntValue): number
				return player.Value
			end,
		}
	end

	beforeEach(function()
		serverStorage = Instance.new("Folder")
		now = 0
		timers = {}
		bindToCloseCallbacks = {}
		warnings = {}
		postTraceMock = jest.fn()
		postTraceMock.mockReturnValue(200)
	end)

	afterEach(function()
		serverStorage:Destroy()
	end)

	if not FFlagRoCaptchaTrace then
		it("does not create the bindable when the flag is off", function()
			expect(RoCaptchaTrace.mount(makeDeps())).toBeNil()
			expect(serverStorage:FindFirstChild("RoCaptchaTrace")).toBeNil()
		end)
	end

	if FFlagRoCaptchaTrace then
		local function mount(): (RoCaptchaTrace.TraceController<IntValue>, BindableFunction)
			local controller = RoCaptchaTrace.mount(makeDeps())
			assert(controller ~= nil, "expected a controller with FFlagRoCaptchaTrace on")
			return controller, serverStorage:FindFirstChild("RoCaptchaTrace") :: BindableFunction
		end

		local function mountWithSession(): (RoCaptchaTrace.TraceController<IntValue>, BindableFunction, IntValue)
			local controller, bindable = mount()
			local player = makeFakePlayer(1001)
			controller.startSession(player, "challenge-1")
			return controller, bindable, player
		end

		it("returns no_session for a player without a session", function()
			local _, bindable = mount()

			expect(bindable:Invoke(makeFakePlayer(1001), makeChunk())).toEqual({ ok = false, reason = "no_session" })
			expect(postTraceMock).never.toHaveBeenCalled()
		end)

		it("returns bad_chunk for malformed chunks", function()
			local _, bindable, player = mountWithSession()
			local badChunks: { any } = {
				"not-a-table",
				makeChunk({ kind = "frame" }),
				makeChunk({ index = 41 }),
				makeChunk({ index = 1.5 }),
				makeChunk({ format = "" }),
				makeChunk({ version = "1" }),
				makeChunk({ payload = "" }),
				makeChunk({ payload = "\xff\xfe" }),
			}

			for _, chunk in badChunks do
				expect(bindable:Invoke(player, chunk)).toEqual({ ok = false, reason = "bad_chunk" })
			end
			expect(postTraceMock).never.toHaveBeenCalled()
		end)

		it("returns too_large for payloads over 16384 bytes", function()
			local _, bindable, player = mountWithSession()
			local oversized = makeChunk({ payload = string.rep("x", 16385) })

			expect(bindable:Invoke(player, oversized)).toEqual({ ok = false, reason = "too_large" })
			expect(bindable:Invoke(player, makeChunk({ payload = string.rep("x", 16384) }))).toEqual({ ok = true })
		end)

		it("posts the chunk with session and server details", function()
			local _, bindable, player = mountWithSession()

			expect(bindable:Invoke(player, makeChunk())).toEqual({ ok = true })
			expect(bindable:Invoke(player, makeChunk({ kind = "summary", index = 1 }))).toEqual({ ok = true })

			local calls = postTraceMock.mock.calls
			local body = HttpService:JSONDecode(calls[1][2])
			expect(calls[1][1]).toBe(TRACE_URL)
			expect(#body.recordingId).toBe(36)
			expect(body).toEqual({
				challengeId = "challenge-1",
				userId = 1001,
				recordingId = body.recordingId,
				jobId = "job-id-123",
				placeId = 987654,
				kind = "chunk",
				index = 0,
				format = "pointcloudtext",
				version = 1,
				payload = "encoded-recording-bytes",
			})
			expect(HttpService:JSONDecode(calls[2][2]).recordingId).toBe(body.recordingId)
		end)

		it("returns busy while the player's previous call is in flight", function()
			local isHeld, release = holdFirstRequest(1001)
			local controller, bindable, player = mountWithSession()
			local otherPlayer = makeFakePlayer(2002)
			controller.startSession(otherPlayer, "challenge-2")

			local firstResult: any = nil
			task.spawn(function()
				firstResult = bindable:Invoke(player, makeChunk())
			end)
			waitUntil(isHeld)

			local nextChunk = makeChunk({ index = 1 })
			expect(bindable:Invoke(player, nextChunk)).toEqual({ ok = false, reason = "busy" })
			expect(bindable:Invoke(otherPlayer, makeChunk())).toEqual({ ok = true })

			release()
			waitUntil(function()
				return firstResult ~= nil
			end)
			expect(firstResult).toEqual({ ok = true })
			expect(bindable:Invoke(player, nextChunk)).toEqual({ ok = true })
		end)

		it("returns rate_limited after 41 successful uploads, not counting failed attempts", function()
			postTraceMock.mockReturnValueOnce(400)
			local _, bindable, player = mountWithSession()

			expect(bindable:Invoke(player, makeChunk())).toEqual({ ok = false, reason = "http_error" })
			for index = 0, 39 do
				expect(bindable:Invoke(player, makeChunk({ index = index }))).toEqual({ ok = true })
			end
			expect(bindable:Invoke(player, makeChunk({ kind = "summary", index = 40 }))).toEqual({ ok = true })

			local extra = makeChunk({ kind = "summary", index = 40 })
			expect(bindable:Invoke(player, extra)).toEqual({ ok = false, reason = "rate_limited" })
			expect(postTraceMock).toHaveBeenCalledTimes(42)
		end)

		it("caps attempts at 82 per recording, including retries", function()
			postTraceMock.mockReturnValue(400)
			local _, bindable, player = mountWithSession()

			for _ = 1, 81 do
				expect(bindable:Invoke(player, makeChunk())).toEqual({ ok = false, reason = "http_error" })
			end
			-- The 82nd attempt is retryable, but no attempts remain for the retry.
			postTraceMock.mockReturnValue(503)
			expect(bindable:Invoke(player, makeChunk())).toEqual({ ok = false, reason = "rate_limited" })
			expect(bindable:Invoke(player, makeChunk())).toEqual({ ok = false, reason = "rate_limited" })
			expect(postTraceMock).toHaveBeenCalledTimes(82)
		end)

		it("returns http_error without retrying a 4xx and warns without the payload", function()
			postTraceMock.mockReturnValue(400)
			local _, bindable, player = mountWithSession()

			local result = bindable:Invoke(player, makeChunk({ payload = "SECRET_PAYLOAD" }))

			expect(result).toEqual({ ok = false, reason = "http_error" })
			expect(postTraceMock).toHaveBeenCalledTimes(1)
			expect(warnings).toEqual({
				"[RoCaptcha] trace failed: reason=http_error last=HTTP 400 attempts=1 bytes=14",
			})
		end)

		it("retries a 429 once after about 2 seconds and stays busy while waiting", function()
			postTraceMock.mockReturnValueOnce(429)
			local _, bindable, player = mountWithSession()

			local result: any = nil
			task.spawn(function()
				result = bindable:Invoke(player, makeChunk())
			end)
			waitUntil(function()
				return #postTraceMock.mock.calls == 1
			end)
			expect(bindable:Invoke(player, makeChunk({ index = 1 }))).toEqual({ ok = false, reason = "busy" })

			advanceTime(1)
			expect(postTraceMock).toHaveBeenCalledTimes(1)
			advanceTime(2)
			waitUntil(function()
				return result ~= nil
			end)
			expect(result).toEqual({ ok = true })
			expect(postTraceMock).toHaveBeenCalledTimes(2)
			expect(warnings).toEqual({})
		end)

		it("gives up after the retry fails and warns once without the payload", function()
			postTraceMock.mockReturnValueOnce(503)
			postTraceMock.mockImplementationOnce(function()
				error("connection reset")
			end)
			local _, bindable, player = mountWithSession()

			local result: any = nil
			task.spawn(function()
				result = bindable:Invoke(player, makeChunk({ payload = "SECRET_PAYLOAD" }))
			end)
			waitUntil(function()
				return #postTraceMock.mock.calls == 1
			end)
			advanceTime(3)
			waitUntil(function()
				return result ~= nil
			end)

			expect(result).toEqual({ ok = false, reason = "http_error" })
			expect(postTraceMock).toHaveBeenCalledTimes(2)
			expect(warnings).toEqual({
				"[RoCaptcha] trace failed: reason=http_error last=no response attempts=2 bytes=14",
			})
		end)

		it("retries after the 10-second timeout and stays busy until the timed-out request returns", function()
			local isHeld, release = holdFirstRequest(1001)
			local _, bindable, player = mountWithSession()

			local result: any = nil
			task.spawn(function()
				result = bindable:Invoke(player, makeChunk())
			end)
			waitUntil(isHeld)
			advanceTime(9)
			expect(result).toBeNil()

			advanceTime(1)
			expect(postTraceMock).toHaveBeenCalledTimes(1)
			advanceTime(3)
			waitUntil(function()
				return result ~= nil
			end)
			expect(result).toEqual({ ok = true })
			expect(postTraceMock).toHaveBeenCalledTimes(2)

			local nextChunk = makeChunk({ index = 1 })
			expect(bindable:Invoke(player, nextChunk)).toEqual({ ok = false, reason = "busy" })
			release()
			expect(bindable:Invoke(player, nextChunk)).toEqual({ ok = true })
		end)

		it("stops retrying once the player leaves, including a retry that is already waiting", function()
			postTraceMock.mockReturnValue(503)
			local controller, bindable, player = mountWithSession()

			local result: any = nil
			task.spawn(function()
				result = bindable:Invoke(player, makeChunk())
			end)
			waitUntil(function()
				return #postTraceMock.mock.calls == 1
			end)
			controller.endSession(player)
			advanceTime(3)
			waitUntil(function()
				return result ~= nil
			end)
			expect(result).toEqual({ ok = false, reason = "http_error" })
			expect(postTraceMock).toHaveBeenCalledTimes(1)

			expect(bindable:Invoke(player, makeChunk({ index = 1 }))).toEqual({ ok = false, reason = "http_error" })
			expect(postTraceMock).toHaveBeenCalledTimes(2)
			expect(warnings).toEqual({
				"[RoCaptcha] trace failed: reason=http_error last=HTTP 503 attempts=1 bytes=23",
				"[RoCaptcha] trace failed: reason=http_error last=HTTP 503 attempts=1 bytes=23",
			})
		end)

		it("accepts calls for 30 seconds after the player leaves, then returns no_session", function()
			local controller, bindable, player = mountWithSession()

			controller.endSession(player)
			advanceTime(29)
			expect(bindable:Invoke(player, makeChunk({ index = 1 }))).toEqual({ ok = true })

			advanceTime(1)
			expect(bindable:Invoke(player, makeChunk({ index = 2 }))).toEqual({ ok = false, reason = "no_session" })
		end)

		it("waits for in-flight calls during BindToClose and still accepts new ones", function()
			local isHeld, release = holdFirstRequest(1001)
			local controller, bindable, player = mountWithSession()
			local otherPlayer = makeFakePlayer(2002)
			controller.startSession(otherPlayer, "challenge-2")
			task.spawn(function()
				bindable:Invoke(player, makeChunk())
			end)
			waitUntil(isHeld)

			local closed = false
			task.spawn(function()
				bindToCloseCallbacks[1]()
				closed = true
			end)
			expect(bindable:Invoke(otherPlayer, makeChunk())).toEqual({ ok = true })
			expect(closed).toBe(false)

			release()
			waitUntil(function()
				return closed
			end)
			expect(closed).toBe(true)
		end)
	end
end)
