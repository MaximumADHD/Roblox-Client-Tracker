local Foundation = script:FindFirstAncestor("Foundation")

local BadgeSize = require(Foundation.Enums.BadgeSize)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)
local IconSize = require(Foundation.Enums.IconSize)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local Tokens = require(Foundation.Providers.Style.Tokens)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

type BadgeSize = BadgeSize.BadgeSize
type CardHeaderSize = CardHeaderSize.CardHeaderSize
type IconSize = IconSize.IconSize
type Tokens = Tokens.Tokens

export type CardHeaderVariantProps = {
	header: { tag: string },
	headerText: { tag: string },
	badge: { tag: string, size: BadgeSize },
	eyebrow: { tag: string },
	titleRow: { tag: string, gap: number? },
	title: { tag: string },
	description: { tag: string, lineHeight: number },
	icon: { size: IconSize },
}

local function variantsFactory(tokens: Tokens)
	local common = {
		header = { tag = "row gap-small size-full-0 auto-y" },
		headerText = { tag = "col fill auto-y" },
		badge = { tag = "auto-xy" },
		eyebrow = { tag = "size-full-0 auto-y text-wrap text-align-x-left content-default" },
		titleRow = { tag = "row align-y-center size-full-0 auto-y padding-y-xxsmall" },
		title = { tag = "shrink auto-xy text-wrap text-align-x-left content-emphasis" },
		description = { tag = "size-full-0 auto-y padding-bottom-xxsmall text-wrap text-align-x-left content-default" },
	}

	local bodySmallLineHeight = tokens.Typography.BodySmall.FontSize * tokens.Typography.BodySmall.LineHeight
	local bodyMediumLineHeight = tokens.Typography.BodyMedium.FontSize * tokens.Typography.BodyMedium.LineHeight

	local headerSizes: { [CardHeaderSize]: VariantProps } = {
		[CardHeaderSize.XXSmall] = {
			badge = { tag = "padding-bottom-small", size = BadgeSize.XSmall },
			eyebrow = { tag = "text-body-small" },
			description = { tag = "text-body-small", lineHeight = bodySmallLineHeight },
			title = { tag = "text-title-medium" },
			titleRow = { tag = "gap-xsmall" },
			icon = { size = IconSize.Medium },
		},
		[CardHeaderSize.XSmall] = {
			badge = { tag = "padding-bottom-small", size = BadgeSize.XSmall },
			eyebrow = { tag = "text-body-small" },
			description = { tag = "text-body-small", lineHeight = bodySmallLineHeight },
			title = { tag = "text-title-large" },
			titleRow = { tag = "gap-xsmall" },
			icon = { size = IconSize.Medium },
		},
		[CardHeaderSize.Small] = {
			badge = { tag = "padding-bottom-medium", size = BadgeSize.Small },
			eyebrow = { tag = "text-body-medium" },
			description = { tag = "text-body-medium", lineHeight = bodyMediumLineHeight },
			title = { tag = "text-heading-small" },
			titleRow = { gap = tokens.Size.Size_150 },
			icon = { size = IconSize.Large },
		},
		[CardHeaderSize.Medium] = {
			badge = { tag = "padding-bottom-medium", size = BadgeSize.Small },
			eyebrow = { tag = "text-body-medium" },
			description = { tag = "text-body-medium", lineHeight = bodyMediumLineHeight },
			title = { tag = "text-heading-medium" },
			titleRow = { tag = "gap-small" },
			icon = { size = IconSize.Large },
		},
		[CardHeaderSize.Large] = {
			badge = { tag = "padding-bottom-medium", size = BadgeSize.Small },
			eyebrow = { tag = "text-body-medium" },
			description = { tag = "text-body-medium", lineHeight = bodyMediumLineHeight },
			title = { tag = "text-heading-large" },
			titleRow = { tag = "gap-small" },
			icon = { size = IconSize.Large },
		},
	}

	-- A single-line header has nothing for the actions to align to but that line.
	local singleLine: { [boolean]: VariantProps } = {
		[true] = {
			header = { tag = "align-y-center" },
		},
		[false] = {
			header = { tag = "align-y-top" },
		},
	}

	return {
		common = common,
		headerSizes = headerSizes,
		singleLine = singleLine,
	}
end

local function useCardHeaderVariants(
	tokens: Tokens,
	headerSize: CardHeaderSize,
	isSingleLine: boolean
): CardHeaderVariantProps
	local props = VariantsContext.useVariants("CardHeader", variantsFactory, tokens)
	return composeStyleVariant(props.common, props.headerSizes[headerSize], props.singleLine[isSingleLine])
end

return useCardHeaderVariants
