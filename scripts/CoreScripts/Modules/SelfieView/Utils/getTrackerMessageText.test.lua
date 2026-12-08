--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local getTrackerMessageText = require(script.Parent.getTrackerMessageText)

local TrackerMode = Enum.TrackerMode

local STRINGS = {
	controlMessageSound = "Sound",
	controlMessageMotion = "Motion",
	controlMessageOn = "On",
	controlMessageOff = "Off",
}

local function message(trackerMode, lastTrackerMode)
	local result = getTrackerMessageText(trackerMode, lastTrackerMode, STRINGS)
	return result.text .. " " .. result.status
end

describe("getTrackerMessageText", function()
	describe("turning something on from nothing", function()
		it.each({
			{ mode = "Video", expected = "Motion On" },
			{ mode = "Audio", expected = "Sound On" },
			{ mode = "AudioVideo", expected = "Motion On" },
		})("SHOULD say $expected when $mode starts", function(row)
			expect(message(TrackerMode[row.mode], TrackerMode.None)).toBe(row.expected)
		end)
	end)

	describe("turning everything off", function()
		it.each({
			{ last = "Video", expected = "Motion Off" },
			{ last = "Audio", expected = "Sound Off" },
			{ last = "AudioVideo", expected = "Motion Off" },
			{ last = "None", expected = "Motion Off" },
		})("SHOULD say $expected when tracking stops after $last", function(row)
			expect(message(TrackerMode.None, TrackerMode[row.last])).toBe(row.expected)
		end)
	end)

	describe("toggling one input while the other stays on", function()
		-- The message reports what is still tracking, not which input just changed.
		it.each({
			{ case = "mic turned off, camera still on", mode = "Video", last = "AudioVideo", expected = "Motion On" },
			{ case = "camera turned off, mic still on", mode = "Audio", last = "AudioVideo", expected = "Sound On" },
			{ case = "mic turned on, camera already on", mode = "AudioVideo", last = "Video", expected = "Motion On" },
			{ case = "camera turned on, mic already on", mode = "AudioVideo", last = "Audio", expected = "Motion On" },
		})("SHOULD say $expected when the $case", function(row)
			expect(message(TrackerMode[row.mode], TrackerMode[row.last])).toBe(row.expected)
		end)
	end)

	it("SHOULD use the localized strings it is given", function()
		local localized = {
			controlMessageSound = "Son",
			controlMessageMotion = "Mouvement",
			controlMessageOn = "Activé",
			controlMessageOff = "Désactivé",
		}

		expect(getTrackerMessageText(TrackerMode.Audio, TrackerMode.None, localized)).toEqual({
			text = "Son",
			status = "Activé",
		})
	end)
end)
