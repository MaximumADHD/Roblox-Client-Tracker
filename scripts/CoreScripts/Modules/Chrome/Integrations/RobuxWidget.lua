local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local ChromeService = require(Chrome.Service)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableSideSheetRobuxWidget = require(Chrome.Flags.FFlagEnableSideSheetRobuxWidget)
local FFlagLogFreeTrialDotAndMenuItemClick = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagHideHeaderForBuyRobuxInExperienceShop = SharedFlags.FFlagHideHeaderForBuyRobuxInExperienceShop
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local SideSheetOpenBehavior = ChromePackage.Enums.SideSheetOpenBehavior

type SideSheetWidgetProps = ChromePackage.SideSheetWidgetProps

local function isShopWindowOpen(): boolean
	return ChromeService:integrations()[Constants.IN_EXPERIENCE_SHOP_ID] ~= nil
		and ChromeService:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) == true
end

local function openShop(): boolean?
	if
		ChromeService:isIntegrationValid(Constants.IN_EXPERIENCE_SHOP_ID) or FFlagHideHeaderForBuyRobuxInExperienceShop
	then
		if FFlagHideHeaderForBuyRobuxInExperienceShop then
			InExperienceShop.setOpenedFromBuyRobux(true)
		end
		local isOpen = if FFlagKeepSideSheetOpenBesideMenu
			then isShopWindowOpen()
			else ChromeService:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
		if not isOpen then
			InExperienceShop.requestOpenToRobuxTab()
		end
		if FFlagLogFreeTrialDotAndMenuItemClick then
			require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen).beginOutsideTrialIndicator()
		end
		ChromeService:activate(Constants.IN_EXPERIENCE_SHOP_ID)
		if FFlagLogFreeTrialDotAndMenuItemClick then
			require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen).finishOutsideTrialIndicator()
		end
		if FFlagKeepSideSheetOpenBesideMenu then
			-- Activating does nothing for an unregistered or disabled shop, and the sheet would
			-- keep a claim for a window that never opened.
			return isShopWindowOpen()
		end
		return nil
	end
	return if FFlagKeepSideSheetOpenBesideMenu then false else nil
end

local function RobuxWidgetIntegration(props: SideSheetWidgetProps): React.ReactNode
	return React.createElement(InExperienceSideSheet.RobuxWidget, {
		layoutOrder = props.layoutOrder,
		placement = props.placement,
		sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then props.sideSheetOpenBehavior else nil,
		onBuyActivated = openShop,
		firstIntegrationToFocusCallback = props.firstIntegrationToFocusCallback,
	})
end

-- TODO APPEXP-5642 (https://roblox.atlassian.net/browse/APPEXP-5642): Hide or
-- disable Buy Robux widget while shop is empty/prefetching.
local robuxWidgetIntegration = nil
if FFlagEnableSideSheetRobuxWidget and isSideSheetEnabled then
	robuxWidgetIntegration = ChromeService:register({
		id = "RobuxWidget",
		label = "Feature.Catalog.Label.BuyRobux",
		activated = function() end,
		initialAvailability = ChromeService.AvailabilitySignal.Available,
		sideSheetPlacement = ChromePackage.Enums.SideSheetPlacement.ScrollableContentTop,
		sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu
			then SideSheetOpenBehavior.WindowBesideSheet
			else nil,
		components = {
			Widget = RobuxWidgetIntegration,
		},
	})
end

return robuxWidgetIntegration or {}
