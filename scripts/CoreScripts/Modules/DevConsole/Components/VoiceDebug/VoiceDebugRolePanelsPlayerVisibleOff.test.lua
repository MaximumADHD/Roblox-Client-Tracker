local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local VoiceDebugRoleConnectivity = require(script.Parent.VoiceDebugRoleConnectivity)
local VoiceDebugRoleSubscriptions = require(script.Parent.VoiceDebugRoleSubscriptions)
local VoiceDebugRoleMessageLog = require(script.Parent.VoiceDebugRoleMessageLog)
local VoiceDebugRoleClientActivity = require(script.Parent.VoiceDebugRoleClientActivity)
local VoiceDebugRoleHeaderCell = require(script.Parent.VoiceDebugRoleHeaderCell)
local VoiceDebugRoleLogRow = require(script.Parent.VoiceDebugRoleLogRow)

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

describe("role panels with DevConsoleVoiceDebugPlayerVisible and DevConsoleVoiceDebugRoleSwitcher off", function()
	it("render nothing", function()
		expect(VoiceDebugRoleConnectivity({ viewerRole = "creator" })).toBeNil()
		expect(VoiceDebugRoleSubscriptions({ viewerRole = "creator" })).toBeNil()
		expect(VoiceDebugRoleMessageLog({ viewerRole = "player" })).toBeNil()
		expect(VoiceDebugRoleClientActivity({ viewerRole = "player" })).toBeNil()
		expect(VoiceDebugRoleHeaderCell({ text = "Publish", size = UDim2.new(), pos = UDim2.new() })).toBeNil()
		expect(VoiceDebugRoleLogRow({ text = "Joined voice" })).toBeNil()
	end)
end)
