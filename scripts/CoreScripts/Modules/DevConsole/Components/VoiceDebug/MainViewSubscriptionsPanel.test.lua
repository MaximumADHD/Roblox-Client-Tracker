local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local it = JestGlobals.it
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)

local SubscriptionsPanel = require(script.Parent.MainViewSubscriptionsPanel)

local function allTexts(instance): { string }
	local texts = {}
	for _, descendant in instance:GetDescendants() do
		if descendant:IsA("TextLabel") then
			table.insert(texts, descendant.Text)
		end
	end
	return texts
end

it("should create and destroy without errors", function()
	local element = Roact.createElement(SubscriptionsPanel, {
		subscriptions = {},
	})
	local instance = Roact.mount(element)
	Roact.unmount(instance)
end)

it("shows a single placeholder row when there are no subscriptions", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(Roact.createElement(SubscriptionsPanel, { subscriptions = {} }), container)

	local texts = allTexts(container)
	Roact.unmount(instance)

	local placeholderCount = 0
	for _, text in texts do
		if text == "—" then
			placeholderCount += 1
		end
	end
	expect(placeholderCount).toBe(1)
end)

it("renders the column headers matching MetricsGuiSubscriptionSnapshot's fields", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(Roact.createElement(SubscriptionsPanel, { subscriptions = {} }), container)

	local texts = allTexts(container)
	Roact.unmount(instance)

	for _, expectedHeader in
		{ "AUDIO SSRC", "FEED ID", "USER ID", "AUDIO MID", "BITRATE", "CODEC", "CULLED", "MUTED", "MUTED LOCALLY" }
	do
		expect(table.find(texts, expectedHeader)).never.toBeNil()
	end
end)

it("formats a real subscription row's ssrc as hex and booleans as Yes/No", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(SubscriptionsPanel, {
			subscriptions = {
				{
					userId = 123,
					feedReferenceId = 456,
					audioSsrc = 3735928559,
					audioMid = "audio0",
					culled = false,
					isMuted = true,
					isMutedLocally = false,
				},
			},
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "0xDEADBEEF")).never.toBeNil()
	expect(table.find(texts, "123")).never.toBeNil()
	expect(table.find(texts, "456")).never.toBeNil()
	expect(table.find(texts, "audio0")).never.toBeNil()
	expect(table.find(texts, "Yes")).never.toBeNil()
	expect(table.find(texts, "No")).never.toBeNil()
end)

it("formats a real, non-culled subscription's bitrate to two decimals and shows its codec name", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(SubscriptionsPanel, {
			subscriptions = {
				{ userId = 1, culled = false, incomingBitrateKbps = 42.987654, codecName = "audio/opus" },
			},
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "42.99 kbps")).never.toBeNil()
	expect(table.find(texts, "audio/opus")).never.toBeNil()
end)

it("shows a real (possibly near-zero) bitrate for a muted-but-not-culled subscription", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(SubscriptionsPanel, {
			subscriptions = {
				{ userId = 1, culled = false, isMuted = true, incomingBitrateKbps = 0, codecName = "audio/opus" },
			},
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "0.00 kbps")).never.toBeNil()
end)

it("shows an em dash for bitrate and codec on a culled subscription even if stale data is present", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(SubscriptionsPanel, {
			subscriptions = {
				{ userId = 1, culled = true, incomingBitrateKbps = 99.9, codecName = "audio/opus" },
			},
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "99.90 kbps")).toBeNil()
	expect(table.find(texts, "audio/opus")).toBeNil()

	local function countDashes(subscription): number
		local baselineContainer = Instance.new("Frame")
		local baselineInstance = Roact.mount(
			Roact.createElement(SubscriptionsPanel, { subscriptions = { subscription } }),
			baselineContainer
		)
		local baselineTexts = allTexts(baselineContainer)
		Roact.unmount(baselineInstance)
		local count = 0
		for _, text in baselineTexts do
			if text == "—" then
				count += 1
			end
		end
		return count
	end

	expect(countDashes({ userId = 1, culled = true, incomingBitrateKbps = 99.9, codecName = "audio/opus" })).toBe(
		countDashes({ userId = 1, culled = true })
	)
end)

it("shows an em dash for bitrate and codec when no data has arrived yet", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(SubscriptionsPanel, {
			subscriptions = {
				{
					userId = 1,
					feedReferenceId = 456,
					audioSsrc = 3735928559,
					audioMid = "audio0",
					culled = false,
					isMuted = false,
					isMutedLocally = false,
				},
			},
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	local dashCount = 0
	for _, text in texts do
		if text == "—" then
			dashCount += 1
		end
	end
	expect(dashCount).toBe(2)
end)

it("tints a culled row's background but leaves a normal row untinted", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(SubscriptionsPanel, {
			subscriptions = {
				{ userId = 1, culled = false },
				{ userId = 2, culled = true },
			},
		}),
		container
	)

	local rowFrames = {}
	for _, descendant in container:GetDescendants() do
		if descendant:IsA("Frame") and descendant.Name:match("^subscription%d+$") then
			table.insert(rowFrames, descendant)
		end
	end
	Roact.unmount(instance)

	expect(#rowFrames).toBe(2)
	local transparencies = { rowFrames[1].BackgroundTransparency, rowFrames[2].BackgroundTransparency }
	table.sort(transparencies)
	expect(transparencies[1]).toBeLessThan(transparencies[2])
end)
