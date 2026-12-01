local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")

-- Chrome
local ChromeService = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromePackage.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromePackage.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local ChromeConstants = require(Chrome.ChromeShared.Unibar.Constants)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local MappedSignal = ChromeUtils.MappedSignal

-- SwitchServer
local SwitchServer = require(CorePackages.Workspace.Packages.SwitchServer)
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore
local SwitchServerConstants = SwitchServer.Constants
local switchServerStore = GetSwitchServerStore(false)
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagShowSwitchServerButton = require(CorePackages.Workspace.Packages.SharedFlags).FFlagShowSwitchServerButton

-- Signals
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local Signal = AppCommonLib.Signal
local SignalsUtils = require(CorePackages.Workspace.Packages.SignalsUtils)

local isOpen = false
local openSignal = Signal.new()
local mappedSignal = MappedSignal.new(openSignal, function()
	return isOpen
end)

SignalsUtils.createDetachedEffect(function(scope)
	local isConfirmationOpen = switchServerStore.isConfirmationOpen(scope)
	if isOpen ~= isConfirmationOpen then
		isOpen = isConfirmationOpen
		openSignal:fire()
	end
end)

local switchServerIntegration = ChromeService:register({
	initialAvailability = ChromeService.AvailabilitySignal.Unavailable,
	id = ChromeConstants.SWITCH_SERVER_ID,
	label = SwitchServerConstants.BUTTON.LABEL,
	sideSheetPlacement = if isPioneerLaunch() or FFlagShowSwitchServerButton
		then SideSheetPlacement.SessionAction
		else SideSheetPlacement.BelowFold,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	activated = function()
		switchServerStore.setConfirmationOpen(true)
	end,
	isActivated = mappedSignal,
	components = {
		Icon = function(_)
			return CommonIcon("TwoLocationPinsConnectingArrow", nil, mappedSignal)
		end,
	},
})

SignalsUtils.createDetachedEffect(function(scope)
	local shouldEnableSwitchServer = switchServerStore.shouldEnableSwitchServer(scope)

	if shouldEnableSwitchServer or isPioneerLaunch() or FFlagShowSwitchServerButton then
		switchServerIntegration.availability:available()
	else
		switchServerIntegration.availability:unavailable()
	end
end)

return switchServerIntegration
