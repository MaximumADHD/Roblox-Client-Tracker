--!strict
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local EventName = RoleConstants.EventName
local OperationType = RoleConstants.OperationType

type RoleSet = { [string]: boolean }

local PLAYER_AND_CREATOR: RoleSet = {
	[VoiceDebugViewerRole.Player] = true,
	[VoiceDebugViewerRole.Creator] = true,
}

local CREATOR_ONLY: RoleSet = {
	[VoiceDebugViewerRole.Creator] = true,
}

local statFields: { [string]: RoleSet } = {
	rttMs = CREATOR_ONLY,
	incomingStreams = CREATOR_ONLY,
	outgoingStreams = CREATOR_ONLY,
	incomingJitterMs = CREATOR_ONLY,
	outgoingJitterMs = CREATOR_ONLY,
	incomingPackets = CREATOR_ONLY,
	outgoingPackets = CREATOR_ONLY,
	incomingPacketsLost = CREATOR_ONLY,
	outgoingPacketsLost = CREATOR_ONLY,
	incomingPacketsDiscarded = CREATOR_ONLY,
	outgoingPacketsDiscarded = CREATOR_ONLY,
	jitterBufferDelayMs = CREATOR_ONLY,
	incomingBitrateKbps = CREATOR_ONLY,
	outgoingBitrateKbps = CREATOR_ONLY,
	outgoingCodec = CREATOR_ONLY,
	incomingLossPercent = CREATOR_ONLY,
	outgoingLossPercent = CREATOR_ONLY,
}

local eventNames: { [string]: RoleSet } = {
	[EventName.VoiceSetupFailed] = PLAYER_AND_CREATOR,
	[EventName.ReJoinedVoice] = PLAYER_AND_CREATOR,
	[EventName.ReJoinedVoiceV2] = PLAYER_AND_CREATOR,
	[EventName.ClientRetryJoin] = PLAYER_AND_CREATOR,
	[EventName.ClientRetryJoinWithConfig] = PLAYER_AND_CREATOR,
	[EventName.JoinedVoice] = CREATOR_ONLY,
	[EventName.JoinedVoiceV2] = CREATOR_ONLY,
	[EventName.VoiceChatSubscriptionInitialBatchEmpty] = CREATOR_ONLY,
	[EventName.VoiceMigration] = CREATOR_ONLY,
	[EventName.ACSCleanup] = CREATOR_ONLY,
	[EventName.VoiceChatPlayerMuteStatusChangedEvent] = CREATOR_ONLY,
	[EventName.VoiceChatPlayerMuteStateChangedClientToServer] = CREATOR_ONLY,
	[EventName.VoiceChatPlayerMuteStateChangedServerToClient] = CREATOR_ONLY,
}

local operationTypes: { [string]: RoleSet } = {
	[OperationType.ClientJoinOperation] = PLAYER_AND_CREATOR,
	[OperationType.ClientLeaveOperation] = PLAYER_AND_CREATOR,
	[OperationType.ClientMuteUnmuteOperation] = PLAYER_AND_CREATOR,
	[OperationType.ClientPeerLocalMuteUnmuteOperation] = PLAYER_AND_CREATOR,
	[OperationType.ConnectOperation] = CREATOR_ONLY,
}

local summarizedOperationTypes: { [string]: RoleSet } = {
	[OperationType.ClientLeaveOperation] = CREATOR_ONLY,
	[OperationType.ClientCullingOperation] = CREATOR_ONLY,
}

local SUMMARIZED_OPERATION_ORDER = { OperationType.ClientLeaveOperation, OperationType.ClientCullingOperation }

local function allows(lookup: { [string]: RoleSet }, role: string?, key: string?): boolean
	if role == nil or key == nil then
		return false
	end
	local roles = lookup[key]
	return roles ~= nil and roles[role] == true
end

local function canSeeStat(role: string?, key: string?): boolean
	if not shouldShowVoiceDebugRoleViews() then
		return false
	end
	return allows(statFields, role, key)
end

local function canSeeEvent(role: string?, name: string?): boolean
	if not shouldShowVoiceDebugRoleViews() then
		return false
	end
	return allows(eventNames, role, name)
end

local function canSeeOperation(role: string?, operationType: string?): boolean
	if not shouldShowVoiceDebugRoleViews() then
		return false
	end
	return allows(operationTypes, role, operationType)
end

local function canSeeOperationSummary(role: string?, operationType: string?): boolean
	if not shouldShowVoiceDebugRoleViews() then
		return false
	end
	return allows(summarizedOperationTypes, role, operationType)
end

local function filterStatKeys(role: string?, keys: { string }): { string }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	local filtered = {}
	for _, key in keys do
		if canSeeStat(role, key) then
			table.insert(filtered, key)
		end
	end
	return filtered
end

local function getStatFields(): { [string]: RoleSet }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	return statFields
end

local function getEventNames(): { [string]: RoleSet }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	return eventNames
end

local function getOperationTypes(): { [string]: RoleSet }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	return operationTypes
end

local function getSummarizedOperationTypes(): { [string]: RoleSet }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	return summarizedOperationTypes
end

local function getSummarizedOperationOrder(): { string }
	if not shouldShowVoiceDebugRoleViews() then
		return {}
	end
	return SUMMARIZED_OPERATION_ORDER
end

return {
	getStatFields = getStatFields,
	getEventNames = getEventNames,
	getOperationTypes = getOperationTypes,
	getSummarizedOperationTypes = getSummarizedOperationTypes,
	getSummarizedOperationOrder = getSummarizedOperationOrder,
	canSeeStat = canSeeStat,
	canSeeEvent = canSeeEvent,
	canSeeOperation = canSeeOperation,
	canSeeOperationSummary = canSeeOperationSummary,
	filterStatKeys = filterStatKeys,
}
