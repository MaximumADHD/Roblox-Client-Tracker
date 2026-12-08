local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local it = JestGlobals.it
local expect = JestGlobals.expect

local isEngineVersionAtLeast = require(script.Parent.IsVoiceDebugTabEngineVersionSupported).isEngineVersionAtLeast

it("should allow any version when the minimum is zero", function()
	expect(isEngineVersionAtLeast("0.700.0.7000000", 0)).toBe(true)
	expect(isEngineVersionAtLeast("", 0)).toBe(true)
end)

it("should allow versions at or above the minimum", function()
	expect(isEngineVersionAtLeast("0.700.0.7000000", 700)).toBe(true)
	expect(isEngineVersionAtLeast("0.701.0.7010000", 700)).toBe(true)
end)

it("should reject versions below the minimum", function()
	expect(isEngineVersionAtLeast("0.699.0.6990000", 700)).toBe(false)
end)

it("should reject unparseable versions when a minimum is set", function()
	expect(isEngineVersionAtLeast("", 700)).toBe(false)
	expect(isEngineVersionAtLeast("unknown", 700)).toBe(false)
end)
