local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Types = require(Foundation.Components.Types)
local useBindable = require(Foundation.Utility.useBindable)

local SliderType = require(Foundation.Enums.SliderType)

local useSliderThumbs = require(script.Parent.useSliderThumbs)
type InternalSliderThumbConfig = useSliderThumbs.InternalSliderThumbConfig

type Bindable<T> = Types.Bindable<T>

export type SliderValueProps =
	{
		type: typeof(SliderType.Single)?,
		value: Bindable<number>,
		onValueChanged: ((newValue: number) -> ())?,
	}
	| {
		type: typeof(SliderType.Range),
		value: Bindable<NumberRange>,
		onValueChanged: ((newValue: NumberRange) -> ())?,
	}

export type SliderValue = {
	thumbs: { InternalSliderThumbConfig },
	onValueChanged: (thumbIndex: number, newValue: number) -> (),
	-- A single slider's value, before it's clamped to the range, for drawing
	-- its fill. Always 0 for a range slider.
	singleValue: React.Binding<number>,
}

-- Maps a slider's value onto InternalSlider's thumbs: one thumb for a single value, or one for each end of a range.
local function useSliderValue(valueProps: SliderValueProps, range: NumberRange, testId: string): SliderValue
	local isRange = valueProps.type == SliderType.Range
	local singleValue = useBindable(if valueProps.type == SliderType.Range then 0 else valueProps.value)
	local rangeValue =
		useBindable<<NumberRange>>(if valueProps.type == SliderType.Range then valueProps.value else NumberRange.new(0))

	local thumbs: { InternalSliderThumbConfig } = React.useMemo(function()
		if isRange then
			return {
				{
					value = rangeValue:map(function(currentRange: NumberRange)
						return currentRange.Min
					end),
					testId = `{testId}--min`,
				},
				{
					value = rangeValue:map(function(currentRange: NumberRange)
						return currentRange.Max
					end),
					testId = `{testId}--max`,
				},
			}
		else
			return {
				{
					value = singleValue:map(function(value: number)
						return math.clamp(value, range.Min, range.Max)
					end),
					testId = `{testId}--thumb`,
				},
			}
		end
	end, { isRange, rangeValue, singleValue, range.Min, range.Max, testId } :: { unknown })

	local onValueChanged = React.useCallback(function(thumbIndex: number, newValue: number)
		if valueProps.type == SliderType.Range then
			if valueProps.onValueChanged then
				local currentRange = rangeValue:getValue()
				valueProps.onValueChanged(
					if thumbIndex == 1
						then NumberRange.new(newValue, currentRange.Max)
						else NumberRange.new(currentRange.Min, newValue)
				)
			end
		elseif valueProps.onValueChanged then
			valueProps.onValueChanged(newValue)
		end
	end, { valueProps.type, valueProps.onValueChanged, rangeValue } :: { unknown })

	return {
		thumbs = thumbs,
		onValueChanged = onValueChanged,
		singleValue = singleValue,
	}
end

return useSliderValue
