--[[
	Hide the name and health display of every Humanoid under `root`.

	A Workspace host draws them over a scene's characters, which would put a
	player's name in a rendered moment. A ViewportFrame host draws neither, so
	this is harmless there.
]]
local function hideHumanoid(humanoid: Humanoid)
	humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll
	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	humanoid.NameDisplayDistance = 0
end

local function hideHumanoidNames(root: Instance)
	if root:IsA("Humanoid") then
		hideHumanoid(root)
	end
	for _, descendant in root:GetDescendants() do
		if descendant:IsA("Humanoid") then
			hideHumanoid(descendant)
		end
	end
end

return hideHumanoidNames
