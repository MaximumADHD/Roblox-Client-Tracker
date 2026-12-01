local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

local FFlagEnablePioneerIGMAccountSection = require(script.Parent.FFlagEnablePioneerIGMAccountSection)
local isPioneerIGMAccountSectionEnabled = require(script.Parent.isPioneerIGMAccountSectionEnabled)

describe("isPioneerIGMAccountSectionEnabled", function()
	if FFlagEnablePioneerIGMAccountSection then
		it("SHOULD be true in a Pioneer launch", function()
			expect(isPioneerIGMAccountSectionEnabled(function()
				return true
			end)).toBe(true)
		end)

		it("SHOULD be false outside a Pioneer launch", function()
			expect(isPioneerIGMAccountSectionEnabled(function()
				return false
			end)).toBe(false)
		end)
	else
		it("SHOULD be false even in a Pioneer launch", function()
			local isPioneerLaunch = jest.fn().mockReturnValue(true)

			expect(isPioneerIGMAccountSectionEnabled(isPioneerLaunch)).toBe(false)
			expect(isPioneerLaunch).never.toHaveBeenCalled()
		end)
	end
end)
