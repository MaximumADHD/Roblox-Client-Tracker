-- The wrapper reads the side sheet flag at module load, so each flag state re-requires it under
-- `jest.isolateModules`.

local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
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

local MAX_WINDOW_WIDTH = 844
local MAX_WINDOW_HEIGHT = 754

type Area = {
	position: Vector2,
	size: Vector2,
}

local AREA_BESIDE_SIDE_SHEET: Area = {
	position = Vector2.new(340, 20),
	size = Vector2.new(600, 500),
}

local requestSizeMock = jest.fn()
-- React needs real functions as components (a jest.fn is a callable table), so this records the
-- props by hand.
local shopContainerProps: { fullScreen: boolean }? = nil
local function ShopContainerStub(props)
	shopContainerProps = props
	return nil
end

jest.mock(Chrome.Service, function()
	return {
		toggleWindow = function() end,
	}
end)

-- The real Constants requires GetStyleTokens, which errors inside `jest.isolateModules` because
-- the UIBlox singleton isn't initialized there.
jest.mock(Chrome.ChromeShared.Unibar.Constants, function()
	return {
		IN_EXPERIENCE_SHOP_ID = "in_experience_shop",
	}
end)

-- Only used for its type; the tests pass their own window size.
jest.mock(Chrome.ChromeShared.Service.WindowSizeSignal, function()
	return {}
end)

jest.mock(CorePackages.Workspace.Packages.InExperienceShop, function()
	return {
		ShopContainer = ShopContainerStub,
	}
end)

local getCurrentArea, setCurrentArea = Signals.createSignal(nil :: Area?)

local function loadWrapper(keepOpenBesideMenu: boolean, area: Area?)
	local ShopChromeWrapper
	setCurrentArea(area)
	jest.isolateModules(function()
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
		jest.mock(CorePackages.Workspace.Packages.InExperienceSideSheet, function()
			return {
				Flags = {
					FFlagKeepSideSheetOpenBesideMenu = keepOpenBesideMenu,
				},
				getBesideSideSheetWindowArea = function(scope: (Signals.scope | false)?)
					return getCurrentArea(scope or false)
				end,
			}
		end)
		ShopChromeWrapper = require(script.Parent.ShopChromeWrapper)
	end)
	return ShopChromeWrapper
end

local function makeWindowSize()
	return {
		get = function()
			return UDim2.fromOffset(MAX_WINDOW_WIDTH, MAX_WINDOW_HEIGHT)
		end,
		connect = function()
			return { disconnect = function() end }
		end,
		requestSize = function(_self, width: number, height: number, ignoreConstraints: boolean?)
			requestSizeMock(width, height, ignoreConstraints)
		end,
	}
end

local function renderWrapper(keepOpenBesideMenu: boolean, area: Area?)
	local ShopChromeWrapper = loadWrapper(keepOpenBesideMenu, area)
	return ReactTestingLibrary.render(React.createElement(ShopChromeWrapper, {
		windowSize = makeWindowSize() :: any,
		maxWindowWidth = MAX_WINDOW_WIDTH,
		maxWindowHeight = MAX_WINDOW_HEIGHT,
	}))
end

describe("ShopChromeWrapper", function()
	beforeEach(function()
		requestSizeMock:mockClear()
		setCurrentArea(nil)
		shopContainerProps = nil
	end)

	afterEach(function()
		ReactTestingLibrary.cleanup()
	end)

	describe("beside the side sheet", function()
		it("should size the shop to the space beside the sheet", function()
			renderWrapper(true, AREA_BESIDE_SIDE_SHEET)

			expect(requestSizeMock).toHaveBeenLastCalledWith(600, 500, true)
		end)

		it("should resize the shop when the beside-the-sheet area changes", function()
			renderWrapper(true, AREA_BESIDE_SIDE_SHEET)

			ReactRoblox.act(function()
				setCurrentArea({ position = Vector2.new(400, 20), size = Vector2.new(540, 500) })
			end)

			expect(requestSizeMock).toHaveBeenLastCalledWith(540, 500, true)
		end)

		it("should keep the windowed shop layout beside the sheet", function()
			renderWrapper(true, AREA_BESIDE_SIDE_SHEET)

			assert(shopContainerProps, "Expected the shop to render")
			expect(shopContainerProps.fullScreen).toBe(false)
		end)

		it("should size the shop for the screen when the flag is off", function()
			renderWrapper(false, AREA_BESIDE_SIDE_SHEET)

			expect(requestSizeMock).toHaveBeenCalled()
			expect(requestSizeMock).never.toHaveBeenCalledWith(600, 500)
		end)

		it("should size the shop for the screen when there is no space beside the sheet", function()
			renderWrapper(true, nil)

			expect(requestSizeMock).toHaveBeenCalled()
			expect(requestSizeMock).never.toHaveBeenCalledWith(600, 500)
		end)
	end)
end)
