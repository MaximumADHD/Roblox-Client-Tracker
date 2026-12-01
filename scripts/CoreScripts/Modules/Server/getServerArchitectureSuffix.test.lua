local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it

local getServerArchitectureSuffix = require(script.Parent.getServerArchitectureSuffix)

local function makeRunService(getRobloxArchitecture)
	return {
		GetRobloxArchitecture = getRobloxArchitecture,
	} :: any
end

describe("getServerArchitectureSuffix", function()
	it("prefixes the architecture with a slash", function()
		expect(getServerArchitectureSuffix(makeRunService(function()
			return "arm64"
		end))).toBe("/arm64")
		expect(getServerArchitectureSuffix(makeRunService(function()
			return "x86_64"
		end))).toBe("/x86_64")
	end)

	it("returns an empty string when the engine has no GetRobloxArchitecture", function()
		expect(getServerArchitectureSuffix(makeRunService(nil))).toBe("")
	end)

	it("returns an empty string when GetRobloxArchitecture errors", function()
		expect(getServerArchitectureSuffix(makeRunService(function()
			error("not allowed")
		end))).toBe("")
	end)

	it("returns an empty string when GetRobloxArchitecture returns a non-string", function()
		expect(getServerArchitectureSuffix(makeRunService(function()
			return nil
		end))).toBe("")
		expect(getServerArchitectureSuffix(makeRunService(function()
			return 64
		end))).toBe("")
	end)

	it("returns an empty string when the architecture is empty", function()
		expect(getServerArchitectureSuffix(makeRunService(function()
			return ""
		end))).toBe("")
	end)
end)
