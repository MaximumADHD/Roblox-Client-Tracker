--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local HardBreak = require(Root.Definitions.HardBreak)

-- Whether `value` is an Element made by a Leaf or Span constructor, or HardBreak.
local function isElement(value: unknown): boolean
	if (value :: any) == HardBreak then
		return true
	end
	if typeof(value) ~= "table" then
		return false
	end
	local element = value :: any
	if not table.isfrozen(element) then
		return false
	end
	return (element.type == "Leaf" or element.type == "Span") and typeof(element.definition) == "table"
end

return isElement
