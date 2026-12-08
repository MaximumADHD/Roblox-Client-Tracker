--!strict
local AvatarMoodUtils = {}

function AvatarMoodUtils.isAnimation(instance: Instance?): boolean
	return instance ~= nil and instance:IsA("Animation")
end

-- Passes the Humanoid that was just added rather than one looked up when the listener was connected,
-- because the character may have had no Humanoid at that point.
function AvatarMoodUtils.connectHumanoidAdded(
	character: Instance,
	onHumanoidAdded: (humanoid: Humanoid) -> ()
): RBXScriptConnection
	return character.ChildAdded:Connect(function(child)
		if child:IsA("Humanoid") then
			onHumanoidAdded(child)
		end
	end)
end

return AvatarMoodUtils
