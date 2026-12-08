local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local getFFlagVoiceDebugConsoleV2 = require(script.Parent.GetFFlagVoiceDebugConsoleV2)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)

describe("getFFlagVoiceDebugConsoleV2", function()
	it("follows the VoiceChatDevConsoleTab2Enabled engine feature", function()
		local oldOverride = VoiceDebugConsoleV2TestOverride.setForTesting(nil)
		expect(getFFlagVoiceDebugConsoleV2()).toBe(game:GetEngineFeature("VoiceChatDevConsoleTab2Enabled"))
		VoiceDebugConsoleV2TestOverride.setForTesting(oldOverride)
	end)

	it("returns true when the test override is true", function()
		local oldOverride = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		expect(getFFlagVoiceDebugConsoleV2()).toBe(true)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldOverride)
	end)

	it("returns false when the test override is false", function()
		local oldOverride = VoiceDebugConsoleV2TestOverride.setForTesting(false)
		expect(getFFlagVoiceDebugConsoleV2()).toBe(false)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldOverride)
	end)
end)
