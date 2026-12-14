--[[
	Snapshot3D — a moment built from a captured slice of a live experience.

	The capture (lua-apps captureSnapshotTree) clones what the player could see
	into a SceneSnapshot and saves it with the screenshot. Its roots are
	world-space loose parts, then character models, then a SnapshotHeader
	Configuration recording how the shot was framed. The clones were frozen
	before they were saved: anchored, with no sounds, audio players or
	explosions, and videos paused.

	Args are one string, capturePath: the file path the gallery lists the saved
	screenshot under. loadSnapshot turns it into the screenshot's capture and
	loads the snapshot attached to it, so a host never handles an engine object.
	The loaded roots have the layout the capture wrote: the engine keeps its own
	file header out of them and the capture's SnapshotHeader in them.

	Every build loads its own copy of the snapshot and owns all of it. The scene
	roots move under `root` and dispose destroys them with it; whatever is not
	built is destroyed during the build, and so is everything if the build
	fails.

	The world is translated by the header's PresentationOrigin and never
	rotated, which keeps smooth terrain (SHARE-3942) addable later: voxels
	cannot rotate, and the origin is already on their grid. Lighting and the
	rendering environment (SHARE-3941) are also not built yet.

	The camera opens on the captured shot, so seek(0) reproduces the screenshot,
	then sways along the subtle orbit around a pivot straight ahead. Nothing in
	the world moves on the playhead. Particles, beams and lights keep animating
	off the renderer's clock, so pause() stops the camera and not them.
]]
local Types = require(script.Parent.Parent.Types)
local cameraPath = require(script.Parent._Utils.cameraPath)
local createPlayhead = require(script.Parent._Utils.createPlayhead)
local hideHumanoidNames = require(script.Parent._Utils.hideHumanoidNames)
local loadSnapshot = require(script.loadSnapshot)
local restoreFaceExpressions = require(script.restoreFaceExpressions)
local snapshotHeader = require(script.snapshotHeader)

type MomentScene = Types.MomentScene
type SnapshotHeader = snapshotHeader.SnapshotHeader

export type Snapshot3DArgs = {
	-- The saved screenshot's file path, as the gallery lists it.
	capturePath: string,
}

local ORBIT_KEYS = cameraPath.resolve("subtle")
local ORBIT_SECONDS = 12
-- Orbit radius when no character stands in front of the camera, as in a first
-- person capture. Only sets how far the camera arcs; the opening frame is the
-- captured shot whatever this is.
local DEFAULT_ORBIT_DISTANCE = 14
-- A character closer than this along the view is the player's own avatar in
-- first person, or behind the near plane, and is not what the shot looks at.
local MIN_SUBJECT_DISTANCE = 2
-- Caps the radius for a distant subject. The camera's sideways travel grows
-- with the radius, and past this it would move far enough from where the
-- capture was selected to show its uncaptured edges.
local MAX_ORBIT_DISTANCE = 40

local function isCharacter(instance: Instance): boolean
	return instance:IsA("Model") and instance:FindFirstChildOfClass("Humanoid") ~= nil
end

-- The orbit pivots on the character nearest the middle of the shot, which in a
-- third person capture is the player's own avatar, so the subject holds still
-- while the world shifts behind it. Distance is measured along the view, so
-- the pivot sits at the subject's depth on the view axis.
local function orbitDistanceFor(baseCamera: CFrame, sceneRoots: { PVInstance }): number
	local bestAlignment = -math.huge
	local bestDistance: number? = nil
	for _, instance in sceneRoots do
		if isCharacter(instance) then
			local toSubject = instance:GetPivot().Position - baseCamera.Position
			local alongView = toSubject:Dot(baseCamera.LookVector)
			if alongView >= MIN_SUBJECT_DISTANCE then
				local alignment = alongView / toSubject.Magnitude
				if alignment > bestAlignment then
					bestAlignment = alignment
					bestDistance = alongView
				end
			end
		end
	end
	if bestDistance == nil then
		return DEFAULT_ORBIT_DISTANCE
	end
	return math.min(bestDistance, MAX_ORBIT_DISTANCE)
end

local function destroyAll(instances: { Instance })
	for _, instance in instances do
		instance:Destroy()
	end
end

-- Splits a snapshot's roots into the header and the roots that have a place in
-- the world. Errors before anything is moved.
local function readRoots(roots: { Instance }): (SnapshotHeader, { PVInstance })
	local header: SnapshotHeader? = nil
	local sceneRoots: { PVInstance } = {}
	for _, instance in roots do
		if snapshotHeader.isHeader(instance) then
			if header ~= nil then
				error(`Snapshot3D: snapshot has more than one {snapshotHeader.HEADER_NAME}`)
			end
			header = snapshotHeader.read(instance)
		elseif instance:IsA("PVInstance") then
			table.insert(sceneRoots, instance)
		else
			-- The capture only saves parts and characters. Anything else has no
			-- pivot to translate, so placing it would be a guess.
			warn(`Snapshot3D: skipping snapshot root {instance.Name}, a {instance.ClassName} with no position`)
		end
	end
	if header == nil then
		error(`Snapshot3D: snapshot has no {snapshotHeader.HEADER_NAME}`)
	end
	return header, sceneRoots
end

local function buildSnapshot3D(rawArgs: Snapshot3DArgs?): MomentScene
	local capturePath = if rawArgs ~= nil then rawArgs.capturePath else nil
	if typeof(capturePath) ~= "string" or capturePath == "" then
		error("Snapshot3D: args.capturePath (the saved screenshot's file path) is required")
	end

	local loaded = loadSnapshot(capturePath)
	local roots = loaded.Snapshot:GetRoots()
	-- Top-level roots the capture saved beside the snapshot's own. The capture
	-- saves none today and nothing builds them, so they go now.
	destroyAll(loaded.ExtraRoots)

	local ok, headerOrError, sceneRoots = pcall(readRoots, roots)
	if not ok then
		destroyAll(roots)
		error(headerOrError, 0)
	end
	local header: SnapshotHeader = headerOrError

	local root = Instance.new("Model")
	root.Name = "Snapshot3D"

	-- Translation only: subtracting a Vector3 from a pivot keeps its rotation.
	local presentationOrigin = header.presentationOrigin
	for _, instance in sceneRoots do
		instance:PivotTo(instance:GetPivot() - presentationOrigin)
		instance.Parent = root
	end
	-- What is left is the header and any root that was skipped.
	for _, instance in roots do
		if instance.Parent ~= root then
			instance:Destroy()
		end
	end
	-- The world now sits around the origin, so this matches the handle to where
	-- the mesh already is and the host's root:PivotTo(hub) moves the scene origin.
	root.WorldPivot = CFrame.new()
	hideHumanoidNames(root)
	-- A saved snapshot's faces load neutral; the capture's attributes carry the
	-- expression.
	restoreFaceExpressions(root)

	local baseCamera = header.cameraCFrame - presentationOrigin
	local orbitDistance = orbitDistanceFor(baseCamera, sceneRoots)

	local camera = Instance.new("Camera")
	camera.Name = "SceneCamera"
	camera.CameraType = Enum.CameraType.Scriptable
	camera.FieldOfView = header.fieldOfView
	camera.Focus = CFrame.new(baseCamera.Position + baseCamera.LookVector * orbitDistance)
	camera.Parent = root

	local playhead = createPlayhead({
		root = root,
		getDuration = function()
			return ORBIT_SECONDS
		end,
		syncVisuals = function(t: number)
			local alpha = (t % ORBIT_SECONDS) / ORBIT_SECONDS
			camera.CFrame = cameraPath.evalAroundCamera(baseCamera, orbitDistance, ORBIT_KEYS, alpha)
		end,
	})

	-- The orbit is a real clock, so a host may scrub it.
	local hasDuration = ORBIT_SECONDS > 0
	-- Gates user transport. This recipe opts users in, so a tap stops the camera
	-- and leaves the world's own effects running, floored by the clock because a
	-- tap that reaches a no-op play() is a glyph that lies.
	local ALLOWS_USER_TRANSPORT = true
	local canUserToggle = ALLOWS_USER_TRANSPORT and hasDuration

	return {
		root = root,
		camera = camera,
		playhead = playhead,
		capabilities = {
			canUserToggle = canUserToggle,
			hasDuration = hasDuration,
		},
		dispose = playhead.dispose,
	}
end

return buildSnapshot3D
