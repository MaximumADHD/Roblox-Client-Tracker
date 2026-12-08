--!strict
-- Disables skinning on character joints while a UGC emote with significant bone
-- translation plays, and re-enables it when the emote stops.
--
-- The body of ServerCoreScripts/EmoteSkinningDisable, with its dependencies
-- injected so it can be unit tested. That script wires the real services in.

local Flags = script.Parent.Parent.Parent.Common.Flags
local FFlagEmoteSkinningDisableUseClassLookup = require(Flags.FFlagEmoteSkinningDisableUseClassLookup)
local FFlagEmoteSkinningDisableCleanupCharacterConnections =
	require(Flags.FFlagEmoteSkinningDisableCleanupCharacterConnections)
local FIntTranslationThresholdMillistuds = require(Flags.FIntUGCEmoteSkinningDisableTranslationThresholdMillistuds)

export type Dependencies = {
	Players: any,
	InsertService: any,
	spawn: any?,
	translationThreshold: number?,
}

local EmoteSkinningController = {}

function EmoteSkinningController.new(deps: Dependencies)
	local Players = deps.Players
	local InsertService = deps.InsertService
	local spawn: any = deps.spawn or task.spawn
	local TRANSLATION_THRESHOLD = deps.translationThreshold or FIntTranslationThresholdMillistuds * 0.001

	local clipMetadataCache: { [string]: { isUGCEmote: boolean, maxTranslation: number } } = {}

	local function getClipMetadata(animationId: string): { isUGCEmote: boolean, maxTranslation: number }?
		if clipMetadataCache[animationId] then
			return clipMetadataCache[animationId]
		end

		local numericId = tonumber(animationId:match("%d+"))
		if not numericId then
			return nil
		end

		local success, model = pcall(function()
			return InsertService:LoadAsset(numericId)
		end)

		if not success or not model then
			return nil
		end

		local clip = model:FindFirstChildWhichIsA("AnimationClip", true)
		if not clip then
			model:Destroy()
			return nil
		end

		local isUGCEmote = clip:GetAttribute("isUGCEmote")
		local maxTranslation = clip:GetAttribute("maxPartTranslation")

		model:Destroy()

		local metadata = {
			isUGCEmote = isUGCEmote == true,
			maxTranslation = (typeof(maxTranslation) == "number") and maxTranslation or 0,
		}
		clipMetadataCache[animationId] = metadata
		return metadata
	end

	local function setAllJointsSkinning(character: any, enabled: boolean)
		for _, descendant in character:GetDescendants() do
			if
				descendant:IsA("Motor6D")
				or descendant:IsA("AnimationConstraint")
				or descendant:IsA("BallSocketConstraint")
				or descendant:IsA("Weld")
				or descendant:IsA("RigidConstraint")
			then
				(descendant :: any).EnableSkinning = enabled
			end
		end
	end

	local activeEmoteConnections: { [any]: any } = {}
	local animationPlayedConnections: { [any]: any } = {}

	local function clearActiveEmoteConnection(character: any)
		if activeEmoteConnections[character] then
			activeEmoteConnections[character]:Disconnect()
			activeEmoteConnections[character] = nil
		end
	end

	local function clearAnimationPlayedConnection(character: any)
		if animationPlayedConnections[character] then
			animationPlayedConnections[character]:Disconnect()
			animationPlayedConnections[character] = nil
		end
	end

	local function onCharacterRemoving(character: any)
		clearActiveEmoteConnection(character)
		if FFlagEmoteSkinningDisableCleanupCharacterConnections then
			clearAnimationPlayedConnection(character)
		end
	end

	local function onAnimationPlayed(character: any, track: any)
		local animation = track.Animation
		if not animation then
			return
		end

		local animId = animation.AnimationId
		if animId == "" then
			return
		end

		spawn(function()
			local metadata = getClipMetadata(animId)
			if not metadata or not metadata.isUGCEmote then
				return
			end
			if metadata.maxTranslation <= TRANSLATION_THRESHOLD then
				return
			end
			if not track.IsPlaying then
				return
			end

			clearActiveEmoteConnection(character)

			setAllJointsSkinning(character, false)

			activeEmoteConnections[character] = track.Stopped:Connect(function()
				setAllJointsSkinning(character, true)
				clearActiveEmoteConnection(character)
			end)
		end)
	end

	local function onCharacterAdded(character: any)
		local animator: any
		if FFlagEmoteSkinningDisableUseClassLookup then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end

			animator = humanoid:FindFirstChildOfClass("Animator")
			if not animator then
				return
			end
		else
			local humanoid = character:WaitForChild("Humanoid")
			animator = humanoid:WaitForChild("Animator")
		end

		local connection = animator.AnimationPlayed:Connect(function(track)
			onAnimationPlayed(character, track)
		end)

		if FFlagEmoteSkinningDisableCleanupCharacterConnections then
			clearAnimationPlayedConnection(character)
			animationPlayedConnections[character] = connection
		end
	end

	local function onPlayerAdded(player: any)
		if player.Character then
			onCharacterAdded(player.Character)
		end
		player.CharacterAdded:Connect(onCharacterAdded)
		player.CharacterRemoving:Connect(onCharacterRemoving)
	end

	local controller = {}

	function controller.start()
		for _, player in Players:GetPlayers() do
			spawn(onPlayerAdded, player)
		end
		Players.PlayerAdded:Connect(onPlayerAdded)
	end

	controller.onPlayerAdded = onPlayerAdded
	controller.onCharacterAdded = onCharacterAdded
	controller.onCharacterRemoving = onCharacterRemoving
	controller.getClipMetadata = getClipMetadata

	-- Read-only views of internal state, for diagnostics and tests.
	function controller.hasActiveEmote(character: any): boolean
		return activeEmoteConnections[character] ~= nil
	end
	function controller.hasAnimationPlayedConnection(character: any): boolean
		return animationPlayedConnections[character] ~= nil
	end

	return controller
end

return EmoteSkinningController
