local Foundation = script:FindFirstAncestor("Foundation")

local CardDensity = require(Foundation.Enums.CardDensity)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)
local CardHeight = require(Foundation.Enums.CardHeight)
local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)
local CardVariant = require(Foundation.Enums.CardVariant)

local cardMediaLayout = require(script.Parent.cardMediaLayout)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local Tokens = require(Foundation.Providers.Style.Tokens)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

type CardDensity = CardDensity.CardDensity
type CardHeaderSize = CardHeaderSize.CardHeaderSize
type CardHeight = CardHeight.CardHeight
type CardMediaPlacement = CardMediaPlacement.CardMediaPlacement
type CardVariant = CardVariant.CardVariant
type Tokens = Tokens.Tokens

export type CardVariantProps = {
	container: { tag: string },
	body: { tag: string },
	content: { tag: string },
	children: { tag: string },
	actions: { tag: string },
	media: { tag: string },
}

type MediaByPlacement = { [CardMediaPlacement]: VariantProps }

local function variantsFactory(_tokens: Tokens)
	local common = {
		container = { tag = "clip" },
		content = { tag = "col auto-y" },
		children = { tag = "col gap-large size-full-0 auto-y" },
		actions = { tag = "row gap-small auto-xy" },
	}

	local densities: { [CardDensity]: VariantProps } = {
		[CardDensity.Compact] = {
			container = { tag = "radius-medium" },
			content = { tag = "padding-medium" },
			actionsPadding = { tag = "padding-medium" },
		},
		[CardDensity.Default] = {
			container = { tag = "radius-large" },
			content = { tag = "padding-large" },
			actionsPadding = { tag = "padding-large" },
		},
		[CardDensity.Comfortable] = {
			container = { tag = "radius-large" },
			content = { tag = "padding-xlarge" },
			actionsPadding = { tag = "padding-xlarge" },
		},
	}

	local headerSizes: { [CardHeaderSize]: VariantProps } = {
		[CardHeaderSize.XXSmall] = {
			content = { tag = "gap-medium" },
		},
		[CardHeaderSize.XSmall] = {
			content = { tag = "gap-medium" },
		},
		[CardHeaderSize.Small] = {
			content = { tag = "gap-medium" },
		},
		[CardHeaderSize.Medium] = {
			content = { tag = "gap-large" },
		},
		[CardHeaderSize.Large] = {
			content = { tag = "gap-large" },
		},
	}

	local variants: { [CardVariant]: VariantProps } = {
		[CardVariant.Standard] = {
			container = { tag = "stroke-standard stroke-default" },
		},
		[CardVariant.Emphasis] = {
			container = { tag = "bg-shift-200" },
		},
	}

	local heights: { [CardHeight]: VariantProps } = {
		[CardHeight.Fit] = {
			container = { tag = "size-full-0 auto-y" },
			body = { tag = "size-full-0 auto-y" },
		},
		[CardHeight.Fill] = {
			container = { tag = "fill self-stretch size-full-0" },
			body = { tag = "size-full" },
		},
	}

	local rowBody: VariantProps = {
		body = { tag = "row" },
		content = { tag = "fill" },
	}
	local columnBody: VariantProps = {
		body = { tag = "col" },
		content = { tag = "size-full-0" },
	}
	local bodyByPlacement: MediaByPlacement = {
		[CardMediaPlacement.Start] = rowBody,
		[CardMediaPlacement.End] = rowBody,
		[CardMediaPlacement.Bottom] = columnBody,
		[CardMediaPlacement.Background] = columnBody,
	}

	local function buildMediaByPlacement(
		density: CardDensity,
		startTag: string,
		endTag: string,
		bottomTag: string
	): MediaByPlacement
		return {
			[CardMediaPlacement.Start] = { media = { tag = startTag } },
			[CardMediaPlacement.End] = { media = { tag = endTag } },
			[CardMediaPlacement.Bottom] = { media = { tag = bottomTag } },
			[CardMediaPlacement.Background] = { media = { tag = `size-full {densities[density].container.tag}` } },
		}
	end

	local mediaByDensity: { [CardDensity]: MediaByPlacement } = {
		[CardDensity.Compact] = buildMediaByPlacement(
			CardDensity.Compact,
			"radius-left-medium",
			"radius-right-medium",
			"radius-bottom-medium"
		),
		[CardDensity.Default] = buildMediaByPlacement(
			CardDensity.Default,
			"radius-left-large",
			"radius-right-large",
			"radius-bottom-large"
		),
		[CardDensity.Comfortable] = buildMediaByPlacement(
			CardDensity.Comfortable,
			"radius-left-large",
			"radius-right-large",
			"radius-bottom-large"
		),
	}

	return {
		common = common,
		densities = densities,
		headerSizes = headerSizes,
		variants = variants,
		heights = heights,
		bodyByPlacement = bodyByPlacement,
		mediaByDensity = mediaByDensity,
	}
end

local function useCardVariants(
	tokens: Tokens,
	variant: CardVariant,
	density: CardDensity,
	headerSize: CardHeaderSize,
	height: CardHeight,
	media: cardMediaLayout.ResolvedMedia?,
	actionsAreInline: boolean
): CardVariantProps
	local props = VariantsContext.useVariants("Card", variantsFactory, tokens)
	local densityProps = props.densities[density]
	-- No media uses the column body. Bottom and Background share it.
	local mediaPlacement: CardMediaPlacement = if media then media.placement else CardMediaPlacement.Bottom
	local composed = composeStyleVariant(
		props.common,
		densityProps,
		props.headerSizes[headerSize],
		props.variants[variant],
		props.heights[height],
		props.bodyByPlacement[mediaPlacement],
		props.mediaByDensity[density][mediaPlacement]
	)

	if not actionsAreInline then
		composed = composeStyleVariant(composed, {
			actions = densityProps.actionsPadding,
		})
	end

	return composed :: CardVariantProps
end

return useCardVariants
