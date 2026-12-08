--!nonstrict
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local FakeFaceAnimatorService = require(script.Parent.TestHelpers.FakeFaceAnimatorService)

-- Ensures the FInt is defined before it is overridden.
require(RobloxGui.Modules.Flags.GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec)

local INTERVAL_FLAG = "FacialAnimationStreamingHeartbeatStatsIntervalSec"
local EXTRACTION_FLAG = "FacialAnimationStreamingUseExtractedModules"
-- Ensures the extraction flag is defined before it is overridden.
require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingUseExtractedModules)
local INTERVAL_SEC = 60
local LOCAL_USER_ID = 98765

local TrackingMode = {
	None = 0,
	AudioOnly = 1,
	VideoOnly = 2,
	AudioVideo = 3,
}

describe("FacialAnimationStreamingHeartbeatStats", function()
	local previousInterval
	local previousExtraction
	local faceAnimatorService
	local logTelemetry
	local HeartbeatStats

	local function loadModule(interval)
		game:SetFastIntForTesting(INTERVAL_FLAG, interval)
		-- The module only resolves services through MockableProxyServices with the extraction flag on.
		game:SetFastFlagForTesting(EXTRACTION_FLAG, true)
		jest.resetModules()

		local MockableProxyServices = require(CorePackages.Workspace.Packages.MockableProxyServices)
		MockableProxyServices.FaceAnimatorService = faceAnimatorService
		MockableProxyServices.Players = { LocalPlayer = { UserId = LOCAL_USER_ID } }
		MockableProxyServices.RbxAnalyticsService = {
			GetSessionId = function()
				return "session-id"
			end,
			GetPlaySessionId = function()
				return "play-session-id"
			end,
		}

		local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol).default
		logTelemetry = jest.spyOn(LoggingProtocol, "logRobloxTelemetryEvent").mockImplementation(function() end)

		HeartbeatStats = require(script.Parent.FacialAnimationStreamingHeartbeatStats)
	end

	local function reportCount()
		return #logTelemetry.mock.calls
	end

	local function lastReportFields()
		local calls = logTelemetry.mock.calls
		-- logRobloxTelemetryEvent(self, eventConfig, standardizedFields, customFields)
		return calls[#calls][4]
	end

	beforeEach(function()
		jest.useFakeTimers()
		previousInterval = game:GetFastInt(INTERVAL_FLAG)
		previousExtraction = game:GetFastFlag(EXTRACTION_FLAG)
		faceAnimatorService = FakeFaceAnimatorService.new()
	end)

	afterEach(function()
		if HeartbeatStats then
			HeartbeatStats.Cleanup()
			jest.runOnlyPendingTimers()
			HeartbeatStats = nil
		end
		local MockableProxyServices = require(CorePackages.Workspace.Packages.MockableProxyServices)
		MockableProxyServices.FaceAnimatorService = nil
		MockableProxyServices.Players = nil
		MockableProxyServices.RbxAnalyticsService = nil
		game:SetFastIntForTesting(INTERVAL_FLAG, previousInterval)
		game:SetFastFlagForTesting(EXTRACTION_FLAG, previousExtraction)
		jest.restoreAllMocks()
		jest.useRealTimers()
	end)

	describe("WHEN the heartbeat interval is disabled", function()
		it("SHOULD not report any telemetry on Initialize", function()
			loadModule(0)
			HeartbeatStats.Initialize()
			jest.advanceTimersByTime(INTERVAL_SEC * 3 * 1000)

			expect(reportCount()).toBe(0)
		end)

		it("SHOULD not listen to FaceAnimatorService property changes", function()
			loadModule(0)
			HeartbeatStats.Initialize()

			expect(faceAnimatorService:getListenerCount("VideoAnimationEnabled")).toBe(0)
			expect(faceAnimatorService:getListenerCount("AudioAnimationEnabled")).toBe(0)
		end)
	end)

	describe("WHEN the heartbeat interval is enabled", function()
		it("SHOULD report a heartbeat immediately on Initialize", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()

			expect(reportCount()).toBe(1)
		end)

		it("SHOULD report again after each interval elapses", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()

			jest.advanceTimersByTime(INTERVAL_SEC * 1000)
			expect(reportCount()).toBe(2)

			jest.advanceTimersByTime(INTERVAL_SEC * 1000)
			expect(reportCount()).toBe(3)
		end)

		it("SHOULD include session identity fields in the report", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()

			local fields = lastReportFields()
			expect(fields.userid).toBe(tostring(LOCAL_USER_ID))
			expect(fields.sessionid).toBe("session-id")
			expect(fields.pid).toBe(tostring(game.PlaceId))
			expect(fields.universeid).toBe(tostring(game.GameId))
		end)

		it.each({
			{ video = false, audio = false, expected = TrackingMode.None },
			{ video = false, audio = true, expected = TrackingMode.AudioOnly },
			{ video = true, audio = false, expected = TrackingMode.VideoOnly },
			{ video = true, audio = true, expected = TrackingMode.AudioVideo },
		})("SHOULD report trackingMode $expected for video=$video audio=$audio", function(case)
			faceAnimatorService.VideoAnimationEnabled = case.video
			faceAnimatorService.AudioAnimationEnabled = case.audio
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()

			expect(lastReportFields().trackingMode).toBe(case.expected)
		end)

		it("SHOULD update trackingMode when the camera is turned on mid-session", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()

			faceAnimatorService:set("VideoAnimationEnabled", true)
			jest.advanceTimersByTime(INTERVAL_SEC * 1000)

			expect(lastReportFields().trackingMode).toBe(TrackingMode.VideoOnly)
		end)

		it("SHOULD attribute elapsed time to the mode that was active", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()

			jest.advanceTimersByTime(10 * 1000)
			faceAnimatorService:set("AudioAnimationEnabled", true)
			jest.advanceTimersByTime(20 * 1000)
			faceAnimatorService:set("VideoAnimationEnabled", true)
			jest.advanceTimersByTime(30 * 1000)

			local fields = lastReportFields()
			expect(fields[tostring(TrackingMode.None)]).toBeCloseTo(10, 1)
			expect(fields[tostring(TrackingMode.AudioOnly)]).toBeCloseTo(20, 1)
			expect(fields[tostring(TrackingMode.AudioVideo)]).toBeCloseTo(30, 1)
			expect(fields[tostring(TrackingMode.VideoOnly)]).toBeCloseTo(0, 1)
		end)

		it("SHOULD reset accumulated times after each report", function()
			faceAnimatorService.VideoAnimationEnabled = true
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()

			jest.advanceTimersByTime(INTERVAL_SEC * 1000)
			faceAnimatorService:set("VideoAnimationEnabled", false)
			jest.advanceTimersByTime(INTERVAL_SEC * 1000)

			local fields = lastReportFields()
			expect(fields[tostring(TrackingMode.VideoOnly)]).toBeCloseTo(0, 1)
			expect(fields[tostring(TrackingMode.None)]).toBeCloseTo(INTERVAL_SEC, 1)
		end)
	end)

	describe("Cleanup", function()
		it("SHOULD stop reporting heartbeats", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()
			HeartbeatStats.Cleanup()

			jest.advanceTimersByTime(INTERVAL_SEC * 3 * 1000)

			expect(reportCount()).toBe(1)
		end)

		it("SHOULD disconnect FaceAnimatorService listeners", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()
			HeartbeatStats.Cleanup()

			expect(faceAnimatorService:getListenerCount("VideoAnimationEnabled")).toBe(0)
			expect(faceAnimatorService:getListenerCount("AudioAnimationEnabled")).toBe(0)
		end)
	end)

	-- CLI-242633: Initialize/Cleanup are not re-entrant. These tests describe the
	-- intended behavior and stay skipped until that bug is fixed.
	describe("re-initialization", function()
		it.skip("SHOULD not hold duplicate listeners when Initialize is called twice", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()
			HeartbeatStats.Initialize()

			expect(faceAnimatorService:getListenerCount("VideoAnimationEnabled")).toBe(1)
			expect(faceAnimatorService:getListenerCount("AudioAnimationEnabled")).toBe(1)
		end)

		it.skip("SHOULD report once per interval after Cleanup then Initialize within one interval", function()
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()
			jest.advanceTimersByTime(10 * 1000)
			HeartbeatStats.Cleanup()
			HeartbeatStats.Initialize()
			local reportsAfterReinit = reportCount()

			jest.advanceTimersByTime(INTERVAL_SEC * 2 * 1000)

			expect(reportCount() - reportsAfterReinit).toBe(2)
		end)

		it.skip("SHOULD not count time spent cleaned up as tracking time", function()
			faceAnimatorService.VideoAnimationEnabled = true
			loadModule(INTERVAL_SEC)
			HeartbeatStats.Initialize()
			HeartbeatStats.Cleanup()

			jest.advanceTimersByTime(500 * 1000)
			HeartbeatStats.Initialize()

			expect(lastReportFields()[tostring(TrackingMode.VideoOnly)]).toBeCloseTo(0, 1)
		end)
	end)
end)
