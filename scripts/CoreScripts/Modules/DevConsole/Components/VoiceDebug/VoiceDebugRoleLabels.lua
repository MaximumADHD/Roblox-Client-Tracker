--!strict
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugOperationLabels = require(script.Parent.VoiceDebugOperationLabels)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local EventName = RoleConstants.EventName
local OperationType = RoleConstants.OperationType
local Text = RoleConstants.Text

local playerEventLabels: { [string]: string } = {
	[EventName.VoiceSetupFailed] = Text.VoiceSetupFailedLabel,
	[EventName.ReJoinedVoice] = Text.Reconnected,
	[EventName.ReJoinedVoiceV2] = Text.Reconnected,
	[EventName.ClientRetryJoin] = Text.Reconnecting,
	[EventName.ClientRetryJoinWithConfig] = Text.Reconnecting,
}

local retryEventNames: { [string]: boolean } = {
	[EventName.ClientRetryJoin] = true,
	[EventName.ClientRetryJoinWithConfig] = true,
}

local retryEndedEventNames: { [string]: boolean } = {
	[EventName.ReJoinedVoice] = true,
	[EventName.ReJoinedVoiceV2] = true,
	[EventName.JoinedVoice] = true,
	[EventName.JoinedVoiceV2] = true,
	[EventName.VoiceSetupFailed] = true,
}

local creatorEventNotes: { [string]: string } = {
	[EventName.JoinedVoice] = Text.JoinSucceededNote,
	[EventName.JoinedVoiceV2] = Text.JoinSucceededNote,
	[EventName.VoiceChatSubscriptionInitialBatchEmpty] = Text.JoinedHearsNoOneNote,
	[EventName.VoiceMigration] = Text.MigrationNote,
	[EventName.ACSCleanup] = Text.TeardownConfirmedNote,
}

local playerOperationLabels: { [string]: string } = {
	[OperationType.ClientJoinOperation] = Text.JoinedVoiceLabel,
	[OperationType.ClientLeaveOperation] = Text.LeftVoiceLabel,
	[OperationType.ClientMuteUnmuteOperation] = Text.MicToggledLabel,
	[OperationType.ClientPeerLocalMuteUnmuteOperation] = Text.PeerHearingToggledLabel,
}

local function labelForEvent(role: string, name: string): string
	if not shouldShowVoiceDebugRoleViews() then
		return ""
	end
	if role == VoiceDebugViewerRole.Player then
		return playerEventLabels[name] or VoiceDebugOperationLabels.labelForEventName(name)
	end
	local label = VoiceDebugOperationLabels.labelForEventName(name)
	local note = creatorEventNotes[name]
	if note then
		return label .. Text.CreatorNoteSeparator .. note
	end
	return label
end

local function labelForOperation(role: string, operationType: string, name: string): string
	if not shouldShowVoiceDebugRoleViews() then
		return ""
	end
	if role == VoiceDebugViewerRole.Player then
		return playerOperationLabels[operationType] or VoiceDebugOperationLabels.labelForOperationType(operationType)
	end
	local rawState = name:match("::(.+)$") or name
	return VoiceDebugOperationLabels.labelForOperationType(operationType)
		.. Text.OperationStateSeparator
		.. VoiceDebugOperationLabels.humanizeName(rawState)
end

local function isReconnecting(newestFirstNames: { string }): boolean
	if not shouldShowVoiceDebugRoleViews() then
		return false
	end
	for _, name in newestFirstNames do
		if retryEventNames[name] then
			return true
		elseif retryEndedEventNames[name] then
			return false
		end
	end
	return false
end

local function getPlayerEventLabels(): { [string]: string }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	return playerEventLabels
end

local function getCreatorEventNotes(): { [string]: string }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	return creatorEventNotes
end

local function getPlayerOperationLabels(): { [string]: string }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	return playerOperationLabels
end

return {
	getPlayerEventLabels = getPlayerEventLabels,
	getCreatorEventNotes = getCreatorEventNotes,
	getPlayerOperationLabels = getPlayerOperationLabels,
	labelForEvent = labelForEvent,
	labelForOperation = labelForOperation,
	isReconnecting = isReconnecting,
}
