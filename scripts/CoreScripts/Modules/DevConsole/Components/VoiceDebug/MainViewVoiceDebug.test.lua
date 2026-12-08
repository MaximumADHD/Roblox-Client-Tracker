local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Store = require(CorePackages.Packages.Rodux).Store
local Constants = require(script.Parent.Parent.Parent.Constants)
local DataContext = require(script.Parent.Parent.DataContext)
local MainViewVoiceDebug = require(script.Parent.MainViewVoiceDebug)
local VoiceDebugData = require(script.Parent.VoiceDebugData)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)

local function mountVoiceDebugWithDirectData(container, voiceDebugData: typeof(VoiceDebugData.new())?)
	local store = Store.new(function()
		return {
			MainView = {
				currTabIndex = 0,
				isDeveloperView = true,
			},
		}
	end)

	local element = Roact.createElement(RoactRodux.StoreProvider, {
		store = store,
	}, {
		DataContext = Roact.createElement(DataContext.Provider, {
			value = { VoiceDebugData = voiceDebugData or VoiceDebugData.new() },
		}, {
			MainViewVoiceDebug = Roact.createElement(MainViewVoiceDebug, {
				size = UDim2.new(),
				tabList = {},
			}),
		}),
	})

	return Roact.mount(element, container)
end

local function allTexts(instance): { string }
	local texts = {}
	for _, descendant in instance:GetDescendants() do
		if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
			table.insert(texts, descendant.Text)
		end
	end
	return texts
end

it("should create and destroy without errors", function()
	local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
	local instance = mountVoiceDebugWithDirectData()
	Roact.unmount(instance)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)
end)

describe("getFFlagVoiceDebugConsoleV2", function()
	it("keeps the plain flat row list -- no health strip or group headers -- when off", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(false)
		local container = Instance.new("Frame")
		local instance = mountVoiceDebugWithDirectData(container)

		local texts = allTexts(container)
		Roact.unmount(instance)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(table.find(texts, "Connection")).toBe(nil)
		expect(table.find(texts, "Round-trip")).toBe(nil)
		expect(table.find(texts, "Round-trip time: —")).never.toBe(nil)
		expect(table.find(texts, "Metrics")).toBe(nil)

		expect(table.find(texts, "Concealment events: —")).toBe(nil)
		expect(table.find(texts, "Publisher audio level: —")).toBe(nil)
		expect(table.find(texts, "Subscriber audio level: —")).toBe(nil)
	end)

	it("shows a data lag note built from the party stats poll interval when on", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local container = Instance.new("Frame")
		local instance = mountVoiceDebugWithDirectData(container)

		local texts = allTexts(container)
		Roact.unmount(instance)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		local expectedNote = string.format("Data may lag up to %ds", VoiceDebugData.PARTY_STATS_POLL_INTERVAL_SECONDS)
		expect(table.find(texts, expectedNote)).never.toBe(nil)
	end)

	it("renders the health strip, grouped sections, and sparkline rows when on", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local container = Instance.new("Frame")
		local instance = mountVoiceDebugWithDirectData(container)

		local texts = allTexts(container)
		Roact.unmount(instance)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(table.find(texts, "Round-trip")).never.toBe(nil)
		expect(table.find(texts, "Loss in")).never.toBe(nil)
		expect(table.find(texts, "Jitter in")).never.toBe(nil)
		expect(table.find(texts, "Streams")).never.toBe(nil)

		expect(table.find(texts, "Connection")).never.toBe(nil)
		expect(table.find(texts, "Incoming")).never.toBe(nil)
		expect(table.find(texts, "Outgoing")).never.toBe(nil)

		expect(table.find(texts, "Round-trip time")).never.toBe(nil)
		expect(table.find(texts, "Round-trip time: —")).toBe(nil)

		expect(table.find(texts, "Metrics")).never.toBe(nil)

		expect(table.find(texts, "ms · peak —ms")).never.toBe(nil)

		expect(table.find(texts, "Concealment events")).never.toBe(nil)
		expect(table.find(texts, "Publisher audio level")).never.toBe(nil)
		expect(table.find(texts, "Subscriber audio level")).never.toBe(nil)
	end)
end)

it("rounds bitrate and jitter to two decimal places instead of raw floating-point noise", function()
	local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(false)

	local voiceDebugData = VoiceDebugData.new()
	local statsData = voiceDebugData:getCurrentData()
	statsData.rttMs = 55.678912
	statsData.incomingJitterMs = 3.456789
	statsData.outgoingBitrateKbps = 125.666666
	statsData.jitterBufferDelayMs = 42.987654

	local container = Instance.new("Frame")
	local instance = mountVoiceDebugWithDirectData(container, voiceDebugData)

	ReactRoblox.act(function()
		(voiceDebugData:Signal() :: any):Fire(statsData)
	end)

	local texts = allTexts(container)
	Roact.unmount(instance)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

	expect(table.find(texts, "Round-trip time: 55.68 ms")).never.toBe(nil)
	expect(table.find(texts, "Incoming jitter: 3.46 ms")).never.toBe(nil)
	expect(table.find(texts, "Outgoing bitrate: 125.67 kbps")).never.toBe(nil)
	expect(table.find(texts, "Jitter buffer delay: 42.99 ms")).never.toBe(nil)
end)

it("does not leak V2-only fields through the display-order fallback when the flag is off", function()
	local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(false)

	local voiceDebugData = VoiceDebugData.new()
	local statsData = voiceDebugData:getCurrentData()
	-- V2-only field, present in stats (native always populates it) but must not render with the
	-- flag off -- the fallback loop that renders any key not already placed by displayOrder used
	-- to ignore the flag entirely.
	statsData.totalConcealmentEvents = 3

	local container = Instance.new("Frame")
	local instance = mountVoiceDebugWithDirectData(container, voiceDebugData)

	ReactRoblox.act(function()
		(voiceDebugData:Signal() :: any):Fire(statsData)
	end)

	local texts = allTexts(container)
	Roact.unmount(instance)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

	for _, text in texts do
		expect((string.find(text, "Concealment events"))).toBe(nil)
	end
end)

it("rounds incoming loss percent to two decimal places instead of raw floating-point noise", function()
	local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)

	local voiceDebugData = VoiceDebugData.new()
	local statsData = voiceDebugData:getCurrentData()
	statsData.incomingLossPercent = 37.692307692

	local container = Instance.new("Frame")
	local instance = mountVoiceDebugWithDirectData(container, voiceDebugData)

	ReactRoblox.act(function()
		(voiceDebugData:Signal() :: any):Fire(statsData)
	end)

	local texts = allTexts(container)
	Roact.unmount(instance)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

	expect(table.find(texts, "37.69")).never.toBe(nil)
	expect(table.find(texts, "37.692307692")).toBe(nil)
end)

it("rounds the Round-trip health card's value to two decimal places", function()
	local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)

	local voiceDebugData = VoiceDebugData.new()
	local statsData = voiceDebugData:getCurrentData()
	statsData.rttMs = 55.678912

	local container = Instance.new("Frame")
	local instance = mountVoiceDebugWithDirectData(container, voiceDebugData)

	ReactRoblox.act(function()
		(voiceDebugData:Signal() :: any):Fire(statsData)
	end)

	local texts = allTexts(container)
	Roact.unmount(instance)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

	expect(table.find(texts, "55.68")).never.toBe(nil)
	expect(table.find(texts, "56")).toBe(nil)
end)

-- Regression: the Sparkline's color prop referenced the global `warn` function (Roblox's
-- console-warning builtin, not a local), which is always truthy -- so every plottable row's
-- sparkline rendered WarningYellow regardless of actual severity, never the "ok" HighlightBlue.
it("colors the sparkline by field severity, not unconditionally WarningYellow", function()
	local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)

	local voiceDebugData = VoiceDebugData.new()
	-- rttMs's warn threshold is 150 (VoiceDebugFieldMeta.lua) -- 21 is well inside "ok", so a
	-- correct implementation renders HighlightBlue, not WarningYellow.
	voiceDebugData:_updateSeriesValue("rttMs", 20, 1)
	voiceDebugData:_updateSeriesValue("rttMs", 21, 2)
	local statsData = voiceDebugData:getCurrentData()
	statsData.rttMs = 21

	local container = Instance.new("Frame")
	local instance = mountVoiceDebugWithDirectData(container, voiceDebugData)

	ReactRoblox.act(function()
		(voiceDebugData:Signal() :: any):Fire(statsData)
	end)

	local segmentColors = {}
	for _, descendant in container:GetDescendants() do
		if descendant:IsA("Frame") and descendant.Name:match("^seg%d+$") then
			table.insert(segmentColors, descendant.BackgroundColor3)
		end
	end

	Roact.unmount(instance)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

	expect(#segmentColors > 0).toBe(true)
	for _, color in segmentColors do
		expect(color).toBe(Constants.Color.HighlightBlue)
	end
end)

describe("Freeze util bar button (getFFlagVoiceDebugConsoleV2)", function()
	it("does not render when the flag is off", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(false)
		local container = Instance.new("Frame")
		local instance = mountVoiceDebugWithDirectData(container)

		local texts = allTexts(container)
		Roact.unmount(instance)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(table.find(texts, "Freeze")).toBe(nil)
	end)

	it("renders when the flag is on", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local container = Instance.new("Frame")
		local instance = mountVoiceDebugWithDirectData(container)

		local texts = allTexts(container)
		Roact.unmount(instance)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(table.find(texts, "Freeze")).never.toBe(nil)
	end)
end)

describe("Voice source toggle util bar button (getFFlagVoiceDebugConsoleV2)", function()
	it("does not render when the flag is off", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(false)
		local container = Instance.new("Frame")
		local instance = mountVoiceDebugWithDirectData(container)

		local texts = allTexts(container)
		Roact.unmount(instance)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(table.find(texts, "In-experience")).toBe(nil)
		expect(table.find(texts, "Party voice")).toBe(nil)
	end)

	it("renders both segments alongside Freeze when the flag is on", function()
		local oldFlagValue = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local container = Instance.new("Frame")
		local instance = mountVoiceDebugWithDirectData(container)

		local texts = allTexts(container)
		Roact.unmount(instance)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldFlagValue)

		expect(table.find(texts, "In-experience")).never.toBe(nil)
		expect(table.find(texts, "Party voice")).never.toBe(nil)
		expect(table.find(texts, "Freeze")).never.toBe(nil)
	end)
end)
