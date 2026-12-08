--!strict
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local QualityRating = RoleConstants.QualityRating
local CandidatePath = RoleConstants.CandidatePath

local LOSS_FIELDS: { [string]: boolean } = {
	incomingLossPercent = true,
	outgoingLossPercent = true,
}

export type QualityStats = {
	rttMs: number?,
	incomingLossPercent: number?,
	incomingJitterMs: number?,
	outgoingLossPercent: number?,
	outgoingJitterMs: number?,
}

export type OperationEntry = {
	operationType: string?,
	timestampSeconds: number?,
}

local function severityForQuality(key: string, value: number?): string?
	if LOSS_FIELDS[key] and type(value) == "number" and value >= RoleConstants.POOR_LOSS_PERCENT then
		return "error"
	end
	return VoiceDebugFieldMeta.getFieldSeverity(key, value)
end

local function rateConnectionQuality(stats: QualityStats): string?
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	local values: { [string]: number? } = {
		rttMs = stats.rttMs,
		incomingLossPercent = stats.incomingLossPercent,
		incomingJitterMs = stats.incomingJitterMs,
		outgoingLossPercent = stats.outgoingLossPercent,
		outgoingJitterMs = stats.outgoingJitterMs,
	}
	local hasSeverity = false
	local hasWarn = false
	for _, key in RoleConstants.QUALITY_FIELD_KEYS do
		local severity = severityForQuality(key, values[key])
		if severity == "error" then
			return QualityRating.Poor
		elseif severity == "warn" then
			hasWarn = true
		end
		if severity ~= nil then
			hasSeverity = true
		end
	end
	if hasWarn then
		return QualityRating.Fair
	end
	if hasSeverity then
		return QualityRating.Good
	end
	return nil
end

local function connectionStateFromIce(publishState: string?, subscribeState: string?): string?
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	local worst: string? = nil
	for _, iceState in { publishState, subscribeState } do
		local mapped = iceState and RoleConstants.ICE_CONNECTION_STATE_MAPPING[iceState]
		if mapped then
			if
				worst == nil
				or RoleConstants.CONNECTION_STATE_RANK[mapped] > RoleConstants.CONNECTION_STATE_RANK[worst]
			then
				worst = mapped
			end
		end
	end
	return worst
end

local function candidatePathFromPair(localType: string?, remoteType: string?): string?
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	local hasLocal = localType ~= nil and localType ~= ""
	local hasRemote = remoteType ~= nil and remoteType ~= ""
	if not hasLocal and not hasRemote then
		return nil
	end
	if localType == RoleConstants.RELAY_CANDIDATE_TYPE or remoteType == RoleConstants.RELAY_CANDIDATE_TYPE then
		return CandidatePath.Relayed
	end
	if not hasLocal or not hasRemote then
		return nil
	end
	return CandidatePath.Direct
end

export type OperationSummary = {
	count: number,
	perMinute: number,
}

local function summarizeOperations(
	operations: { OperationEntry },
	operationType: string,
	nowSeconds: number?
): OperationSummary
	if not shouldShowVoiceDebugRoleViews() then
		return { count = 0, perMinute = 0 }
	end
	local latestSeconds: number? = nil
	local earliestSeconds: number? = nil
	for _, entry in operations do
		local seconds = entry.timestampSeconds
		if type(seconds) == "number" then
			if latestSeconds == nil or seconds > latestSeconds then
				latestSeconds = seconds
			end
			if earliestSeconds == nil or seconds < earliestSeconds then
				earliestSeconds = seconds
			end
		end
	end
	local windowEndSeconds = nowSeconds or latestSeconds

	local count = 0
	local windowCount = 0
	for _, entry in operations do
		if entry.operationType == operationType then
			count += 1
			local seconds = entry.timestampSeconds
			if
				windowEndSeconds ~= nil
				and type(seconds) == "number"
				and seconds >= windowEndSeconds - RoleConstants.OPERATION_RATE_WINDOW_SECONDS
			then
				windowCount += 1
			end
		end
	end

	local coveredSeconds = RoleConstants.OPERATION_RATE_WINDOW_SECONDS
	if windowEndSeconds ~= nil and earliestSeconds ~= nil then
		coveredSeconds = math.clamp(
			windowEndSeconds - earliestSeconds,
			RoleConstants.SECONDS_PER_MINUTE,
			RoleConstants.OPERATION_RATE_WINDOW_SECONDS
		)
	end
	return {
		count = count,
		perMinute = windowCount / (coveredSeconds / RoleConstants.SECONDS_PER_MINUTE),
	}
end

return {
	rateConnectionQuality = rateConnectionQuality,
	connectionStateFromIce = connectionStateFromIce,
	candidatePathFromPair = candidatePathFromPair,
	summarizeOperations = summarizeOperations,
}
