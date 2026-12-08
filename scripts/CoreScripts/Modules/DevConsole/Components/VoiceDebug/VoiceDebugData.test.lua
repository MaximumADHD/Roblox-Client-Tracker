local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local VoiceDebugData = require(script.Parent.VoiceDebugData)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)

it("should create a series entry with min/max seeded from the first value", function()
	local data = VoiceDebugData.new()
	data:_updateSeriesValue("rttMs", 22, 1)

	local series = data:getSeries().rttMs
	expect(series).toBeDefined()
	expect(series.min).toBe(22)
	expect(series.max).toBe(22)
	expect(series.dataSet:back().value).toBe(22)
end)

it("should track running min/max across pushes without overwriting the buffer", function()
	local data = VoiceDebugData.new()
	data:_updateSeriesValue("rttMs", 22, 1)
	data:_updateSeriesValue("rttMs", 5, 2)
	data:_updateSeriesValue("rttMs", 40, 3)

	local series = data:getSeries().rttMs
	expect(series.min).toBe(5)
	expect(series.max).toBe(40)
	expect(series.dataSet:back().value).toBe(40)
	expect(series.dataSet:front().value).toBe(22)
end)

it("should recompute min/max after the buffer wraps and overwrites the bound value", function()
	local data = VoiceDebugData.new()
	data:_updateSeriesValue("rttMs", 5, 1)
	local maxCount = data:getSeries().rttMs.dataSet:getMaxSize()
	for i = 1, maxCount do
		data:_updateSeriesValue("rttMs", 10 + i, i + 1)
	end

	local series = data:getSeries().rttMs
	expect(series.min).never.toBe(5)
	expect(series.dataSet:front().value).never.toBe(5)
end)

it("should recompute both min and max when the evicted value equals both bounds (flat series)", function()
	local data = VoiceDebugData.new()
	data:_updateSeriesValue("rttMs", 5, 1)
	local maxCount = data:getSeries().rttMs.dataSet:getMaxSize()
	-- Fill the whole buffer with the same value so the evicted entry, on the next push, equals
	-- both the cached min and max simultaneously.
	for i = 2, maxCount do
		data:_updateSeriesValue("rttMs", 5, i)
	end
	data:_updateSeriesValue("rttMs", 10, maxCount + 1)

	local series = data:getSeries().rttMs
	expect(series.max).toBe(10)
	expect(series.min).toBe(5)
end)

it("should keep separate series per field", function()
	local data = VoiceDebugData.new()
	data:_updateSeriesValue("rttMs", 22, 1)
	data:_updateSeriesValue("incomingJitterMs", 3, 1)

	local series = data:getSeries()
	expect(series.rttMs.dataSet:back().value).toBe(22)
	expect(series.incomingJitterMs.dataSet:back().value).toBe(3)
end)

describe("_computeBitrateKbps", function()
	it("should return nil when there is no previous sample", function()
		expect(VoiceDebugData._computeBitrateKbps(1000, nil, nil)).toBe(nil)
	end)

	it("should return nil when elapsed time is zero or negative", function()
		expect(VoiceDebugData._computeBitrateKbps(1000, 500, 0)).toBe(nil)
		expect(VoiceDebugData._computeBitrateKbps(1000, 500, -1)).toBe(nil)
	end)

	it("should compute kbps from a byte delta over elapsed seconds", function()
		expect(VoiceDebugData._computeBitrateKbps(2000, 1000, 1)).toBe(8)
	end)

	it("should handle a zero delta as zero bitrate, not nil", function()
		expect(VoiceDebugData._computeBitrateKbps(1000, 1000, 1)).toBe(0)
	end)

	it("should return nil (not a negative rate) when the byte total drops between samples", function()
		expect(VoiceDebugData._computeBitrateKbps(500, 1000, 1)).toBe(nil)
	end)
end)

describe("_computeIntervalBitrateKbps", function()
	it("should return nil when there is no elapsed time yet", function()
		expect(VoiceDebugData._computeIntervalBitrateKbps(1000, nil)).toBe(nil)
	end)

	it("should return nil when elapsed time is zero or negative", function()
		expect(VoiceDebugData._computeIntervalBitrateKbps(1000, 0)).toBe(nil)
		expect(VoiceDebugData._computeIntervalBitrateKbps(1000, -1)).toBe(nil)
	end)

	it("should compute kbps directly from the interval byte count, with no previous-sample subtraction", function()
		expect(VoiceDebugData._computeIntervalBitrateKbps(1000, 1)).toBe(8)
	end)

	it(
		"regression: a smaller interval byte count than the previous interval must still yield a real rate, not nil",
		function()
			-- This is the exact case _computeBitrateKbps's re-diffing got wrong: lastVoiceChatStats()'s
			-- incomingBytes is already a per-interval delta, so a quieter interval following a busier
			-- one is normal and must not be treated like a byte-counter reset.
			expect(VoiceDebugData._computeIntervalBitrateKbps(500, 1)).toBe(4)
		end
	)
end)

describe("_parseCodecFromSdp", function()
	it("should return nil for a nil or empty SDP", function()
		expect(VoiceDebugData._parseCodecFromSdp(nil)).toBe(nil)
		expect(VoiceDebugData._parseCodecFromSdp("")).toBe(nil)
	end)

	it("should return nil when the SDP has no rtpmap line", function()
		expect(VoiceDebugData._parseCodecFromSdp("v=0\r\ns=-\r\n")).toBe(nil)
	end)

	it("should parse codec/clockRate/channels from a real rtpmap line", function()
		local sdp = "v=0\r\nm=audio 9 UDP/TLS/RTP/SAVPF 111\r\na=rtpmap:111 opus/48000/2\r\na=sendonly\r\n"
		expect(VoiceDebugData._parseCodecFromSdp(sdp)).toBe("opus/48000/2")
	end)
end)

describe("_computeLossPercent", function()
	it("should return nil when either input is missing", function()
		expect(VoiceDebugData._computeLossPercent(nil, 5)).toBe(nil)
		expect(VoiceDebugData._computeLossPercent(95, nil)).toBe(nil)
	end)

	it("should return nil when no packets have been attempted yet", function()
		expect(VoiceDebugData._computeLossPercent(0, 0)).toBe(nil)
	end)

	it("should compute percent lost out of packets received plus lost", function()
		expect(VoiceDebugData._computeLossPercent(95, 5)).toBe(5)
	end)

	it("should handle zero loss as zero percent, not nil", function()
		expect(VoiceDebugData._computeLossPercent(100, 0)).toBe(0)
	end)
end)

describe("_computeOutgoingLossPercent", function()
	it("should return nil when either input is missing or nothing was sent", function()
		expect(VoiceDebugData._computeOutgoingLossPercent(nil, 5)).toBe(nil)
		expect(VoiceDebugData._computeOutgoingLossPercent(95, nil)).toBe(nil)
		expect(VoiceDebugData._computeOutgoingLossPercent(0, 0)).toBe(nil)
	end)

	it("should compute percent lost out of packets sent, which already include the lost ones", function()
		expect(VoiceDebugData._computeOutgoingLossPercent(100, 10)).toBe(10)
	end)

	it("should not exceed 100 percent when the interval's lost count outpaces its sent count", function()
		expect(VoiceDebugData._computeOutgoingLossPercent(5, 8)).toBe(100)
	end)
end)

describe("_computeIntervalJitterBufferDelayMs", function()
	it("should return nil when either input is missing", function()
		expect(VoiceDebugData._computeIntervalJitterBufferDelayMs(nil, 100)).toBe(nil)
		expect(VoiceDebugData._computeIntervalJitterBufferDelayMs(1, nil)).toBe(nil)
	end)

	it("should return nil when no samples were emitted this interval", function()
		expect(VoiceDebugData._computeIntervalJitterBufferDelayMs(1, 0)).toBe(nil)
	end)

	it(
		"should compute average ms per emitted sample directly from the interval values, with no previous-sample subtraction",
		function()
			expect(VoiceDebugData._computeIntervalJitterBufferDelayMs(0.5, 100)).toBe(5)
		end
	)

	it(
		"regression: a smaller interval delay/count than the previous interval must still yield a real rate, not nil",
		function()
			expect(VoiceDebugData._computeIntervalJitterBufferDelayMs(0.1, 50)).toBe(2)
		end
	)
end)

describe("getSubscriptions", function()
	it("should return an empty array before any stats have arrived", function()
		local data = VoiceDebugData.new()
		expect(#data:getSubscriptions()).toBe(0)
	end)

	it("should unwrap the subscriptions array from the native wrapper dict", function()
		local data = VoiceDebugData.new()
		data._subscriptionsData = { subscriptions = { { userId = 1 } } }

		local subscriptions = data:getSubscriptions()
		expect(#subscriptions).toBe(1)
		expect(subscriptions[1].userId).toBe(1)
	end)
end)

describe("_computeSubscriptionBitrates", function()
	it("should leave incomingBitrateKbps nil on the first sample for a given ssrc", function()
		local prevBySsrc = {}
		local subscriptions =
			{ { audioSsrc = 111, userId = 1, incomingBytes = 1000, incomingBitrateKbps = nil :: number? } }

		VoiceDebugData._computeSubscriptionBitrates(subscriptions, prevBySsrc, 1)

		expect(subscriptions[1].incomingBitrateKbps).toBe(nil)
		expect(prevBySsrc[111].bytes).toBe(1000)
	end)

	it("should compute kbps from the byte delta on the next sample", function()
		local prevBySsrc = { [111] = { userId = 1, bytes = 1000 } }
		local subscriptions =
			{ { audioSsrc = 111, userId = 1, incomingBytes = 2000, incomingBitrateKbps = nil :: number? } }

		VoiceDebugData._computeSubscriptionBitrates(subscriptions, prevBySsrc, 1)

		expect(subscriptions[1].incomingBitrateKbps).toBe(8)
	end)

	it("should track separate running totals per ssrc, not share one total", function()
		local prevBySsrc = { [111] = { userId = 1, bytes = 1000 }, [222] = { userId = 2, bytes = 5000 } }
		local subscriptions = {
			{ audioSsrc = 111, userId = 1, incomingBytes = 2000, incomingBitrateKbps = nil :: number? },
			{ audioSsrc = 222, userId = 2, incomingBytes = 5500, incomingBitrateKbps = nil :: number? },
		}

		VoiceDebugData._computeSubscriptionBitrates(subscriptions, prevBySsrc, 1)

		expect(subscriptions[1].incomingBitrateKbps).toBe(8)
		expect(subscriptions[2].incomingBitrateKbps).toBe(4)
	end)

	it("should skip entries with no numeric audioSsrc rather than erroring", function()
		local prevBySsrc = {}
		local subscriptions = { { incomingBytes = 1000, incomingBitrateKbps = nil :: number? } }

		VoiceDebugData._computeSubscriptionBitrates(subscriptions, prevBySsrc, 1)

		expect(subscriptions[1].incomingBitrateKbps).toBe(nil)
	end)

	it("should prune an ssrc that is no longer present in the current subscriptions", function()
		local prevBySsrc = { [111] = { userId = 1, bytes = 1000 }, [222] = { userId = 2, bytes = 5000 } }
		local subscriptions = { { audioSsrc = 111, userId = 1, incomingBytes = 2000 } }

		VoiceDebugData._computeSubscriptionBitrates(subscriptions, prevBySsrc, 1)

		expect(prevBySsrc[111].bytes).toBe(2000)
		expect(prevBySsrc[222]).toBe(nil)
	end)

	it("should not fabricate a bitrate from stale bytes if a new subscription reuses a pruned ssrc", function()
		local prevBySsrc = { [111] = { userId = 1, bytes = 1000 } }

		VoiceDebugData._computeSubscriptionBitrates({}, prevBySsrc, 1)
		expect(prevBySsrc[111]).toBe(nil)

		local subscriptions =
			{ { audioSsrc = 111, userId = 2, incomingBytes = 50, incomingBitrateKbps = nil :: number? } }
		VoiceDebugData._computeSubscriptionBitrates(subscriptions, prevBySsrc, 1)

		expect(subscriptions[1].incomingBitrateKbps).toBe(nil)
	end)

	it(
		"should not fabricate a bitrate when a different subscriber takes over an ssrc with no intervening absent tick",
		function()
			local prevBySsrc = { [111] = { userId = 1, bytes = 100000 } }
			local subscriptions =
				{ { audioSsrc = 111, userId = 2, incomingBytes = 50, incomingBitrateKbps = nil :: number? } }

			VoiceDebugData._computeSubscriptionBitrates(subscriptions, prevBySsrc, 1)

			expect(subscriptions[1].incomingBitrateKbps).toBe(nil)
			expect(prevBySsrc[111].userId).toBe(2)
			expect(prevBySsrc[111].bytes).toBe(50)
		end
	)

	it("should not let two instances' prev-bytes tables for the same ssrc cross-contaminate", function()
		local data = VoiceDebugData.new()
		expect(data._prevSubscriptionBytesBySsrc).never.toBe(data._prevPartySubscriptionBytesBySsrc)

		VoiceDebugData._computeSubscriptionBitrates(
			{ { audioSsrc = 111, incomingBytes = 1000 } },
			data._prevSubscriptionBytesBySsrc,
			1
		)
		VoiceDebugData._computeSubscriptionBitrates(
			{ { audioSsrc = 111, incomingBytes = 9000 } },
			data._prevPartySubscriptionBytesBySsrc,
			1
		)

		expect(data._prevSubscriptionBytesBySsrc[111].bytes).toBe(1000)
		expect(data._prevPartySubscriptionBytesBySsrc[111].bytes).toBe(9000)
	end)
end)

describe("_countActiveIncomingStreams", function()
	it("should count zero when no subscriptions have a positive bitrate yet", function()
		local subscriptions = {
			{ audioSsrc = 111, incomingBitrateKbps = nil :: number? },
			{ audioSsrc = 222, incomingBitrateKbps = nil :: number? },
		}

		expect(VoiceDebugData._countActiveIncomingStreams(subscriptions)).toBe(0)
	end)

	it("should count only subscriptions with a positive bitrate, not the full subscription list", function()
		local subscriptions = {
			{ audioSsrc = 111, incomingBitrateKbps = 12 :: number? },
			{ audioSsrc = 222, incomingBitrateKbps = 0 :: number? },
			{ audioSsrc = 333, incomingBitrateKbps = nil :: number? },
			{ audioSsrc = 444, incomingBitrateKbps = 4 :: number? },
			{ audioSsrc = 555, incomingBitrateKbps = 9 :: number? },
		}

		expect(VoiceDebugData._countActiveIncomingStreams(subscriptions)).toBe(3)
	end)

	it("should return zero for an empty subscription list", function()
		expect(VoiceDebugData._countActiveIncomingStreams({})).toBe(0)
	end)
end)

describe("_correctPartyAggregateStats", function()
	it("should return nil when there is no elapsed time yet", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local data = VoiceDebugData.new()
		data._partyStatsData = { incomingBytes = 1000, outgoingBytes = 500 }

		data:_correctPartyAggregateStats(nil)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(data._partyStatsData.incomingBitrateKbps).toBe(nil)
		expect(data._partyStatsData.outgoingBitrateKbps).toBe(nil)
	end)

	it(
		"should compute kbps directly from a single sample's interval byte count, with no previous-sample subtraction",
		function()
			local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
			local data = VoiceDebugData.new()
			data._partyStatsData = { incomingBytes = 1000, outgoingBytes = 500 }

			data:_correctPartyAggregateStats(1)
			VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

			expect(data._partyStatsData.incomingBitrateKbps).toBe(8)
			expect(data._partyStatsData.outgoingBitrateKbps).toBe(4)
		end
	)

	it(
		"regression: a smaller interval byte count than the previous poll's sample must still yield a real rate, not nil",
		function()
			local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
			local data = VoiceDebugData.new()
			data._partyStatsData = { incomingBytes = 2000, outgoingBytes = 1500 }
			data:_correctPartyAggregateStats(1)

			data._partyStatsData = { incomingBytes = 500, outgoingBytes = 500 }
			data:_correctPartyAggregateStats(1)
			VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

			expect(data._partyStatsData.incomingBitrateKbps).toBe(4)
			expect(data._partyStatsData.outgoingBitrateKbps).toBe(4)
		end
	)

	it("should parse the outgoing codec from the party connectivity store's publish SDP", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local data = VoiceDebugData.new()
		data._partyStatsData = {}
		data._partyConnectivityData = { sdpPublishOffer = "a=rtpmap:111 opus/48000/2" }

		data:_correctPartyAggregateStats(nil)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(data._partyStatsData.outgoingCodec).toBe("opus/48000/2")
	end)

	it(
		"should compute incomingLossPercent directly from a single party sample's packets, with no previous-sample subtraction",
		function()
			local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
			local data = VoiceDebugData.new()
			data._partyStatsData = { incomingPackets = 95, incomingPacketsLost = 5 }

			data:_correctPartyAggregateStats(nil)
			VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

			expect(data._partyStatsData.incomingLossPercent).toBe(5)
		end
	)

	it("should compute outgoingLossPercent from the party sample", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local data = VoiceDebugData.new()
		data._partyStatsData = { outgoingPackets = 100, outgoingPacketsLost = 10 }
		data:_correctPartyAggregateStats(nil)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(data._partyStatsData.outgoingLossPercent).toBe(10)
	end)

	it("should do nothing when the flag is off", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(false)
		local data = VoiceDebugData.new()
		data._partyStatsData = { incomingBytes = 1000, outgoingBytes = 500 }
		data:_correctPartyAggregateStats(nil)

		data._partyStatsData = { incomingBytes = 2000, outgoingBytes = 1500 }
		data:_correctPartyAggregateStats(1)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(data._partyStatsData.incomingBitrateKbps).toBe(nil)
		expect(data._partyStatsData.outgoingBitrateKbps).toBe(nil)
	end)
end)

describe("_clearPartyDataOnDisconnect", function()
	it("should clear the stale party stats/connectivity/remote-operations snapshot", function()
		local data = VoiceDebugData.new()
		data._partyStatsData = { rttMs = 999 }
		data._partyConnectivityData = { sdpPublishOffer = "party-sdp" }
		data._partyRemoteOperationsData = { sent = { { name = "op" } } }
		data._partySubscriptionsData = { subscriptions = { { userId = 1 } } }
		data._prevPartySubscriptionBytesBySsrc = { [1] = { userId = 1, bytes = 100 } }

		data:_clearPartyDataOnDisconnect()

		expect(data._partyStatsData.rttMs).toBe(nil)
		expect(data._partyConnectivityData.sdpPublishOffer).toBe(nil)
		expect(data._partyRemoteOperationsData.sent).toBe(nil)
		expect(data._partySubscriptionsData.subscriptions).toBe(nil)
		expect(next(data._prevPartySubscriptionBytesBySsrc)).toBe(nil)
	end)

	it("should clear the party series so the next call does not plot against the last one", function()
		local data = VoiceDebugData.new()
		data._partySeries = { rttMs = { max = 2 } }

		data:_clearPartyDataOnDisconnect()

		expect(next(data._partySeries)).toBe(nil)
	end)

	it("should fire the update signal with the cleared data when party is the active source", function()
		local data = VoiceDebugData.new()
		data._partyStatsData = { rttMs = 999 }
		data:setSource("party")

		local firedWith: any = "not fired"
		data:Signal():Connect(function(newStats)
			firedWith = newStats
		end)

		data:_clearPartyDataOnDisconnect()

		expect(firedWith).toBeDefined()
		expect(firedWith.rttMs).toBe(nil)
	end)

	it("should not fire the update signal when in-experience is the active source", function()
		local data = VoiceDebugData.new()
		data._partyStatsData = { rttMs = 999 }

		local fireCount = 0
		data:Signal():Connect(function()
			fireCount += 1
		end)

		data:_clearPartyDataOnDisconnect()

		expect(fireCount).toBe(0)
	end)
end)

describe("_nativeSecondsToWallClockSeconds", function()
	it("maps an entry's native timestamp to a real epoch second via the anchor pair", function()
		expect(VoiceDebugData._nativeSecondsToWallClockSeconds(95, 100, 1000)).toBe(995)
	end)

	it("returns exactly wallClockNow when the entry is the anchor sample itself", function()
		expect(VoiceDebugData._nativeSecondsToWallClockSeconds(100, 100, 1000)).toBe(1000)
	end)

	it("handles an entry that occurred after the anchor sample (clock advanced mid-batch)", function()
		expect(VoiceDebugData._nativeSecondsToWallClockSeconds(103, 100, 1000)).toBe(1003)
	end)
end)

describe("_formatWallClockTime", function()
	it("formats a real epoch second as HH:MM:SS", function()
		local epochSeconds = os.time()
		local expected = os.date("%H:%M:%S", epochSeconds)
		expect(VoiceDebugData._formatWallClockTime(epochSeconds)).toBe(expected)
	end)
end)

describe("_decorateOperationEntries", function()
	it("should return an empty array for an empty input", function()
		expect(#VoiceDebugData._decorateOperationEntries({}, 0, 0)).toBe(0)
	end)

	it("should attach a real-time timestampText without mutating the input", function()
		local wallClockNow = os.time()
		local entries = { { name = "JoinedVoice", timestampSeconds = 95, timestampText = nil :: string? } }
		local decorated = VoiceDebugData._decorateOperationEntries(entries, 100, wallClockNow)

		expect(decorated[1].name).toBe("JoinedVoice")
		expect(decorated[1].timestampSeconds).toBe(95)
		expect(decorated[1].timestampText).toBe(os.date("%H:%M:%S", wallClockNow - 5))
		expect(entries[1].timestampText).toBe(nil)
	end)

	it("should pass through operationType when present, and leave it nil when absent", function()
		local wallClockNow = os.time()
		local withType = VoiceDebugData._decorateOperationEntries(
			{ { name = "ClientJoinOperation::Joining", operationType = "ClientJoinOperation", timestampSeconds = 95 } },
			100,
			wallClockNow
		)
		local withoutType = VoiceDebugData._decorateOperationEntries(
			{ { name = "JoinedVoice", timestampSeconds = 95 } },
			100,
			wallClockNow
		)

		expect(withType[1].operationType).toBe("ClientJoinOperation")
		expect(withoutType[1].operationType).toBe(nil)
	end)
end)

describe("getRemoteOperations", function()
	it("should return an empty-shaped table before any stats have arrived", function()
		local data = VoiceDebugData.new()
		local remoteOps = data:getRemoteOperations()

		expect(remoteOps.sent).toBe(nil)
		expect(remoteOps.received).toBe(nil)
	end)

	it("should decorate sent/received/operations and pass through capture-enabled flags", function()
		local data = VoiceDebugData.new()
		local wallClockNow = os.time()
		data._remoteOperationsData = {
			sent = VoiceDebugData._decorateOperationEntries(
				{ { name = "ClientRetryJoinWithConfig", timestampSeconds = 90 } },
				100,
				wallClockNow
			),
			received = VoiceDebugData._decorateOperationEntries(
				{ { name = "JoinedVoice", timestampSeconds = 91 } },
				100,
				wallClockNow
			),
			operations = VoiceDebugData._decorateOperationEntries(
				{ { name = "ClientJoinOperation::Joining", timestampSeconds = 89 } },
				100,
				wallClockNow
			),
			sentCaptureEnabled = false,
			receivedCaptureEnabled = true,
			opQueueCaptureEnabled = true,
		}

		local remoteOps = data:getRemoteOperations()
		expect(#(remoteOps.sent :: { any })).toBe(1)
		expect((remoteOps.sent :: { any })[1].timestampText).toBe(os.date("%H:%M:%S", wallClockNow - 10))
		expect(#(remoteOps.received :: { any })).toBe(1)
		expect(#(remoteOps.operations :: { any })).toBe(1)
		expect(remoteOps.sentCaptureEnabled).toBe(false)
		expect(remoteOps.receivedCaptureEnabled).toBe(true)
		expect(remoteOps.opQueueCaptureEnabled).toBe(true)
	end)
end)

describe("_decorateRemoteOperationsPayload", function()
	it("should decorate entries and pass through capture-enabled flags", function()
		local wallClockNow = os.time()
		local decorated = VoiceDebugData._decorateRemoteOperationsPayload({
			sent = { { name = "ClientRetryJoinWithConfig", timestampSeconds = 90 } },
			received = { { name = "JoinedVoice", timestampSeconds = 91 } },
			operations = { { name = "ClientJoinOperation::Joining", timestampSeconds = 89 } },
			sentCaptureEnabled = false,
			receivedCaptureEnabled = true,
			opQueueCaptureEnabled = true,
			nativeNowSeconds = 100,
		})

		expect(#decorated.sent).toBe(1)
		expect(decorated.sent[1].timestampText).toBe(os.date("%H:%M:%S", wallClockNow - 10))
		expect(#decorated.received).toBe(1)
		expect(#decorated.operations).toBe(1)
		expect(decorated.sentCaptureEnabled).toBe(false)
		expect(decorated.receivedCaptureEnabled).toBe(true)
		expect(decorated.opQueueCaptureEnabled).toBe(true)
	end)

	it("should return an empty-shaped table for a raw payload with no entries", function()
		local decorated = VoiceDebugData._decorateRemoteOperationsPayload({})

		expect(#decorated.sent).toBe(0)
		expect(#decorated.received).toBe(0)
		expect(#decorated.operations).toBe(0)
		expect(decorated.sentCaptureEnabled).toBe(false)
	end)
end)

describe("Voice source toggle", function()
	it("should default to the in-experience source", function()
		local data = VoiceDebugData.new()
		expect(data:getSource()).toBe("inExperience")
	end)

	it("should read from the in-experience store while that source is selected", function()
		local data = VoiceDebugData.new()
		data._statsData = { rttMs = 22 }
		data._partyStatsData = { rttMs = 999 }

		expect(data:getCurrentData().rttMs).toBe(22)
	end)

	it("should read from the party store once switched to the party source", function()
		local data = VoiceDebugData.new()
		data._statsData = { rttMs = 22 }
		data._partyStatsData = { rttMs = 999 }

		data:setSource("party")

		expect(data:getSource()).toBe("party")
		expect(data:getCurrentData().rttMs).toBe(999)
	end)

	it("should keep series/connectivity source-aware the same way as getCurrentData", function()
		local data = VoiceDebugData.new()
		data._series = { rttMs = { max = 1 } }
		data._partySeries = { rttMs = { max = 2 } }
		data._connectivityData = { sdpPublishOffer = "in-experience-sdp" }
		data._partyConnectivityData = { sdpPublishOffer = "party-sdp" }

		expect(data:getSeries().rttMs.max).toBe(1)
		expect(data:getConnectivity().sdpPublishOffer).toBe("in-experience-sdp")

		data:setSource("party")

		expect(data:getSeries().rttMs.max).toBe(2)
		expect(data:getConnectivity().sdpPublishOffer).toBe("party-sdp")
	end)

	it("should fire the update signal with the newly-selected source's current data on switch", function()
		local data = VoiceDebugData.new()
		data._partyStatsData = { rttMs = 999 }

		local firedWith = nil
		data:Signal():Connect(function(newStats)
			firedWith = newStats
		end)

		data:setSource("party")

		expect(firedWith).toBeDefined()
		expect(firedWith.rttMs).toBe(999)
	end)

	it("should not fire the update signal when re-selecting the already-current source", function()
		local data = VoiceDebugData.new()
		local fireCount = 0
		data:Signal():Connect(function()
			fireCount += 1
		end)

		data:setSource("inExperience")

		expect(fireCount).toBe(0)
	end)

	it("should default isPartyVoiceActive to false before any activity check has run", function()
		local data = VoiceDebugData.new()
		expect(data:isPartyVoiceActive()).toBe(false)
	end)

	it("should read from the party remote operations store once switched to the party source", function()
		local data = VoiceDebugData.new()
		data._remoteOperationsData = { sent = { { name = "in-experience" } } }
		data._partyRemoteOperationsData = { sent = { { name = "party" } }, receivedCaptureEnabled = true }

		data:setSource("party")

		local remoteOps = data:getRemoteOperations()
		expect((remoteOps.sent :: { any })[1].name).toBe("party")
		expect(remoteOps.receivedCaptureEnabled).toBe(true)
	end)

	it("should still return the in-experience remote operations store while that source is selected", function()
		local data = VoiceDebugData.new()
		data._remoteOperationsData = { receivedCaptureEnabled = true }

		expect(data:getRemoteOperations().receivedCaptureEnabled).toBe(true)
	end)

	it("should read from the party subscriptions store once switched to the party source", function()
		local data = VoiceDebugData.new()
		data._subscriptionsData = { subscriptions = { { userId = 1 } } }
		data._partySubscriptionsData = { subscriptions = { { userId = 2 } } }

		data:setSource("party")

		local subscriptions = data:getSubscriptions()
		expect(#subscriptions).toBe(1)
		expect(subscriptions[1].userId).toBe(2)
	end)

	it("should still return the in-experience subscriptions store while that source is selected", function()
		local data = VoiceDebugData.new()
		data._subscriptionsData = { subscriptions = { { userId = 1 } } }

		local subscriptions = data:getSubscriptions()
		expect(#subscriptions).toBe(1)
		expect(subscriptions[1].userId).toBe(1)
	end)
end)

describe("_correctPartyJitterBufferDelay", function()
	it(
		"should compute average ms per emitted sample directly from a single party sample, with no previous-sample subtraction",
		function()
			local data = VoiceDebugData.new()
			data._partyStatsData = { jitterBufferDelayMs = 0.5, jitterBufferEmittedCount = 100 }

			data:_correctPartyJitterBufferDelay()

			expect(data._partyStatsData.jitterBufferDelayMs).toBe(5)
		end
	)

	it("should return nil when the sample has no emitted count yet", function()
		local data = VoiceDebugData.new()
		data._partyStatsData = { jitterBufferDelayMs = 0.5, jitterBufferEmittedCount = 0 }

		data:_correctPartyJitterBufferDelay()

		expect(data._partyStatsData.jitterBufferDelayMs).toBe(nil)
	end)
end)

describe("_updateSeriesValueInto", function()
	it("should maintain independent series in two different target tables", function()
		local data = VoiceDebugData.new()
		local seriesA = {}
		local seriesB = {}

		data:_updateSeriesValueInto(seriesA, "rttMs", 10, 1)
		data:_updateSeriesValueInto(seriesB, "rttMs", 20, 1)

		expect(seriesA.rttMs.dataSet:back().value).toBe(10)
		expect(seriesB.rttMs.dataSet:back().value).toBe(20)
	end)
end)

describe("pausePartyPoll / resumePartyPoll", function()
	it("starts no party poll task when paused and resumed without a running start()", function()
		local data = VoiceDebugData.new()

		data:pausePartyPoll()
		data:resumePartyPoll()

		expect(data._partyPollTask).toBe(nil)
	end)

	it("bumps the poll generation on pause so a suspended poll coroutine stops itself", function()
		local data = VoiceDebugData.new()
		local before = data._partyPollGeneration

		data:pausePartyPoll()

		expect(data._partyPollGeneration).toBe(before + 1)
		expect(data._partyPollTask).toBe(nil)
	end)

	it("drops the party bitrate baselines on pause", function()
		local data = VoiceDebugData.new()
		data._prevPartySubscriptionBytesBySsrc = { [1] = { userId = 1, bytes = 100 } }

		data:pausePartyPoll()

		expect(next(data._prevPartySubscriptionBytesBySsrc)).toBe(nil)
	end)
end)
