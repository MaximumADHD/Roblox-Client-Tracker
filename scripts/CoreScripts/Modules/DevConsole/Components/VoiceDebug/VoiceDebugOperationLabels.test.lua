local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local VoiceDebugOperationLabels = require(script.Parent.VoiceDebugOperationLabels)

describe("humanizeName", function()
	it("splits PascalCase words and strips the trailing State/Operation/Event suffix", function()
		expect(VoiceDebugOperationLabels.humanizeName("ClientMuteUnmuteInitializeState")).toBe(
			"Client Mute Unmute Initialize"
		)
		expect(VoiceDebugOperationLabels.humanizeName("ClientContextParsingState")).toBe("Client Context Parsing")
	end)

	it("keeps a leading acronym run intact instead of splitting it into single letters", function()
		expect(VoiceDebugOperationLabels.humanizeName("CollectICECandidatesState")).toBe("Collect ICE Candidates")
		expect(VoiceDebugOperationLabels.humanizeName("SendICECandidatesState")).toBe("Send ICE Candidates")
	end)

	it("normalizes a mixed-case acronym embedded mid-word to its canonical all-caps form", function()
		expect(VoiceDebugOperationLabels.humanizeName("ClientSubscriptionsUpdateWaitForRemoteSdpSetState")).toBe(
			"Client Subscriptions Update Wait For Remote SDP Set"
		)
		expect(
			VoiceDebugOperationLabels.humanizeName("ClientVoiceRtcStatsAwaitPublisherStatsState")
		).toBe("Client Voice RTC Stats Await Publisher Stats")
	end)

	it("is a no-op suffix-strip for a name with no trailing State/Operation/Event word", function()
		expect(VoiceDebugOperationLabels.humanizeName("JoinedVoice")).toBe("Joined Voice")
	end)
end)

describe("labelForOperationType", function()
	it("returns the curated label for every entry in operationTypeLabels", function()
		for operationType, label in VoiceDebugOperationLabels.operationTypeLabels do
			expect(VoiceDebugOperationLabels.labelForOperationType(operationType)).toBe(label)
		end
	end)

	it("falls back to humanizeName for an operation type missing from the curated table", function()
		expect(VoiceDebugOperationLabels.labelForOperationType("ClientSomeNewOperation")).toBe(
			"Client Some New"
		)
	end)
end)

describe("labelForEventName", function()
	it("returns the curated label for every entry in eventNameLabels", function()
		for name, label in VoiceDebugOperationLabels.eventNameLabels do
			expect(VoiceDebugOperationLabels.labelForEventName(name)).toBe(label)
		end
	end)

	it("curates the native typo'd VoiceChatplayerMuteStatusChangedEvent name explicitly", function()
		expect(VoiceDebugOperationLabels.labelForEventName("VoiceChatplayerMuteStatusChangedEvent")).toBe(
			"Player Mute Status Changed"
		)
	end)

	it("falls back to humanizeName for an event name missing from the curated table", function()
		expect(VoiceDebugOperationLabels.labelForEventName("SomeBrandNewEvent")).toBe("Some Brand New")
	end)
end)
