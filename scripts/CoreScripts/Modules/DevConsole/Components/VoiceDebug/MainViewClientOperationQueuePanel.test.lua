local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)

local ClientOperationQueuePanel = require(script.Parent.MainViewClientOperationQueuePanel)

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
	local element = Roact.createElement(ClientOperationQueuePanel, { remoteOperations = {} })
	local instance = Roact.mount(element)
	Roact.unmount(instance)
end)

it("shows the empty-state message when no operations have executed", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(ClientOperationQueuePanel, { remoteOperations = { operations = {}, opQueueCaptureEnabled = true } }),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "No activity observed yet.")).never.toBeNil()
end)

it("does not show the capture-off notice before any data has been collected", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(Roact.createElement(ClientOperationQueuePanel, { remoteOperations = {} }), container)

	local texts = allTexts(container)
	Roact.unmount(instance)

	for _, text in texts do
		expect(text:find("Executed operations appear here once it is on%.")).toBeNil()
	end
end)

it("shows the capture-off notice when opQueueCaptureEnabled is false", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(ClientOperationQueuePanel, { remoteOperations = { operations = {}, opQueueCaptureEnabled = false } }),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	local foundNotice = false
	for _, text in texts do
		if text:find("Executed operations appear here once it is on%.") then
			foundNotice = true
		end
	end
	expect(foundNotice).toBe(true)
end)

it("renders real executed-operation names as readable labels, not raw Type::State strings", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(ClientOperationQueuePanel, {
			remoteOperations = {
				operations = {
					{ name = "ClientJoinOperation::Joining", operationType = "ClientJoinOperation", timestampSeconds = 1, timestampText = "00:01" },
				},
				opQueueCaptureEnabled = true,
			},
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "Join: Joining")).never.toBeNil()
	expect(table.find(texts, "ClientJoinOperation::Joining")).toBeNil()
end)

it("excludes ClientCullingOperation by default while other operations still render", function()
	local container = Instance.new("Frame")
	local instance = Roact.mount(
		Roact.createElement(ClientOperationQueuePanel, {
			remoteOperations = {
				operations = {
					{ name = "ClientJoinOperation::Joining", operationType = "ClientJoinOperation", timestampSeconds = 1, timestampText = "00:01" },
					{
						name = "ClientCullingOperation::ClientCullingGatherAudibilityState",
						operationType = "ClientCullingOperation",
						timestampSeconds = 2,
						timestampText = "00:02",
					},
					{ name = "ClientCullingOperation::Done", operationType = "ClientCullingOperation", timestampSeconds = 3, timestampText = "00:03" },
				},
				opQueueCaptureEnabled = true,
			},
		}),
		container
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "Join: Joining")).never.toBeNil()
	expect(table.find(texts, "Culling: Client Culling Gather Audibility")).toBeNil()
	expect(table.find(texts, "Culling: Done")).toBeNil()
	expect(table.find(texts, "Culling")).never.toBeNil()
end)

it("renders every operation after growing past the initial mounted size, with nothing excluded", function()
	local container = Instance.new("Frame")
	local element = Roact.createElement(ClientOperationQueuePanel, {
		remoteOperations = {
			operations = {
				{ name = "ClientJoinOperation::Joining", operationType = "ClientJoinOperation", timestampSeconds = 1, timestampText = "00:01" },
			},
			opQueueCaptureEnabled = true,
		},
	})
	local instance = Roact.mount(element, container)

	instance = Roact.update(
		instance,
		Roact.createElement(ClientOperationQueuePanel, {
			remoteOperations = {
				operations = {
					{ name = "ClientJoinOperation::Joining", operationType = "ClientJoinOperation", timestampSeconds = 1, timestampText = "00:01" },
					{ name = "ClientPublishOperation::Publishing", operationType = "ClientPublishOperation", timestampSeconds = 5, timestampText = "00:05" },
					{
						name = "ClientMuteUnmuteOperation::MuteUnmuteInitializeState",
						operationType = "ClientMuteUnmuteOperation",
						timestampSeconds = 10,
						timestampText = "00:10",
					},
					{
						name = "ClientICETrickleOperation::CollectICECandidatesState",
						operationType = "ClientICETrickleOperation",
						timestampSeconds = 15,
						timestampText = "00:15",
					},
					{ name = "ClientSubscribeOperation::Subscribing", operationType = "ClientSubscribeOperation", timestampSeconds = 20, timestampText = "00:20" },
					{ name = "ClientTurnAuthOperation::Refreshing", operationType = "ClientTurnAuthOperation", timestampSeconds = 25, timestampText = "00:25" },
				},
				opQueueCaptureEnabled = true,
			},
		})
	)

	local texts = allTexts(container)
	Roact.unmount(instance)

	expect(table.find(texts, "Join: Joining")).never.toBeNil()
	expect(table.find(texts, "Publish: Publishing")).never.toBeNil()
	expect(table.find(texts, "Mute/Unmute: Mute Unmute Initialize")).never.toBeNil()
	expect(table.find(texts, "ICE Trickle: Collect ICE Candidates")).never.toBeNil()
	expect(table.find(texts, "Subscribe: Subscribing")).never.toBeNil()
	expect(table.find(texts, "TURN Auth: Refreshing")).never.toBeNil()
end)

it("does not exclude a different operation type when one type is excluded", function()
	local entries = {
		{ name = "ClientMuteUnmuteOperation::MuteUnmuteInitializeState", operationType = "ClientMuteUnmuteOperation" },
		{ name = "ClientICETrickleOperation::InitializeState", operationType = "ClientICETrickleOperation" },
	}
	local filtered = ClientOperationQueuePanel._filterOperations(entries, { ClientMuteUnmuteOperation = true }, false)

	expect(#filtered).toBe(1)
	expect(filtered[1].name).toBe("ClientICETrickleOperation::InitializeState")
end)

describe("_filterOperations", function()
	it("drops entries whose operationType is excluded", function()
		local entries = { { operationType = "A" }, { operationType = "B" }, { operationType = "C" } }
		local filtered = ClientOperationQueuePanel._filterOperations(entries, { B = true }, false)

		expect(#filtered).toBe(2)
		expect(filtered[1].operationType).toBe("A")
		expect(filtered[2].operationType).toBe("C")
	end)

	it("returns everything (other than Culling) when nothing is excluded", function()
		local entries = { { operationType = "A" }, { operationType = "B" } }
		expect(#ClientOperationQueuePanel._filterOperations(entries, {}, false)).toBe(2)
	end)

	it("drops every state variant of an excluded operation type", function()
		local entries = {
			{ name = "ClientMuteUnmuteOperation::MuteUnmuteInitializeState", operationType = "ClientMuteUnmuteOperation" },
			{ name = "ClientMuteUnmuteOperation::Done", operationType = "ClientMuteUnmuteOperation" },
			{ name = "ClientJoinOperation::Joining", operationType = "ClientJoinOperation" },
		}
		local filtered = ClientOperationQueuePanel._filterOperations(entries, { ClientMuteUnmuteOperation = true }, false)

		expect(#filtered).toBe(1)
		expect(filtered[1].name).toBe("ClientJoinOperation::Joining")
	end)

	it("hides ClientCullingOperation by default even when excludedNames is empty", function()
		local entries = { { operationType = "ClientCullingOperation" }, { operationType = "ClientJoinOperation" } }
		local filtered = ClientOperationQueuePanel._filterOperations(entries, {}, false)

		expect(#filtered).toBe(1)
		expect(filtered[1].operationType).toBe("ClientJoinOperation")
	end)

	it("shows only ClientCullingOperation when showCullingExclusively is true, ignoring excludedNames", function()
		local entries = {
			{ operationType = "ClientCullingOperation" },
			{ operationType = "ClientJoinOperation" },
			{ operationType = "ClientMuteUnmuteOperation" },
		}
		local filtered = ClientOperationQueuePanel._filterOperations(entries, {}, true)

		expect(#filtered).toBe(1)
		expect(filtered[1].operationType).toBe("ClientCullingOperation")
	end)
end)

describe("_isChipOn", function()
	it("defaults to Culling off and every other operation on", function()
		expect(ClientOperationQueuePanel._isChipOn("ClientCullingOperation", {}, false)).toBe(false)
		expect(ClientOperationQueuePanel._isChipOn("ClientJoinOperation", {}, false)).toBe(true)
	end)

	it("reads every other chip as off while Culling is exclusively on, regardless of excludedNames", function()
		expect(ClientOperationQueuePanel._isChipOn("ClientCullingOperation", {}, true)).toBe(true)
		expect(ClientOperationQueuePanel._isChipOn("ClientJoinOperation", {}, true)).toBe(false)
		expect(ClientOperationQueuePanel._isChipOn("ClientMuteUnmuteOperation", { ClientMuteUnmuteOperation = false }, true)).toBe(false)
	end)

	it("reads Culling as off once showCullingExclusively is false again, independent of other chips' own state", function()
		expect(ClientOperationQueuePanel._isChipOn("ClientCullingOperation", {}, false)).toBe(false)
		expect(ClientOperationQueuePanel._isChipOn("ClientJoinOperation", { ClientJoinOperation = true }, false)).toBe(false)
		expect(ClientOperationQueuePanel._isChipOn("ClientMuteUnmuteOperation", { ClientJoinOperation = true }, false)).toBe(true)
	end)
end)

describe("_nextChipState", function()
	it("toggles showCullingExclusively without touching excludedNames", function()
		local nextState = ClientOperationQueuePanel._nextChipState(
			"ClientCullingOperation",
			{ excludedNames = { ClientJoinOperation = true }, showCullingExclusively = false }
		)
		expect(nextState.showCullingExclusively).toBe(true)
		expect(nextState.excludedNames.ClientJoinOperation).toBe(true)
	end)

	it("toggles a chip's own exclusion when Culling is not exclusive", function()
		local nextState = ClientOperationQueuePanel._nextChipState(
			"ClientJoinOperation",
			{ excludedNames = {}, showCullingExclusively = false }
		)
		expect(nextState.excludedNames.ClientJoinOperation).toBe(true)
		expect(nextState.showCullingExclusively).toBe(false)
	end)

	it("turns a chip on and exits exclusive mode when it wasn't excluded before Culling became exclusive", function()
		local nextState = ClientOperationQueuePanel._nextChipState(
			"ClientJoinOperation",
			{ excludedNames = {}, showCullingExclusively = true }
		)
		expect(ClientOperationQueuePanel._isChipOn("ClientJoinOperation", nextState.excludedNames, nextState.showCullingExclusively)).toBe(true)
	end)

	it("turns a chip on and exits exclusive mode even when it was already excluded before Culling became exclusive", function()
		local nextState = ClientOperationQueuePanel._nextChipState(
			"ClientJoinOperation",
			{ excludedNames = { ClientJoinOperation = true }, showCullingExclusively = true }
		)
		expect(ClientOperationQueuePanel._isChipOn("ClientJoinOperation", nextState.excludedNames, nextState.showCullingExclusively)).toBe(true)
	end)
end)

