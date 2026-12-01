--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local Dash = require(Packages.Dash)

local Types = require(Root.Types)

type PropSpecInput = Types.PropSpecInput
type PropSpecs = Types.PropSpecs

local LAYOUT_IMPACTS = { none = true, measure = true, split = true }
local DELIVERIES = { binding = true, state = true, callback = true }

-- Every Leaf and Span takes a testId, for tests to find its views by, as Foundation components do.
-- It's always this spec, so every view gets a Binding (see Utils/useTestId).
local TEST_ID: PropSpecInput = { layout = "none", delivery = "binding" }

local function normalize(owner: string, inputs: { [string]: PropSpecInput }): PropSpecs
	if inputs.testId ~= nil then
		warn(
			`RecycledInlineLayout: {owner} declares testId, which every Leaf and Span has built in; the declaration is ignored`
		)
	end
	inputs = table.clone(inputs)
	inputs.testId = TEST_ID
	local specs: PropSpecs = {}
	for name, input in inputs do
		-- Required on purpose: an author has to decide both anyway to know a default would be right.
		local layout: Types.LayoutImpact = input.layout
		local delivery: Types.Delivery = input.delivery
		assert(layout ~= nil, `{owner}.{name}: layout is required ("none", "measure" or "split")`)
		assert(delivery ~= nil, `{owner}.{name}: delivery is required ("binding", "state" or "callback")`)
		assert(LAYOUT_IMPACTS[layout], `{owner}.{name}: unknown layout impact "{layout}"`)
		assert(DELIVERIES[delivery], `{owner}.{name}: unknown delivery "{delivery}"`)
		assert(delivery ~= "callback" or layout == "none", `{owner}.{name}: a callback prop cannot affect layout`)
		specs[name] = table.freeze({
			layout = layout,
			delivery = delivery,
			equals = input.equals or Dash.shallowEqual,
		})
	end
	return table.freeze(specs)
end

return {
	normalize = normalize,
}
