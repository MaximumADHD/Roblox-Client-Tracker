local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local sideSheetSystemScrimPolicy = require(script.Parent.sideSheetSystemScrimPolicy)

describe("shouldShowSystemScrim", function()
	it("SHOULD be false when no backdrop is up", function()
		expect(sideSheetSystemScrimPolicy.shouldShowSystemScrim(false, false, false)).toBe(false)
	end)

	it("SHOULD be true when the shield is visible", function()
		expect(sideSheetSystemScrimPolicy.shouldShowSystemScrim(true, false, false)).toBe(true)
	end)

	it("SHOULD be true when only the side sheet dim is held, such as a window beside the sheet", function()
		expect(sideSheetSystemScrimPolicy.shouldShowSystemScrim(false, true, false)).toBe(true)
	end)

	it("SHOULD be true when only the dim outlives the sheet for a standalone chat", function()
		expect(sideSheetSystemScrimPolicy.shouldShowSystemScrim(false, false, true)).toBe(true)
	end)

	it("SHOULD be true when every backdrop is up", function()
		expect(sideSheetSystemScrimPolicy.shouldShowSystemScrim(true, true, true)).toBe(true)
	end)
end)

describe("getScrimTapAction", function()
	it("SHOULD resume when the menu is open, so the menu close handles the sheet", function()
		expect(sideSheetSystemScrimPolicy.getScrimTapAction(true, true, false)).toBe("Resume")
		expect(sideSheetSystemScrimPolicy.getScrimTapAction(true, false, false)).toBe("Resume")
		expect(sideSheetSystemScrimPolicy.getScrimTapAction(true, false, true)).toBe("Resume")
	end)

	it("SHOULD close the side sheet when the dim is held and no menu is open", function()
		expect(sideSheetSystemScrimPolicy.getScrimTapAction(false, true, false)).toBe("CloseSideSheet")
	end)

	it("SHOULD close the side sheet before the chat when both are up with no menu", function()
		expect(sideSheetSystemScrimPolicy.getScrimTapAction(false, true, true)).toBe("CloseSideSheet")
	end)

	it("SHOULD close the standalone chat when only the chat keeps the dim up", function()
		expect(sideSheetSystemScrimPolicy.getScrimTapAction(false, false, true)).toBe("CloseStandaloneChat")
	end)

	it("SHOULD ignore a tap with no menu and nothing to dismiss, such as during the menu close tween", function()
		expect(sideSheetSystemScrimPolicy.getScrimTapAction(false, false, false)).toBe("Ignore")
	end)
end)
