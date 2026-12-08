local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)

local Player: VoiceDebugViewerRole.ViewerRole = VoiceDebugViewerRole.Player
local Creator: VoiceDebugViewerRole.ViewerRole = VoiceDebugViewerRole.Creator
local Builder: VoiceDebugViewerRole.ViewerRole = VoiceDebugViewerRole.Builder

local oldPlayerVisible
local oldRoleSwitcher
local oldConsoleV2

beforeEach(function()
	oldPlayerVisible = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", true)
	oldRoleSwitcher = game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", false)
	oldConsoleV2 = VoiceDebugConsoleV2TestOverride.setForTesting(true)
end)

afterEach(function()
	VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2)
	game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", oldRoleSwitcher)
	game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisible)
end)

describe("with DevConsoleVoiceDebugRoleSwitcher off", function()
	it("permits no role switching", function()
		expect(#VoiceDebugViewerRole.permittedRoles(Builder)).toBe(0)
		expect(VoiceDebugViewerRole.isPermitted(Builder, Creator)).toBe(false)
		expect(VoiceDebugViewerRole.resolveViewerRole(Creator, Player)).toBeNil()
	end)

	it("keeps the role view rules on", function()
		expect(VoiceDebugViewerRole.isRoleView(Player)).toBe(true)
		expect(VoiceDebugViewerRole.resolveTabRole(Creator)).toBe(Creator)
	end)
end)
