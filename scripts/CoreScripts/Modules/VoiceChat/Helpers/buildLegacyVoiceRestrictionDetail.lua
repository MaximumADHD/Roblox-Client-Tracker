local CorePackages = game:GetService("CorePackages")

local ModerationTypes = require(CorePackages.Workspace.Packages.ModerationCommon.Types)
local UFR = require(CorePackages.Workspace.Packages.UniversalFeatureRestrictions)
local createVoiceRestrictionController =
	require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController)
local VoiceConstants = require(script.Parent.Parent.Constants)
local FStringProactiveVoiceNudgeCopyVariant = require(script.Parent.Parent.Flags.FStringProactiveVoiceNudgeCopyVariant)
local FStringProactiveVoiceTimeoutCopyVariant =
	require(script.Parent.Parent.Flags.FStringProactiveVoiceTimeoutCopyVariant)

type DisclaimerVariant = UFR.DisclaimerVariant
type ModerationDetail = ModerationTypes.ModerationDetail
type VoiceSettings = createVoiceRestrictionController.VoiceSettings
type Options = {
	settings: VoiceSettings?,
	userId: number,
	now: number,
	format: (string, { [string]: any }?) -> string,
}

local ABUSE_VECTOR_KEY = "Feature.UniversalFeatureRestrictions.AbuseVector.LabelName.Voice"
local ABUSE_VECTOR_LOWERCASE_KEY = "Feature.UniversalFeatureRestrictions.AbuseVector.Lowercase.LabelName.Voice"
local BANNED_BODY_KEY = "Feature.UniversalFeatureRestrictions.Generic.DialogBody.Banned"
local BANNED_TITLE_KEY = "Feature.UniversalFeatureRestrictions.Generic.DialogTitle.Banned"
local NUDGE_BODY_KEY = "Feature.UniversalFeatureRestrictions.Generic.DialogBody.Nudge"
local NUDGE_TITLE_KEY = "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Nudge"
local NUDGE_WARNING_TITLE_KEY = "Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Nudge.Warning"
local NUDGE_WARNING_BODY_KEY = "Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Nudge.Warning"
local NUDGE_REMEMBER_RULES_TITLE_KEY =
	"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Nudge.RememberRules"
local NUDGE_REMEMBER_RULES_BODY_KEY =
	"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Nudge.RememberRules"
local SUSPENDED_BODY_KEY = "Feature.UniversalFeatureRestrictions.Generic.DialogBody.Suspended"
local SUSPENDED_MINUTE_TITLE_KEY = "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minute"
local SUSPENDED_MINUTES_TITLE_KEY = "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minutes"
local VOICE_SUSPENDED_BODY_KEY = "Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Suspended"
local VOICE_SUSPENDED_MINUTE_TITLE_KEY =
	"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Suspended.Minute"
local VOICE_SUSPENDED_MINUTES_TITLE_KEY =
	"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Suspended.Minutes"

--[[
	Adapts voice settings to the ModerationDetail contract required by UFR,
	selecting the appropriate nudge, permanent-ban, or temporary-timeout presentation.
--]]
local function buildLegacyVoiceRestrictionDetail(options: Options): (ModerationDetail, DisclaimerVariant?)
	local settings = options.settings
	local format = options.format

	local title
	local body
	local endDate = ""
	local punishmentType = ""
	local disclaimerVariant: DisclaimerVariant? = nil

	if not settings then
		punishmentType = "nudge"
		if FStringProactiveVoiceNudgeCopyVariant == "VariantA" then
			body = format(NUDGE_WARNING_BODY_KEY)
			title = format(NUDGE_WARNING_TITLE_KEY)
			disclaimerVariant = "SendFeedback"
		elseif FStringProactiveVoiceNudgeCopyVariant == "VariantB" then
			body = format(NUDGE_REMEMBER_RULES_BODY_KEY)
			title = format(NUDGE_REMEMBER_RULES_TITLE_KEY)
			disclaimerVariant = "SendFeedback"
		else
			body = format(NUDGE_BODY_KEY)
			title = format(NUDGE_TITLE_KEY, {
				abuseVector = format(ABUSE_VECTOR_LOWERCASE_KEY),
			})
		end
	elseif not settings.bannedUntil then
		punishmentType = "ban"
		body = format(BANNED_BODY_KEY)
		title = format(BANNED_TITLE_KEY, {
			abuseVector = format(ABUSE_VECTOR_LOWERCASE_KEY),
		})
	else
		local remainingMinutes = (settings.bannedUntil.Seconds - options.now) / 60
		local roundedRemainingMinutes = math.max(1, math.ceil(remainingMinutes))

		punishmentType = "timeout"
		if
			settings.banReason == VoiceConstants.BAN_REASON.NUDGE_V3
			and FStringProactiveVoiceTimeoutCopyVariant == "VariantA"
		then
			body = format(VOICE_SUSPENDED_BODY_KEY)
			title = if roundedRemainingMinutes == 1
				then format(VOICE_SUSPENDED_MINUTE_TITLE_KEY)
				else format(VOICE_SUSPENDED_MINUTES_TITLE_KEY, {
					number = roundedRemainingMinutes,
				})
			disclaimerVariant = "SendFeedback"
		else
			body = format(SUSPENDED_BODY_KEY)
			title = format(
				if roundedRemainingMinutes == 1 then SUSPENDED_MINUTE_TITLE_KEY else SUSPENDED_MINUTES_TITLE_KEY,
				{
					abuseVector = format(ABUSE_VECTOR_KEY),
					number = roundedRemainingMinutes,
				}
			)
		end
		endDate = DateTime.fromUnixTimestamp(settings.bannedUntil.Seconds):ToIsoDate()
	end

	return {
		punishmentId = 0,
		punishedUserId = options.userId,
		interventionId = "",
		messageToUser = "",
		title = title,
		body = body,
		punishmentTypeDescription = punishmentType,
		acknowledgeable = false,
		-- Voice settings provide an expiry, not the original start or duration.
		beginDate = "",
		endDate = endDate,
		badUtterances = {},
		context = {},
		verificationCategory = "",
		consequenceTransparencyMessage = "",
		showAppealsProcessLink = false,
		isForeshadowingConsequenceEnabled = false,
		showUGCAvatarGuidelinesLink = false,
		labelTranslationKey = "",
	},
		disclaimerVariant
end

return buildLegacyVoiceRestrictionDetail
