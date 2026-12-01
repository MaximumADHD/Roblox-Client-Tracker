--!strict
-- Text the user can select and copy, one non-editable TextBox per Fragment. As in today's
-- SelectableTextElement, a selection can't cross Fragments, and there are no EngineTags: selection
-- offsets index the raw string, so rich-text markup would throw them off.
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local Foundation = require(Packages.Foundation)
local React = require(Packages.React)
local Signals = require(Packages.Signals)

local Toolkit = require(Root.Toolkit)

local TextLeaf = Toolkit.TextLeaf

local function clearSelection(box: TextBox?)
	if box == nil then
		return
	end
	if box:IsFocused() then
		box:ReleaseFocus()
	end
	box.SelectionStart = -1
	box.CursorPosition = -1
end

local function SelectableTextView(props)
	local boxRef = React.useRef(nil :: TextBox?)
	-- A recycled TextBox keeps its focus and selection, so drop them when the view is released or
	-- moves to another Fragment. A pure move (e.g. a width change) keeps the same Fragment, so a
	-- selection survives it.
	local assignment = Toolkit.Utils.useRecyclingAssignment()
	React.useLayoutEffect(function()
		local lastKey: string? = nil
		return Signals.createEffect(function(scope)
			local current = assignment(scope)
			local key = if current then current.key else nil
			if key == nil or (lastKey ~= nil and key ~= lastKey) then
				clearSelection(boxRef.current)
			end
			lastKey = key or lastKey
		end)
	end, { assignment })

	Toolkit.Utils.useTestId(props.testId, { boxRef })

	local instanceProps = TextLeaf.styleProps(props, Foundation.Hooks.useTokens())
	instanceProps.BackgroundTransparency = 1
	instanceProps.BorderSizePixel = 0
	instanceProps.Size = UDim2.fromScale(1, 1)
	instanceProps.Text = props.Text
	instanceProps.TextEditable = false
	instanceProps.ClearTextOnFocus = false
	instanceProps.TextWrapped = false
	instanceProps.RichText = false
	instanceProps.ref = boxRef
	return React.createElement("TextBox", instanceProps)
end

local SelectableText, definition = Toolkit.defineLeaf({
	name = "SelectableText",
	view = React.memo(SelectableTextView),
	props = {
		Text = { layout = "split", delivery = "binding" },
		fontStyle = { layout = "measure", delivery = "binding" },
		SplitBy = { layout = "measure", delivery = "binding" },
		textStyle = { layout = "none", delivery = "binding" },
	},
	measure = TextLeaf.measure,
	split = TextLeaf.split,
	canForceSplit = true,
	trimStart = TextLeaf.trimStart,
	trimEnd = TextLeaf.trimEnd,
})

return {
	SelectableText = SelectableText,
	definition = definition,
}
