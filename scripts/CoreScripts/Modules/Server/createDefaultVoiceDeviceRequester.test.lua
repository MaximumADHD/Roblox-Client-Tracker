local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local createDefaultVoiceDeviceRequester = require(script.Parent.createDefaultVoiceDeviceRequester)

type Dependencies = createDefaultVoiceDeviceRequester.Dependencies

local function makePlayer(name: string): Player
	return ({ Name = name } :: unknown) :: Player
end

describe("createDefaultVoiceDeviceRequester", function()
	local player: Player
	local voiceEnabled: boolean
	local inGame: boolean
	local devices: { [Player]: boolean }
	local dependencies: Dependencies
	local createDevice

	beforeEach(function()
		player = makePlayer("Player1")
		voiceEnabled = true
		inGame = true
		devices = {}
		createDevice = jest.fn(function(forPlayer: Player)
			devices[forPlayer] = true
		end)
		dependencies = {
			isVoiceEnabledAsync = jest.fn(function()
				return voiceEnabled
			end),
			playerHasDevice = function(forPlayer: Player)
				return devices[forPlayer] == true
			end,
			isPlayerInGame = function()
				return inGame
			end,
			createDevice = createDevice,
			log = function() end,
		}
	end)

	it("creates a device for a voice-enabled player", function()
		createDefaultVoiceDeviceRequester(dependencies)(player)

		expect(createDevice).toHaveBeenCalledTimes(1)
		expect(createDevice).toHaveBeenCalledWith(player)
	end)

	it("doesn't create a device for a player who isn't voice enabled", function()
		voiceEnabled = false

		createDefaultVoiceDeviceRequester(dependencies)(player)

		expect(createDevice).never.toHaveBeenCalled()
	end)

	it("skips a player who already has a device without checking eligibility", function()
		devices[player] = true

		createDefaultVoiceDeviceRequester(dependencies)(player)

		expect(dependencies.isVoiceEnabledAsync).never.toHaveBeenCalled()
		expect(createDevice).never.toHaveBeenCalled()
	end)

	it("doesn't create a device for a player who left during the eligibility check", function()
		dependencies.isVoiceEnabledAsync = function()
			inGame = false
			return true
		end

		createDefaultVoiceDeviceRequester(dependencies)(player)

		expect(createDevice).never.toHaveBeenCalled()
	end)

	it("doesn't create a device when the eligibility check errors", function()
		dependencies.isVoiceEnabledAsync = function(): boolean
			error("eligibility unavailable")
		end

		createDefaultVoiceDeviceRequester(dependencies)(player)

		expect(createDevice).never.toHaveBeenCalled()
	end)

	it("finishes the request when creating the device errors", function()
		createDevice.mockImplementation(function()
			error("create failed")
		end)
		local requestDevice = createDefaultVoiceDeviceRequester(dependencies)

		requestDevice(player)
		requestDevice(player)

		expect(dependencies.isVoiceEnabledAsync).toHaveBeenCalledTimes(2)
	end)

	describe("with a request already pending", function()
		local requestDevice
		local finishCheck: (boolean) -> ()

		beforeEach(function()
			requestDevice = createDefaultVoiceDeviceRequester(dependencies)
			dependencies.isVoiceEnabledAsync = jest.fn(function()
				local thread = coroutine.running()
				finishCheck = function(result)
					task.spawn(thread, result)
				end
				return coroutine.yield()
			end)
			task.spawn(requestDevice, player)
		end)

		it("creates only one device for overlapping requests", function()
			requestDevice(player)
			finishCheck(true)

			expect(createDevice).toHaveBeenCalledTimes(1)
			expect(dependencies.isVoiceEnabledAsync).toHaveBeenCalledTimes(1)
		end)

		it("checks again when a request arrives while an earlier check returns not enabled", function()
			requestDevice(player)
			finishCheck(false)
			expect(dependencies.isVoiceEnabledAsync).toHaveBeenCalledTimes(2)

			finishCheck(true)
			expect(createDevice).toHaveBeenCalledTimes(1)
		end)

		it("doesn't check again without a new request", function()
			finishCheck(false)

			expect(dependencies.isVoiceEnabledAsync).toHaveBeenCalledTimes(1)
			expect(createDevice).never.toHaveBeenCalled()
		end)
	end)
end)
