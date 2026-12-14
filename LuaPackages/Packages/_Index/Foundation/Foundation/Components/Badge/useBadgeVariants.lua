local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BadgeVariant = require(Foundation.Enums.BadgeVariant)
local Dash = require(Packages.Dash)
type BadgeVariant = BadgeVariant.BadgeVariant
local BadgeShape = require(Foundation.Enums.BadgeShape)
type BadgeShape = BadgeShape.BadgeShape
local BadgeSize = require(Foundation.Enums.BadgeSize)
type BadgeSize = BadgeSize.BadgeSize
local IconPosition = require(Foundation.Enums.IconPosition)
type IconPosition = IconPosition.IconPosition
local IconSize = require(Foundation.Enums.IconSize)
type IconSize = IconSize.IconSize

local Types = require(Foundation.Components.Types)
type ColorStyleValue = Types.ColorStyleValue

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps
local Flags = require(Foundation.Utility.Flags)

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

type BadgeVariantProps = {
	container: { tag: string, backgroundStyle: ColorStyleValue, stroke: Types.Stroke? },
	text: { tag: string },
	content: { style: ColorStyleValue },
	icon: { style: Types.ColorStyle, size: IconSize },
}

-- selene: allow(high_cyclomatic_complexity) -- remove this when FoundationSystemEmphasisNonActions is cleaned up
function variantsFactory(tokens: Tokens)
	local common = {
		container = {
			tag = "row align-x-center align-y-center auto-xy",
		},
		text = {
			tag = "auto-xy text-align-x-left text-truncate-split",
		},
	}

	local variants: { [BadgeVariant]: VariantProps } = {
		[BadgeVariant.Alert] = {
			container = {
				backgroundStyle = {
					-- Using Color3 and Transparency distinctly due to tokens used in spec not available yet in Luau
					Color3 = tokens.Color.System.Alert.Color3,
					Transparency = 0.8,
				},
			},
			content = {
				style = tokens.Color.Content.Emphasis,
			},
			icon = { style = tokens.Color.System.Alert },
		},
		[BadgeVariant.Success] = {
			container = {
				backgroundStyle = {
					-- Using Color3 and Transparency distinctly due to tokens used in spec not available yet in Luau
					Color3 = tokens.Color.System.Success.Color3,
					Transparency = 0.8,
				},
			},
			content = {
				style = tokens.Color.Content.Emphasis,
			},
			icon = { style = tokens.Color.System.Success },
		},
		[BadgeVariant.Warning] = {
			container = {
				backgroundStyle = {
					-- Using Color3 and Transparency distinctly due to tokens used in spec not available yet in Luau
					Color3 = tokens.Color.System.Warning.Color3,
					Transparency = 0.8,
				},
			},
			content = {
				style = tokens.Color.Content.Emphasis,
			},
			icon = { style = tokens.Color.System.Warning },
		},
		[BadgeVariant.Contrast] = {
			container = {
				backgroundStyle = tokens.Color.System.Contrast,
			},
			content = {
				style = tokens.Inverse.Content.Emphasis,
			},
			icon = { style = tokens.Inverse.Content.Emphasis },
		},
		[BadgeVariant.Standard] = {
			container = {
				backgroundStyle = tokens.Color.ActionStandard.Background,
			},
			content = {
				style = tokens.Color.ActionStandard.Foreground,
			},
			icon = { style = tokens.Color.ActionStandard.Foreground },
		},
		[BadgeVariant.Neutral] = nil :: never,
		[BadgeVariant.OverMedia] = {
			container = {
				backgroundStyle = if Flags.FoundationBadgeOverMediaAdaptive
					then tokens.Color.OverMedia.OverMedia_0
					else tokens.LightMode.Surface.Surface_100,
				stroke = if Flags.FoundationBadgeOverMediaAdaptive
					then nil
					else {
						Color = tokens.LightMode.Stroke.Default.Color3,
						Transparency = tokens.LightMode.Stroke.Default.Transparency,
					},
			},
			content = {
				style = if Flags.FoundationBadgeOverMediaAdaptive
					then tokens.Inverse.OverMedia.OverMedia_0
					else tokens.LightMode.Content.Emphasis,
			},
			icon = {
				style = if Flags.FoundationBadgeOverMediaAdaptive
					then tokens.Inverse.OverMedia.OverMedia_0
					else tokens.LightMode.Content.Emphasis,
			},
		},
		[BadgeVariant.OverMediaWhite] = {
			container = {
				backgroundStyle = tokens.LightMode.Surface.Surface_100,
				stroke = {
					Color = tokens.LightMode.Stroke.Default.Color3,
					Transparency = tokens.LightMode.Stroke.Default.Transparency,
				},
			},
			content = { style = tokens.LightMode.Content.Emphasis },
			icon = { style = tokens.LightMode.Content.Emphasis },
		},
		[BadgeVariant.Emphasis] = {
			container = {
				backgroundStyle = tokens.Color.System.Emphasis,
			},
			content = {
				style = tokens.DarkMode.Content.Emphasis,
			},
			icon = {
				style = tokens.DarkMode.Content.Emphasis,
			},
		},
	}

	local sizes: { [BadgeSize]: VariantProps } = {
		[BadgeSize.XSmall] = {
			container = { tag = "gap-xxsmall size-0-400 padding-x-xsmall" },
			text = { tag = "text-caption-small" },
			icon = { size = IconSize.XSmall },
		},
		[BadgeSize.Small] = {
			container = { tag = "gap-xsmall size-0-600 padding-x-small" },
			text = { tag = "text-caption-medium" },
			icon = { size = IconSize.XSmall },
		},
		-- BadgeSize.Medium is deprecated and maps to Small for compatibility
		[BadgeSize.Medium] = {
			container = { tag = "gap-xsmall size-0-600 padding-x-small" },
			text = { tag = "text-caption-medium" },
			icon = { size = IconSize.XSmall },
		},
	}

	local shapes: { [BadgeShape]: any } = {
		[BadgeShape.Pill] = { container = { tag = "radius-circle" } },
		[BadgeShape.Box] = { container = { tag = "radius-small" } },
	}

	local iconPlacement: { [IconPosition | typeof(Dash.None)]: any } = {
		[IconPosition.Left] = {
			text = { tag = "padding-right-xsmall" },
		},
		[IconPosition.Right] = {
			text = { tag = "padding-left-xsmall" },
		},
		[Dash.None] = {
			text = { tag = "padding-x-xsmall" },
		},
	}

	return {
		common = common,
		variants = variants,
		shapes = shapes,
		sizes = sizes,
		iconPlacement = iconPlacement,
	}
end

return function(
	tokens: Tokens,
	variant: BadgeVariant,
	shape: BadgeShape,
	size: BadgeSize,
	iconPlacement: IconPosition?
): BadgeVariantProps
	local props = VariantsContext.useVariants("Badge", variantsFactory, tokens)
	return composeStyleVariant(
		props.common,
		props.variants[variant],
		props.shapes[shape],
		props.sizes[size],
		props.iconPlacement[if iconPlacement then iconPlacement else Dash.None]
	)
end
