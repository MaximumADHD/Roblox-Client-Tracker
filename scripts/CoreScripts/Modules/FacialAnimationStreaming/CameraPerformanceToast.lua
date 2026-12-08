--!nonstrict
-- Decides whether to show the "camera is hurting performance" toast that
-- FaceAnimatorService requests via TrackerPrompt.LODCameraRecommendDisable.
-- The toast is held back until the session is old enough, and throttled per
-- device through a timestamp in AppStorageService.

local LOCAL_STORAGE_KEY_UX_CAMERA_PERFORMANCE_TIMESTAMP = "CameraPerformanceUXUnixTimestamp"

export type Dependencies = {
	AppStorageService: any,
	AnalyticsService: any,
	IXPServiceWrapper: any,
	TrackerMenu: any,
	TrackerPromptType: any,
	getLocalUserId: () -> number,
	getPlaceId: () -> number,
	ixpEnabled: () -> boolean,
	ixpLayerName: () -> string,
	sessionDelaySec: number,
	deviceDelaySec: number,
	sessionStartUnixTime: number,
	now: (() -> number)?,
	delay: ((number, () -> ()) -> ())?,
}

local CameraPerformanceToast = {}
CameraPerformanceToast.LOCAL_STORAGE_KEY = LOCAL_STORAGE_KEY_UX_CAMERA_PERFORMANCE_TIMESTAMP

function CameraPerformanceToast.new(deps: Dependencies)
	local now = deps.now or os.time
	local delay = deps.delay or task.delay
	local AppStorageService = deps.AppStorageService

	local function attemptToShow(isSkipSessionDurationCheck)
		if deps.ixpEnabled() then
			-- get ixp layer data
			local layerFetchSuccess, layerData = pcall(function()
				return deps.IXPServiceWrapper:GetLayerData(deps.ixpLayerName())
			end)

			-- bail if we aren't able to communicate with IXP service
			if not layerFetchSuccess then
				return
			end

			-- check if user is enrolled in experiment or not
			if not layerData then
				return
			end
			if not layerData.UXForCameraPerformanceEnabled then
				return
			end
		end

		-- check enougb time have passed since user joined DataModel instance
		local currentSessionDuration = now() - deps.sessionStartUnixTime
		if (not isSkipSessionDurationCheck) and currentSessionDuration < deps.sessionDelaySec then
			delay(deps.sessionDelaySec - currentSessionDuration, function()
				attemptToShow(true)
			end)
			return
		end

		-- check enough time have passed in local storage
		local lastShownTimestamp = 0
		local success, value = pcall(function()
			return AppStorageService:GetItem(LOCAL_STORAGE_KEY_UX_CAMERA_PERFORMANCE_TIMESTAMP)
		end)
		if success then
			lastShownTimestamp = tonumber(value)
		else
			return
		end
		if now() - lastShownTimestamp < deps.deviceDelaySec then
			return
		end

		pcall(function()
			AppStorageService:SetItem(LOCAL_STORAGE_KEY_UX_CAMERA_PERFORMANCE_TIMESTAMP, tostring(lastShownTimestamp))
			AppStorageService:Flush()

			deps.TrackerMenu:showPrompt(deps.TrackerPromptType.LODCameraRecommendDisable)

			-- add analytics
			deps.AnalyticsService:SendEventDeferred("client", "avatarChat", "UXForCameraPerformanceShown", {
				userId = deps.getLocalUserId(),
				pid = tostring(deps.getPlaceId()),
			})
		end)
	end

	return {
		attemptToShow = function()
			attemptToShow(false)
		end,
	}
end

return CameraPerformanceToast
