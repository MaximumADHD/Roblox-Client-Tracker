--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local EmoteSkinningController = require(script.Parent.EmoteSkinningController)

-- Read with the same accessor the controller uses, after it has defined them.
local FFlagUseClassLookup = game:GetFastFlag("EmoteSkinningDisableUseClassLookup")
local FFlagCleanupCharacterConnections = game:GetFastFlag("EmoteSkinningDisableCleanupCharacterConnections")

local THRESHOLD = 0.1
local JOINT_CLASSES = { "Motor6D", "AnimationConstraint", "BallSocketConstraint", "Weld", "RigidConstraint" }

local function createSignal()
	local listeners = {}
	local signal = {}
	function signal:Connect(callback)
		local connection = { Connected = true }
		listeners[connection] = callback
		function connection.Disconnect()
			connection.Connected = false
			listeners[connection] = nil
		end
		return connection
	end
	function signal:Fire(...)
		for connection, callback in table.clone(listeners) do
			if connection.Connected then
				callback(...)
			end
		end
	end
	function signal:getListenerCount()
		local count = 0
		for _ in listeners do
			count += 1
		end
		return count
	end
	return signal
end

local function createNode(className, children)
	local node = { ClassName = className, _children = children or {} }
	function node:IsA(name)
		return self.ClassName == name
	end
	function node:GetDescendants()
		local result = {}
		for _, child in self._children do
			table.insert(result, child)
			for _, descendant in child:GetDescendants() do
				table.insert(result, descendant)
			end
		end
		return result
	end
	function node:FindFirstChildOfClass(name)
		for _, child in self._children do
			if child.ClassName == name then
				return child
			end
		end
		return nil
	end
	function node:WaitForChild(name)
		local child = self:FindFirstChildOfClass(name)
		assert(child, "fake WaitForChild would yield forever for " .. name)
		return child
	end
	return node
end

local function createJoint(className, enableSkinning)
	local joint = createNode(className)
	joint.EnableSkinning = if enableSkinning == nil then true else enableSkinning
	return joint
end

local function createAnimator()
	local animator = createNode("Animator")
	animator.AnimationPlayed = createSignal()
	return animator
end

-- options.animator (default true), options.humanoid (default true), options.joints
local function createCharacter(options)
	options = options or {}
	local joints = options.joints or {}
	if not options.joints then
		for _, className in JOINT_CLASSES do
			table.insert(joints, createJoint(className))
		end
	end
	local part = createNode("MeshPart", joints)
	local character = createNode("Model", { part })
	local humanoid, animator
	if options.humanoid ~= false then
		humanoid = createNode("Humanoid")
		if options.animator ~= false then
			animator = createAnimator()
			table.insert(humanoid._children, animator)
		end
		table.insert(character._children, humanoid)
	end
	return {
		model = character,
		humanoid = humanoid,
		animator = animator,
		joints = joints,
		part = part,
	}
end

local function createTrack(animationId, options)
	options = options or {}
	return {
		Animation = if animationId == nil then nil else { AnimationId = animationId },
		IsPlaying = if options.isPlaying == nil then true else options.isPlaying,
		Stopped = createSignal(),
	}
end

local function allSkinning(character)
	local values = {}
	for _, joint in character.joints do
		table.insert(values, joint.EnableSkinning)
	end
	return values
end

local function createPlayer(character)
	return {
		Character = character and character.model,
		CharacterAdded = createSignal(),
		CharacterRemoving = createSignal(),
	}
end

describe("EmoteSkinningController", function()
	local assets
	local insertService
	local players
	local controller

	-- Registers a fake asset: LoadAsset(id) returns a model containing an AnimationClip
	-- with these attributes, or a model without a clip when attributes is false.
	local function addAsset(id, attributes)
		assets[id] = attributes
	end

	beforeEach(function()
		assets = {}
		insertService = {
			LoadAsset = jest.fn(function(_, id)
				local attributes = assets[id]
				if attributes == nil then
					error("asset not found")
				end
				local children = {}
				if attributes then
					local clip = createNode("AnimationClip")
					function clip:GetAttribute(name)
						return attributes[name]
					end
					function clip:IsA(name)
						return name == "AnimationClip"
					end
					children = { clip }
				end
				local model = createNode("Model", children)
				model.destroyed = false
				function model:FindFirstChildWhichIsA(name, _recursive)
					for _, descendant in self:GetDescendants() do
						if descendant:IsA(name) then
							return descendant
						end
					end
					return nil
				end
				function model:Destroy()
					self.destroyed = true
				end
				return model
			end),
		}
		players = {
			_players = {},
			PlayerAdded = createSignal(),
		}
		function players:GetPlayers()
			return table.clone(self._players)
		end
		controller = EmoteSkinningController.new({
			Players = players,
			InsertService = insertService,
			spawn = function(callback, ...)
				callback(...)
			end,
			translationThreshold = THRESHOLD,
		})
	end)

	describe("getClipMetadata", function()
		it("SHOULD read the UGC emote attributes from the asset's AnimationClip", function()
			addAsset(123, { isUGCEmote = true, maxPartTranslation = 2.5 })

			expect(controller.getClipMetadata("rbxassetid://123")).toEqual({ isUGCEmote = true, maxTranslation = 2.5 })
		end)

		it("SHOULD default to a non-UGC clip with zero translation when attributes are missing", function()
			addAsset(5, {})

			expect(controller.getClipMetadata("rbxassetid://5")).toEqual({ isUGCEmote = false, maxTranslation = 0 })
		end)

		it("SHOULD ignore a non-numeric maxPartTranslation", function()
			addAsset(6, { isUGCEmote = true, maxPartTranslation = "big" })

			expect(controller.getClipMetadata("rbxassetid://6").maxTranslation).toBe(0)
		end)

		it("SHOULD only treat a literal true isUGCEmote as UGC", function()
			addAsset(7, { isUGCEmote = "true", maxPartTranslation = 5 })

			expect(controller.getClipMetadata("rbxassetid://7").isUGCEmote).toBe(false)
		end)

		it("SHOULD load each animation asset once and cache the result", function()
			addAsset(8, { isUGCEmote = true, maxPartTranslation = 1 })

			controller.getClipMetadata("rbxassetid://8")
			controller.getClipMetadata("rbxassetid://8")

			expect(insertService.LoadAsset).toHaveBeenCalledTimes(1)
		end)

		it("SHOULD return nil for an animation id without a number", function()
			expect(controller.getClipMetadata("not-an-id")).toBeNil()
			expect(insertService.LoadAsset).never.toHaveBeenCalled()
		end)

		it("SHOULD return nil when the asset fails to load", function()
			expect(controller.getClipMetadata("rbxassetid://999")).toBeNil()
		end)

		it("SHOULD return nil when the asset has no AnimationClip", function()
			addAsset(9, false)

			expect(controller.getClipMetadata("rbxassetid://9")).toBeNil()
		end)

		-- CLI-242713: failures are not cached, so every play of an animation the server can't
		-- load (e.g. one the place owner doesn't own) calls InsertService:LoadAsset again.
		it.skip("SHOULD not reload an asset that already failed to load", function()
			controller.getClipMetadata("rbxassetid://999")
			controller.getClipMetadata("rbxassetid://999")

			expect(insertService.LoadAsset).toHaveBeenCalledTimes(1)
		end)
	end)

	describe("skinning", function()
		local function addCharacter(options)
			local character = createCharacter(options)
			controller.onCharacterAdded(character.model)
			return character
		end

		it("SHOULD disable skinning on every joint class while a high-translation UGC emote plays", function()
			addAsset(1, { isUGCEmote = true, maxPartTranslation = 1 })
			local character = addCharacter()

			character.animator.AnimationPlayed:Fire(createTrack("rbxassetid://1"))

			expect(allSkinning(character)).toEqual({ false, false, false, false, false })
			expect(controller.hasActiveEmote(character.model)).toBe(true)
		end)

		it("SHOULD re-enable skinning when the emote stops", function()
			addAsset(1, { isUGCEmote = true, maxPartTranslation = 1 })
			local character = addCharacter()
			local track = createTrack("rbxassetid://1")
			character.animator.AnimationPlayed:Fire(track)

			track.Stopped:Fire()

			expect(allSkinning(character)).toEqual({ true, true, true, true, true })
			expect(controller.hasActiveEmote(character.model)).toBe(false)
		end)

		it("SHOULD leave non-joint descendants alone", function()
			addAsset(1, { isUGCEmote = true, maxPartTranslation = 1 })
			local other = createJoint("Attachment")
			local character = addCharacter({ joints = { other } })

			character.animator.AnimationPlayed:Fire(createTrack("rbxassetid://1"))

			expect(other.EnableSkinning).toBe(true)
		end)

		it.each({
			{ case = "not a UGC emote", attributes = { isUGCEmote = false, maxPartTranslation = 5 } },
			{
				case = "at the translation threshold",
				attributes = { isUGCEmote = true, maxPartTranslation = THRESHOLD },
			},
			{ case = "below the translation threshold", attributes = { isUGCEmote = true, maxPartTranslation = 0.01 } },
		})("SHOULD keep skinning on for an animation $case", function(row)
			addAsset(1, row.attributes)
			local character = addCharacter()

			character.animator.AnimationPlayed:Fire(createTrack("rbxassetid://1"))

			expect(allSkinning(character)).toEqual({ true, true, true, true, true })
		end)

		it("SHOULD keep skinning on when the emote already stopped before its metadata loaded", function()
			addAsset(1, { isUGCEmote = true, maxPartTranslation = 1 })
			local character = addCharacter()

			character.animator.AnimationPlayed:Fire(createTrack("rbxassetid://1", { isPlaying = false }))

			expect(allSkinning(character)).toEqual({ true, true, true, true, true })
		end)

		it.each({
			{ case = "no Animation", track = createTrack(nil) },
			{ case = "an empty AnimationId", track = createTrack("") },
		})("SHOULD ignore a track with $case", function(row)
			local character = addCharacter()

			character.animator.AnimationPlayed:Fire(row.track)

			expect(insertService.LoadAsset).never.toHaveBeenCalled()
		end)

		it("SHOULD track only the latest UGC emote", function()
			addAsset(1, { isUGCEmote = true, maxPartTranslation = 1 })
			addAsset(2, { isUGCEmote = true, maxPartTranslation = 1 })
			local character = addCharacter()
			local first = createTrack("rbxassetid://1")
			local second = createTrack("rbxassetid://2")
			character.animator.AnimationPlayed:Fire(first)
			character.animator.AnimationPlayed:Fire(second)

			first.Stopped:Fire()

			expect(allSkinning(character)).toEqual({ false, false, false, false, false })
			expect(first.Stopped:getListenerCount()).toBe(0)
		end)

		-- CLI-242712: Stopped forces EnableSkinning = true on every joint instead of restoring
		-- each joint's previous value, overwriting joints the experience set to false.
		it.skip("SHOULD restore each joint's original skinning setting when the emote stops", function()
			addAsset(1, { isUGCEmote = true, maxPartTranslation = 1 })
			local character = addCharacter({
				joints = { createJoint("Motor6D", true), createJoint("Weld", false) },
			})
			local track = createTrack("rbxassetid://1")
			character.animator.AnimationPlayed:Fire(track)

			track.Stopped:Fire()

			expect(allSkinning(character)).toEqual({ true, false })
		end)

		it("SHOULD stop tracking the emote when the character is removed", function()
			addAsset(1, { isUGCEmote = true, maxPartTranslation = 1 })
			local character = addCharacter()
			local track = createTrack("rbxassetid://1")
			character.animator.AnimationPlayed:Fire(track)

			controller.onCharacterRemoving(character.model)

			expect(controller.hasActiveEmote(character.model)).toBe(false)
			expect(track.Stopped:getListenerCount()).toBe(0)
		end)
	end)

	describe("character setup", function()
		if FFlagCleanupCharacterConnections then
			it("SHOULD disconnect AnimationPlayed when the character is removed", function()
				local character = createCharacter()
				controller.onCharacterAdded(character.model)
				expect(character.animator.AnimationPlayed:getListenerCount()).toBe(1)

				controller.onCharacterRemoving(character.model)

				expect(character.animator.AnimationPlayed:getListenerCount()).toBe(0)
				expect(controller.hasAnimationPlayedConnection(character.model)).toBe(false)
			end)

			it("SHOULD not double-connect when a character is added twice", function()
				local character = createCharacter()
				controller.onCharacterAdded(character.model)
				controller.onCharacterAdded(character.model)

				expect(character.animator.AnimationPlayed:getListenerCount()).toBe(1)
			end)
		end

		if FFlagUseClassLookup then
			it("SHOULD skip characters without a Humanoid", function()
				local character = createCharacter({ humanoid = false })

				expect(function()
					controller.onCharacterAdded(character.model)
				end).never.toThrow()
			end)

			-- CLI-242714: with class lookup on, a character whose Animator is created after
			-- CharacterAdded is never hooked, so its UGC emotes never disable skinning.
			it.skip("SHOULD hook an Animator that is created after the character spawns", function()
				addAsset(1, { isUGCEmote = true, maxPartTranslation = 1 })
				local character = createCharacter({ animator = false })
				controller.onCharacterAdded(character.model)

				local animator = createAnimator()
				table.insert(character.humanoid._children, animator)
				animator.AnimationPlayed:Fire(createTrack("rbxassetid://1"))

				expect(allSkinning(character)).toEqual({ false, false, false, false, false })
			end)
		end

		it("SHOULD set up existing players and players who join later", function()
			local existing = createCharacter()
			local existingPlayer = createPlayer(existing)
			table.insert(players._players, existingPlayer)

			controller.start()
			local joining = createCharacter()
			local joiningPlayer = createPlayer(nil)
			players.PlayerAdded:Fire(joiningPlayer)
			joiningPlayer.CharacterAdded:Fire(joining.model)

			expect(existing.animator.AnimationPlayed:getListenerCount()).toBe(1)
			expect(joining.animator.AnimationPlayed:getListenerCount()).toBe(1)
		end)
	end)
end)
