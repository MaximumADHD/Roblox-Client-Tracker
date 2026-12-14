local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local Dialog = require(Main.Components.Dialog)
local React = require(Packages.React)
local StudioUri = require(Main.Util.StudioUri)
local Types = require(Main.Types)

local e = React.createElement

type DialogType = Types.DialogType

export type Link = {
	text: string,
	url: string,
}

export type Props = {
	uri: StudioUri,

	type: DialogType?, -- Defaults to "Default"
	-- In-content heading
	title: string?,
	-- Native window title bar text
	windowTitle: string?,
	-- The message shown to the user
	description: string,

	confirmText: string,
	-- When provided, a secondary (cancel) button is rendered next to the confirm button
	cancelText: string?,

	onConfirm: () -> (),
	-- Called by the cancel button. Falls back to `onClose` when omitted.
	onCancel: (() -> ())?,
	-- Called when the user dismisses the dialog from the window's close button or by pressing escape
	onClose: () -> (),

	-- Defaults to true
	modal: boolean?,
	width: number?,
	-- Optional help link, rendered as a link-style button at the start of the button row
	link: Link?,

	children: React.Node?,
}

--[[
	A confirm / confirm-and-cancel prompt built on StudioFoundation's Dialog. It replaces the legacy
	StyledDialog-based confirm dialogs (e.g. AvatarToolsShared's ConfirmDialog and ConfirmCancelDialog).

	Action URIs are derived from `uri`: `<uri>/Confirm`, `<uri>/Cancel`, `<uri>/Link` and `<uri>/Escape`.
]]
local function ConfirmDialog(props: Props)
	local uri = props.uri
	local onClose = props.onClose
	local onCancel = props.onCancel or onClose
	local link = props.link

	return e(Dialog, {
		uri = uri,
		type = props.type or "Default",
		title = props.title,
		windowTitle = props.windowTitle,
		description = props.description,
		modal = if props.modal == nil then true else props.modal,
		width = props.width,
		primaryAction = {
			uri = StudioUri.child(uri, "Confirm"),
			text = props.confirmText,
			onActivated = props.onConfirm,
		},
		secondaryAction = if props.cancelText
			then {
				uri = StudioUri.child(uri, "Cancel"),
				text = props.cancelText,
				onActivated = onCancel,
			}
			else nil,
		tertiaryAction = if link
			then {
				uri = StudioUri.child(uri, "Link"),
				text = link.text,
				onActivated = function()
					game:GetService("BrowserService"):OpenBrowserWindow(link.url)
				end,
			}
			else nil,
		tertiaryActionVariant = if link then "Link" else nil,
		escapeAction = {
			uri = StudioUri.child(uri, "Escape"),
			onClose = onClose,
		},
	}, props.children)
end

return React.memo(ConfirmDialog)
