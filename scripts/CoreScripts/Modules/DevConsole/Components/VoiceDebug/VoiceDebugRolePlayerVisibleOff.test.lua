local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleLabels = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)

local Player: VoiceDebugViewerRole.ViewerRole = VoiceDebugViewerRole.Player
local Creator: VoiceDebugViewerRole.ViewerRole = VoiceDebugViewerRole.Creator
local Builder: VoiceDebugViewerRole.ViewerRole = VoiceDebugViewerRole.Builder

local oldPlayerVisible
local oldRoleSwitcher
local oldConsoleV2

beforeEach(function()
	oldPlayerVisible = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", false)
	oldRoleSwitcher = game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", false)
	oldConsoleV2 = VoiceDebugConsoleV2TestOverride.setForTesting(true)
end)

afterEach(function()
	VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2)
	game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", oldRoleSwitcher)
	game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisible)
end)

describe("with DevConsoleVoiceDebugPlayerVisible and DevConsoleVoiceDebugRoleSwitcher off", function()
	it("resolves no viewer role", function()
		expect(VoiceDebugViewerRole.isRoleView(Player)).toBe(false)
		expect(VoiceDebugViewerRole.resolveTabRole(Creator)).toBe(Builder)
	end)

	it("grants no role access", function()
		expect(VoiceDebugRoleAccess.canSeeStat(Creator, "rttMs")).toBe(false)
		expect(VoiceDebugRoleAccess.canSeeEvent(Player, "VoiceSetupFailed")).toBe(false)
		expect(VoiceDebugRoleAccess.canSeeOperation(Player, "ClientJoinOperation")).toBe(false)
		expect(VoiceDebugRoleAccess.canSeeOperationSummary(Creator, "ClientLeaveOperation")).toBe(false)
		expect(#VoiceDebugRoleAccess.filterStatKeys(Creator, { "rttMs" })).toBe(0)
		expect(next(VoiceDebugRoleAccess.getStatFields())).toBeNil()
		expect(next(VoiceDebugRoleAccess.getEventNames())).toBeNil()
		expect(next(VoiceDebugRoleAccess.getOperationTypes())).toBeNil()
		expect(next(VoiceDebugRoleAccess.getSummarizedOperationTypes())).toBeNil()
		expect(#VoiceDebugRoleAccess.getSummarizedOperationOrder()).toBe(0)
	end)

	it("derives no role values", function()
		expect(VoiceDebugRoleDerived.rateConnectionQuality({ rttMs = 900 })).toBeNil()
		expect(VoiceDebugRoleDerived.connectionStateFromIce("connected", "connected")).toBeNil()
		expect(VoiceDebugRoleDerived.candidatePathFromPair("relay", "host")).toBeNil()
		local summary = VoiceDebugRoleDerived.summarizeOperations(
			{ { operationType = "ClientLeaveOperation", timestampSeconds = 1 } },
			"ClientLeaveOperation"
		)
		expect(summary.count).toBe(0)
		expect(summary.perMinute).toBe(0)
	end)

	it("produces no role labels", function()
		expect(VoiceDebugRoleLabels.labelForEvent(Player, "VoiceSetupFailed")).toBe("")
		expect(VoiceDebugRoleLabels.labelForOperation(Creator, "ClientJoinOperation", "Join::Done")).toBe("")
		expect(VoiceDebugRoleLabels.isReconnecting({ "ClientRetryJoin" })).toBe(false)
		expect(next(VoiceDebugRoleLabels.getPlayerEventLabels())).toBeNil()
		expect(next(VoiceDebugRoleLabels.getCreatorEventNotes())).toBeNil()
		expect(next(VoiceDebugRoleLabels.getPlayerOperationLabels())).toBeNil()
	end)
end)
