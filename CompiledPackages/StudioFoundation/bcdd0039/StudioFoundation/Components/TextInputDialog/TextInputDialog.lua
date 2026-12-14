local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local Dialog = require(Main.Components.Dialog)
local Foundation = require(Packages.Foundation)
local React = require(Packages.React)
local StudioUri = require(Main.Util.StudioUri)

local e = React.createElement

export type Input = {
	-- Initial text. Later changes to this value are ignored, since the dialog owns the text state.
	text: string?,
	placeholder: string?,
	label: string?,
	-- Error text shown under the input. Also marks the input as being in an error state.
	error: string?,
}

export type Props = {
	uri: StudioUri,

	-- In-content heading
	title: string?,
	-- Native window title bar text
	windowTitle: string?,
	-- Body text shown above the inputs
	description: string?,

	-- One or two text inputs, rendered top to bottom
	inputs: { Input },

	submitText: string,
	cancelText: string,

	-- Receives the current text of every input, in the order of `inputs`
	onSubmit: ({ string }) -> (),
	-- Called by the cancel button and when the dialog is dismissed from the window's close button or escape.
	-- Receives the current text of every input, in the order of `inputs`.
	onCancel: ({ string }) -> (),

	width: number?,
}

local function getInitialTexts(inputs: { Input }): { string }
	local texts = table.create(#inputs)
	for index, input in inputs do
		texts[index] = input.text or ""
	end
	return texts
end

--[[
	A prompt with a title, body text and one or two text inputs, built on StudioFoundation's Dialog. It replaces
	DeveloperFramework's StyledDialog-based TextInputDialog.

	Action URIs are derived from `uri`: `<uri>/Submit`, `<uri>/Cancel` and `<uri>/Escape`.
]]
local function TextInputDialog(props: Props)
	local uri = props.uri
	local inputs = props.inputs

	local texts, setTexts = React.useState(function()
		return getInitialTexts(inputs)
	end)

	local onTextChanged = React.useCallback(function(index: number, newText: string)
		setTexts(function(previous: { string })
			local updated = table.clone(previous)
			updated[index] = newText
			return updated
		end)
	end, {})

	local children: { [string]: React.Node } = {}
	for index, input in inputs do
		children[`Input{index}`] = e(Foundation.TextInput, {
			LayoutOrder = index,
			text = texts[index] or "",
			placeholder = input.placeholder,
			label = input.label or "",
			hint = input.error,
			hasError = input.error ~= nil and input.error ~= "",
			width = UDim.new(1, 0),
			onChanged = function(newText: string)
				onTextChanged(index, newText)
			end,
			testId = `--text-input-dialog-input-{index}`,
		})
	end

	return e(Dialog, {
		uri = uri,
		type = "Default",
		title = props.title,
		windowTitle = props.windowTitle,
		description = props.description,
		modal = true,
		width = props.width,
		primaryAction = {
			uri = StudioUri.child(uri, "Submit"),
			text = props.submitText,
			onActivated = function()
				props.onSubmit(texts)
			end,
		},
		secondaryAction = {
			uri = StudioUri.child(uri, "Cancel"),
			text = props.cancelText,
			onActivated = function()
				props.onCancel(texts)
			end,
		},
		escapeAction = {
			uri = StudioUri.child(uri, "Escape"),
			onClose = function()
				props.onCancel(texts)
			end,
		},
	}, children)
end

return React.memo(TextInputDialog)
