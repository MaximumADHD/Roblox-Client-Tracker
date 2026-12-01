--!strict
-- The width Elements need to lay out without wrapping: their widest line between HardBreaks, as the
-- layout pass measures it. For callers that size a container to its content, like table columns.
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Reactive = require(Root.Utils.Reactive)
local Types = require(Root.Types)
local flatten = require(Root.Layout.flatten)
local layout = require(Root.Layout.layout)
local measureText = require(Root.Measure.measureText)

local function measureNaturalWidth(elements: { Types.Element }, context: Types.MeasureContext?): number
	local items = flatten(elements, Reactive.peek)
	local result = layout(items, math.huge, {}, context or { measureText = measureText, tokens = nil })
	return math.ceil(result.naturalWidth)
end

return measureNaturalWidth
