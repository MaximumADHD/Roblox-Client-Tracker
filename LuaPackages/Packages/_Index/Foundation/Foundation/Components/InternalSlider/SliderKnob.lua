local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Knob = require(Foundation.Components.Knob)
local Types = require(Foundation.Components.Types)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)

local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local InputSize = require(Foundation.Enums.InputSize)
type InputSize = InputSize.InputSize

local PresentationContext = require(Foundation.Providers.Style.PresentationContext)

local useSliderVariants = require(script.Parent.useSliderVariants)
type SliderKnobVariant = useSliderVariants.SliderKnobVariant

type ColorStyleValue = Types.ColorStyleValue

export type SliderKnobProps = {
	size: InputSize,
	variant: SliderKnobVariant,
	isVisible: boolean,
	isDragging: boolean,
	testId: string,
}

local IS_INVERSE = { colorNamespace = ColorNamespace.Inverse }

-- The default knob drawn on each slider thumb.
local function SliderKnob(props: SliderKnobProps)
	local style: ColorStyleValue = React.useMemo(function()
		return if not props.isVisible
			then { Color3 = props.variant.style.Color3, Transparency = 1 }
			elseif props.isDragging then props.variant.dragStyle
			else props.variant.style
	end, { props.variant.style, props.variant.dragStyle, props.isVisible, props.isDragging } :: { unknown })

	local stroke: Types.Stroke? = React.useMemo(function(): Types.Stroke?
		if not props.variant.stroke then
			return nil
		end
		return {
			Color = props.variant.stroke.Color,
			Thickness = props.variant.stroke.Thickness,
			Transparency = blendTransparencies(
				if typeof(props.variant.stroke.Transparency) == "number" then props.variant.stroke.Transparency else nil,
				if props.isVisible then 0 else 1
			),
		}
	end, { props.variant.stroke, props.isVisible } :: { unknown })

	return React.createElement(PresentationContext.Provider, { value = IS_INVERSE }, {
		Knob = React.createElement(Knob, {
			size = props.size,
			style = style,
			stroke = stroke,
			hasShadow = props.variant.hasShadow,
			testId = props.testId,
		}),
	})
end

return SliderKnob
