local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local ChromeShared = script:FindFirstAncestor("ChromeShared")

local mockShortcuts: { [string]: any } = {}
jest.mock(ChromeShared.Service, function()
	local actual = jest.requireActual(ChromeShared.Service)
	return setmetatable({
		registerShortcut = function(_self, shortcut)
			mockShortcuts[shortcut.id] = shortcut
		end,
		configureShortcutBar = function() end,
	}, { __index = actual })
end)

local mockLeavePage: { ShowLeaving: ((isLeaving: boolean) -> boolean)? } = {}
jest.mock(RobloxGui.Modules.Settings.SettingsHub, function()
	return {
		-- RespawnUtils, which ConfigureShortcuts requires, connects to this when it loads.
		CurrentPageSignal = {
			connect = function()
				return { disconnect = function() end }
			end,
		},
		GetVisibility = function()
			return true
		end,
		Instance = {
			LeaveGamePage = mockLeavePage,
			Pages = { CurrentPage = mockLeavePage },
		},
	}
end)

local mockIsPioneer = false
jest.mock(CorePackages.Workspace.Packages.PioneerUtils, function()
	local actual = jest.requireActual(CorePackages.Workspace.Packages.PioneerUtils)
	return setmetatable({
		isPioneerLaunch = function()
			return mockIsPioneer
		end,
	}, { __index = actual })
end)

local mockLeaveGame = jest.fn()
local mockLastLeaveProps: { [string]: unknown }? = nil
jest.mock(RobloxGui.Modules.Settings.leaveGame, function()
	return function(publishSurveyMessage: boolean, props: { [string]: unknown }?)
		mockLastLeaveProps = props
		mockLeaveGame(publishSurveyMessage)
	end
end)

local FFlagLeaveGameButtonKeepsFocusWhileLeaving =
	require(RobloxGui.Modules.Settings.Flags.FFlagLeaveGameButtonKeepsFocusWhileLeaving)
local FFlagPioneerLeaveLogsOut = require(CorePackages.Workspace.Packages.SharedFlags).FFlagPioneerLeaveLogsOut
local configureShortcuts = require(script.Parent.ConfigureShortcuts)

local function getLeaveProps(): { [string]: unknown }?
	expect(mockLeaveGame).toHaveBeenCalledTimes(1)
	return mockLastLeaveProps
end

describe("ConfigureShortcuts leave shortcut on the leave page", function()
	local mockShowLeaving

	beforeEach(function()
		configureShortcuts()
		mockShowLeaving = jest.fn().mockReturnValue(true)
		mockLeavePage.ShowLeaving = mockShowLeaving
	end)

	afterEach(function()
		mockLeavePage.ShowLeaving = nil
		mockIsPioneer = false
		mockLeaveGame.mockClear()
		mockLastLeaveProps = nil
		table.clear(mockShortcuts)
	end)

	if FFlagLeaveGameButtonKeepsFocusWhileLeaving then
		it("SHOULD show the Leave button leaving and keep its selection WHEN X is pressed", function()
			mockShortcuts.leave.activated()

			expect(mockShowLeaving).toHaveBeenCalledTimes(1)
			expect(mockShowLeaving).toHaveBeenCalledWith(true)
			local leaveProps = getLeaveProps()
			assert(leaveProps, "leaveGame should get props")
			expect(leaveProps.keepSelection).toBe(true)
		end)

		if FFlagPioneerLeaveLogsOut then
			it("SHOULD stop showing leaving WHEN the logout leave returns", function()
				mockIsPioneer = true

				mockShortcuts.leave.activated()

				local leaveProps = getLeaveProps()
				assert(leaveProps, "leaveGame should get props")
				expect(leaveProps.leaveReason).toBe("Logout")
				expect(leaveProps.keepSelection).toBe(true)
				expect(mockShowLeaving).toHaveBeenCalledTimes(2)
				expect(mockShowLeaving).toHaveBeenNthCalledWith(1, true)
				expect(mockShowLeaving).toHaveBeenNthCalledWith(2, false)
			end)
		end

		it("SHOULD not leave again WHEN the leave page is already leaving", function()
			mockShowLeaving.mockReturnValue(false)

			mockShortcuts.leave.activated()

			expect(mockShowLeaving).toHaveBeenCalledWith(true)
			expect(mockLeaveGame).never.toHaveBeenCalled()
		end)

		it("SHOULD not keep the selection WHEN the leave page cannot show leaving", function()
			mockLeavePage.ShowLeaving = nil

			mockShortcuts.leave.activated()

			local leaveProps = getLeaveProps()
			expect(if leaveProps then leaveProps.keepSelection else nil).toBeNil()
		end)
	else
		it("SHOULD leave without showing leaving WHEN X is pressed", function()
			mockShortcuts.leave.activated()

			expect(mockShowLeaving).never.toHaveBeenCalled()
			local leaveProps = getLeaveProps()
			expect(if leaveProps then leaveProps.keepSelection else nil).toBeNil()
		end)

		if FFlagPioneerLeaveLogsOut then
			it("SHOULD log out without showing leaving WHEN X is pressed", function()
				mockIsPioneer = true

				mockShortcuts.leave.activated()

				expect(mockShowLeaving).never.toHaveBeenCalled()
				local leaveProps = getLeaveProps()
				assert(leaveProps, "leaveGame should get props")
				expect(leaveProps.leaveReason).toBe("Logout")
				expect(leaveProps.keepSelection).toBeNil()
			end)
		end
	end
end)
