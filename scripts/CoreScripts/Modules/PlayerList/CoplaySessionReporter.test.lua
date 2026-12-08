local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

local CoplaySessionReporter = require(script.Parent.CoplaySessionReporter)

local UNIVERSE_ID = "4242"
local LOCAL_USER_ID = 1

type FakePlayer = {
	UserId: number,
	Parent: any,
}

local function createSignal()
	local callbacks = {}
	local signal = {}
	function signal:Connect(callback)
		callbacks[callback] = true
		return {
			Disconnect = function()
				callbacks[callback] = nil
			end,
		}
	end
	function signal:Fire(...)
		for callback in callbacks do
			callback(...)
		end
	end
	function signal:getConnectionCount()
		local count = 0
		for _ in callbacks do
			count += 1
		end
		return count
	end
	return signal
end

local function createFakePlayers()
	local players = {
		PlayerAdded = createSignal(),
		friendStatusByUserId = {},
		list = {} :: { FakePlayer },
	}
	local localPlayer = {
		UserId = LOCAL_USER_ID,
		FriendStatusChanged = createSignal(),
		Parent = players :: any,
	}
	localPlayer.GetFriendStatus = jest.fn(function(_self, player)
		return players.friendStatusByUserId[player.UserId] or Enum.FriendStatus.Unknown
	end)
	players.LocalPlayer = localPlayer
	table.insert(players.list, localPlayer)

	function players:GetPlayers()
		return self.list
	end
	function players:add(userId: number, friendStatus: Enum.FriendStatus?)
		local player: FakePlayer = { UserId = userId, Parent = players }
		self.friendStatusByUserId[userId] = friendStatus
		table.insert(self.list, player)
		return player
	end
	function players:join(userId: number, friendStatus: Enum.FriendStatus?)
		local player = self:add(userId, friendStatus)
		self.PlayerAdded:Fire(player)
		return player
	end
	return players
end

describe("CoplaySessionReporter", function()
	local players
	local publish: any
	local reporter
	local universeId

	local function createReporter(reporterPlayers)
		return CoplaySessionReporter.new({
			players = reporterPlayers :: any,
			getUniverseId = function()
				return universeId
			end,
			publish = publish,
		})
	end

	beforeEach(function()
		players = createFakePlayers()
		publish = jest.fn()
		universeId = UNIVERSE_ID
		reporter = createReporter(players)
	end)

	afterEach(function()
		reporter.stop()
		jest.clearAllMocks()
	end)

	local function expectPositiveResult(startupUniverseId: string?)
		expect(publish).toHaveBeenCalledTimes(2)
		expect(publish.mock.calls[1][1]).toEqual({
			universeId = startupUniverseId or UNIVERSE_ID,
			isCoplaySession = false,
		})
		expect(publish).toHaveBeenLastCalledWith({
			universeId = UNIVERSE_ID,
			isCoplaySession = true,
		})
	end

	local function expectOnlyReset()
		expect(publish).toHaveBeenCalledTimes(1)
		expect(publish).toHaveBeenLastCalledWith({ universeId = UNIVERSE_ID, isCoplaySession = false })
	end

	it("should publish false when it starts", function()
		reporter.start()

		expectOnlyReset()
	end)

	it("should detect a cached friend already in the server immediately", function()
		local friend = players:add(2, Enum.FriendStatus.Friend)
		reporter.start()

		expect(players.LocalPlayer.GetFriendStatus).toHaveBeenCalledWith(players.LocalPlayer, friend)
		expectPositiveResult()
	end)

	it("should detect a cached friend on PlayerAdded without a friendship event", function()
		reporter.start()
		players:join(2, Enum.FriendStatus.Friend)

		expectPositiveResult()
	end)

	it("should detect a status arriving after the startup cache read", function()
		local friend = players:add(2, Enum.FriendStatus.Unknown)
		reporter.start()
		players.LocalPlayer.FriendStatusChanged:Fire(friend, Enum.FriendStatus.Friend)

		expectPositiveResult()
	end)

	it("should detect a status arriving after a player joins", function()
		reporter.start()
		local friend = players:join(2, Enum.FriendStatus.Unknown)
		players.LocalPlayer.FriendStatusChanged:Fire(friend, Enum.FriendStatus.Friend)

		expectPositiveResult()
	end)

	it("should subscribe before scanning existing players", function()
		local friend = players:add(2, Enum.FriendStatus.Unknown)
		players.GetPlayers = function(self)
			self.LocalPlayer.FriendStatusChanged:Fire(friend, Enum.FriendStatus.Friend)
			return self.list
		end
		reporter.start()

		expectPositiveResult()
	end)

	it("should keep checking other players when a friend status lookup throws", function()
		players:add(2, Enum.FriendStatus.NotFriend)
		players.LocalPlayer.GetFriendStatus.mockImplementation(function(_self, player)
			if player.UserId == 2 or player.UserId == 3 then
				error("friend status lookup failed")
			end
			return players.friendStatusByUserId[player.UserId] or Enum.FriendStatus.Unknown
		end)
		reporter.start()
		players:join(3, Enum.FriendStatus.NotFriend)
		players:join(4, Enum.FriendStatus.Friend)

		expectPositiveResult()
	end)

	it("should check later players while an earlier lookup is yielding", function()
		local yieldingThread: thread? = nil
		players:add(2, Enum.FriendStatus.NotFriend)
		players:add(3, Enum.FriendStatus.Friend)
		players.LocalPlayer.GetFriendStatus.mockImplementation(function(_self, player)
			if player.UserId == 2 then
				yieldingThread = coroutine.running()
				coroutine.yield()
			end
			return players.friendStatusByUserId[player.UserId] or Enum.FriendStatus.Unknown
		end)
		reporter.start()

		expect(yieldingThread).never.toBeNil()
		expectPositiveResult()
		task.cancel(assert(yieldingThread))
	end)

	it("should detect a friendship made during the session", function()
		local player = players:add(2, Enum.FriendStatus.NotFriend)
		reporter.start()
		players.LocalPlayer.FriendStatusChanged:Fire(player, Enum.FriendStatus.Friend)

		expectPositiveResult()
	end)

	it("should ignore unknown statuses, non-friends and pending requests", function()
		local player = players:add(2, Enum.FriendStatus.Unknown)
		reporter.start()
		players.LocalPlayer.FriendStatusChanged:Fire(player, Enum.FriendStatus.NotFriend)
		players.LocalPlayer.FriendStatusChanged:Fire(player, Enum.FriendStatus.FriendRequestSent)
		players.LocalPlayer.FriendStatusChanged:Fire(player, Enum.FriendStatus.FriendRequestReceived)

		expectOnlyReset()
	end)

	it("should ignore the local player in the scan and friendship events", function()
		reporter.start()
		players.LocalPlayer.FriendStatusChanged:Fire(players.LocalPlayer, Enum.FriendStatus.Friend)

		expect(players.LocalPlayer.GetFriendStatus).never.toHaveBeenCalled()
		expectOnlyReset()
	end)

	it("should not classify a player who has already left as overlapping", function()
		local player = players:add(2)
		player.Parent = nil
		reporter.start()
		players.LocalPlayer.FriendStatusChanged:Fire(player, Enum.FriendStatus.Friend)

		expect(players.LocalPlayer.GetFriendStatus).never.toHaveBeenCalled()
		expectOnlyReset()
	end)

	it("should not classify overlap after the local player leaves", function()
		local player = players:add(2)
		reporter.start()
		players.LocalPlayer.Parent = nil
		players.LocalPlayer.FriendStatusChanged:Fire(player, Enum.FriendStatus.Friend)

		expectOnlyReset()
	end)

	it("should publish a positive result only once and disconnect both listeners", function()
		reporter.start()
		local player = players:join(2)
		players.LocalPlayer.FriendStatusChanged:Fire(player, Enum.FriendStatus.Friend)
		players.LocalPlayer.FriendStatusChanged:Fire(player, Enum.FriendStatus.Friend)
		players:join(3, Enum.FriendStatus.Friend)
		reporter.start()

		expectPositiveResult()
		expect(players.PlayerAdded:getConnectionCount()).toBe(0)
		expect(players.LocalPlayer.FriendStatusChanged:getConnectionCount()).toBe(0)
	end)

	it("should preserve a positive result after the friend leaves", function()
		reporter.start()
		local friend = players:join(2, Enum.FriendStatus.Friend)
		friend.Parent = nil
		players.LocalPlayer.FriendStatusChanged:Fire(friend, Enum.FriendStatus.NotFriend)

		expectPositiveResult()
	end)

	it("should not duplicate listeners when started twice", function()
		reporter.start()
		reporter.start()

		expectOnlyReset()
		expect(players.PlayerAdded:getConnectionCount()).toBe(1)
		expect(players.LocalPlayer.FriendStatusChanged:getConnectionCount()).toBe(1)
	end)

	it("should stop observing players when stopped", function()
		reporter.start()
		reporter.stop()
		players:join(2, Enum.FriendStatus.Friend)

		expectOnlyReset()
		expect(players.LocalPlayer.GetFriendStatus).never.toHaveBeenCalled()
		expect(players.PlayerAdded:getConnectionCount()).toBe(0)
		expect(players.LocalPlayer.FriendStatusChanged:getConnectionCount()).toBe(0)
	end)

	it("should reset to false when a new reporter starts in a solo server", function()
		players:add(2, Enum.FriendStatus.Friend)
		reporter.start()
		local soloReporter = createReporter(createFakePlayers())
		soloReporter.start()
		soloReporter.stop()

		expect(publish).toHaveBeenCalledTimes(3)
		expect(publish).toHaveBeenLastCalledWith({ universeId = UNIVERSE_ID, isCoplaySession = false })
	end)

	it("should read universe identity when the friend is detected", function()
		universeId = "0"
		reporter.start()
		universeId = UNIVERSE_ID
		players:join(2, Enum.FriendStatus.Friend)

		expectPositiveResult("0")
	end)

	it("should validate the message it publishes to the app", function()
		local validateParams = CoplaySessionReporter.MessageDescriptor.validateParams

		-- validateParams also returns an error message, so keep only the first value.
		expect((validateParams({ universeId = UNIVERSE_ID, isCoplaySession = true }))).toBe(true)
		expect((validateParams({ universeId = UNIVERSE_ID, isCoplaySession = false }))).toBe(true)
		expect((validateParams({ universeId = UNIVERSE_ID, isCoplaySession = "true" }))).toBe(false)
	end)
end)
