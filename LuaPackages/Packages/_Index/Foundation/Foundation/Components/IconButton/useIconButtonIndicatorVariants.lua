local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent
local Dash = require(Packages.Dash)

local IconButtonIndicatorType = require(Foundation.Enums.IconButtonIndicatorType)
type IconButtonIndicatorType = IconButtonIndicatorType.IconButtonIndicatorType

local InputSize = require(Foundation.Enums.InputSize)
type InputSize = InputSize.InputSize

local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
type StatusIndicatorSize = StatusIndicatorSize.StatusIndicatorSize

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

type IconButtonIndicatorVariantProps = {
	size: StatusIndicatorSize,
	-- Distance of the indicator's center from the button's center along each axis.
	offset: number,
	-- 1 places the indicator below the button's center, -1 above it.
	verticalDirection: number,
}

type Layer = {
	size: StatusIndicatorSize?,
	offset: number?,
	verticalDirection: number?,
}

type BySize = { [InputSize]: Layer }

-- A dot offset for each indicator type, and a count offset.
type Offsets = {
	dots: { [IconButtonIndicatorType]: BySize }?,
	count: BySize?,
}

-- Placement against one button shape, with the offsets that replace it over media.
type Shape = {
	offsets: Offsets,
	overMediaOffsets: Offsets,
}

local variantsMap = function(tokens: Tokens)
	local function buildOffset(pixels: number): Layer
		return { offset = pixels * tokens.Config.UI.Scale }
	end

	-- Unscaled pixel offsets from the IconButtonIndicator spec.
	local function buildOffsets(xSmall: number, small: number, medium: number, large: number): BySize
		return {
			[InputSize.XSmall] = buildOffset(xSmall),
			[InputSize.Small] = buildOffset(small),
			[InputSize.Medium] = buildOffset(medium),
			[InputSize.Large] = buildOffset(large),
		}
	end

	local function buildCountOffsets(medium: number, large: number): BySize
		return {
			[InputSize.Medium] = buildOffset(medium),
			[InputSize.Large] = buildOffset(large),
		}
	end

	local function buildDots(activity: BySize, status: BySize): { [IconButtonIndicatorType]: BySize }
		return {
			[IconButtonIndicatorType.Activity] = activity,
			[IconButtonIndicatorType.Status] = status,
		}
	end

	local types: { [IconButtonIndicatorType]: Layer } = {
		[IconButtonIndicatorType.Activity] = { verticalDirection = -1 },
		[IconButtonIndicatorType.Status] = { verticalDirection = 1 },
	}

	local smallActivity: Layer = { size = StatusIndicatorSize.Small }
	local smallStatus: Layer = { size = StatusIndicatorSize.XXSmall }
	local sizes: { [IconButtonIndicatorType]: BySize } = {
		[IconButtonIndicatorType.Activity] = {
			[InputSize.XSmall] = { size = StatusIndicatorSize.XSmall },
			[InputSize.Small] = smallActivity,
			[InputSize.Medium] = smallActivity,
			[InputSize.Large] = smallActivity,
		},
		[IconButtonIndicatorType.Status] = {
			[InputSize.XSmall] = smallStatus,
			[InputSize.Small] = smallStatus,
			[InputSize.Medium] = smallStatus,
			[InputSize.Large] = { size = StatusIndicatorSize.XSmall },
		},
	}

	local utility: Shape = {
		offsets = {
			dots = buildDots(buildOffsets(7, 9, 10, 11), buildOffsets(6, 8, 10, 11)),
			count = buildCountOffsets(12, 16),
		},
		overMediaOffsets = { count = buildCountOffsets(12, 12) },
	}
	local rounded: Shape = {
		offsets = {
			dots = buildDots(buildOffsets(10, 13, 17, 21), buildOffsets(10, 14, 18, 21)),
			count = buildCountOffsets(16, 20),
		},
		-- Over media there is no mask to separate a dot from a rounded corner, so design tucks it inside the
		-- backplate instead: its outer edges sit half the padding in from the button's edges.
		overMediaOffsets = {
			dots = buildDots(buildOffsets(6, 8, 11, 14), buildOffsets(7, 10, 13, 15)),
		},
	}
	local circular: Shape = {
		offsets = {
			dots = buildDots(buildOffsets(9, 12, 15, 17), buildOffsets(8, 11, 14, 16)),
			count = buildCountOffsets(15, 18),
		},
		overMediaOffsets = {},
	}

	return {
		types = types,
		sizes = sizes,
		utility = utility,
		rounded = rounded,
		circular = circular,
	}
end

return function(
	tokens: Tokens,
	buttonSize: InputSize,
	hasBackplate: boolean,
	isCircular: boolean,
	indicatorType: IconButtonIndicatorType,
	isNumeric: boolean,
	isOverMedia: boolean
): IconButtonIndicatorVariantProps
	local variants = VariantsContext.useVariants("IconButtonIndicator", variantsMap, tokens)
	local shape: Shape = if not hasBackplate
		then variants.utility
		elseif isCircular then variants.circular
		else variants.rounded

	local function getOffset(offsets: Offsets): Layer
		local bySize = if isNumeric then offsets.count elseif offsets.dots then offsets.dots[indicatorType] else nil
		return if bySize then bySize[buttonSize] else {}
	end

	return Dash.join(
		variants.types[indicatorType],
		variants.sizes[indicatorType][buttonSize],
		getOffset(shape.offsets),
		if isOverMedia then getOffset(shape.overMediaOffsets) else {}
	)
end
