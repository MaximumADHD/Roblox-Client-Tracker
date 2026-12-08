--!nonstrict
local CorePackages = game:GetService("CorePackages")
local PlayersService = game:GetService("Players")
local VoiceChatService = game:GetService("VoiceChatService")
local Workspace = game:GetService("Workspace")
local LocalizationService = game:GetService("LocalizationService")
local Promise = require(CorePackages.Packages.Promise)
local Roact = require(CorePackages.Packages.Roact)
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)
local PermissionsProtocol = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol
local CoreGui = game:GetService("CoreGui")
local runService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local NotificationService = game:GetService("NotificationService")
local AnalyticsService = game:GetService("RbxAnalyticsService")
local AppStorageService = game:GetService("AppStorageService")
local SocialUpsell = require(CorePackages.Workspace.Packages.SocialUpsell)
local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local log = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)

local AppUserLayers = require(CorePackages.Workspace.Packages.ExperimentLayers).AppUserLayers
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper

local VoiceChatCore = require(CorePackages.Workspace.Packages.VoiceChatCore)
local VoiceChat = require(CorePackages.Workspace.Packages.VoiceChat)

local GlobalVoiceManager = VoiceChat.GlobalVoiceManager.default
local createVoiceRestrictionController = require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController)
local createVoiceRestrictionController_DEPRECATED =
	require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController_DEPRECATED)
local showLegacyVoiceRestriction = require(script.Parent.Helpers.showLegacyVoiceRestriction)
local showUFRVoiceRestriction = require(script.Parent.Helpers.showUFRVoiceRestriction)
local getActiveInterventionTimeoutEnd = require(script.Parent.Helpers.getActiveInterventionTimeoutEnd)
local getServerNow = require(script.Parent.Helpers.getServerNow)
local voiceInterventionReceivedSignal =
	require(CorePackages.Workspace.Packages.InterventionShared).Signals.voiceInterventionReceivedSignal
local InterventionConstants = require(CorePackages.Workspace.Packages.InterventionShared).Utils.Constants

local FFlagVoiceChatBanDurationUseServerTime = require(script.Parent.Flags.FFlagVoiceChatBanDurationUseServerTime)
local FFlagProactiveVoiceRestrictionsUFR =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagProactiveVoiceRestrictionsUFR
local FFlagReactiveVoiceRestrictionsUFR =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagReactiveVoiceRestrictionsUFR
local FFlagProactiveVoiceRestrictionsUFRIXPExposure =
	require(script.Parent.Flags.FFlagProactiveVoiceRestrictionsUFRIXPExposure)

local GetFFlagDisableConsentModalForExistingUsers =
	require(script.Parent.Flags.GetFFlagDisableConsentModalForExistingUsers)
local GetFFlagOnlyEnableJoinVoiceInVoiceEnabledUniverses =
	require(script.Parent.Flags.GetFFlagOnlyEnableJoinVoiceInVoiceEnabledUniverses)

local GetFFlagEnableUniveralVoiceToasts = require(RobloxGui.Modules.Flags.GetFFlagEnableUniveralVoiceToasts)
local GetFFlagEnableVoicePromptReasonText = require(RobloxGui.Modules.Flags.GetFFlagEnableVoicePromptReasonText)
local GetFFlagAvatarChatServiceEnabled =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagAvatarChatServiceEnabled
local GetFFlagVoiceChatServiceManagerUseAvatarChat = VoiceChatCore.Flags.GetFFlagVoiceChatServiceManagerUseAvatarChat
local GetFFlagNonVoiceFTUX = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagNonVoiceFTUX
local FFlagAgeCheckJoinIntentUnmutes =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagAgeCheckJoinIntentUnmutes
local GetFFlagJoinWithoutMicPermissions =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagJoinWithoutMicPermissions
local GetFIntVoiceReverseNudgeUXDisplayTimeSeconds =
	require(RobloxGui.Modules.Flags.GetFIntVoiceReverseNudgeUXDisplayTimeSeconds)
local EngineFeatureRbxAnalyticsServiceExposePlaySessionId =
	game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFFlagEnableSeamlessVoiceDataConsentToast =
	require(RobloxGui.Modules.Flags.GetFFlagEnableSeamlessVoiceDataConsentToast)
local GetFFlagSeamlessVoiceConsentToastPolicy =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagSeamlessVoiceConsentToastPolicy
local GetFFlagEnableFtuxExitOnMuteToggle = VoiceChatCore.Flags.GetFFlagEnableFtuxExitOnMuteToggle
local GetFFlagMicConsumerRegistry = VoiceChatCore.Flags.GetFFlagMicConsumerRegistry
local GetFFlagEnableVoiceChatMuteForVideoCaptures =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableVoiceChatMuteForVideoCaptures
local GetFFlagEnableCrossExperienceVoiceCaptureMute =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableCrossExperienceVoiceCaptureMute
local GetFFlagExpChatUseVoiceParticipantsStore =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagExpChatUseVoiceParticipantsStore
local DebugShowAudioDeviceInputDebugger =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagDebugShowAudioDeviceInputDebugger()
local GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 = require(script.Parent.Flags.GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2)
local VoiceNudgeUseNewDACopy = require(script.Parent.Helpers.VoiceNudgeUseNewDACopy) 

local FFlagSkipVoicePermissionCheck = game:DefineFastFlag("DebugSkipVoicePermissionCheck", false)
local FFlagDebugSimulateConnectDisconnect = game:DefineFastFlag("DebugSimulateConnectDisconnect", false)
local FFlagDebugSkipSeamlessVoiceAPICheck = game:DefineFastFlag("DebugSkipSeamlessVoiceAPICheck", false)
local FFlagFixSTUXShowingIncorrectly = game:DefineFastFlag("FixSTUXShowingIncorrectly", false)
local FIntDebugConnectDisconnectInterval = game:DefineFastInt("DebugConnectDisconnectInterval", 15)
local FFlagDisablePermissionPromptDeeplink = game:DefineFastFlag("DisablePermissionPromptDeeplink", false)
local FFlagVoiceEndedCheckDisregardIdleState = game:DefineFastFlag("VoiceEndedCheckDisregardIdleState", false)
local FFlagDisableLeaveToastInStudio = game:DefineFastFlag("DisableLeaveToastInStudio", false)
local FFlagEnableVerifiedCheckViaOverlay = game:DefineFastFlag("EnableVerifiedCheckViaOverlay", false)
local GetFIntThrottleParticipantsUpdateMs = VoiceChatCore.Flags.GetFIntThrottleParticipantsUpdateMs
local FStringVoiceUIImprovementsIXPLayerName =
	game:DefineFastString("VoiceUIImprovementsIXPLayerName", "Voice.Exposure")
local FStringThrottleParticipantsUpdateIXPLayerValue =
	game:DefineFastString("ThrottleParticipantsUpdateIXPLayerValue", "ThrottleParticipantsUpdate")
local FFlagVoiceVolumeControlsGlobalVoiceVolumeSliderIxpExposure =
	game:DefineFastFlag("VoiceVolumeControlsGlobalVoiceVolumeSliderIxpExposure", false)
local FStringVoiceVolumeControlsIxpLayer =
	game:DefineFastString("VoiceVolumeControlsGlobalVoiceVolumeSliderIxpLayer", "Voice.VolumeControls")
local FIntSeamlessVoiceSTUXDisplayCount = game:DefineFastInt("SeamlessVoiceSTUXDisplayCount", 3)
local GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints
local GetFFlagShowDevicePermissionsModal =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagShowDevicePermissionsModal
local FFlagEnableRetryForLinkingProtocolFetch =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableRetryForLinkingProtocolFetch
local FFlagShowJoinVoiceWhenDisconnected = game:DefineFastFlag("ShowJoinVoiceWhenDisconnectedV3", false)
local FFlagEnableVoiceRewarmReArm = game:DefineFastFlag("EnableVoiceRewarmReArmV2", false)
local FFlagVoiceRewarmGrafanaMetrics = require(script.Parent.Flags.FFlagVoiceRewarmGrafanaMetrics)
local FFlagVoiceConnectDisconnectGrafanaMetrics = game:DefineFastFlag("VoiceConnectDisconnectGrafanaMetrics", false)
local FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider =
	require(RobloxGui.Modules.Settings.Flags.FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider)
local FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast = 
	require(script.Parent.Flags.FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast)
local FFlagVoiceRewarmTelemetry =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagVoiceRewarmTelemetry
local FFlagGuardVoiceInExpUpsellVariant = game:DefineFastFlag("GuardVoiceInExpUpsellVariant", false)
local FFlagAlwaysSetJoinVoiceButtonContext = game:DefineFastFlag("AlwaysSetJoinVoiceButtonContext", false)

local JOIN_VOICE_BUTTON_CONTEXT = {
	FAE_UPSELL = "FaeUpsell",
	VOICE_FTUX = "VoiceFtux",
	REWARM = "Rewarm",
	AGE_CHECK_TOAST = "AgeCheckToast",
	PHONE_UPSELL = "PhoneUpsell",
	IN_EXP_UPSELL = "InExpUpsell",
}
local JOIN_VOICE_BUTTON_CONSEQUENCE = {
	REJOIN_PREVIOUS_CHANNEL = "RejoinPreviousChannel",
	EXIT_FTUX = "ExitFtux",
	MIC_PERMISSION_PROMPT = "MicPermissionPrompt",
	FIRST_JOIN_SESSION = "FirstJoinSession",
	CONSENT_MODAL = "ConsentModal",
	AGE_CHECK_TOAST = "AgeCheckToast",
	PHONE_UPSELL = "PhoneUpsell",
	FAE_UPSELL = "FaeUpsell",
}
local GetFFlagIntegratePhoneUpsellJoinVoice =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagIntegratePhoneUpsellJoinVoice
local GetFFlagInExperiencePhoneUpsellNewCopy =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagInExperiencePhoneUpsellNewCopy
local GetFFlagCheckUniversePlaceBeforeSuspending =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagCheckUniversePlaceBeforeSuspending
local FIntLinkingProtocolFetchRetries =
	require(CorePackages.Workspace.Packages.SharedFlags).FIntLinkingProtocolFetchRetries
local FIntLinkingProtocolFetchTimeoutMS =
	require(CorePackages.Workspace.Packages.SharedFlags).FIntLinkingProtocolFetchTimeoutMS
local VoiceChat = require(CorePackages.Workspace.Packages.VoiceChat)
local Constants = VoiceChat.Constants
local PostRecordUserSeenGeneralModal = VoiceChat.AgeVerificationOverlay.PostRecordUserSeenGeneralModal
local VoiceConstants = require(RobloxGui.Modules.VoiceChat.Constants)
local VoiceChatPrompt = require(RobloxGui.Modules.VoiceChatPrompt.Components.VoiceChatPrompt)
local AudioDeviceInputDebugger = require(RobloxGui.Modules.VoiceChat.Components.AudioDeviceInputDebugger)
local VoiceChatPromptType = require(RobloxGui.Modules.VoiceChatPrompt.PromptType)
local GetUserSettings = VoiceChat.GetUserSettings
local GetInformedOfBan = VoiceChat.GetInformedOfBan
local PostInformedOfBan = VoiceChat.PostInformedOfBan
local getCamMicPermissions = require(RobloxGui.Modules.Settings.getCamMicPermissions)
local BAN_REASON = VoiceConstants.BAN_REASON
local SeamlessVoiceStatus = require(RobloxGui.Modules.Settings.Enum.SeamlessVoiceStatus)
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local GetFFlagVoiceChatClientRewriteMasterLua =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagVoiceChatClientRewriteMasterLua

local Analytics = VoiceChatCore.Analytics

local HttpService = game:GetService("HttpService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
-- We require here because one of the side effects of BlockingUtility.lua sets up PlayerBlockedEvent
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local MicrophoneDevicePermissionsLogging =
	require(RobloxGui.Modules.Settings.Resources.MicrophoneDevicePermissionsLogging)

local AvatarChatService = if GetFFlagAvatarChatServiceEnabled() then game:GetService("AvatarChatService") else nil
local CaptureService = if GetFFlagEnableVoiceChatMuteForVideoCaptures() then game:GetService("CaptureService") else nil

local ExperienceChat = require(CorePackages.Workspace.Packages.ExpChat)

local LinkingProtocol = require(CorePackages.Workspace.Packages.LinkingProtocol).LinkingProtocol.default
local SettingsRoute = require(CorePackages.Workspace.Packages.LinkingProtocol).Enums.SettingsRoute

local PhoneUpsellController = if GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints()
	then require(CorePackages.Workspace.Packages.PhoneUpsell).PhoneUpsellController
	else nil
local PostPhoneUpsellDisplayed = if GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints()
	then require(CorePackages.Workspace.Packages.PhoneUpsell).Http.Requests.PostPhoneUpsellDisplayed
	else nil

local CoreVoiceManager = VoiceChatCore.CoreVoiceManager
local CoreVoiceConstants = VoiceChatCore.Constants

local getOverlayStore = SocialUpsell.Overlay.getOverlayStore
local OverlayTypes = SocialUpsell.Overlay.OverlayTypes
local SocialUpsellType = SocialUpsell.Enum.SocialUpsellType
local SocialUpsellEnums = SocialUpsell.Analytics.Enum
local SocialExperiments = require(CorePackages.Workspace.Packages.SocialExperiments)
local FFlagTestDeviceForFAEUpsell = SocialExperiments.FFlagTestDeviceForFAEUpsell
local deviceMeetsRequirementsForFAE = SocialExperiments.deviceMeetsRequirementsForFAE

local FFlagUseLocalMutePropertyForMutingOthers = game:GetEngineFeature("EnableMutedByLocalUser")
local FFlagEnablePartyVoiceChangersInLua =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnablePartyVoiceChangersInLua

local VoiceVolumeControlsEligibility = VoiceChatCore.VoiceVolumeControlsEligibility

type VoiceMuteIndividualArgs = VoiceChatCore.VoiceMuteIndividualArgs
type VoiceMuteGroupArgs = VoiceChatCore.VoiceMuteGroupArgs
type CoreVoiceManagerEvent = VoiceChatCore.CoreVoiceManagerEvent

type VoiceChatPlaceSettings = {
	isUniverseEnabledForVoice: boolean,
	isPlaceEnabledForVoice: boolean,
	isUniverseEnabledForAvatarVideo: boolean,
	isPlaceEnabledForAvatarVideo: boolean,
}

type VoiceChatUserSettings = {
	isUserEligible: boolean,
	isVoiceEnabled: boolean,
	isVerifiedForVoice: boolean?,
	isAvatarVideoEligible: boolean,
	isAvatarVideoEnabled: boolean,
	isBanned: boolean,
	bannedUntil: any,
}

type VoiceChatPlaceAndUserSettings = {
	universePlaceVoiceEnabledSettings: VoiceChatPlaceSettings,
	voiceSettings: VoiceChatUserSettings,
}

local VOICE_STATE = Constants.VOICE_STATE
local VOICE_CHAT_DEVICE_TYPE = Constants.VOICE_CHAT_DEVICE_TYPE
local VOICE_CHAT_AVAILABILITY = Constants.VOICE_CHAT_AVAILABILITY
local MIN_VOICE_CHAT_API_VERSION = Constants.MIN_VOICE_CHAT_API_VERSION
local WATCHED_MESSAGE_TYPES = Constants.WATCHED_MESSAGE_TYPES
local PERMISSION_STATE = Constants.PERMISSION_STATE

local VOICE_JOIN_PROGRESS = CoreVoiceConstants.VOICE_JOIN_PROGRESS
type WatchedMessageTypes = VoiceChat.WatchedMessageTypes
type EventTable = { [WatchedMessageTypes]: BindableEvent }
type AudioDeviceData = {
	onPlayerChanged: RBXScriptConnection,
	onMutedChanged: RBXScriptConnection,
	onActiveChanged: RBXScriptConnection,
	serverActiveState: boolean,
	analyzer: AudioAnalyzer | nil,
}

type CommunicationPermissions = {
	universePlaceVoiceEnabledSettings: VoiceChatPlaceSettings,
	voiceSettings: VoiceChatUserSettings,
}

local VoiceChatServiceManager = {
	available = nil,
	version = nil,
	participants = nil,
	recentUsersInteractionData = nil,
	permissionPromise = nil,
	canUseServicePromise = nil,
	localMuted = nil,
	isTalking = false,
	previousGroupId = nil,
	previousMutedState = nil,
	pendingDisconnectReason = nil,
	userEligible = false,
	HttpRbxApiService = HttpRbxApiService,
	NotificationService = NotificationService,
	runService = runService,
	PermissionsService = PermissionsProtocol.default,
	communicationPermissionsResult = nil,
	VoiceJoinProgress = VOICE_JOIN_PROGRESS.Idle,
	VoiceJoinProgressChanged = Instance.new("BindableEvent"),
	participantJoined = Instance.new("BindableEvent"),
	participantLeft = Instance.new("BindableEvent"),
	participantsUpdate = Instance.new("BindableEvent"),
	muteChanged = Instance.new("BindableEvent"),
	muteAllChanged = Instance.new("BindableEvent"),
	attemptVoiceRejoin = Instance.new("BindableEvent"),
	showVoiceUI = Instance.new("BindableEvent"),
	hideVoiceUI = Instance.new("BindableEvent"),
	-- Fired when the age check started from the Join icon ends without voice (e.g. U13), so the Join icon goes away.
	ageCheckEndedWithoutVoice = if FFlagAgeCheckJoinIntentUnmutes then Instance.new("BindableEvent") else nil,
	voiceUIVisible = false,
	mutedNonFriends = Instance.new("BindableEvent"),
	userAgencySelected = Instance.new("BindableEvent"),
	sendMuteEvent = nil,
	muteAll = false,
	mutedPlayers = {} :: { [number]: boolean },
	talkingChanged = Instance.new("BindableEvent"),
	SignalREventTable = {} :: EventTable,
	audioDevices = {} :: { [AudioDeviceInput]: AudioDeviceData },
	service = nil,
	previousSessionId = nil,
	voiceEnabled = false,
	VOICE_STATE = VOICE_STATE,
	permissionState = if GetFFlagJoinWithoutMicPermissions() then PERMISSION_STATE.IDLE else nil,
	isBanned = false,
	bannedUntil = nil,
	errorText = nil,
	BlockStatusChanged = nil,
	isInCall = false,
	callMutedState = false,
	banReason = nil,
	_mutedAnyone = false,
	VOICE_CHAT_DEVICE_TYPE = VOICE_CHAT_DEVICE_TYPE,
	getPermissionsFunction = getCamMicPermissions,
	AvatarChatService = AvatarChatService,
	inExpUpsellEntrypoint = nil,
	seamlessVoiceStatus = nil,
	isShowingFTUX = false,
	hideFTUXSignal = Instance.new("BindableEvent"),
	settingsAppAvailable = nil,
	hasLeftFTUX = false,
	deniedMicPermissions = nil,
	isInitialJoin = false,
	joinVoiceButtonContext = nil,
	hasReportedRewarmShown = false,
	pendingConnectionSource = nil,
	joinVoiceButtonConsequence = nil,
	CaptureService = CaptureService,
}

-- Getting/Setting these properties on VoiceChatServiceManager passes through to CoreVoiceManager instance.
-- This allows not to have to change every line where the property is used.
local VOICE_CHAT_CORE_PROPERTIES = LuauPolyfill.Set.new({
	"available",
	"participants",
	"recentUsersInteractionData",
	"permissionPromise",
	"canUseServicePromise",
	"localMuted",
	"isTalking",
	"previousGroupId",
	"previousMutedState",
	"userEligible",
	"sendMuteEvent",
	"mutedPlayers",
	"SignalREventTable",
	"audioDevices",
	"service",
	"previousSessionId",
	"voiceEnabled",
	"permissionState",
	"BlockStatusChanged",
	"isInCall",
	"callMutedState",

	"attemptVoiceRejoin",
	"VoiceJoinProgressChanged",
	"participantJoined",
	"participantLeft",
	"participantsUpdate",
	"muteChanged",
	"audioDeviceInputAdded",
	"talkingChanged",

	"canUseServiceResult",
})

VOICE_CHAT_CORE_PROPERTIES:add("_mutedAnyone")
VOICE_CHAT_CORE_PROPERTIES:add("muteAllChanged")

-- Initialized in GetVoiceStateFromEnum
local LOCAL_STATE_MAP = {}
local IN_EXP_VARIANT_TO_PROMPT = {
	[VoiceConstants.IN_EXP_UPSELL_VARIANT.VARIANT1] = VoiceChatPromptType.VoiceConsentModalV1,
	[VoiceConstants.IN_EXP_UPSELL_VARIANT.VARIANT2] = VoiceChatPromptType.VoiceConsentModalV2,
	[VoiceConstants.IN_EXP_UPSELL_VARIANT.VARIANT3] = VoiceChatPromptType.VoiceConsentModalV3,
}

function getIconSrc(name, folder)
	local folderStr = folder and folder .. "/" or ""
	return "rbxasset://textures/ui/VoiceChat/" .. folderStr .. name .. ".png"
end

function getIcon(voiceState, level, folder)
	if voiceState == VOICE_STATE.MUTED then
		return getIconSrc("Muted", folder)
	elseif voiceState == VOICE_STATE.CONNECTING then
		return getIconSrc("Connecting", folder)
	elseif voiceState == VOICE_STATE.INACTIVE then
		return getIconSrc("Blank", folder)
	elseif voiceState == VOICE_STATE.TALKING then
		local micLevel = level or math.random()
		local roundedLevel = 20 * math.floor(0.5 + 5 * micLevel)
		return level and getIconSrc("Unmuted" .. tostring(roundedLevel), folder) or getIconSrc("Blank", folder)
	else
		return getIconSrc("Error", folder)
	end
end

VoiceChatServiceManager.__index = VoiceChatServiceManager

function VoiceChatServiceManager:__index(index)
	if VOICE_CHAT_CORE_PROPERTIES:has(index) then
		return self.coreVoiceManager[index]
	end
	return rawget(VoiceChatServiceManager, index)
end

function VoiceChatServiceManager:__newindex(index, value)
	if VOICE_CHAT_CORE_PROPERTIES:has(index) then
		self.coreVoiceManager[index] = value
	else
		rawset(VoiceChatServiceManager, index, value)
	end
end

local function bind(t, k)
	return function(...)
		return t[k](t, ...)
	end
end

local function getEnumName(enum: { [string]: number }, value: number?): string?
	for name, enumValue in enum do
		if enumValue == value then
			return name
		end
	end
	return nil
end

function VoiceChatServiceManager.new(
	coreVoiceManager,
	VoiceChatService,
	HttpRbxApiService,
	PermissionsService,
	BlockStatusChanged,
	AnalyticsService,
	NotificationService,
	getPermissionsFunction,
	AvatarChatService,
	CaptureService
)
	local self = setmetatable({
		service = VoiceChatService,
		HttpRbxApiService = HttpRbxApiService,
		NotificationService = NotificationService,
		PermissionsService = PermissionsService,
		BlockStatusChanged = BlockStatusChanged,
		Analytics = Analytics.new(AnalyticsService),
		getPermissionsFunction = if getPermissionsFunction then getPermissionsFunction else getCamMicPermissions,
		AvatarChatService = AvatarChatService,
		SequenceNumbers = {},
		SignalREventTable = {} :: EventTable,
		coreVoiceManager = coreVoiceManager,
		_mutedAnyone = false,
		CaptureService = CaptureService,
		voiceConnectEventReportedForActiveSession = false,
	}, VoiceChatServiceManager)

	if FFlagProactiveVoiceRestrictionsUFR then
		-- rawset bypasses __newindex, which would store this on the shared class table. The controller's callbacks
		-- are bound to this instance, so sharing it would let each new() overwrite it and dispose() affect all instances.
		local createController = if FFlagReactiveVoiceRestrictionsUFR
			then createVoiceRestrictionController
			else createVoiceRestrictionController_DEPRECATED
		rawset(self, "voiceRestrictionController", createController({
			getSettings = function()
				return GetUserSettings(bind(self, "GetRequest")) or nil
			end,
			getInformedOfBan = function()
				local result = GetInformedOfBan(bind(self, "GetRequest"))
				return if result then result.informedOfBan else nil
			end,
			showLegacyRestriction = function(settings, trigger, isCurrent)
				self.bannedUntil = settings.bannedUntil
				self.banReason = settings.banReason
				showLegacyVoiceRestriction({
					manager = self,
					settings = settings,
					trigger = trigger,
					isCurrent = isCurrent,
				})
			end,
			onError = function(reason)
				self:_reportJoinFailed(reason, Analytics.ERROR)
			end,
			showUFRRestriction = function(settings, _trigger, onAcknowledgementSuccess)
				showUFRVoiceRestriction({
					manager = self,
					settings = settings,
					onAcknowledgementSuccess = onAcknowledgementSuccess,
				})
			end,
			getNow = if FFlagReactiveVoiceRestrictionsUFR then getServerNow else nil,
		}))
	end

	if FFlagProactiveVoiceRestrictionsUFR and FFlagReactiveVoiceRestrictionsUFR then
		rawset(
			self,
			"voiceInterventionConnection",
			voiceInterventionReceivedSignal:connect(function(interventionDetail)
				self:_onUFRInterventionReceived(interventionDetail)
			end)
		)
	end

	for _, v in WATCHED_MESSAGE_TYPES do
		self.SignalREventTable[v :: WatchedMessageTypes] = Instance.new("BindableEvent")
	end

	-- shouldThrottleParticipantUpdate is only true if and only if FInt > 0 and user is in throttle IXP treatment
	self.shouldThrottleParticipantUpdate = false
	self.participantsStateThrottleTime = 0
	self.lastParticipantsStateUpdate = 0
	self.lastStateUpdateCounter = 0
	self.reverseNudgeToxicUserRemovalCallbacks = {}
	if GetFIntThrottleParticipantsUpdateMs() > 0 then
		self.participantsStateThrottleTime = GetFIntThrottleParticipantsUpdateMs() / 1000.0
		local layerFetchSuccess, layerData = pcall(function()
			return IXPServiceWrapper:GetLayerData(FStringVoiceUIImprovementsIXPLayerName)
		end)
		if layerFetchSuccess and layerData and layerData[FStringThrottleParticipantsUpdateIXPLayerValue] then
			self.shouldThrottleParticipantUpdate = true
		end
	end

	local iconStyle = "SpeakerLight"
	self.MuteStatusIcons = {
		MicOn = self:GetIcon("Unmuted0", iconStyle),
		MicOff = self:GetIcon("Muted", iconStyle),
		MicDisabled = self:GetIcon("Muted", iconStyle),
		Loading = self:GetIcon("Connecting", iconStyle),
		Error = self:GetIcon("Error", iconStyle),
	}

	self.PlayerMuteStatusIcons = {
		MicOn = self:GetIcon("Unmuted0", "MicLight"),
		MicOff = self:GetIcon("Muted", "MicLight"),
		MicDisabled = self:GetIcon("Muted", "MicLight"),
		Loading = self:GetIcon("Connecting", "MicLight"),
		Error = self:GetIcon("Error", "MicLight"),
	}

	local shouldSendConnectDisconnectAnalytics = false
	local attemptVoiceRejoinConnection = self.attemptVoiceRejoin.Event:Connect(function()
		shouldSendConnectDisconnectAnalytics = true
	end)

	local VoiceStore = if GetFFlagExpChatUseVoiceParticipantsStore()
		then ExperienceChat.Stores.GetVoiceStore(false)
		else nil
	self.coreVoiceManager:subscribe("GetPermissions", function(callback, permissions, shouldNotRequestPerms, rawGet)
		local context = "VoiceChatServiceManager.requestMicPermission"
		if self.inExpUpsellEntrypoint ~= nil then
			context = self.inExpUpsellEntrypoint
		end
		self.getPermissionsFunction(callback, permissions, shouldNotRequestPerms, context, rawGet)
	end)
	self.coreVoiceManager:subscribe("OnVoiceParticipantRemoved", function(userId)
		if GetFFlagExpChatUseVoiceParticipantsStore() then
			VoiceStore.handleVoiceParticipantRemoved(userId)
		elseif ExperienceChat.Events.VoiceParticipantRemoved then
			ExperienceChat.Events.VoiceParticipantRemoved(tostring(userId))
		end
	end)
	self.coreVoiceManager:subscribe("OnVoiceParticipantAdded", function(userId)
		if GetFFlagExpChatUseVoiceParticipantsStore() then
			VoiceStore.handleVoiceParticipantAdded(userId)
		elseif ExperienceChat.Events.VoiceParticipantAdded then
			ExperienceChat.Events.VoiceParticipantAdded(tostring(userId))
		end
	end)
	self.coreVoiceManager:subscribe("OnVoiceParticipantToggleMuted", function(userId, isMuted)
		if ExperienceChat.Events.VoiceParticipantToggleMuted then
			ExperienceChat.Events.VoiceParticipantToggleMuted(tostring(userId), isMuted)
		end
	end)
	self.coreVoiceManager:subscribe("OnUserAndPlaceCanUseVoiceResolved", function(userSettings, universePlaceSettings)
		self:_onUserAndPlaceCanUseVoiceResolved(userSettings, universePlaceSettings)
	end)
	if FFlagReactiveVoiceRestrictionsUFR then
		self.coreVoiceManager:subscribe("OnJoinAgeVerificationOverlayFetched", function(overlay)
			self:_onJoinAgeVerificationOverlayFetched(overlay)
		end)
	end
	self.coreVoiceManager:subscribe("OnRequestMicPermissionResolved", function()
		if GetFFlagEnableUniveralVoiceToasts() then
			if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider
			then return self:CheckAndShowNotAudiblePrompt():andThen(function()
				return self:ShowNotAudiblePromptVoiceChatVolume()
			end)
			else 
				return self:CheckAndShowNotAudiblePrompt()
			end
		end
	end)
	self.coreVoiceManager:subscribe("OnRequestMicPermissionRejected", function()
		-- Check mic permission settings. Show prompt if no permission
		if self:IsSeamlessVoice() then
			self.deniedMicPermissions = true
		end
		if GetFFlagEnableUniveralVoiceToasts() and not FFlagSkipVoicePermissionCheck then
			return self:CheckAndShowPermissionPrompt()
		end
	end)

	if GetFFlagMicConsumerRegistry() then
		self.coreVoiceManager:subscribe("OnMicPermissionDeniedToast", function()
			self:showPrompt("MicPermissionDenied")
		end)

		self.coreVoiceManager:subscribe("OnMicFirstUnmutePrivacy", function()
			self:showPrompt("MicFirstUnmutePrivacy")
		end)
	end

	if FFlagAgeCheckJoinIntentUnmutes then
		self.coreVoiceManager:subscribe("OnAgeCheckCompletedWithoutVoice", function()
			self:_applyJoinIntentWithoutVoice()
		end)
	end

	if DebugShowAudioDeviceInputDebugger then
		self.coreVoiceManager:subscribe("OnDevicePlayerChanged", function()
			self:UpdateAudioDeviceInputDebugger()
		end)
		self.coreVoiceManager:subscribe("OnDeviceActiveChanged", function()
			self:UpdateAudioDeviceInputDebugger()
		end)
		self.coreVoiceManager:subscribe("OnDeviceMuteChanged", function()
			self:UpdateAudioDeviceInputDebugger()
		end)
		if FFlagEnablePartyVoiceChangersInLua then
			self.coreVoiceManager:subscribe("OnVoiceChangerChanged", function()
				self:UpdateAudioDeviceInputDebugger()
			end)
		end
		self.coreVoiceManager:subscribe("OnPlayerMuted", function()
			self:UpdateAudioDeviceInputDebugger()
		end)
		self.coreVoiceManager:subscribe("OnAudioDeviceInputAdded", function()
			self:UpdateAudioDeviceInputDebugger()
		end)
		self.coreVoiceManager:subscribe("OnAudioDeviceInputRemoved", function()
			self:UpdateAudioDeviceInputDebugger()
		end)
		self.coreVoiceManager:subscribe("OnDeviceMutedByLocalUserChanged", function()
			self:UpdateAudioDeviceInputDebugger()
		end)
	end
	self.coreVoiceManager:subscribe("OnStateChanged", function(oldState, newState)
		MicrophoneDevicePermissionsLogging:setClientSessionId(self.coreVoiceManager:GetSessionId())

		if newState == (Enum :: any).VoiceChatState.Ended or newState == (Enum :: any).VoiceChatState.Failed then
			self.voiceConnectEventReportedForActiveSession = false
		end

		if newState == (Enum :: any).VoiceChatState.Joined then
			if
				FFlagVoiceVolumeControlsGlobalVoiceVolumeSliderIxpExposure
				and VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(
					true,
					game:GetService("VoiceChatService").UseNewAudioApi
				)
			then
				IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringVoiceVolumeControlsIxpLayer)
			end
		end

		-- Any join (auto-connect included) spends the rewarm, so a re-arm only reaches users who were
		-- disconnected when FIntVoiceRewarmReArmCount was bumped.
		if
			FFlagShowJoinVoiceWhenDisconnected
			and FFlagEnableVoiceRewarmReArm
			and newState == (Enum :: any).VoiceChatState.Joined
			and self:ShouldRewarmUser()
		then
			self:ConsumeVoiceRewarm()
		end

		if
			newState == (Enum :: any).VoiceChatState.Joined
			and self:GetVoiceJoinProgress() == VOICE_JOIN_PROGRESS.Idle
			and not self.voiceConnectEventReportedForActiveSession
		then
			local connectData = self:GetConnectDisconnectAnalyticsData()
			connectData.connectionSource = VoiceConstants.VOICE_CONNECTION_SOURCE.AUTO_CONNECT
			self.pendingConnectionSource = nil
			self.Analytics:reportConnectDisconnectEvents("voiceConnectEvent", connectData)
			if FFlagVoiceConnectDisconnectGrafanaMetrics then
				self.Analytics:reportVoiceConnected(
					getEnumName(VoiceConstants.VOICE_CONNECTION_SOURCE, connectData.connectionSource)
				)
			end
			self.voiceConnectEventReportedForActiveSession = true
			shouldSendConnectDisconnectAnalytics = false
			attemptVoiceRejoinConnection:Disconnect()
		end
		local inEndedState = newState == (Enum :: any).VoiceChatState.Ended
		if inEndedState then
			local reasonData = self:GetConnectDisconnectAnalyticsData()
			reasonData.disconnectReason = self.pendingDisconnectReason or VoiceConstants.VOICE_DISCONNECT_REASON.SYSTEM
			self.Analytics:reportConnectDisconnectEvents("voiceDisconnectReasonEvent", reasonData)
			if FFlagVoiceConnectDisconnectGrafanaMetrics then
				self.Analytics:reportVoiceDisconnected(
					getEnumName(VoiceConstants.VOICE_DISCONNECT_REASON, reasonData.disconnectReason)
				)
			end
			self.pendingDisconnectReason = nil
		end

		if
			inEndedState
			and self.bannedUntil == nil
			and (not FFlagProactiveVoiceRestrictionsUFR or self:GetVoiceRestrictionState(false) == "normal")
		then
			if FFlagDisableLeaveToastInStudio and self.runService:IsStudio() then
				return
			end
			self:showPrompt(VoiceChatPromptType.LeaveVoice)
		end
	end)

	self.coreVoiceManager:subscribe("OnVoiceChatServiceInitialized", function()
		self:ShowVoiceUI()
		if FFlagDebugSimulateConnectDisconnect then
			log:debug("Simulating join voice")
			self:simulateVoiceConnectDisconnect()
		end

		if not self.coreVoiceManager.initializedPostSuspension then
			local success, value = pcall(function()
				return AppStorageService:GetItem(VoiceConstants.VOICE_WITH_TC_TOAST_KEY) == "true"
			end)
			local hasSeenJoinVoiceTcToast = if success then value else true

			if not hasSeenJoinVoiceTcToast then
				self:showPrompt(VoiceChatPromptType.UpdateOnAutoJoinToast)
				pcall(function()
					AppStorageService:SetItem(VoiceConstants.VOICE_WITH_TC_TOAST_KEY, "true")
					AppStorageService:Flush()
				end)
			end
		end
	end)

	self.coreVoiceManager:subscribe("OnInitialJoinFailed", function()
		self:InitialJoinFailedPrompt()
	end)
	self.coreVoiceManager:subscribe("OnPlayerModerated", function()
		self.pendingDisconnectReason = VoiceConstants.VOICE_DISCONNECT_REASON.MODERATED
		self:ShowPlayerModeratedMessage()
	end)

	self.coreVoiceManager:subscribe("OnRetryRequested", function()
		self:showPrompt(VoiceChatPromptType.Retry)
	end)
	self.coreVoiceManager:subscribe("OnVoiceToxicityModal", function()
		log:debug("Showing Voice Toxicity Modal")

		if FFlagProactiveVoiceRestrictionsUFRIXPExposure then
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.VoiceUserIDLayer)
		end
		if FFlagProactiveVoiceRestrictionsUFR then
			showLegacyVoiceRestriction({
				manager = self,
				settings = nil,
				trigger = "toxicityModal",
				isCurrent = function()
					return true
				end,
			})
			return
		end

		if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and VoiceNudgeUseNewDACopy() then
			self:showPrompt(VoiceChatPromptType.VoiceToxicityModalV2)
		else 
			self:showPrompt(VoiceChatPromptType.VoiceToxicityModal)
		end 
	end)
	self.coreVoiceManager:subscribe("OnVoiceToxicityToast", function()
		log:debug("Showing Voice Toxicity Toast") 
		if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and VoiceNudgeUseNewDACopy() then 
			self:showPrompt(VoiceChatPromptType.VoiceToxicityToastV2)
		else 
			self:showPrompt(VoiceChatPromptType.VoiceToxicityToast)
		end  
	end)
	self.coreVoiceManager:subscribe("OnPermissionRequested", function()
		if GetFFlagShowDevicePermissionsModal() then
			self:showPrompt(VoiceChatPromptType.DevicePermissionsModal)
		else
			self:showPrompt(VoiceChatPromptType.Permission)
		end
	end)
	self.coreVoiceManager:subscribe("OnShowDataConsentToast", function()
		if GetFFlagEnableSeamlessVoiceDataConsentToast() then
			self:showDataConsentToast()
		end
	end)
	self.coreVoiceManager:subscribe("OnVoiceReverseNudgeIconColorChange", function(details)
		log:debug("Showing Reverse Nudge Icon Color Change")
		if ExperienceChat.Events.AddReverseNudgeToxicUser and ExperienceChat.Events.RemoveReverseNudgeToxicUser then
			self:AddReverseNudgeToxicUser(
				details.toxicUserId,
				ExperienceChat.Events.AddReverseNudgeToxicUser,
				ExperienceChat.Events.RemoveReverseNudgeToxicUser
			)
		end
	end)
	self.coreVoiceManager.setVoiceUIVisibility.Event:Connect(function(enable: boolean)
		if enable then
			self:ShowVoiceUI()
		else
			self:HideVoiceUI()
		end
	end)
	self.coreVoiceManager:subscribe("OnVoiceJoin", function()
		if GetFFlagNonVoiceFTUX() and self.hasLeftFTUX then
			self.hasLeftFTUX = false
				self:showJoinVoicePrompt()

			self.Analytics:reportConnectDisconnectEvents(
				"voiceConnectFtuxLeaveEvent",
				self:GetConnectDisconnectAnalyticsData()
			)
		elseif self:IsSeamlessVoice() then
				self:showJoinVoicePrompt()
			self:SetVoiceConnectCookieValue(true)
		else
			self:showPrompt(VoiceChatPromptType.VoiceConsentAcceptedToast)
		end

		-- Toggles the mic after an age check because the A JOIN_VOICE entrypoint already toggles the mic 
		if
			FFlagAgeCheckJoinIntentUnmutes
			and self.coreVoiceManager:ConsumeAgeCheckJoinIntent()
			and self.inExpUpsellEntrypoint ~= VoiceConstants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE
		then
			local micManager = self:GetMicManager()
			if micManager then
				micManager:SetMicActive(true)
			elseif self.localMuted == true then
				self:ToggleMic()
			end
		end

		if GetFFlagEnableVoiceChatMuteForVideoCaptures() and self.CaptureService:IsCapturingVideo() then
			if GetFFlagEnableCrossExperienceVoiceCaptureMute() then
				GlobalVoiceManager:MuteAll("Capture")
				self:HideVoiceUI()
			else
				self:MuteAll(true, "Capture")
				self:HideVoiceUI()
			end
		end

		if shouldSendConnectDisconnectAnalytics then
			local connectData = self:GetConnectDisconnectAnalyticsData()
			connectData.connectionSource = self.pendingConnectionSource
			self.pendingConnectionSource = nil
			self.Analytics:reportConnectDisconnectEvents("voiceConnectEvent", connectData)
			if FFlagVoiceConnectDisconnectGrafanaMetrics then
				self.Analytics:reportVoiceConnected(
					getEnumName(VoiceConstants.VOICE_CONNECTION_SOURCE, connectData.connectionSource)
				)
			end
			self.voiceConnectEventReportedForActiveSession = true
			shouldSendConnectDisconnectAnalytics = false
			attemptVoiceRejoinConnection:Disconnect()
		end
	end)
	return self
end

local function shorten(id)
	return "..." .. string.sub(tostring(id), -4)
end

function VoiceChatServiceManager:subscribe(eventName: CoreVoiceManagerEvent, callback: any)
	return self.coreVoiceManager:subscribe(eventName, callback)
end

function VoiceChatServiceManager:unsubscribe(eventName: CoreVoiceManagerEvent, callback: any)
	self.coreVoiceManager:unsubscribe(eventName, callback)
end

function VoiceChatServiceManager:_reportJoinFailed(result, level)
	return self.coreVoiceManager:_reportJoinFailed(result, level)
end

function VoiceChatServiceManager:_asyncInit()
	return self.coreVoiceManager:_asyncInit()
end

function VoiceChatServiceManager:asyncInit()
	return self.coreVoiceManager:asyncInit()
end

function VoiceChatServiceManager:CheckAudioInputExists()
	return self.coreVoiceManager:CheckAudioInputExists()
end

function VoiceChatServiceManager:getService()
	return self.service
end

function VoiceChatServiceManager:GetMicManager()
	return self.coreVoiceManager and self.coreVoiceManager.micManager or nil
end

function VoiceChatServiceManager:HasLocalVoiceDevice(): boolean
	return self.coreVoiceManager:HasLocalVoiceDevice()
end

function VoiceChatServiceManager:SubscribeToLocalAudioDeviceChanges(callback: () -> ())
	self.coreVoiceManager:subscribe("OnLocalAudioDeviceChanged", callback)
end

function VoiceChatServiceManager:GetMutedAnyone()
	return self.coreVoiceManager:GetMutedAnyone()
end

function VoiceChatServiceManager:RecordGameSettingsOpened()
	self.coreVoiceManager:RecordGameSettingsOpened()
end

function VoiceChatServiceManager:ReportVoiceVolumeImpressionsIfNeeded()
	self.coreVoiceManager:ReportVoiceVolumeImpressionsIfNeeded()
end

function VoiceChatServiceManager:GetRequest(url, method)
	return self.coreVoiceManager:GetRequest(url, method)
end

function VoiceChatServiceManager:PostRequest(url, method, postBody)
	local success, result = pcall(function()
		local request = self.HttpRbxApiService:PostAsyncFullUrl(
			url,
			postBody,
			Enum.ThrottlingPriority.Default,
			Enum.HttpContentType.ApplicationJson,
			Enum.HttpRequestType.Players
		)
		return HttpService:JSONDecode(request)
	end)
	return success and result
end

type AgeVerificationOverlayData = {
	universePlaceVoiceEnabledSettings: any,
	voiceSettings: any,
	showVoiceInExperienceUpsell: boolean,
	showVoiceInExperienceUpsellVariant: string,
	showDataConsentToast: boolean,
}

function VoiceChatServiceManager:_GetShowAgeVerificationOverlay(hasMicPermissions): nil | AgeVerificationOverlayData
	return self.coreVoiceManager:_GetShowAgeVerificationOverlay(hasMicPermissions)
end

function VoiceChatServiceManager:simulateVoiceConnectDisconnect()
	task.spawn(function()
		while true do
			task.wait(FIntDebugConnectDisconnectInterval)
			if self.voiceUIVisible then
				log:debug("Hiding Voice")
				self:HideVoiceUI()
			else
				log:debug("Showing Voice")
				self:ShowVoiceUI()
			end
		end
	end)
end

function VoiceChatServiceManager:FetchAgeVerificationOverlay(hasMicPermissions): nil | AgeVerificationOverlayData
	return self.coreVoiceManager:FetchAgeVerificationOverlay(hasMicPermissions)
end

function VoiceChatServiceManager:FetchPhoneVerificationUpsell(
	layerName: string,
	sessionStartTime: number?,
	forceRefetch: boolean?
)
	return self.coreVoiceManager:FetchPhoneVerificationUpsell(layerName, sessionStartTime, forceRefetch)
end

function VoiceChatServiceManager:RecordUserSeenModal(modalId: string): nil
	return PostRecordUserSeenGeneralModal(bind(self, "PostRequest"), modalId)
end

function VoiceChatServiceManager:checkAndUpdateSequence(namespace: string, value: number)
	return self.coreVoiceManager:checkAndUpdateSequence(namespace, value)
end

function VoiceChatServiceManager:onMissedSequence(namespace)
	return self.coreVoiceManager:onMissedSequence(namespace)
end

function VoiceChatServiceManager:watchSignalR()
	return self.coreVoiceManager:watchSignalR()
end

--[[
	Given the response from PermissionProtocol, check if voice has been given.
	Multiple permissions may have been asked for, so narrow down to voice.
]]
function VoiceChatServiceManager:voicePermissionGranted(permissionResponse)
	return self.coreVoiceManager:voicePermissionGranted(permissionResponse)
end

function VoiceChatServiceManager:GetSignalREvent(type: WatchedMessageTypes): RBXScriptSignal
	return self.coreVoiceManager:GetSignalREvent(type)
end

-- Map AvatarChatService feature mask to VoiceChat structs.
function VoiceChatServiceManager:avatarChatUserAndPlaceSettingsValueOfClientFeatures(clientFeatures)
	return self.coreVoiceManager:avatarChatUserAndPlaceSettingsValueOfClientFeatures(clientFeatures)
end

function VoiceChatServiceManager:resolveAvatarChatUserAndPlaceSettings()
	return self.coreVoiceManager:resolveAvatarChatUserAndPlaceSettings()
end

function VoiceChatServiceManager:EnableVoice()
	return self.coreVoiceManager:EnableVoice()
end

function VoiceChatServiceManager:_VoiceChatFirstTimeUX(appStorageService: AppStorageService)
	local hasShownFTUX, STUXCount
	local success = pcall(function()
		local rawHasShownFTUX = appStorageService:GetItem(VoiceConstants.SEAMLESS_VOICE_FTUX_KEY)
		local RawSTUXCount = appStorageService:GetItem(VoiceConstants.SEAMLESS_VOICE_STUX_KEY)
		hasShownFTUX = rawHasShownFTUX == "true"
		STUXCount = if RawSTUXCount == nil then 0 else tonumber(RawSTUXCount)
	end)

	if not success then
		log:warning("Failed to read FTUX/STUX from AppStorage")
		return
	end

	log:trace("hasShownFTUX: {}. STUXCount: {}", hasShownFTUX, STUXCount)

	if not hasShownFTUX then
		log:debug("Showing FTUX")
		self.isShowingFTUX = true
		self.Analytics:reportConnectDisconnectEvents(
			"voiceConnectFtuxJoinEvent",
			self:GetConnectDisconnectAnalyticsData()
		)

		if GetFFlagNonVoiceFTUX() then
			ExperienceChat.Events.VoiceUIVisibilityChanged(true)
		else
			self:MuteAll(true, "FTUX")
			self.muteAllChanged.Event:Once(function()
				self:HideFTUX(appStorageService)
				self.Analytics:reportConnectDisconnectEvents(
					"voiceConnectFtuxLeaveEvent",
					self:GetConnectDisconnectAnalyticsData()
				)
			end)
			self.talkingChanged.Event:Once(function()
				self:HideFTUX(appStorageService)
			end)
			if GetFFlagEnableFtuxExitOnMuteToggle() then
				self.coreVoiceManager.onPlayerMuteToggled.Event:Once(function()
					self:HideFTUX(appStorageService)
				end)
			end
		end
	elseif
		STUXCount < FIntSeamlessVoiceSTUXDisplayCount
		and (not FFlagFixSTUXShowingIncorrectly or self:GetVoiceConnectCookieValue())
	then
		log:debug("Showing STUX")
		self:showPrompt(VoiceChatPromptType.JoinVoiceSTUX)
		pcall(function()
			appStorageService:SetItem(VoiceConstants.SEAMLESS_VOICE_STUX_KEY, tostring(STUXCount + 1))
			appStorageService:Flush()
		end)
	end
end

function VoiceChatServiceManager:VoiceChatFirstTimeUX(appStorageService: AppStorageService)
	-- Return early if the experience is not voice enabled
	if FFlagFixSTUXShowingIncorrectly and not self:verifyUniverseAndPlaceCanUseVoice() then
		log:debug("Universe/place is not voice enabled, do not run FTUX/STUX")
		return
	end

	-- We only want to do this once per voice session
	if not FFlagDebugSkipSeamlessVoiceAPICheck then
		local permissions = self:FetchAgeVerificationOverlay()
		if
			type(permissions) == "table"
			and permissions.voiceSettings
			and permissions.voiceSettings.seamlessVoiceStatus
				~= VoiceConstants.SEAMLESS_VOICE_STATUS_ENABLED_NEW_USER
		then
			log:debug("User not eligible for FTUX/STUX")
			return
		end
	end
	local function startFTUX()
		log:debug("Starting FTUX")
		self:_VoiceChatFirstTimeUX(appStorageService)
	end
	if GetFFlagNonVoiceFTUX() then
		startFTUX()
	else
		self:asyncInit()
			:andThen(function()
				local stateChangedConnection: RBXScriptConnection
				if
					self.service.VoiceChatState
					and self.service.VoiceChatState == (Enum :: any).VoiceChatState.Joined
				then
					startFTUX()
				end
				stateChangedConnection = self.service.StateChanged:Connect(function(_oldState, newState)
					if newState == (Enum :: any).VoiceChatState.Joined then
						startFTUX()
						stateChangedConnection:Disconnect()
					end
				end)
			end)
			:catch(function(e)
				log:trace("Failed to start FTUX: {}", e)
			end)
	end
end

function VoiceChatServiceManager:HideFTUX(appStorageService: AppStorageService)
	self.isShowingFTUX = false
	self.hideFTUXSignal:Fire()
	pcall(function()
		appStorageService:SetItem(VoiceConstants.SEAMLESS_VOICE_FTUX_KEY, "true")
		appStorageService:Flush()
	end)
	if GetFFlagNonVoiceFTUX() then
		self.hasLeftFTUX = true
		self.attemptVoiceRejoin:Fire()
	end
	if not GetFFlagNonVoiceFTUX() then
		self:MuteAll(false, "FTUX")
		self:showPrompt(VoiceChatPromptType.JoinedVoiceToast)
	end
end

function VoiceChatServiceManager:_onUserAndPlaceCanUseVoiceResolved(userSettings, universePlaceSettings)
	self.bannedUntil = nil
	if userSettings and userSettings.isBanned then
		if FFlagProactiveVoiceRestrictionsUFRIXPExposure then
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.VoiceUserIDLayer)
		end
		if FFlagProactiveVoiceRestrictionsUFR then
			self.voiceRestrictionController.check("gameJoin", userSettings)
			return
		end

		local informedOfBanResult = GetInformedOfBan(bind(self, "GetRequest"))
		if informedOfBanResult and not informedOfBanResult.informedOfBan then
			-- AvatarChatService currently cant provide more than flags, hence we still need an additional request here for banned users.
			if
				GetFFlagAvatarChatServiceEnabled()
				and GetFFlagVoiceChatServiceManagerUseAvatarChat()
				and userSettings.bannedUntil == nil
			then
				self:ShowPlayerModeratedMessage()
			else
				if userSettings.bannedUntil == nil then
					self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedPermanent)
				else
					self.bannedUntil = userSettings.bannedUntil
					if userSettings.banReason == BAN_REASON.NUDGE_V3 then 
						if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and VoiceNudgeUseNewDACopy() then 
							self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedTemporaryBV2)
						else 
							self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedTemporaryB)
						end  
					else
						self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedTemporary)
					end
				end
			end
		end

		if informedOfBanResult and informedOfBanResult.informedOfBan then
			self:ShowPlayerModeratedMessage(true)
		end
	elseif self.runService:IsStudio() and userSettings and not userSettings.isVoiceEnabled then
		self:showPrompt(VoiceChatPromptType.User)
	elseif
		self.runService:IsStudio()
		and universePlaceSettings
		and not universePlaceSettings.isPlaceEnabledForVoice
	then
		self:showPrompt(
			VoiceChatPromptType.Place,
			GetFFlagEnableVoicePromptReasonText() and (table.concat(universePlaceSettings.reasons or {}, "") or nil)
				or nil
		)
	end
end

-- Players who only need to acknowledge an ended restriction join voice unbanned, so the dialog comes from the overlay.
function VoiceChatServiceManager:_onJoinAgeVerificationOverlayFetched(overlay)
	local voiceSettings = if type(overlay) == "table" then overlay.voiceSettings else nil
	if not voiceSettings or voiceSettings.isBanned or voiceSettings.banReason ~= BAN_REASON.UFR_UNACKNOWLEDGED_EXPIRED then
		return
	end
	-- Exposure is logged before the experiment flag, so both arms count the same players.
	if FFlagProactiveVoiceRestrictionsUFRIXPExposure then
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.VoiceUserIDLayer)
	end
	if FFlagProactiveVoiceRestrictionsUFR then
		self.voiceRestrictionController.showPendingAcknowledgement(voiceSettings)
	end
end

function VoiceChatServiceManager:ChangeVoiceJoinProgress(state: VoiceConstants.VoiceJoinProgressType)
	return self.coreVoiceManager:ChangeVoiceJoinProgress(state)
end

function VoiceChatServiceManager:GetVoiceJoinProgress(): VoiceConstants.VoiceJoinProgressType
	return self.coreVoiceManager.VoiceJoinProgress
end

function VoiceChatServiceManager:UserOnlyEligibleForVoice(): boolean
	return self.coreVoiceManager:UserOnlyEligibleForVoice()
end

function VoiceChatServiceManager:UserOnlyEligibleForVoiceViaOverlay(): boolean
	return self.coreVoiceManager:UserOnlyEligibleForVoiceViaOverlay()
end

function VoiceChatServiceManager:UserVoiceEnabled(): boolean
	return self.coreVoiceManager:UserVoiceEnabled()
end

function VoiceChatServiceManager:UserInInExperienceUpsellTreatment(): boolean
	return self.coreVoiceManager:UserInInExperienceUpsellTreatment()
end

function VoiceChatServiceManager:UserEligibleForInExperienceUpsell(): boolean
	return self.coreVoiceManager:UserEligibleForInExperienceUpsell()
end


function VoiceChatServiceManager:ShowInExperienceVoiceUpsell(entrypoint: string)
	local ageVerificationResponse = self:FetchAgeVerificationOverlay()
	if FFlagGuardVoiceInExpUpsellVariant and type(ageVerificationResponse) ~= "table" then
		return
	end
	
	local voiceInExpUpsellVariant = ageVerificationResponse.showVoiceInExperienceUpsellVariant

	self:SetInExpUpsellEntrypoint(entrypoint)

	local promptToShow = self:GetInExpUpsellPromptFromEnum(voiceInExpUpsellVariant)
	self:showPrompt(promptToShow)
end

function VoiceChatServiceManager:ShowInExperiencePhoneVoiceUpsell(entrypoint: string, layerName: string)
	self:SetInExpUpsellEntrypoint(entrypoint)

	PhoneUpsellController.openPhoneUpsell({
		origin = "inExperience",
		eventContext = "verificationUpsell",
		entryConfig = {
			titleKey = "Feature.VerificationUpsell.Heading.UnlockVoiceChat",
			descriptionKey = "Feature.VerificationUpsell.Description.UnlockVoiceChatBody",
			buttonKey = if GetFFlagInExperiencePhoneUpsellNewCopy()
				then "Feature.AccountSettings.Action.Verify"
				else "Feature.VerificationUpsell.Action.AddPhoneNumber",
			extraButtonConfig = {
				extraButtonKey = "Feature.VerificationUpsell.Action.NotNow",
			},
			legalTextKey = "Feature.VerificationUpsell.Description.VoiceLegalDisclaimer2",
		},
		onSuccessBeforeToast = function()
			self.coreVoiceManager:DisablePhoneVerificationUpsell()
			PostPhoneUpsellDisplayed(bind(self, "PostRequest"), layerName, os.time(), false)
		end,
		onSuccess = function()
			if self.pendingConnectionSource == nil then
				self.pendingConnectionSource = VoiceConstants.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
			end
			self:EnableVoice()
		end,
		closeUpsell = function()
			if entrypoint ~= VoiceConstants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
				self:showPrompt(VoiceChatPromptType.VoiceConsentDeclinedToast)
			end
			PostPhoneUpsellDisplayed(bind(self, "PostRequest"), layerName, os.time(), true)
		end,
	})
end

function VoiceChatServiceManager:DisablePhoneVerificationUpsell()
	self.coreVoiceManager:DisablePhoneVerificationUpsell()
end

function VoiceChatServiceManager:SetInExpUpsellEntrypoint(entrypoint: string)
	self.inExpUpsellEntrypoint = entrypoint
end

function VoiceChatServiceManager:userAndPlaceCanUseVoice()
	return self.coreVoiceManager:userAndPlaceCanUseVoice()
end

function VoiceChatServiceManager:verifyUniverseAndPlaceCanUseVoice()
	return self.coreVoiceManager:verifyUniverseAndPlaceCanUseVoice()
end

function VoiceChatServiceManager:GetVoiceConnectCookieValue(): boolean
	return self.coreVoiceManager:GetVoiceConnectCookieValue()
end

function VoiceChatServiceManager:GetVoiceConnectCookie(): string
	return self.coreVoiceManager:GetVoiceConnectCookie()
end

function VoiceChatServiceManager:SetVoiceConnectCookieValue(value: boolean): boolean
	return self.coreVoiceManager:SetVoiceConnectCookieValue(value)
end

function VoiceChatServiceManager:GetVoiceRewarmCookie(): string
	return self.coreVoiceManager:GetVoiceRewarmCookie()
end

function VoiceChatServiceManager:SetVoiceRewarmCookie(value: string)
	self.coreVoiceManager:SetVoiceRewarmCookie(value)
end

function VoiceChatServiceManager:ShouldRewarmUser(): boolean
	return self.coreVoiceManager:ShouldRewarmUser()
end

function VoiceChatServiceManager:ConsumeVoiceRewarm()
	self.coreVoiceManager:ConsumeVoiceRewarm()
end

function VoiceChatServiceManager:SetNewUserFTUXCookieValue(value: boolean): boolean
	return self.coreVoiceManager:SetNewUserFTUXCookieValue(value)
end

function VoiceChatServiceManager:ShowPlayerModeratedMessage(informedOfBan: boolean?)
	if FFlagProactiveVoiceRestrictionsUFRIXPExposure then
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.VoiceUserIDLayer)
	end
	if FFlagProactiveVoiceRestrictionsUFR then
		self.voiceRestrictionController.check("removedFromVoice")
		return
	end

	local userSettings = GetUserSettings(bind(self, "GetRequest"))
	if not userSettings or not userSettings.isBanned then
		self:_reportJoinFailed("PlayerModeratedBadState", Analytics.ERROR)
		return
	else
		self.banReason = userSettings.banReason
		if userSettings.bannedUntil == nil then
			self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedPermanent)
		else
			self.bannedUntil = userSettings.bannedUntil

			if informedOfBan then
				self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedTemporaryToast)
			else
				if self.banReason == BAN_REASON.NUDGE_V3 then  
					if  GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and VoiceNudgeUseNewDACopy() then 
						self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedTemporaryBV2)
					else 
						self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedTemporaryB)
					end
				else
					self:showPrompt(VoiceChatPromptType.VoiceChatSuspendedTemporary)
				end
			end
		end
	end
end

function VoiceChatServiceManager:GetVoiceRestrictionState(scope)
	return self.voiceRestrictionController.getPresentationState(scope)
end

function VoiceChatServiceManager:ShowVoiceRestriction()
	self.voiceRestrictionController.check("micTap")
end

-- A nudge or an already-expired timeout only shows the dialog; an active timeout also leaves voice.
function VoiceChatServiceManager:_onUFRInterventionReceived(interventionDetail)
	-- The signal also fires for nudges, which only get the UFR dialog.
	if interventionDetail.type ~= InterventionConstants.NotificationDialogType.Timeout then
		return
	end

	local isActive, endTimestamp = getActiveInterventionTimeoutEnd(interventionDetail, getServerNow())
	if not isActive then
		return
	end

	self.pendingDisconnectReason = VoiceConstants.VOICE_DISCONNECT_REASON.MODERATED
	self.voiceRestrictionController.applyUFRTimeout(endTimestamp)
	self.coreVoiceManager:LeaveVoiceForRestriction()
end

function VoiceChatServiceManager:CheckCallState()
	return self.coreVoiceManager:CheckCallState()
end

function VoiceChatServiceManager:ShowVoiceChatLoadingMessage()
	self:showPrompt(VoiceChatPromptType.VoiceLoading)
end

function VoiceChatServiceManager:requestMicPermission()
	return self.coreVoiceManager:requestMicPermission()
end

function VoiceChatServiceManager:canUseServiceAsync()
	return self.coreVoiceManager:canUseServiceAsync()
end

-- Unused anywhere
function VoiceChatServiceManager:canUseService()
	if self.available ~= nil or not game:GetEngineFeature("VoiceChatSupported") then
		return false
	end
	local success, result = pcall(function()
		local request = HttpRbxApiService:GetAsyncFullUrl(
			"https://voice.roblox.com/v1/settings",
			Enum.ThrottlingPriority.Default,
			Enum.HttpRequestType.Players
		)
		return HttpService:JSONDecode(request)
	end)
	local canUseService = success and result.isVoiceEnabled
	-- Make sure we only call this once
	if not canUseService then
		self.available = VOICE_CHAT_AVAILABILITY.UserNotAvailable
	end
	return canUseService
end

function VoiceChatServiceManager:ensureInitialized(action)
	return self.coreVoiceManager:ensureInitialized(action)
end

-- implementation wrappers for when VoiceChatInternal is deprecated
function VoiceChatServiceManager:GetSessionId()
	return self.coreVoiceManager:GetSessionId()
end

function VoiceChatServiceManager:GetChannelId()
	return self.coreVoiceManager:GetChannelId()
end

function VoiceChatServiceManager:JoinWithVoiceMuteData(obj)
	return self.coreVoiceManager:JoinWithVoiceMuteData(obj)
end

function VoiceChatServiceManager:calculateBanDuration(startTimestamp: number, endTimestamp: number)
	return math.ceil((endTimestamp - startTimestamp) / 60)
end

-- Return both the remaining minutes and the ban end timestamp in seconds.
-- VoiceChatPromptFrame uses them to choose a countdown or format an end date.
function VoiceChatServiceManager:getBanEnd(now: number, bannedUntilSeconds: number)
	return {
		minutes = self:calculateBanDuration(now, bannedUntilSeconds),
		absoluteSeconds = bannedUntilSeconds,
	}
end

function VoiceChatServiceManager:ShowVoiceUI()
	self.voiceUIVisible = true
	self.showVoiceUI:Fire()

	if ExperienceChat.Events.VoiceUIVisibilityChanged then
		ExperienceChat.Events.VoiceUIVisibilityChanged(true)
	end
end

function VoiceChatServiceManager:HideVoiceUI()
	self.voiceUIVisible = false
	self.hideVoiceUI:Fire()

	if ExperienceChat.Events.VoiceUIVisibilityChanged then
		ExperienceChat.Events.VoiceUIVisibilityChanged(false)
	end
end

function VoiceChatServiceManager:createPromptInstance(onReadyForSignal, promptType)
	if self.promptSignal then
		self.promptSignal:Destroy()
		self.promptSignal = nil
	end
	self.promptSignal = Instance.new("BindableEvent")
	local errorText = nil
	if GetFFlagEnableVoicePromptReasonText() then
		errorText = self.errorText
	end

	local isUpdatedBanModalB = promptType == VoiceChatPromptType.VoiceChatSuspendedTemporaryB 
	if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then 
		isUpdatedBanModalB = isUpdatedBanModalB or promptType == VoiceChatPromptType.VoiceChatSuspendedTemporaryBV2 
	end
	local banEnd = if FFlagVoiceChatBanDurationUseServerTime then nil else ""
	if self.bannedUntil ~= nil then
		if FFlagVoiceChatBanDurationUseServerTime then
			banEnd = self:getBanEnd(Workspace:GetServerTimeNow(), self.bannedUntil.Seconds)
		elseif isUpdatedBanModalB then
			local banDuration = self:calculateBanDuration(DateTime.now().UnixTimestamp, self.bannedUntil.Seconds)
			banEnd = tostring(banDuration)
		else
			banEnd = DateTime.fromUnixTimestamp(self.bannedUntil.Seconds)
				:FormatLocalTime("l LT", LocalizationService.RobloxLocaleId)
		end
	end
	local isNudge = (
		promptType == VoiceChatPromptType.VoiceToxicityModal or promptType == VoiceChatPromptType.VoiceToxicityToast
		or (GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and (promptType == VoiceChatPromptType.VoiceToxicityModalV2 or promptType == VoiceChatPromptType.VoiceToxicityToastV2))
	)
	local isVoiceConsentModal = (
			promptType == VoiceChatPromptType.VoiceConsentModalV1
			or promptType == VoiceChatPromptType.VoiceConsentModalV2
			or promptType == VoiceChatPromptType.VoiceConsentModalV3
		)

	local success = false
	local canSwitchToSettings = nil
	if GetFFlagShowDevicePermissionsModal() and promptType == VoiceChatPromptType.DevicePermissionsModal then
		-- There is a known issue where calling LinkingProtocol:supportsSwitchToSettingsApp for the first time
		-- stalls forever and never resolves, but when it's called any time after that it succeeds. To work around
		-- this before a fix goes out, we run the code in a separate thread and wait briefly for it determine
		-- if the device supports deeplinking. We cancel the task and check if we were able to determine this.
		-- If not, we retry so that we get the success the second time.
		-- Once the actual fix is implemented, we can flip the flag off and clean up the logic
		if self.settingsAppAvailable == nil then
			if FFlagEnableRetryForLinkingProtocolFetch then
				for i = 0, FIntLinkingProtocolFetchRetries do
					local supportsSwitchToSettingsTask = task.spawn(function()
						success, canSwitchToSettings =
							LinkingProtocol:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
					end)
					task.wait(FIntLinkingProtocolFetchTimeoutMS / 1000)
					task.cancel(supportsSwitchToSettingsTask)

					if canSwitchToSettings ~= nil then
						break
					end
				end
			else
				success, canSwitchToSettings = LinkingProtocol:supportsSwitchToSettingsApp(SettingsRoute.Microphone)
					:await()
			end

			-- We cache the result of checking if the device supports deeplinking so that we don't call logic above again
			self.settingsAppAvailable = success and canSwitchToSettings
		end
	end

	self.voiceChatPromptInstance = Roact.mount(
		Roact.createElement(VoiceChatPrompt, {
			Analytics = Analytics.new(),
			promptSignal = self.promptSignal.Event,
			bannedUntil = banEnd,
			policyMapper = self.policyMapper,
			errorText = errorText,
			onReadyForSignal = onReadyForSignal,
			VoiceChatServiceManager = self,
			settingsAppAvailable = if self.settingsAppAvailable == nil then false else self.settingsAppAvailable,
			onContinueFunc = if promptType == VoiceChatPromptType.VoiceChatSuspendedTemporary
					or isUpdatedBanModalB
				then function()
					PostInformedOfBan(bind(self, "PostRequest"), true)
				end
				elseif isNudge then function()
					self.Analytics:reportClosedNudge(self:GetNudgeAnalyticsData())
				end
				elseif isVoiceConsentModal then function()
					self:RecordUserSeenModal(VoiceConstants.MODAL_IDS.IN_EXP_UPSELL)
				end
				else nil,
			onPrimaryActivated = if isNudge
				then function()
					self.Analytics:reportAcknowledgedNudge(self:GetNudgeAnalyticsData())
				end
				elseif
					not FFlagDisablePermissionPromptDeeplink
					and GetFFlagJoinWithoutMicPermissions()
					and promptType == VoiceChatPromptType.Permission
				then function()
					local settingsRoute = SettingsRoute.Microphone
					local settingsAppAvailable =
						LinkingProtocol:supportsSwitchToSettingsApp(settingsRoute):await()
					log:debug("Settings app available: {}", settingsAppAvailable)
					if settingsAppAvailable then
						log:debug("Switching to settings app")
						LinkingProtocol:switchToSettingsApp(settingsRoute)
							:andThen(function()
								log:debug("Successfully switched to settings app")
							end)
							:catch(function()
								log:error("Error switching to settings app")
							end)
					else
						log:debug("Current platform does not support switching to settings app")
					end
				end
				elseif
					GetFFlagJoinWithoutMicPermissions()
					and GetFFlagShowDevicePermissionsModal()
					and promptType == VoiceChatPromptType.DevicePermissionsModal
				then function()
					log:debug("Settings app available: {}", self.settingsAppAvailable)
					self.Analytics:reportDevicePermissionsModalEvent(
						if self.settingsAppAvailable then "OpenedSettings" else "Acknowledged",
						self:GetSessionId(),
						self:GetInExpUpsellAnalyticsData()
					)

					if self.settingsAppAvailable then
						log:debug("Switching to settings app")
						LinkingProtocol:switchToSettingsApp(SettingsRoute.Microphone)
							:andThen(function()
								log:debug("Successfully switched to settings app")
							end)
							:catch(function()
								log:error("Error switching to settings app")
							end)
					else
						log:debug("Current platform does not support switching to settings app")
					end
				end
				elseif isUpdatedBanModalB then function()
					self:reportBanMessage("Understood")
					self.Analytics:reportBanMessageEvent("Understood")
				end
				elseif isVoiceConsentModal then function()
					self.Analytics:reportInExpConsent(
						"accepted",
						self.inExpUpsellEntrypoint,
						self:GetInExpUpsellAnalyticsData()
					)
					if self.pendingConnectionSource == nil then
						self.pendingConnectionSource = VoiceConstants.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
					end
					self:EnableVoice()
				end
				else nil,
			onSecondaryActivated = if promptType == VoiceChatPromptType.VoiceToxicityModal or (GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and promptType == VoiceChatPromptType.VoiceToxicityModalV2)
				then function()
					self:ShowVoiceToxicityFeedbackToast()
					self.Analytics:reportDeniedNudge(self:GetNudgeAnalyticsData())
				end
				elseif isNudge then function()
					self.Analytics:reportDeniedNudge(self:GetNudgeAnalyticsData())
				end
				elseif isUpdatedBanModalB then function()
					self:ShowVoiceToxicityFeedbackToast()
					self:reportBanMessage("Denied")
					self.Analytics:reportBanMessageEvent("Denied")
				end
				elseif isVoiceConsentModal then function()
					self.Analytics:reportInExpConsent(
						"denied",
						self.inExpUpsellEntrypoint,
						self:GetInExpUpsellAnalyticsData()
					)
					if self.inExpUpsellEntrypoint ~= VoiceConstants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
						self:showPrompt(VoiceChatPromptType.VoiceConsentDeclinedToast)
					end
				end
				elseif promptType == VoiceChatPromptType.DevicePermissionsModal then function()
					self.Analytics:reportDevicePermissionsModalEvent(
						"Denied",
						self:GetSessionId(),
						self:GetInExpUpsellAnalyticsData()
					)
				end
				else nil,
		}),
		CoreGui,
		"RobloxVoiceChatPromptGui"
	)
end

function VoiceChatServiceManager:showPrompt(promptType, errorText)
	if GetFFlagEnableVoicePromptReasonText() then
		self.errorText = errorText or nil
	end
	self:createPromptInstance(function()
		log:debug("Show Prompt: {}", promptType)
		self.promptSignal:fire(promptType)
	end, promptType)
end

function VoiceChatServiceManager:showJoinVoicePrompt()
	self:showPrompt(VoiceChatPromptType.UnifiedJoinVoiceToast)
	pcall(function()
		AppStorageService:SetItem(VoiceConstants.VOICE_WITH_TC_TOAST_KEY, "true")
		AppStorageService:Flush()
	end)
end

function VoiceChatServiceManager:CheckAndShowPermissionPrompt()
	local function showPrompt()
		local userEligible = self.userEligible
		if self.voiceEnabled or userEligible then
			return self.PermissionsService
				:hasPermissions({
					PermissionsProtocol.Permissions.MICROPHONE_ACCESS,
				})
				:andThen(function(permissionResponse)
					if permissionResponse and permissionResponse.status == PermissionsProtocol.Status.DENIED then
						self:showPrompt(VoiceChatPromptType.Permission)
					end
				end)
		end
		return Promise.resolve()
	end
	if GetFFlagEnableUniveralVoiceToasts() then
		-- We can't call asyncInit here because in this flow it will be called by asyncInit
		return showPrompt()
	else
		return self:asyncInit():andThen(function() end):catch(function()
			return showPrompt()
		end)
	end
end

function VoiceChatServiceManager:showDataConsentToast()
	local ageVerificationOverlayData = self:FetchAgeVerificationOverlay()
	local seamlessVoiceStatus, hasNotSeenToast
	local correctLocale = false
	if GetFFlagSeamlessVoiceConsentToastPolicy() then
		correctLocale = UniversalAppPolicy.getAppFeaturePolicies().getDisplayCheckboxInVoiceConsent() or false
	end
	--checking for any nil values, default is that the user has seen the toast and is an invalid user status
	if type(ageVerificationOverlayData) == "table" then
		seamlessVoiceStatus = if ageVerificationOverlayData.voiceSettings
			then ageVerificationOverlayData.voiceSettings.seamlessVoiceStatus
			else SeamlessVoiceStatus.Invalid
		hasNotSeenToast = ageVerificationOverlayData.showDataConsentToast
	else
		hasNotSeenToast = false
		seamlessVoiceStatus = SeamlessVoiceStatus.Invalid
	end

	if hasNotSeenToast and correctLocale then
		--This will only be called in the first voice enabled experience where the toast is seen. After the first unmute, when the user sees the
		--toast, the cached value from FetchAgeVerificationOverlay becomes out of date and still returns true until the user leaves and rejoins
		--an experience. Therefore we call _GetShowAgeVerificationOverlay to get the uncached data that is updated immediately to false after the
		--toast is recorded as being seen by the user.
		hasNotSeenToast = if type(self:_GetShowAgeVerificationOverlay()) == "table"
			then self:_GetShowAgeVerificationOverlay().showDataConsentToast
			else false
	end
	if seamlessVoiceStatus == SeamlessVoiceStatus.EnabledExistingUser and hasNotSeenToast and correctLocale then
		--the user is an enabled existing user and hasn't seen the toast yet
		self:RecordUserSeenModal(VoiceConstants.MODAL_IDS.DATA_CONSENT_TOAST)
		return self:showPrompt(VoiceChatPromptType.VoiceDataConsentOptOutToast)
	end
end

function VoiceChatServiceManager:CheckAndShowNotAudiblePrompt()
	if game:GetEngineFeature("VoiceChatSupported") then
		return self:asyncInit()
			:andThen(function()
				-- Check volume settings. Show prompt if volume is 0
				if UserSettings().GameSettings.MasterVolume == 0 then
					self:showPrompt(VoiceChatPromptType.NotAudible)
				end
			end)
			:catch(function() end)
	end
	return Promise.resolve()
end


function VoiceChatServiceManager:ShowNotAudiblePromptVoiceChatVolume()
	if not (
		FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
		and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider
	) then
		return Promise.resolve()
	end

	if game:GetEngineFeature("VoiceChatSupported") then
		return self:asyncInit()
			:andThen(function()
				if UserSettings().GameSettings.MasterVolume > 0
					and VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
					and UserSettings().GameSettings.VoiceChatVolume == 0
				then
					self:showPrompt(VoiceChatPromptType.NotAudibleVoiceChatVolume)
				end
			end)
			:catch(function() end)
	end
	return Promise.resolve()
end

function VoiceChatServiceManager:InitialJoinFailedPrompt()
	log:debug("JoinByGroupIdToken returns false")
	if not GetFFlagVoiceChatClientRewriteMasterLua then
		self:showPrompt(VoiceChatPromptType.Retry)
	end
end

function VoiceChatServiceManager:ShowVoiceToxicityFeedbackToast()
	log:debug("Sending feedback toast")
	self:showPrompt(VoiceChatPromptType.VoiceToxicityFeedbackToast)
end

function VoiceChatServiceManager:GetNudgeAnalyticsData()
	return PlayersService.LocalPlayer.UserId, self:GetSessionId()
end

function VoiceChatServiceManager:GetInExpUpsellAnalyticsData()
	local sessionId = ""
	if EngineFeatureRbxAnalyticsServiceExposePlaySessionId then
		sessionId = AnalyticsService:GetPlaySessionId()
	end
	return game.GameId, game.PlaceId, sessionId
end

function VoiceChatServiceManager:reportBanMessage(eventType: string)
	self.Analytics:reportBanMessageEventV2(
		eventType,
		self.banReason,
		PlayersService.LocalPlayer.UserId,
		if self.service then self.previousSessionId else ""
	)
end

function VoiceChatServiceManager:reportJoinVoiceUpsellEvent(eventType: "Shown" | "Click", buttonContext: string?, buttonConsequence: string?)
	local sessionId = AnalyticsService:GetPlaySessionId()
	if FFlagVoiceRewarmTelemetry then
		self.Analytics:reportJoinVoiceUpsellEvent(
			eventType,
			sessionId,
			self:UserVoiceEnabled(),
			buttonContext,
			buttonConsequence
		)
	else
		self.Analytics:reportJoinVoiceUpsellEvent(
			eventType,
			sessionId,
			self:UserVoiceEnabled()
		)
	end
end

-- Called where the join voice icon becomes available
function VoiceChatServiceManager:reportVoiceRewarmShown()
	if self.joinVoiceButtonContext ~= JOIN_VOICE_BUTTON_CONTEXT.REWARM or self.hasReportedRewarmShown then
		return
	end
	self.hasReportedRewarmShown = true
	self.Analytics:reportVoiceRewarmShown(self:GetVoiceRewarmCookie() ~= "")
end

function VoiceChatServiceManager:SetAndSyncActive(device: AudioDeviceInput, newActive: boolean)
	self.coreVoiceManager:SetAndSyncActive(device, newActive)
end

function VoiceChatServiceManager:CreateAudioDeviceData(device: AudioDeviceInput): AudioDeviceData
	return self.coreVoiceManager:CreateAudioDeviceData(device)
end

function VoiceChatServiceManager:onInstanceAdded(inst: Instance)
	return self.coreVoiceManager:onInstanceAdded(inst)
end

function VoiceChatServiceManager:UpdateAudioDeviceInputDebugger()
	if DebugShowAudioDeviceInputDebugger then
		if not self.voiceDebuggerInstance then
			log:debug("Mounting AudioDeviceInput Debugger")
			self.voiceDebuggerInstance = Roact.mount(
				Roact.createElement(AudioDeviceInputDebugger, {
					instances = self.audioDevices,
					mutedPlayers = self.mutedPlayers,
				}),
				CoreGui,
				"RobloxVoiceChatPromptGui"
			)
		else
			Roact.update(
				self.voiceDebuggerInstance,
				Roact.createElement(AudioDeviceInputDebugger, {
					instances = self.audioDevices,
					mutedPlayers = self.mutedPlayers,
				})
			)
		end
	end
end

function VoiceChatServiceManager:AddReverseNudgeToxicUser(
	toxicUserId: string,
	addReverseNudgeToxicUserEvent: any,
	removeReverseNudgeToxicUserEvent: any
)
	addReverseNudgeToxicUserEvent(toxicUserId, "iconColorChange")

	-- Cancel existing callback for the user, if one exists
	local existingRemovalCallback = self.reverseNudgeToxicUserRemovalCallbacks[toxicUserId]
	if existingRemovalCallback ~= nil then
		task.cancel(existingRemovalCallback)
	end

	-- Schedule a callback to remove the user from state after a set delay
	local newCallback = task.delay(GetFIntVoiceReverseNudgeUXDisplayTimeSeconds(), function()
		removeReverseNudgeToxicUserEvent(toxicUserId)
		self.reverseNudgeToxicUserRemovalCallbacks[toxicUserId] = nil
	end)
	self.reverseNudgeToxicUserRemovalCallbacks[toxicUserId] = newCallback
end

function VoiceChatServiceManager:onInstanceRemove(inst: Instance)
	return self.coreVoiceManager:onInstanceRemove(inst)
end

function VoiceChatServiceManager:hookupAudioDeviceInputListener()
	return self.coreVoiceManager:hookupAudioDeviceInputListener()
end

function VoiceChatServiceManager:ToggleMutePlayer(userId: number, context: string)
	return self.coreVoiceManager:ToggleMutePlayer(userId, context)
end

function VoiceChatServiceManager:MuteAll(muteState: boolean, context: string)
	return self.coreVoiceManager:MuteAll(muteState, context)
end

function VoiceChatServiceManager:ToggleMuteSome(
	userIds: { number },
	muteState: boolean,
	groupType: string,
	context: string
)
	return self.coreVoiceManager:ToggleMuteSome(userIds, muteState, groupType, context)
end

function VoiceChatServiceManager:FireMuteNonFriendsEvent()
	self.mutedNonFriends:Fire()
end

function VoiceChatServiceManager:EnsureCorrectMuteState(userIds: { number }, muteState: boolean)
	local userIdSet: { [number]: boolean } = {}
	for _, userId in userIds do
		-- If the user does not have the correct isMutedLocally state, we need to override it so
		-- the UI updates correctly
		local participant = self.participants[tostring(userId)]
		if participant and participant.isMutedLocally ~= muteState then
			if VoiceChatService.UseNewAudioApi then
				userIdSet[userId] = true
				self.mutedPlayers[userId] = muteState
			else
				self.service:SubscribePause(userId, muteState)
			end

			participant.isMutedLocally = muteState
			self.participantsUpdate:Fire(self.participants)
		end
	end

	if VoiceChatService.UseNewAudioApi then
		for device in self.audioDevices do
			if device.Player and userIdSet[device.Player.UserId] then
				if FFlagUseLocalMutePropertyForMutingOthers and device.Player ~= PlayersService.LocalPlayer then
					device.MutedByLocalUser = muteState
				else
					device.Active = not muteState
				end
			end
		end
	end
end

function VoiceChatServiceManager:FireUserAgencySelectedEvent(muteState: boolean)
	self.userAgencySelected:Fire(muteState)
end

function VoiceChatServiceManager:ParticipantStateToIcon(participantState, level)
	local voiceState = VOICE_STATE.INACTIVE
	if not participantState.subscriptionCompleted then
		voiceState = VOICE_STATE.CONNECTING
	elseif participantState.isMutedLocally then
		voiceState = VOICE_STATE.LOCAL_MUTED
	elseif participantState.isMuted then
		voiceState = VOICE_STATE.MUTED
	elseif participantState.isSignalActive then
		voiceState = VOICE_STATE.TALKING
	end

	return getIcon(voiceState, level)
end

function VoiceChatServiceManager:VoiceStateToIcon(voiceState, level, folder)
	return getIcon(voiceState, level, folder)
end

function VoiceChatServiceManager:GetIcon(name, folder)
	return getIconSrc(name, folder)
end

function VoiceChatServiceManager:JoinVoice(hubRef: any?)
	local buttonContext = nil
	local buttonConsequence = nil
	if FFlagVoiceRewarmTelemetry then
		buttonContext = self.joinVoiceButtonContext
		self.joinVoiceButtonContext = nil
	end
	-- Read before this click, or the join it triggers, consumes the cookie
	local rewarmClickWasRearmed = nil
	if FFlagVoiceRewarmGrafanaMetrics and buttonContext == JOIN_VOICE_BUTTON_CONTEXT.REWARM then
		rewarmClickWasRearmed = self:GetVoiceRewarmCookie() ~= ""
	end
	if FFlagShowJoinVoiceWhenDisconnected and not FFlagEnableVoiceRewarmReArm then
		log:debug("Consuming voice re-warm cookie on JoinVoice")
		self:SetVoiceRewarmCookie("true")
	end
	local ageVerificationResponse = self:FetchAgeVerificationOverlay()
	local voiceInExpUpsellVariant
	if FFlagGuardVoiceInExpUpsellVariant then
		voiceInExpUpsellVariant = if type(ageVerificationResponse) == "table"
			then ageVerificationResponse.showVoiceInExperienceUpsellVariant
			else nil
	else
		voiceInExpUpsellVariant = ageVerificationResponse.showVoiceInExperienceUpsellVariant
	end

	voiceInExpUpsellVariant = voiceInExpUpsellVariant or VoiceConstants.IN_EXP_UPSELL_VARIANT.VARIANT3
	if not FFlagVoiceRewarmTelemetry then
		self.Analytics:reportJoinVoiceButtonEvent("clicked", self:GetInExpUpsellAnalyticsData())
	end

	if self.previousGroupId then
		if FFlagVoiceRewarmTelemetry then
			buttonConsequence = JOIN_VOICE_BUTTON_CONSEQUENCE.REJOIN_PREVIOUS_CHANNEL
		end
		-- previously joined voice and left in the same session
		self:RejoinPreviousChannel()
			self:showJoinVoicePrompt()
		self:ShowVoiceUI()
		self:SetVoiceConnectCookieValue(true)
	elseif GetFFlagNonVoiceFTUX() and self.isShowingFTUX then
		if FFlagVoiceRewarmTelemetry then
			buttonConsequence = JOIN_VOICE_BUTTON_CONSEQUENCE.EXIT_FTUX
		end
		-- New M3 user that is exiting FTUX
		self:HideFTUX(AppStorageService)
	elseif self.deniedMicPermissions then
		if FFlagVoiceRewarmTelemetry then
			buttonConsequence = JOIN_VOICE_BUTTON_CONSEQUENCE.MIC_PERMISSION_PROMPT
		end
		self:CheckAndShowPermissionPrompt()
	elseif self:UserVoiceEnabled() then
		if FFlagVoiceRewarmTelemetry then
			buttonConsequence = JOIN_VOICE_BUTTON_CONSEQUENCE.FIRST_JOIN_SESSION
		end
		self.isInitialJoin = true
		self.attemptVoiceRejoin:Fire()
		if self:IsNewSeamlessVoiceUserDisconnect() then
			self:SetVoiceConnectCookieValue(true)
			self:SetNewUserFTUXCookieValue(true)
		end
	elseif
		(FFlagEnableVerifiedCheckViaOverlay and self:UserOnlyEligibleForVoiceViaOverlay())
		or self:UserOnlyEligibleForVoice()
	then
		if FFlagVoiceRewarmTelemetry then
			buttonConsequence = JOIN_VOICE_BUTTON_CONSEQUENCE.CONSENT_MODAL
		end
		-- Opted out or control users
		if GetFFlagDisableConsentModalForExistingUsers() and self:IsSeamlessVoice() then
			self:EnableVoice()
		else
			self:SetInExpUpsellEntrypoint(VoiceConstants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE)

			local promptToShow = self:GetInExpUpsellPromptFromEnum(voiceInExpUpsellVariant)
			self:showPrompt(promptToShow)
		end
	elseif self:EligibleForAgeCheckToast() then
		if FFlagVoiceRewarmTelemetry then
			buttonConsequence = JOIN_VOICE_BUTTON_CONSEQUENCE.AGE_CHECK_TOAST
		end
		self:showPrompt(VoiceChatPromptType.AgeCheckForVoiceToast)
	elseif
		GetFFlagIntegratePhoneUpsellJoinVoice()
		and GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints()
		and not self:UserVoiceEnabled()
		and self:FetchPhoneVerificationUpsell(VoiceConstants.IN_EXP_PHONE_UPSELL_IXP_LAYER)
			== VoiceConstants.PHONE_UPSELL_VALUE_PROP.VoiceChat
	then
		if FFlagVoiceRewarmTelemetry then
			buttonConsequence = JOIN_VOICE_BUTTON_CONSEQUENCE.PHONE_UPSELL
		end
		-- Close menu with no animation before we open the phone upsell modal
		if hubRef then
			hubRef:SetVisibility(false, true)
		end
		self:ShowInExperiencePhoneVoiceUpsell(
			VoiceConstants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE,
			VoiceConstants.IN_EXP_PHONE_UPSELL_IXP_LAYER
		)
	elseif self:EligibleForFaeUpsell() then
		if FFlagVoiceRewarmTelemetry then
			buttonConsequence = JOIN_VOICE_BUTTON_CONSEQUENCE.FAE_UPSELL
		end
		if self.pendingConnectionSource == nil then
			self.pendingConnectionSource = VoiceConstants.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
		end
		self.coreVoiceManager:OptUserToJoinVoice() -- User has opted in to voice chat, so when FAE finishes, join the voice call
		local overlayStore = getOverlayStore(false)
		if not FFlagVoiceRewarmTelemetry then
			self:reportJoinVoiceUpsellEvent("Click")
		end
		overlayStore.setCurrentOverlay(OverlayTypes.SocialUpsell, {
			upsellType = SocialUpsellType.FacialAgeEstimation,
			data = {
				isInExperience = true,
				countDownBadgeText = nil,
				isPhase2 = true,
				-- Analytics props
				upsellEntrySurface = SocialUpsellEnums.UpsellEntrySurfaceType.InExperienceVoiceChatIcon,
				upsellEntryComponent = SocialUpsellEnums.UpsellComponent.Modal,
				upsellPurpose = SocialUpsellEnums.UpsellStage.Fae,
			},
		})
	end

	if FFlagVoiceRewarmTelemetry then
		local universeId, placeId, playSessionId = self:GetInExpUpsellAnalyticsData()
		self.Analytics:reportJoinVoiceButtonEvent("clicked", universeId, placeId, playSessionId, buttonContext, buttonConsequence)
		self:reportJoinVoiceUpsellEvent("Click", buttonContext, buttonConsequence)
	end

	if FFlagVoiceRewarmGrafanaMetrics and rewarmClickWasRearmed ~= nil then
		self.Analytics:reportVoiceRewarmClicked(rewarmClickWasRearmed, buttonConsequence)
	end

	if self:IsSeamlessVoice() then
		task.spawn(function()
			self.coreVoiceManager:PostUserVoiceConnectionStatus(true)
		end)
	end
end

-- The age check can leave the user unable to use voice (e.g. U13) while they can still use the mic for STT or other
-- developer audio input. A retry is still possible while ShouldShowJoinVoice is true, e.g. after a cancelled check.
function VoiceChatServiceManager:_applyJoinIntentWithoutVoice()
	if self:ShouldShowJoinVoice() then
		return
	end
	-- The Join click is used up here, so a later access change doesn't turn the mic back on.
	self.coreVoiceManager.hasOptedToJoinVoiceOnAgeVerification = false
	self.ageCheckEndedWithoutVoice:Fire()
	local micManager = self:GetMicManager()
	if micManager and micManager:GetConsumerCount() > 0 then
		micManager:SetMicActiveForAllConsumers(true, "AgeCheckJoinIntent")
	end
end

function VoiceChatServiceManager:EligibleForFaeUpsell()
	return self.coreVoiceManager:EligibleForFaeUpsell()
		and self.AvatarChatService:deviceMeetsRequirementsForFeature(Enum.DeviceFeatureType.InExperienceFAE)
		and (if FFlagTestDeviceForFAEUpsell then deviceMeetsRequirementsForFAE() else true)
end

function VoiceChatServiceManager:EligibleForAgeCheckToast()
	return self.coreVoiceManager:EligibleForAgeCheckToast()
end

-- Show join voice button in voice enabled experiences, for voice eligible users who haven't enabled voice and voice enabled users with denied mic permissions
function VoiceChatServiceManager:ShouldShowJoinVoice()
	if FFlagVoiceRewarmTelemetry then
		if self:EligibleForFaeUpsell() then
			self.joinVoiceButtonContext = JOIN_VOICE_BUTTON_CONTEXT.FAE_UPSELL
			return true
		end
		if
			self:HasSeamlessVoiceFeature(VoiceChatCore.Constants.SeamlessVoiceFeatures.InitialJoinVoice)
			and (self:GetVoiceConnectCookie() == "")
		then
			self.joinVoiceButtonContext = JOIN_VOICE_BUTTON_CONTEXT.VOICE_FTUX
			return true
		end
		-- Only called when voice join progress is Suspended (see HideOrShowJoinVoiceButton),
		-- so we only need the connect cookie to confirm a prior voice session.
		if
			FFlagShowJoinVoiceWhenDisconnected
			and (if FFlagEnableVoiceRewarmReArm then self:ShouldRewarmUser() else self:GetVoiceRewarmCookie() == "")
			and self:GetVoiceConnectCookie() == "false"
			and self:UserVoiceEnabled()
		then
			self.joinVoiceButtonContext = JOIN_VOICE_BUTTON_CONTEXT.REWARM
			return true
		end
	else
		if
			self:EligibleForFaeUpsell()
			or (self:HasSeamlessVoiceFeature(VoiceChatCore.Constants.SeamlessVoiceFeatures.InitialJoinVoice) and (self:GetVoiceConnectCookie() == ""))
			or (
				FFlagShowJoinVoiceWhenDisconnected
				and (if FFlagEnableVoiceRewarmReArm then self:ShouldRewarmUser() else self:GetVoiceRewarmCookie() == "")
				and self:VoiceChatEnded()
			)
		then
			return true
		end
	end

	-- Show join voice button to users who are eligible to see the toast notifying them to age check to unlock voice
	-- This logic will no longer apply when Phase 2 of Aegis is rolled out
	if self:EligibleForAgeCheckToast() then
		if FFlagAlwaysSetJoinVoiceButtonContext then
			self.joinVoiceButtonContext = JOIN_VOICE_BUTTON_CONTEXT.AGE_CHECK_TOAST
		end
		return true
	end

	-- M1/Control
	local userInInExperienceUpsellTreatment = self:UserInInExperienceUpsellTreatment()
	local userVoiceUpsellEligible = self:UserOnlyEligibleForVoice() or self:UserVoiceEnabled()

	-- Order matters here, we want to short circuit to avoid the fetch when the user is already voice enabled
	if
		GetFFlagIntegratePhoneUpsellJoinVoice()
		and GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints()
		and not userVoiceUpsellEligible
		and not self:UserVoiceEnabled()
		and self:FetchPhoneVerificationUpsell(VoiceConstants.IN_EXP_PHONE_UPSELL_IXP_LAYER)
			== VoiceConstants.PHONE_UPSELL_VALUE_PROP.VoiceChat
	then
		if FFlagAlwaysSetJoinVoiceButtonContext then
			self.joinVoiceButtonContext = JOIN_VOICE_BUTTON_CONTEXT.PHONE_UPSELL
		end
		return true
	end

	if FFlagAlwaysSetJoinVoiceButtonContext and userInInExperienceUpsellTreatment and userVoiceUpsellEligible then
		self.joinVoiceButtonContext = JOIN_VOICE_BUTTON_CONTEXT.IN_EXP_UPSELL
	end

	return userInInExperienceUpsellTreatment and userVoiceUpsellEligible
end

function VoiceChatServiceManager:ShouldShowJoinVoiceOnDisconnect()
	return self.coreVoiceManager:ShouldShowJoinVoiceOnDisconnect()
end

function VoiceChatServiceManager:IsSeamlessVoice()
	if GetFFlagCheckUniversePlaceBeforeSuspending() then
		return self.coreVoiceManager:IsSeamlessVoice()
	else
		local ageVerificationOverlayData = self:FetchAgeVerificationOverlay()
		if not ageVerificationOverlayData or not ageVerificationOverlayData.voiceSettings then
			log:error("VoiceChatServiceManager:IsSeamlessVoice() - ageVerificationOverlayData or voiceSettings is nil")
			return false
		end

		local seamlessVoiceStatus = ageVerificationOverlayData.voiceSettings.seamlessVoiceStatus
		return seamlessVoiceStatus == SeamlessVoiceStatus.EnabledExistingUser
			or seamlessVoiceStatus == SeamlessVoiceStatus.EnabledNewUser
	end
end

function VoiceChatServiceManager:HasSeamlessVoiceFeature(featureName)
	return self.coreVoiceManager:HasSeamlessVoiceFeature(featureName)
end

function VoiceChatServiceManager:IsNewSeamlessVoiceUserDisconnect()
	return self.coreVoiceManager:IsNewSeamlessVoiceUserDisconnect()
end

function VoiceChatServiceManager:GetConnectDisconnectButtonAnalyticsData(addVoiceSessionId: boolean)
	local sessionId = ""
	if EngineFeatureRbxAnalyticsServiceExposePlaySessionId then
		sessionId = AnalyticsService:GetPlaySessionId()
	end
	local analytics = { game.GameId, game.PlaceId, sessionId }
	if addVoiceSessionId and self:getService() then
		table.insert(analytics, self:GetSessionId())
	end
	return unpack(analytics)
end

function VoiceChatServiceManager:GetConnectDisconnectAnalyticsData()
	local analytics = {}
	local sessionId = ""
	if EngineFeatureRbxAnalyticsServiceExposePlaySessionId then
		sessionId = AnalyticsService:GetPlaySessionId()
	end

	analytics.universeId = game.GameId
	analytics.placeId = game.PlaceId
	analytics.playSessionId = sessionId
	if GetFFlagNonVoiceFTUX() then
		analytics.voiceSessionId = if self.service then self:GetSessionId() else ""
	else
		analytics.voiceSessionId = self:GetSessionId()
	end
	analytics.durationTimestamp = LoggingProtocol:getTimestamp()

	return analytics
end

function VoiceChatServiceManager:Leave()
	self:ensureInitialized("leave")
	self:SetVoiceConnectCookieValue(false)
	self.Analytics:reportConnectDisconnectEvents("voiceDisconnectEvent", self:GetConnectDisconnectAnalyticsData())
	local previousGroupId = self.service:GetGroupId()
	local previousMutedState = self.service:IsPublishPaused()
	if GetFFlagVoiceChatClientRewriteMasterLua() then
		local voiceChatService = game:GetService("VoiceChatService")
		if voiceChatService then
			voiceChatService:leaveVoice()
		end
	else
		self.service:Leave()
	end
	self:HideVoiceUI()
	self.previousGroupId = previousGroupId
	self.previousMutedState = previousMutedState
	if self:IsSeamlessVoice() then
		task.spawn(function()
			self.coreVoiceManager:PostUserVoiceConnectionStatus(false)
		end)
	end
end

-- What the settings voice toggle should show for the voice state. Nil for the transitional states,
-- where the toggle keeps showing what it already shows. StateChanged handlers must pass the new
-- state: the engine fires StateChanged before updating VoiceChatState, so the live property still
-- holds the previous state there.
function VoiceChatServiceManager:GetVoiceToggleDisplayState(
	voiceStateOverride: Enum.VoiceChatState?
): ("Connected" | "Disconnected")?
	local VoiceChatState = Enum.VoiceChatState
	local voiceState = if voiceStateOverride ~= nil
		then voiceStateOverride
		elseif self.service then self.service.VoiceChatState
		else nil
	if voiceState == VoiceChatState.Joined then
		return "Connected"
	elseif
		voiceState == nil
		or voiceState == VoiceChatState.Ended
		or voiceState == VoiceChatState.Failed
		or voiceState == VoiceChatState.Idle
	then
		return "Disconnected"
	end
	return nil
end

-- Acts on the settings toggle's request by comparing it with the live voice state, not the toggle's
-- previous index, so a request for the state voice is already in (or joining) does nothing.
function VoiceChatServiceManager:UserToggleVoice(wantConnected: boolean)
	local VoiceChatState = (Enum :: any).VoiceChatState
	local voiceState = if self.service then self.service.VoiceChatState else nil
	if wantConnected then
		if
			voiceState == VoiceChatState.Joined
			or voiceState == VoiceChatState.Joining
			or voiceState == VoiceChatState.JoiningRetry
		then
			return
		end
	elseif voiceState == nil or self:VoiceChatEnded() or voiceState == VoiceChatState.Failed then
		return
	end

	if FFlagVoiceRewarmTelemetry then
		local universeId, placeId, playSessionId, voiceSessionId =
			self:GetConnectDisconnectButtonAnalyticsData(wantConnected)
		self.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId(
			"clicked",
			universeId,
			placeId,
			playSessionId,
			voiceSessionId,
			self.joinVoiceButtonContext
		)
	else
		self.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId(
			"clicked",
			self:GetConnectDisconnectButtonAnalyticsData(wantConnected)
		)
	end

	if wantConnected then
		self.pendingConnectionSource = VoiceConstants.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
		self:JoinVoice()
	else
		self.pendingDisconnectReason = VoiceConstants.VOICE_DISCONNECT_REASON.USER_DISCONNECT
		self:Leave()
	end
end

function VoiceChatServiceManager:GetVoiceStateFromEnum(voiceStateEnum)
	-- If LOCAL_STATE_MAP is set globally outside of this function, unit tests throw this error:
	-- "VoiceChatState is not a valid member of 'Enum'"". This happens despite the type casting.
	-- Initializing it within the function and when it is being accessed stops the error from surfacing.
	-- This is also needed because VoiceChatState Enum is not available on devices where Voice Chat isn't supported.
	if not LOCAL_STATE_MAP[voiceStateEnum] then
		LOCAL_STATE_MAP = {
			[(Enum :: any).VoiceChatState.Idle] = VOICE_STATE.HIDDEN,
			[(Enum :: any).VoiceChatState.Joining] = VOICE_STATE.CONNECTING,
			[(Enum :: any).VoiceChatState.JoiningRetry] = VOICE_STATE.CONNECTING,
			[(Enum :: any).VoiceChatState.Joined] = VOICE_STATE.MUTED,
			[(Enum :: any).VoiceChatState.Leaving] = VOICE_STATE.MUTED,
			[(Enum :: any).VoiceChatState.Ended] = VOICE_STATE.HIDDEN,
			[(Enum :: any).VoiceChatState.Failed] = VOICE_STATE.ERROR,
		}
	end
	return LOCAL_STATE_MAP[voiceStateEnum]
end

-- Map the in-experience upsell variant to the prompt type we should show
function VoiceChatServiceManager:GetInExpUpsellPromptFromEnum(upsellVariant: string)
	return IN_EXP_VARIANT_TO_PROMPT[upsellVariant]
end

export type RecentInteractionData = { [string]: { lastHeardTime: number } }
function VoiceChatServiceManager:getRecentUsersInteractionData(): RecentInteractionData
	return self.coreVoiceManager:getRecentUsersInteractionData()
end

function VoiceChatServiceManager:_setRecentUserState(userId, newState)
	return self.coreVoiceManager:_setRecentUserState(userId, newState)
end

function VoiceChatServiceManager:_updateRecentUsersInteractionData()
	return self.coreVoiceManager:_updateRecentUsersInteractionData()
end

function VoiceChatServiceManager:SetupParticipantListeners()
	return self.coreVoiceManager:SetupParticipantListeners()
end

function VoiceChatServiceManager:Disconnect()
	if FFlagProactiveVoiceRestrictionsUFR then
		self.voiceRestrictionController.dispose()
	end
	if FFlagProactiveVoiceRestrictionsUFR and FFlagReactiveVoiceRestrictionsUFR then
		self.voiceInterventionConnection:disconnect()
	end
	self.coreVoiceManager:Disconnect()
	self.coreVoiceManager:unsubscribeAll()
end

function VoiceChatServiceManager:GetSendMuteEvent(): RemoteEvent | nil
	return self.coreVoiceManager:GetSendMuteEvent()
end

-- Do not pass context if the call is not the result of user action
function VoiceChatServiceManager:ToggleMic(context: string?)
	return self.coreVoiceManager:ToggleMic(context)
end

function VoiceChatServiceManager:SubscribeRetry(userId: number)
	self:ensureInitialized("subscribe retry")
	log:debug("Attempting to retry connection to user: {}", shorten(userId))
	self.service:SubscribeRetry(userId)
end

function VoiceChatServiceManager:JoinByGroupIdToken(group, muteState)
	return self.coreVoiceManager:JoinByGroupIdToken(group, muteState)
end

function VoiceChatServiceManager:RejoinPreviousChannel()
	local groupId = self.previousGroupId
	local muted = self.previousMutedState
	log:debug("Rejoining previous channel {} with mute status {}", groupId, muted)

	pcall(function()
		if GetFFlagVoiceChatClientRewriteMasterLua() then
			self.coreVoiceManager:RejoinVoice()
			local connectData = self:GetConnectDisconnectAnalyticsData()
			connectData.connectionSource = self.pendingConnectionSource
			self.pendingConnectionSource = nil
			self.Analytics:reportConnectDisconnectEvents("voiceConnectEvent", connectData)
			if FFlagVoiceConnectDisconnectGrafanaMetrics then
				self.Analytics:reportVoiceConnected(
					getEnumName(VoiceConstants.VOICE_CONNECTION_SOURCE, connectData.connectionSource)
				)
			end
			self.voiceConnectEventReportedForActiveSession = true
		else
			if groupId and groupId ~= "" then
				self.service:Leave()
				local joinInProgress = self.service:JoinByGroupIdToken(groupId, muted, true)
				if not joinInProgress then
					self:InitialJoinFailedPrompt()
				else
					local connectData = self:GetConnectDisconnectAnalyticsData()
					connectData.connectionSource = self.pendingConnectionSource
					self.pendingConnectionSource = nil
					self.Analytics:reportConnectDisconnectEvents("voiceConnectEvent", connectData)
					if FFlagVoiceConnectDisconnectGrafanaMetrics then
						self.Analytics:reportVoiceConnected(
							getEnumName(VoiceConstants.VOICE_CONNECTION_SOURCE, connectData.connectionSource)
						)
					end
					self.voiceConnectEventReportedForActiveSession = true
				end
			end
		end
	end)
end

function VoiceChatServiceManager:SwitchDevice(deviceType, deviceName, deviceGuid)
	if deviceType == VOICE_CHAT_DEVICE_TYPE.Input then
		SoundService:SetInputDevice(deviceName, deviceGuid)
		log:info("[InputDeviceSelection] Setting SS Mic Device To {} {}", deviceName, deviceGuid)
	else
		SoundService:SetOutputDevice(deviceName, deviceGuid)
		log:info("[OutputDeviceSelection] Setting SS Speaker Device To {} {}", deviceName, deviceGuid)
	end
end

function VoiceChatServiceManager:GetDevices(deviceType)
	local soundServiceSuccess, deviceNames, deviceGuids, selectedIndex = pcall(function()
		if deviceType == VOICE_CHAT_DEVICE_TYPE.Input then
			return SoundService:GetInputDevices()
		else
			return SoundService:GetOutputDevices()
		end
	end)

	return soundServiceSuccess, deviceNames, deviceGuids, selectedIndex
end

function VoiceChatServiceManager:VoiceChatAvailable()
	local service = self.service
	if self.available == nil then
		if service then
			self.version = service:GetVoiceChatApiVersion()
			if self.version >= MIN_VOICE_CHAT_API_VERSION then
				self.available = service:GetVoiceChatAvailable()
				while self.available == VOICE_CHAT_AVAILABILITY.Checking do
					wait(1)
					self.available = service:GetVoiceChatAvailable()
				end
			end
		end
	end
	-- Ternary is for type coersion, that way we never return nil
	return (service and true or false)
		and self.version >= MIN_VOICE_CHAT_API_VERSION
		and self.available == VOICE_CHAT_AVAILABILITY.Available
end

function VoiceChatServiceManager:VoiceChatEnded()
	if self.service then
		local state = self.service.VoiceChatState
		if FFlagVoiceEndedCheckDisregardIdleState then
			return state == (Enum :: any).VoiceChatState.Ended
		end
		return state == (Enum :: any).VoiceChatState.Ended or state == (Enum :: any).VoiceChatState.Idle
	end
	-- If VoiceChatService isn't initiated, we still count the call as ended even though it technically never began.
	return true
end

function VoiceChatServiceManager:UnmountPrompt()
	if self.voiceChatPromptInstance ~= nil then
		Roact.unmount(self.voiceChatPromptInstance)
		self.voiceChatPromptInstance = nil
	end
end

VoiceChatServiceManager.default = VoiceChatServiceManager.new(
	CoreVoiceManager.default,
	nil,
	HttpRbxApiService,
	PermissionsProtocol.default,
	BlockingUtility:GetAfterBlockedStatusChangedEvent()
)

export type VoiceChatServiceManager = typeof(VoiceChatServiceManager.default)

return VoiceChatServiceManager
