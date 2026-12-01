-- Services
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local VRService = game:GetService("VRService")

-- Paths
local TopBar = script.Parent.Parent
local Packages = TopBar.Parent
local Components = TopBar.Components
local Presentation = Components.Presentation
local Chrome = TopBar.Parent.Chrome

local Constants = require(TopBar.Constants)
local ExperienceAgeRatingPolicy = require(TopBar.ExperienceAgeRatingPolicy)
local ExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar.ExperienceAgeRatingBadge)
local InExperienceCloudPlay = CorePackages.Workspace.Packages.InExperienceCloudPlay
local FFlagEnableRestyleTopBar = require(InExperienceCloudPlay.FFlagEnableRestyleTopBar)
local RestyleTimer = if FFlagEnableRestyleTopBar then require(Presentation.RestyleTimer) else nil :: never
local FFlagExperienceAgeRatingBadge =
	require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagExperienceAgeRatingBadge

-- Modules
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local Foundation = require(CorePackages.Packages.Foundation)
local Display = require(CorePackages.Workspace.Packages.Display)
local React = require(CorePackages.Packages.React)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Songbird = require(CorePackages.Workspace.Packages.Songbird)
local SwitchServer = require(CorePackages.Workspace.Packages.SwitchServer)
local Traversal = CoreScriptsRoactCommon.Traversal
local UIBlox = require(CorePackages.Packages.UIBlox)
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)

-- Flags
local FFlagAddMenuNavigationToggleDialog = SharedFlags.FFlagAddMenuNavigationToggleDialog
local FFlagGamepadNavigationDialogABTest = require(TopBar.Flags.FFlagGamepadNavigationDialogABTest)
local FFlagEnablePlaytestModeUnibar = SharedFlags.FFlagEnablePlaytestModeUnibar
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagEnableTeamTestLua = SharedFlags.FFlagEnableTeamTestLua
local FFlagAddTraversalBackButton = Traversal.Flags.FFlagAddTraversalBackButton
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice =
	SharedFlags.GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local isInExperienceUIVREnabled =
	require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagShowGameAgeRating = SharedFlags.FFlagShowGameAgeRating
local useAgeRatingLayout = FFlagExperienceAgeRatingBadge and FFlagShowGameAgeRating
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local FFlagEnableExperienceShopGlobalIcon = InExperienceShop.FFlagEnableExperienceShopGlobalIcon and FFlagEnableInExperienceShop
local FFlagCenterInExperienceShopWindow = InExperienceShop.FFlagCenterInExperienceShopWindow
local FFlagExperienceShopNewIconography = InExperienceShop.FFlagExperienceShopNewIconography
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local shouldAddSwitchServerToSideSheet = isSideSheetEnabled
	and (FFlagShowSwitchServerButton or isPioneerLaunch())
local ShopGlobalIcon = InExperienceShop.ShopGlobalIcon
local FFlagEnableFreeTrialTopBarChip = InExperienceShop.FFlagEnableFreeTrialTopBarChip
local FreeTrialChipHost = require(Presentation.FreeTrialChipHost)
local FFlagTopBarShopIconV2 = require(TopBar.Flags.FFlagTopBarShopIconV2)
local ShopIcon
if FFlagTopBarShopIconV2 then
	ShopIcon = require(Components.Presentation.ShopIcon)
end

-- Components 
local View = Foundation.View
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider

local GamepadConnector = require(Components.GamepadConnector)
local GamepadNavigationDialog = require(Presentation.GamepadNavigationDialog)
local HealthBar = CoreGuiCommon.Components.HealthBar
local MenuIcon = require(TopBar.ComponentsV2.MenuIcon)
local MenuIconContext = require(Components.MenuIconContext)
local MenuNavigationToggleDialog = require(Presentation.GamepadMenu.MenuNavigationToggleDialog)
local TraversalBackButton = require(Components.TraversalBackButton)
local PlaytestModeTooltip = require(Presentation.PlaytestModeTooltip)
local VRBottomBar = if isInExperienceUIVREnabled
	then require(Components.VRBottomUnibar)
	else require(Packages.VR.VRBottomBar.VRBottomBar)
local BuildExperience = require(CorePackages.Workspace.Packages.BuildExperience)
local BuildModeLaunch = require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local BuildPillMenuPortalHost = BuildExperience.BuildPillMenuPortalHost
local UnpublishedPlaytestModeTooltip = BuildExperience.UnpublishedPlaytestModeTooltip
local ChromeAnalytics = if game:GetEngineFeature("InGameChromeSignalAPI") 
	then require(Chrome.ChromeShared.Analytics) 
	else nil
local JoinVoiceBinder = if game:GetEngineFeature("VoiceChatSupported") and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
	then require(Chrome.Integrations.JoinVoiceBinder)
	else nil
local PartyMicBinder = require(Chrome.Integrations.Party.PartyMicBinder)
local Unibar = require(Chrome.ChromeShared.Unibar)
local VoiceChatServiceManager = require(Packages.VoiceChat.VoiceChatServiceManager).default
local VoiceStateContext = require(Packages.VoiceChat.VoiceStateContext)
local ChromeService = if FFlagEnableExperienceShopGlobalIcon then require(Chrome.Service) else nil
local ChromeConstants = if FFlagEnableExperienceShopGlobalIcon
	then require(Chrome.ChromeShared.Unibar.Constants)
	else nil
local CommonIcon = if FFlagEnableExperienceShopGlobalIcon then require(Chrome.Integrations.CommonIcon)
	else nil
local useMappedSignal = if FFlagEnableExperienceShopGlobalIcon
	then require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
	else nil
local shopIsActiveMappedSignal = if FFlagEnableExperienceShopGlobalIcon and ChromeService and ChromeConstants
	then (require(Chrome.ChromeShared.Service.ChromeUtils)).MappedSignal.new(
		ChromeService:onIntegrationStatusChanged(),
		function()
			return ChromeService:isWindowOpen(ChromeConstants.IN_EXPERIENCE_SHOP_ID)
		end
	)
	else nil
local toggleInExperienceShopWindow = if FFlagEnableExperienceShopGlobalIcon
	then require(Chrome.Integrations.InExperienceShop.ShopWindowLayout).toggleInExperienceShopWindow
	else nil
local SwitchServerConfirmation = SwitchServer.SwitchServerConfirmation
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore

type TopBarProps = {}

local function getShopGlobalIconEnabled(scope)
	if not FFlagEnableExperienceShopGlobalIcon then
		return false
	end
	local getStore = InExperienceShop.GetShopGlobalIconStore
	return if getStore then getStore(scope).getEnabled(scope) else false
end

local function getShopGlobalStatusIndicatorEnabled(scope)
	if not FFlagEnableExperienceShopGlobalIcon then
		return false
	end
	local getStore = InExperienceShop.GetShopGlobalIconStore
	return if getStore then getStore(scope).getStatusIndicatorEnabled(scope) else false
end

local function handleShopGlobalIconActivated()
	if not FFlagEnableExperienceShopGlobalIcon then
		return
	end
	if FFlagCenterInExperienceShopWindow then
		if toggleInExperienceShopWindow then
			toggleInExperienceShopWindow()
		end
	else
		if ChromeService and ChromeConstants then
			ChromeService:toggleWindow(ChromeConstants.IN_EXPERIENCE_SHOP_ID)
		end
	end
end

local function canShowAssistantBuild(): boolean
	return BuildModeLaunch:hasBuildMode() and not VRService.VREnabled
end

local function getShouldEnableSwitchServer(scope)
	if not shouldAddSwitchServerToSideSheet then
		return false
	end
	local getStore = GetSwitchServerStore
	return if getStore then getStore(scope).shouldEnableSwitchServer(scope) else false
end

local function getIsConfirmationOpen(scope)
	if not shouldAddSwitchServerToSideSheet then
		return false
	end
	local getStore = GetSwitchServerStore
	return if getStore then getStore(scope).isConfirmationOpen(scope) else false
end

local function TopBarApp(props: TopBarProps)
	local showGameAgeRating = if FFlagShowGameAgeRating
		then UniversalAppPolicy.useAppPolicy(function(appPolicy)
			return appPolicy.getShowGameAgeRating()
		end)
		else UniversalAppPolicy.useAppPolicy(function(appPolicy)
			return appPolicy.getShowBadgeOver12()
		end)

	local keepOutAreasStore = SignalsReact.useSignalState(function(scope) 
		return CoreGuiCommon.Stores.GetKeepOutAreasStore(scope)
	end)
	local uiScale = SignalsReact.useSignalState(function(scope) 
		return Display.GetDisplayStore(scope).getUIScale(scope)
	end)

	local shopGlobalIconEnabled = nil
	local shopGlobalStatusIndicatorEnabled = nil
	local onShopGlobalIconActivated = nil
	local shopGlobalIconIsActive = nil
	if FFlagEnableExperienceShopGlobalIcon and not FFlagTopBarShopIconV2 then
		shopGlobalIconEnabled = SignalsReact.useSignalState(getShopGlobalIconEnabled)
		shopGlobalStatusIndicatorEnabled = SignalsReact.useSignalState(getShopGlobalStatusIndicatorEnabled)
		onShopGlobalIconActivated = handleShopGlobalIconActivated
		React.useEffect(function()
			local cleanup = InExperienceShop.initShopGlobalIcon and InExperienceShop.initShopGlobalIcon()
			return cleanup or function() end
		end, {})
		local safeUseMappedSignal = (useMappedSignal or function() end) :: (...any) -> nil
		shopGlobalIconIsActive = safeUseMappedSignal(shopIsActiveMappedSignal)
	end

	local unibarMenuRef = React.useRef(nil :: GuiObject?)
	local spatial = isSpatial()
	local setSpatial
	if FFlagExperienceAgeRatingBadge then
		spatial, setSpatial = React.useState(spatial)
	end
	local persistentAgeRating = ExperienceAgeRatingPolicy.isEligible(showGameAgeRating, true, true, spatial)
	local menuIconRef = React.useRef(nil :: GuiObject?)

    local showTopBarSignal = GamepadConnector:getShowTopBar()
	local showTopBar, setShowTopBar = React.useBinding(showTopBarSignal:get())

	React.useEffect(function()
		if not isSpatial() then
			GamepadConnector:connectToTopbar()
		end
		local vrEnabledConnection = VRService:GetPropertyChangedSignal("VREnabled"):Connect(function()
			if FFlagExperienceAgeRatingBadge then
				setSpatial(isSpatial())
			end
			if isSpatial() then
				GamepadConnector:disconnectFromTopbar()
			else
				GamepadConnector:connectToTopbar()
			end
		end)

		local showTopBarConn = showTopBarSignal:connect(function() 
			setShowTopBar(showTopBarSignal:get())
		end)
		return function() 
			if vrEnabledConnection then
				vrEnabledConnection:Disconnect()
			end
			GamepadConnector:disconnectFromTopbar()
			if keepOutAreasStore then 
				keepOutAreasStore.cleanup()
			end
			showTopBarConn:disconnect()
		end
	end, {})

	local onAreaChanged = React.useCallback(function(rbx: GuiObject)
		keepOutAreasStore.setKeepOutArea(Constants.TopBarKeepOutAreaId, rbx.AbsolutePosition, rbx.AbsoluteSize)
	end, {keepOutAreasStore})

	local screenSideOffset = Constants.ScreenSideOffset * uiScale
	local topBarHeight = Constants.TopBarHeight * uiScale
	local topBarButtonHeight = Constants.TopBarButtonHeight * uiScale
	local topBarTopMargin = Constants.TopBarTopMargin * uiScale

	local shouldEnableSwitchServer, isConfirmationOpen
	local setConfirmationOpen: ((boolean) -> ())?
	if shouldAddSwitchServerToSideSheet then
		shouldEnableSwitchServer = SignalsReact.useSignalState(getShouldEnableSwitchServer)
		isConfirmationOpen = SignalsReact.useSignalState(getIsConfirmationOpen)
		setConfirmationOpen = GetSwitchServerStore(false).setConfirmationOpen
	end

	local topLeftFrame = React.createElement(View, {
		tag = "anchor-top-left auto-x row gap-small",
		Size = UDim2.fromOffset(0, topBarButtonHeight),
		onAbsoluteSizeChanged = if useAgeRatingLayout then nil else onAreaChanged,
		onAbsolutePositionChanged = if useAgeRatingLayout then nil else onAreaChanged,
		Position = if useAgeRatingLayout then nil else UDim2.new(0, screenSideOffset, 0, topBarTopMargin),
		Visible = showTopBar,
	}, {
		MenuIcon = if not isSideSheetEnabled then React.createElement(SelectionCursorProvider, {}, {
				Icon = React.createElement(MenuIcon, {
					buttonSize = if useAgeRatingLayout then topBarButtonHeight else nil,
					showBadgeOver12 = showGameAgeRating and not persistentAgeRating,
					menuIconRef = menuIconRef,
					unibarMenuRef = unibarMenuRef,
				}),
			}) else nil,
		TraversalBackButton = if FFlagAddTraversalBackButton then React.createElement(TraversalBackButton) else nil,
		UnibarFrame = React.createElement(MenuIconContext.Provider, {
			value = {
				menuIconRef = menuIconRef,
				replacesAgeRating = persistentAgeRating,
			},
		}, {
			React.createElement(Unibar, {
				layoutOrder = 2,
				onMinWidthChanged = function() end,
				onAreaChanged = function() end,
				menuRef = unibarMenuRef
			}),
		}),
		ShopIcon = if FFlagTopBarShopIconV2 and FFlagEnableExperienceShopGlobalIcon
			then React.createElement(ShopIcon, {
				buttonSize = topBarButtonHeight,
				layoutOrder = 3,
			})
			else nil,
		ShopGlobalIcon = if not FFlagTopBarShopIconV2
				and FFlagEnableExperienceShopGlobalIcon
				and shopGlobalIconEnabled
				and ShopGlobalIcon ~= nil
			then React.createElement(ShopGlobalIcon, {
				buttonSize = topBarButtonHeight,
				layoutOrder = 3,
				showStatusIndicator = shopGlobalStatusIndicatorEnabled,
				onActivated = onShopGlobalIconActivated,
				isActive = shopGlobalIconIsActive,
				icon = (if not FFlagExperienceShopNewIconography
						and CommonIcon
						and shopIsActiveMappedSignal
					then CommonIcon("BuildingStore", nil, shopIsActiveMappedSignal)
					else nil) :: React.Node?,
			})
			else nil,
		RestyleTimer = if FFlagEnableRestyleTopBar and FFlagUseUIOverlayForCloudPlay
			then React.createElement(RestyleTimer, {
				buttonSize = topBarButtonHeight,
				layoutOrder = 4,
				showTopBar = showTopBarSignal,
			})
			else nil,
	})

	return React.createElement("ScreenGui", {
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 6,
	}, {
		Popups = React.createElement(View, {
			tag = "size-full",
		}, {
			MenuNavigationToggleDialog = if FFlagAddMenuNavigationToggleDialog
				then React.createElement(MenuNavigationToggleDialog, {
					Position = UDim2.fromScale(0.5, 0.1),
					GamepadConnector = GamepadConnector,
				})
				else nil,
			GamepadNavigationDialog = if FFlagGamepadNavigationDialogABTest
				then React.createElement(GamepadNavigationDialog)
				else nil,
			SwitchServerConfirmation = if shouldEnableSwitchServer
					and isConfirmationOpen
				then React.createElement(SwitchServerConfirmation, {
					setSwitchServerConfirmationOpen = setConfirmationOpen :: (boolean) -> ()
				})
				else nil,
		}),
		Binders = React.createElement(React.Fragment, {}, 
		{
			JoinVoiceBinder = if JoinVoiceBinder
				then React.createElement(JoinVoiceBinder)
				else nil,
			PartyMicBinder = if GetFFlagEnableCrossExpVoice()
				then React.createElement(PartyMicBinder)
				else nil,
			ChromeAnalytics = if ChromeAnalytics then React.createElement(ChromeAnalytics) else nil,
		}),
		PlaytestTooltip = if FFlagEnablePlaytestModeUnibar
			then React.createElement(PlaytestModeTooltip, {
				anchorRef = unibarMenuRef,
			})
			else nil,
		UnpublishedPlaytestTooltip = if FFlagEnableTeamTestLua
			then React.createElement(UnpublishedPlaytestModeTooltip, {
				anchorRef = unibarMenuRef,
				isVisible = showTopBar,
			})
			else nil,
		TopBarFrame = React.createElement(View, {
			Size = UDim2.new(1, 0, 0, topBarHeight),
		}, {
			TopLeftFrame = if useAgeRatingLayout
				then React.createElement(View, {
					tag = "row align-y-center gap-small auto-x",
					Size = UDim2.fromOffset(0, topBarButtonHeight),
					Position = UDim2.new(0, screenSideOffset, 0, topBarTopMargin),
					onAbsoluteSizeChanged = onAreaChanged,
					onAbsolutePositionChanged = onAreaChanged,
				}, {
					Controls = topLeftFrame,
					AgeRating = if persistentAgeRating
						then React.createElement(ExperienceAgeRatingBadge, {
							universeId = tostring(game.GameId),
							layoutOrder = 1,
						})
						else nil,
				})
				else topLeftFrame,
			TopRightFrame = React.createElement(View, {
				tag = "anchor-top-right auto-x",
				Size = UDim2.fromOffset(0, topBarButtonHeight),
				Position = UDim2.new(1, -screenSideOffset, 0, topBarTopMargin),
			}, {
				BuildPillMenu = if FFlagAppNavMyStatsTab and canShowAssistantBuild()
					then React.createElement(BuildPillMenuPortalHost)
					else nil,
				HealthBar = React.createElement(HealthBar)
			}),
			FreeTrialChipHost = if FFlagEnableFreeTrialTopBarChip
				then React.createElement(FreeTrialChipHost, {
					position = UDim2.new(1, -screenSideOffset, 0, topBarTopMargin),
					size = UDim2.new(0.5, -screenSideOffset, 0, topBarButtonHeight),
					visible = showTopBar,
				})
				else nil,
		}),
		VRBottomBar = if VRService.VREnabled then 
			React.createElement(VoiceStateContext.Provider, {}, {
				VRBottomBar = VoiceStateContext.withVoiceState(function(voiceContext)
					return React.createElement(VRBottomBar, {
						voiceChatServiceManager = VoiceChatServiceManager,
						voiceEnabled = voiceContext.voiceEnabled,
						voiceState = voiceContext.voiceState,
						showBadgeOver12 = if isInExperienceUIVREnabled then showGameAgeRating else nil,
					})
				end)
			}) else nil,
	})
end

return TopBarApp
