local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Flags = require(Foundation.Utility.Flags)
local SizeAnchor = require(script.Parent.SizeAnchor)
local View = require(Foundation.Components.View)
local calculateSliderValueFraction = require(script.Parent.calculateSliderValueFraction)

local useSliderVariants = require(script.Parent.useSliderVariants)
type SliderBarVariant = useSliderVariants.SliderBarVariant
type SliderFillVariant = useSliderVariants.SliderFillVariant

local useSliderThumbs = require(script.Parent.useSliderThumbs)
type ThumbSpan = useSliderThumbs.ThumbSpan

export type SliderTrackProps = {
	bar: SliderBarVariant,
	fill: SliderFillVariant,
	-- A range slider fills between its thumbs. A single slider fills from the left, or the bottom when vertical, to `singleValue`.
	isRange: boolean,
	thumbSpan: React.Binding<ThumbSpan>,
	singleValue: React.Binding<number>,
	range: NumberRange,
	isVertical: boolean,
	testId: string,
}

-- The default bar and fill drawn beneath a slider's thumbs.
local function SliderTrack(props: SliderTrackProps)
	return React.createElement(View, {
		tag = props.bar.tag,
		Size = if props.isVertical then UDim2.new(0, props.bar.height, 1, 0) else UDim2.new(1, 0, 0, props.bar.height),
		testId = `{props.testId}--bar`,
	}, {
		Fill = React.createElement(View, {
			tag = props.fill.tag,
			AnchorPoint = if not props.isRange and props.isVertical then Vector2.new(0, 1) else nil,
			Position = if props.isRange
				then props.thumbSpan:map(function(span: ThumbSpan)
					return span.Position
				end)
				elseif props.isVertical then UDim2.fromScale(0, 1)
				else nil,
			Size = if props.isRange
				then props.thumbSpan:map(function(span: ThumbSpan)
					return span.Size
				end)
				else props.singleValue:map(function(value: number)
					local fraction = calculateSliderValueFraction(value, props.range)
					return if props.isVertical then UDim2.fromScale(1, fraction) else UDim2.fromScale(fraction, 1)
				end),
			testId = `{props.testId}--fill`,
		}, {
			SizeAnchor = if Flags.FoundationSliderAutoSizeFix then React.createElement(SizeAnchor) else nil,
		}),
	})
end

return SliderTrack
