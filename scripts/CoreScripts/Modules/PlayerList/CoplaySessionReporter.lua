--!strict
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")

local t = require(CorePackages.Packages.t)
local MessageBus = require(CorePackages.Workspace.Packages.MessageBus).MessageBus

local MessageDescriptor = {
	mid = MessageBus.getMessageId("CoplaySession", "statusChanged"),
	validateParams = t.strictInterface({
		universeId = t.string,
		isCoplaySession = t.boolean,
	}),
}

export type CoplayMessage = {
	universeId: string,
	isCoplaySession: boolean,
}

export type Config = {
	players: Players,
	getUniverseId: () -> string,
	publish: (message: CoplayMessage) -> (),
}

export type CoplaySessionReporter = {
	start: () -> (),
	stop: () -> (),
}

local function createCoplaySessionReporter(config: Config): CoplaySessionReporter
	local connections: { RBXScriptConnection } = {}
	local isStarted = false
	local hasPublished = false

	local function stop()
		isStarted = false
		for _, connection in connections do
			connection:Disconnect()
		end
		table.clear(connections)
	end

	local function publish(isCoplaySession: boolean)
		config.publish({
			universeId = config.getUniverseId(),
			isCoplaySession = isCoplaySession,
		})
	end

	local function reportFriendStatus(player: Player, friendStatus: Enum.FriendStatus)
		local localPlayer = config.players.LocalPlayer
		if
			isStarted
			and localPlayer
			and localPlayer.Parent == config.players
			and player ~= localPlayer
			and player.Parent == config.players
			and friendStatus == Enum.FriendStatus.Friend
		then
			hasPublished = true
			stop()
			publish(true)
		end
	end

	local function lookUpFriendStatus(localPlayer: Player, player: Player)
		local ok, friendStatus = pcall(localPlayer.GetFriendStatus, localPlayer, player)
		if ok then
			reportFriendStatus(player, friendStatus)
		end
	end

	local function checkPlayer(player: Player)
		local localPlayer = config.players.LocalPlayer
		if
			isStarted
			and localPlayer
			and localPlayer.Parent == config.players
			and player ~= localPlayer
			and player.Parent == config.players
		then
			-- GetFriendStatus can yield and throw, so one slow or failed lookup must not hold up or abort the others.
			task.spawn(lookUpFriendStatus, localPlayer, player)
		end
	end

	local function start()
		local localPlayer = config.players.LocalPlayer
		if isStarted or hasPublished or not localPlayer then
			return
		end
		isStarted = true
		publish(false)
		table.insert(connections, localPlayer.FriendStatusChanged:Connect(reportFriendStatus))
		table.insert(connections, config.players.PlayerAdded:Connect(checkPlayer))
		for _, player in config.players:GetPlayers() do
			checkPlayer(player)
		end
	end

	return {
		start = start,
		stop = stop,
	}
end

local defaultReporter: CoplaySessionReporter? = nil

local function getDefault(): CoplaySessionReporter
	if defaultReporter == nil then
		defaultReporter = createCoplaySessionReporter({
			players = Players,
			getUniverseId = function()
				return tostring(game.GameId)
			end,
			publish = function(message)
				MessageBus.publish(MessageDescriptor, message)
			end,
		})
	end
	return defaultReporter :: CoplaySessionReporter
end

return {
	new = createCoplaySessionReporter,
	getDefault = getDefault,
	MessageDescriptor = MessageDescriptor,
}
