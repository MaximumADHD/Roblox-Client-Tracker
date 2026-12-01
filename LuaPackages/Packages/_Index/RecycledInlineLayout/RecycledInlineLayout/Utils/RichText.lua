--!strict
-- Ported from inline-layout's BaseTextElement: all "richness" comes from EngineTags, so the text
-- itself is escaped and then wrapped in each tag, innermost first.
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local MarkdownCore = require(Packages.MarkdownCore)

local Escape = MarkdownCore.Utils.Escape

export type EngineTag = {
	name: string,
	attributes: { [string]: string }?,
}

local function openTag(tag: EngineTag): string
	local attributes = tag.attributes
	if attributes == nil or next(attributes) == nil then
		return `<{tag.name}>`
	end
	-- Sorted so the same tags always produce the same string, which keeps measurement cached.
	local names = {}
	for name in attributes do
		table.insert(names, name)
	end
	table.sort(names)
	local parts = { tag.name }
	for _, name in names do
		local value = attributes[name]
		local quote = if string.find(value, '"', 1, true) then "'" else '"'
		table.insert(parts, `{name}={quote}{value}{quote}`)
	end
	return `<{table.concat(parts, " ")}>`
end

local function hasTags(tags: { EngineTag }?): boolean
	return tags ~= nil and #tags > 0
end

local function format(text: string, tags: { EngineTag }?): string
	if tags == nil or #tags == 0 then
		return text
	end
	local result = Escape.escapeRichFormatting(text)
	for _, tag in tags do
		result = `{openTag(tag)}{result}</{tag.name}>`
	end
	return result
end

local function escape(text: string): string
	return Escape.escapeRichFormatting(text)
end

return {
	format = format,
	hasTags = hasTags,
	escape = escape,
	openTag = openTag,
}
