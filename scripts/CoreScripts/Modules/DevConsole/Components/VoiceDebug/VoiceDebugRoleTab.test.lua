local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local VoiceDebugRoleTab = require(script.Parent.VoiceDebugRoleTab)

describe("VoiceDebugRoleTab", function()
	local function renderTabs(playerVisible: boolean)
		local oldPlayerVisible = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", playerVisible)
		local oldConsoleV2 = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local player = VoiceDebugRoleTab.Player({})
		local creator = VoiceDebugRoleTab.Creator({})
		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2)
		game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisible)
		return player, creator
	end

	it("renders the role tabs when DevConsoleVoiceDebugPlayerVisible is on", function()
		local player, creator = renderTabs(true)
		expect(player.props.viewerRole).toBe("player")
		expect(creator.props.viewerRole).toBe("creator")
	end)

	it("renders nothing when DevConsoleVoiceDebugPlayerVisible is off", function()
		local player, creator = renderTabs(false)
		expect(player).toBeNil()
		expect(creator).toBeNil()
	end)
end)
