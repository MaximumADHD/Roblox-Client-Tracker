local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CallPip = require(CorePackages.Workspace.Packages.FriendsCalling.CallPip)
local CallPipDisplayOrder = require(CorePackages.Workspace.Packages.FriendsCalling.CallPipDisplayOrder)
local FFlagFriendsCallingCallPip = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallPip)
local FriendsCallingExternalContext =
	require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingExternalContext)
local VoiceCallReceivedEventReceiver =
	require(CorePackages.Workspace.Packages.FriendsCalling.VoiceCallReceivedEventReceiver)

local folder = Instance.new("Folder")
folder.Name = "FriendsCalling"
folder.Parent = CoreGui

local IN_EXPERIENCE_HOST = {
	displayOrder = CallPipDisplayOrder.InExperience,
	isInExperience = true,
	followsAppColorMode = false,
}

-- The call pip shares the device mic with the experience. Before the call mic
-- opens, the pip asks this host to mute the experience's live mic so the user
-- isn't heard in both places at once.
local callPip: React.ReactElement? = nil
if FFlagFriendsCallingCallPip then
	local RobloxGui = CoreGui:WaitForChild("RobloxGui")
	local VoiceChatServiceManager = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
	local GetFFlagEnableAppChatInExperience =
		require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableAppChatInExperience
	local MUTE_CONTEXT = "FriendsCallingUnmute"

	local onOpenChat = nil
	if GetFFlagEnableAppChatInExperience() then
		local openConversationRequestSignal =
			require(CorePackages.Workspace.Packages.AppChat.openConversationRequestSignal)
		local ChatEntryPointNames = require(CorePackages.Workspace.Packages.SocialCommon).Enums.ChatEntryPointNames
		onOpenChat = function(conversationId: string)
			openConversationRequestSignal:fire(conversationId, ChatEntryPointNames.CallingPip)
		end
	end

	local function InExperienceCallPip(): React.ReactElement
		-- The mute context is only attached for user-initiated unmutes, so automatic
		-- call joins don't report a user mute. Without experience voice chat, other mic
		-- consumers are muted directly. With it, voice chat is toggled off, then any
		-- remaining consumers are muted as well.
		local tryMuteExperienceVoice = React.useCallback(function(fromUserAction: boolean?)
			local muteContext = if fromUserAction then MUTE_CONTEXT else nil
			local micManager = VoiceChatServiceManager:GetMicManager()
			if
				micManager
				and not micManager:HasConsumer("voice_chat")
				and micManager:GetConsumerCount() > 0
			then
				if micManager.localMuted == false then
					micManager:SetMicActiveForAllConsumers(false, muteContext)
				end
				return
			end

			if VoiceChatServiceManager.service ~= nil and VoiceChatServiceManager.localMuted == false then
				VoiceChatServiceManager:ToggleMic(muteContext)
			end

			if micManager and micManager.localMuted ~= nil and micManager:GetConsumerCount() > 1 then
				micManager:SetMicActiveForAllConsumers(false)
			end
		end, {})
		local externalContext = React.useMemo(function(): FriendsCallingExternalContext.FriendsCallingExternal
			return {
				tryMuteExperienceVoice = tryMuteExperienceVoice,
				onOpenChat = onOpenChat,
			}
		end, { tryMuteExperienceVoice } :: { unknown })

		return React.createElement(FriendsCallingExternalContext.Context.Provider, {
			value = externalContext,
		}, {
			CallPip = React.createElement(CallPip, {
				host = IN_EXPERIENCE_HOST,
			}),
		})
	end

	callPip = React.createElement(InExperienceCallPip)
end

local root = ReactRoblox.createRoot(folder)
root:render(React.createElement(React.Fragment, nil, {
	CallPip = callPip,
	VoiceCallReceivedEventReceiver = React.createElement(VoiceCallReceivedEventReceiver),
}))
