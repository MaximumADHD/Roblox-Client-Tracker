--!nonstrict
-- The integration registers itself at require time, so each scenario re-requires
-- it under `jest.isolateModules` with Cloud Play detection, permissions and policy mocked.

local Chrome = script:FindFirstAncestor("Chrome")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

local SelfieViewModule = Chrome.Parent.SelfieView
local SharedFlagsModule = CorePackages.Workspace.Packages.SharedFlags

local lastRegisterProps: any = nil
local availability: any = nil
local toggleWindow = jest.fn()
local showUnsupportedFeatureSnackbar = jest.fn()
local mockSharedFlags = {
	FFlagEnableConsoleExpControls = true,
	FFlagUseUIOverlayForCloudPlay = true,
	FFlagAllowGrayUnsupportedFeatures = true,
}
local mockIsCloudClient = false
local mockEligibleForSelfieView = true
local mockPermissionsEnabled = true
-- Override the place (cam/mic enabled) or user (cam/mic eligible) half of the permissions
-- independently; nil falls back to mockPermissionsEnabled.
local mockPlacePermissions: boolean? = nil
local mockUserEligible: boolean? = nil

jest.mock(SharedFlagsModule, function()
	return setmetatable(mockSharedFlags, { __index = jest.requireActual(SharedFlagsModule) })
end)

jest.mock(Chrome.Service, function()
	return {
		register = function(_self, props)
			lastRegisterProps = props
			availability = {
				available = jest.fn(),
				unavailable = jest.fn(),
				forceUnavailable = jest.fn(),
			}
			return { id = props.id, availability = availability }
		end,
		onIntegrationStatusChanged = function()
			return {
				connect = function()
					return { disconnect = function() end }
				end,
			}
		end,
		isWindowOpen = function()
			return false
		end,
		toggleWindow = toggleWindow,
	}
end)

jest.mock(Chrome.Integrations.CommonIcon, function()
	return function()
		return nil
	end
end)

jest.mock(SelfieViewModule, function()
	return {}
end)

jest.mock(CorePackages.Workspace.Packages.InExperienceCloudPlay, function()
	return setmetatable({
		getCloudClientService = function()
			return { IsCloudClient = mockIsCloudClient }
		end,
		showUnsupportedFeatureSnackbar = showUnsupportedFeatureSnackbar,
	}, { __index = jest.requireActual(CorePackages.Workspace.Packages.InExperienceCloudPlay) })
end)

jest.mock(CoreGui.RobloxGui.Modules.SelfView.Analytics, function()
	return {
		new = function()
			return {
				reportExperienceSettings = function() end,
				reportUserAccountSettings = function() end,
			}
		end,
	}
end)

jest.mock(SelfieViewModule.Utils.FaceChatUtils, function()
	return {
		getPermissions = function()
			local place = if mockPlacePermissions == nil then mockPermissionsEnabled else mockPlacePermissions
			local user = if mockUserEligible == nil then mockPermissionsEnabled else mockUserEligible
			return {
				placeCamEnabled = place,
				placeMicEnabled = place,
				userCamEligible = user,
				userMicEligible = user,
				userCamEnabled = mockPermissionsEnabled,
				userMicEnabled = mockPermissionsEnabled,
			}
		end,
		isCameraOn = function()
			return false
		end,
		toggleVideoAnimation = function() end,
	}
end)

jest.mock(SelfieViewModule.Utils.SelfieViewPolicy, function()
	return {
		PolicyImplementation = {
			read = function()
				return {}
			end,
		},
		Mapper = function()
			return {
				eligibleForSelfieViewFeature = function()
					return mockEligibleForSelfieView
				end,
			}
		end,
	}
end)

local function loadIntegration(options: {
	isCloudClient: boolean,
	eligible: boolean?,
	permissionsEnabled: boolean?,
	placePermissions: boolean?,
	userEligible: boolean?,
})
	mockIsCloudClient = options.isCloudClient
	mockEligibleForSelfieView = options.eligible ~= false
	mockPermissionsEnabled = options.permissionsEnabled ~= false
	mockPlacePermissions = options.placePermissions
	mockUserEligible = options.userEligible
	lastRegisterProps = nil
	availability = nil
	toggleWindow.mockClear()
	showUnsupportedFeatureSnackbar.mockClear()

	jest.isolateModules(function()
		-- TopBar constants read UIBlox styles at require time
		local UIBlox = require(CorePackages.Packages.UIBlox)
		UIBlox.init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))
		require(script.Parent.SelfieView)
	end)

	return lastRegisterProps
end

describe("SelfieView integration", function()
	describe("WHEN FFlagUseUIOverlayForCloudPlay is enabled", function()
		it("SHOULD register a disabled Self View that doesn't persist its window WHEN in Cloud Play", function()
			local props = loadIntegration({ isCloudClient = true })

			expect(props.isDisabled).toBe(true)
			expect(props.persistWindowState).toBe(false)
		end)

		it("SHOULD show the unsupported snackbar WHEN the disabled entry is activated in Cloud Play", function()
			local props = loadIntegration({ isCloudClient = true })

			props.disabledActivated(props)

			expect(showUnsupportedFeatureSnackbar).toHaveBeenCalledTimes(1)
			expect(showUnsupportedFeatureSnackbar).toHaveBeenCalledWith("SelfView")
			expect(toggleWindow).never.toHaveBeenCalled()
		end)

		it("SHOULD make Self View available WHEN in Cloud Play and eligible", function()
			loadIntegration({ isCloudClient = true })

			expect(availability.forceUnavailable).never.toHaveBeenCalled()
			expect(availability.unavailable).never.toHaveBeenCalled()
			expect(availability.available).toHaveBeenCalled()
		end)

		it("SHOULD NOT force Self View unavailable WHEN in Cloud Play and ineligible by policy", function()
			loadIntegration({ isCloudClient = true, eligible = false })

			expect(availability.forceUnavailable).never.toHaveBeenCalled()
			expect(availability.available).toHaveBeenCalled()
		end)

		it("SHOULD make Self View available WHEN in Cloud Play and the place or user has cam and mic off", function()
			loadIntegration({ isCloudClient = true, permissionsEnabled = false })

			expect(availability.unavailable).never.toHaveBeenCalled()
			expect(availability.available).toHaveBeenCalled()
		end)

		it("SHOULD register an enabled Self View WHEN not in Cloud Play", function()
			local props = loadIntegration({ isCloudClient = false })

			expect(props.isDisabled).toBeNil()
			expect(props.disabledActivated).toBeNil()
			expect(props.persistWindowState).toBe(true)
			props.activated()
			expect(toggleWindow).toHaveBeenCalledTimes(1)
			expect(showUnsupportedFeatureSnackbar).never.toHaveBeenCalled()
		end)
	end)

	-- Runs in both the default and allOn lest configs, so it covers the inline path production
	-- uses today and the extracted getSelfieViewAvailability path, and catches drift between them.
	describe("WHEN not in Cloud Play", function()
		it("SHOULD make Self View unavailable WHEN the place has cam and mic off", function()
			loadIntegration({ isCloudClient = false, placePermissions = false })

			expect(availability.available).never.toHaveBeenCalled()
			expect(availability.unavailable).toHaveBeenCalled()
		end)

		it("SHOULD make Self View unavailable WHEN the user is ineligible for cam and mic", function()
			loadIntegration({ isCloudClient = false, userEligible = false })

			expect(availability.available).never.toHaveBeenCalled()
			expect(availability.unavailable).toHaveBeenCalled()
		end)

		it("SHOULD make Self View available WHEN the place allows and the user is eligible", function()
			loadIntegration({ isCloudClient = false })

			expect(availability.unavailable).never.toHaveBeenCalled()
			expect(availability.available).toHaveBeenCalled()
		end)

		it("SHOULD keep Self View available WHEN eligible but the user has cam and mic turned off", function()
			loadIntegration({
				isCloudClient = false,
				placePermissions = true,
				userEligible = true,
				permissionsEnabled = false,
			})

			expect(availability.unavailable).never.toHaveBeenCalled()
			expect(availability.available).toHaveBeenCalled()
		end)
	end)
end)
