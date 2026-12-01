local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local isAppChatShownBesideSideSheet = require(script.Parent.isAppChatShownBesideSideSheet)

describe("isAppChatShownBesideSideSheet", function()
	afterEach(function()
		InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
	end)

	it("SHOULD be false when no window is beside the side sheet", function()
		expect(isAppChatShownBesideSideSheet()).toBe(false)
	end)

	it("SHOULD be false when another window is beside the side sheet", function()
		InExperienceSideSheet.setWindowShownBesideSideSheet(IntegrationIds.InviteFriends)

		expect(isAppChatShownBesideSideSheet()).toBe(false)
	end)

	if FFlagKeepSideSheetOpenBesideMenu then
		it("SHOULD be true when chat holds the spot beside the side sheet", function()
			InExperienceSideSheet.setWindowShownBesideSideSheet(IntegrationIds.ConnectDropdown)

			expect(isAppChatShownBesideSideSheet()).toBe(true)
		end)
	else
		it("SHOULD be false when windows beside the side sheet are disabled", function()
			InExperienceSideSheet.setWindowShownBesideSideSheet(IntegrationIds.ConnectDropdown)

			expect(isAppChatShownBesideSideSheet()).toBe(false)
		end)
	end
end)
