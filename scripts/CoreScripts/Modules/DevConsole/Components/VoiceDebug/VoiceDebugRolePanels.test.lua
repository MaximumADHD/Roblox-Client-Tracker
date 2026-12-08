local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible) -- defines the flag
local it: typeof(JestGlobals.it.skip) = if game:GetFastFlag("DevConsoleVoiceDebugPlayerVisible")
	then JestGlobals.it
	else JestGlobals.it.skip

local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConnectivity = require(script.Parent.VoiceDebugRoleConnectivity)
local VoiceDebugRoleSubscriptions = require(script.Parent.VoiceDebugRoleSubscriptions)
local VoiceDebugRoleMessageLog = require(script.Parent.VoiceDebugRoleMessageLog)
local VoiceDebugRoleClientActivity = require(script.Parent.VoiceDebugRoleClientActivity)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)

local oldOverride

beforeEach(function()
	oldOverride = VoiceDebugConsoleV2TestOverride.setForTesting(true)
end)

afterEach(function()
	VoiceDebugConsoleV2TestOverride.setForTesting(oldOverride)
end)

local Player = VoiceDebugViewerRole.Player
local Creator = VoiceDebugViewerRole.Creator
local Text = RoleConstants.Text

local function renderTexts(component, props): { string }
	local container = Instance.new("Frame")
	local handle = Roact.mount(Roact.createElement(component, props), container)
	local texts = {}
	for _, descendant in container:GetDescendants() do
		if descendant:IsA("TextLabel") then
			table.insert(texts, descendant.Text)
		end
	end
	Roact.unmount(handle)
	return texts
end

local function hasText(texts: { string }, wanted: string): boolean
	return table.find(texts, wanted) ~= nil
end

local connectivity = {
	iceConnectionStatePublish = "connected",
	iceConnectionStateSubscribe = "connected",
	iceGatheringStatePublish = "complete",
	rebootCount = 0,
	timeToConnectedMs = 812,
	selectedCandidatePairLocalTypePublish = "host",
	selectedCandidatePairRemoteTypePublish = "srflx",
	selectedCandidatePairLocalTypeSubscribe = "relay",
	selectedCandidatePairRemoteTypeSubscribe = "host",
	publishOffer = "v=0",
}

describe("VoiceDebugRoleConnectivity", function()
	it("shows players only the derived voice connection state", function()
		local texts = renderTexts(VoiceDebugRoleConnectivity, { connectivity = connectivity, viewerRole = Player })
		expect(hasText(texts, RoleConstants.ConnectionState.Connected)).toBe(true)
		expect(hasText(texts, Text.TransportTitle)).toBe(false)
		expect(hasText(texts, "complete")).toBe(false)
	end)

	it("shows creators restarts, join latency and the path type without raw candidate types", function()
		local texts = renderTexts(VoiceDebugRoleConnectivity, { connectivity = connectivity, viewerRole = Creator })
		expect(hasText(texts, Text.TransportTitle)).toBe(true)
		expect(hasText(texts, "812 ms")).toBe(true)
		expect(hasText(texts, RoleConstants.CandidatePath.Direct)).toBe(true)
		expect(hasText(texts, RoleConstants.CandidatePath.Relayed)).toBe(true)
		expect(hasText(texts, "host ↔ srflx")).toBe(false)
		expect(hasText(texts, "complete")).toBe(false)
	end)
end)

describe("VoiceDebugRoleSubscriptions", function()
	local subscriptions = {
		{
			userId = 4821093,
			feedReferenceId = 881,
			audioSsrc = 3735928559,
			audioMid = "audio1",
			codecName = "opus",
			culled = true,
			isMuted = false,
			isMutedLocally = true,
		},
	}

	it("never renders identity, mid or codec columns", function()
		for _, role in { Player, Creator } do
			local texts = renderTexts(VoiceDebugRoleSubscriptions, { subscriptions = subscriptions, viewerRole = role })
			expect(hasText(texts, "4821093")).toBe(false)
			expect(hasText(texts, "881")).toBe(false)
			expect(hasText(texts, "audio1")).toBe(false)
			expect(hasText(texts, "opus")).toBe(false)
			expect(hasText(texts, "0xDEADBEEF")).toBe(true)
		end
	end)

	it("shows players badges and creators Yes/No", function()
		local playerTexts =
			renderTexts(VoiceDebugRoleSubscriptions, { subscriptions = subscriptions, viewerRole = Player })
		expect(hasText(playerTexts, RoleConstants.PlayerSubscriptionBadges.culled)).toBe(true)
		expect(hasText(playerTexts, RoleConstants.PlayerSubscriptionBadges.isMutedLocally)).toBe(true)
		expect(hasText(playerTexts, RoleConstants.PlayerSubscriptionBadges.isMuted)).toBe(false)

		local creatorTexts =
			renderTexts(VoiceDebugRoleSubscriptions, { subscriptions = subscriptions, viewerRole = Creator })
		expect(hasText(creatorTexts, Text.Yes)).toBe(true)
		expect(hasText(creatorTexts, Text.No)).toBe(true)
		expect(hasText(creatorTexts, RoleConstants.PlayerSubscriptionBadges.culled)).toBe(false)
	end)
end)

describe("VoiceDebugRoleMessageLog", function()
	local remoteOperations = {
		sentCaptureEnabled = true,
		receivedCaptureEnabled = true,
		sent = {
			{ name = "ClientRetryJoin", timestampSeconds = 3, timestampText = "00:00:03" },
		},
		received = {
			{ name = "JoinedVoiceV2", timestampSeconds = 1, timestampText = "00:00:01" },
			{ name = "SsrcUserIdMappingUpdate", timestampSeconds = 2, timestampText = "00:00:02" },
		},
	}

	it("shows players friendly labels and the reconnecting banner, without timestamps", function()
		local texts =
			renderTexts(VoiceDebugRoleMessageLog, { remoteOperations = remoteOperations, viewerRole = Player })
		expect(hasText(texts, Text.ReconnectingBanner)).toBe(true)
		expect(hasText(texts, "Reconnecting…")).toBe(true)
		expect(hasText(texts, "00:00:03")).toBe(false)
		expect(hasText(texts, "Joined Voice V2 · join succeeded")).toBe(false)
	end)

	it("clears the reconnecting banner when a creator-only join or a setup failure follows the retry", function()
		for _, endingEvent in { "JoinedVoiceV2", "VoiceSetupFailed" } do
			local texts = renderTexts(VoiceDebugRoleMessageLog, {
				remoteOperations = {
					sentCaptureEnabled = true,
					receivedCaptureEnabled = true,
					sent = { { name = "ClientRetryJoin", timestampSeconds = 1, timestampText = "00:00:01" } },
					received = { { name = endingEvent, timestampSeconds = 2, timestampText = "00:00:02" } },
				},
				viewerRole = Player,
			})
			expect(hasText(texts, Text.ReconnectingBanner)).toBe(false)
		end
	end)

	it("keeps the capture-off notice for the case where received capture is off, not sent capture alone", function()
		local texts = renderTexts(VoiceDebugRoleMessageLog, {
			remoteOperations = {
				sentCaptureEnabled = false,
				receivedCaptureEnabled = true,
				sent = {},
				received = remoteOperations.received,
			},
			viewerRole = Creator,
		})
		expect(hasText(texts, Text.MessageCaptureOffBanner)).toBe(false)
	end)

	it("explains that capture is off instead of implying a quiet session", function()
		for _, viewerRole in { Player, Creator } do
			local texts = renderTexts(VoiceDebugRoleMessageLog, {
				remoteOperations = {
					sentCaptureEnabled = false,
					receivedCaptureEnabled = false,
					sent = {},
					received = {},
				},
				viewerRole = viewerRole,
			})
			expect(hasText(texts, Text.MessageCaptureOffBanner)).toBe(true)
		end
	end)

	it("shows creators annotated events but never identity-mapping events", function()
		local texts =
			renderTexts(VoiceDebugRoleMessageLog, { remoteOperations = remoteOperations, viewerRole = Creator })
		expect(hasText(texts, "Joined Voice V2 · join succeeded")).toBe(true)
		expect(hasText(texts, "SSRC/User ID Mapping Update")).toBe(false)
		expect(hasText(texts, Text.ReconnectingBanner)).toBe(false)
	end)
end)

describe("VoiceDebugRoleClientActivity", function()
	local remoteOperations = {
		opQueueCaptureEnabled = true,
		operations = {
			{ operationType = "ClientJoinOperation", name = "ClientJoin::ConnectedState", timestampSeconds = 2 },
			{ operationType = "ClientJoinOperation", name = "ClientJoin::RequestedState", timestampSeconds = 1 },
			{ operationType = "ClientCullingOperation", name = "ClientCulling::AppliedState", timestampSeconds = 3 },
			{ operationType = "ClientPublishOperation", name = "ClientPublish::CompletedState", timestampSeconds = 4 },
			{ operationType = "ClientLeaveOperation", name = "ClientLeave::DoneState", timestampSeconds = 5 },
		},
	}

	it("explains that capture is off instead of implying a quiet session", function()
		for _, viewerRole in { Player, Creator } do
			local texts = renderTexts(VoiceDebugRoleClientActivity, {
				remoteOperations = { opQueueCaptureEnabled = false, operations = {} },
				viewerRole = viewerRole,
			})
			expect(hasText(texts, Text.ActivityCaptureOffBanner)).toBe(true)
		end
	end)

	it("collapses repeated player rows and hides engine operations", function()
		local texts =
			renderTexts(VoiceDebugRoleClientActivity, { remoteOperations = remoteOperations, viewerRole = Player })
		local joinedCount = 0
		for _, text in texts do
			if text == "Joining voice" then
				joinedCount += 1
			end
		end
		expect(joinedCount).toBe(1)
		expect(hasText(texts, "Leaving voice")).toBe(true)
		expect(hasText(texts, "Culling")).toBe(false)
		expect(hasText(texts, "Publish: Completed")).toBe(false)
	end)

	it("shows creators culling and leave as summary rows only", function()
		local texts =
			renderTexts(VoiceDebugRoleClientActivity, { remoteOperations = remoteOperations, viewerRole = Creator })
		expect(hasText(texts, "Culling")).toBe(true)
		expect(hasText(texts, "Leave")).toBe(true)
		expect(hasText(texts, "Culling: Applied")).toBe(false)
		expect(hasText(texts, "Leave: Done")).toBe(false)
		expect(hasText(texts, "Join: Connected")).toBe(true)
		expect(hasText(texts, "Publish: Completed")).toBe(false)
	end)
end)
