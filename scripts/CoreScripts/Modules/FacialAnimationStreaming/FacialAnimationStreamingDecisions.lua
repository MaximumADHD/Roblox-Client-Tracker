--!nonstrict
-- Decisions FacialAnimationStreaming makes from service state: whether the
-- client is eligible to stream at all, which prompt a tracker error shows,
-- whether A2C (audio-to-animation) should run, and the starting camera state.
-- Every function is pure; the CoreScript passes in live service values.

local CorePackages = game:GetService("CorePackages")
local CallProtocolEnums = require(CorePackages.Workspace.Packages.CallProtocol).Enums

local FacialAnimationStreamingDecisions = {}

-- The client streams when the user is eligible for audio or video avatar chat
-- and the place has avatar chat enabled.
function FacialAnimationStreamingDecisions.isStreamingEligible(avatarChatService, settings): boolean
	local avatarChatEligible = avatarChatService:IsEnabled(settings, Enum.AvatarChatServiceFeature.UserAudioEligible)
		or avatarChatService:IsEnabled(settings, Enum.AvatarChatServiceFeature.UserVideoEligible)
	return if avatarChatEligible and avatarChatService:IsPlaceEnabled() then true else false
end

function FacialAnimationStreamingDecisions.getTrackerErrorPrompt(trackerError, TrackerPromptType)
	if trackerError == (Enum :: any).TrackerError.VideoNoPermission then
		return TrackerPromptType.VideoNoPermission
	elseif trackerError == (Enum :: any).TrackerError.VideoUnsupported then
		return TrackerPromptType.VideoUnsupported
	elseif trackerError == (Enum :: any).TrackerError.UnsupportedDevice then
		return TrackerPromptType.UnsupportedDevice
	else
		return TrackerPromptType.NotAvailable
	end
end

-- `requireFaceControls` is FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C.
function FacialAnimationStreamingDecisions.shouldEnableAudioAnimation(
	micOn: boolean,
	hasFaceControls: boolean,
	requireFaceControls: boolean
): boolean
	if requireFaceControls then
		return micOn and hasFaceControls
	end
	return micOn
end

-- Camera starts off unless an app call is already in progress, in which case
-- the call's camera setting carries over into the experience.
function FacialAnimationStreamingDecisions.getInitialVideoEnabled(callState): boolean
	if
		callState.status ~= CallProtocolEnums.CallStatus.Idle.rawValue()
		and callState.status ~= CallProtocolEnums.CallStatus.Ringing.rawValue()
	then
		return callState.camEnabled
	end
	return false
end

return FacialAnimationStreamingDecisions
