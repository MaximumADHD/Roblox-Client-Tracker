--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local CallProtocolEnums = require(CorePackages.Workspace.Packages.CallProtocol).Enums

local Decisions = require(script.Parent.FacialAnimationStreamingDecisions)

local TrackerPromptType = {
	VideoNoPermission = "VideoNoPermission",
	VideoUnsupported = "VideoUnsupported",
	UnsupportedDevice = "UnsupportedDevice",
	NotAvailable = "NotAvailable",
}

local function createAvatarChatService(features: { [any]: boolean }, placeEnabled: boolean)
	return {
		IsEnabled = function(_, _settings, feature)
			return features[feature] == true
		end,
		IsPlaceEnabled = function()
			return placeEnabled
		end,
	}
end

describe("FacialAnimationStreamingDecisions", function()
	describe("isStreamingEligible", function()
		local AudioEligible = Enum.AvatarChatServiceFeature.UserAudioEligible
		local VideoEligible = Enum.AvatarChatServiceFeature.UserVideoEligible

		it.each({
			{ audio = false, video = false, place = false, expected = false },
			{ audio = false, video = false, place = true, expected = false },
			{ audio = true, video = false, place = false, expected = false },
			{ audio = false, video = true, place = false, expected = false },
			{ audio = true, video = false, place = true, expected = true },
			{ audio = false, video = true, place = true, expected = true },
			{ audio = true, video = true, place = true, expected = true },
		})("SHOULD return $expected for audioEligible=$audio videoEligible=$video placeEnabled=$place", function(case)
			local service = createAvatarChatService({
				[AudioEligible] = case.audio,
				[VideoEligible] = case.video,
			}, case.place)

			expect(Decisions.isStreamingEligible(service, 0)).toBe(case.expected)
		end)

		it("SHOULD ignore user video/audio enablement and only use eligibility", function()
			local service = createAvatarChatService({
				[Enum.AvatarChatServiceFeature.UserVideo] = true,
				[Enum.AvatarChatServiceFeature.UserAudio] = true,
			}, true)

			expect(Decisions.isStreamingEligible(service, 0)).toBe(false)
		end)
	end)

	describe("getTrackerErrorPrompt", function()
		it.each({
			{ error = "VideoNoPermission", expected = "VideoNoPermission" },
			{ error = "VideoUnsupported", expected = "VideoUnsupported" },
			{ error = "UnsupportedDevice", expected = "UnsupportedDevice" },
		})("SHOULD map TrackerError.$error to the $expected prompt", function(case)
			local trackerError = (Enum :: any).TrackerError[case.error]

			expect(Decisions.getTrackerErrorPrompt(trackerError, TrackerPromptType)).toBe(case.expected)
		end)

		it("SHOULD fall back to NotAvailable for any other tracker error", function()
			for _, trackerError in (Enum :: any).TrackerError:GetEnumItems() do
				local name = trackerError.Name
				if name ~= "VideoNoPermission" and name ~= "VideoUnsupported" and name ~= "UnsupportedDevice" then
					expect(Decisions.getTrackerErrorPrompt(trackerError, TrackerPromptType)).toBe("NotAvailable")
				end
			end
		end)
	end)

	describe("shouldEnableAudioAnimation", function()
		it.each({
			{ micOn = false, faceControls = false, require = false, expected = false },
			{ micOn = false, faceControls = true, require = false, expected = false },
			{ micOn = true, faceControls = false, require = false, expected = true },
			{ micOn = true, faceControls = true, require = false, expected = true },
			{ micOn = false, faceControls = false, require = true, expected = false },
			{ micOn = false, faceControls = true, require = true, expected = false },
			{ micOn = true, faceControls = false, require = true, expected = false },
			{ micOn = true, faceControls = true, require = true, expected = true },
		})(
			"SHOULD return $expected for micOn=$micOn hasFaceControls=$faceControls requireFaceControls=$require",
			function(case)
				expect(Decisions.shouldEnableAudioAnimation(case.micOn, case.faceControls, case.require)).toBe(
					case.expected
				)
			end
		)
	end)

	describe("getInitialVideoEnabled", function()
		local CallStatus = CallProtocolEnums.CallStatus

		it.each({ "Idle", "Ringing" })("SHOULD start with the camera off when the call is %s", function(status)
			local callState = { status = CallStatus[status].rawValue(), camEnabled = true }

			expect(Decisions.getInitialVideoEnabled(callState)).toBe(false)
		end)

		it.each({ "Accepting", "Initializing", "Connecting", "Active" })(
			"SHOULD carry over the call's camera setting when the call is %s",
			function(status)
				expect(Decisions.getInitialVideoEnabled({ status = CallStatus[status].rawValue(), camEnabled = true })).toBe(
					true
				)
				expect(Decisions.getInitialVideoEnabled({ status = CallStatus[status].rawValue(), camEnabled = false })).toBe(
					false
				)
			end
		)
	end)
end)
