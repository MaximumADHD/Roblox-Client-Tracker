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

local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)

local lastRegisterProps: any = nil
local registeredById: { [string]: any } = {}
local availabilityById: { [string]: any } = {}
local forceUnavailable = jest.fn()
local mockFFlagUnibarCapturesToggle = false
local mockCommonIcon = jest.fn()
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
			if lastRegisterProps == nil then
				lastRegisterProps = props
			end
			registeredById[props.id] = props

			local listeners = {}
			local availability = {
				state = props.initialAvailability,
				set = jest.fn(),
				get = function(self)
					return self.state
				end,
				connect = function(_self, callback)
					table.insert(listeners, callback)
				end,
				-- Test helper: simulates the signal changing and notifying listeners
				fire = function(self, newState)
					self.state = newState
					for _, callback in listeners do
						callback(newState)
					end
				end,
			}
			availability.forceUnavailable = function(self)
				forceUnavailable()
				self:fire("Unavailable")
			end
			availabilityById[props.id] = availability

			return {
				id = props.id,
				availability = availability,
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
	return mockCommonIcon
end)

jest.mock(Chrome.Flags.FFlagUnibarCapturesToggle, function()
	return mockFFlagUnibarCapturesToggle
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

local function loadIntegration(options: { isCloudClient: boolean, eligible: boolean, unibarToggle: boolean? })
	mockIsCloudClient = options.isCloudClient
	mockEligibleForCaptures = options.eligible
	mockFFlagUnibarCapturesToggle = options.unibarToggle == true
	lastRegisterProps = nil
	registeredById = {}
	availabilityById = {}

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
		mockCommonIcon.mockClear()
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

	describe("captures_unibar_toggle", function()
		it("SHOULD NOT register the unibar toggle WHEN FFlagUnibarCapturesToggle is off", function()
			loadIntegration({ isCloudClient = false, eligible = true, unibarToggle = false })

			expect(registeredById.camera_entrypoint).never.toBeNil()
			expect(registeredById.captures_unibar_toggle).toBeNil()
		end)

		it("SHOULD toggle Captures and stay out of the side sheet WHEN FFlagUnibarCapturesToggle is on", function()
			loadIntegration({ isCloudClient = false, eligible = true, unibarToggle = true })
			local toggle = registeredById.captures_unibar_toggle

			expect(toggle.sideSheetPlacement).toBe(ChromePackage.Enums.SideSheetPlacement.None)
			expect(toggle.isActivated).toBe(registeredById.camera_entrypoint.isActivated)
			expect(toggle.isDisabled).toBeNil()

			toggle.activated(toggle)
			expect(onToggleActivationFromChrome).toHaveBeenCalledTimes(1)
		end)

		it("SHOULD use the PhotoCamera icon, filled while Captures is active", function()
			loadIntegration({ isCloudClient = false, eligible = true, unibarToggle = true })
			local toggle = registeredById.captures_unibar_toggle

			toggle.components.Icon({})

			expect(mockCommonIcon).toHaveBeenCalledWith("PhotoCamera", nil, toggle.isActivated)
		end)

		it("SHOULD start unavailable WHEN the player is ineligible for Captures", function()
			loadIntegration({ isCloudClient = false, eligible = false, unibarToggle = true })

			expect(registeredById.captures_unibar_toggle.initialAvailability).toBe("Unavailable")
		end)

		it("SHOULD follow the menu entry's availability WHEN it changes", function()
			loadIntegration({ isCloudClient = false, eligible = true, unibarToggle = true })
			local toggleAvailability = availabilityById.captures_unibar_toggle

			expect(registeredById.captures_unibar_toggle.initialAvailability).toBe("Available")

			availabilityById.camera_entrypoint:fire("Unavailable")
			expect(toggleAvailability.set).toHaveBeenLastCalledWith(toggleAvailability, "Unavailable")

			availabilityById.camera_entrypoint:fire("Available")
			expect(toggleAvailability.set).toHaveBeenLastCalledWith(toggleAvailability, "Available")
		end)

		it("SHOULD be disabled and show the unsupported snackbar WHEN in Cloud Play", function()
			loadIntegration({ isCloudClient = true, eligible = true, unibarToggle = true })
			local toggle = registeredById.captures_unibar_toggle

			expect(toggle.isDisabled).toBe(true)
			toggle.disabledActivated(toggle)
			expect(showUnsupportedFeatureSnackbar).toHaveBeenCalledWith("Captures")
			expect(onToggleActivationFromChrome).never.toHaveBeenCalled()
		end)
	end)
end)
