--!strict
local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)

local Components = script.Parent.Parent
local UtilAndTab = require(Components.UtilAndTab)
local InputDebugApi = require(script.Parent.InputDebugApi)
local InputDebugUtils = require(script.Parent.InputDebugUtils)
local InputEnumerationContent = require(script.Parent.InputEnumerationContent)
local InputInspectionContent = require(script.Parent.InputInspectionContent)

local Constants = require(script.Parent.Parent.Parent.Constants)
local PADDING = Constants.GeneralFormatting.MainRowPadding
-- The device list only changes on hot-plug, so Enumeration polls on an interval. Inspection shows live
-- input and polls every frame.
local POLL_INTERVAL_SECONDS = 0.5

export type Props = {
	size: UDim2,
	formFactor: number?,
	tabList: { [string]: unknown },
	inputDebugApi: InputDebugApi.InputDebugApi?,
	runService: RunService?,
}

local SUBTAB_ENUMERATION = "Enumeration"
local SUBTAB_INSPECTION = "Inspection"
local SUBTABS = {
	{ id = SUBTAB_ENUMERATION, text = SUBTAB_ENUMERATION },
	{ id = SUBTAB_INSPECTION, text = SUBTAB_INSPECTION },
}

local EMPTY_STATES: InputDebugUtils.InputDebugStates = { Keyboard = {}, Mouse = {}, Gamepad = {} }

-- Keeps the previous snapshot when a poll changed nothing, so React bails out of the re-render.
local function keepIfEqual<T>(nextValue: T): (T) -> T
	return function(previous: T): T
		return if InputDebugUtils.deepEqual(previous, nextValue) then previous else nextValue
	end
end

local function MainViewInputDebug(props: Props)
	local api = props.inputDebugApi or InputDebugApi
	local runService = props.runService or RunService

	local subtab, setSubtab = React.useState(SUBTAB_ENUMERATION)
	local devices, setDevices = React.useState({} :: { InputDebugUtils.InputDebugDevice })
	local states, setStates = React.useState(EMPTY_STATES)
	local utilTabHeight, setUtilTabHeight = React.useState(0)
	local utilRef = React.useRef(nil :: Frame?)

	React.useEffect(function()
		local utilFrame = utilRef.current
		local connection: RBXScriptConnection? = nil
		if utilFrame then
			local function syncHeight()
				setUtilTabHeight(utilFrame.Size.Y.Offset)
			end
			syncHeight()
			connection = utilFrame:GetPropertyChangedSignal("Size"):Connect(syncHeight)
		end
		return function()
			if connection then
				connection:Disconnect()
			end
		end
	end, {})

	React.useEffect(function()
		api.setMonitoringEnabled(true)
		return function()
			api.setMonitoringEnabled(false)
		end
	end, { api })

	-- Polls only what the selected subtab shows.
	React.useEffect(function()
		local function poll()
			if subtab == SUBTAB_ENUMERATION then
				setDevices(keepIfEqual(api.getDevices()))
			elseif subtab == SUBTAB_INSPECTION then
				setStates(keepIfEqual(api.getStates()))
			end
		end
		poll()
		local elapsed = 0
		local connection = runService.Heartbeat:Connect(function(deltaTime: number)
			elapsed += deltaTime
			if subtab ~= SUBTAB_ENUMERATION or elapsed >= POLL_INTERVAL_SECONDS then
				elapsed = 0
				poll()
			end
		end)
		return function()
			connection:Disconnect()
		end
	end, { api, runService, subtab } :: { unknown })

	local onSubtabActivated = React.useCallback(function(id)
		setSubtab(id :: string)
	end, {})

	local content: React.ReactNode = nil
	if subtab == SUBTAB_ENUMERATION then
		content = React.createElement(InputEnumerationContent, {
			devices = devices,
		})
	elseif subtab == SUBTAB_INSPECTION then
		content = React.createElement(InputInspectionContent, {
			keys = states.Keyboard,
			mice = states.Mouse,
			gamepads = states.Gamepad,
		})
	end

	local size = props.size
	return React.createElement("Frame", {
		Size = size,
		BackgroundTransparency = 1,
		LayoutOrder = 3,
	}, {
		UIListLayout = React.createElement("UIListLayout", {
			Padding = UDim.new(0, PADDING),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),

		UtilAndTab = React.createElement(UtilAndTab, {
			windowWidth = size.X.Offset,
			formFactor = props.formFactor,
			tabList = props.tabList,
			layoutOrder = 1,
			refForParent = utilRef,
			onHeightChanged = setUtilTabHeight,
		}),

		Body = utilTabHeight > 0 and React.createElement("Frame", {
			Size = UDim2.new(1, 0, 1, -utilTabHeight),
			LayoutOrder = 2,
			BackgroundTransparency = 1,
		}, {
			Foundation = React.createElement(Foundation.FoundationProvider, {
				colorMode = Foundation.Enums.ColorMode.Dark,
			}, {
				Layout = React.createElement(Foundation.View, {
					tag = "col gap-small size-full",
				}, {
					Subtabs = React.createElement(Foundation.SegmentedControl, {
						segments = SUBTABS,
						value = subtab,
						onActivated = onSubtabActivated,
						size = Foundation.Enums.InputSize.Small,
						testId = "InputDebugSubtabs",
						LayoutOrder = 1,
					}),
					Content = React.createElement("ScrollingFrame", {
						Size = UDim2.fromScale(1, 0),
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ScrollBarThickness = 8,
						VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.new(),
					}, {
						Fill = React.createElement("UIFlexItem", {
							FlexMode = Enum.UIFlexMode.Fill,
						}),
						Body = content,
					}),
				}),
			}),
		}),
	})
end

return MainViewInputDebug
