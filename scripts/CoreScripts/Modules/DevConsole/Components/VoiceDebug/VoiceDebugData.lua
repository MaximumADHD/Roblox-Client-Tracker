local CorePackages = game:GetService("CorePackages")

local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local Signal = require(script.Parent.Parent.Parent.Signal)
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugSource = require(script.Parent.VoiceDebugSource)

local voiceChatService = game:GetService("VoiceChatService")

local MAX_DATASET_COUNT = tonumber(settings():GetFVariable("NewDevConsoleMaxGraphCount")) or 60

export type StatsData = {
	rttMs: number?,
	incomingStreams: number?,
	outgoingStreams: number?,
	incomingJitterMs: number?,
	outgoingJitterMs: number?,
	incomingPackets: number?,
	outgoingPackets: number?,
	incomingPacketsLost: number?,
	outgoingPacketsLost: number?,
	incomingPacketsDiscarded: number?,
	outgoingPacketsDiscarded: number?,
	jitterBufferDelayMs: number?,
	jitterBufferEmittedCount: number?,
	incomingFecPackets: number?,
	incomingFecPacketsDiscarded: number?,
	totalConcealmentEvents: number?,
	incomingBytes: number?,
	outgoingBytes: number?,
	lastPublisherAudioLevelDbov: number?,
	lastSubscriberAudioLevelDbov: number?,
	incomingBitrateKbps: number?,
	outgoingBitrateKbps: number?,
	outgoingCodec: string?,
	incomingLossPercent: number?,
	outgoingLossPercent: number?,
	[string]: any,
}

export type IceCandidateData = {
	candidate: string,
	sdpMid: string,
	sdpMLineIndex: number,
}

export type SeriesEntry = {
	max: number,
	min: number,
	dataSet: any,
}

export type SeriesMap = { [string]: SeriesEntry }

export type SubscriptionData = {
	audioSsrc: number?,
	feedReferenceId: number?,
	userId: number?,
	audioMid: string?,
	culled: boolean?,
	isMuted: boolean?,
	isMutedLocally: boolean?,
	incomingBytes: number?,
	incomingBitrateKbps: number?,
	codecName: string?,
}

export type SubscriptionsData = {
	subscriptions: { SubscriptionData }?,
}

export type RemoteOperationEntry = {
	name: string?,
	operationType: string?,
	timestampSeconds: number?,
	timestampText: string?,
}

export type RemoteOperationsData = {
	sent: { RemoteOperationEntry }?,
	received: { RemoteOperationEntry }?,
	operations: { RemoteOperationEntry }?,
	nativeNowSeconds: number?,
	sentCaptureEnabled: boolean?,
	receivedCaptureEnabled: boolean?,
	opQueueCaptureEnabled: boolean?,
}

export type ConnectivityData = {
	iceGatheringStatePublish: string?,
	iceGatheringStateSubscribe: string?,
	iceConnectionStatePublish: string?,
	iceConnectionStateSubscribe: string?,
	signalingStatePublish: string?,
	signalingStateSubscribe: string?,
	rebootCount: number?,
	icePublishCandidates: { IceCandidateData }?,
	iceSubscribeCandidates: { IceCandidateData }?,
	sdpPublishOffer: string?,
	sdpPublishRemoteAnswer: string?,
	sdpSubscribeRemoteOffer: string?,
	sdpSubscribeAnswer: string?,
	timeToConnectedMs: number?,
	selectedCandidatePairLocalTypePublish: string?,
	selectedCandidatePairRemoteTypePublish: string?,
	selectedCandidatePairLocalProtocolPublish: string?,
	selectedCandidatePairRemoteProtocolPublish: string?,
	selectedCandidatePairLocalTypeSubscribe: string?,
	selectedCandidatePairRemoteTypeSubscribe: string?,
	selectedCandidatePairLocalProtocolSubscribe: string?,
	selectedCandidatePairRemoteProtocolSubscribe: string?,
}

local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local CrossExperienceVoiceManager = CrossExperienceVoice.CrossExperienceVoiceManager.default

local SOURCE_IN_EXPERIENCE = VoiceDebugSource.InExperience
local SOURCE_PARTY = VoiceDebugSource.Party

local PARTY_ACTIVITY_POLL_INTERVAL_SECONDS = 1
local PARTY_STATS_POLL_INTERVAL_SECONDS = 30
-- Several default native stats intervals (30s); longer than that without a sample is a new session.
local IN_EXPERIENCE_SESSION_GAP_SECONDS = 180

local BITS_PER_BYTE = 8
local BITS_PER_KILOBIT = 1000
local MS_PER_SECOND = 1000

local getFFlagVoiceDebugConsoleV2 = require(script.Parent.GetFFlagVoiceDebugConsoleV2)

local function parseCodecFromSdp(sdp: string?): string?
	if not sdp or sdp == "" then
		return nil
	end
	local payload, codec, clockRate, channels = string.match(sdp, "a=rtpmap:(%d+) (%a+)/(%d+)/(%d+)")
	if not codec or not clockRate or not channels then
		return nil
	end
	return string.format("%s/%s/%s", codec, clockRate, channels)
end

local function computeBitrateKbps(currentBytes: number?, prevBytes: number?, dtSeconds: number?): number?
	if
		type(currentBytes) ~= "number"
		or type(prevBytes) ~= "number"
		or type(dtSeconds) ~= "number"
		or dtSeconds <= 0
	then
		return nil
	end
	if currentBytes < prevBytes then
		return nil
	end
	return (currentBytes - prevBytes) * BITS_PER_BYTE / dtSeconds / BITS_PER_KILOBIT
end

-- lastVoiceChatStats()'s incomingBytes/outgoingBytes are already a per-reporting-interval delta
-- (see getLastVoiceRtcStatsIntervalSummary()/IntervalDifferenceFrom natively, which diffs against
-- the previous cumulative snapshot before this ever reaches Lua) -- not a cumulative session
-- total like the per-subscription incomingBytes computeBitrateKbps diffs above. Re-diffing an
-- already-diffed value here compared two unrelated intervals and went nil (empty) whenever the
-- more recent interval happened to carry fewer bytes than the one before it -- a frequent,
-- expected case (e.g. a brief lull in speech), not a rare edge case. Bitrate is just
-- bytes-this-interval / seconds-this-interval; no previous-sample subtraction needed.
local function computeIntervalBitrateKbps(intervalBytes: number?, dtSeconds: number?): number?
	if type(intervalBytes) ~= "number" or type(dtSeconds) ~= "number" or dtSeconds <= 0 then
		return nil
	end
	return intervalBytes * BITS_PER_BYTE / dtSeconds / BITS_PER_KILOBIT
end

export type SubscriptionBytesEntry = {
	userId: number?,
	bytes: number?,
}

local function computeSubscriptionBitrates(
	subscriptions: { SubscriptionData },
	prevBySsrc: { [number]: SubscriptionBytesEntry },
	dt: number?
)
	local currentSsrcs: { [number]: boolean } = {}
	for _, subscription in subscriptions do
		local ssrc = subscription.audioSsrc
		if type(ssrc) == "number" and ssrc == ssrc and ssrc % 1 == 0 then
			currentSsrcs[ssrc] = true
			local prevEntry = prevBySsrc[ssrc]
			local isSameSubscriber = prevEntry ~= nil and prevEntry.userId == subscription.userId
			subscription.incomingBitrateKbps =
				computeBitrateKbps(subscription.incomingBytes, isSameSubscriber and prevEntry.bytes or nil, dt)
			prevBySsrc[ssrc] = { userId = subscription.userId, bytes = subscription.incomingBytes }
		end
	end
	for ssrc in prevBySsrc do
		if not currentSsrcs[ssrc] then
			prevBySsrc[ssrc] = nil
		end
	end
end

-- lastVoiceChatStats()'s native incomingStreams counts negotiated WebRTC receivers, which persist
-- for the life of a subscription regardless of audibility culling (culling is a data-channel
-- on/off signal, not an SDP renegotiation) -- so it doesn't reflect who's actually sending audio
-- right now. It's also only refreshed once per VoiceRtcStatsCollectionIntervalMs (30s default),
-- while subscriptions are read live -- so right after a subscription count changes, this can lag
-- the Subscriptions panel by up to that interval. Deriving the count from the same live
-- per-subscription bitrate deltas computeSubscriptionBitrates() already computes gives a number
-- that's both live and reflects actual current audio flow.
local function countActiveIncomingStreams(subscriptions: { SubscriptionData }): number
	local count = 0
	for _, subscription in subscriptions do
		if type(subscription.incomingBitrateKbps) == "number" and subscription.incomingBitrateKbps > 0 then
			count += 1
		end
	end
	return count
end

local function computeLossPercent(packets: number?, packetsLost: number?): number?
	if type(packets) ~= "number" or type(packetsLost) ~= "number" then
		return nil
	end
	local total = packets + packetsLost
	if total <= 0 then
		return nil
	end
	return packetsLost / total * 100
end

local function computeOutgoingLossPercent(packetsSent: number?, packetsLost: number?): number?
	if type(packetsSent) ~= "number" or type(packetsLost) ~= "number" or packetsSent <= 0 then
		return nil
	end
	return math.min(packetsLost / packetsSent * 100, 100)
end

local function computeIntervalJitterBufferDelayMs(intervalDelaySeconds: number?, intervalEmittedCount: number?): number?
	if type(intervalDelaySeconds) ~= "number" or type(intervalEmittedCount) ~= "number" or intervalEmittedCount <= 0 then
		return nil
	end
	return intervalDelaySeconds * MS_PER_SECOND / intervalEmittedCount
end

local function nativeSecondsToWallClockSeconds(timestampSeconds: number, nativeNowSeconds: number, wallClockNow: number): number
	return wallClockNow + (timestampSeconds - nativeNowSeconds)
end

local function formatWallClockTime(epochSeconds: number): string
	return os.date("%H:%M:%S", epochSeconds) :: string
end

local function decorateOperationEntries(entries: { RemoteOperationEntry }, nativeNowSeconds: number, wallClockNow: number): { RemoteOperationEntry }
	local decorated = table.create(#entries)
	for i, entry in entries do
		local timestampText = if entry.timestampSeconds
			then formatWallClockTime(nativeSecondsToWallClockSeconds(entry.timestampSeconds, nativeNowSeconds, wallClockNow))
			else nil
		decorated[i] = {
			name = entry.name,
			operationType = entry.operationType,
			timestampSeconds = entry.timestampSeconds,
			timestampText = timestampText,
		}
	end
	return decorated
end

local function decorateRemoteOperationsPayload(rawRemoteOperations: any): any
	local wallClockNow = os.time()
	local nativeNowSeconds = rawRemoteOperations.nativeNowSeconds or 0
	return {
		sent = decorateOperationEntries(rawRemoteOperations.sent or {}, nativeNowSeconds, wallClockNow),
		received = decorateOperationEntries(rawRemoteOperations.received or {}, nativeNowSeconds, wallClockNow),
		operations = decorateOperationEntries(rawRemoteOperations.operations or {}, nativeNowSeconds, wallClockNow),
		nativeNowSeconds = rawRemoteOperations.nativeNowSeconds,
		sentCaptureEnabled = rawRemoteOperations.sentCaptureEnabled == true,
		receivedCaptureEnabled = rawRemoteOperations.receivedCaptureEnabled == true,
		opQueueCaptureEnabled = rawRemoteOperations.opQueueCaptureEnabled == true,
	}
end

local VoiceDebugData = {}
VoiceDebugData.__index = VoiceDebugData
VoiceDebugData.PARTY_STATS_POLL_INTERVAL_SECONDS = PARTY_STATS_POLL_INTERVAL_SECONDS

function VoiceDebugData.new()
	local self = {}
	setmetatable(self, VoiceDebugData)

	-- Signal.lua has no exported class type, so its inferred return type (an exact
	-- `{_listeners: {}}` record) doesn't structurally match the `{Fire: ...}` shape :Fire()/
	-- :Connect() calls need -- ascribed `any` here rather than typing Signal.lua itself, which
	-- many other DevConsole panels also consume untyped without hitting this (VoiceDebugData is
	-- the only one that stores a Signal instance alongside other fields in one exact self-type
	-- with methods that chain through self, which is what actually surfaces the mismatch).
	self._statsUpdated = Signal.new() :: any
	self._statsData = {} :: StatsData
	self._series = {} :: SeriesMap
	self._connectivityData = {} :: ConnectivityData
	self._subscriptionsData = {} :: SubscriptionsData
	self._remoteOperationsData = {} :: RemoteOperationsData
	self._prevSubscriptionBytesBySsrc = {} :: { [number]: SubscriptionBytesEntry }
	self._isRunning = false

	-- Set only once :start() actually connects (native VoiceChatStatsCollected); declared here
	-- (rather than left for :start() to introduce) so :stop()'s `= nil` has a stable optional
	-- type from construction instead of being inferred non-optional from :start()'s first write.
	self._statsListenerConnection = nil :: any

	-- Voice source toggle state -- both pipelines' own stores,
	-- independent of which one is currently selected. See :getCurrentData()/:getSeries()/
	-- :getConnectivity()/:setSource() below.
	self._source = SOURCE_IN_EXPERIENCE
	self._partyStatsData = {} :: StatsData
	self._partySeries = {} :: SeriesMap
	self._partyConnectivityData = {} :: ConnectivityData
	self._partySubscriptionsData = {} :: SubscriptionsData
	self._partyRemoteOperationsData = {} :: RemoteOperationsData
	self._isPartyActive = false
	self._partyPollTask = nil :: thread?
	self._partyPollGeneration = 0 :: number
	self._prevPartySubscriptionBytesBySsrc = {} :: { [number]: SubscriptionBytesEntry }

	self._prevBytesClock = nil :: number?

	return self
end

function VoiceDebugData:Signal()
	return self._statsUpdated
end

function VoiceDebugData:getCurrentData(): StatsData
	if self._source == SOURCE_PARTY then
		return self._partyStatsData
	end
	return self._statsData
end

function VoiceDebugData:getSeries(): SeriesMap
	if self._source == SOURCE_PARTY then
		return self._partySeries
	end
	return self._series
end

-- Returns a deep copy of the series map: entries reference the live CircularBuffer, which
-- keeps mutating in place on every stats update, so callers that need a point-in-time snapshot
-- (e.g. the Freeze control) must clone the buffers, not just the wrapper table.
function VoiceDebugData:getSeriesSnapshot(): SeriesMap
	local snapshot: SeriesMap = {}
	for key, entry in self:getSeries() do
		snapshot[key] = {
			max = entry.max,
			min = entry.min,
			dataSet = entry.dataSet:clone(),
		}
	end
	return snapshot
end

function VoiceDebugData:isRunning()
	return self._isRunning
end

function VoiceDebugData:getConnectivity(): ConnectivityData
	if self._source == SOURCE_PARTY then
		return self._partyConnectivityData
	end
	return self._connectivityData
end

function VoiceDebugData:getSource(): string
	return self._source
end

function VoiceDebugData:isPartyVoiceActive(): boolean
	return self._isPartyActive
end

function VoiceDebugData:setSource(source: string)
	if self._source == source then
		return
	end
	self._source = source
	self._statsUpdated:Fire(self:getCurrentData())
end

function VoiceDebugData:getSubscriptions(): { SubscriptionData }
	if self._source == SOURCE_PARTY then
		return self._partySubscriptionsData.subscriptions or {}
	end
	return self._subscriptionsData.subscriptions or {}
end

function VoiceDebugData:getRemoteOperations(): RemoteOperationsData
	if self._source == SOURCE_PARTY then
		return self._partyRemoteOperationsData
	end
	return self._remoteOperationsData
end

function VoiceDebugData:_updateSeriesValueInto(seriesTable: { [string]: any }, key: string, value: number, time: number)
	if not seriesTable[key] then
		local newBuffer = CircularBuffer.new(MAX_DATASET_COUNT)
		newBuffer:push_back({
			value = value,
			time = time,
		})
		seriesTable[key] = {
			max = value,
			min = value,
			dataSet = newBuffer,
		}
		return
	end

	local dataEntry = seriesTable[key]
	local currMax = dataEntry.max
	local currMin = dataEntry.min

	local update = {
		value = value,
		time = time,
	}

	local overwrittenEntry = dataEntry.dataSet:push_back(update)

	if overwrittenEntry and (currMax == overwrittenEntry.value or currMin == overwrittenEntry.value) then
		-- The evicted entry held one (or, for a flat series, both) of the cached bounds -- rescan the
		-- remaining buffer for both bounds together from a single iterator pass. Recomputing them from
		-- two separate passes over one shared iterator is a bug: the first pass exhausts it, so the
		-- second silently sees no data and falls back to whatever the first pass just computed.
		local iter = dataEntry.dataSet:iterator()
		local dat = iter:next()
		local newMax = dat and dat.value
		local newMin = dat and dat.value
		while dat do
			newMax = dat.value < newMax and newMax or dat.value
			newMin = newMin < dat.value and newMin or dat.value
			dat = iter:next()
		end
		if currMax == overwrittenEntry.value then
			currMax = newMax
		end
		if currMin == overwrittenEntry.value then
			currMin = newMin
		end
	end

	dataEntry.max = currMax < value and value or currMax
	dataEntry.min = currMin < value and currMin or value
end

function VoiceDebugData:_updateSeriesValue(key: string, value: number, time: number)
	self:_updateSeriesValueInto(self._series, key, value, time)
end

function VoiceDebugData:start()
	if voiceChatService and not self._statsListenerConnection then
		self._statsListenerConnection = (voiceChatService :: any).VoiceChatStatsCollected:Connect(function()
			self._statsData = (voiceChatService :: any):lastVoiceChatStats()
			-- Already redacted natively (see lastVoiceChatConnectivity()'s implementation) before it
			-- ever reaches Lua -- no client-side redaction needed here.
			self._connectivityData = (voiceChatService :: any):lastVoiceChatConnectivity()
			self._subscriptionsData = (voiceChatService :: any):lastVoiceChatSubscriptions() or {}
			local rawRemoteOperations = (voiceChatService :: any):lastVoiceChatRemoteOperations() or {}

			local time = os.time()

			if getFFlagVoiceDebugConsoleV2() then
				if rawRemoteOperations.nativeNowSeconds then
					self._remoteOperationsData = decorateRemoteOperationsPayload(rawRemoteOperations)
				else
					self._remoteOperationsData = {} :: any
				end
				local clockNow = os.clock()
				local prevBytesClock: number? = self._prevBytesClock
				if prevBytesClock and (clockNow - prevBytesClock) > IN_EXPERIENCE_SESSION_GAP_SECONDS then
					-- Voice dropped or was rejoined in between: don't plot or diff across the gap.
					self._series = {} :: SeriesMap
					self._prevSubscriptionBytesBySsrc = {}
					prevBytesClock = nil
				end
				local dt = if prevBytesClock then clockNow - prevBytesClock else nil
				self._statsData.incomingBitrateKbps = computeIntervalBitrateKbps(self._statsData.incomingBytes, dt)
				self._statsData.outgoingBitrateKbps = computeIntervalBitrateKbps(self._statsData.outgoingBytes, dt)
				self._prevBytesClock = clockNow

				self._statsData.outgoingCodec = parseCodecFromSdp(self._connectivityData.sdpPublishOffer)

				self._statsData.incomingLossPercent =
					computeLossPercent(self._statsData.incomingPackets, self._statsData.incomingPacketsLost)
				self._statsData.outgoingLossPercent =
					computeOutgoingLossPercent(self._statsData.outgoingPackets, self._statsData.outgoingPacketsLost)

				self._statsData.jitterBufferDelayMs = computeIntervalJitterBufferDelayMs(
					self._statsData.jitterBufferDelayMs,
					self._statsData.jitterBufferEmittedCount
				)

				computeSubscriptionBitrates(self._subscriptionsData.subscriptions or {}, self._prevSubscriptionBytesBySsrc, dt)
				-- Without a previous sample every subscription bitrate is nil, which would count as zero
				-- active streams rather than unknown.
				if dt then
					self._statsData.incomingStreams = countActiveIncomingStreams(self._subscriptionsData.subscriptions or {})
				end
			end

			for key, value in self._statsData do
				local meta = VoiceDebugFieldMeta[key]
				if meta and meta.plottable and type(value) == "number" then
					self:_updateSeriesValue(key, value, time)
				end
			end

			if self._source == SOURCE_IN_EXPERIENCE then
				self._statsUpdated:Fire(self._statsData)
			end
		end)
		self._isRunning = true

		if getFFlagVoiceDebugConsoleV2() then
			self:_startPartyPipeline()
		end
	end
end

function VoiceDebugData:_correctPartyJitterBufferDelay()
	self._partyStatsData.jitterBufferDelayMs = computeIntervalJitterBufferDelayMs(
		self._partyStatsData.jitterBufferDelayMs,
		self._partyStatsData.jitterBufferEmittedCount
	)
end

function VoiceDebugData:_correctPartyAggregateStats(dt: number?)
	if not getFFlagVoiceDebugConsoleV2() then
		return
	end

	self._partyStatsData.incomingBitrateKbps = computeIntervalBitrateKbps(self._partyStatsData.incomingBytes, dt)
	self._partyStatsData.outgoingBitrateKbps = computeIntervalBitrateKbps(self._partyStatsData.outgoingBytes, dt)

	self._partyStatsData.outgoingCodec = parseCodecFromSdp(self._partyConnectivityData.sdpPublishOffer)

	self._partyStatsData.incomingLossPercent =
		computeLossPercent(self._partyStatsData.incomingPackets, self._partyStatsData.incomingPacketsLost)
	self._partyStatsData.outgoingLossPercent =
		computeOutgoingLossPercent(self._partyStatsData.outgoingPackets, self._partyStatsData.outgoingPacketsLost)
end

-- Called when the party poll observes an active->inactive transition. Without this, the party
-- store keeps the last-connected snapshot forever (nothing else clears or re-fires it), so
-- MainViewVoiceDebug -- which only re-renders off the Signal, not its own timer -- would show a
-- frozen "still connected" view after the real party call ends.
function VoiceDebugData:_clearPartyDataOnDisconnect()
	self._partyStatsData = {} :: StatsData
	self._partyConnectivityData = {} :: ConnectivityData
	self._partyRemoteOperationsData = {} :: RemoteOperationsData
	self._partySubscriptionsData = {} :: SubscriptionsData
	self._partySeries = {} :: SeriesMap
	self._prevPartySubscriptionBytesBySsrc = {} :: { [number]: SubscriptionBytesEntry }
	if self._source == SOURCE_PARTY then
		self._statsUpdated:Fire(self._partyStatsData)
	end
end

function VoiceDebugData:_startPartyPipeline()
	if self._partyPollTask then
		return
	end

	-- A generation token (rather than just checking self._isRunning) lets a coroutine that was
	-- suspended in an :await() when stop() ran distinguish "the run I belong to" from "whatever
	-- run happens to be active when I wake up" -- a subsequent stop()/start() pair flips
	-- _isRunning back to true before this coroutine gets a chance to observe it went false.
	self._partyPollGeneration = (self._partyPollGeneration :: number) + 1
	local generation = self._partyPollGeneration :: number

	self._partyPollTask = task.spawn(function()
		local lastStatsPollClock: number? = nil
		while self._isRunning and generation == self._partyPollGeneration do
			local ok, shouldStop = pcall(function(): boolean
				local pollSuccess, isActive = false, false
				if game:GetEngineFeature("CEVGetBackgroundState") then
					pollSuccess, isActive = CrossExperienceVoiceManager:getIsBackgroundDMActive():await()
				end
				if not self._isRunning or generation ~= self._partyPollGeneration then
					return true
				end
				local wasPartyActive = self._isPartyActive
				self._isPartyActive = pollSuccess and isActive == true

				if wasPartyActive and not self._isPartyActive then
					self:_clearPartyDataOnDisconnect()
					lastStatsPollClock = nil
				end

				local now = os.clock()
				local shouldFetchStats = self._isPartyActive
					and (not lastStatsPollClock or (now - lastStatsPollClock) >= PARTY_STATS_POLL_INTERVAL_SECONDS)

				if shouldFetchStats then
					local fetchSuccess, reply = CrossExperienceVoiceManager:getPartyVoiceDebugStats():await()
					if not self._isRunning or generation ~= self._partyPollGeneration then
						return true
					end
					if fetchSuccess and reply then
						local sampleClock = os.clock()
						local dt = lastStatsPollClock and (sampleClock - lastStatsPollClock) or nil
						lastStatsPollClock = sampleClock
						self._partyStatsData = reply.stats or {}
						self._partyConnectivityData = reply.connectivity or {}
						self._partySubscriptionsData = reply.subscriptions or {}
						local rawRemoteOperations = reply.remoteOperations or {}
						self._partyRemoteOperationsData = rawRemoteOperations.nativeNowSeconds
							and decorateRemoteOperationsPayload(rawRemoteOperations)
							or {}
						self:_correctPartyJitterBufferDelay()
						self:_correctPartyAggregateStats(dt)
						computeSubscriptionBitrates(
							self._partySubscriptionsData.subscriptions or {},
							self._prevPartySubscriptionBytesBySsrc,
							dt
						)
						if dt then
							self._partyStatsData.incomingStreams =
								countActiveIncomingStreams(self._partySubscriptionsData.subscriptions or {})
						end

						local time = os.time()
						for key, value in self._partyStatsData do
							local meta = VoiceDebugFieldMeta[key]
							if meta and meta.plottable and type(value) == "number" then
								self:_updateSeriesValueInto(self._partySeries, key, value, time)
							end
						end

						if self._source == SOURCE_PARTY then
							self._statsUpdated:Fire(self._partyStatsData)
						end
					end
				end

				return false
			end)

			if not ok then
				warn(string.format("VoiceDebugData: party poll tick failed, continuing next interval: %s", tostring(shouldStop)))
			elseif shouldStop then
				break
			end

			task.wait(PARTY_ACTIVITY_POLL_INTERVAL_SECONDS)
		end
	end)
end

-- The party poll calls across VMs every second, so it only runs while the Dev Console is visible.
function VoiceDebugData:pausePartyPoll()
	self._partyPollTask = nil
	self._partyPollGeneration = (self._partyPollGeneration :: number) + 1
	self._prevPartySubscriptionBytesBySsrc = {}
end

function VoiceDebugData:resumePartyPoll()
	if self._isRunning and getFFlagVoiceDebugConsoleV2() then
		self:_startPartyPipeline()
	end
end

function VoiceDebugData:stop()
	self._isRunning = false
	if self._statsListenerConnection then
		self._statsListenerConnection:Disconnect()
		self._statsListenerConnection = nil :: any
	end
	self._partyPollTask = nil
	self._partyPollGeneration = (self._partyPollGeneration :: number) + 1

	-- Clear so the first sample after a resume is treated as having no previous sample (nil
	-- deltas), rather than being averaged/diffed over the paused interval.
	self._prevBytesClock = nil
	self._prevSubscriptionBytesBySsrc = {}
	self._prevPartySubscriptionBytesBySsrc = {}
end

VoiceDebugData._parseCodecFromSdp = parseCodecFromSdp
VoiceDebugData._computeBitrateKbps = computeBitrateKbps
VoiceDebugData._computeIntervalBitrateKbps = computeIntervalBitrateKbps
VoiceDebugData._computeLossPercent = computeLossPercent
VoiceDebugData._computeOutgoingLossPercent = computeOutgoingLossPercent
VoiceDebugData._computeIntervalJitterBufferDelayMs = computeIntervalJitterBufferDelayMs
VoiceDebugData._computeSubscriptionBitrates = computeSubscriptionBitrates
VoiceDebugData._countActiveIncomingStreams = countActiveIncomingStreams
VoiceDebugData._nativeSecondsToWallClockSeconds = nativeSecondsToWallClockSeconds
VoiceDebugData._formatWallClockTime = formatWallClockTime
VoiceDebugData._decorateOperationEntries = decorateOperationEntries
VoiceDebugData._decorateRemoteOperationsPayload = decorateRemoteOperationsPayload

return VoiceDebugData
