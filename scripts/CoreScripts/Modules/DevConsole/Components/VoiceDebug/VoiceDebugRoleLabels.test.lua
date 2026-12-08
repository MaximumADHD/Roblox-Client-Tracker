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

local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleLabels = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)

local oldConsoleV2

beforeEach(function()
	oldConsoleV2 = VoiceDebugConsoleV2TestOverride.setForTesting(true)
end)

afterEach(function()
	VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2)
end)

local Player = VoiceDebugViewerRole.Player
local Creator = VoiceDebugViewerRole.Creator

it("has a plain-language label for every event a player can see", function()
	for name, roles in VoiceDebugRoleAccess.getEventNames() do
		if roles[Player] then
			expect(VoiceDebugRoleLabels.getPlayerEventLabels()[name]).never.toBeNil()
		end
	end
end)

it("has a plain-language label for every operation a player can see", function()
	for operationType, roles in VoiceDebugRoleAccess.getOperationTypes() do
		if roles[Player] then
			expect(VoiceDebugRoleLabels.getPlayerOperationLabels()[operationType]).never.toBeNil()
		end
	end
end)

it("annotates creator events with their outcome", function()
	expect(VoiceDebugRoleLabels.labelForEvent(Creator, "VoiceChatSubscriptionInitialBatchEmpty")).toBe(
		"Subscription Initial Batch Empty · joined but hears no one"
	)
	expect(VoiceDebugRoleLabels.labelForEvent(Creator, "VoiceSetupFailed")).toBe("Voice Setup Failed")
end)

it("labels creator operations with their humanized state", function()
	expect(VoiceDebugRoleLabels.labelForOperation(Creator, "ClientJoinOperation", "ClientJoin::ConnectedState")).toBe(
		"Join: Connected"
	)
	expect(VoiceDebugRoleLabels.labelForOperation(Player, "ClientJoinOperation", "ClientJoin::ConnectedState")).toBe(
		"Joining voice"
	)
end)

it("reports reconnecting only while the newest retry has no later rejoin", function()
	expect(VoiceDebugRoleLabels.isReconnecting({ "ClientRetryJoin", "VoiceSetupFailed" })).toBe(true)
	expect(VoiceDebugRoleLabels.isReconnecting({ "ReJoinedVoiceV2", "ClientRetryJoin" })).toBe(false)
	expect(VoiceDebugRoleLabels.isReconnecting({ "JoinedVoiceV2", "ClientRetryJoin" })).toBe(false)
	expect(VoiceDebugRoleLabels.isReconnecting({ "VoiceSetupFailed", "ClientRetryJoin" })).toBe(false)
	expect(VoiceDebugRoleLabels.isReconnecting({})).toBe(false)
end)
