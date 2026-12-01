--!strict
local Types = require(script.Types)
local InlineLayout = require(script.Components.InlineLayout)
local Image = require(script.Leaves.Image)
local Link = require(script.Spans.Link)
local RichText = require(script.Utils.RichText)
local SelectableText = require(script.Leaves.SelectableText)
local SplitText = require(script.Utils.SplitText)
local Text = require(script.Leaves.Text)
local Toolkit = require(script.Toolkit)
local ViewRecyclerReact = require(script.Parent.ViewRecyclerReact)
local defineDecoration = require(script.Definitions.defineDecoration)
local defineLeaf = require(script.Definitions.defineLeaf)
local defineSpan = require(script.Definitions.defineSpan)

export type Element = Types.Element
export type LeafElement = Types.LeafElement
export type SpanElement = Types.SpanElement
export type HardBreakElement = Types.HardBreakElement
export type Props = Types.Props
export type MeasureContext = Types.MeasureContext
export type Diagnostic = InlineLayout.Diagnostic
-- For custom Leaves, Spans and Decorations
export type LayoutImpact = Types.LayoutImpact
export type Delivery = Types.Delivery
export type PropSpecInput = Types.PropSpecInput
export type PropSpec = Types.PropSpec
export type PropSpecs = Types.PropSpecs
export type MergeCapability = Types.MergeCapability
export type LeafDefinition = Types.LeafDefinition
export type SpanDefinition = Types.SpanDefinition
export type DecorationDefinition = Types.DecorationDefinition
export type DecorationRow = Types.DecorationRow
export type LeafConfig = defineLeaf.LeafConfig
export type LeafConstructor = defineLeaf.LeafConstructor
export type SpanConfig = defineSpan.SpanConfig
export type SpanConstructor = defineSpan.SpanConstructor
export type DecorationConfig = defineDecoration.DecorationConfig
export type EngineTag = RichText.EngineTag
export type SplitBy = SplitText.SplitBy

return {
	-- False when view-recycler lacks Rect placement: 0.8.x with FFlagViewRecyclerReact08 off. Always true
	-- from view-recycler's release without that flag.
	isSupported = ViewRecyclerReact.useRectPlacement ~= nil,
	InlineLayout = InlineLayout,
	RecyclingScope = require(script.Components.RecyclingScope).RecyclingScope,
	Text = Text.Text,
	SelectableText = SelectableText.SelectableText,
	Image = Image.Image,
	Link = Link.Link,
	HardBreak = require(script.Definitions.HardBreak),
	isElement = require(script.Definitions.isElement),
	measureNaturalWidth = require(script.Layout.measureNaturalWidth),
	-- The built-in Elements' definitions, e.g. to borrow a Leaf's measure or split.
	definitions = {
		Text = Text.definition,
		SelectableText = SelectableText.definition,
		Image = Image.definition,
		Link = Link.definition,
		LinkDecoration = Link.LinkDecoration,
	},
	-- Building custom Elements: the built-in ones are made of only these.
	defineLeaf = Toolkit.defineLeaf,
	defineSpan = Toolkit.defineSpan,
	defineDecoration = Toolkit.defineDecoration,
	useReportedSize = Toolkit.useReportedSize,
	useReportedFrameSize = Toolkit.useReportedFrameSize,
	TextLeaf = Toolkit.TextLeaf,
	RichText = Toolkit.RichText,
	SplitText = Toolkit.SplitText,
	Utils = Toolkit.Utils,
}
