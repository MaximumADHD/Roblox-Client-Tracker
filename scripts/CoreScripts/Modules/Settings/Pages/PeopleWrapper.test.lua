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
local FFlagDeferPeoplePageContentsBesideSideSheet =
	InExperienceSideSheet.Flags.FFlagDeferPeoplePageContentsBesideSideSheet

local PeopleReactViewActual = jest.requireActual(CorePackages.Workspace.Packages.PeopleReactView)
local sideSheetMinimumCardWidth =
	PeopleReactViewActual.Constants.PEOPLEPAGE.PEOPLE_CARDS.SIDE_SHEET_MINIMUM_CARD_WIDTH

local recordedMinimumCardWidth: number? = nil
local recordedFocusEscape = false
local isProbeMounted = false
local isPlaceholderMounted = false

jest.mock(CorePackages.Workspace.Packages.PeopleReactView, function()
	local actual = jest.requireActual(CorePackages.Workspace.Packages.PeopleReactView)
	local React = require(CorePackages.Packages.React)

	local function PeopleProbe(props: { minimumCardWidth: number? })
		recordedFocusEscape = React.useContext(actual.SideSheetFocusContext)
		recordedMinimumCardWidth = props.minimumCardWidth
		React.useEffect(function()
			isProbeMounted = true
			return function()
				isProbeMounted = false
			end
		end, {})
		return React.createElement("Frame", {
			Name = "PeopleProbe",
		})
	end

	local function PlaceholderProbe()
		React.useEffect(function()
			isPlaceholderMounted = true
			return function()
				isPlaceholderMounted = false
			end
		end, {})
		return React.createElement("Frame", {
			Name = "PlaceholderProbe",
		})
	end

	return setmetatable({
		PeopleReactView = PeopleProbe,
		PeoplePagePlaceholder = PlaceholderProbe,
	}, { __index = actual })
end)

-- The React page is the one that reads the companion-menu signals.
local FFlagRefactorPeoplePage = require(RobloxGui.Modules.Settings.Flags.FFlagRefactorPeoplePage)
local describeWithReactPeoplePage = if FFlagRefactorPeoplePage() then describe else describe.skip

local peoplePage
local isolatedSettingsShowSignal
local isolatedReactRoblox
local isolatedSideSheet
local isolatedTestUtils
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

local function flushDeferredSignals()
	isolatedReactRoblox.act(function()
		task.defer(coroutine.running())
		coroutine.yield()
	end)
end

-- Closing the menu hides the page, so the next open mounts its contents from scratch.
local function reopenPeoplePage(sheetVisible: boolean, openedWithPeoplePage: boolean, menuBesideSheet: boolean)
	isolatedReactRoblox.act(function()
		isolatedSettingsShowSignal:fire(false)
	end)
	flushDeferredSignals()
	setPairing(sheetVisible, openedWithPeoplePage, menuBesideSheet)
	isolatedReactRoblox.act(function()
		peoplePage.Displayed:Fire()
	end)
	flushDeferredSignals()
end

-- Flag values resolve when PeopleWrapper is required, so a flag override must come before this runs.
local function loadPeoplePage()
	-- Drop any PeopleWrapper already loaded as the legacy page so this file gets the React page
	-- and the same React instance the probe renders with.
	jest.resetModules()
	local UIBlox = require(CorePackages.Packages.UIBlox)
	UIBlox.init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))
	isolatedReactRoblox = require(CorePackages.Packages.ReactRoblox)
	peoplePage = require(RobloxGui.Modules.Settings.Pages.PeopleWrapper)
	isolatedSettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
	isolatedSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
	isolatedTestUtils = require(CorePackages.Workspace.Packages.TestUtils)
	drawerStore = require(CorePackages.Workspace.Packages.Drawer).Stores.GetDrawerVisibleStore(false)

	peoplePage:SetHub({
		Shield = { Visible = false },
	})
	isolatedReactRoblox.act(function()
		peoplePage.Displayed:Fire()
	end)
end

local function destroyPeoplePage()
	if peoplePage then
		if peoplePage.Page then
			peoplePage.Page:Destroy()
		end
		if peoplePage.TabHeader then
			peoplePage.TabHeader:Destroy()
		end
	end
	peoplePage = nil
end

describeWithReactPeoplePage("PeopleWrapper side sheet pairing", function()
	beforeAll(loadPeoplePage)

	afterEach(function()
		if isolatedReactRoblox == nil or isolatedSideSheet == nil or drawerStore == nil then
			return
		end
		setPairing(false, false, false)
	end)

	afterAll(destroyPeoplePage)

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

	describe("opening beside the side sheet", function()
		if FFlagDeferPeoplePageContentsBesideSideSheet then
			it("SHOULD show a placeholder instead of the contents while the sheet slides in", function()
				reopenPeoplePage(true, true, false)

				expect(isPlaceholderMounted).toBe(true)
				expect(isProbeMounted).toBe(false)
			end)

			it("SHOULD mount the contents once the sheet has finished sliding", function()
				reopenPeoplePage(true, true, false)

				isolatedTestUtils.waitUntil(function()
					return isProbeMounted
				end, isolatedSideSheet.getSideSheetAnimationDuration() + 1)

				expect(isPlaceholderMounted).toBe(false)
				expect(isProbeMounted).toBe(true)
			end)

			it("SHOULD keep the placeholder up when the sheet starts closing mid-wait", function()
				reopenPeoplePage(true, true, false)

				setPairing(false, true, false)

				expect(isPlaceholderMounted).toBe(true)
				expect(isProbeMounted).toBe(false)
			end)

			it("SHOULD keep the placeholder up when the menu close clears the pairing mid-wait", function()
				reopenPeoplePage(true, true, false)

				setPairing(true, false, false)

				expect(isPlaceholderMounted).toBe(true)
				expect(isProbeMounted).toBe(false)
			end)

			it("SHOULD mount the contents right away when a stale pairing outlives the sheet", function()
				reopenPeoplePage(false, true, false)

				expect(isPlaceholderMounted).toBe(false)
				expect(isProbeMounted).toBe(true)
			end)

			it("SHOULD mount the contents right away when the menu opens beside an already-open sheet", function()
				reopenPeoplePage(true, false, true)

				expect(isPlaceholderMounted).toBe(false)
				expect(isProbeMounted).toBe(true)
			end)

			it("SHOULD mount the contents right away when the page opens without the sheet", function()
				reopenPeoplePage(false, false, false)

				expect(isPlaceholderMounted).toBe(false)
				expect(isProbeMounted).toBe(true)
			end)
		end
	end)

	describe("with the defer flag off", function()
		local sideSheetPackage = CorePackages.Workspace.Packages.InExperienceSideSheet

		beforeAll(function()
			destroyPeoplePage()
			-- The suite only runs with the flag on, and allOn ignores flag overrides, so swap the value instead.
			jest.doMock(sideSheetPackage, function()
				local actual = jest.requireActual(sideSheetPackage)
				local flagsWithDeferOff = setmetatable({
					FFlagDeferPeoplePageContentsBesideSideSheet = false,
				}, { __index = actual.Flags })
				return setmetatable({ Flags = flagsWithDeferOff }, { __index = actual })
			end)
			loadPeoplePage()
		end)

		afterAll(function()
			destroyPeoplePage()
			jest.unmock(sideSheetPackage)
		end)

		it("SHOULD mount the contents right away when the page opens beside the sheet", function()
			reopenPeoplePage(true, true, false)

			expect(isPlaceholderMounted).toBe(false)
			expect(isProbeMounted).toBe(true)
		end)
	end)
end)
