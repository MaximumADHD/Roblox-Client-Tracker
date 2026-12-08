-- The wrapper reads its flag and requires AvatarWorkshop at module load, so each flag state
-- re-requires it under `jest.isolateModules`.

local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Signals = require(CorePackages.Packages.Signals)
local ReactTestingLibrary = require(CorePackages.Packages.Dev.ReactTestingLibrary)

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local AVATAR_SWITCHER_ID = "avatar_switcher"

local toggleWindowMock = jest.fn()
-- React needs real functions as components (a jest.fn is a callable table), so these record their
-- renders by hand.
local avatarSwitcherContainerRenders = 0
local function AvatarSwitcherContainerStub()
	avatarSwitcherContainerRenders += 1
	return nil
end
local avatarWorkshopWindowProps: any = nil
local function AvatarWorkshopWindowStub(props)
	avatarWorkshopWindowProps = props
	return nil
end
local avatarWorkshopRequired = false

jest.mock(Chrome.Service, function()
	return {
		toggleWindow = toggleWindowMock,
	}
end)

-- The real Constants requires GetStyleTokens, which errors inside `jest.isolateModules` because
-- the UIBlox singleton isn't initialized there.
jest.mock(Chrome.ChromeShared.Unibar.Constants, function()
	return {
		AVATAR_SWITCHER_ID = AVATAR_SWITCHER_ID,
	}
end)

-- Only used for its type; the tests pass their own window size.
jest.mock(Chrome.ChromeShared.Service.WindowSizeSignal, function()
	return {}
end)

local getRespawnBehaviourMock = jest.fn()
local respawnBehaviourChangedEvent = Instance.new("BindableEvent")

jest.mock(RobloxGui.Modules.Settings.SettingsHub, function()
	return {
		GetRespawnBehaviour = getRespawnBehaviourMock,
		RespawnBehaviourChangedEvent = respawnBehaviourChangedEvent,
	}
end)

jest.mock(CorePackages.Workspace.Packages.AvatarSwitcher, function()
	return {
		Components = {
			AvatarSwitcherContainer = AvatarSwitcherContainerStub,
		},
	}
end)

jest.mock(CorePackages.Workspace.Packages.AvatarWorkshop, function()
	avatarWorkshopRequired = true
	return {
		Components = {
			AvatarWorkshopWindow = AvatarWorkshopWindowStub,
		},
	}
end)

type Area = {
	position: Vector2,
	size: Vector2,
}

type SideSheetOptions = {
	keepOpenBesideMenu: boolean,
	area: Area?,
}

local getCurrentArea, setCurrentArea = Signals.createSignal(nil :: Area?)

local function loadWrapper(workshopEnabled: boolean, sideSheet: SideSheetOptions?)
	local AvatarSwitcherChromeWrapper
	local resolvedSideSheet: SideSheetOptions = sideSheet or { keepOpenBesideMenu = false }
	setCurrentArea(resolvedSideSheet.area)
	jest.isolateModules(function()
		jest.mock(CorePackages.Workspace.Packages.InExperienceSideSheet, function()
			return {
				Flags = {
					FFlagKeepSideSheetOpenBesideMenu = resolvedSideSheet.keepOpenBesideMenu,
				},
				getBesideSideSheetWindowArea = function(scope: (Signals.scope | false)?)
					return getCurrentArea(scope or false)
				end,
			}
		end)
		jest.mock(CorePackages.Packages.Signals, function()
			return Signals
		end)
		-- The isolated wrapper must share the test's React, or its hooks run against a renderer-less copy.
		jest.mock(CorePackages.Packages.React, function()
			return React
		end)
		jest.mock(CorePackages.Packages.ReactUtils, function()
			return ReactUtils
		end)
		jest.mock(CorePackages.Packages.Foundation, function()
			return Foundation
		end)
		jest.mock(CorePackages.Workspace.Packages.SharedFlags, function()
			return {
				FFlagAvatarWorkshopReplacesAvatarSwitcher = workshopEnabled,
			}
		end)
		AvatarSwitcherChromeWrapper = require(script.Parent.AvatarSwitcherChromeWrapper)
	end)
	return AvatarSwitcherChromeWrapper
end

local requestSizeMock = jest.fn()

-- The wrapper only reads the window's size; requestSize records the request but leaves the size put.
local function makeWindowSize(width: number, height: number)
	return {
		get = function()
			return UDim2.fromOffset(width, height)
		end,
		connect = function()
			return { disconnect = function() end }
		end,
		requestSize = function(_self, requestedWidth: number, requestedHeight: number, ignoreConstraints: boolean?)
			requestSizeMock(requestedWidth, requestedHeight, ignoreConstraints)
		end,
	}
end

local function renderWrapper(workshopEnabled: boolean, width: number, height: number, sideSheet: SideSheetOptions?)
	local AvatarSwitcherChromeWrapper = loadWrapper(workshopEnabled, sideSheet)
	return ReactTestingLibrary.render(React.createElement(Foundation.FoundationProvider, {
		colorMode = Foundation.Enums.ColorMode.Dark,
	}, {
		Wrapper = React.createElement(AvatarSwitcherChromeWrapper, {
			windowSize = makeWindowSize(width, height) :: any,
			maxWindowWidth = width,
			maxWindowHeight = height,
		}),
	}))
end

describe("AvatarSwitcherChromeWrapper", function()
	beforeEach(function()
		toggleWindowMock:mockClear()
		requestSizeMock:mockClear()
		setCurrentArea(nil)
		avatarSwitcherContainerRenders = 0
		avatarWorkshopWindowProps = nil
		avatarWorkshopRequired = false
	end)

	afterEach(function()
		ReactTestingLibrary.cleanup()
	end)

	describe("with FFlagAvatarWorkshopReplacesAvatarSwitcher off", function()
		it("should render Avatar Switcher", function()
			renderWrapper(false, 400, 700)

			expect(avatarSwitcherContainerRenders).toBeGreaterThan(0)
			expect(avatarWorkshopWindowProps).toBeNil()
		end)

		it("should not load the AvatarWorkshop package", function()
			renderWrapper(false, 400, 700)

			expect(avatarWorkshopRequired).toBe(false)
		end)
	end)

	describe("with FFlagAvatarWorkshopReplacesAvatarSwitcher on", function()
		it("should render Avatar Workshop in place of Avatar Switcher", function()
			renderWrapper(true, 400, 700)

			expect(avatarWorkshopWindowProps).never.toBeNil()
			expect(avatarSwitcherContainerRenders).toBe(0)
		end)

		it("should lay Avatar Workshop out vertically in a tall window", function()
			renderWrapper(true, 400, 700)

			expect(avatarWorkshopWindowProps.verticalLayout).toBe(true)
		end)

		it("should lay Avatar Workshop out horizontally in a wide window", function()
			renderWrapper(true, 1000, 500)

			expect(avatarWorkshopWindowProps.verticalLayout).toBe(false)
		end)

		it("should toggle the Avatar Switcher window when Avatar Workshop closes", function()
			renderWrapper(true, 400, 700)

			avatarWorkshopWindowProps.onClose()

			expect(toggleWindowMock).toHaveBeenCalledTimes(1)
			expect(toggleWindowMock.mock.calls[1][2]).toBe(AVATAR_SWITCHER_ID)
		end)

		it("should give Avatar Workshop the experience's respawn behavior", function()
			renderWrapper(true, 400, 700)

			expect(avatarWorkshopWindowProps.getRespawnBehaviour).toBe(getRespawnBehaviourMock)
			expect(avatarWorkshopWindowProps.respawnBehaviorChangedEvent).toBe(respawnBehaviourChangedEvent)
		end)
	end)

	describe("beside the side sheet", function()
		local AREA_BESIDE_SIDE_SHEET = {
			position = Vector2.new(340, 20),
			size = Vector2.new(600, 500),
		}

		it("should size the window to the space beside the sheet", function()
			renderWrapper(false, 844, 754, {
				keepOpenBesideMenu = true,
				area = AREA_BESIDE_SIDE_SHEET,
			})

			expect(requestSizeMock).toHaveBeenLastCalledWith(600, 500, true)
		end)

		it("should resize the window when the beside-the-sheet area changes", function()
			renderWrapper(false, 844, 754, {
				keepOpenBesideMenu = true,
				area = AREA_BESIDE_SIDE_SHEET,
			})

			ReactRoblox.act(function()
				setCurrentArea({ position = Vector2.new(400, 20), size = Vector2.new(540, 500) })
			end)

			expect(requestSizeMock).toHaveBeenLastCalledWith(540, 500, true)
		end)

		it("should not size the window for the sheet when the flag is off", function()
			renderWrapper(false, 844, 754, {
				keepOpenBesideMenu = false,
				area = AREA_BESIDE_SIDE_SHEET,
			})

			expect(requestSizeMock).never.toHaveBeenCalledWith(600, 500)
		end)

		it("should size the window for the screen when there is no space beside the sheet", function()
			renderWrapper(false, 844, 754, {
				keepOpenBesideMenu = true,
				area = nil,
			})

			expect(requestSizeMock).never.toHaveBeenCalledWith(600, 500)
			expect(requestSizeMock).toHaveBeenCalled()
		end)
	end)
end)
