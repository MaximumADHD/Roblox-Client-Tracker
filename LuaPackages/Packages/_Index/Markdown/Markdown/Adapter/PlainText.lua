-- A node's inline content as plain text, as an image's alt text: a `text` rule gives its text, a
-- node with a literal (Code) the literal, a hard line break "\n", a dropped node nothing, and any
-- other node its children's. Walked with parent links instead of recursion.

local Root = script:FindFirstAncestor("Markdown")

local Packages = Root.Parent
local CommonMark = require(Packages.CommonMark)

local Registry = require(script.Parent.Registry)

type ParserNode = CommonMark.Node
type Registry = Registry.Registry

return function(registry: Registry, node: ParserNode): string
	local parts: { string } = {}
	local current = node:getFirstChild()
	while current ~= nil do
		local rule = registry.inline[current.kind] or registry.unknownInline
		local descend = false
		if rule.form == "text" then
			table.insert(parts, (rule.text :: (ParserNode) -> string)(current))
		elseif rule.form ~= "drop" then
			local literal = if current.kind == "HardLineBreak" then "\n" else (current :: any).literal
			if type(literal) == "string" then
				table.insert(parts, literal)
			end
			descend = true
		end
		local firstChild = if descend then current:getFirstChild() else nil
		if firstChild ~= nil then
			current = firstChild
		else
			local up: ParserNode = current
			while up ~= node and up:getNext() == nil do
				up = up:getParent() :: ParserNode
			end
			current = if up == node then nil else up:getNext()
		end
	end
	return table.concat(parts)
end
