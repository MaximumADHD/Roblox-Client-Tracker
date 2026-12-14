local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local IsFlatVRPresentation = require(script.Parent.IsFlatVRPresentation)

local function isFlat(vrSessionActive: boolean, vrEnabled: boolean): boolean
	return IsFlatVRPresentation({ VRSessionActive = vrSessionActive, VREnabled = vrEnabled } :: any)
end

describe("IsFlatVRPresentation", function()
	it("reports an active session whose stereo VREnabled is off", function()
		expect(isFlat(true, false)).toBe(true)
	end)

	it("is false for a stereo session", function()
		expect(isFlat(true, true)).toBe(false)
	end)

	it("is false without a VR session", function()
		expect(isFlat(false, false)).toBe(false)
	end)

	it("is false without a VRService", function()
		expect(IsFlatVRPresentation(nil)).toBe(false)
	end)
end)
