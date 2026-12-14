local NUDGE_TYPE = "PartyInviteNudgeInExperience"

local PARTY_ALLOWED_OS_PLATFORMS = {
	["Windows"] = true,
	["iOS"] = true,
	["Android"] = true,
	["OSX"] = true,
	["Win32"] = true,
	["Windows_Universal"] = true,
}

export type CreatePartyNudge = (inviterUserId: number, inviteeUserId: number, nudgeType: string) -> (boolean, unknown)

local function isOnPartySupportedDevice(player: Player): boolean
	return player.VRDevice == ""
		and typeof(player.OsPlatform) == "string"
		and PARTY_ALLOWED_OS_PLATFORMS[player.OsPlatform] == true
end

-- The followed player is the inviter: the backend prompts them to invite the joiner into their Party.
local function tryCreate(followedPlayer: Player?, newPlayer: Player, createPartyNudge: CreatePartyNudge): boolean
	if not followedPlayer then
		return false
	end

	if followedPlayer.PartyId == "" or newPlayer.PartyId ~= "" then
		return false
	end

	if not isOnPartySupportedDevice(followedPlayer) or not isOnPartySupportedDevice(newPlayer) then
		return false
	end

	local success, response = createPartyNudge(followedPlayer.UserId, newPlayer.UserId, NUDGE_TYPE)
	return success and typeof(response) == "table" and (response :: { nudge: unknown? }).nudge ~= nil
end

return {
	isOnPartySupportedDevice = isOnPartySupportedDevice,
	tryCreate = tryCreate,
}
