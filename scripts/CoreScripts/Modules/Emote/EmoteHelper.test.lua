--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local DeferredLuaHelpers = require(CorePackages.Workspace.Packages.TestUtils).DeferredLuaHelpers
local waitForEventsTimes = DeferredLuaHelpers.waitForEventsTimes

-- EmoteHelper only routes its waits through the injectable field with the extraction flag on.
local EXTRACTION_FLAG = "EmoteHelperInjectableWait"
require(script.Parent.Flags.FFlagEmoteHelperInjectableWait)
local previousExtraction = game:GetFastFlag(EXTRACTION_FLAG)
game:SetFastFlagForTesting(EXTRACTION_FLAG, true)
-- Drop the cached flag module so EmoteHelper re-reads the overridden value.
jest.resetModules()
local EmoteHelper = require(script.Parent.EmoteHelper)
game:SetFastFlagForTesting(EXTRACTION_FLAG, previousExtraction)

-- Enough deferred-event rounds for: stop signal -> internal wait resumes -> finish event delivered.
local SETTLE_ROUNDS = 4

local function createSignal()
	local listeners = {}
	local signal = {}
	function signal:Connect(callback)
		local connection = { Connected = true }
		listeners[connection] = callback
		function connection.Disconnect()
			connection.Connected = false
			listeners[connection] = nil
		end
		return connection
	end
	function signal:Fire(...)
		for connection, callback in table.clone(listeners) do
			if connection.Connected then
				callback(...)
			end
		end
	end
	function signal:getListenerCount()
		local count = 0
		for _ in listeners do
			count += 1
		end
		return count
	end
	return signal
end

local function createTrack(options)
	options = options or {}
	local track = {
		Looped = options.looped or false,
		IsPlaying = if options.isPlaying == nil then true else options.isPlaying,
		Animation = options.animation,
		Stopped = createSignal(),
		KeyframeReached = createSignal(),
		_className = options.className or "AnimationTrack",
	}
	function track:IsA(className)
		return className == self._className
	end
	return track
end

-- A default chat emote as the Animate script plays it: the Animation lives in a
-- folder named after the emote.
local function createChatEmoteTrack(emoteName, options)
	options = options or {}
	options.animation = { Parent = { Name = emoteName } }
	return createTrack(options)
end

local function createPlayer(options)
	options = options or {}
	local playing = options.playingTracks or {}
	local animator = {
		GetPlayingAnimationTracks = function()
			return table.clone(playing)
		end,
	}
	local humanoid = {
		FindFirstChildOfClass = function(_, className)
			return if className == "Animator" and options.animator ~= false then animator else nil
		end,
	}
	local character = {
		FindFirstChildOfClass = function(_, className)
			return if className == "Humanoid" and options.humanoid ~= false then humanoid else nil
		end,
	}
	return {
		Character = if options.character == false then nil else character,
		playingTracks = playing,
	}
end

describe("EmoteHelper", function()
	local originalWait

	beforeEach(function()
		jest.useFakeTimers()
		originalWait = EmoteHelper.wait
		EmoteHelper.wait = task.wait
	end)

	afterEach(function()
		jest.runOnlyPendingTimers()
		EmoteHelper.wait = originalWait
		jest.useRealTimers()
	end)

	describe("getAnyActiveDefaultChatTriggeredEmoteTrack", function()
		it("SHOULD return a playing default chat emote track", function()
			local wave = createChatEmoteTrack("wave")
			local player = createPlayer({ playingTracks = { wave } })

			expect(EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(player)).toBe(wave)
		end)

		it("SHOULD find each legacy default emote", function()
			for emoteName in EmoteHelper.LegacyDefaultEmotes do
				local track = createChatEmoteTrack(emoteName)
				local player = createPlayer({ playingTracks = { track } })

				expect(EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(player)).toBe(track)
			end
		end)

		it("SHOULD skip emotes outside the default chat set", function()
			local player = createPlayer({ playingTracks = { createChatEmoteTrack("floss") } })

			expect(EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(player)).toBeNil()
		end)

		it("SHOULD skip default emote tracks that are not playing", function()
			local player = createPlayer({ playingTracks = { createChatEmoteTrack("wave", { isPlaying = false }) } })

			expect(EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(player)).toBeNil()
		end)

		it("SHOULD skip stream tracks", function()
			local stream = createChatEmoteTrack("wave", { className = "AnimationStreamTrack" })
			local player = createPlayer({ playingTracks = { stream } })

			expect(EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(player)).toBeNil()
		end)

		it("SHOULD skip tracks whose Animation has no parent", function()
			local orphan = createTrack({ animation = { Parent = nil } })
			local player = createPlayer({ playingTracks = { orphan } })

			expect(EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(player)).toBeNil()
		end)

		it.each({
			{ case = "no character", options = { character = false } },
			{ case = "no Humanoid", options = { humanoid = false } },
			{ case = "no Animator", options = { animator = false } },
		})("SHOULD return nil when the player has $case", function(row)
			expect(EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(createPlayer(row.options))).toBeNil()
		end)
	end)

	describe("createEmoteFinishEvent", function()
		local function listen(player, track, isChatTriggered)
			local onFinished = jest.fn()
			-- BindableEvent signals only accept real functions, and jest.fn() is a callable table.
			EmoteHelper.createEmoteFinishEvent(player, track, isChatTriggered):Connect(function(...)
				onFinished(...)
			end)
			return onFinished
		end

		describe("wheel emotes", function()
			it("SHOULD fire when the emote track stops", function()
				local track = createTrack()
				local onFinished = listen(createPlayer(), track, false)

				track.Stopped:Fire()
				waitForEventsTimes(SETTLE_ROUNDS)

				expect(onFinished).toHaveBeenCalledTimes(1)
			end)

			it("SHOULD fire when a non-looping emote reaches its End keyframe", function()
				local track = createTrack()
				local onFinished = listen(createPlayer(), track, false)

				track.KeyframeReached:Fire("End")
				waitForEventsTimes(SETTLE_ROUNDS)

				expect(onFinished).toHaveBeenCalledTimes(1)
			end)

			it("SHOULD not fire when a looping emote reaches its End keyframe", function()
				local track = createTrack({ looped = true })
				local onFinished = listen(createPlayer(), track, false)

				track.KeyframeReached:Fire("End")
				waitForEventsTimes(SETTLE_ROUNDS)

				expect(onFinished).never.toHaveBeenCalled()
			end)

			it("SHOULD fire after the loop timeout when the track never reports stopping", function()
				local track = createTrack()
				local onFinished = listen(createPlayer(), track, false)

				jest.advanceTimersByTime(EmoteHelper.EMOTE_LOOP_WAIT_TIMEOUT * 1000 - 100)
				waitForEventsTimes(SETTLE_ROUNDS)
				expect(onFinished).never.toHaveBeenCalled()

				jest.advanceTimersByTime(200)
				waitForEventsTimes(SETTLE_ROUNDS)
				expect(onFinished).toHaveBeenCalledTimes(1)
			end)

			it("SHOULD extend the timeout each time a looping emote reaches a keyframe", function()
				local track = createTrack({ looped = true })
				local onFinished = listen(createPlayer(), track, false)

				jest.advanceTimersByTime(4000)
				track.KeyframeReached:Fire("End")
				jest.advanceTimersByTime(4000)
				waitForEventsTimes(SETTLE_ROUNDS)
				expect(onFinished).never.toHaveBeenCalled()

				jest.advanceTimersByTime(1500)
				waitForEventsTimes(SETTLE_ROUNDS)
				expect(onFinished).toHaveBeenCalledTimes(1)
			end)

			it("SHOULD fire only once when several end signals arrive", function()
				local track = createTrack()
				local onFinished = listen(createPlayer(), track, false)

				track.KeyframeReached:Fire("End")
				track.Stopped:Fire()
				jest.advanceTimersByTime(EmoteHelper.EMOTE_LOOP_WAIT_TIMEOUT * 1000)
				waitForEventsTimes(SETTLE_ROUNDS)

				expect(onFinished).toHaveBeenCalledTimes(1)
			end)

			it("SHOULD disconnect from the emote track once finished", function()
				local track = createTrack()
				listen(createPlayer(), track, false)

				track.Stopped:Fire()
				waitForEventsTimes(SETTLE_ROUNDS)

				expect(track.Stopped:getListenerCount()).toBe(0)
				expect(track.KeyframeReached:getListenerCount()).toBe(0)
			end)
		end)

		describe("chat emotes", function()
			it("SHOULD fire after the transition wait when no default emote is still playing", function()
				local track = createChatEmoteTrack("wave")
				local player = createPlayer()
				local onFinished = listen(player, track, true)

				track.Stopped:Fire()
				waitForEventsTimes(SETTLE_ROUNDS)
				expect(onFinished).never.toHaveBeenCalled()

				jest.advanceTimersByTime(EmoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME * 1000)
				waitForEventsTimes(SETTLE_ROUNDS)
				expect(onFinished).toHaveBeenCalledTimes(1)
			end)

			it("SHOULD treat the End keyframe as finished even for a looping chat emote", function()
				local track = createChatEmoteTrack("dance", { looped = true })
				local onFinished = listen(createPlayer(), track, true)

				track.KeyframeReached:Fire("End")
				waitForEventsTimes(SETTLE_ROUNDS)
				jest.advanceTimersByTime(EmoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME * 1000)
				waitForEventsTimes(SETTLE_ROUNDS)

				expect(onFinished).toHaveBeenCalledTimes(1)
			end)

			it("SHOULD keep waiting while another default chat emote is playing", function()
				local first = createChatEmoteTrack("wave")
				local second = createChatEmoteTrack("dance")
				local player = createPlayer({ playingTracks = { second } })
				local onFinished = listen(player, first, true)

				first.Stopped:Fire()
				waitForEventsTimes(SETTLE_ROUNDS)
				jest.advanceTimersByTime(EmoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME * 1000)
				waitForEventsTimes(SETTLE_ROUNDS)
				expect(onFinished).never.toHaveBeenCalled()

				table.clear(player.playingTracks)
				second.Stopped:Fire()
				waitForEventsTimes(SETTLE_ROUNDS)
				jest.advanceTimersByTime(EmoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME * 1000)
				waitForEventsTimes(SETTLE_ROUNDS)
				expect(onFinished).toHaveBeenCalledTimes(1)
			end)
		end)
	end)
end)
