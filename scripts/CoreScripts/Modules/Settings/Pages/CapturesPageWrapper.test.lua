--!nonstrict
local CorePackages = game:GetService("CorePackages")

local ReactRoblox = require(CorePackages.Packages.ReactRoblox)

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local beforeAll = JestGlobals.beforeAll
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local mockLogUnsupportedFeatureShown = jest.fn()
jest.mock(CorePackages.Workspace.Packages.InExperienceCloudPlay, function()
	local mocked = table.clone(jest.requireActual(CorePackages.Workspace.Packages.InExperienceCloudPlay))
	mocked.CloudPlayTelemetry = {
		logUnsupportedFeatureShown = mockLogUnsupportedFeatureShown,
	}
	return mocked
end)

local CapturesPageWrapper = require(script.Parent.CapturesPageWrapper)

local function findByTestId(root: Instance, testId: string): Instance?
	for _, descendant in root:GetDescendants() do
		if descendant:HasTag(`data-testid={testId}`) then
			return descendant
		end
	end
	return nil
end

describe("CapturesPageWrapper", function()
	describe("ShowUnavailable", function()
		local hub = {}
		local baseDisplay = jest.fn()

		beforeAll(function()
			-- Stands in for the SettingsPageFactory Display, which needs a real hub.
			CapturesPageWrapper.Display = function(...)
				baseDisplay(...)
			end
			local pageViewClipper = Instance.new("Frame")
			ReactRoblox.act(function()
				CapturesPageWrapper:ShowUnavailable(hub, pageViewClipper)
			end)
		end)

		it("SHOULD connect the page to the hub", function()
			expect(CapturesPageWrapper.HubRef).toBe(hub)
		end)

		it("SHOULD render the Gallery unavailable message in the page", function()
			expect(findByTestId(CapturesPageWrapper.Page, "gallery-unavailable")).never.toBeNil()
		end)

		it("SHOULD keep the tab selectable", function()
			expect(CapturesPageWrapper.TabHeader.Interactable).toBe(true)
		end)

		describe("Display", function()
			beforeEach(function()
				mockLogUnsupportedFeatureShown.mockClear()
				baseDisplay.mockClear()
			end)

			it("SHOULD log the Gallery as an unsupported feature and still display the page", function()
				CapturesPageWrapper:Display()

				expect(mockLogUnsupportedFeatureShown).toHaveBeenCalledTimes(1)
				expect(mockLogUnsupportedFeatureShown).toHaveBeenCalledWith("gallery")
				expect(baseDisplay).toHaveBeenCalledTimes(1)
			end)

			it("SHOULD log each time the Gallery is displayed", function()
				CapturesPageWrapper:Display()
				CapturesPageWrapper:Display()

				expect(mockLogUnsupportedFeatureShown).toHaveBeenCalledTimes(2)
			end)
		end)
	end)
end)
