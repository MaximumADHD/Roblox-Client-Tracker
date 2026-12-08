--!nonstrict
-- Same behavior as CoreScripts/FacialAnimationStreaming, with its logic moved into the
-- injectable, unit-tested modules in Modules/FacialAnimationStreaming. StarterScript
-- loads this script instead of the legacy one when
-- FFlagFacialAnimationStreamingUseExtractedModules is on. The legacy script is deleted
-- when that flag is cleaned up.

local AnalyticsService = game:GetService("RbxAnalyticsService")
local AppStorageService = game:GetService("AppStorageService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")

local RobloxGui = CoreGui.RobloxGui

local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper

local log = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)

local CallProtocol = require(CorePackages.Workspace.Packages.CallProtocol).CallProtocol.default

local FFlagFaceAnimatorNotifyLODRecommendCameraInputDisable =
	game:GetEngineFeature("FaceAnimatorNotifyLODRecommendCameraInputDisable")
local FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C =
	require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)
local GetFFlagAvatarChatServiceEnabled =
	require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagAvatarChatServiceEnabled
local AvatarChatService = if GetFFlagAvatarChatServiceEnabled() then game:GetService("AvatarChatService") else nil
local FaceAnimatorService = game:GetService("FaceAnimatorService")
local FFlagUXForCameraPerformanceEnabled = require(RobloxGui.Modules.Flags.FFlagUXForCameraPerformanceEnabled)
local FFlagDisableCameraOnLowspecAndroidCalls = require(RobloxGui.Modules.Flags.FFlagDisableCameraOnLowspecAndroidCalls)

local FIntUXForCameraPerformanceSessionDelay = require(RobloxGui.Modules.Flags.FIntUXForCameraPerformanceSessionDelay) -- in seconds
local FIntUXForCameraPerformanceDeviceDelay = require(RobloxGui.Modules.Flags.FIntUXForCameraPerformanceDeviceDelay) -- in seconds
local GetFFlagUXForCameraPerformanceIXPEnabled =
	require(RobloxGui.Modules.Flags.GetFFlagUXForCameraPerformanceIXPEnabled)
local GetFStringUXForCameraPerformanceIXPLayerName =
	require(RobloxGui.Modules.Flags.GetFStringUXForCameraPerformanceIXPLayerName)

local isCamEnabledForUserAndPlace = function()
	return true
end

if FFlagDisableCameraOnLowspecAndroidCalls then
	isCamEnabledForUserAndPlace = require(RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace)
end

local heartbeatStats = require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingHeartbeatStats)

if not FaceAnimatorService or not AvatarChatService then
	return
end

FaceAnimatorService.FlipHeadOrientation = true

local EmoteHelper = require(RobloxGui.Modules.Emote.EmoteHelper)
local TrackerMenu = require(RobloxGui.Modules.Tracker.TrackerMenu)
local TrackerPromptType = require(RobloxGui.Modules.Tracker.TrackerPromptType)
local VoiceChatServiceManager = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local FacialAnimationStreamingPlayerTracker =
	require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingPlayerTracker)
local CameraPerformanceToast = require(RobloxGui.Modules.FacialAnimationStreaming.CameraPerformanceToast)
local Decisions = require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingDecisions)

local facialAnimationStreamingInited = false

local playerJoinUnixTime = os.time()

local trackerErrorConnection = nil
local trackerPromptConnection = nil
local voiceChatMuteConnection = nil

local audioAnimationToggledConnection = nil
local videoAnimationToggledConnection = nil

local playerTracker = FacialAnimationStreamingPlayerTracker.new({
	Players = Players,
	FaceAnimatorService = FaceAnimatorService,
	EmoteHelper = EmoteHelper,
	VoiceChatServiceManager = VoiceChatServiceManager,
	log = log,
})

local function playerTrace(message, player)
	local userId = ""
	local userName = ""
	if player then
		if player.UserId then
			userId = tostring(player.UserId)
		end
		if player.Name then
			userName = player.Name
		end
	end
	log:trace(string.format("%s {id: %s, name: %s}.", message, userId, userName))
end

local getPlayerFaceControls = playerTracker.getPlayerFaceControls
local playerUpdate = playerTracker.playerUpdate
local toggleMute = playerTracker.toggleMute
local updateStreamTrackStatus = playerTracker.updateStreamTrackStatus

local function JoinAllExistingPlayers()
	playerTracker.joinAllExistingPlayers()
end

local function ConnectStateChangeCallback()
	local VoiceChatService = VoiceChatServiceManager:getService()

	local localPlayerId = Players.LocalPlayer.UserId
	VoiceChatServiceManager.participantsUpdate.Event:Connect(function(participants)
		for userId, state in pairs(participants) do
			local userIdAsNumber = tonumber(userId)
			if userIdAsNumber ~= localPlayerId then
				toggleMute(userIdAsNumber, state.isMutedLocally)
			end
		end
	end)

	if VoiceChatService then
		VoiceChatService.ParticipantsStateChanged:Connect(function(participantsLeft, participantsJoined, statesUpdated)
			for _, userId in ipairs(participantsLeft) do
				local player = Players:GetPlayerByUserId(userId)
				if player then
					playerTrace("Player leaving chat", player)

					playerUpdate(player)
				end
			end
			for _, userId in ipairs(participantsJoined) do
				local player = Players:GetPlayerByUserId(userId)
				if player then
					playerTrace("Player joining chat", player)

					playerUpdate(player)
				end
			end
		end)
	else
		-- This will happen if mic permissions were denied.
		log:trace("Could not find VoiceChatService")
	end
end

local cameraPerformanceToast = CameraPerformanceToast.new({
	AppStorageService = AppStorageService,
	AnalyticsService = AnalyticsService,
	IXPServiceWrapper = IXPServiceWrapper,
	TrackerMenu = TrackerMenu,
	TrackerPromptType = TrackerPromptType,
	getLocalUserId = function()
		return Players.LocalPlayer.UserId
	end,
	-- Read when the toast is shown, not at load: PlaceId can still be 0 while the join finishes.
	getPlaceId = function()
		return game.PlaceId
	end,
	ixpEnabled = GetFFlagUXForCameraPerformanceIXPEnabled,
	ixpLayerName = GetFStringUXForCameraPerformanceIXPLayerName,
	sessionDelaySec = FIntUXForCameraPerformanceSessionDelay,
	deviceDelaySec = FIntUXForCameraPerformanceDeviceDelay,
	sessionStartUnixTime = playerJoinUnixTime,
})

local function AttemptToShowCameraPerformanceToast()
	cameraPerformanceToast.attemptToShow()
end

-- NOTE: The connection of players to the facial animation system needs to be deferred until mic permissions are
-- completed. There is an issue where only one outstanding permissions request can happen at a time. This is a limitation of
-- the MessageBus system and the implementation of permissions protocol.
-- Currently, VoiceChatServiceManager::asyncInit will initiate a microphone permission request, then, when the camera is
-- opened for connecting the local player, another permissions request will be initiated - internally within the library. If
-- we don't wait for the mic permission to complete before connecting the local player, then both permission requests fail.
-- See JIRA task: https://jira.rbx.com/browse/LUAFDN-1092
--
function InitializeVoiceChat()
	local onCompletion = function()
		ConnectStateChangeCallback()
	end

	if VoiceChatServiceManager then
		VoiceChatServiceManager:asyncInit()
			:catch(function(error)
				log:trace("VoiceChat:asyncInit failed (possibly denied mic permission)")
			end)
			:finally(onCompletion)

		-- Sync VoiceChat mute status with FaceAnimatorService.AudioAnimationEnabled
		voiceChatMuteConnection = VoiceChatServiceManager.muteChanged.Event:connect(function(muted)
			local requireFaceControls = FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
			local hasFaceControls = getPlayerFaceControls(Players.LocalPlayer) ~= nil
			log:trace(
				"Syncing audio processing with VoiceChat mute changed: muted="
					.. tostring(muted)
					.. " hasFaceControls="
					.. tostring(hasFaceControls)
			)
			FaceAnimatorService.AudioAnimationEnabled =
				Decisions.shouldEnableAudioAnimation(not muted, hasFaceControls, requireFaceControls)
		end)

		-- Initially set audio enable to false until VoiceChat mic is enabled
		local initialMicOn = false
		if VoiceChatServiceManager.localMuted ~= nil then
			log:trace(
				"Syncing audio processing with VoiceChat mute status: muted="
					.. tostring(VoiceChatServiceManager.localMuted)
			)
			initialMicOn = not VoiceChatServiceManager.localMuted
		end
		local hasFaceControls = getPlayerFaceControls(Players.LocalPlayer) ~= nil
		log:trace("Syncing audio processing with Dynamic Head status: hasFaceControls=" .. tostring(hasFaceControls))
		FaceAnimatorService.AudioAnimationEnabled = Decisions.shouldEnableAudioAnimation(
			initialMicOn,
			hasFaceControls,
			FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
		)
	else
		onCompletion()
	end
end

function CleanupVoiceChat()
	if voiceChatMuteConnection then
		voiceChatMuteConnection:Disconnect()
		voiceChatMuteConnection = nil
	end
end

function InitializeFacialAnimationStreaming(settings)
	if facialAnimationStreamingInited then
		return
	end

	facialAnimationStreamingInited = true

	-- Handle TrackerErrors
	trackerErrorConnection = FaceAnimatorService.TrackerError:Connect(function(error)
		playerTrace(string.format("TrackerError: %s", tostring(error)), nil)
		TrackerMenu:showPrompt(Decisions.getTrackerErrorPrompt(error, TrackerPromptType))
	end)

	if FFlagDisableCameraOnLowspecAndroidCalls and not isCamEnabledForUserAndPlace() then
		log:trace("Camera is disabled for user and place")
		return
	end

	if GetFFlagAvatarChatServiceEnabled() then
		FaceAnimatorService:Init(
			AvatarChatService:IsEnabled(settings, Enum.AvatarChatServiceFeature.UserVideo),
			AvatarChatService:IsEnabled(settings, Enum.AvatarChatServiceFeature.UserAudio)
		)
	end

	if FFlagFaceAnimatorNotifyLODRecommendCameraInputDisable then
		-- Handle prompts from FaceAnimatorService
		trackerPromptConnection = FaceAnimatorService.TrackerPrompt:Connect(function(prompt)
			playerTrace(string.format("TrackerPrompt: %s", tostring(prompt)), nil)
			if prompt == (Enum :: any).TrackerPromptEvent.LODCameraRecommendDisable then
				if FFlagUXForCameraPerformanceEnabled then
					AttemptToShowCameraPerformanceToast()
				else
					TrackerMenu:showPrompt(TrackerPromptType.LODCameraRecommendDisable)
				end
			end
			-- TODO: Do we want to enable some idle cycle on the non-a2c inputs?
		end)
	end

	CallProtocol:getCallState():andThen(function(params)
		if not facialAnimationStreamingInited then
			return
		end

		FaceAnimatorService.VideoAnimationEnabled = Decisions.getInitialVideoEnabled(params)

		InitializeVoiceChat()
		-- we want to let eligible players join with FAS regardless of their voice status
		-- therefore we can add players and connect their audio/video states without waiting for VCSM
		JoinAllExistingPlayers()
		heartbeatStats.Initialize()
	end)
end

function CleanupFacialAnimationStreaming()
	if not facialAnimationStreamingInited then
		return
	end

	facialAnimationStreamingInited = false

	CleanupVoiceChat()
	heartbeatStats.Cleanup()

	playerTracker.leaveAllPlayers()

	if trackerErrorConnection then
		trackerErrorConnection:Disconnect()
		trackerErrorConnection = nil
	end

	if audioAnimationToggledConnection then
		audioAnimationToggledConnection:Disconnect()
		audioAnimationToggledConnection = nil
	end
	if videoAnimationToggledConnection then
		videoAnimationToggledConnection:Disconnect()
		videoAnimationToggledConnection = nil
	end

	if FFlagFaceAnimatorNotifyLODRecommendCameraInputDisable then
		if trackerPromptConnection then
			trackerPromptConnection:Disconnect()
			trackerPromptConnection = nil
		end
	end
end

-- Init with service state
local function updateWithServiceState(settings)
	log:trace(string.format("[updateWithServiceState] state: %s", tostring(settings)))

	if GetFFlagAvatarChatServiceEnabled() then
		if Decisions.isStreamingEligible(AvatarChatService, settings) then
			InitializeFacialAnimationStreaming(settings)
		else
			CleanupFacialAnimationStreaming()
		end
	else
		-- this is currently death code
		CleanupFacialAnimationStreaming()
	end
end

audioAnimationToggledConnection = FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled")
	:Connect(function()
		updateStreamTrackStatus()
	end)
videoAnimationToggledConnection = FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled")
	:Connect(function()
		updateStreamTrackStatus()
	end)

-- Listen for service state
if GetFFlagAvatarChatServiceEnabled() then
	if AvatarChatService.ClientFeaturesInitialized then
		updateWithServiceState(AvatarChatService.ClientFeatures)
	else
		local clientFeaturesChangedListener
		clientFeaturesChangedListener = AvatarChatService:GetPropertyChangedSignal("ClientFeatures"):Connect(function()
			updateWithServiceState(AvatarChatService.ClientFeatures)
			clientFeaturesChangedListener:Disconnect()
		end)
	end
end
