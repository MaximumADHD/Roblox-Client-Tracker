--!strict
export type Dependencies = {
	isVoiceEnabledAsync: (player: Player) -> boolean,
	playerHasDevice: (player: Player) -> boolean,
	isPlayerInGame: (player: Player) -> boolean,
	createDevice: (player: Player) -> (),
	log: (...unknown) -> (),
}

-- Players get their default voice device on join, and again whenever voice is enabled mid-session (after FAE), so
-- requests can overlap. The eligibility check yields, so the player may have left by the time it returns.
-- This returns the request function rather than being one, because VoiceDefault is a top-level server script that
-- can't be unit tested: it passes in the service calls and device creation, and each requester keeps its own
-- pending-request state, so tests get a fresh one with fakes.
local function createDefaultVoiceDeviceRequester(dependencies: Dependencies): (player: Player) -> ()
	local pendingPlayers: { [Player]: boolean } = {}
	local requestedWhilePending: { [Player]: boolean } = {}

	local function tryCreateDevice(player: Player)
		local ok, result = pcall(dependencies.isVoiceEnabledAsync, player)
		if not ok then
			dependencies.log("Error getting voice enabled status for", player.Name, ': "', result, '"')
			return
		end
		dependencies.log("Voice enabled for", player.Name, ":", result)
		if result and dependencies.isPlayerInGame(player) then
			xpcall(dependencies.createDevice, function(err)
				dependencies.log("Error creating voice device for", player.Name, ': "', err, '"')
			end, player)
		end
	end

	return function(player: Player)
		if pendingPlayers[player] then
			-- The pending check may have started before voice was enabled, so it's checked again once it finishes.
			requestedWhilePending[player] = true
			return
		end
		if dependencies.playerHasDevice(player) then
			dependencies.log("Skipping voice device for", player.Name, "that already has one")
			return
		end

		pendingPlayers[player] = true
		repeat
			requestedWhilePending[player] = nil
			tryCreateDevice(player)
		until not requestedWhilePending[player]
			or dependencies.playerHasDevice(player)
			or not dependencies.isPlayerInGame(player)
		pendingPlayers[player] = nil
		requestedWhilePending[player] = nil
	end
end

return createDefaultVoiceDeviceRequester
