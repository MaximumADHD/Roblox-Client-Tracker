local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)

local RemoteOperationsPanel = require(script.Parent.MainViewRemoteOperationsPanel)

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
	local element = Roact.createElement(RemoteOperationsPanel, { remoteOperations = {} })
	local instance = Roact.mount(element)
	Roact.unmount(instance)
end)

it("shows an empty-state message when no operations have been observed", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(Roact.createElement(RemoteOperationsPanel, { remoteOperations = {} }), container)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "No messages observed yet.")).never.toBeNil()
end)

it("does not show a capture-off banner before any data has been collected", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(Roact.createElement(RemoteOperationsPanel, { remoteOperations = {} }), container)

	local texts = allTexts(container)
	Roact.unmount(instance)

	for _, text in texts do
		expect(text:find("capture is off")).toBeNil()
		expect(text:find("VoiceChatEventReplicatorWrapperEnabled")).toBeNil()
	end
end)

it("shows the received-capture-off notice when receivedCaptureEnabled is false", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(RemoteOperationsPanel, {
			remoteOperations = { sent = {}, received = {}, sentCaptureEnabled = false, receivedCaptureEnabled = false },
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	local foundNotice = false
	for _, text in texts do
		if text:find("Sent and received events appear here once it is on%.") then
			foundNotice = true
		end
	end
	expect(foundNotice).toBe(true)
end)

it("shows the sent-capture-off notice when only sentCaptureEnabled is false", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(RemoteOperationsPanel, {
			remoteOperations = { sent = {}, received = {}, sentCaptureEnabled = false, receivedCaptureEnabled = true },
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	local foundNotice = false
	for _, text in texts do
		if text:find("VoiceChatEventReplicatorWrapperEnabled") then
			foundNotice = true
		end
	end
	expect(foundNotice).toBe(true)
end)

it("renders merged sent/received rows as their curated readable labels, not raw event names", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(RemoteOperationsPanel, {
			remoteOperations = {
				sent = { { name = "PublishStateChange", timestampSeconds = 10, timestampText = "00:10" } },
				received = { { name = "JoinedVoice", timestampSeconds = 5, timestampText = "00:05" } },
				sentCaptureEnabled = true,
				receivedCaptureEnabled = true,
			},
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "Publish State Change")).never.toBeNil()
	expect(table.find(texts, "Joined Voice")).never.toBeNil()
end)

it("renders every entry after growing past the initial mounted size, with nothing excluded", function()
	local container = Instance.new("Frame")
	local element = Roact.createElement(RemoteOperationsPanel, {
		remoteOperations = {
			sent = { { name = "PublishStateChange1", timestampSeconds = 1, timestampText = "00:01" } },
			received = {},
			sentCaptureEnabled = true,
			receivedCaptureEnabled = true,
		},
	})
	local instance = Roact.mount(element, container)

	instance = Roact.update(
		instance,
		Roact.createElement(RemoteOperationsPanel, {
			remoteOperations = {
				sent = {
					{ name = "PublishStateChange1", timestampSeconds = 1, timestampText = "00:01" },
					{ name = "PublishStateChange2", timestampSeconds = 30, timestampText = "00:30" },
				},
				received = {
					{ name = "MuteStatusChanged1", timestampSeconds = 5, timestampText = "00:05" },
					{ name = "MuteStatusChanged2", timestampSeconds = 15, timestampText = "00:15" },
					{ name = "MuteStatusChanged3", timestampSeconds = 20, timestampText = "00:20" },
					{ name = "MuteStatusChanged4", timestampSeconds = 25, timestampText = "00:25" },
				},
				sentCaptureEnabled = true,
				receivedCaptureEnabled = true,
			},
		})
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "Publish State Change1")).never.toBeNil()
	expect(table.find(texts, "Publish State Change2")).never.toBeNil()
	expect(table.find(texts, "Mute Status Changed1")).never.toBeNil()
	expect(table.find(texts, "Mute Status Changed2")).never.toBeNil()
	expect(table.find(texts, "Mute Status Changed3")).never.toBeNil()
	expect(table.find(texts, "Mute Status Changed4")).never.toBeNil()
end)

describe("_mergeChronologically", function()
	it("merges two chronological decks into ascending order, tagging source", function()
		local sent = { { name = "A", timestampSeconds = 1 }, { name = "C", timestampSeconds = 3 } }
		local received = { { name = "B", timestampSeconds = 2 } }

		local merged = RemoteOperationsPanel._mergeChronologically(sent, received)

		expect(#merged).toBe(3)
		expect(merged[1].name).toBe("A")
		expect(merged[1].tag).toBe("snt")
		expect(merged[2].name).toBe("B")
		expect(merged[2].tag).toBe("srv")
		expect(merged[3].name).toBe("C")
		expect(merged[3].tag).toBe("snt")
	end)

	it("prefers sent on an exact timestamp tie, matching the native tie-break", function()
		local sent = { { name = "SentAtTen", timestampSeconds = 10 } }
		local received = { { name = "ReceivedAtTen", timestampSeconds = 10 } }

		local merged = RemoteOperationsPanel._mergeChronologically(sent, received)

		expect(merged[1].name).toBe("SentAtTen")
		expect(merged[2].name).toBe("ReceivedAtTen")
	end)

	it("handles an empty deck on either side", function()
		expect(#RemoteOperationsPanel._mergeChronologically({}, {})).toBe(0)
		expect(#RemoteOperationsPanel._mergeChronologically({ { name = "A", timestampSeconds = 1 } }, {})).toBe(1)
	end)
end)

