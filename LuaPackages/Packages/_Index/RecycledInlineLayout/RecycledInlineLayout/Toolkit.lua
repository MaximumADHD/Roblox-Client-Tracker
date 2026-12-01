--!strict
-- Everything a custom Leaf, Span or Decoration is built from. The built-in Elements use only this,
-- so any of them could live in another package; RecycledInlineLayout exports all of it.
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local ViewRecyclerReact = require(Packages.ViewRecyclerReact)

local MergedText = require(Root.Leaves.MergedText)
local RichText = require(Root.Utils.RichText)
local SplitText = require(Root.Utils.SplitText)
local TextBase = require(Root.Leaves.TextBase)
local TextView = require(Root.Leaves.TextView)
local Types = require(Root.Types)
local defineDecoration = require(Root.Definitions.defineDecoration)
local defineLeaf = require(Root.Definitions.defineLeaf)
local defineSpan = require(Root.Definitions.defineSpan)

export type Props = Types.Props
export type MeasureContext = Types.MeasureContext
export type DecorationRow = Types.DecorationRow

return {
	defineLeaf = defineLeaf,
	defineSpan = defineSpan,
	defineDecoration = defineDecoration,
	-- An Atomic Leaf's view reports the size it really takes up, when measure can only estimate it.
	useReportedSize = require(Root.Hooks.useReportedSize),
	useReportedFrameSize = require(Root.Hooks.useReportedFrameSize),
	-- How Text measures, splits, trims, merges and styles its labels, for a Leaf showing text.
	TextLeaf = {
		-- Text's view, which shows Text plus EngineTags, or a merged label's Markup. A Leaf with
		-- `view = TextLeaf.View, pool = TextLeaf.View` recycles views with Text.
		View = TextView,
		-- The Leaf that shows a label merged runs share: `merge = TextLeaf.createMerge(TextLeaf.label)`.
		label = MergedText.definition,
		createMerge = TextBase.createMerge,
		measure = TextBase.measure,
		measureFoundationText = TextBase.measureFoundationText,
		withFoundationPadding = TextBase.withFoundationPadding,
		split = TextBase.split,
		trimStart = TextBase.trimStart,
		trimEnd = TextBase.trimEnd,
		-- A text Instance's props, or Foundation.Text's, from a view's fontStyle and textStyle Bindings.
		styleProps = TextBase.styleProps,
		foundationProps = TextBase.foundationProps,
		useLineHeight = TextBase.useLineHeight,
	},
	RichText = RichText,
	SplitText = SplitText,
	Utils = {
		getFontFace = require(Root.Utils.getFontFace),
		-- What the layout measures text with, so a Leaf's reported size can match it exactly.
		measureText = require(Root.Measure.measureText),
		-- Tags a custom view's Instances with its testId Binding, without rendering.
		useTestId = require(Root.Utils.useTestId),
		-- Structural equality, for a prop spec's `equals` on tables rebuilt every render.
		deepEqual = require(Root.Utils.deepEqual),
		-- Which content a recycled view shows, as a Signal, e.g. to reset Instance state on reuse.
		useRecyclingAssignment = ViewRecyclerReact.useRecyclingAssignment,
	},
}
