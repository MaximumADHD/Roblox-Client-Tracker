local Foundation = script:FindFirstAncestor("Foundation")

local ChipSize = require(Foundation.Enums.ChipSize)
type ChipSize = ChipSize.ChipSize

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

type Style = "Circular" | "Default"
type Position = "Leading" | "Trailing"

local function variantsFactory(tokens: Tokens)
	local accessorySize: { [Style]: { [ChipSize]: UDim2 } } = {
		["Default"] = {
			[ChipSize.Small :: ChipSize] = UDim2.fromOffset(tokens.Size.Size_300, tokens.Size.Size_300),
			[ChipSize.Medium] = UDim2.fromOffset(tokens.Size.Size_400, tokens.Size.Size_400),
			[ChipSize.Large] = UDim2.fromOffset(tokens.Size.Size_500, tokens.Size.Size_500),
		},
		["Circular"] = {
			[ChipSize.Small :: ChipSize] = UDim2.fromOffset(tokens.Size.Size_400, tokens.Size.Size_400),
			[ChipSize.Medium] = UDim2.fromOffset(tokens.Size.Size_500, tokens.Size.Size_500),
			[ChipSize.Large] = UDim2.fromOffset(tokens.Size.Size_600, tokens.Size.Size_600),
		},
	}

	local accessorySpacing: { [Style]: { [ChipSize]: UDim } } = {
		["Circular"] = {
			[ChipSize.Small :: ChipSize] = UDim.new(0, tokens.Size.Size_150),
			[ChipSize.Medium] = UDim.new(0, tokens.Size.Size_200),
			[ChipSize.Large] = UDim.new(0, tokens.Size.Size_250),
		},
		["Default"] = {
			[ChipSize.Small :: ChipSize] = UDim.new(0, tokens.Padding.Small),
			[ChipSize.Medium] = UDim.new(0, tokens.Padding.Medium),
			[ChipSize.Large] = UDim.new(0, tokens.Padding.Medium),
		},
	}

	local iconOnlySpacing: { [Style]: { [ChipSize]: UDim } } = {
		["Default"] = {
			[ChipSize.Small :: ChipSize] = UDim.new(0, tokens.Size.Size_150),
			[ChipSize.Medium] = UDim.new(0, tokens.Size.Size_200),
			[ChipSize.Large] = UDim.new(0, tokens.Size.Size_250),
		},
		["Circular"] = {
			[ChipSize.Small :: ChipSize] = UDim.new(0, tokens.Padding.XSmall),
			[ChipSize.Medium] = UDim.new(0, tokens.Size.Size_150),
			[ChipSize.Large] = UDim.new(0, tokens.Padding.Small),
		},
	}

	local textSpacing: { [Position]: { [ChipSize]: UDim } } = {
		["Leading"] = {
			[ChipSize.Small :: ChipSize] = UDim.new(0, tokens.Padding.XSmall),
			[ChipSize.Medium] = UDim.new(0, tokens.Size.Size_150),
			[ChipSize.Large] = UDim.new(0, tokens.Padding.Small),
		},
		["Trailing"] = {
			[ChipSize.Small :: ChipSize] = UDim.new(0, tokens.Size.Size_150),
			[ChipSize.Medium] = UDim.new(0, tokens.Padding.Small),
			[ChipSize.Large] = UDim.new(0, tokens.Size.Size_250),
		},
	}

	local reactionGap: { [ChipSize]: UDim } = {
		[ChipSize.Small :: ChipSize] = UDim.new(0, tokens.Size.Size_0),
		[ChipSize.Medium] = UDim.new(0, tokens.Size.Size_100),
		[ChipSize.Large] = UDim.new(0, tokens.Size.Size_100),
	}

	return {
		textSpacing = textSpacing,
		accessorySpacing = accessorySpacing,
		accessorySize = accessorySize,
		iconOnlySpacing = iconOnlySpacing,
		reactionGap = reactionGap,
	}
end

return function(tokens: Tokens, size: ChipSize, isLeading: boolean, isCircular: boolean, isIconOnly: boolean?)
	local props = VariantsContext.useVariants("ChipAccessory", variantsFactory, tokens)

	local style: Style = if isCircular then "Circular" else "Default"
	local position: Position = if isLeading then "Leading" else "Trailing"

	return composeStyleVariant({
		accessory = {
			Size = props.accessorySize[style][size],
			padding = if isIconOnly
				then {
					left = props.iconOnlySpacing[style][size],
					right = props.iconOnlySpacing[style][size],
				}
				else if isLeading
					then {
						left = props.accessorySpacing[style][size],
						right = props.textSpacing[position][size],
					}
					else {
						left = props.textSpacing[position][size],
						right = props.accessorySpacing[style][size],
					},
		},
		reactions = {
			gap = props.reactionGap[size],
		},
	})
end
