local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local VoiceChatAudioDeviceInput = require(script.Parent.VoiceChatAudioDeviceInput)
local VoiceChatCoreConstants = require(CorePackages.Workspace.Packages.VoiceChatCore).Constants

describe("VoiceChatAudioDeviceInput", function()
	local instances: { Instance } = {}

	local function createInput(): AudioDeviceInput
		local input = Instance.new("AudioDeviceInput")
		table.insert(instances, input)
		return input
	end

	afterEach(function()
		for _, instance in instances do
			instance:Destroy()
		end
		instances = {}
	end)

	it("SHOULD mark a tagged AudioDeviceInput as voice chat's", function()
		local input = createInput()
		expect(VoiceChatAudioDeviceInput.isVoiceChatAudioDeviceInput(input)).toBe(false)

		VoiceChatAudioDeviceInput.tag(input)

		expect(VoiceChatAudioDeviceInput.isVoiceChatAudioDeviceInput(input)).toBe(true)
	end)

	it("SHOULD use the tag voice-chat-core looks for on the client", function()
		local input = createInput()

		VoiceChatAudioDeviceInput.tag(input)

		expect(input:HasTag(VoiceChatCoreConstants.VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG)).toBe(true)
	end)

	it("SHOULD NOT count a player's developer AudioDeviceInputs as voice chat's", function()
		expect(VoiceChatAudioDeviceInput.hasVoiceChatAudioDeviceInput(nil)).toBe(false)
		expect(VoiceChatAudioDeviceInput.hasVoiceChatAudioDeviceInput({})).toBe(false)
		expect(VoiceChatAudioDeviceInput.hasVoiceChatAudioDeviceInput({ [createInput()] = true })).toBe(false)
	end)

	it("SHOULD find voice chat's AudioDeviceInput among a player's", function()
		local voiceInput = createInput()
		VoiceChatAudioDeviceInput.tag(voiceInput)

		expect(VoiceChatAudioDeviceInput.hasVoiceChatAudioDeviceInput({ [createInput()] = true, [voiceInput] = true })).toBe(
			true
		)
	end)
end)
