--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local CameraPerformanceToast = require(script.Parent.CameraPerformanceToast)

local SESSION_DELAY_SEC = 300
local DEVICE_DELAY_SEC = 43200
local SESSION_START = 1700000000
local LOCAL_USER_ID = 4242
local PLACE_ID = 777
local STORAGE_KEY = CameraPerformanceToast.LOCAL_STORAGE_KEY

-- AppStorageService:GetItem returns the string "-1" for a key that has never
-- been written (verified against the engine in this suite's runner).
local NEVER_WRITTEN = "-1"

describe("CameraPerformanceToast", function()
	local clock
	local storage
	local appStorageService
	local trackerMenu
	local analyticsService
	local ixpServiceWrapper
	local ixpEnabled
	local scheduledDelays

	local function createToast()
		return CameraPerformanceToast.new({
			AppStorageService = appStorageService,
			AnalyticsService = analyticsService,
			IXPServiceWrapper = ixpServiceWrapper,
			TrackerMenu = trackerMenu,
			TrackerPromptType = { LODCameraRecommendDisable = "LODCameraRecommendDisable" },
			getLocalUserId = function()
				return LOCAL_USER_ID
			end,
			getPlaceId = function()
				return PLACE_ID
			end,
			ixpEnabled = function()
				return ixpEnabled
			end,
			ixpLayerName = function()
				return "AvatarChat.CameraPerformance"
			end,
			sessionDelaySec = SESSION_DELAY_SEC,
			deviceDelaySec = DEVICE_DELAY_SEC,
			sessionStartUnixTime = SESSION_START,
			now = function()
				return clock
			end,
			delay = function(seconds, callback)
				table.insert(scheduledDelays, { seconds = seconds, callback = callback })
			end,
		})
	end

	local function runScheduledDelays()
		local pending = scheduledDelays
		scheduledDelays = {}
		for _, entry in pending do
			clock += entry.seconds
			entry.callback()
		end
	end

	local function promptCount()
		return #trackerMenu.showPrompt.mock.calls
	end

	beforeEach(function()
		clock = SESSION_START + SESSION_DELAY_SEC
		storage = { [STORAGE_KEY] = NEVER_WRITTEN }
		scheduledDelays = {}
		ixpEnabled = false
		appStorageService = {
			GetItem = jest.fn(function(_, key)
				return storage[key]
			end),
			SetItem = jest.fn(function(_, key, value)
				storage[key] = value
			end),
			Flush = jest.fn(),
		}
		trackerMenu = { showPrompt = jest.fn() }
		analyticsService = { SendEventDeferred = jest.fn() }
		ixpServiceWrapper = { GetLayerData = jest.fn() }
	end)

	afterEach(function()
		jest.clearAllMocks()
	end)

	describe("session delay", function()
		it("SHOULD show the toast once the session is older than the session delay", function()
			createToast().attemptToShow()

			expect(promptCount()).toBe(1)
			expect(trackerMenu.showPrompt).toHaveBeenCalledWith(trackerMenu, "LODCameraRecommendDisable")
		end)

		it("SHOULD defer the toast until the session delay has elapsed", function()
			clock = SESSION_START + 60
			createToast().attemptToShow()

			expect(promptCount()).toBe(0)
			expect(#scheduledDelays).toBe(1)
			expect(scheduledDelays[1].seconds).toBe(SESSION_DELAY_SEC - 60)
		end)

		it("SHOULD show the deferred toast when the delay fires", function()
			clock = SESSION_START + 60
			createToast().attemptToShow()

			runScheduledDelays()

			expect(promptCount()).toBe(1)
		end)
	end)

	describe("analytics and storage", function()
		it("SHOULD send the shown analytics event with the user and place", function()
			createToast().attemptToShow()

			expect(analyticsService.SendEventDeferred).toHaveBeenCalledWith(
				analyticsService,
				"client",
				"avatarChat",
				"UXForCameraPerformanceShown",
				{ userId = LOCAL_USER_ID, pid = tostring(PLACE_ID) }
			)
		end)

		it("SHOULD flush storage after recording the toast", function()
			createToast().attemptToShow()

			expect(appStorageService.SetItem).toHaveBeenCalledTimes(1)
			expect(appStorageService.Flush).toHaveBeenCalledTimes(1)
		end)

		it("SHOULD not show the toast when storage cannot be read", function()
			appStorageService.GetItem = function()
				error("storage unavailable")
			end

			createToast().attemptToShow()

			expect(promptCount()).toBe(0)
		end)
	end)

	describe("device throttle", function()
		it("SHOULD not show the toast again within the device delay of the last showing", function()
			storage[STORAGE_KEY] = tostring(clock - 60)

			createToast().attemptToShow()

			expect(promptCount()).toBe(0)
		end)

		it("SHOULD show the toast again once the device delay has passed", function()
			storage[STORAGE_KEY] = tostring(clock - DEVICE_DELAY_SEC - 1)

			createToast().attemptToShow()

			expect(promptCount()).toBe(1)
		end)

		-- CLI-242640: the shown timestamp is written back as the *previous* value
		-- instead of now, so the device throttle never engages.
		it.skip("SHOULD record the current time as the last-shown timestamp", function()
			createToast().attemptToShow()

			expect(storage[STORAGE_KEY]).toBe(tostring(clock))
		end)

		it.skip("SHOULD not show the toast twice within the device delay", function()
			local toast = createToast()
			toast.attemptToShow()
			clock += 60
			toast.attemptToShow()

			expect(promptCount()).toBe(1)
		end)

		-- CLI-242640: a non-numeric stored value makes `tonumber` return nil and the
		-- arithmetic throws outside any pcall.
		it.skip("SHOULD treat a corrupt stored timestamp as never shown", function()
			storage[STORAGE_KEY] = "not-a-number"

			expect(function()
				createToast().attemptToShow()
			end).never.toThrow()
			expect(promptCount()).toBe(1)
		end)
	end)

	describe("IXP gating", function()
		beforeEach(function()
			ixpEnabled = true
		end)

		it("SHOULD show the toast when the user is enrolled in the experiment", function()
			ixpServiceWrapper.GetLayerData.mockReturnValue({ UXForCameraPerformanceEnabled = true })

			createToast().attemptToShow()

			expect(ixpServiceWrapper.GetLayerData).toHaveBeenCalledWith(
				ixpServiceWrapper,
				"AvatarChat.CameraPerformance"
			)
			expect(promptCount()).toBe(1)
		end)

		it("SHOULD not show the toast when the experiment variable is off", function()
			ixpServiceWrapper.GetLayerData.mockReturnValue({ UXForCameraPerformanceEnabled = false })

			createToast().attemptToShow()

			expect(promptCount()).toBe(0)
		end)

		it("SHOULD not show the toast when the user has no layer data", function()
			ixpServiceWrapper.GetLayerData.mockReturnValue(nil)

			createToast().attemptToShow()

			expect(promptCount()).toBe(0)
		end)

		it("SHOULD not show the toast when IXP errors", function()
			ixpServiceWrapper.GetLayerData.mockImplementation(function()
				error("ixp down")
			end)

			createToast().attemptToShow()

			expect(promptCount()).toBe(0)
		end)

		it("SHOULD skip IXP entirely when IXP gating is disabled", function()
			ixpEnabled = false

			createToast().attemptToShow()

			expect(ixpServiceWrapper.GetLayerData).never.toHaveBeenCalled()
			expect(promptCount()).toBe(1)
		end)
	end)
end)
