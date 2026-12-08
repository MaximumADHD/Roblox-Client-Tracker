--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Components = script.Parent.Parent.Parent.Components
local InfoBanner = require(Components.InfoBanner)
local VirtualList = require(Components.VirtualList)

local Constants = require(script.Parent.Parent.Parent.Constants)

local CollapsibleSection = require(script.Parent.CollapsibleSection)
local RemoteOperationsPanel = require(script.Parent.MainViewRemoteOperationsPanel)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleLabels = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleLogRow = require(script.Parent.VoiceDebugRoleLogRow)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local FAILURE_EVENT_NAMES = {
	[RoleConstants.EventName.VoiceSetupFailed] = true,
}

type MessageEntry = {
	name: string,
	timestampSeconds: number?,
	timestampText: string?,
}

type RemoteOperationsProps = {
	sent: { MessageEntry }?,
	received: { MessageEntry }?,
	sentCaptureEnabled: boolean?,
	receivedCaptureEnabled: boolean?,
}

local function VoiceDebugRoleMessageLog(props: {
	remoteOperations: RemoteOperationsProps?,
	viewerRole: string,
	layoutOrder: number?,
})
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	local remoteOperations = props.remoteOperations or {}
	local viewerRole = props.viewerRole

	local merged =
		RemoteOperationsPanel._mergeChronologically(remoteOperations.sent or {}, remoteOperations.received or {})
	local visible = {}
	local newestFirstNames = {}
	for i = #merged, 1, -1 do
		local entry = merged[i]
		newestFirstNames[#newestFirstNames + 1] = entry.name
		if VoiceDebugRoleAccess.canSeeEvent(viewerRole, entry.name) then
			visible[#visible + 1] = entry
		end
	end

	local showReconnecting = viewerRole == VoiceDebugViewerRole.Player
		and VoiceDebugRoleLabels.isReconnecting(newestFirstNames)

	local captureOff = remoteOperations.sent ~= nil and remoteOperations.receivedCaptureEnabled ~= true
	local bannerText = if captureOff
		then RoleConstants.Text.MessageCaptureOffBanner
		elseif showReconnecting then RoleConstants.Text.ReconnectingBanner
		else nil

	local rowHeight = RoleConstants.LOG_ROW_HEIGHT
	local listHeight = if #visible > 0
		then math.min(#visible * rowHeight, RoleConstants.MAX_MESSAGE_LOG_HEIGHT)
		else rowHeight * RoleConstants.EMPTY_LIST_ROW_COUNT

	return Roact.createElement(CollapsibleSection, {
		title = RoleConstants.Text.MessageLogTitle,
		layoutOrder = props.layoutOrder,
	}, {
		Banner = if bannerText
			then Roact.createElement(InfoBanner, {
				layoutOrder = 1,
				text = bannerText,
			})
			else nil,

		List = Roact.createElement(VirtualList, {
			items = visible,
			rowHeight = rowHeight,
			renderItem = function(item, index)
				return Roact.createElement(VoiceDebugRoleLogRow, {
					text = VoiceDebugRoleLabels.labelForEvent(viewerRole, item.name),
					textColor = if FAILURE_EVENT_NAMES[item.name] then Constants.Color.ErrorRed else nil,
					layoutOrder = index,
				})
			end,
			size = UDim2.new(1, 0, 0, listHeight),
			layoutOrder = 2,
			emptyText = RoleConstants.Text.NoMessagesYet,
		}),
	})
end

return VoiceDebugRoleMessageLog
