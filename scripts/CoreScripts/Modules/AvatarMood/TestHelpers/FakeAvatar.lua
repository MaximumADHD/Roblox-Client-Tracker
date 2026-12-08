--!nonstrict
-- Builders for the local player's character as the mood controller sees it:
-- a Head (optionally with FaceControls), a Humanoid with an Animator, and an
-- Animate script with an optional "mood" folder holding an Animation.

local FakeInstance = require(script.Parent.FakeInstance)
local createFakeSignal = require(script.Parent.createFakeSignal)

local FakeAvatar = {}

function FakeAvatar.createTrack(animation, options)
	options = options or {}
	local track = {
		Animation = animation,
		Priority = nil,
		IsPlaying = false,
		Looped = options.looped or false,
		destroyed = false,
		playCount = 0,
		stopCount = 0,
		Stopped = createFakeSignal(),
		KeyframeReached = createFakeSignal(),
		_className = options.className or "AnimationTrack",
	}
	function track:IsA(className)
		return className == self._className
	end
	function track:Play()
		self.IsPlaying = true
		self.playCount += 1
	end
	function track:Stop()
		self.IsPlaying = false
		self.stopCount += 1
	end
	function track:Destroy()
		self.destroyed = true
	end
	-- Ends the track the way the engine does: Stopped fires after IsPlaying clears.
	function track:finish()
		self.IsPlaying = false
		self.Stopped:Fire()
	end
	return track
end

function FakeAvatar.createAnimator()
	local animator = FakeInstance.new("Animator")
	animator.loadedTracks = {}
	animator.coreScriptTracks = {}
	animator.AnimationStreamTrackPlayed = createFakeSignal()
	function animator:LoadAnimation(animation)
		local track = FakeAvatar.createTrack(animation)
		table.insert(self.loadedTracks, track)
		return track
	end
	function animator:GetPlayingAnimationTracksCoreScript()
		return table.clone(self.coreScriptTracks)
	end
	return animator
end

function FakeAvatar.createHumanoid()
	local humanoid = FakeInstance.new("Humanoid")
	humanoid.EmoteTriggered = createFakeSignal()
	humanoid.playingTracks = {}
	function humanoid:GetPlayingAnimationTracks()
		return table.clone(self.playingTracks)
	end
	return humanoid
end

-- A chat emote as Animate plays it: an AnimationTrack whose Animation lives in
-- a folder named after the emote.
function FakeAvatar.createChatEmoteTrack(emoteName)
	local folder = FakeInstance.new("StringValue", emoteName)
	local animation = FakeInstance.new("Animation", emoteName .. "Anim")
	animation:setParent(folder)
	local track = FakeAvatar.createTrack(animation)
	track.IsPlaying = true
	return track
end

function FakeAvatar.createMoodFolder(animationName)
	local mood = FakeInstance.new("StringValue", "mood")
	local animation
	if animationName then
		animation = FakeInstance.new("Animation", animationName)
		animation:setParent(mood)
	end
	return mood, animation
end

-- options.faceControls (default true): dynamic head
-- options.mood (default "Mood"): name of the mood Animation, or false for no mood folder
-- options.moodsEnabled: add the MoodsEnabled marker the Animate script uses to own moods
-- options.animate (default true), options.humanoid (default true), options.animator (default true)
function FakeAvatar.createCharacter(options)
	options = options or {}
	local character = FakeInstance.new("Model", "Character")
	local parts = { model = character }

	parts.head = FakeInstance.new("MeshPart", "Head")
	if options.faceControls ~= false then
		parts.faceControls = FakeInstance.new("FaceControls")
		parts.faceControls:setParent(parts.head)
	end
	parts.head:setParent(character)

	if options.humanoid ~= false then
		parts.humanoid = FakeAvatar.createHumanoid()
		if options.animator ~= false then
			parts.animator = FakeAvatar.createAnimator()
			parts.animator:setParent(parts.humanoid)
		end
		parts.humanoid:setParent(character)
	end

	if options.animate ~= false then
		parts.animate = FakeInstance.new("LocalScript", "Animate")
		if options.moodsEnabled then
			FakeInstance.new("BoolValue", "MoodsEnabled"):setParent(parts.animate)
		end
		if options.mood ~= false then
			parts.moodFolder, parts.moodAnimation = FakeAvatar.createMoodFolder(options.mood or "Mood")
			parts.moodFolder:setParent(parts.animate)
		end
		parts.animate:setParent(character)
	end

	return parts
end

function FakeAvatar.createLocalPlayer()
	return {
		UserId = 1,
		Name = "LocalPlayer",
		Character = nil,
	}
end

return FakeAvatar
