--[[
	Contents control for the open story.
	At the top of the page it sits in the story header. Once that header scrolls
	away, the same control detaches and floats.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)

local Foundation = require(Main.Packages.Foundation)
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local Tooltip = Foundation.Tooltip
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local useStyleTags = Foundation.Hooks.useStyleTags

local Expandable = require(Main.Src.Redesign.Components.Expandable)

-- Contents card size. No Size token is 180 or 320.
local TOC_WIDTH = 180
local MAX_LIST_HEIGHT = 320

export type TocSection = {
	id: string,
	label: string,
	ref: any,
}

local function toggleButton(expanded: boolean, setExpanded: (boolean) -> ())
	return React.createElement(Tooltip, {
		title = if expanded then "Collapse" else "Contents",
	}, {
		Button = React.createElement(IconButton, {
			icon = if expanded then "chevron-small-right" else "list-bulleted",
			variant = ButtonVariant.Standard,
			size = InputSize.XSmall,
			testId = "section-toc-toggle",
			onActivated = function()
				setExpanded(not expanded)
			end,
		}),
	})
end

local function SectionToc(
	props: {
		sections: { TocSection },
		activeId: string?,
		onSelect: (TocSection) -> (),
		expanded: boolean?,
		onExpandedChange: ((boolean) -> ())?,
		-- "header" sits in the story title row. "float" is the detached card.
		placement: ("header" | "float")?,
		-- True while the story header is still visible.
		docked: boolean?,
		-- Y offset, in pixels, for the menu while it is still attached to the header.
		top: any?,
		LayoutOrder: number?,
	}
)
	local tokens = useTokens()
	local margin = tokens.Padding.Medium
	-- Padding and the clear background. The height cap and the close-height
	-- listener stay on the frame, because tags cannot express either one.
	local listTag = useStyleTags({
		["gui-object-defaults"] = true,
		["padding-x-small"] = true,
		["padding-bottom-small"] = true,
		["padding-top-small"] = props.docked == true,
	})
	local expandedState, setExpandedState = React.useState(false)
	local listHeight, setListHeight = React.useState(0)
	local expanded = if props.expanded ~= nil then props.expanded else expandedState
	local setExpanded = function(next: boolean)
		if props.onExpandedChange then
			props.onExpandedChange(next)
		else
			setExpandedState(next)
		end
	end

	-- Stay open through the close animation, then swap back to the button.
	local panelOpen, setPanelOpen = React.useState(expanded)
	if expanded and not panelOpen then
		setPanelOpen(true)
	end
	local expandedRef = React.useRef(expanded)
	expandedRef.current = expanded
	local function handleCollapsed()
		if not expandedRef.current then
			setPanelOpen(false)
		end
	end

	if props.placement == "header" then
		return React.createElement(View, {
			LayoutOrder = props.LayoutOrder,
			tag = "auto-xy",
		}, {
			Toggle = toggleButton(expanded, setExpanded),
		})
	end

	-- Attached to the header: the button lives in the title row, and the open
	-- list hangs just below it instead of covering Docs and Props.
	if props.docked then
		if not panelOpen then
			return nil
		end
	elseif not panelOpen then
		return React.createElement(View, {
			Position = UDim2.new(1, -margin, 0, margin),
			ZIndex = 2,
			tag = "anchor-top-right size-0 auto-xy padding-small stroke-standard stroke-default radius-medium bg-surface-100",
		}, {
			Toggle = toggleButton(false, setExpanded),
		})
	end

	local items = {}
	for index, section in ipairs(props.sections) do
		local isActive = section.id == props.activeId
		items[`Section {section.id}`] = React.createElement(View, {
			LayoutOrder = index,
			testId = `section-toc-item-{section.id}`,
			onActivated = function()
				props.onSelect(section)
			end,
			tag = {
				["row align-y-center size-full-0 auto-y padding-small radius-small"] = true,
				["bg-shift-200"] = isActive,
			},
		}, {
			Label = React.createElement(Text, {
				Text = section.label,
				tag = {
					["size-full-0 auto-y text-label-small text-align-x-left text-truncate-end"] = true,
					["content-emphasis"] = isActive,
					["content-muted"] = not isActive,
				},
			}),
		})
	end

	-- Only lock the frame once the list is taller than the cap. Feeding every
	-- content size back into Size latches a short height measured while the
	-- card is closing, and the next open stays an empty bar.
	local scrollHeight = if listHeight > MAX_LIST_HEIGHT then MAX_LIST_HEIGHT else nil
	local position = if props.docked and props.top
		then props.top:map(function(y: number)
			return UDim2.new(1, -margin, 0, y)
		end)
		else UDim2.new(1, -margin, 0, margin)

	local list = React.createElement("ScrollingFrame", {
		LayoutOrder = 2,
		BorderSizePixel = 0,
		Size = if scrollHeight then UDim2.new(1, 0, 0, scrollHeight) else UDim2.fromScale(1, 0),
		AutomaticSize = if scrollHeight then Enum.AutomaticSize.None else Enum.AutomaticSize.Y,
		CanvasSize = UDim2.fromScale(1, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = tokens.Size.Size_100,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		[React.Tag] = listTag,
	}, {
		Layout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, tokens.Gap.XXSmall),
			SortOrder = Enum.SortOrder.LayoutOrder,
			[React.Change.AbsoluteContentSize] = function(rbx)
				-- Ignore shrinks while closing. The clipped frame reports a short
				-- content size, and storing that leaves the next open stuck shut.
				if not expandedRef.current then
					return
				end
				local nextHeight = rbx.AbsoluteContentSize.Y
				if nextHeight > 1 and math.abs(nextHeight - listHeight) > 1 then
					setListHeight(nextHeight)
				end
			end,
		}),
		Items = React.createElement(React.Fragment, {}, items),
	})

	return React.createElement(View, {
		Position = position,
		ZIndex = 2,
		Size = UDim2.fromOffset(TOC_WIDTH, 0),
		tag = "col anchor-top-right auto-y stroke-standard stroke-default radius-medium bg-surface-100",
	}, {
		Header = if props.docked
			then nil
			else React.createElement(View, {
				LayoutOrder = 1,
				tag = "row align-y-center gap-small size-full-0 auto-y padding-small",
			}, {
				Title = React.createElement(Text, {
					LayoutOrder = 1,
					Text = "On this page",
					tag = "grow size-0-0 auto-y text-caption-medium text-align-x-left text-truncate-end content-muted",
				}),
				Toggle = React.createElement(View, {
					LayoutOrder = 2,
					tag = "auto-xy",
				}, {
					Button = toggleButton(true, setExpanded),
				}),
			}),
		Scroll = React.createElement(Expandable, {
			LayoutOrder = 2,
			expanded = expanded,
			onCollapsed = handleCollapsed,
		}, {
			List = list,
		}),
	})
end

return SectionToc
