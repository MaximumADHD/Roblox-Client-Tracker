local Foundation = script:FindFirstAncestor("Foundation")

local DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)
type DataSliderAccessoryPlacement = DataSliderAccessoryPlacement.DataSliderAccessoryPlacement

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

export type DataSliderAccessoryPosition = "Leading" | "Trailing"

type DataSliderAccessoryVariantProps = {
	container: { tag: string },
	text: { tag: string },
}

local function variantsFactory(_tokens: Tokens)
	local common = {
		container = { tag = "row align-y-center" },
		text = { tag = "text-label-medium content-default" },
	}

	-- Bottom and Top accessories split their row and truncate text that does
	-- not fit. Sides accessories hug their content.
	local rowAccessory: VariantProps = {
		container = { tag = "fill auto-y" },
		text = { tag = "size-full-0 auto-y text-truncate-end" },
	}
	local placements: { [DataSliderAccessoryPlacement]: VariantProps } = {
		[DataSliderAccessoryPlacement.Bottom] = rowAccessory,
		[DataSliderAccessoryPlacement.Top] = rowAccessory,
		[DataSliderAccessoryPlacement.Sides] = {
			container = { tag = "auto-xy" },
			text = { tag = "auto-xy" },
		},
	}

	local trackEnds: { [DataSliderAccessoryPosition]: VariantProps } = {
		Leading = {
			container = { tag = "align-x-left" },
			text = { tag = "text-align-x-left" },
		},
		Trailing = {
			container = { tag = "align-x-right" },
			text = { tag = "text-align-x-right" },
		},
	}

	return { common = common, placements = placements, trackEnds = trackEnds }
end

return function(
	tokens: Tokens,
	placement: DataSliderAccessoryPlacement,
	position: DataSliderAccessoryPosition
): DataSliderAccessoryVariantProps
	local props = VariantsContext.useVariants("DataSliderAccessory", variantsFactory, tokens)
	return composeStyleVariant(props.common, props.placements[placement], props.trackEnds[position])
end
