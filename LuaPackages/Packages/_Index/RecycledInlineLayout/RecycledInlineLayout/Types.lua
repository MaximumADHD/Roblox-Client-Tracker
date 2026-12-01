--!strict
export type LayoutImpact = "none" | "measure" | "split"
export type Delivery = "binding" | "state" | "callback"

export type PropSpecInput = {
	layout: LayoutImpact,
	delivery: Delivery,
	equals: ((a: any, b: any) -> boolean)?,
}

export type PropSpec = {
	layout: LayoutImpact,
	delivery: Delivery,
	equals: (a: any, b: any) -> boolean,
}

export type PropSpecs = { [string]: PropSpec }

-- Resolves a Reactive value to its current plain value.
export type Read = (value: any) -> any

export type MeasureContext = {
	measureText: (text: string, font: (Font | Enum.Font)?, size: number, richText: boolean?) -> Vector2,
	tokens: any,
	-- The size an Atomic Leaf's view last reported for this content, if any.
	reportedSize: ((key: string, props: Props) -> Vector2?)?,
}

export type Props = { [string]: any }

-- Lets adjacent runs of a Leaf kind share one RichText label (see Layout/merge).
export type MergeCapability = {
	-- Whether this run can share a label. Reactive style props don't stop it (see Layout/merge), but
	-- a run mixing Bindings and Signals, or one group mixing them, stays separate.
	canMerge: (props: Props) -> boolean,
	-- Label-level settings that runs sharing a label must agree on, e.g. LineHeight.
	labelKey: (props: Props) -> any,
	-- The run as RichText markup inside a label styled with `base`.
	markup: (props: Props, base: Props) -> string,
	-- The style a shared label is created with, chosen from its runs. Markup can override some of
	-- the label's style but not reset it (italic, or the theme's default color), so the base is
	-- chosen so that no run needs a reset.
	base: (runs: { Props }) -> Props,
	-- Optional. Props the label carries only when every run has the same value (the same object,
	-- if reactive), all of them together: otherwise `base` leaves them out and each run's markup
	-- carries its own, so no run's markup has to override the label's (e.g. a stroke).
	sharedOnly: { string }?,
	-- The Leaf that shows a shared label, given the base style plus `Markup`.
	label: LeafDefinition,
}

export type LeafDefinition = {
	type: "LeafDefinition",
	name: string,
	view: any,
	props: PropSpecs,
	measure: (props: Props, context: MeasureContext) -> Vector2,
	split: ((props: Props, availableWidth: number, force: boolean, context: MeasureContext) -> (Props, Props?))?,
	canForceSplit: boolean,
	trimStart: ((props: Props) -> Props?)?,
	trimEnd: ((props: Props) -> Props)?,
	merge: MergeCapability?,
	-- Leaves with the same pool key recycle each other's views; nil keeps a pool of their own.
	pool: any?,
}

export type DecorationDefinition = {
	type: "DecorationDefinition",
	name: string,
	view: any,
}

export type SpanDefinition = {
	type: "SpanDefinition",
	name: string,
	props: PropSpecs,
	inherit: { string },
	state: { [string]: any },
	decoration: DecorationDefinition?,
}

export type LeafElement = {
	type: "Leaf",
	definition: LeafDefinition,
	key: string?,
	props: Props,
}

export type SpanElement = {
	type: "Span",
	definition: SpanDefinition,
	key: string?,
	props: Props,
	children: { Element },
}

export type HardBreakElement = { type: "HardBreak" }

export type Element = LeafElement | SpanElement | HardBreakElement

export type SpanRef = {
	key: string,
	definition: SpanDefinition,
	props: Props,
}

export type Fragment = {
	key: string,
	leafKey: string,
	definition: LeafDefinition,
	props: Props,
	spans: { SpanRef },
	position: Vector2,
	size: Vector2,
}

-- A row the Span covers, relative to its Decoration.
export type DecorationRow = {
	position: Vector2,
	size: Vector2,
}

export type DecorationFragment = {
	key: string,
	span: SpanRef,
	definition: DecorationDefinition,
	position: Vector2,
	size: Vector2,
	rows: { DecorationRow },
}

export type LayoutOptions = {
	HorizontalAlignment: Enum.HorizontalAlignment?,
	VerticalPadding: number?,
	-- Align rows within the content's own width, for a container sized to fit its content.
	fitContent: boolean?,
	-- Combine adjacent mergeable runs on a row into one RichText label.
	mergeText: boolean?,
}

export type LayoutResult = {
	fragments: { Fragment },
	decorations: { DecorationFragment },
	height: number,
	contentWidth: number,
	-- Whether any row wrapped. If not, any width of at least naturalWidth gives the same rows.
	wrapped: boolean,
	naturalWidth: number,
}

return {}
