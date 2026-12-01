--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Types = require(Root.Types)
local isElement = require(Root.Definitions.isElement)
local warnOnce = require(Root.Utils.warnOnce)

export type FlatLeaf = {
	type: "Leaf",
	key: string,
	definition: Types.LeafDefinition,
	-- Layout-affecting props are resolved to plain values; the rest stay Reactive.
	props: Types.Props,
	spans: { Types.SpanRef },
}

export type FlatItem = FlatLeaf | Types.HardBreakElement

local function inheritProps(leaf: Types.LeafElement, spans: { Types.SpanRef }): Types.Props
	local props = table.clone(leaf.props)
	for index = #spans, 1, -1 do
		local span = spans[index]
		for _, name in span.definition.inherit do
			if props[name] == nil and leaf.definition.props[name] ~= nil then
				props[name] = span.props[name]
			end
		end
	end
	return props
end

local function resolveLayoutProps(definition: Types.LeafDefinition, props: Types.Props, read: Types.Read)
	for name, spec in definition.props do
		if spec.layout ~= "none" and props[name] ~= nil then
			props[name] = read(props[name])
		end
	end
end

local function flatten(elements: { Types.Element }, read: Types.Read): { FlatItem }
	local items: { FlatItem } = {}

	local function visit(children: { Types.Element }, parentKey: string?, spans: { Types.SpanRef })
		for index, element in children do
			if not isElement(element) then
				local at = if parentKey then `{parentKey}.{index}` else tostring(index)
				warnOnce(
					`RecycledInlineLayout: element {at} isn't a RecycledInlineLayout Element, so it's skipped. Build Elements with its Leaf and Span constructors, such as Text and Link: the old InlineLayout's elements can't be mixed in.`
				)
				continue
			end
			if element.type == "HardBreak" then
				table.insert(items, element :: Types.HardBreakElement)
				continue
			end
			local segment = (element :: any).key or tostring(index)
			local key = if parentKey then `{parentKey}.{segment}` else segment
			if element.type == "Span" then
				local span = element :: Types.SpanElement
				local nested = table.clone(spans)
				table.insert(nested, table.freeze({ key = key, definition = span.definition, props = span.props }))
				visit(span.children, key, nested)
			else
				local leaf = element :: Types.LeafElement
				local props = inheritProps(leaf, spans)
				resolveLayoutProps(leaf.definition, props, read)
				table.insert(items, {
					type = "Leaf" :: "Leaf",
					key = key,
					definition = leaf.definition,
					props = props,
					spans = spans,
				})
			end
		end
	end

	visit(elements, nil, {})
	return items
end

return flatten
