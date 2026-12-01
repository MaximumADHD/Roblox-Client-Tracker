--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local PropSpec = require(Root.Definitions.PropSpec)
local Types = require(Root.Types)
local Elements = require(Root.Definitions.Elements)

export type SpanConfig = {
	name: string,
	props: { [string]: Types.PropSpecInput }?,
	-- Props passed down to child Leaves that don't set them.
	inherit: { string }?,
	-- Initial Span state shared by every Fragment and Decoration of one Span.
	state: { [string]: any }?,
	decoration: Types.DecorationDefinition?,
}

export type SpanConstructor = (props: Types.Props?, children: { Types.Element }?) -> Types.Element

local function defineSpan(config: SpanConfig): (SpanConstructor, Types.SpanDefinition)
	local definition: Types.SpanDefinition = table.freeze({
		type = "SpanDefinition" :: "SpanDefinition",
		name = config.name,
		props = PropSpec.normalize(config.name, config.props or {}),
		inherit = table.freeze(table.clone(config.inherit or {})),
		state = table.freeze(table.clone(config.state or {})),
		decoration = config.decoration,
	})

	local function construct(props: Types.Props?, children: { Types.Element }?): Types.Element
		return Elements.createSpanElement(definition, props, children)
	end

	return construct, definition
end

return defineSpan
