local Foundation = script:FindFirstAncestor("Foundation")

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local Types = require(Foundation.Components.Types)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

type PaneItemVariantProps = {
	container: { padding: Types.PaddingTable, tag: string },
	text: { tag: string },
}

local function depthIndents(tokens: Tokens): { number }
	return {
		tokens.Size.Size_300,
		tokens.Size.Size_800,
		tokens.Size.Size_1300,
	}
end

local function variantsFactory(tokens: Tokens)
	local function indent(offset: number): VariantProps
		return {
			container = {
				padding = {
					left = UDim.new(0, offset),
					right = UDim.new(0, tokens.Size.Size_300),
				},
			},
		}
	end

	local common = {
		container = {
			tag = "row align-y-center gap-small size-full-1000 radius-medium clip",
		},
		text = {
			tag = "fill auto-y text-body-medium text-align-x-left text-truncate-end",
		},
	}

	local indentOffsets = depthIndents(tokens)
	local depths: { [number]: VariantProps } = {}
	for index, offset in indentOffsets do
		depths[index - 1] = indent(offset)
	end

	local active: { [boolean]: VariantProps } = {
		-- [isActive]
		[false] = {
			text = { tag = "content-default" },
		},
		[true] = {
			container = { tag = "bg-shift-200" },
			text = { tag = "content-emphasis" },
		},
	}

	return { common = common, depths = depths, active = active }
end

return function(tokens: Tokens, depth: number, isActive: boolean): PaneItemVariantProps
	local props = VariantsContext.useVariants("NavigationRailPaneItem", variantsFactory, tokens)
	local maxDepth = #depthIndents(tokens) - 1
	return composeStyleVariant(props.common, props.depths[math.clamp(depth, 0, maxDepth)], props.active[isActive])
end
