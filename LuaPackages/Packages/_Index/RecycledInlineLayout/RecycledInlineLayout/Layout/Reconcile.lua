--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Types = require(Root.Types)
local flatten = require(Root.Layout.flatten)

type FlatItem = flatten.FlatItem
type FlatLeaf = flatten.FlatLeaf

local function sameSpans(a: { Types.SpanRef }, b: { Types.SpanRef }): boolean
	if #a ~= #b then
		return false
	end
	for index, span in a do
		local other = b[index]
		if span.key ~= other.key or span.definition ~= other.definition then
			return false
		end
	end
	return true
end

local function leafNeedsRelayout(a: FlatLeaf, b: FlatLeaf): boolean
	if a.key ~= b.key or a.definition ~= b.definition or not sameSpans(a.spans, b.spans) then
		return true
	end
	for name, spec in b.definition.props do
		if spec.layout ~= "none" and not spec.equals(a.props[name], b.props[name]) then
			return true
		end
	end
	return false
end

-- Whether going from `previous` to `next` can change any Fragment's size or position.
local function needsRelayout(previous: { FlatItem }, next: { FlatItem }): boolean
	if #previous ~= #next then
		return true
	end
	for index, item in next do
		local before = previous[index]
		if item.type ~= before.type then
			return true
		end
		if item.type == "Leaf" and leafNeedsRelayout(before :: FlatLeaf, item :: FlatLeaf) then
			return true
		end
	end
	return false
end

-- Callbacks only need to agree on presence: their latest value is routed through a stable trampoline.
local function propsMatch(specs: Types.PropSpecs, a: Types.Props, b: Types.Props): boolean
	for name, spec in specs do
		if spec.delivery == "callback" then
			if (a[name] == nil) ~= (b[name] == nil) then
				return false
			end
		elseif not spec.equals(a[name], b[name]) then
			return false
		end
	end
	return true
end

-- Whether `next` would show exactly what `previous` shows, so the whole pass can be skipped.
local function sameContent(previous: { FlatItem }, next: { FlatItem }): boolean
	if needsRelayout(previous, next) then
		return false
	end
	for index, item in next do
		if item.type == "Leaf" then
			local leaf = item :: FlatLeaf
			local before = previous[index] :: FlatLeaf
			if not propsMatch(leaf.definition.props, before.props, leaf.props) then
				return false
			end
			for spanIndex, span in leaf.spans do
				local beforeSpan = before.spans[spanIndex]
				if
					beforeSpan.props ~= span.props
					and not propsMatch(span.definition.props, beforeSpan.props, span.props)
				then
					return false
				end
			end
		end
	end
	return true
end

-- Carries an existing layout over to new items whose changes don't affect layout:
-- split props keep their per-Fragment values, everything else comes from the new items.
local function rebind(result: Types.LayoutResult, next: { FlatItem }): Types.LayoutResult
	local leaves: { [string]: FlatLeaf } = {}
	local spans: { [string]: Types.SpanRef } = {}
	for _, item in next do
		if item.type == "Leaf" then
			local leaf = item :: FlatLeaf
			leaves[leaf.key] = leaf
			for _, span in leaf.spans do
				spans[span.key] = span
			end
		end
	end

	local fragments = table.create(#result.fragments)
	for index, fragment in result.fragments do
		local leaf = leaves[fragment.leafKey]
		-- A merged label has no Leaf of its own, and its markup carries every run's style, so a merged
		-- layout is laid out again instead (InlineLayout never rebinds one).
		assert(leaf ~= nil, `Reconcile.rebind: no Leaf for Fragment {fragment.key}; a merged layout can't be rebound`)
		local props = table.clone(leaf.props)
		for name, spec in leaf.definition.props do
			if spec.layout == "split" then
				props[name] = fragment.props[name]
			end
		end
		local rebound = table.clone(fragment)
		rebound.props = props
		rebound.spans = leaf.spans
		fragments[index] = rebound
	end

	local decorations = table.create(#result.decorations)
	for index, decoration in result.decorations do
		local rebound = table.clone(decoration)
		rebound.span = spans[decoration.span.key]
		decorations[index] = rebound
	end

	return {
		fragments = fragments,
		decorations = decorations,
		height = result.height,
		contentWidth = result.contentWidth,
		wrapped = result.wrapped,
		naturalWidth = result.naturalWidth,
	}
end

return {
	needsRelayout = needsRelayout,
	sameContent = sameContent,
	rebind = rebind,
}
