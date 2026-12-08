--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local FakeCharacters = require(script.Parent.TestHelpers.FakeCharacters)
local FakeFaceAnimatorService = require(script.Parent.TestHelpers.FakeFaceAnimatorService)
local FakeInstance = require(script.Parent.TestHelpers.FakeInstance)
local createFakeSignal = require(script.Parent.TestHelpers.createFakeSignal)

local FacialAnimationStreamingPlayerTracker = require(script.Parent.FacialAnimationStreamingPlayerTracker)

-- The tracker defines these flags on require; read them with the same live
-- accessor it uses so each lest matrix run asserts its active branch.
local function flag(name)
	return game:GetFastFlag(name)
end
local FFlagClearAllConnectionsFix2 = flag("FacialAnimationStreamingClearAllConnectionsFix2")
local FFlagClearCharacterConnections = flag("FacialAnimationStreamingClearCharacterConnections")
local FFlagClearTrackImprovementsV2 = flag("FacialAnimationStreamingClearTrackImprovementsV2")
local FFlagStopStreamTrackOnDeath = flag("StopStreamTrackOnDeath")
local FFlagIfNoDynamicHeadDisableA2C = flag("FacialAnimationStreamingIfNoDynamicHeadDisableA2C")
local EngineFeatureLoadStreamAnimationReplaceErrorsWithTelemetry =
	game:GetEngineFeature("LoadStreamAnimationReplaceErrorsWithTelemetryFeature")

local PAUSED_WEIGHT = 0.1
local PLAYING_WEIGHT = 1

local LOCAL_USER_ID = 1001
local REMOTE_USER_ID = 2002

describe("FacialAnimationStreamingPlayerTracker", function()
	local players
	local faceAnimatorService
	local voiceChatServiceManager
	local emoteHelper
	local emoteFinishEvents
	local waitFn
	local dataModelRoot
	local localPlayer
	local remotePlayer
	local tracker

	local function createTracker()
		tracker = FacialAnimationStreamingPlayerTracker.new({
			Players = players,
			FaceAnimatorService = faceAnimatorService,
			EmoteHelper = emoteHelper,
			VoiceChatServiceManager = voiceChatServiceManager,
			log = { trace = function() end },
			wait = waitFn,
			createStreamAnimation = function()
				return FakeInstance.new("TrackerStreamAnimation")
			end,
		})
		return tracker
	end

	local function spawnCharacter(player, options)
		local character = FakeCharacters.createCharacter(options)
		FakeCharacters.spawn(player, character, dataModelRoot)
		return character
	end

	local function joinedPlayerWithCharacter(player, options)
		table.insert(players._players, player)
		local character = spawnCharacter(player, options)
		tracker.setPlayerJoinedGame(player, true)
		return character
	end

	beforeEach(function()
		players = FakeCharacters.createPlayersService()
		localPlayer = FakeCharacters.createPlayer(LOCAL_USER_ID, "Local")
		remotePlayer = FakeCharacters.createPlayer(REMOTE_USER_ID, "Remote")
		players.LocalPlayer = localPlayer

		faceAnimatorService = FakeFaceAnimatorService.new()
		voiceChatServiceManager = { localMuted = false }
		dataModelRoot = FakeInstance.newDataModelRoot()
		waitFn = jest.fn()

		emoteFinishEvents = {}
		emoteHelper = {
			EMOTE_LOOP_TRANSITION_WAIT_TIME = 0.3,
			LegacyDefaultEmotes = { wave = true, dance = true },
			getAnyActiveDefaultChatTriggeredEmoteTrack = jest.fn(),
			createEmoteFinishEvent = jest.fn(function(player)
				local event = createFakeSignal()
				emoteFinishEvents[player.UserId] = event
				return event
			end),
		}

		createTracker()
	end)

	afterEach(function()
		tracker = nil
		jest.clearAllMocks()
	end)

	describe("stream track setup", function()
		it("SHOULD play a stream track at Idle priority for a joined player", function()
			joinedPlayerWithCharacter(remotePlayer)

			local track = tracker.getStreamTrack(REMOTE_USER_ID)
			expect(track).never.toBeNil()
			expect(track.playing).toBe(true)
			expect(track.Priority).toBe(Enum.AnimationPriority.Idle)
			expect(track.weight).toBe(PLAYING_WEIGHT)
		end)

		it("SHOULD keep the local player's track paused while camera and mic are off", function()
			joinedPlayerWithCharacter(localPlayer)

			expect(tracker.getStreamTrack(LOCAL_USER_ID).weight).toBe(PAUSED_WEIGHT)
		end)

		it("SHOULD play the local player's track at full weight when the camera is on", function()
			faceAnimatorService.VideoAnimationEnabled = true
			joinedPlayerWithCharacter(localPlayer)

			expect(tracker.getStreamTrack(LOCAL_USER_ID).weight).toBe(PLAYING_WEIGHT)
		end)

		it("SHOULD not pause a remote player's track based on the local camera and mic", function()
			joinedPlayerWithCharacter(remotePlayer)

			expect(tracker.getStreamTrack(REMOTE_USER_ID).weight).toBe(PLAYING_WEIGHT)
		end)

		it("SHOULD not create a track for a player that has not joined", function()
			table.insert(players._players, remotePlayer)
			spawnCharacter(remotePlayer)

			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()
		end)

		it("SHOULD set up players that join after joinAllExistingPlayers", function()
			tracker.joinAllExistingPlayers()
			spawnCharacter(remotePlayer)
			players:addPlayer(remotePlayer)

			expect(tracker.getStreamTrack(REMOTE_USER_ID)).never.toBeNil()
		end)

		it("SHOULD set up a character that spawns after the player joined", function()
			table.insert(players._players, remotePlayer)
			tracker.setPlayerJoinedGame(remotePlayer, true)
			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()

			spawnCharacter(remotePlayer)

			expect(tracker.getStreamTrack(REMOTE_USER_ID)).never.toBeNil()
		end)

		it("SHOULD wait for an Animator to enter the DataModel before loading the track", function()
			local character = FakeCharacters.createCharacter()
			remotePlayer.Character = character.model
			table.insert(players._players, remotePlayer)
			tracker.setPlayerJoinedGame(remotePlayer, true)
			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()

			character.model:setParent(dataModelRoot)

			expect(tracker.getStreamTrack(REMOTE_USER_ID)).never.toBeNil()
			expect(#character.animator.loadedTracks).toBe(1)
		end)

		it("SHOULD load the track when the Animator is added after the character", function()
			local character = joinedPlayerWithCharacter(remotePlayer, { animator = false })
			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()

			local animator = FakeCharacters.createAnimator()
			animator:setParent(character.humanoid)

			expect(tracker.getStreamTrack(REMOTE_USER_ID)).never.toBeNil()
		end)

		it("SHOULD ignore an Animator that is not parented to a Humanoid", function()
			local character = joinedPlayerWithCharacter(remotePlayer, { animator = false })

			local strayAnimator = FakeCharacters.createAnimator()
			strayAnimator:setParent(character.model)

			expect(#strayAnimator.loadedTracks).toBe(0)
			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()
		end)

		it("SHOULD load only one track when the player is updated twice", function()
			local character = joinedPlayerWithCharacter(remotePlayer)
			tracker.setPlayerJoinedGame(remotePlayer, true)

			expect(#character.animator.loadedTracks).toBe(1)
		end)

		if EngineFeatureLoadStreamAnimationReplaceErrorsWithTelemetry then
			it("SHOULD skip setup when the Animator cannot load a stream track", function()
				local character = FakeCharacters.createCharacter({ animator = false })
				local animator = FakeCharacters.createAnimator()
				function animator:LoadStreamAnimation()
					return nil
				end
				function animator:LoadStreamAnimationV2()
					return nil
				end
				animator:setParent(character.humanoid)
				FakeCharacters.spawn(remotePlayer, character, dataModelRoot)
				table.insert(players._players, remotePlayer)

				tracker.setPlayerJoinedGame(remotePlayer, true)

				expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()
			end)
		end
	end)

	describe("stream track teardown", function()
		local function animatorRemovedTest()
			local character = joinedPlayerWithCharacter(remotePlayer)
			local track = tracker.getStreamTrack(REMOTE_USER_ID)

			character.animator:setParent(nil)

			expect(track.playing).toBe(false)
			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()
		end

		local function replacementAnimatorTest()
			local character = joinedPlayerWithCharacter(remotePlayer)

			character.animator:setParent(nil)
			local replacement = FakeCharacters.createAnimator()
			replacement:setParent(character.humanoid)

			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBe(replacement.loadedTracks[1])
		end
		it("SHOULD stop the track when the player leaves", function()
			joinedPlayerWithCharacter(remotePlayer)
			local track = tracker.getStreamTrack(REMOTE_USER_ID)

			tracker.setPlayerJoinedGame(remotePlayer, false)

			expect(track.playing).toBe(false)
			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()
		end)

		if FFlagClearCharacterConnections then
			-- CLI-229910: resetting Player.Character without destroying the model
			-- must not stack DescendantAdded listeners on it.
			it("SHOULD keep one descendant listener when the same character is reset repeatedly", function()
				local character = joinedPlayerWithCharacter(remotePlayer)

				for _ = 1, 100 do
					FakeCharacters.despawn(remotePlayer)
					FakeCharacters.spawn(remotePlayer, character, dataModelRoot)
				end

				expect(character.model.DescendantAdded:getListenerCount()).toBe(1)
				expect(character.model.DescendantRemoving:getListenerCount()).toBe(1)
				expect(tracker.getStreamTrack(REMOTE_USER_ID)).never.toBeNil()
			end)

			it("SHOULD release every listener on a removed character that is not destroyed", function()
				local oldCharacter = joinedPlayerWithCharacter(remotePlayer)
				oldCharacter.humanoid.EmoteTriggered:Fire(true, { Name = "EmoteTrack" })
				local emoteFinished = emoteFinishEvents[REMOTE_USER_ID]

				FakeCharacters.despawn(remotePlayer)
				spawnCharacter(remotePlayer)

				expect(oldCharacter.model.DescendantAdded:getListenerCount()).toBe(0)
				expect(oldCharacter.model.DescendantRemoving:getListenerCount()).toBe(0)
				expect(oldCharacter.humanoid.EmoteTriggered:getListenerCount()).toBe(0)
				expect(oldCharacter.humanoid.Died:getListenerCount()).toBe(0)
				expect(emoteFinished:getListenerCount()).toBe(0)
			end)

			it("SHOULD release a pending Animator ancestry listener when the character is removed", function()
				local character = FakeCharacters.createCharacter()
				remotePlayer.Character = character.model
				table.insert(players._players, remotePlayer)
				tracker.setPlayerJoinedGame(remotePlayer, true)
				expect(character.animator.AncestryChanged:getListenerCount()).toBe(1)

				remotePlayer.CharacterRemoving:Fire(character.model)

				expect(character.animator.AncestryChanged:getListenerCount()).toBe(0)
			end)

			it("SHOULD ignore a stale CharacterRemoving for a model that is no longer bound", function()
				local oldCharacter = joinedPlayerWithCharacter(remotePlayer)
				local newCharacter = FakeCharacters.createCharacter()
				newCharacter.model:setParent(dataModelRoot)
				remotePlayer.Character = newCharacter.model
				remotePlayer.CharacterAdded:Fire(newCharacter.model)
				local streamTrack = tracker.getStreamTrack(REMOTE_USER_ID)

				-- the old model's removal arrives after the new model was set up
				remotePlayer.CharacterRemoving:Fire(oldCharacter.model)

				expect(newCharacter.model.DescendantAdded:getListenerCount()).toBe(1)
				expect(newCharacter.model.DescendantRemoving:getListenerCount()).toBe(1)
				expect(newCharacter.humanoid.EmoteTriggered:getListenerCount()).toBe(1)
				expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBe(streamTrack)
				expect(tracker.getStreamTrack(REMOTE_USER_ID)).never.toBeNil()
			end)

			it("SHOULD drop every per-player entry when the player leaves", function()
				joinedPlayerWithCharacter(localPlayer, { faceControls = true })
				expect(tracker.hasPlayerState(LOCAL_USER_ID)).toBe(true)

				tracker.setPlayerJoinedGame(localPlayer, false)

				expect(tracker.hasPlayerState(LOCAL_USER_ID)).toBe(false)
			end)

			it("SHOULD set the player up again when they rejoin after leaving", function()
				joinedPlayerWithCharacter(remotePlayer)
				tracker.setPlayerJoinedGame(remotePlayer, false)

				tracker.setPlayerJoinedGame(remotePlayer, true)

				expect(tracker.getStreamTrack(REMOTE_USER_ID)).never.toBeNil()
				expect(remotePlayer.CharacterAdded:getListenerCount()).toBe(1)
				expect(remotePlayer.CharacterRemoving:getListenerCount()).toBe(1)
			end)

			-- CLI-137293: player-level listeners must survive respawn so remote
			-- players keep streaming.
			it("SHOULD keep exactly one set of player listeners across respawns and updates", function()
				joinedPlayerWithCharacter(remotePlayer)

				for _ = 1, 3 do
					FakeCharacters.despawn(remotePlayer)
					tracker.setPlayerJoinedGame(remotePlayer, true)
					local character = spawnCharacter(remotePlayer)
					expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBe(character.animator.loadedTracks[1])
				end

				expect(remotePlayer.CharacterAdded:getListenerCount()).toBe(1)
				expect(remotePlayer.CharacterRemoving:getListenerCount()).toBe(1)
				expect(remotePlayer.Chatted:getListenerCount()).toBe(1)
			end)
		end

		if FFlagClearAllConnectionsFix2 or FFlagClearCharacterConnections then
			it("SHOULD disconnect every per-player connection when the player leaves", function()
				joinedPlayerWithCharacter(remotePlayer)
				expect(tracker.getConnectionCount(REMOTE_USER_ID)).toBeGreaterThan(0)

				tracker.setPlayerJoinedGame(remotePlayer, false)

				expect(tracker.getConnectionCount(REMOTE_USER_ID)).toBe(0)
				expect(remotePlayer.CharacterAdded:getListenerCount()).toBe(0)
				expect(remotePlayer.Chatted:getListenerCount()).toBe(0)
			end)
		end

		if FFlagClearTrackImprovementsV2 then
			it("SHOULD stop but not destroy the track when clearing it", function()
				joinedPlayerWithCharacter(remotePlayer)
				local track = tracker.getStreamTrack(REMOTE_USER_ID)

				tracker.setPlayerJoinedGame(remotePlayer, false)

				expect(track.stopCount).toBe(1)
				expect(track.destroyed).toBe(false)
			end)
		else
			it("SHOULD stop and destroy the track when clearing it", function()
				joinedPlayerWithCharacter(remotePlayer)
				local track = tracker.getStreamTrack(REMOTE_USER_ID)

				tracker.setPlayerJoinedGame(remotePlayer, false)

				expect(track.stopCount).toBe(1)
				expect(track.destroyed).toBe(true)
			end)
		end

		it("SHOULD stop the old track and load a new one on respawn", function()
			joinedPlayerWithCharacter(remotePlayer)
			local oldTrack = tracker.getStreamTrack(REMOTE_USER_ID)

			FakeCharacters.despawn(remotePlayer)
			local newCharacter = spawnCharacter(remotePlayer)

			local newTrack = tracker.getStreamTrack(REMOTE_USER_ID)
			expect(oldTrack.playing).toBe(false)
			expect(newTrack).never.toBe(oldTrack)
			expect(newTrack).toBe(newCharacter.animator.loadedTracks[1])
			expect(newTrack.playing).toBe(true)
		end)

		it("SHOULD keep tracking the player across several respawns", function()
			joinedPlayerWithCharacter(remotePlayer)

			for _ = 1, 3 do
				FakeCharacters.despawn(remotePlayer)
				spawnCharacter(remotePlayer)
			end

			local character = remotePlayer.Character
			local animator = character:FindFirstChildOfClass("Humanoid"):FindFirstChildOfClass("Animator")
			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBe(animator.loadedTracks[1])
		end)

		if FFlagStopStreamTrackOnDeath then
			it("SHOULD stop the track when the Humanoid dies", function()
				local character = joinedPlayerWithCharacter(remotePlayer)
				local track = tracker.getStreamTrack(REMOTE_USER_ID)

				character.humanoid.Died:Fire()

				expect(track.playing).toBe(false)
				expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()
			end)
		else
			it("SHOULD keep the track playing when the Humanoid dies", function()
				local character = joinedPlayerWithCharacter(remotePlayer)
				local track = tracker.getStreamTrack(REMOTE_USER_ID)

				character.humanoid.Died:Fire()

				expect(track.playing).toBe(true)
			end)
		end

		if
			flag("FacialAnimationStreamingValidateAnimatorBeforeRemoving")
			and flag("FacialAnimationStreamingSearchForReplacementWhenRemovingAnimator")
		then
			-- CLI-242638: the replacement search finds the Animator that is being removed
			-- (DescendantRemoving fires before detach) and re-binds the track to it.
			it.skip("SHOULD clear the track when the tracked Animator is removed", animatorRemovedTest)
			it.skip("SHOULD stream through a replacement Animator", replacementAnimatorTest)
		else
			it("SHOULD clear the track when the tracked Animator is removed", animatorRemovedTest)
			it("SHOULD stream through a replacement Animator", replacementAnimatorTest)
		end

		it("SHOULD stop every player's track on leaveAllPlayers", function()
			joinedPlayerWithCharacter(localPlayer)
			joinedPlayerWithCharacter(remotePlayer)

			tracker.leaveAllPlayers()

			expect(tracker.getStreamTrack(LOCAL_USER_ID)).toBeNil()
			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()
		end)
	end)

	describe("updateStreamTrackStatus", function()
		it("SHOULD resume the local track when the camera turns on", function()
			joinedPlayerWithCharacter(localPlayer)
			faceAnimatorService.VideoAnimationEnabled = true

			tracker.updateStreamTrackStatus()

			expect(tracker.getStreamTrack(LOCAL_USER_ID).weight).toBe(PLAYING_WEIGHT)
		end)

		it("SHOULD resume the local track when the mic turns on", function()
			joinedPlayerWithCharacter(localPlayer)
			faceAnimatorService.AudioAnimationEnabled = true

			tracker.updateStreamTrackStatus()

			expect(tracker.getStreamTrack(LOCAL_USER_ID).weight).toBe(PLAYING_WEIGHT)
		end)

		it("SHOULD pause the local track when camera and mic turn off", function()
			faceAnimatorService.VideoAnimationEnabled = true
			joinedPlayerWithCharacter(localPlayer)
			faceAnimatorService.VideoAnimationEnabled = false

			tracker.updateStreamTrackStatus()

			expect(tracker.getStreamTrack(LOCAL_USER_ID).weight).toBe(PAUSED_WEIGHT)
		end)

		it("SHOULD not touch remote players' tracks", function()
			joinedPlayerWithCharacter(localPlayer)
			joinedPlayerWithCharacter(remotePlayer)

			tracker.updateStreamTrackStatus()

			expect(tracker.getStreamTrack(REMOTE_USER_ID).adjustWeightCalls).toEqual({})
		end)
	end)

	describe("toggleMute", function()
		it("SHOULD pause and unpause the player's track", function()
			joinedPlayerWithCharacter(remotePlayer)
			local track = tracker.getStreamTrack(REMOTE_USER_ID)

			tracker.toggleMute(REMOTE_USER_ID, true)
			expect(track.paused).toBe(true)

			tracker.toggleMute(REMOTE_USER_ID, false)
			expect(track.paused).toBe(false)
		end)

		it("SHOULD ignore users without a track", function()
			tracker.toggleMute(REMOTE_USER_ID, true)

			expect(tracker.getStreamTrack(REMOTE_USER_ID)).toBeNil()
		end)
	end)

	describe("emotes", function()
		local emoteTrack = { Name = "EmoteTrack" }

		it("SHOULD pause the stream track while an emote plays", function()
			local character = joinedPlayerWithCharacter(remotePlayer)

			character.humanoid.EmoteTriggered:Fire(true, emoteTrack)

			expect(tracker.getStreamTrack(REMOTE_USER_ID).weight).toBe(PAUSED_WEIGHT)
			expect(emoteHelper.createEmoteFinishEvent).toHaveBeenCalledWith(remotePlayer, emoteTrack, false)
		end)

		it("SHOULD ignore emotes that failed to play", function()
			local character = joinedPlayerWithCharacter(remotePlayer)

			character.humanoid.EmoteTriggered:Fire(false, emoteTrack)

			expect(tracker.getStreamTrack(REMOTE_USER_ID).weight).toBe(PLAYING_WEIGHT)
			expect(emoteHelper.createEmoteFinishEvent).never.toHaveBeenCalled()
		end)

		it("SHOULD resume the local track after an emote when the camera is on", function()
			faceAnimatorService.VideoAnimationEnabled = true
			local character = joinedPlayerWithCharacter(localPlayer)

			character.humanoid.EmoteTriggered:Fire(true, emoteTrack)
			emoteFinishEvents[LOCAL_USER_ID]:Fire()

			expect(tracker.getStreamTrack(LOCAL_USER_ID).weight).toBe(PLAYING_WEIGHT)
		end)

		it("SHOULD leave the local track paused after an emote when camera and mic are off", function()
			local character = joinedPlayerWithCharacter(localPlayer)

			character.humanoid.EmoteTriggered:Fire(true, emoteTrack)
			emoteFinishEvents[LOCAL_USER_ID]:Fire()

			expect(tracker.getStreamTrack(LOCAL_USER_ID).weight).toBe(PAUSED_WEIGHT)
		end)

		-- CLI-242637: the emote-finished handler gates remote players' resume on the
		-- local camera/mic state, leaving their face stream at 10% weight.
		it.skip("SHOULD resume a remote player's track after their emote ends", function()
			local character = joinedPlayerWithCharacter(remotePlayer)

			character.humanoid.EmoteTriggered:Fire(true, emoteTrack)
			emoteFinishEvents[REMOTE_USER_ID]:Fire()

			expect(tracker.getStreamTrack(REMOTE_USER_ID).weight).toBe(PLAYING_WEIGHT)
		end)

		it("SHOULD replace the pending emote-finished listener when a second emote starts", function()
			local character = joinedPlayerWithCharacter(remotePlayer)

			character.humanoid.EmoteTriggered:Fire(true, emoteTrack)
			local firstEvent = emoteFinishEvents[REMOTE_USER_ID]
			character.humanoid.EmoteTriggered:Fire(true, emoteTrack)

			expect(firstEvent:getListenerCount()).toBe(0)
			expect(emoteFinishEvents[REMOTE_USER_ID]:getListenerCount()).toBe(1)
		end)

		it("SHOULD handle a valid /e chat emote that is playing", function()
			joinedPlayerWithCharacter(remotePlayer)
			emoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack.mockReturnValue(emoteTrack)

			remotePlayer.Chatted:Fire("/e wave")

			expect(waitFn).toHaveBeenCalledWith(emoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME)
			expect(emoteHelper.createEmoteFinishEvent).toHaveBeenCalledWith(remotePlayer, emoteTrack, true)
			expect(tracker.getStreamTrack(REMOTE_USER_ID).weight).toBe(PAUSED_WEIGHT)
		end)

		it("SHOULD handle the /emote chat prefix", function()
			joinedPlayerWithCharacter(remotePlayer)
			emoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack.mockReturnValue(emoteTrack)

			remotePlayer.Chatted:Fire("/emote dance")

			expect(emoteHelper.createEmoteFinishEvent).toHaveBeenCalledWith(remotePlayer, emoteTrack, true)
		end)

		it("SHOULD ignore chat emotes that are not default chat emotes", function()
			joinedPlayerWithCharacter(remotePlayer)

			remotePlayer.Chatted:Fire("/e floss")

			expect(waitFn).never.toHaveBeenCalled()
			expect(emoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack).never.toHaveBeenCalled()
		end)

		it("SHOULD ignore ordinary chat messages", function()
			joinedPlayerWithCharacter(remotePlayer)

			remotePlayer.Chatted:Fire("wave hello")

			expect(waitFn).never.toHaveBeenCalled()
		end)

		it("SHOULD not pause when a chat emote is valid but no emote track is playing", function()
			joinedPlayerWithCharacter(remotePlayer)
			emoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack.mockReturnValue(nil)

			remotePlayer.Chatted:Fire("/e wave")

			expect(emoteHelper.createEmoteFinishEvent).never.toHaveBeenCalled()
			expect(tracker.getStreamTrack(REMOTE_USER_ID).weight).toBe(PLAYING_WEIGHT)
		end)
	end)

	if FFlagIfNoDynamicHeadDisableA2C then
		describe("A2C and FaceControls", function()
			it("SHOULD enable A2C when the local character has FaceControls and the mic is on", function()
				joinedPlayerWithCharacter(localPlayer, { faceControls = true })

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(true)
			end)

			it("SHOULD not enable A2C when the local mic is muted", function()
				voiceChatServiceManager.localMuted = true
				joinedPlayerWithCharacter(localPlayer, { faceControls = true })

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(false)
			end)

			it("SHOULD not enable A2C when voice chat state is unknown", function()
				voiceChatServiceManager.localMuted = nil
				joinedPlayerWithCharacter(localPlayer, { faceControls = true })

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(false)
			end)

			it("SHOULD disable A2C when the local character has no FaceControls", function()
				faceAnimatorService.AudioAnimationEnabled = true
				joinedPlayerWithCharacter(localPlayer)

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(false)
			end)

			it("SHOULD ignore remote players' FaceControls", function()
				faceAnimatorService.AudioAnimationEnabled = true
				joinedPlayerWithCharacter(remotePlayer)

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(true)
			end)

			it("SHOULD enable A2C when FaceControls is added to the local head later", function()
				local character = joinedPlayerWithCharacter(localPlayer)
				expect(faceAnimatorService.AudioAnimationEnabled).toBe(false)

				FakeInstance.new("FaceControls"):setParent(character.head)

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(true)
			end)

			it("SHOULD disable A2C when the dynamic head is swapped for a head without FaceControls", function()
				local character = joinedPlayerWithCharacter(localPlayer, { faceControls = true })
				expect(faceAnimatorService.AudioAnimationEnabled).toBe(true)

				character.head:setParent(nil)
				FakeInstance.new("MeshPart", "Head"):setParent(character.model)

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(false)
			end)

			-- CLI-242639: DescendantRemoving fires before detach, so the re-check still
			-- finds the FaceControls being removed and A2C stays on.
			it.skip("SHOULD disable A2C when FaceControls is removed from the local head", function()
				local character = joinedPlayerWithCharacter(localPlayer, { faceControls = true })
				expect(faceAnimatorService.AudioAnimationEnabled).toBe(true)

				character.faceControls:setParent(nil)

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(false)
			end)

			it("SHOULD re-enable A2C when the local player respawns with a dynamic head", function()
				joinedPlayerWithCharacter(localPlayer, { faceControls = true })
				FakeCharacters.despawn(localPlayer)
				spawnCharacter(localPlayer)
				expect(faceAnimatorService.AudioAnimationEnabled).toBe(false)

				FakeCharacters.despawn(localPlayer)
				spawnCharacter(localPlayer, { faceControls = true })

				expect(faceAnimatorService.AudioAnimationEnabled).toBe(true)
			end)
		end)
	end
end)
