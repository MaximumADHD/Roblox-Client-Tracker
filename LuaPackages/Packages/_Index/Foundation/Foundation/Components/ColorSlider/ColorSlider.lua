local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent
local React = require(Packages.React)

local Types = require(Foundation.Components.Types)
local useTokens = require(Foundation.Providers.Style.useTokens)

local Image = require(Foundation.Components.Image)
local InternalSlider = require(Foundation.Components.InternalSlider)
local Knob = require(Foundation.Components.Knob)
local View = require(Foundation.Components.View)

local ColorSliderType = require(Foundation.Enums.ColorSliderType)
local InputSize = require(Foundation.Enums.InputSize)
local Visibility = require(Foundation.Enums.Visibility)
type ColorSliderType = ColorSliderType.ColorSliderType

local useBindable = require(Foundation.Utility.useBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

type Bindable<T> = Types.Bindable<T>

export type ColorSliderProps = {
	-- Which color channel the slider edits. Defaults to `ColorSliderType.Hue`.
	type: ColorSliderType?,
	-- Current value of the slider, from `0` to `1`.
	value: Bindable<number>,
	-- Called when the value changes.
	onValueChanged: ((newValue: number) -> ())?,
	-- Called when a drag or keyboard/gamepad capture starts.
	onDragStarted: (() -> ())?,
	-- Called when a drag or keyboard/gamepad capture ends.
	onDragEnded: (() -> ())?,
	-- Color shown at full opacity on an alpha slider. Defaults to white.
	baseColor: React.Binding<Color3>?,
	-- Dims the gradient, hides the thumb, and ignores input. Defaults to `false`.
	isDisabled: boolean?,
} & Types.CommonProps

--selene: allow(roblox_internal_custom_color)
local RAINBOW_GRADIENT = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
	ColorSequenceKeypoint.new(1 / 6, Color3.new(1, 1, 0)),
	ColorSequenceKeypoint.new(2 / 6, Color3.new(0, 1, 0)),
	ColorSequenceKeypoint.new(3 / 6, Color3.new(0, 1, 1)),
	ColorSequenceKeypoint.new(4 / 6, Color3.new(0, 0, 1)),
	ColorSequenceKeypoint.new(5 / 6, Color3.new(1, 0, 1)),
	ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0)),
})

local ALPHA_GRADIENT_TRANSPARENCY = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(1, 0),
})

local CHECKERBOARD_IMAGE = "component_assets/checkerboard_12"

local TRACK_TAG = "size-full-400 position-center-center anchor-center-center radius-circle"

local function createAlphaGradient(color: Color3): ColorSequence
	return ColorSequence.new({ ColorSequenceKeypoint.new(0, color), ColorSequenceKeypoint.new(1, color) })
end

local defaultProps = {
	type = ColorSliderType.Hue,
	--selene: allow(roblox_internal_custom_color)
	baseColor = React.createBinding(Color3.new(1, 1, 1)),
	isDisabled = false,
	testId = "--foundation-color-slider",
}

local function ColorSlider(colorSliderProps: ColorSliderProps)
	local props = withDefaults(colorSliderProps, defaultProps)
	local tokens = useTokens()
	local value = useBindable(props.value)
	local sliderType: ColorSliderType = props.type
	local isAlpha = sliderType == ColorSliderType.Alpha

	local knobStyle: React.Binding<Types.ColorStyleValue> = React.useMemo(function()
		return if isAlpha
			then React.joinBindings({ baseColor = props.baseColor, value = value })
				:map(function(values): Types.ColorStyleValue
					return {
						Color3 = values.baseColor,
						Transparency = 1 - values.value,
					}
				end)
			else value:map(function(hue: number): Types.ColorStyleValue
				return {
					--selene: allow(roblox_internal_custom_color)
					Color3 = Color3.fromHSV(hue, 1, 1),
					Transparency = 0,
				}
			end)
	end, { isAlpha, value, props.baseColor } :: { unknown })

	local thumbs: { InternalSlider.InternalSliderThumbConfig } = React.useMemo(function()
		return {
			{
				value = value:map(function(fraction: number)
					return math.clamp(fraction, 0, 1)
				end),
				testId = `{props.testId}--thumb`,
			},
		}
	end, { value, props.testId } :: { unknown })

	local onValueChanged = React.useCallback(function(_thumbIndex: number, newValue: number)
		if props.onValueChanged then
			props.onValueChanged(newValue)
		end
	end, { props.onValueChanged })

	local renderThumb = React.useCallback(
		function(_thumbIndex: number, _state: InternalSlider.ThumbRenderState): React.ReactElement?
			return React.createElement(Knob, {
				size = InputSize.Medium,
				style = knobStyle,
				stroke = {
					Color = tokens.Color.System.Contrast.Color3,
					Thickness = tokens.Stroke.Thicker,
					Transparency = tokens.Color.System.Contrast.Transparency,
				},
				hasShadow = true,
				testId = `{props.testId}--knob`,
			})
		end,
		{ knobStyle, props.testId, tokens } :: { unknown }
	)

	local track = if isAlpha
		then React.createElement(View, {
			tag = TRACK_TAG,
			ClipsDescendants = true,
			testId = `{props.testId}--track`,
		}, {
			Checkerboard = React.createElement(Image, {
				Image = CHECKERBOARD_IMAGE,
				ScaleType = Enum.ScaleType.Tile,
				TileSize = UDim2.fromOffset(tokens.Size.Size_400, tokens.Size.Size_400),
				cornerRadius = UDim.new(1, 0),
				tag = "size-full",
				ZIndex = 1,
			}),
			--selene: allow(roblox_internal_custom_color)
			GradientOverlay = React.createElement(View, {
				tag = "size-full",
				backgroundStyle = {
					Color3 = Color3.new(1, 1, 1),
					Transparency = 0,
				},
				cornerRadius = UDim.new(1, 0),
				ZIndex = 2,
			}, {
				Gradient = React.createElement("UIGradient", {
					Color = props.baseColor:map(createAlphaGradient),
					Transparency = ALPHA_GRADIENT_TRANSPARENCY,
				}),
			}),
		})
		else React.createElement(View, {
			tag = TRACK_TAG,
			backgroundStyle = tokens.Color.Extended.White.White_100,
			testId = `{props.testId}--track`,
		}, {
			Gradient = React.createElement("UIGradient", {
				Color = RAINBOW_GRADIENT,
			}),
		})

	return React.createElement(
		InternalSlider,
		withCommonProps(props, {
			thumbs = thumbs,
			onValueChanged = onValueChanged,
			renderThumb = renderThumb,
			size = InputSize.Medium,
			isDisabled = props.isDisabled,
			isContained = true,
			knobVisibility = Visibility.Always,
			onDragStarted = props.onDragStarted,
			onDragEnded = props.onDragEnded,
		}),
		{
			Track = track,
		}
	)
end

return ColorSlider
