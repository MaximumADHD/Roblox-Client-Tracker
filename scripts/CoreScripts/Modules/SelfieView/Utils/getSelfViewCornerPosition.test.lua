--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local getSelfViewCornerPosition = require(script.Parent.getSelfViewCornerPosition)

local LAYOUT = {
	screenSize = Vector2.new(1000, 800),
	windowSize = UDim2.fromOffset(200, 300),
	topBarHeight = 50,
	screenSideOffset = 16,
	windowPadding = 12,
}

describe("getSelfViewCornerPosition", function()
	it.each({
		{ corner = "TopLeft", expected = UDim2.fromOffset(16, 12) },
		{ corner = "TopRight", expected = UDim2.fromOffset(1000 - (200 + 16), 12) },
		{ corner = "BottomLeft", expected = UDim2.fromOffset(16, 800 - (50 + 300 + 12)) },
		{ corner = "BottomRight", expected = UDim2.fromOffset(1000 - (200 + 16), 800 - (50 + 300 + 12)) },
	})("SHOULD pin the window to the $corner corner", function(row)
		expect(getSelfViewCornerPosition(Enum.SelfViewPosition[row.corner], LAYOUT)).toEqual(row.expected)
	end)

	it("SHOULD keep the window's position when no corner is requested", function()
		for _, position in Enum.SelfViewPosition:GetEnumItems() do
			local name = position.Name
			if name ~= "TopLeft" and name ~= "TopRight" and name ~= "BottomLeft" and name ~= "BottomRight" then
				expect(getSelfViewCornerPosition(position, LAYOUT)).toBeNil()
			end
		end
	end)

	it("SHOULD keep a right-aligned window fully on screen", function()
		local position = getSelfViewCornerPosition(Enum.SelfViewPosition.BottomRight, LAYOUT)

		expect(position.X.Offset + LAYOUT.windowSize.X.Offset).toBeLessThanOrEqual(LAYOUT.screenSize.X)
		expect(position.Y.Offset + LAYOUT.windowSize.Y.Offset).toBeLessThanOrEqual(LAYOUT.screenSize.Y)
	end)
end)
