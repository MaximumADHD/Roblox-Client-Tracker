local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible) -- defines the flag
local it: typeof(JestGlobals.it.skip) = if game:GetFastFlag("DevConsoleVoiceDebugPlayerVisible")
	then JestGlobals.it
	else JestGlobals.it.skip

local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)

local oldConsoleV2

beforeEach(function()
	oldConsoleV2 = VoiceDebugConsoleV2TestOverride.setForTesting(true)
end)

afterEach(function()
	VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2)
end)

local QualityRating = RoleConstants.QualityRating
local ConnectionState = RoleConstants.ConnectionState
local CandidatePath = RoleConstants.CandidatePath

describe("rateConnectionQuality", function()
	it("is Good when every quality metric is below its warn threshold", function()
		expect(
			VoiceDebugRoleDerived.rateConnectionQuality({ rttMs = 40, incomingLossPercent = 0, incomingJitterMs = 5 })
		).toBe(QualityRating.Good)
	end)

	it("is Fair when the worst metric is at warn", function()
		expect(VoiceDebugRoleDerived.rateConnectionQuality({ rttMs = 160, incomingJitterMs = 5 })).toBe(
			QualityRating.Fair
		)
	end)

	it("is Poor when any metric is at error", function()
		expect(VoiceDebugRoleDerived.rateConnectionQuality({ rttMs = 40, incomingJitterMs = 60 })).toBe(
			QualityRating.Poor
		)
	end)

	it("is Fair when outgoing loss is at warn", function()
		expect(VoiceDebugRoleDerived.rateConnectionQuality({ rttMs = 40, outgoingLossPercent = 5 })).toBe(
			QualityRating.Fair
		)
	end)

	it("is Poor when outgoing jitter is at error", function()
		expect(VoiceDebugRoleDerived.rateConnectionQuality({ rttMs = 40, outgoingJitterMs = 60 })).toBe(
			QualityRating.Poor
		)
	end)

	it("is Poor when packet loss reaches the poor cutoff even though the field meta has no loss error", function()
		expect(VoiceDebugRoleDerived.rateConnectionQuality({ rttMs = 40, incomingLossPercent = 50 })).toBe(
			QualityRating.Poor
		)
		expect(VoiceDebugRoleDerived.rateConnectionQuality({ rttMs = 40, outgoingLossPercent = 10 })).toBe(
			QualityRating.Poor
		)
	end)

	it("is unknown when no quality metric has been reported", function()
		expect(VoiceDebugRoleDerived.rateConnectionQuality({})).toBeNil()
	end)
end)

describe("connectionStateFromIce", function()
	it("reports the worst of the two legs", function()
		expect(VoiceDebugRoleDerived.connectionStateFromIce("connected", "connected")).toBe(ConnectionState.Connected)
		expect(VoiceDebugRoleDerived.connectionStateFromIce("connected", "checking")).toBe(ConnectionState.Connecting)
		expect(VoiceDebugRoleDerived.connectionStateFromIce("disconnected", "connected")).toBe(
			ConnectionState.Reconnecting
		)
		expect(VoiceDebugRoleDerived.connectionStateFromIce("failed", "disconnected")).toBe(
			ConnectionState.Disconnected
		)
	end)

	it("ignores missing or unrecognized legs", function()
		expect(VoiceDebugRoleDerived.connectionStateFromIce(nil, "completed")).toBe(ConnectionState.Connected)
		expect(VoiceDebugRoleDerived.connectionStateFromIce(nil, nil)).toBeNil()
		expect(VoiceDebugRoleDerived.connectionStateFromIce("bogus", nil)).toBeNil()
	end)
end)

describe("candidatePathFromPair", function()
	it("is Relayed when either side of the pair is a relay candidate", function()
		expect(VoiceDebugRoleDerived.candidatePathFromPair("relay", "host")).toBe(CandidatePath.Relayed)
		expect(VoiceDebugRoleDerived.candidatePathFromPair("host", "relay")).toBe(CandidatePath.Relayed)
	end)

	it("is Direct otherwise", function()
		expect(VoiceDebugRoleDerived.candidatePathFromPair("host", "srflx")).toBe(CandidatePath.Direct)
	end)

	it("is unknown when only one side of the pair is reported and it is not a relay", function()
		expect(VoiceDebugRoleDerived.candidatePathFromPair("host", nil)).toBeNil()
		expect(VoiceDebugRoleDerived.candidatePathFromPair(nil, "srflx")).toBeNil()
		expect(VoiceDebugRoleDerived.candidatePathFromPair("relay", nil)).toBe(CandidatePath.Relayed)
	end)

	it("is unknown with no pair selected", function()
		expect(VoiceDebugRoleDerived.candidatePathFromPair(nil, "")).toBeNil()
	end)
end)

describe("summarizeOperations", function()
	local windowSeconds = RoleConstants.OPERATION_RATE_WINDOW_SECONDS
	local windowMinutes = windowSeconds / RoleConstants.SECONDS_PER_MINUTE

	it("counts every entry of the type and rates only the trailing window", function()
		local latest = windowSeconds * 3
		local operations = {
			{ operationType = "ClientCullingOperation", timestampSeconds = latest },
			{ operationType = "ClientCullingOperation", timestampSeconds = latest - windowSeconds },
			{ operationType = "ClientCullingOperation", timestampSeconds = latest - windowSeconds - 1 },
			{ operationType = "ClientJoinOperation", timestampSeconds = latest },
		}
		local summary = VoiceDebugRoleDerived.summarizeOperations(operations, "ClientCullingOperation")
		expect(summary.count).toBe(3)
		expect(summary.perMinute).toBe(2 / windowMinutes)
	end)

	it("ends the window at the sample time so a quiet session decays to zero", function()
		local operations = {
			{ operationType = "ClientCullingOperation", timestampSeconds = 0 },
			{ operationType = "ClientJoinOperation", timestampSeconds = 10 },
		}
		local summary = VoiceDebugRoleDerived.summarizeOperations(operations, "ClientCullingOperation", windowSeconds + 1)
		expect(summary.count).toBe(1)
		expect(summary.perMinute).toBe(0)
	end)

	it("divides by the time the buffer actually covers instead of the full window", function()
		local operations = {}
		for i = 0, 9 do
			table.insert(operations, { operationType = "ClientCullingOperation", timestampSeconds = i * 6 })
		end
		local summary = VoiceDebugRoleDerived.summarizeOperations(operations, "ClientCullingOperation", 60)
		expect(summary.perMinute).toBe(10)
	end)

	it("never divides by less than a minute", function()
		local operations = {
			{ operationType = "ClientCullingOperation", timestampSeconds = 0 },
			{ operationType = "ClientCullingOperation", timestampSeconds = 1 },
		}
		local summary = VoiceDebugRoleDerived.summarizeOperations(operations, "ClientCullingOperation", 1)
		expect(summary.perMinute).toBe(2)
	end)

	it("is zero for an empty queue", function()
		local summary = VoiceDebugRoleDerived.summarizeOperations({}, "ClientLeaveOperation")
		expect(summary.count).toBe(0)
		expect(summary.perMinute).toBe(0)
	end)
end)
