local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local getRightAlignedWindowCloseLayout = require(script.Parent.getWindowCloseButtonLayout)

describe("getRightAlignedWindowCloseLayout", function()
	it("SHOULD pin the close button to the top-right corner and the expand button to the top-left", function()
		local layout = getRightAlignedWindowCloseLayout()

		expect(layout.close.anchorPoint).toBe(Vector2.new(1, 0))
		expect(layout.close.position).toBe(UDim2.fromScale(1, 0))
		expect(layout.expand.anchorPoint).toBe(Vector2.zero)
		expect(layout.expand.position).toBe(UDim2.fromScale(0, 0))
	end)
end)
