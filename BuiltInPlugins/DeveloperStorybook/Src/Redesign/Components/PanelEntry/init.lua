--[[
	An entry in the InfoPanel with a header and automatic size from contents.

	Required Props:
		string Header: The header text of this component.

	Optional Props:
		boolean HideHeader: Hides the header row when true. Header is still required.
		string Description: A description which displays beneath the header. Omitted when nil. It also supports Markdown syntax.
		ReactNode HeaderBeside: An element shown immediately after the header text.
		ReactNode HeaderAction: An element shown at the end of the header row.
		number LayoutOrder: The sort order of this component.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)
local Dash = require(Main.Packages.Dash)
local mapOne = Dash.mapOne

local Markdown = require(Main.Packages.Markdown)
local MarkdownViewer = Markdown.Components.MarkdownViewer

local Foundation = require(Main.Packages.Foundation)
local View = Foundation.View
local Text = Foundation.Text

function PanelEntry(props: {
	Header: string,
	HideHeader: boolean?,
	Description: string?,
	LayoutOrder: number?,
	IsTitle: boolean?,
	HeaderBeside: React.ReactNode?,
	HeaderAction: React.ReactNode?,
	Size: UDim2?,
	children: React.ReactNode,
})
	local description = props.Description

	local contentChildren = props.children
	local hasChild = contentChildren and mapOne(contentChildren)

	local hasBeside = props.HeaderBeside ~= nil
	local hasAction = props.HeaderAction ~= nil
	local headerText = if not props.HideHeader
		then React.createElement(Text, {
			LayoutOrder = 1,
			Text = props.Header,
			tag = {
				["text-align-x-left"] = true,
				["size-full-0 auto-y text-wrap"] = not hasAction and not hasBeside,
				["grow size-0-0 auto-y text-truncate-end"] = hasAction and not hasBeside,
				-- Hug the text so HeaderBeside sits against the name, then shrink if the row is tight.
				["shrink auto-xy text-truncate-end"] = hasBeside,
				["text-heading-medium"] = props.IsTitle,
				["text-heading-small"] = not props.IsTitle,
			},
		})
		else nil

	local children = {
		Name = if headerText and (hasAction or hasBeside)
			then React.createElement(View, {
				LayoutOrder = 1,
				tag = "row items-center gap-small size-full-0 auto-y",
			}, {
				Title = headerText,
				Beside = if hasBeside
					then React.createElement(View, { LayoutOrder = 2, tag = "auto-xy" }, {
						Beside = props.HeaderBeside,
					})
					else nil,
				-- Grows only when an end action needs to stay on the right.
				Spacer = if hasBeside and hasAction
					then React.createElement(View, { LayoutOrder = 3, tag = "grow" })
					else nil,
				Action = if hasAction
					then React.createElement(View, { LayoutOrder = 4, tag = "auto-xy" }, {
						Action = props.HeaderAction,
					})
					else nil,
			})
			else headerText,
		Description = if typeof(description) == "string" and description ~= ""
			then React.createElement(MarkdownViewer, {
				Markdown = description,
				WrapperProps = {
					LayoutOrder = 2,
				},
			})
			else nil,
		Content = hasChild and React.createElement(View, {
			LayoutOrder = 3,
			tag = "col gap-medium size-full-0 auto-y padding-medium",
		}, contentChildren),
	}
	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		Size = props.Size,
		tag = {
			["col gap-medium size-full-0 auto-y"] = true,
			["padding-medium"] = not props.IsTitle,
			["padding-x-medium padding-bottom-small padding-top-medium"] = props.IsTitle,
		},
	}, children)
end

return PanelEntry
