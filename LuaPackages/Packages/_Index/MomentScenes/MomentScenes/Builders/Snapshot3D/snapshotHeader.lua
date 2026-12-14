--[[
	Reads the SnapshotHeader a 3D snapshot capture appends to its snapshot roots.

	The header is a Configuration whose attributes record how the capture was
	framed. Snapshot3D reads only what it frames the shot from:
	  - PresentationOrigin: the capturing camera's position snapped to the 4-stud
	    terrain voxel grid. The viewer translates the world by it and never
	    rotates, so terrain captured later stays aligned with the parts.
	  - SelectionCameraCFrame: the capturing camera, in world space.
	  - SelectionFovDeg: that camera's vertical field of view.

	The capture also writes SelectionAspect, SelectionFovMarginDeg,
	SelectionMaxDepth and SelectionNearRadius, which describe which parts were
	selected. Nothing here needs them yet.

	A header that is missing a field or carries the wrong type errors: without
	those three there is no shot to reproduce, and a guessed camera would show
	the player a view they never saw. So does one with a value the shot cannot be
	framed from, because a saved file is not signed and can be edited on disk: a
	non-finite origin or camera puts every part at NaN, and Camera clamps a field
	of view outside 1..120, which opens on a shot other than the one captured.
]]
local HEADER_NAME = "SnapshotHeader"
-- Camera.FieldOfView's range. A value outside it would be clamped, not used.
local MIN_FOV_DEG = 1
local MAX_FOV_DEG = 120

export type SnapshotHeader = {
	presentationOrigin: Vector3,
	cameraCFrame: CFrame,
	fieldOfView: number,
}

local function isHeader(instance: Instance): boolean
	return instance.Name == HEADER_NAME and instance:IsA("Configuration")
end

local function typeError(name: string, expectedType: string, value: unknown): never
	error(`Snapshot3D: {HEADER_NAME}.{name} must be a {expectedType}, got {typeof(value)}`)
end

local function isFinite(value: number): boolean
	return value == value and math.abs(value) ~= math.huge
end

local function isFiniteCFrame(cframe: CFrame): boolean
	for _, component in { cframe:GetComponents() } do
		if not isFinite(component) then
			return false
		end
	end
	return true
end

local function finiteError(name: string, value: unknown): never
	error(`Snapshot3D: {HEADER_NAME}.{name} must be finite, got {value}`)
end

local function read(header: Instance): SnapshotHeader
	local presentationOrigin = header:GetAttribute("PresentationOrigin")
	if typeof(presentationOrigin) ~= "Vector3" then
		return typeError("PresentationOrigin", "Vector3", presentationOrigin)
	end
	if not (isFinite(presentationOrigin.X) and isFinite(presentationOrigin.Y) and isFinite(presentationOrigin.Z)) then
		return finiteError("PresentationOrigin", presentationOrigin)
	end
	local cameraCFrame = header:GetAttribute("SelectionCameraCFrame")
	if typeof(cameraCFrame) ~= "CFrame" then
		return typeError("SelectionCameraCFrame", "CFrame", cameraCFrame)
	end
	if not isFiniteCFrame(cameraCFrame) then
		return finiteError("SelectionCameraCFrame", cameraCFrame)
	end
	local fieldOfView = header:GetAttribute("SelectionFovDeg")
	if typeof(fieldOfView) ~= "number" then
		return typeError("SelectionFovDeg", "number", fieldOfView)
	end
	-- Written so NaN, which fails every comparison, fails it too.
	if not (fieldOfView >= MIN_FOV_DEG and fieldOfView <= MAX_FOV_DEG) then
		error(
			`Snapshot3D: {HEADER_NAME}.SelectionFovDeg must be between {MIN_FOV_DEG} and {MAX_FOV_DEG}, got {fieldOfView}`
		)
	end
	return {
		presentationOrigin = presentationOrigin,
		cameraCFrame = cameraCFrame,
		fieldOfView = fieldOfView,
	}
end

return {
	HEADER_NAME = HEADER_NAME,
	isHeader = isHeader,
	read = read,
}
