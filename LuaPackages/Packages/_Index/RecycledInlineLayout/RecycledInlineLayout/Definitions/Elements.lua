--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Types = require(Root.Types)

-- Truthy, as React reads it: test configs set it to the string "true".
-- selene: allow(global_usage)
local DEV = not not (_G :: any).__DEV__
-- Per definition, since two packages may each define a Leaf named Text.
local warned: { [any]: { [string]: boolean } } = setmetatable({}, { __mode = "k" }) :: any

-- A Leaf or Span delivers only the props it declares, so an undeclared one does nothing, e.g. the
-- old InlineLayout's props, which it passed through to Foundation.Text. A Span's inherited props
-- reach its Leaves without being declared.
local function warnUndeclared(definition: { name: string, props: Types.PropSpecs }, props: Types.Props)
	local inherit: { string }? = (definition :: any).inherit
	for name in props do
		if definition.props[name] == nil and not (inherit and table.find(inherit, name)) then
			local seen = warned[definition]
			if seen == nil then
				seen = {}
				warned[definition] = seen
			end
			if not seen[name] then
				seen[name] = true
				warn(`RecycledInlineLayout: {definition.name} has no prop "{name}", so it's ignored`)
			end
		end
	end
end

local function splitKey(props: Types.Props?): (string?, Types.Props)
	if props == nil then
		return nil, table.freeze({})
	end
	local key = props.key
	if key == nil then
		return nil, table.freeze(table.clone(props))
	end
	local rest = table.clone(props)
	rest.key = nil
	return tostring(key), table.freeze(rest)
end

local function createLeafElement(definition: Types.LeafDefinition, props: Types.Props?): Types.LeafElement
	local key, rest = splitKey(props)
	if DEV then
		warnUndeclared(definition, rest)
	end
	return table.freeze({
		type = "Leaf" :: "Leaf",
		definition = definition,
		key = key,
		props = rest,
	})
end

local function createSpanElement(
	definition: Types.SpanDefinition,
	props: Types.Props?,
	children: { Types.Element }?
): Types.SpanElement
	local key, rest = splitKey(props)
	if DEV then
		warnUndeclared(definition, rest)
	end
	return table.freeze({
		type = "Span" :: "Span",
		definition = definition,
		key = key,
		props = rest,
		children = table.freeze(table.clone(children or {})),
	})
end

return {
	createLeafElement = createLeafElement,
	createSpanElement = createSpanElement,
}
