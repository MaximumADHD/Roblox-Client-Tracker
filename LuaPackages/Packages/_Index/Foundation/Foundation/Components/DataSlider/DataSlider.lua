local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Constants = require(Foundation.Constants)
local InternalSlider = require(Foundation.Components.InternalSlider)
local SliderKnob = require(Foundation.Components.InternalSlider.SliderKnob)
local SliderTrack = require(Foundation.Components.InternalSlider.SliderTrack)
local Text = require(Foundation.Components.Text)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local getKnobSize = require(Foundation.Components.Knob.getKnobSize)
local useIconSize = require(Foundation.Utility.useIconSize)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useSliderValue = require(Foundation.Components.InternalSlider.useSliderValue)
local useSliderVariants = require(Foundation.Components.InternalSlider.useSliderVariants)
local useTextSize = require(Foundation.Utility.useTextSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local DataSliderAccessory = require(script.Parent.DataSliderAccessory)
local getDataSliderAccessoryForm = require(script.Parent.getDataSliderAccessoryForm)
type DataSliderAccessoryForm = getDataSliderAccessoryForm.DataSliderAccessoryForm
type MeasuredDataSliderAccessory = getDataSliderAccessoryForm.MeasuredDataSliderAccessory

local IconSize = require(Foundation.Enums.IconSize)

local DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)
type DataSliderAccessoryPlacement = DataSliderAccessoryPlacement.DataSliderAccessoryPlacement

local InputSize = require(Foundation.Enums.InputSize)
type InputSize = InputSize.InputSize

local SliderType = require(Foundation.Enums.SliderType)

local SliderVariant = require(Foundation.Enums.SliderVariant)

local Visibility = require(Foundation.Enums.Visibility)
type Visibility = Visibility.Visibility

type Bindable<T> = Types.Bindable<T>

-- Under this track width, accessories that have an icon show it instead of
-- their text.
local TEXT_MIN_TRACK_WIDTH = 200

export type DataSliderAccessory = {
	-- Text shown at the end of the track.
	text: string?,
	-- Icon shown at the end of the track, as a BuilderIcons name or `{ name, variant }`. When `text` is also set, the icon replaces it once the track is narrower than 200 px.
	icon: Types.IconConfig?,
}

type CommonDataSliderProps = {
	-- Text above the track. Not shown when `accessoryPlacement` is `Top`.
	label: string?,
	-- Accessory at the start of the track.
	leading: DataSliderAccessory?,
	-- Accessory at the end of the track.
	trailing: DataSliderAccessory?,
	-- Where the accessories sit relative to the track. Defaults to `DataSliderAccessoryPlacement.Bottom`.
	accessoryPlacement: DataSliderAccessoryPlacement?,

	-- Minimum and maximum values of the slider. Defaults to `0`–`1`.
	range: NumberRange?,
	-- Step size for value changes. Values snap to `range.Min` plus a whole number of steps, then clamp to `range`, so the slider may not reach `range.Max` when the span isn't a multiple of `step`.
	step: number?,
	-- Size of the track and knob. Defaults to `InputSize.Medium`.
	size: InputSize?,
	-- Width of the whole DataSlider, including `Sides` accessories. Defaults to fill (`UDim.new(1, 0)`).
	width: UDim?,
	-- When true, the slider does not accept input and the label and accessories dim with it. Defaults to `false`.
	isDisabled: boolean?,
	-- When true, draws a contained track treatment. Defaults to `false`.
	isContained: boolean?,
	-- When the knob is shown. Defaults to `Visibility.Auto`.
	knobVisibility: Visibility?,

	-- Called when a drag interaction starts.
	onDragStarted: (() -> ())?,
	-- Called when a drag interaction ends.
	onDragEnded: (() -> ())?,
} & Types.CommonProps

type SingleDataSliderProps = {
	-- Whether the slider sets one value or a range. Defaults to `SliderType.Single`.
	type: typeof(SliderType.Single)?,
	-- Current value of the slider.
	value: Bindable<number>,
	-- Called when the value changes.
	onValueChanged: ((newValue: number) -> ())?,
} & CommonDataSliderProps

type RangeDataSliderProps = {
	-- Whether the slider sets one value or a range. `SliderType.Range` gives the slider a thumb for each end of the range.
	type: typeof(SliderType.Range),
	-- Current min/max value of the range slider.
	value: Bindable<NumberRange>,
	-- Called when the range value changes.
	onValueChanged: ((newValue: NumberRange) -> ())?,
} & CommonDataSliderProps

export type DataSliderProps = SingleDataSliderProps | RangeDataSliderProps

local function hasContent(accessory: DataSliderAccessory?): boolean
	return accessory ~= nil and (accessory.text ~= nil or accessory.icon ~= nil)
end

local defaultProps = {
	accessoryPlacement = DataSliderAccessoryPlacement.Bottom,
	range = NumberRange.new(0, 1),
	size = InputSize.Medium,
	width = UDim.new(1, 0),
	isDisabled = false,
	isContained = false,
	knobVisibility = Visibility.Auto,
	testId = "--foundation-data-slider",
}

local function DataSlider(dataSliderProps: DataSliderProps, forwardRef: React.Ref<GuiObject>?): React.ReactNode
	local props = withDefaults(dataSliderProps, defaultProps)
	local isRange = dataSliderProps.type == SliderType.Range
	local placement: DataSliderAccessoryPlacement = props.accessoryPlacement
	local isSides = placement == DataSliderAccessoryPlacement.Sides
	local tokens = useTokens()
	local variant = useSliderVariants(tokens, props.size, SliderVariant.Standard, false)
	local sliderValue = useSliderValue(dataSliderProps, props.range, props.testId)

	-- Only Sides accessories take width from the track, so only their text is
	-- measured.
	local leadingTextSize =
		useTextSize(if isSides and props.leading then props.leading.text else nil, tokens.Typography.LabelMedium)
	local trailingTextSize =
		useTextSize(if isSides and props.trailing then props.trailing.text else nil, tokens.Typography.LabelMedium)
	local iconSize = useIconSize(IconSize.Medium, true) :: UDim2
	local textMinTrackWidth = useScaledValue(TEXT_MIN_TRACK_WIDTH)

	local rootWidth, setRootWidth = React.useState<<number?>>(nil)
	-- The root's AbsoluteSize includes any UIScale on the DataSlider or its
	-- ancestors, while text sizes, tokens, and the form thresholds are layout
	-- units that a UIScale doesn't change. The InternalSlider is as tall as
	-- its knob, so its absolute height over the knob's layout height gives the
	-- UIScale factor between the two. Until the InternalSlider reports its
	-- size, this assumes no UIScale.
	local absoluteScale, setAbsoluteScale = React.useState(1)

	local leading = if hasContent(props.leading) then props.leading else nil
	local trailing = if hasContent(props.trailing) then props.trailing else nil

	local measuredAccessories: { MeasuredDataSliderAccessory } = {}
	local accessories = { leading, trailing }
	local textSizes = { leadingTextSize, trailingTextSize }
	for index = 1, 2 do
		local accessory = accessories[index]
		if accessory then
			local textSize = textSizes[index]
			table.insert(measuredAccessories, {
				hasText = accessory.text ~= nil,
				hasIcon = accessory.icon ~= nil,
				textWidth = if textSize then textSize.X else nil,
			})
		end
	end

	local form: DataSliderAccessoryForm = if rootWidth and #measuredAccessories > 0
		then getDataSliderAccessoryForm({
			width = rootWidth / absoluteScale,
			textMinTrackWidth = textMinTrackWidth,
			accessoryMinTrackWidth = tokens.Size.Size_3000,
			isSides = isSides,
			gap = tokens.Gap.Small,
			iconWidth = iconSize.X.Offset,
			accessories = measuredAccessories,
		})
		else "Text"

	local onRootSizeChanged = React.useCallback(function(instance: GuiObject)
		setRootWidth(instance.AbsoluteSize.X)
		if props.onAbsoluteSizeChanged then
			props.onAbsoluteSizeChanged(instance)
		end
	end, { props.onAbsoluteSizeChanged })

	local knobHeight = getKnobSize(tokens, props.size).Y.Offset
	local onSliderSizeChanged = React.useCallback(function(instance: GuiObject)
		if knobHeight > 0 and instance.AbsoluteSize.Y > 0 then
			setAbsoluteScale(instance.AbsoluteSize.Y / knobHeight)
		end
	end, { knobHeight })

	local renderThumb = React.useCallback(
		function(thumbIndex: number, state: InternalSlider.ThumbRenderState): React.ReactElement?
			return React.createElement(SliderKnob, {
				size = props.size,
				variant = variant.knob,
				isVisible = state.isVisible,
				isDragging = state.isDragging,
				testId = `{sliderValue.thumbs[thumbIndex].testId}--knob`,
			})
		end,
		{ props.size, variant, sliderValue.thumbs } :: { unknown }
	)

	local renderTrack = React.useCallback(
		function(thumbSpan: React.Binding<InternalSlider.ThumbSpan>): React.ReactElement?
			return React.createElement(SliderTrack, {
				bar = variant.bar,
				fill = variant.fill,
				isRange = isRange,
				thumbSpan = thumbSpan,
				singleValue = sliderValue.singleValue,
				range = props.range,
				isVertical = false,
				testId = props.testId,
			})
		end,
		{ props.range, props.testId, isRange, sliderValue.singleValue, variant } :: { unknown }
	)

	local slider = React.createElement(InternalSlider, {
		thumbs = sliderValue.thumbs,
		onValueChanged = sliderValue.onValueChanged,
		renderThumb = renderThumb,
		renderTrack = renderTrack,
		range = props.range,
		step = props.step,
		size = props.size,
		isDisabled = props.isDisabled,
		isContained = props.isContained,
		knobVisibility = props.knobVisibility,
		onDragStarted = props.onDragStarted,
		onDragEnded = props.onDragEnded,
		onAbsoluteSizeChanged = onSliderSizeChanged,
		LayoutOrder = 2,
		testId = `{props.testId}--slider`,
	})

	local leadingElement = if leading and form ~= "Hidden"
		then React.createElement(DataSliderAccessory, {
			text = leading.text,
			icon = if typeof(leading.icon) == "table" then leading.icon.name else leading.icon,
			iconVariant = if typeof(leading.icon) == "table" then leading.icon.variant else nil,
			form = form,
			placement = placement,
			position = "Leading",
			isDisabled = props.isDisabled,
			LayoutOrder = 1,
			testId = `{props.testId}--leading`,
		})
		else nil
	local trailingElement = if trailing and form ~= "Hidden"
		then React.createElement(DataSliderAccessory, {
			text = trailing.text,
			icon = if typeof(trailing.icon) == "table" then trailing.icon.name else trailing.icon,
			iconVariant = if typeof(trailing.icon) == "table" then trailing.icon.variant else nil,
			form = form,
			placement = placement,
			position = "Trailing",
			isDisabled = props.isDisabled,
			LayoutOrder = 3,
			testId = `{props.testId}--trailing`,
		})
		else nil

	local hasLabel = props.label ~= nil and props.label ~= "" and placement ~= DataSliderAccessoryPlacement.Top
	local hasAccessoryRow = not isSides and (leadingElement ~= nil or trailingElement ~= nil)

	local rootProps = withCommonProps(props, {
		tag = "col gap-xsmall auto-y",
		Size = UDim2.new(props.width, UDim.new()),
		ref = forwardRef,
	})
	rootProps.onAbsoluteSizeChanged = onRootSizeChanged

	return React.createElement(View, rootProps, {
		Label = if hasLabel
			then React.createElement(View, {
				tag = "size-full-0 auto-y padding-bottom-small",
				GroupTransparency = if props.isDisabled then Constants.DISABLED_TRANSPARENCY else nil,
				LayoutOrder = 1,
				testId = `{props.testId}--label-container`,
			}, {
				Text = React.createElement(Text, {
					Text = props.label,
					tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
					testId = `{props.testId}--label`,
				}),
			})
			else nil,
		Track = if isSides
			then React.createElement(View, {
				tag = "row align-y-center gap-small size-full-0 auto-y",
				LayoutOrder = 2,
			}, {
				Leading = leadingElement,
				Slider = React.createElement(View, {
					tag = "fill auto-y",
					LayoutOrder = 2,
				}, {
					Slider = slider,
				}),
				Trailing = trailingElement,
			})
			else slider,
		Accessories = if hasAccessoryRow
			then React.createElement(View, {
				tag = "row gap-xsmall size-full-0 auto-y",
				LayoutOrder = if placement == DataSliderAccessoryPlacement.Top then 1 else 3,
			}, {
				Leading = leadingElement,
				Trailing = trailingElement,
			})
			else nil,
	})
end

return React.forwardRef(DataSlider)
