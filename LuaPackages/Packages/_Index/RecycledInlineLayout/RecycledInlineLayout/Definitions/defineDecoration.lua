--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Types = require(Root.Types)

export type DecorationConfig = {
	name: string,
	view: any,
}

local function defineDecoration(config: DecorationConfig): Types.DecorationDefinition
	return table.freeze({
		type = "DecorationDefinition" :: "DecorationDefinition",
		name = config.name,
		view = config.view,
	})
end

return defineDecoration
