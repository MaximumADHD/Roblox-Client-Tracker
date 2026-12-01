--!nonstrict
--!nolint GlobalUsedAsLocal

--[[
				Filename: SettingsHub.lua
				Written by: jeditkacheff
				Version 1.0
				Description: Controls the settings menu navigation and contains the settings pages
--]]

local AnalyticsService = game:GetService("RbxAnalyticsService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if FFlagEnableNewBackpack then require(CorePackages.Workspace.Packages.System).Features else nil
local Symbol = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local IXPService = game:GetService("IXPService")
local LocalizationService = game:GetService("LocalizationService")
local TelemetryService = game:GetService("TelemetryService")

local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local FFlagResponsiveUnitsDeprecateTenFoot = require(CorePackages.Workspace.Packages.SharedFlags).FFlagResponsiveUnitsDeprecateTenFoot
local legacyIsTenFootInterface = require(RobloxGui.Modules.TenFootInterface):IsEnabled()
local isTenFootInterface = legacyIsTenFootInterface and not FFlagResponsiveUnitsDeprecateTenFoot

local Roact = require(CorePackages.Packages.Roact)
local Cryo = require(CorePackages.Packages.Cryo)
local Otter = require(CorePackages.Packages.Otter)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)

local Foundation = require(CorePackages.Packages.Foundation)
local FoundationProvider = Foundation.FoundationProvider

local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local Traversal = CoreScriptsRoactCommon.Traversal

--[[ UTILITIES ]]
local PortalWithFoundationStylelink = require(script.Parent.Components.PortalWithFoundationStylelink)
local InExperienceMenuReact = require(script.Parent.InExperienceMenuReact)
local InExperienceMenuReactPage = require(script.Parent.Pages.InExperienceMenuReactPage)
local ReactPageSignal = require(script.Parent.ReactPageSignal)
local isAppChatShownBesideSideSheet = require(script.Parent.isAppChatShownBesideSideSheet)
local SettingsUtils = require(script.Parent.Integrations.Utils)
local utility = require(RobloxGui.Modules.Settings.Utility)
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local PerfUtils = require(RobloxGui.Modules.Common.PerfUtils)
local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local MouseIconOverrideService = CoreScriptsCommon.MouseIconOverrideService
local InGameMenuConstants = CoreScriptsCommon.Constants.InGameMenu
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies
local TabHeaderComponents = require(RobloxGui.Modules.Settings.Components.TabHeader)
local SwitchTabHint = TabHeaderComponents.SwitchTabHint
local TraversalComponents = require(RobloxGui.Modules.Settings.Components.Traversal)
local TraversalHistoryMenu = TraversalComponents.TraversalHistoryMenu
local MenuBackButton = require(RobloxGui.Modules.Settings.Components.MenuBackButton)
local MenuFrontButton = require(RobloxGui.Modules.Settings.Components.MenuFrontButton)
local MenuButtonsContainer = require(RobloxGui.Modules.Settings.Components.MenuButtons.MenuButtonsContainer)
local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local CapturesPolicy  = require(CorePackages.Workspace.Packages.CapturesInExperience).CapturesPolicy
local InExperienceCapabilities = require(CorePackages.Workspace.Packages.InExperienceCapabilities).InExperienceCapabilities
local getCamMicPermissions = require(CoreGui.RobloxGui.Modules.Settings.getCamMicPermissions)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local CoreGuiCommonStores = require(CorePackages.Workspace.Packages.CoreGuiCommon).Stores
local Signals = require(CorePackages.Packages.Signals)
local createSignal = Signals.createSignal
local AppStyleProvider = require(CorePackages.Packages.UIBlox).App.Style.AppStyleProvider
local DarkColorMode = require(CorePackages.Packages.Foundation).Enums.ColorMode.Dark
local PlayerListPackage = require(CorePackages.Workspace.Packages.PlayerList)
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local HelpPage = require(CorePackages.Workspace.Packages.HelpPage)
local leaveGame = require(RobloxGui.Modules.Settings.leaveGame)

local Theme = require(script.Parent.Theme)

--[[ CONSTANTS ]]
local SETTINGS_SHIELD_COLOR = Theme.color("SETTINGS_SHIELD", Color3.new(41/255,41/255,41/255))
local SETTINGS_SHIELD_TRANSPARENCY = Theme.transparency("SETTINGS_SHIELD_TRANSPARENCY", 0.2)
local SETTINGS_SHIELD_VR_TRANSPARENCY = 1
local SETTINGS_SHIELD_INACTIVE_POSITION = Theme.SHIELD_INACTIVE_POSITION
local SETTINGS_BASE_ZINDEX = 2
local DEV_CONSOLE_ACTION_NAME = "Open Dev Console"
local QUICK_PROFILER_ACTION_NAME = "Show Quick Profiler"
local SETTINGS_HUB_MENU_KEY = "SettingsHub"
local VOICE_RECORDING_INDICATOR_FADE_TIME = 5

local SETTINGS_HUB_MOUSE_OVERRIDE_KEY = Symbol.named("SettingsHubCursorOverride")

local VERSION_BAR_HEIGHT = isTenFootInterface and 32 or (utility:IsSmallTouchScreen() and 24 or 26)

local BOTTOM_BUTTON_10FT_SIZE = 72

local CHECK_LEAVE_GAME_UPSELL_COOLDOWN = game:DefineFastInt("CheckLeaveGameUpsellCooldown", 300)
local GET_SERVER_CHANNEL_RETRIES = game:DefineFastInt("GetServerChannelRetries", 10)

-- [[ FAST FLAGS ]]
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local SettingsFlags = require(script.Parent.Flags)

local Flags = {
	EngineFeatureRbxAnalyticsServiceExposePlaySessionId = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId"),
	EngineFeatureTeleportHistoryButtons = game:GetEngineFeature("TeleportHistoryButtons"),
	EngineFeaturePlayerScriptStatusProperty = game:GetEngineFeature("PlayerScriptStatusProperty"),
	FFlagPreventHiddenSwitchPage = game:DefineFastFlag("PreventHiddenSwitchPage", false),
	FFlagFixDisableTopPaddingError = game:DefineFastFlag("FixDisableTopPaddingError", false),
	FFlagWaitPlayerModuleStatus = game:DefineFastFlag("WaitPlayerModuleStatus", false),

	FFlagEnableInGameMenuDurationLogger = require(RobloxGui.Modules.Common.Flags.GetFFlagEnableInGameMenuDurationLogger)(),
	isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled),

	GetFFlagRemoveAssetVersionEndpoint = require(RobloxGui.Modules.Flags.GetFFlagRemoveAssetVersionEndpoint),
	GetFFlagNewEventIngestPlayerScriptsDimensions = require(RobloxGui.Modules.Flags.GetFFlagNewEventIngestPlayerScriptsDimensions),

	GetFFlagReportAbuseMenuEntrypointAnalytics = require(RobloxGui.Modules.Settings.Flags.GetFFlagReportAbuseMenuEntrypointAnalytics),
	GetFFlagEnableLeaveGameUpsellEntrypoint = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableLeaveGameUpsellEntrypoint),
	GetFStringInExperienceMenuIXPLayer = require(RobloxGui.Modules.Settings.Flags.GetFStringInExperienceMenuIXPLayer),
	GetFStringExitModalIXPLayer = require(RobloxGui.Modules.Settings.Flags.GetFStringExitModalIXPLayer),
	GetFStringInExperienceMenuIXPVar = require(RobloxGui.Modules.Settings.Flags.GetFStringInExperienceMenuIXPVar),
	FFlagRelocateMobileMenuButtons = require(RobloxGui.Modules.Settings.Flags.FFlagRelocateMobileMenuButtons),
	FIntRelocateMobileMenuButtonsVariant = require(RobloxGui.Modules.Settings.Flags.FIntRelocateMobileMenuButtonsVariant),
	FFlagMenuButtonsMountWithIEM = require(RobloxGui.Modules.Settings.Flags.FFlagMenuButtonsMountWithIEM),
	FFlagSpatialUIFixMenuPanelChatExclusive = require(RobloxGui.Modules.Settings.Flags.FFlagSpatialUIFixMenuPanelChatExclusive),
	FFlagAppChatLeaveMenuHandoffToSideSheet = require(RobloxGui.Modules.Settings.Flags.FFlagAppChatLeaveMenuHandoffToSideSheet),
    FFlagRemoveLoadingTimeout = require(RobloxGui.Modules.Flags.FFlagRemoveLoadingTimeout),

	FFlagAddNewPlayerListMobileFocusNav = PlayerListPackage.Flags.FFlagAddNewPlayerListMobileFocusNav,

	ChromeEnabled = require(CorePackages.Workspace.Packages.Chrome).Enabled(),
	FFlagRespawnChromeShortcutTelemetry = require(RobloxGui.Modules.Chrome.Flags.FFlagRespawnChromeShortcutTelemetry),

	FFlagLocalizeVersionLabels = settings():GetFFlag("LocalizeVersionLabels"),

	isInExperienceUIVREnabled =
	require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled,
	InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP,
	FFlagAddSwitchTabHintsToIEM = SharedFlags.FFlagAddSwitchTabHintsToIEM,
	GetFFlagEnableAppChatInExperience = SharedFlags.GetFFlagEnableAppChatInExperience,
	GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints = SharedFlags.GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints,
	GetFFlagDisplayServerChannel = SharedFlags.GetFFlagDisplayServerChannel,
	FFlagSettingsHubIndependentBackgroundVisibility = SharedFlags.getFFlagSettingsHubIndependentBackgroundVisibility(),
	GetFFlagPackagifySettingsShowSignal = SharedFlags.GetFFlagPackagifySettingsShowSignal,
	FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls,
	FFlagIEMTabFocusNav = SharedFlags.FFlagIEMTabFocusNav,
	FFlagIEMFocusNavSupportNewButtons = SettingsFlags.FFlagIEMFocusNavSupportNewButtons,
	FFlagAddUILessMode = SharedFlags.FFlagAddUILessMode,
	FIntAddUILessModeVariant = SharedFlags.FIntAddUILessModeVariant,
	FFlagInExperienceReportClosingBugfix = SharedFlags.FFlagInExperienceReportClosingBugfix,
	FFlagEnableSettingsHubUIDelegateRollout = SharedFlags.FFlagEnableSettingsHubUIDelegateRollout,
	FFlagAddIEMProfilePage = SharedFlags.FFlagAddIEMProfilePage,
	FFlagFixSpatialUICaptures = SharedFlags.FFlagFixSpatialUICaptures,
	FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay,
	FFlagVoiceRewarmTelemetry = SharedFlags.FFlagVoiceRewarmTelemetry,

	FFlagAddTraversalBackButton = Traversal.Flags.FFlagAddTraversalBackButton,
	FFlagAddTraversalHistory = Traversal.Flags.FFlagAddTraversalHistory,
	FFlagEnableSystemScrimInSettingsHub = game:DefineFastFlag("EnableSystemScrimInSettingsHub", false),

	FFlagHelpPageIXPExposure = HelpPage.Flags.FFlagHelpPageIXPExposure,
	FStringHelpPageIXPLayer = HelpPage.Flags.FStringHelpPageIXPLayer,

	FFlagFixDisabledScrollOnIos = game:DefineFastFlag("FixDisabledScrollOnIos", false),

	FFlagSideSheetAndroidBack = game:DefineFastFlag("SideSheetAndroidBack", false),
	FFlagAddInviteFriendsIntegration = SharedFlags.FFlagAddInviteFriendsIntegration,
	FFlagIntegrateTraversalHistoryInSideSheet = SharedFlags.FFlagIntegrateTraversalHistoryInSideSheet,
	FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton,
	isExitModalRemoved = require(RobloxGui.Modules.Settings.Flags.isExitModalRemoved),
	FFlagEnableExitModalExposure = game:DefineFastFlag("EnableExitModalExposure", false),
	FFlagRemoveLeaveGameToHomePage = game:DefineFastFlag("RemoveLeaveGameToHomePage", false),
}

--[[ SERVICES ]]
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ContentProvider = game:GetService("ContentProvider")
local StarterGui = game:GetService("StarterGui")
local StarterPlayer = game:GetService("StarterPlayer")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Settings = UserSettings()
local GameSettings = Settings.GameSettings
local ExperienceMenuSessionManagerInstance = require(CorePackages.Workspace.Packages.InExperienceSessionization).ExperienceMenuSessionManagerInstance

local PlatformService = nil -- Clean up along with PlatformFriendsService engine-feature
pcall(function() PlatformService = game:GetService('PlatformService') end)

local PlatformFriendsService = nil
pcall(function() PlatformFriendsService = game:GetService('PlatformFriendsService') end)

--[[ REMOTES ]]
local GetServerVersionRemote = nil
spawn(function()
	GetServerVersionRemote = RobloxReplicatedStorage:WaitForChild("GetServerVersion", math.huge)
end)

local GetServerChannelRemote = nil
if Flags.GetFFlagDisplayServerChannel() then
	spawn(function()
		GetServerChannelRemote = RobloxReplicatedStorage:WaitForChild("GetServerChannel", math.huge)
	end)
end
--[[ VARIABLES ]]
local isTouchDevice = UserInputService.PreferredInput == Enum.PreferredInput.Touch
RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")
local platform = UserInputService:GetPlatform()

local baseUrl = ContentProvider.BaseUrl
local isTestEnvironment = not string.find(baseUrl, "www.roblox.com")
local DevConsoleMaster = require(RobloxGui.Modules.DevConsoleMaster)

local lastInputChangedCon = nil
local connectWasVisible = false

local connectedServerVersion = nil
local connectedServerChannel = nil

local SettingsFullScreenTitleBar = require(RobloxGui.Modules.Settings.Components.SettingsFullScreenTitleBar)

local MenuLeaveGameTelemetryConfig = require(RobloxGui.Modules.Settings.Analytics.MenuLeaveGameTelemetryConfig)
local MenuResetCharacterTelemetryConfig = require(RobloxGui.Modules.Settings.Analytics.MenuResetCharacterTelemetryConfig)
local MenuResumeTelemetryConfig = require(RobloxGui.Modules.Settings.Analytics.MenuResumeTelemetryConfig)

local ReactPageAnalytics = require(RobloxGui.Modules.Settings.Analytics.ReactPageAnalytics)

local GameInvitePackage = require(CorePackages.Workspace.Packages.GameInvite)
local GameInviteModalManager = GameInvitePackage.GameInviteModalManager
local GameInviteConstants = GameInvitePackage.GameInviteConstants

local CapturesApp = require(RobloxGui.Modules.Captures.CapturesApp)
local getCloudClientService = require(CorePackages.Workspace.Packages.InExperienceCloudPlay).getCloudClientService

local Constants = require(RobloxGui.Modules:WaitForChild("InGameMenu"):WaitForChild("Resources"):WaitForChild("Constants"))

local shouldLocalize = CachedPolicyService:IsSubjectToChinaPolicies()

local VoiceChatServiceManager = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceConstants = require(RobloxGui.Modules.VoiceChat.Constants)
local FFlagSettingsHubRaceConditionFix = game:DefineFastFlag("SettingsHubRaceConditionFix", false)
local FFlagFixReportButtonCutOff = game:DefineFastFlag("FixReportButtonCutOff", false)

local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)

local SettingsShowSignal = if Flags.GetFFlagPackagifySettingsShowSignal() then require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal else nil
local SettingsUtility = if Flags.GetFFlagPackagifySettingsShowSignal() then require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsUtility else nil

local SPRING_PARAMS = {
	frequency = 4,
	dampingRatio = 1,
}

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local getDidSideSheetOpenWithPeoplePage = InExperienceSideSheet.getDidSideSheetOpenWithPeoplePage
local getHasRoomForPeoplePage = InExperienceSideSheet.getHasRoomForPeoplePage
local getIsPeoplePageOpen = InExperienceSideSheet.getIsPeoplePageOpen
local getSideSheetAnimationDuration = InExperienceSideSheet.getSideSheetAnimationDuration
local getSideSheetDrawerWidth = InExperienceSideSheet.getSideSheetDrawerWidth
local getBesideSideSheetWindowArea = InExperienceSideSheet.getBesideSideSheetWindowArea
local getSideSheetMenuPageHeight = InExperienceSideSheet.getSideSheetMenuPageHeight
local getSideSheetMenuPageWidth = InExperienceSideSheet.getSideSheetMenuPageWidth
local toggleSideSheet = InExperienceSideSheet.toggleSideSheet
local logSidesheetClosed = InExperienceSideSheet.logSidesheetClosed
local shouldDismissPairedSideSheetAfterInvite = InExperienceSideSheet.shouldDismissPairedSideSheetAfterInvite
local SideSheetClosedSource = InExperienceSideSheet.Analytics.Source
local SideSheetIntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local getSideSheetVisibility = InExperienceSideSheet.getSideSheetVisibility
local setupInGameMenuPeoplePageActions = InExperienceSideSheet.setupInGameMenuPeoplePageActions
local setupMenuBesideSideSheet = InExperienceSideSheet.setupMenuBesideSideSheet
local setupPeoplePageOpenTracking = InExperienceSideSheet.setupPeoplePageOpenTracking
local doesMenuPageCloseSideSheet = InExperienceSideSheet.doesMenuPageCloseSideSheet
local doesMenuStayOpenAloneOnSideSheetRelease = InExperienceSideSheet.doesMenuStayOpenAloneOnSideSheetRelease
local getIsMenuShownBesideSideSheet = InExperienceSideSheet.getIsMenuShownBesideSideSheet
local setIsMenuShownBesideSideSheet = InExperienceSideSheet.setIsMenuShownBesideSideSheet
local getWindowShownBesideSideSheet = InExperienceSideSheet.getWindowShownBesideSideSheet
local setDidSideSheetOpenWithPeoplePage = InExperienceSideSheet.setDidSideSheetOpenWithPeoplePage
local setWindowShownBesideSideSheet = InExperienceSideSheet.setWindowShownBesideSideSheet
local closePeoplePageWhenNoRoomBesideSideSheet = InExperienceSideSheet.closePeoplePageWhenNoRoomBesideSideSheet
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = InExperienceSideSheet.Flags.FFlagSideSheetOpenPeoplePage
local FFlagClosePeoplePageWhenNoRoomBesideSideSheet =
	InExperienceSideSheet.Flags.FFlagClosePeoplePageWhenNoRoomBesideSideSheet
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local GetSwitchServerStore = require(CorePackages.Workspace.Packages.SwitchServer).GetSwitchServerStore
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch

local ReactPageFactory = require(RobloxGui.Modules.Settings.ReactPageFactory)
type ReactPage = ReactPageFactory.ReactPage

export type ExperienceControlStore = {
	-- Data
	getCanRespawn: Signals.getter<boolean>,
	getCustomRespawnCallback: Signals.getter<BindableEvent?>,

	-- Actions
	setCanRespawn: (canRespawn: boolean) -> (),
	setCustomRespawnCallback: Signals.setter<BindableEvent?>,
	onLeaveGame: (source: string) -> (),
	onRespawn: (source: string) -> (),
	onResume: (source: string) -> (),
}

--[[ Localization Package Initialization ]]
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization

--[[ Localization Fixes for Version Labels]]
local shouldTryLocalizeVersionLabels = Flags.FFlagLocalizeVersionLabels or shouldLocalize
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local function tryTranslate(key, defaultString)
	if not RobloxTranslator then
		return defaultString
	end
	local succss, result = pcall(RobloxTranslator.FormatByKey, RobloxTranslator, key)
	if succss then return result end
	return defaultString
end


--[[ CORE MODULES ]]
local chat = require(RobloxGui.Modules.ChatSelector)
local topCornerInset, _ = GuiService:GetGuiInset()
local SETTINGS_SHIELD_ACTIVE_POSITION = UDim2.new(0, 0, 0, -topCornerInset.Y)
local SETTINGS_SHIELD_SIZE = UDim2.new(1, 0, 1, topCornerInset.Y)

local function GetServerVersionBlocking()
	if connectedServerVersion then
		return connectedServerVersion
	end
	if not GetServerVersionRemote then
		repeat
			wait()
		until GetServerVersionRemote
	end
	connectedServerVersion = GetServerVersionRemote:InvokeServer()
	return connectedServerVersion
end

local function GetServerChannelBlocking()
	if connectedServerChannel then
		return connectedServerChannel
	end

	local repeatTimes = GET_SERVER_CHANNEL_RETRIES
	if not GetServerChannelRemote then
		repeat
			task.wait()
			repeatTimes = repeatTimes - 1
		until GetServerChannelRemote or repeatTimes == 0
	end
	if GetServerChannelRemote then
		connectedServerChannel = GetServerChannelRemote:InvokeServer()
	else
		warn("GetServerChannelRemote not available")
		connectedServerChannel = "Unknown"
	end
	return connectedServerChannel
end

local function GetPlaceVersionText()
	if Flags.GetFFlagRemoveAssetVersionEndpoint() then
		return game.PlaceVersion
	end

	local text = game.PlaceVersion

	pcall(function()
		local json = HttpRbxApiService:GetAsync(string.format("assets/%d/versions", game.PlaceId))
		local versionData = HttpService:JSONDecode(json)
		local latestVersion = versionData[1].VersionNumber
		text = string.format("%s (Latest: %d)", text, latestVersion)
	end)

	return text
end

local function createReactPage(parent: GuiObject?): GuiObject
	return Create'Frame'
	{
		Name = 'InExperienceMenuPage',
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(0, 0),
		Visible = false ,
		Parent = parent,
	}
end

local function CreateSettingsHub()
	local this = {}
	this.Visible = false
	this.Active = true
	this.Pages = {CurrentPage = nil, PageTable = {}}
	this.MenuStack = {}
	this.TabHeaders = {}
	this.BottomBarButtons = {}
	this.BottomBarButtonsComponents = {}
	this.ResizedConnection = nil
	this.BackBarVisibleConnection = nil
	if Flags.EngineFeatureTeleportHistoryButtons then
		this.FrontBarVisibleConnection = nil
	end
	this.PreferredTransparencyChangedConnection = nil
	this.TabConnection = nil

	this.LeaveGamePage = require(RobloxGui.Modules.Settings.Pages.LeaveGame)
	this.LeaveGameUpsellPage = if Flags.GetFFlagEnableLeaveGameUpsellEntrypoint() then require(RobloxGui.Modules.Settings.Pages.LeaveGameUpsell.LeaveGameUpsell) else nil
	this.ResetCharacterPage = require(RobloxGui.Modules.Settings.Pages.ResetCharacter)
	-- remove utility CreateSignal upon removing this flag
	this.SettingsShowSignal = if Flags.GetFFlagPackagifySettingsShowSignal() then SettingsShowSignal else utility:CreateSignal()
	this.CurrentPageSignal = if Flags.GetFFlagPackagifySettingsShowSignal() then SettingsUtility.CreateSignal() else utility:CreateSignal()
	local showBottomBarSignal, setShowBottomBarSignal = createSignal(false)
	this.showBottomBarSignal = showBottomBarSignal
	this.setShowBottomBarSignal = setShowBottomBarSignal
	this.OpenStateChangedCount = 0
	this.BottomButtonFrame = nil
	if Flags.FFlagRelocateMobileMenuButtons then
		this.addMenuKeyBindings = nil
		this.removeMenuKeyBindings = nil
	end
	if Flags.FFlagIEMFocusNavSupportNewButtons then
		this.ResumeMenuButton = nil
	end
	this.hasMicPermissions = false
	if Flags.GetFFlagEnableLeaveGameUpsellEntrypoint() then
		this.checkedUpsell = false
		this.leaveGameUpsellProp = VoiceConstants.PHONE_UPSELL_VALUE_PROP.None
		this.sessionStartTime = os.time()
	end
	this.isFetchingMicPermissions = true
	if Flags.FFlagAddUILessMode and Flags.FIntAddUILessModeVariant ~= 0 then
		this.uiLessStore = CoreGuiCommonStores.GetUILessStore(false)
	end
	this.PageTitleLabel = nil
	this.PageTitleCloseButton = nil
	this.PageTitleHeader = nil

	this.isMuted = nil
	this.lastVoiceRecordingIndicatorTextUpdated = nil

	this.playSessionId = ""
	if Flags.EngineFeatureRbxAnalyticsServiceExposePlaySessionId then
		this.playSessionId = AnalyticsService:GetPlaySessionId()
	end

	this.reactPageAnalytics = ReactPageAnalytics.new()

	local pageChangeCon = nil
	local pageViewCanvasLock = nil

	local PoppedMenuEvent = Instance.new("BindableEvent")
	PoppedMenuEvent.Name = "PoppedMenu"
	this.PoppedMenu = PoppedMenuEvent.Event

	-- create early so ReactPages can mount to it
	this.ReactPage = nil :: GuiObject?
		this.ReactPage = createReactPage()

	local function getCurrentPageName(): string?
		local currentPage = this.Pages.CurrentPage
		return if currentPage then currentPage.Page.Name else nil
	end

	local function shouldShowHubBar(whichPage)
		whichPage = whichPage or this.Pages.CurrentPage
		return if isSideSheetEnabled then whichPage.ShouldShowHubBar == true else whichPage.ShouldShowBottomBar == true
	end

	local function updatePageTitleHeader(page)
		if not shouldShowHubBar(page) or not page.TabHeader then
			this.PageTitleLabel.Text = ""
			return
		end

		this.PageTitleLabel.Text = page.TabHeader.TabLabel.Title.Text
	end

	local function setTabHeaderSelection(pageToSwitchTo)
		if not Flags.FFlagIEMTabFocusNav then 
			return 
		end
		local tabHeader = pageToSwitchTo:GetTabHeader()
		if not tabHeader then 
			return 
		end
		for _, selectable in pageToSwitchTo.FirstSelectableObjects do
			selectable.NextSelectionUp = tabHeader
			tabHeader.NextSelectionDown = selectable
		end
	end

	local function updateTabHeaderWrapping()
		if not Flags.FFlagIEMTabFocusNav then return end
		for _, tabHeader in this.TabHeaders do
			tabHeader.NextSelectionLeft = nil
			tabHeader.NextSelectionRight = nil
		end
		local count = #this.TabHeaders
		if count < 2 then return end
		this.TabHeaders[1].NextSelectionLeft = this.TabHeaders[count]
		this.TabHeaders[count].NextSelectionRight = this.TabHeaders[1]
	end

	local function setBottomBarSelection(pageToSwitchTo)
		if not this.BottomButtonFrame and not pageToSwitchTo and (not Flags.FFlagRelocateMobileMenuButtons
			or Flags.FIntRelocateMobileMenuButtonsVariant == 0
			or Flags.FIntRelocateMobileMenuButtonsVariant == 2) then
			return
		end

		if this["ResumeButton"] then
			pageToSwitchTo.PageNextSelectionDown = this["ResumeButton"]
		elseif Flags.FFlagIEMFocusNavSupportNewButtons and Flags.FIntRelocateMobileMenuButtonsVariant == 2
			and this.ResumeMenuButton then
			pageToSwitchTo.PageNextSelectionDown = this.ResumeMenuButton
		end

		if Flags.FFlagIEMTabFocusNav and this.BottomButtonFrame then
			local tabHeader = pageToSwitchTo:GetTabHeader()

			-- Wire all tab headers Up → the resume button for circular navigation
			local resumeButton = this["ResumeButton"] or this.ResumeMenuButton
			if resumeButton then
				for page, _ in pairs(this.Pages.PageTable) do
					local header = page:GetTabHeader()
					if header then
						header.NextSelectionUp = resumeButton
					end
				end
			end
			for _, child in this.BottomButtonFrame:GetDescendants() do
				if child:IsA("GuiObject") and child.Selectable then
					child.NextSelectionDown = tabHeader
				end
			end
		end

		for _, selectable in pageToSwitchTo.LastSelectableObjects do
			this.BottomButtonFrame.SelectionBehaviorUp = Enum.SelectionBehavior.Escape
			this.BottomButtonFrame.NextSelectionUp = selectable
			selectable.NextSelectionDown = pageToSwitchTo.PageNextSelectionDown
			-- Leave Game Button may not follow button frame selection behavior when there are few rows in People
			local LeaveGameButton = this["LeaveGameButton"]
			if LeaveGameButton then
				LeaveGameButton.NextSelectionUp = selectable
			end
			if Flags.FFlagIEMFocusNavSupportNewButtons and Flags.FIntRelocateMobileMenuButtonsVariant == 2 then
				for _, child in this.BottomButtonFrame:GetDescendants() do
					if child:IsA("GuiObject") and child.Selectable then
						child.NextSelectionUp = selectable
					end
				end
			end
		end
		if #pageToSwitchTo.LastSelectableObjects < 1 then
			this.BottomButtonFrame.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
			this.BottomButtonFrame.NextSelectionUp = nil
			local LeaveGameButton = this["LeaveGameButton"]
			if LeaveGameButton then
				LeaveGameButton.NextSelectionUp = nil
			end
			if Flags.FFlagIEMFocusNavSupportNewButtons and Flags.FIntRelocateMobileMenuButtonsVariant == 2 then
				for _, child in this.BottomButtonFrame:GetDescendants() do
					if child:IsA("GuiObject") and child.Selectable then
						child.NextSelectionUp = if Flags.FFlagIEMTabFocusNav then pageToSwitchTo:GetTabHeader() else nil
					end
				end
			end
		end
	end

	local function shouldShowBottomBar(whichPage)
		whichPage = whichPage or this.Pages.CurrentPage

		if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 or Flags.FIntRelocateMobileMenuButtonsVariant == 2 then
			if utility:IsPortrait() or utility:IsSmallTouchScreen() then
				if not Theme.AlwaysShowBottomBar() then
					return false
				end
			end
		end

		return whichPage ~= nil and whichPage.ShouldShowBottomBar == true
	end

	local function shouldDisableDefaultScroll(whichPage)
		whichPage = whichPage or this.Pages.CurrentPage
		return whichPage ~= nil and whichPage.ShouldDisableDefaultScroll == true
	end

	local function setBottomBarBindings()
		if not this.Visible then
			return
		end

		if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 then
			for i = 1, #this.BottomBarButtons do
				local buttonTable = this.BottomBarButtons[i]
				local buttonName = buttonTable[1]
				local hotKeyTable = buttonTable[2]
				ContextActionService:BindCoreAction(buttonName, hotKeyTable[1], false, unpack(hotKeyTable[2]))
			end
		else
			if this.addMenuKeyBindings then
				this.addMenuKeyBindings()
			end
		end

		if this.BottomButtonFrame then
			this.BottomButtonFrame.Visible = true
		end
	end

	local function removeBottomBarBindings(delayBeforeRemoving)
		if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 then
			for _, hotKeyTable in pairs(this.BottomBarButtons) do
				ContextActionService:UnbindCoreAction(hotKeyTable[1])
			end
		else
			if this.removeMenuKeyBindings then
				this.removeMenuKeyBindings()
			end
		end

		local myOpenStateChangedCount = this.OpenStateChangedCount
		local removeBottomButtonFrame = function()
			if this.OpenStateChangedCount == myOpenStateChangedCount and this.BottomButtonFrame then
				this.BottomButtonFrame.Visible = false
			end
		end

		if delayBeforeRemoving then
			delay(delayBeforeRemoving, removeBottomButtonFrame)
		else
			removeBottomButtonFrame()
		end
	end

	local function updateButtonPosition(buttonName, position, size)
		if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 then
			-- We need to concat "ButtonButton" because addBottomBarButton creates name+"Button" and sends that to util.createButton
			-- which creates a button instance using name+"Button"...
			local buttonInstance = this.BottomButtonFrame:FindFirstChild(buttonName .. "ButtonButton", true)
			if not buttonInstance then
				return
			end
			buttonInstance.Position = position
			buttonInstance.Size = size
		end
	end

	local localeId = LocalizationService.RobloxLocaleId
	local localization = Localization.new(localeId)

	local function hideVoiceUx()
		local wholeButton = (this :: any).MuteButtonButton
		if wholeButton then
			wholeButton.Visible = false
			wholeButton:Destroy()
		end
		local tenFootButtonHeight = BOTTOM_BUTTON_10FT_SIZE
		local buttonSize = if isTenFootInterface then UDim2.new(0, 320, 0, tenFootButtonHeight) else UDim2.new(0, 260, 0, Theme.LargeButtonHeight)

		if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 then
			updateButtonPosition("LeaveGame", UDim2.new(0.5, if isTenFootInterface then -160 else -130, 0.5, -25), buttonSize)
			updateButtonPosition("ResetCharacter", UDim2.new(0.5, if isTenFootInterface then -550 else -400, 0.5, -25), buttonSize)
			updateButtonPosition("Resume", UDim2.new(0.5, if isTenFootInterface then 200 else 140, 0.5, -25), buttonSize)
		end
	end

	local function addBottomBarButtonOld(name, text, gamepadImage, keyboardImage, position, clickFunc, hotkeys, hotFunc)
		if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 then
			local buttonName = name .. "Button"
			local textName = name .. "Text"

			local size = UDim2.new(0,260,0,Theme.LargeButtonHeight)
			if isTenFootInterface then
				size = UDim2.new(0,320,0,BOTTOM_BUTTON_10FT_SIZE)
			end

			this[buttonName], this[textName] = utility:MakeStyledButton(name .. "Button", text, size, clickFunc, nil, this)
			Create "UIListLayout" {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,

				Parent = this[buttonName],
			}
			Create "UIPadding" {
				PaddingLeft = UDim.new(0.025, 0),

				Parent = this[buttonName],
			}
			-- replacing full width with flex grow width
			this[textName].Size = UDim2.new(0, 0, 1, 0)

			Create "UIFlexItem" {
				FlexMode = Enum.UIFlexMode.Grow,
				Parent = this[textName],
			}

			this[buttonName].Position = position
			this[buttonName].Parent = this.BottomButtonFrame
			if isTenFootInterface then
				this[buttonName].ImageTransparency = 1
			end

			this[textName].FontSize = Enum.FontSize.Size24
			local hintLabel = nil

			if not isTouchDevice then

				local hintName = name .. "Hint"
				local image = ""
				if UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1) or platform == Enum.Platform.XBoxOne then
					image = gamepadImage
				else
					image = keyboardImage
				end

				hintLabel = Create'ImageLabel'
				{
					Name = hintName,
					ZIndex = this.Shield.ZIndex + 2,
					BackgroundTransparency = 1,
					Image = image,
					LayoutOrder = -1 ,
					Parent = this[buttonName]
				};

				if image == keyboardImage then
					hintLabel.ImageColor3 = Theme.color("WhiteButtonText", Color3.new(1,1,1))
					hintLabel.ImageTransparency = Theme.transparency("WhiteButtonText", 1)
				end
				hintLabel.Position = UDim2.new(0,9,0.5,0)
				hintLabel.Size = UDim2.new(0,33,0,33)
				hintLabel.AnchorPoint = Vector2.new(0.0,0.5)
			end

			if isTenFootInterface then
				this[textName].FontSize = Enum.FontSize.Size36
			end

			UserInputService.InputBegan:connect(function(inputObject)

				if inputObject.UserInputType == Enum.UserInputType.Gamepad1 or inputObject.UserInputType == Enum.UserInputType.Gamepad2 or
					inputObject.UserInputType == Enum.UserInputType.Gamepad3 or inputObject.UserInputType == Enum.UserInputType.Gamepad4 then
					if hintLabel then
						hintLabel.Image = gamepadImage
						-- if isTenFootInterface then
						-- 	hintLabel.Size = UDim2.new(0,90,0,90)
						-- 	hintLabel.Position = UDim2.new(0,10,0.5,-45)
						-- else
						-- 	hintLabel.Size = UDim2.new(0,60,0,60)
						-- 	hintLabel.Position = UDim2.new(0,10,0,5)
						-- end
					end
				elseif inputObject.UserInputType == Enum.UserInputType.Keyboard then
					if hintLabel then
						hintLabel.Image = keyboardImage
						-- hintLabel.Size = UDim2.new(0,48,0,48)
						-- hintLabel.Position = UDim2.new(0,10,0,8)
					end
				end
			end)

			local hotKeyFunc = function(contextName, inputState, inputObject)
				if inputState == Enum.UserInputState.Begin then
					hotFunc()
				end
			end

			local hotKeyTable = {hotKeyFunc, hotkeys}
			this.BottomBarButtons[#this.BottomBarButtons + 1] = {buttonName, hotKeyTable}
		end
	end

	local buttonImageAppend = ""

	if isTenFootInterface then
		buttonImageAppend = "@2x"
	end

	local buttonB, buttonX, buttonY

	if Flags.FFlagEnableConsoleExpControls then
		buttonB = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonB)
		buttonX = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX)
		buttonY = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonY)
	else
		buttonB = "rbxasset://textures/ui/Controls/DesignSystem/ButtonB" .. buttonImageAppend .. ".png"
		buttonX = "rbxasset://textures/ui/Controls/DesignSystem/ButtonX" .. buttonImageAppend .. ".png"
		buttonY = "rbxasset://textures/ui/Controls/DesignSystem/ButtonY" .. buttonImageAppend .. ".png"
	end

	local buttonStart = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonStart)

	local voiceChatServiceConnected = false
	local muteChangedEvent = nil
	local settingShowSignalEvent = nil
	local function setupVoiceListeners()
		if game:GetEngineFeature("VoiceChatSupported")
			and not voiceChatServiceConnected
		then
			voiceChatServiceConnected = true
			local function showUI()
				this.VoiceRecordingText.Visible = true
				local VCS = VoiceChatServiceManager:getService()
				VCS.StateChanged:Connect(function(_oldState, newState)
					if newState == (Enum :: any).VoiceChatState.Joined then
						-- If voice has been turned off, but now rejoined
						this.VoiceRecordingText.Visible = true
					end
				end)
				VoiceChatServiceManager:SetupParticipantListeners()
				local callback = function(response)
					this.hasMicPermissions = response.hasMicPermissions
				end
				getCamMicPermissions(callback, nil, true, "PermissionsButtons.getPermissions")
				muteChangedEvent = VoiceChatServiceManager.muteChanged.Event:Connect(function(muted)
					this.isMuted = muted
					this.lastVoiceRecordingIndicatorTextUpdated = tick()
					this.voiceRecordingIndicatorTextMotor:setGoal(Otter.instant(0))
					if this.isMuted then
						this.VoiceRecordingText.Text = tryTranslate("InGame.CommonUI.Label.MicOff", "Mic Off")
					else
						this.VoiceRecordingText.Text = tryTranslate("InGame.CommonUI.Label.MicOnRecording", "Mic On (recording audio)")
					end
				end)
			end
			local function hideUI()
				this.VoiceRecordingText.Visible = false
				hideVoiceUx()
				if muteChangedEvent then
					muteChangedEvent:Disconnect()
				end
				if settingShowSignalEvent then
					settingShowSignalEvent:Disconnect()
				end
			end

			if VoiceChatServiceManager.voiceUIVisible then
				showUI()
			end
			VoiceChatServiceManager.showVoiceUI.Event:Connect(showUI)
			VoiceChatServiceManager.hideVoiceUI.Event:Connect(hideUI)
		end
	end

	if not FFlagSettingsHubRaceConditionFix then
		setupVoiceListeners()
	end

	local resetEnabled = true
	local function setResetEnabled(value)
		resetEnabled = value
		if this.ResetCharacterButton then
			this.ResetCharacterButton.Selectable = value
			this.ResetCharacterButton.Active = value
			this.ResetCharacterButton.Enabled.Value = value
			local resetHint = this.ResetCharacterButton:FindFirstChild("ResetCharacterHint")
			if resetHint then
				resetHint.ImageColor3 = (value and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(100, 100, 100))
			end
			local resetButtonText = this.ResetCharacterButton:FindFirstChild("ResetCharacterButtonTextLabel")
			if resetButtonText then
				resetButtonText.TextColor3 = (value and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(100, 100, 100))
			end
		end
	end

	local customCallback = nil
	function this:GetRespawnBehaviour()
		if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
			return this:GetExperienceControlStore().getCanRespawn(false), this:GetExperienceControlStore().getCustomRespawnCallback(false)
		else
			return resetEnabled, customCallback
		end
	end

	this.RespawnBehaviourChangedEvent = Instance.new("BindableEvent")

	StarterGui:RegisterSetCore("ResetButtonCallback", function(callback)
		local isBindableEvent = typeof(callback) == "Instance" and callback:IsA("BindableEvent")
		if isBindableEvent or type(callback) == "boolean" then
			this.ResetCharacterPage:SetResetCallback(callback)
		else
			warn("ResetButtonCallback must be set to a BindableEvent or a boolean")
		end
		local resetEnabledValue = if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then this:GetExperienceControlStore().getCanRespawn(false) else resetEnabled
		if callback == false then
			if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
				this:GetExperienceControlStore().setCanRespawn(false)
			else
				setResetEnabled(false)
			end
			if isSideSheetEnabled then
				InExperienceSideSheet.setIsRespawnEnabled(false)
			end
		elseif not resetEnabledValue and (isBindableEvent or callback == true) then
			if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
				this:GetExperienceControlStore().setCanRespawn(true)
			else
				setResetEnabled(true)
			end
			if isSideSheetEnabled then
				InExperienceSideSheet.setIsRespawnEnabled(true)
			end
		end
		if isBindableEvent then
			if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
				this:GetExperienceControlStore().setCustomRespawnCallback(callback)
			else
				customCallback = callback
			end
		end
		if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
			this.RespawnBehaviourChangedEvent:Fire(this:GetExperienceControlStore().getCanRespawn(false), this:GetExperienceControlStore().getCustomRespawnCallback(false))
		else
			this.RespawnBehaviourChangedEvent:Fire(resetEnabled, customCallback)
		end
	end)

	StarterGui:RegisterGetCore("ResetButtonCallback", function()
		local isResetEnabled, _ = this:GetRespawnBehaviour()
		return isResetEnabled
	end)

	local setVisibilityInternal = nil

	local getCanRespawn, setCanRespawn = createSignal(true)
	local getCustomRespawnCallback, setCustomRespawnCallback = createSignal(nil)

	function this:GetExperienceControlStore(): ExperienceControlStore
		local handleSetCanRespawn = function(canRespawn: boolean)
			setCanRespawn(canRespawn)
			if this.ResetCharacterButton then
				this.ResetCharacterButton.Selectable = canRespawn
				this.ResetCharacterButton.Active = canRespawn
				this.ResetCharacterButton.Enabled.Value = canRespawn
				local resetHint = this.ResetCharacterButton:FindFirstChild("ResetCharacterHint")
				if resetHint then
					resetHint.ImageColor3 = (canRespawn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(100, 100, 100))
				end
				local resetButtonText = this.ResetCharacterButton:FindFirstChild("ResetCharacterButtonTextLabel")
				if resetButtonText then
					resetButtonText.TextColor3 = (canRespawn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(100, 100, 100))
				end
			end
		end

		return {
			getCanRespawn = getCanRespawn,
			getCustomRespawnCallback = getCustomRespawnCallback,
			setCanRespawn = handleSetCanRespawn,
			setCustomRespawnCallback = setCustomRespawnCallback,
			onLeaveGame = function(source: string)
				if not this:GetVisibility() then
					return
				end

				this:AddToMenuStack(this.Pages.CurrentPage)
				this.HubBar.Visible = false
				if Flags.GetFFlagEnableLeaveGameUpsellEntrypoint() and this.leaveGameUpsellProp ~= VoiceConstants.PHONE_UPSELL_VALUE_PROP.None then
					this:SwitchToPage(this.LeaveGameUpsellPage, false)
				else
					this:SwitchToPage(this.LeaveGamePage, false, nil, true)
				end

				TelemetryService:LogCounter(MenuLeaveGameTelemetryConfig, {
					customFields = {
						source = source,
					},
				})
			end,
			onRespawn = function(source: string)
				if not getCanRespawn(false) then
					return
				end

				this:AddToMenuStack(this.Pages.CurrentPage)
				this.HubBar.Visible = false
				this:SwitchToPage(this.ResetCharacterPage, false, nil, true)

				TelemetryService:LogCounter(MenuResetCharacterTelemetryConfig, {
					customFields = {
						source = source,
					},
				})
			end,
			onResume = function(source: string)
				if Flags.FFlagAddUILessMode then
					this:SetVisibility(false, nil, nil, nil, source)
				else
					this:SetVisibility(false)
				end

				if Flags.FFlagAddUILessMode and Flags.FIntAddUILessModeVariant ~= 0 and this.uiLessStore.getUILessModeEnabled(false) then
					this.uiLessStore.setUIVisible(false)
				end

				AnalyticsService:SetRBXEventStream(
					Constants.AnalyticsTargetName,
					Constants.AnalyticsResumeGameName,
					Constants.AnalyticsMenuActionName,
					{
						source = source,
						playsessionid = this.playSessionId ,
						universeid = tostring(game.GameId) ,
					}
				)

				TelemetryService:LogCounter(MenuResumeTelemetryConfig, {
					customFields = {
						source = source,
					},
				})
			end,
		}
	end

	local mountMenuButtons = if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0
		then function()
			if this.BottomButtonFrameRoot then
				return
			end

			local experienceControlStore = this:GetExperienceControlStore()

			this.BottomButtonFrameRoot = ReactRoblox.createRoot(this.BottomButtonFrame)
			this.BottomButtonFrameRoot:render(React.createElement(MenuButtonsContainer, {
				onLeaveGame = experienceControlStore.onLeaveGame,
				onRespawn = experienceControlStore.onRespawn,
				onResume = experienceControlStore.onResume,
				setAddMenuKeyBindings = function(addMenuKeyBindings: () -> ())
					-- Passes the addKeyBindings function from MenuButtonsContainer to SettingsHub so it can be used here
					this.addMenuKeyBindings = addMenuKeyBindings
				end,
				setRemoveMenuKeyBindings = function(removeMenuKeyBindings: () -> ())
					-- Passes the removeKeyBindings function from MenuButtonsContainer to SettingsHub so it can be used here
					this.removeMenuKeyBindings = removeMenuKeyBindings
				end,
				getVisibility = function()
					return this.GetVisibility()
				end,
			getCanRespawn = experienceControlStore.getCanRespawn,
			currentPageChangeSignal = if SettingsFlags.FFlagAddTraversalHistoryReactMenuButtons then this.CurrentPageSignal else nil,
			setResumeMenuButton = if Flags.FFlagIEMFocusNavSupportNewButtons then function(button: GuiObject?)
				this.ResumeMenuButton = button
				if Flags.FFlagIEMFocusNavSupportNewButtons and (not GuiService.SelectedCoreObject or not GuiService.SelectedCoreObject:IsDescendantOf(this.Shield)) then
					GuiService.SelectedCoreObject = button
				end
			end else nil,
		}))
		end
		else nil :: never

	local unmountMenuButtons = if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0
		then function()
			if this.BottomButtonFrameRoot then
				this.BottomButtonFrameRoot:unmount()
				this.BottomButtonFrameRoot = nil
			end
		end
		else nil :: never

	-- lute-lint-ignore(noNestedReactDefinitions): pre-dates the lint rule
	local function createGui()
		local PageViewSizeReducer = 0
		if utility:IsSmallTouchScreen() then
			PageViewSizeReducer = 5
		end

		this.ClippingShield = Create'Frame'
		{
			Name = "SettingsClippingShield",
			Size = SETTINGS_SHIELD_SIZE,
			Position = SETTINGS_SHIELD_ACTIVE_POSITION,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			BackgroundTransparency = 1,
			Visible = true,
			ZIndex = SETTINGS_BASE_ZINDEX,
			Parent = RobloxGui
		};


		local ShieldInstanceType = "ImageButton"

		this.CanvasGroup = Create("CanvasGroup")
		{
			Name = "CanvasGroup",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			GroupTransparency = 0,
			Visible = false,
			Parent = this.ClippingShield
		}

		this.Shield = Create(ShieldInstanceType)
		{
			Name = "SettingsShield",
			Size = UDim2.new(1,0,1,0),
			Position = SETTINGS_SHIELD_INACTIVE_POSITION,
			BackgroundTransparency = SETTINGS_SHIELD_TRANSPARENCY,
			BackgroundColor3 = SETTINGS_SHIELD_COLOR,
			BorderSizePixel = 0,
			Visible = false,
			Active = true,
			ZIndex = SETTINGS_BASE_ZINDEX,
			Parent = this.ClippingShield
		};
		this.VRShield = Create("Frame") {
			Name = "VRBackground",
			Parent = this.Shield,

			BackgroundColor3 = SETTINGS_SHIELD_COLOR,
			BackgroundTransparency = SETTINGS_SHIELD_TRANSPARENCY,
			Position = UDim2.new(0, -4, 0, 24),
			Size = UDim2.new(1, 8, 1, -40),
			BorderSizePixel = 0,

			Visible = false
		}

		local canGetCoreScriptVersion = game:GetEngineFeature("CoreScriptVersionEnabled")

		if canGetCoreScriptVersion then
			this.VersionContainer = Create("ScrollingFrame") {
				Name = "VersionContainer",
				Parent = this.Shield,

				CanvasSize = UDim2.new(0, 0, 0, VERSION_BAR_HEIGHT),
				BackgroundColor3 = SETTINGS_SHIELD_COLOR,
				BackgroundTransparency = SETTINGS_SHIELD_TRANSPARENCY,
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(1, 0, 0, VERSION_BAR_HEIGHT),
				AnchorPoint = Vector2.new(0,1),
				BorderSizePixel = 0,
				AutoLocalize = false,
				ScrollingDirection = Enum.ScrollingDirection.X,
				ScrollBarThickness = 0,

				ZIndex = 5,

				Visible = false
			}
		else
			this.VersionContainer = Create("Frame") {
				Name = "VersionContainer",
				Parent = this.Shield,

				BackgroundColor3 = SETTINGS_SHIELD_COLOR,
				BackgroundTransparency = SETTINGS_SHIELD_TRANSPARENCY,
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(1, 0, 0, VERSION_BAR_HEIGHT),
				AnchorPoint = Vector2.new(0,1),
				BorderSizePixel = 0,
				AutoLocalize = false,

				ZIndex = 5,

				Visible = false
			}
		end

		local _versionContainerLayout = Create("UIListLayout") {
			Name = "VersionContainer",
			Parent = this.VersionContainer,

			Padding = UDim.new(0,6),
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		}

		local function addSizeToLabel(label)
			local marginSize = 6
			local defaultSize = UDim2.new(0.2, -6, 1, 0)
			label.Size = canGetCoreScriptVersion and UDim2.new(0, label.TextBounds.X + marginSize, 0, VERSION_BAR_HEIGHT) or defaultSize
		end
		if Flags.GetFFlagDisplayServerChannel() then
			this.ServerChannelLabel = Create("TextLabel") {
				Name = "ServerChannelLabel",
				Parent = this.VersionContainer,
				LayoutOrder = 3,
				BackgroundTransparency = 1,
				TextColor3 = Color3.new(1,1,1),
				TextSize = Theme.textSize(isTenFootInterface and 28 or (utility:IsSmallTouchScreen() and 14 or 20)),
				Text = "Server Channel: ...",
				Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				ZIndex = 5
			}
			spawn(function()
				local serverChannelString = "Server Channel: "
				if shouldTryLocalizeVersionLabels then
					serverChannelString = tryTranslate("InGame.HelpMenu.Label.ServerChannel", "Server Channel: ")
				end
				this.ServerChannelLabel.Text = serverChannelString..GetServerChannelBlocking()
				addSizeToLabel(this.ServerChannelLabel)
				this.ServerChannelLabel.TextScaled = not (canGetCoreScriptVersion or this.ServerChannelLabel.TextFits)
			end)
		end

		this.ServerVersionLabel = Create("TextLabel") {
			Name = "ServerVersionLabel",
			Parent = this.VersionContainer,
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			TextColor3 = Color3.new(1,1,1),
			TextSize = Theme.textSize(isTenFootInterface and 28 or (utility:IsSmallTouchScreen() and 14 or 20)),
			Text = "Server Version: ...",
			Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = 5
		}
		spawn(function()
			local serverVersionString = "Server Version: "
			if shouldTryLocalizeVersionLabels then
				serverVersionString = tryTranslate("InGame.HelpMenu.Label.ServerVersion", "Server Version: ")
			end
			this.ServerVersionLabel.Text = serverVersionString..GetServerVersionBlocking()
			addSizeToLabel(this.ServerVersionLabel)
			this.ServerVersionLabel.TextScaled = not (canGetCoreScriptVersion or this.ServerVersionLabel.TextFits)
		end)

		local clientVersionString = "Client Version: "
		if shouldTryLocalizeVersionLabels then
			clientVersionString = tryTranslate("InGame.HelpMenu.Label.ClientVersion", "Client Version: ")
		end

		local robloxVersion = RunService:GetRobloxVersion()
		local success, result = pcall(function()
			return RunService.ClientGitHash
		end)

		if success then
			robloxVersion = string.format("%s (%.6s)", robloxVersion, result)
		end

		this.ClientVersionLabel = Create("TextLabel") {
			Name = "ClientVersionLabel",
			Parent = this.VersionContainer,
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			TextColor3 = Color3.new(1,1,1),
			TextSize = Theme.textSize(isTenFootInterface and 28 or (utility:IsSmallTouchScreen() and 14 or 20)),
			Text = clientVersionString..robloxVersion,
			Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = 5
		}
		addSizeToLabel(this.ClientVersionLabel)
		this.ClientVersionLabel.TextScaled = not (canGetCoreScriptVersion or this.ClientVersionLabel.TextFits)

		this.PlaceVersionLabel = Create("TextLabel") {
			Name = "PlaceVersionLabel",
			Parent = this.VersionContainer,
			BackgroundTransparency = 1,
			LayoutOrder = 3,
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = Theme.textSize(isTenFootInterface and 28 or (utility:IsSmallTouchScreen() and 14 or 20)),
			Text = "Place Version: ...",
			Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = 5,
		}
		local function setPlaceVersionText()
			local placeVersionString = "Place Version: "
			if shouldTryLocalizeVersionLabels then
				placeVersionString = tryTranslate("InGame.HelpMenu.Label.PlaceVersion", "Place Version: ")
			end
			this.PlaceVersionLabel.Text = placeVersionString..GetPlaceVersionText()
			addSizeToLabel(this.PlaceVersionLabel)
			this.PlaceVersionLabel.TextScaled = not (canGetCoreScriptVersion or this.PlaceVersionLabel.TextFits)
		end
		game:GetPropertyChangedSignal("PlaceVersion"):Connect(setPlaceVersionText)
		spawn(setPlaceVersionText)

		local shouldShowEnvLabel = not CachedPolicyService:IsSubjectToChinaPolicies()

		if shouldShowEnvLabel then
			this.EnvironmentLabel = Create("TextLabel") {
				Name = "EnvironmentLabel",
				Parent = this.VersionContainer,
				AnchorPoint = Vector2.new(0.5,0),
				BackgroundTransparency = 1,
				TextColor3 = Color3.new(1,1,1),
				LayoutOrder = 4,
				TextSize = Theme.textSize(isTenFootInterface and 28 or (utility:IsSmallTouchScreen() and 14 or 20)),
				Text = baseUrl,
				Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				ZIndex = 5,
				Visible = isTestEnvironment
			}
			addSizeToLabel(this.EnvironmentLabel)
			this.EnvironmentLabel.TextScaled = not (canGetCoreScriptVersion or this.EnvironmentLabel.TextFits)
		end

		if game:GetEngineFeature("GetPlaySessionIdEnabled") then
			local playSessionId = game:GetPlaySessionId()
			if playSessionId ~= '' then
				local playSessionIdString = "PlaySessionId: " .. playSessionId
				if RobloxTranslator then
					playSessionIdString = RobloxTranslator:FormatByKey("InGame.HelpMenu.Label.PlaySessionId", { RBX_STR = playSessionId })
				end
				this.PlaySessionIdLabel = Create("TextLabel") {
					Name = "PlaySessionIdLabel",
					Parent = this.VersionContainer,
					BackgroundTransparency = 1,
					LayoutOrder = 5,
					TextColor3 = Color3.new(1, 1, 1),
					TextSize = Theme.textSize(isTenFootInterface and 28 or (utility:IsSmallTouchScreen() and 14 or 20)),
					Text = playSessionIdString,
					Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
					TextXAlignment = Enum.TextXAlignment.Center,
					TextYAlignment = Enum.TextYAlignment.Center,
					ZIndex = 5,
				}
				addSizeToLabel(this.PlaySessionIdLabel)
				this.PlaySessionIdLabel.TextScaled = not (this.PlaySessionIdLabel.TextFits)
			end
		end

		-- This check relies on the fact that Archivable is false on the default playerscripts we
		-- insert but if a developer has overriden them Archivable will be true. This might be incorrect
		-- if a developer has code in their game to make things UnArchivable though.
		local function getOverridesPlayerScripts()
			if Flags.EngineFeaturePlayerScriptStatusProperty then
				local PlayerScriptStatusStrings = {
					[0] = "Unknown",
					[1] = "v3 Custom",
					[2] = "v3 Default",
					[3] = "v1 Custom",
					[4] = "v2 Default",
					[5] = "v2 Custom",
				}

				return PlayerScriptStatusStrings[StarterPlayer.PlayerModuleStatus]
			else

				local starterPlayerScripts = StarterPlayer:WaitForChild("StarterPlayerScripts", if Flags.FFlagRemoveLoadingTimeout then math.huge else nil)
				local playerScriptLoader = starterPlayerScripts:FindFirstChild("PlayerScriptsLoader")
				local playerModule = starterPlayerScripts:FindFirstChild("PlayerModule")
				if playerModule and playerScriptLoader then
					if not playerModule.Archivable then
						if playerScriptLoader.Archivable then
							if shouldTryLocalizeVersionLabels then
								return tryTranslate("InGame.CommonUI.Label.PossiblyCustom", "Possibly Custom")
							else
								return "Possibly Custom"
							end
						else
							if shouldTryLocalizeVersionLabels then
								return tryTranslate("InGame.CommonUI.Label.Default", "Default")
							else
								return "Default"
							end
						end
					end
				end
				local cameraScript = starterPlayerScripts:FindFirstChild("CameraScript")
				local controlScript = starterPlayerScripts:FindFirstChild("ControlScript")
				if cameraScript or controlScript then
					if shouldTryLocalizeVersionLabels then
						return tryTranslate("InGame.CommonUI.Label.CustomOld", "Custom Old")
					else
						return "Custom Old"
					end
				end
				if shouldTryLocalizeVersionLabels then
					return tryTranslate("InGame.CommonUI.Label.Custom", "Custom")
				else
					return "Custom"
				end
			end
		end

		this.OverridesPlayerScriptsLabel = Create("TextLabel") {
			Name = "OverridesPlayerScriptsLabel",
			Parent = this.VersionContainer,
			AnchorPoint = Vector2.new(0.5,0),
			BackgroundTransparency = 1,
			TextColor3 = Color3.new(1,1,1),
			LayoutOrder = 5,
			TextSize = Theme.textSize(isTenFootInterface and 28 or (utility:IsSmallTouchScreen() and 14 or 20)),
			Text = "PlayerScripts: ",
			Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = 5,
			Visible = false
		}

		spawn(function()
			local playerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
			if not Players.LocalPlayer then
				Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
			end
			if Flags.FFlagWaitPlayerModuleStatus then
				if StarterPlayer.PlayerModuleStatus == 0 then
					StarterPlayer:GetPropertyChangedSignal("PlayerModuleStatus"):Wait()
				end
			end

			local playerScriptsString = "PlayerScripts: "
			if shouldTryLocalizeVersionLabels then
				playerScriptsString = tryTranslate("InGame.HelpMenu.Label.PlayerScripts", "PlayerScripts: ")
			end

			local playerScriptStatus = getOverridesPlayerScripts()

			local isDefault = if Flags.EngineFeaturePlayerScriptStatusProperty
				then playerScriptStatus == "v3 Default"
				else playerScriptStatus == "Default"
			AnalyticsService:setRBXEventStream(Constants.AnalyticsTargetName, "player_scripts_status", "player_scripts_status_action", {
				defaultPlayerScripts = isDefault,
				placeID = tostring(game.PlaceId),
				rawValue = if Flags.GetFFlagNewEventIngestPlayerScriptsDimensions() then playerScriptStatus else nil,
				context = if Flags.GetFFlagNewEventIngestPlayerScriptsDimensions() then "IGMv1"else nil,
			})

			this.OverridesPlayerScriptsLabel.Text = playerScriptsString .. playerScriptStatus
			this.OverridesPlayerScriptsLabel.Visible = isTestEnvironment or playerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer)
			addSizeToLabel(this.OverridesPlayerScriptsLabel)
			this.OverridesPlayerScriptsLabel.TextScaled = not (canGetCoreScriptVersion or this.OverridesPlayerScriptsLabel.TextFits)

		end)

		if canGetCoreScriptVersion then
			local coreScriptVersionString = "Client CoreScript Version: "
			if shouldTryLocalizeVersionLabels then
				coreScriptVersionString = tryTranslate("InGame.HelpMenu.Label.ClientCoreScriptVersion", "Client CoreScript Version: ")
			end
			this.CoreScriptVersionLabel = Create("TextLabel") {
				Name = "CoreScriptVersionLabel",
				Parent = this.VersionContainer,
				LayoutOrder = 6,
				BackgroundTransparency = 1,
				TextColor3 = Color3.new(1, 1, 1),
				TextSize = Theme.textSize(isTenFootInterface and 28 or (utility:IsSmallTouchScreen() and 14 or 20)),
				Text = coreScriptVersionString..RunService:GetCoreScriptVersion(),
				Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				ZIndex = 5
			}
			addSizeToLabel(this.CoreScriptVersionLabel)

			local frame = this.VersionContainer
			_versionContainerLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				frame.CanvasSize = UDim2.new(0,_versionContainerLayout.AbsoluteContentSize.X, 0, VERSION_BAR_HEIGHT)
			end)
		end

		this.Modal = Create'TextButton' -- Force unlocks the mouse, really need a way to do this via UIS
		{
			Name = 'Modal',
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 0, 1, -1),
			Size = UDim2.new(1, 0, 1, 0),
			Modal = true,
			Text = '',
			Parent = this.Shield,
			Selectable = false
		}

		if Flags.FFlagSettingsHubIndependentBackgroundVisibility then
			this.DarkenBackground = Create("ImageButton")
			{
				Name = 'DarkenBackground',
				ZIndex = this.Shield.ZIndex-1,
				BackgroundTransparency = 1,
				BackgroundColor3 = if Flags.isInExperienceUIVREnabled
					then this.SettingsUIDelegate:getDarkBackgroundTheme().Color
					else Theme.color("DarkenBackground"),
				Size = UDim2.new(1,0,1,0),
				Parent = this.ClippingShield,
				AutoButtonColor = false,
				Visible = false,
			}
		else
			this.DarkenBackground = Create("Frame")
			{
				Name = 'DarkenBackground',
				ZIndex = this.Shield.ZIndex-1,
				BackgroundTransparency = 1,
				BackgroundColor3 = Theme.color("DarkenBackground"),
				Size = UDim2.new(1,0,1,0),
				Parent = this.ClippingShield,
			}
		end

		local menuPos = Theme.MenuContainerPosition(this.SettingsUIDelegate)
		this.MenuContainer = Create(ShieldInstanceType)
		{
			Name = 'MenuContainer',
			ZIndex = this.Shield.ZIndex,
			BackgroundTransparency = Theme.transparency("MenuContainer", 1),
			BackgroundColor3 = Theme.color("MenuContainer"),
			Position = menuPos.Position,
			Size = menuPos.Size,
			AnchorPoint = menuPos.AnchorPoint,
			AutomaticSize = menuPos.AutomaticSize,
			Parent = this.Shield
		}
			this.ReactPage.Parent = this.MenuContainer

		-- Container for non-React pages
		this.Page = Create'Frame'
		{
			Name = 'Page',
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.XY,
			Parent = this.MenuContainer
		}
			this.Page.SelectionGroup = true
			this.Page.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
			this.Page.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
			this.Page.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
			this.Page.SelectionBehaviorRight = Enum.SelectionBehavior.Stop

		local menuParent = this.Page
		this.MenuContainerPadding = Create'UIPadding'
		{
			Parent = menuParent,
		}
		if not isTenFootInterface then
			local topCornerInset = GuiService:GetGuiInset()
			local paddingTop = topCornerInset.Y
			-- Audio/Video permissions bar takes up padding, but not voice recording indicator.
			paddingTop = 0
			this.MenuContainerPadding.PaddingTop = UDim.new(0, paddingTop)
		end

		do
			local pad = Theme.HubPadding()
			this.MenuContainer.AutoButtonColor = false
			this.MenuContainerPadding.PaddingLeft = pad.PaddingLeft
			this.MenuContainerPadding.PaddingRight = pad.PaddingRight
			this.MenuContainerPadding.PaddingBottom = pad.PaddingBottom
			this.MenuContainerPadding.PaddingTop = pad.PaddingTop

			Create'UICorner'
			{
				CornerRadius = Theme.MenuContainerCornerRadius,
				Parent = this.MenuContainer,
			}

		end

		local setMicPermissionsCallback = function(response)
			this.hasMicPermissions = response.hasMicPermissions
			this.isFetchingMicPermissions = false
		end
		getCamMicPermissions(setMicPermissionsCallback, nil, true)

		this.SettingsShowSignal:connect(function(isOpen)
			if isOpen then
					if VoiceChatServiceManager:IsSeamlessVoice() and not VoiceChatServiceManager.voiceUIVisible then
						if Flags.FFlagVoiceRewarmTelemetry then
							local universeId, placeId, playSessionId, voiceSessionId = VoiceChatServiceManager:GetConnectDisconnectButtonAnalyticsData(true)
							VoiceChatServiceManager.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId(
								"shown", universeId, placeId, playSessionId, voiceSessionId, VoiceChatServiceManager.joinVoiceButtonContext
							)
						else
							VoiceChatServiceManager.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("shown", VoiceChatServiceManager:GetConnectDisconnectButtonAnalyticsData(true))
						end
					elseif VoiceChatServiceManager:IsSeamlessVoice() and VoiceChatServiceManager.voiceUIVisible then
						VoiceChatServiceManager.Analytics:reportLeaveVoiceButtonEvent("shown", VoiceChatServiceManager:GetConnectDisconnectButtonAnalyticsData(true))
					end

				if VoiceChatServiceManager:UserVoiceEnabled() then
					-- We may still be waiting for user to accept or deny mic permissions. If we are still waiting, don't fire the analytic event
					if this.isFetchingMicPermissions then
						return
					end
				end

				local userVoiceUpsellEligible = VoiceChatServiceManager:UserOnlyEligibleForVoice()
					or (VoiceChatServiceManager:UserVoiceEnabled() and not this.hasMicPermissions)

				-- Don't fetch age verification overlay data if user is not eligible for upsell
				if not userVoiceUpsellEligible then
					return
				end
			end
		end)

		this.MenuListLayout = Create'UIListLayout'
		{
			Name = "MenuListLayout",
			FillDirection = Enum.FillDirection.Vertical,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = menuParent
		}

		do
			this.HubBar = Create'ImageLabel'
			{
				Name = "HubBar",
				BackgroundColor3 = Theme.color("HubBarContainer"),
				BackgroundTransparency = Theme.transparency("HubBarContainerTransparency"),
				ZIndex = this.Shield.ZIndex + 1,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(0.5, 0),
				LayoutOrder = 0,
				Parent = menuParent
			}

			if not isSideSheetEnabled then
				Create'Frame'
				{
					BackgroundColor3 = Theme.color("Divider"),
					BackgroundTransparency = Theme.transparency("Divider"),
					BorderSizePixel = 0,
					Size = UDim2.new(1,0,0,1),
					Position = UDim2.new(0,0,1,0),
					AnchorPoint = Vector2.new(0,1),
					Parent = this.HubBar,
				}
			end
		end

		if isSideSheetEnabled then
			this.PageTitleHeader = Create'Frame'
			{
				Name = "PageTitleHeader",
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				LayoutOrder = 0,
				Parent = this.HubBar,
				ZIndex = this.Shield.ZIndex + 1,
			}

			Create'UIPadding'
			{
				PaddingLeft = UDim.new(0, 12),
				PaddingRight = UDim.new(0, 12),
				Parent = this.PageTitleHeader,
			}

			this.PageTitleLabel = Create'TextLabel'
			{
				Name = "Title",
				BackgroundTransparency = 1,
				Size = UDim2.new(1, -36, 0, 0),
				Position = UDim2.new(0, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				AutomaticSize = Enum.AutomaticSize.Y,
				Text = "",
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Color3.new(1, 1, 1),
				Font = Theme.font(Enum.Font.SourceSansBold, "Confirmation"),
				FontSize = Theme.fontSize(Enum.FontSize.Size36, "Confirmation"),
				Parent = this.PageTitleHeader,
			}
		end

		this.HubBarListLayout = Create'UIListLayout'
		{
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = this.HubBar
		}

		if not Flags.FFlagAddTraversalBackButton then
			if Flags.EngineFeatureTeleportHistoryButtons then
				this.BackBarRef = Roact.createRef()
				this.FrontBarRef = Roact.createRef()
				this.BackBar = Roact.createElement(RoactAppExperiment.Provider, {
						value = IXPService,
					},
					{
						AppStyleProvider = Roact.createElement(AppStyleProvider, {
							style = {
								themeName = DarkColorMode,
							} ,
						}, {
							ButtonsFrame = Roact.createElement("Frame", {
								BackgroundTransparency = 1,
								LayoutOrder = -1,
								AutomaticSize = Enum.AutomaticSize.Y,
								Size = UDim2.new(1, 0, 0, 0)
							}, {
								BackButton = Roact.createElement(MenuBackButton, {
									BackBarRef = this.BackBarRef,
									HubBar = this.HubBar,
									LayoutOrder = 1,
								}),
								FrontButton = Roact.createElement(MenuFrontButton, {
									FrontBarRef = this.FrontBarRef,
									HubBar = this.HubBar,
									LayoutOrder = 2,
								}),
							})
						})
					})
				Roact.mount(this.BackBar, menuParent, "BackBar")
			else
				this.BackBarRef = Roact.createRef()
				this.BackBar = Roact.createElement(RoactAppExperiment.Provider, {
						value = IXPService,
					}, {
						AppStyleProvider = Roact.createElement(AppStyleProvider, {
							style = {
								themeName = DarkColorMode,
							} ,
						}, {
							BackButton = Roact.createElement(MenuBackButton,{BackBarRef=this.BackBarRef, HubBar=this.HubBar}),
						})
					})
				Roact.mount(this.BackBar, menuParent, "BackBar")
			end
		end

		if utility:IsSmallTouchScreen() then
			this.HubBar.Size = UDim2.new(0, RobloxGui.AbsoluteSize.X-100, 0, 50)
			this.HubBar.Position = UDim2.new(0.5,0,0,6)
		elseif isTenFootInterface then
			this.HubBar.Size = UDim2.new(0,1200,0,100)
			this.HubBar.Position = UDim2.new(0.5,0,0.1,0)
		else
			this.HubBar.Size = UDim2.new(0, InGameMenuConstants.HubBarWidth, 0, InGameMenuConstants.HubBarHeight)
			this.HubBar.Position = UDim2.new(0.5,0,0.1,0)
		end

		this.VoiceRecordingIndicatorFrame = Create'Frame'
			{
				Size = if Flags.ChromeEnabled then UDim2.new(1, 0, 0, 100) else UDim2.fromOffset(0, 100),
				Position = UDim2.new(0,0,0,0),
				Parent = this.HubBar,
				BackgroundTransparency = 1,
			}

		this.VoiceRecordingText = Create'TextLabel'
			{
				Parent = this.VoiceRecordingIndicatorFrame,
				Text = "",
				Visible = false,
				Position = UDim2.new(0,60,0,0),
				TextSize = 12,
				Font = AppFonts.default:getMedium(),
				Size = UDim2.fromScale(1, 1),
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextColor3 = Color3.fromRGB(255,255,255),
				BackgroundTransparency = 1,
			}

		if utility:IsSmallTouchScreen() then
			this.VoiceRecordingText.Size = UDim2.fromScale(1, 1)
			this.VoiceRecordingText.AnchorPoint = Vector2.new(0,0)
			if Flags.ChromeEnabled then
				this.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
				this.VoiceRecordingText.Position = UDim2.new(0,0,0,-60)
			else
				this.VoiceRecordingText.Position = UDim2.new(0,60,0,-60)
			end
		elseif isTenFootInterface then
			this.VoiceRecordingText.AnchorPoint = Vector2.new(0, 1)
			if Flags.ChromeEnabled then
				this.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
				this.VoiceRecordingText.Size = UDim2.new(1,0,0,100)
				this.VoiceRecordingText.Position = UDim2.new(0,0,0.1,0)
			else
				this.VoiceRecordingText.Size = UDim2.new(0,1200,0,100)
				this.VoiceRecordingText.Position = UDim2.new(0.5,0,0.1,0)
			end
		else
			this.VoiceRecordingText.AnchorPoint = Vector2.new(0, 1)
			if Flags.ChromeEnabled then
				this.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
				this.VoiceRecordingText.Size = UDim2.new(1, 0, 0, 60)
				this.VoiceRecordingText.Position = UDim2.new(0,0,0.1,0)
			else
				this.VoiceRecordingText.Size =
					UDim2.new(0, InGameMenuConstants.HubBarWidth, 0, InGameMenuConstants.HubBarHeight)
				this.VoiceRecordingText.Position = UDim2.new(0.5,0,0.1,0)
			end
		end

		this.voiceRecordingIndicatorTextMotor = Otter.createSingleMotor(0)
		this.voiceRecordingIndicatorTextMotor:onStep(function(value)
			this.VoiceRecordingText.TextTransparency = value
		end)

		spawn(function()
			RunService:BindToRenderStep("VoiceRecordingIndicator", 1, function()
				if this.isMuted ~= nil and this.lastVoiceRecordingIndicatorTextUpdated ~= nil then
					local timeDiff = tick() - this.lastVoiceRecordingIndicatorTextUpdated
					if timeDiff >= VOICE_RECORDING_INDICATOR_FADE_TIME and this.isMuted then
						this.voiceRecordingIndicatorTextMotor:setGoal(Otter.spring(1, SPRING_PARAMS))
						this.voiceRecordingIndicatorTextMotor:start()
					end
				end
			end)
		end)


		this.PageViewClipper = Create'Frame'
		{
			Name = 'PageViewClipper',
			BackgroundTransparency = 1,
			Size = UDim2.new(this.HubBar.Size.X.Scale,this.HubBar.Size.X.Offset,
				1, -this.HubBar.Size.Y.Offset - this.HubBar.Position.Y.Offset - PageViewSizeReducer),
			Position = UDim2.new(this.HubBar.Position.X.Scale, this.HubBar.Position.X.Offset,
				this.HubBar.Position.Y.Scale, this.HubBar.Position.Y.Offset + this.HubBar.Size.Y.Offset + 1),
			AnchorPoint = Vector2.new(0.5, 0),
			ClipsDescendants = true,
			LayoutOrder = 1,
			Parent = menuParent,
			SelectionGroup = true ,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop ,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop ,
			SelectionBehaviorDown = Enum.SelectionBehavior.Escape ,
			SelectionBehaviorUp = Enum.SelectionBehavior.Escape ,
		}


		if Flags.FFlagEnableConsoleExpControls and Flags.ChromeEnabled then
			this.PageViewPadding = Create'UIPadding'
			{
				Parent = this.PageViewClipper,
			}

			local ChromeService = require(RobloxGui.Modules.Chrome.Service)
			ChromeService:onShortcutBarChanged():connect(function()
				if utility:IsSmallTouchScreen() and ChromeService:getCurrentShortcutBar():get() ~= nil then
					this.PageViewPadding.PaddingBottom = UDim.new(0, Theme.ExtraPageBottomPaddingMobile)
					return
				end
				this.PageViewPadding.PaddingBottom = UDim.new(0, 0)
			end)
		end

		this.PageView = Create'ScrollingFrame'
		{
			Name = "PageView",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 2),
			Size = UDim2.new(1, 0, 1, -20),
			CanvasSize = UDim2.new(1, 0, 1, 0),
			ZIndex = this.Shield.ZIndex,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Selectable = false,
			ScrollBarThickness = Theme.DefaultScrollBarThickness,
			Parent = this.PageViewClipper,
		};
		this.PageView.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar

		this.PageViewInnerFrame = Create'Frame'
		{
			Name = "PageViewInnerFrame",
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = this.Shield.ZIndex,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Selectable = false,
			Parent = this.PageView,
			LayoutOrder = 1,
		};

		Create'UIPadding'
		{
			PaddingTop = UDim.new(0, 5),
			Parent = this.PageViewInnerFrame,
		}

		this.InnerCanvasGroupShow = Create("CanvasGroup")
		{
			Name = "InnerCanvasGroupShow",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			GroupTransparency = 0,
			Visible = false,
			Parent = this.PageViewInnerFrame
		}

		this.InnerCanvasGroupHide = Create("CanvasGroup")
		{
			Name = "InnerCanvasGroupHide",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			GroupTransparency = 0,
			Visible = false,
			Parent = this.PageViewInnerFrame
		}

		if UserInputService.MouseEnabled then
			this.PageViewClipper.Size = UDim2.new(this.HubBar.Size.X.Scale,this.HubBar.Size.X.Offset,
				0.5, -(this.HubBar.Position.Y.Offset - this.HubBar.Size.Y.Offset))
		end

		this.BottomButtonFrame = Create'Frame'
		{
			Name = "BottomButtonFrame",
			Size = this.HubBar.Size,
			Position = UDim2.new(0.5, -this.HubBar.Size.X.Offset/2, 1-this.HubBar.Position.Y.Scale-this.HubBar.Size.Y.Scale, -this.HubBar.Position.Y.Offset-this.HubBar.Size.Y.Offset),
			ZIndex = this.Shield.ZIndex + 1,
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			Parent = menuParent,
			Selectable = false ,
			SelectionGroup = true ,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop ,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop ,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop ,
		};
		this.BottomButtonFrame:GetPropertyChangedSignal("Visible"):Connect(function()
			this.setShowBottomBarSignal(this.BottomButtonFrame.Visible)
		end)

		local resumeFunc = function(source)
			if Flags.FFlagAddUILessMode then
				setVisibilityInternal(false, nil, nil, nil, source)
			else
				setVisibilityInternal(false)
			end

			if Flags.FFlagAddUILessMode and Flags.FIntAddUILessModeVariant ~= 0 and this.uiLessStore.getUILessModeEnabled(false) then
				this.uiLessStore.setUIVisible(false)
			end

			AnalyticsService:SetRBXEventStream(
				Constants.AnalyticsTargetName,
				Constants.AnalyticsResumeGameName,
				Constants.AnalyticsMenuActionName,
				{
					source = source,
					playsessionid = this.playSessionId ,
					universeid = tostring(game.GameId) ,
				}
			)
				GuiService.SelectedCoreObject = nil
		end

		if isSideSheetEnabled then
			this.PageTitleCloseButton = utility:MakeStyledImageButton(
				"PageTitleClose",
				"rbxasset://textures/ui/InspectMenu/x.png",
				UDim2.new(0, 40, 0, 40),
				UDim2.new(0, 16, 0, 16),
				function()
					resumeFunc(Constants.AnalyticsResumeXButtonSource)
				end,
				nil,
				this,
				"DefaultButton"
			)
			this.PageTitleCloseButton.AnchorPoint = Vector2.new(1, 0.5)
			this.PageTitleCloseButton.Position = UDim2.new(1, 0, 0.5, 0)
			
			local border = this.PageTitleCloseButton:FindFirstChild("Border")
			if border then
				border.Parent = nil
			end

			this.PageTitleCloseButton.Parent = this.PageTitleHeader
		end

		if not Flags.FFlagMenuButtonsMountWithIEM then
			if Flags.FFlagRelocateMobileMenuButtons and (Flags.FIntRelocateMobileMenuButtonsVariant == 1 or Flags.FIntRelocateMobileMenuButtonsVariant == 3 or (Flags.FIntRelocateMobileMenuButtonsVariant == 2 and not utility:IsSmallTouchScreen())) then
				mountMenuButtons()
			end
		end

		if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 or (Flags.FIntRelocateMobileMenuButtonsVariant == 2 and utility:IsSmallTouchScreen()) then
			this.BottomButtonFrame.Size = UDim2.new(1, 0, 0, 80)
		end

		this.MenuListLayout = Create'UIListLayout'
		{
			Padding = UDim.new(0, 12),
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = this.BottomButtonFrame
		}

		-- Outside taps land on the shield, which sits above DarkenBackground, and on the system
		-- scrim when that replaces the shield. Both have to record the shield close before the
		-- menu close logs it.
		local function recordShieldCloseSourceBesideSideSheet()
			if
				not (
					FFlagKeepSideSheetOpenBesideMenu
					and this.Visible
					and getSideSheetVisibility()
					and getHasRoomForPeoplePage()
				)
			then
				return
			end

			local pageName = getCurrentPageName()
			if doesMenuPageCloseSideSheet(pageName) then
				return
			end

			this._sideSheetCloseSource = SideSheetClosedSource.Shield
		end

		if Flags.FFlagEnableSystemScrimInSettingsHub then
			local systemScrimStore = require(CorePackages.Workspace.Packages.SystemScrim).SystemScrimSignalStore(false)
			systemScrimStore.backgroundScrimActivated.Event:Connect(function()
				recordShieldCloseSourceBesideSideSheet()
				if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
					this:GetExperienceControlStore().onResume(Constants.AnalyticsResumeShieldSource)
				else
					resumeFunc(Constants.AnalyticsResumeShieldSource)
				end
			end)
			-- TODO: APPEXP-3570 Removes Shield and migrate settings hub to new generation.
			this.Shield:GetPropertyChangedSignal("Visible"):Connect(function()
				systemScrimStore.setTransparency(1)
				systemScrimStore.setAutoDismiss(true)
				systemScrimStore.setVisibility(this.Shield.Visible)
			end)
		end

		this.Shield.Activated:Connect(function()
			recordShieldCloseSourceBesideSideSheet()
			if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
				this:GetExperienceControlStore().onResume(Constants.AnalyticsResumeShieldSource)
			else
				resumeFunc(Constants.AnalyticsResumeShieldSource)
			end
		end
		)

		if Flags.FFlagSettingsHubIndependentBackgroundVisibility then
			this.DarkenBackground.Activated:Connect(function()
				if FFlagKeepSideSheetOpenBesideMenu and this._isDarkenBackgroundHeldForSideSheet then
					-- The dim belongs to the open side sheet session, whether a page, a window, or
					-- nothing is currently beside it.
					if this.Visible then
						-- The old drawer scrim logged this tap as "shield". The menu close below
						-- takes the sheet with it, so the source has to be chosen before that close.
						this._sideSheetCloseSource = SideSheetClosedSource.Shield
						if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
							this:GetExperienceControlStore().onResume(Constants.AnalyticsResumeShieldSource)
						else
							resumeFunc(Constants.AnalyticsResumeShieldSource)
						end
					else
						toggleSideSheet(false)
						logSidesheetClosed(SideSheetClosedSource.Shield)
					end
					return
				end
				if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
					this:GetExperienceControlStore().onResume(Constants.AnalyticsResumeShieldSource)
				else
					resumeFunc(Constants.AnalyticsResumeShieldSource)
				end
				InExperienceAppChatModal.default:setVisible(false)
			end)
		end

        if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 then
			local leaveGameFunc = function()
				if Flags.FFlagPreventHiddenSwitchPage and this:GetVisibility() == false then
					return
				end

				this:AddToMenuStack(this.Pages.CurrentPage)
				this.HubBar.Visible = false
				removeBottomBarBindings()
				if Flags.GetFFlagEnableLeaveGameUpsellEntrypoint() and this.leaveGameUpsellProp ~= VoiceConstants.PHONE_UPSELL_VALUE_PROP.None then
					this:SwitchToPage(this.LeaveGameUpsellPage, nil, 1, true)
				else
					this:SwitchToPage(this.LeaveGamePage, nil, 1, true)
				end
			end

			local leaveGameText = "Leave"

			if InExperienceCapabilities.canNavigateHome then
				addBottomBarButtonOld("LeaveGame", leaveGameText, buttonX,
					"rbxasset://textures/ui/Settings/Help/LeaveIcon.png", UDim2.new(0.5,isTenFootInterface and -160 or -130,0.5,-25),
					leaveGameFunc, {Enum.KeyCode.L, if not (Flags.FFlagEnableConsoleExpControls and Flags.ChromeEnabled) then Enum.KeyCode.ButtonX else nil}, leaveGameFunc
				)
			end

			local resetCharFunc = function()
				if resetEnabled then
					this:AddToMenuStack(this.Pages.CurrentPage)
					this.HubBar.Visible = false
					removeBottomBarBindings()
					this:SwitchToPage(this.ResetCharacterPage, nil, 1, true)
				end
			end

			local RESET_TEXT = localization:Format(Constants.RespawnLocalizedKey)
			addBottomBarButtonOld("ResetCharacter", RESET_TEXT, buttonY,
				"rbxasset://textures/ui/Settings/Help/ResetIcon.png", UDim2.new(0.5,isTenFootInterface and -550 or -400,0.5,-25),
				resetCharFunc, {Enum.KeyCode.R, if not (Flags.FFlagEnableConsoleExpControls and Flags.ChromeEnabled) then Enum.KeyCode.ButtonY else nil}, resetCharFunc
			)

			local resumeGameText = "Resume"
			local resumeButtonFunc = function()
				resumeFunc(Constants.AnalyticsResumeButtonSource)
			end
			local resumeHotkeyFunc = function()
				resumeFunc(Constants.AnalyticsResumeGamepadSource)
			end
			addBottomBarButtonOld("Resume", resumeGameText, if Flags.FFlagEnableConsoleExpControls then buttonStart else buttonB,
				"rbxasset://textures/ui/Settings/Help/EscapeIcon.png", UDim2.new(0.5,isTenFootInterface and 200 or 140,0.5,-25),
				resumeButtonFunc, if not (Flags.FFlagEnableConsoleExpControls and Flags.ChromeEnabled) then {Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonStart} else {}, resumeHotkeyFunc
			)
		end

		if Flags.FFlagAddSwitchTabHintsToIEM then
			local function MountSwitchTabHint(props: {
				keycode: Enum.KeyCode,
				parent: Instance,
				layoutOrder: number?,
			})
				local SwitchTabHintContainer = Create "Frame" {
					Name = "SwitchTabHintContainer",
					Size = UDim2.fromScale(0, 1),
					BackgroundTransparency = 1,
					AutomaticSize = Enum.AutomaticSize.X,
					LayoutOrder = props.layoutOrder,
					Parent = props.parent,
				}

				local SwitchTabHintRoot = ReactRoblox.createRoot(SwitchTabHintContainer)
				SwitchTabHintRoot:render(React.createElement(React.Fragment, nil,
					React.createElement("UIListLayout", {
						Name = "SwitchTabHintCenterAlign",
						FillDirection = Enum.FillDirection.Vertical,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					}),
					React.createElement(FoundationProvider, {
						colorMode = Foundation.Enums.ColorMode.Dark,
						device = SettingsUtils.getDeviceType(),
					}, {
						["SwitchTabHint" .. props.keycode.Name] = React.createElement(SwitchTabHint, {
							keycode = props.keycode,
						})
					})
				))
			end

			this.TabHeaderContainer = Create "Frame" {
				Name = "TabHeaderContainer",
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Parent = this.HubBar,
				Visible = not isSideSheetEnabled,
			}

			this.TabHeaderContainerListLayout = Create "UIListLayout" {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalFlex = Enum.UIFlexAlignment.Fill,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = this.TabHeaderContainer,
			}

			MountSwitchTabHint({
				keycode = Enum.KeyCode.ButtonL1,
				parent = this.TabHeaderContainer,
				layoutOrder = -999 -- ordered first
			})
			MountSwitchTabHint({
				keycode = Enum.KeyCode.ButtonR1,
				parent = this.TabHeaderContainer,
				layoutOrder = 999 -- ordered last
			})
		end

		do
			this.HubBarContainer = Create'ImageLabel'
			{
				Name = "HubBarContainer",
				ZIndex = this.Shield.ZIndex + 2,
				BorderSizePixel = 0,
				BackgroundColor3 = Theme.color("HubBarContainer"),
				BackgroundTransparency = Theme.transparency("HubBarContainerTransparency"),
				Size = UDim2.new(1, 0, 1, 0),
				Position = UDim2.new(0, 0, 0, 0),
				Parent = if Flags.FFlagAddSwitchTabHintsToIEM then this.TabHeaderContainer else this.HubBar,
				Selectable = if Flags.FFlagIEMTabFocusNav then false else nil,
				SelectionGroup = if Flags.FFlagIEMTabFocusNav then true else nil,
				SelectionBehaviorUp = if Flags.FFlagIEMTabFocusNav then Enum.SelectionBehavior.Stop else nil,
				SelectionBehaviorLeft = if Flags.FFlagIEMTabFocusNav then Enum.SelectionBehavior.Stop else nil,
				SelectionBehaviorRight = if Flags.FFlagIEMTabFocusNav then Enum.SelectionBehavior.Stop else nil,
			}

			this.HubBar.ImageTransparency = 1
			this.HubBarListLayout.Parent = this.HubBarContainer

		end

		if isSubjectToDesktopPolicies() then
			this.FullScreenTitleBar = SettingsFullScreenTitleBar.mount({}, this.Shield, "FullScreenTitleBar")
		end

		local function cameraViewportChanged()
			Theme.viewportResized()
			utility:FireOnResized()
		end

		local viewportSizeChangedConn = nil
		local function onWorkspaceChanged(prop)
			if prop == "CurrentCamera" then
				cameraViewportChanged()
				if viewportSizeChangedConn then viewportSizeChangedConn:disconnect() end
				viewportSizeChangedConn = (workspace.CurrentCamera :: Camera):GetPropertyChangedSignal("ViewportSize"):Connect(cameraViewportChanged)
			end
		end
		onWorkspaceChanged("CurrentCamera")
		-- This is here in the case that createGUI gets called After voice is done initializing
		workspace.Changed:Connect(onWorkspaceChanged)
	end

	local function resizeBottomBarButtons()
		local bottomButtonFrameWidth = this.BottomButtonFrame.AbsoluteSize.X

		local numberOfButton = #this.BottomBarButtons
		if numberOfButton == 4 then
			bottomButtonFrameWidth = bottomButtonFrameWidth - 48 - 12
			numberOfButton = numberOfButton - 1
		end

		local maxButtonWidth = (bottomButtonFrameWidth - ((numberOfButton - 1) * 12) - 12) / numberOfButton
		if Flags.isInExperienceUIVREnabled then
			maxButtonWidth = this.SettingsUIDelegate:getBottomButtonSize(maxButtonWidth)
		end
		for i = 1, #this.BottomBarButtons do
			local button = this.BottomBarButtons[i]
			local buttonName = button[1]

			if buttonName ~= "MuteButtonButton" then
				this[buttonName].Size = UDim2.fromOffset(maxButtonWidth, this[button[1]].Size.Y.Offset)
			end
		end
	end

	local SIDE_SHEET_MIN_MENU_WIDTH = 150

	-- Whether the side sheet brought the People page up with it, which is only the case on a screen
	-- wide enough to hold both. Everything the pairing changes about the menu keys off this, so a
	-- narrower screen keeps the stand-alone menu even while it happens to show the People page.
	local function isSideSheetPairedWithPeoplePage(): boolean
		return FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
	end

	-- Android back reaches the menu directly, which beside the sheet would bring up half the pair.
	-- Route it through the sheet instead whenever the screen has room for the page, and whenever a
	-- sheet is already up, since that one has to be closed through the sheet either way. Only the
	-- People page pairing needs the room check; without it there is no pair, so Back keeps opening
	-- the menu when no sheet is up.
	local function shouldAndroidBackUseSideSheet(): boolean
		if FFlagSideSheetOpenPeoplePage and (getSideSheetVisibility() or getHasRoomForPeoplePage()) then
			return true
		end
		return FFlagKeepSideSheetOpenBesideMenu and getSideSheetVisibility()
	end

	local function shouldUseSideSheetPeoplePageLayout(): boolean
		return isSideSheetPairedWithPeoplePage() and getSideSheetVisibility() and getIsPeoplePageOpen()
	end

	-- Settings, Help, and the other menu pages use the same inset as the People page when the
	-- sheet stays open beside them. Leave and respawn do not: the sheet closes for those.
	local function shouldInsetMenuForSideSheet(): boolean
		if shouldUseSideSheetPeoplePageLayout() then
			return true
		end
		if not FFlagKeepSideSheetOpenBesideMenu or not isSideSheetEnabled then
			return false
		end
		if not getSideSheetVisibility() or not this.Visible or not getHasRoomForPeoplePage() then
			return false
		end

		local pageName = getCurrentPageName()
		return not doesMenuPageCloseSideSheet(pageName)
	end

	local function shouldShowSettingsHubModal(): boolean
		if FFlagKeepSideSheetOpenBesideMenu then
			return this.Visible and not shouldInsetMenuForSideSheet()
		end
		return this.Visible and not shouldUseSideSheetPeoplePageLayout()
	end

	-- The sheet drops its own scrim while a page sits beside it, since the menu's background
	-- already darkens the screen. It reads the People page pairing on its own.
	local function publishIsMenuShownBesideSideSheet()
		setIsMenuShownBesideSideSheet(shouldInsetMenuForSideSheet() and not shouldUseSideSheetPeoplePageLayout())
	end

	-- The People page animates alongside the side sheet, so both directions borrow the sheet's
	-- duration to land at the same time instead of using the stand-alone menu timing. The two
	-- read different state because of when they run: opening lays out before the menu switches
	-- to the People page, and closing happens after the sheet has already been hidden.
	local function getShieldOpenTweenTime(defaultTweenTime: number): number
		if not isSideSheetPairedWithPeoplePage() or not getSideSheetVisibility() then
			return defaultTweenTime
		end

		return getSideSheetAnimationDuration()
	end

	-- Closing the menu takes the sheet and the People page down partway through, so the parts of the
	-- close that run after that read the state the close started with rather than the live one.
	-- Reading it live would put the background fade and the shield movement on different curves
	-- within the same close, and leave the shield behind the sheet it is supposed to move with.
	local function shouldCloseShieldWithSideSheet(wasPeoplePageOpenWithSideSheet: boolean?): boolean
		if wasPeoplePageOpenWithSideSheet ~= nil then
			return wasPeoplePageOpenWithSideSheet
		end

		return shouldUseSideSheetPeoplePageLayout()
	end

	local function getShieldCloseTweenTime(defaultTweenTime: number, wasPeoplePageOpenWithSideSheet: boolean?): number
		if not shouldCloseShieldWithSideSheet(wasPeoplePageOpenWithSideSheet) then
			return defaultTweenTime
		end

		return getSideSheetAnimationDuration()
	end

	-- Width of the side sheet, or 0 when the menu should keep its stand-alone layout.
	local function getSideSheetMenuInset(): number
		local shouldInset = if FFlagKeepSideSheetOpenBesideMenu
			then shouldInsetMenuForSideSheet()
			else shouldUseSideSheetPeoplePageLayout()
		if not shouldInset then
			return 0
		end

		return getSideSheetDrawerWidth()
	end

	local function constrainMenuWidthForSideSheet(defaultWidth: number): number
		local drawerWidth = getSideSheetMenuInset()
		if drawerWidth <= 0 then
			return defaultWidth
		end

		-- The menu's own padding sits outside the hub bar this width is for, so leaving it in
		-- would push the page that much past the margin it is meant to keep from the screen.
		local padding = Theme.HubPadding()
		local availableWidth = getSideSheetMenuPageWidth(
			RobloxGui.AbsoluteSize.X,
			drawerWidth,
			padding.PaddingLeft.Offset + padding.PaddingRight.Offset
		)

		return math.max(SIDE_SHEET_MIN_MENU_WIDTH, math.min(defaultWidth, availableWidth))
	end

	-- Height the menu gives up to the hub bar and its own padding, which the page beside the
	-- sheet cannot use.
	local function getSideSheetMenuReservedHeight(barSize: number, extraTopPadding: number): number
		local padding = Theme.HubPadding()
		return barSize + padding.PaddingTop.Offset + padding.PaddingBottom.Offset + extraTopPadding
	end

	local function applySideSheetLayoutToMenuContainer(basePosition: UDim2, baseAnchorPoint: Vector2): (UDim2, Vector2)
		local drawerWidth = getSideSheetMenuInset()
		if drawerWidth <= 0 then
			return basePosition, baseAnchorPoint
		end

		-- The menu is centered on the screen, so centering it in the space beside the sheet is
		-- a shift of half the sheet's width. Deriving this from HubBar.AbsoluteSize instead would
		-- read a width that is a frame stale, which pushes the menu off the right of the screen.
		local horizontalOffset = drawerWidth / 2

		-- Centering vertically is what turns the height reserved for the margins into an equal
		-- gap above and below. On its own the menu hugs the bottom of small touch screens, which
		-- would hand the whole reservation to the top.
		return UDim2.new(basePosition.X.Scale, basePosition.X.Offset + horizontalOffset, 0.5, 0),
			Vector2.new(baseAnchorPoint.X, 0.5)
	end

	-- The menu page and the Chrome windows share one rectangle in DeviceSafeInsets coordinates,
	-- matching Display.getViewportSize() and IgnoreGuiInset ScreenGuis.
	local function applySharedMenuContainer(menuPos): (UDim2, Vector2, UDim2)
		local useSharedArea = FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet()
		local area = if useSharedArea then getBesideSideSheetWindowArea() else nil
		if area == nil then
			if FFlagKeepSideSheetOpenBesideMenu then
				this.MenuContainer.AutomaticSize = menuPos.AutomaticSize
			end
			local position, anchorPoint = applySideSheetLayoutToMenuContainer(menuPos.Position, menuPos.AnchorPoint)
			return position, anchorPoint, menuPos.Size
		end

		local shieldDeviceOrigin = this.ClippingShield.AbsolutePosition
			- GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets).Min
		this.MenuContainer.AutomaticSize = Enum.AutomaticSize.None
		return UDim2.fromOffset(area.position.X - shieldDeviceOrigin.X, area.position.Y - shieldDeviceOrigin.Y),
			Vector2.zero,
			UDim2.fromOffset(area.size.X, area.size.Y)
	end

	local function onScreenSizeChanged(didScreenSizeChange: boolean?)
		-- Use the menu's current width because the camera viewport can lag behind a rotation.
		-- Close only the People page when the paired layout no longer fits.
		if
			FFlagClosePeoplePageWhenNoRoomBesideSideSheet
			and shouldUseSideSheetPeoplePageLayout()
			and closePeoplePageWhenNoRoomBesideSideSheet(RobloxGui.AbsoluteSize.X)
		then
			return
		end

		-- A page beside the sheet takes the screen once a resize leaves no room for both.
		-- Opening the menu also runs this, before the requested page is current and while the
		-- caller still has the sheet up, so only a real resize may close it.
		if
			FFlagKeepSideSheetOpenBesideMenu
			and didScreenSizeChange
			and getSideSheetVisibility()
			and this.Visible
			and not getHasRoomForPeoplePage(false, RobloxGui.AbsoluteSize.X)
		then
			local pageName = getCurrentPageName()
			if not doesMenuPageCloseSideSheet(pageName) and not shouldUseSideSheetPeoplePageLayout() then
				setIsMenuShownBesideSideSheet(false)
				toggleSideSheet(false)
				logSidesheetClosed(SideSheetClosedSource.NoRoom)
				return
			end
		end

		local function getBackBarVisible()
			if not this.BackBarRef:getValue() then
				return false
			end
			return this.BackBarRef:getValue().Visible
		end

		local function getFrontBarVisible()
			if not this.FrontBarRef:getValue() then
				return false
			end
			return this.FrontBarRef:getValue().Visible
		end

		if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant == 2 then
			if this.Visible then
				if not (utility:IsPortrait() or utility:IsSmallTouchScreen()) or Theme.AlwaysShowBottomBar() then
					-- Mount when menu buttons move from top to bottom of IEM (portrait to landscape mode)
					if not this.BottomButtonFrameRoot then
						mountMenuButtons()
					end
					if this.PlayersPage then
						this.PlayersPage:UnmountMenuButtonsContainer()
					end
				else
					-- Mount when menu buttons move from bottom to top of IEM (landscape to portrait mode)
					if this.BottomButtonFrameRoot then
						unmountMenuButtons()
					end
					if this.PlayersPage then
						this.PlayersPage:CreateMenuButtonsContainer()
					end
				end
			end
		end

		local menuPos = Theme.MenuContainerPosition(this.SettingsUIDelegate)
		local largestPageSize = InGameMenuConstants.PageMaxHeight
		local fullScreenSize
		if Flags.isInExperienceUIVREnabled then
			fullScreenSize = this.SettingsUIDelegate:getFullScreenSize()
		else
			fullScreenSize = RobloxGui.AbsoluteSize.y
		end
		local bufferSize = (1-0.95) * fullScreenSize
		local isPortrait = utility:IsPortrait()

		if isTenFootInterface then
			largestPageSize = 800
			bufferSize = 0.07 * fullScreenSize
		elseif utility:IsSmallTouchScreen() then
			bufferSize = math.min(10, (1-0.99) * fullScreenSize)
		elseif Flags.isInExperienceUIVREnabled and VRService.VREnabled then
			bufferSize = 0
		end

		local menuContainerPosition, menuContainerAnchorPoint, menuContainerSize
		if FFlagKeepSideSheetOpenBesideMenu then
			menuContainerPosition, menuContainerAnchorPoint, menuContainerSize = applySharedMenuContainer(menuPos)
		else
			menuContainerPosition, menuContainerAnchorPoint =
				applySideSheetLayoutToMenuContainer(menuPos.Position, menuPos.AnchorPoint)
			menuContainerSize = menuPos.Size
		end
		this.MenuContainer.Size = menuContainerSize
		this.MenuContainer.Position = menuContainerPosition
		this.MenuContainer.AnchorPoint = menuContainerAnchorPoint

		local barSize = this.HubBar.Size.Y.Offset
		local extraSpace = bufferSize*2+barSize*2

		local extraTopPadding = 0
		if not Flags.FFlagAddTraversalBackButton then
			if getBackBarVisible() and this.BackBarRef:getValue() then
				extraTopPadding = this.BackBarRef:getValue().Size.Y.Offset
			end

			if (Flags.EngineFeatureTeleportHistoryButtons) and getFrontBarVisible() and this.FrontBarRef:getValue() then
				extraTopPadding = extraTopPadding + this.FrontBarRef:getValue().Size.Y.Offset
			end
		end

		if isPortrait then
			this.HubBar.Position = UDim2.new(0.5, 0, 0, 10)
			this.HubBar.Size = UDim2.new(0, constrainMenuWidthForSideSheet(RobloxGui.AbsoluteSize.X-40), 0, 54)
		else
			if isTenFootInterface then
				this.HubBar.Size = UDim2.new(0, 1200, 0, 100)
			elseif utility:IsSmallTouchScreen() then
				this.HubBar.Size = UDim2.new(0, constrainMenuWidthForSideSheet(RobloxGui.AbsoluteSize.X-60), 0, 52)
			else
				if Flags.isInExperienceUIVREnabled then
					this.HubBar.Size = UDim2.new(0, constrainMenuWidthForSideSheet(this.SettingsUIDelegate:getHubBarSize()), 0, 60)
				else
					this.HubBar.Size = UDim2.new(
						0,
						constrainMenuWidthForSideSheet(InGameMenuConstants.HubBarWidth),
						0,
						InGameMenuConstants.HubBarHeight
					)
				end
			end
		end

		if isSideSheetEnabled or not Theme.AlwaysShowBottomBar() then
			barSize = this.HubBar.Size.Y.Offset
		else
			barSize = this.HubBar.Size.Y.Offset + this.BottomButtonFrame.Size.Y.Offset
		end
		extraSpace = bufferSize*2+(if (not Flags.FFlagFixDisableTopPaddingError or this.Pages.CurrentPage ~= nil) and this.Pages.CurrentPage.DisableTopPadding then 0 else barSize)
		if not Flags.FFlagAddTraversalBackButton then
			extraTopPadding = if getBackBarVisible() and this.BackBarRef:getValue() then this.BackBarRef:getValue().Size.Y.Offset else 0
			if Flags.EngineFeatureTeleportHistoryButtons and getFrontBarVisible() and this.FrontBarRef:getValue() then
				extraTopPadding = extraTopPadding + this.FrontBarRef:getValue().Size.Y.Offset
			end
		end

		local sharedArea = if FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet()
			then getBesideSideSheetWindowArea()
			else nil
		if sharedArea then
			-- The card is the shared rectangle, and the menu's padding sits inside it.
			local padding = this.MenuContainerPadding
			this.HubBar.Size = UDim2.new(
				0,
				math.max(0, sharedArea.size.X - padding.PaddingLeft.Offset - padding.PaddingRight.Offset),
				0,
				this.HubBar.Size.Y.Offset
			)
			barSize = this.HubBar.Size.Y.Offset
		end

		--We need to wait and let the HubBar AbsoluteSize actually update.
		--This is in the same frame, so the delay should be very minimal.
		--Maybe in the future we need to have a way to force AbsoluteSize
		--to update, or we can just avoid using it so soon.
		RunService.Heartbeat:wait()

		if shouldShowBottomBar() then
			setBottomBarBindings()
			setBottomBarSelection(this.Pages.CurrentPage)
		else
			removeBottomBarBindings()
		end

		if Flags.isInExperienceUIVREnabled then
			extraSpace += this.SettingsUIDelegate:getMenuContainerExtraSpace()
		end

		local usableScreenHeight = fullScreenSize - extraSpace - extraTopPadding
		-- Account for extra bottom padding on mobile screens
		if Flags.FFlagRelocateMobileMenuButtons and (Flags.FIntRelocateMobileMenuButtonsVariant == 1 or Flags.FIntRelocateMobileMenuButtonsVariant == 3) then
			if utility:IsSmallTouchScreen() then
				usableScreenHeight -= Theme.ExtraHubBottomPaddingMobile
			end
		end
		if
			if FFlagKeepSideSheetOpenBesideMenu
				then shouldInsetMenuForSideSheet()
				else shouldUseSideSheetPeoplePageLayout()
		then
			-- Beside the sheet the menu sits the same distance from the top and bottom of the
			-- screen as it does from the sheet. The stand-alone reservation leaves the menu's own
			-- padding out and scales with the screen, which on a short landscape screen sizes the
			-- page taller than it can be and strands the leftover space above it. The shield is
			-- what the menu is centered in, and it covers the strip the top bar sits in that the
			-- screen size above leaves out, so measuring against anything else hands that strip
			-- back as margin the sheet beside the page does not have.
			usableScreenHeight = getSideSheetMenuPageHeight(
				this.Shield.AbsoluteSize.Y,
				getSideSheetMenuReservedHeight(barSize, extraTopPadding)
			)
		end

		if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
			-- Holding the gutter open whether or not the bar is up keeps the page width from
			-- changing as the page starts and stops scrolling. The People page sizes its cards
			-- from that width and their height follows their width, so a page landing within a
			-- scrollbar's width of the view would otherwise grow past it, take the bar, shrink
			-- back under it, and lose the bar again on every frame. Only the page beside the
			-- sheet pays for the gutter, since every other page would just show an empty strip.
			local isMenuInsetForSideSheet = if FFlagKeepSideSheetOpenBesideMenu
				then shouldInsetMenuForSideSheet()
				else shouldUseSideSheetPeoplePageLayout()
			this.PageView.VerticalScrollBarInset = if isMenuInsetForSideSheet
				then Enum.ScrollBarInset.Always
				else Enum.ScrollBarInset.ScrollBar
		end

		local minimumPageSize = 150
		local usePageSize = nil

		if not isPortrait then
			if largestPageSize < usableScreenHeight then
				usePageSize = largestPageSize
				this.HubBar.Position = UDim2.new(
					this.HubBar.Position.X.Scale,
					this.HubBar.Position.X.Offset,
					0.5,
					-largestPageSize/2 - this.HubBar.Size.Y.Offset
				)
				if this.BottomButtonFrame then
					this.BottomButtonFrame.Position = UDim2.new(
						this.BottomButtonFrame.Position.X.Scale,
						this.BottomButtonFrame.Position.X.Offset,
						0.5,
						largestPageSize/2
					)
				end
			elseif usableScreenHeight < minimumPageSize then
				usePageSize = minimumPageSize
				this.HubBar.Position = UDim2.new(
					this.HubBar.Position.X.Scale,
					this.HubBar.Position.X.Offset,
					0.5,
					-minimumPageSize/2 - this.HubBar.Size.Y.Offset
				)
				if this.BottomButtonFrame then
					this.BottomButtonFrame.Position = UDim2.new(
						this.BottomButtonFrame.Position.X.Scale,
						this.BottomButtonFrame.Position.X.Offset,
						0.5,
						minimumPageSize/2
					)
				end
			else
				usePageSize = usableScreenHeight
				this.HubBar.Position = UDim2.new(
					this.HubBar.Position.X.Scale,
					this.HubBar.Position.X.Offset,
					0,
					bufferSize
				)
				if this.BottomButtonFrame then
					this.BottomButtonFrame.Position = UDim2.new(
						this.BottomButtonFrame.Position.X.Scale,
						this.BottomButtonFrame.Position.X.Offset,
						1,
						-(bufferSize + barSize)
					)
				end
			end
		else
			usePageSize = usableScreenHeight
		end

		if sharedArea then
			local padding = this.MenuContainerPadding
			usePageSize = math.max(
				minimumPageSize,
				sharedArea.size.Y - barSize - padding.PaddingTop.Offset - padding.PaddingBottom.Offset - extraTopPadding
			)
		end

		local newPageViewClipperSize = nil
		if sharedArea then
			newPageViewClipperSize = UDim2.new(
				0,
				this.HubBar.AbsoluteSize.X,
				0,
				usePageSize
			)
		elseif not isTenFootInterface then
			if utility:IsSmallTouchScreen() then
				local backButtonExtraSize = 0
				local frontButtonExtraSize = 0

				if Flags.FFlagRelocateMobileMenuButtons and (Flags.FIntRelocateMobileMenuButtonsVariant == 1 or Flags.FIntRelocateMobileMenuButtonsVariant == 3) then
					newPageViewClipperSize = UDim2.new(
						0,
						this.HubBar.AbsoluteSize.X,
						0,
						usePageSize + backButtonExtraSize + frontButtonExtraSize - this.BottomButtonFrame.Size.Y.Offset
					)
				else
					newPageViewClipperSize = UDim2.new(
						0,
						this.HubBar.AbsoluteSize.X,
						0,
						usePageSize + backButtonExtraSize + frontButtonExtraSize
					)
				end
			else
				newPageViewClipperSize = UDim2.new(
					0,
					this.HubBar.AbsoluteSize.X,
					0,
					usePageSize
				)
			end
		else
			newPageViewClipperSize = UDim2.new(
				0,
				this.HubBar.AbsoluteSize.X,
				0,
				usePageSize
			)
		end

		if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
			if this.BottomButtonFrame then
				this.BottomButtonFrame.Size = UDim2.new(0, this.HubBar.Size.X.Offset, 0, this.HubBar.Size.Y.Offset)
			end
		end

		-- Set React page size to match the size of the entire menu
		local padding = Theme.HubPadding()
		local paddingX = padding.PaddingLeft.Offset + padding.PaddingRight.Offset
		local paddingY = padding.PaddingTop.Offset + padding.PaddingBottom.Offset
		this.ReactPage.Size = UDim2.new(0, this.HubBar.AbsoluteSize.X + paddingX, 0, usePageSize + barSize + paddingY)
		if sharedArea then
			this.ReactPage.Size = UDim2.fromOffset(sharedArea.size.X, sharedArea.size.Y)
		end

		this.PageViewClipper.Size = newPageViewClipperSize
		if not isPortrait then
			this.PageViewClipper.Position = UDim2.new(
				this.PageViewClipper.Position.X.Scale,
				this.PageViewClipper.Position.X.Offset,
				0.5,
				-usePageSize/2
			)
		else
			this.PageViewClipper.Position = UDim2.new(0.5, 0, 0, this.HubBar.Position.Y.Offset + this.HubBar.AbsoluteSize.Y)
		end

	end

	if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
		local function scheduleSideSheetPeoplePageLayoutRefresh()
			-- A page beside the sheet comes down with it, so while the sheet is gone but the
			-- page is still up the page is mid-dismissal. Restoring the stand-alone layout here
			-- would stretch it back to full screen for the length of its close animation, and
			-- clearing the beside-sheet flag before SideSheet's cleanup runs would strand it.
			local pageName = getCurrentPageName()
			local closingPageStaysOpen = doesMenuPageCloseSideSheet(pageName)
			if
				not closingPageStaysOpen
				and not getSideSheetVisibility()
				and (
					(isSideSheetPairedWithPeoplePage() and getIsPeoplePageOpen())
					or (FFlagKeepSideSheetOpenBesideMenu and getIsMenuShownBesideSideSheet(false))
				)
			then
				return
			end

			local isMenuInsetForSideSheet = if FFlagKeepSideSheetOpenBesideMenu
				then shouldInsetMenuForSideSheet()
				else shouldUseSideSheetPeoplePageLayout()
			local selectionBehaviorLeft = if isMenuInsetForSideSheet
				then Enum.SelectionBehavior.Escape
				else Enum.SelectionBehavior.Stop
			if this.Modal then
				this.Modal.Visible = shouldShowSettingsHubModal()
			end
			if FFlagKeepSideSheetOpenBesideMenu then
				publishIsMenuShownBesideSideSheet()
			end
			if this.Page then
				this.Page.SelectionBehaviorLeft = selectionBehaviorLeft
			end
			if this.PageViewClipper then
				this.PageViewClipper.SelectionBehaviorLeft = selectionBehaviorLeft
			end
			if this._sideSheetLayoutRefreshScheduled then
				return
			end

			this._sideSheetLayoutRefreshScheduled = true
			task.defer(function()
				this._sideSheetLayoutRefreshScheduled = false
				if this.Visible and this.MenuContainer then
					onScreenSizeChanged()
				end
			end)
		end

		this._scheduleSideSheetLayoutRefresh = scheduleSideSheetPeoplePageLayoutRefresh
		this._sideSheetLayoutEffectDispose = Signals.createEffect(function(scope)
			getSideSheetVisibility(scope)
			getSideSheetDrawerWidth(scope)
			getIsPeoplePageOpen(scope)
			getDidSideSheetOpenWithPeoplePage(scope)
			scheduleSideSheetPeoplePageLayoutRefresh()
		end)
	end

	local function onPreferredTransparencyChanged()
		this.MenuContainer.BackgroundTransparency = Theme.transparency("MenuContainer", 1) * GuiService.PreferredTransparency
	end

	local function toggleQuickProfilerFromHotkey(actionName, inputState, inputObject)
		-- Make sure it's Ctrl-F7.
		-- NOTE: This will only work if FFlagDontSwallowInputForStudioShortcuts is True.
		-- Otherwise, we never get the "Begin" input state when Ctrl key is down.
		if (not (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or
			UserInputService:IsKeyDown(Enum.KeyCode.RightControl))) then
			return
		end

		if actionName ==QUICK_PROFILER_ACTION_NAME then
			if inputState and inputState == Enum.UserInputState.Begin then
				GameSettings.PerformanceStatsVisible = not GameSettings.PerformanceStatsVisible
			end
		end
	end

	local function toggleDevConsole(actionName, inputState, inputObject)
		if actionName == DEV_CONSOLE_ACTION_NAME then	 -- ContextActionService->F9
			if inputState and inputState == Enum.UserInputState.Begin then
				DevConsoleMaster:ToggleVisibility()
			end
		end
	end

	local lastInputUsedToSelectGui = legacyIsTenFootInterface

	-- Map indicating if a KeyCode or UserInputType should toggle the lastInputUsedToSelectGui variable.
	local inputUsedToSelectGui = {
		[Enum.UserInputType.Gamepad1] = true,
		[Enum.UserInputType.Gamepad2] = true,
		[Enum.UserInputType.Gamepad3] = true,
		[Enum.UserInputType.Gamepad4] = true,
		[Enum.KeyCode.Left] = true,
		[Enum.KeyCode.Right] = true,
		[Enum.KeyCode.Up] = true,
		[Enum.KeyCode.Down] = true,
		[Enum.KeyCode.Tab] = true,
		[Enum.UserInputType.Touch] = false,
		[Enum.UserInputType.MouseButton1] = false,
		[Enum.UserInputType.MouseButton2] = false
	}

	UserInputService.InputBegan:connect(function(input)
		if input.UserInputType and inputUsedToSelectGui[input.UserInputType] ~= nil then
			lastInputUsedToSelectGui = inputUsedToSelectGui[input.UserInputType]
		elseif input.KeyCode and inputUsedToSelectGui[input.KeyCode] then
			lastInputUsedToSelectGui = inputUsedToSelectGui[input.KeyCode]
		end
	end)
	UserInputService.InputChanged:connect(function(input)
		if input.KeyCode == Enum.KeyCode.Thumbstick1 or input.KeyCode == Enum.KeyCode.Thumbstick2 then
			if input.Position.magnitude >= 0.25 then
				lastInputUsedToSelectGui = true
			end
		elseif input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
			lastInputUsedToSelectGui = false
		end
	end)

	local GetHeaderPosition = nil

	local switchTab = function(direction, cycle)
		if Flags.FFlagInExperienceReportClosingBugfix and not this.HubBar.Visible then
			return
		end
		local currentTabPosition = GetHeaderPosition(this.Pages.CurrentPage)
		if currentTabPosition < 0 then return end

		local newTabPosition = currentTabPosition + direction
		if cycle then
			if newTabPosition > #this.TabHeaders then
				newTabPosition = 1
			elseif newTabPosition < 1 then
				newTabPosition = #this.TabHeaders
			end
		end
		local newHeader = this.TabHeaders[newTabPosition]

		if newHeader then
			for pager,v in pairs(this.Pages.PageTable) do
				if pager:GetTabHeader() == newHeader then
					this:SwitchToPage(pager, true, direction)
					break
				end
			end
		end
	end

	local switchTabFromBumpers = function(actionName, inputState, inputObject)
		if inputState ~= Enum.UserInputState.Begin then return end

		local direction = 0
		if inputObject.KeyCode == Enum.KeyCode.ButtonR1 then
			direction = 1
		elseif inputObject.KeyCode == Enum.KeyCode.ButtonL1 then
			direction = -1
		end

		switchTab(direction, true)
	end

	local switchTabFromKeyboard = function(input)
		if input.KeyCode == Enum.KeyCode.Tab then
			local direction = 0
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
				direction = -1
			else
				direction = 1
			end

			switchTab(direction, true)
		end
	end

	local scrollHotkeyFunc = function(actionName, inputState, inputObject)
		if inputState ~= Enum.UserInputState.Begin then return end

		local direction = 0
		if inputObject.KeyCode == Enum.KeyCode.PageUp then
			direction = -100
		elseif inputObject.KeyCode == Enum.KeyCode.PageDown then
			direction = 100
		end

		this:ScrollPixels(direction)
	end

	-- need some stuff for functions below so init here
	if Flags.isInExperienceUIVREnabled or Flags.FFlagEnableSettingsHubUIDelegateRollout then
		local SettingsUIDelegate = require(RobloxGui.Modules.Settings.SettingsUIDelegate)
		this.SettingsUIDelegate = SettingsUIDelegate.new(this)
	end
	createGui()

	if FFlagSettingsHubRaceConditionFix then
		setupVoiceListeners()
	end

	function GetHeaderPosition(page)
		local header = page:GetTabHeader()
		if not header then return -1 end

		for i,v in pairs(this.TabHeaders) do
			if v == header then
				return i
			end
		end

		return -1
	end

	local setZIndex = nil
	setZIndex = function(newZIndex, object)
		if object:IsA("GuiObject") then
			object.ZIndex = newZIndex
			local children = object:GetChildren()
			for i = 1, #children do
				setZIndex(newZIndex, children[i])
			end
		end
	end

	local function AddHeader(newHeader, headerPage)
		if not newHeader then return end

		table.insert(this.TabHeaders, newHeader)
		headerPage.TabPosition = #this.TabHeaders

		local sizeOfTab = 1/#this.TabHeaders
		for i = 1, #this.TabHeaders do
			local tab = this.TabHeaders[i]
			tab.Size = UDim2.new(sizeOfTab, 0, 1, 0)
		end

		setZIndex(SETTINGS_BASE_ZINDEX + 1, newHeader)
		newHeader.Parent = this.HubBarContainer
	end

	local function RemoveHeader(oldHeader)
		local removedPos = nil

		for i = 1, #this.TabHeaders do
			if this.TabHeaders[i] == oldHeader then
				removedPos = i
				table.remove(this.TabHeaders, i)
				break
			end
		end

		if removedPos then
			for i = removedPos, #this.TabHeaders do
				local currentTab = this.TabHeaders[i]
				currentTab.Position = UDim2.new(currentTab.Position.X.Scale, currentTab.Position.X.Offset - oldHeader.AbsoluteSize.X,
					currentTab.Position.Y.Scale, currentTab.Position.Y.Offset)
			end
		end

		oldHeader.Parent = nil
	end

	-- Page APIs
	function this:AddPage(pageToAdd)
		this.Pages.PageTable[pageToAdd] = true
		AddHeader(pageToAdd:GetTabHeader(), pageToAdd)
		pageToAdd.Page.Position = UDim2.new(pageToAdd.TabPosition - 1,0,0,0)
		pageToAdd.LastSelectableObjectsUpdated:connect(function()
			setBottomBarSelection(pageToAdd)
		end)
		if Flags.FFlagIEMTabFocusNav then
			setTabHeaderSelection(pageToAdd)
			updateTabHeaderWrapping()
			pageToAdd.FirstSelectableObjectsUpdated:connect(function()
				setTabHeaderSelection(pageToAdd)
			end)
		end
	end

	function this:RemovePage(pageToRemove)
		this.Pages.PageTable[pageToRemove] = nil
		RemoveHeader(pageToRemove:GetTabHeader())
		pageToRemove.LastSelectableObjectsUpdated:disconnect()
		if Flags.FFlagIEMTabFocusNav then
			pageToRemove.FirstSelectableObjectsUpdated:disconnect()
			updateTabHeaderWrapping()
		end
	end

	function this:HideBar()
		this.HubBar.Visible = false
		this.PageViewClipper.Visible = false
		if this.BottomButtonFrame then
			removeBottomBarBindings()
		end
	end

	function this:ShowBar()
		this.HubBar.Visible = true
		this.PageViewClipper.Visible = true
		if this.BottomButtonFrame and shouldShowBottomBar() then
			setBottomBarBindings()
			setBottomBarSelection(this.Pages.CurrentPage)
		end
	end

	function this:ScrollPixels(pixels)
		-- Only Y
		local oldY = this.PageView.CanvasPosition.Y
		local maxY = this.PageView.CanvasSize.Y.Offset - this.PageViewClipper.AbsoluteSize.y
		local newY = math.max(0, math.min(oldY+pixels, maxY)) -- i.e. clamp
		this.PageView.CanvasPosition = Vector2.new(0, newY)
	end

	function this:ScrollToFrame(frame, forced)
		if lastInputUsedToSelectGui or forced then
			local ay = frame.AbsolutePosition.y - this.Pages.CurrentPage.Page.AbsolutePosition.y
			local by = ay + frame.AbsoluteSize.y

			if ay < this.PageView.CanvasPosition.y then -- Scroll up to fit top
				this.PageView.CanvasPosition = Vector2.new(0, ay)
			elseif this.Pages.CurrentPage.Page.Name == Constants.PeoplePageKey and by - this.PageView.CanvasPosition.y > this.PageView.AbsoluteSize.Y - Constants.PeoplePageScrollBuffer then
				this.PageView.CanvasPosition = Vector2.new(0, by - this.PageView.AbsoluteSize.Y + Constants.PeoplePageScrollBuffer)
			elseif by - this.PageView.CanvasPosition.y > this.PageViewClipper.Size.Y.Offset then -- Scroll down to fit bottom
				this.PageView.CanvasPosition = Vector2.new(0, by - this.PageViewClipper.Size.Y.Offset)
			end
		end
	end

	function this:GetFirstPageWithTabHeader()
		-- find page with tab position one.
		local firstPageWithTabHeader = nil
		for page, _ in pairs(this.Pages.PageTable) do
			local header = page:GetTabHeader()
			if header ~= nil and page.TabPosition == 1 then
				firstPageWithTabHeader = page
				break
			end
		end

		if firstPageWithTabHeader == nil then
			error("No page with tab header found")
			return nil
		end

		return firstPageWithTabHeader
	end

	function this:InitInPage(pageToSwitchTo)
		-- make sure all pages are in right position
		local newPagePos = pageToSwitchTo.TabPosition
		for page, _ in pairs(this.Pages.PageTable) do
			if page ~= pageToSwitchTo then
				page:Hide(-1, newPagePos, true, nil, this.PageViewInnerFrame)
			end
		end

		if not Flags.FFlagRelocateMobileMenuButtons or Flags.FIntRelocateMobileMenuButtonsVariant == 0 or (Flags.FIntRelocateMobileMenuButtonsVariant == 2 and utility:IsSmallTouchScreen()) then
			-- set top & bottom bar visibility
			if this.BottomButtonFrame then
				if shouldShowBottomBar(pageToSwitchTo) then
					setBottomBarBindings()
					setBottomBarSelection(pageToSwitchTo)
				else
					this.BottomButtonFrame.Visible = false
				end

				this.HubBar.Visible = shouldShowHubBar(pageToSwitchTo)
			end
		end

		-- set whether the page should be clipped
		local isClipped = pageToSwitchTo.IsPageClipped == true
		this.PageViewClipper.ClipsDescendants = isClipped
		this.PageView.ClipsDescendants = isClipped

		this.PageViewInnerFrame.ClipsDescendants = isClipped

		this.Pages.CurrentPage = pageToSwitchTo
		this.Pages.CurrentPage.Active = true
		this.CurrentPageSignal:fire(this.Pages.CurrentPage and this.Pages.CurrentPage.Page.Name or nil)
		if FFlagKeepSideSheetOpenBesideMenu and this._scheduleSideSheetLayoutRefresh then
			this._scheduleSideSheetLayoutRefresh()
		end

		if isSideSheetEnabled then
			updatePageTitleHeader(this.Pages.CurrentPage)
		end

		local pageSize = this.Pages.CurrentPage:GetSize()
		this.PageView.CanvasSize = UDim2.new(0,0, 0,pageSize.Y)

		pageChangeCon = this.Pages.CurrentPage.Page.Changed:connect(function(prop)
			if prop == "AbsoluteSize" then
				local pageSize = this.Pages.CurrentPage:GetSize()
				this.PageView.CanvasSize = UDim2.new(0,0, 0,pageSize.Y)
			end
		end)
	end

	function this:SwitchToPage(pageToSwitchTo, ignoreStack, direction, skipAnimation, invisibly, eventData)
		if this.Pages.PageTable[pageToSwitchTo] == nil then return end

		if Flags.FFlagPreventHiddenSwitchPage and this:GetVisibility() == false then
			return
		end

		if FFlagFixReportButtonCutOff then
			if pageToSwitchTo.Page.Name == "ReportAbuseMenuNewContainerPage" then
				this.PageViewInnerFrame.UIPadding.PaddingTop = UDim.new(0, 0)
			else
				this.PageViewInnerFrame.UIPadding.PaddingTop = UDim.new(0, 5)
			end
		end

		local topExtra = UDim.new(0, 0)
		local bottomExtra = UDim.new(0, 0)
		local hasBottomButtons = (not (utility:IsPortrait() or utility:IsSmallTouchScreen())) or Theme.AlwaysShowBottomBar()
		if Flags.FFlagRelocateMobileMenuButtons and (Flags.FIntRelocateMobileMenuButtonsVariant == 1 or Flags.FIntRelocateMobileMenuButtonsVariant == 3 or (Flags.FIntRelocateMobileMenuButtonsVariant == 2 and not utility:IsSmallTouchScreen())) then
			hasBottomButtons = true
		end

		if this.HubBar and not shouldShowHubBar(pageToSwitchTo) and not pageToSwitchTo.DisableTopPadding then
			topExtra = UDim.new(0, this.HubBar.AbsoluteSize.Y)
		end

		if not isSideSheetEnabled then
			if this.BottomButtonFrame and hasBottomButtons and not shouldShowBottomBar(pageToSwitchTo) then
				bottomExtra = UDim.new(0, this.BottomButtonFrame.AbsoluteSize.Y)
			end
		end

		local pad = Theme.HubPadding()
		this.MenuContainerPadding.PaddingLeft = pad.PaddingLeft
		this.MenuContainerPadding.PaddingRight =  pad.PaddingRight
		this.MenuContainerPadding.PaddingBottom = pad.PaddingBottom + bottomExtra
		this.MenuContainerPadding.PaddingTop = pad.PaddingTop + topExtra

		local menuPos = Theme.MenuContainerPosition(this.SettingsUIDelegate)
		local menuContainerPosition, menuContainerAnchorPoint, menuContainerSize
		if FFlagKeepSideSheetOpenBesideMenu then
			menuContainerPosition, menuContainerAnchorPoint, menuContainerSize = applySharedMenuContainer(menuPos)
		else
			menuContainerPosition, menuContainerAnchorPoint =
				applySideSheetLayoutToMenuContainer(menuPos.Position, menuPos.AnchorPoint)
			menuContainerSize = menuPos.Size
		end
		this.MenuContainer.Position = menuContainerPosition
		this.MenuContainer.Size = menuContainerSize
		this.MenuContainer.AnchorPoint = menuContainerAnchorPoint

		-- detect direction
		if direction == nil then
			if this.Pages.CurrentPage and this.Pages.CurrentPage.TabHeader and pageToSwitchTo and pageToSwitchTo.TabHeader then
				direction = this.Pages.CurrentPage.TabHeader.AbsolutePosition.x < pageToSwitchTo.TabHeader.AbsolutePosition.x and 1 or -1
			end
		end
		if direction == nil then
			direction = 1
		end

		-- Pages beside the sheet share one rectangle, so a tab change replaces the page in place
		-- instead of sliding it across the card the way the full-screen menu does.
		if FFlagKeepSideSheetOpenBesideMenu and isSideSheetEnabled and shouldInsetMenuForSideSheet() then
			skipAnimation = true
		end

		-- if we have a page we need to let it know to go away
		if this.Pages.CurrentPage and pageChangeCon ~= nil then
			pageChangeCon:disconnect()
			this.Pages.CurrentPage.Active = false
		end

		if Flags.FFlagFixDisabledScrollOnIos and pageViewCanvasLock ~= nil then
			pageViewCanvasLock:Disconnect()
			pageViewCanvasLock = nil
		end

		-- make sure all pages are in right position
		local newPagePos = pageToSwitchTo.TabPosition
		for page, _ in pairs(this.Pages.PageTable) do
			if page ~= pageToSwitchTo then
				page:Hide(-direction, newPagePos, skipAnimation, nil, this.PageViewInnerFrame, page == this.Pages.CurrentPage)
			end
		end

		-- set top & bottom bar visibility
		if this.BottomButtonFrame then
			if shouldShowBottomBar(pageToSwitchTo) then
				setBottomBarBindings()
				setBottomBarSelection(pageToSwitchTo)
			else
				this.BottomButtonFrame.Visible = false
			end

			this.HubBar.Visible = shouldShowHubBar(pageToSwitchTo)
		end
		if Flags.FFlagIEMTabFocusNav then
			setTabHeaderSelection(pageToSwitchTo)
		end

		-- set whether the page should be clipped
		local isClipped = pageToSwitchTo.IsPageClipped == true
		this.PageViewClipper.ClipsDescendants = isClipped
		this.PageView.ClipsDescendants = isClipped
		this.PageViewInnerFrame.ClipsDescendants = isClipped

		-- make sure page is visible
		this.Pages.CurrentPage = pageToSwitchTo
		this.Pages.CurrentPage:Display(this.PageViewInnerFrame, skipAnimation)
		this.Pages.CurrentPage.Active = true
		this.CurrentPageSignal:fire(this.Pages.CurrentPage and this.Pages.CurrentPage.Page.Name or nil)
		if FFlagKeepSideSheetOpenBesideMenu and this._scheduleSideSheetLayoutRefresh then
			this._scheduleSideSheetLayoutRefresh()
		end

		if isSideSheetEnabled then
			updatePageTitleHeader(this.Pages.CurrentPage)
		end

		-- Disable outer scrolling for any page that doesn't need it
		if shouldDisableDefaultScroll() then
			this.PageView.ScrollBarThickness = 0
			this.PageView.ScrollingEnabled = false
			this.PageView.CanvasPosition = Vector2.new(0, 0)
			this.PageView.CanvasSize = UDim2.new(1, 0, 1, 0)
			-- Prevents iOS UIScrollView from scrolling despite ScrollingEnabled=false
			if Flags.FFlagFixDisabledScrollOnIos then
				pageViewCanvasLock = this.PageView:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
					if this.PageView.CanvasPosition.Magnitude > 0 then
						this.PageView.CanvasPosition = Vector2.new(0, 0)
					end
				end)
			end
		else
			this.PageView.ScrollBarThickness = Theme.DefaultScrollBarThickness
			this.PageView.ScrollingEnabled = true
			local pageSize = this.Pages.CurrentPage:GetSize()
			this.PageView.CanvasSize = UDim2.new(0,0, 0,pageSize.Y)
		end

		pageChangeCon = this.Pages.CurrentPage.Page.Changed:connect(function(prop)
			if prop == "AbsoluteSize" and not shouldDisableDefaultScroll() then
				local pageSize = this.Pages.CurrentPage:GetSize()
				this.PageView.CanvasSize = UDim2.new(0,0, 0,pageSize.Y)
			end
		end)

		if this.MenuStack[#this.MenuStack] ~= this.Pages.CurrentPage and not ignoreStack then
			this.MenuStack[#this.MenuStack + 1] = this.Pages.CurrentPage
		end

		-- When switching page, we want to call this to expand PageViewClipper size if needed by TopPadding being disabled
		if pageToSwitchTo.DisableTopPadding then
			onScreenSizeChanged()
		end

		local eventTable = {}
		eventTable["universeid"] = tostring(game.GameId)
		if Flags.GetFFlagReportAbuseMenuEntrypointAnalytics() and eventData then
			eventTable = Cryo.Dictionary.join(eventTable, eventData)
		end

		if Flags.FFlagRespawnChromeShortcutTelemetry then
			if eventTable["used_shortcut"] == nil then
				eventTable["used_shortcut"] = false
			end
		end
		if eventTable["playsessionid"] == nil then
			eventTable["playsessionid"] = this.playSessionId
		end

		if pageToSwitchTo then
			if Flags.FFlagHelpPageIXPExposure and this.HelpPage == pageToSwitchTo and not this.HelpPageIXPFetched then
				IXPServiceWrapper:LogUserLayerExposure(Flags.FStringHelpPageIXPLayer)
				this.HelpPageIXPFetched = true
			end

			if this.GameSettingsPage == pageToSwitchTo then
				AnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, "open_GameSettings_tab", Constants.AnalyticsMenuActionName, eventTable)
				if SettingsFlags.FFlagIEMSettingsLogExposureIXPFlags and not this.GameSettingsPageReorderIXPFetched then
					IXPServiceWrapper:LogFlagLinkedUserLayerExposure(Flags.GetFStringInExperienceMenuIXPLayer())
					this.GameSettingsPageReorderIXPFetched = true
				end
			else
				AnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, "open_" .. pageToSwitchTo.Page.Name .. "_tab", Constants.AnalyticsMenuActionName, eventTable)
			end
			ExperienceMenuSessionManagerInstance:MenuSwitchToPage(pageToSwitchTo.Page)
		else
			AnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, "open_unknown_tab", Constants.AnalyticsMenuActionName, eventTable)
			ExperienceMenuSessionManagerInstance:CloseOpenedMenuTab()
		end

		if Flags.FFlagAddTraversalHistory and Flags.FFlagIntegrateTraversalHistoryInSideSheet then
			local reactPageSignal = ReactPageSignal(false)
			reactPageSignal.setCurrentReactPage(nil)
		end
	end

	function this:SetActive(active)
		this.Active = active

		if this.Pages.CurrentPage then
			this.Pages.CurrentPage.Active = active
		end
	end

	function clearMenuStack()
		while this.MenuStack and #this.MenuStack > 0 do
			this:PopMenu()
		end
	end

	function setOverrideMouseIconBehavior()
		if not this.Visible then
			return
		end

		if UserInputService:GetLastInputType() == Enum.UserInputType.Gamepad1 or VRService.VREnabled then
			MouseIconOverrideService.push(SETTINGS_HUB_MOUSE_OVERRIDE_KEY, Enum.OverrideMouseIconBehavior.ForceHide)
		else
			MouseIconOverrideService.push(SETTINGS_HUB_MOUSE_OVERRIDE_KEY, Enum.OverrideMouseIconBehavior.ForceShow)
		end
	end

	function checkLeaveGameUpsell()
		if not Flags.GetFFlagEnableLeaveGameUpsellEntrypoint() then
			return
		end

		-- os.time seems to fail occasionally, so if its nil we'll try once to recover during the check
		if not this.sessionStartTime then
			this.sessionStartTime = os.time()
		end
		if not this.sessionStartTime then
			return
		end

		if not this.checkedUpsell and this.leaveGameUpsellProp == VoiceConstants.PHONE_UPSELL_VALUE_PROP.None then
			this.checkedUpsell = true
			this.leaveGameUpsellProp = VoiceChatServiceManager:FetchPhoneVerificationUpsell(
				VoiceConstants.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER,
				this.sessionStartTime,
				true
			)
			this.LeaveGameUpsellPage:SetUpsellProp(this.leaveGameUpsellProp)
			task.delay(CHECK_LEAVE_GAME_UPSELL_COOLDOWN, function()
				this.checkedUpsell = false
			end)
		elseif this.checkedUpsell then
			-- This just checks local cache unless it hasn't been set yet
			local newUpsellProp = VoiceChatServiceManager:FetchPhoneVerificationUpsell(VoiceConstants.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER, this.sessionStartTime, false)
			if this.leaveGameUpsellProp ~= newUpsellProp then
				this.leaveGameUpsellProp = newUpsellProp
				this.LeaveGameUpsellPage:SetUpsellProp(this.leaveGameUpsellProp)
			end
		end

	end
	local function getDarkenBackgroundGoalTransparency(): number
		return if Flags.isInExperienceUIVREnabled
			then this.SettingsUIDelegate:getDarkBackgroundTheme().Transparency
			else Theme.transparency("DarkenBackground")
	end

	-- While the side sheet is open with room beside it, this dim is the single backdrop for the
	-- whole session so toggling or switching pages and windows never swaps or re-fades backdrops.
	local function fadeDarkenBackgroundWithSideSheet(visible: boolean)
		local darkenBackground = this.DarkenBackground
		if not darkenBackground then
			return
		end

		if this.DarkenBackgroundTween then
			this.DarkenBackgroundTween:Cancel()
		end
		this._isFadingOutSideSheetDarkenBackground = not visible
		if visible then
			if not darkenBackground.Visible then
				darkenBackground.BackgroundTransparency = 1
			end
			darkenBackground.Visible = true
		end

		local tween = TweenService:Create(
			darkenBackground,
			TweenInfo.new(getSideSheetAnimationDuration(), Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
			{ BackgroundTransparency = if visible then getDarkenBackgroundGoalTransparency() else 1 }
		)
		this.DarkenBackgroundTween = tween
		tween.Completed:Connect(function(playbackState)
			if playbackState == Enum.PlaybackState.Completed and this.DarkenBackgroundTween == tween then
				this.DarkenBackgroundTween = nil
				this._isFadingOutSideSheetDarkenBackground = false
				if not visible and Flags.FFlagSettingsHubIndependentBackgroundVisibility then
					darkenBackground.Visible = false
				end
			end
		end)
		tween:Play()
	end

	local setBackgroundVisibilityInternal = nil
	if Flags.FFlagSettingsHubIndependentBackgroundVisibility then
		setBackgroundVisibilityInternal = function(visible, noAnimation, wasPeoplePageOpenWithSideSheet)
			if not this.DarkenBackground then
				return
			end

			if FFlagKeepSideSheetOpenBesideMenu then
				if this._isDarkenBackgroundHeldForSideSheet then
					return
				end
				if not visible and this._isFadingOutSideSheetDarkenBackground then
					return
				end
				this._isFadingOutSideSheetDarkenBackground = false
			end

			if not visible and this.DarkenBackground.Visible then
				if InExperienceAppChatModal:getVisible() or this.Visible then
					return
				end
			end

			local goalTransparency = 1
			local easingStyle = Enum.EasingStyle.Quart
			local movementTime = 0

			movementTime = getShieldCloseTweenTime(
				if Constants then Constants.ShieldCloseAnimationTweenTime else 0.4,
				wasPeoplePageOpenWithSideSheet
			)

			if visible then
				goalTransparency = getDarkenBackgroundGoalTransparency()
				easingStyle = Enum.EasingStyle.Quad
				movementTime = getShieldOpenTweenTime(if Constants then Constants.ShieldOpenAnimationTweenTime else 0.5)
			end

			if noAnimation then
				if this.DarkenBackgroundTween then
					this.DarkenBackgroundTween:Cancel()
					this.DarkenBackgroundTween = nil
				end
				this.DarkenBackground.BackgroundTransparency = goalTransparency
			else
				local tweenInfo = TweenInfo.new(
					movementTime,
					easingStyle,
					Enum.EasingDirection.Out
				)
				if this.DarkenBackgroundTween then
					this.DarkenBackgroundTween:Cancel()
				end
				this.DarkenBackgroundTween = TweenService:Create(this.DarkenBackground, tweenInfo, {BackgroundTransparency = goalTransparency})
				this.DarkenBackgroundTween:Play()
			end

			this.DarkenBackground.Visible = visible
		end
	end
	function setVisibilityInternal(visible, providedNoAnimation, customStartPage, switchedFromGamepadInput, analyticsContext)
		-- Read before anything below takes the sheet and the People page down, since the close
		-- animation is timed against the paired surface the menu is leaving rather than whatever is
		-- left once it is gone. A People page the sheet is not up beside keeps the menu's own timing.
		local wasPeoplePageOpenWithSideSheet = shouldUseSideSheetPeoplePageLayout()
		-- Read while the menu is still visible. A window taking the page's place sets the flag so
		-- the sheet stays up; every other close, including the page's own X, takes the sheet too.
		local menuWasBesideSideSheet = FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet()
		local keepSideSheetOpenForReplacement = false
		local animateCloseWithSideSheet = false
		if FFlagKeepSideSheetOpenBesideMenu then
			keepSideSheetOpenForReplacement = this._keepSideSheetOpenForMenuReplacement == true
			this._keepSideSheetOpenForMenuReplacement = false
			animateCloseWithSideSheet = this._animateCloseWithSideSheet == true
			this._animateCloseWithSideSheet = false
		end
		local closeSheetWithMenu = not visible
			and this.Visible
			and not keepSideSheetOpenForReplacement
			and not animateCloseWithSideSheet
			and (isSideSheetPairedWithPeoplePage() or menuWasBesideSideSheet)
		local sideSheetCloseSource = if FFlagKeepSideSheetOpenBesideMenu then this._sideSheetCloseSource else nil
		if FFlagKeepSideSheetOpenBesideMenu then
			this._sideSheetCloseSource = nil
		end

		if closeSheetWithMenu then
			-- The sheet and the page beside it are one surface, so whatever closes the menu closes
			-- the sheet as well. Callers that go straight to the menu, such as examining an avatar
			-- from the People page, never had a chance to dismiss the sheet themselves.
			-- Leave and respawn hide the sheet first and leave the People pairing set, so this
			-- can run again with nothing on screen. Only a sheet that is still visible is a close.
			local wasSideSheetVisible = FFlagKeepSideSheetOpenBesideMenu and getSideSheetVisibility()
			toggleSideSheet(false)
			if wasSideSheetVisible then
				logSidesheetClosed(
					if sideSheetCloseSource ~= nil then sideSheetCloseSource else SideSheetClosedSource.MenuClosed
				)
			end
		end

		if FFlagKeepSideSheetOpenBesideMenu and (closeSheetWithMenu or animateCloseWithSideSheet) then
			wasPeoplePageOpenWithSideSheet = true
		end

		local noAnimation
		if Flags.isInExperienceUIVREnabled then
			noAnimation = providedNoAnimation or not this.SettingsUIDelegate:isOpenCloseAnimationAllowed()
		else
			noAnimation = providedNoAnimation
		end
		this.OpenStateChangedCount = this.OpenStateChangedCount + 1

		local visibilityChanged = visible ~= this.Visible
		this.Visible = visible

		if Flags.FFlagEnableInGameMenuDurationLogger and visibilityChanged and not visible then
			PerfUtils.menuClose()
		end

		if this.ResizedConnection then
			this.ResizedConnection:disconnect()
			this.ResizedConnection = nil
		end

		if this.BackBarVisibleConnection then
			this.BackBarVisibleConnection:disconnect()
			this.BackBarVisibleConnection = nil
		end

		if Flags.EngineFeatureTeleportHistoryButtons and this.FrontBarVisibleConnection then
			this.FrontBarVisibleConnection:disconnect()
			this.FrontBarVisibleConnection = nil
		end

		if this.PreferredTransparencyChangedConnection then
			this.PreferredTransparencyChangedConnection:disconnect()
			this.PreferredTransparencyChangedConnection = nil
		end

		this.Modal.Visible = if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu
			then shouldShowSettingsHubModal()
			else this.Visible
		if FFlagKeepSideSheetOpenBesideMenu then
			publishIsMenuShownBesideSideSheet()
		end

		if this.TabConnection then
			this.TabConnection:disconnect()
			this.TabConnection = nil
		end

		local playerList = require(RobloxGui.Modules.PlayerList.PlayerListManager)

		if Flags.FFlagSettingsHubIndependentBackgroundVisibility then
			setBackgroundVisibilityInternal(this.Visible, noAnimation, wasPeoplePageOpenWithSideSheet)
		end

		if this.Visible then
			this.ResizedConnection = RobloxGui.Changed:connect(function(prop)
				if prop == "AbsoluteSize" then
					onScreenSizeChanged(if FFlagKeepSideSheetOpenBesideMenu then true else nil)
				end
			end)

			if Flags.FFlagMenuButtonsMountWithIEM then
				if Flags.FFlagRelocateMobileMenuButtons and (Flags.FIntRelocateMobileMenuButtonsVariant == 1 or Flags.FIntRelocateMobileMenuButtonsVariant == 3 or (Flags.FIntRelocateMobileMenuButtonsVariant == 2 and not utility:IsSmallTouchScreen())) then
					mountMenuButtons()
				end

				if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant == 2 and utility:IsSmallTouchScreen() then
					if this.PlayersPage then
						this.PlayersPage:CreateMenuButtonsContainer()
					end
				end
			end

			if not Flags.FFlagAddTraversalBackButton then
				if this.BackBarRef:getValue() then
					this.BackBarVisibleConnection = this.BackBarRef:getValue():GetPropertyChangedSignal("Visible"):connect(function()
						onScreenSizeChanged()
					end)
				end
				if Flags.EngineFeatureTeleportHistoryButtons and this.FrontBarRef:getValue() then
					this.FrontBarVisibleConnection = this.FrontBarRef:getValue():GetPropertyChangedSignal("Visible"):connect(function()
						onScreenSizeChanged()
					end)
				end
			end
			onScreenSizeChanged()

			this.PreferredTransparencyChangedConnection = GuiService:GetPropertyChangedSignal("PreferredTransparency"):connect(function()
				onPreferredTransparencyChanged()
			end)
			onPreferredTransparencyChanged()

			this.SettingsShowSignal:fire(this.Visible)

			GuiService:SetMenuIsOpen(true, SETTINGS_HUB_MENU_KEY)
			ExperienceMenuSessionManagerInstance:OpenExperienceMenu()
			this.Shield.Visible = this.Visible
			GuiService:CloseInspectMenu()

			if noAnimation or not this.Shield:IsDescendantOf(game) then
				this.Shield.Position = UDim2.new(0, 0, 0, 0)
				if not Flags.FFlagSettingsHubIndependentBackgroundVisibility then
					if this.DarkenBackground then
						if this.DarkenBackgroundTween then
							this.DarkenBackgroundTween:Cancel()
							this.DarkenBackgroundTween = nil
						end
						this.DarkenBackground.BackgroundTransparency = Theme.transparency("DarkenBackground")
					end
				end
			else
				local movementTime: number = getShieldOpenTweenTime(if Constants then Constants.ShieldOpenAnimationTweenTime else 0.5)

				if GameSettings.ReducedMotion then

					if this.ReducedMotionOpenTween then
						this.ReducedMotionOpenTween:Cancel()
						this.ReducedMotionOpenTween = nil
					end
					if this.ReducedMotionCloseTween then
						this.ReducedMotionCloseTween:Cancel()
						this.ReducedMotionCloseTween = nil
					end

					this.Shield.Parent = this.CanvasGroup
					this.CanvasGroup.GroupTransparency = 1
					this.CanvasGroup.Visible = true
					this.Shield.Position = UDim2.new(0, 0, 0, 0)

					local tweenInfo = TweenInfo.new(0.25)
					local tweenProps = {
						GroupTransparency = 0
					}
					this.ReducedMotionOpenTween = TweenService:Create(this.CanvasGroup, tweenInfo, tweenProps)
					this.ReducedMotionOpenTween:Play()

					this.ReducedMotionOpenTween.Completed:Connect(function(playbackState)
						if playbackState == Enum.PlaybackState.Completed then
							this.Shield.Parent = this.ClippingShield
							this.ReducedMotionOpenTween = nil
						end

						this.CanvasGroup.Visible = false
					end)

					if Flags.FFlagEnableInGameMenuDurationLogger then
						PerfUtils.menuOpenComplete()
					end
				else
					this.Shield:TweenPositionInternal(
						UDim2.new(0, 0, 0, 0),
						Enum.EasingDirection.InOut,
						Enum.EasingStyle.Quart,
						movementTime,
						true,
						function ()
							if Flags.FFlagEnableInGameMenuDurationLogger then
								PerfUtils.menuOpenComplete()
							end
						end
					)
				end

				if not Flags.FFlagSettingsHubIndependentBackgroundVisibility then
					if this.DarkenBackground then
						local tweenInfo = TweenInfo.new(
							movementTime,
							Enum.EasingStyle.Quad,
							Enum.EasingDirection.Out
						)
						if this.DarkenBackgroundTween then
							this.DarkenBackgroundTween:Cancel()
						end
						this.DarkenBackgroundTween = TweenService:Create(this.DarkenBackground, tweenInfo, {BackgroundTransparency = Theme.transparency("DarkenBackground")})
						this.DarkenBackgroundTween:Play()
					end
				end
			end

			local noOpFunc = function() end
			if Flags.isInExperienceUIVREnabled then
				noOpFunc = function(actionName, inputState, inputObject): Enum.ContextActionResult?
					if this.SettingsUIDelegate:isInputEventNeededBySettings(actionName, inputState, inputObject) then
						return Enum.ContextActionResult.Pass
					end
					return nil
				end
			end
			ContextActionService:BindCoreAction("RbxSettingsHubStopCharacter", noOpFunc, false,
				Enum.PlayerActions.CharacterForward,
				Enum.PlayerActions.CharacterBackward,
				Enum.PlayerActions.CharacterLeft,
				Enum.PlayerActions.CharacterRight,
				Enum.PlayerActions.CharacterJump,
				Enum.KeyCode.LeftShift,
				Enum.KeyCode.RightShift,
				Enum.KeyCode.Tab,
				Enum.UserInputType.Gamepad1, Enum.UserInputType.Gamepad2, Enum.UserInputType.Gamepad3, Enum.UserInputType.Gamepad4
			)

			if not isSideSheetEnabled then
				ContextActionService:BindCoreAction("RbxSettingsHubSwitchTab", switchTabFromBumpers, false, Enum.KeyCode.ButtonR1, Enum.KeyCode.ButtonL1)
			end
			ContextActionService:BindCoreAction("RbxSettingsScrollHotkey", scrollHotkeyFunc, false, Enum.KeyCode.PageUp, Enum.KeyCode.PageDown)
			if shouldShowBottomBar() then
				setBottomBarBindings()
				setBottomBarSelection(this.Pages.CurrentPage)
			end

			if Flags.ChromeEnabled and Flags.FFlagEnableConsoleExpControls then
				local ChromeService = require(RobloxGui.Modules.Chrome.Service)
				local ChromeConstants = require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants)
				ChromeService:setShortcutBar(ChromeConstants.TILTMENU_SHORTCUTBAR_ID)
			end

			if not isSideSheetEnabled then
				this.TabConnection = UserInputService.InputBegan:connect(switchTabFromKeyboard)
			end

			setOverrideMouseIconBehavior()
			lastInputChangedCon = UserInputService.LastInputTypeChanged:connect(setOverrideMouseIconBehavior)
			if UserInputService.MouseEnabled and not VRService.VREnabled then
				MouseIconOverrideService.push(SETTINGS_HUB_MOUSE_OVERRIDE_KEY, Enum.OverrideMouseIconBehavior.ForceShow)
			end

			-- Make sure React page is not open by default
			this:CloseReactPage()

			if customStartPage then
				removeBottomBarBindings()
				this:SwitchToPage(customStartPage, nil, 1, true)
			else
				this:SwitchToPage(this:GetFirstPageWithTabHeader(), nil, 1, true)
			end

			if (if Flags.isInExperienceUIVREnabled and not Flags.InExperienceUIVRIXP:isMovePanelToCenter() then not VRService.VREnabled else true) then
				if Flags.FFlagAddNewPlayerListMobileFocusNav then
					if playerList:GetIsModal() then
						-- Close modal PlayerList
						playerList:SetVisibility(false)
					else
						-- Temporarily hide side-view PlayerList
						playerList:HideTemp('SettingsMenu', true)
					end
				else
					playerList:HideTemp('SettingsMenu', true)
				end

				if
					not (Flags.isInExperienceUIVREnabled
					and Flags.InExperienceUIVRIXP:isMovePanelToCenter()
					and Flags.FFlagSpatialUIFixMenuPanelChatExclusive
					and VRService.VREnabled)
				then
					chat:HideTemp('SettingsMenu', true)
				end

				if FFlagEnableNewBackpack then
					Features.setVisibility(Features.FeatureName.Backpack, false)
				else
					local backpack = require(RobloxGui.Modules.BackpackScript)
					if backpack.IsOpen then
						backpack:OpenClose()
					end
				end
			end

			if Flags.GetFFlagEnableAppChatInExperience() and InExperienceAppChatModal:getVisible() then
				connectWasVisible = true
				InExperienceAppChatModal.default:setVisible(false)
			end

			if not Flags.isInExperienceUIVREnabled then
				if FFlagEnableNewBackpack then
					Features.setVisibility(Features.FeatureName.Backpack, false)
				else
					local backpack = require(RobloxGui.Modules.BackpackScript)
					if backpack.IsOpen then
						backpack:OpenClose()
					end
				end
			end

			this.GameSettingsPage:OpenSettingsPage()
		else
			this.CurrentPageSignal:fire("")

			if Flags.FFlagMenuButtonsMountWithIEM and Flags.FFlagRelocateMobileMenuButtons then
				if Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
					unmountMenuButtons()
				end

				if Flags.FIntRelocateMobileMenuButtonsVariant == 2 then
					if this.PlayersPage then
						this.PlayersPage:UnmountMenuButtonsContainer()
					end
				end
			end

			if Flags.ChromeEnabled and Flags.FFlagEnableConsoleExpControls then
				local ChromeService = require(RobloxGui.Modules.Chrome.Service)
					ChromeService:setShortcutBar(nil)
			end

			if Flags.GetFFlagEnableAppChatInExperience() and connectWasVisible then
				connectWasVisible = false
			end

			if Flags.isInExperienceUIVREnabled and Flags.InExperienceUIVRIXP:isMovePanelToCenter() then
				playerList:HideTemp('SettingsMenu', false)

				if not (Flags.FFlagSpatialUIFixMenuPanelChatExclusive and VRService.VREnabled) then
					chat:HideTemp('SettingsMenu', false)
				end
			end

			if noAnimation then
				this.Shield.Position = SETTINGS_SHIELD_INACTIVE_POSITION
				this.Shield.Visible = this.Visible
				this.SettingsShowSignal:fire(this.Visible)
				GuiService:SetMenuIsOpen(false, SETTINGS_HUB_MENU_KEY)
				ExperienceMenuSessionManagerInstance:CloseExperienceMenu()
				if Flags.FFlagEnableInGameMenuDurationLogger then
					PerfUtils.menuCloseComplete()
				end

				if not Flags.FFlagSettingsHubIndependentBackgroundVisibility then
					if this.DarkenBackground then
						if this.DarkenBackgroundTween then
							this.DarkenBackgroundTween:Cancel()
							this.DarkenBackgroundTween = nil
						end
						this.DarkenBackground.BackgroundTransparency = 1
					end
				end
			else
				local movementTime: number = getShieldCloseTweenTime(
					if Constants then Constants.ShieldCloseAnimationTweenTime else 0.4,
					wasPeoplePageOpenWithSideSheet
				)

				local function handleShieldClose()
					if not Flags.FFlagAddTraversalBackButton then
						this.SettingsShowSignal:fire(this.Visible)
					end
					if not this.Visible then
						GuiService:SetMenuIsOpen(false, SETTINGS_HUB_MENU_KEY)
						ExperienceMenuSessionManagerInstance:CloseExperienceMenu()
					end
					if Flags.FFlagEnableInGameMenuDurationLogger then
						PerfUtils.menuCloseComplete()
					end
				end

				if Flags.FFlagAddTraversalBackButton then
					this.SettingsShowSignal:fire(this.Visible)
				end

				if GameSettings.ReducedMotion then
					if this.ReducedMotionOpenTween then
						this.ReducedMotionOpenTween:Cancel()
						this.ReducedMotionOpenTween = nil
					end
					if this.ReducedMotionCloseTween then
						this.ReducedMotionCloseTween:Cancel()
						this.ReducedMotionCloseTween = nil
					end

					this.Shield.Parent = this.CanvasGroup
					this.CanvasGroup.Visible = true

					local tweenInfo = TweenInfo.new(0.25)
					local tweenProps = {
						GroupTransparency = 1
					}
					this.ReducedMotionCloseTween = TweenService:Create(this.CanvasGroup, tweenInfo, tweenProps)
					this.ReducedMotionCloseTween:Play()
					this.ReducedMotionCloseTween.Completed:Connect(function(playbackState)
						if playbackState == Enum.PlaybackState.Completed then
							this.Shield.Position = SETTINGS_SHIELD_INACTIVE_POSITION

							this.Shield.Visible = this.Visible
							this.Shield.Parent = this.ClippingShield
							this.ReducedMotionCloseTween = nil
						end
						this.CanvasGroup.Visible = false
					end)

					handleShieldClose()
				else
					if Flags.ChromeEnabled and Flags.FFlagEnableConsoleExpControls then
						local ChromeService = require(RobloxGui.Modules.Chrome.Service)
							ChromeService:setShortcutBar(nil)
					end
					local closeEasingDirection = Enum.EasingDirection.In
					local closeEasingStyle = Enum.EasingStyle.Quad

					if shouldCloseShieldWithSideSheet(wasPeoplePageOpenWithSideSheet) then
						-- The side sheet slides out on a decelerating curve. Leaving the menu on the
						-- default accelerating one makes the two surfaces move out of step even when
						-- they finish together, which reads as the sheet lagging behind.
						closeEasingDirection = Enum.EasingDirection.Out
						closeEasingStyle = Enum.EasingStyle.Quart
					end

					this.Shield:TweenPositionInternal(
						SETTINGS_SHIELD_INACTIVE_POSITION,
						closeEasingDirection,
						closeEasingStyle,
						movementTime,
						true,
						function()
							this.Shield.Visible = this.Visible
							handleShieldClose()
						end
					)
				end

				if not Flags.FFlagSettingsHubIndependentBackgroundVisibility then
					if this.DarkenBackground then
						local tweenInfo = TweenInfo.new(
							movementTime,
							Enum.EasingStyle.Quart,
							Enum.EasingDirection.Out
						)

						if this.DarkenBackgroundTween then
							this.DarkenBackgroundTween:Cancel()
						end
						this.DarkenBackgroundTween = TweenService:Create(this.DarkenBackground, tweenInfo, {BackgroundTransparency = 1})
						this.DarkenBackgroundTween:Play()
					end
				end
			end

			if lastInputChangedCon then
				lastInputChangedCon:disconnect()
			end

			if Flags.isInExperienceUIVREnabled then
				if not Flags.InExperienceUIVRIXP:isMovePanelToCenter() and not VRService.VREnabled then
					playerList:HideTemp('SettingsMenu', false)
					chat:HideTemp('SettingsMenu', false)
				end
			else
				playerList:HideTemp('SettingsMenu', false)

				chat:HideTemp('SettingsMenu', false)
			end

			if not VRService.VREnabled then
				MouseIconOverrideService.pop(SETTINGS_HUB_MOUSE_OVERRIDE_KEY)
			end

			-- Close React page when IEM is closed
			this:CloseReactPage()

			clearMenuStack()

			if not isSideSheetEnabled then
				ContextActionService:UnbindCoreAction("RbxSettingsHubSwitchTab")
			end
			ContextActionService:UnbindCoreAction("RbxSettingsHubStopCharacter")
			ContextActionService:UnbindCoreAction("RbxSettingsScrollHotkey")

			removeBottomBarBindings(0.4)
			GuiService.SelectedCoreObject = nil

			this.GameSettingsPage:CloseSettingsPage()
		end

		local visibilityAnalyticsPayload = {
			source = analyticsContext,
			playsessionid = this.playSessionId ,
			universeid = tostring(game.GameId) ,
		}

		if visibilityChanged then
			if visible then
				AnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, Constants.AnalyticsMenuOpenName, Constants.AnalyticsMenuActionName, visibilityAnalyticsPayload )
				if Flags.GetFFlagEnableLeaveGameUpsellEntrypoint() then
					task.spawn(checkLeaveGameUpsell)
				end
			else
				AnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, Constants.AnalyticsMenuCloseName, Constants.AnalyticsMenuActionName, visibilityAnalyticsPayload )
			end
		end
	end

	function this:SetVisibility(visible, noAnimation, customStartPage, switchedFromGamepadInput, analyticsContext)
		if this.Visible == visible then return end

		setVisibilityInternal(visible, noAnimation, customStartPage, switchedFromGamepadInput, analyticsContext)
	end

	function this:SetBackgroundVisibility(visible, noAnimation)
		-- The sheet fade-out leaves the backdrop visible until the tween ends.
		local showInterruptsSideSheetFade = FFlagKeepSideSheetOpenBesideMenu
			and visible
			and this._isFadingOutSideSheetDarkenBackground
		if this.DarkenBackground.Visible == visible and not showInterruptsSideSheetFade then
			return
		end

		setBackgroundVisibilityInternal(visible, noAnimation)
	end

	function this:GetVisibility()
		return this.Visible
	end

	function this:ToggleVisibility(switchedFromGamepadInput, analyticsContext)
		setVisibilityInternal(not this.Visible, nil, nil, switchedFromGamepadInput, analyticsContext)
	end

	-- A Chrome window is about to occupy the rectangle the menu is in. Hide the menu without its
	-- slide and leave the sheet up.
	function this:ReplaceWithWindowBesideSideSheet()
		this._keepSideSheetOpenForMenuReplacement = true
		setVisibilityInternal(false, true)
	end

	-- The sheet has already started closing. Hide the menu on the sheet's curve without asking
	-- the sheet to close a second time.
	function this:CloseForSideSheet()
		this._animateCloseWithSideSheet = true
		setVisibilityInternal(false)
	end

	if FFlagKeepSideSheetOpenBesideMenu then
		this._sideSheetDimEffectDispose = Signals.createEffect(function(scope)
			local shouldHoldDimForSideSheet = getSideSheetVisibility(scope) and getHasRoomForPeoplePage(scope)
			if shouldHoldDimForSideSheet then
				if not this._isDarkenBackgroundHeldForSideSheet then
					this._isDarkenBackgroundHeldForSideSheet = true
					this._isFadingOutSideSheetDarkenBackground = false
					if this.DarkenBackground and this.DarkenBackground:IsA("GuiButton") then
						this.DarkenBackground.Modal = true
					end
					fadeDarkenBackgroundWithSideSheet(true)
				end
			elseif this._isDarkenBackgroundHeldForSideSheet then
				this._isDarkenBackgroundHeldForSideSheet = false
				if this.DarkenBackground and this.DarkenBackground:IsA("GuiButton") then
					this.DarkenBackground.Modal = false
				end
				-- Leave and respawn close the sheet to take the screen themselves, so the menu
				-- keeps the dim it already has. Every other close fades the dim out with the sheet.
				local pageName = getCurrentPageName()
				local menuStaysOpenAlone =
					doesMenuStayOpenAloneOnSideSheetRelease(this.Visible, pageName, RobloxGui.AbsoluteSize.X)
				local standaloneChatStaysOpen = InExperienceAppChatModal:getVisible()
					and getWindowShownBesideSideSheet(false) ~= SideSheetIntegrationIds.ConnectDropdown
				if not menuStaysOpenAlone and not standaloneChatStaysOpen then
					fadeDarkenBackgroundWithSideSheet(false)
				end
			end
		end)
	end

	function this:AddToMenuStack(newItem)
		if this.MenuStack[#this.MenuStack] ~= newItem then
			this.MenuStack[#this.MenuStack + 1] = newItem
		end
	end

	function this:InviteToGame()
		-- The side sheet row claims this id before opening, then dismisses the menu itself.
		-- Invite Friends on the People page has not claimed it yet: claim it here and close only
		-- the page, so the invite takes the page's place and the sheet stays up.
		local inviteClaimedBeforeOpen = FFlagKeepSideSheetOpenBesideMenu
			and getWindowShownBesideSideSheet(false) == SideSheetIntegrationIds.InviteFriends
		local openInviteBesideSideSheet = FFlagKeepSideSheetOpenBesideMenu
			and not inviteClaimedBeforeOpen
			and this.Visible
			and shouldInsetMenuForSideSheet()
		local openedRobloxInviteBesideSideSheet = false
		local function releaseUnpositionableInviteClaim()
			if inviteClaimedBeforeOpen then
				setWindowShownBesideSideSheet(nil)
			end
		end

		if game:GetEngineFeature("PlatformFriendsService") and
			PlatformFriendsService and
			PlatformFriendsService:IsInviteFriendsEnabled() then
			-- The platform UI cannot sit in the rectangle beside the sheet.
			if FFlagKeepSideSheetOpenBesideMenu then
				releaseUnpositionableInviteClaim()
			end
			PlatformFriendsService:ShowInviteFriendsUI()
		elseif UserInputService:GetPlatform() == Enum.Platform.XBoxOne then
			if FFlagKeepSideSheetOpenBesideMenu then
				releaseUnpositionableInviteClaim()
			end
			if PlatformService then
				PlatformService:PopupGameInviteUI()
			end
		else
			if openInviteBesideSideSheet then
				openedRobloxInviteBesideSideSheet = true
				-- People opened with the sheet. The invite takes that page's place, so the pairing
				-- has to drop before the menu hides or later closes still treat People as open.
				setDidSideSheetOpenWithPeoplePage(false)
				setWindowShownBesideSideSheet(SideSheetIntegrationIds.InviteFriends)
				this:ReplaceWithWindowBesideSideSheet()
				this:SetVisibility(false)
			elseif not inviteClaimedBeforeOpen and (not Flags.FFlagAddInviteFriendsIntegration or this.Visible) then
				this:ToggleVisibility()
			end
			GameInviteModalManager:openModal({
				trigger = GameInviteConstants.Triggers.GameMenu
			})
			if Flags.FFlagEnableConsoleExpControls and Flags.ChromeEnabled then
				local ChromeService = require(RobloxGui.Modules.Chrome.Service)
				ChromeService:setShortcutBar(nil)
			end
		end

		-- Platform and Xbox UI leave the People page where it is, so the paired sheet closes.
		-- The in-experience modal that took the page's place, and an invite the row claimed
		-- before opening, keep the sheet up.
		if FFlagKeepSideSheetOpenBesideMenu then
			if
				shouldDismissPairedSideSheetAfterInvite(
					isSideSheetPairedWithPeoplePage(),
					inviteClaimedBeforeOpen,
					openedRobloxInviteBesideSideSheet
				)
			then
				toggleSideSheet(false)
			end
		elseif isSideSheetPairedWithPeoplePage() then
			-- Every branch above takes over from the People page, whether by replacing it in the
			-- menu, covering it with a modal, or handing off to a platform UI, so the side sheet
			-- it was paired with has to come down as well. This runs last because the page swap
			-- needs the menu still open.
			toggleSideSheet(false)
		end
	end

	function this:PopMenu(switchedFromGamepadInput, skipAnimation, analyticsContext)
		if this.MenuStack and #this.MenuStack > 0 then
			local lastStackItem = this.MenuStack[#this.MenuStack]

			if type(lastStackItem) ~= "table" then
				PoppedMenuEvent:Fire(lastStackItem)
			end

			table.remove(this.MenuStack, #this.MenuStack)
			this:SwitchToPage(this.MenuStack[#this.MenuStack], true, 1, skipAnimation)
			if #this.MenuStack == 0 then
				if Flags.FFlagAddUILessMode then
					this:SetVisibility(false, nil, nil, nil, analyticsContext)
				else
					this:SetVisibility(false)
				end

				this.Pages.CurrentPage:Hide(0, 0, nil, nil, this.PageViewInnerFrame)
			elseif Flags.ChromeEnabled and Flags.FFlagEnableConsoleExpControls then
				local ChromeService = require(RobloxGui.Modules.Chrome.Service)
				local ChromeConstants = require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants)
				ChromeService:setShortcutBar(ChromeConstants.TILTMENU_SHORTCUTBAR_ID)
			end
		else
			this.MenuStack = {}
			PoppedMenuEvent:Fire()
			if Flags.FFlagAddUILessMode then
				this:ToggleVisibility(nil, analyticsContext)
			else
				this:ToggleVisibility(analyticsContext)
			end
		end
	end

	function this:ShowShield()
		local shieldTransparency = 0
		if UserInputService.VREnabled then
			shieldTransparency = SETTINGS_SHIELD_VR_TRANSPARENCY
		else
			shieldTransparency = SETTINGS_SHIELD_TRANSPARENCY
		end
		this.Shield.BackgroundTransparency = shieldTransparency
	end

	function this:HideShield()
		this.Shield.BackgroundTransparency = 1
	end

	function this:ShowReactPage()
		if this.reactPage then
			this.reactPageAnalytics:openPage(this.reactPage.name)
		end

		this.ReactPage.Visible = true
		this.Page.Visible = false
	end

	function this:HideReactPage()
		if this.reactPage then
			this.reactPageAnalytics:closePage(this.reactPage.name)
		end
		local reactPageVisible = this.ReactPage.Visible
		this.ReactPage.Visible = false
		this.Page.Visible = true
		if this.Pages.CurrentPage then
			if reactPageVisible and this.Visible then
				this.Pages.CurrentPage:SelectARow(true)
			end
		end
	end

	function this:MountReactPage()
			ReactPageSignal(false).setCurrentReactPage(nil) -- clear any portalled pages
		if this.reactPageRoot then
			this:UnmountReactPage()
		end
		this.reactPageRoot = ReactRoblox.createRoot(this.ReactPage)
	end

	function this:UnmountReactPage()
		if this.reactPageRoot then
			this.reactPageRoot:unmount()
			this.reactPageRoot = nil
		end
	end

	function this:CloseReactPage()
		this:HideReactPage()
		this:UnmountReactPage()
	end

	function this:SwitchToReactPage(page: ReactPage?, props: any, willPortal: boolean?)
		if willPortal then
			this:UnmountReactPage()
		elseif page then
			this.reactPage = page

			if not this.reactPageRoot then
				this:MountReactPage()
			end

			this.reactPageRoot:render(page:createPage(props))
		end
		this:ShowReactPage()
	end

	local thisModuleName = "SettingsMenu"
	this.GameSettingsPageReorderIXPFetched = false
	local vrMenuOpened, vrMenuClosed = nil, nil
	local function enableVR()
		local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
		local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
		local panel = Panel3D.Get(thisModuleName)
		panel:ResizeStuds(4, 4, 250)
		panel:SetType(Panel3D.Type.Standard)
		panel:SetVisible(false)
		panel:SetCanFade(false)

		this.ClippingShield.Parent = panel:GetGUI()
		this.Shield.Parent.ClipsDescendants = false
		this.VRShield.Visible = true
		this:HideShield()

		vrMenuOpened = this.SettingsShowSignal:connect(function(visible)
			if visible then
				panel:SetVisible(true)

				VRHub:FireModuleOpened(thisModuleName)
			else
				panel:SetVisible(false)

				VRHub:FireModuleClosed(thisModuleName)
			end
		end)

		VRHub.ModuleOpened.Event:connect(function(moduleName)
			if moduleName ~= thisModuleName then
				this:SetVisibility(false)
			end
		end)
	end
	local function disableVR()
		this.ClippingShield.Parent = RobloxGui
		this.Shield.Parent.ClipsDescendants = true
		this.VRShield.Visible = false
		this:ShowShield()

		if vrMenuOpened then
			vrMenuOpened:disconnect()
			vrMenuOpened = nil
		end
		if vrMenuClosed then
			vrMenuClosed:disconnect()
			vrMenuClosed = nil
		end

		local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
		local panel = Panel3D.Get(thisModuleName)
		panel:SetVisible(false)
	end

	local function refreshForSpatialUI()
		onScreenSizeChanged()
		onPreferredTransparencyChanged()
		resizeBottomBarButtons()
	end

	local function OnVREnabled(prop)
		if prop == "VREnabled" then
			if UserInputService.VREnabled then
				if Flags.isInExperienceUIVREnabled then
					-- Entry point of the SpatialUI configuration which will only be present in VR mode
					this.SettingsUIDelegate:enableVR()
					refreshForSpatialUI()
				else
					enableVR()
				end
			else
				if Flags.isInExperienceUIVREnabled then
					this.SettingsUIDelegate:disableVR()
					refreshForSpatialUI()
				else
					disableVR()
				end
			end
		end
	end
	UserInputService.Changed:connect(OnVREnabled)
	OnVREnabled("VREnabled")

	this.ResetCharacterPage:SetHub(this)

	if InExperienceCapabilities.canNavigateHome then
		this.LeaveGamePage:SetHub(this)
	end

	-- full page initialization
	if Flags.GetFFlagEnableLeaveGameUpsellEntrypoint() then
		this.LeaveGameUpsellPage:SetHub(this)
	end

	this.GameSettingsPage = require(RobloxGui.Modules.Settings.Pages.GameSettingsWrapper)
	this.GameSettingsPage:SetHub(this)

	this.ReportAbusePage = require(RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage)
	this.ReportAbusePage:SetHub(this)

	this.ReportSentPage = require(RobloxGui.Modules.Settings.Pages.ReportSentPage)
	this.ReportSentPage:SetHub(this)

	this.ReportSentPageV2 = require(RobloxGui.Modules.Settings.Pages.ReportSentPageV2)
	this.ReportSentPageV2:SetHub(this)

	this.HelpPage = require(RobloxGui.Modules.Settings.Pages.HelpWrapper)
	this.HelpPage:SetHub(this)
	if Flags.FFlagHelpPageIXPExposure then
		this.HelpPageIXPFetched = false
	end

	if InExperienceCapabilities.canListPeopleInSameServer then
		this.PlayersPage = require(RobloxGui.Modules.Settings.Pages.PeopleWrapper)
		this.PlayersPage:SetHub(this)
		if not Flags.FFlagMenuButtonsMountWithIEM then
			if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant == 2 and utility:IsSmallTouchScreen() then
				this.PlayersPage:CreateMenuButtonsContainer()
			end
		end
	end

	if Flags.FFlagAddIEMProfilePage then
		this.PlayerProfilePage = require(RobloxGui.Modules.Settings.Pages.PlayerProfile)
	end

	if not Flags.isExitModalRemoved and isSubjectToDesktopPolicies() then
		-- TODO: cleanup ExitModal file when flag is removed as true
		this.ExitModalPage = require(RobloxGui.Modules.Settings.Pages.ExitModal)
		this.ExitModalPage:SetHub(this)
	end

	if not Flags.FFlagRemoveLeaveGameToHomePage and isSubjectToDesktopPolicies() and InExperienceCapabilities.canNavigateHome then
		this.LeaveGameToHomePage = require(RobloxGui.Modules.Settings.Pages.LeaveGameToHome)
		this.LeaveGameToHomePage:SetHub(this)
	end

	local policy = CapturesPolicy.PolicyImplementation.read()
	local eligibleForCapturesFeature = if policy then CapturesPolicy.Mapper(policy).eligibleForCapturesFeature() else false

	local enableSpatialUICapturesFix = Flags.isInExperienceUIVREnabled and Flags.FFlagFixSpatialUICaptures

	local cloudClientService = if Flags.FFlagUseUIOverlayForCloudPlay then getCloudClientService() else nil

	if
		cloudClientService
		and cloudClientService.IsCloudClient
		and (if enableSpatialUICapturesFix then not isSpatial() else true)
	then
		-- The Captures app can't run in Cloud Play. Explain why even when policy would hide the Gallery.
		local CapturesPageWrapper = require(RobloxGui.Modules.Settings.Pages.CapturesPageWrapper)
		CapturesPageWrapper:ShowUnavailable(this, this.PageViewClipper)
		this.CapturesPage = CapturesPageWrapper
	elseif eligibleForCapturesFeature and (if enableSpatialUICapturesFix then not isSpatial() else true) then
		local CapturesPageWrapper = require(RobloxGui.Modules.Settings.Pages.CapturesPageWrapper)

		local function closeSettingsMenu()
			this:SetVisibility(false, true)
		end

		this.CapturesApp = CapturesApp
		this.CapturesApp.mountMenuPage(CapturesPageWrapper.Page, closeSettingsMenu, Flags.ChromeEnabled)

		this.CapturesPage = CapturesPageWrapper
		this.CapturesPage:ConnectHubToApp(this, this.PageViewClipper, this.CapturesApp)
	end

	if Flags.FFlagIntegrateTraversalHistoryInSideSheet then
		this.TraversalHistoryPage = require(RobloxGui.Modules.Settings.Pages.TraversalHistoryWrapper)()
		this.TraversalHistoryPage:SetHub(this)
	end

	-- page registration
	if this.PlayersPage then
		this:AddPage(this.PlayersPage)
	end

	this:AddPage(this.ResetCharacterPage)

	if this.LeaveGamePage then
		this:AddPage(this.LeaveGamePage)
	end

	if Flags.GetFFlagEnableLeaveGameUpsellEntrypoint() and this.LeaveGameUpsellPage then
		this:AddPage(this.LeaveGameUpsellPage)
	end

	this:AddPage(this.GameSettingsPage)

	if this.CapturesPage then
		this:AddPage(this.CapturesPage)
	end

	if this.ReportAbusePage then
		this:AddPage(this.ReportAbusePage)
	end
	if this.ReportSentPage then
		this:AddPage(this.ReportSentPage)
	end
	if this.ReportSentPageV2 then
		this:AddPage(this.ReportSentPageV2)
	end

	this:AddPage(this.HelpPage)
	if not Flags.isExitModalRemoved and this.ExitModalPage then
		this:AddPage(this.ExitModalPage)
	end

	if not Flags.FFlagRemoveLeaveGameToHomePage and this.LeaveGameToHomePage then
		this:AddPage(this.LeaveGameToHomePage)
	end

	if this.TraversalHistoryPage then
		this:AddPage(this.TraversalHistoryPage)
	end

	this:InitInPage(this:GetFirstPageWithTabHeader())
		if not Flags.isNewInGameMenuEnabled() then
			--If the new in game menu is enabled the settings hub is just used for the gamepad leave game prompt
			--as a special case until gamepad support for the new menu is complete.
			if not Flags.FFlagAddUILessMode or Flags.FIntAddUILessModeVariant == 0 then
				local closeMenuFunc = function(name, inputState, input)
					if inputState ~= Enum.UserInputState.Begin then return end
					-- switch server confirmation dialog is open, let escape dismiss it
					if
						(Flags.FFlagShowSwitchServerButton or isPioneerLaunch())
						and GetSwitchServerStore(false).isConfirmationOpen(false)
					then
						return
					end
					if isSideSheetEnabled then
						if getSideSheetVisibility() then
							if
								(isSideSheetPairedWithPeoplePage() and getIsPeoplePageOpen())
								or (FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet())
							then
								-- Close the paired page in this frame. The side sheet takes it down
								-- on its own, but only once React has re-rendered, which leaves the
								-- sheet visibly leading the page out.
								this:SetVisibility(false)
							else
								toggleSideSheet(false)
							end
						else
							if this.MenuStack and #this.MenuStack > 0 then
								if Flags.FFlagAddUILessMode then
									this:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
								else
									this:PopMenu(false, true)
								end
							else
								toggleSideSheet(true)
							end
						end
					else
						if Flags.FFlagAddUILessMode then
							this:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
						else
							this:PopMenu(false, true)
						end
					end
				end
				ContextActionService:BindCoreAction("RBXEscapeMainMenu", closeMenuFunc, false, Enum.KeyCode.Escape)
			end
		end

	-- hook up to necessary signals

	-- connect back button on android
	local isBuildLibraryViewer = require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.teamCreateUtils).isViewer()
	GuiService.ShowLeaveConfirmation:connect(function()
		-- The Build Library owns Back in the TeamCreate viewer, which has no in-game menu.
		if isBuildLibraryViewer then
			return
		end
		if isSideSheetEnabled and (Flags.FFlagSideSheetAndroidBack or shouldAndroidBackUseSideSheet()) then
			if getSideSheetVisibility() then
				if
					(isSideSheetPairedWithPeoplePage() and getIsPeoplePageOpen())
					or (FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet())
				then
					this:SetVisibility(false)
				else
					toggleSideSheet(false)
				end
			elseif #this.MenuStack > 0 then
				this:PopMenu(false, true)
			else
				toggleSideSheet(true)
			end
		else
			if #this.MenuStack == 0 then
				this:SetVisibility(true, nil, nil, nil, Constants.AnalyticsMenuOpenTypes.GamepadLeaveGame)
				this:SwitchToPage(this:GetFirstPageWithTabHeader(), nil, 1)
			else
				this:PopMenu(false, true)
			end
		end
	end)

	-- Dev Console Connections
	ContextActionService:BindCoreAction(DEV_CONSOLE_ACTION_NAME,
		toggleDevConsole,
		false,
		Enum.KeyCode.F9
	)

	-- Quick Profiler connections
	-- Note: it's actually Ctrl-F7.	We don't have a nice way of
	-- making that explicit here, so we check it inside toggleQuickProfilerFromHotkey.
	ContextActionService:BindCoreAction(QUICK_PROFILER_ACTION_NAME,
		toggleQuickProfilerFromHotkey,
		false,
		Enum.KeyCode.F7
	)

	-- Keyboard control
	UserInputService.InputBegan:connect(function(input)
		if input.KeyCode == Enum.KeyCode.Left or input.KeyCode == Enum.KeyCode.Right or input.KeyCode == Enum.KeyCode.Up or input.KeyCode == Enum.KeyCode.Down then
			if this.Visible and this.Active then
				if this.Pages.CurrentPage then
					if GuiService.SelectedCoreObject == nil then
						this.Pages.CurrentPage:SelectARow()
					end
				end
			end
		end
	end)

	-- DUA: connect exit signal
	local exitModalIXPExposureLogged = false
	local function logExitModalIXPExposureOnce()
		if exitModalIXPExposureLogged then
			return
		end
		exitModalIXPExposureLogged = true
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(Flags.GetFStringExitModalIXPLayer())
	end

	if Flags.isExitModalRemoved and isSubjectToDesktopPolicies() then
		game:GetService("GuiService").NativeClose:Connect(function()
			if Flags.FFlagEnableExitModalExposure then
				logExitModalIXPExposureOnce()
			end
			leaveGame(false, { shouldNativeExit = true })
		end)

		if this.FullScreenTitleBar then
			this.FullScreenTitleBar = SettingsFullScreenTitleBar.update(this.FullScreenTitleBar, {
				onClose = function()
					if Flags.FFlagEnableExitModalExposure then
						logExitModalIXPExposureOnce()
					end
					leaveGame(false, { shouldNativeExit = true })
				end,
			})
		end
	elseif this.ExitModalPage then
		local function showExitModal()
			if Flags.FFlagEnableExitModalExposure then
				logExitModalIXPExposureOnce()
			end
			this.HubBar.Visible = false
			removeBottomBarBindings()
			if this:GetVisibility() then
				this:AddToMenuStack(this.Pages.CurrentPage)
				this:SwitchToPage(this.ExitModalPage, nil, 1, true)
			else
				this:SetVisibility(true, nil, this.ExitModalPage, false)
			end
		end
		local function handleNativeExit()
			if this:GetVisibility() and this.Pages.CurrentPage == this.ExitModalPage then
				if Flags.FFlagEnableInGameMenuDurationLogger then
					PerfUtils.leavingGame()
				end
				if Flags.FFlagRelocateMobileMenuButtons and Flags.FIntRelocateMobileMenuButtonsVariant ~= 0 then
					unmountMenuButtons()
					if Flags.FFlagMenuButtonsMountWithIEM and Flags.FIntRelocateMobileMenuButtonsVariant == 2 and this.PlayersPage then
						this.PlayersPage:UnmountMenuButtonsContainer()
					end
				end
				this.ExitModalPage.LeaveAppFunc(true)
			else
				showExitModal()
			end
		end

		game:GetService("GuiService").NativeClose:Connect(handleNativeExit)

		if this.FullScreenTitleBar then
			this.FullScreenTitleBar = SettingsFullScreenTitleBar.update(this.FullScreenTitleBar, {
				onClose = handleNativeExit,
			})
		end
	end

	if Flags.GetFFlagEnableAppChatInExperience() then
		local connection = nil

		this.SettingsShowSignal:connect(function(visible)
			if visible then
				connection = InExperienceAppChatModal.default.visibilitySignal.Event:Connect(function(visible)
					-- The side sheet row that opened chat beside it hides the menu itself without
					-- closing the sheet. With immediate signal behavior, this runs first and would
					-- close the menu the regular way, which takes the sheet and the chat down.
					if Flags.FFlagAppChatLeaveMenuHandoffToSideSheet and isAppChatShownBesideSideSheet() then
						return
					end
					if visible and this.Visible then
						this:SetVisibility(false, true)
					end
				end)
			else
				if connection then
					connection:Disconnect()
					connection = nil
				end
			end
		end)
	end
		this.InExperienceMenuReact = Create "Folder" {
			Name = "InExperienceMenuReact",
			Parent = this.ClippingShield
		}

		local playersButtonsContainer = this.PlayersPage.ButtonsContainer
		local leaveButtonMobile = if playersButtonsContainer then playersButtonsContainer:FindFirstChild("LeaveButtonButton", true) else nil

		local leaveGameButton
		if Flags.FFlagAddTraversalHistory then
			leaveGameButton = this["LeaveGameButton"]
		end

		local TraversalHistoryMenuContainer = function(props)
				local mounted, setMounted = React.useState(props.showSignal(false) and this.Visible)
				React.useEffect(function()
					local disposeShowSignal = Signals.createEffect(function(scope)
						setMounted(props.showSignal(scope) and this.Visible)
					end)
					local settingsShowConn = this.SettingsShowSignal:connect(function(visible)
						setMounted(props.showSignal(false) and visible)
					end)

					return function()
						disposeShowSignal()
						settingsShowConn:Disconnect()
					end
				end, {})

				return Flags.FFlagAddTraversalHistory and not (Flags.isInExperienceUIVREnabled and isSpatial()) and props.parent
					and mounted and React.createElement(PortalWithFoundationStylelink, {
					parent = props.parent,
				}, {
					TraversalHistoryMenu = React.createElement(TraversalHistoryMenu, {
						anchorParent = props.parent,
						currentPageChangeSignal = props.currentPageChangeSignal,
						menuSide = props.menuSide,
					}),
				})
			end

		local InExperienceMenuReactRoot = ReactRoblox.createRoot(this.InExperienceMenuReact)
		InExperienceMenuReactRoot:render(React.createElement(InExperienceMenuReact, nil, {
			InExperienceMenuReactPage = React.createElement(InExperienceMenuReactPage, {
				onMount = function() this:SwitchToReactPage(nil, nil, true) end,
				onUnmount = function()
					this:CloseReactPage()
					ReactPageSignal(false).setCurrentReactPage(nil)
				end,
				mountTo = this.ReactPage :: GuiObject,
			}),
			TraversalHistoryMenuBottomBar = React.createElement(TraversalHistoryMenuContainer, {
				showSignal = this.showBottomBarSignal,
				parent = leaveGameButton,
				menuSide = Foundation.Enums.PopoverSide.Top,
				currentPageChangeSignal = this.CurrentPageSignal,
			}) ,
			TraversalHistoryMenuMobileButton = React.createElement(TraversalHistoryMenuContainer, {
				showSignal = Signals.createComputed(function(scope)
					return not this.showBottomBarSignal(scope)
				end),
				parent = leaveButtonMobile,
				menuSide = Foundation.Enums.PopoverSide.Bottom,
				currentPageChangeSignal = this.CurrentPageSignal,
			}) ,
		}))

	return this
end


-- Main Entry Point

local moduleApiTable = {}

moduleApiTable.ModuleName = "SettingsMenu"
moduleApiTable.KeepVRTopbarOpen = true
moduleApiTable.VRIsExclusive = true
moduleApiTable.VRClosesNonExclusive = true
moduleApiTable.SetVisibility = nil
VRHub:RegisterModule(moduleApiTable)

VRHub.ModuleOpened.Event:connect(function(moduleName)
	if moduleName ~= moduleApiTable.ModuleName then
		local module = VRHub:GetModule(moduleName)
		if module.VRIsExclusive then
			moduleApiTable:SetVisibility(false)
		end
	end
end)

local SettingsHubInstance = CreateSettingsHub()

if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
	setupPeoplePageOpenTracking(SettingsHubInstance)
end
if FFlagSideSheetOpenPeoplePage then
	setupInGameMenuPeoplePageActions(SettingsHubInstance)
end
if FFlagKeepSideSheetOpenBesideMenu then
	setupMenuBesideSideSheet(SettingsHubInstance)
end

function moduleApiTable:GetExperienceControlStore()
	return SettingsHubInstance:GetExperienceControlStore()
end

function moduleApiTable:SetVisibility(visible, noAnimation, customStartPage, switchedFromGamepadInput, analyticsContext)
	SettingsHubInstance:SetVisibility(visible, noAnimation, customStartPage, switchedFromGamepadInput, analyticsContext)
end

function moduleApiTable:SetBackgroundVisibility(visible, noAnimation)
	SettingsHubInstance:SetBackgroundVisibility(visible, noAnimation)
end

function moduleApiTable:ToggleVisibility(switchedFromGamepadInput, analyticsContext)
	SettingsHubInstance:ToggleVisibility(switchedFromGamepadInput, analyticsContext)
end

function moduleApiTable:SwitchToPage(pageToSwitchTo, ignoreStack, direction, skipAnimation)
	if FFlagKeepSideSheetOpenBesideMenu then
		local resolvedDirection = if direction == nil then 1 else direction
		SettingsHubInstance:SwitchToPage(pageToSwitchTo, ignoreStack, resolvedDirection, skipAnimation)
	else
		SettingsHubInstance:SwitchToPage(pageToSwitchTo, ignoreStack, 1)
	end
end

if Flags.FFlagAddUILessMode and Flags.FIntAddUILessModeVariant ~= 0 then
	function moduleApiTable:PopMenu(switchedFromGamepadInput, skipAnimation, analyticsContext)
		return SettingsHubInstance:PopMenu(switchedFromGamepadInput, skipAnimation, analyticsContext)
	end
end

function moduleApiTable:GetVisibility()
	return SettingsHubInstance.Visible
end

function moduleApiTable:ShowShield()
	SettingsHubInstance:ShowShield()
end

function moduleApiTable:HideShield()
	SettingsHubInstance:HideShield()
end

function moduleApiTable:GetRespawnBehaviour()
	return SettingsHubInstance:GetRespawnBehaviour()
end

function moduleApiTable:CloseReactPage()
	SettingsHubInstance:CloseReactPage()
end

function moduleApiTable:SwitchToReactPage(page, props, willPortal)
	SettingsHubInstance:SwitchToReactPage(page, props, willPortal)
end

if Flags.FFlagAddInviteFriendsIntegration then
	function moduleApiTable:InviteToGame()
		SettingsHubInstance:InviteToGame()
	end
end

moduleApiTable.RespawnBehaviourChangedEvent = SettingsHubInstance.RespawnBehaviourChangedEvent

moduleApiTable.SettingsShowSignal = SettingsHubInstance.SettingsShowSignal

moduleApiTable.CurrentPageSignal = SettingsHubInstance.CurrentPageSignal

moduleApiTable.SettingsShowEvent = Instance.new("BindableEvent")

SettingsHubInstance.SettingsShowSignal:connect(function(open)
	moduleApiTable.SettingsShowEvent:Fire(open)
end)

moduleApiTable.Instance = SettingsHubInstance

return moduleApiTable