local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local ShouldShowVoiceDebugRoleViews = require(script.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebug.VoiceDebugConsoleV2TestOverride)

local function roleViewsWith(v2: boolean, playerVisible: boolean, roleSwitcher: boolean): boolean
	local oldPlayerVisible = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", playerVisible)
	local oldRoleSwitcher = game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", roleSwitcher)
	local oldV2 = VoiceDebugConsoleV2TestOverride.setForTesting(v2)
	local result = ShouldShowVoiceDebugRoleViews()
	VoiceDebugConsoleV2TestOverride.setForTesting(oldV2)
	game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", oldRoleSwitcher)
	game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisible)
	return result
end

describe("ShouldShowVoiceDebugRoleViews", function()
	it("is on when only PlayerVisible is on", function()
		expect(roleViewsWith(true, true, false)).toBe(true)
	end)

	it("is on when only RoleSwitcher is on", function()
		expect(roleViewsWith(true, false, true)).toBe(true)
	end)

	it("is off when neither flag is on", function()
		expect(roleViewsWith(true, false, false)).toBe(false)
	end)

	it("is off without the V2 console even when both flags are on", function()
		expect(roleViewsWith(false, true, true)).toBe(false)
	end)
end)
