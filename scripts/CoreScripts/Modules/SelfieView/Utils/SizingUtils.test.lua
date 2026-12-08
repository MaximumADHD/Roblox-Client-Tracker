--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local SizingUtils = require(script.Parent.SizingUtils)

local MAX_HEIGHT = 285
local WIDTH_TO_HEIGHT = 188 / 285
local SMALL_TO_LARGE = 130 / 285

describe("SizingUtils.getSize", function()
	it("SHOULD cap the large window at its maximum height on tall screens", function()
		local size = SizingUtils.getSize(Vector2.new(1920, 1080), true)

		expect(size.Y).toBe(MAX_HEIGHT)
		expect(size.X).toBeCloseTo(MAX_HEIGHT * WIDTH_TO_HEIGHT, 3)
	end)

	it("SHOULD use 70% of a short screen's height for the large window", function()
		local size = SizingUtils.getSize(Vector2.new(800, 300), true)

		expect(size.Y).toBe(math.round(300 * 0.7))
	end)

	it("SHOULD shrink only the height for the small window and keep the width", function()
		local large = SizingUtils.getSize(Vector2.new(1920, 1080), true)
		local small = SizingUtils.getSize(Vector2.new(1920, 1080), false)

		expect(small.X).toBe(large.X)
		expect(small.Y).toBeCloseTo(large.Y * SMALL_TO_LARGE, 3)
	end)

	it("SHOULD return a zero size for a zero-sized screen", function()
		expect(SizingUtils.getSize(Vector2.zero, true)).toEqual(Vector2.zero)
	end)
end)
