--!strict
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationHeapCell = require(script.Parent.FoundationHeapCell)

export type Props = {
	tokens: Foundation.Tokens,
	name: string,
	values: { string }?,
	depth: number?,
	reserveChevron: boolean?,
	isExpandable: boolean?,
	isExpanded: boolean?,
	onActivated: (() -> ())?,
	layoutOrder: number?,
	size: UDim2?,
	hasDivider: boolean?,
	tooltipText: string?,
	nameSize: Vector2?,
	onNameSizeChanged: ((instance: GuiObject) -> ())?,
	nameRef: React.Ref<GuiObject>?,
}

local function FoundationHeapRow(props: Props)
	local name = React.createElement(Foundation.Text, {
		Text = props.name,
		ref = props.nameRef,
		-- Tooltip content-sized anchor needs the label available bounds, rather than a relative size
		Size = if props.tooltipText
			then UDim2.fromOffset((props.nameSize or Vector2.zero).X, (props.nameSize or Vector2.zero).Y)
			else nil,
		tag = {
			["text-caption-small text-no-wrap text-align-x-left text-truncate-end content-default"] = true,
			["size-full"] = props.tooltipText == nil,
		},
	})
	local values: { string } = props.values or {}
	local cells: { [string]: React.ReactNode } = {
		Name = React.createElement(FoundationHeapCell, {
			column = 1,
			columnCount = #values + 1,
		}, {
			Content = React.createElement(Foundation.View, {
				tag = "row align-y-center size-full",
			}, {
				Indent = if props.depth and props.depth > 0
					then React.createElement(Foundation.View, {
						Size = UDim2.new(0, props.depth * props.tokens.Padding.Medium, 1, 0),
						LayoutOrder = 1,
					})
					else nil,
				Chevron = if props.reserveChevron
					then React.createElement(Foundation.View, {
						tag = "row align-y-center size-400-full",
						LayoutOrder = 2,
					}, {
						Icon = if props.isExpandable
							then React.createElement(Foundation.Icon, {
								name = if props.isExpanded
									then Foundation.Enums.IconName.ChevronSmallDown
									else Foundation.Enums.IconName.ChevronSmallRight,
								size = Foundation.Enums.IconSize.XSmall,
							})
							else nil,
					})
					else nil,
				Label = React.createElement(Foundation.View, {
					tag = "fill size-0-full",
					LayoutOrder = 3,
					onAbsoluteSizeChanged = props.onNameSizeChanged,
				}, {
					Text = if props.tooltipText
						then React.createElement(Foundation.Tooltip, {
							title = "",
							text = props.tooltipText,
							side = Foundation.Enums.PopoverSide.Bottom,
							hasArrow = false,
							testId = "--luau-heap-row-tooltip",
						}, { Text = name })
						else name,
				}),
			}),
		}),
	}
	for index, value in values do
		cells[tostring(index)] = React.createElement(FoundationHeapCell, {
			column = index + 1,
			columnCount = #values + 1,
			text = value,
		})
	end
	return React.createElement(Foundation.View, {
		tag = "col size-full-500",
		Size = props.size,
		LayoutOrder = props.layoutOrder,
	}, {
		Divider = if props.hasDivider ~= false
			then React.createElement(Foundation.Divider, { LayoutOrder = 1 })
			else nil,
		Content = React.createElement(Foundation.View, {
			tag = "row fill size-full-0",
			onActivated = props.onActivated,
			selection = { Selectable = props.onActivated ~= nil },
			stateLayer = {},
			LayoutOrder = 2,
		}, cells),
	})
end

return FoundationHeapRow
