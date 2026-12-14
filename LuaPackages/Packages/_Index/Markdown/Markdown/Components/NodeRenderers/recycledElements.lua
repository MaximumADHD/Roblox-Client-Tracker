-- RecycledInlineLayout Elements for the inline renderers, built with the module on the context
-- (context.recycledInlineLayout) so this file never requires it.
local Root = script:FindFirstAncestor("Markdown")
local Packages = Root.Parent

local MarkdownCore = require(Packages.MarkdownCore)

local Types = require(Root.Types)
local processSoftBreaks = require(Root.Utils.processSoftBreaks)

local InlineEngineTag = MarkdownCore.Enums.InlineEngineTag

local DEFAULT_FONT = Font.fromEnum(Enum.Font.BuilderSans)
-- RichText has no property for strikethrough or underline, so they stay tags. Underline is last, so
-- it wraps the others, as getBaseTextElementEngineTags orders it.
local STRIKE = table.freeze({ name = InlineEngineTag.STRIKE })
local UNDERLINE = table.freeze({ name = InlineEngineTag.UNDERLINE })
local STRIKE_TAGS = table.freeze({ STRIKE })
local UNDERLINE_TAGS = table.freeze({ UNDERLINE })
local STRIKE_UNDERLINE_TAGS = table.freeze({ STRIKE, UNDERLINE })

local function engineTags(textStyles: Types.TextStyles): { any }?
	if textStyles.strike and textStyles.underline then
		return STRIKE_UNDERLINE_TAGS
	elseif textStyles.strike then
		return STRIKE_TAGS
	elseif textStyles.underline then
		return UNDERLINE_TAGS
	end
	return nil
end

-- Bold and italic are the font's weight and style rather than RichText tags, so text measures as
-- plain text and adjacent runs can share a label.
local function styledFont(font: Font?, textStyles: Types.TextStyles): Font
	local base = font or DEFAULT_FONT
	return Font.new(
		base.Family,
		if textStyles.bold then Enum.FontWeight.Bold else base.Weight,
		if textStyles.italic then Enum.FontStyle.Italic else base.Style
	)
end

local function text(
	recycled: Types.RecycledInlineLayout,
	node: Types.Node,
	textStyles: Types.TextStyles,
	font: Font?,
	color: Color3?
): Types.RecycledInlineElement
	local props: { [string]: any } = {
		Text = processSoftBreaks(node.text :: string),
		fontStyle = { Font = styledFont(font, textStyles), FontSize = textStyles.textSize },
		textStyle = { Color3 = color, Transparency = textStyles.transparency },
	}
	if textStyles.selectable then
		return recycled.SelectableText(props)
	end
	props.EngineTags = engineTags(textStyles)
	return recycled.Text(props)
end

local function link(
	recycled: Types.RecycledInlineLayout,
	children: { any },
	onActivated: () -> ()
): Types.RecycledInlineElement
	local elements = {}
	for _, child in children do
		if recycled.isElement(child) and child ~= recycled.HardBreak then
			table.insert(elements, child)
		end
	end
	return recycled.Link({ onActivated = onActivated }, elements)
end

local warnedAboutTags = false

-- Images are sized in pixels; a scale in imageStyles.size is ignored, as the old layout ignored it
-- when measuring.
local function image(
	recycled: Types.RecycledInlineLayout,
	url: string?,
	width: number,
	height: number,
	imageStyles: { [string]: any }
): Types.RecycledInlineElement
	if imageStyles.tags ~= nil and not warnedAboutTags then
		warnedAboutTags = true
		warn("MarkdownViewer: imageStyles.tags isn't supported with RecycledInlineLayout and is ignored")
	end
	return recycled.Image({
		Image = url,
		Width = width,
		Height = height,
		ImageTransparency = imageStyles.transparency,
		BackgroundColor3 = imageStyles.backgroundColor3,
		BackgroundTransparency = imageStyles.backgroundTransparency,
		ScaleType = imageStyles.scaleType,
		ResampleMode = imageStyles.resampleMode,
	})
end

return {
	text = text,
	link = link,
	image = image,
}
