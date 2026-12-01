local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local Constants = require(Foundation.Constants)
local Dash = require(Packages.Dash)
local Flags = require(Foundation.Utility.Flags)
local Image = require(Foundation.Components.Image)
local PopoverContext = require(script.Parent.Parent.PopoverContext)
local View = require(Foundation.Components.View)
local isPointInGuiObjectBounds = require(Foundation.Utility.isPointInGuiObjectBounds)
local useFloating = require(script.Parent.Parent.useFloating)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local usePointerPosition = require(Foundation.Utility.usePointerPosition)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)

local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local React = require(Packages.React)
local ReactRoblox = require(Packages.ReactRoblox)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local Types = require(Foundation.Components.Types)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local OwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
type ElevationLayer = ElevationLayer.ElevationLayer

type Selection = Types.Selection

type PopoverSide = PopoverSide.PopoverSide
type PopoverAlign = PopoverAlign.PopoverAlign
type Radius = Radius.Radius

type SideConfig = useFloating.SideConfig
type AlignConfig = useFloating.AlignConfig

export type PopoverContentProps = {
	-- The side the popover should be anchored to.
	side: SideConfig?,
	-- The alignment of the popover relative to the anchor.
	align: AlignConfig?,
	-- Whether the popover should have an arrow.
	hasArrow: boolean?,
	-- Whether a plugin popover can receive keyboard focus.
	isFocusable: boolean?,
	-- Temporary opt-in for flagged input sinking. This will be removed when the behavior is finalized.
	DO_NOT_USE_hasContentInputSink: boolean?,
	-- Callback for when the backdrop is pressed. Does not swallow the press event.
	onPressedOutside: () -> ()?,
	-- Selection behavior
	selection: Selection?,
	-- Gamepad selection group configuration for the popover surface. Defaults to trap focus.
	selectionGroup: Types.Bindable<boolean>? | Types.SelectionGroup?,
	-- Fill color of the popover surface.
	backgroundStyle: Types.ColorStyle?,
	-- Corner radius of the popover surface. Defaults to `Radius.Medium`.
	radius: (typeof(Radius.Small) | typeof(Radius.Medium) | typeof(Radius.Circle))?,
	-- Content shown inside the popover.
	children: React.ReactNode,
	-- Studio plugins only. Retains hidden content after the first open to avoid mounting it again. Hidden content retains state, instances, and active effects. Defaults to false.
	keepMounted: boolean?,
}

local defaultProps = {
	side = PopoverSide.Bottom,
	align = PopoverAlign.Center,
	hasArrow = true,
	selection = Constants.MODAL.DISABLE_SELECTION,
	selectionGroup = Constants.MODAL.TRAP_FOCUS,
	radius = Radius.Medium,
}

local radiusToTag: { [Radius]: string } = {
	[Radius.Small] = "radius-small",
	[Radius.Medium] = "radius-medium",
	[Radius.Circle] = "radius-circle",
}

local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE
local SHADOW_VERTICAL_OFFSET = 2

local function PopoverContent(contentProps: PopoverContentProps, forwardedRef: React.Ref<GuiObject>?)
	local props = withDefaults(contentProps, defaultProps)
	local popoverContext = React.useContext(PopoverContext)
	local hasGuiObjectAnchor = typeof(popoverContext.anchor) == "Instance"
	local hasArrow = if hasGuiObjectAnchor then props.hasArrow else false
	local overlay = useOverlay()

	local tokens = useTokens()
	local elevation = useElevation(ElevationLayer.Popover, { stackAboveOwner = true })

	local arrowSide = tokens.Size.Size_200
	local arrowWidth = arrowSide * math.sqrt(2) -- The diagonal of a square is sqrt(2) times the side length
	local arrowHeight = arrowWidth / 2
	local backgroundStyle = props.backgroundStyle or tokens.Color.Surface.Surface_100

	local contentInstance, setContentInstance = React.useState(nil :: GuiObject?)
	local backdropInstance, setBackdropInstance = React.useState(nil :: GuiObject?)
	local pointerPosition = usePointerPosition(backdropInstance)

	React.useImperativeHandle(forwardedRef, function()
		return contentInstance
	end, { contentInstance })

	local position, isVisible, contentSize, arrowPosition, screenSize, anchorPoint = useFloating(
		popoverContext.isOpen,
		popoverContext.anchor,
		contentInstance,
		overlay,
		props.side,
		props.align,
		if hasArrow then arrowHeight else 0
	)

	local backdropListener = React.useRef(nil :: RBXScriptConnection?)

	-- lute-lint-ignore(exhaustiveDeps) UIBLOX-5675
	local backdropCallback = React.useCallback(function(instance: GuiObject?)
		if backdropListener.current then
			backdropListener.current:Disconnect()
		end
		setBackdropInstance(instance)

		if instance ~= nil and props.onPressedOutside then
			backdropListener.current = instance:GetPropertyChangedSignal("GuiState"):Connect(function()
				if instance.GuiState == Enum.GuiState.Press then
					if popoverContext.anchor and hasGuiObjectAnchor then
						local anchor = popoverContext.anchor :: GuiObject
						local pointerPositionValue = pointerPosition:getValue()
						local isPointerWithinAnchorBounds = isPointInGuiObjectBounds(anchor, pointerPositionValue)

						if isPointerWithinAnchorBounds then
							return
						end

						if anchor.GuiState ~= Enum.GuiState.Idle then
							return
						end
					end

					-- Otherwise, treat as outside click
					props.onPressedOutside()
				end
			end)
		end
	end, { props.onPressedOutside, popoverContext.anchor } :: { unknown })

	React.useEffect(function()
		return function()
			if backdropListener.current then
				backdropListener.current:Disconnect()
			end
		end
	end, {})

	-- An AutomaticSize frame with a non-zero AnchorPoint hits the quantum-GUI "jello" behavior, so
	-- align = End (AnchorPoint.X = 1) can render at a different size than Start/Center. Bake the anchor
	-- offset into the position instead, keeping the content frame anchored at (0, 0) for every alignment.
	local contentPosition
	if Flags.FoundationPopoverContentAnchorFix then
		contentPosition = React.joinBindings({ position, anchorPoint, contentSize })
			:map(function(values: { any }): UDim2
				local positionValue = values[1] :: Vector2
				local anchorPointValue = values[2] :: Vector2
				local sizeValue = values[3] :: UDim2
				return UDim2.fromOffset(
					positionValue.X - anchorPointValue.X * sizeValue.X.Offset,
					positionValue.Y - anchorPointValue.Y * sizeValue.Y.Offset
				)
			end)
	end

	local shouldRenderPopover = popoverContext.isOpen
	local content = if shouldRenderPopover
		then React.createElement(View, {
			ZIndex = elevation.zIndex,
			tag = "size-full",
			Visible = isVisible,
			testId = `{popoverContext.testId}--container`,
		}, {
			Backdrop = if props.onPressedOutside and popoverContext.isOpen
				then React.createElement(View, {
					ZIndex = 1,
					stateLayer = {
						affordance = StateLayerAffordance.None,
					},
					Size = UDim2.fromScale(2, 2),
					tag = "position-center-center anchor-center-center",
					ref = backdropCallback,
					testId = `{popoverContext.testId}--backdrop`,
				})
				else nil,
			Shadow = if Flags.FoundationPopoverOverlayShadow
				then React.createElement(View, {
					AnchorPoint = anchorPoint,
					Size = contentSize,
					Position = position:map(function(value: Vector2)
						return UDim2.fromOffset(value.X, value.Y)
					end),
					ZIndex = 2,
					tag = `shadow-overlay-300 {radiusToTag[props.radius]}`,
					testId = `{popoverContext.testId}--shadow`,
				})
				else React.createElement(Image, {
					AnchorPoint = anchorPoint,
					Image = SHADOW_IMAGE,
					Size = contentSize:map(function(value: UDim2)
						return value + UDim2.fromOffset(SHADOW_SIZE, SHADOW_SIZE)
					end),
					Position = React.joinBindings({ position, anchorPoint }):map(function(values: { Vector2 })
						local xShift = if values[2].X == 0 then -1 else 1
						local yShift = if values[2].Y == 0 then -1 else 1
						return UDim2.fromOffset(
							values[1].X + SHADOW_SIZE / 2 * xShift,
							values[1].Y + SHADOW_SIZE / 2 * yShift + SHADOW_VERTICAL_OFFSET
						)
					end),
					ZIndex = 2,
					slice = {
						center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE + 1, SHADOW_SIZE + 1),
					},
					imageStyle = tokens.Color.Extended.Black.Black_20,
					testId = `{popoverContext.testId}--shadow`,
				}),
			Arrow = if hasArrow
				then React.createElement(View, {
					Size = UDim2.fromOffset(arrowSide, arrowSide),
					Position = arrowPosition:map(function(value: Vector2)
						return UDim2.fromOffset(value.X, value.Y)
					end),
					Rotation = 45,
					ZIndex = 3,
					backgroundStyle = backgroundStyle,
					tag = "anchor-center-center",
					testId = `{popoverContext.testId}--arrow`,
				})
				else nil,
			Content = React.createElement(View, {
				AnchorPoint = if Flags.FoundationPopoverContentAnchorFix then Vector2.zero else anchorPoint,
				Position = if Flags.FoundationPopoverContentAnchorFix
					then contentPosition
					else position:map(function(value: Vector2)
						return UDim2.fromOffset(value.X, value.Y)
					end),
				selection = props.selection,
				selectionGroup = props.selectionGroup,
				sizeConstraint = {
					MaxSize = screenSize,
				},
				stateLayer = {
					affordance = StateLayerAffordance.None,
				},
				ZIndex = 4,
				-- Prevent content presses from propagating to the backdrop or underlying UI
				onActivated = if props.onPressedOutside or props.DO_NOT_USE_hasContentInputSink then Dash.noop else nil,
				backgroundStyle = backgroundStyle,
				tag = `auto-xy {radiusToTag[props.radius]}`,
				ref = setContentInstance,
				testId = `{popoverContext.testId}--content`,
			}, React.createElement(OwnerScope, { owner = elevation }, props.children)),
		})
		else nil

	if overlay == nil then
		return content
	end

	return ReactRoblox.createPortal(content, overlay)
end

return React.forwardRef(PopoverContent)
