--!nonstrict
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local AnalyticsService = game:GetService("RbxAnalyticsService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local FFlagVoiceChatBanDurationUseServerTime =
	require(script.Parent.Parent.Parent.VoiceChat.Flags.FFlagVoiceChatBanDurationUseServerTime)
local Cryo = require(CorePackages.Packages.Cryo)
local renderWithCoreScriptsStyleProvider =
	require(script.Parent.Parent.Parent.Common.renderWithCoreScriptsStyleProvider)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection

local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local useLastInput = Responsive.useLastInput

local UIBlox = require(CorePackages.Packages.UIBlox)
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local SlideFromTopToast = UIBlox.App.Dialog.Toast
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local validateStyle = UIBlox.Style.Validator.validateStyle

local PromptType = require(script.Parent.Parent.PromptType)
local InGameMenuPolicy = require(script.Parent.Parent.Parent.InGameMenu.InGameMenuPolicy)
local VoiceChatConsentModal = require(script.Parent.VoiceChatConsentModal)
local VoiceChatTooltip = require(script.Parent.VoiceChatTooltip)
local DevicePermissionsModal = require(script.Parent.DevicePermissionsModal)

local Assets = require(script.Parent.Parent.Parent.InGameMenu.Resources.Assets)

local VoiceChatCore = require(CorePackages.Workspace.Packages.VoiceChatCore)
local GetFFlagMicConsumerRegistry = VoiceChatCore.Flags and VoiceChatCore.Flags.GetFFlagMicConsumerRegistry
local VoiceChat = require(CorePackages.Workspace.Packages.VoiceChat)

local VoiceChatFlags = VoiceChat.Flags

local CoreGui = game:GetService("CoreGui")
local runService = game:GetService("RunService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GetFFlagEnableVoicePromptReasonText = require(RobloxGui.Modules.Flags.GetFFlagEnableVoicePromptReasonText)
local GetFFlagSupportGamepadNavInVoiceModals = VoiceChatFlags.GetFFlagSupportGamepadNavInVoiceModals
local GetFIntVoiceToxicityToastDurationSeconds =
	require(RobloxGui.Modules.Flags.GetFIntVoiceToxicityToastDurationSeconds)
local FFlagVoiceChatOnlyReportVoiceBans = game:DefineFastFlag("VoiceChatOnlyReportVoiceBans", false)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagAgeCheckJoinIntentUnmutes = SharedFlags.FFlagAgeCheckJoinIntentUnmutes
local GetFFlagShowDevicePermissionsModal = SharedFlags.GetFFlagShowDevicePermissionsModal
local EngineFeatureRbxAnalyticsServiceExposePlaySessionId =
	game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFIntVoiceJoinM3ToastDurationSeconds = require(RobloxGui.Modules.Flags.GetFIntVoiceJoinM3ToastDurationSeconds)
local GetFFlagEnableSeamlessVoiceDataConsentToast =
	require(RobloxGui.Modules.Flags.GetFFlagEnableSeamlessVoiceDataConsentToast)
local GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 =
	require(script.Parent.Parent.Parent.VoiceChat.Flags.GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2)
local VoiceNudgeUseNewDACopy = require(script.Parent.Parent.Parent.VoiceChat.Helpers.VoiceNudgeUseNewDACopy)
local FFlagVoiceNudgeUseNewConfirmButton = game:DefineFastFlag("VoiceNudgeUseNewConfirmButton", false)
local FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast =
	require(script.Parent.Parent.Parent.VoiceChat.Flags.FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast)
local FFlagMicPrivacyToastInformative = require(RobloxGui.Modules.VoiceChat.Flags.FFlagMicPrivacyToastInformative)

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local locales = nil
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
locales = Localization.new(LocalizationService.RobloxLocaleId)

-- Constants
local ICON_SIZE = 55
local OVERLAY_WIDTH = 365
local BUTTON_CONTAINER_SIZE = 36
local PADDING = 20
local DIVIDER = 1
local TOAST_DURATION = 3
-- Roughly how long a toast takes to slide in, used to wait out the toast on screen.
local TOAST_SLIDE_SECONDS = 0.5
local EXTRA_PADDING_HEIGHT = 7
local CLOSE_VOICE_BAN_PROMPT = "CloseVoiceBanPrompt"
local COLOR_WHITE = Color3.fromRGB(255, 255, 255)
local COLOR_LIGHT_GRAY = Color3.fromRGB(220, 220, 220)

local function formatMicPromptText(key, fallback)
	if not GetFFlagMicConsumerRegistry() then
		return nil
	end

	local ok, result = pcall(function()
		return locales:Format(key)
	end)
	return if ok then result else fallback
end

local function getMicPermissionDeniedTitle()
	return formatMicPromptText("Feature.SettingsHub.Prompt.MicPermissionDenied", "Can't access microphone")
end

local function getMicFirstUnmutePrivacyTitle()
	return formatMicPromptText("Feature.SettingsHub.Prompt.MicFirstUnmutePrivacy", "Microphone is active")
end

local function getMicPermissionDeniedSubtitle()
	return formatMicPromptText(
		"Feature.SettingsHub.Prompt.Subtitle.MicPermissionDenied",
		"To use your microphone, tap here to update your device settings."
	)
end

local function getMicFirstUnmutePrivacySubtitle()
	-- The informative toast isn't a link, so it doesn't ask the user to tap.
	return formatMicPromptText(
		if FFlagMicPrivacyToastInformative
			then "Feature.SettingsHub.Prompt.Subtitle.MicActivePrivacyInfo"
			else "Feature.SettingsHub.Prompt.Subtitle.MicFirstUnmutePrivacy",
		if FFlagMicPrivacyToastInformative
			then "We process and then delete your audio per our privacy policy."
			else "We process and then delete your audio. Tap to view our privacy policy."
	)
end

local VoiceChatPromptFrame = Roact.PureComponent:extend("VoiceChatPromptFrame")

local PromptTitle = {
	[PromptType.None] = "",
	[PromptType.NotAudible] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.NotAudible"),
	[PromptType.NotAudibleVoiceChatVolume] = if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
		then locales:Format("Feature.SettingsHub.Prompt.NotAudible")
		else nil,
	[PromptType.Permission] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicrophonePermission"),
	[PromptType.Retry] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicrophonePermission"),
	[PromptType.Place] = "Exceeds Max Players",
	[PromptType.User] = "Not Eligible for Voice",
	[PromptType.VoiceChatSuspendedTemporaryAvatarChat] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.MicAndCameraUseSuspended"
	),
	[PromptType.VoiceChatSuspendedTemporary] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.MicUseSuspended"
	),
	[PromptType.VoiceChatSuspendedTemporaryB] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.VoiceChatSuspended"
	),
	[PromptType.VoiceChatSuspendedPermanent] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.VoiceChatSuspended"
	),
	[PromptType.VoiceLoading] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Connecting"),
	[PromptType.VoiceToxicityModal] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.RememberRules"),
	[PromptType.VoiceToxicityToast] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.RememberRules"),
	[PromptType.VoiceToxicityFeedbackToast] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.ThankYouForFeedback"
	),
	[PromptType.VoiceChatSuspendedTemporaryToast] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.MicUseSuspended"
	),
	[PromptType.VoiceConsentDeclinedToast] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.ChangeYourMind"),
	[PromptType.VoiceConsentAcceptedToast] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.JoinedVoiceChat"),
	[PromptType.VoiceConsentModalV1] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.GetVoiceChat"),
	[PromptType.VoiceConsentModalV2] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.VoiceChatWithOthers"),
	[PromptType.VoiceConsentModalV3] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.GetVoiceChat"),
	[PromptType.JoinedVoiceToast] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.JoinedVoiceChat"),
	[PromptType.JoinVoiceSTUX] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.JoinedVoiceChat"),
	[PromptType.LeaveVoice] = locales:Format("Feature.SettingsHub.Prompt.LeaveVoiceChatV2"),
	[PromptType.JoinVoice] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.JoinedVoiceChatV2"),
	[PromptType.DevicePermissionsModal] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.NeedMicrophoneAccess"
	),
	[PromptType.VoiceDataConsentOptOutToast] = if GetFFlagEnableSeamlessVoiceDataConsentToast()
		then locales:Format("Feature.SettingsHub.Prompt.Title.ImproveVoiceChat")
		else nil,
	[PromptType.UnifiedJoinVoiceToast] = locales:Format("Feature.SettingsHub.Prompt.JoinedVoiceChatV3"),
	[PromptType.AgeCheckForVoiceToast] = locales:Format("Feature.SettingsHub.Prompt.Title.AgeCheckForVoiceToast"),
	[PromptType.UpdateOnAutoJoinToast] = locales:Format("Feature.SettingsHub.Prompt.UpdateToVoiceChat"),
	[PromptType.VoiceChatSuspendedTemporaryBV2] = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
		then RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.VoiceChatSuspendedV2")
		else nil,
	[PromptType.VoiceToxicityModalV2] = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
		then RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.RememberRulesVoiceChat")
		else nil,
	[PromptType.VoiceToxicityToastV2] = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
		then RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.RememberRulesVoiceChat")
		else nil,
	[PromptType.MicPermissionDenied] = getMicPermissionDeniedTitle,
	[PromptType.MicFirstUnmutePrivacy] = getMicFirstUnmutePrivacyTitle,
}

local unifiedJoinVoiceToastKey = "Feature.SettingsHub.Prompt.Subtitle.TalkInAgeGroupTrustedFriends"
local updateOnAutoJoinToastKey = "Feature.SettingsHub.Prompt.Subtitle.TalkAgeGroupTrustedFriendsUpdate"

local PromptSubTitle = {
	[PromptType.None] = "",
	[PromptType.NotAudible] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.NotAudible"),
	[PromptType.NotAudibleVoiceChatVolume] = if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
		then locales:Format("Feature.SettingsHub.Prompt.Subtitle.NotAudibleVoiceChatVolume")
		else nil,
	[PromptType.Permission] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.MicrophonePermission"),
	[PromptType.Retry] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Retry"),
	[PromptType.Place] = "Spatial voice is only available for places with Max Players of 30 or less.",
	[PromptType.User] = "This account is not eligible to use Spatial Voice.",
	[PromptType.VoiceChatSuspendedTemporary] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.Microphone"
	),
	[PromptType.VoiceChatSuspendedTemporaryAvatarChat] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.MicAndCamera"
	),
	[PromptType.VoiceChatSuspendedTemporaryB] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.TemporaryVoiceBan1"
	),
	[PromptType.VoiceChatSuspendedPermanent] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.Revoked"
	),
	[PromptType.VoiceLoading] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Connecting"),
	[PromptType.VoiceToxicityModal] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.VoiceToxicityModal"
	),
	[PromptType.VoiceToxicityToast] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.VoiceToxicityToast"
	),
	[PromptType.VoiceToxicityFeedbackToast] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.ThanksForLettingUsKnow"
	),
	[PromptType.VoiceChatSuspendedTemporaryToast] = function(dateTime)
		return RobloxTranslator:FormatByKey(
			"Feature.SettingsHub.Description.ChatWithVoiceDisabledUntil",
			{ dateTime = dateTime }
		)
	end,
	[PromptType.VoiceConsentDeclinedToast] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.JoinVoiceLater"
	),
	[PromptType.VoiceConsentAcceptedToast] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.MuteAnyoneAnytime"
	),
	[PromptType.VoiceConsentModalV1] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.InExpVoiceUpsell1"
	),
	[PromptType.VoiceConsentModalV2] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.InExpVoiceUpsell2"
	),
	[PromptType.VoiceConsentModalV3] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.InExpVoiceUpsell2"
	),
	[PromptType.JoinedVoiceToast] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.DisconnectOrMute"
	),
	[PromptType.JoinVoiceSTUX] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.DisconnectOrMuteHere"
	),
	[PromptType.DevicePermissionsModal] = RobloxTranslator:FormatByKey(
		"Feature.SettingsHub.Prompt.Subtitle.AllowMicrophoneAccess"
	),
	[PromptType.VoiceDataConsentOptOutToast] = if GetFFlagEnableSeamlessVoiceDataConsentToast()
		then locales:Format("Feature.SettingsHub.Prompt.Subtitle.ThanksForVoiceData")
		else nil,
	[PromptType.UnifiedJoinVoiceToast] = RobloxTranslator:FormatByKey(
		"Feature.Captures.Prompt.Subtitle.VoiceChatRecordingTrustedFriendsAgeGroup"
	),
	[PromptType.AgeCheckForVoiceToast] = locales:Format("Feature.SettingsHub.Prompt.Subtitle.GoToAccountInfo"),
	[PromptType.UpdateOnAutoJoinToast] = locales:Format(updateOnAutoJoinToastKey),
	[PromptType.VoiceChatSuspendedTemporaryBV2] = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
		then RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporaryVoiceBan1V2")
		else nil,
	[PromptType.VoiceToxicityModalV2] = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
		then RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.VoiceToxicityModalV2")
		else nil,
	[PromptType.VoiceToxicityToastV2] = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
		then RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.VoiceToxicityToastV2")
		else nil,
	[PromptType.MicPermissionDenied] = getMicPermissionDeniedSubtitle,
	[PromptType.MicFirstUnmutePrivacy] = getMicFirstUnmutePrivacySubtitle,
}

if runService:IsStudio() then
	PromptTitle[PromptType.Place] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Place")
	PromptTitle[PromptType.User] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.User")
	PromptSubTitle[PromptType.Place] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Place")
	PromptSubTitle[PromptType.User] = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.User")
end

local voiceChatSuspendedRespect = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Respect")
local voiceChatFutureViolations = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.FutureViolations")
local bannedLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.EffectiveUntil")
local voiceChatSuspendedUnderstand = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Understand")
local voiceChatGotIt = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.GotIt")
local incorrectNudge = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.IncorrectNudge")
local voiceChatLimitsOnAccount = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporaryVoiceBan2")
local voiceChatSuspendedUnderstandV2 = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
	then RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.Ok")
	else nil
local voiceChatLimitsOnAccountV2 = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
	then RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporaryVoiceBan2V2")
	else nil
local incorrectNudgeV2 = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
	then RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.IncorrectNudgeV2")
	else nil

-- Nudge v3's B/BV2 modals show a minute countdown instead of an absolute date, but only when the
-- countdown is still a believable short-term value; otherwise it falls back to the absolute date.
local MAX_NUDGE_BAN_DURATION_MINUTES = 60

local function formatBannedUntilDate(absoluteSeconds: number): string
	return DateTime.fromUnixTimestamp(absoluteSeconds):FormatLocalTime("l LT", LocalizationService.RobloxLocaleId)
end

local function PromptTypeIsBan(promptType)
	return promptType == PromptType.VoiceChatSuspendedPermanent
		or promptType == PromptType.VoiceChatSuspendedTemporary
		or promptType == PromptType.VoiceChatSuspendedTemporaryAvatarChat
		or promptType == PromptType.VoiceChatSuspendedTemporaryB
		or (
			GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
			and promptType == PromptType.VoiceChatSuspendedTemporaryBV2
		)
end

local function IsModalNudge(promptType)
	return promptType == PromptType.VoiceToxicityModal
		or (GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and promptType == PromptType.VoiceToxicityModalV2)
end

local function IsVoiceConsentModal(promptType)
	return promptType == PromptType.VoiceConsentModalV1
		or promptType == PromptType.VoiceConsentModalV2
		or promptType == PromptType.VoiceConsentModalV3
end

local function IsDevicePermissionsModal(promptType)
	return promptType == PromptType.DevicePermissionsModal
end

local function PromptTypeIsModal(promptType)
	return PromptTypeIsBan(promptType)
		or IsModalNudge(promptType)
		or IsVoiceConsentModal(promptType)
		or IsDevicePermissionsModal(promptType)
end

local function PromptTypeIsVoiceConsent(promptType)
	return promptType == PromptType.VoiceConsentDeclinedToast or promptType == PromptType.VoiceConsentAcceptedToast
end

local function PromptTypeIsVoiceDataConsent(promptType)
	return promptType == PromptType.VoiceDataConsentOptOutToast
end

local function PromptTypeIsConnectDisconnectToast(promptType)
	return promptType == PromptType.JoinVoice
		or promptType == PromptType.LeaveVoice
		or (promptType == PromptType.UnifiedJoinVoiceToast)
end

local function ShouldShowBannedUntil(promptType)
	return promptType == PromptType.VoiceChatSuspendedTemporary
		or promptType == PromptType.VoiceChatSuspendedTemporaryAvatarChat
		or promptType == PromptType.VoiceChatSuspendedTemporaryToast
		or promptType == PromptType.VoiceChatSuspendedTemporaryB
		or (
			GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
			and promptType == PromptType.VoiceChatSuspendedTemporaryBV2
		)
end

local function ShouldShowSecondaryButton(promptType)
	return promptType == PromptType.VoiceChatSuspendedTemporaryB
		or (GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and promptType == PromptType.VoiceChatSuspendedTemporaryBV2)
		or IsModalNudge(promptType)
end

-- When the toast on screen finishes, so a toast that shouldn't replace it can wait. Every showPrompt mounts a new
-- frame, so this is kept per VoiceChatServiceManager rather than per frame.
local toastVisibleUntilByManager = if FFlagAgeCheckJoinIntentUnmutes then setmetatable({}, { __mode = "k" }) else nil

local function getToastDurationSeconds(promptType: string): number
	local isNudgeToast = promptType == PromptType.VoiceToxicityToast
		or (GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and promptType == PromptType.VoiceToxicityToastV2)
	if isNudgeToast then
		return GetFIntVoiceToxicityToastDurationSeconds()
	elseif promptType == PromptType.JoinedVoiceToast then
		return GetFIntVoiceJoinM3ToastDurationSeconds()
	end
	return TOAST_DURATION
end

-- Hoisted to module scope (rather than defined inline in init()) to satisfy the ci / lute-lint
-- rule against defining large function bodies inline inside a React lifecycle method.
local function promptSignalCallback(self, promptType)
	-- The STT toast can be triggered in the same moment as another toast, like the voice chat connected toast, and
	-- would show over it. It waits for the toast on screen to finish instead.
	-- TODO(CLI-243645): Queue every toast this way, not just the STT toast.
	if FFlagAgeCheckJoinIntentUnmutes and promptType == PromptType.MicFirstUnmutePrivacy then
		local toastOwner = self.props.VoiceChatServiceManager or self
		local waitSeconds = (toastVisibleUntilByManager[toastOwner] or 0) - os.clock()
		if waitSeconds > 0 then
			task.delay(waitSeconds, function()
				if not self.isUnmounting then
					promptSignalCallback(self, promptType)
				end
			end)
			return
		end
	end

	if PromptTypeIsBan(promptType) then
		if self.props.Analytics then
			self.props.Analytics:reportBanMessageEvent("Shown")
		end
		if self.props.VoiceChatServiceManager then
			self.props.VoiceChatServiceManager:reportBanMessage("Shown")
		end
	end
	if IsVoiceConsentModal(promptType) then
		if self.props.Analytics then
			local playSessionId = ""
			if EngineFeatureRbxAnalyticsServiceExposePlaySessionId then
				playSessionId = AnalyticsService:GetPlaySessionId()
			end
			self.props.Analytics:reportInExpConsent(
				"shown",
				self.props.VoiceChatServiceManager.inExpUpsellEntrypoint,
				game.GameId,
				game.PlaceId,
				playSessionId
			)
		end
	end

	if IsDevicePermissionsModal(promptType) then
		if self.props.Analytics and self.props.VoiceChatServiceManager then
			self.props.Analytics:reportDevicePermissionsModalEvent(
				"Shown",
				self.props.VoiceChatServiceManager:GetSessionId(),
				self.props.VoiceChatServiceManager:GetInExpUpsellAnalyticsData()
			)
		end
	end

	if promptType and promptType ~= PromptType.None then
		local toastTitle = PromptTitle[promptType]
		local toastSubtitle = PromptSubTitle[promptType]

		if
			PromptTypeIsConnectDisconnectToast(promptType)
			and self.props.VoiceChatServiceManager
			and self.props.VoiceChatServiceManager:HasSeamlessVoiceFeature("HideJoinToastSubtitle")
		then
			toastSubtitle = nil
		end

		local bannedUntilDate = self.props.bannedUntil
		if FFlagVoiceChatBanDurationUseServerTime then
			bannedUntilDate = self.props.bannedUntil and formatBannedUntilDate(self.props.bannedUntil.absoluteSeconds)
		end

		if typeof(toastTitle) == "function" then
			toastTitle = toastTitle(bannedUntilDate)
		end

		if typeof(toastSubtitle) == "function" then
			toastSubtitle = toastSubtitle(bannedUntilDate)
		end

		local iconImage
		local onActivatedOverride
		local isInformativeToast = false
		if GetFFlagMicConsumerRegistry() and promptType == PromptType.MicPermissionDenied then
			iconImage = Images["icons/status/alert"]
			onActivatedOverride = function()
				local LinkingProtocolModule = require(CorePackages.Workspace.Packages.LinkingProtocol)
				local linkingProtocol = LinkingProtocolModule.LinkingProtocol.default
				local SettingsRoute = LinkingProtocolModule.Enums.SettingsRoute
				local settingsRoute = if SettingsRoute then SettingsRoute.Microphone else nil
				local success, supported = linkingProtocol:supportsSwitchToSettingsApp(settingsRoute):await()
				if success and supported then
					linkingProtocol:switchToSettingsApp(settingsRoute):catch(function() end)
				end
			end
		elseif GetFFlagMicConsumerRegistry() and promptType == PromptType.MicFirstUnmutePrivacy then
			iconImage = Images["icons/controls/microphone"]
			onActivatedOverride = function()
				local LinkingProtocolModule = require(CorePackages.Workspace.Packages.LinkingProtocol)
				local linkingProtocol = LinkingProtocolModule.LinkingProtocol.default
				linkingProtocol:openURL("https://en.help.roblox.com/hc/articles/115004630823"):catch(function() end)
			end
			-- The PRD toast is informational, so it isn't tappable and doesn't link to the privacy policy.
			if FFlagMicPrivacyToastInformative then
				isInformativeToast = true
			end
		elseif promptType == PromptType.UpdateOnAutoJoinToast then
			iconImage = Images["icons/controls/microphone"]
		elseif
			PromptTypeIsVoiceConsent(promptType)
			or (promptType == PromptType.JoinedVoiceToast)
			or (promptType == PromptType.UnifiedJoinVoiceToast)
		then
			iconImage = Images["icons/controls/publicAudioJoin"]
		elseif PromptTypeIsConnectDisconnectToast(promptType) then
			iconImage = Images["icons/actions/info"]
		elseif PromptTypeIsVoiceDataConsent(promptType) and GetFFlagEnableSeamlessVoiceDataConsentToast() then
			iconImage = nil
		else
			iconImage = Images["icons/status/alert"]
		end
		self:setState({
			showPrompt = true,
			promptType = promptType,
			toastContent = {
				iconImage = iconImage,
				toastTitle = toastTitle,
				toastSubtitle = toastSubtitle,
				-- UIBlox renders a toast without onActivated as an informative toast with no button.
				onActivated = if isInformativeToast
					then nil
					else onActivatedOverride or function()
						if self.props.onPrimaryActivated then
							self.props.onPrimaryActivated()
						end
					end,
				onDismissed = function() end,
			},
		})
		if FFlagAgeCheckJoinIntentUnmutes then
			local toastOwner = self.props.VoiceChatServiceManager or self
			toastVisibleUntilByManager[toastOwner] = os.clock()
				+ TOAST_SLIDE_SECONDS
				+ getToastDurationSeconds(promptType)
		end
		if ShouldShowBannedUntil(promptType) then
			local banEnd
			if FFlagVoiceChatBanDurationUseServerTime then
				local isBV2Modal = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
					and promptType == PromptType.VoiceChatSuspendedTemporaryBV2
				-- "Updated ban modal B" means either variant of the Nudge v3 B-family modal (B or
				-- BV2) -- both share this range-check/fallback behavior; only the translation key
				-- they use (above) differs between them.
				local isUpdatedBanModalB = promptType == PromptType.VoiceChatSuspendedTemporaryB or isBV2Modal
				local minutes = self.props.bannedUntil.minutes
				local isWithinDuration = isUpdatedBanModalB and minutes >= 1 and minutes <= MAX_NUDGE_BAN_DURATION_MINUTES

				if isWithinDuration and isBV2Modal then
					banEnd = RobloxTranslator:FormatByKey(
						"Feature.SettingsHub.Prompt.XMinuteSuspensionV2",
						{ banDurationInMinutes = minutes }
					)
				elseif isWithinDuration then
					banEnd = RobloxTranslator:FormatByKey(
						"Feature.SettingsHub.Prompt.XMinuteSuspension",
						{ banDurationInMinutes = minutes }
					)
				else
					-- Either not a B/BV2 modal, or the duration fell outside the 1-60 minute range --
					-- either way, show the absolute ban-end date, labeled, since render() below just
					-- displays state.banEnd as-is for every prompt type.
					local date = formatBannedUntilDate(self.props.bannedUntil.absoluteSeconds)
					banEnd = bannedLabel .. " " .. date .. "."
				end
			else
				local xMinuteSuspension = RobloxTranslator:FormatByKey(
					"Feature.SettingsHub.Prompt.XMinuteSuspension",
					{ banDurationInMinutes = self.props.bannedUntil }
				)
				local xMinuteSuspensionV2 = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
					then RobloxTranslator:FormatByKey(
						"Feature.SettingsHub.Prompt.XMinuteSuspensionV2",
						{ banDurationInMinutes = self.props.bannedUntil }
					)
					else nil
				banEnd = if promptType == PromptType.VoiceChatSuspendedTemporaryB
					then xMinuteSuspension
					else if (
							GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
							and promptType == PromptType.VoiceChatSuspendedTemporaryBV2
						)
						then xMinuteSuspensionV2
						else " " .. self.props.bannedUntil .. "."
			end
			self:setState({
				banEnd = banEnd,
			})
		end
	else
		self:setState({
			promptType = PromptType.None,
			toastContent = Roact.None,
		})
	end
end

local VoiceChatPromptFrame = Roact.PureComponent:extend("VoiceChatPromptFrame")
VoiceChatPromptFrame.validateProps = t.strictInterface({
	promptSignal = t.optional(t.RBXScriptSignal),
	errorText = t.optional(t.string),
	bannedUntil = t.optional(if FFlagVoiceChatBanDurationUseServerTime
		then t.interface({
			minutes = t.number,
			absoluteSeconds = t.number,
		})
		else t.string),
	onContinueFunc = t.optional(t.callback),
	onPrimaryActivated = t.optional(t.callback),
	onSecondaryActivated = t.optional(t.callback),
	onReadyForSignal = t.optional(t.callback),
	Analytics = t.optional(t.table),
	VoiceChatServiceManager = t.optional(t.table),
	showNewContent = t.optional(t.boolean),
	showCheckbox = t.optional(t.boolean),
	showDataConsentToast = t.optional(t.boolean),
	policyMapper = t.optional(t.callback),
	appStyle = validateStyle,
	settingsAppAvailable = t.optional(t.boolean),
	UserInputService = t.optional(t.table),
	lastInput = t.optional(t.string),
})

function VoiceChatPromptFrame:init()
	self.promptStyle = {
		Theme = self.props.appStyle.Theme,
		Font = self.props.appStyle.Font,
	}

	self.state = {
		screenSize = Vector2.new(0, 0),
		promptType = PromptType.None,
		toastContent = nil,
		banEnd = "",
		showPrompt = true,
	}

	self.ref = if GetFFlagSupportGamepadNavInVoiceModals() then Roact.createRef() else nil

	if self.props.showNewContent then
		local micSuspended = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicUseSuspended")
		local tempBan = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporarySuspension2")
		PromptTitle[PromptType.VoiceChatSuspendedTemporary] = micSuspended
		PromptTitle[PromptType.VoiceChatSuspendedPermanent] = micSuspended
		PromptSubTitle[PromptType.VoiceChatSuspendedTemporary] = tempBan
	end

	self.onScreenSizeChanged = function(rbx)
		if self.state.screenSize ~= rbx.AbsoluteSize then
			self:setState({
				screenSize = rbx.AbsoluteSize,
			})
		end
	end

	self.promptSignalCallback = function(promptType)
		promptSignalCallback(self, promptType)
	end

	self.closeVoiceBanPrompt = function()
		self:setState({
			showPrompt = false,
		})
		if self.props.onContinueFunc then
			self.props.onContinueFunc()
		end
		ContextActionService:UnbindCoreAction(CLOSE_VOICE_BAN_PROMPT)
		local isUpdatedBanModalB = self.state.promptType == PromptType.VoiceChatSuspendedTemporaryB
		local isUpdatedBanModalBV2 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
			and VoiceNudgeUseNewDACopy()
			and self.state.promptType == PromptType.VoiceChatSuspendedTemporaryBV2
		if FFlagVoiceChatOnlyReportVoiceBans then
			if PromptTypeIsBan(self.state.promptType) then
				-- We don't want these events to fire for Nudge v3 because pressing both buttons in the modal to close it will fire these events.
				-- We handle firing events through onPrimaryActivated/onSecondaryActivated callbacks instead
				if not isUpdatedBanModalB and not isUpdatedBanModalBV2 then
					if self.props.Analytics then
						self.props.Analytics:reportBanMessageEvent("Acknowledged")
					end
					if self.props.VoiceChatServiceManager then
						self.props.VoiceChatServiceManager:reportBanMessage("Acknowledged")
					end
				end
			end
		else
			if not isUpdatedBanModalB and not isUpdatedBanModalBV2 then
				if self.props.Analytics then
					self.props.Analytics:reportBanMessageEvent("Acknowledged")
				end
				if self.props.VoiceChatServiceManager then
					self.props.VoiceChatServiceManager:reportBanMessage("Acknowledged")
				end
			end
		end
	end

	self.checkInputStateForClosePrompt = function(actionName, inputState, inputObject)
		if inputState == Enum.UserInputState.Begin then
			self.closeVoiceBanPrompt()
		end
	end

	self.handlePrimayActivated = function()
		self.closeVoiceBanPrompt()
		if self.props.onPrimaryActivated then
			self.props.onPrimaryActivated()
		end
	end

	self.handleSecondaryActivated = function()
		self.closeVoiceBanPrompt()
		if self.props.onSecondaryActivated then
			self.props.onSecondaryActivated()
		end
	end
end

function VoiceChatPromptFrame:render()
	local errorText = GetFFlagEnableVoicePromptReasonText() and self.props.errorText or nil
	local isNudgeModal = IsModalNudge(self.state.promptType)
	local isNudgeToast = self.state.promptType == PromptType.VoiceToxicityToast
		or (
			GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
			and self.state.promptType == PromptType.VoiceToxicityToastV2
		)
	local isUpdatedBanModalB = self.state.promptType == PromptType.VoiceChatSuspendedTemporaryB
	local isUpdatedBanModalBV2 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
		and VoiceNudgeUseNewDACopy()
		and self.state.promptType == PromptType.VoiceChatSuspendedTemporaryBV2
	local showIncorrectNudgeV2 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
		and VoiceNudgeUseNewDACopy()
		and (
			self.state.promptType == PromptType.VoiceToxicityModalV2
			or self.state.promptType == PromptType.VoiceChatSuspendedTemporaryBV2
		)
	local isVoiceConsentModal = IsVoiceConsentModal(self.state.promptType)
	local isDevicePermissionsModal = GetFFlagShowDevicePermissionsModal()
		and IsDevicePermissionsModal(self.state.promptType)
	local automaticSize = Enum.AutomaticSize.Y
	local voiceChatPromptFrame
	if PromptTypeIsModal(self.state.promptType) then
		local titleText = self.state.toastContent.toastTitle
		local titleFont = self.promptStyle.Font.Header1.Font
		local titleFontSize = self.promptStyle.Font.Header1.RelativeSize * self.promptStyle.Font.BaseSize
		local titleTextHeight = GetTextSize(
			titleText,
			titleFontSize,
			titleFont,
			Vector2.new(OVERLAY_WIDTH - 2 * PADDING, math.huge),
			{ addTemporaryPadding = false }
		).Y
		local titleTextContainerHeight = PADDING + titleTextHeight

		-- With the fix enabled, init() composes the complete sentence, including the date label.
		local banDuration = if FFlagVoiceChatBanDurationUseServerTime
				or isUpdatedBanModalB
				or (GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and isUpdatedBanModalBV2)
			then self.state.banEnd
			else bannedLabel .. self.state.banEnd
		local successText = if self.state.banEnd ~= ""
			-- Design asked for inline bold here
			then "<b>" .. banDuration .. "</b><br />" .. self.state.toastContent.toastSubtitle
			else self.state.toastContent.toastSubtitle .. self.state.banEnd
		local bodyText = errorText or successText
		local bodyFont = self.promptStyle.Font.Body.Font
		local bodyFontSize = self.promptStyle.Font.Body.RelativeSize * self.promptStyle.Font.BaseSize
		local bodyTextHeight = GetTextSize(
			bodyText,
			bodyFontSize,
			bodyFont,
			Vector2.new(OVERLAY_WIDTH - 2 * PADDING, math.huge),
			{ addTemporaryPadding = false }
		).Y
		local bodyTextContainerHeight = PADDING + bodyTextHeight
		if isUpdatedBanModalB or isUpdatedBanModalBV2 then
			bodyTextContainerHeight = bodyTextContainerHeight + PADDING
		end

		local subBodyText = if isUpdatedBanModalB
			then voiceChatLimitsOnAccount
			elseif
				GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and isUpdatedBanModalBV2
			then voiceChatLimitsOnAccountV2
			else voiceChatFutureViolations
		local subTextHeight = GetTextSize(
			subBodyText,
			bodyFontSize,
			bodyFont,
			Vector2.new(OVERLAY_WIDTH - 2 * PADDING, math.huge),
			{ addTemporaryPadding = false }
		).Y
		local subBodyTextContainerHeight = PADDING + subTextHeight

		local showSecondaryButton = ShouldShowSecondaryButton(self.state.promptType)

		local selectionBehavior = if GetFFlagSupportGamepadNavInVoiceModals() then Enum.SelectionBehavior.Stop else nil
		local isSelectable = if GetFFlagSupportGamepadNavInVoiceModals() then true else nil

		local confirmButtonElement
		if FFlagVoiceNudgeUseNewConfirmButton then
			confirmButtonElement = Roact.createElement("TextButton", {
				Size = UDim2.new(1, -5, 0, 48),
				LayoutOrder = 1,
				Text = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
						and VoiceNudgeUseNewDACopy()
						and isUpdatedBanModalBV2
					then voiceChatSuspendedUnderstandV2
					elseif
						GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
						and isNudgeModal
						and VoiceNudgeUseNewDACopy()
						and self.state.promptType == PromptType.VoiceToxicityModalV2
					then voiceChatSuspendedUnderstandV2
					elseif isNudgeModal then voiceChatGotIt
					else voiceChatSuspendedUnderstand,
				[Roact.Event.Activated] = self.handlePrimayActivated,
				[Roact.Event.MouseEnter] = function(rbx)
					rbx.BackgroundColor3 = COLOR_LIGHT_GRAY
				end,
				[Roact.Event.MouseLeave] = function(rbx)
					rbx.BackgroundColor3 = COLOR_WHITE
				end,
				Selectable = isSelectable,
				BackgroundColor3 = COLOR_WHITE,
				BackgroundTransparency = 0,
				TextColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				AutoButtonColor = false,
				-- selene: allow(incorrect_standard_library_use)
				Font = Enum.Font.BuilderSansBold,
				TextSize = 20,
			}, {
				Corner = Roact.createElement("UICorner", {
					CornerRadius = UDim.new(0, 8),
				}),
			})
		else
			confirmButtonElement = Roact.createElement(Button, {
				buttonType = ButtonType.PrimarySystem,
				layoutOrder = 1,
				size = UDim2.new(1, -5, 0, 48),
				text = if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
						and VoiceNudgeUseNewDACopy()
						and isUpdatedBanModalBV2
					then voiceChatSuspendedUnderstandV2
					elseif
						GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
						and isNudgeModal
						and VoiceNudgeUseNewDACopy()
						and self.state.promptType == PromptType.VoiceToxicityModalV2
					then voiceChatSuspendedUnderstandV2
					elseif isNudgeModal then voiceChatGotIt
					else voiceChatSuspendedUnderstand,
				onActivated = self.handlePrimayActivated,
				Selectable = isSelectable,
			})
		end

		local inGameMenuInformationalDialog = Roact.createElement("ScreenGui", {
			DisplayOrder = 8,
			IgnoreGuiInset = true,
			OnTopOfCoreBlur = true,
			Enabled = self.state.showPrompt,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		}, {
			Overlay = Roact.createElement("TextButton", {
				AutoButtonColor = false,
				BackgroundColor3 = self.promptStyle.Theme.Overlay.Color,
				BackgroundTransparency = self.promptStyle.Theme.Overlay.Transparency,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 1, 0),
				Text = "",
			}),
			DialogMainFrame = Roact.createElement(UIBlox.Core.ImageSet.ImageSetLabel, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				Image = Assets.Images.RoundedRect.Image,
				ImageColor3 = self.promptStyle.Theme.BackgroundUIDefault.Color,
				ImageTransparency = self.promptStyle.Theme.BackgroundUIDefault.Transparency,
				Position = UDim2.new(0.5, 0, 0.5, 0),
				ScaleType = Assets.Images.RoundedRect.ScaleType,
				Size = UDim2.new(
					0,
					OVERLAY_WIDTH,
					0,
					ICON_SIZE
						+ titleTextContainerHeight
						+ DIVIDER
						+ bodyTextContainerHeight
						+ 2 * EXTRA_PADDING_HEIGHT
						+ subBodyTextContainerHeight
						+ BUTTON_CONTAINER_SIZE
						+ 2 * PADDING
				),
				AutomaticSize = automaticSize,
				SliceCenter = Assets.Images.RoundedRect.SliceCenter,
				-- Define a restricted SelectionGroup to only allow navigating between the
				-- VoiceChatConsentModal's buttons
				SelectionBehaviorDown = selectionBehavior,
				SelectionBehaviorLeft = selectionBehavior,
				SelectionBehaviorRight = selectionBehavior,
				SelectionBehaviorUp = selectionBehavior,
				SelectionGroup = isSelectable,
				-- Use a ref that VoiceChatPromptFrame can access so that VoiceChatPromptFrame can auto-select a button
				-- and support gamepad navigation
				ref = if GetFFlagSupportGamepadNavInVoiceModals() then self.ref else nil,
			}, {
				Padding = Roact.createElement("UIPadding", {
					PaddingTop = UDim.new(0, PADDING),
					PaddingBottom = UDim.new(0, PADDING),
					PaddingLeft = UDim.new(0, PADDING),
					PaddingRight = UDim.new(0, PADDING),
				}),
				Layout = Roact.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
				Icon = Roact.createElement(UIBlox.Core.ImageSet.ImageSetLabel, {
					Position = UDim2.fromScale(0.5, 0.5),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Image = self.state.toastContent.iconImage,
					Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
					LayoutOrder = 1,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
				}),
				TitleTextContainer = Roact.createElement("Frame", {
					BackgroundTransparency = 1,
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, titleTextContainerHeight),
					AutomaticSize = automaticSize,
				}, {
					TitleText = Roact.createElement(UIBlox.App.Text.StyledTextLabel, {
						fontStyle = self.promptStyle.Font.Header1,
						colorStyle = self.promptStyle.Theme.SystemPrimaryDefault,
						textXAlignment = Enum.TextXAlignment.Center,
						size = UDim2.new(1, 0, 1, 0),
						text = titleText,
					}),
				}),
				Divider = Roact.createElement("Frame", {
					BackgroundColor3 = self.promptStyle.Theme.Divider.Color,
					BackgroundTransparency = self.promptStyle.Theme.Divider.Transparency,
					BorderSizePixel = 0,
					LayoutOrder = 3,
					Size = UDim2.new(0.8, 0, 0, 1),
				}),
				DividerSpaceContainer = Roact.createElement("Frame", {
					BackgroundTransparency = 1,
					LayoutOrder = 4,
					Size = UDim2.new(1, 0, 0, EXTRA_PADDING_HEIGHT),
				}),
				BodyTextContainer = Roact.createElement("Frame", {
					BackgroundTransparency = 1,
					LayoutOrder = 5,
					Size = UDim2.new(1, 0, 0, bodyTextContainerHeight),
				}, {
					BodyText = Roact.createElement(UIBlox.App.Text.StyledTextLabel, {
						fontStyle = self.promptStyle.Font.Body,
						colorStyle = self.promptStyle.Theme.TextDefault,
						textXAlignment = Enum.TextXAlignment.Center,
						size = UDim2.new(1, 0, 1, 0),
						text = bodyText,
					}),
				}),
				TextSpaceContainer = Roact.createElement("Frame", {
					BackgroundTransparency = 1,
					LayoutOrder = 6,
					Size = UDim2.new(1, 0, 0, EXTRA_PADDING_HEIGHT),
				}),
				SubBodyTextContainer = not isNudgeModal and Roact.createElement("Frame", {
					BackgroundTransparency = 1,
					LayoutOrder = 7,
					Size = UDim2.new(1, 0, 0, subBodyTextContainerHeight),
					AutomaticSize = automaticSize,
				}, {
					BodyText = Roact.createElement(UIBlox.App.Text.StyledTextLabel, {
						fontStyle = self.promptStyle.Font.Body,
						colorStyle = self.promptStyle.Theme.TextDefault,
						textXAlignment = Enum.TextXAlignment.Center,
						size = UDim2.new(1, 0, 1, 0),
						text = subBodyText,
					}),
				}),
				SpaceContainer2 = Roact.createElement("Frame", {
					BackgroundTransparency = 1,
					LayoutOrder = 8,
					Size = UDim2.new(1, 0, 0, 10),
				}),
				ButtonContainer = Roact.createElement("Frame", {
					BackgroundTransparency = 1,
					LayoutOrder = 9,
					Size = UDim2.new(1, 0, 0, BUTTON_CONTAINER_SIZE),
					AutomaticSize = automaticSize,
				}, {
					Layout = Roact.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Vertical,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						Padding = UDim.new(0, PADDING),
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					}),
					ConfirmButton = confirmButtonElement,
					SecondaryButton = showSecondaryButton and Roact.createElement(UIBlox.App.Button.LinkButton, {
						layoutOrder = if FFlagVoiceNudgeUseNewConfirmButton then 2 else 1,
						size = UDim2.new(1, -5, 0, BUTTON_CONTAINER_SIZE),
						text = if showIncorrectNudgeV2 then incorrectNudgeV2 else incorrectNudge,
						colorStyleDefault = "TextMuted",
						colorStyleHover = "TextMuted",
						onActivated = self.handleSecondaryActivated,
					}),
				}),
			}),
		})

		if isDevicePermissionsModal then
			inGameMenuInformationalDialog = Roact.createElement(DevicePermissionsModal, {
				titleText = PromptTitle[self.state.promptType],
				bodyText = PromptSubTitle[self.state.promptType],
				handlePrimaryActivated = self.handlePrimayActivated,
				handleSecondaryActivated = self.handleSecondaryActivated,
				Analytics = self.props.Analytics,
				promptStyle = self.promptStyle,
				showPrompt = self.state.showPrompt,
				settingsAppAvailable = self.props.settingsAppAvailable,
				UserInputService = if self.props.UserInputService ~= nil
					then self.props.UserInputService
					else UserInputService,
				ref = if GetFFlagSupportGamepadNavInVoiceModals() then self.ref else nil,
			})
		end

		if isVoiceConsentModal then
			inGameMenuInformationalDialog = Roact.createElement(VoiceChatConsentModal, {
				titleText = PromptTitle[self.state.promptType],
				bodyText = PromptSubTitle[self.state.promptType],
				handlePrimaryActivated = self.handlePrimayActivated,
				handleSecondaryActivated = self.handleSecondaryActivated,
				Analytics = self.props.Analytics,
				showCheckbox = self.props.showCheckbox,
				promptStyle = self.promptStyle,
				showPrompt = self.state.showPrompt,
				ref = if GetFFlagSupportGamepadNavInVoiceModals() then self.ref else nil,
			})
		end

		voiceChatPromptFrame = Roact.createElement(Roact.Portal, {
			target = CoreGui,
		}, {
			InGameMenuInformationalDialog = inGameMenuInformationalDialog,
		})
	elseif self.state.promptType == PromptType.JoinVoiceSTUX then
		voiceChatPromptFrame = Roact.createElement(VoiceChatTooltip, {
			titleText = PromptTitle[self.state.promptType],
			subtitleText = PromptSubTitle[self.state.promptType],
			promptStyle = self.promptStyle,
			showPrompt = self.state.showPrompt,
			onClose = function()
				self:setState({
					showPrompt = false,
				})
			end,
			onMenuOpen = self.hideOnMenuOpen,
		})
	else
		local toastDuration = nil
		if isNudgeToast then
			toastDuration = GetFIntVoiceToxicityToastDurationSeconds()
		elseif self.state.promptType == PromptType.JoinedVoiceToast then
			toastDuration = GetFIntVoiceJoinM3ToastDurationSeconds()
		else
			toastDuration = TOAST_DURATION
		end

		local showThisToast = self.state.showPrompt
		if
			self.state.promptType == PromptType.VoiceDataConsentOptOutToast
			and GetFFlagEnableSeamlessVoiceDataConsentToast()
		then
			showThisToast = if self.props.showDataConsentToast then self.props.showDataConsentToast else false
		end

		voiceChatPromptFrame = Roact.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			[Roact.Change.AbsoluteSize] = self.onScreenSizeChanged,
		}, {
			Toast = self.state.promptType ~= PromptType.None and Roact.createElement(SlideFromTopToast, {
				duration = if isNudgeToast then GetFIntVoiceToxicityToastDurationSeconds() else toastDuration,
				toastContent = self.state.toastContent,
				show = showThisToast,
			}),
			EventConnection = self.props.promptSignal and Roact.createElement(ExternalEventConnection, {
				event = self.props.promptSignal,
				callback = self.promptSignalCallback,
			}),
		})
	end
	return voiceChatPromptFrame
end

function VoiceChatPromptFrame:didUpdate()
	if GetFFlagSupportGamepadNavInVoiceModals() then
		if self.props.lastInput == Responsive.Input.Directional then
			-- Get a ref to a parent instance that contains selectable buttons.
			-- This ref is only passed to components rendering a modal, such as
			-- the voice consent modal. This ref is not passed to toasts, which
			-- do not need gamepad navigation
			local selectableGroup = self.ref:getValue()

			-- If we're showing a modal and we're using a gamepad, select a
			-- selectable button within the parent instance provided through
			-- the ref above
			if self.state.showPrompt and selectableGroup then
				GuiService:Select(selectableGroup)
			end
			-- If we're hiding a modal and we're using a gamepad, clear selected objects
			-- so we deselect and the gamepad can be used for character movement again.
			-- If this isn't done, the UI will still be selecting a nonexistent button
			-- and the gamepad can't be used for movement
			if not self.state.showPrompt and selectableGroup then
				GuiService.SelectedCoreObject = nil
			end
		else
			-- When using any other input method besides a gamepad, stop selecting an
			-- object if one is selected
			if GuiService.SelectedCoreObject then
				GuiService.SelectedCoreObject = nil
			end
		end
	end
end

function VoiceChatPromptFrame:willUnmount()
	if FFlagAgeCheckJoinIntentUnmutes then
		self.isUnmounting = true
	end
end

function VoiceChatPromptFrame:didMount()
	if self.props.onReadyForSignal then
		self.props.onReadyForSignal()
	end
	ContextActionService:BindCoreAction(
		CLOSE_VOICE_BAN_PROMPT,
		self.checkInputStateForClosePrompt,
		false,
		Enum.KeyCode.ButtonA
	)
	ContextActionService:BindCoreAction(
		CLOSE_VOICE_BAN_PROMPT,
		self.checkInputStateForClosePrompt,
		false,
		Enum.KeyCode.ButtonB
	)
end

VoiceChatPromptFrame = InGameMenuPolicy.connect(function(appPolicy, props)
	return {
		showNewContent = appPolicy.getGameInfoShowChatFeatures(),
		showCheckbox = appPolicy.getDisplayCheckboxInVoiceConsent(),
		showDataConsentToast = if appPolicy.getDisplayCheckboxInVoiceConsent() == nil
			then false
			else appPolicy.getDisplayCheckboxInVoiceConsent(),
	}
end)(VoiceChatPromptFrame)

local function WrappedVoiceChatPromptFrame(props: any)
	local style = useStyle()
	local lastInput = if GetFFlagSupportGamepadNavInVoiceModals() then useLastInput() else nil
	return Roact.createElement(
		VoiceChatPromptFrame,
		Cryo.Dictionary.join(props, {
			appStyle = style,
			lastInput = if GetFFlagSupportGamepadNavInVoiceModals() then lastInput else nil,
		})
	)
end
return function(props)
	return renderWithCoreScriptsStyleProvider({
		Roact.createElement(WrappedVoiceChatPromptFrame, props),
	})
end
