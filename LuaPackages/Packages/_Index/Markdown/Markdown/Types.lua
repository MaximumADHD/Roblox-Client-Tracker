local Packages = script.Parent.Parent

local React = require(Packages.React)
local NodeType = require(script.Parent.Enums.NodeType)
local InlineLayout = require(Packages.InlineLayout)
local MarkdownCore = require(Packages.MarkdownCore)
-- Type-only: see RecycledTypes
export type RecycledInlineElement = typeof(require(script.Parent.RecycledTypes).Element)
export type RecycledInlineLayout = typeof(require(script.Parent.RecycledTypes).Module)
-- An old InlineLayout element, or a RecycledInlineLayout one when the viewer uses that layout
export type InlineElement = InlineLayout.InlineElement | RecycledInlineElement
type TokenColors = MarkdownCore.TokenColors

export type ParserOptions = {
	inlineTags: { [string]: boolean },
	nodeConfiguration: {
		[string]: {
			type: NodeType.NodeType,
		},
	},
	isStreaming: boolean?,
}

export type PartialParserOptions = {
	inlineTags: { [string]: boolean }?,
	nodeConfiguration: {
		[string]: {
			type: NodeType.NodeType,
		},
	}?,
	isStreaming: boolean?,
}

export type TokenContext = {
	prevChar: string?,
	nextChar: string?,
}
export type Token = {
	name: string,
	text: string,
	capture: { string }?,
	isBlock: boolean?,
	offset: number,
	context: TokenContext?,
}

export type DelimiterName = "BOLD" | "BOLD_2" | "ITALIC" | "ITALIC_2" | "STRIKE" | "INLINE_CODE"
export type DelimiterChar = "*" | "_" | "~" | "`"
export type DelimiterInfo = {
	char: DelimiterChar,
	length: number,
}
export type DelimiterMatch = {
	with: Delimiter,
	length: number,
	isOpener: boolean,
}
export type Delimiter = {
	char: DelimiterChar,
	runLength: number,
	origRunLength: number,
	canOpen: boolean,
	canClose: boolean,
	startIdx: number,
	tokenStart: number,
	matches: { DelimiterMatch }?,
}
export type DelimiterRun = {
	char: DelimiterChar,
	prevChar: string?,
	nextChar: string?,
	length: number,
	startIdx: number,
	endIdx: number,
}
export type DelimiterToken = Token & {
	name: "DELIMITER_RUN",
	delimiterIndex: number,
}

export type Attributes = { [string]: string | number | nil }
export type Node = {
	name: string,
	children: { Node },
	attributes: Attributes?,
	text: string?,
	isBlock: boolean?,
	url: string?,
	offset: number,
	index: number?,
	type: NodeType.NodeType,
}

export type LinkCallbackType = (string) -> ()

type TextStyles_Internal = {
	bold: boolean?,
	italic: boolean?,
	underline: boolean?,
	strike: boolean?,
	selectable: boolean?,
	viewTags: (string | { [string]: boolean })?,
	textTags: string?,
}
type TextStyles_Public = {
	font: (Enum.Font | Font)?,
	fontFace: Font?,
	textSize: number?,
	transparency: number?,
	color: string?,
}
type TextStyles_Resolved = {
	font: (Enum.Font | Font)?,
	fontFace: Font?,
	textSize: number?,
	transparency: number?,
	color: string?,
}
type CodeStyles_Public = TextStyles_Public & {
	lineHeight: number?,
}
type CodeStyles_Resolved = TextStyles_Resolved & {
	lineHeight: number?,
}
export type TextStyles = TextStyles_Internal & TextStyles_Resolved
export type CodeStyles = TextStyles_Internal & CodeStyles_Resolved

type ImageStyles = {
	size: UDim2?,
	transparency: number?,
	backgroundColor3: Color3?,
	backgroundTransparency: number?,
	scaleType: Enum.ScaleType?,
	resampleMode: Enum.ResamplerMode?,
	tags: string?,
}

type GuiObjectStyles = {
	backgroundColor3: Color3?,
	backgroundTransparency: number?,
}

type CodeSettings = {
	showLineNumbers: boolean?,
	showCopyButton: boolean?,
}

export type MarkdownRendererPropsType = {
	textStyles: TextStyles_Public?,
	codeStyles: CodeStyles_Public?,
	codeBackgroundStyles: GuiObjectStyles?,
	codeSettings: CodeSettings?,
	linkStyles: LinkStyles?,
	headerStyles: { TextStyles_Public }?,
	imageStyles: ImageStyles?,
}

export type LinkStyles = {
	linkColor: string?,
}

export type TableCellPadding = {
	x: number,
	y: number,
	text: number,
}

export type Context = {
	textStyles: TextStyles,
	codeStyles: CodeStyles,
	codeBackgroundStyles: GuiObjectStyles?,
	codeSettings: CodeSettings?,
	linkStyles: LinkStyles,
	headerStyles: { TextStyles },
	imageStyles: ImageStyles,
	isInline: boolean,
	linkCallback: LinkCallbackType,
	colorScheme: TokenColors?,
	tableColumnWidths: { number }?,
	tableCellPadding: TableCellPadding?,
	tableRowCount: number?,
	renderers: RenderersType?,
	processChildren: (node: Node, context: Context) -> { React.ReactElement } | { InlineElement },
	-- Set when the viewer lays out inline content with RecycledInlineLayout; renderers build its
	-- Elements with this instead of the old InlineLayout's.
	recycledInlineLayout: RecycledInlineLayout?,
}

-- Hack to have nicer types on mergeContexts. There is a hope user defined type functions will allow to ditch this.
export type PartialContext = {
	textStyles: TextStyles?,
	codeStyles: CodeStyles?,
	codeBackgroundStyles: GuiObjectStyles?,
	codeSettings: CodeSettings?,
	headerStyles: { TextStyles }?,
	imageStyles: ImageStyles?,
	isInline: boolean?,
	linkCallback: LinkCallbackType?,
	colorScheme: TokenColors?,
	tableColumnWidths: { number }?,
	tableCellPadding: TableCellPadding?,
	tableRowCount: number?,
	processChildren: ((node: Node, context: Context) -> { React.ReactElement } | { InlineElement })?,
}

export type RenderResult = React.ReactElement | { React.ReactElement } | InlineElement | { InlineElement } | nil
export type RendererFunction = (Node, context: Context) -> RenderResult

export type RenderersType = {
	["ROOT"]: RendererFunction,
	["HEADING"]: RendererFunction,
	["PARAGRAPH"]: RendererFunction,
	["CODE_BLOCK"]: RendererFunction,
	["STYLED_TEXT"]: RendererFunction,
	["TEXT"]: RendererFunction,
	["LINK"]: RendererFunction,
	["LIST"]: RendererFunction,
	["LIST_ITEM"]: RendererFunction,
	["DIVIDER"]: RendererFunction,
	["QUOTE"]: RendererFunction,
	["TABLE"]: RendererFunction?,
	["TABLE_ROW"]: RendererFunction?,
	["TABLE_HEADER"]: RendererFunction?,
	["TABLE_CELL"]: RendererFunction?,
	["ACTION"]: RendererFunction?,
	["IMAGE"]: RendererFunction,
	["TAG"]: RendererFunction,
	["BREAK"]: RendererFunction,
	["LINE_BREAK"]: RendererFunction,
}

export type AdditionalFeatureRenderersType = {
	[string]: RendererFunction,
}

return {}
