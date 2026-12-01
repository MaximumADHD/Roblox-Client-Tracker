--!nonstrict
-- The integration registers itself at require time, so each scenario re-requires
-- it under `jest.isolateModules` with Cloud Play detection and the Captures policy mocked.

local Chrome = script:FindFirstAncestor("Chrome")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

local lastRegisterProps: any = nil
local forceUnavailable = jest.fn()
local setCoreGuiAvailability = jest.fn()
local mockSharedFlags = {
	FFlagEnableConsoleExpControls = true,
	FFlagUseUIOverlayForCloudPlay = true,
	FFlagAllowGrayUnsupportedFeatures = true,
}
local mockIsCloudClient = false
local mockEligibleForCaptures = true
local onToggleActivationFromChrome = jest.fn()
local showUnsupportedFeatureSnackbar = jest.fn()

jest.mock(Chrome.Service, function()
	return {
		AvailabilitySignal = {
			Available = "Available",
			Unavailable = "Unavailable",
		},
		register = function(_self, props)
			lastRegisterProps = props
			return {
				id = props.id,
				availability = { forceUnavailable = forceUnavailable },
			}
		end,
	}
end)

jest.mock(Chrome.ChromeShared.Service.ChromeUtils, function()
	return {
		MappedSignal = {
			new = function()
				return {}
			end,
		},
		setCoreGuiAvailability = setCoreGuiAvailability,
	}
end)

jest.mock(Chrome.Integrations.CommonIcon, function()
	return function()
		return nil
	end
end)

jest.mock(CorePackages.Workspace.Packages.SharedFlags, function()
	return mockSharedFlags
end)

jest.mock(CoreGui.RobloxGui.Modules.Captures.CapturesApp, function()
	return {
		onIsActiveChanged = {},
		getIsActive = function()
			return false
		end,
		onToggleActivationFromChrome = onToggleActivationFromChrome,
	}
end)

jest.mock(CorePackages.Workspace.Packages.CapturesInExperience, function()
	return {
		CapturesPolicy = {
			PolicyImplementation = {
				read = function()
					return {}
				end,
			},
			Mapper = function()
				return {
					eligibleForCapturesFeature = function()
						return mockEligibleForCaptures
					end,
				}
			end,
		},
	}
end)

jest.mock(CorePackages.Workspace.Packages.InExperienceCloudPlay, function()
	return setmetatable({
		getCloudClientService = function()
			return { IsCloudClient = mockIsCloudClient }
		end,
		showUnsupportedFeatureSnackbar = showUnsupportedFeatureSnackbar,
	}, { __index = jest.requireActual(CorePackages.Workspace.Packages.InExperienceCloudPlay) })
end)

local function loadIntegration(options: { isCloudClient: boolean, eligible: boolean })
	mockIsCloudClient = options.isCloudClient
	mockEligibleForCaptures = options.eligible
	lastRegisterProps = nil

	jest.isolateModules(function()
		require(script.Parent.CapturesEntrypoint)
	end)

	return lastRegisterProps
end

describe("CapturesEntrypoint integration", function()
	beforeEach(function()
		forceUnavailable.mockClear()
		setCoreGuiAvailability.mockClear()
		onToggleActivationFromChrome.mockClear()
		showUnsupportedFeatureSnackbar.mockClear()
	end)

	describe("WHEN FFlagUseUIOverlayForCloudPlay is enabled", function()
		it("SHOULD register a disabled Captures entry WHEN in Cloud Play", function()
			local props = loadIntegration({ isCloudClient = true, eligible = true })

			expect(props.isDisabled).toBe(true)
		end)

		it("SHOULD NOT hide Captures for policy WHEN in Cloud Play and ineligible", function()
			local props = loadIntegration({ isCloudClient = true, eligible = false })

			expect(forceUnavailable).never.toHaveBeenCalled()
			expect(props.isDisabled).toBe(true)
		end)

		it("SHOULD let the developer hide Captures with CoreGuiType.Captures WHEN in Cloud Play", function()
			local props = loadIntegration({ isCloudClient = true, eligible = true })

			expect(setCoreGuiAvailability).toHaveBeenCalledWith(
				expect.objectContaining({ id = props.id }),
				Enum.CoreGuiType.Captures
			)
		end)

		it("SHOULD show the unsupported snackbar WHEN the disabled entry is activated in Cloud Play", function()
			local props = loadIntegration({ isCloudClient = true, eligible = true })

			props.disabledActivated(props)

			expect(showUnsupportedFeatureSnackbar).toHaveBeenCalledTimes(1)
			expect(showUnsupportedFeatureSnackbar).toHaveBeenCalledWith("Captures")
			expect(onToggleActivationFromChrome).never.toHaveBeenCalled()
		end)

		it("SHOULD register an enabled Captures entry WHEN not in Cloud Play", function()
			local props = loadIntegration({ isCloudClient = false, eligible = true })

			expect(props.isDisabled).toBeNil()
			expect(props.disabledActivated).toBeNil()
			props.activated(props)
			expect(onToggleActivationFromChrome).toHaveBeenCalledTimes(1)
			expect(showUnsupportedFeatureSnackbar).never.toHaveBeenCalled()
		end)

		it("SHOULD hide Captures for policy WHEN not in Cloud Play and ineligible", function()
			loadIntegration({ isCloudClient = false, eligible = false })

			expect(forceUnavailable).toHaveBeenCalledTimes(1)
		end)
	end)
end)
