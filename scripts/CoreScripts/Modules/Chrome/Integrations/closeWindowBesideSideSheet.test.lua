local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach

local SHOP_ID = "in_experience_shop"
local AVATAR_SWITCHER_ID = "avatar_switcher"

local toggleWindow = jest.fn()
local toggleSideSheet = jest.fn()
local setWindowShownBesideSideSheet = jest.fn()
local logSidesheetClosed = jest.fn()
local windowShownBesideSideSheet: string? = nil
local keepSideSheetOpenBesideMenu = true

jest.mock(Chrome.Service, function()
	return {
		toggleWindow = function(_self, windowId: string)
			toggleWindow(windowId)
		end,
	}
end)

jest.mock(CorePackages.Workspace.Packages.InExperienceSideSheet, function()
	return {
		Flags = {
			FFlagKeepSideSheetOpenBesideMenu = keepSideSheetOpenBesideMenu,
		},
		Analytics = {
			Source = {
				WindowClosed = "window_closed",
			},
		},
		getWindowShownBesideSideSheet = function()
			return windowShownBesideSideSheet
		end,
		setWindowShownBesideSideSheet = function(windowId: string?)
			setWindowShownBesideSideSheet(windowId)
			windowShownBesideSideSheet = windowId
		end,
		toggleSideSheet = function(visible: boolean)
			toggleSideSheet(visible)
		end,
		logSidesheetClosed = function(source: string)
			logSidesheetClosed(source)
		end,
	}
end)

local closeWindowBesideSideSheet = require(script.Parent.closeWindowBesideSideSheet)

describe("closeWindowBesideSideSheet", function()
	beforeEach(function()
		toggleWindow.mockClear()
		toggleSideSheet.mockClear()
		setWindowShownBesideSideSheet.mockClear()
		logSidesheetClosed.mockClear()
		windowShownBesideSideSheet = nil
		keepSideSheetOpenBesideMenu = true
	end)

	it("SHOULD close the side sheet when the window beside it closes", function()
		windowShownBesideSideSheet = SHOP_ID

		closeWindowBesideSideSheet(SHOP_ID)

		expect(setWindowShownBesideSideSheet).toHaveBeenCalledWith(nil)
		expect(toggleWindow).toHaveBeenCalledTimes(1)
		expect(toggleWindow).toHaveBeenCalledWith(SHOP_ID)
		expect(toggleSideSheet).toHaveBeenCalledTimes(1)
		expect(toggleSideSheet).toHaveBeenCalledWith(false)
		expect(logSidesheetClosed).toHaveBeenCalledTimes(1)
		expect(logSidesheetClosed).toHaveBeenCalledWith("window_closed")
	end)

	it("SHOULD clear the window before closing the sheet so the sheet cannot reopen it", function()
		windowShownBesideSideSheet = AVATAR_SWITCHER_ID
		local windowWhenSheetClosed: string? = AVATAR_SWITCHER_ID
		toggleSideSheet.mockImplementation(function()
			windowWhenSheetClosed = windowShownBesideSideSheet
		end)

		closeWindowBesideSideSheet(AVATAR_SWITCHER_ID)

		expect(windowWhenSheetClosed).toBeNil()
	end)

	it("SHOULD leave the side sheet open when a different window closes", function()
		windowShownBesideSideSheet = AVATAR_SWITCHER_ID

		closeWindowBesideSideSheet(SHOP_ID)

		expect(toggleWindow).toHaveBeenCalledWith(SHOP_ID)
		expect(toggleSideSheet).never.toHaveBeenCalled()
		expect(logSidesheetClosed).never.toHaveBeenCalled()
		expect(windowShownBesideSideSheet).toBe(AVATAR_SWITCHER_ID)
	end)

	it("SHOULD only close the window when the sheet is not showing one", function()
		closeWindowBesideSideSheet(SHOP_ID)

		expect(toggleWindow).toHaveBeenCalledWith(SHOP_ID)
		expect(toggleSideSheet).never.toHaveBeenCalled()
		expect(logSidesheetClosed).never.toHaveBeenCalled()
	end)
end)
