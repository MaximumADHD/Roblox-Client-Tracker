local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local useSliderCapture = require(Foundation.Components.InternalSlider.useSliderCapture)

local InputMode = require(Foundation.Utility.Input.InputMode)
type InputMode = InputMode.InputMode

local OnChangeCallbackReason = require(Foundation.Enums.OnChangeCallbackReason)
type OnChangeCallbackReason = OnChangeCallbackReason.OnChangeCallbackReason

-- Keyboard and gamepad steps without a `step` prop move by this amount, matching scrub increments.
local DEFAULT_GAMEPAD_STEP = 1

export type InputSliderCaptureProps = {
	getValue: () -> number,
	changeValue: (newValue: number, reason: OnChangeCallbackReason) -> (),
	range: NumberRange,
	step: number?,
	isDisabled: boolean,
	isFocused: boolean,
	lastInputMode: InputMode?,
}

export type InputSliderCapture = {
	isCaptured: boolean,
	startCapture: () -> (),
	commitCapture: () -> (),
	-- Attach to the field. Capture keeps selection on it and ends when selection leaves it.
	fieldRef: { current: GuiObject? },
}

-- Capture lets keyboard and gamepad users adjust the selected field with directional input. It ends
-- when selection leaves the field, typing starts, or input switches to a pointer or touch, so arrow
-- keys meant for the text box never step the field. Leaving with Backspace or B restores the value
-- from when capture started.
local function useInputSliderCapture(props: InputSliderCaptureProps): InputSliderCapture
	local captureStartValueRef = React.useRef(0)

	local onStep = React.useCallback(function(_index: number, newValue: number)
		if props.step == nil then
			-- Directional input snaps to a grid from `range.Min`, so keep only its direction to match an unsnapped scrub.
			local currentValue = props.getValue()
			local direction = math.sign(newValue - currentValue)
			newValue = math.clamp(currentValue + direction * DEFAULT_GAMEPAD_STEP, props.range.Min, props.range.Max)
		end
		props.changeValue(newValue, OnChangeCallbackReason.Keyboard)
	end, { props.getValue, props.changeValue, props.step, props.range } :: { unknown })

	local restoreStartValue = React.useCallback(function()
		props.changeValue(captureStartValueRef.current, OnChangeCallbackReason.Keyboard)
	end, { props.changeValue })

	local capture = useSliderCapture({
		thumbCount = 1,
		getValue = props.getValue,
		onStep = onStep,
		range = props.range,
		step = props.step or DEFAULT_GAMEPAD_STEP,
		isVertical = false,
		isDisabled = props.isDisabled,
		lastInputMode = props.lastInputMode,
		isListeningForCaptureKeys = false,
		onExit = restoreStartValue,
	})

	React.useEffect(function()
		if capture.isCaptured and props.isFocused then
			capture.endCapture()
		end
	end, { capture.isCaptured, props.isFocused, capture.endCapture } :: { unknown })

	local startCapture = React.useCallback(function()
		captureStartValueRef.current = props.getValue()
		capture.startCapture()
	end, { props.getValue, capture.startCapture } :: { unknown })

	return {
		isCaptured = capture.isCaptured,
		startCapture = startCapture,
		commitCapture = capture.endCapture,
		fieldRef = capture.focusTargetRef,
	}
end

return useInputSliderCapture
