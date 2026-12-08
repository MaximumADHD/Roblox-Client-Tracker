--!nonstrict
--!nolint GlobalUsedAsLocal

--[[
		Filename: GameSettings.lua
		Written by: jeditkacheff
		Version 1.1
		Description: Takes care of the Game Settings Tab in Settings Menu
--]]
-------------- SERVICES --------------
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local SoundService = game:GetService("SoundService")
local AnalyticsService = game:GetService("RbxAnalyticsService")
local Settings = UserSettings()
local GameSettings = Settings.GameSettings
local VideoCaptureService = game:GetService("VideoCaptureService")
local UserGameSettings = Settings:GetService("UserGameSettings")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local TextChatService = game:GetService("TextChatService")
local SafetyService = game:GetService("SafetyService")
local ExperienceStateCaptureService = nil
if game:GetEngineFeature("CaptureModeEnabled") then
	ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
end
local isInExperienceUIVREnabled =
	require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled

local locales = nil
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization

locales = Localization.new(LocalizationService.RobloxLocaleId)

local getCamMicPermissions = require(RobloxGui.Modules.Settings.getCamMicPermissions)
local isCamEnabledForUserAndPlace = require(RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace)
local renderSettingsHeader = require(RobloxGui.Modules.Settings.Components.renderSettingsHeader)
local renderSettingsDivider = require(RobloxGui.Modules.Settings.Components.renderSettingsDivider)
local FFlagEnablePioneerIGMSettingsBanner =
	require(RobloxGui.Modules.Settings.Flags.FFlagEnablePioneerIGMSettingsBanner)
local renderMoreSettingsBanner
if FFlagEnablePioneerIGMSettingsBanner then
	local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
	if isPioneerLaunch() then
		renderMoreSettingsBanner = require(RobloxGui.Modules.Settings.Components.renderMoreSettingsBanner)
	end
end
local isPioneerIGMAccountSectionEnabled = require(RobloxGui.Modules.Settings.Flags.isPioneerIGMAccountSectionEnabled)
local CreateAccountSection
if isPioneerIGMAccountSectionEnabled() then
	CreateAccountSection =
		require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.AccountSectionInitializer)
end
local PermissionsProtocol = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol.default
local isVoiceFocused = require(CorePackages.Workspace.Packages.CrossExperience).Utils.isVoiceFocused
local observeIsVoiceFocused = require(CorePackages.Workspace.Packages.CrossExperience).Utils.observeIsVoiceFocused
local cameraDevicePermissionGrantedSignal =
	require(CoreGui.RobloxGui.Modules.Settings.cameraDevicePermissionGrantedSignal)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty = SharedFlags.GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local GetFFlagSelfViewCameraSettings = SharedFlags.GetFFlagSelfViewCameraSettings
local GetFFlagAlwaysShowVRToggle = require(RobloxGui.Modules.Flags.GetFFlagAlwaysShowVRToggle)

local GetFIntDebounceDisconnectButtonDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceDisconnectButtonDelay)
local GetFIntDebounceAIRephraseSettingDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceAIRephraseSettingDelay)
local GetFIntDebounceChatSummariesSettingDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceChatSummariesSettingDelay)
local isTouchDevice = UserInputService.TouchEnabled
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice = SharedFlags.GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local FFlagIEMTabFocusNav = SharedFlags.FFlagIEMTabFocusNav
local FFlagShowAntiHarassmentSettings = game:DefineFastFlag("ShowAntiHarassmentSettings", false)
local GetFFlagEnablePlayerNamesEnabledSetting = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnablePlayerNamesEnabledSetting)
local FFlagUpdatePeopleNamesSettingCopy = require(RobloxGui.Modules.Settings.Flags.FFlagUpdatePeopleNamesSettingCopy)
local FFlagBadgeVisibilitySettingEnabled = SharedFlags.FFlagBadgeVisibilitySettingEnabled
local FFlagHideVoiceChatSelectorForFae = game:DefineFastFlag("HideVoiceChatSelectorForFae_AEGIS2", false)
local FFlagCenterShiftLockOverride = game:DefineFastFlag("CenterShiftLockOverride", true)
local FFlagVoiceChatSelectorReconnectFocus = game:DefineFastFlag("VoiceChatSelectorReconnectFocus2_AEGIS2", false)
local FFlagMicroProfilerReadOnlyInformationLabel = game:DefineFastFlag("MicroProfilerReadOnlyInformationLabel", false)
local FFlagEnableModerateChatRemoteEvent = SharedFlags.FFlagEnableModerateChatRemoteEvent
local FFlagVoiceSelectorAvailableAfterFae = game:DefineFastFlag("VoiceSelectorAvailableAfterFae", false)
local FFlagInGameGraphicsFollowsSavedQuality = game:DefineFastFlag("InGameGraphicsFollowsSavedQuality", false)
local FFlagDifferentiateVoiceSelectorSystemAndUser = game:DefineFastFlag("DifferentiateVoiceSelectorSystemAndUser", false)
local FFlagDeferProgrammaticChange = game:DefineFastFlag("DeferProgrammaticChange", false)
local FFlagRenameVolumeToMainVolume = require(RobloxGui.Modules.Flags.FFlagRenameVolumeToMainVolume)
local FFlagAIRephraseSettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAIRephraseSettingEnabled
local FFlagChatSummariesSettingEnabled = SharedFlags.FFlagChatSummariesSettingEnabled
-- Only meaningful where the dictation mic is actually available.
local isVoiceTypingModeSettingEnabled = SharedFlags.FFlagExpChatDictationVoiceTypingModeSetting
	and (SharedFlags.FFlagExpChatDictation or SharedFlags.FFlagExpChatContinuousDictation)
local FFlagVoiceRewarmTelemetry = SharedFlags.FFlagVoiceRewarmTelemetry
local FFlagDebounceVoiceSelectorIndexChange = game:DefineFastFlag("DebounceVoiceSelectorIndexChange", false)
local FFlagVoiceSelectorIgnoreFailedStateDisconnect = game:DefineFastFlag("VoiceSelectorIgnoreFailedStateDisconnect", false)
local FFlagAddFromUserToIndexChanged = require(RobloxGui.Modules.Settings.Flags.FFlagAddFromUserToIndexChanged)
local FFlagVoiceConnectSelectorUserIntent = game:DefineFastFlag("VoiceConnectSelectorUserIntent", false)
	and FFlagAddFromUserToIndexChanged
local FFlagVoiceConnectSelectorDebounce = game:DefineFastFlag("VoiceConnectSelectorDebounce", false)
local FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider =
	require(RobloxGui.Modules.Settings.Flags.FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider)
local FFlagFriendsCallingCallVolumeSlider =
	require(RobloxGui.Modules.Settings.Flags.FFlagFriendsCallingCallVolumeSlider)
local FriendsCallingService = nil
local GetFriendsCallingStore = nil
local FFlagFriendsCallingDebugTraceLua = false
local logFriendsCallingTelemetry = nil
local TelemetryEvent = nil
local TelemetryEventType = nil
local TelemetrySurface = nil
if FFlagFriendsCallingCallVolumeSlider then
	FriendsCallingService = game:GetService("FriendsCallingService")
	GetFriendsCallingStore = require(CorePackages.Workspace.Packages.FriendsCalling.GetFriendsCallingStore)
	FFlagFriendsCallingDebugTraceLua = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
	logFriendsCallingTelemetry = require(CorePackages.Workspace.Packages.FriendsCalling.logFriendsCallingTelemetry)
	TelemetryEvent = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetryEvent)
	TelemetryEventType = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetryEventType)
	TelemetrySurface = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetrySurface)
end
local FFlagVoiceVolumeControlsFixSliderVisibilityOnEligibleGames =
	game:DefineFastFlag("VoiceVolumeControlsFixSliderVisibilityOnEligibleGames", false)
local FFlagVoiceVolumeControlsDisableInteractionWhenNoMasterVolume =
	game:DefineFastFlag("VoiceVolumeControlsDisableInteractionWhenNoMasterVolume", false)
local FFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry =
	require(CorePackages.Workspace.Packages.VoiceChatCore).Flags.GetFFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry()
local FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast =
	require(RobloxGui.Modules.VoiceChat.Flags.FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast)
local FFlagVoiceVolumeControlsSuppressInExperienceUiForPartyVoice =
	game:DefineFastFlag("VoiceVolumeControlsSuppressInExperienceUiForPartyVoice", false)

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local CrossExpVoiceIXPManager = require(CorePackages.Workspace.Packages.CrossExperienceVoice).IXPManager.default
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial

local GameSettingsConstants = require(RobloxGui.Modules.Settings.Resources.GameSettingsConstants)

local hasPartyVoiceVolume = CrossExpVoiceIXPManager
	and CrossExpVoiceIXPManager.getHasPartyVoiceVolume()

-------------- CONSTANTS --------------
local Constants = require(
	RobloxGui:WaitForChild("Modules"):WaitForChild("InGameMenu"):WaitForChild("Resources"):WaitForChild("Constants")
)

local GRAPHICS_QUALITY_LEVELS = 10

local GRAPHICS_QUALITY_TO_INT = {
	["Enum.SavedQualitySetting.Automatic"] = 0,
	["Enum.SavedQualitySetting.QualityLevel1"] = 1,
	["Enum.SavedQualitySetting.QualityLevel2"] = 2,
	["Enum.SavedQualitySetting.QualityLevel3"] = 3,
	["Enum.SavedQualitySetting.QualityLevel4"] = 4,
	["Enum.SavedQualitySetting.QualityLevel5"] = 5,
	["Enum.SavedQualitySetting.QualityLevel6"] = 6,
	["Enum.SavedQualitySetting.QualityLevel7"] = 7,
	["Enum.SavedQualitySetting.QualityLevel8"] = 8,
	["Enum.SavedQualitySetting.QualityLevel9"] = 9,
	["Enum.SavedQualitySetting.QualityLevel10"] = 10,
}

local VOICE_CHAT_VOLUME_MAX = 2
local VOICE_CHAT_VOLUME_SLIDER_MAX = 10

local function voiceChatVolumeToSlider(volume: number): number
	return math.floor(volume * (VOICE_CHAT_VOLUME_SLIDER_MAX / VOICE_CHAT_VOLUME_MAX) + 0.5)
end

local function voiceChatVolumeFromSlider(sliderValue: number): number
	return sliderValue / (VOICE_CHAT_VOLUME_SLIDER_MAX / VOICE_CHAT_VOLUME_MAX)
end

local PC_CHANGED_PROPS = {
	DevComputerMovementMode = true,
	DevComputerCameraMode = true,
	DevEnableMouseLock = true,
}
local TOUCH_CHANGED_PROPS = {
	DevTouchMovementMode = true,
	DevTouchCameraMode = true,
}
local CAMERA_MODE_VALUE_ENUM = {
	DEFAULT_FOLLOW = "Default (Follow)",
	DEFAULT_CLASSIC = "Default (Classic)",
}

local VOICE_CHAT_DEVICE_TYPE = {
	Input = "Input",
	Output = "Output",
}

local MICROPROFILER_SETTINGS_PRESSED = "MicroprofilerSettingsPressed"

local MOVEMENT_MODE_VALUE_ENUM = {
	DEFAULT_THUMBSTICK = "Default (Dynamic Thumbstick)",
	DEFAULT_KEYBOARD = "Default (Keyboard)",
	TAP_TO_MOVE = "Tap to Move",
	CLICK_TO_MOVE = "Click to Move",
}
local MOVEMENT_MODE_KEYBOARDMOUSE_STRING = "Keyboard + Mouse"
local MOVEMENT_MODE_DYNAMICTHUMBSTICK_STRING = "Dynamic Thumbstick"
local MOVEMENT_MODE_THUMBSTICK_STRING = RobloxTranslator:FormatByKey("Feature.SettingsHub.TouchMovementMode.ClassicThumbstick")

local UNAVAILABLE_TEXT = RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.Unavailable")
local GIVE_FEEDBACK_TEXT = RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.ButtonText")

local PLAYER_NAMES_ENABLED_VALUES = {
	On = 1,
	Off = 2,
}

local function getDefaultCameraMode()
	local isPreferredInputTouch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	if isPreferredInputTouch then
		return CAMERA_MODE_VALUE_ENUM.DEFAULT_FOLLOW
	else
		return CAMERA_MODE_VALUE_ENUM.DEFAULT_CLASSIC
	end
end

local function getDefaultMovementMode()
	local isPreferredInputTouch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	if isPreferredInputTouch then
		return RobloxTranslator:FormatByKey(Constants.MovementModeDynamicThumbstickKey)
	else
		return MOVEMENT_MODE_VALUE_ENUM.DEFAULT_KEYBOARD
	end
end

local function getDefaultSelectToMove()
	local isPreferredInputTouch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	if isPreferredInputTouch then
		return MOVEMENT_MODE_VALUE_ENUM.TAP_TO_MOVE
	else
		return MOVEMENT_MODE_VALUE_ENUM.CLICK_TO_MOVE
	end
end

----------- VIDEO CAMERA ------------

local CAMERA_DEVICE_INDEX_KEY = "CameraDeviceIndex"
local CAMERA_DEVICE_NAMES_KEY = "CameraDeviceNames"
local CAMERA_DEVICE_GUID_KEY = "CameraDeviceGuids"
local CAMERA_DEVICE_SELECTOR_KEY = "CameraDeviceSelector"
local CAMERA_DEVICE_FRAME_KEY = "CameraDeviceFrame"
local CAMERA_DEVICE_INFO_KEY = "CameraDeviceInfo"

------ VOICE CONNECT/DISCONNECT ------

local VOICE_CONNECT_DISCONNECT_SELECTOR_KEY = "VoiceConnectDisconnectSelector"
local VOICE_CONNECT_DISCONNECT_INDEX = { Disconnected = 1, Connected = 2 }

----------- LAYOUT ORDER ------------
local SETTINGS_MENU_LAYOUT_ORDER = GameSettingsConstants.SETTINGS_MENU_LAYOUT_ORDER

-------- CHAT TRANSLATION ----------
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper

local GetFFlagChatTranslationSettingEnabled = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationSettingEnabled)
local GetFStringChatTranslationLayerName = require(RobloxGui.Modules.Flags.GetFStringChatTranslationLayerName)
local GetFFlagChatTranslationHoldoutEnabled = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationHoldoutEnabled)
local GetFFlagChatTranslationWaitForIXP = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationWaitForIXP)
local GetFFlagChatTranslationForceSetting = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationForceSetting)
local GetFFlagChatTranslationNewDefaults = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationNewDefaults)

local ChatTranslationSettingsMoved = game:GetEngineFeature("TextChatServiceSettingsSaved")
local CreateChatTranslationOptionsWithChatLanguageSwitcher = require(
	RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ChatTranslationOptionsWithChatLanguageSwitcherInitializer
)

local GameBasicSettingsFramerateCap = game:GetEngineFeature("GameBasicSettingsFramerateCap")
local RUUserScalePreferenceAPI = game:GetEngineFeature("RUUserScalePreferenceAPI")
local FFlagUIScaleEngineOptions = SharedFlags.FFlagUIScaleEngineOptions
local UIScaleOptions = require(CorePackages.Workspace.Packages.Responsive).UIScaleOptions

-- Indices of the UI Scale mode selector options.
local UI_SCALE_MODE_AUTO = 1
local UI_SCALE_MODE_MANUAL = 2

local FFlagFramerateCapIOSOptions = game:DefineFastFlag("FramerateCapIOSOptions", false)

----------- UTILITIES --------------
local utility = require(RobloxGui.Modules.Settings.Utility)

local CoreUtility = require(RobloxGui.Modules.CoreUtility)

local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
local GetHasGuiHidingPermission = require(RobloxGui.Modules.Common.GetHasGuiHidingPermission)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local Cryo = require(CorePackages.Packages.Cryo)
local GfxReset = require(script.Parent.Parent.GfxReset)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local throttle = require(CoreGui.RobloxGui.Modules.Settings.Pages.ShareGame.ThrottleFunctionCall)
local debounce = require(RobloxGui.Modules.Chrome.ChromeShared.Utility.debounce)
local SavedQualityFollower = require(RobloxGui.Modules.Settings.Pages.SavedQualityFollower)
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local Signals = require(CorePackages.Packages.Signals)
local migrationLookup = BuilderIcons.Migration

------------ Variables -------------------
RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")
RobloxGui:WaitForChild("Modules"):WaitForChild("Settings"):WaitForChild("SettingsHub")
local isTenFootInterface = require(RobloxGui.Modules.TenFootInterface):IsEnabled()
local PageInstance = nil
local LocalPlayer = Players.LocalPlayer
local platform = UserInputService:GetPlatform()
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local VoiceChatServiceManager = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceVolumeControlsEligibility =
	require(CorePackages.Workspace.Packages.VoiceChatCore).VoiceVolumeControlsEligibility
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local CrossExperienceVoiceManager = CrossExperienceVoice.CrossExperienceVoiceManager.default

local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies

local VideoPromptSystemDefault = RobloxTranslator:FormatByKey("Feature.SettingsHub.Video.SystemDefault")
local VideoPromptVideoCamera = RobloxTranslator:FormatByKey("Feature.SettingsHub.Video.VideoCamera")

local log = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
game:DefineFastInt("RomarkStartWithGraphicQualityLevel", -1)
local FIntRomarkStartWithGraphicQualityLevel = game:GetFastInt("RomarkStartWithGraphicQualityLevel")

local canUseMicroProfiler = not CachedPolicyService:IsSubjectToChinaPolicies()

local isDesktopClient = (platform == Enum.Platform.Windows)
	or (platform == Enum.Platform.OSX)
	or (platform == Enum.Platform.UWP)
local isMobileClient = (platform == Enum.Platform.IOS) or (platform == Enum.Platform.Android)
local UseMicroProfiler = if isInExperienceUIVREnabled
	then ((isMobileClient or isDesktopClient or isSpatial()) and canUseMicroProfiler)
	else ((isMobileClient or isDesktopClient) and canUseMicroProfiler)

local GetFIntVoiceChatDeviceChangeDebounceDelay =
	require(RobloxGui.Modules.Flags.GetFIntVoiceChatDeviceChangeDebounceDelay)
local GetFFlagVoiceChatUILogging = require(RobloxGui.Modules.Flags.GetFFlagVoiceChatUILogging)
local VoiceConstants = require(RobloxGui.Modules.VoiceChat.Constants)
local GetFFlagEnableUniveralVoiceToasts = require(RobloxGui.Modules.Flags.GetFFlagEnableUniveralVoiceToasts)
local GetFFlagEnableExplicitSettingsChangeAnalytics =
	require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableExplicitSettingsChangeAnalytics)
local GetFFlagFixCyclicFullscreenIndexEvent =
	require(RobloxGui.Modules.Settings.Flags.GetFFlagFixCyclicFullscreenIndexEvent)
local FFlagDisableFeedbackSoothsayerCheck = game:DefineFastFlag("DisableFeedbackSoothsayerCheck", false)
local FFlagUserShowGuiHideToggles = game:DefineFastFlag("UserShowGuiHideToggles", false)
local FFlagUserFreecamGuiDestabilization = game:DefineFastFlag("UserFreecamGuiDestabilization", false)
local FFlagFixDeveloperConsoleButtonSizeAndPositioning =
	game:DefineFastFlag("FixDeveloperConsoleButtonSizeAndPositioning", false)
local FFlagEnableTFFeedbackModeEntryCheck = game:DefineFastFlag("EnableTFFeedbackModeEntryCheck", false)
local FFlagFeedbackEntryPointButtonSizeAdjustment =
	game:DefineFastFlag("FeedbackEntryPointButtonSizeAdjustment2", false)
local FFlagFeedbackEntryPointImprovedStrictnessCheck =
	game:DefineFastFlag("FeedbackEntryPointImprovedStrictnessCheck", false)
local GetFFlagEnableLocalesForExperienceLanguageSwitcher = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableLocalesForExperienceLanguageSwitcher)
local GetFFlagLazyInitiateExperienceLanguageSwitcher = require(RobloxGui.Modules.Settings.Flags.GetFFlagLazyInitiateExperienceLanguageSwitcher)
local CreateExperienceLanguageSwitcher = require(
	RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ExperienceLanguageSwitcherInitializer
)

local CreatePlayerChoiceTranslationOptions = require(
	RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.PlayerChoiceTranslationSettingInitializer
)

local FFlagUpdateVisibilitySettingsCopy = game:DefineFastFlag("UpdateVisibilitySettingsCopy", false)
local FFlagExpChatDebounceRephraseIndexSelection = game:DefineFastFlag("ExpChatDebounceRephraseIndexSelection", false)
local FFlagEraseFPSFromDefaultSetting = game:DefineFastFlag("EraseFPSFromDefaultSetting", false)

local function reportSettingsChangeForAnalytics(fieldName, oldValue, newValue, extraData)
	if
		not GetFFlagEnableExplicitSettingsChangeAnalytics()
		or oldValue == newValue
		or oldValue == nil
		or newValue == nil
	then
		return
	end

	local stringTable = {
		universe_id = tostring(game.GameId),
		name = fieldName,
		old_value = tostring(oldValue),
		new_value = tostring(newValue),
		has_touch = UserInputService.TouchEnabled,
		has_mouse = UserInputService.MouseEnabled,
		has_gamepad = UserInputService.GamepadEnabled,
	}
	if extraData then
		stringTable = Cryo.Dictionary.join(stringTable, extraData)
	end

	AnalyticsService:SetRBXEventStream(
		Constants.AnalyticsTargetName,
		Constants.AnalyticsInGameMenuName,
		Constants.AnalyticsExplicitSettingsChangeName,
		stringTable
	)
end

local function reportSettingsForAnalytics()
	local stringTable = {}
	local isTouchInput = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	if isTouchInput then
		stringTable["camera_mode_touch"] = tostring(GameSettings.TouchCameraMovementMode)
	else
		stringTable["camera_mode_desktop"] = tostring(GameSettings.ComputerCameraMovementMode)
	end

	if isTouchInput then
		stringTable["movement_mode_touch"] = tostring(GameSettings.TouchMovementMode)
	else
		stringTable["movement_mode_desktop"] = tostring(GameSettings.ComputerMovementMode)
	end

	if UserInputService.MouseEnabled then
		stringTable["shift_lock_enabled"] = tostring(GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch)
	end

	if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
		local sensitivity = GameSettings.GamepadCameraSensitivity
		local formattedSensitivity = tonumber(string.format("%.2f", sensitivity))
		stringTable["camera_sensitivity_gamepad"] = tostring(formattedSensitivity)
	end
	if UserInputService.MouseEnabled then
		local sensitivity = GameSettings.MouseSensitivityFirstPerson.X
		local formattedSensitivity = tonumber(string.format("%.2f", sensitivity))
		stringTable["camera_sensitivity_mouse"] = tostring(formattedSensitivity)
	end

	stringTable["camera_y_inverted"] = tostring(GameSettings.CameraYInverted)
	stringTable["show_performance_stats"] = tostring(GameSettings.PerformanceStatsVisible)
	stringTable["volume"] = tostring(math.floor((GameSettings.MasterVolume * 10) + 0.5))
	if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
		stringTable["voice_chat_volume"] = tostring(voiceChatVolumeToSlider(GameSettings.VoiceChatVolume))
	end
	stringTable["gfx_quality_level"] = tostring(settings().Rendering.QualityLevel)
	if GameBasicSettingsFramerateCap then
		stringTable["framerate_cap"] = tostring(GameSettings.FramerateCap)
	end

	stringTable["fullscreen_enabled"] = tostring(GameSettings:InFullScreen())
	stringTable["microprofiler_enabled"] = tostring(GameSettings.OnScreenProfilerEnabled)
	stringTable["microprofiler_webserver_enabled"] = tostring(GameSettings.MicroProfilerWebServerEnabled)

	stringTable["reduced_motion"] = tostring(GameSettings.ReducedMotion)
	stringTable["preferred_transparency"] = tostring(GameSettings.PreferredTransparency)
	stringTable["preferred_text_size"] = tostring(GameSettings.PreferredTextSize)
	stringTable["ui_navigation_key_bind_enabled"] = tostring(GameSettings.UiNavigationKeyBindEnabled)

	stringTable["universeid"] = tostring(game.GameId)
	if GetFFlagEnablePlayerNamesEnabledSetting() then
		stringTable["player_names_enabled"] = tostring(GameSettings.PlayerNamesEnabled)
	end
	AnalyticsService:SetRBXEventStream(
		Constants.AnalyticsTargetName,
		Constants.AnalyticsInGameMenuName,
		Constants.AnalyticsSettingsChangeName,
		stringTable
	)
end

--------------- FLAGS ----------------
game:DefineFastInt("V1MenuLanguageSelectionFeaturePerMillageRollout", 0)
game:DefineFastString("V1MenuLanguageSelectionFeatureForcedUserIds", "")
local FFlagIGMEnableGFXReset = game:DefineFastFlag("IGMEnableGFXReset", false)

----------- CLASS DECLARATION --------------

local function getLastValueChangerFrame(this)

	local maxLayoutOrder = nil
	local LastValueChangerFrame = nil
	for _, row in pairs(this:GetRows()) do
		local SelectionFrame = row.SelectionFrame

		if not maxLayoutOrder or SelectionFrame.LayoutOrder >= maxLayoutOrder then
			maxLayoutOrder = SelectionFrame.LayoutOrder
			LastValueChangerFrame = this:getValueChangerFrame(row.ValueChanger)
		end
	end

	return LastValueChangerFrame
end

local function getFirstValueChangerFrame(this)
	if not FFlagIEMTabFocusNav then
		return
	end

	local minLayoutOrder = nil
	local firstValueChangerFrame = nil
	for _, row in pairs(this:GetRows()) do
		local SelectionFrame = row.SelectionFrame

		if not minLayoutOrder or SelectionFrame.LayoutOrder < minLayoutOrder then
			minLayoutOrder = SelectionFrame.LayoutOrder
			firstValueChangerFrame = this:getValueChangerFrame(row.ValueChanger)
		end
	end

	return firstValueChangerFrame
end

local function Initialize()
	if FFlagIGMEnableGFXReset then
		GfxReset.RunGfxReset()
	end

	local settingsPageFactory = require(RobloxGui.Modules.Settings.SettingsPageFactory)
	local this = settingsPageFactory:CreateNewPage()
	if GetFFlagLazyInitiateExperienceLanguageSwitcher() then
		this.LanguageSwitcherInitialized = false
	end

	local allSettingsCreated = false
	local settingsDisabledInVR = {}
	local function onVRSettingsReady()
		local vrEnabled = VRService.VREnabled
		for settingFrame, _ in pairs(settingsDisabledInVR) do
			settingFrame.Visible = not vrEnabled
		end
	end

	local function onVREnabled()
		if VRService.VREnabled and allSettingsCreated then
			--Only call this if all settings have been created.
			--If they aren't ready by the time VR is enabled, this
			--will be called later when they are.
			onVRSettingsReady()
		end
	end
	VRService:GetPropertyChangedSignal("VREnabled"):connect(onVREnabled)
	onVREnabled()

	----------- FUNCTIONS ---------------
	local function createGraphicsOptions()
		------------------ Fullscreen Selection GUI Setup ------------------
		local fullScreenInit = 1
		if not GameSettings:InFullScreen() then
			fullScreenInit = 2
		end

		this.FullscreenFrame, this.FullscreenLabel, this.FullscreenEnabler =
			utility:AddNewRow(this, "Fullscreen", "Selector", { "On", "Off" }, fullScreenInit)
		this.FullscreenFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["FullScreenFrame"]

		settingsDisabledInVR[this.FullscreenFrame] = true

		this.FullscreenEnabler.IndexChanged:connect(function(newIndex)
			local wasFullscreen = GameSettings:InFullScreen()
			if newIndex == 1 then
				if not GameSettings:InFullScreen() then
					GuiService:ToggleFullscreen()
					if GetFFlagFixCyclicFullscreenIndexEvent() then
						if this.FullscreenEnabler.GetSelectedIndex() ~= 1 then
							this.FullscreenEnabler:SetSelectionIndex(1)
						end
					else
						this.FullscreenEnabler:SetSelectionIndex(1)
					end
				end
			elseif newIndex == 2 then
				if GameSettings:InFullScreen() then
					GuiService:ToggleFullscreen()
					if GetFFlagFixCyclicFullscreenIndexEvent() then
						if this.FullscreenEnabler.GetSelectedIndex() ~= 2 then
							this.FullscreenEnabler:SetSelectionIndex(2)
						end
					else
						this.FullscreenEnabler:SetSelectionIndex(2)
					end
				end
			end
			spawn(function() --fullscreen setting takes a frame to update so need to wait before reporting
				if GetFFlagEnableExplicitSettingsChangeAnalytics() then
					reportSettingsChangeForAnalytics("fullscreen_enabled", wasFullscreen, GameSettings:InFullScreen())
				end
				reportSettingsForAnalytics()
			end)
		end)

		GameSettings.FullscreenChanged:connect(function(isFullScreen)
			if isFullScreen then
				if this.FullscreenEnabler:GetSelectedIndex() ~= 1 then
					this.FullscreenEnabler:SetSelectionIndex(1)
				end
			else
				if this.FullscreenEnabler:GetSelectedIndex() ~= 2 then
					this.FullscreenEnabler:SetSelectionIndex(2)
				end
			end

			AnalyticsService:SetRBXEventStream(
				Constants.AnalyticsTargetName,
				Constants.AnalyticsInGameMenuName,
				Constants.AnalyticsFullscreenModeName,
				{
					enabled = isFullScreen,
				}
			)
		end)

		------------------ Gfx Enabler Selection GUI Setup ------------------
		local graphicsEnablerStart = 1

		if GameSettings.SavedQualityLevel ~= Enum.SavedQualitySetting.Automatic then
			graphicsEnablerStart = 2
		end

		this.GraphicsEnablerFrame, this.GraphicsEnablerLabel, this.GraphicsQualityEnabler =
			utility:AddNewRow(this, "Graphics Mode", "Selector", { "Automatic", "Manual" }, graphicsEnablerStart)
		this.GraphicsEnablerFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["GraphicsEnablerFrame"]

		------------------ Gfx Slider GUI Setup  ------------------

		this.GraphicsQualityFrame, this.GraphicsQualityLabel, this.GraphicsQualitySlider =
			utility:AddNewRow(this, "Graphics Quality", "Slider", GRAPHICS_QUALITY_LEVELS, 1)

		this.GraphicsQualityFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["GraphicsQualityFrame"]
		this.GraphicsQualitySlider:SetMinStep(1)

		------------------ FPS Cap GUI Setup  ------------------
		if GameBasicSettingsFramerateCap then
			-- VR is uncapped
			if not VRService.VREnabled then
				local framerateCapOptions = Constants.FramerateCaps
				if FFlagFramerateCapIOSOptions and platform == Enum.Platform.IOS then
					framerateCapOptions = Constants.FramerateCapsIOS
				end

				local framerateCaps = table.clone(framerateCapOptions)
				local framerateCapsToText = {
					if FFlagEraseFPSFromDefaultSetting
						then RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.Default")
						else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.FramerateCapDefaultEntry", {
							Frames = GameSettings:GetDefaultFramerateCap(),
						}),
				}

				for _, framerate in framerateCaps do
					table.insert(
						framerateCapsToText,
						RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.FramerateEntry", {
							Frames = framerate,
						})
					)
				end

				table.insert(framerateCaps, 1, -1)

				-- `task.defer` being used because DropDown requires the hub to be set,
				-- but that isn't done until a later call.
				task.defer(function()
					this.FramerateCapFrame, this.FramerateCapLabel, this.FramerateCapMode = utility:AddNewRow(
						this,
						RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MaximumFramerate"),
						"DropDown",
						framerateCapsToText,
						-- Fall back to Default (index 1) when the saved cap isn't offered on
						-- this platform, instead of leaving the row unselected.
						if FFlagFramerateCapIOSOptions
							then table.find(framerateCaps, GameSettings.FramerateCap) or 1
							else table.find(framerateCaps, GameSettings.FramerateCap),
						nil,
						RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MaximumFramerate.Description")
					)
					this.FramerateCapFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FramerateCap

					this.FramerateCapMode.IndexChanged:Connect(function(newIndex)
						local oldValue = GameSettings.FramerateCap
						GameSettings.FramerateCap = framerateCaps[newIndex]

						if GetFFlagEnableExplicitSettingsChangeAnalytics() then
							reportSettingsChangeForAnalytics("framerate_cap", oldValue, GameSettings.FramerateCap)
						end

						reportSettingsForAnalytics()
					end)
				end)
			end
		end

		------------------------------------------------------
		------------------------- Connection Setup ----------------------------
		settings().Rendering.EnableFRM = true

		local savedQualityFollower = if FFlagInGameGraphicsFollowsSavedQuality
			then SavedQualityFollower.new(this.GraphicsQualityEnabler, this.GraphicsQualitySlider)
			else nil

		function SetGraphicsQuality(newValue, automaticSettingAllowed)
			if FFlagInGameGraphicsFollowsSavedQuality and savedQualityFollower:isShowing() then
				return
			end
			if FFlagIGMEnableGFXReset then
				local override, overrideValue = GfxReset.TemporaryOverride(newValue)
				if override then
					settings().Rendering.QualityLevel = overrideValue
					return
				end
			end

			local percentage = newValue / GRAPHICS_QUALITY_LEVELS
			local newQualityLevel = math.floor((settings().Rendering:GetMaxQualityLevel() - 1) * percentage)
			if newQualityLevel == 20 then
				newQualityLevel = 21
			elseif newValue == 1 then
				newQualityLevel = 1
			elseif newValue < 1 and not automaticSettingAllowed then
				newValue = 1
				newQualityLevel = 1
			elseif newQualityLevel > settings().Rendering:GetMaxQualityLevel() then
				newQualityLevel = settings().Rendering:GetMaxQualityLevel() - 1
			end

			GameSettings.SavedQualityLevel = newValue
			settings().Rendering.QualityLevel = newQualityLevel
		end

		local function setGraphicsToAuto()
			this.GraphicsQualitySlider:SetZIndex(1)
			this.GraphicsQualityLabel.ZIndex = 1
			this.GraphicsQualitySlider:SetInteractable(false)

			SetGraphicsQuality(Enum.QualityLevel.Automatic.Value, true)
		end

		local function setGraphicsToManual(level)
			this.GraphicsQualitySlider:SetZIndex(2)
			this.GraphicsQualityLabel.ZIndex = 2
			this.GraphicsQualitySlider:SetInteractable(true)

			-- need to force the quality change if slider is already at this position
			if this.GraphicsQualitySlider:GetValue() == level then
				SetGraphicsQuality(level)
			else
				this.GraphicsQualitySlider:SetValue(level)
			end
		end

		local initializedGfxLvl = false
		this.GraphicsQualitySlider.ValueChanged:connect(function(newValue)
			SetGraphicsQuality(newValue)
			if initializedGfxLvl == true and not (FFlagInGameGraphicsFollowsSavedQuality and savedQualityFollower:isShowing()) then
				reportSettingsForAnalytics()
			end
			initializedGfxLvl = true
		end)

		this.GraphicsQualityEnabler.IndexChanged:connect(function(newIndex)
			local GFX_MODES = {
				Automatic = { Name = "Automatic", Value = 1 },
				Manual = { Name = "Manual", Value = 2 },
			}
			local gfx_mode_old_val = GFX_MODES.Automatic.Name
			local gfx_mode_new_val = GFX_MODES.Manual.Name
			if newIndex == GFX_MODES.Automatic.Value then
				gfx_mode_old_val = GFX_MODES.Manual.Name
				gfx_mode_new_val = GFX_MODES.Automatic.Name
				setGraphicsToAuto()
			elseif newIndex == GFX_MODES.Manual.Value then
				setGraphicsToManual(this.GraphicsQualitySlider:GetValue())
			end
			if not (FFlagInGameGraphicsFollowsSavedQuality and savedQualityFollower:isShowing()) then
				reportSettingsForAnalytics()
				reportSettingsChangeForAnalytics("gfx_mode", gfx_mode_old_val, gfx_mode_new_val)
			end
		end)

		game.GraphicsQualityChangeRequest:Connect(function(isIncrease)
			--	was using settings().Rendering.Quality level, which was wrongly saying it was automatic.
			if GameSettings.SavedQualityLevel ~= Enum.SavedQualitySetting.Automatic then
				local currentGraphicsSliderValue = this.GraphicsQualitySlider:GetValue()
				if isIncrease then
					currentGraphicsSliderValue = currentGraphicsSliderValue + 1
				else
					currentGraphicsSliderValue = currentGraphicsSliderValue - 1
				end

				this.GraphicsQualitySlider:SetValue(currentGraphicsSliderValue)
			end
		end)

		if FIntRomarkStartWithGraphicQualityLevel >= 0 then
			if FIntRomarkStartWithGraphicQualityLevel == 0 then
				this.GraphicsQualityEnabler:SetSelectionIndex(1)
				setGraphicsToAuto()
			else
				this.GraphicsQualityEnabler:SetSelectionIndex(2)
				setGraphicsToManual(FIntRomarkStartWithGraphicQualityLevel)
			end
		elseif GameSettings.SavedQualityLevel == Enum.SavedQualitySetting.Automatic then
			this.GraphicsQualitySlider:SetValue(5)
			setGraphicsToAuto()
		else
			local graphicsLevel = tostring(GameSettings.SavedQualityLevel)
			if GRAPHICS_QUALITY_TO_INT[graphicsLevel] then
				graphicsLevel = GRAPHICS_QUALITY_TO_INT[graphicsLevel]
			else
				graphicsLevel = GRAPHICS_QUALITY_LEVELS
			end
			SetGraphicsQuality(graphicsLevel)
			spawn(function()
				this.GraphicsQualitySlider:SetValue(graphicsLevel)
			end)
		end

		-- Another writer, such as Studio's Device Simulator, can change the saved quality while the menu exists. Play
		-- quality is that writer's to set, so the controls only follow. Connected after the setup above, which writes the
		-- saved quality itself.
		if FFlagInGameGraphicsFollowsSavedQuality then
			GameSettings:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function()
				savedQualityFollower:show(GameSettings.SavedQualityLevel)
			end)
		end
	end -- of createGraphicsOptions

	local function createReducedMotionOptions()
		local startIndex = 2
		if GameSettings.ReducedMotion then
			startIndex = 1
		end

		local reducedMotionLabel = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.ReducedMotion")
		local reducedMotionDescription = RobloxTranslator:FormatByKey("Feature.Accessibility.Description.ReducedMotion")
		local onLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
		local offLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

		this.ReducedMotionFrame, this.ReducedMotionLabel, this.ReducedMotionMode = utility:AddNewRow(
			this,
			reducedMotionLabel,
			"Selector",
			{ onLabel, offLabel },
			startIndex,
			nil,
			reducedMotionDescription
		)
		this.ReducedMotionFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["ReducedMotionFrame"]

		this.ReducedMotionMode.IndexChanged:connect(function(newIndex)
			local oldValue = GameSettings.ReducedMotion
			GameSettings.ReducedMotion = newIndex == 1

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics("reduced_motion", oldValue, GameSettings.ReducedMotion)
			end
			reportSettingsForAnalytics()
		end)
	end

	local function createPlayerNamesEnabledOptions()
		local playerNamesEnabledLabel = if FFlagUpdateVisibilitySettingsCopy
			then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeoplesNames")
			elseif FFlagUpdatePeopleNamesSettingCopy
			then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeopleNames")
			else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PlayerNames")
		local playerNamesEnabledDescription = if FFlagUpdatePeopleNamesSettingCopy then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeopleNames.Description") else nil

		local function GetPlayerNamesEnabledStartIndex()
			if GameSettings.PlayerNamesEnabled then
				return PLAYER_NAMES_ENABLED_VALUES.On
			else
				return PLAYER_NAMES_ENABLED_VALUES.Off
			end
		end

		local startIndex = GetPlayerNamesEnabledStartIndex()

		local onLabel = if FFlagUpdateVisibilitySettingsCopy then
			RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Show") else RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
		local offLabel = if FFlagUpdateVisibilitySettingsCopy then
			RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Hide") else RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

		this.PlayerNamesEnabledFrame, this.playerNamesEnabledLabel, this.playerNamesEnabledMode = utility:AddNewRow(this, playerNamesEnabledLabel, "Selector", { onLabel, offLabel }, startIndex, nil, playerNamesEnabledDescription)

		this.PlayerNamesEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PlayerNamesEnabledFrame

		this.playerNamesEnabledMode.IndexChanged:connect(function(newIndex)
			local oldValue = GameSettings.PlayerNamesEnabled
			GameSettings.PlayerNamesEnabled = newIndex == PLAYER_NAMES_ENABLED_VALUES.On

			reportSettingsChangeForAnalytics("player_names_enabled", oldValue, GameSettings.PlayerNamesEnabled)
			reportSettingsForAnalytics()
		end)
	end

	local function createPreferredTransparencyOptions()
		local startValue = 10 - math.clamp(math.floor(GameSettings.PreferredTransparency * 10 + 0.5), 0, 10)

		local preferredTransparencyLabel =
			RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.PreferredTransparency")
		local preferredTransparencyDescription =
			RobloxTranslator:FormatByKey("Feature.Accessibility.Description.PreferredTransparency")
		local preferredTransparencyLeftLabel =
			RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTransparency.Transparent")
		local preferredTransparencyRightLabel =
			RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTransparency.Opaque")

		this.PreferredTransparencyFrame, this.PreferredTransparencyLabel, this.PreferredTransparencySlider =
			utility:AddNewRow(
				this,
				preferredTransparencyLabel,
				"Slider",
				10,
				startValue,
				nil,
				preferredTransparencyDescription,
				preferredTransparencyLeftLabel,
				preferredTransparencyRightLabel
			)
		this.PreferredTransparencyFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["PreferredTransparencyFrame"]

		this.PreferredTransparencySlider.ValueChanged:connect(function(newValue)
			newValue = (10 - math.clamp(math.floor(newValue), 0, 10)) / 10
			local oldValue = GameSettings.PreferredTransparency
			GameSettings.PreferredTransparency = newValue

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics("preferred_transparency", oldValue, GameSettings.PreferredTransparency)
			end
			reportSettingsForAnalytics()
		end)
	end

	local function createPreferredTextSizeOptions()
		local items = Enum.PreferredTextSize:GetEnumItems()
		local startValue = GameSettings.PreferredTextSize.Value - 1

		local preferredTextSizeLabel = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.PreferredTextSize")
		local preferredTextSizeDescription =
			RobloxTranslator:FormatByKey("Feature.Accessibility.Description.PreferredTextSize")
		local preferredTextSizeLeftLabel =
			RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTextSize.Default")
		local preferredTextSizeRightLabel =
			RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTextSize.Largest")

		this.PreferredTextSizeFrame, this.PreferredTextSizeLabel, this.PreferredTextSizeSlider = utility:AddNewRow(
			this,
			preferredTextSizeLabel,
			"Slider",
			3,
			startValue,
			nil,
			preferredTextSizeDescription,
			preferredTextSizeLeftLabel,
			preferredTextSizeRightLabel
		)
		this.PreferredTextSizeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["PreferredTextSizeFrame"]

		this.PreferredTextSizeSlider.ValueChanged:connect(function(newValue)
			local oldValue = GameSettings.PreferredTextSize
			GameSettings.PreferredTextSize = items[newValue + 1]
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics("preferred_text_size", oldValue, GameSettings.PreferredTextSize)
			end
			reportSettingsForAnalytics()
		end)
	end

	local lastUIScaleMinHundredths = nil
	local lastUIScaleMaxHundredths = nil

	local function createUIScaleOptionsImpl()
		local autoHundredths = GuiService:GetAutoUIScaleHundredths()
		local dpr = GuiService:GetRawScreenScale()
		local camera = workspace.CurrentCamera
		if not camera then
			return
		end
		local viewportH = camera.ViewportSize.Y
		-- physH = viewportH * DPR * appliedScale recovers the physical framebuffer height.
		-- GetEffectiveUIScaleHundredths returns the actual applied scale, not the stored preference,
		-- so physH stays correct when the viewport is too small and C++ falls back to auto.
		local physH = viewportH * dpr * GuiService:GetEffectiveUIScaleHundredths() / 100

		-- Min: 1/DPR equivalent (ensures DPR * finalScale >= 1), ceil to nearest 0.25 step
		-- Max: physH / (540 * DPR), floor to nearest 0.25 step (keeps logical viewport >= 540px)
		local minHundredths = math.ceil(100 / dpr / 25) * 25
		local maxHundredths = math.floor(physH / (540 * dpr) * 4) / 4 * 100
		local NUM_STEPS = math.round((maxHundredths - minHundredths) / 25)

		if NUM_STEPS <= 0 then
			-- Viewport too small for any valid manual range; C++ already applies auto scale.
			-- Do not clear the stored preference so it restores when the viewport grows back.
			lastUIScaleMinHundredths = nil
			lastUIScaleMaxHundredths = nil
			if this.UIScaleModeFrame then
				this.UIScaleModeFrame:Destroy()
				this.UIScaleModeFrame = nil
			end
			if this.UIScaleFrame then
				this.UIScaleFrame:Destroy()
				this.UIScaleFrame = nil
			end
			return
		end

		-- Skip the rebuild if the physical range hasn't actually changed. Dragging the slider
		-- calls SetUIScaleMultiplier, which changes Camera.ViewportSize and re-fires the viewport
		-- listener that calls this function; physH is invariant to appliedScale (see the comment
		-- above), so min/max stay the same during a drag and this avoids destroying the slider the
		-- user is actively dragging. Keyed on (min, max) rather than step count, since two different
		-- viewport/DPR combinations can produce the same step count with different endpoints.
		if this.UIScaleModeFrame
			and minHundredths == lastUIScaleMinHundredths
			and maxHundredths == lastUIScaleMaxHundredths
		then
			return
		end
		lastUIScaleMinHundredths = minHundredths
		lastUIScaleMaxHundredths = maxHundredths

		if this.UIScaleModeFrame then
			this.UIScaleModeFrame:Destroy()
			this.UIScaleModeFrame = nil
		end
		if this.UIScaleFrame then
			this.UIScaleFrame:Destroy()
			this.UIScaleFrame = nil
		end

		local function indexToHundredths(i) return minHundredths + i * 25 end
		local function hundredthsToIndex(h)
			return math.clamp(math.round((h - minHundredths) / 25), 0, NUM_STEPS)
		end

		local saved = UserGameSettings.UIScaleMultiplierHundredths
		local isCustom = saved ~= 0
		local startMode = if isCustom then 2 else 1
		local startSlider = if isCustom then hundredthsToIndex(saved) else 0

		local localization = {
			modeTitle = "CoreScripts.InGameMenu.GameSettings.UIScaleMode",
			modeAuto = "CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto",
			modeManual = "CoreScripts.InGameMenu.GameSettings.UIScaleModeManual",
			sliderTitle = "CoreScripts.InGameMenu.GameSettings.UIScale",
			smallest = "CoreScripts.InGameMenu.GameSettings.UIScaleSmallest",
			largest = "CoreScripts.InGameMenu.GameSettings.UIScaleLargest",
		}

		this.UIScaleModeFrame, this.UIScaleModeLabel, this.UIScaleModeSelector = utility:AddNewRow(
			this,
			locales:Format(localization.modeTitle),
			"Selector",
			{ locales:Format(localization.modeAuto), locales:Format(localization.modeManual) },
			startMode
		)
		this.UIScaleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["UIScaleModeFrame"]

		this.UIScaleFrame, this.UIScaleLabel, this.UIScaleSlider = utility:AddNewRow(
			this,
			locales:Format(localization.sliderTitle),
			"Slider",
			NUM_STEPS,
			startSlider,
			nil,
			nil,
			locales:Format(localization.smallest),
			locales:Format(localization.largest)
		)
		this.UIScaleFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["UIScaleFrame"]
		this.UIScaleFrame.Visible = isCustom

		-- Do not call SetUIScaleMultiplier here: the engine already applies the correct
		-- effective scale on its own (clamped for the current viewport, without touching
		-- the stored preference). Calling it here would persist the display-clamped value
		-- and destroy the user's original preference on the next viewport change.

		this.UIScaleModeSelector.IndexChanged:connect(function(newIndex)
			local nowManual = newIndex == 2
			this.UIScaleFrame.Visible = nowManual
			if nowManual then
				-- Snap to the nearest 0.25 step from the current auto scale on first switch to Manual
				local snapped = math.clamp(
					math.round(autoHundredths / 25) * 25,
					minHundredths, indexToHundredths(NUM_STEPS))
				this.UIScaleSlider:SetValue(hundredthsToIndex(snapped))
				GuiService:SetUIScaleMultiplier(snapped)
				reportSettingsChangeForAnalytics("ui_scale_mode", "auto", "manual")
			else
				GuiService:SetUIScaleMultiplier(0)
				reportSettingsChangeForAnalytics("ui_scale_mode", "manual", "auto")
			end
			reportSettingsForAnalytics()
		end)

		this.UIScaleSlider.ValueChanged:connect(function(newIndex)
			local oldValue = UserGameSettings.UIScaleMultiplierHundredths
			local newHundredths = indexToHundredths(newIndex)
			GuiService:SetUIScaleMultiplier(newHundredths)
			reportSettingsChangeForAnalytics("ui_scale_value", oldValue, newHundredths)
			reportSettingsForAnalytics()
		end)
	end

	-- The engine-side GuiService/UserGameSettings APIs used above require a matching game-engine
	-- build. If FFlagRUUserScalePreference is enabled on a client where lua-apps has landed ahead
	-- of that engine change, calling these raises "not a valid member" — pcall contains the failure
	-- to just skipping the UI Scale rows, instead of aborting the rest of Initialize()/
	-- OpenSettingsPage() (which would also break unrelated rows and device listeners).
	local function createUIScaleOptions()
		local ok, err = pcall(createUIScaleOptionsImpl)
		if not ok then
			warn("createUIScaleOptions failed: " .. tostring(err))
		end
	end

	local shownUIScaleOptions = nil
	local updatingUIScaleControls = false

	local function getUIScaleModeIndex(options)
		return if options.savedHundredths ~= 0 then UI_SCALE_MODE_MANUAL else UI_SCALE_MODE_AUTO
	end

	local function refreshUIScaleRows()
		local latestUIScaleOptions = UIScaleOptions.get(GuiService)
		-- No rows when the engine has no GetUIScaleOptions (see UIScaleOptions.get).
		if not this.UIScaleModeFrame or not latestUIScaleOptions then
			return
		end
		if shownUIScaleOptions and UIScaleOptions.equal(latestUIScaleOptions, shownUIScaleOptions) then
			return
		end
		shownUIScaleOptions = latestUIScaleOptions
		local modeIndex = getUIScaleModeIndex(latestUIScaleOptions)
		local isManual = modeIndex == UI_SCALE_MODE_MANUAL
		local selectedIndex = latestUIScaleOptions.selectedIndex
		updatingUIScaleControls = true
		this.UIScaleFrame.Visible = isManual
		if this.UIScaleModeSelector:GetSelectedIndex() ~= modeIndex then
			this.UIScaleModeSelector:SetSelectionIndex(modeIndex)
		end
		this.UIScaleSlider:SetEnabledSteps(latestUIScaleOptions.enabled)
		this.UIScaleSlider:SetValue(selectedIndex)
		updatingUIScaleControls = false
	end

	local function onUIScaleModeChanged(modeIndex)
		-- Deferred selector events can outlive the refresh guard; only apply the current selection.
		if updatingUIScaleControls or modeIndex ~= this.UIScaleModeSelector:GetSelectedIndex() then
			return
		end
		local manual = modeIndex == UI_SCALE_MODE_MANUAL
		local latestUIScaleOptions = UIScaleOptions.get(GuiService)
		local newValue = if latestUIScaleOptions then UIScaleOptions.valueForMode(latestUIScaleOptions, manual) else nil
		if newValue == nil then
			return
		end
		GuiService:SetUIScaleMultiplier(newValue)
		reportSettingsChangeForAnalytics(
			"ui_scale_mode",
			if manual then "auto" else "manual",
			if manual then "manual" else "auto"
		)
		refreshUIScaleRows()
	end

	local function onUIScaleSliderChanged(newIndex)
		if updatingUIScaleControls then
			return
		end
		local latestUIScaleOptions = UIScaleOptions.get(GuiService)
		if not latestUIScaleOptions then
			return
		end
		local newValue = UIScaleOptions.valueFromSlider(
			newIndex,
			this.UIScaleSlider:GetValue(),
			shownUIScaleOptions,
			latestUIScaleOptions
		)
		if newValue then
			GuiService:SetUIScaleMultiplier(newValue)
			reportSettingsChangeForAnalytics("ui_scale_value", latestUIScaleOptions.savedHundredths, newValue)
		end
		-- Also brings the rows up to date when the event was rejected because the options changed.
		refreshUIScaleRows()
	end

	local function createUIScaleRows()
		local latestUIScaleOptions = UIScaleOptions.get(GuiService)
		if not latestUIScaleOptions then
			return
		end
		this.UIScaleModeFrame, this.UIScaleModeLabel, this.UIScaleModeSelector = utility:AddNewRow(
			this,
			locales:Format("CoreScripts.InGameMenu.GameSettings.UIScaleMode"),
			"Selector",
			{
				locales:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto"),
				locales:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeManual"),
			},
			getUIScaleModeIndex(latestUIScaleOptions),
			nil,
			locales:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeDescription")
		)
		this.UIScaleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleEngineModeFrame
		this.UIScaleFrame, this.UIScaleLabel, this.UIScaleSlider = utility:AddNewRow(
			this,
			locales:Format("CoreScripts.InGameMenu.GameSettings.UIScale"),
			"Slider",
			#latestUIScaleOptions.values,
			latestUIScaleOptions.selectedIndex,
			nil,
			locales:Format("CoreScripts.InGameMenu.GameSettings.UIScaleDescription"),
			locales:Format("CoreScripts.InGameMenu.GameSettings.UIScaleSmallest"),
			locales:Format("CoreScripts.InGameMenu.GameSettings.UIScaleLargest")
		)
		this.UIScaleFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleEngineFrame
		this.UIScaleSlider:SetMinStep(1)

		this.UIScaleModeSelector.IndexChanged:Connect(onUIScaleModeChanged)
		this.UIScaleSlider.ValueChanged:connect(onUIScaleSliderChanged)

		refreshUIScaleRows()
	end

	local function createUiNavigationKeyBindOptions()
		local UiNavigationValueEnum = {
			On = 1,
			Off = 2,
		}
		local startIndex = UiNavigationValueEnum.Off
		if GameSettings.UiNavigationKeyBindEnabled then
			startIndex = UiNavigationValueEnum.On
		end

		local uiNavigationKeyBindLabel =
			RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.UiNavigationKeyBind")
		local uiNavigationKeyBindDescription =
			RobloxTranslator:FormatByKey("Feature.Accessibility.Description.UiNavigationKeyBind", {
				uiNavigationKey = UserInputService:GetStringForKeyCode(Enum.KeyCode.BackSlash),
			})
		local onLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
		local offLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

		this.UiNavigationKeyBindEnabledFrame, this.UiNavigationKeyBindEnabledLabel, this.UiNavigationKeyBindEnabledMode =
			utility:AddNewRow(
				this,
				uiNavigationKeyBindLabel,
				"Selector",
				{ onLabel, offLabel },
				startIndex,
				nil,
				uiNavigationKeyBindDescription
			)
		this.UiNavigationKeyBindEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["UiNavigationKeyBindEnabledFrame"]

		this.UiNavigationKeyBindEnabledMode.IndexChanged:connect(function(newIndex)
			local oldValue = GameSettings.UiNavigationKeyBindEnabled
			GameSettings.UiNavigationKeyBindEnabled = newIndex == UiNavigationValueEnum.On

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics(
					"ui_navigation_key_bind_enabled",
					oldValue,
					GameSettings.UiNavigationKeyBindEnabled
				)
			end
			reportSettingsForAnalytics()
		end)
		local function updateUiNavigationKeyBindVisibility()
			local enableUiNavigationKeyBind = UserInputService.KeyboardEnabled
			if this.UiNavigationKeyBindEnabledFrame then
				this.UiNavigationKeyBindEnabledFrame.Visible = enableUiNavigationKeyBind
				if enableUiNavigationKeyBind then
					this.UiNavigationKeyBindEnabledMode:SetSelectionIndex(GameSettings.UiNavigationKeyBindEnabled and UiNavigationValueEnum.On or UiNavigationValueEnum.Off)
				else
					this.UiNavigationKeyBindEnabledMode:SetSelectionIndex(UiNavigationValueEnum.Off)
					GameSettings.UiNavigationKeyBindEnabled = false
				end
			end
		end

		updateUiNavigationKeyBindVisibility()

		UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
			updateUiNavigationKeyBindVisibility()
		end)
	end

	local function createPerformanceStatsOptions()
		------------------
		------------------ Performance Stats -----------------
		this.PerformanceStatsFrame, this.PerformanceStatsLabel, this.PerformanceStatsMode, this.PerformanceStatsOverrideText =
			nil

		function GetDesiredPerformanceStatsIndex()
			if GameSettings.PerformanceStatsVisible then
				return 1
			else
				return 2
			end
		end

		local startIndex = GetDesiredPerformanceStatsIndex()

		this.PerformanceStatsFrame, this.PerformanceStatsLabel, this.PerformanceStatsMode =
			utility:AddNewRow(this, "Performance Stats", "Selector", { "On", "Off" }, startIndex)
		this.PerformanceStatsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["PerformanceStatsFrame"]

		this.PerformanceStatsOverrideText = Create("TextLabel")({
			Name = "PerformanceStatsLabel",
			Text = "Set by Developer",
			TextColor3 = Color3.new(1, 1, 1),
			Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
			FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
			BackgroundTransparency = 1,
			Size = if FFlagCenterShiftLockOverride then UDim2.new(0.6, 0, 1, 0) else UDim2.new(0, 200, 1, 0),
			Position = if FFlagCenterShiftLockOverride then UDim2.new(1, 0, 0.5, 0) else UDim2.new(1, -350, 0, 0),
			AnchorPoint = if FFlagCenterShiftLockOverride then Vector2.new(1, 0.5) else nil,
			Visible = false,
			ZIndex = 2,
			Parent = this.PerformanceStatsFrame,
		})

		this.PerformanceStatsMode.IndexChanged:connect(function(newIndex)
			local previousPerformanceStatsVisible
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				previousPerformanceStatsVisible = GameSettings.PerformanceStatsVisible
			end

			if newIndex == 1 then
				GameSettings.PerformanceStatsVisible = true
			else
				GameSettings.PerformanceStatsVisible = false
			end

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics(
					"show_performance_stats",
					previousPerformanceStatsVisible,
					GameSettings.PerformanceStatsVisible
				)
			end
			reportSettingsForAnalytics()
		end)

		GameSettings.PerformanceStatsVisibleChanged:connect(function()
			local desiredIndex = GetDesiredPerformanceStatsIndex()
			if desiredIndex ~= this.PerformanceStatsMode.CurrentIndex then
				this.PerformanceStatsMode:SetSelectionIndex(desiredIndex)
			end
		end)
	end -- of createPerformanceStats

	-- Create UI element to show IPs and port a player need to access the
	-- web server for micro profiler
	local function createWebServerInformationRow()
		this.InformationFrame, this.InformationLabel, this.InformationTextBox =
			utility:AddNewRow(this, "MicroProfiler Information", "TextBox", nil, nil, 5, nil, nil, nil, if FFlagMicroProfilerReadOnlyInformationLabel then false else nil)
		this.InformationFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["InformationFrame"]

		-- Override the default position
		-- todo replace this with TextX and TextYAlignment to centerlise the text
		this.InformationFrame.Position = UDim2.new(0.5, 0, 0.5, 0)

		if isTouchDevice then
			this.InformationText = Create("TextLabel")({
				Name = "InformationLabel",
				Text = "Information Loading",
				Font = Theme.font(Enum.Font.SourceSans),
				FontSize = Theme.fontSize(Enum.FontSize.Size18),
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 800, 1, 0),
				Position = UDim2.new(0, 5, 0, 0),
				Visible = true,
				ZIndex = 2,
				Parent = this.InformationFrame,
			})
		else
			this.InformationText = Create("TextLabel")({
				Name = "InformationLabel",
				Text = "Information Loading",
				Font = Theme.font(Enum.Font.SourceSans),
				FontSize = Theme.fontSize(Enum.FontSize.Size14),
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 800, 1, 0),
				Position = UDim2.new(1, -650, 0, 20),
				Visible = true,
				ZIndex = 2,
				Parent = this.InformationFrame,
			})
		end

		return this.InformationFrame, this.InformationText
	end

	local function createMicroProfilerOptions()
		------------------
		------------------ MicroProfiler Web Server -----------------
		this.MicroProfilerFrame, this.MicroProfilerLabel, this.MicroProfilerMode, this.MicroProfilerOverrideText = nil

		local function tryContentLabel()
			local port = GameSettings.MicroProfilerWebServerPort
			if port ~= 0 then
				-- Need to create this each time.
				this.InformationFrame, this.InformationText = createWebServerInformationRow()
				this.InformationText.Text = GameSettings.MicroProfilerWebServerIP .. port
				return true
			else
				return false
			end
		end

		local function setMicroProfilerIndex(newIndex)
			local function hideContentLabel()
				GameSettings.MicroProfilerWebServerEnabled = false

				if this.InformationFrame or this.InformationText then
					this.InformationFrame.Visible = false
					this.InformationFrame.Parent = nil
					this.InformationText.Parent = nil
					this.InformationFrame = nil
					this.InformationText = nil
				end
			end

			local microprofilerType
			local oldValue
			local newValue

			if isMobileClient then
				if GetFFlagEnableExplicitSettingsChangeAnalytics() then
					microprofilerType = "webserver"
					oldValue = GameSettings.MicroProfilerWebServerEnabled
				end

				if newIndex == 1 then -- Show Web Server Content Label
					GameSettings.MicroProfilerWebServerEnabled = true

					-- Try poll every 0.1 seconds until 3 seconds passed
					local tryPollCount = 30
					while tryPollCount >= 1 do
						if tryContentLabel() then
							break
						end

						tryPollCount = tryPollCount - 1
						wait(0.1)
					end

					if tryPollCount <= 0 then
						-- if the web server has not been started, we will just set the switch and try to stop the
						-- web server
						this.MicroProfilerMode:SetSelectionIndex(2)
						hideContentLabel()
					end
				else -- Hide Web Server Content Label
					hideContentLabel()
				end

				if GetFFlagEnableExplicitSettingsChangeAnalytics() then
					newValue = GameSettings.MicroProfilerWebServerEnabled
				end
			elseif isDesktopClient or (isInExperienceUIVREnabled and isSpatial()) then
				if GetFFlagEnableExplicitSettingsChangeAnalytics() then
					microprofilerType = "regular"
					oldValue = GameSettings.OnScreenProfilerEnabled
				end

				GameSettings.OnScreenProfilerEnabled = (newIndex == 1)

				if GetFFlagEnableExplicitSettingsChangeAnalytics() then
					newValue = GameSettings.OnScreenProfilerEnabled
				end
			end

			AnalyticsService:ReportCounter(MICROPROFILER_SETTINGS_PRESSED)

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics("microprofiler_enabled", oldValue, newValue, {
					microprofiler_type = microprofilerType,
				})
			end
			reportSettingsForAnalytics()
		end

		-- This should be off default.
		local function GetDesiredWebServerIndex()
			if isMobileClient then
				if GameSettings.MicroProfilerWebServerEnabled then
					return 1
				else
					return 2
				end
			elseif isDesktopClient or (isInExperienceUIVREnabled and isSpatial()) then
				if GameSettings.OnScreenProfilerEnabled then
					return 1
				else
					return 2
				end
			else
				return 2
			end
		end

		local webServerIndex = GetDesiredWebServerIndex()

		local microProfilerLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MicroProfiler")
		this.MicroProfilerFrame, this.MicroProfilerLabel, this.MicroProfilerMode =
			utility:AddNewRow(this, microProfilerLabel, "Selector", { "On", "Off" }, webServerIndex) -- This can be set to override defualt micro profiler state
		this.MicroProfilerFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["MicroProfilerFrame"]

		tryContentLabel()

		local indexChangedExternally = false

		GameSettings:GetPropertyChangedSignal("OnScreenProfilerEnabled"):Connect(function()
			indexChangedExternally = true

			if GameSettings.OnScreenProfilerEnabled then
				this.MicroProfilerMode:SetSelectionIndex(1)
			else
				this.MicroProfilerMode:SetSelectionIndex(2)
			end
		end)

		local function onIndexChanged(...)
			if indexChangedExternally then
				indexChangedExternally = false
			else
				setMicroProfilerIndex(...)
			end
		end

		this.MicroProfilerMode.IndexChanged:connect(onIndexChanged)
	end -- of create MicroProfiler Web Server

	local function createCameraModeOptions(movementModeEnabled)
		------------------------------------------------------
		------------------
		------------------ Shift Lock Switch -----------------
		this.ShiftLockFrame, this.ShiftLockLabel, this.ShiftLockMode, this.ShiftLockOverrideText = nil
		local startIndex = 2
		if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch then
			startIndex = 1
		end

		this.ShiftLockFrame, this.ShiftLockLabel, this.ShiftLockMode =
			utility:AddNewRow(this, "Shift Lock Switch", "Selector", { "On", "Off" }, startIndex)
		this.ShiftLockFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["ShiftLockFrame"]

		settingsDisabledInVR[this.ShiftLockFrame] = true

		this.ShiftLockOverrideText = Create("TextLabel")({
			Name = "ShiftLockOverrideLabel",
			Text = "Set by Developer",
			TextColor3 = Color3.new(1, 1, 1),
			Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
			FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
			BackgroundTransparency = 1,
			Size = if FFlagCenterShiftLockOverride then UDim2.new(0.6, 0, 1, 0) else UDim2.new(0, 200, 1, 0),
			Position = if FFlagCenterShiftLockOverride then UDim2.new(1, 0, 0.5, 0) else UDim2.new(1, -350, 0, 0),
			AnchorPoint = if FFlagCenterShiftLockOverride then Vector2.new(1, 0.5) else nil,
			Visible = false,
			ZIndex = 2,
			Parent = this.ShiftLockFrame,
		})

		this.ShiftLockMode.IndexChanged:connect(function(newIndex)
			local oldValue
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				oldValue = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
			end

			if newIndex == 1 then
				GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
			else
				GameSettings.ControlMode = Enum.ControlMode.Classic
			end

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics(
					"shift_lock_enabled",
					oldValue,
					GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
				)
			end
			reportSettingsForAnalytics()
		end)

		local function setShiftLockSelectorVisible(visible: boolean)
			local enableShiftLock = visible and LocalPlayer.DevEnableMouseLock
			if this.ShiftLockMode then
				this.ShiftLockMode.SelectorFrame.Visible = enableShiftLock
				this.ShiftLockMode:SetInteractable(enableShiftLock)
			end
		end

		local function applyDevOverrideShiftLockSelector()
			local enableDevOverride = not LocalPlayer.DevEnableMouseLock
			if this.ShiftLockOverrideText then
				this.ShiftLockOverrideText.Visible = enableDevOverride
				setShiftLockSelectorVisible(not enableDevOverride)
			end
		end

		local function updateShiftLockVisibility()
			local enableShiftLock = UserInputService.MouseEnabled and UserInputService.KeyboardEnabled
			if this.ShiftLockFrame then
				this.ShiftLockFrame.Visible = enableShiftLock
			end
			applyDevOverrideShiftLockSelector()
		end

		updateShiftLockVisibility()

		UserInputService:GetPropertyChangedSignal("MouseEnabled"):Connect(function()
			updateShiftLockVisibility()
		end)

		UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
			updateShiftLockVisibility()
		end)

		-----------------------------------------------------------
		----------------------- Camera Mode -----------------------
		function cameraModeIsUserChoice()
			local isTouchInput = UserInputService.PreferredInput == Enum.PreferredInput.Touch
			if isTouchInput then
				return LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice
			else
				return LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice
			end
		end

		function setCameraModeVisible(visible)
			if this.CameraMode then
				this.CameraMode.SelectorFrame.Visible = visible
				this.CameraMode:SetInteractable(visible)
				this.CameraModeOverrideText.Visible = not visible
			end
		end

		do
			local PlayerScripts = CoreUtility.waitForChildOfClass(LocalPlayer, "PlayerScripts")

			local cameraEnumNames = {}
			local cameraEnumNameToItem = {}

			local function updateCurrentCameraMovementIndex(index)
				local newEnumSetting = nil
				local success = pcall(function()
					newEnumSetting = cameraEnumNameToItem[cameraEnumNames[index]]
				end)
				if not success or newEnumSetting == nil then
					return false
				end

				local actuallyUpdated
				local oldValue

				local isTouchInput = UserInputService.PreferredInput == Enum.PreferredInput.Touch
				if isTouchInput then
					if GetFFlagEnableExplicitSettingsChangeAnalytics() then
						oldValue = GameSettings.TouchCameraMovementMode.Value
					end

					actuallyUpdated = GameSettings.TouchCameraMovementMode.Value ~= newEnumSetting
					GameSettings.TouchCameraMovementMode = newEnumSetting
				else
					if GetFFlagEnableExplicitSettingsChangeAnalytics() then
						oldValue = GameSettings.ComputerCameraMovementMode.Value
					end

					actuallyUpdated = GameSettings.ComputerCameraMovementMode.Value ~= newEnumSetting
					GameSettings.ComputerCameraMovementMode = newEnumSetting
				end

				if GetFFlagEnableExplicitSettingsChangeAnalytics() and actuallyUpdated then
					reportSettingsChangeForAnalytics("camera_mode", oldValue, newEnumSetting)
				end

				return actuallyUpdated
			end

			local function updateCameraMovementModes()
				local enumsToAdd = {}

				if PlayerScripts then
					local isTouchInput = UserInputService.PreferredInput == Enum.PreferredInput.Touch
					if isTouchInput then
						enumsToAdd = PlayerScripts:GetRegisteredTouchCameraMovementModes()
					else
						enumsToAdd = PlayerScripts:GetRegisteredComputerCameraMovementModes()
					end
				end

				cameraEnumNames = {}
				cameraEnumNameToItem = {}

				if #enumsToAdd <= 0 then
					setCameraModeVisible(false)
					return
				end

				for i = 1, #enumsToAdd do
					local newCameraMode = enumsToAdd[i]
					local displayName = newCameraMode.Name
					if displayName == "Default" then
						displayName = getDefaultCameraMode()
					end

					cameraEnumNames[#cameraEnumNames + 1] = displayName
					cameraEnumNameToItem[displayName] = newCameraMode.Value
				end

				if this.CameraMode then
					this.CameraMode:UpdateOptions(cameraEnumNames)
				end

				local currentSavedMode = -1

				local isTouchInput = UserInputService.PreferredInput == Enum.PreferredInput.Touch
				if isTouchInput then
					currentSavedMode = GameSettings.TouchCameraMovementMode.Value
				else
					currentSavedMode = GameSettings.ComputerCameraMovementMode.Value
				end

				if currentSavedMode > -1 then
					-- the algorithm relies on any enum to have value -1 of
					-- corresponding key index in cameraEnumNames.
					-- CameraToggle, specifically (and only) does not follow this pattern.
					-- Temporary fix due to https://roblox.atlassian.net/browse/APPEXP-2069 being planned soon
					if
						isTouchInput
						or GameSettings.ComputerCameraMovementMode
							~= Enum.ComputerCameraMovementMode.CameraToggle
					then
						currentSavedMode = currentSavedMode + 1
					end
					updateCurrentCameraMovementIndex(currentSavedMode)
					this.CameraMode:SetSelectionIndex(currentSavedMode)
				end
				setCameraModeVisible(cameraModeIsUserChoice())
			end

			this.CameraModeFrame, this.CameraModeLabel, this.CameraMode =
				utility:AddNewRow(this, "Camera Mode", "Selector", cameraEnumNames, 1)
			this.CameraModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["CameraModeFrame"]

			settingsDisabledInVR[this.CameraMode] = true

			this.CameraModeOverrideText = Create("TextLabel")({
				Name = "CameraDevOverrideLabel",
				Text = "Set by Developer",
				TextColor3 = Color3.new(1, 1, 1),
				Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
				FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
				BackgroundTransparency = 1,
				Size = UDim2.new(0.6, 0, 1, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				Visible = false,
				ZIndex = 2,
				Parent = this.CameraModeFrame,
			})

			if PlayerScripts then
				PlayerScripts.TouchCameraMovementModeRegistered:connect(function(registeredMode)
					if UserInputService.TouchEnabled then
						updateCameraMovementModes()
					end
				end)

				PlayerScripts.ComputerCameraMovementModeRegistered:connect(function(registeredMode)
					if UserInputService.MouseEnabled then
						updateCameraMovementModes()
					end
				end)
			end

			UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
				updateCameraMovementModes()
			end)

			local hasInitialized = false
			this.CameraMode.IndexChanged:connect(function(newIndex)
				if updateCurrentCameraMovementIndex(newIndex) then
					if hasInitialized then
						reportSettingsForAnalytics()
					end
					hasInitialized = true
				end
			end)

			updateCameraMovementModes()
		end

		------------------------------------------------------
		------------------
		------------------ VR Mode -----------------------
		local createdVROption = false
		local function createVROption()
			if not createdVROption then
				createdVROption = true

				local optionNames
				if GameSettings.VREnabled then
					optionNames = { "On", "Off (restart pending)" }
				else
					optionNames = { "On (restart pending)", "Off" }
				end

				this.VREnabledFrame, this.VREnabledLabel, this.VREnabledSelector =
					utility:AddNewRow(this, "VR", "Selector", optionNames, GameSettings.VREnabled and 1 or 2)
				this.VREnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["VREnabledFrame"]

				this.VREnabledSelector.IndexChanged:connect(function(newIndex)
					local VR_MODE = {
						On = { Name = "On", Value = 1 },
						Off = { Name = "Off", Value = 2 },
					}
					local vrEnabledSetting = (newIndex == VR_MODE.On.Value)
					if GameSettings.VREnabled ~= vrEnabledSetting then
						GameSettings.VREnabled = vrEnabledSetting
						local vr_mode_old_val = optionNames[VR_MODE.On.Value]
						local vr_mode_new_val = optionNames[newIndex]
						if vr_mode_new_val == optionNames[VR_MODE.On.Value] then
							vr_mode_old_val = optionNames[VR_MODE.Off.Value]
						end
						reportSettingsChangeForAnalytics("vr_mode", vr_mode_old_val, vr_mode_new_val)
					end
				end)
			end
		end

		local function onVREnabledChanged()
			if VRService.VREnabled then
				GameSettings.HasEverUsedVR = true
				createVROption()
			else
				if GameSettings.HasEverUsedVR then
					createVROption()
				end
			end
		end
		if GetFFlagAlwaysShowVRToggle() and getAppFeaturePolicies().getIsLinkedVRModeAvailable() then
			createVROption()
		else
			onVREnabledChanged()
			VRService:GetPropertyChangedSignal("VREnabled"):connect(onVREnabledChanged)
		end

		------------------------------------------------------
		------------------
		------------------ Movement Mode ---------------------
		local movementModes = {}
		local movementEnumToIndex = {}
		local movementIndexToEnum = {}
		local movementIndexToDisplayName = {}

		local applyDevOverrideMovementModeSelector: (isTouch: boolean) -> () = function(isTouch: boolean)
			-- dummy func, gets set later but we need the reference now
		end

		local function setMovementModeVisible(visible)
			if this.MovementMode then
				local shouldBeVisible = visible and (#movementModes > 0)
				this.MovementMode.SelectorFrame.Visible = shouldBeVisible
				this.MovementMode:SetInteractable(shouldBeVisible)
				this.MovementModeOverrideText.Visible = not shouldBeVisible
			end
		end

		if movementModeEnabled then
			local movementEnumNames = {}

			local PlayerScripts = CoreUtility.waitForChildOfClass(LocalPlayer, "PlayerScripts")

			local function getDisplayName(name)
				local displayName = name

				if name == "Default" then
					displayName = getDefaultMovementMode()
				elseif name == "KeyboardMouse" then
					displayName = MOVEMENT_MODE_KEYBOARDMOUSE_STRING
				elseif name == "ClickToMove" then
					displayName = getDefaultSelectToMove()
				elseif name == "DynamicThumbstick" then
					displayName = MOVEMENT_MODE_DYNAMICTHUMBSTICK_STRING
				elseif name == "Thumbstick" then
					displayName = MOVEMENT_MODE_THUMBSTICK_STRING
				end

				return displayName
			end

			this.MovementModeFrame, this.MovementModeLabel, this.MovementMode =
				utility:AddNewRow(this, "Movement Mode", "Selector", movementEnumNames, 1)
			this.MovementModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["MovementModeFrame"]

			settingsDisabledInVR[this.MovementMode] = true

			this.MovementModeOverrideText = Create("TextLabel")({
				Name = "MovementDevOverrideLabel",
				Text = "Set by Developer",
				TextColor3 = Color3.new(1, 1, 1),
				Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
				FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
				BackgroundTransparency = 1,
				Size = UDim2.new(0.6, 0, 1, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				Visible = false,
				ZIndex = 2,
				Parent = this.MovementModeFrame,
			})

			local function setMovementMode(movementMode: Enum.TouchMovementMode | Enum.ComputerMovementMode)
				local oldMovementMode: Enum.TouchMovementMode | Enum.ComputerMovementMode
				if movementMode.EnumType == Enum.TouchMovementMode then
					if GetFFlagEnableExplicitSettingsChangeAnalytics() then
						oldMovementMode = GameSettings.TouchMovementMode
					end
					GameSettings.TouchMovementMode = movementMode
				else
					if GetFFlagEnableExplicitSettingsChangeAnalytics() then
						oldMovementMode = GameSettings.ComputerMovementMode
					end
					GameSettings.ComputerMovementMode = movementMode
				end
				if GetFFlagEnableExplicitSettingsChangeAnalytics() then
					reportSettingsChangeForAnalytics("movement_mode", oldMovementMode, movementMode)
				end
			end
			applyDevOverrideMovementModeSelector = function(isTouch: boolean)
				local isUserChoice
				if isTouch then
					isUserChoice = LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice
				else
					isUserChoice = LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
				end
				setMovementModeVisible(isUserChoice)
				if this.MovementModeOverrideText then
					this.MovementModeOverrideText.Visible = not isUserChoice
				end
			end
			local function updateMovementModes()
				local isTouchInput = UserInputService.PreferredInput == Enum.PreferredInput.Touch
				if PlayerScripts then
					if isTouchInput then
						movementModes = PlayerScripts:GetRegisteredTouchMovementModes()
					else
						movementModes = PlayerScripts:GetRegisteredComputerMovementModes()
					end
				end
					movementEnumToIndex = {}
					movementIndexToEnum = {}
					movementIndexToDisplayName = {}
					if #movementModes <= 0 then
						setMovementModeVisible(false)
						return
					end
					setMovementModeVisible(true)
					for index, movementEnum in movementModes do
						movementIndexToEnum[index] = movementEnum
						movementIndexToDisplayName[index] = getDisplayName(movementEnum.Name)
						movementEnumToIndex[movementEnum] = index
					end

					if this.MovementMode then
						this.MovementMode:UpdateOptions(movementIndexToDisplayName)
					end

					local currentMovementMode: Enum.TouchMovementMode | Enum.ComputerMovementMode
					if isTouchInput then
						currentMovementMode = GameSettings.TouchMovementMode
					else
						currentMovementMode = GameSettings.ComputerMovementMode
					end

					if currentMovementMode then
						setMovementMode(currentMovementMode)
						this.MovementMode:SetSelectionIndex(movementEnumToIndex[currentMovementMode])
					end
					applyDevOverrideMovementModeSelector(isTouchInput)
			end

			updateMovementModes()

			if PlayerScripts then
				PlayerScripts.TouchMovementModeRegistered:connect(function(registeredMode)
					if UserInputService.TouchEnabled then
						updateMovementModes()
					end
				end)

				PlayerScripts.ComputerMovementModeRegistered:connect(function(registeredMode)
					if UserInputService.MouseEnabled then
						updateMovementModes()
					end
				end)
			end

			UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
				updateMovementModes()
			end)

			this.MovementMode.IndexChanged:connect(function(newIndex)
					setMovementMode(movementIndexToEnum[newIndex])
				reportSettingsForAnalytics()
			end)
		end

		------------------------------------------------------
		------------------
		------------------------- Connection Setup -----------

		do -- initial set of dev vs user choice for guis
			local isUserChoiceCamera = false
			local isTouchInput = UserInputService.PreferredInput == Enum.PreferredInput.Touch
			if isTouchInput then
				isUserChoiceCamera = LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice
			else
				isUserChoiceCamera = LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice
			end

			if not isUserChoiceCamera then
				this.CameraModeOverrideText.Visible = true
				setCameraModeVisible(false)
			else
				this.CameraModeOverrideText.Visible = false
				setCameraModeVisible(true)
			end

			local isUserChoiceMovement = false
			if isTouchInput then
				isUserChoiceMovement = LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice
			else
				isUserChoiceMovement = LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
			end

			if this.MovementModeOverrideText then
				if not isUserChoiceMovement then
					this.MovementModeOverrideText.Visible = true
					setMovementModeVisible(false)
				else
					this.MovementModeOverrideText.Visible = false
					setMovementModeVisible(true)
				end
			end
			applyDevOverrideShiftLockSelector()
		end

		local function updateUserSettingsMenu(property)
			if property == "DevEnableMouseLock" then
				applyDevOverrideShiftLockSelector()
			elseif property == "DevComputerCameraMode" then
				local isUserChoice = LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice
				setCameraModeVisible(isUserChoice)
				this.CameraModeOverrideText.Visible = not isUserChoice
			elseif property == "DevComputerMovementMode" then
				if applyDevOverrideMovementModeSelector ~= nil then
					applyDevOverrideMovementModeSelector(false)
				else
					-- TOUCH
					local isUserChoice = LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
					setMovementModeVisible(isUserChoice)
					if this.MovementModeOverrideText then
						this.MovementModeOverrideText.Visible = not isUserChoice
					end
				end
			elseif property == "DevTouchMovementMode" then
				if applyDevOverrideMovementModeSelector ~= nil then
					applyDevOverrideMovementModeSelector(true)
				else
					local isUserChoice = LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice
					setMovementModeVisible(isUserChoice)
					if this.MovementModeOverrideText then
						this.MovementModeOverrideText.Visible = not isUserChoice
					end
				end
			elseif property == "DevTouchCameraMode" then
				local isUserChoice = LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice
				setCameraModeVisible(isUserChoice)
				this.CameraModeOverrideText.Visible = not isUserChoice
			end
		end

		LocalPlayer.Changed:connect(function(property)
			if TOUCH_CHANGED_PROPS[property] then
				updateUserSettingsMenu(property)
			end
			if PC_CHANGED_PROPS[property] then
				updateUserSettingsMenu(property)
			end
		end)
	end

	------------------------------------------------------
	------------------
	------------------ Translation Feedback --------------
	local function createFeedbackModeOptions()
		local rolesCheckUrl = Url.ROLES_URL .. "v1/users/authenticated/roles"
		local rolesCheckRequest = HttpService:RequestInternal({
			Url = rolesCheckUrl,
			Method = "GET",
		})

		local function rolesCheckCallback(enableFeedbackUI)
			if enableFeedbackUI then
				-- Either the engine feature is off and so we do the default behavior of always executing the below code, or feedback entry point is enabled and we want to enter it on click
				if not FFlagFeedbackEntryPointImprovedStrictnessCheck then
					if
						game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
						and not this.FeedbackEntryPointEnabled
					then
						return
					end
				end

				local function onToggleFeedbackMode()
					if FFlagFeedbackEntryPointImprovedStrictnessCheck then
						-- Perform this check in the on toggle function itself instead of when setting it up to have it execute in all expected scenarios
						if
							game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
							and not this.FeedbackEntryPointEnabled
						then
							return
						end
					end
					this.HubRef:PopMenu(false, true)
					if game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
						-- Explicit false set for Safety Service capture mode before entering Feedback mode
						SafetyService.IsCaptureModeForReport = false
					end
					if ExperienceStateCaptureService ~= nil then
						-- In this function ExperienceStateCaptureService should always exist, but just in case we do a nil check before we attempt a toggle
						ExperienceStateCaptureService:ToggleCaptureMode()
					end
					reportSettingsChangeForAnalytics("translation_feedback", "", "pressed")
				end

				local toggleFeedbackModeButton, toggleFeedbackModeText = nil, nil
				if FFlagFeedbackEntryPointButtonSizeAdjustment then
					toggleFeedbackModeButton, toggleFeedbackModeText = utility:MakeStyledButton(
						"toggleFeedbackModeButton",
						GIVE_FEEDBACK_TEXT,
						UDim2.new(1, 0, 1, -20),
						onToggleFeedbackMode,
						this
					)
					-- Adjust size and position of button relative to frame for use in utility:AddNewRowObject
					toggleFeedbackModeButton.Size = UDim2.new(0.6, 0, 0, 40)
					toggleFeedbackModeButton.Position = UDim2.new(0.4, 0, 0.5, 0)
					toggleFeedbackModeButton.AnchorPoint = Vector2.new(0, 0.5)
				else
					toggleFeedbackModeButton, toggleFeedbackModeText = utility:MakeStyledButton(
						"toggleFeedbackModeButton",
						GIVE_FEEDBACK_TEXT,
						UDim2.new(0, 300, 1, -20),
						onToggleFeedbackMode,
						this
					)
					toggleFeedbackModeButton.Size = UDim2.new(0, 300, 0, 30)
					toggleFeedbackModeButton.Position = UDim2.new(0.4, 0, 0.5, 0)
					toggleFeedbackModeButton.AnchorPoint = Vector2.new(0, 0.5)
				end

				toggleFeedbackModeButton.ZIndex = 2
				toggleFeedbackModeButton.Selectable = true
				toggleFeedbackModeText.ZIndex = 2

				-- other rows are set to "this", update alongside engine feature so that we can update the row from openSettingsPage
				if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
					this.toggleFeedbackModeButton = toggleFeedbackModeButton
					this.toggleFeedbackModeText = toggleFeedbackModeText
				end

				if FFlagFeedbackEntryPointButtonSizeAdjustment then
					-- Nil for spacing param, and true for final param enables automatic sizing of the label, see Utility.lua for implementation
					local row =
						utility:AddNewRowObject(
							this,
							RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.OptionText"),
							toggleFeedbackModeButton,
							nil,
							true
						)
					row.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["FeedbackModeButton"]
				else
					local row = utility:AddNewRowObject(
						this,
						RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.OptionText"),
						toggleFeedbackModeButton
					)
					row.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["FeedbackModeButton"]
				end
			end
		end

		if FFlagDisableFeedbackSoothsayerCheck then
			-- Skip the roles check and immediate hit the callback as if we passed the soothsayer check
			rolesCheckCallback(true)
		else
			rolesCheckRequest:Start(function(reqSuccess, reqResponse)
				local enableFeedbackUI = false
				local success = false
				local err = nil
				if not reqSuccess then
					err = "Roles Api Request: Connection error"
				elseif reqResponse.StatusCode == 401 then
					err = "Roles Api Request: Unauthorized"
				elseif reqResponse.StatusCode < 200 or reqResponse.StatusCode >= 400 then
					err = "Roles Api Status code: " .. reqResponse.StatusCode
				else
					-- reqSuccess == true and StatusCode >= 200 and StatusCode < 400
					success, err = pcall(function()
						local json = HttpService:JSONDecode(reqResponse.Body)
						-- Check roles result for soothsayer
						for _, role in pairs(json.roles) do
							if role == "Soothsayer" then
								enableFeedbackUI = true
							end
						end
					end)
				end
				if not success then
					log:warning(
						"Feedback Mode initialization api call failed with url: "
							.. rolesCheckUrl
							.. " and with error message: "
							.. err
					)
				end

				rolesCheckCallback(enableFeedbackUI)
			end)
		end
	end

	-- This function is called in SetHub override only if engine flag is enabled
	------------------------------------------------------
	------------------
	------------------------- Experience Language --------
	local function createTranslationOptions()
		------------------------------------------------------
		------------------
		------------------ Language Selection -----------------
		local startIndex = 1 -- Default to "Original" index
		local prevIndex = 1 -- Remember the last succeeded set index so that in event of failed POST on toggle the dropdown selection can be reset easily
		local isResettingIndex = false -- Keep track of if an index toggle is a result of handling a failed POST; this should only be set to true when beginning handling and should be set back to false after handling

		-- Check experience settings
		local sourceLanguageCode = nil -- source language code of the game, example: "en"
		local sourceLocaleCode = nil -- corresponding locale code of the game, example: "en_us"
		local playerLocaleCode = Players.LocalPlayer.LocaleId -- player's locale code is already known: Players.LocalPlayer.LocaleId, save the starting ID into a variable
		local playerLanguageCode = nil -- language code for the player, example: "es"

		-- All helper mappings here take very minimal memory
		local playerPreferredLanguageCode = nil -- Player preferred language code, calculated by checking result of user-localization-settings API call
		local supportedLanguageCodes = {} -- List of supported language codes for the experience, from the supported-languages API call
		local languageNameToLanguageCodeMapping = {} -- Maps language names to language codes, functions as a reverse lookup for dropdown options to language codes
		local languageCodeMetadataMappings = {} -- Maps language codes to locale code, language name, and language ID, all of which are used for option display, calculating locales to set when toggling, and initial state
		local languageIdToLanguageCodeMapping = {} -- Maps language IDs to language codes from the results returned by locale API

		-- Holds the dropdown option strings for the language selection dropdown
		local languageOptions = {}

		-- Requests will be sent sequentially, and the final callback will
		-- perform an evaluation of API results to determine initial state of
		-- the toggle.
		-- Request to get overall locale information. This provides a mapping of
		-- locales to language codes, and also the supported translations for
		-- the language strings
		local localeCodeToLanguageCodeMappingUrl = Url.LOCALE_URL
			.. string.format("v1/locales?displayValueLocale=%s", Players.LocalPlayer.LocaleId:gsub("-", "_"))
		local localeCodeToLanguageCodeMappingRequest = HttpService:RequestInternal({
			Url = localeCodeToLanguageCodeMappingUrl,
			Method = "GET",
		})

		-- Request to get the source language code of the game the user is in
		local experienceSourceLanguageUrl = Url.GAME_INTERNATIONALIZATION_URL
			.. string.format("v1/source-language/games/%d", game.GameId)
		local experienceSourceLanguageRequest = HttpService:RequestInternal({
			Url = experienceSourceLanguageUrl,
			Method = "GET",
		})

		-- Request to get the supported language codes for the experience
		local experienceSupportedLanguagesUrl = Url.GAME_INTERNATIONALIZATION_URL
			.. string.format("v1/supported-languages/games/%d/in-experience-language-selection", game.GameId)
		local experienceSupportedLanguagesRequest = HttpService:RequestInternal({
			Url = experienceSupportedLanguagesUrl,
			Method = "GET",
		})

		-- Request to get the langauage code the user prefers for the game they
		-- are in
		local userExperienceLanguageSettingsUrl = Url.GAME_INTERNATIONALIZATION_URL
			.. string.format("v1/user-localization-settings/universe/%d", game.GameId)
		local userExperienceLanguageSettingRequest = HttpService:RequestInternal({
			Url = userExperienceLanguageSettingsUrl,
			Method = "GET",
		})

		-- Callback functions (These are defined in reverse order of calling)
		-- If one callback in the chain fails, then other calls are not made and
		-- failure is propogated to the final executed callback to handle appropriately
		local function userExperienceLanguageSettingsCallback(previousCallsSuccess, earliestErr)
			if not previousCallsSuccess then
				if earliestErr == nil then
					earliestErr = "Execution path did not set earliest error to non-nil value."
					-- This should never happen, but keep this as a catch all
					-- during final evaluation so the log will show it
				end
				log:warning(
					"GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
						.. earliestErr
				)
				-- The feature should remain unavailable and user remains in
				-- their locale if required start state info isn't captured
				this.LanguageSelectorFrame, this.LanguageSelectorLabel, this.LanguageSelectorMode =
					utility:AddNewRow(
						this,
						RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
						"DropDown",
						{ UNAVAILABLE_TEXT },
						1
					)
				this.LanguageSelectorMode:SetInteractable(false)
				this.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["LanguageSelectorFrame"]
			else
				-- All GET API calls succeeded, so the feature should be enabled
				-- and starting state calculated
				local playerPreferenceSupported = false

				-- Reserve index 1 for the source language
				table.insert(
					languageOptions,
					languageCodeMetadataMappings[sourceLanguageCode].languageName .. " (Original)"
				)

				-- Add an option for each supported language code and check if
				-- the playered preferred language code is among the supported languages
				for i, code in pairs(supportedLanguageCodes) do
					if code == playerPreferredLanguageCode then
						playerPreferenceSupported = true
					end

					if code ~= sourceLanguageCode then
						table.insert(languageOptions, languageCodeMetadataMappings[code].languageName)
					end
				end

				-- If the player preference is supported, then we should set the
				-- initial state to the corresponding dropdown option
				if playerPreferenceSupported == true then
					for i, name in pairs(languageOptions) do
						if i ~= 1 and languageNameToLanguageCodeMapping[name] == playerPreferredLanguageCode then
							startIndex = i
							prevIndex = i
						end
					end
				end

				this.LanguageSelectorFrame, this.LanguageSelectorLabel, this.LanguageSelectorMode =
					utility:AddNewRow(
						this,
						RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
						"DropDown",
						languageOptions,
						startIndex
					)
				this.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["LanguageSelectorFrame"]
				-- Perform call to game engine to set the locale to match the
				-- dropdown selection in the UI
				if startIndex == 1 then
					LocalPlayer:SetExperienceSettingsLocaleId(sourceLocaleCode)
				else
					local newLanguageCode = languageNameToLanguageCodeMapping[languageOptions[startIndex]]
					LocalPlayer:SetExperienceSettingsLocaleId(languageCodeMetadataMappings[newLanguageCode].localeCode)
				end

				-- stores current language
				this.LanguageSelectorMode.CurrentLanguage =
					this.LanguageSelectorMode.DropDownFrame.DropDownFrameTextLabel.Text

				-- Create on toggle change function
				local function toggleTranslation(newIndex)
					-- Disable interactability of the setting until API call is
					-- completed and response processed
					this.LanguageSelectorMode:SetInteractable(false)

					-- Calculate payload to POST to GI API to remember the
					-- user's preference for the experience
					local newTargetId = nil

					if newIndex == 1 then
						newTargetId = languageCodeMetadataMappings[sourceLanguageCode].id
					else
						newTargetId =
							languageCodeMetadataMappings[languageNameToLanguageCodeMapping[languageOptions[newIndex]]].id
					end

					local old_lang = this.LanguageSelectorMode.CurrentLanguage
					local new_lang = languageOptions[newIndex]
					if old_lang ~= new_lang then
						-- update current language when new language is selected
						this.LanguageSelectorMode.CurrentLanguage = new_lang
						reportSettingsChangeForAnalytics("experience_language", old_lang, new_lang)
					end

					local payload = {
						settingValue = {
							settingType = "LanguageFamily",
							settingTargetId = newTargetId,
						},
					}

					local userExperienceLanguageSettingsUpdateUrl = Url.GAME_INTERNATIONALIZATION_URL
						.. string.format("v1/user-localization-settings/universe/%d", game.GameId)
					local userExperienceLanguageSettingsUpdateRequest = HttpService:RequestInternal({
						Url = userExperienceLanguageSettingsUpdateUrl,
						Method = "POST",
						Headers = {
							["Content-Type"] = "application/json",
						},
						Body = HttpService:JSONEncode(payload),
					})

					-- Callback for API call to make upon completion
					-- If the POST succeeded then we should perform the call to
					-- game engine to update the locale
					-- This callback can be invoked simply with "true" to set
					-- the locale without needing to wait for a POST request to succeed
					local function callback(success, errorMsg)
						if success then
							-- Status updated succeeded, update the game locale
							-- to reflect the changes
							prevIndex = newIndex
							if newIndex == 1 then
								LocalPlayer:SetExperienceSettingsLocaleId(sourceLocaleCode)
							else
								local newLanguageCode = languageNameToLanguageCodeMapping[languageOptions[newIndex]]
								LocalPlayer:SetExperienceSettingsLocaleId(
									languageCodeMetadataMappings[newLanguageCode].localeCode
								)
							end
						else
							log:warning(
								"Request to update user experience language status failed, keeping language toggle disabled for the remainder of the session. Error: "
									.. errorMsg
							)
							-- Reset dropdown selection to the remembered
							-- selection before the index change since the POST failed
							isResettingIndex = true
							this.LanguageSelectorMode:SetSelectionIndex(prevIndex)
						end

						-- Reset interactability to true since we are done
						-- processing a dropdown change
						this.LanguageSelectorMode:SetInteractable(true)
					end

					if RunService:IsStudio() then
						-- Don't bother performing the POST request if running from
						-- Studio and just flip the toggle
						-- Feature will thus still be emulated in Studio, but have
						-- no effect on the setting from the Roblox Player
						callback(true, nil)
					elseif isResettingIndex then
						-- The index change is a result of an index reset from
						-- a POST failure, so we don't want to fire another POST request
						isResettingIndex = false
						callback(true, nil)
					else
						-- Call is made from client and is not from handling an
						-- index reset, so POST to remember the preference update
						userExperienceLanguageSettingsUpdateRequest:Start(function(reqSuccess, reqResponse)
							local success = false
							local err = nil
							if not reqSuccess then
								err = "User Experience Language Settings Update Request: Connection error"
							elseif reqResponse.StatusCode == 401 then
								err = "User Experience Language Settings Update Request: Unauthorized"
							elseif reqResponse.StatusCode < 200 or reqResponse.StatusCode >= 400 then
								err = "User Experience Language Settings Update Request Status Code: "
									.. reqResponse.StatusCode
							else
								-- reqSuccess == true and StatusCode >= 200 and StatusCode < 400
								log:info(
									"User Experience Language Settings Update Request succeeded with code: "
										.. reqResponse.StatusCode
								)
								success = true
							end
							if not success then
								log:warning(
									"GameSettings language selector toggle: Failed to update user experience language status from GameInternationalization API for "
										.. userExperienceLanguageSettingsUpdateUrl
										.. " with error message: "
										.. err
								)
							end
							callback(success, err)
						end)
					end
				end

				this.LanguageSelectorMode.IndexChanged:connect(toggleTranslation)
			end
		end

		local function experienceSupportedLanguagesCallback(previousCallsSuccess, earliestErr)
			if previousCallsSuccess then
				userExperienceLanguageSettingRequest:Start(function(reqSuccess, reqResponse)
					local success = false
					local err = nil
					if not reqSuccess then
						err = "User Experience Language Setting Request: Connection error"
					elseif reqResponse.StatusCode == 401 then
						err = "User Experience Language Setting Request: Unauthorized"
					elseif reqResponse.StatusCode < 200 or reqResponse.StatusCode >= 400 then
						err = "User Experience Language Setting Request Status code: " .. reqResponse.StatusCode
					else
						-- reqSuccess == true and StatusCode >= 200 and StatusCode < 400
						success, err = pcall(function()
							local json = HttpService:JSONDecode(reqResponse.Body)
							local localizationSettingValue = json.userUniverseLocalizationSettingValue
							if localizationSettingValue == nil then
								-- A proper status code without an actual setting value was returned
								-- indicates no existing preferred setting, but NOT a
								-- failure.
								playerPreferredLanguageCode = playerLanguageCode
								return
							end

							if localizationSettingValue.settingType == "SourceOrTranslation" then
								-- 1 indicates source is desired, anything else
								-- indicates the player's language is desired
								if localizationSettingValue.settingTargetId == 1 then
									playerPreferredLanguageCode = sourceLanguageCode
								else
									playerPreferredLanguageCode = playerLanguageCode
								end
							end

							if localizationSettingValue.settingType == "LanguageFamily" then
								-- The player has a preferred language target
								-- ID, but only actually set the preferred code
								-- if the ID maps to an existing language code
								if languageIdToLanguageCodeMapping[localizationSettingValue.settingTargetId] == nil then
									playerPreferredLanguageCode = playerLanguageCode
								else
									playerPreferredLanguageCode =
										languageIdToLanguageCodeMapping[localizationSettingValue.settingTargetId]
								end
							end
						end)
					end
					if not success then
						log:warning(
							"GameSettings language selector initialization: Failed to get response from GameInternationalization API for "
								.. userExperienceLanguageSettingsUrl
								.. " with error message: "
								.. err
						)
					end
					userExperienceLanguageSettingsCallback(success, err)
				end)
			else
				userExperienceLanguageSettingsCallback(false, earliestErr)
			end
		end

		local function experienceSourceLanguageCallback(previousCallsSuccess, earliestErr)
			if previousCallsSuccess then
				experienceSupportedLanguagesRequest:Start(function(reqSuccess, reqResponse)
					local success = false
					local err = nil
					if not reqSuccess then
						err = "Experience Supported Language Request: Connection error"
					elseif reqResponse.StatusCode == 401 then
						err = "Experience Supported Language Request: Unauthorized"
					elseif reqResponse.StatusCode < 200 or reqResponse.StatusCode >= 400 then
						err = "Experience Supported Language Request Status code: " .. reqResponse.StatusCode
					else
						success, err = pcall(function()
							local json = HttpService:JSONDecode(reqResponse.Body)
							-- Populate table of supported language codes
							for key, obj in pairs(json.data) do
								supportedLanguageCodes[key] = obj.languageCode
							end
						end)
					end

					if not success then
						log:warning(
							"GameSettings language selector initialization: Failed to get response from Localization API for "
								.. experienceSupportedLanguagesUrl
								.. " with error message: "
								.. err
						)
					end

					if earliestErr == nil then
						earliestErr = err
					end

					experienceSupportedLanguagesCallback(success and previousCallsSuccess, earliestErr)
				end)
			else
				experienceSupportedLanguagesCallback(false, earliestErr)
			end
		end

		local function localeCodeToLanguageCodeMappingCallback(previousCallsSuccess, earliestErr)
			if previousCallsSuccess then
				experienceSourceLanguageRequest:Start(function(reqSuccess, reqResponse)
					local success = false
					local err = nil
					if not reqSuccess then
						err = "Experience Source Language Request: Connection error"
					elseif reqResponse.StatusCode == 401 then
						err = "Experience Source Language Request: Unauthorized"
					elseif reqResponse.StatusCode < 200 or reqResponse.StatusCode >= 400 then
						err = "Experience Source Language Status code: " .. reqResponse.StatusCode
					else
						-- reqSuccess == true and StatusCode >= 200 and StatusCode < 400
						success, err = pcall(function()
							local json = HttpService:JSONDecode(reqResponse.Body)
							-- Get the source language code and use the metadata
							-- available from the previous call to also get
							-- source locale code and source language name
							sourceLanguageCode = json.languageCode
							sourceLocaleCode = languageCodeMetadataMappings[sourceLanguageCode].localeCode
						end)
					end
					if not success then
						log:warning(
							"GameSettings language selector initialization: Failed to get response from GameInternationalization API for "
								.. experienceSourceLanguageUrl
								.. " with error message: "
								.. err
						)
					end

					-- If we haven't hit an error yet then this is potentially the
					-- earliest error
					if earliestErr == nil then
						earliestErr = err
					end

					experienceSourceLanguageCallback(success and previousCallsSuccess, earliestErr)
				end)
			else
				experienceSourceLanguageCallback(false, earliestErr)
			end
		end

		localeCodeToLanguageCodeMappingRequest:Start(function(reqSuccess, reqResponse)
			local success = false
			local err = nil
			if not reqSuccess then
				err = "Locale Code to Language Code Mapping Request: Connection error"
			elseif reqResponse.StatusCode == 401 then
				err = "Locale Code to Language Code Mapping Request: Unauthorized"
			elseif reqResponse.StatusCode < 200 or reqResponse.StatusCode >= 400 then
				err = "Locale Code to Language Code Mapping Request Status code: " .. reqResponse.StatusCode
			else
				-- reqSuccess == true and StatusCode >= 200 and StatusCode < 400
				success, err = pcall(function()
					local json = HttpService:JSONDecode(reqResponse.Body)
					-- Populate language code metadata structure, language
					-- ID to language code reverse lookup, language ID to
					-- language code lookup, and player language
					-- name/language code
					for key, obj in pairs(json.data) do
						local t_languageCode = obj.locale.language.languageCode
						local t_localeCode = obj.locale.locale
						local t_languageName = obj.locale.language.name
						local t_languageId = obj.locale.language.id
						languageCodeMetadataMappings[t_languageCode] = {
							localeCode = t_localeCode,
							languageName = t_languageName,
							id = t_languageId,
						}

						languageIdToLanguageCodeMapping[t_languageId] = t_languageCode
						languageNameToLanguageCodeMapping[t_languageName] = t_languageCode

						if obj.locale.locale == playerLocaleCode:gsub("-", "_") then
							playerLanguageCode = obj.locale.language.languageCode
						end
					end
				end)
			end
			if not success then
				log:warning(
					"GameSettings language selector initialization: Failed to get response from Localization API for "
						.. localeCodeToLanguageCodeMappingUrl
						.. " with error message: "
						.. err
				)
			end

			localeCodeToLanguageCodeMappingCallback(success, err)
		end)
	end

	local function getChatTranslationLayerData(layerName)
		local chatTranslationLayerData = {
			ChatTranslationEnabled = false,
			ChatTranslationToggleEnabled = false,
		}

		if not layerName or layerName == "" then
			return chatTranslationLayerData
		end

		-- Override layer name for channel testing
		if layerName == "override" then
			chatTranslationLayerData.ChatTranslationEnabled = true
			return chatTranslationLayerData
		end

		-- Wait for IXP to initialize to avoid checking layer data before it's ready
		-- Can potentially block up to the timeout set for IXPController (default 5000 ms)
		if (GetFFlagChatTranslationWaitForIXP()) then
			IXPServiceWrapper:WaitForInitialization()
		end

		local layerSuccess, layerData = pcall(function()
			return IXPServiceWrapper:GetLayerData(layerName)
		end)

		if layerSuccess then
			-- After launching Chat Translation, should be On by default
			if GetFFlagChatTranslationNewDefaults() then
				chatTranslationLayerData.ChatTranslationEnabled = layerData.ChatTranslationEnabled or true
				chatTranslationLayerData.ChatTranslationToggleEnabled = layerData.ChatTranslationToggleEnabled or false
			else
				chatTranslationLayerData.ChatTranslationEnabled = layerData.chatTranslationEnabled or false
				chatTranslationLayerData.ChatTranslationToggleEnabled = layerData.chatTranslationToggleEnabled or false
			end
		end

		return chatTranslationLayerData
	end

	local function createVolumeOptions()
		local startVolumeLevel = math.floor(GameSettings.MasterVolume * 10)
		this.VolumeFrame, this.VolumeLabel, this.VolumeSlider =
			utility:AddNewRow(this, if FFlagRenameVolumeToMainVolume
				then RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.MainVolume")
				else "Volume", "Slider", 10, startVolumeLevel)
		this.VolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["VolumeFrame"]

		-- ROBLOX FIXME: We should express the "Sounds" folder statically in the project config
		local volumeSound = Instance.new("Sound", (game:GetService("CoreGui").RobloxGui :: any).Sounds)
		volumeSound.Name = "VolumeChangeSound"
		volumeSound.SoundId = "rbxasset://sounds/uuhhh.mp3"

		this.VolumeSlider.ValueChanged:connect(function(newValue)
			local oldValue
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				oldValue = math.floor((GameSettings.MasterVolume * 10) + 0.5)
			end

			local soundPercent = newValue / 10
			volumeSound.Volume = soundPercent
			volumeSound:Play()
			GameSettings.MasterVolume = soundPercent

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics("volume", oldValue, math.floor((GameSettings.MasterVolume * 10) + 0.5))
			end
			reportSettingsForAnalytics()
		end)
	end

	local function createPartyVoiceVolumeOptions()
		local startVolumeLevel = math.floor(GameSettings.PartyVoiceVolume * 10)
		local previousValue = startVolumeLevel
		this.PartyVoiceVolumeFrame, this.PartyVoiceVolumeLabel, this.PartyVoiceVolumeSlider =
			utility:AddNewRow(this, "Party Voice Volume", "Slider", 10, startVolumeLevel)
		this.PartyVoiceVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["PartyVoiceVolumeFrame"]

		if GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty() then
			this.PartyVoiceVolumeFrame.Visible = CrossExperienceVoiceManager.hasExperienceStarted
			CrossExperienceVoiceManager.ExperienceJoined.Event:Connect(function()
				this.PartyVoiceVolumeFrame.Visible = true
			end)
			CrossExperienceVoiceManager.ExperienceLeft.Event:Connect(function()
				this.PartyVoiceVolumeFrame.Visible = false
			end)
		end

		this.PartyVoiceVolumeSlider.ValueChanged:connect(function(newValue)
			local oldValue
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				oldValue = if previousValue ~= nil then math.floor((previousValue * 10) + 0.5) else 0
			end

			local soundPercent = newValue / 10
			GameSettings.PartyVoiceVolume = soundPercent

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics("party_voice_volume", oldValue, math.floor((newValue * 10) + 0.5))
			end
			reportSettingsForAnalytics()
		end)
	end

	local function createCallVolumeOptions()
		if FriendsCallingService == nil or GetFriendsCallingStore == nil then
			return
		end
		local friendsCallingStore = GetFriendsCallingStore(false)

		local callVolumeLevel = 10
		this.CallVolumeFrame, _, this.CallVolumeSlider =
			utility:AddNewRow(this, "Call Volume", "Slider", 10, callVolumeLevel)
		this.CallVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["CallVolumeFrame"]
		this.CallVolumeFrame.Visible = false

		local seededCallId: string? = nil
		this.CallVolumeDisposeEffect = Signals.createEffect(function(scope)
			local call = friendsCallingStore.getCall(scope)
			local activeCall = if call and call.phase == Enum.FriendsCallingPhase.Active then call else nil
			this.CallVolumeFrame.Visible = activeCall ~= nil

			-- Seeded once per call, because the engine's volume trails the slider while it is dragged.
			if activeCall and activeCall.callId ~= seededCallId then
				seededCallId = activeCall.callId
				callVolumeLevel = math.floor(activeCall.volume * 10 + 0.5)
				this.CallVolumeSlider:SetValue(callVolumeLevel)
			end
		end)

		this.CallVolumeSlider.ValueChanged:connect(function(newValue)
			if newValue == callVolumeLevel then
				return
			end
			local oldValue = callVolumeLevel
			callVolumeLevel = newValue
			FriendsCallingService:SetVolume(newValue / 10)
			if FFlagFriendsCallingDebugTraceLua and logFriendsCallingTelemetry ~= nil then
				logFriendsCallingTelemetry(
					TelemetrySurface.GameSettings,
					TelemetryEvent.UserSetVolumeSlider,
					TelemetryEventType.UserAction,
					seededCallId,
					{
						new = newValue,
						old = oldValue,
					}
				)
			end

			reportSettingsChangeForAnalytics("call_volume", oldValue, newValue)
			reportSettingsForAnalytics()
		end)
	end

	local function createVoiceChatVolumeOptions()
		local startVolumeLevel = voiceChatVolumeToSlider(GameSettings.VoiceChatVolume)
		local translationOk, voiceChatVolumeLabel = pcall(function()
			return locales:Format("CoreScripts.InGameMenu.GameSettings.VoiceChatVolume")
		end)
		if not translationOk then
			voiceChatVolumeLabel = "Voice Chat Volume"
			log:debug(
				"[GameSettings] createVoiceChatVolumeOptions failed to get translation for Voice Chat Volume label, using placeholder text instead"
			)
		end
		this.VoiceChatVolumeFrame, this.VoiceChatVolumeLabel, this.VoiceChatVolumeSlider =
			utility:AddNewRow(this, voiceChatVolumeLabel, "Slider", VOICE_CHAT_VOLUME_SLIDER_MAX, startVolumeLevel)
		this.VoiceChatVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["VoiceChatVolumeFrame"]
		this.VoiceChatVolumeFrame.Visible = false

		if FFlagVoiceVolumeControlsDisableInteractionWhenNoMasterVolume then
			local function updateVoiceChatVolumeSliderInteractable(masterVolumeSliderValue: number?)
				local masterVolumeAtZero = if masterVolumeSliderValue ~= nil
					then masterVolumeSliderValue == 0
					else GameSettings.MasterVolume == 0

				if masterVolumeAtZero then
					this.VoiceChatVolumeSlider:SetZIndex(1)
					this.VoiceChatVolumeLabel.ZIndex = 1
					this.VoiceChatVolumeSlider:SetInteractable(false)
				else
					this.VoiceChatVolumeSlider:SetZIndex(2)
					this.VoiceChatVolumeLabel.ZIndex = 2
					this.VoiceChatVolumeSlider:SetInteractable(true)
				end
			end

			updateVoiceChatVolumeSliderInteractable()
			this.VolumeSlider.ValueChanged:connect(updateVoiceChatVolumeSliderInteractable)
		end

		this.VoiceChatVolumeSlider.ValueChanged:connect(function(newValue)
			local oldValue
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				oldValue = voiceChatVolumeToSlider(GameSettings.VoiceChatVolume)
			end

			GameSettings.VoiceChatVolume = voiceChatVolumeFromSlider(newValue)
			if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast then 
				if this.maxVoiceChatVolumeDuringSession ~= nil then
					this.maxVoiceChatVolumeDuringSession =
						math.max(this.maxVoiceChatVolumeDuringSession, GameSettings.VoiceChatVolume)
				end
			end

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics(
					"voice_chat_volume",
					oldValue,
					voiceChatVolumeToSlider(GameSettings.VoiceChatVolume)
				)
			end
			reportSettingsForAnalytics()
		end)
	end

	local function createHapticsToggle()
		local initialIndex = GameSettings.HapticStrength == 0 and 1 or 2

		local hapticsFrameText = if getAppFeaturePolicies().getShouldUseVibrationInsteadOfHaptics() then locales:Format("CoreScripts.InGameMenu.Vibration") else "Haptics"

		this.HapticsFrame, _, this.HapticsSelector =
			utility:AddNewRow(this, hapticsFrameText, "Selector", { "Off", "On" }, initialIndex)
		this.HapticsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["HapticsFrame"]

		this.HapticsSelector.IndexChanged:connect(function(newIndex)
			local oldValue = GameSettings.HapticStrength

			if newIndex == 2 then
				GameSettings.HapticStrength = 1
			else
				GameSettings.HapticStrength = 0
			end

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics("haptics_toggle", oldValue, GameSettings.HapticStrength)
			end
			reportSettingsForAnalytics()
		end)
	end

	local function createCameraInvertedOptions()
		local initialIndex = 1
		local success = pcall(function()
			if GameSettings.CameraYInverted == true then
				initialIndex = 2
			end
		end)

		if success == false then
			return
		end

		this.CameraInvertedFrame, _, this.CameraInvertedSelector =
			utility:AddNewRow(this, "Camera Inverted", "Selector", { "Off", "On" }, initialIndex)
		this.CameraInvertedFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["CameraInvertedFrame"]
		settingsDisabledInVR[this.CameraInvertedFrame] = true

		this.CameraInvertedSelector.IndexChanged:connect(function(newIndex)
			local oldValue
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				oldValue = GameSettings.CameraYInverted
			end

			if newIndex == 2 then
				GameSettings.CameraYInverted = true
			else
				GameSettings.CameraYInverted = false
			end

			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				reportSettingsChangeForAnalytics("camera_y_inverted", oldValue, GameSettings.CameraYInverted)
			end
			reportSettingsForAnalytics()
		end)
	end

	local function setCameraSensitivity(newValue)
		local sensitivityType
		local oldValue
		if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				sensitivityType = "gamepad"
				oldValue = GameSettings.GamepadCameraSensitivity
			end
			GameSettings.GamepadCameraSensitivity = newValue
		end
		if UserInputService.MouseEnabled then
			if GetFFlagEnableExplicitSettingsChangeAnalytics() then
				sensitivityType = "mouse"
				oldValue = GameSettings.MouseSensitivityFirstPerson.X
			end

			local newVectorValue = Vector2.new(newValue, newValue)
			GameSettings.MouseSensitivityFirstPerson = newVectorValue
			GameSettings.MouseSensitivityThirdPerson = newVectorValue
		end

		if
			GetFFlagEnableExplicitSettingsChangeAnalytics()
			and typeof(oldValue) == "number"
			and typeof(newValue) == "number"
		then
			reportSettingsChangeForAnalytics(
				"camera_sensitivity",
				tonumber(string.format("%.2f", oldValue)),
				tonumber(string.format("%.2f", newValue)),
				{
					sensitivity_type = sensitivityType,
				}
			)
		end
		reportSettingsForAnalytics()
	end

	local function createMouseOptions()
		local MinMouseSensitivity = 0.2

		-- equations below map a function to include points (0, 0.2) (5, 1) (10, 4)
		-- where x is the slider position, y is the mouse sensitivity
		local function translateEngineMouseSensitivityToGui(engineSensitivity)
			-- 0 <= y <= 1: x = (y - 0.2) / 0.16
			-- 1 <= y <= 4: x = (y + 2) / 0.6
			local guiSensitivity = (engineSensitivity <= 1) and math.floor((engineSensitivity - 0.2) / 0.16 + 0.5)
				or math.floor((engineSensitivity + 2) / 0.6 + 0.5)
			return (engineSensitivity <= MinMouseSensitivity) and 0 or guiSensitivity
		end

		local function translateGuiMouseSensitivityToEngine(guiSensitivity)
			-- 0 <= x <= 5:  y = 0.16 * x + 0.2
			-- 5 <= x <= 10: y = 0.6 * x - 2
			local engineSensitivity = (guiSensitivity <= 5) and (0.16 * guiSensitivity + 0.2)
				or (0.6 * guiSensitivity - 2)
			return (engineSensitivity <= MinMouseSensitivity) and MinMouseSensitivity or engineSensitivity
		end

		local startMouseLevel = translateEngineMouseSensitivityToGui(GameSettings.MouseSensitivity)

		------------------ 3D Sensitivity ------------------
		-- affects both first and third person.
		local AdvancedMouseSteps = 10
		local textBoxWidth = 60
		local textBoxPadding = 20
		local canSetSensitivity = true
		local _MouseAdvancedStart = tostring(GameSettings.MouseSensitivityFirstPerson.X)

		this.MouseAdvancedFrame, this.MouseAdvancedLabel, this.MouseAdvancedEntry =
			utility:AddNewRow(this, "Camera Sensitivity", "Slider", AdvancedMouseSteps, startMouseLevel)
		this.MouseAdvancedFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["MouseAdvancedFrame"]
		settingsDisabledInVR[this.MouseAdvancedFrame] = true

		this.MouseAdvancedEntry.SliderFrame.Size = UDim2.new(
			this.MouseAdvancedEntry.SliderFrame.Size.X.Scale,
			this.MouseAdvancedEntry.SliderFrame.Size.X.Offset - textBoxWidth - textBoxPadding,
			this.MouseAdvancedEntry.SliderFrame.Size.Y.Scale,
			this.MouseAdvancedEntry.SliderFrame.Size.Y.Offset - 6
		)
		this.MouseAdvancedEntry.SliderFrame.Position = UDim2.new(
			this.MouseAdvancedEntry.SliderFrame.Position.X.Scale,
			this.MouseAdvancedEntry.SliderFrame.Position.X.Offset - textBoxWidth - textBoxPadding,
			this.MouseAdvancedEntry.SliderFrame.Position.Y.Scale,
			this.MouseAdvancedEntry.SliderFrame.Position.Y.Offset
		)
		this.MouseAdvancedLabel.ZIndex = 2
		this.MouseAdvancedEntry:SetInteractable(true)

		local textBox = Create("TextBox")({
			Name = "CameraSensitivityTextBox",
			TextColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0.8, 0.8, 0.8),
			BackgroundColor3 = Color3.new(0.2, 0.2, 0.2),
			Font = Theme.font(Enum.Font.SourceSans),
			TextSize = Theme.textSize(18),
			Size = UDim2.new(0, textBoxWidth, 0.8, 0),
			Position = UDim2.new(1, textBoxPadding / 2, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			ZIndex = 3,
			Selectable = false,
			Parent = this.MouseAdvancedEntry.SliderFrame,
			BorderSizePixel = 0,
		})

		Create("UICorner")({
			CornerRadius = Theme.DefaultCornerRadius,
			Parent = textBox,
		})

		local function setMouseSensitivityText(num)
			-- Round the number to 3 decimal places
			num = math.floor(num * 1000 + 0.5) / 1000
			local str = string.format("%.3f", num)

			-- Remove trailing zeros and the decimal point if it's the last character
			textBox.Text = tostring(tonumber(str))
		end

		setMouseSensitivityText(GameSettings.MouseSensitivityFirstPerson.X)

		this.MouseAdvancedEntry:SetValue(
			translateEngineMouseSensitivityToGui(GameSettings.MouseSensitivityFirstPerson.X)
		)

		function clampMouseSensitivity(value)
			if value < 0.0 then
				value = -value
			end

			-- * assume a minimum that allows a 16000 dpi mouse a full 800mm travel for 360deg
			--   ~0.0029: min of 0.001 seems ok.
			-- * assume a max that allows a 400 dpi mouse a 360deg travel in 10mm
			--   ~9.2: max of 10 seems ok, but users will want to have a bit of fun with crazy settings.
			if value > 100.0 then
				value = 100.0
			elseif value < 0.001 then
				value = 0.001
			end

			return value
		end

		function setMouseSensitivity(newValue, widgetOrigin)
			if not canSetSensitivity then
				return
			end

			setCameraSensitivity(newValue)

			canSetSensitivity = false
			do
				if widgetOrigin ~= this.MouseAdvancedEntry then
					this.MouseAdvancedEntry:SetValue(translateEngineMouseSensitivityToGui(newValue))
				end

				setMouseSensitivityText(newValue)
			end
			canSetSensitivity = true
		end

		textBox.FocusLost:connect(function()
			this.MouseAdvancedEntry:SetInteractable(true)

			local num = tonumber((string.match(textBox.Text, "([%d%.]+)")))

			if num then
				setMouseSensitivity(clampMouseSensitivity(num), textBox)
			else
				setMouseSensitivity(GameSettings.MouseSensitivityFirstPerson.X, textBox)
			end
		end)

		textBox.Focused:connect(function()
			this.MouseAdvancedEntry:SetInteractable(false)
		end)

		this.MouseAdvancedEntry.ValueChanged:connect(function(newValue)
			newValue = clampMouseSensitivity(newValue)
			newValue = translateGuiMouseSensitivityToEngine(newValue)
			setMouseSensitivity(newValue, this.MouseAdvancedEntry)
		end)
	end

	local function createGamepadOptions()
		local GamepadSteps = 10
		local MinGamepadCameraSensitivity = 0.2
		-- equations below map a function to include points (0, 0.2) (5, 1) (10, 4)
		-- where x is the slider position, y is the mouse sensitivity
		local function translateEngineGamepadSensitivityToGui(engineSensitivity)
			-- 0 <= y <= 1: x = (y - 0.2) / 0.16
			-- 1 <= y <= 4: x = (y + 2) / 0.6
			local guiSensitivity = (engineSensitivity <= 1) and math.floor((engineSensitivity - 0.2) / 0.16 + 0.5)
				or math.floor((engineSensitivity + 2) / 0.6 + 0.5)
			return (engineSensitivity <= MinGamepadCameraSensitivity) and 0 or guiSensitivity
		end
		local function translateGuiGamepadSensitivityToEngine(guiSensitivity)
			-- 0 <= x <= 5:  y = 0.16 * x + 0.2
			-- 5 <= x <= 10: y = 0.6 * x - 2
			local engineSensitivity = (guiSensitivity <= 5) and (0.16 * guiSensitivity + 0.2)
				or (0.6 * guiSensitivity - 2)
			return (engineSensitivity <= MinGamepadCameraSensitivity) and MinGamepadCameraSensitivity
				or engineSensitivity
		end
		local startGamepadLevel = translateEngineGamepadSensitivityToGui(GameSettings.GamepadCameraSensitivity)
		------------------ Basic Gamepad Sensitivity Slider ------------------
		-- basic quantized sensitivity with a weird number of settings.
		local SliderLabel = "Camera Sensitivity"
		this.GamepadSensitivityFrame, this.GamepadSensitivityLabel, this.GamepadSensitivitySlider =
			utility:AddNewRow(this, SliderLabel, "Slider", GamepadSteps, startGamepadLevel)
		this.GamepadSensitivityFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["GamepadSensitivityFrame"]
		this.GamepadSensitivitySlider.ValueChanged:connect(function(newValue)
			setCameraSensitivity(translateGuiGamepadSensitivityToEngine(newValue))
		end)
	end

	local function createOverscanOption()
		local showOverscanScreen = function()
			-- FIXME: Cyclic module dependency, cast to any to appease typechecker
			local MenuModule = require(RobloxGui.Modules.Settings.SettingsHub) :: any
			local overscan
			overscan = require(RobloxGui.Modules.Shell.Components.Overscan10ft.Overscan)
			overscan = require(RobloxGui.Modules.Settings.Components.OverscanWrapper)(overscan)

			local roact = require(CorePackages.Packages.Roact)
			local overscanComponent = nil

			local props = {}
			props.onUnmount = function()
				if overscanComponent then
					roact.unmount(overscanComponent)

					-- show settings menu and give back movement
					ContextActionService:UnbindCoreAction("RbxStopOverscanMovement")
					MenuModule:SetVisibility(true, true)
				end
			end
			props.ImageVisible = false
			props.BackgroundTransparency = 0.2

			-- hide settings menu
			MenuModule:SetVisibility(false, true)

			-- override all bindings for movement
			local noOpFunc = function() end
			ContextActionService:BindCoreAction(
				"RbxStopOverscanMovement",
				noOpFunc,
				false,
				Enum.UserInputType.Gamepad1,
				Enum.UserInputType.Gamepad2,
				Enum.UserInputType.Gamepad3,
				Enum.UserInputType.Gamepad4
			)

			local overscanElement
			overscanElement = roact.createElement(overscan, props)
			overscanComponent = roact.mount(overscanElement, RobloxGui, tostring(overscan))
		end

		local adjustButton, adjustText, setButtonRowRef =
			utility:MakeStyledButton("AdjustButton", "Adjust", UDim2.new(0, 300, 1, -20), showOverscanScreen, this)
		adjustText.Font = Theme.font(Enum.Font.SourceSans)
		adjustButton.Position = UDim2.new(1, -400, 0, 12)
		adjustButton.Size = UDim2.new(0, 300, 0, 40)
		adjustButton.Position = UDim2.new(1, -400, 0.5, 0)
		adjustButton.AnchorPoint = Vector2.new(0, 0.5)

		if RunService:IsStudio() then
			adjustButton.Selectable = false
			adjustButton.Active = false
			adjustButton.Enabled.Value = false
			adjustText.TextColor3 = Color3.fromRGB(100, 100, 100)
		end

		local row = utility:AddNewRowObject(this, "Safe Zone", adjustButton)
		row.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["OverscanAdjustButton"]
		setButtonRowRef(row)
	end

	------------------------------------------------------
	------------------
	------------------ Developer Console -----------------
	local function createDeveloperConsoleOption()
		-- makes button in settings menu to open dev console
		local function makeDevConsoleOption()
			local function onOpenDevConsole()
				local devConsoleMaster = require(script.Parent.Parent.Parent.DevConsoleMaster)
				if devConsoleMaster then
					devConsoleMaster:SetVisibility(true)
					-- FIXME: Cyclic module dependency, cast to any to appease typechecker
					local MenuModule = require(script.Parent.Parent.SettingsHub) :: any
					if MenuModule then
						MenuModule:SetVisibility(false)
					end
					reportSettingsChangeForAnalytics("dev_console", "", "pressed")
				end
			end

			if FFlagFixDeveloperConsoleButtonSizeAndPositioning then
				local devConsoleButton, devConsoleText, setButtonRowRef = utility:MakeStyledButton(
					"DevConsoleButton",
					"Open",
					UDim2.new(1, 0, 1, -20),
					onOpenDevConsole,
					this
				)
				devConsoleText.Font = Theme.font(Enum.Font.SourceSans)
				devConsoleButton.Size = UDim2.new(0.6, -10, 0, 35)
				devConsoleButton.Position = UDim2.new(0.4, 10, 0.5, 0)
				devConsoleButton.AnchorPoint = Vector2.new(0, 0.5)

				-- Nil for spacing parameter, true for auto spacing the left hand label
				local row = utility:AddNewRowObject(this, "Developer Console", devConsoleButton, nil, true)
				row.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["DeveloperConsoleButton"]
				setButtonRowRef(row)
			else
				local devConsoleButton, devConsoleText, setButtonRowRef = utility:MakeStyledButton(
					"DevConsoleButton",
					"Open",
					UDim2.new(0, 300, 1, -20),
					onOpenDevConsole,
					this
				)
				devConsoleText.Font = Theme.font(Enum.Font.SourceSans)
				devConsoleButton.Size = UDim2.new(0.6, -10, 0, 35)
				devConsoleButton.Position = UDim2.new(1, -400, 0.5, 0)
				devConsoleButton.AnchorPoint = Vector2.new(0, 0.5)

				local row = utility:AddNewRowObject(this, "Developer Console", devConsoleButton)
				row.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["DeveloperConsoleButton"]
				setButtonRowRef(row)
			end
		end

		if RunService:IsStudio() then
			makeDevConsoleOption()
		else
			spawn(function()
				--only show option if player has edit access
				if PlayerPermissionsModule.CanPlayerManagePlaceAsync(Players.LocalPlayer) then
					makeDevConsoleOption()
				end
			end)
		end
	end

	local function createUiToggleOptions()
		if FFlagUserFreecamGuiDestabilization or FFlagUserShowGuiHideToggles then
			local selectorTypes = {
				{ label = "Custom", type = Enum.GuiType.Custom, layoutOrderKey = "UiToggleRowCustom" },
				{
					label = "CustomBillboards",
					type = Enum.GuiType.CustomBillboards,
					layoutOrderKey = "UiToggleRowBillboards",
				},
				{
					label = "PlayerNameplates",
					type = Enum.GuiType.PlayerNameplates,
					layoutOrderKey = "UiToggleRowNameplates",
				},
			}
			local onLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
			local offLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

			this.uiToggleSelectors = {}

			for idx, selectorType in selectorTypes do
				local label =
					RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.GuiVisibility.ShowGuiType", {
						GuiType = selectorType.label,
					})
				local row, frame, selector = utility:AddNewRow(this, label, "Selector", { onLabel, offLabel }, 1)
				row.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER[selectorType.layoutOrderKey]

				selector.IndexChanged:Connect(function(newIndex)
					local prevIndex = if GuiService:GetGuiIsVisible(selectorType.type) then 1 else 2

					if prevIndex ~= newIndex then
						GuiService:ToggleGuiIsVisibleIfAllowed(selectorType.type)
					end
				end)

				this.uiToggleSelectors[selectorType.label] = {
					label = label,
					type = selectorType.type,
					row = row,
					frame = frame,
					selector = selector,
				}
			end

			local freecamLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.GuiVisibility.Freecam")
			this.freecamRow, this.freecamFrame, this.freecamSelector =
				utility:AddNewRow(this, freecamLabel, "Selector", { offLabel, onLabel }, 1)
			this.freecamRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["FreecamToggleRow"]

			this.freecamSelector.IndexChanged:Connect(function(newIndex)
				local enabled = newIndex == 2
				local freecamScript = LocalPlayer:FindFirstChild("FreecamScript", true)
				if not freecamScript then
					warn("Freecam not present")
					return
				end

				freecamScript:SetAttribute("FreecamEnabled", enabled)
			end)
		else
			local uiToggleOptions = {
				"All visible",
				"Hide nameplates/bubble chat",
			}
			this.uiToggleRow, this.uiToggleFrame, this.uiToggleSelector =
				utility:AddNewRow(this, "BillboardGui Visibility", "Selector", uiToggleOptions, 1)
			this.uiToggleRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["UiToggleRow"]

			this.uiToggleSelector.IndexChanged:connect(function(newIndex)
				GuiService:ToggleGuiIsVisibleIfAllowed(Enum.GuiType.PlayerNameplates)
			end)
		end
	end

	local function updateUiToggleSelection()
		if FFlagUserFreecamGuiDestabilization or FFlagUserShowGuiHideToggles then
			-- If the toggle doesn't exist, we probably don't have permission to change this
			if not this.uiToggleSelectors then
				return
			end

			for _, selector in this.uiToggleSelectors do
				local newIndex = if GuiService:GetGuiIsVisible(selector.type) then 1 else 2

				if newIndex ~= selector.selector:GetSelectedIndex() then
					selector.selector:SetSelectionIndex(newIndex)
				end
			end

			local freecamScript = LocalPlayer:FindFirstChild("FreecamScript", true)
			if freecamScript then
				local enabled = freecamScript:GetAttribute("FreecamEnabled")
				local index = if enabled then 2 else 1
				this.freecamSelector:SetSelectionIndex(index)
			end
		else
			-- If the toggle doesn't exist, we probably don't have permission to change this
			if not this.uiToggleSelector then
				return
			end

			local newIndex
			if GuiService:GetGuiIsVisible(Enum.GuiType.PlayerNameplates) then
				newIndex = 1
			else
				newIndex = 2
			end

			if newIndex == this.uiToggleSelector:GetSelectedIndex() then
				return
			end

			this.uiToggleSelector:SetSelectionIndex(newIndex)
		end
	end

	local function isValidDeviceList(deviceNames, deviceGuids, index)
		return deviceNames
			and deviceGuids
			and index
			and #deviceNames > 0
			and index > 0
			and index <= #deviceNames
			and #deviceNames == #deviceGuids
	end

	------------------------------------------------------
	------------------
	------------------ Input/Output Audio Device ---------
	local function SwitchOutputDevice(deviceName, deviceGuid)
		SoundService:SetOutputDevice(deviceName, deviceGuid)
		log:info("[SwitchOutputDevice] Setting SS Speaker Device To {} {}", deviceName, deviceGuid)
	end

	local function createDeviceOptions(deviceType)
		local selectedIndex = this[deviceType .. "DeviceIndex"] or 0
		local options = this[deviceType .. "DeviceNames"] or {}
		local guids = this[deviceType .. "DeviceGuids"] or {}

		local deviceLabel = (deviceType == VOICE_CHAT_DEVICE_TYPE.Input)
				and RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.InputDevice")
			or RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.OutputDevice")
		this[deviceType .. "DeviceFrame"], _, this[deviceType .. "DeviceSelector"] =
			utility:AddNewRow(this, deviceLabel, "Selector", options, selectedIndex)
		this[deviceType .. "DeviceFrame"].LayoutOrder = (deviceType == VOICE_CHAT_DEVICE_TYPE.Input)
				and SETTINGS_MENU_LAYOUT_ORDER["DeviceFrameInput"]
			or SETTINGS_MENU_LAYOUT_ORDER["DeviceFrameOutput"]

		this[deviceType .. "DeviceInfo"] = {
			Name = selectedIndex > 0 and options[selectedIndex] or nil,
			Guid = selectedIndex > 0 and guids[selectedIndex] or nil,
		}

		this[deviceType .. "PrevDeviceName"] = this[deviceType .. "DeviceInfo"].Name

		local indexChangedInvocations = 0
		local indexChangedDelay = GetFIntVoiceChatDeviceChangeDebounceDelay()
		this[deviceType .. "DeviceSelector"].IndexChanged:connect(function(newIndex)
			if
				this[deviceType .. "DeviceInfo"].Name == this[deviceType .. "DeviceNames"][newIndex]
				and this[deviceType .. "DeviceInfo"].Guid == this[deviceType .. "DeviceGuids"][newIndex]
			then
				return
			end

			local currentInvocation = indexChangedInvocations + 1
			indexChangedInvocations = currentInvocation
			wait(indexChangedDelay)
			local changeDevice = currentInvocation == indexChangedInvocations

			if changeDevice then
				indexChangedInvocations = 0
				this[deviceType .. "DeviceInfo"] = {
					Name = this[deviceType .. "DeviceNames"][newIndex],
					Guid = this[deviceType .. "DeviceGuids"][newIndex],
				}

				local deviceName = this[deviceType .. "DeviceInfo"].Name
				local deviceGuid = this[deviceType .. "DeviceInfo"].Guid

				if this.VoiceChatOptionsEnabled then
					VoiceChatServiceManager:SwitchDevice(deviceType, deviceName, deviceGuid)
				else
					SwitchOutputDevice(deviceName, deviceGuid)
				end
				if GetFFlagEnableCrossExpVoice() then
					log:debug("[GameSettings] Changing {} device to {} {} ", deviceType, deviceName, deviceGuid)
					if deviceType == VOICE_CHAT_DEVICE_TYPE.Input then
						CrossExperienceVoiceManager:changeInputDevice(deviceName, deviceGuid)
					else
						CrossExperienceVoiceManager:changeOutputDevice(deviceName, deviceGuid)
					end
				end
				reportSettingsChangeForAnalytics(deviceType, this[deviceType .. "PrevDeviceName"], deviceName)
				this[deviceType .. "PrevDeviceName"] = deviceName
			end
		end)
	end

	local function createBadgeVisibilityOptions()
		spawn(function()
			local isInExperienceNameEnabled = 2
			if PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(LocalPlayer) then
				isInExperienceNameEnabled = 1
			end
			local onLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Show")
			local offLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Hide")
			local badgeDisplayLabel = if FFlagUpdateVisibilitySettingsCopy then
				RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MyBadges") else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.DisplayBadges")
			local badgeDisplayDescription = RobloxTranslator:FormatByKey("Feature.SettingsHub.Description.PeoplesNames")
			this.badgeVisibleRow, this.badgeVisibleFrame, this.badgeVisibleSelector =
				utility:AddNewRow(this, badgeDisplayLabel, "Selector", { offLabel, onLabel }, isInExperienceNameEnabled, nil, badgeDisplayDescription)
			this.badgeVisibleRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["BadgeVisibilityFrame"]

			this.badgeVisibleSelector.IndexChanged:connect(function(newIndex)
				GameSettings.BadgeVisible = newIndex == 2
				PlayerPermissionsModule.SetPlayerInExperienceNameEnabled(LocalPlayer, newIndex == 1)
			end)
		end)
	end

	local function createChatModerationOptions()
		local localization = {
			title = "CoreScripts.InGameMenu.GameSettings.ReadOnlyView",
			description = "CoreScripts.InGameMenu.GameSettings.ReadOnlyViewDescription",
			on = "InGame.CommonUI.Label.On",
			off = "InGame.CommonUI.Label.Off",
		}

		this.ChatModerationFrame, _, this.ChatModerationSelector = utility:AddNewRow(
			this,
			locales:Format(localization.title),
			"Selector",
			{ locales:Format(localization.off), locales:Format(localization.on) },
			1,
			nil,
			locales:Format(localization.description)
		)
		this.ChatModerationFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["ChatModerationFrame"]
		this.ChatModerationFrame.Visible = false

		local getChatModerationStore = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetChatModerationStore
		local chatModerationStore = getChatModerationStore(false)

		-- We do not dispose of this effect since this menu is not unmounted.
		this.ChatModerationDisposeEffect = Signals.createEffect(function(scope)
			this.ChatModerationFrame.Visible = chatModerationStore.getIsSettingVisible(scope)

			local enabled = chatModerationStore.getIsSettingEnabled(scope)
			local index = if enabled then 2 else 1
			if this.ChatModerationSelector:GetSelectedIndex() ~= index then
				this.ChatModerationSelector:SetSelectionIndex(index)
			end
		end)
		this.ChatModerationSelector.IndexChanged:connect(function(newIndex)
			local isEnabled = newIndex == 2
			chatModerationStore.setIsSettingEnabled(isEnabled)
			reportSettingsChangeForAnalytics("moderate_chat", not isEnabled, isEnabled)
		end)
		-- Fetches whether the user has the chat moderation permission. This will trigger updates in the store.
		chatModerationStore.initialize()
	end

	local function createAIRephraseSettingOptions()
		local title = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AIRephraseMessages")
		local description = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AIRephraseMessagesDescription")
		local onLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
		local offLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

		this.AIRephraseFrame, _, this.AIRephraseSelector = utility:AddNewRow(
			this,
			title,
			"Selector",
			{ offLabel, onLabel },
			1,
			nil,
			description
		)
		this.AIRephraseFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["AIRephraseFrame"]
		this.AIRephraseFrame.Visible = false

		local getUserChatSettingsStore =
			require(CorePackages.Workspace.Packages.ExpChat).Stores.GetUserChatSettingsStore
		local aiRephraseSettingStore = getUserChatSettingsStore.getAIRephraseSettingStore(false)
		local debounceDelay = GetFIntDebounceAIRephraseSettingDelay()
		local useDebounce = debounceDelay > 0
		local previousIndex = if aiRephraseSettingStore.getIsSettingEnabled(false) then 2 else 1

		-- We do not dispose of this effect since this menu is not unmounted.
		this.AIRephraseDisposeEffect = Signals.createEffect(function(scope)
			this.AIRephraseFrame.Visible = aiRephraseSettingStore.getIsSettingVisible(scope)

			local enabled = aiRephraseSettingStore.getIsSettingEnabled(scope)
			local index = if enabled then 2 else 1
			if this.AIRephraseSelector:GetSelectedIndex() ~= index then
				previousIndex = index
				this.AIRephraseSelector:SetSelectionIndex(index)
			end
		end)

		local onAIRephraseIndexChanged = function(newIndex)
			if newIndex == previousIndex then
				return
			end
			local isEnabled = newIndex == 2

			task.spawn(function()
				local success = TextChatService:OnUserChatSettingUpdateAsync(
					"allowAIRephrase",
					if isEnabled then "Enabled" else "Disabled"
				)
				if success then
					aiRephraseSettingStore.setIsSettingEnabled(isEnabled)
					previousIndex = newIndex
					reportSettingsChangeForAnalytics("ai_rephrase", not isEnabled, isEnabled)
				else
					this.AIRephraseSelector:SetSelectionIndex(previousIndex)
				end
			end)
		end
		if FFlagExpChatDebounceRephraseIndexSelection then
			if useDebounce then
				local pendingThread = nil
				this.AIRephraseSelector.IndexChanged:connect(function(newIndex)
					if pendingThread then
						task.cancel(pendingThread)
					end
					pendingThread = task.delay(debounceDelay, function()
						pendingThread = nil
						onAIRephraseIndexChanged(newIndex)
					end)
				end)
			else
				this.AIRephraseSelector.IndexChanged:connect(onAIRephraseIndexChanged)
			end
		else
			this.AIRephraseSelector.IndexChanged:connect(if useDebounce then throttle(debounceDelay, onAIRephraseIndexChanged) else onAIRephraseIndexChanged)
		end
	end

	local function createChatSummariesSettingOptions()
		local title = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.ChatSummaries")
		local description = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.ChatSummariesDescription")
		local onLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
		local offLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

		this.ChatSummariesFrame, _, this.ChatSummariesSelector = utility:AddNewRow(
			this,
			title,
			"Selector",
			{ offLabel, onLabel },
			1,
			nil,
			description
		)
		this.ChatSummariesFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["ChatSummariesFrame"]
		this.ChatSummariesFrame.Visible = false

		local getUserChatSettingsStore =
			require(CorePackages.Workspace.Packages.ExpChat).Stores.GetUserChatSettingsStore
		local chatSummariesSettingStore = getUserChatSettingsStore.getChatSummariesSettingStore(false)
		local debounceDelay = GetFIntDebounceChatSummariesSettingDelay()
		local useDebounce = debounceDelay > 0
		local previousIndex = if chatSummariesSettingStore.getIsSettingEnabled(false) then 2 else 1

		-- We do not dispose of this effect since this menu is not unmounted.
		this.ChatSummariesDisposeEffect = Signals.createEffect(function(scope)
			this.ChatSummariesFrame.Visible = chatSummariesSettingStore.getIsSettingVisible(scope)

			local enabled = chatSummariesSettingStore.getIsSettingEnabled(scope)
			local index = if enabled then 2 else 1
			if this.ChatSummariesSelector:GetSelectedIndex() ~= index then
				previousIndex = index
				this.ChatSummariesSelector:SetSelectionIndex(index)
			end
		end)

		local onChatSummariesIndexChanged = function(newIndex)
			if newIndex == previousIndex then
				return
			end
			local isEnabled = newIndex == 2

			task.spawn(function()
				local success = TextChatService:OnUserChatSettingUpdateAsync(
					"AllowThirdPartySummary",
					if isEnabled then "Enabled" else "Disabled"
				)
				if success then
					chatSummariesSettingStore.setIsSettingEnabled(isEnabled)
					previousIndex = newIndex
					reportSettingsChangeForAnalytics("chat_summaries", not isEnabled, isEnabled)
				else
					this.ChatSummariesSelector:SetSelectionIndex(previousIndex)
				end
			end)
		end
		if useDebounce then
			local pendingThread = nil
			this.ChatSummariesSelector.IndexChanged:connect(function(newIndex)
				if pendingThread then
					task.cancel(pendingThread)
				end
				pendingThread = task.delay(debounceDelay, function()
					pendingThread = nil
					onChatSummariesIndexChanged(newIndex)
				end)
			end)
		else
			this.ChatSummariesSelector.IndexChanged:connect(onChatSummariesIndexChanged)
		end
	end

	local function createVoiceTypingModeSettingOptions()
		-- Selector index -> ExpChat DictationMode value.
		local MODES = { "standard", "continuous" }

		-- Don't panic if we're missing translations
		local function formatWithFallback(key: string, fallback: string): string
			local ok, text = pcall(function()
				return locales:Format(key)
			end)
			if not ok then
				log:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", key)
				return fallback
			end
			return text
		end

		this.VoiceTypingModeFrame, _, this.VoiceTypingModeSelector = utility:AddNewRow(
			this,
			formatWithFallback("CoreScripts.InGameMenu.GameSettings.VoiceTypingMode", "Voice typing mode"),
			"Selector",
			{
				formatWithFallback("CoreScripts.InGameMenu.GameSettings.VoiceTypingModeStandard", "Manual Send"),
				formatWithFallback("CoreScripts.InGameMenu.GameSettings.VoiceTypingModeContinuous", "Auto Send"),
			},
			1
		)
		this.VoiceTypingModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["VoiceTypingModeFrame"]

		local getDictationModeSettingStore =
			require(CorePackages.Workspace.Packages.ExpChat).Stores.GetDictationModeSettingStore
		local dictationModeSettingStore = getDictationModeSettingStore(false)

		-- We do not dispose of this effect since this menu is not unmounted.
		this.VoiceTypingModeDisposeEffect = Signals.createEffect(function(scope)
			local index = table.find(MODES, dictationModeSettingStore.getMode(scope)) or 1
			if this.VoiceTypingModeSelector:GetSelectedIndex() ~= index then
				this.VoiceTypingModeSelector:SetSelectionIndex(index)
			end
		end)

		this.VoiceTypingModeSelector.IndexChanged:connect(function(newIndex)
			local oldMode = dictationModeSettingStore.getMode(false)
			local newMode = MODES[newIndex]
			if newMode == nil or newMode == oldMode then
				return
			end
			dictationModeSettingStore.setMode(newMode)
			reportSettingsChangeForAnalytics("voice_typing_mode", oldMode, newMode)
		end)
	end

	local function createChatNotificationsSettingOptions()
		local ToastNotification = require(CorePackages.Workspace.Packages.ToastNotification)
		local ToastNotificationSnoozeManager = ToastNotification.ToastNotificationSnoozeManager.default
		local NotificationGroups = ToastNotification.NotificationGroups
		local ToastNotificationTypeModule = ToastNotification.ToastNotificationTypeModule
		local NotificationSnoozedSignal = ToastNotification.Signals.NotificationSnoozedSignal
		local NotificationTypeEnum = ToastNotificationTypeModule.NotificationTypeEnum
		local SnoozeActionEnum = ToastNotificationTypeModule.SnoozeActionEnum

		local CHAT_NOTIFICATIONS_VALUES = {
			Off = 1,
			On = 2,
		}

		local title = RobloxTranslator:FormatByKey("Feature.Chat.Label.InGameFriendsChatNotifications")
		local onLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
		local offLabel = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

		local function getSelectorIndex()
			return if ToastNotificationSnoozeManager:isSnoozedNotificationType(NotificationTypeEnum.ChatNewMessage) then CHAT_NOTIFICATIONS_VALUES.Off else CHAT_NOTIFICATIONS_VALUES.On
		end

		local previousIndex = getSelectorIndex()

		this.ChatNotificationsFrame, _, this.ChatNotificationsSelector = utility:AddNewRow(
			this,
			title,
			"Selector",
			{ offLabel, onLabel },
			previousIndex
		)
		this.ChatNotificationsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ChatNotificationsFrame

		this.ChatNotificationsSelector.IndexChanged:connect(function(newIndex)
			if newIndex == previousIndex then
				return
			end

			local wasEnabled = previousIndex == CHAT_NOTIFICATIONS_VALUES.On
			local isEnabled = newIndex == CHAT_NOTIFICATIONS_VALUES.On
			previousIndex = newIndex

			if isEnabled then
				ToastNotificationSnoozeManager:unmuteNotification({
					notificationType = NotificationGroups.ChatLandingNotificationsGroup,
					context = "InGameSettings",
				})
			else
				ToastNotificationSnoozeManager:snoozeNotification({
					notificationType = NotificationGroups.ChatLandingNotificationsGroup,
					durationMinutes = -1, -- -1 represents an indefinite snooze time
					context = "InGameSettings",
				})
			end

			reportSettingsChangeForAnalytics("chat_notifications", wasEnabled, isEnabled)
		end)

		-- Keep selector in sync when muted/unmuted from other entrypoints
		NotificationSnoozedSignal:connect(function(params)
			if params.notificationType ~= NotificationTypeEnum.ChatNewMessage then
				return
			end

			local index = if params.actionType == SnoozeActionEnum.Mute
				then CHAT_NOTIFICATIONS_VALUES.Off
				else CHAT_NOTIFICATIONS_VALUES.On
			if this.ChatNotificationsSelector:GetSelectedIndex() ~= index then
				previousIndex = index
				this.ChatNotificationsSelector:SetSelectionIndex(index)
			end
		end)

		-- Timed snoozes can expire without a signal; refresh when the Settings tab is shown.
		this.Displayed.Event:Connect(function()
			local index = getSelectorIndex()
			if this.ChatNotificationsSelector:GetSelectedIndex() ~= index then
				previousIndex = index
				this.ChatNotificationsSelector:SetSelectionIndex(index)
			end
		end)
	end

	------------------------------------------------------
	------------------
	------------------ Video Camera Device ---------------
	local function createCameraDeviceOptions()
		local selectedIndex = this[CAMERA_DEVICE_INDEX_KEY] or 1
		local options = this[CAMERA_DEVICE_NAMES_KEY] or {}
		local guids = this[CAMERA_DEVICE_GUID_KEY] or {}

		local deviceLabel = VideoPromptVideoCamera
		this[CAMERA_DEVICE_FRAME_KEY], _, this[CAMERA_DEVICE_SELECTOR_KEY] =
			utility:AddNewRow(this, deviceLabel, "Selector", options, selectedIndex)
		this[CAMERA_DEVICE_FRAME_KEY].LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER[CAMERA_DEVICE_FRAME_KEY]

		this[CAMERA_DEVICE_INFO_KEY] = {
			Name = selectedIndex > 0 and options[selectedIndex] or nil,
			Guid = selectedIndex > 0 and guids[selectedIndex] or nil,
		}

		this.prevCameraDeviceName = this[CAMERA_DEVICE_INFO_KEY].Name

		this[CAMERA_DEVICE_SELECTOR_KEY].IndexChanged:connect(function(newIndex)
			if
				this[CAMERA_DEVICE_INFO_KEY].Name == this[CAMERA_DEVICE_NAMES_KEY][newIndex]
				and this[CAMERA_DEVICE_INFO_KEY].Guid == this[CAMERA_DEVICE_GUID_KEY][newIndex]
			then
				return
			end

			this[CAMERA_DEVICE_INFO_KEY] = {
				Name = this[CAMERA_DEVICE_NAMES_KEY][newIndex],
				Guid = this[CAMERA_DEVICE_GUID_KEY][newIndex],
			}

			local deviceGuid = this[CAMERA_DEVICE_INFO_KEY].Guid
			log:info("Changed webcam to: {}", deviceGuid)
			UserGameSettings.DefaultCameraID = deviceGuid
			reportSettingsChangeForAnalytics(
				"video_camera",
				this.prevCameraDeviceName or "None",
				this[CAMERA_DEVICE_INFO_KEY].Name
			)
			this.prevCameraDeviceName = this[CAMERA_DEVICE_INFO_KEY].Name
		end)
	end

	local function updateAudioDevices(deviceType)
		local success, deviceNames, deviceGuids, selectedIndex = pcall(function()
			if deviceType == VOICE_CHAT_DEVICE_TYPE.Input then
				return SoundService:GetInputDevices()
			end
			return SoundService:GetOutputDevices()
		end)

		if success and isValidDeviceList(deviceNames, deviceGuids, selectedIndex) then
			if deviceGuids[1] == "" then
				deviceNames[1] = locales:Format("CoreScripts.InGameMenu.GameSettings.Default") .. " (" .. deviceNames[1] .. ")"
			end

			this[deviceType .. "DeviceNames"] = deviceNames
			this[deviceType .. "DeviceGuids"] = deviceGuids
			this[deviceType .. "DeviceIndex"] = selectedIndex
		else
			if GetFFlagVoiceChatUILogging() then
				log:warning("Errors in get {} device info", deviceType)
			end
			this[deviceType .. "DeviceNames"] = {}
			this[deviceType .. "DeviceGuids"] = {}
			this[deviceType .. "DeviceIndex"] = 0
		end

		if not this[deviceType .. "DeviceSelector"] then
			createDeviceOptions(deviceType)
		else
			this[deviceType .. "DeviceSelector"]:UpdateOptions(deviceNames)
			this[deviceType .. "DeviceSelector"]:SetSelectionIndex(selectedIndex)
		end
	end

	local function updateVoiceChatDevices(deviceType)
		if deviceType ~= VOICE_CHAT_DEVICE_TYPE.Input and deviceType ~= VOICE_CHAT_DEVICE_TYPE.Output then
			if GetFFlagVoiceChatUILogging() then
				log:warning("{} is not supported in VoiceChat devices", deviceType)
			end
		end

		local success, deviceNames, deviceGuids, selectedIndex = pcall(function()
			if deviceType == VOICE_CHAT_DEVICE_TYPE.Input then
				return SoundService:GetInputDevices()
			else
				return SoundService:GetOutputDevices()
			end
		end)

		if
			success
			and isValidDeviceList(deviceNames, deviceGuids, selectedIndex)
		then
			if deviceGuids[1] == "" then
				deviceNames[1] = locales:Format("CoreScripts.InGameMenu.GameSettings.Default") .. " (" .. deviceNames[1] .. ")"
			end

			this[deviceType .. "DeviceNames"] = deviceNames
			this[deviceType .. "DeviceGuids"] = deviceGuids
			this[deviceType .. "DeviceIndex"] = selectedIndex
		else
			if GetFFlagVoiceChatUILogging() then
				if #deviceNames > 0 then
					log:warning(
						"Errors in get {} device info success: {}",
						deviceType,
						success
					)
				else
					log:warning("Empty deviceNames list for {}", deviceType)
				end
			end
			this[deviceType .. "DeviceNames"] = {}
			this[deviceType .. "DeviceGuids"] = {}
			this[deviceType .. "DeviceIndex"] = 0
		end

		if not this[deviceType .. "DeviceSelector"] then
			createDeviceOptions(deviceType)
		else
			this[deviceType .. "DeviceSelector"]:UpdateOptions(deviceNames)
			this[deviceType .. "DeviceSelector"]:SetSelectionIndex(selectedIndex)
		end

		if this[deviceType .. "DeviceFrame"] then
			if #deviceNames > 0 then
				this[deviceType .. "DeviceFrame"].Visible = true
			else
				this[deviceType .. "DeviceFrame"].Visible = false
			end
		end
	end

	local function updateCameraDevices()
		local devs = VideoCaptureService:GetCameraDevices()
		local deviceNames = {}
		local deviceGuids = {}
		local selectedIndex = 1
		table.insert(deviceNames, VideoPromptSystemDefault)
		table.insert(deviceGuids, "{DefaultDeviceGuid}")
		for guid, name in pairs(devs) do
			if guid == UserGameSettings.DefaultCameraID then
				selectedIndex = #deviceNames + 1
			end
			table.insert(deviceNames, name)
			table.insert(deviceGuids, guid)
		end

		this[CAMERA_DEVICE_NAMES_KEY] = deviceNames
		this[CAMERA_DEVICE_GUID_KEY] = deviceGuids
		this[CAMERA_DEVICE_INDEX_KEY] = 0

		if not this[CAMERA_DEVICE_SELECTOR_KEY] then
			createCameraDeviceOptions()
		else
			this[CAMERA_DEVICE_SELECTOR_KEY]:UpdateOptions(deviceNames)
		end
		this[CAMERA_DEVICE_SELECTOR_KEY]:SetSelectionIndex(selectedIndex)
	end

	local deviceChangedConnection = nil
	local videoCameraDeviceChangedConnection = nil

	local function updateAudioOptions()
		if this.VoiceChatOptionsEnabled then
			updateVoiceChatDevices(VOICE_CHAT_DEVICE_TYPE.Input)
			updateVoiceChatDevices(VOICE_CHAT_DEVICE_TYPE.Output)
		else
			if GetFFlagEnableCrossExpVoice() and CrossExperienceVoiceManager:getIsConnected() then
				updateAudioDevices(VOICE_CHAT_DEVICE_TYPE.Input)
			end
			updateAudioDevices(VOICE_CHAT_DEVICE_TYPE.Output)
		end
	end

	local function setupDeviceChangedListener()
		if SoundService.DeviceListChanged then
			deviceChangedConnection = SoundService.DeviceListChanged:Connect(function()
				if this.PageOpen then
					updateAudioOptions()
				end
			end)
		end
	end

	local function setupVideoCameraDeviceChangedListener()
		if VideoCaptureService.DevicesChanged then
			videoCameraDeviceChangedConnection = VideoCaptureService.DevicesChanged:Connect(function()
				if this.PageOpen then
					updateCameraDevices()
				end
			end)
		end
	end

	local function teardownDeviceChangedListener()
		if SoundService.DeviceListChanged and deviceChangedConnection then
			deviceChangedConnection:Disconnect()
		end
	end

	local function teardownVideoCameraDeviceChangedListener()
		if VideoCaptureService.DevicesChanged and videoCameraDeviceChangedConnection then
			videoCameraDeviceChangedConnection:Disconnect()
			videoCameraDeviceChangedConnection = nil
		end
	end

	local uiScaleDisplayPollConnection = nil
	local uiScaleViewportChangedConnection = nil
	local uiScaleCurrentCameraChangedConnection = nil

	local function setupUIScaleViewportChangedListener()
		if not RUUserScalePreferenceAPI then
			return
		end

		if FFlagUIScaleEngineOptions and not uiScaleDisplayPollConnection then
			-- DPR and monitor changes have no Lua signal, so re-read the options on a short poll while the page is open.
			-- CLI-236864: use a GuiService UI Scale options changed event instead of polling.
			local elapsed = 0
			uiScaleDisplayPollConnection = RunService.Heartbeat:Connect(function(delta)
				elapsed += delta
				if elapsed >= 0.1 and this.PageOpen then
					elapsed = 0
					refreshUIScaleRows()
				end
			end)
		end

		local function rebindToCurrentCamera()
			if uiScaleViewportChangedConnection then
				uiScaleViewportChangedConnection:Disconnect()
				uiScaleViewportChangedConnection = nil
			end
			local camera = workspace.CurrentCamera
			if not camera then
				return
			end
			uiScaleViewportChangedConnection = camera
				:GetPropertyChangedSignal("ViewportSize"):Connect(function()
					if this.PageOpen then
						if FFlagUIScaleEngineOptions then
							refreshUIScaleRows()
						else
							createUIScaleOptions()
						end
					end
				end)
		end

		rebindToCurrentCamera()
		-- workspace.CurrentCamera can be replaced (e.g. camera scripts swapping cameras);
		-- rebind the ViewportSize listener to whichever camera is current.
		uiScaleCurrentCameraChangedConnection = workspace
			:GetPropertyChangedSignal("CurrentCamera"):Connect(rebindToCurrentCamera)
	end

	local function teardownUIScaleViewportChangedListener()
		if uiScaleDisplayPollConnection then
			uiScaleDisplayPollConnection:Disconnect()
			uiScaleDisplayPollConnection = nil
		end
		if uiScaleViewportChangedConnection then
			uiScaleViewportChangedConnection:Disconnect()
			uiScaleViewportChangedConnection = nil
		end
		if uiScaleCurrentCameraChangedConnection then
			uiScaleCurrentCameraChangedConnection:Disconnect()
			uiScaleCurrentCameraChangedConnection = nil
		end
		-- Force createUIScaleOptions to re-validate the range on next open, since the viewport
		-- could have changed while the listener was torn down (menu closed).
		lastUIScaleMinHundredths = nil
		lastUIScaleMaxHundredths = nil
	end

	-- Check if voice chat is enabled
	local function checkVoiceChatOptions()
		if VoiceChatServiceManager:VoiceChatAvailable() then
			this.VoiceChatOptionsEnabled = true
		end
	end

	local function updateInputDeviceVisibility()
		local isVisible = this.VoiceChatOptionsEnabled
			or (GetFFlagEnableCrossExpVoice() and CrossExperienceVoiceManager:getIsConnected())
		if this[VOICE_CHAT_DEVICE_TYPE.Input .. "DeviceFrame"] then
			this[VOICE_CHAT_DEVICE_TYPE.Input .. "DeviceFrame"].Visible = isVisible
		end
	end

	local micPermissionsDenied = false
	local isProgrammaticChange
	if FFlagDifferentiateVoiceSelectorSystemAndUser then
		isProgrammaticChange = false
	end
	-- Display only: SetSelectionIndex fires IndexChanged with fromUser false, which the voice side effects ignore.
	local function syncSelectorToVoiceState(voiceStateOverride: Enum.VoiceChatState?)
		local selector = this.VoiceConnectDisconnectSelector
		if not selector then
			return
		end
		local displayState = VoiceChatServiceManager:GetVoiceToggleDisplayState(voiceStateOverride)
		local index = if displayState then VOICE_CONNECT_DISCONNECT_INDEX[displayState] else nil
		-- Re-setting the current index would replay the selection animation.
		if index and selector:GetSelectedIndex() ~= index then
			selector:SetSelectionIndex(index)
		end
	end
	local function createVoiceChatSelector()
		if FFlagVoiceSelectorAvailableAfterFae then
			if this.VoiceConnectDisconnectFrame and this.VoiceConnectDisconnectSelector then
				return
			end
		end

		local frameText = locales:Format("Feature.GameDetails.Label.VoiceChat")
		local disconnectedText = locales:Format("Feature.SettingsHub.Label.Disconnected")
		local connectedText = locales:Format("Feature.SettingsHub.Label.Connected")

		local initialIndex = if VoiceChatServiceManager:VoiceChatEnded() then 1 else 2
		this.VoiceConnectDisconnectFrame, _, this.VoiceConnectDisconnectSelector =
			utility:AddNewRow(this, frameText, "Selector", { disconnectedText, connectedText }, initialIndex)
		this.VoiceConnectDisconnectFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER[VOICE_CONNECT_DISCONNECT_SELECTOR_KEY]

		-- Update selector based on voice chat state changes
		local voiceService = VoiceChatServiceManager:getService()
		if FFlagVoiceConnectSelectorUserIntent then
			syncSelectorToVoiceState()
			-- Catches state changes missed while the menu was closed, e.g. being kicked from voice.
			this.Displayed.Event:Connect(function()
				syncSelectorToVoiceState()
			end)
		elseif voiceService and not FFlagDifferentiateVoiceSelectorSystemAndUser then
			voiceService.StateChanged:Connect(function(oldState, newState)
				if FFlagVoiceSelectorAvailableAfterFae then
					if oldState == newState then
						return
					elseif newState == (Enum :: any).VoiceChatState.Joined
						and this.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 2
					then
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
					elseif (newState == (Enum :: any).VoiceChatState.Ended
						or newState == (Enum :: any).VoiceChatState.Failed
						or newState == (Enum :: any).VoiceChatState.Idle)
						and this.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 1
					then
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
					end
				else
					if oldState == newState then
						return
					elseif newState == (Enum :: any).VoiceChatState.Joined then
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
					elseif VoiceChatServiceManager:VoiceChatEnded() then
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
					end
				end
			end)
		end

		local previousIndex = initialIndex
		local disconnectedIndex = 1
		local connectedIndex = 2

		local debounceDelay = GetFIntDebounceDisconnectButtonDelay()
		local useDebounce = debounceDelay > 0

		local onSelectorIndexChanged = function(newIndex)
			if newIndex == previousIndex then
				return
			end

			previousIndex = newIndex

			if FFlagDifferentiateVoiceSelectorSystemAndUser and isProgrammaticChange then
				return
			end

			if FFlagVoiceRewarmTelemetry then
				local universeId, placeId, playSessionId, voiceSessionId = VoiceChatServiceManager:GetConnectDisconnectButtonAnalyticsData(newIndex == connectedIndex)
				VoiceChatServiceManager.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId(
					"clicked", universeId, placeId, playSessionId, voiceSessionId, VoiceChatServiceManager.joinVoiceButtonContext
				)
			else
				VoiceChatServiceManager.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId(
					"clicked",
					VoiceChatServiceManager:GetConnectDisconnectButtonAnalyticsData(newIndex == connectedIndex)
				)
			end

			if newIndex == connectedIndex then
				VoiceChatServiceManager.pendingConnectionSource = VoiceConstants.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
				VoiceChatServiceManager:JoinVoice()
			else
				if FFlagVoiceSelectorIgnoreFailedStateDisconnect then
					-- Make sure :Leave() is not called in a failed state
					local service = VoiceChatServiceManager:getService()
					local voiceDownFromFailedState = service ~= nil and service.VoiceChatState == (Enum :: any).VoiceChatState.Failed
					if not VoiceChatServiceManager:VoiceChatEnded() and not voiceDownFromFailedState then
						VoiceChatServiceManager.pendingDisconnectReason = VoiceConstants.VOICE_DISCONNECT_REASON.USER_DISCONNECT
						VoiceChatServiceManager:Leave()
					end
				else
					if not VoiceChatServiceManager:VoiceChatEnded() then
						VoiceChatServiceManager.pendingDisconnectReason = VoiceConstants.VOICE_DISCONNECT_REASON.USER_DISCONNECT
						VoiceChatServiceManager:Leave()
					end
				end
			end

			if micPermissionsDenied then
				task.spawn(function()
					task.wait(0.5)
					if newIndex ~= disconnectedIndex then
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(disconnectedIndex)
					end
				end)
			end
		end

		if FFlagVoiceConnectSelectorUserIntent then
			local onUserToggled = function(newIndex)
				VoiceChatServiceManager:UserToggleVoice(newIndex == connectedIndex)

				if micPermissionsDenied and newIndex ~= disconnectedIndex then
					task.delay(0.5, function()
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(disconnectedIndex)
					end)
				end
			end
			local runUserToggled = if useDebounce then throttle(debounceDelay, onUserToggled) else onUserToggled
			if FFlagVoiceConnectSelectorDebounce and useDebounce then
				-- Trailing edge so the user's last press wins. The leading-edge throttle drops every press after the
				-- first in the window, so a quick off-then-on leaves voice off.
				runUserToggled = debounce(onUserToggled, debounceDelay)
			end
			this.VoiceConnectDisconnectSelector.IndexChanged:connect(function(newIndex, fromUser)
				-- This gate stops programmatic changes (such as voice chat getting into a failed state) from triggering the user-level side effects
				-- (such as storing the new voice connection state)
				if fromUser then
					runUserToggled(newIndex)
				end
			end)
		else
			this.VoiceConnectDisconnectSelector.IndexChanged:connect(
				if useDebounce then throttle(debounceDelay, onSelectorIndexChanged) else onSelectorIndexChanged
			)
		end

    	if FFlagVoiceChatSelectorReconnectFocus then
			this.VoiceConnectDisconnectFrame.SelectionChanged:Connect(function(_, previousSelection, newSelection)
				if (newSelection and previousSelection and previousSelection.Parent) and previousSelection.Parent.Name == frameText .. "Frame" and newSelection.Name == "ImageButton" and this.Active then
					GuiService.SelectedCoreObject = previousSelection
				end
			end)
		end

		VoiceChatServiceManager:subscribe("OnStateChanged", function(oldState, newState)
			if FFlagVoiceConnectSelectorUserIntent then
				syncSelectorToVoiceState(newState)
				return
			end

			if FFlagDifferentiateVoiceSelectorSystemAndUser then
				isProgrammaticChange = true
				if FFlagDebounceVoiceSelectorIndexChange then
					if 
						newState == (Enum :: any).VoiceChatState.Joined
						and this.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= connectedIndex
					then
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(connectedIndex)
					end
				else
					if newState == (Enum :: any).VoiceChatState.Joined then
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(connectedIndex)
					end
				end
			end

			if FFlagDebounceVoiceSelectorIndexChange then
				if 
					newState == (Enum :: any).VoiceChatState.Failed
					and this.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= disconnectedIndex
				then
					this.VoiceConnectDisconnectSelector:SetSelectionIndex(disconnectedIndex)
				end
			else
				if newState == (Enum :: any).VoiceChatState.Failed then
					this.VoiceConnectDisconnectSelector:SetSelectionIndex(disconnectedIndex)
				end
			end

			if FFlagDifferentiateVoiceSelectorSystemAndUser then
				if FFlagDeferProgrammaticChange then
					task.defer(function()
						isProgrammaticChange = false
					end)
				else
					isProgrammaticChange = false
				end
			end
		end)

		VoiceChatServiceManager:subscribe("OnRequestMicPermissionRejected", function()
			task.spawn(function()
				task.wait(0.5)
				micPermissionsDenied = true
				if FFlagVoiceConnectSelectorUserIntent then
					syncSelectorToVoiceState()
					return
				end
				if FFlagDifferentiateVoiceSelectorSystemAndUser then
					isProgrammaticChange = true
				end
				this.VoiceConnectDisconnectSelector:SetSelectionIndex(disconnectedIndex)
				if FFlagDifferentiateVoiceSelectorSystemAndUser then
					if FFlagDeferProgrammaticChange then
						task.defer(function()
							isProgrammaticChange = false
						end)
					else
						isProgrammaticChange = false
					end
				end
			end)
		end)
	end

	local function createVRComfortSettingOptions()
		local vrComfortSettingEnumValues = Enum.VRComfortSetting:GetEnumItems()
		local localizationKeys = {
			title = "CoreScripts.InGameMenu.PageTitle.VRComfortSettings",
			description = "CoreScripts.InGameMenu.GameSettings.ComfortSettingsDescription",
			["Enum.VRComfortSetting.Comfort"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingComfort",
			["Enum.VRComfortSetting.Normal"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingNormal",
			["Enum.VRComfortSetting.Expert"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingExpert",
			["Enum.VRComfortSetting.Custom"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingCustom",
			vignetteEnabled = "CoreScripts.InGameMenu.GameSettings.VignetteEnabled",
			steppedRotationEnabled = "CoreScripts.InGameMenu.GameSettings.VRSteppedRotationEnabled",
			thirdPersonFixedCamEnabled = "CoreScripts.InGameMenu.GameSettings.VRThirdPersonFixedCamEnabled",
			on = "InGame.CommonUI.Label.On",
			off = "InGame.CommonUI.Label.Off",
		}

		local vrComfortSettingLabels = {}
		for i, value in ipairs(vrComfortSettingEnumValues) do
			vrComfortSettingLabels[i] = locales:Format(localizationKeys[tostring(value)])
		end

		local vrComfortSettingIndex = table.find(vrComfortSettingEnumValues, GameSettings.VRComfortSetting)
		this.VRComfortSettingFrame, this.VRComfortSettingLabel, this.VRComfortSettingSelector = utility:AddNewRow(
			this,
			locales:Format(localizationKeys.title),
			"Selector",
			vrComfortSettingLabels,
			vrComfortSettingIndex,
			nil,
			locales:Format(localizationKeys.description)
		)
		this.VRComfortSettingFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["VRComfortSettingFrame"]

		local vrVignetteEnabledIndex = if GameSettings.VignetteEnabled then 1 else 2
		this.VRVignetteEnabledFrame, this.VRVignetteEnabledLabel, this.VRVignetteEnabledSelector = utility:AddNewRow(
			this,
			locales:Format(localizationKeys.vignetteEnabled),
			"Selector",
			{ locales:Format(localizationKeys.on), locales:Format(localizationKeys.off) },
			vrVignetteEnabledIndex
		)
		this.VRVignetteEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["VRVignetteEnabledFrame"]

		local vrSteppedRotationEnabledIndex = if GameSettings.VRSmoothRotationEnabled then 2 else 1
		this.VRSteppedRotationEnabledFrame, this.VRSteppedRotationEnabledLabel, this.VRSteppedRotationEnabledSelector =
			utility:AddNewRow(
				this,
				locales:Format(localizationKeys.steppedRotationEnabled),
				"Selector",
				{ locales:Format(localizationKeys.on), locales:Format(localizationKeys.off) },
				vrSteppedRotationEnabledIndex
			)
		this.VRSteppedRotationEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["VRSteppedRotationEnabledFrame"]

		local vrThirdPersonFixedCamEnabledIndex = if GameSettings.VRThirdPersonFollowCamEnabled then 2 else 1
		this.VRThirdPersonFixedCamEnabledFrame, this.VRThirdPersonFixedCamEnabledLabel, this.VRThirdPersonFixedCamEnabledSelector =
			utility:AddNewRow(
				this,
				locales:Format(localizationKeys.thirdPersonFixedCamEnabled),
				"Selector",
				{ locales:Format(localizationKeys.on), locales:Format(localizationKeys.off) },
				vrThirdPersonFixedCamEnabledIndex
			)
		this.VRThirdPersonFixedCamEnabledFrame.LayoutOrder =
			SETTINGS_MENU_LAYOUT_ORDER["VRThirdPersonFixedCamEnabledFrame"]

		local updateComfortSettingsInteractable = function(vrComfortSettingValue)
			if vrComfortSettingValue == Enum.VRComfortSetting.Custom then
				this.VRVignetteEnabledSelector:SetZIndex(2)
				this.VRVignetteEnabledLabel.ZIndex = 2
				this.VRVignetteEnabledSelector:SetInteractable(true)
				this.VRSteppedRotationEnabledSelector:SetZIndex(2)
				this.VRSteppedRotationEnabledLabel.ZIndex = 2
				this.VRSteppedRotationEnabledSelector:SetInteractable(true)
				this.VRThirdPersonFixedCamEnabledSelector:SetZIndex(2)
				this.VRThirdPersonFixedCamEnabledLabel.ZIndex = 2
				this.VRThirdPersonFixedCamEnabledSelector:SetInteractable(true)
			else
				this.VRVignetteEnabledSelector:SetZIndex(1)
				this.VRVignetteEnabledLabel.ZIndex = 1
				this.VRVignetteEnabledSelector:SetInteractable(false)
				this.VRSteppedRotationEnabledSelector:SetZIndex(1)
				this.VRSteppedRotationEnabledLabel.ZIndex = 1
				this.VRSteppedRotationEnabledSelector:SetInteractable(false)
				this.VRThirdPersonFixedCamEnabledSelector:SetZIndex(1)
				this.VRThirdPersonFixedCamEnabledLabel.ZIndex = 1
				this.VRThirdPersonFixedCamEnabledSelector:SetInteractable(false)
			end
		end

		this.VRComfortSettingSelector.IndexChanged:connect(function(newIndex)
			local enumValue = vrComfortSettingEnumValues[newIndex]
			GameSettings.VRComfortSetting = enumValue
			updateComfortSettingsInteractable(enumValue)
		end)
		updateComfortSettingsInteractable(GameSettings.VRComfortSetting)

		this.VRVignetteEnabledSelector.IndexChanged:connect(function(newIndex)
			if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
				GameSettings.VignetteEnabledCustomOption = newIndex == 1
			end
		end)

		this.VRSteppedRotationEnabledSelector.IndexChanged:connect(function(newIndex)
			if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
				GameSettings.VRSmoothRotationEnabledCustomOption = newIndex == 2
			end
		end)

		this.VRThirdPersonFixedCamEnabledSelector.IndexChanged:connect(function(newIndex)
			if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
				GameSettings.VRThirdPersonFollowCamEnabledCustomOption = newIndex == 2
			end
		end)

		GameSettings:GetPropertyChangedSignal("VRComfortSetting"):Connect(function()
			local index = table.find(vrComfortSettingEnumValues, GameSettings.VRComfortSetting)
			if this.VRComfortSettingSelector:GetSelectedIndex() ~= index then
				this.VRComfortSettingSelector:SetSelectionIndex(index)
			end
		end)

		GameSettings:GetPropertyChangedSignal("VignetteEnabled"):Connect(function()
			local index = if GameSettings.VignetteEnabled then 1 else 2
			if this.VRVignetteEnabledSelector:GetSelectedIndex() ~= index then
				this.VRVignetteEnabledSelector:SetSelectionIndex(index)
			end
		end)

		GameSettings:GetPropertyChangedSignal("VRSmoothRotationEnabled"):Connect(function()
			local index = if GameSettings.VRSmoothRotationEnabled then 2 else 1
			if this.VRSteppedRotationEnabledSelector:GetSelectedIndex() ~= index then
				this.VRSteppedRotationEnabledSelector:SetSelectionIndex(index)
			end
		end)

		GameSettings:GetPropertyChangedSignal("VRThirdPersonFollowCamEnabled"):Connect(function()
			local index = if GameSettings.VRThirdPersonFollowCamEnabled then 2 else 1
			if this.VRThirdPersonFixedCamEnabledSelector:GetSelectedIndex() ~= index then
				this.VRThirdPersonFixedCamEnabledSelector:SetSelectionIndex(index)
			end
		end)
	end -- of createVRComfortSettingOptions

	local function createVRSafetyBubbleModeOptions()
		local vrSafetyBubbleModeEnumValues = Enum.VRSafetyBubbleMode:GetEnumItems()
		local localizationKeys = {
			title = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeTitle",
			description = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeDescription",
			["Enum.VRSafetyBubbleMode.NoOne"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeNoOne",
			["Enum.VRSafetyBubbleMode.OnlyFriends"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeOnlyFriends",
			["Enum.VRSafetyBubbleMode.Anyone"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeAnyone",
		}

		local vrSafetyBubbleModeLabels = {}
		for i, value in ipairs(vrSafetyBubbleModeEnumValues) do
			vrSafetyBubbleModeLabels[i] = locales:Format(localizationKeys[tostring(value)])
		end

		local vrSafetyBubbleModeIndex = table.find(vrSafetyBubbleModeEnumValues, GameSettings.VRSafetyBubbleMode)
		task.defer(function()
			this.VRSafetyBubbleModeFrame, this.VRSafetyBubbleModeLabel, this.VRSafetyBubbleModeSelector =
				utility:AddNewRow(
					this,
					locales:Format(localizationKeys.title),
					"DropDown",
					vrSafetyBubbleModeLabels,
					vrSafetyBubbleModeIndex,
					nil,
					locales:Format(localizationKeys.description)
				)
			this.VRSafetyBubbleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER["VRSafetyBubbleModeFrame"]

			this.VRSafetyBubbleModeSelector.IndexChanged:connect(function(newIndex)
				local enumValue = vrSafetyBubbleModeEnumValues[newIndex]
				GameSettings.VRSafetyBubbleMode = enumValue
			end)

			GameSettings:GetPropertyChangedSignal("VRSafetyBubbleMode"):Connect(function()
				local index = table.find(vrSafetyBubbleModeEnumValues, GameSettings.VRSafetyBubbleMode)
				if this.VRSafetyBubbleModeSelector:GetSelectedIndex() ~= index then
					this.VRSafetyBubbleModeSelector:SetSelectionIndex(index)
				end
			end)
		end)
	end -- of createVRSafetyBubbleModeOptions

	this.VoiceChatOptionsEnabled = false
	local crossExperienceVoiceJoinedListener = nil
	local crossExperienceVoiceLeftListener = nil
	local teardownCrossExperienceVoiceListeners = nil
	if game:GetEngineFeature("VoiceChatSupported") then
		spawn(function()
			if ((not FFlagHideVoiceChatSelectorForFae and VoiceChatServiceManager:EligibleForFaeUpsell())
					or VoiceChatServiceManager:IsSeamlessVoice())
				and VoiceChatServiceManager:verifyUniverseAndPlaceCanUseVoice() then
				createVoiceChatSelector()

				if isVoiceFocused() and this.VoiceConnectDisconnectFrame then
					this.VoiceConnectDisconnectFrame.Visible = false
				end
				observeIsVoiceFocused(function(isFocused)
					if isFocused then
						if this.VoiceConnectDisconnectFrame then
							this.VoiceConnectDisconnectFrame.Visible = false
						end
					else
						if this.VoiceConnectDisconnectFrame then
							this.VoiceConnectDisconnectFrame.Visible = true
						end
					end
				end)
			end
			VoiceChatServiceManager:asyncInit()
				:andThen(function()
					VoiceChatService = VoiceChatServiceManager:getService()
					checkVoiceChatOptions()
					if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider and this.VoiceChatVolumeFrame then
						local function updateVoiceChatVolumeVisibility(stateOverride)
							local ok, err = pcall(function()
								local voiceChatService = game:GetService("VoiceChatService")
								local voiceChatInternal = VoiceChatServiceManager:getService()
								local currentState = if FFlagVoiceVolumeControlsFixSliderVisibilityOnEligibleGames
									then stateOverride or (voiceChatInternal and voiceChatInternal.VoiceChatState)
									else (voiceChatInternal and voiceChatInternal.VoiceChatState)
								local isConnected = currentState == (Enum :: any).VoiceChatState.Joined
								local audioApiEnabled = voiceChatService and voiceChatService.UseNewAudioApi
								local isPartyVoiceFocused = FFlagVoiceVolumeControlsSuppressInExperienceUiForPartyVoice
									and GetFFlagEnableCrossExpVoice()
									and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
									and isVoiceFocused()
								this.VoiceChatVolumeFrame.Visible =
									VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(
										isConnected,
										audioApiEnabled
									) and not isPartyVoiceFocused
							end)
							if not ok then
								log:debug("[GameSettings] updateVoiceChatVolumeVisibility ERROR:", err)
							end
						end
						updateVoiceChatVolumeVisibility()
						if
							FFlagVoiceVolumeControlsSuppressInExperienceUiForPartyVoice
							and GetFFlagEnableCrossExpVoice()
							and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
						then
							observeIsVoiceFocused(function()
								updateVoiceChatVolumeVisibility()
							end)
						end
						if FFlagVoiceVolumeControlsFixSliderVisibilityOnEligibleGames then
							VoiceChatServiceManager:subscribe("OnStateChanged", function(_, newState)
								updateVoiceChatVolumeVisibility(newState)
							end)
						else
							local voiceInternal = VoiceChatServiceManager:getService()
							if voiceInternal then
								voiceInternal.StateChanged:Connect(function()
									updateVoiceChatVolumeVisibility()
								end)
							end
						end
					end

					if FFlagVoiceSelectorAvailableAfterFae then
						if VoiceChatServiceManager:UserVoiceEnabled()
							and VoiceChatServiceManager:verifyUniverseAndPlaceCanUseVoice()
						then
							createVoiceChatSelector()
						end
					end

					-- Check volume settings. Show prompt if volume is 0
					if not GetFFlagEnableUniveralVoiceToasts() then
						VoiceChatServiceManager:CheckAndShowNotAudiblePrompt()
						local shouldSuppressVoiceChatVolumeToast =
							FFlagVoiceVolumeControlsSuppressInExperienceUiForPartyVoice
							and GetFFlagEnableCrossExpVoice()
							and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
							and isVoiceFocused()
						if
							FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
							and not shouldSuppressVoiceChatVolumeToast
						then
							VoiceChatServiceManager:ShowNotAudiblePromptVoiceChatVolume()
						end
					end

					if FFlagVoiceConnectSelectorUserIntent then
						syncSelectorToVoiceState()
					elseif FFlagDifferentiateVoiceSelectorSystemAndUser and FFlagDeferProgrammaticChange then
						isProgrammaticChange = true

						this.VoiceConnectDisconnectSelector:SetSelectionIndex(2)

						task.defer(function()
							isProgrammaticChange = false
						end)
					else
						this.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
					end
				end)
				:catch(function()
					if GetFFlagVoiceChatUILogging() then
						log:warning("Failed to init VoiceChatServiceManager")
					end

					-- Check mic permission settings. Show prompt if no permission
					if not GetFFlagEnableUniveralVoiceToasts() then
						VoiceChatServiceManager:CheckAndShowPermissionPrompt()
					end
				end)
		end)
	end
	if GetFFlagEnableCrossExpVoice() and (if isInExperienceUIVREnabled then not isSpatial() else true) then
		crossExperienceVoiceJoinedListener = CrossExperienceVoiceManager.ExperienceJoined.Event:Connect(function()
			updateInputDeviceVisibility()
		end)
		crossExperienceVoiceLeftListener = CrossExperienceVoiceManager.ExperienceLeft.Event:Connect(function()
			updateInputDeviceVisibility()
		end)
		teardownCrossExperienceVoiceListeners = function()
			if crossExperienceVoiceJoinedListener then
				crossExperienceVoiceJoinedListener:Disconnect()
				crossExperienceVoiceJoinedListener = nil
			end
			if crossExperienceVoiceLeftListener then
				crossExperienceVoiceLeftListener:Disconnect()
				crossExperienceVoiceLeftListener = nil
			end
		end
	end

	this.VideoOptionsEnabled = false
	local cameraPermissionGrantedListener = nil
	local teardownCameraPermissionGrantedListener = function()
		-- Garbage collection
		if cameraPermissionGrantedListener then
			cameraPermissionGrantedListener:disconnect()
			cameraPermissionGrantedListener = nil
		end
	end
	if (GetFFlagSelfViewCameraSettings()) and (if isInExperienceUIVREnabled then not isSpatial() else true) then
		local callback = function(response)
			this.VideoOptionsEnabled = response.hasCameraPermissions
		end

		if isCamEnabledForUserAndPlace() then
			-- Only render video options setting if it's enabled + eligible for user and enabled for place
			local shouldNotRequestPerms = true
			getCamMicPermissions(
				callback,
				{ PermissionsProtocol.Permissions.CAMERA_ACCESS :: string },
				shouldNotRequestPerms
			)

			if cameraPermissionGrantedListener then
				cameraPermissionGrantedListener:disconnect()
			end
			cameraPermissionGrantedListener = cameraDevicePermissionGrantedSignal:connect(function()
				-- Once we hear the granted signal, we'll show the Camera Device Game setting
				this.VideoOptionsEnabled = true
				updateCameraDevices()
				setupVideoCameraDeviceChangedListener()
			end)
		end
	end

	if not isInExperienceUIVREnabled then
		createCameraModeOptions(
			not isTenFootInterface
				and (UserInputService.TouchEnabled or UserInputService.MouseEnabled or UserInputService.KeyboardEnabled)
		)
	end

	local checkGamepadOptions = function()
		if GameSettings.IsUsingGamepadCameraSensitivity then
			createGamepadOptions()
		else
			local camerasettingsConn = nil
			camerasettingsConn = GameSettings:GetPropertyChangedSignal("IsUsingGamepadCameraSensitivity")
				:connect(function()
					if GameSettings.IsUsingGamepadCameraSensitivity then
						if camerasettingsConn then
							camerasettingsConn:disconnect()
						end
						createGamepadOptions()
					end
				end)
		end
	end

	if UserInputService.MouseEnabled then
		createMouseOptions()
	else
		if UserInputService.GamepadEnabled then
			checkGamepadOptions()
		else
			local gamepadConnectedConn = nil
			gamepadConnectedConn = UserInputService.GamepadConnected:connect(function()
				if gamepadConnectedConn then
					gamepadConnectedConn:disconnect()
				end
				checkGamepadOptions()
			end)
		end
	end

	if not isInExperienceUIVREnabled then
		if GameSettings.IsUsingCameraYInverted then
			createCameraInvertedOptions()
		else
			local gamesettingsConn = nil
			gamesettingsConn = GameSettings.Changed:connect(function(prop)
				if prop == "IsUsingCameraYInverted" then
					if GameSettings.IsUsingCameraYInverted then
						gamesettingsConn:disconnect()
						createCameraInvertedOptions()
					end
				end
			end)
		end
	end

	if isInExperienceUIVREnabled then
		if isSpatial() then
			createVRComfortSettingOptions()
			createVRSafetyBubbleModeOptions()
		else
			createCameraModeOptions(
				not isTenFootInterface
					and (
						UserInputService.TouchEnabled
						or UserInputService.MouseEnabled
						or UserInputService.KeyboardEnabled
					)
			)

			if GameSettings.IsUsingCameraYInverted then
				createCameraInvertedOptions()
			else
				local gamesettingsConn = nil
				gamesettingsConn = GameSettings.Changed:connect(function(prop)
					if prop == "IsUsingCameraYInverted" then
						if GameSettings.IsUsingCameraYInverted then
							gamesettingsConn:disconnect()
							createCameraInvertedOptions()
						end
					end
				end)
			end

			createReducedMotionOptions()
			createPreferredTransparencyOptions()
		end
	end

	createVolumeOptions()
	if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
		createVoiceChatVolumeOptions()
	end

	if FFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
		local isSettingsTabVisible = false

		this.Displayed.Event:Connect(function()
			isSettingsTabVisible = true
			if this.VoiceChatVolumeFrame and this.VoiceChatVolumeFrame.Visible then
				VoiceChatServiceManager:RecordGameSettingsOpened()
			end
		end)

		this.Hidden.Event:Connect(function()
			isSettingsTabVisible = false
		end)

		this.VoiceChatVolumeFrame:GetPropertyChangedSignal("Visible"):Connect(function()
			if this.VoiceChatVolumeFrame.Visible and isSettingsTabVisible then
				VoiceChatServiceManager:RecordGameSettingsOpened()
			end
		end)
	end
	if hasPartyVoiceVolume then
		createPartyVoiceVolumeOptions()
	end
	if FFlagFriendsCallingCallVolumeSlider then
		createCallVolumeOptions()
	end

	createHapticsToggle()
	createGraphicsOptions()
	if FFlagShowAntiHarassmentSettings and GetFFlagEnablePlayerNamesEnabledSetting() then
		createPlayerNamesEnabledOptions()
	end

	if game:GetEngineFeature("InExperiencePlayerChoiceToggle") then
		CreatePlayerChoiceTranslationOptions(this, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
	end

	if not isInExperienceUIVREnabled then
		createReducedMotionOptions()
		createPreferredTransparencyOptions()
	end
	createPreferredTextSizeOptions()
	if FFlagUIScaleEngineOptions then
		createUIScaleRows()
	elseif RUUserScalePreferenceAPI then
		createUIScaleOptions()
	end
	createUiNavigationKeyBindOptions()

	local canShowPerfStats = not CachedPolicyService:IsSubjectToChinaPolicies()

	if canShowPerfStats then
		createPerformanceStatsOptions()
	end

	-- create micro profiler option in the end, so the ip and port can be shown next to the row
	if UseMicroProfiler then
		createMicroProfilerOptions()
	end

	if isTenFootInterface and getAppFeaturePolicies().getSupportsOverscan() then
		createOverscanOption()
	end

	if FFlagShowAntiHarassmentSettings and FFlagBadgeVisibilitySettingEnabled then
		createBadgeVisibilityOptions()
	end
	if FFlagEnableModerateChatRemoteEvent then
		createChatModerationOptions()
	end

	if FFlagAIRephraseSettingEnabled then
		createAIRephraseSettingOptions()
	end

	if FFlagChatSummariesSettingEnabled then
		createChatSummariesSettingOptions()
	end

	if isVoiceTypingModeSettingEnabled then
		createVoiceTypingModeSettingOptions()
	end
		createChatNotificationsSettingOptions()

	-- dev console option only shows for place/group place owners
	createDeveloperConsoleOption()

	if CreateAccountSection then
		this.AccountDivider = renderSettingsDivider({
			layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AccountDivider,
			parent = this.Page,
		})
		this.AccountHeader = renderSettingsHeader({
			headerText = "CoreScripts.InGameMenu.GameSettings.AccountHeader",
			layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AccountHeader,
			parent = this.Page,
		})
		CreateAccountSection(this, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
	end

	GetHasGuiHidingPermission(RunService:IsStudio(), LocalPlayer, PlayerPermissionsModule)
		:andThen(function(hasPermission)
			if hasPermission then
				createUiToggleOptions()
			end
		end)
		:catch(function(error)
			warn(error)
		end)

	allSettingsCreated = true
	if VRService.VREnabled then
		onVRSettingsReady()
	end

	if renderMoreSettingsBanner then
		this.MoreSettingsBanner = renderMoreSettingsBanner({
			layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MoreSettingsBanner,
			parent = this.Page,
		})
	end

	this.AudioHeader = renderSettingsHeader({
		headerText = "CoreScripts.InGameMenu.GameSettings.AudioHeader",
		layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AudioHeader,
		parent = this.Page,
	})
	this.AudioDivider = renderSettingsDivider({
		layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AudioDivider,
		parent = this.Page,
	})
	this.DisplayHeader = renderSettingsHeader({
		headerText = "CoreScripts.InGameMenu.GameSettings.DisplayHeader",
		layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DisplayHeader,
		parent = this.Page,
	})
	this.DisplayDivider = renderSettingsDivider({
		layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DisplayDivider,
		parent = this.Page,
	})
	if not isSpatial() then
		this.LanguageHeader = renderSettingsHeader({
			headerText = "CoreScripts.InGameMenu.GameSettings.LanguageHeader",
			layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageHeader,
			parent = this.Page,
		})
		this.LanguageDivider = renderSettingsDivider({
			layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageDivider,
			parent = this.Page,
		})
	end
	this.ViewAndControlsHeader = renderSettingsHeader({
		headerText = "CoreScripts.InGameMenu.GameSettings.ViewandControlsHeader",
		layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ViewAndControlsHeader,
		parent = this.Page,
	})

	------ TAB CUSTOMIZATION -------
	this.TabHeader.Name = "GameSettingsTab"
	local icon = migrationLookup['uiblox']["icons/common/settings"]
	this.TabHeader.TabLabel.Icon.Text = icon.name
	this.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[icon.variant]
	this.TabHeader.TabLabel.Title.Text = "Settings"

	------ PAGE CUSTOMIZATION -------
	this.Page.ZIndex = 5

	if this.PageListLayout then
		this.PageListLayout.Padding = UDim.new(0, 0)
	end

	this.PageOpen = false

	if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
		-- Dynamic tracker for status of whether feedback entry point is available or not
		-- Since this is dynamic, not passing this check is expected to show an "unavailable" status for feedback mode, since it may become available later on in the session
		this.FeedbackEntryPointEnabled = true
	end

	-- Static checks for if feedback entry point is available, not passing this check will completely hide the entry point setting
	local function staticFeedbackEntryPointChecksPassed()
		if RunService:IsStudio() then
			return false
		end

		if game:GetEngineFeature("CaptureModeEnabled") == false then
			return false
		end

		if FFlagEnableTFFeedbackModeEntryCheck and isTenFootInterface then
			return false
		end

		return true
	end

	this.OpenSettingsPage = function()
		this.PageOpen = true

		if isInExperienceUIVREnabled then
			if isSpatial() then
				return
			end
		end

		if FFlagUIScaleEngineOptions then
			refreshUIScaleRows()
		elseif RUUserScalePreferenceAPI then
			createUIScaleOptions()
		end

		if
			GetFFlagLazyInitiateExperienceLanguageSwitcher()
			and not this.LanguageSwitcherInitialized
			and isLangaugeSelectionDropdownEnabled()
			and GetFFlagEnableLocalesForExperienceLanguageSwitcher()
		then
			this.LanguageSwitcherInitialized = true
			CreateExperienceLanguageSwitcher(this, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
		end

		-- Update device info each time user opens the menu
		-- TODO: This should be simplified by new API
		updateAudioOptions()
		setupDeviceChangedListener()
		if RUUserScalePreferenceAPI then
			setupUIScaleViewportChangedListener()
		end
		this.startVolume = GameSettings.MasterVolume
		if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
			and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
			this.maxVoiceChatVolumeDuringSession = GameSettings.VoiceChatVolume
		end

		if (GetFFlagSelfViewCameraSettings()) and this.VideoOptionsEnabled then
			if game:GetEngineFeature("VideoCaptureService") then
				updateCameraDevices()
				setupVideoCameraDeviceChangedListener()
			end
		end

		updateUiToggleSelection()

		-- On settings page open, double check the capture service to see if feedback mode should be enterable
		-- Only do this if static checks passed and we are expecting to see options at all
		if
			game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
			and this.toggleFeedbackModeButton
			and this.toggleFeedbackModeText
		then
			this.FeedbackEntryPointEnabled = ExperienceStateCaptureService ~= nil
				and ExperienceStateCaptureService:CanEnterCaptureMode()
			if this.FeedbackEntryPointEnabled then
				-- Matches with adjustbutton in settings menu for consistency
				this.toggleFeedbackModeButton.Active = true
				this.toggleFeedbackModeButton.Enabled.Value = true
				this.toggleFeedbackModeText.Text = GIVE_FEEDBACK_TEXT
			else
				this.toggleFeedbackModeButton.Active = false
				this.toggleFeedbackModeButton.Enabled.Value = false
				this.toggleFeedbackModeText.TextColor3 =
					Theme.color("ButtonNonInteractable", Color3.fromRGB(100, 100, 100))
				this.toggleFeedbackModeText.Text = UNAVAILABLE_TEXT
			end
		end
		table.insert(this.LastSelectableObjects, getLastValueChangerFrame(this))
		if FFlagIEMTabFocusNav then
			table.insert(this.FirstSelectableObjects, getFirstValueChangerFrame(this))
			this.FirstSelectableObjectsUpdated:fire()
		end
	end

	this.CloseSettingsPage = function()
		this.PageOpen = false

		if isInExperienceUIVREnabled then
			if isSpatial() then
				return
			end
		end

		teardownDeviceChangedListener()
		if RUUserScalePreferenceAPI then
			teardownUIScaleViewportChangedListener()
		end
		if GetFFlagEnableCrossExpVoice() and teardownCrossExperienceVoiceListeners then
			teardownCrossExperienceVoiceListeners()
		end
		if GetFFlagSelfViewCameraSettings() then
			if game:GetEngineFeature("VideoCaptureService") then
				teardownVideoCameraDeviceChangedListener()
			end

			teardownCameraPermissionGrantedListener()
		end

		-- Check volume settings.
		-- If player has decreased volume from >0 to 0, show prompt
		if
			game:GetEngineFeature("VoiceChatSupported")
			and this.VoiceChatOptionsEnabled
			and this.startVolume ~= nil
			and this.startVolume > 0
		then
			VoiceChatServiceManager:CheckAndShowNotAudiblePrompt()
		end

		if
			game:GetEngineFeature("VoiceChatSupported")
			and this.VoiceChatOptionsEnabled
			and FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
			and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider
			and this.maxVoiceChatVolumeDuringSession ~= nil
			and this.maxVoiceChatVolumeDuringSession > 0
		then
			VoiceChatServiceManager:ShowNotAudiblePromptVoiceChatVolume()
		end
	end

	function isLangaugeSelectionDropdownEnabled()
		-- If the engine feature is not enabled, then no matter what we should
		-- return false, no need to consider the finer granularity flags
		if game:GetEngineFeature("EnableSetExperienceSettingsLocaleIdApi") ~= true then
			return false
		end

		-- Check if the user should get the dropdown via per millage
		if (LocalPlayer.UserId % 1000) + 1 <= game:GetFastInt("V1MenuLanguageSelectionFeaturePerMillageRollout") then
			return true
		end

		-- Check if the user is in the forced list of users
		local forcedUserIds = game:GetFastString("V1MenuLanguageSelectionFeatureForcedUserIds")
		for forcedUserIdString in forcedUserIds:gmatch("%d+") do
			if tonumber(forcedUserIdString) == LocalPlayer.UserId then
				return true
			end
		end

		return false
	end

	function this:SetHub(newHubRef)
		this.HubRef = newHubRef

		if isInExperienceUIVREnabled then
			if isSpatial() then
				return
			end
		end

		if isLangaugeSelectionDropdownEnabled() then
			if GetFFlagEnableLocalesForExperienceLanguageSwitcher() then
				if not GetFFlagLazyInitiateExperienceLanguageSwitcher() then
					CreateExperienceLanguageSwitcher(this, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
				end
			else
				createTranslationOptions()
			end
		end

		-- Chat translation setting uses dropdowns, which require the hub reference to exist
		if game:GetEngineFeature("EnableTCSChatTranslation") then
			if GetFFlagChatTranslationSettingEnabled() then
				if GetFFlagChatTranslationHoldoutEnabled() then
					local layerName = GetFStringChatTranslationLayerName()
					local layerData = getChatTranslationLayerData(layerName)

					if not layerData.ChatTranslationEnabled then
						if ChatTranslationSettingsMoved then
							if GetFFlagChatTranslationNewDefaults() then
								-- If locale is empty, this is a first time load, set to Off
								if GameSettings.ChatTranslationLocale == "" then
									GameSettings.ChatTranslationEnabled = false
									GameSettings.ChatTranslationLocale = "en_us"
								end
							else
								GameSettings.ChatTranslationEnabled = false
							end
						else
							pcall(function ()
								TextChatService.ChatTranslationEnabled = false
							end)
						end
					else
						-- Force setting to comply with IXP result
						if GetFFlagChatTranslationForceSetting() then
							GameSettings.ChatTranslationEnabled = true
						end
					end
				end
				CreateChatTranslationOptionsWithChatLanguageSwitcher(this, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
			end
		end

		if staticFeedbackEntryPointChecksPassed() then
			createFeedbackModeOptions()
		end
	end
	return this
end

----------- Page Instantiation --------------

PageInstance = Initialize()

return PageInstance
