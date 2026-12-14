local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent
local Dash = require(Packages.Dash)
local Otter = require(Packages.Otter)
local React = require(Packages.React)
local ReactOtter = require(Packages.ReactOtter)
local ReactRoblox = require(Packages.ReactRoblox)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local InternalDrawer = require(Foundation.Components.InternalDrawer)
local InternalDrawerBackdrop = require(Foundation.Enums.InternalDrawerBackdrop)
local InternalDrawerLayout = require(Foundation.Enums.InternalDrawerLayout)
local InternalDrawerShadow = require(Foundation.Enums.InternalDrawerShadow)
local InternalDrawerSide = require(Foundation.Enums.InternalDrawerSide)
local OnCloseCallbackReason = require(Foundation.Enums.OnCloseCallbackReason)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
type OnCloseCallbackReason = OnCloseCallbackReason.OnCloseCallbackReason

local SheetContext = require(script.Parent.SheetContext)
local SheetTypes = require(script.Parent.Types)
type SheetRef = SheetTypes.SheetRef
type SheetProps = SheetTypes.SheetProps
local SheetType = require(script.Parent.SheetType)

local useElevation = require(Foundation.Providers.Elevation.useElevation)
local OwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
type ElevationLayer = ElevationLayer.ElevationLayer
local DialogSize = require(Foundation.Enums.DialogSize)
type DialogSize = DialogSize.DialogSize

local childrenHasFullBleed = require(script.Parent.childrenHasFullBleed)
local useHardwareInsets = require(script.Parent.useHardwareInsets)
local useScreenSize = require(script.Parent.useScreenSize)

local ActionAffordance = require(Foundation.Components.ActionAffordance)
local Backdrop = require(Foundation.Components.Backdrop)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)

local usePreferences = require(Foundation.Providers.Preferences.usePreferences)

type SideSheetProps = {
	displaySize: Enum.DisplaySize,
} & SheetProps

local SIDE_SHEET_WIDTHS: { [DialogSize]: { TARGET_WIDTH: number, MIN: number, MAX: number } } = {
	[DialogSize.Medium] = {
		TARGET_WIDTH = 0.40,
		MIN = 360,
		MAX = 440,
	},
	[DialogSize.Large] = {
		TARGET_WIDTH = 0.5,
		MIN = 440,
		MAX = 640,
	},
}

local defaultProps = {
	testId = "--foundation-sheet",
	size = DialogSize.Medium,
}

local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

local function DrawerSideSheet(sideSheetProps: SideSheetProps, ref: React.Ref<GuiObject>)
	local props = withDefaults(sideSheetProps, defaultProps)
	local tokens = useTokens()
	local elevation = useElevation(ElevationLayer.Sheet, { stackAboveOwner = false })
	local screenSize = useScreenSize()

	local overlay = useOverlay()
	local hardwareInsets = useHardwareInsets(overlay)
	local isSmallDisplay = props.displaySize == Enum.DisplaySize.Small
	local outerBleed = if isSmallDisplay then hardwareInsets.right else 0
	local widthSpec = SIDE_SHEET_WIDTHS[props.size]
	local width = math.clamp(
		screenSize.X * widthSpec.TARGET_WIDTH,
		widthSpec.MIN * tokens.Config.UI.Scale,
		widthSpec.MAX * tokens.Config.UI.Scale
	)

	local isOpen, setIsOpen = React.useState(true)
	local closeSheet = React.useCallback(function()
		setIsOpen(false)
	end, {})
	local onRequestClose = React.useCallback(function(_reason: OnCloseCallbackReason)
		closeSheet()
	end, { closeSheet })

	React.useImperativeHandle(props.sheetRef, function()
		return {
			close = closeSheet,
		}
	end, { closeSheet })

	local hasActionsDivider, setHasActionsDivider = React.useBinding(false)
	local hasHeader, setHasHeader = React.useBinding(false)
	local hasFullBleed = childrenHasFullBleed(props.children)
	local fullBleedHeight, setFullBleedHeight = React.useBinding(0)
	local innerScrollY, setInnerScrollY = React.useBinding(0)

	local closeAffordanceRef = React.useRef(nil) :: React.Ref<GuiObject>
	local contentStartRef, setContentStartRef = React.useState(nil :: React.Ref<GuiObject>?)

	local contextValue = React.useMemo(
		function()
			return {
				actionsHeight = 0,
				setActionsHeight = Dash.noop,
				hasActionsDivider = hasActionsDivider,
				setHasActionsDivider = setHasActionsDivider,
				sheetHeightAvailable = 0,
				setSheetHeightAvailable = Dash.noop,
				safeAreaPadding = 0,
				bottomPadding = 0,
				innerScrollingEnabled = true,
				innerScrollY = innerScrollY,
				setInnerScrollY = setInnerScrollY,
				hasHeader = hasHeader,
				setHasHeader = setHasHeader,
				hasFullBleed = hasFullBleed,
				fullBleedHeight = fullBleedHeight,
				setFullBleedHeight = setFullBleedHeight,
				closeSheet = closeSheet,
				hasRadius = not isSmallDisplay,
				sheetType = SheetType.Side,
				testId = props.testId,
				closeAffordanceRef = closeAffordanceRef,
				contentStartRef = contentStartRef,
				setContentStartRef = setContentStartRef,
			}
		end,
		{
			props.testId,
			closeSheet,
			contentStartRef,
			closeAffordanceRef,
			hasFullBleed,
			isSmallDisplay,
		} :: { unknown }
	)

	return React.createElement(InternalDrawer, {
		elevation = elevation,
		isOpen = isOpen,
		onRequestClose = onRequestClose,
		onCloseComplete = props.onClose,
		side = InternalDrawerSide.End,
		backdrop = InternalDrawerBackdrop.Dismissible,
		width = width,
		outerBleed = outerBleed,
		layout = if isSmallDisplay then InternalDrawerLayout.FullBleed else InternalDrawerLayout.Inset,
		shadow = InternalDrawerShadow.Overlay300,
		backgroundColor = "bg-surface-100",
		scrolls = false,
		testId = props.testId,
		ref = ref,
	}, {
		Content = React.createElement(View, {
			tag = "size-full",
		}, {
			Body = React.createElement(
				View,
				{
					tag = "col items-center size-full-full clip",
				},
				React.createElement(SheetContext.Provider, {
					value = contextValue,
				}, props.children)
			),
			CloseAffordance = if Flags.FoundationDeprecateCloseAffordance
				then React.createElement(ActionAffordance, {
					onActivated = closeSheet,
					action = ActionAffordanceAction.Dismiss,
					ref = closeAffordanceRef,
					NextSelectionDown = contentStartRef,
					variant = if hasFullBleed
						then ActionAffordanceVariant.OverMedia
						else ActionAffordanceVariant.Utility,
					Position = UDim2.new(1, -tokens.Margin.Small, 0, tokens.Margin.Small),
					AnchorPoint = Vector2.new(1, 0),
					Visible = hasHeader:map(function(value: boolean)
						return not value
					end),
					testId = `{props.testId}--close-affordance`,
				})
				else React.createElement(CloseAffordance, {
					onActivated = closeSheet,
					ref = closeAffordanceRef,
					NextSelectionDown = contentStartRef,
					variant = if hasFullBleed then CloseAffordanceVariant.OverMedia else CloseAffordanceVariant.Utility,
					Position = UDim2.new(1, -tokens.Margin.Small, 0, tokens.Margin.Small),
					AnchorPoint = Vector2.new(1, 0),
					Visible = hasHeader:map(function(value: boolean)
						return not value
					end),
					testId = `{props.testId}--close-affordance`,
				}),
		}),
	})
end

local function SideSheet(sideSheetProps: SideSheetProps, ref: React.Ref<GuiObject>)
	local props = withDefaults(sideSheetProps, defaultProps)
	local overlay = useOverlay()
	local tokens = useTokens()
	local elevation = useElevation(ElevationLayer.Sheet, { stackAboveOwner = false })
	local preferences = usePreferences()
	local reducedMotion = preferences.reducedMotion

	local hardwareInsets = useHardwareInsets(overlay)
	local screenSize = useScreenSize()
	local safeAreaPadding = hardwareInsets.right

	local isSmallDisplay = props.displaySize == Enum.DisplaySize.Small

	local targetWidth = SIDE_SHEET_WIDTHS[props.size].TARGET_WIDTH
	local minWidth = SIDE_SHEET_WIDTHS[props.size].MIN * tokens.Config.UI.Scale
	local maxWidth = SIDE_SHEET_WIDTHS[props.size].MAX * tokens.Config.UI.Scale

	local width = math.clamp(screenSize.X * targetWidth, minWidth, maxWidth)
	local sheetPadding = tokens.Padding.Medium

	local closing = React.useRef(false)
	local backdropTransparency, setBackdropTransparencyGoal = useAnimatedBinding(1, function()
		if closing.current then
			props.onClose()
		end
	end)

	local closedPosition = -(safeAreaPadding + if isSmallDisplay then 0 else sheetPadding)
	local rightPosition, setRightPositionGoal = useAnimatedBinding(closedPosition)

	local hasActionsDivider, setHasActionsDivider = React.useBinding(false)
	local hasHeader, setHasHeader = React.useBinding(false)
	local hasFullBleed = childrenHasFullBleed(props.children)
	local fullBleedHeight, setFullBleedHeight = React.useBinding(0)

	local innerScrollY, setInnerScrollY = React.useBinding(0)

	local closeAffordanceRef = React.useRef(nil) :: React.Ref<GuiObject>
	local contentStartRef, setContentStartRef = React.useState(nil :: React.Ref<GuiObject>?)

	-- lute-lint-ignore(exhaustiveDeps) tokens.Ease and tokens.Time are stable between colorModes
	React.useEffect(function()
		if reducedMotion then
			setRightPositionGoal(Otter.instant(width) :: Otter.Goal<any>)
			setBackdropTransparencyGoal(Otter.instant(0) :: Otter.Goal<any>)
		else
			setRightPositionGoal(Otter.ease(width, {
				easingStyle = tokens.Ease.StandardOut,
				duration = tokens.Time.Time_300,
			}))
			setBackdropTransparencyGoal(Otter.ease(0, {
				duration = tokens.Time.Time_100,
			}))
		end
	end, { width, reducedMotion } :: { unknown })

	-- lute-lint-ignore(exhaustiveDeps) tokens.Ease and tokens.Time are stable between colorModes
	local closeSheet = React.useCallback(function()
		if closing.current then
			return
		end
		if reducedMotion then
			closing.current = true
			setRightPositionGoal(Otter.instant(closedPosition))
			setBackdropTransparencyGoal(Otter.instant(1))
		else
			setRightPositionGoal(Otter.ease(closedPosition, {
				easingStyle = tokens.Ease.StandardIn,
				duration = tokens.Time.Time_100,
			}))
			setBackdropTransparencyGoal(Otter.ease(1, {
				duration = tokens.Time.Time_100,
			}))
			closing.current = true
		end
	end, { closedPosition, reducedMotion } :: { unknown })

	-- lute-lint-ignore(exhaustiveDeps) UIBLOX-5675
	React.useImperativeHandle(props.sheetRef, function()
		return {
			close = closeSheet,
		}
	end, {})

	local sheetSize = UDim2.new(
		0,
		width + if isSmallDisplay then safeAreaPadding else 0,
		1,
		if isSmallDisplay then 0 else -sheetPadding * 2
	)

	local sheetPosition = rightPosition:map(function(value: number)
		return UDim2.new(
			1,
			if isSmallDisplay then -value else -(value + sheetPadding),
			0,
			if isSmallDisplay then 0 else sheetPadding
		)
	end)

	local contextValue = React.useMemo(
		function()
			return {
				actionsHeight = 0,
				setActionsHeight = Dash.noop,
				hasActionsDivider = hasActionsDivider,
				setHasActionsDivider = setHasActionsDivider,
				sheetHeightAvailable = 0,
				setSheetHeightAvailable = Dash.noop,
				safeAreaPadding = 0,
				bottomPadding = 0,
				innerScrollingEnabled = true,
				innerScrollY = innerScrollY,
				setInnerScrollY = setInnerScrollY,
				hasHeader = hasHeader,
				setHasHeader = setHasHeader,
				hasFullBleed = hasFullBleed,
				fullBleedHeight = fullBleedHeight,
				setFullBleedHeight = setFullBleedHeight,
				closeSheet = closeSheet,
				hasRadius = not isSmallDisplay,
				sheetType = SheetType.Side,
				testId = props.testId,
				closeAffordanceRef = closeAffordanceRef,
				contentStartRef = contentStartRef,
				setContentStartRef = setContentStartRef,
			}
		end,
		{
			props.testId,
			closeSheet,
			contentStartRef,
			closeAffordanceRef,
			hasFullBleed,
			isSmallDisplay,
		} :: { unknown }
	)

	return overlay
		and ReactRoblox.createPortal(
			React.createElement(View, {
				ZIndex = elevation.zIndex,
				tag = "size-full",
				testId = `{props.testId}--surface`,
			}, {
				Sheet = React.createElement(View, {
					Size = sheetSize,
					Position = sheetPosition,
					ClipsDescendants = true,
					ZIndex = 3,
					padding = if isSmallDisplay and safeAreaPadding > 0
						then {
							right = UDim.new(0, safeAreaPadding),
						}
						else nil,
					stateLayer = {
						affordance = StateLayerAffordance.None,
					},
					-- Needed to sink the onActivated event to the backdrop
					onActivated = Dash.noop,
					ref = ref,
					selection = SheetTypes.nonSelectable,
					selectionGroup = SheetTypes.isolatedSelectionGroup,
					tag = {
						["stroke-standard stroke-default bg-surface-100"] = true,
						["radius-large"] = not isSmallDisplay,
					},
					testId = props.testId,
				}, {
					Content = React.createElement(
						View,
						{
							tag = "col items-center size-full-full clip",
						},
						React.createElement(SheetContext.Provider, {
							value = contextValue,
						}, React.createElement(OwnerScope, { owner = elevation }, props.children))
					),
					CloseAffordance = if Flags.FoundationDeprecateCloseAffordance
						then React.createElement(ActionAffordance, {
							onActivated = closeSheet,
							action = ActionAffordanceAction.Dismiss,
							ref = closeAffordanceRef,
							NextSelectionDown = contentStartRef,
							variant = if hasFullBleed
								then ActionAffordanceVariant.OverMedia
								else ActionAffordanceVariant.Utility,
							Position = UDim2.new(1, -tokens.Margin.Small, 0, tokens.Margin.Small),
							AnchorPoint = Vector2.new(1, 0),
							Visible = hasHeader:map(function(value: boolean)
								return not value
							end),
							testId = `{props.testId}--close-affordance`,
						})
						else React.createElement(CloseAffordance, {
							onActivated = closeSheet,
							ref = closeAffordanceRef,
							NextSelectionDown = contentStartRef,
							variant = if hasFullBleed
								then CloseAffordanceVariant.OverMedia
								else CloseAffordanceVariant.Utility,
							Position = UDim2.new(1, -tokens.Margin.Small, 0, tokens.Margin.Small),
							AnchorPoint = Vector2.new(1, 0),
							Visible = hasHeader:map(function(value: boolean)
								return not value
							end),
							testId = `{props.testId}--close-affordance`,
						}),
				}),
				Shadow = React.createElement(Image, {
					Image = SHADOW_IMAGE,
					Size = sheetSize + UDim2.fromOffset(SHADOW_SIZE * 2, SHADOW_SIZE * 2),
					Position = sheetPosition:map(function(value: UDim2)
						return value + UDim2.fromOffset(-SHADOW_SIZE, -SHADOW_SIZE)
					end),
					ZIndex = 2,
					slice = {
						center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE + 1, SHADOW_SIZE + 1),
						scale = 2,
					},
					imageStyle = tokens.Color.Extended.Black.Black_10,
				}),
				Backdrop = if Flags.FoundationSideSheetInternalBackdrop
					then React.createElement(Backdrop, {
						transparency = backdropTransparency,
						onActivated = closeSheet,
						ZIndex = 1,
						testId = `{props.testId}--backdrop`,
					})
					else React.createElement(View, {
						Size = UDim2.fromScale(2, 2),
						Position = UDim2.fromScale(-0.5, -0.5),
						ZIndex = 1,
						stateLayer = {
							affordance = StateLayerAffordance.None,
						},
						backgroundStyle = backdropTransparency:map(function(value: number)
							return {
								Color3 = tokens.Color.Common.Backdrop.Color3,
								Transparency = math.lerp(tokens.Color.Common.Backdrop.Transparency, 1, value),
							}
						end),
						onActivated = closeSheet,
						testId = `{props.testId}--backdrop`,
					}),
			}),
			overlay
		)
end

return React.memo(React.forwardRef(if Flags.FoundationSideSheetInternalDrawer then DrawerSideSheet else SideSheet))
