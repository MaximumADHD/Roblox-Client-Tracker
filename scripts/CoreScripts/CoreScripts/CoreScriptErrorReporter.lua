--!nonstrict
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ScriptContext = game:GetService("ScriptContext")

local FFlagCoreScriptErrorCounterIgnoreReporterSampling =
	game:DefineFastFlag("CoreScriptErrorCounterIgnoreReporterSampling", false)
local FFlagCoreScriptErrorReporterStartTracking = game:DefineFastFlag("CoreScriptErrorReporterStartTracking", false)

local RobloxGui = CoreGui.RobloxGui
local RateLimiter = require(RobloxGui.Modules.ErrorReporting.RateLimiter)
local PiiFilter = require(RobloxGui.Modules.ErrorReporting.PiiFilter)
local LuaCoreScriptsErrorV2CounterConfig = require(RobloxGui.Modules.ErrorReporting.LuaCoreScriptsErrorV2CounterConfig)
local createCoreScriptErrorHandler = require(RobloxGui.Modules.ErrorReporting.createCoreScriptErrorHandler)
local createCoreScriptReportProcessor = require(RobloxGui.Modules.ErrorReporting.createCoreScriptReportProcessor)
local createCoreScriptSentryReporter = require(RobloxGui.Modules.ErrorReporting.createCoreScriptSentryReporter)

local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol).default

-- Enable CoreScript session with error reporting
local SessionWithErrorReporter = require(CorePackages.Workspace.Packages.AppObservability).SessionWithErrorReporter
local LuaCoreScriptsSessionWithErrorConfig =
	require(RobloxGui.Modules.ErrorReporting.LuaCoreScriptsSessionWithErrorConfig)

-- The PII filter and rate limit flags below keep their Backtrace-era names so
-- their production values carry over; they apply to every reporter.
game:DefineFastInt("CoreScriptBacktracePIIFilterEraseTimeoutSeconds", 5 * 60)

-- These values control how many times we report the same error in a given period.
-- For these defaults, we will report the same message + stack combination 5 times per
-- minute, and ignore subsequent occurrences.
game:DefineFastFlag("CoreScriptBacktraceRepeatedErrorRateLimiting", true)
game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitCount", 5)
game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitPeriod", 60)
-- How long to wait, in tenths of a second, between ticks of the rate limit clock.
-- Higher values will improve performance but may cause repeated errors to be ignored
-- beyond the settings above.
game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths", 10)

local FStringCoreScriptSentryDsn = game:DefineFastString("CoreScriptSentryDsn", "")
local FIntCoreScriptSentryRolloutPercentage = game:DefineFastInt("CoreScriptSentryRolloutPercentage", 0)

local function CanReportCoreScriptSentry()
	return math.random(1, 100) <= math.clamp(FIntCoreScriptSentryRolloutPercentage, 0, 100)
end

-- Turn Sentry off with an empty DSN or FIntCoreScriptSentryRolloutPercentage = 0.
local isSentryEnabled = FStringCoreScriptSentryDsn ~= "" and CanReportCoreScriptSentry()

if isSentryEnabled or FFlagCoreScriptErrorCounterIgnoreReporterSampling then
	local processReport, staticAttributes = createCoreScriptReportProcessor()

	local piiFilter = PiiFilter.new({
		eraseTimeout = game:GetFastInt("CoreScriptBacktracePIIFilterEraseTimeoutSeconds"),
	})
	-- Without tracking, cleanPii has no player names or IDs to replace.
	if FFlagCoreScriptErrorReporterStartTracking then
		piiFilter:startTracking()
	end

	local useRateLimiting = game:GetFastFlag("CoreScriptBacktraceRepeatedErrorRateLimiting")
	local rateLimiter
	if useRateLimiting then
		rateLimiter = RateLimiter.new({
			period = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitPeriod"),
			threshold = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitCount"),
			processInterval = game:GetFastInt("CoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths") / 10,
		})
	end
	-- Without the clock, counts never decay and a repeated error stays
	-- suppressed for the rest of the session.
	if FFlagCoreScriptErrorReporterStartTracking and rateLimiter ~= nil then
		rateLimiter:startDecrementClock()
	end

	local sessionErrorReporter = SessionWithErrorReporter.new(LuaCoreScriptsSessionWithErrorConfig, 300, nil)

	local reporters = {}

	if isSentryEnabled then
		local sentryReporter = createCoreScriptSentryReporter({
			dsn = FStringCoreScriptSentryDsn,
			processErrorReportMethod = processReport,
		})
		if sentryReporter ~= nil then
			table.insert(reporters, sentryReporter)
		end
	end

	local handleErrorDetailed = createCoreScriptErrorHandler({
		piiFilter = piiFilter,
		rateLimiter = rateLimiter,
		reporters = reporters,
		onErrorReported = function()
			LoggingProtocol:logRobloxTelemetryCounter(LuaCoreScriptsErrorV2CounterConfig, 1)

			if #reporters > 0 then
				sessionErrorReporter:reportEvent(1, nil, "ERROR")
			end
		end,
	})

	-- Sentry can fail to initialize (a bad DSN); don't count errors that no
	-- reporter will upload.
	if #reporters > 0 or FFlagCoreScriptErrorCounterIgnoreReporterSampling then
		ScriptContext.ErrorDetailed:Connect(function(...)
			local success, message = pcall(handleErrorDetailed, ...)

			if not success then
				warn(("CoreScript error reporter failed to handle an error:\n%s"):format(message))
			end
		end)
	end

	if isSentryEnabled then
		local serverVersionRemote = RobloxReplicatedStorage:WaitForChild("GetServerVersion", math.huge)
		local serverVersion = serverVersionRemote:InvokeServer()
		staticAttributes.ServerVersion = serverVersion
	end
end
