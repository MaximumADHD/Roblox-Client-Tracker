--!strict
-- Measuring, splitting, trimming and the Instance Bindings shared by the text Leaves.
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local React = require(Packages.React)

local RichText = require(Root.Utils.RichText)
local SplitText = require(Root.Utils.SplitText)
local Types = require(Root.Types)
local getFontFace = require(Root.Utils.getFontFace)

local DEFAULT_FONT_SIZE = 16

local function fontSizeOf(props: Types.Props): number
	return if props.fontStyle and props.fontStyle.FontSize then props.fontStyle.FontSize else DEFAULT_FONT_SIZE
end

-- Tagged text is measured as the RichText it renders as, so bold or italic runs wrap correctly.
local function measureString(props: Types.Props, text: string, context: Types.MeasureContext): Vector2
	local font, size = getFontFace(props.fontStyle), fontSizeOf(props)
	if RichText.hasTags(props.EngineTags) then
		return context.measureText(RichText.format(text, props.EngineTags), font, size, true)
	end
	return context.measureText(text, font, size)
end

local function measure(props: Types.Props, context: Types.MeasureContext): Vector2
	return measureString(props, props.Text or "", context)
end

-- Foundation.Text pads a label top and bottom by its line height's extra space,
-- FontSize * (LineHeight - 1) / 2: its fontStyle's, or the BodyLarge default style's when that has
-- no LineHeight. A label is that much taller than its text, as on the old InlineLayout.
local function foundationTextPadding(fontStyle: any, tokens: any): number
	local style = if fontStyle
			and fontStyle.FontSize
			and fontStyle.LineHeight
		then fontStyle
		else tokens and tokens.Typography and tokens.Typography.BodyLarge
	if style == nil or style.FontSize == nil or style.LineHeight == nil then
		return 0
	end
	return style.FontSize * (style.LineHeight - 1) / 2
end

-- For Leaves shown with Foundation.Text, which must measure exactly what the label takes up. The
-- label fills its frame with its text centered, so this sets its height.
local function withFoundationPadding(size: Vector2, fontStyle: any, context: Types.MeasureContext): Vector2
	return size + Vector2.new(0, 2 * foundationTextPadding(fontStyle, context.tokens))
end

local function measureFoundationText(props: Types.Props, context: Types.MeasureContext): Vector2
	return withFoundationPadding(measure(props, context), props.fontStyle, context)
end

local function withText(props: Types.Props, text: string): Types.Props
	local next = table.clone(props)
	next.Text = text
	return next
end

local function split(
	props: Types.Props,
	availableWidth: number,
	force: boolean,
	context: Types.MeasureContext
): (Types.Props, Types.Props?)
	local splitBy = if force then SplitText.SplitBy.Symbol else props.SplitBy or SplitText.SplitBy.Word
	-- Splits the plain text; every Fragment is wrapped in the same tags.
	local head, tail = SplitText.split(splitBy, function(text)
		return measureString(props, text, context).X
	end, props.Text or "", availableWidth)
	if tail == nil then
		return props, nil
	end
	return withText(props, head), withText(props, tail)
end

local function trimStart(props: Types.Props): Types.Props?
	local text = props.Text or ""
	local trimmed = string.gsub(text, "^%s+", "")
	if trimmed == "" then
		return nil
	end
	return if trimmed == text then props else withText(props, trimmed)
end

local function trimEnd(props: Types.Props): Types.Props
	local text = props.Text or ""
	local trimmed = string.gsub(text, "%s+$", "")
	return if trimmed == text then props else withText(props, trimmed)
end

local DEFAULT_FONT = Font.fromEnum(Enum.Font.BuilderSans)

-- A missing color or transparency falls back to the theme's default content color, as it does
-- for Foundation.Text.
local function withDefaultColor(textStyle: any, tokens: any): any
	local default = tokens.Color.Content.Default
	return textStyle:map(function(value: any)
		return {
			Color3 = if value and value.Color3 ~= nil then value.Color3 else default.Color3,
			Transparency = if value and value.Transparency ~= nil then value.Transparency else default.Transparency,
		}
	end)
end

local function fontFaceOf(fontStyle: any): any
	return fontStyle:map(function(value: any): Font
		return getFontFace(value) or DEFAULT_FONT
	end)
end

local function fontSizeBinding(fontStyle: any): any
	return fontStyle:map(function(value: any): number
		return if value and value.FontSize then value.FontSize else DEFAULT_FONT_SIZE
	end)
end

-- Raw TextBox properties driven by the fontStyle and textStyle Bindings, so a recycled view
-- moving between fonts or colors never renders.
local function styleProps(props: any, tokens: any): { [string]: any }
	local fontStyle: any = props.fontStyle
	local textStyle = withDefaultColor(props.textStyle, tokens)
	return {
		TextColor3 = textStyle:map(function(value: any): Color3
			return value.Color3
		end),
		TextTransparency = textStyle:map(function(value: any): number
			return value.Transparency
		end),
		FontFace = fontFaceOf(fontStyle),
		TextSize = fontSizeBinding(fontStyle),
		LineHeight = fontStyle:map(function(value: any): number
			return if value and value.LineHeight then value.LineHeight else 1
		end),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
	}
end

-- Foundation.Text props from the same Bindings. Foundation reads fontStyle's fields directly, so
-- it gets a table of per-field Bindings. LineHeight stays out of it: Foundation does arithmetic
-- on LineHeight and FontSize to pad the label, which fails on Bindings and would make the label
-- taller than measured. useLineHeight sets it on the Instance instead.
local function foundationProps(props: any, tokens: any): { [string]: any }
	local fontStyle: any = props.fontStyle
	return {
		fontStyle = { Font = fontFaceOf(fontStyle), FontSize = fontSizeBinding(fontStyle) },
		textStyle = withDefaultColor(props.textStyle, tokens),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
	}
end

local function useLineHeight(fontStyle: any): { current: TextLabel? }
	local ref = React.useRef(nil :: TextLabel?)
	React.useLayoutEffect(function(): () -> ()
		local function apply(value: any)
			local label = ref.current
			if label ~= nil then
				label.LineHeight = if value and value.LineHeight then value.LineHeight else 1
			end
		end
		apply(fontStyle:getValue())
		return React.__subscribeToBinding(fontStyle, apply)
	end, { fontStyle })
	return ref
end

local function lineHeightOf(props: Types.Props): number
	return if props.fontStyle and props.fontStyle.LineHeight then props.fontStyle.LineHeight else 1
end

local function colorHex(color: Color3): string
	return string.format(
		"#%02X%02X%02X",
		math.round(color.R * 255),
		math.round(color.G * 255),
		math.round(color.B * 255)
	)
end

-- A run's text as markup inside a label styled like `base`: only the differences become tags.
-- A run's stroke as a RichText tag, for a merged label whose runs don't all share one stroke (the
-- label then has none). A <stroke> in the run's own EngineTags, inside it, wins.
local function strokeTag(strokeStyle: any, strokeThickness: number?): RichText.EngineTag?
	if strokeStyle == nil then
		return nil
	end
	local attributes: { [string]: string } = {
		thickness = tostring(strokeThickness or 1),
		transparency = tostring(strokeStyle.Transparency or 0),
	}
	if strokeStyle.Color3 ~= nil then
		attributes.color = colorHex(strokeStyle.Color3)
	end
	return { name = "stroke", attributes = attributes }
end

-- The run's text with its EngineTags and stroke, escaped: the innermost part of its markup.
local function content(text: string, tags: { RichText.EngineTag }?, stroke: RichText.EngineTag?): string
	local result = if RichText.hasTags(tags) then RichText.format(text, tags) else RichText.escape(text)
	if stroke ~= nil then
		result = `{RichText.openTag(stroke)}{result}</stroke>`
	end
	return result
end

local function markup(props: Types.Props, base: Types.Props): string
	local stroke = if base.strokeStyle == nil then strokeTag(props.strokeStyle, props.strokeThickness) else nil
	local result = content(props.Text or "", props.EngineTags, stroke)

	local font = getFontFace(props.fontStyle) or DEFAULT_FONT
	local baseFont = getFontFace(base.fontStyle) or DEFAULT_FONT
	if font.Style == Enum.FontStyle.Italic and baseFont.Style ~= Enum.FontStyle.Italic then
		result = `<i>{result}</i>`
	end

	local attributes: { [string]: string } = {}
	if font.Family ~= baseFont.Family then
		attributes.family = font.Family
	end
	if font.Weight ~= baseFont.Weight then
		attributes.weight = tostring(font.Weight.Value)
	end
	if fontSizeOf(props) ~= fontSizeOf(base) then
		attributes.size = tostring(fontSizeOf(props))
	end
	local style = props.textStyle or {}
	local baseStyle = base.textStyle or {}
	-- A run without a color takes the label's (see base).
	if style.Color3 ~= nil and style.Color3 ~= baseStyle.Color3 then
		attributes.color = colorHex(style.Color3)
	end
	local transparency = style.Transparency or 0
	if transparency ~= (baseStyle.Transparency or 0) then
		attributes.transparency = tostring(transparency)
	end
	if next(attributes) ~= nil then
		result = `{RichText.openTag({ name = "font", attributes = attributes })}{result}</font>`
	end
	return result
end

local function isItalic(props: Types.Props): boolean
	local font = getFontFace(props.fontStyle) or DEFAULT_FONT
	return font.Style == Enum.FontStyle.Italic
end

local function hasColor(props: Types.Props): boolean
	return props.textStyle ~= nil and props.textStyle.Color3 ~= nil
end

local function firstWhere(runs: { Types.Props }, predicate: (Types.Props) -> boolean): Types.Props
	for _, props in runs do
		if predicate(props) then
			return props
		end
	end
	return runs[1]
end

-- RichText can add italic but not turn it off, and can set a color but not go back to the theme's
-- default, so the label takes its font from a run that isn't italic and its color from a run
-- without one, when the row has such runs.
local function base(runs: { Types.Props }): Types.Props
	return {
		fontStyle = firstWhere(runs, function(props)
			return not isItalic(props)
		end).fontStyle,
		textStyle = firstWhere(runs, function(props)
			return not hasColor(props)
		end).textStyle,
		-- Kept only when every run shares it (see sharedOnly).
		strokeStyle = runs[1].strokeStyle,
		strokeThickness = runs[1].strokeThickness,
	}
end

-- Reactive style props merge too (see Layout/merge): one shared by every run goes on the label, and
-- any other rebuilds the label's markup, which the engine re-shapes, on every change. `label` is the
-- Leaf that shows the shared label (MergedText, which can't be required here).
local function createMerge(label: Types.LeafDefinition): Types.MergeCapability
	return {
		canMerge = function(): boolean
			return true
		end,
		labelKey = lineHeightOf,
		markup = markup,
		base = base,
		-- A label's UIStroke strokes every run, and a run's <stroke> tag inside it isn't known to
		-- override it, so a label takes a stroke only when every run has it.
		sharedOnly = { "strokeStyle", "strokeThickness" },
		label = label,
	}
end

return {
	createMerge = createMerge,
	measure = measure,
	measureFoundationText = measureFoundationText,
	withFoundationPadding = withFoundationPadding,
	split = split,
	trimStart = trimStart,
	trimEnd = trimEnd,
	styleProps = styleProps,
	foundationProps = foundationProps,
	useLineHeight = useLineHeight,
}
