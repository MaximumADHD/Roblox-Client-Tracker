--!strict
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Constants = require(script.Parent.Parent.Parent.Constants)

export type Props = {
	column: number,
	columnCount: number,
	text: string?,
	isHeader: boolean?,
	children: React.ReactNode?,
}

local function FoundationHeapCell(props: Props)
	local valueWidth = Constants.LuauHeapFormatting.ValueCellWidth
	local width = if props.column == 1 then 1 - valueWidth * (props.columnCount - 1) else valueWidth
	return React.createElement(Foundation.View, {
		Size = UDim2.fromScale(width, 1),
		tag = "padding-x-small clip",
		LayoutOrder = props.column,
	}, props.children or {
		Text = React.createElement(Foundation.Text, {
			Text = props.text,
			RichText = not props.isHeader,
			tag = "size-full text-caption-small text-no-wrap text-align-x-left text-truncate-end content-default",
		}),
	})
end

return FoundationHeapCell
