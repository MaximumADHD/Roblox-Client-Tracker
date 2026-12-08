--!nonstrict
-- Owns the per-player TrackerStreamAnimation lifecycle for facial animation
-- streaming: attaching a stream track to each joined player's Animator,
-- pausing it while emotes play, tearing it down on respawn/leave, and
-- keeping the local player's A2C (audio-to-animation) state in sync with
-- whether their character has FaceControls.
--
-- Dependencies are injected so the logic can be exercised without a live
-- DataModel; `FacialAnimationStreaming.lua` passes the real services.

local FFlagLoadStreamAnimationReplaceErrorsWithTelemetry =
	game:GetEngineFeature("LoadStreamAnimationReplaceErrorsWithTelemetryFeature")
local Flags = script.Parent.Parent.Flags
local FFlagFacialAnimationStreamingClearTrackImprovementsV2 =
	require(Flags.FFlagFacialAnimationStreamingClearTrackImprovementsV2)
local FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving =
	require(Flags.FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving)
local FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator =
	require(Flags.FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator)
local FFlagStopStreamTrackOnDeath = require(Flags.FFlagStopStreamTrackOnDeath)
local FFlagFacialAnimationStreamingClearAllConnectionsFix2 =
	require(Flags.FFlagFacialAnimationStreamingClearAllConnectionsFix2)
local FFlagFacialAnimationStreamingClearCharacterConnections =
	require(Flags.FFlagFacialAnimationStreamingClearCharacterConnections)
local FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C =
	require(Flags.FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)

export type Dependencies = {
	Players: any,
	FaceAnimatorService: any,
	EmoteHelper: any,
	VoiceChatServiceManager: any?,
	log: any,
	wait: ((number) -> ())?,
	createStreamAnimation: (() -> any)?,
}

local Connections = {
	CharacterAdded = "CharacterAdded",
	CharacterRemoving = "CharacterRemoving",
	CharacterDescendantAdded = "CharacterDescendantAdded",
	CharacterDescendantRemoving = "CharacterDescendantRemoving",
	AnimatorDataModelReady = "AnimatorDataModelReady",
	PlayerEmoted = "PlayerEmoted",
	PlayerChatted = "PlayerChatted",
	EmoteFinished = "EmoteFinished",
	PlayerDied = "PlayerDied",
}

-- Connections bound to one character's instances. They are released on
-- CharacterRemoving so a character that is removed but not destroyed keeps no
-- listeners; the player-level connections stay so the next character is set up.
local CharacterConnections = {
	Connections.CharacterDescendantAdded,
	Connections.CharacterDescendantRemoving,
	Connections.AnimatorDataModelReady,
	Connections.PlayerEmoted,
	Connections.EmoteFinished,
	Connections.PlayerDied,
}

local clearAllConnectionsFixEnabled = FFlagFacialAnimationStreamingClearAllConnectionsFix2
	or FFlagFacialAnimationStreamingClearCharacterConnections

local FacialAnimationStreamingPlayerTracker = {}
FacialAnimationStreamingPlayerTracker.Connections = Connections

function FacialAnimationStreamingPlayerTracker.new(deps: Dependencies)
	local Players = deps.Players
	local FaceAnimatorService = deps.FaceAnimatorService
	local EmoteHelper = deps.EmoteHelper
	local VoiceChatServiceManager = deps.VoiceChatServiceManager
	local log = deps.log
	local waitFn = deps.wait or wait
	local createStreamAnimation = deps.createStreamAnimation
		or function()
			return Instance.new("TrackerStreamAnimation")
		end

	-- A list of players joined Game
	local playerJoinedGame = {}

	local playerAnimations = {}
	local playerConnections = {}
	local playerAnimators = {}
	local playerFaceControls = {}
	-- The character model each player's character-scoped connections are bound to.
	local playerCharacters = {}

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

	local function clearConnection(player, connectionType)
		if playerConnections[player.UserId] and playerConnections[player.UserId][connectionType] then
			playerConnections[player.UserId][connectionType]:Disconnect()
			playerConnections[player.UserId][connectionType] = nil
		end
	end

	local function clearAllConnections(player)
		if clearAllConnectionsFixEnabled then
			for _, connectionType in pairs(Connections) do
				clearConnection(player, connectionType)
			end
		else
			for _, connectionType in ipairs(Connections) do
				clearConnection(player, connectionType)
			end
		end

		playerConnections[player.UserId] = {}
	end

	local function clearCharacterAnimations(player)
		playerTrace("clearCharacterAnimations", player)
		if playerAnimations[player.UserId] then
			if FFlagFacialAnimationStreamingClearTrackImprovementsV2 then
				if playerAnimations[player.UserId].animationTrack then
					playerAnimations[player.UserId].animationTrack:Stop(0.0)
					playerAnimations[player.UserId].animationTrack = nil
				end
				if playerAnimations[player.UserId].animation then
					playerAnimations[player.UserId].animation = nil
				end
			else
				if playerAnimations[player.UserId].animation then
					playerAnimations[player.UserId].animation:Destroy()
					playerAnimations[player.UserId].animation = nil
				end
				if playerAnimations[player.UserId].animationTrack then
					playerAnimations[player.UserId].animationTrack:Stop(0)
					playerAnimations[player.UserId].animationTrack:Destroy()
					playerAnimations[player.UserId].animationTrack = nil
				end
			end

			playerAnimations[player.UserId] = nil
		end
	end

	local function getPlayerFaceControls(player)
		if player and player.Character then
			return player.Character:FindFirstChildWhichIsA("FaceControls", true)
		end

		return nil
	end

	local function getPlayerHumanoid(player)
		if player.Character then
			return player.Character:FindFirstChildOfClass("Humanoid")
		end

		return nil
	end

	local function getPlayerAnimator(player)
		local humanoid = getPlayerHumanoid(player)
		if humanoid then
			return humanoid:FindFirstChildOfClass("Animator")
		end

		return nil
	end

	local function pauseStreamingAnimationForPlayer(player)
		if playerAnimations[player.UserId] and playerAnimations[player.UserId].animationTrack then
			playerTrace("Pausing facial streaming animations...", player)
			-- We use `AdjustWeight(0.1)` instead of `Stop()`
			-- This is because we need to keep the stream animation running not to stop the camera.
			-- Please also notice that `AdjustWeight(0.0)` also won't work,
			-- since the Animator will stop the track anyway.
			playerAnimations[player.UserId].animationTrack:AdjustWeight(0.1, 0.5)
		end
	end

	local function resumeStreamingAnimationForPlayer(player)
		if playerAnimations[player.UserId] and playerAnimations[player.UserId].animationTrack then
			playerTrace("Resuming facial streaming animations...", player)
			playerAnimations[player.UserId].animationTrack:AdjustWeight(1.0, 0.5)
		end
	end

	local function updateStreamTrackStatus()
		local localPlayer = Players.LocalPlayer
		if not localPlayer then
			return
		end

		local shouldPlayStreamTrack = FaceAnimatorService.AudioAnimationEnabled
			or FaceAnimatorService.VideoAnimationEnabled
		if shouldPlayStreamTrack then
			resumeStreamingAnimationForPlayer(localPlayer)
		else
			pauseStreamingAnimationForPlayer(localPlayer)
		end
	end

	local function handleEmote(player, emoteTrack, isChatTriggered)
		playerTrace(string.format("handleEmote {isChatTriggered:%s}", tostring(isChatTriggered)), player)
		if emoteTrack then
			-- clear any previous waiting connections
			clearConnection(player, Connections.EmoteFinished)

			-- pause streaming animations
			pauseStreamingAnimationForPlayer(player)

			-- wait for the emote to finish
			playerConnections[player.UserId][Connections.EmoteFinished] = EmoteHelper.createEmoteFinishEvent(
				player,
				emoteTrack,
				isChatTriggered
			)
				:Connect(function()
					-- clear observer
					clearConnection(player, Connections.EmoteFinished)
					-- resume streaming animations
					--shouldPlayStreamTrack check here so it does not increase the weight of the stream track if mic/ cam not on and so then idle anims work after emote played
					local shouldPlayStreamTrack = FaceAnimatorService.AudioAnimationEnabled
						or FaceAnimatorService.VideoAnimationEnabled
					if shouldPlayStreamTrack then
						resumeStreamingAnimationForPlayer(player)
					else
						pauseStreamingAnimationForPlayer(player)
					end
				end)
		end
	end

	local function onPlayerChatted(player, msg)
		local humanoid = getPlayerHumanoid(player)
		if humanoid then
			local emote = nil
			if string.sub(msg, 1, 3) == "/e " then
				emote = string.sub(msg, 4)
			elseif string.sub(msg, 1, 7) == "/emote " then
				emote = string.sub(msg, 8)
			end

			-- Check it's a valid Emote
			-- Only certain words are valid as Chat Emotes
			if emote and EmoteHelper.LegacyDefaultEmotes[emote] then
				-- Add a delay to account for fade time of animations
				waitFn(EmoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME)
				local emoteTrack = EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(player)
				if emoteTrack then
					handleEmote(player, emoteTrack, true)
				end
			end
		end
	end

	local function onAnimatorAdded(player, animator)
		if not animator then
			return
		end

		if not animator.Parent or not animator.Parent:IsA("Humanoid") then
			return
		end

		if playerAnimations[player.UserId] then
			playerTrace("onAnimatorAdded already done; skipping", player)
			return
		end

		-- clear any previous waiting connection
		clearConnection(player, Connections.AnimatorDataModelReady)

		-- prepare function for setting up the animator
		local setupAnimator = function()
			local playerAnimation = {}
			playerAnimation.animation = createStreamAnimation()
			if game:GetEngineFeature("UseNewLoadStreamAnimationAPI") then
				playerAnimation.animationTrack = animator:LoadStreamAnimationV2(playerAnimation.animation, player)
			else
				playerAnimation.animationTrack = animator:LoadStreamAnimation(playerAnimation.animation)
			end

			if FFlagLoadStreamAnimationReplaceErrorsWithTelemetry then
				if not playerAnimation.animationTrack then
					return
				end
			end

			playerAnimation.animationTrack.Priority = Enum.AnimationPriority.Idle
			playerAnimation.animationTrack:Play(0.1, 1)

			playerAnimations[player.UserId] = playerAnimation
			local shouldPlayStreamTrack = FaceAnimatorService.AudioAnimationEnabled
				or FaceAnimatorService.VideoAnimationEnabled
			if player == Players.LocalPlayer and not shouldPlayStreamTrack then
				pauseStreamingAnimationForPlayer(player)
			end

			if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving then
				-- set animator
				playerAnimators[player.UserId] = animator
			end
		end

		-- check if data model is ready for this animator
		if animator:IsDescendantOf(game) then
			setupAnimator()
		else
			-- animator's DataModel is not ready yet
			-- we listen for changes in the ancestry
			playerConnections[player.UserId][Connections.AnimatorDataModelReady] = animator.AncestryChanged:Connect(
				function(child, parent)
					-- check if data model is ready
					if animator:IsDescendantOf(game) then
						-- stop listening for changes in the ancestry
						clearConnection(player, Connections.AnimatorDataModelReady)
						setupAnimator()
					end
				end
			)
		end
	end

	local function onHumanoidAdded(player, humanoid)
		if not humanoid then
			return
		end

		-- start listening for emotes
		clearConnection(player, Connections.PlayerEmoted)
		playerConnections[player.UserId][Connections.PlayerEmoted] = humanoid.EmoteTriggered:Connect(
			function(emoteSuccess, emoteTrack)
				if emoteSuccess then
					handleEmote(player, emoteTrack, false)
				end
			end
		)

		if FFlagStopStreamTrackOnDeath then
			-- listen for when player dies
			clearConnection(player, Connections.PlayerDied)
			playerConnections[player.UserId][Connections.PlayerDied] = humanoid.Died:Connect(function()
				clearCharacterAnimations(player)
			end)
		end
	end

	local function onFaceControlsAdded(player, faceControls)
		assert(FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)

		-- only process local player
		if player ~= Players.LocalPlayer then
			return
		end

		-- return if we already registered this face controls
		if playerFaceControls[player.UserId] ~= nil and faceControls == playerFaceControls[player.UserId] then
			return
		end

		-- update face controls registry
		playerFaceControls[player.UserId] = faceControls

		if playerFaceControls[player.UserId] then
			-- if FaceControls is found, enable A2C (only if mic is on)
			local isMicOn = VoiceChatServiceManager and VoiceChatServiceManager.localMuted == false
			if isMicOn then
				playerTrace("FaceControls found -> enabling A2C (Mic is ON)...", player)
				FaceAnimatorService.AudioAnimationEnabled = true
			else
				playerTrace("FaceControls found -> won't enable A2C (Mic is MUTED)...", player)
			end
		else
			if FaceAnimatorService.AudioAnimationEnabled then
				playerTrace("FaceControls NOT found -> disabling A2C...", player)
				-- if FaceControls is NOT found, disable A2C
				FaceAnimatorService.AudioAnimationEnabled = false
			else
				playerTrace("FaceControls NOT found -> won't disable A2C (already is disabled)...", player)
			end
		end
	end

	local function onCharacterDescendantAdded(player, descendant)
		if descendant:IsDescendantOf(game) then
			if descendant:IsA("Animator") then
				onAnimatorAdded(player, descendant)
			elseif descendant:IsA("Humanoid") then
				onHumanoidAdded(player, descendant)
			elseif
				FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
				and descendant:IsA("MeshPart")
				and descendant.Name == "Head"
			then
				onFaceControlsAdded(player, getPlayerFaceControls(player))
			elseif FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C and descendant:IsA("FaceControls") then
				onFaceControlsAdded(player, descendant)
			end
		end
	end

	local function onCharacterDescendantRemoving(player, descendant)
		if descendant:IsA("Animator") then
			if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving then
				if descendant == playerAnimators[player.UserId] then
					clearConnection(player, Connections.AnimatorDataModelReady)
					clearCharacterAnimations(player)
					playerAnimators[player.UserId] = nil

					-- check for any remaining animator in the hierarchy
					if FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator then
						local animator = getPlayerAnimator(player)
						if animator then
							onAnimatorAdded(player, animator)
						end
					end
				end
			else
				clearConnection(player, Connections.AnimatorDataModelReady)
				clearCharacterAnimations(player)
			end
		elseif descendant:IsA("Humanoid") then
			clearConnection(player, Connections.PlayerEmoted)
			if FFlagStopStreamTrackOnDeath then
				clearConnection(player, Connections.PlayerDied)
			end
		elseif
			FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
			and ((descendant:IsA("MeshPart") and descendant.Name == "Head") or descendant:IsA("FaceControls"))
		then
			onFaceControlsAdded(player, getPlayerFaceControls(player))
		end
	end

	local function onCharacterAdded(player, character)
		playerTrace("Player character added", player)

		if FFlagFacialAnimationStreamingClearCharacterConnections then
			playerCharacters[player.UserId] = character
		end

		-- clear previous connections
		clearConnection(player, Connections.CharacterDescendantAdded)
		clearConnection(player, Connections.CharacterDescendantRemoving)

		-- listen for descendants of the character
		playerConnections[player.UserId][Connections.CharacterDescendantAdded] = character.DescendantAdded:Connect(
			function(descendant)
				onCharacterDescendantAdded(player, descendant)
			end
		)
		playerConnections[player.UserId][Connections.CharacterDescendantRemoving] = character.DescendantRemoving:Connect(
			function(descendant)
				onCharacterDescendantRemoving(player, descendant)
			end
		)

		if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C then
			onFaceControlsAdded(player, getPlayerFaceControls(player))
		end
		-- check if we have the humanoid ready to observe emotes
		onHumanoidAdded(player, getPlayerHumanoid(player))
		-- check if we have the animator ready to animate character
		onAnimatorAdded(player, getPlayerAnimator(player))
	end

	local function onCharacterRemoving(player, character)
		playerTrace("Player character removing", player)

		-- clear previous connections
		if FFlagFacialAnimationStreamingClearCharacterConnections then
			-- A removal for a model other than the one the connections are bound to
			-- is stale; handling it would tear down the current character's setup.
			local boundCharacter = playerCharacters[player.UserId]
			if boundCharacter ~= nil and character ~= boundCharacter then
				playerTrace("Ignoring removal of a character that is no longer bound", player)
				return
			end
			playerCharacters[player.UserId] = nil

			for _, connectionType in CharacterConnections do
				clearConnection(player, connectionType)
			end
		elseif FFlagFacialAnimationStreamingClearAllConnectionsFix2 then
			clearConnection(player, Connections.CharacterDescendantAdded)
			clearConnection(player, Connections.CharacterDescendantRemoving)
		else
			clearAllConnections(player)
		end

		clearCharacterAnimations(player)
	end

	local function playerUpdate(player)
		playerTrace("Player update", player)

		-- Setup the player animation
		local setupPlayer = playerJoinedGame[player.UserId]

		if clearAllConnectionsFixEnabled then
			if setupPlayer and playerAnimations[player.UserId] then
				playerTrace("Player already setup", player)
				return
			end
		end

		clearAllConnections(player)

		if setupPlayer then
			if not clearAllConnectionsFixEnabled then
				if playerAnimations[player.UserId] then
					playerTrace("Player already setup", player)
					return
				end
			end
			playerTrace("Player update - joined", player)

			if player.Character then
				onCharacterAdded(player, player.Character)
			end

			playerConnections[player.UserId][Connections.CharacterAdded] = player.CharacterAdded:Connect(
				function(character)
					onCharacterAdded(player, character)
				end
			)
			playerConnections[player.UserId][Connections.CharacterRemoving] = player.CharacterRemoving:Connect(
				function(character)
					onCharacterRemoving(player, character)
				end
			)
			playerConnections[player.UserId][Connections.PlayerChatted] = player.Chatted:Connect(function(msg)
				onPlayerChatted(player, msg)
			end)
		else -- Player left game/chat
			playerTrace("Player update - left", player)
			clearCharacterAnimations(player)

			if FFlagFacialAnimationStreamingClearCharacterConnections then
				-- drop every per-player entry so a departed player keeps no references
				playerConnections[player.UserId] = nil
				playerAnimators[player.UserId] = nil
				playerFaceControls[player.UserId] = nil
				playerCharacters[player.UserId] = nil
			end
		end
	end

	local function toggleMute(userId, muted)
		if playerAnimations[userId] and playerAnimations[userId].animationTrack then
			playerAnimations[userId].animationTrack:TogglePause(muted)
		end
	end

	local tracker = {}

	function tracker.setPlayerJoinedGame(player, joined: boolean)
		playerJoinedGame[player.UserId] = if joined then true else nil
		playerUpdate(player)
	end

	function tracker.joinAllExistingPlayers()
		for _, player in ipairs(Players:GetPlayers()) do
			tracker.setPlayerJoinedGame(player, true)
		end

		Players.PlayerRemoving:Connect(function(player)
			playerTrace("Player leaving game", player)
			tracker.setPlayerJoinedGame(player, false)
		end)

		Players.PlayerAdded:Connect(function(player)
			playerTrace("Player joining game", player)
			tracker.setPlayerJoinedGame(player, true)
		end)
	end

	function tracker.leaveAllPlayers()
		for _, player in ipairs(Players:GetPlayers()) do
			tracker.setPlayerJoinedGame(player, false)
		end
	end

	tracker.playerUpdate = playerUpdate
	tracker.toggleMute = toggleMute
	tracker.updateStreamTrackStatus = updateStreamTrackStatus
	tracker.getPlayerFaceControls = getPlayerFaceControls

	-- Read-only views of internal state, for diagnostics and tests.
	function tracker.getStreamTrack(userId)
		local playerAnimation = playerAnimations[userId]
		return if playerAnimation then playerAnimation.animationTrack else nil
	end

	function tracker.getConnectionCount(userId)
		local count = 0
		for _ in playerConnections[userId] or {} do
			count += 1
		end
		return count
	end

	function tracker.getTrackedAnimator(userId)
		return playerAnimators[userId]
	end

	function tracker.hasPlayerState(userId)
		return playerConnections[userId] ~= nil
			or playerAnimators[userId] ~= nil
			or playerFaceControls[userId] ~= nil
			or playerCharacters[userId] ~= nil
			or playerAnimations[userId] ~= nil
	end

	return tracker
end

return FacialAnimationStreamingPlayerTracker
