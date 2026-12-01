local Main = script.Parent.Parent.Parent.Parent
local canOpenInBrowser = require(script.Parent.canOpenInBrowser)

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

describe("canOpenInBrowser", function()
	local allowed = canOpenInBrowser.allowed

	it("should allow an external link only while editing and not in the play embed", function()
		expect(allowed(true, false)).toBe(true)
		expect(allowed(false, false)).toBe(false)
		expect(allowed(true, true)).toBe(false)
		expect(allowed(false, true)).toBe(false)
	end)
end)
