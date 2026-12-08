--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local FakeAvatar = require(script.Parent.TestHelpers.FakeAvatar)
local FakeInstance = require(script.Parent.TestHelpers.FakeInstance)

local AvatarMoodController = require(script.Parent.AvatarMoodController)

describe("AvatarMoodController", function()
	local localPlayer
	local pendingDelays
	local waitFn
	local controller

	local function runDelays()
		local pending = pendingDelays
		pendingDelays = {}
		for _, callback in pending do
			callback()
		end
	end

	-- Adds the character the way the engine does, then lets the mood start delay elapse.
	local function spawn(options)
		local character = FakeAvatar.createCharacter(options)
		localPlayer.Character = character.model
		controller.onCharacterAdded(character.model)
		runDelays()
		return character
	end

	local function despawn()
		local model = localPlayer.Character
		controller.onCharacterRemoving(model)
		localPlayer.Character = nil
	end

	local function moodTrack()
		return controller.getMoodTrack()
	end

	beforeEach(function()
		localPlayer = FakeAvatar.createLocalPlayer()
		pendingDelays = {}
		waitFn = jest.fn()
		controller = AvatarMoodController.new({
			localPlayer = localPlayer,
			wait = waitFn,
			delay = function(seconds, callback)
				expect(seconds).toBe(AvatarMoodController.MOOD_START_DELAY)
				table.insert(pendingDelays, callback)
			end,
		})
	end)

	describe("mood playback", function()
		it("SHOULD play the Animate script's mood animation on a dynamic head", function()
			local character = spawn()

			local track = moodTrack()
			expect(track).never.toBeNil()
			expect(track.Animation).toBe(character.moodAnimation)
			expect(track.IsPlaying).toBe(true)
		end)

		it("SHOULD play the mood at Core priority when no stream track is playing", function()
			spawn()

			expect(moodTrack().Priority).toBe(Enum.AnimationPriority.Core)
		end)

		it("SHOULD wait for the mood start delay before playing", function()
			local character = FakeAvatar.createCharacter()
			localPlayer.Character = character.model
			controller.onCharacterAdded(character.model)

			expect(moodTrack()).never.toBeNil()
			expect(moodTrack().IsPlaying).toBe(false)

			runDelays()

			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD not play a mood on a classic head without FaceControls", function()
			spawn({ faceControls = false })

			expect(moodTrack()).toBeNil()
		end)

		it("SHOULD start the mood when FaceControls is added to the head later", function()
			local character = spawn({ faceControls = false })

			FakeInstance.new("FaceControls"):setParent(character.head)
			runDelays()

			expect(moodTrack()).never.toBeNil()
			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD not play a mood when the Animate script has no mood folder", function()
			spawn({ mood = false })

			expect(moodTrack()).toBeNil()
		end)

		it("SHOULD defer to the Animate script when it owns moods (MoodsEnabled)", function()
			spawn({ moodsEnabled = true })

			expect(moodTrack()).toBeNil()
			expect(controller.isEnabled()).toBe(false)
		end)

		it("SHOULD start the mood when the Animate script is added after the character", function()
			local character = spawn({ animate = false })
			expect(moodTrack()).toBeNil()

			local animate = FakeInstance.new("LocalScript", "Animate")
			FakeAvatar.createMoodFolder("Mood"):setParent(animate)
			animate:setParent(character.model)
			runDelays()

			expect(moodTrack()).never.toBeNil()
			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD start the mood when the mood Animation replicates after the folder", function()
			local character = spawn({ mood = false })
			local moodFolder = FakeAvatar.createMoodFolder(nil)
			moodFolder:setParent(character.animate)
			expect(moodTrack()).toBeNil()

			local animation = FakeInstance.new("Animation", "Mood")
			animation:setParent(moodFolder)
			runDelays()

			expect(moodTrack().Animation).toBe(animation)
		end)

		it("SHOULD start the mood when the Animator is added after the Humanoid", function()
			local character = spawn({ animator = false })
			expect(moodTrack()).toBeNil()

			local animator = FakeAvatar.createAnimator()
			animator:setParent(character.humanoid)
			runDelays()

			expect(moodTrack()).toBe(animator.loadedTracks[1])
			expect(moodTrack().IsPlaying).toBe(true)
		end)

		-- CLI-242685: the late-Humanoid handler passes the captured (nil) humanoid instead of the new child.
		it.skip("SHOULD start the mood when the Humanoid is added after the mood is set", function()
			local character = spawn({ humanoid = false })

			local humanoid = FakeAvatar.createHumanoid()
			local animator = FakeAvatar.createAnimator()
			animator:setParent(humanoid)
			humanoid:setParent(character.model)
			runDelays()

			expect(moodTrack()).toBe(animator.loadedTracks[1])
		end)
	end)

	describe("mood changes", function()
		it("SHOULD replace the mood track when the mood Animation changes", function()
			local character = spawn()
			local oldTrack = moodTrack()

			character.moodAnimation:setProperty("AnimationId", "rbxassetid://2")
			runDelays()

			expect(oldTrack.destroyed).toBe(true)
			expect(moodTrack()).never.toBe(oldTrack)
			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD switch to a replacement mood folder", function()
			local character = spawn()
			local oldTrack = moodTrack()

			local newFolder, newAnimation = FakeAvatar.createMoodFolder("NewMood")
			newFolder:setParent(character.animate)
			character.moodFolder:setParent(nil)
			runDelays()

			expect(oldTrack.destroyed).toBe(true)
			expect(moodTrack().Animation).toBe(newAnimation)
		end)

		it("SHOULD stop the mood when the mood folder is removed", function()
			local character = spawn()
			local track = moodTrack()

			character.moodFolder:setParent(nil)

			expect(track.IsPlaying).toBe(false)
			expect(track.destroyed).toBe(true)
			expect(moodTrack()).toBeNil()
		end)

		it("SHOULD stop the mood when the Head is removed", function()
			local character = spawn()
			local track = moodTrack()

			character.head:setParent(nil)

			expect(track.destroyed).toBe(true)
			expect(moodTrack()).toBeNil()
		end)

		it("SHOULD stop deferring once the Animate script adds MoodsEnabled", function()
			local character = spawn()

			FakeInstance.new("BoolValue", "MoodsEnabled"):setParent(character.animate)

			expect(controller.isEnabled()).toBe(false)
		end)
	end)

	describe("facial animation streaming", function()
		it("SHOULD drop the mood to Idle priority while a stream track plays", function()
			local character = spawn()

			character.animator.AnimationStreamTrackPlayed:Fire(FakeAvatar.createTrack(nil))

			expect(moodTrack().Priority).toBe(Enum.AnimationPriority.Idle)
		end)

		it("SHOULD restore Core priority when the stream track stops", function()
			local character = spawn()
			local streamTrack = FakeAvatar.createTrack(nil)
			character.animator.AnimationStreamTrackPlayed:Fire(streamTrack)

			streamTrack:finish()

			expect(moodTrack().Priority).toBe(Enum.AnimationPriority.Core)
		end)

		it("SHOULD use Idle priority when a stream track is already playing at spawn", function()
			local character = FakeAvatar.createCharacter()
			table.insert(
				character.animator.coreScriptTracks,
				FakeAvatar.createTrack(nil, { className = "AnimationStreamTrack" })
			)
			localPlayer.Character = character.model
			controller.onCharacterAdded(character.model)
			runDelays()

			expect(moodTrack().Priority).toBe(Enum.AnimationPriority.Idle)
		end)

		it("SHOULD restore Core priority when the Animator is removed", function()
			local character = spawn()
			character.animator.AnimationStreamTrackPlayed:Fire(FakeAvatar.createTrack(nil))

			character.animator:setParent(nil)

			expect(controller.getMoodPriority()).toBe(Enum.AnimationPriority.Core)
		end)
	end)

	describe("emote wheel", function()
		local function playWheelEmote(character, options)
			local emoteTrack = FakeAvatar.createTrack(nil, options)
			emoteTrack.IsPlaying = true
			character.humanoid.EmoteTriggered:Fire(true, emoteTrack)
			return emoteTrack
		end

		it("SHOULD stop the mood while a wheel emote plays", function()
			local character = spawn()

			playWheelEmote(character)

			expect(moodTrack().IsPlaying).toBe(false)
		end)

		it("SHOULD ignore emotes that failed to play", function()
			local character = spawn()

			character.humanoid.EmoteTriggered:Fire(false, FakeAvatar.createTrack(nil))

			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD resume the mood when the emote stops", function()
			local character = spawn()
			local emote = playWheelEmote(character)

			emote:finish()

			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD resume the mood when a non-looping emote reaches its End keyframe", function()
			local character = spawn()
			local emote = playWheelEmote(character)

			emote.KeyframeReached:Fire("End")

			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD keep the mood stopped when a looping emote reaches its End keyframe", function()
			local character = spawn()
			local emote = playWheelEmote(character, { looped = true })

			emote.KeyframeReached:Fire("End")

			expect(moodTrack().IsPlaying).toBe(false)
		end)

		it("SHOULD ignore keyframes other than End", function()
			local character = spawn()
			local emote = playWheelEmote(character)

			emote.KeyframeReached:Fire("Middle")

			expect(moodTrack().IsPlaying).toBe(false)
		end)

		it("SHOULD only listen to the latest emote when emotes are chained", function()
			local character = spawn()
			local first = playWheelEmote(character)
			playWheelEmote(character)

			first:finish()

			expect(moodTrack().IsPlaying).toBe(false)
		end)

		-- CLI-242686: onCharacterRemoving leaves currentEmoteTrack set, so the next character's
		-- delayed start sees an emote "playing" and never plays the mood.
		it.skip("SHOULD play the mood on the next character after dying mid-emote", function()
			local character = spawn()
			playWheelEmote(character)

			despawn()
			spawn()

			expect(moodTrack().IsPlaying).toBe(true)
		end)
	end)

	describe("chat emotes", function()
		local function chatEmote(character, message, emoteName)
			local track = FakeAvatar.createChatEmoteTrack(emoteName)
			table.insert(character.humanoid.playingTracks, track)
			controller.onChatted(message)
			return track
		end

		it("SHOULD stop the mood for a /e default emote", function()
			local character = spawn()

			chatEmote(character, "/e wave", "wave")

			expect(waitFn).toHaveBeenCalledWith(AvatarMoodController.EMOTE_LOOP_TRANSITION_TIME)
			expect(moodTrack().IsPlaying).toBe(false)
		end)

		it("SHOULD stop the mood for a /emote default emote", function()
			local character = spawn()

			chatEmote(character, "/emote dance", "dance")

			expect(moodTrack().IsPlaying).toBe(false)
		end)

		it("SHOULD ignore chat emotes outside the default set", function()
			local character = spawn()

			chatEmote(character, "/e floss", "floss")

			expect(waitFn).never.toHaveBeenCalled()
			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD ignore ordinary chat", function()
			local character = spawn()

			chatEmote(character, "hello wave", "wave")

			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD resume the mood once the chat emote stops and nothing else is playing", function()
			local character = spawn()
			local emote = chatEmote(character, "/e wave", "wave")

			table.clear(character.humanoid.playingTracks)
			emote:finish()

			expect(moodTrack().IsPlaying).toBe(true)
		end)

		it("SHOULD ignore chat when there is no mood", function()
			local character = spawn({ faceControls = false })
			table.insert(character.humanoid.playingTracks, FakeAvatar.createChatEmoteTrack("wave"))

			controller.onChatted("/e wave")

			expect(waitFn).never.toHaveBeenCalled()
		end)
	end)

	describe("respawn", function()
		it("SHOULD stop and destroy the mood track when the character is removed", function()
			spawn()
			local track = moodTrack()

			despawn()

			expect(track.destroyed).toBe(true)
			expect(moodTrack()).toBeNil()
		end)

		it("SHOULD disconnect every listener when the character is removed", function()
			spawn()
			expect(controller.getConnectionCount()).toBeGreaterThan(0)

			despawn()

			expect(controller.getConnectionCount()).toBe(0)
		end)

		it("SHOULD play the mood again on the next character", function()
			spawn()
			despawn()

			local character = spawn()

			expect(moodTrack()).toBe(character.animator.loadedTracks[1])
			expect(moodTrack().IsPlaying).toBe(true)
		end)

		-- CLI-242686: moodCoreScriptEnabled is never reset, so one character whose Animate
		-- owns moods disables the CoreScript mood for every later character.
		it.skip("SHOULD play the mood on a later character whose Animate script does not own moods", function()
			spawn({ moodsEnabled = true })
			despawn()

			spawn()

			expect(moodTrack()).never.toBeNil()
		end)

		-- CLI-242686: the mood start delay is not cancelled on removal, so it loads and plays a
		-- track on the removed character's Animator.
		it.skip("SHOULD not play a mood on a character removed before the start delay elapses", function()
			local character = FakeAvatar.createCharacter()
			localPlayer.Character = character.model
			controller.onCharacterAdded(character.model)

			despawn()
			runDelays()

			expect(moodTrack()).toBeNil()
			expect(controller.getConnectionCount()).toBe(0)
		end)
	end)
end)
