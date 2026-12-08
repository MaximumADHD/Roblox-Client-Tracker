--!nonstrict
-- Pure math for VR world scaling: the avatar's eye height and the camera
-- HeadScale that maps the player's real height onto it. Extracted from
-- VRAvatarHeightScaling so it can be unit tested.

local VRHeadScale = {}

-- Fraction of the configured player height below which the player is assumed seated.
VRHeadScale.SEATED_HEIGHT_RATIO = 0.8

-- Returns the height of the subject, nil if the character is invalid or dead.
function VRHeadScale.getSubjectHeight(character): number?
	local humanoid = character:FindFirstChild("Humanoid")
	if humanoid and humanoid:GetState() == Enum.HumanoidStateType.Dead then
		return nil
	end

	-- measures the location of the camera to the floor. This uses the camera location from where the playerscripts
	-- would have placed the camera instead of the actual height of the avatar, prioritizing floor location vs
	-- acurate avatar height
	local rootPart = humanoid and humanoid.RootPart or character:FindFirstChild("HumanoidRootPart")
	if rootPart and humanoid then
		local hipHeight = humanoid.HipHeight

		if humanoid.RigType == Enum.HumanoidRigType.R6 then
			-- hip height is always 0 in R6
			hipHeight = 2
		end

		if humanoid.AutomaticScalingEnabled then
			local rootPartSizeOffset = (rootPart.Size.Y / 2) + 0.5
			return rootPart.Size.Y / 2 + hipHeight + rootPartSizeOffset + humanoid.CameraOffset.Y
		else
			return rootPart.Size.Y / 2 + hipHeight + 2 + humanoid.CameraOffset.Y
		end
	end

	-- character is invalid, we can't scale
	return nil
end

-- measuredHeight: headset height above the tracked floor; playerHeight: UserGameSettings.PlayerHeight.
function VRHeadScale.computeHeadScale(avatarHeight: number, measuredHeight: number, playerHeight: number): number
	-- if less than 80% of configured height, assume seated
	if measuredHeight < VRHeadScale.SEATED_HEIGHT_RATIO * playerHeight then
		-- use configured height when seated
		return avatarHeight / playerHeight
	else
		-- use measured height when standing to correctly align the floor position
		return avatarHeight / measuredHeight
	end
end

return VRHeadScale
