--!nonstrict
-- LeaveGame captures its copy flags at require time and builds either the React page or the
-- legacy page then. Each case loads a fresh copy so both implementations are covered.
-- FFlagPioneerLeaveLogsOut also depends on engine features the test engine does not report,
-- so the sweep cannot turn that branch on by itself.

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

-- requireActual runs before the mocks below are consulted, so these stay the test's single copies.
local React = jest.requireActual(CorePackages.Packages.React)
local ReactRoblox = jest.requireActual(CorePackages.Packages.ReactRoblox)
local ReactFocusNavigation = jest.requireActual(CorePackages.Packages.ReactFocusNavigation)
local Foundation = jest.requireActual(CorePackages.Packages.Foundation)
local Responsive = jest.requireActual(CorePackages.Workspace.Packages.Responsive)
local Localization = jest.requireActual(CorePackages.Workspace.Packages.Localization)
local InExperienceLocales = jest.requireActual(CorePackages.Workspace.Packages.InExperienceLocales)

local mockIsPioneer = false
local mockLeaveLogsOut = false
local logoutLabelEnabled = false
local mockLeaveExperienceWithReason = jest.fn()

jest.mock(CorePackages.Packages.React, function()
	return React
end)
jest.mock(CorePackages.Packages.ReactRoblox, function()
	return ReactRoblox
end)
jest.mock(CorePackages.Packages.ReactFocusNavigation, function()
	return ReactFocusNavigation
end)
jest.mock(CorePackages.Packages.Foundation, function()
	return Foundation
end)
jest.mock(CorePackages.Workspace.Packages.Responsive, function()
	return Responsive
end)
jest.mock(CorePackages.Workspace.Packages.Localization, function()
	return Localization
end)
jest.mock(CorePackages.Workspace.Packages.InExperienceLocales, function()
	return InExperienceLocales
end)

jest.mock(CorePackages.Workspace.Packages.PioneerUtils, function()
	local actual = jest.requireActual(CorePackages.Workspace.Packages.PioneerUtils)
	return setmetatable({
		isPioneerLaunch = function()
			return mockIsPioneer
		end,
	}, { __index = actual })
end)

jest.mock(CorePackages.Workspace.Packages.SharedFlags, function()
	local actual = jest.requireActual(CorePackages.Workspace.Packages.SharedFlags)
	return setmetatable({}, {
		__index = function(_, key)
			if key == "FFlagPioneerLeaveLogsOut" then
				return mockLeaveLogsOut
			end
			return actual[key]
		end,
	})
end)

-- The logout branch leaves through ExperienceService instead of shutting down the test DataModel.
jest.mock(CorePackages.Workspace.Packages.ExperienceService, function()
	local actual = jest.requireActual(CorePackages.Workspace.Packages.ExperienceService)
	return setmetatable({
		ExperienceService = setmetatable({
			LeaveExperienceWithReason = function(_self, reason)
				mockLeaveExperienceWithReason(reason)
			end,
		}, { __index = actual.ExperienceService }),
	}, { __index = actual })
end)

jest.mock(CorePackages.Workspace.Packages.InExperienceSideSheet, function()
	local actual = jest.requireActual(CorePackages.Workspace.Packages.InExperienceSideSheet)
	return setmetatable({
		Flags = setmetatable({}, {
			__index = function(_, key)
				if key == "FFlagPioneerLogoutButtonLabel" then
					return logoutLabelEnabled
				end
				return actual.Flags[key]
			end,
		}),
	}, { __index = actual })
end)

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local RTL = require(CorePackages.Packages.Dev.ReactTestingLibrary)
local waitForEvents = require(CorePackages.Workspace.Packages.TestUtils).DeferredLuaHelpers.waitForEvents
local FFlagLeaveGameButtonKeepsFocusWhileLeaving =
	require(RobloxGui.Modules.Settings.Flags.FFlagLeaveGameButtonKeepsFocusWhileLeaving)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local InGameMenuConstants = require(RobloxGui.Modules.InGameMenu.Resources.Constants)
local SideSheetLocalizationKeys =
	require(CorePackages.Workspace.Packages.InExperienceSideSheet).Constants.LocalizationKeys

local LEAVE_CONFIRMATION = RobloxTranslator:FormatByKey(InGameMenuConstants.ConfirmLeaveGameLocalizedKey)
local LEAVE_BUTTON = RobloxTranslator:FormatByKey(InGameMenuConstants.LeaveGameLocalizedKey)
local LOGOUT_CONFIRMATION = RobloxTranslator:FormatByKey(SideSheetLocalizationKeys.LogoutConfirmation)
local LOGOUT_BUTTON = RobloxTranslator:FormatByKey(SideSheetLocalizationKeys.LogoutButton)
-- The legacy button's flag-off arm is the literal master used, not a translated key.
local LEGACY_LEAVE_BUTTON = "Leave"
local LEAVE_BUTTON_TEST_ID = "--leave-game-page-button-leave"
local LEAVE_BUTTON_SPINNER_TEST_ID = LEAVE_BUTTON_TEST_ID .. "--spinner"
local DONT_LEAVE_BUTTON_TEST_ID = "--leave-game-page-button-dont-leave"
local GAMEPAD_DEVICE_ID = 1
-- More than the render frames leaveGame waits before it leaves.
local LEAVE_RENDER_FRAMES = 5

local activeCleanup: (() -> ())? = nil

local function readText(parent: Instance, childName: string): string
	local child = parent:FindFirstChild(childName)
	assert(child ~= nil and child:IsA("TextLabel"), childName .. " should be a TextLabel")
	return child.Text
end

local function expectRenderedText(root: Instance, text: string)
	local match = nil
	for _, descendant in root:GetDescendants() do
		if descendant:IsA("TextLabel") and descendant.Text == text then
			match = descendant
			break
		end
	end
	expect(match).never.toBeNil()
end

local function loadLeavePage(refactorButtons: boolean, logoutLabel: boolean)
	mockIsPioneer = true
	mockLeaveLogsOut = true
	logoutLabelEnabled = logoutLabel

	local page
	jest.isolateModules(function()
		jest.mock(RobloxGui.Modules.Settings.Flags.FFlagRefactorMenuConfirmationButtons, function()
			return refactorButtons
		end)
		-- Isolation loads a new UIBlox. Theme reads it while LeaveGame is required.
		local UIBlox = require(CorePackages.Packages.UIBlox)
		UIBlox.init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))
		page = require(RobloxGui.Modules.Settings.Pages.LeaveGame)
	end)

	local screenGui = nil
	if refactorButtons then
		expect(page.RenderPage).never.toBeNil()
		-- The leave button focuses itself on mount, which GuiService only allows under PlayerGui.
		screenGui = Instance.new("ScreenGui")
		screenGui.Name = "LeaveGameTestGui"
		local localPlayer = game:GetService("Players").LocalPlayer
		assert(localPlayer, "LocalPlayer must exist for the leave button focus mount")
		screenGui.Parent = localPlayer:WaitForChild("PlayerGui")
		page.Page.Parent = screenGui
		ReactRoblox.act(function()
			page.RenderPage()
		end)
	else
		expect(page.LeaveGameButton).never.toBeNil()
	end

	activeCleanup = function()
		if page.PageRoot then
			page.PageRoot:unmount()
		end
		if page.Page then
			page.Page:Destroy()
		end
		if page.TabHeader then
			page.TabHeader:Destroy()
		end
		if screenGui then
			screenGui:Destroy()
		end
	end

	return page
end

local function cleanUpLeavePage()
	if activeCleanup then
		activeCleanup()
		activeCleanup = nil
	end
	mockIsPioneer = false
	mockLeaveLogsOut = false
	logoutLabelEnabled = false
end

describe("Settings LeaveGame pioneer logout copy", function()
	afterEach(cleanUpLeavePage)

	describe("the React leave page", function()
		it("SHOULD show logout confirmation and button copy WHEN the logout label is on", function()
			local page = loadLeavePage(true, true)

			expectRenderedText(page.Page, LOGOUT_CONFIRMATION)
			expectRenderedText(page.Page, LOGOUT_BUTTON)
		end)

		it("SHOULD keep leave confirmation and button copy WHEN the logout label is off", function()
			local page = loadLeavePage(true, false)

			expectRenderedText(page.Page, LEAVE_CONFIRMATION)
			expectRenderedText(page.Page, LEAVE_BUTTON)
		end)
	end)

	describe("the legacy leave page", function()
		it("SHOULD show logout confirmation and button copy WHEN the logout label is on", function()
			local page = loadLeavePage(false, true)

			expect(readText(page.Page, "LeaveGameText")).toBe(LOGOUT_CONFIRMATION)
			expect(readText(page.LeaveGameButton, "LeaveGameTextLabel")).toBe(LOGOUT_BUTTON)
		end)

		it("SHOULD keep leave confirmation and the Leave button WHEN the logout label is off", function()
			local page = loadLeavePage(false, false)

			expect(readText(page.Page, "LeaveGameText")).toBe(LEAVE_CONFIRMATION)
			expect(readText(page.LeaveGameButton, "LeaveGameTextLabel")).toBe(LEGACY_LEAVE_BUTTON)
		end)
	end)
end)

describe("Settings LeaveGame React leave button activation", function()
	local releaseLeave: BindableEvent? = nil

	afterEach(function()
		if releaseLeave then
			releaseLeave:Fire()
			waitForEvents.act()
			releaseLeave:Destroy()
			releaseLeave = nil
		end
		cleanUpLeavePage()
		GuiService.SelectedCoreObject = nil
		VirtualInputManager:HandleGamepadDisconnect(GAMEPAD_DEVICE_ID)
		VirtualInputManager:WaitForInputEventsProcessed()
		mockLeaveExperienceWithReason.mockReset()
	end)

	-- Keeps the leave in progress until the test ends, as when the app has not closed the experience yet.
	local function holdLeave()
		local release = Instance.new("BindableEvent")
		releaseLeave = release
		mockLeaveExperienceWithReason.mockImplementation(function()
			release.Event:Wait()
		end)
	end

	local function waitForRenderFrames(count: number)
		for _ = 1, count do
			RunService.RenderStepped:Wait()
		end
	end

	local function pressGamepadButton(button: Enum.KeyCode)
		VirtualInputManager:HandleGamepadButtonInput(GAMEPAD_DEVICE_ID, button, 1)
		VirtualInputManager:HandleGamepadButtonInput(GAMEPAD_DEVICE_ID, button, 0)
		VirtualInputManager:WaitForInputEventsProcessed()
	end

	-- The gamepad press activates the selected button like a TV remote does. A mouse click would
	-- miss the button when another test file leaves an overlay in CoreGui.
	local function activateLeaveButton(): Instance
		VirtualInputManager:HandleGamepadConnect(GAMEPAD_DEVICE_ID)
		-- Make the gamepad the last input before the page mounts, as on a TV. Otherwise the input
		-- change on activation makes the page focus the Leave button again.
		pressGamepadButton(Enum.KeyCode.ButtonL3)
		local page = loadLeavePage(true, true)
		local leaveButton = RTL.within(page.Page).getByTestId(LEAVE_BUTTON_TEST_ID)
		expect(GuiService.SelectedCoreObject).toBe(leaveButton)

		pressGamepadButton(Enum.KeyCode.ButtonA)
		RTL.waitFor(function()
			expect(mockLeaveExperienceWithReason).toHaveBeenCalledWith("Logout")
		end):expect()
		waitForEvents.act()

		return leaveButton
	end

	if FFlagLeaveGameButtonKeepsFocusWhileLeaving then
		it("SHOULD keep the Leave button selected WHEN Leave is activated", function()
			local leaveButton = activateLeaveButton()

			expect(GuiService.SelectedCoreObject).toBe(leaveButton)
		end)

		it("SHOULD show the Leave button loading WHILE the leave is in progress", function()
			holdLeave()
			local leaveButton = activateLeaveButton()

			expect(RTL.within(leaveButton).getByTestId(LEAVE_BUTTON_SPINNER_TEST_ID)).never.toBeNil()
		end)

		it("SHOULD stop loading and leave again WHEN the leave returns and Leave is pressed again", function()
			local leaveButton = activateLeaveButton()

			expect(RTL.within(leaveButton).queryByTestId(LEAVE_BUTTON_SPINNER_TEST_ID)).toBeNil()
			expect(GuiService.SelectedCoreObject).toBe(leaveButton)

			pressGamepadButton(Enum.KeyCode.ButtonA)
			RTL.waitFor(function()
				expect(mockLeaveExperienceWithReason).toHaveBeenCalledTimes(2)
			end):expect()
		end)
	else
		it("SHOULD clear the selection WHEN Leave is activated", function()
			activateLeaveButton()

			expect(GuiService.SelectedCoreObject).toBeNil()
		end)

		it("SHOULD not show the Leave button loading WHILE the leave is in progress", function()
			holdLeave()
			local leaveButton = activateLeaveButton()

			expect(RTL.within(leaveButton).queryByTestId(LEAVE_BUTTON_SPINNER_TEST_ID)).toBeNil()
		end)
	end

	it("SHOULD not leave again WHEN Leave is pressed again while the leave is in progress", function()
		holdLeave()
		activateLeaveButton()

		pressGamepadButton(Enum.KeyCode.ButtonA)
		waitForRenderFrames(LEAVE_RENDER_FRAMES)

		expect(mockLeaveExperienceWithReason).toHaveBeenCalledTimes(1)
	end)
end)

-- The leave shortcut calls ShowLeaving when it leaves from this page.
describe("Settings LeaveGame React page ShowLeaving", function()
	afterEach(function()
		cleanUpLeavePage()
		GuiService.SelectedCoreObject = nil
	end)

	if FFlagLeaveGameButtonKeepsFocusWhileLeaving then
		it("SHOULD focus the Leave button and show it loading WHEN the page shows leaving", function()
			local page = loadLeavePage(true, true)
			local leaveButton = RTL.within(page.Page).getByTestId(LEAVE_BUTTON_TEST_ID)
			local dontLeaveButton = RTL.within(page.Page).getByTestId(DONT_LEAVE_BUTTON_TEST_ID)
			GuiService.SelectedCoreObject = dontLeaveButton
			expect(GuiService.SelectedCoreObject).toBe(dontLeaveButton)

			ReactRoblox.act(function()
				page.ShowLeaving(true)
			end)

			expect(GuiService.SelectedCoreObject).toBe(leaveButton)
			expect(RTL.within(leaveButton).getByTestId(LEAVE_BUTTON_SPINNER_TEST_ID)).never.toBeNil()
		end)

		it("SHOULD stop loading and keep the Leave button focused WHEN the page stops showing leaving", function()
			local page = loadLeavePage(true, true)
			local leaveButton = RTL.within(page.Page).getByTestId(LEAVE_BUTTON_TEST_ID)
			ReactRoblox.act(function()
				page.ShowLeaving(true)
			end)

			ReactRoblox.act(function()
				page.ShowLeaving(false)
			end)

			expect(GuiService.SelectedCoreObject).toBe(leaveButton)
			expect(RTL.within(leaveButton).queryByTestId(LEAVE_BUTTON_SPINNER_TEST_ID)).toBeNil()
		end)

		it("SHOULD stop offering ShowLeaving WHEN the page unmounts", function()
			local page = loadLeavePage(true, true)
			expect(page.ShowLeaving).never.toBeNil()

			ReactRoblox.act(function()
				page.UnmountPage()
			end)

			expect(page.ShowLeaving).toBeNil()
		end)
	else
		it("SHOULD not offer ShowLeaving WHEN the page renders", function()
			local page = loadLeavePage(true, true)

			expect(page.ShowLeaving).toBeNil()
		end)
	end
end)
