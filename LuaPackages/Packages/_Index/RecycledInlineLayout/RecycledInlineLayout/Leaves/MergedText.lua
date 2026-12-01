--!strict
-- Internal: the one RichText label that adjacent mergeable runs on a row share (see Layout/merge).
-- Its base font and color come from the first run; the runs' differences are already in Markup.
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local TextBase = require(Root.Leaves.TextBase)
local TextView = require(Root.Leaves.TextView)
local Types = require(Root.Types)
local defineLeaf = require(Root.Definitions.defineLeaf)
local getFontFace = require(Root.Utils.getFontFace)

local _, definition = defineLeaf({
	name = "MergedText",
	-- Text's view and pool, so a merged label reuses the view of a run it replaces.
	view = TextView,
	pool = TextView,
	props = {
		Markup = { layout = "none", delivery = "binding" },
		fontStyle = { layout = "none", delivery = "binding" },
		textStyle = { layout = "none", delivery = "binding" },
		-- The stroke every run shares, if they do; otherwise each run's markup carries its own.
		strokeStyle = { layout = "none", delivery = "binding" },
		strokeThickness = { layout = "none", delivery = "binding" },
	},
	measure = function(props: Types.Props, context: Types.MeasureContext): Vector2
		local size = if props.fontStyle and props.fontStyle.FontSize then props.fontStyle.FontSize else 16
		return TextBase.withFoundationPadding(
			context.measureText(props.Markup or "", getFontFace(props.fontStyle), size, true),
			props.fontStyle,
			context
		)
	end,
})

return {
	definition = definition,
}
