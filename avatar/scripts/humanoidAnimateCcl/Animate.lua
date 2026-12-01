--!nonstrict
--[[
	Animate: the CCL Animate, the character Animate script that the CCL (Character Controller Library) / AbilityManager
	provides in the AvatarAbilities library. It plays what the base AnimationGraph does not own,
	tools and emotes, and keeps the humanoid pose bookkeeping those depend on. Locomotion clips (idle, walk, run, jump,
	fall, swim, climb, sit) are the graph's.

	Shipping a script named "Animate" in StarterCharacterScripts stops the engine from injecting its own, so this one stands
	in for all of them, in both authority modes. It draws on several Legacy Animate scripts (the Humanoid-based ones the engine
	injects otherwise; game-engine Client/content/avatar/scripts), so each behavior below names where it comes from and what
	covers it. Those scripts:
	  SAuth  humanoidAnimateSAuth/humanoidAnimateSAuth.lua (Server Authority; both rigs)
	  R15    humanoidAnimateR15.lua (legacy / Client Authority; R15)
	  R6     humanoidAnimatePlayEmote.rbxm (legacy / Client Authority; R6)
	  RUN    humanoidAnimateSAuth/RunAnimate.Client.lua and RunAnimate.Server.lua (what starts SAuth)
	Parity with the Legacy Animate is validated behaviorally, not by a source diff. Reviewed against engine commit a851be616 (2026-10-30)
	for SAuth, R15 and R6; scripts/animate-engine-diff.sh lists what the engine has changed since.

	  Behavior                                   Legacy Animate         Here                                Test (animation/)
	  Tool clips from the Handle's "State"       SAuth                  updateToolAnimations                tool_actions
	  Classic toolanim StringValue, consumed;    R15, R6 (SAuth         getLegacyToolAnim,                  tool_actions
	    Client Authority only                      ignores it)            updateToolAnimations
	  Default emote clips and looping (wave,     SAuth, R15, R6         DEFAULT_ANIMS,                      emote_actions
	    point, dance, laugh, cheer); R6 dance                             DEFAULT_EMOTE_LOOPING_OVERRIDES,    (wave, point, dance)
	    picks dance1-3                                                    transitionToQueuedEmote
	  Emote request through the replicated       SAuth                  setupEmotes, fireEmote,             emote_actions
	    EmoteAction (Server Authority)                                    pollEmoteInput
	  PlayEmote(name) under Client Authority,    R15, R6                requestEmote, pollEmoteInput        emote_actions
	    returning the track
	  PlayEmote(Animation), an owned or custom   R15, R6 (SAuth         requestEmote                        emote_actions
	    emote; Client Authority only               rejects it)
	  Legacy "/e <emote>" chat hook, Client      R15, R6                setupEmotes                         none
	    Authority, unless the engine removed it
	  Emote starts only from the Standing pose;  SAuth, R15, R6         queueEmotePose, onRunning,          emote (Disabled)
	    movement cancels it                                               processHumanoidStateChanges
	  Dead, FallingDown, GettingUp,              SAuth, R15, R6         stepAnimate                         none
	    PlatformStanding and Flying end an emote
	  Custom clips under Animate/<set> (tools    SAuth, R15, R6         configureAnimationSet,              dynamic_emote_override_cleanup
	    and emotes), gated by                                             AnimationOverrides                  (the custom_animation_overrides
	    AllowCustomAnimations or                                                                              tests are Disabled)
	    PerCharacterAnimationPacks, rebuilt
	    when they change; a bad id is skipped
	  Weighted pick among a set's clips          SAuth, R15, R6         rollAnimation, getFrameRng          none
	  Animation state kept in HumanoidRootPart   SAuth                  AnimationStateAttributesType,       none
	    attributes, stepped in BindToAnimation                            stepAnimate
	  Animation speed scale from HipHeight and   SAuth, R15             getHeightScale (feeds only          none
	    ScaleDampeningPercent                                             onRunning's emote threshold)
	  Runners: the client enables prediction     RUN                    RunClient.local, RunServer.legacyServer   none
	    for its own character; the server runs
	    every character

	Deliberate differences from the Legacy Animate:
	  1. No locomotion: no idle, walk, run, jump, fall, climb, swim or sit clips, no playback speed from movement, no idle
	     fidget, and no stopAllAnimations at startup (SAuth's would destroy the base graph's track).
	  2. One script for both authority modes. SAuth gates on `isSimulated` (GetPredictionStatus ~= None), which blocks the
	     owning client under Client Authority, where prediction is None. Here the server drives only instances it simulates
	     (`isPredicted`, pcall-guarded) and the owning client always drives its own character (RunClient turns prediction on).
	  3. Each authority mode keeps its own Legacy Animate behavior where it differs: toolanim, PlayEmote(Animation) and the /e hook are
	     Client Authority only; a Server Authority request goes through the replicated EmoteAction and takes names only.
	  4. Emotes play at AnimationPriority.Action, not the Legacy Animate's Core, so they outrank the base pose, which keeps playing while the
	     character stands (Core < Idle would mask a Core emote).
	  5. The emote being played is stopped by its rollback-persisted id (`currentAnimId`), not by SAuth's snapshot of every
	     configured id at setup, so a custom emote added later cannot leak through a transition.
	  6. A custom emote keeps the looping its clip was authored with, and is not ended while its clip is still downloading.
	  7. Override children are read by the shared reader (AvatarAbilities/Animation/AnimationOverrides; this file carries a
	     copy that scripts/check-animation-self-contained.sh keeps identical), so this script and the base graph honor the
	     same overrides. Only tool and emote overrides are read here; locomotion overrides are the graph's
	     (Animation/ClassicLocomotionGraph).
	  8. A malformed or unloadable override id is skipped (preload and play are pcall-guarded; a request whose clip cannot
	     load is dropped) instead of failing the script.

	Not reproduced: R6 procedural limb motion (the Motor6D sway while Dead, GettingUp, FallingDown or PlatformStanding),
	keyframe-driven emote ends (an emote ends by timer, as in SAuth), and the single-collider leg-chain scale (getHeightScale
	uses HipHeight). Mood animations are not this script's: the engine injects them into any Animate.
]]

local StarterPlayer = game:GetService("StarterPlayer")

-- A resolved override candidate: the developer-parented Animation + its weight.
export type OverrideEntry = { anim: Animation, weight: number }

-- The override-reading contract of AvatarAbilities/Animation/AnimationOverrides, which the graph's override bindings use.
-- Engine content can require only the library's root module, so this script cannot require that module and carries a
-- copy of the two functions. check-animation-self-contained.sh keeps the copies identical.
local AnimationOverrides = {}

-- BEGIN SHARED OVERRIDE READER: copied verbatim into the CCL Animate script, which engine content cannot require this
-- module from. scripts/check-animation-self-contained.sh fails if the two copies differ.
-- Whether developer/tool/AvatarSettings custom animations are honored. Read defensively
-- (pcall) exactly as the engine script does — the property can be inaccessible in some
-- contexts, in which case overrides are allowed. Given the Animate instance, a true `PerCharacterAnimationPacks` attribute on
-- it allows them whatever the property holds, as the engine's Animate scripts do.
function AnimationOverrides.allowsCustomAnimations(animateInstance: Instance?): boolean
	if animateInstance and animateInstance:GetAttribute("PerCharacterAnimationPacks") == true then
		return true
	end
	local allow = true
	local ok = pcall(function()
		allow = StarterPlayer.AllowCustomAnimations
	end)
	if not ok then
		allow = true
	end
	return allow
end

-- Override Animation children parented under `animateInstance` for `poseName`, each with its
-- Weight (default 1) — or nil when custom animations are disallowed or none are present. This
-- is the exact child-reading the engine's configureAnimationSet performs.
function AnimationOverrides.readOverrideEntries(animateInstance: Instance, poseName: string): { OverrideEntry }?
	if not AnimationOverrides.allowsCustomAnimations(animateInstance) then
		return nil
	end
	local config = animateInstance:FindFirstChild(poseName)
	if not config then
		return nil
	end
	local entries: { OverrideEntry } = {}
	for _, child in ipairs(config:GetChildren()) do
		if child:IsA("Animation") then
			local weight = 1
			local weightObject = child:FindFirstChild("Weight")
			-- Only a finite number counts: another kind of value, or NaN or infinity, would break the callers' sorting and
			-- weight arithmetic, so such a Weight is ignored like a missing one.
			if weightObject and (weightObject:IsA("NumberValue") or weightObject:IsA("IntValue")) then
				local value = (weightObject :: NumberValue | IntValue).Value
				if value == value and value ~= math.huge and value ~= -math.huge then
					weight = value
				end
			end
			table.insert(entries, { anim = child, weight = weight })
		end
	end
	if #entries == 0 then
		return nil
	end
	return entries
end
-- END SHARED OVERRIDE READER

local module = {}

-- State stored in HumanoidRootPart/Humanoid for Server Authority rollback:
export type AnimationStateAttributesType = {
	-- Previous humanoid state to check for changes:
	previousHumanoidState: Enum.HumanoidStateType,
	previousHumanoidSpeed: number,
	-- Details of what's currently playing:
	pose: string, -- What "pose"/animation am I currently doing?
	currentAnimId: number, -- numeric asset ID of the track that's currently playing.  Poses may correspond to mutliple animationIDs, so this further disambiguates pose.
	-- Time until next pose/animation (0 means the next animation should start immediately once queued):
	currentAnimTimeRemaining: number,
	-- Details for the next animation I want to transition to:
	queuedPose: string, -- What pose I'm transitioning to next. Only an "EMOTE_<name>" queuedPose plays a clip now; locomotion poses are bookkeeping-only (the abilities play those).
	queuedTransitionTime: number, -- Once currentAnimTimeRemaining hits 0, how quickly do I fade out from that animation to this?
	-- Am I playing an emote?
	currentlyPlayingEmote: boolean,
	-- Last EmoteAction value we acted on, so we can tell when a new emote is requested:
	lastEmoteFireValue: number,
	-- Properties for tracking tool animations (they run in parallel to the main pose animations):
	previousToolState: string,
	queuedToolAnimName: string,
	toolAnimationTimeRemaining: number,
}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

--------------------------------------------------------------------------------
-- CONSTANTS (rig-independent)
--------------------------------------------------------------------------------

local DEFAULT_TRANSITION_TIME = 0.1
local JUMP_TRANSITION_TIME = DEFAULT_TRANSITION_TIME
local CLIMB_TRANSITION_TIME = DEFAULT_TRANSITION_TIME
local EMOTE_TRANSITION_TIME = DEFAULT_TRANSITION_TIME
local TOOL_TRANSITION_TIME = DEFAULT_TRANSITION_TIME
local SIT_TRANSITION_TIME = 0.5

local TOOL_ANIM_DURATION = 0.3

-- R15 only, but harmless to define. Used by the emote-aware Running/Standing pose threshold in onRunning.
local HUMANOID_HIP_HEIGHT = 2

-- for R6, /emote dance --> randomly selects from dance1/dance2/dance3
local DANCE_OPTIONS_R6 = { "dance1", "dance2", "dance3" }

local TOOL_ANIM_MAP = {
	None = "toolnone",
	Slash = "toolslash",
	Lunge = "toollunge",
}
local TOOL_ANIM_NAMES = {}
for _, animName in pairs(TOOL_ANIM_MAP) do
	TOOL_ANIM_NAMES[animName] = true
end
------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------

-- Extract the numeric asset ID from any animation ID format:
-- "rbxassetid://69420666" → 69420666
-- "http://www.roblox.com/asset/?id=10921259953" → 10921259953
local function extractAnimIdNumber(animationId)
	return tonumber(tostring(animationId):match("%d+")) or -1
end

function module.setupAnimation(character: Model)
	local humanoid = character:WaitForChild("Humanoid")
	local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
	local isR6 = (humanoid.RigType == Enum.HumanoidRigType.R6)
	local animator = humanoid:FindFirstChildOfClass("Animator")
	local animateParent = script
	if not animator then
		warn("Animator not found!")
		return
	end

	--------------------------------------------------------------------------------
	-- isR6-DEPENDENT CONSTANTS
	--------------------------------------------------------------------------------

	local RUNNING_TRANSITION_TIME = if isR6 then 0.1 else 0.2
	local FALL_TRANSITION_TIME = if isR6 then 0.3 else 0.2
	local LANDING_TRANSITION_TIME = if isR6 then DEFAULT_TRANSITION_TIME else 0.2

	--------------------------------------------------------------------------------
	-- DEFAULT ANIMATION IDS
	--------------------------------------------------------------------------------

	local DEFAULT_ANIMS
	if isR6 then
		-- Locomotion poses (idle/walk/jump/fall/climb/sit) are the base graph's now — only tool +
		-- emote clips remain here.
		DEFAULT_ANIMS = {
			toolnone = { { id = "http://www.roblox.com/asset/?id=182393478", weight = 10 } },
			toolslash = { { id = "http://www.roblox.com/asset/?id=129967390", weight = 10 } },
			toollunge = { { id = "http://www.roblox.com/asset/?id=129967478", weight = 10 } },
			wave = { { id = "http://www.roblox.com/asset/?id=128777973", weight = 10 } },
			point = { { id = "http://www.roblox.com/asset/?id=128853357", weight = 10 } },
			dance1 = {
				{ id = "http://www.roblox.com/asset/?id=182435998", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=182491037", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=182491065", weight = 10 },
			},
			dance2 = {
				{ id = "http://www.roblox.com/asset/?id=182436842", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=182491248", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=182491277", weight = 10 },
			},
			dance3 = {
				{ id = "http://www.roblox.com/asset/?id=182436935", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=182491368", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=182491423", weight = 10 },
			},
			laugh = { { id = "http://www.roblox.com/asset/?id=129423131", weight = 10 } },
			cheer = { { id = "http://www.roblox.com/asset/?id=129423030", weight = 10 } },
		}
	else
		-- Locomotion poses (idle/walk/run/swim/swimidle/jump/fall/climb/sit) are the base graph's now
		-- — only tool + emote clips remain here.
		DEFAULT_ANIMS = {
			toolnone = { { id = "http://www.roblox.com/asset/?id=507768375", weight = 10 } },
			toolslash = { { id = "http://www.roblox.com/asset/?id=522635514", weight = 10 } },
			toollunge = { { id = "http://www.roblox.com/asset/?id=522638767", weight = 10 } },
			wave = { { id = "http://www.roblox.com/asset/?id=507770239", weight = 10 } },
			point = { { id = "http://www.roblox.com/asset/?id=507770453", weight = 10 } },
			dance = {
				{ id = "http://www.roblox.com/asset/?id=507771019", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=507771955", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=507772104", weight = 10 },
			},
			dance2 = {
				{ id = "http://www.roblox.com/asset/?id=507776043", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=507776720", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=507776879", weight = 10 },
			},
			dance3 = {
				{ id = "http://www.roblox.com/asset/?id=507777268", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=507777451", weight = 10 },
				{ id = "http://www.roblox.com/asset/?id=507777623", weight = 10 },
			},
			laugh = { { id = "http://www.roblox.com/asset/?id=507770818", weight = 10 } },
			cheer = { { id = "http://www.roblox.com/asset/?id=507770677", weight = 10 } },
		}
	end

	-- Overrides of looping behavior for default emotes:
	local DEFAULT_EMOTE_LOOPING_OVERRIDES = {
		wave = { looping = false },
		point = { looping = false },
		dance = { looping = true },
		dance2 = { looping = true },
		dance3 = { looping = true },
		laugh = { looping = false },
		cheer = { looping = false },
	}
	if isR6 then
		-- In R6, dance randomly maps to dance1/dance2/dance3, so we need to set looping overrides for those instead of dance:
		DEFAULT_EMOTE_LOOPING_OVERRIDES["dance1"] = { looping = true }
	end

	-- This will get updated later in this function if custom tool animations are added:
	local toolAnimIds = {}
	for _, animName in pairs(TOOL_ANIM_MAP) do
		for _, variant in ipairs(DEFAULT_ANIMS[animName]) do
			toolAnimIds[extractAnimIdNumber(variant.id)] = true
		end
	end

	local animTable = {}
	local preloadedAnims = {}

	-- Time-based deterministic RNG
	-- Both client and server share the same simulation time() and userId,
	-- so seeding with f(time(), userId) produces identical rolls on both sides.
	local frameRng = nil -- Lazily created on first rollAnimation call per frame
	local player = Players:GetPlayerFromCharacter(character)
	local animateUserId = if player then player.UserId else 0

	--------------------------------------------------------------------------------
	-- HELPER FUNCTIONS
	--------------------------------------------------------------------------------

	local function stopToolAnimations(transitionTime, animTracks)
		transitionTime = transitionTime or 0
		for _, track in ipairs(animTracks or animator:GetPlayingAnimationTracks()) do
			local animation = track.Animation
			-- A track with no Animation (the base graph's, when a client adopts the server's) is not a tool track.
			if not animation or toolAnimIds[extractAnimIdNumber(animation.AnimationId)] == nil then
				continue
			end
			if track.IsPlaying then
				track:Stop(transitionTime)
			end
		end
	end

	-- Track objects may be replaced during Server Authority reconciliation, so active emote ownership is persisted
	-- as currentAnimId. Stop every matching playing generation rather than retaining a fragile object reference.
	local function stopPlayingAnimationsFromID(animationId, transitionTime, animTracks)
		for _, animTrack in ipairs(animTracks or animator:GetPlayingAnimationTracks()) do
			local animation = animTrack.Animation
			if animTrack.IsPlaying and animation and extractAnimIdNumber(animation.AnimationId) == animationId then
				animTrack:Stop(transitionTime or 0)
			end
		end
	end

	-- Return the first track matching the animationId
	local function getAnimationTrackFromID(animationId, animTracks)
		if not animTracks then
			animTracks = animator:GetPlayingAnimationTracks()
		end
		for _, animTrack in ipairs(animTracks) do
			local animation = animTrack.Animation
			if animation and extractAnimIdNumber(animation.AnimationId) == animationId then
				return animTrack
			end
		end
		return nil
	end

	-- Check if the track with the same animationID exists already.  If it does, just reuse that one.
	-- Otherwise load a new one.
	-- A bad / malformed override id must not crash animation for the whole character, so every load of a
	-- configured clip goes through here. Returns nil (after a Studio warning) when the clip cannot be loaded.
	local function tryLoadAnimation(animation, what)
		local ok, animTrack = pcall(function()
			return animator:LoadAnimation(animation)
		end)
		if ok then
			return animTrack
		end
		if RunService:IsStudio() then
			warn(
				"[AvatarAbilities] Animate: failed to load animation "
					.. tostring(animation.AnimationId)
					.. " for "
					.. what
					.. " — skipping"
			)
		end
		return nil
	end

	-- Returns nil when the clip cannot be loaded (see tryLoadAnimation).
	local function loadUniqueAnimation(animation, animTracks, what)
		local animationId = extractAnimIdNumber(animation.AnimationId)
		local animTrack = getAnimationTrackFromID(animationId, animTracks)
		if animTrack ~= nil then
			return animTrack
		else
			return tryLoadAnimation(animation, what)
		end
	end

	--------------------------------------------------------------------------------
	-- SCALE HELPERS
	--------------------------------------------------------------------------------

	local function getHeightScale()
		if isR6 or not humanoid.AutomaticScalingEnabled then
			-- When auto scaling is not enabled, the rig scale stands in for
			-- a computed scale.
			return character:GetScale()
		end

		local hipHeight = humanoid.HipHeight
		local scale = hipHeight / HUMANOID_HIP_HEIGHT
		local AnimationSpeedDampeningObject = animateParent:FindFirstChild("ScaleDampeningPercent")
		if AnimationSpeedDampeningObject ~= nil then
			scale = 1 + (hipHeight - HUMANOID_HIP_HEIGHT) * AnimationSpeedDampeningObject.Value / HUMANOID_HIP_HEIGHT
		end
		return scale
	end

	--------------------------------------------------------------------------------
	-- HELPER FUNCTIONS FOR CONFIGURING ANIMATION SET
	--------------------------------------------------------------------------------

	local function getFrameRng()
		if frameRng == nil then
			-- Combine simulation time and userId into a deterministic seed.
			-- XOR mixes in the userId so different players on the same server
			-- don't get identical sequences.
			local t = time()
			local timeBits = math.floor(t * 10000)
			local seed = bit32.bxor(timeBits, animateUserId)
			frameRng = Random.new(seed)
		end
		return frameRng
	end

	local function rollAnimation(animName)
		local animSet = animTable[animName]
		if animSet == nil then
			return 1
		end
		local totalWeight = animSet.totalWeight
		if totalWeight == nil or totalWeight <= 0 or animSet.count <= 1 then
			return 1
		end

		-- Lazily create a deterministic RNG for this frame, seeded from time() + userId.
		-- Both client and server see the same time() during this simulation step,
		-- so they produce identical rolls without needing attribute storage.
		local rng = getFrameRng()
		local roll = rng:NextInteger(1, totalWeight)

		local idx = 1
		local count = animSet.count
		while idx <= count do
			local entry = animSet[idx]
			if roll <= entry.weight then
				break
			end
			roll = roll - entry.weight
			idx = idx + 1
		end
		return idx
	end

	local function configureAnimationSet(name, fileList)
		local existingSet = animTable[name]
		if existingSet ~= nil then
			for _, connection in ipairs(existingSet.connections) do
				connection:Disconnect()
			end
		end
		local animSet = {}
		animSet.count = 0
		animSet.totalWeight = 0
		animSet.connections = {}
		animTable[name] = animSet

		-- Custom-override children (AllowCustomAnimations-gated) come from the shared reader so this
		-- script and the abilities' animation honor the same overrides. Arm reactivity on the folder
		-- even when it is currently empty, so an override added after setup rebuilds the set.
		local config = animateParent:FindFirstChild(name)
		if AnimationOverrides.allowsCustomAnimations(animateParent) and config ~= nil then
			table.insert(
				animSet.connections,
				config.ChildAdded:Connect(function(_child)
					configureAnimationSet(name, fileList)
				end)
			)
			table.insert(
				animSet.connections,
				config.ChildRemoved:Connect(function(_child)
					configureAnimationSet(name, fileList)
				end)
			)

			local overrideEntries = AnimationOverrides.readOverrideEntries(animateParent, name)
			if overrideEntries then
				for _, override in ipairs(overrideEntries) do
					local childPart = override.anim
					animSet.count = animSet.count + 1
					animSet[animSet.count] = { anim = childPart, weight = override.weight }
					animSet.totalWeight = animSet.totalWeight + override.weight
					table.insert(
						animSet.connections,
						childPart.Changed:Connect(function(_property)
							configureAnimationSet(name, fileList)
						end)
					)
					table.insert(
						animSet.connections,
						childPart.ChildAdded:Connect(function(_property)
							configureAnimationSet(name, fileList)
						end)
					)
					table.insert(
						animSet.connections,
						childPart.ChildRemoved:Connect(function(_property)
							configureAnimationSet(name, fileList)
						end)
					)
				end
			end
		end

		-- fallback to defaults
		if animSet.count <= 0 then
			for idx, anim in ipairs(fileList) do
				local entry = {}
				entry.anim = Instance.new("Animation")
				entry.anim.Name = name
				entry.anim.AnimationId = anim.id
				entry.weight = anim.weight
				animSet[idx] = entry
				animSet.count = animSet.count + 1
				animSet.totalWeight = animSet.totalWeight + anim.weight
			end
		end

		-- Preload only this newly configured set. Previously configured sets are already represented in
		-- preloadedAnims, so rescanning the entire table after every set rebuild adds no behavior.
		for idx = 1, animSet.count do
			local anim = animSet[idx].anim
			local animIdNumber = extractAnimIdNumber(anim.AnimationId)

			-- Classify by the configured set: an override child can carry any name, so its own Name proves nothing.
			if TOOL_ANIM_NAMES[name] then
				toolAnimIds[animIdNumber] = true
			end

			if preloadedAnims[animIdNumber] == nil then
				-- Mark it preloaded either way so a failed id is not retried after every child change.
				tryLoadAnimation(anim, "pose '" .. tostring(name) .. "'")
				preloadedAnims[animIdNumber] = true
			end
		end
	end

	-- Setup animation objects
	local function scriptChildModified(child)
		local fileList = DEFAULT_ANIMS[child.Name]
		if fileList ~= nil then
			configureAnimationSet(child.Name, fileList)
		end
	end

	-- Configure set of valid animations:
	animateParent.ChildAdded:Connect(scriptChildModified)
	animateParent.ChildRemoved:Connect(scriptChildModified)
	for name, fileList in pairs(DEFAULT_ANIMS) do
		configureAnimationSet(name, fileList)
	end

	--------------------------------------------------------------------------------
	-- ANIMATION QUEUING
	--------------------------------------------------------------------------------

	local function queueAnimation(
		animState: AnimationStateAttributesType,
		nextPose,
		transitionTime,
		timeToNextAnimation
	)
		animState.queuedPose = nextPose
		animState.queuedTransitionTime = transitionTime or 0
		animState.currentAnimTimeRemaining = timeToNextAnimation or 0
	end

	--------------------------------------------------------------------------------
	-- HELPER FUNCTIONS FOR TOOL ANIMATIONS
	--------------------------------------------------------------------------------

	local function transitionToNextToolAnimation(animState: AnimationStateAttributesType, toolAnimName)
		local idx = rollAnimation(toolAnimName)
		local anim = animTable[toolAnimName][idx].anim
		-- this logic differs from the standard transition logic because we want to restart the tool animation even if we are already playing it
		local animTracks = animator:GetPlayingAnimationTracks()
		local transitionTime = if toolAnimName == "toolnone" then TOOL_TRANSITION_TIME else 0
		stopToolAnimations(transitionTime, animTracks)

		local animTrack = loadUniqueAnimation(anim, animTracks, "tool animation '" .. toolAnimName .. "'")
		if not animTrack then
			animState.queuedToolAnimName = ""
			return
		end

		-- Set the Priority and Looped properties explicitly for them to be authoritative/predictable
		animTrack.Looped = if toolAnimName == "toolnone" then true else false
		animTrack.Priority = if toolAnimName == "toolnone"
			then Enum.AnimationPriority.Idle
			else Enum.AnimationPriority.Action
		animTrack:Play(transitionTime)

		animState.queuedToolAnimName = ""
		animState.toolAnimationTimeRemaining = TOOL_ANIM_DURATION
	end

	-- toolanim StringValues already acted on (see updateToolAnimations); weak, so a removed one is not kept alive.
	local consumedToolAnims = setmetatable({}, { __mode = "k" })

	local function getLegacyToolAnim(tool)
		for _, child in ipairs(tool:GetChildren()) do
			if child.Name == "toolanim" and child:IsA("StringValue") and not consumedToolAnims[child] then
				return child
			end
		end
		return nil
	end

	-- Read once. Defensive (pcall) in case the property is unreadable here, which counts as not Server Authority.
	local serverAuthority = false
	pcall(function()
		serverAuthority = workspace.AuthorityMode == Enum.AuthorityMode.Server
	end)

	local function updateToolAnimations(deltaTime, animState)
		-- Tool Animation handling
		local tool = character:FindFirstChildOfClass("Tool")
		local handle = if tool then tool:FindFirstChild("Handle") else nil

		if tool and handle then
			local handleState = handle:GetAttribute("State") or "None"
			-- The classic signal: a "toolanim" StringValue under the Tool (the Sword sample and most tools write one), which the
			-- engine's legacy-authority Animate acts on once and removes. It takes the place of the Handle's State for this step.
			-- Not under Server Authority, as in the Legacy Animate: that Animate ignores it, and a signal read there would not be rolled back
			-- with the rest of the animation state.
			if not serverAuthority then
				local legacySignal = getLegacyToolAnim(tool)
				if legacySignal then
					-- Simulation callbacks cannot reparent, so the signal is remembered now and removed from a deferred thread,
					-- as the Legacy Animate removes it, so that signals do not accumulate under the Tool.
					consumedToolAnims[legacySignal] = true
					task.defer(function()
						-- The Tool (or the signal) may have been destroyed since; its Parent is locked then.
						pcall(function()
							legacySignal.Parent = nil
						end)
					end)
					if TOOL_ANIM_MAP[legacySignal.Value] then
						handleState = legacySignal.Value
					end
				end
			end
			if animState.previousToolState ~= handleState then
				if handleState ~= "None" then
					-- Tool action animations should happen immediately, so we interrupt the current animation
					animState.toolAnimationTimeRemaining = 0
				end
				animState.queuedToolAnimName = TOOL_ANIM_MAP[handleState]
				animState.previousToolState = handleState
				handle:SetAttribute("State", "None")
			end

			if animState.toolAnimationTimeRemaining > 0 then
				animState.toolAnimationTimeRemaining -= deltaTime
				animState.toolAnimationTimeRemaining = math.max(animState.toolAnimationTimeRemaining, 0)

				-- Not time to switch to next animation yet, continue playing current tool animation
				return
			end

			local nextToolName = animState.queuedToolAnimName
			if nextToolName ~= "" then
				transitionToNextToolAnimation(animState, nextToolName)
			end
		else
			stopToolAnimations()
			animState.toolAnimationTimeRemaining = 0
			animState.previousToolState = ""
		end
	end

	-- The pose name of a custom emote (EMOTE_ + this); not one of the default emote names.
	local DYNAMIC_EMOTE_NAME = "dynamic"
	-- The Animation of the custom emote being played, which the clip sets in animTable do not hold.
	local dynamicEmoteAnimation = nil
	-- How many steps the custom emote being played has waited for its clip to download. A track reads Length 0 and Looped false
	-- until its asset has loaded, and an owned emote's clip is usually not cached the first time, so the emote is kept playing
	-- and looked at again each step rather than ended on those values.
	local dynamicEmoteLoadSteps = 0
	local DYNAMIC_EMOTE_MAX_LOAD_STEPS = 300

	-- Play the queued EMOTE clip. Emotes are the ONLY clips this script still plays — locomotion poses are the
	-- abilities' and never reach here (see stepAnimate), so `queuedPose` is always "EMOTE_<name>".
	local emoteRequestAccepted = false -- whether the step queued the request it last took and then played it

	-- What queueEmotePose overwrote, so a request that cannot play can put it back. It lives only from the queueing to the
	-- transition in the same step, so it is not rollback state.
	local replacedQueue = nil

	-- Drop the queued emote because it cannot play (no custom clip, or its clip cannot load). queueEmotePose overwrote the
	-- queue and the timer of the emote that was playing, so put them back (that emote still ends on its own), and tell a
	-- PlayEmote call waiting on this request that it was rejected.
	local function dropQueuedEmote(animState: AnimationStateAttributesType)
		emoteRequestAccepted = false
		local replaced = replacedQueue
		replacedQueue = nil
		if replaced ~= nil and animState.queuedPose == replaced.created then
			animState.queuedPose = replaced.queuedPose
			animState.queuedTransitionTime = replaced.queuedTransitionTime
			animState.currentAnimTimeRemaining = replaced.currentAnimTimeRemaining
		else
			animState.queuedPose = ""
		end
	end

	local function transitionToQueuedEmote(animState: AnimationStateAttributesType)
		local emoteName = animState.queuedPose:sub(7)
		if isR6 and emoteName == "dance" then
			-- For R6, dance randomly maps to dance1, dance2, or dance3.
			local rng = getFrameRng()
			emoteName = DANCE_OPTIONS_R6[rng:NextInteger(1, #DANCE_OPTIONS_R6)]
		end
		local isDynamic = emoteName == DYNAMIC_EMOTE_NAME
		local anim
		if isDynamic then
			anim = dynamicEmoteAnimation
			if not anim then
				dropQueuedEmote(animState)
				return
			end
		else
			anim = animTable[emoteName][rollAnimation(emoteName)].anim
		end
		local newAnimId = extractAnimIdNumber(anim.AnimationId)

		-- GetPlayingAnimationTracks also returns fading-out tracks (IsPlaying = false).
		local animTracks = animator:GetPlayingAnimationTracks()
		local animTrack = loadUniqueAnimation(anim, animTracks, "emote '" .. emoteName .. "'")
		if not animTrack then
			dropQueuedEmote(animState)
			return
		end
		local alreadyPlaying = animState.currentAnimId == newAnimId and animTrack.IsPlaying

		-- Stop the previous emote by its rollback-persisted identity. The Legacy Animate's Server Authority script instead
		-- snapshots every configured non-tool ID during setup; dynamic overrides added later are absent from that
		-- snapshot and can leak through an emote transition.
		if animState.currentAnimId ~= -1 and animState.currentAnimId ~= newAnimId then
			stopPlayingAnimationsFromID(animState.currentAnimId, animState.queuedTransitionTime, animTracks)
		end

		if not alreadyPlaying then
			-- Emotes play at Action so they OUTRANK the abilities' Idle/Movement base pose, which keeps playing
			-- while the character stands (Core < Idle, so a Core emote would be masked). See fork-header delta #4.
			animTrack.Priority = Enum.AnimationPriority.Action
			-- A custom emote keeps the looping its clip was authored with.
			local loopingOverride = DEFAULT_EMOTE_LOOPING_OVERRIDES[emoteName]
			local isLooped = if isDynamic
				then animTrack.Looped
				else loopingOverride ~= nil and loopingOverride.looping == true
			if not isDynamic then
				-- A custom emote keeps the looping its clip was authored with, which is not known until it has loaded.
				animTrack.Looped = isLooped
			end

			-- Carry a looped emote's TimePosition across a restart only while it is still visibly contributing
			-- (WeightCurrent > 0), to avoid a restart jitter; a fully-faded track restarts from the beginning.
			local carryOverTimePosition = isLooped and animTrack.WeightCurrent > 0
			local startingTimePosition = if carryOverTimePosition then animTrack.TimePosition else 0

			animTrack:Play(animState.queuedTransitionTime)
			if carryOverTimePosition then
				animTrack.TimePosition = startingTimePosition
			end

			animState.currentAnimTimeRemaining = 0
			animState.currentAnimId = newAnimId
		end

		animState.pose = animState.queuedPose
		animState.currentlyPlayingEmote = true
		if isDynamic and animTrack.Length == 0 and dynamicEmoteLoadSteps < DYNAMIC_EMOTE_MAX_LOAD_STEPS then
			-- The clip has not loaded, so neither its looping nor its length is known. The emote stays queued, which runs this
			-- again on the next step, when it is the same emote still playing and these values may be real.
			dynamicEmoteLoadSteps += 1
			animState.currentAnimTimeRemaining = 0
		elseif not animTrack.Looped then
			-- After a non-looped emote finishes, transition back to Standing.
			queueAnimation(animState, "Standing", EMOTE_TRANSITION_TIME, animTrack.Length)
		else
			animState.queuedPose = ""
			animState.queuedTransitionTime = 0
		end
	end

	------------------------------------------------------------------------------------------------------------
	------------------------------------------------------------------------------------------------------------

	-- Prediction status says which peer simulates an instance (the authority mode itself, readable as
	-- workspace.AuthorityMode, is `serverAuthority` above). An instance the local peer simulates reports
	-- Authoritative/Predicted; everything else None. The call can THROW when Server Authority isn't possible for the build,
	-- so guard with pcall (a throw = not predicted).
	local function isPredicted(instance)
		local ok, status = pcall(function()
			return RunService:GetPredictionStatus(instance)
		end)
		return ok and status ~= Enum.PredictionStatus.None
	end

	-- Dual-mode gate. The SERVER drives only instances it simulates (Server Authority); the owning
	-- CLIENT always drives its own character (RunClient runs only for LocalPlayer.Character, so a
	-- character reaching here on the client is ours). This replaces the engine's isSimulated gate,
	-- which blocks the owning client under Client Authority, where prediction is None.
	local function shouldDriveAnimation()
		return not (RunService:IsServer() and not isPredicted(humanoidRootPart))
	end

	-- Write initial attribute state, wrapped in a function so we can defer it until
	-- HumanoidRootPart is being simulated locally (authoritative or predicted).
	-- Skip if attributes are already set (e.g. replicated in from elsewhere).
	local initConnection = nil
	local function initializeAnimState()
		if humanoidRootPart:GetAttribute("pose") ~= nil then
			if initConnection then
				initConnection:Disconnect()
				initConnection = nil
			end
			return
		end
		if not shouldDriveAnimation() then
			return
		end
		local initAttrs = {
			previousHumanoidState = humanoid:GetState(),
			previousHumanoidSpeed = 0,
			pose = "Standing",
			currentAnimId = -1,
			currentAnimTimeRemaining = 0,
			queuedPose = "Standing",
			queuedTransitionTime = 0,
			previousToolState = "",
			queuedToolAnimName = "",
			toolAnimationTimeRemaining = 0,
			currentlyPlayingEmote = false,
			lastEmoteFireValue = 0,
		}
		for k, v in pairs(initAttrs) do
			humanoidRootPart:SetAttribute(k, v)
		end
		if initConnection then
			initConnection:Disconnect()
			initConnection = nil
		end
	end
	-- Bind at priority 1000 so initialization runs before stepAnimate (priority 4000)
	-- on the same simulation tick once HumanoidRootPart starts being simulated.
	initConnection = RunService:BindToAnimation(initializeAnimState, Enum.StepFrequency.Hz60, 1000)

	--------------------------------------------------------------------------------
	-- Humanoid state transition functions
	--------------------------------------------------------------------------------

	-- The base graph plays the actual locomotion clips; these handlers only keep the humanoid `pose`
	-- coherent so the emote systems stay correct — the emote start-gate reads `pose == "Standing"`, and
	-- movement (a Running/Standing pose change) cancels an active emote in stepAnimate's locomotion branch.
	-- Speed no longer selects a clip, so it only feeds the Running-vs-Standing decision (incl. the
	-- emote-aware threshold that keeps a tiny drift from cancelling an emote).
	local function onRunning(animState: AnimationStateAttributesType, speed)
		local isMoving
		if isR6 then
			isMoving = (speed / character:GetScale()) > 0.01
		else
			local heightScale = getHeightScale()
			-- Humanoid.MoveDirection is not populated when server-authority movement is driven through the
			-- ControllerManager's MoveAction path. Prefer the controller's movement intent when it owns this rig so
			-- intentional movement still cancels an emote, while passive motion from a platform does not.
			local moveDirection = humanoid.MoveDirection
			local controllerManager = character:FindFirstChildOfClass("ControllerManager")
			if controllerManager and controllerManager.RootPart == humanoidRootPart then
				moveDirection = controllerManager.MovingDirection
			end
			local movedDuringEmote = animState.currentlyPlayingEmote and moveDirection == Vector3.zero
			local speedThreshold = movedDuringEmote and (humanoid.WalkSpeed / heightScale) or 0.75
			isMoving = speed > speedThreshold * heightScale
		end
		if isMoving then
			queueAnimation(animState, "Running", RUNNING_TRANSITION_TIME)
		elseif not animState.currentlyPlayingEmote and animState.pose ~= "Standing" then
			queueAnimation(animState, "Standing", RUNNING_TRANSITION_TIME)
		end
	end

	local function onClimbing(animState: AnimationStateAttributesType)
		queueAnimation(animState, "Climbing", CLIMB_TRANSITION_TIME)
	end

	local function onFreeFall(animState: AnimationStateAttributesType)
		if animState.pose == "Jumping" then
			queueAnimation(animState, "FreeFall", FALL_TRANSITION_TIME, animState.currentAnimTimeRemaining)
		elseif animState.pose ~= "FreeFall" then
			queueAnimation(animState, "FreeFall", FALL_TRANSITION_TIME)
		end
	end

	local function onSwimming(animState: AnimationStateAttributesType, speed)
		if isR6 then
			-- R6 has no swim clip; the abilities map swimming to ground locomotion. Track moving vs still
			-- (Standing while still lets emotes fire, as in the Legacy R6 Animate).
			queueAnimation(animState, if speed > 0 then "Running" else "Standing", DEFAULT_TRANSITION_TIME)
		else
			-- Swimming/SwimIdle are ability-owned; only track a non-Standing pose so emotes stay gated off.
			queueAnimation(animState, "Swimming", DEFAULT_TRANSITION_TIME)
		end
	end

	local function processHumanoidStateChanges(animState: AnimationStateAttributesType)
		local currentState = humanoid:GetState()

		local speed = 0
		local previousSpeed = 0

		-- We'll do a speed check for states with speed:
		local relVelocity = humanoid:GetRelativeVelocityAtFloor()
		if currentState == Enum.HumanoidStateType.Running then
			speed = Vector2.new(relVelocity.X, relVelocity.Z).magnitude
			previousSpeed = animState.previousHumanoidSpeed
		elseif currentState == Enum.HumanoidStateType.Climbing then
			speed = math.abs(relVelocity.Y)
			previousSpeed = animState.previousHumanoidSpeed
		elseif currentState == Enum.HumanoidStateType.Swimming then
			speed = relVelocity.magnitude
			previousSpeed = animState.previousHumanoidSpeed
		end

		-- TODO fuzzy check on speed?
		if currentState == animState.previousHumanoidState and speed == previousSpeed then
			return -- nothing to do, nothing has changed.
		end

		-- Note: this has been ordered approximately from most likely to least likely
		if currentState == Enum.HumanoidStateType.Running then -- 8
			onRunning(animState, speed)
		elseif currentState == Enum.HumanoidStateType.Jumping then -- 3
			queueAnimation(animState, "Jumping", JUMP_TRANSITION_TIME)
		elseif currentState == Enum.HumanoidStateType.Freefall then -- 5
			onFreeFall(animState)
		elseif currentState == Enum.HumanoidStateType.Climbing then -- 12
			onClimbing(animState)
		elseif currentState == Enum.HumanoidStateType.Seated then -- 13
			queueAnimation(animState, "Seated", SIT_TRANSITION_TIME)
		elseif currentState == Enum.HumanoidStateType.Swimming then -- 4
			onSwimming(animState, speed)
		elseif currentState == Enum.HumanoidStateType.FallingDown then -- 0
			queueAnimation(animState, "FallingDown")
		elseif currentState == Enum.HumanoidStateType.GettingUp then -- 2
			queueAnimation(animState, "GettingUp")
		elseif currentState == Enum.HumanoidStateType.Landed then -- 7
			queueAnimation(animState, "Standing", LANDING_TRANSITION_TIME)
		elseif currentState == Enum.HumanoidStateType.PlatformStanding then -- 14
			queueAnimation(animState, "PlatformStanding")
		elseif currentState == Enum.HumanoidStateType.Dead then -- 15
			queueAnimation(animState, "Dead")
		elseif currentState == Enum.HumanoidStateType.Flying then -- 6
			queueAnimation(animState, "Flying")
		else
			warn("Unhandled humanoid state: ", currentState)
		end

		animState.previousHumanoidState = currentState
		animState.previousHumanoidSpeed = speed
	end

	--------------------------------------------------------------------------------
	--- Emotes
	--------------------------------------------------------------------------------
	local EMOTE_INDICES = {
		wave = 1,
		point = 2,
		dance = 3,
		dance1 = 4,
		dance2 = 5,
		dance3 = 6,
		laugh = 7,
		cheer = 8,
	}
	local EMOTE_NAMES = {}
	for name, idx in pairs(EMOTE_INDICES) do
		EMOTE_NAMES[idx] = name
	end
	-- Used to toggle the largest bit on emote input action value:
	local EMOTE_FIRE_TOGGLE = 16

	local emoteAction = nil -- created by the server, replicated to this client (see below)

	local function fireEmote(emoteIndex)
		-- Flip the high bit relative to the action's current value so a repeated emote still changes it.
		local lastWasToggled = math.floor(emoteAction:GetState() + 0.5) > EMOTE_FIRE_TOGGLE
		emoteAction:Fire(emoteIndex + (lastWasToggled and 0 or EMOTE_FIRE_TOGGLE))
	end

	-- A PlayEmote request made where there is no EmoteAction (Client Authority: the place has no InputContexts), waiting for
	-- the next step to pick it up. Local, not part of the rolled-back animation state, which is why Server Authority uses the
	-- replicated action instead.
	-- Either an emote index (a default emote) or an Animation instance (an owned or custom emote, see requestEmote).
	local pendingEmoteRequest = nil
	local emoteRequestActive = false -- a PlayEmote call is waiting on pendingEmoteRequest

	-- Queue the pose, if the character is idle (or already playing an emote). Returns whether it was queued.
	local function queueEmotePose(attrs, queuedPose)
		if attrs.pose ~= "Standing" and not attrs.currentlyPlayingEmote then
			return false
		end
		replacedQueue = {
			created = queuedPose,
			queuedPose = attrs.queuedPose,
			queuedTransitionTime = attrs.queuedTransitionTime,
			currentAnimTimeRemaining = attrs.currentAnimTimeRemaining,
		}
		attrs.queuedPose = queuedPose
		attrs.queuedTransitionTime = EMOTE_TRANSITION_TIME
		attrs.currentAnimTimeRemaining = 0
		return true
	end

	-- Queue the emote with this index, if the character can play one and the index names a default emote.
	local function queueEmote(attrs, raw)
		local emoteName = EMOTE_NAMES[raw]
		if not emoteName or DEFAULT_EMOTE_LOOPING_OVERRIDES[emoteName] == nil then
			return false
		end
		return queueEmotePose(attrs, "EMOTE_" .. emoteName)
	end

	-- Check for changes to emote action value and play the corresponding animation
	local function pollEmoteInput(attrs)
		if pendingEmoteRequest ~= nil then
			local request = pendingEmoteRequest
			if typeof(request) == "number" then
				emoteRequestAccepted = queueEmote(attrs, request)
			else
				-- A custom emote. Its Animation is kept for the transition that follows in this step.
				dynamicEmoteAnimation = request
				dynamicEmoteLoadSteps = 0
				emoteRequestAccepted = queueEmotePose(attrs, "EMOTE_" .. DYNAMIC_EMOTE_NAME)
			end
			pendingEmoteRequest = nil
		end
		if not emoteAction then
			return
		end

		local fireValue = math.floor(emoteAction:GetState() + 0.5)
		if fireValue == attrs.lastEmoteFireValue then
			return
		end
		attrs.lastEmoteFireValue = fireValue

		queueEmote(attrs, if fireValue > EMOTE_FIRE_TOGGLE then fireValue - EMOTE_FIRE_TOGGLE else fireValue)
	end

	------------------------------------------------------------------------------------------------------------
	--- Finally, bind an update step to the animation phase
	------------------------------------------------------------------------------------------------------------

	local function stepAnimate(deltaTime)
		-- Dual-mode gate (server: only instances it simulates; client: always its own character).
		if not shouldDriveAnimation() then
			return
		end
		frameRng = nil
		-- One GetAttributes call gets a fresh copy of all state
		local attrs = humanoidRootPart:GetAttributes()
		local origAttrs = table.clone(attrs)

		-- Process (pass attrs as the animState parameter to all sub-functions)
		processHumanoidStateChanges(attrs)
		pollEmoteInput(attrs)

		if attrs.currentAnimTimeRemaining > 0 then
			attrs.currentAnimTimeRemaining -= deltaTime
			attrs.currentAnimTimeRemaining = math.max(attrs.currentAnimTimeRemaining, 0)
		elseif attrs.queuedPose ~= "" then
			local queuedPose = attrs.queuedPose
			if queuedPose:sub(1, 6) == "EMOTE_" then
				-- Emotes are the only clips this script still plays.
				transitionToQueuedEmote(attrs)
			elseif
				queuedPose == "Dead"
				or queuedPose == "GettingUp"
				or queuedPose == "FallingDown"
				or queuedPose == "PlatformStanding"
				or queuedPose == "Flying"
			then
				-- Residual / ragdoll states carry no clip: stop the active emote and play nothing.
				if attrs.currentAnimId ~= -1 then
					stopPlayingAnimationsFromID(attrs.currentAnimId, 0)
				end
				attrs.pose = queuedPose
				attrs.queuedPose = ""
				attrs.currentAnimId = -1
				attrs.currentAnimTimeRemaining = 0
				attrs.currentlyPlayingEmote = false
			else
				-- Locomotion pose (Standing/Running/Jumping/FreeFall/Climbing/Swimming/SwimIdle/Seated): the
				-- base graph plays the actual clip. This script only keeps pose bookkeeping coherent
				-- (so emote gating works) and stops ONLY the track WE last played (by recorded id) — i.e. an
				-- emote that movement should cancel — never the abilities' base tracks (which may share ids).
				if attrs.currentAnimId ~= -1 then
					stopPlayingAnimationsFromID(attrs.currentAnimId, attrs.queuedTransitionTime)
				end
				attrs.pose = queuedPose
				attrs.queuedPose = ""
				attrs.currentAnimId = -1
				attrs.currentAnimTimeRemaining = 0
				attrs.currentlyPlayingEmote = false
			end
		end

		updateToolAnimations(deltaTime, attrs)

		-- Write back only attributes whose value actually changed this frame
		for k, orig in pairs(origAttrs) do
			if attrs[k] ~= orig then
				humanoidRootPart:SetAttribute(k, attrs[k])
			end
		end
	end

	-- BindToAnimation, as the engine's Server Authority Animate does, so this callback runs before Animators update.
	-- Priority 4000 runs after the other BindToAnimation callbacks (e.g. character control), so stepAnimate reads the
	-- finalized state for this tick when picking the next animation.
	local stepConnection = RunService:BindToAnimation(function(deltaTime)
		-- This code runs 60 times per second
		stepAnimate(deltaTime)
	end, Enum.StepFrequency.Hz60, 4000)
	-- A respawn builds a new character and a new bind; the old one must not keep stepping (and keep the old
	-- character alive) after its character is gone.
	character.Destroying:Once(function()
		stepConnection:Disconnect()
		if initConnection then
			initConnection:Disconnect()
			initConnection = nil
		end
	end)

	-- Emotes are player-only. PlayEmote is a static child of this packaged Animate module.
	if player then
		local function setupEmotes(playEmoteBindable)
			-- The server creates the EmoteAction; the client uses the replicated copy.
			local characterContext = player:FindFirstChild("InputContexts")
			characterContext = characterContext and characterContext:FindFirstChild("CharacterContext")
			if characterContext then
				if RunService:IsServer() then
					emoteAction = characterContext:FindFirstChild("EmoteAction")
					if not emoteAction then
						emoteAction = Instance.new("InputAction")
						emoteAction.Name = "EmoteAction"
						emoteAction.Type = Enum.InputActionType.Direction1D
						emoteAction.Parent = characterContext
					end
				else
					emoteAction = characterContext:FindFirstChild("EmoteAction")
					if not emoteAction then
						-- The server creates it; take the replicated copy whenever it arrives.
						local added
						added = characterContext.ChildAdded:Connect(function(child)
							if child.Name == "EmoteAction" then
								emoteAction = child
								added:Disconnect()
							end
						end)
					end
				end
			end

			-- Invoking PlayEmote: under Server Authority a default emote name goes out through the replicated EmoteAction, which
			-- pollEmoteInput then picks up and plays; under Client Authority the request waits for the next step, which plays it
			-- (a default emote or an Animation) and returns the track.
			local function requestEmote(emote)
				-- A default emote by name, or an Animation: what Humanoid:PlayEmote passes for an owned or custom emote, after it
				-- has loaded the emote's asset (Humanoid.cpp playLoadedEmote). Only the legacy-authority Animate plays one; the
				-- Server Authority Animate, like the Legacy Animate, accepts only names.
				local request = if typeof(emote) == "string"
					then EMOTE_INDICES[emote]
					elseif typeof(emote) == "Instance" and emote:IsA("Animation") then emote
					else nil
				if request == nil then
					return false
				end
				if serverAuthority then
					if typeof(request) ~= "number" then
						return false
					end
					-- Under Server Authority the replicated EmoteAction is the only path, even before it has replicated: a
					-- request made through a local variable would not reach the server or be rolled back with the rest.
					if not emoteAction then
						return false
					end
					fireEmote(request)
					return true
				end
				if RunService:IsServer() or not player then
					return false
				end
				-- Client Authority (with or without an EmoteAction): hand the request to the next step, wait for it, and return the track as
				-- the Legacy Animate does (Humanoid:PlayEmoteAndGetAnimTrackById relies on it).
				-- One request at a time: a second invocation made while the first waits would overwrite its slot, and both would
				-- return the second emote's track.
				for _ = 1, 30 do
					if not emoteRequestActive then
						break
					end
					RunService.Heartbeat:Wait()
				end
				if emoteRequestActive then
					return false
				end
				emoteRequestActive = true
				emoteRequestAccepted = false
				pendingEmoteRequest = request
				for _ = 1, 30 do
					if pendingEmoteRequest == nil then
						break
					end
					RunService.Heartbeat:Wait()
				end
				local accepted = emoteRequestAccepted
				local animId = humanoidRootPart:GetAttribute("currentAnimId")
				local track = if accepted
						and type(animId) == "number"
						and animId ~= -1
					then getAnimationTrackFromID(animId)
					else nil
				emoteRequestActive = false
				return track ~= nil, track
			end
			playEmoteBindable.OnInvoke = requestEmote

			-- The legacy "/e <emote>" chat hook, as the engine's legacy-authority Animate installs it while the engine has not
			-- removed it (UserAnimateRemoveEmoteChatHook). Server Authority never had it: there /e reaches PlayEmote through
			-- the chat system.
			local hookRemoved = false
			pcall(function()
				hookRemoved = UserSettings():IsUserFeatureEnabled("UserAnimateRemoveEmoteChatHook")
			end)
			if
				not hookRemoved
				and not serverAuthority
				and not RunService:IsServer()
				and player == Players.LocalPlayer
			then
				local chatted = player.Chatted:Connect(function(message)
					local emote = nil
					if string.sub(message, 1, 3) == "/e " then
						emote = string.sub(message, 4)
					elseif string.sub(message, 1, 7) == "/emote " then
						emote = string.sub(message, 8)
					end
					if emote then
						requestEmote(emote)
					end
				end)
				-- The connection is on the long-lived Player; without this it keeps this character's state alive after a respawn.
				character.Destroying:Once(function()
					chatted:Disconnect()
				end)
			end
		end

		setupEmotes(animateParent:WaitForChild("PlayEmote"))
	end
end

return module
