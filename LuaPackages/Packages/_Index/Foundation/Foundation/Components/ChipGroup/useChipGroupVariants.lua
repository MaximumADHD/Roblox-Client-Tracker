local Foundation = script:FindFirstAncestor("Foundation")

local ChipSize = require(Foundation.Enums.ChipSize)

local ChipGroupVariant = require(Foundation.Enums.ChipGroupVariant)
type ChipGroupVariant = ChipGroupVariant.ChipGroupVariant

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

type ChipGroupSize = typeof(ChipSize.Small) | typeof(ChipSize.Medium)

type ChipGroupVariantConfig = {
	isWrapped: boolean,
}

export type ChipGroupVariants = {
	isWrapped: boolean,
	gap: number,
}

local function variantsFactory(tokens: Tokens)
	local gap: { [ChipGroupSize]: number } = {
		[ChipSize.Small] = tokens.Padding.XSmall,
		[ChipSize.Medium] = tokens.Padding.Small,
	}

	local variants: { [ChipGroupVariant]: ChipGroupVariantConfig } = {
		[ChipGroupVariant.Row] = {
			isWrapped = false,
		},
		[ChipGroupVariant.Wrap] = {
			isWrapped = true,
		},
	}

	return {
		gap = gap,
		variants = variants,
	}
end

return function(tokens: Tokens, variant: ChipGroupVariant, size: ChipGroupSize): ChipGroupVariants
	local props = VariantsContext.useVariants("ChipGroup", variantsFactory, tokens)
	local config = props.variants[variant]
	return {
		isWrapped = config.isWrapped,
		gap = props.gap[size],
	}
end
