--[[
	Loads the snapshot saved with a screenshot, from the screenshot's file path.

	Every CaptureService call the recipe makes is here, so a test can jest.mock
	this module: engine methods are not Lua members and cannot be mocked
	directly.

	The path is the one the gallery lists the screenshot under.
	GetScreenshotCaptureObject only knows paths the engine's current gallery
	read handed out (CaptureService's stop-gap gallery), so a path is good for
	the session that listed it and nowhere else. A posted moment will need an
	id that resolves on any machine; that is SHARE-3671 and SHARE-3673.
]]
local CaptureService = game:GetService("CaptureService")

-- CaptureService's SceneSnapshot. The engine declares it RobloxScript-only, so
-- it is hidden at this repo's PluginSecurity type level; this names the one
-- method the builder calls.
export type SceneSnapshot = {
	GetRoots: (self: SceneSnapshot) -> { Instance },
}

-- What CaptureService:LoadSnapshotAsync resumes with. The engine types it as
-- `{}`, so this spells out the fields it sets.
export type LoadedSnapshot = {
	Snapshot: SceneSnapshot,
	-- Top-level roots the capture saved beside the snapshot's own. Captured
	-- voxels (SHARE-3942) are not among them: the engine returns those from
	-- Snapshot:GetEnvironment().TerrainRegion.
	ExtraRoots: { Instance },
	FormatVersion: number,
	GuidMapValid: boolean,
	PhysicsStepId: number,
	RemoteTimestamp: number,
	CaptureUnixMs: number,
	EngineVersion: string,
}

-- The two RobloxScript-only methods used here, hidden from the type level for
-- the same reason SceneSnapshot is.
type SnapshotCaptureService = {
	GetScreenshotCaptureObject: (self: SnapshotCaptureService, capturePath: string) -> Instance?,
	LoadSnapshotAsync: (self: SnapshotCaptureService, capture: Instance) -> LoadedSnapshot?,
}

-- Yields while the engine reads the file. Each call loads its own instances.
local function loadSnapshot(capturePath: string): LoadedSnapshot
	local service = (CaptureService :: unknown) :: SnapshotCaptureService
	local capture = service:GetScreenshotCaptureObject(capturePath)
	if capture == nil then
		error("Snapshot3D: args.capturePath is not a screenshot the gallery has listed")
	end
	local loaded = service:LoadSnapshotAsync(capture)
	if loaded == nil then
		error("Snapshot3D: the screenshot at args.capturePath has no snapshot")
	end
	return loaded
end

return loadSnapshot
