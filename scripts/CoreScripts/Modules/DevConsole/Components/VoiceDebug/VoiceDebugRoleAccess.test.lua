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
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)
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

local function everyEntry(callback)
	for _, lookup in
		{
			VoiceDebugRoleAccess.getStatFields(),
			VoiceDebugRoleAccess.getEventNames(),
			VoiceDebugRoleAccess.getOperationTypes(),
			VoiceDebugRoleAccess.getSummarizedOperationTypes(),
		}
	do
		for key, roles in lookup do
			callback(key, roles)
		end
	end
end

it("never lets a player see something a creator cannot", function()
	everyEntry(function(_key, roles)
		if roles[Player] then
			expect(roles[Creator]).toBe(true)
		end
	end)
end)

it("never exposes restricted identity data to players or creators", function()
	for _, restricted in { "userId", "feedReferenceId", "SsrcUserIdMappingUpdate" } do
		expect(VoiceDebugRoleAccess.canSeeStat(Player, restricted)).toBe(false)
		expect(VoiceDebugRoleAccess.canSeeStat(Creator, restricted)).toBe(false)
		expect(VoiceDebugRoleAccess.canSeeEvent(Player, restricted)).toBe(false)
		expect(VoiceDebugRoleAccess.canSeeEvent(Creator, restricted)).toBe(false)
	end
end)

it("hides every raw metric row from players", function()
	for key in VoiceDebugRoleAccess.getStatFields() do
		expect(VoiceDebugRoleAccess.canSeeStat(Player, key)).toBe(false)
	end
end)

it("keeps builder-only metrics away from creators", function()
	for _, key in { "incomingFecPackets", "incomingFecPacketsDiscarded", "incomingBytes", "outgoingBytes" } do
		expect(VoiceDebugRoleAccess.canSeeStat(Creator, key)).toBe(false)
	end
	expect(VoiceDebugRoleAccess.canSeeStat(Creator, "rttMs")).toBe(true)
end)

it("filters a display order down to the role's visible keys, preserving order", function()
	local filtered = VoiceDebugRoleAccess.filterStatKeys(Creator, { "incomingBytes", "rttMs", "incomingJitterMs" })
	expect(#filtered).toBe(2)
	expect(filtered[1]).toBe("rttMs")
	expect(filtered[2]).toBe("incomingJitterMs")
	expect(#VoiceDebugRoleAccess.filterStatKeys(Player, { "rttMs" })).toBe(0)
end)

it("denies everything for a missing role or key", function()
	expect(VoiceDebugRoleAccess.canSeeEvent(nil, "VoiceSetupFailed")).toBe(false)
	expect(VoiceDebugRoleAccess.canSeeOperation(Player, nil)).toBe(false)
end)

it("shows culling only as a creator summary, never as a log row", function()
	expect(VoiceDebugRoleAccess.canSeeOperation(Creator, "ClientCullingOperation")).toBe(false)
	expect(VoiceDebugRoleAccess.canSeeOperationSummary(Creator, "ClientCullingOperation")).toBe(true)
	expect(VoiceDebugRoleAccess.canSeeOperationSummary(Player, "ClientCullingOperation")).toBe(false)
end)

it("only lists stat fields that exist in VoiceDebugFieldMeta", function()
	for key in VoiceDebugRoleAccess.getStatFields() do
		expect(VoiceDebugFieldMeta[key]).never.toBeNil()
	end
end)

it("rates connection quality only from stat fields that exist in VoiceDebugFieldMeta", function()
	for _, key in RoleConstants.QUALITY_FIELD_KEYS do
		expect(VoiceDebugFieldMeta[key]).never.toBeNil()
	end
end)
