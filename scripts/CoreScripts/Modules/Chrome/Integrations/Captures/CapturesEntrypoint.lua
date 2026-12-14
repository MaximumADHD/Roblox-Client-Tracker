local Chrome = script:FindFirstAncestor("Chrome")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local StarterGui = game:GetService("StarterGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local CapturesApp = require(RobloxGui.Modules.Captures.CapturesApp)
local CapturesPolicy = require(CorePackages.Workspace.Packages.CapturesInExperience).CapturesPolicy
local ChromeService = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtils.MappedSignal
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local InExperienceCloudPlay = require(CorePackages.Workspace.Packages.InExperienceCloudPlay)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagUnibarCapturesToggle = require(Chrome.Flags.FFlagUnibarCapturesToggle)

local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromePackage.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromePackage.Enums.SideSheetPlacement

local initialAvailability = ChromeService.AvailabilitySignal.Available
if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All) or StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Captures) then
	initialAvailability = ChromeService.AvailabilitySignal.Available
else
	initialAvailability = ChromeService.AvailabilitySignal.Unavailable
end

local cloudClientService = if FFlagUseUIOverlayForCloudPlay and FFlagAllowGrayUnsupportedFeatures
	then InExperienceCloudPlay.getCloudClientService()
	else nil
local isUnsupportedInCloudPlay = cloudClientService ~= nil and cloudClientService.IsCloudClient

local function showUnsupportedSnackbar()
	InExperienceCloudPlay.showUnsupportedFeatureSnackbar("Captures")
end

local isActive = MappedSignal.new(CapturesApp.onIsActiveChanged, function()
	return CapturesApp.getIsActive()
end)

local capturesEntrypointIntegration = ChromeService:register({
	initialAvailability = initialAvailability,
	id = "camera_entrypoint",
	label = "Feature.SettingsHub.Label.Captures",
	sideSheetPlacement = SideSheetPlacement.BelowFold,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	activated = function(self)
		CapturesApp.onToggleActivationFromChrome()
	end,
	disabledActivated = if isUnsupportedInCloudPlay then showUnsupportedSnackbar else nil,
	isActivated = isActive,
	isDisabled = if isUnsupportedInCloudPlay then true else nil,
	components = {
		Icon = function(props)
			return CommonIcon("icons/controls/cameraOff", "icons/controls/cameraOn", isActive)
		end,
	},
})

ChromeUtils.setCoreGuiAvailability(capturesEntrypointIntegration, Enum.CoreGuiType.Captures)

-- Shown grayed out in Cloud Play even if policy would hide it, so players know why it's missing
if FFlagEnableConsoleExpControls and not isUnsupportedInCloudPlay then
	local policy = CapturesPolicy.PolicyImplementation.read()
	local eligibleForCapturesFeature = if policy
		then CapturesPolicy.Mapper(policy).eligibleForCapturesFeature()
		else false

	if not eligibleForCapturesFeature then
		capturesEntrypointIntegration.availability:forceUnavailable()
	end
end

-- A separate id is needed because the same id can't appear in both the pill and the nine-dot menu.
-- It mirrors the menu entry's availability so CoreGui, policy, and Cloud Play gating stay in one place.
if FFlagUnibarCapturesToggle then
	local entrypointAvailability = capturesEntrypointIntegration.availability
	local capturesUnibarToggleIntegration = ChromeService:register({
		initialAvailability = entrypointAvailability:get(),
		id = "captures_unibar_toggle",
		label = "Feature.SettingsHub.Label.Captures",
		sideSheetPlacement = SideSheetPlacement.None,
		activated = function(self)
			CapturesApp.onToggleActivationFromChrome()
		end,
		disabledActivated = if isUnsupportedInCloudPlay then showUnsupportedSnackbar else nil,
		isActivated = isActive,
		isDisabled = if isUnsupportedInCloudPlay then true else nil,
		components = {
			Icon = function(props)
				return CommonIcon("PhotoCamera", nil, isActive)
			end,
		},
	})

	entrypointAvailability:connect(function()
		capturesUnibarToggleIntegration.availability:set(entrypointAvailability:get())
	end)
end

-- function _toggleCaptures()
-- 	while true do
-- 		task.wait(3)
-- 		StarterGui:SetCoreGuiEnabled(
-- 			Enum.CoreGuiType.Captures,
-- 			not StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Captures)
-- 		)
-- 	end
-- end

-- coroutine.resume(coroutine.create(_toggleCaptures))

return capturesEntrypointIntegration
