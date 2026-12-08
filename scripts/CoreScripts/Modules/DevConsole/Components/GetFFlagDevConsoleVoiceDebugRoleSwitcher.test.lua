local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local GetFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebug.VoiceDebugConsoleV2TestOverride)

describe("GetFFlagDevConsoleVoiceDebugRoleSwitcher", function()
	local function resolve(flagValue: boolean, consoleV2Value: boolean): boolean
		local oldFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", flagValue)
		local oldConsoleV2 = VoiceDebugConsoleV2TestOverride.setForTesting(consoleV2Value)
		local result = GetFFlagDevConsoleVoiceDebugRoleSwitcher()
		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2)
		game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", oldFlag)
		return result
	end

	it("is on only when the flag and the native-controlled V2 console are both on", function()
		expect(resolve(true, true)).toBe(true)
	end)

	it("stays off when the flag is on but the V2 console is off", function()
		expect(resolve(true, false)).toBe(false)
	end)

	it("stays off when the V2 console is on but the flag is off", function()
		expect(resolve(false, true)).toBe(false)
	end)
end)
