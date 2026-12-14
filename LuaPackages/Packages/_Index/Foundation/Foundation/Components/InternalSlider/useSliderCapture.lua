local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Services = require(Foundation.Utility.Wrappers.Services)
local GuiService = Services.GuiService
local RunService = Services.RunService

local ControlState = require(Foundation.Enums.ControlState)
local Flags = require(Foundation.Utility.Flags)
type ControlState = ControlState.ControlState
local InputMode = require(Foundation.Utility.Input.InputMode)
type InputMode = InputMode.InputMode

local getSelectionEntryDirection = require(script.Parent.getSelectionEntryDirection)
local useSliderCaptureKeys = require(script.Parent.useSliderCaptureKeys)

local useSliderDirectionalInput = require(script.Parent.useSliderDirectionalInput)
local useSliderThumbs = require(script.Parent.useSliderThumbs)
type InternalSliderThumbConfig = useSliderThumbs.InternalSliderThumbConfig

export type SliderCaptureProps = {
	thumbCount: number,
	getValue: (index: number) -> number,
	-- Called with the value a directional step moves the active thumb to.
	onStep: (index: number, newValue: number) -> (),
	-- The hook reads thumbCount, getValue, and onStep only while FoundationSliderSharedCapture is on.
	-- While it's off, the hook reads the next three fields instead, and callers must pass them.
	thumbs: { InternalSliderThumbConfig }?,
	updateThumbValue: ((index: number, newValue: number) -> ())?,
	clampToNeighbors: ((index: number, value: number) -> number)?,
	-- Selection that lands on this root or inside it, on anything but the focus or capture target, moves back to the focus target. Omit to skip that redirect.
	rootRef: { current: GuiObject? }?,
	range: NumberRange,
	step: number?,
	isVertical: boolean,
	isDisabled: boolean,
	lastInputMode: InputMode?,
	-- Whether Enter and A start capture on a selected slider and switch thumbs while captured. Pass false to decide what each key does and call `startCapture` and `endCapture` instead. Defaults to true.
	isListeningForCaptureKeys: boolean?,
	-- Called when Backspace or B releases capture, before selection returns to the focus target.
	onExit: (() -> ())?,
	onCaptureStarted: (() -> ())?,
	onCaptureEnded: (() -> ())?,
}

export type SliderCapture = {
	controlState: ControlState,
	isCaptured: boolean,
	isSelected: boolean,
	activeThumbIndex: number,
	setActiveIndex: (index: number) -> (),
	onStateChanged: (state: ControlState) -> (),
	startCapture: () -> (),
	endCapture: () -> (),
	focusTargetRef: { current: GuiObject? },
	-- Holds selection while captured. Leave it unattached to keep selection on the focus target.
	captureTargetRef: { current: GuiObject? },
}

local MAX_SELECTION_ATTEMPTS = 10

-- Some CoreGui surfaces select through GuiService.SelectedCoreObject
-- rather than SelectedObject. Returns whether the target is selected only through
-- SelectedCoreObject. Reading that property throws below CoreScript security, and where it
-- throws, this returns false.
local function isCoreSelected(target: GuiObject?): boolean
	if target == nil or GuiService.SelectedObject == target then
		return false
	end
	local hasCoreSelectionAccess, coreSelection = pcall(function()
		return GuiService.SelectedCoreObject
	end)
	return hasCoreSelectionAccess and coreSelection == target
end

local function getSelection(isCore: boolean): GuiObject?
	return if isCore then GuiService.SelectedCoreObject else GuiService.SelectedObject
end

local function setSelection(isCore: boolean, target: GuiObject?)
	if isCore then
		GuiService.SelectedCoreObject = target
	else
		GuiService.SelectedObject = target
	end
end

local function useSliderCapture(props: SliderCaptureProps): SliderCapture
	local thumbCount = if Flags.FoundationSliderSharedCapture
		then props.thumbCount
		else #(props.thumbs :: { InternalSliderThumbConfig })

	local controlState, setControlState = React.useState(ControlState.Initialize :: ControlState)
	local isCaptured, setIsCaptured = React.useState(false)
	local activeIndex, setActiveIndex = React.useState(1)
	local activeThumbIndex = math.min(activeIndex, thumbCount)

	local focusTargetRef = React.useRef<<GuiObject?>>(nil)
	local captureTargetRef = React.useRef<<GuiObject?>>(nil)
	local wasSelectedRef = React.useRef(false)
	local wasCapturedRef = React.useRef(false)
	local isCoreCaptureRef = if Flags.FoundationSliderSharedCapture then React.useRef(false) else nil :: never
	local inputModeRef = React.useRef(props.lastInputMode)

	local isSelected = isCaptured
		or controlState == ControlState.Selected
		or controlState == ControlState.SelectedPressed

	local onCapture = React.useCallback(function()
		if not isCaptured then
			setIsCaptured(true)
		elseif thumbCount > 1 then
			setActiveIndex(activeThumbIndex % thumbCount + 1)
		end
	end, { isCaptured, thumbCount, activeThumbIndex } :: { unknown })
	useSliderCaptureKeys(props.isListeningForCaptureKeys ~= false and isSelected and not props.isDisabled, onCapture)

	local startCapture = if Flags.FoundationSliderSharedCapture
		then React.useCallback(function()
			setIsCaptured(true)
		end, {})
		else nil :: never

	local endCapture = if Flags.FoundationSliderSharedCapture
		then React.useCallback(function()
			setIsCaptured(false)
		end, {})
		else nil :: never

	local exitCapture = React.useCallback(function()
		if props.onExit then
			props.onExit()
		end
		setIsCaptured(false)
		if Flags.FoundationSliderSharedCapture then
			setSelection(isCoreCaptureRef.current, focusTargetRef.current)
		else
			GuiService.SelectedObject = focusTargetRef.current
		end
	end, { props.onExit })

	React.useEffect(function()
		if props.isDisabled then
			setIsCaptured(false)
		end
	end, { props.isDisabled })

	-- Capture belongs to directional input, so switching to a pointer or touch
	-- ends it before that input can start a drag of its own.
	React.useEffect(function()
		local didInputModeChange = props.lastInputMode ~= inputModeRef.current
		inputModeRef.current = props.lastInputMode
		if
			isCaptured
			and didInputModeChange
			and props.lastInputMode ~= nil
			and props.lastInputMode ~= InputMode.Directional
		then
			setIsCaptured(false)
		end
	end, { isCaptured, props.lastInputMode } :: { unknown })

	React.useEffect(function()
		if isCaptured == wasCapturedRef.current then
			return
		end
		wasCapturedRef.current = isCaptured
		if isCaptured then
			if props.onCaptureStarted then
				props.onCaptureStarted()
			end
		elseif props.onCaptureEnded then
			props.onCaptureEnded()
		end
	end, { isCaptured, props.onCaptureStarted, props.onCaptureEnded } :: { unknown })

	-- Unmount cleanup only sees the first render's props, so it reads the
	-- callback through a ref to call the latest one.
	local onCaptureEndedRef = React.useRef(props.onCaptureEnded)
	onCaptureEndedRef.current = props.onCaptureEnded
	React.useEffect(function()
		return function()
			if wasCapturedRef.current and onCaptureEndedRef.current then
				onCaptureEndedRef.current()
			end
		end
	end, {})

	React.useEffect(function()
		if props.rootRef == nil then
			return
		end

		local function redirectDragSelection()
			local selectedObject = GuiService.SelectedObject
			local isUnexpectedSliderSelection = selectedObject == props.rootRef.current
				or (
					selectedObject ~= nil
					and props.rootRef.current ~= nil
					and selectedObject:IsDescendantOf(props.rootRef.current)
					and selectedObject ~= focusTargetRef.current
					and selectedObject ~= captureTargetRef.current
				)

			if isUnexpectedSliderSelection then
				GuiService.SelectedObject = focusTargetRef.current
			end
		end

		redirectDragSelection()
		local connection = GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(redirectDragSelection)
		return function()
			connection:Disconnect()
		end
	end, { props.rootRef })

	React.useEffect(function()
		if not isCaptured then
			return
		end

		-- When the focus target was selected through SelectedCoreObject, capture moves selection,
		-- ends when selection leaves, and hands selection back through that property instead.
		-- The choice is kept in a ref so exiting capture uses it too.
		local isCore = if Flags.FoundationSliderSharedCapture
			then isCoreSelected(focusTargetRef.current)
			else nil :: never
		if Flags.FoundationSliderSharedCapture then
			isCoreCaptureRef.current = isCore
		end
		local captureTarget = if Flags.FoundationSliderSharedCapture
			then captureTargetRef.current or focusTargetRef.current
			else captureTargetRef.current
		if Flags.FoundationSliderSharedCapture then
			setSelection(isCore, captureTarget)
		else
			GuiService.SelectedObject = captureTarget
		end

		-- The engine rejects a selection whose object has not been laid out yet,
		-- which can still be the case on the frame the cursor mounts.
		local retryConnection: RBXScriptConnection? = nil
		local isSelectionPending = if Flags.FoundationSliderSharedCapture
			then getSelection(isCore) ~= captureTarget
			else GuiService.SelectedObject ~= captureTarget
		if isSelectionPending then
			local attempts = 0
			retryConnection = RunService.Heartbeat:Connect(function()
				attempts += 1
				local isSelectionApplied
				if Flags.FoundationSliderSharedCapture then
					setSelection(isCore, captureTarget)
					isSelectionApplied = getSelection(isCore) == captureTarget
				else
					GuiService.SelectedObject = captureTarget
					isSelectionApplied = GuiService.SelectedObject == captureTarget
				end
				if isSelectionApplied or attempts >= MAX_SELECTION_ATTEMPTS then
					if retryConnection then
						retryConnection:Disconnect()
						retryConnection = nil
					end
				end
			end)
		end

		local selectionProperty = if Flags.FoundationSliderSharedCapture
			then (if isCore then "SelectedCoreObject" else "SelectedObject")
			else "SelectedObject"
		local connection = GuiService:GetPropertyChangedSignal(selectionProperty):Connect(function()
			local isSelectionLost = if Flags.FoundationSliderSharedCapture
				then getSelection(isCore) ~= captureTarget
				else GuiService.SelectedObject ~= captureTargetRef.current
			if isSelectionLost and retryConnection == nil then
				setIsCaptured(false)
			end
		end)
		return function()
			connection:Disconnect()
			if retryConnection then
				retryConnection:Disconnect()
			end
			-- Not every engine configuration clears a selection whose object
			-- unmounts, so a release that leaves the cursor selected hands
			-- selection back to the focus target.
			if Flags.FoundationSliderSharedCapture then
				if captureTarget ~= nil and getSelection(isCore) == captureTarget then
					setSelection(isCore, focusTargetRef.current)
				end
			elseif captureTarget ~= nil and GuiService.SelectedObject == captureTarget then
				GuiService.SelectedObject = focusTargetRef.current
			end
		end
	end, { isCaptured })

	local directionalInputHandlers = if Flags.FoundationSliderSharedCapture
		then React.useMemo(function(): useSliderDirectionalInput.Handlers
			return {
				getValue = function()
					return props.getValue(activeThumbIndex)
				end,
				onStep = function(newValue: number)
					props.onStep(activeThumbIndex, newValue)
				end,
				onExit = exitCapture,
			}
		end, { props.getValue, props.onStep, activeThumbIndex, exitCapture } :: { unknown })
		else React.useMemo(
			function(): useSliderDirectionalInput.Handlers
				return {
					getValue = function()
						return (props.thumbs :: { InternalSliderThumbConfig })[activeThumbIndex].value:getValue()
					end,
					onStep = function(newValue: number)
						(props.updateThumbValue :: (index: number, newValue: number) -> ())(
							activeThumbIndex,
							(props.clampToNeighbors :: (index: number, value: number) -> number)(
								activeThumbIndex,
								newValue
							)
						)
					end,
					onExit = exitCapture,
				}
			end,
			{ props.thumbs, activeThumbIndex, props.updateThumbValue, props.clampToNeighbors, exitCapture } :: { unknown }
		)

	useSliderDirectionalInput(
		isCaptured and not props.isDisabled,
		props.step,
		props.range,
		props.isVertical,
		directionalInputHandlers
	)

	local onStateChanged = React.useCallback(function(state: ControlState)
		setControlState(state)

		local isNowSelected = state == ControlState.Selected or state == ControlState.SelectedPressed
		if thumbCount > 1 and isNowSelected and not wasSelectedRef.current then
			setActiveIndex(if getSelectionEntryDirection(props.isVertical) < 0 then thumbCount else 1)
		end
		wasSelectedRef.current = isNowSelected
	end, { thumbCount, props.isVertical } :: { unknown })

	return {
		controlState = controlState,
		isCaptured = isCaptured,
		isSelected = isSelected,
		activeThumbIndex = activeThumbIndex,
		setActiveIndex = setActiveIndex,
		onStateChanged = onStateChanged,
		startCapture = startCapture,
		endCapture = endCapture,
		focusTargetRef = focusTargetRef,
		captureTargetRef = captureTargetRef,
	}
end

return useSliderCapture
