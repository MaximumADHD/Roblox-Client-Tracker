local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local ControlState = require(Foundation.Enums.ControlState)
local ControlStateEvent = require(Foundation.Enums.ControlStateEvent)
local React = require(Packages.React)
local Types = require(Foundation.Components.Types)

type ControlState = ControlState.ControlState
type ControlStateEvent = ControlStateEvent.ControlStateEvent
type StateChangedCallback = Types.StateChangedCallback

local guiStateMapper: { [Enum.GuiState]: ControlState } = {
	[Enum.GuiState.Idle] = ControlState.Default,
	[Enum.GuiState.Hover] = ControlState.Hover,
	[Enum.GuiState.Press] = ControlState.Pressed,
	[Enum.GuiState.NonInteractable] = ControlState.Disabled,
}

type Tracker = {
	isSelected: boolean,
	controlState: ControlState,
	onStateChanged: StateChangedCallback?,
	connections: { RBXScriptConnection }?,
}

local function assignRef(ref: React.Ref<Instance>?, instance: Instance?)
	if typeof(ref) == "function" then
		ref(instance)
	elseif ref ~= nil then
		(ref :: any).current = instance
	end
end

local function setControlState(tracker: Tracker, newState: ControlState)
	if tracker.isSelected then
		if newState == ControlState.Default or newState == ControlState.Hover then
			newState = ControlState.Selected
		elseif newState == ControlState.Pressed then
			newState = ControlState.SelectedPressed
		end
	end

	if tracker.controlState == newState then
		return
	end

	tracker.controlState = newState

	if tracker.onStateChanged ~= nil then
		tracker.onStateChanged(newState)
	end
end

local function useGuiControlState(
	guiObjectRef: React.Ref<Instance>,
	onStateChanged: StateChangedCallback
): React.Ref<Instance>
	local trackerRef = React.useRef<<Tracker>>(nil :: never)
	if trackerRef.current == nil then -- using this odd structure to avoid reallocating unused tables per-render
		trackerRef.current = {
			isSelected = false,
			controlState = ControlState.Initialize,
			onStateChanged = onStateChanged,
			connections = nil,
		}
	end

	-- Read at event time, so a new callback doesn't reconnect the instance's signals
	trackerRef.current.onStateChanged = onStateChanged

	return React.useCallback(function(instance: Instance?)
		local tracker = trackerRef.current
		assignRef(guiObjectRef, instance)

		local connections = tracker.connections
		if connections ~= nil then
			for _, connection in connections do
				connection:Disconnect()
			end
			tracker.connections = nil
		end

		if instance == nil then
			return
		end

		local guiObject = instance :: GuiObject
		setControlState(tracker, guiStateMapper[guiObject.GuiState])

		tracker.connections = {
			guiObject:GetPropertyChangedSignal("GuiState"):Connect(function()
				setControlState(tracker, guiStateMapper[guiObject.GuiState])
			end),
			-- Selected state is not part of GuiState, so we need to handle it separately with SelectionGained and SelectionLost
			guiObject.SelectionGained:Connect(function()
				tracker.isSelected = true
				setControlState(tracker, tracker.controlState)
			end),
			guiObject.SelectionLost:Connect(function()
				tracker.isSelected = false
				setControlState(tracker, tracker.controlState)
			end),
		}
	end, { guiObjectRef })
end

return useGuiControlState
