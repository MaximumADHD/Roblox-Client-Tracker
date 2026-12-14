local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent
local Dash = require(Packages.Dash)

local ColorNamespace = require(Foundation.Enums.ColorNamespace)
type ColorNamespace = ColorNamespace.ColorNamespace

local InputSize = require(Foundation.Enums.InputSize)
type InputSize = InputSize.InputSize

local Types = require(Foundation.Components.Types)
type ColorStyleValue = Types.ColorStyleValue
type StateLayer = Types.StateLayer

local IconSize = require(Foundation.Enums.IconSize)
type IconSize = IconSize.IconSize

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
type ActionAffordanceVariant = ActionAffordanceVariant.ActionAffordanceVariant

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local Constants = require(Foundation.Constants)
local getSharedVariants = require(Foundation.Components.Button.getSharedVariants)

type ActionAffordanceVariantProps = {
	container: {
		tag: string,
		size: UDim2?,
		radius: number,
		padding: UDim?,
		stateLayer: StateLayer?,
	},
	content: {
		style: ColorStyleValue,
		iconSize: IconSize,
	},
}

local variantsMap = function(tokens: Tokens)
	local common = {
		container = {
			tag = "row align-x-center align-y-center auto-xy clip",
		},
	}

	local sharedVariants = getSharedVariants(tokens)

	local function squareSize(inputSize: InputSize): UDim2
		local height = sharedVariants.sizes[inputSize].container.height
		return UDim2.fromOffset(height, height)
	end

	local sizes: { [boolean]: { [InputSize]: VariantProps } } = {
		[true] = {
			[InputSize.XSmall] = {
				container = {
					size = squareSize(InputSize.XSmall),
					padding = UDim.new(0, tokens.Size.Size_100),
				},
				content = {
					iconSize = IconSize.Small,
				},
			},
			[InputSize.Small] = {
				container = {
					size = squareSize(InputSize.Small),
					padding = UDim.new(0, tokens.Size.Size_150),
				},
				content = {
					iconSize = IconSize.Medium,
				},
			},
			[InputSize.Medium] = {
				container = {
					size = squareSize(InputSize.Medium),
					padding = UDim.new(0, tokens.Size.Size_200),
				},
				content = {
					iconSize = IconSize.Large,
				},
			},
		},
		[false] = {
			[InputSize.XSmall] = { content = { iconSize = IconSize.XSmall } },
			[InputSize.Small] = { content = { iconSize = IconSize.Small } },
			[InputSize.Medium] = { content = { iconSize = IconSize.Large } },
		},
	}

	local types: { [ActionAffordanceVariant]: { [ColorNamespace]: VariantProps } } = {
		[ActionAffordanceVariant.OverMedia] = Dash.map(ColorNamespace, function()
			return {
				container = { tag = "bg-over-media-0" },
				content = { style = tokens.Color.Content.Emphasis },
			}
		end),
	}

	local utility = Dash.map(ColorNamespace, function(colorNamespace: ColorNamespace)
		return {
			container = {
				stateLayer = {
					mode = Constants.COLOR_NAMESPACE_TO_STATE_LAYER_MODE[false][colorNamespace],
				},
			},
			content = { style = tokens[colorNamespace].Content.Emphasis },
		}
	end)
	types[ActionAffordanceVariant.Utility] = utility
	types[ActionAffordanceVariant.UtilityCompact] = utility

	local padding: { [boolean]: VariantProps } = {
		[true] = { container = { radius = tokens.Radius.Medium } },
		[false] = { container = { radius = tokens.Radius.XSmall } },
	}

	local circular: { [boolean]: VariantProps } = {
		[true] = { container = { radius = tokens.Radius.Circle } },
		[false] = {},
	}

	return {
		common = common,
		types = types,
		sizes = sizes,
		padding = padding,
		circular = circular,
	}
end

return function(
	tokens: Tokens,
	size: InputSize,
	variant: ActionAffordanceVariant,
	colorNamespace: ColorNamespace?,
	isCircular: boolean
): ActionAffordanceVariantProps
	local variants = VariantsContext.useVariants("ActionAffordance", variantsMap, tokens)
	local isOverMedia = variant == ActionAffordanceVariant.OverMedia
	local isPadded = variant ~= ActionAffordanceVariant.UtilityCompact

	return composeStyleVariant(
		variants.common,
		variants.types[variant][colorNamespace or ColorNamespace.Color],
		variants.sizes[isPadded][size],
		variants.padding[isPadded],
		variants.circular[isOverMedia or isCircular]
	)
end
