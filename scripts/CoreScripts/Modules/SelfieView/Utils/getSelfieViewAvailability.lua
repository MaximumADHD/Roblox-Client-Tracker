--!strict
-- Decides whether the SelfieView entry in the unibar is available, from the
-- CoreGui setting, Cloud Play, and the place/user camera and microphone
-- permissions. Pure so the rules can be unit tested; the Chrome integration
-- applies the result.

local FaceChatUtils = require(script.Parent.FaceChatUtils)

export type Availability = "available" | "unavailable"

export type Inputs = {
	coreGuiEnabled: boolean,
	ignoreCoreGui: boolean,
	isUnsupportedInCloudPlay: boolean,
	-- Only read when the CoreGui gate passes and Cloud Play is supported.
	permissions: FaceChatUtils.Permissions?,
}

local function getSelfieViewAvailability(inputs: Inputs): Availability
	if not inputs.ignoreCoreGui and not inputs.coreGuiEnabled then
		return "unavailable"
	end

	-- Shown grayed out in Cloud Play regardless of cam/mic eligibility, so players know why it's missing
	if inputs.isUnsupportedInCloudPlay then
		return "available"
	end

	-- Disable selfieview if the place has cam and mic off
	-- or if the user is ineligible (U13).
	-- Leave it enabled if the user has cam and mic off so we
	-- can show a call to action.
	local permissions = inputs.permissions
	if not permissions then
		return "unavailable"
	end
	local cameraOrMicAvailable: boolean = permissions.placeCamEnabled or permissions.placeMicEnabled
	local userEligible: boolean = permissions.userCamEligible or permissions.userMicEligible
	if not cameraOrMicAvailable or not userEligible then
		return "unavailable"
	end

	return "available"
end

return getSelfieViewAvailability
