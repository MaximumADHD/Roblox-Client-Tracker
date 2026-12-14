local Root = script:FindFirstAncestor("Markdown")
local Packages = Root.Parent

local Types = require(Root.Types)
local React = require(Packages.React)
local Dash = require(Packages.Dash)
local InlineLayoutPackage = require(Packages.InlineLayout)
local Flags = require(Packages.MarkdownCore).Flags

local InlineLayout = InlineLayoutPackage.Components.InlineLayout
local mergeContexts = require(Root.Utils.mergeContexts)
local isInlineElement = InlineLayoutPackage.Utils.isInlineElement

local function renderInline(
	node: Types.Node,
	context: Types.Context,
	horizontalAlignment: Enum.HorizontalAlignment?
): React.ReactElement
	-- TODO: drop the old InlineLayout path once FFlagMarkdownRecycledInlineLayout is retired as true
	local recycled = context.recycledInlineLayout
	if recycled then
		return React.createElement(recycled.InlineLayout, {
			HorizontalAlignment = if Flags.FFlagMarkdownTables then horizontalAlignment else nil,
			VerticalPadding = UDim.new(0, 0),
			mergeText = true,
			elements = Dash.filter(
				context.processChildren(node, mergeContexts(context, { isInline = true })),
				recycled.isElement
			),
		})
	end
	return React.createElement(InlineLayout, {
		HorizontalAlignment = if Flags.FFlagMarkdownTables then horizontalAlignment else nil,
		VerticalPadding = UDim.new(0, 0),
		Elements = Dash.filter(
			context.processChildren(node, mergeContexts(context, { isInline = true })),
			isInlineElement
		),
	})
end
return renderInline
