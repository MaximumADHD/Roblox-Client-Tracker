local Foundation = script:FindFirstAncestor("Foundation")

local IconSize = require(Foundation.Enums.IconSize)
type IconSize = IconSize.IconSize
local IdentityIndicatorSize = require(Foundation.Enums.IdentityIndicatorSize)
type IdentityIndicatorSize = IdentityIndicatorSize.IdentityIndicatorSize

local Types = require(Foundation.Components.Types)
type ColorStyleValue = Types.ColorStyleValue
type PaddingTable = Types.PaddingTable

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

export type IdentityIndicatorVariantProps = {
	container: {
		tag: string,
		padding: PaddingTable,
	},
	icon: {
		size: IconSize,
		style: ColorStyleValue,
	},
}

local function variantsFactory(tokens: Tokens)
	local common = {
		container = { tag = "row align-y-center auto-xy" },
		icon = { style = tokens.Color.Content.Emphasis },
	}

	local sizes: { [IdentityIndicatorSize]: VariantProps } = {
		[IdentityIndicatorSize.Small] = {
			container = { padding = { left = UDim.new(0, tokens.Stroke.Standard) } },
			icon = { size = IconSize.XSmall },
		},
		[IdentityIndicatorSize.Medium] = {
			container = { padding = { left = UDim.new(0, tokens.Stroke.Standard) } },
			icon = { size = IconSize.Small },
		},
		[IdentityIndicatorSize.Large] = {
			container = { padding = { left = UDim.new(0, tokens.Size.Size_50) } },
			icon = { size = IconSize.Medium },
		},
		[IdentityIndicatorSize.XLarge] = {
			container = { padding = { left = UDim.new(0, tokens.Size.Size_50) } },
			icon = { size = IconSize.Large },
		},
		[IdentityIndicatorSize.XXLarge] = {
			container = { padding = { left = UDim.new(0, tokens.Size.Size_50) } },
			icon = { size = IconSize.XLarge },
		},
	}

	return {
		common = common,
		sizes = sizes,
	}
end

return function(tokens: Tokens, size: IdentityIndicatorSize): IdentityIndicatorVariantProps
	local props = VariantsContext.useVariants("IdentityIndicator", variantsFactory, tokens)

	return composeStyleVariant(props.common, props.sizes[size])
end
