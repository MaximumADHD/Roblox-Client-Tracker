--!strict
-- The AudioDeviceInput VoiceDefault creates for a player's voice chat is tagged, so the server and client can tell it
-- apart from a developer's own AudioDeviceInputs, which aren't used for voice chat.
-- The server can't require voice-chat-core, so voice-chat-core's Constants.lua has the same tag for the client. The
-- test checks they match.
local VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG = "RbxDefaultVoiceDevice"

local VoiceChatAudioDeviceInput = {}

function VoiceChatAudioDeviceInput.tag(input: AudioDeviceInput)
	input:AddTag(VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG)
end

function VoiceChatAudioDeviceInput.isVoiceChatAudioDeviceInput(input: AudioDeviceInput): boolean
	return input:HasTag(VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG)
end

function VoiceChatAudioDeviceInput.hasVoiceChatAudioDeviceInput(inputs: { [AudioDeviceInput]: boolean }?): boolean
	if not inputs then
		return false
	end
	for input in inputs do
		if VoiceChatAudioDeviceInput.isVoiceChatAudioDeviceInput(input) then
			return true
		end
	end
	return false
end

return VoiceChatAudioDeviceInput
