--!strict
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local Packages = CorePackages.Packages
local React = require(Packages.React)
local Foundation = require(Packages.Foundation)
local ReactFocusNavigation = require(Packages.ReactFocusNavigation)
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local InputHandlers = require(Packages.InputHandlers)

local LuauHeapHelpView = require(script.Parent.LuauHeapHelpView)

export type Props = {
	title: string,
	text: string,
	viewportSize: Vector2,
}

local BACK_ACTION = "LuauHeapHelpBack"
local NAVIGATE_BACK = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local EVENT_MAP = {
	[Enum.KeyCode.Escape] = NAVIGATE_BACK,
	[Enum.KeyCode.ButtonB] = NAVIGATE_BACK,
}

local function useLuauHeapHelpViewModel(props: Props): LuauHeapHelpView.Props
	local isOpen, setIsOpen = React.useState(false)
	local anchorRef = React.useRef(nil :: GuiObject?)
	local tokens = Foundation.Hooks.useTokens()
	local inputMode = FocusNavigationUtils.useLastInputMode()
	local focusGuiObject = ReactFocusNavigation.useFocusGuiObject()

	local onClose = React.useCallback(function()
		setIsOpen(false)
	end, {})

	local wasOpen = React.useRef(false)
	React.useEffect(function()
		if wasOpen.current and not isOpen and inputMode == "Focus" and anchorRef.current then
			focusGuiObject(anchorRef.current)
		end
		wasOpen.current = isOpen
	end, { isOpen, inputMode, focusGuiObject } :: { unknown })

	local onToggle = React.useCallback(function()
		setIsOpen(function(previous)
			return not previous
		end)
	end, {})

	local eventHandlers = React.useMemo(function(): ReactFocusNavigation.EventHandlerMap
		return {
			[NAVIGATE_BACK] = {
				handler = InputHandlers.onRelease(function(event)
					onClose()
					event:cancel()
				end),
			},
		}
	end, { onClose })

	local focusRef = FocusNavigationUtils.useFocusRoot({
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		isFocusable = isOpen,
		shouldRestoreFocus = false,
		eventMap = EVENT_MAP,
		eventHandlers = eventHandlers,
	})

	local defaultFocusRef, contentRef = ReactFocusNavigation.useDefaultFocusBehavior(focusRef)
	local scrollGuiObject, setScrollGuiObject = React.useState(nil :: ScrollingFrame?)
	local scrollRef = React.useCallback(function(instance: ScrollingFrame?)
		if type(defaultFocusRef) == "function" then
			defaultFocusRef(instance)
		end
		setScrollGuiObject(instance)
	end, { defaultFocusRef })

	React.useEffect(function()
		if isOpen and inputMode == "Focus" and scrollGuiObject then
			focusGuiObject(scrollGuiObject)
		end
	end, { isOpen, inputMode, scrollGuiObject, focusGuiObject } :: { unknown })

	React.useEffect(function()
		if not isOpen then
			return
		end

		-- Mouse-opened help must also handle Back before directional focus enters the popover
		ContextActionService:BindCoreActionAtPriority(BACK_ACTION, function(_, state)
			if state == Enum.UserInputState.End then
				onClose()
			end
			return Enum.ContextActionResult.Sink
		end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB)
		return function()
			ContextActionService:UnbindCoreAction(BACK_ACTION)
		end
	end, { isOpen, onClose } :: { unknown })

	local width = math.min(tokens.Size.Size_2400 * 4, props.viewportSize.X)
	local textWidth = math.max(1, width - tokens.Padding.Medium * 2)
	local fontStyle = tokens.Typography.BodySmall
	local textSize = Foundation.Hooks.useTextSize(props.text, fontStyle, Vector2.new(textWidth, math.huge))
	local textHeight = if textSize then math.ceil(textSize.Y * fontStyle.LineHeight) else fontStyle.FontSize
	local headerStyle = tokens.Typography.LabelSmall
	local headerSize = Foundation.Hooks.useTextSize(
		props.title,
		headerStyle,
		Vector2.new(math.max(1, textWidth - tokens.Size.Size_600 - tokens.Gap.Small), math.huge)
	)
	local headerHeight = math.max(
		tokens.Size.Size_600,
		if headerSize then math.ceil(headerSize.Y * headerStyle.LineHeight) else headerStyle.FontSize
	)

	return {
		title = props.title,
		text = props.text,
		isOpen = isOpen,
		onToggle = onToggle,
		onClose = onClose,
		anchorRef = anchorRef,
		focusRef = contentRef,
		scrollRef = scrollRef,
		showClose = inputMode ~= "Focus",
		width = width,
		contentHeight = textHeight,
		textHeight = math.min(
			textHeight,
			math.max(0, props.viewportSize.Y - tokens.Padding.Medium * 2 - headerHeight - tokens.Gap.Small)
		),
	}
end

return useLuauHeapHelpViewModel
