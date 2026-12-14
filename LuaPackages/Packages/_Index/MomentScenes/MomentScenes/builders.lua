--[[
	Static type → builder map. This is the scene "registry."

	Add a new scene kind: Builders/<Type>/init.lua + one entry here.
]]
local Types = require(script.Parent.Types)
local buildAvatarMoment = require(script.Parent.Builders.AvatarMoment)
local buildSnapshot3D = require(script.Parent.Builders.Snapshot3D)
local Snapshot3DFlags = require(script.Parent.Builders.Snapshot3D.Flags)

type SceneBuilder = Types.SceneBuilder
type BuildersMap = Types.BuildersMap

local map: BuildersMap = {
	AvatarMoment = buildAvatarMoment :: SceneBuilder,
}
-- Left out while the flag is off, or on an engine that cannot resolve a capture
-- path or load a snapshot, so the type stays unknown to createMomentScene.
if
	Snapshot3DFlags.MomentScenesSnapshot3D
	and Snapshot3DFlags.CaptureServiceGetScreenshotCaptureObject
	and Snapshot3DFlags.CaptureServiceScene3DSnapshot
then
	map.Snapshot3D = buildSnapshot3D :: SceneBuilder
end

-- Frozen because this table is a module singleton: one consumer mutating it
-- changes scene dispatch for everyone else in the session. Tests hand
-- createMomentScene a replacement map instead of editing this one.
local builders: BuildersMap = table.freeze(map)

return builders
