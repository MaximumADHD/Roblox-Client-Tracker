--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local Foundation = require(Packages.Foundation)
local React = require(Packages.React)

local Toolkit = require(Root.Toolkit)

-- Plain buttons rather than Foundation Views: Foundation's control state
-- re-renders the View on hover, and hover must cost no renders here.
local function LinkDecorationView(props: any)
	local setSpanState = props.setSpanState
	local hover = Foundation.Hooks.useTokens().Color.State.Hover
	-- Moving between rows can fire the next row's MouseEnter before the previous row's
	-- MouseLeave, so hover is "any row hovered".
	local hoveredRows = React.useRef(0)
	-- setSpanState is stable for the view's lifetime, so these are created once.
	local onMouseEnter = React.useCallback(function()
		hoveredRows.current += 1
		setSpanState("hovered", true)
	end, { setSpanState })
	local onMouseLeave = React.useCallback(function()
		hoveredRows.current = math.max(hoveredRows.current - 1, 0)
		setSpanState("hovered", hoveredRows.current > 0)
	end, { setSpanState })

	-- One ref per row button, kept across renders; every shown row of a wrapped link gets the Link's
	-- testId.
	local rowRefs = React.useRef({} :: { { current: Instance? } }).current
	for index = #rowRefs + 1, props.rowCapacity or 1 do
		rowRefs[index] = React.createRef()
	end
	Toolkit.Utils.useTestId(
		props.testId,
		rowRefs,
		props.rows:map(function(rows: { Toolkit.DecorationRow }?): number
			return if rows then #rows else 0
		end)
	)

	local background = props.spanState.hovered:map(function(hovered)
		return if hovered then hover.Transparency else 1
	end)
	local buttons: { [string]: React.ReactNode } = {}
	for index = 1, props.rowCapacity or 1 do
		local row = props.rows:map(function(rows: { Toolkit.DecorationRow }?): Toolkit.DecorationRow?
			return rows and rows[index]
		end)
		buttons[`Row{index}`] = React.createElement("TextButton", {
			ref = rowRefs[index],
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = hover.Color3,
			BackgroundTransparency = background,
			Visible = row:map(function(value: Toolkit.DecorationRow?)
				return value ~= nil
			end),
			Position = row:map(function(value: Toolkit.DecorationRow?)
				return if value then UDim2.fromOffset(value.position.X, value.position.Y) else UDim2.new()
			end),
			Size = row:map(function(value: Toolkit.DecorationRow?)
				return if value then UDim2.fromOffset(value.size.X, value.size.Y) else UDim2.new()
			end),
			[React.Event.Activated] = props.onActivated,
			[React.Event.MouseEnter] = onMouseEnter,
			[React.Event.MouseLeave] = onMouseLeave,
		})
	end
	return React.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
	}, buttons)
end

local LinkDecoration = Toolkit.defineDecoration({
	name = "LinkDecoration",
	view = React.memo(LinkDecorationView),
})

local Link, definition = Toolkit.defineSpan({
	name = "Link",
	props = {
		onActivated = { layout = "none", delivery = "callback" },
		textStyle = { layout = "none", delivery = "binding" },
	},
	inherit = { "textStyle" },
	state = { hovered = false },
	decoration = LinkDecoration,
})

return {
	Link = Link,
	LinkDecoration = LinkDecoration,
	definition = definition,
}
