local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local GetFFlagDevConsoleVoiceDebugPlayerVisible = require(script.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebug.VoiceDebugConsoleV2TestOverride)

describe("GetFFlagDevConsoleVoiceDebugPlayerVisible", function()
	local function resolve(flagValue: boolean, consoleV2Value: boolean): boolean
		local oldFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", flagValue)
		local oldConsoleV2 = VoiceDebugConsoleV2TestOverride.setForTesting(consoleV2Value)
		local result = GetFFlagDevConsoleVoiceDebugPlayerVisible()
		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2)
		game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldFlag)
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
