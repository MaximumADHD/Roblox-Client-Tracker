--!strict
-- Combines adjacent runs on a row into one RichText label when their Leaf kind supports it and they
-- agree on label-level settings. Fewer views per row means less memory and a faster first mount.
--
-- Style props (those that don't affect layout) may be Bindings or Signals. One every run holds as
-- the same value goes on the label if the label takes that prop, so a change never rebuilds the
-- markup. Any other reactive style value makes the label's Markup reactive: rebuilt from every
-- run's current values whenever one changes. Measuring uses the values at layout, which a style
-- change can't invalidate.
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Reactive = require(Root.Utils.Reactive)
local Types = require(Root.Types)

-- Mirrors layout's pending entries; `members` holds the runs a merged entry replaced.
type Pending = {
	leaf: any,
	props: Types.Props,
	size: Vector2,
	index: number,
	members: { Pending }?,
	membersWidth: number?,
}

local styleNamesByDefinition: { [Types.LeafDefinition]: { string } } = setmetatable({}, { __mode = "k" }) :: any

-- Props a merge may carry reactively: Binding-delivered, and without a Layout impact.
local function styleNames(definition: Types.LeafDefinition): { string }
	local names = styleNamesByDefinition[definition]
	if names == nil then
		names = {}
		for name, spec in definition.props do
			if spec.layout == "none" and spec.delivery == "binding" then
				table.insert(names, name)
			end
		end
		table.sort(names)
		styleNamesByDefinition[definition] = names
	end
	return names
end

-- The one kind of reactive value a run's style props use, false if it mixes Bindings and Signals.
local function runKind(run: Pending): any
	local kind: any = nil
	for _, name in styleNames(run.leaf.definition) do
		local valueKind = Reactive.kindOf(run.props[name])
		if valueKind ~= nil then
			if kind ~= nil and kind ~= valueKind then
				return false
			end
			kind = valueKind
		end
	end
	return kind
end

local function canJoin(
	first: Pending,
	candidate: Pending,
	capability: Types.MergeCapability,
	key: any,
	kind: any
): (boolean, any)
	if
		candidate.leaf.definition ~= first.leaf.definition
		or candidate.props.testId ~= nil
		or not capability.canMerge(candidate.props)
	then
		return false, kind
	end
	if capability.labelKey(candidate.props) ~= key then
		return false, kind
	end
	local candidateKind = runKind(candidate)
	if candidateKind == false then
		return false, kind
	end
	if kind ~= nil and candidateKind ~= nil and candidateKind ~= kind then
		return false, kind
	end
	return true, if kind ~= nil then kind else candidateKind
end

-- Whether every run has the same value of each of `names`: the same object if reactive, equal by
-- the prop's spec otherwise.
local function allShare(runs: { Pending }, names: { string }): boolean
	local specs = runs[1].leaf.definition.props
	for _, name in names do
		local value = runs[1].props[name]
		for index = 2, #runs do
			local other = runs[index].props[name]
			if Reactive.kindOf(value) ~= nil or Reactive.kindOf(other) ~= nil then
				if not rawequal(value, other) then
					return false
				end
			elseif not specs[name].equals(value, other) then
				return false
			end
		end
	end
	return true
end

local function snapshot(props: Types.Props, names: { string }): Types.Props
	local plain = table.clone(props)
	for _, name in names do
		plain[name] = Reactive.peek(plain[name])
	end
	return plain
end

local function combine(
	runs: { Pending },
	capability: Types.MergeCapability,
	context: Types.MeasureContext,
	kind: Reactive.Kind?
): Pending
	local first = runs[1]
	local names = styleNames(first.leaf.definition)
	local snapshots = table.create(#runs)
	local width, height = 0, 0
	for index, run in runs do
		snapshots[index] = snapshot(run.props, names)
		width += run.size.X
		height = math.max(height, run.size.Y)
	end
	local base = capability.base(snapshots)
	-- Unless every run agrees, the label carries none of these, and each run's markup its own.
	local sharedOnly = capability.sharedOnly
	local labelShared: { [string]: boolean } = {}
	if sharedOnly ~= nil then
		local agree = allShare(runs, sharedOnly)
		for _, name in sharedOnly do
			if agree then
				labelShared[name] = true
			else
				base[name] = nil
			end
		end
	end
	local props = table.clone(base)

	-- Per run, the reactive values that differ between runs, so markup must follow them.
	local live: { [number]: { [string]: any } } = {}
	local sources: { [string]: any } = {}
	for _, name in names do
		local value = first.props[name]
		local shared = true
		for index = 2, #runs do
			if not rawequal(runs[index].props[name], value) then
				shared = false
				break
			end
		end
		if labelShared[name] then
			shared = true
		elseif sharedOnly ~= nil and table.find(sharedOnly, name) ~= nil then
			shared = false
		end
		if shared and (Reactive.kindOf(value) == nil or capability.label.props[name] ~= nil) then
			-- Every run's markup matches the label's here, so the label follows the value itself.
			if Reactive.kindOf(value) ~= nil then
				props[name] = value
			end
		else
			for index, run in runs do
				local raw = run.props[name]
				if Reactive.kindOf(raw) ~= nil then
					live[index] = live[index] or {}
					live[index][name] = true
					sources[`{index}.{name}`] = raw
				end
			end
		end
	end

	local function build(values: { [string]: any }?): string
		local parts = table.create(#runs)
		for index, plain in snapshots do
			local current = plain
			if values ~= nil and live[index] ~= nil then
				current = table.clone(plain)
				for name in live[index] do
					current[name] = values[`{index}.{name}`]
				end
			end
			parts[index] = capability.markup(current, base)
		end
		return table.concat(parts)
	end

	local measureProps = table.clone(base)
	measureProps.Markup = build(nil)
	-- Kerning across a run boundary can make the merged string a little wider than its runs.
	local measured = capability.label.measure(measureProps, context)
	props.Markup = if next(sources) ~= nil
		then Reactive.combine(kind :: Reactive.Kind, sources, build)
		else measureProps.Markup
	return {
		leaf = {
			type = "Leaf",
			key = `{first.leaf.key}~merged`,
			definition = capability.label,
			props = props,
			spans = {},
		},
		props = props,
		size = Vector2.new(math.max(width, measured.X), height),
		index = first.index,
		members = runs,
		membersWidth = width,
	}
end

local function mergeRow(pending: { Pending }, context: Types.MeasureContext): { Pending }
	local merged: { Pending } = {}
	local index = 1
	while index <= #pending do
		local first = pending[index]
		local capability = first.leaf.definition.merge
		local last = index
		local kind: any = nil
		local firstKind = if capability ~= nil then runKind(first) else false
		-- A run with a testId keeps a label of its own, for tests to find it by.
		if
			capability ~= nil
			and firstKind ~= false
			and first.props.testId == nil
			and capability.canMerge(first.props)
		then
			kind = firstKind
			local key = capability.labelKey(first.props)
			while last < #pending do
				local joins, nextKind = canJoin(first, pending[last + 1], capability, key, kind)
				if not joins then
					break
				end
				kind = nextKind
				last += 1
			end
		end
		if last > index then
			table.insert(
				merged,
				combine(table.move(pending, index, last, 1, {}), capability :: Types.MergeCapability, context, kind)
			)
		else
			table.insert(merged, first)
		end
		index = last + 1
	end
	return merged
end

return mergeRow
