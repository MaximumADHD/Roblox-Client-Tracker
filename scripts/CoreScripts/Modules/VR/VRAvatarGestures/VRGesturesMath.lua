--!nonstrict
-- Pure math used by VRAvatarGesturesClient to drive the avatar's tracked head
-- and hands. Extracted so it can be unit tested.

local VRGesturesMath = {}

VRGesturesMath.FIRST_PERSON_THRESHOLD_DISTANCE = 5
VRGesturesMath.HEAD_OFFSET_FORWARD_RATIO = 1 / 8
VRGesturesMath.HEAD_OFFSET_HEIGHT_RATIO = 1 / 4

-- True when the camera is close enough to its focus to count as first person.
-- With scaleByHeadScale, the threshold scales with HeadScale so small avatars
-- (whose third-person zoom is also scaled down) aren't misread as first person.
function VRGesturesMath.isVRFirstPerson(
	cameraPosition: Vector3,
	focusPosition: Vector3,
	headScale: number,
	scaleByHeadScale: boolean
): boolean
	local threshold = VRGesturesMath.FIRST_PERSON_THRESHOLD_DISTANCE
	if scaleByHeadScale then
		threshold = VRGesturesMath.FIRST_PERSON_THRESHOLD_DISTANCE * headScale
	end
	return (cameraPosition - focusPosition).Magnitude <= threshold
end

-- Third-person target for the tracked head, in front of and above the root part.
function VRGesturesMath.getThirdPersonHeadTargetPosition(rootPartCFrame: CFrame): Vector3
	return (rootPartCFrame * CFrame.new(
		0,
		rootPartCFrame.Position.Y * VRGesturesMath.HEAD_OFFSET_HEIGHT_RATIO,
		-rootPartCFrame.Position.Y * VRGesturesMath.HEAD_OFFSET_FORWARD_RATIO
	)).Position
end

return VRGesturesMath
