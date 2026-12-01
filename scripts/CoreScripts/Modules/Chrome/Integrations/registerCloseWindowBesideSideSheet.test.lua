local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach

local SideSheetConstants = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Constants
local IntegrationIds = SideSheetConstants.IntegrationIds

local SHOP_ID = "in_experience_shop"

local closeInviteModal = jest.fn()
local chatVisible = false
local setChatVisible = jest.fn()
local openState: { [string]: boolean } = {}
local registeredIntegrations: { [string]: {} } = {}
local integrationAvailable = true
local toggleWindow = jest.fn()
local setWindowShownBesideSideSheet = jest.fn()
local windowShownBesideSideSheet: string? = nil
local registeredClose: (() -> ())? = nil

jest.mock(CorePackages.Workspace.Packages.GameInvite, function()
	return {
		GameInviteModalManager = {
			closeModal = function()
				closeInviteModal()
			end,
		},
	}
end)

jest.mock(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal, function()
	return {
		getVisible = function()
			return chatVisible
		end,
		default = {
			setVisible = function(_self, visible: boolean)
				setChatVisible(visible)
			end,
		},
	}
end)

jest.mock(Chrome.Service, function()
	return {
		integrations = function()
			return registeredIntegrations
		end,
		isIntegrationValid = function()
			return integrationAvailable
		end,
		isWindowOpen = function(_self, windowId: string)
			assert(registeredIntegrations[windowId] ~= nil, "isWindowOpen errors for an unregistered id")
			return openState[windowId] == true
		end,
		toggleWindow = function(_self, windowId: string)
			toggleWindow(windowId)
		end,
	}
end)

jest.mock(CorePackages.Workspace.Packages.InExperienceSideSheet, function()
	return {
		Constants = SideSheetConstants,
		getWindowShownBesideSideSheet = function()
			return windowShownBesideSideSheet
		end,
		setWindowShownBesideSideSheet = function(windowId: string?)
			setWindowShownBesideSideSheet(windowId)
		end,
		registerInGameMenuPeoplePageActions = {
			registerCloseWindowShownBesideSideSheet = function(callback: () -> ())
				registeredClose = callback
			end,
		},
	}
end)

local registerCloseWindowBesideSideSheet = require(script.Parent.registerCloseWindowBesideSideSheet)

local function closeRegisteredWindow()
	local close = registeredClose
	assert(close, "Expected a close callback to be registered")
	close()
end

describe("registerCloseWindowBesideSideSheet", function()
	beforeEach(function()
		toggleWindow.mockClear()
		setWindowShownBesideSideSheet.mockClear()
		closeInviteModal.mockClear()
		setChatVisible.mockClear()
		chatVisible = false
		openState = {}
		registeredIntegrations = { [SHOP_ID] = {} }
		integrationAvailable = true
		windowShownBesideSideSheet = nil
		registeredClose = nil
		registerCloseWindowBesideSideSheet()
	end)

	it("SHOULD close the window shown beside the sheet", function()
		windowShownBesideSideSheet = SHOP_ID
		openState[SHOP_ID] = true

		closeRegisteredWindow()

		expect(toggleWindow).toHaveBeenCalledTimes(1)
		expect(toggleWindow).toHaveBeenCalledWith(SHOP_ID)
		expect(setWindowShownBesideSideSheet).toHaveBeenCalledWith(nil)
	end)

	it("SHOULD close a registered window beside the sheet even when its integration is unavailable", function()
		windowShownBesideSideSheet = SHOP_ID
		integrationAvailable = false
		openState[SHOP_ID] = true

		closeRegisteredWindow()

		expect(toggleWindow).toHaveBeenCalledTimes(1)
		expect(toggleWindow).toHaveBeenCalledWith(SHOP_ID)
		expect(setWindowShownBesideSideSheet).toHaveBeenCalledWith(nil)
	end)

	it("SHOULD release the claim without reopening a window that never opened", function()
		windowShownBesideSideSheet = SHOP_ID
		openState[SHOP_ID] = false

		closeRegisteredWindow()

		expect(toggleWindow).never.toHaveBeenCalled()
		expect(setWindowShownBesideSideSheet).toHaveBeenCalledWith(nil)
	end)

	it("SHOULD release the claim for a window that was never registered", function()
		windowShownBesideSideSheet = SHOP_ID
		registeredIntegrations[SHOP_ID] = nil

		closeRegisteredWindow()

		expect(toggleWindow).never.toHaveBeenCalled()
		expect(setWindowShownBesideSideSheet).toHaveBeenCalledWith(nil)
	end)

	it("SHOULD close Invite Friends when it was claimed beside the sheet", function()
		windowShownBesideSideSheet = IntegrationIds.InviteFriends

		closeRegisteredWindow()

		expect(closeInviteModal).toHaveBeenCalledTimes(1)
		expect(setWindowShownBesideSideSheet).toHaveBeenCalledWith(nil)
		expect(toggleWindow).never.toHaveBeenCalled()
	end)

	it("SHOULD close Friends Chat when it was claimed beside the sheet", function()
		windowShownBesideSideSheet = IntegrationIds.ConnectDropdown
		chatVisible = true

		closeRegisteredWindow()

		expect(setChatVisible).toHaveBeenCalledWith(false)
		expect(setWindowShownBesideSideSheet).toHaveBeenCalledWith(nil)
		expect(toggleWindow).never.toHaveBeenCalled()
	end)

	it("SHOULD do nothing when no window is beside the sheet", function()
		closeRegisteredWindow()

		expect(toggleWindow).never.toHaveBeenCalled()
		expect(setWindowShownBesideSideSheet).never.toHaveBeenCalled()
	end)
end)
