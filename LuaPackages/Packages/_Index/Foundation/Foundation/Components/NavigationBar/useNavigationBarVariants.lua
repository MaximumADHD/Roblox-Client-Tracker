local Foundation = script:FindFirstAncestor("Foundation")

local Breakpoint = require(Foundation.Enums.Breakpoint)
local BreakpointConfig = require(Foundation.Utility.Responsive.BreakpointConfig)
local Orientation = require(Foundation.Enums.Orientation)
type Orientation = Orientation.Orientation

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local Types = require(Foundation.Components.Types)
type ListLayout = Types.ListLayout

type NavigationBarVariantProps = {
	container: { tag: string, backgroundStyle: Types.ColorStyleValue? },
	capsule: { tag: string },
	tabs: { tag: string, layout: ListLayout?, sizeConstraint: Types.SizeConstraint? },
	tab: { tag: string },
	tabContent: { tag: string, padding: Types.Padding? },
	media: { tag: string },
	label: { tag: string },
	indicator: {
		tag: string,
		backgroundStyle: Types.ColorStyleValue?,
		overhang: number,
		inset: number,
		thickness: number?,
		ZIndex: number?,
	},
}

local function variantsFactory(tokens: Tokens)
	local common = {
		tabContent = {
			tag = "col align-x-center",
		},
		media = {
			tag = "size-600",
		},
		label = {
			tag = "size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end content-emphasis",
		},
		-- overhang extends the pill past the tab along the axis; inset pulls it in across the axis
		indicator = {
			overhang = 0,
			inset = 0,
		},
	}

	local vertical: VariantProps = {
		container = {
			tag = "auto-xy",
		},
		capsule = {
			tag = "auto-xy padding-y-xxsmall stroke-standard stroke-position-outer stroke-default radius-circle bg-over-media-100",
		},
		-- Half the capsule padding lives here so the pill's overhang can't grow the capsule's AutomaticSize
		tabs = {
			tag = "col auto-xy padding-y-xxsmall",
		},
		tab = {
			tag = "size-1200-0 auto-y",
		},
		tabContent = {
			tag = "align-y-center",
		},
		-- backgroundStyle is not multiplied by token scale; a bg- tag's transparency is, which hides this pill above about 1.09
		indicator = {
			tag = "radius-circle",
			backgroundStyle = tokens.Color.Shift.Shift_200,
			overhang = tokens.Padding.XXSmall,
			inset = tokens.Padding.XXSmall,
		},
	}

	local orientation: { [Orientation]: VariantProps } = {
		[Orientation.Horizontal] = {
			tab = {
				tag = "fill auto-y",
			},
		},
		[Orientation.Vertical] = vertical,
	}

	local docked: { [boolean]: VariantProps } = {
		[true] = {
			container = {
				tag = "size-full-0 auto-y",
				backgroundStyle = tokens.Color.Common.NavigationBar,
			},
			tabs = {
				tag = "row gap-small position-top-center anchor-top-center size-full-0 auto-y margin-x-small",
				sizeConstraint = { MaxSize = Vector2.new(BreakpointConfig.widths[Breakpoint.Small], math.huge) },
			},
			tabContent = {
				tag = "gap-xxsmall size-full-0 auto-y",
				padding = {
					top = UDim.new(0, tokens.Padding.XXSmall + tokens.Padding.Small),
					bottom = UDim.new(0, tokens.Padding.XXSmall + tokens.Padding.Small),
				},
			},
			indicator = {
				tag = "radius-circle bg-system-contrast",
				thickness = tokens.Size.Size_50,
				ZIndex = 3,
			},
		},
		[false] = {
			container = {
				tag = "size-full-0 auto-y margin-x-small",
			},
			capsule = {
				tag = "position-top-center anchor-top-center size-full-0 auto-y padding-x-medium padding-y-xsmall stroke-standard stroke-default radius-circle bg-over-media-100",
			},
			tabs = {
				tag = "size-full-0 auto-y",
				layout = {
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, tokens.Size.Size_150),
					SortOrder = Enum.SortOrder.LayoutOrder,
				},
			},
			tabContent = {
				tag = "align-y-center",
			},
			indicator = {
				tag = "radius-circle",
				backgroundStyle = tokens.Color.Shift.Shift_200,
				overhang = tokens.Size.Size_200,
			},
		},
	}

	-- Capsule tabs only. Vertical tabs never show labels
	local labels: { [boolean]: VariantProps } = {
		[true] = {
			tabContent = {
				tag = "gap-xsmall size-full-1400",
			},
		},
		[false] = {
			tabContent = {
				tag = "size-full-1200",
			},
		},
	}

	return { common = common, orientation = orientation, docked = docked, labels = labels }
end

return function(
	tokens: Tokens,
	orientation: Orientation,
	isDocked: boolean,
	hasLabels: boolean
): NavigationBarVariantProps
	local props = VariantsContext.useVariants("NavigationBar", variantsFactory, tokens)
	local isVertical = orientation == Orientation.Vertical
	return composeStyleVariant(
		props.common,
		props.orientation[orientation],
		if isVertical then {} else props.docked[isDocked],
		if isVertical or not isDocked then props.labels[hasLabels and not isVertical] else {}
	)
end
