local Foundation = script:FindFirstAncestor("Foundation")

local Types = require(Foundation.Components.Types)
type ColorStyleValue = Types.ColorStyleValue

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
type VariantProps = composeStyleVariant.VariantProps

local getDisabledStyle = require(Foundation.Utility.getDisabledStyle)

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

-- A value of 0 causes styling to override the background.
local FIELD_BACKGROUND_TRANSPARENCY = 0.001

type InputSliderVariantProps = {
	container: { tag: string },
	field: {
		tag: string,
		backgroundStyle: ColorStyleValue,
		cursor: Types.CursorConfig,
	},
	textBox: {
		tag: string,
		TextColor3: Color3?,
		TextTransparency: number?,
	},
	suffix: {
		tag: string,
		textStyle: ColorStyleValue?,
	},
	fill: {
		filledStyle: ColorStyleValue,
		unfilledStyle: ColorStyleValue,
	},
}

local function variantsFactory(tokens: Tokens)
	local common = {
		container = { tag = "col gap-small auto-y" },
		field = {
			tag = "size-full-600 radius-small",
			backgroundStyle = {
				Color3 = tokens.Color.Extended.White.White_100.Color3,
				Transparency = FIELD_BACKGROUND_TRANSPARENCY,
			},
			cursor = {
				radius = UDim.new(0, tokens.Radius.Small),
				offset = tokens.Stroke.Thick,
				borderWidth = tokens.Stroke.Thick,
			},
		},
		textBox = { tag = "text-body-small text-align-x-left text-align-y-center gui-object-defaults" },
		suffix = { tag = "auto-xy text-body-small" },
		fill = {
			filledStyle = tokens.Color.Shift.Shift_300,
			unfilledStyle = tokens.Color.Shift.Shift_200,
		},
	}

	-- [isActive]
	local stroke: { [boolean]: VariantProps } = {
		[true] = { field = { tag = "stroke-standard stroke-position-inner stroke-system-emphasis" } },
		[false] = {},
	}

	local disabledValueStyle = getDisabledStyle(tokens.Color.Content.Default, true)
	-- [isActive]
	local content: { [boolean]: VariantProps } = {
		[true] = {
			textBox = { tag = "content-emphasis" },
			suffix = { tag = "content-default" },
		},
		[false] = {
			textBox = { tag = "content-default" },
			suffix = { tag = "content-muted" },
		},
	}

	-- Content tags cannot express disabled opacity, so a disabled field uses these text colors instead of `content`.
	local disabled: VariantProps = {
		textBox = {
			TextColor3 = disabledValueStyle.Color3,
			TextTransparency = disabledValueStyle.Transparency,
		},
		suffix = { textStyle = getDisabledStyle(tokens.Color.Content.Muted, true) },
		fill = {
			filledStyle = getDisabledStyle(common.fill.filledStyle, true),
			unfilledStyle = getDisabledStyle(common.fill.unfilledStyle, true),
		},
	}

	return { common = common, stroke = stroke, content = content, disabled = disabled }
end

return function(tokens: Tokens, isActive: boolean, isDisabled: boolean): InputSliderVariantProps
	local props = VariantsContext.useVariants("InputSlider", variantsFactory, tokens)
	return composeStyleVariant(
		props.common,
		props.stroke[isActive],
		if isDisabled then props.disabled else props.content[isActive]
	)
end
