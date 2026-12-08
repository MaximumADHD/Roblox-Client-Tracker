--!nonstrict
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterAll = JestGlobals.afterAll
local afterEach = JestGlobals.afterEach
local beforeAll = JestGlobals.beforeAll
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local PeopleReactViewActual = jest.requireActual(CorePackages.Workspace.Packages.PeopleReactView)
local sideSheetMinimumCardWidth =
	PeopleReactViewActual.Constants.PEOPLEPAGE.PEOPLE_CARDS.SIDE_SHEET_MINIMUM_CARD_WIDTH

local recordedMinimumCardWidth: number? = nil
local recordedFocusEscape = false

jest.mock(CorePackages.Workspace.Packages.PeopleReactView, function()
	local actual = jest.requireActual(CorePackages.Workspace.Packages.PeopleReactView)
	local React = require(CorePackages.Packages.React)

	local function PeopleProbe(props: { minimumCardWidth: number? })
		recordedFocusEscape = React.useContext(actual.SideSheetFocusContext)
		recordedMinimumCardWidth = props.minimumCardWidth
		return React.createElement("Frame", {
			Name = "PeopleProbe",
		})
	end

	return setmetatable({
		PeopleReactView = PeopleProbe,
	}, { __index = actual })
end)

-- The React page is the one that reads the companion-menu signals.
local FFlagRefactorPeoplePage = require(RobloxGui.Modules.Settings.Flags.FFlagRefactorPeoplePage)
local describeWithReactPeoplePage = if FFlagRefactorPeoplePage() then describe else describe.skip

local peoplePage
local isolatedReactRoblox
local isolatedSideSheet
local drawerStore

local function setPairing(sheetVisible: boolean, openedWithPeoplePage: boolean, menuBesideSheet: boolean)
	isolatedReactRoblox.act(function()
		drawerStore.setDrawerVisible(sheetVisible)
		isolatedSideSheet.setDidSideSheetOpenWithPeoplePage(openedWithPeoplePage)
		if FFlagKeepSideSheetOpenBesideMenu then
			isolatedSideSheet.setIsMenuShownBesideSideSheet(menuBesideSheet)
		end
	end)
	-- Deferred signals deliver to the page's useSignalState hooks on the next resume cycle.
	-- TestUtils holds a pre-reset React, so wait inside the isolated one.
	isolatedReactRoblox.act(function()
		task.defer(coroutine.running())
		coroutine.yield()
	end)
end

describeWithReactPeoplePage("PeopleWrapper side sheet pairing", function()
	beforeAll(function()
		-- Drop any PeopleWrapper already loaded as the legacy page so this file gets the React page
		-- and the same React instance the probe renders with.
		jest.resetModules()
		local UIBlox = require(CorePackages.Packages.UIBlox)
		UIBlox.init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))
		isolatedReactRoblox = require(CorePackages.Packages.ReactRoblox)
		peoplePage = require(RobloxGui.Modules.Settings.Pages.PeopleWrapper)
		isolatedSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
		drawerStore = require(CorePackages.Workspace.Packages.Drawer).Stores.GetDrawerVisibleStore(false)

		peoplePage:SetHub({
			Shield = { Visible = false },
		})
		isolatedReactRoblox.act(function()
			peoplePage.Displayed:Fire()
		end)
	end)

	afterEach(function()
		if isolatedReactRoblox == nil or isolatedSideSheet == nil or drawerStore == nil then
			return
		end
		setPairing(false, false, false)
	end)

	afterAll(function()
		if peoplePage then
			if peoplePage.Page then
				peoplePage.Page:Destroy()
			end
			if peoplePage.TabHeader then
				peoplePage.TabHeader:Destroy()
			end
		end
	end)

	if FFlagKeepSideSheetOpenBesideMenu then
		it("SHOULD narrow cards and allow focus escape when the menu is shown beside the sheet", function()
			setPairing(true, false, true)

			expect(recordedMinimumCardWidth).toBe(sideSheetMinimumCardWidth)
			expect(recordedFocusEscape).toBe(true)
		end)

		it("SHOULD keep the default card width and block focus escape when nothing is paired", function()
			setPairing(true, false, false)

			expect(recordedMinimumCardWidth).toBeNil()
			expect(recordedFocusEscape).toBe(false)
		end)
	end

	if not FFlagKeepSideSheetOpenBesideMenu then
		it("SHOULD keep the default card width and block focus escape when the menu-beside flag is off", function()
			setPairing(true, true, true)

			expect(recordedMinimumCardWidth).toBeNil()
			expect(recordedFocusEscape).toBe(false)
		end)
	end
end)
