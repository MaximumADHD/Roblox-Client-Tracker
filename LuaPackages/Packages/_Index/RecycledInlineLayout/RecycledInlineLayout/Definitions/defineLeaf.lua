--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local PropSpec = require(Root.Definitions.PropSpec)
local Types = require(Root.Types)
local Elements = require(Root.Definitions.Elements)
local pools = require(Root.Definitions.pools)

export type LeafConfig = {
	name: string,
	view: any,
	props: { [string]: Types.PropSpecInput },
	measure: (props: Types.Props, context: Types.MeasureContext) -> Vector2,
	split: ((
		props: Types.Props,
		availableWidth: number,
		force: boolean,
		context: Types.MeasureContext
	) -> (Types.Props, Types.Props?))?,
	-- Whether split may break mid-word when a word is wider than a whole row.
	canForceSplit: boolean?,
	trimStart: ((props: Types.Props) -> Types.Props?)?,
	trimEnd: ((props: Types.Props) -> Types.Props)?,
	merge: Types.MergeCapability?,
	-- Optional. Leaves that name the same pool (any value, e.g. their shared view) recycle each
	-- other's views, so showing one where another was creates no view. They must share `view`,
	-- which gets every pooled Leaf's props, nil for those the shown Leaf doesn't set, and a prop
	-- name they share must have the same delivery. Without it, a Leaf's views pool only with its own.
	pool: any?,
}

-- Returns the Element union so mixed arrays of Elements type-check.
export type LeafConstructor = (props: Types.Props?) -> Types.Element

local function defineLeaf(config: LeafConfig): (LeafConstructor, Types.LeafDefinition)
	assert(type(config.measure) == "function", `{config.name}: measure is required`)
	local props = PropSpec.normalize(config.name, config.props)
	for name, spec in props do
		assert(spec.layout ~= "split" or config.split ~= nil, `{config.name}.{name}: a split prop needs split`)
	end

	local definition: Types.LeafDefinition = table.freeze({
		type = "LeafDefinition" :: "LeafDefinition",
		name = config.name,
		view = config.view,
		props = props,
		measure = config.measure,
		split = config.split,
		canForceSplit = config.canForceSplit == true,
		trimStart = config.trimStart,
		trimEnd = config.trimEnd,
		merge = config.merge,
		pool = config.pool,
	})
	if config.pool ~= nil then
		pools.register(definition)
	end

	local function construct(elementProps: Types.Props?): Types.Element
		return Elements.createLeafElement(definition, elementProps)
	end

	return construct, definition
end

return defineLeaf
