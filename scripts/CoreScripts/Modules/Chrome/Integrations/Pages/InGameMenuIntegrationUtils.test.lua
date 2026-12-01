local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach

local Chrome = script:FindFirstAncestor("Chrome")

local MOCK_PAGES = {
	PlayersPage = { Page = { Name = "Players" } },
	GameSettingsPage = { Page = { Name = "GameSettings" } },
	TraversalHistoryPage = { Page = { Name = "TraversalHistoryPage" } },
	LeaveGamePage = { Page = { Name = "LeaveGamePage" } },
	ResetCharacterPage = { Page = { Name = "ResetCharacter" } },
}

local mockCurrentPageSignalListeners: { (string) -> () } = {}
local mockIsVisible = false
local mockSetVisibility = jest.fn()
local mockSwitchToPage = jest.fn()
local mockInviteToGame = jest.fn()
local mockReplaceWithWindowBesideSideSheet = jest.fn()
local mockCloseMenuShownBesideSideSheet = jest.fn()

jest.mock(Chrome.Parent.Settings.SettingsHub, function()
	local instance = table.clone(MOCK_PAGES) :: { [string]: any }
	instance.ReplaceWithWindowBesideSideSheet = function(_self)
		mockReplaceWithWindowBesideSideSheet()
	end
	return {
		CurrentPageSignal = {
			connect = function(_self, callback)
				table.insert(mockCurrentPageSignalListeners, callback)
				return { disconnect = function() end }
			end,
		},
		Instance = instance,
		GetVisibility = function(_self)
			return mockIsVisible
		end,
		SetVisibility = function(_self, ...)
			mockSetVisibility(...)
		end,
		SwitchToPage = function(_self, ...)
			mockSwitchToPage(...)
		end,
		InviteToGame = mockInviteToGame,
	}
end)

local mockCloseModal = jest.fn()
local mockIsGameModalOpen = jest.fn()
local mockWithButtonName = jest.fn()
local mockSideSheetVisible = false
local mockHasRoomBesideSideSheet = false

jest.mock(CorePackages.Workspace.Packages.InExperienceSideSheet, function()
	local actual = jest.requireActual(CorePackages.Workspace.Packages.InExperienceSideSheet)
	return {
		Flags = actual.Flags,
		getSideSheetVisibility = function()
			return mockSideSheetVisible
		end,
		getHasRoomForPeoplePage = function()
			return mockHasRoomBesideSideSheet
		end,
		doesMenuPageCloseSideSheet = actual.doesMenuPageCloseSideSheet,
		registerInGameMenuPeoplePageActions = {
			closeMenuShownBesideSideSheet = function()
				mockCloseMenuShownBesideSideSheet()
			end,
		},
	}
end)

jest.mock(CorePackages.Workspace.Packages.GameInvite, function()
	return {
		GameInviteModalManager = {
			isGameModalOpen = mockIsGameModalOpen,
			closeModal = mockCloseModal,
		},
		GameInviteAnalyticsManager = {
			withButtonName = mockWithButtonName,
			ButtonName = {
				SettingsHub = "settingsHub",
			},
		},
	}
end)

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)

local function fireCurrentPageSignal(pageName: string)
	for _, listener in ipairs(mockCurrentPageSignalListeners) do
		listener(pageName)
	end
end

describe("InGameMenuIntegrationUtils", function()
	beforeEach(function()
		mockCurrentPageSignalListeners = {}
		mockIsVisible = false
		mockSetVisibility:mockReset()
		mockSwitchToPage:mockReset()
		mockInviteToGame:mockReset()
		mockReplaceWithWindowBesideSideSheet:mockReset()
		mockCloseMenuShownBesideSideSheet:mockReset()
		mockCloseModal:mockReset()
		mockIsGameModalOpen:mockReset()
		mockWithButtonName:mockReset()
		mockIsGameModalOpen.mockReturnValue(false)
		mockSideSheetVisible = false
		mockHasRoomBesideSideSheet = false
	end)

	describe("createPageOpenSignal", function()
		it("SHOULD return false initially", function()
			local signal = InGameMenuIntegrationUtils.createPageOpenSignal("PlayersPage")
			expect(signal:get()).toBe(false)
		end)

		it("SHOULD return true when the matching page opens", function()
			local signal = InGameMenuIntegrationUtils.createPageOpenSignal("PlayersPage")
			task.wait()

			fireCurrentPageSignal("Players")
			expect(signal:get()).toBe(true)
		end)

		it("SHOULD return false when a different page opens", function()
			local signal = InGameMenuIntegrationUtils.createPageOpenSignal("PlayersPage")
			task.wait()

			fireCurrentPageSignal("GameSettings")
			expect(signal:get()).toBe(false)
		end)

		it("SHOULD transition from true to false when switching to another page", function()
			local signal = InGameMenuIntegrationUtils.createPageOpenSignal("PlayersPage")
			task.wait()

			fireCurrentPageSignal("Players")
			expect(signal:get()).toBe(true)

			fireCurrentPageSignal("GameSettings")
			expect(signal:get()).toBe(false)
		end)

		it("SHOULD resolve to false without erroring when pageKey is not in SettingsHub", function()
			local signal = InGameMenuIntegrationUtils.createPageOpenSignal("NonExistentPage")
			task.wait()

			expect(function()
				fireCurrentPageSignal("Players")
			end).never.toThrow()
			expect(signal:get()).toBe(false)
		end)
	end)

	describe("toggleIGMPage", function()
		it("SHOULD close the menu when visible and page is already open", function()
			mockIsVisible = true
			InGameMenuIntegrationUtils.toggleIGMPage("PlayersPage", true)
			expect(mockSetVisibility).toHaveBeenCalledWith(false)
		end)

		it("SHOULD switch to the page when visible but a different page is open", function()
			mockIsVisible = true
			InGameMenuIntegrationUtils.toggleIGMPage("PlayersPage", false)
			expect(mockSwitchToPage).toHaveBeenCalledWith(MOCK_PAGES.PlayersPage, true)
		end)

		if FFlagKeepSideSheetOpenBesideMenu then
			it(
				"SHOULD close the menu page and leave the sheet open when the open page is clicked beside the sheet",
				function()
					mockIsVisible = true
					mockSideSheetVisible = true
					mockHasRoomBesideSideSheet = true

					InGameMenuIntegrationUtils.toggleIGMPage("PlayersPage", true)

					expect(mockCloseMenuShownBesideSideSheet).toHaveBeenCalledTimes(1)
					expect(mockReplaceWithWindowBesideSideSheet).never.toHaveBeenCalled()
					expect(mockSetVisibility).never.toHaveBeenCalled()
					expect(mockSwitchToPage).never.toHaveBeenCalled()
				end
			)

			it("SHOULD replace the open page in place while the sheet has room beside it", function()
				mockIsVisible = true
				mockSideSheetVisible = true
				mockHasRoomBesideSideSheet = true

				InGameMenuIntegrationUtils.toggleIGMPage("GameSettingsPage", false)

				expect(mockSwitchToPage).toHaveBeenCalledWith(MOCK_PAGES.GameSettingsPage, true, nil, true)
			end)

			it("SHOULD keep the page slide when the sheet is open but there is no room beside it", function()
				mockIsVisible = true
				mockSideSheetVisible = true
				mockHasRoomBesideSideSheet = false

				InGameMenuIntegrationUtils.toggleIGMPage("GameSettingsPage", false)

				expect(mockSwitchToPage).toHaveBeenCalledWith(MOCK_PAGES.GameSettingsPage, true)
			end)

			it("SHOULD slide the menu open for a page that closes the sheet", function()
				mockIsVisible = false
				mockSideSheetVisible = true
				mockHasRoomBesideSideSheet = true

				InGameMenuIntegrationUtils.toggleIGMPage("LeaveGamePage", false)

				expect(mockSetVisibility).toHaveBeenCalledWith(true, false, MOCK_PAGES.LeaveGamePage)
			end)

			it("SHOULD slide to a page that closes the sheet when the menu is already open beside it", function()
				mockIsVisible = true
				mockSideSheetVisible = true
				mockHasRoomBesideSideSheet = true

				InGameMenuIntegrationUtils.toggleIGMPage("ResetCharacterPage", false)

				expect(mockSwitchToPage).toHaveBeenCalledWith(MOCK_PAGES.ResetCharacterPage, true)
			end)
		end

		it("SHOULD open the menu to the page when not visible", function()
			mockIsVisible = false
			InGameMenuIntegrationUtils.toggleIGMPage("PlayersPage", false)
			expect(mockSetVisibility).toHaveBeenCalledWith(true, false, MOCK_PAGES.PlayersPage)
		end)
	end)

	describe("toggleInviteFriendsPage", function()
		it("SHOULD close the invite modal when it is already open", function()
			mockIsGameModalOpen.mockReturnValue(true)

			InGameMenuIntegrationUtils.toggleInviteFriendsPage()

			expect(mockCloseModal).toHaveBeenCalledTimes(1)
			expect(mockInviteToGame).never.toHaveBeenCalled()
		end)

		it("SHOULD open invite when the modal is closed", function()
			InGameMenuIntegrationUtils.toggleInviteFriendsPage()

			expect(mockCloseModal).never.toHaveBeenCalled()
			expect(mockWithButtonName).toHaveBeenCalledWith(expect.any("table"), "settingsHub")
			expect(mockInviteToGame).toHaveBeenCalledTimes(1)
		end)
	end)
end)
