local ChromeShared = script:FindFirstAncestor("ChromeShared")

local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local FFlagKeepSideSheetOpenBesideMenu =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local ViewportUtil = require(ChromeShared.Service.ViewportUtil)
local WindowSizeSignal = require(ChromeShared.Service.WindowSizeSignal)

local REQUESTED_WIDTH = 10000
local REQUESTED_HEIGHT = 8000

describe("WindowSizeSignal", function()
	local previousMobile = false
	local previousScreenSize = Vector2.zero

	beforeEach(function()
		previousMobile = ViewportUtil.mobileDevice:get()
		previousScreenSize = ViewportUtil.screenSize:get()
		-- Landscape phone: the mobile clamp uses the landscape maximum, which is smaller than
		-- the rectangle a window beside the side sheet asks for.
		ViewportUtil.mobileDevice:set(true)
		ViewportUtil.screenSize:set(Vector2.new(900, 400))
	end)

	afterEach(function()
		ViewportUtil.mobileDevice:set(previousMobile)
		ViewportUtil.screenSize:set(previousScreenSize)
	end)

	if FFlagKeepSideSheetOpenBesideMenu then
		it("should keep a requested size that ignores the mobile Chrome clamp", function()
			local clamped = WindowSizeSignal.new(100, 100)
			clamped:requestSize(REQUESTED_WIDTH, REQUESTED_HEIGHT)

			local unconstrained = WindowSizeSignal.new(100, 100)
			unconstrained:requestSize(REQUESTED_WIDTH, REQUESTED_HEIGHT, true)

			expect(unconstrained:get().Width.Offset).toBe(REQUESTED_WIDTH)
			expect(unconstrained:get().Height.Offset).toBe(REQUESTED_HEIGHT)
			expect(clamped:get().Width.Offset).toBeLessThan(REQUESTED_WIDTH)
		end)

		it("should keep an unconstrained size when device constraints update", function()
			local signal = WindowSizeSignal.new(100, 100)
			signal:requestSize(REQUESTED_WIDTH, REQUESTED_HEIGHT, true)

			signal:updateConstraints()

			expect(signal:get().Width.Offset).toBe(REQUESTED_WIDTH)
			expect(signal:get().Height.Offset).toBe(REQUESTED_HEIGHT)
		end)

		it("should apply the mobile Chrome clamp again after a later request accepts it", function()
			local signal = WindowSizeSignal.new(100, 100)
			signal:requestSize(REQUESTED_WIDTH, REQUESTED_HEIGHT, true)
			signal:requestSize(REQUESTED_WIDTH, REQUESTED_HEIGHT)

			signal:updateConstraints()

			expect(signal:get().Width.Offset).toBeLessThan(REQUESTED_WIDTH)
			expect(signal:get().Height.Offset).toBeLessThan(REQUESTED_HEIGHT)
		end)
	else
		it("should keep the mobile Chrome clamp when a request asks to ignore it", function()
			local signal = WindowSizeSignal.new(100, 100)
			signal:requestSize(REQUESTED_WIDTH, REQUESTED_HEIGHT, true)

			expect(signal:get().Width.Offset).toBeLessThan(REQUESTED_WIDTH)
			expect(signal:get().Height.Offset).toBeLessThan(REQUESTED_HEIGHT)
		end)
	end
end)
