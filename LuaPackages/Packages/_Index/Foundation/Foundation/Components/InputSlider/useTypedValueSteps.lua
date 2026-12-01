local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local calculateAdjacentStepValue = require(Foundation.Components.InternalSlider.calculateAdjacentStepValue)
local formatInputSliderValue = require(script.Parent.formatInputSliderValue)

local Services = require(Foundation.Utility.Wrappers.Services)

local OnChangeCallbackReason = require(Foundation.Enums.OnChangeCallbackReason)
type OnChangeCallbackReason = OnChangeCallbackReason.OnChangeCallbackReason

local SliderStepDirection = require(Foundation.Components.InternalSlider.SliderStepDirection)
type SliderStepDirection = SliderStepDirection.SliderStepDirection

export type Options = {
	isTyping: boolean,
	isDisabled: boolean,
	textBoxRef: { current: TextBox? },
	step: number?,
	-- Distance of one step when `step` is omitted. These steps add to the value without snapping, matching an unsnapped scrub.
	defaultStep: number,
	range: NumberRange,
	getValue: () -> number,
	changeValue: (newValue: number, reason: OnChangeCallbackReason) -> (),
}

local function parseTypedValue(text: string): number?
	local typedValue = tonumber(text)
	-- NaN is the only value that differs from itself.
	if typedValue ~= typedValue then
		return nil
	end
	return typedValue
end

local function getArrowKeyDirection(keyCode: Enum.KeyCode): SliderStepDirection?
	if keyCode == Enum.KeyCode.Up then
		return SliderStepDirection.Increment
	elseif keyCode == Enum.KeyCode.Down then
		return SliderStepDirection.Decrement
	end
	return nil
end

--[[
	While typing, Up and Down step the value, as they do in most numeric fields.
	Once the text is edited, a step starts from the typed number, clamped to
	`range`, even before it is committed. Unedited text and text that is not a
	number step from the current value instead.
	The text is then rewritten to the stepped value, so once the caller applies
	it, the blur that ends typing has nothing new to commit.
]]
local function useTypedValueSteps(options: Options)
	local stepTypedValue = React.useCallback(function(textBox: TextBox, direction: SliderStepDirection)
		local currentValue = options.getValue()
		-- The box shows the value rounded, so parsing unedited text would step from the rounded number
		-- and can land back on the current value.
		local isEdited = textBox.Text ~= formatInputSliderValue(currentValue)
		local typedValue = if isEdited then parseTypedValue(textBox.Text) else nil
		local startValue = if typedValue
			then math.clamp(typedValue, options.range.Min, options.range.Max)
			else currentValue
		local newValue = if options.step
			then calculateAdjacentStepValue(startValue, direction, options.range, options.step)
			else math.clamp(
				startValue
					+ if direction == SliderStepDirection.Increment then options.defaultStep else -options.defaultStep,
				options.range.Min,
				options.range.Max
			)
		local text = formatInputSliderValue(newValue)
		textBox.Text = text
		textBox.CursorPosition = utf8.len(text) :: number + 1
		textBox.SelectionStart = -1
		options.changeValue(newValue, OnChangeCallbackReason.Keyboard)
	end, { options.getValue, options.changeValue, options.range, options.step, options.defaultStep } :: { unknown })

	React.useEffect(function()
		if not options.isTyping or options.isDisabled then
			return
		end

		local connection = Services.UserInputService.InputBegan:Connect(function(input: InputObject)
			local direction: SliderStepDirection? = getArrowKeyDirection(input.KeyCode)
			local textBox = options.textBoxRef.current
			if direction ~= nil and textBox ~= nil and textBox:IsFocused() then
				stepTypedValue(textBox, direction)
			end
		end)
		return function()
			connection:Disconnect()
		end
	end, { options.isTyping, options.isDisabled, options.textBoxRef, stepTypedValue } :: { unknown })
end

return useTypedValueSteps
