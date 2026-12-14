--[[
	Writes a captured face expression back onto every FaceControls under `root`.

	FACS properties copy on Clone but are not saved to a file, so a snapshot
	loaded from its screenshot comes back with neutral faces. The capture keeps
	each non-zero property as an attribute on the same FaceControls (see
	faceExpressionAttributes), and this copies those attributes back onto the
	properties.

	A saved file is not signed and can be edited on disk, so only finite numbers
	are restored, clamped to the 0..1 the properties take.

	While DFFlagCLI211415 is on, the engine turns script writes to TongueOut,
	TongueUp and TongueDown into no-ops, so a restored face keeps its tongue at
	rest. That is the engine's call, made in the property setter; do not route
	around it.
]]
local faceExpressionAttributes = require(script.Parent.faceExpressionAttributes)

local PREFIX = faceExpressionAttributes.PREFIX
local PROPERTIES = faceExpressionAttributes.PROPERTIES

-- FaceControls has no string indexer in the engine type definitions, so the
-- property is written through a view that names its FACS fields by string.
type FacsProperties = { [string]: number }

local function restoreFaceControls(faceControls: FaceControls)
	local properties = (faceControls :: unknown) :: FacsProperties
	for _, property in PROPERTIES do
		local value = faceControls:GetAttribute(PREFIX .. property)
		-- value == value is false only for NaN.
		if typeof(value) == "number" and value == value and math.abs(value) ~= math.huge then
			local clamped = math.clamp(value, 0, 1)
			-- An engine without this property errors on the write. One missing
			-- control should cost that control, not the whole scene.
			pcall(function()
				properties[property] = clamped
			end)
		end
	end
end

local function restoreFaceExpressions(root: Instance)
	for _, descendant in root:GetDescendants() do
		if descendant:IsA("FaceControls") then
			restoreFaceControls(descendant)
		end
	end
end

return restoreFaceExpressions
