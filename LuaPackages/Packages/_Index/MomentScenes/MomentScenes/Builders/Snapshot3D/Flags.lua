-- SafeFlags, because DefineFastFlag throws outside a RobloxScript, and the
-- Studio preview is a LocalScript. There the flag reads as on.
local MomentScenes = script:FindFirstAncestor("MomentScenes")
local Packages = MomentScenes.Parent
local SafeFlags = require(Packages.SafeFlags)

-- GetEngineFeature throws for a script below LocalUser, which the Studio
-- preview is, and returns false for a feature this engine does not know. Both
-- read as off: the APIs behind the feature are RobloxScript-only as well.
local function getEngineFeature(name: string): boolean
	local ok, enabled = pcall(function()
		return game:GetEngineFeature(name)
	end)
	return ok and enabled == true
end

return {
	-- Registers the Snapshot3D type. While off, createMomentScene rejects it as
	-- an unknown type, exactly as it did before the type existed.
	MomentScenesSnapshot3D = SafeFlags.createGetFFlag("MomentScenesSnapshot3D")(),
	-- CaptureService:GetScreenshotCaptureObject, which loadSnapshot resolves
	-- args.capturePath with. The type is registered only where it exists.
	CaptureServiceGetScreenshotCaptureObject = getEngineFeature("CaptureServiceGetScreenshotCaptureObject"),
	-- CaptureService:LoadSnapshotAsync and the rest of the snapshot API. Its
	-- own flag, separate from the one above, so the type needs both.
	CaptureServiceScene3DSnapshot = getEngineFeature("CaptureServiceScene3DSnapshot"),
}
