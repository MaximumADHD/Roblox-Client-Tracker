--!nonstrict
-- Builders for fake players and characters used by the player tracker tests.

local FakeInstance = require(script.Parent.FakeInstance)
local createFakeSignal = require(script.Parent.createFakeSignal)

local FakeCharacters = {}

function FakeCharacters.createStreamTrack()
	local track = {
		Priority = nil,
		weight = nil,
		playing = false,
		paused = false,
		destroyed = false,
		stopCount = 0,
		adjustWeightCalls = {},
	}
	function track:Play(fadeTime, weight)
		self.playing = true
		self.weight = weight
	end
	function track:Stop()
		self.playing = false
		self.stopCount += 1
	end
	function track:AdjustWeight(weight)
		self.weight = weight
		table.insert(self.adjustWeightCalls, weight)
	end
	function track:TogglePause(paused)
		self.paused = paused
	end
	function track:Destroy()
		self.destroyed = true
	end
	return track
end

function FakeCharacters.createAnimator()
	local animator = FakeInstance.new("Animator")
	animator.loadedTracks = {}
	local function load()
		local track = FakeCharacters.createStreamTrack()
		table.insert(animator.loadedTracks, track)
		return track
	end
	function animator:LoadStreamAnimation(_animation)
		return load()
	end
	function animator:LoadStreamAnimationV2(_animation, _player)
		return load()
	end
	return animator
end

function FakeCharacters.createHumanoid()
	local humanoid = FakeInstance.new("Humanoid")
	humanoid.EmoteTriggered = createFakeSignal()
	humanoid.Died = createFakeSignal()
	return humanoid
end

-- options.faceControls: add a FaceControls under the head (dynamic head)
-- options.animator: add an Animator under the Humanoid (default true)
-- options.humanoid: add a Humanoid (default true)
function FakeCharacters.createCharacter(options)
	options = options or {}
	local character = FakeInstance.new("Model", "Character")

	local head = FakeInstance.new("MeshPart", "Head")
	head:setParent(character)
	local faceControls
	if options.faceControls then
		faceControls = FakeInstance.new("FaceControls")
		faceControls:setParent(head)
	end

	local humanoid, animator
	if options.humanoid ~= false then
		humanoid = FakeCharacters.createHumanoid()
		humanoid:setParent(character)
		if options.animator ~= false then
			animator = FakeCharacters.createAnimator()
			animator:setParent(humanoid)
		end
	end

	return {
		model = character,
		head = head,
		faceControls = faceControls,
		humanoid = humanoid,
		animator = animator,
	}
end

function FakeCharacters.createPlayer(userId, name)
	return {
		UserId = userId,
		Name = name or ("Player" .. tostring(userId)),
		Character = nil,
		CharacterAdded = createFakeSignal(),
		CharacterRemoving = createFakeSignal(),
		Chatted = createFakeSignal(),
	}
end

-- Spawns a character the way the engine does: parent it into the DataModel,
-- assign player.Character, then fire CharacterAdded.
function FakeCharacters.spawn(player, character, dataModelRoot)
	character.model:setParent(dataModelRoot)
	player.Character = character.model
	player.CharacterAdded:Fire(character.model)
end

-- Removes a character the way the engine does on respawn/leave.
function FakeCharacters.despawn(player)
	local model = player.Character
	if model then
		player.CharacterRemoving:Fire(model)
		player.Character = nil
		model:setParent(nil)
	end
end

function FakeCharacters.createPlayersService()
	local service = {
		LocalPlayer = nil,
		_players = {},
		PlayerAdded = createFakeSignal(),
		PlayerRemoving = createFakeSignal(),
	}
	function service:GetPlayers()
		return table.clone(self._players)
	end
	function service:addPlayer(player)
		table.insert(self._players, player)
		self.PlayerAdded:Fire(player)
	end
	function service:removePlayer(player)
		self.PlayerRemoving:Fire(player)
		local index = table.find(self._players, player)
		if index then
			table.remove(self._players, index)
		end
	end
	return service
end

return FakeCharacters
