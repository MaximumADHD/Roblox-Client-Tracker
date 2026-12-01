--!strict
-- Leaves that name the same `pool` recycle each other's views (see defineLeaf). A view shown for
-- one of them can be reused for another, so they share a view, and that view is wired with every
-- pooled Leaf's props.
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Types = require(Root.Types)

export type Pool = {
	view: any,
	-- Every pooled Leaf's props: a reused view must already have each one it reads.
	specs: Types.PropSpecs,
	names: { string },
	-- Whether any pooled Leaf is Atomic, so the views take size reports.
	atomic: boolean,
}

local pools: { [any]: Pool } = {}

local function register(definition: Types.LeafDefinition)
	local key = definition.pool
	local pool = pools[key]
	if pool == nil then
		pool = { view = definition.view, specs = {}, names = {}, atomic = false }
		pools[key] = pool
	end
	assert(pool.view == definition.view, `{definition.name}: Leaves in one pool must share a view`)
	for name, spec in definition.props do
		local existing = pool.specs[name]
		assert(
			existing == nil or existing.delivery == spec.delivery,
			`{definition.name}.{name}: Leaves in one pool must deliver a prop the same way`
		)
		pool.specs[name] = existing or spec
	end
	table.insert(pool.names, definition.name)
	table.sort(pool.names)
	pool.atomic = pool.atomic or definition.split == nil
end

local function get(key: any): Pool?
	return pools[key]
end

return {
	register = register,
	get = get,
}
