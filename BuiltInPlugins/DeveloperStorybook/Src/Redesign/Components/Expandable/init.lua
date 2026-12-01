--[[
	Grows and shrinks its children vertically. Fully closed content is unmounted.
	Once fully open it sizes to its content, so later changes in content height
	are never clipped, and menus can extend past the panel.
	Accordion keeps every item mounted and does not ease one clip, so it cannot replace this.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)

local Foundation = require(Main.Packages.Foundation)
local View = Foundation.View

local Constants = require(Main.Src.Redesign.Constants)
local useEasedBinding = require(Main.Src.Redesign.Util.useEasedBinding)

local function Expandable(props: {
	expanded: boolean,
	LayoutOrder: number?,
	onCollapsed: (() -> ())?,
	children: React.ReactNode,
})
	local present, setPresent = React.useState(props.expanded)
	local settledOpen, setSettledOpen = React.useState(props.expanded)
	local contentRef = React.useRef<<GuiObject?>>(nil)
	-- Last real content height. A live read is 0 while the clip is shut, which
	-- would otherwise stick the next open at an empty height.
	local knownHeightRef = React.useRef(0)

	local expandedRef = React.useRef(props.expanded)
	local onCollapsedRef = React.useRef(props.onCollapsed)
	expandedRef.current = props.expanded
	onCollapsedRef.current = props.onCollapsed

	if props.expanded and not present then
		setPresent(true)
	end
	if not props.expanded and settledOpen then
		setSettledOpen(false)
	end

	local function close()
		setPresent(false)
		local callback = onCollapsedRef.current
		if callback then
			callback()
		end
	end

	local onSettled = React.useCallback(function(value: number)
		if expandedRef.current then
			if value >= 1 - Constants.SETTLE_TOLERANCE then
				setSettledOpen(true)
			end
		elseif value <= Constants.SETTLE_TOLERANCE then
			close()
		end
	end, {})

	local progress = useEasedBinding(if props.expanded then 1 else 0, nil, onSettled)

	if not present then
		return nil
	end

	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		ClipsDescendants = not settledOpen,
		AutomaticSize = if settledOpen then Enum.AutomaticSize.Y else Enum.AutomaticSize.None,
		Size = if settledOpen
			then UDim2.fromScale(1, 0)
			else progress:map(function(amount: number)
				-- Read the height live so content that lays out mid-animation is not cut off.
				local content = contentRef.current
				local live = if content then content.AbsoluteSize.Y else 0
				if live > 1 then
					knownHeightRef.current = live
				end
				return UDim2.new(1, 0, 0, knownHeightRef.current * amount)
			end),
	}, {
		Content = React.createElement(View, {
			tag = "size-full-0 auto-y",
			ref = contentRef,
			onAbsoluteSizeChanged = function(rbx: GuiObject)
				if rbx.AbsoluteSize.Y > 1 then
					knownHeightRef.current = rbx.AbsoluteSize.Y
				end
			end,
		}, props.children),
	})
end

return Expandable
