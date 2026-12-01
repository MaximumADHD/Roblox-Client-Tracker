--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Toolkit = require(Root.Toolkit)

local TextLeaf = Toolkit.TextLeaf

local Text, definition = Toolkit.defineLeaf({
	name = "Text",
	view = TextLeaf.View,
	pool = TextLeaf.View,
	props = {
		Text = { layout = "split", delivery = "binding" },
		fontStyle = { layout = "measure", delivery = "binding" },
		-- Only layout reads SplitBy, so a binding keeps it from ever rendering the view.
		SplitBy = { layout = "measure", delivery = "binding" },
		-- Rich-text tags like bold or italic around each Fragment, e.g. { { name = "b" } }. Compared
		-- deeply because callers usually rebuild the tag tables on every render.
		EngineTags = { layout = "measure", delivery = "binding", equals = Toolkit.Utils.deepEqual },
		textStyle = { layout = "none", delivery = "binding" },
		-- Optional, as Foundation names them: the stroke's { Color3, Transparency } and thickness
		-- (default 1), a UIStroke on the label. Merged runs that don't all share one get a <stroke> tag each.
		strokeStyle = { layout = "none", delivery = "binding" },
		strokeThickness = { layout = "none", delivery = "binding" },
	},
	measure = TextLeaf.measureFoundationText,
	split = TextLeaf.split,
	canForceSplit = true,
	trimStart = TextLeaf.trimStart,
	trimEnd = TextLeaf.trimEnd,
	merge = TextLeaf.createMerge(TextLeaf.label),
})

return {
	Text = Text,
	definition = definition,
}
