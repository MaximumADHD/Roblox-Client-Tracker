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
local Flags = require(Foundation.Utility.Flags)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local DIALOG_SIZES = require(Foundation.Components.Dialog.useDialogVariants).DIALOG_SIZES
local Constants = require(Foundation.Constants)
local DialogSize = require(Foundation.Enums.DialogSize)
type DialogSize = DialogSize.DialogSize
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
type ElevationLayer = ElevationLayer.ElevationLayer
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local OwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope

local usePreferences = require(Foundation.Providers.Preferences.usePreferences)

local SheetContext = require(script.Parent.SheetContext)
local SheetTypes = require(script.Parent.Types)
type SheetRef = SheetTypes.SheetRef
type SheetProps = SheetTypes.SheetProps
local SheetType = require(script.Parent.SheetType)

local childrenHasFullBleed = require(script.Parent.childrenHasFullBleed)

local ActionAffordance = require(Foundation.Components.ActionAffordance)
local Backdrop = require(Foundation.Components.Backdrop)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)

type CenterSheetProps = SheetProps

local HEIGHT = 600

local defaultProps = {
	size = DialogSize.Medium,
	testId = "--foundation-sheet",
}

local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

local function CenterSheet(centerSheetProps: CenterSheetProps, ref: React.Ref<GuiObject>)
	local props = withDefaults(centerSheetProps, defaultProps)
	local overlay = useOverlay()
	local tokens = useTokens()
	local elevation = useElevation(ElevationLayer.Sheet, { stackAboveOwner = false })

	local preferences = usePreferences()
	local reducedMotion = preferences.reducedMotion

	local width = useScaledValue(DIALOG_SIZES[props.size])
	local maxHeight = useScaledValue(HEIGHT)
	local animationOffset = tokens.Size.Size_800

	-- Track the maximum available height based on viewport size
	local maxAvailableHeight, setMaxAvailableHeight = React.useBinding(maxHeight)

	local sheetContentHeight = if maxAvailableHeight
		then maxAvailableHeight:map(function(value: number): number?
			if props.centerSheetHeight then
				if props.centerSheetHeight > 0 and props.centerSheetHeight <= 1 then
					return value * props.centerSheetHeight
				elseif props.centerSheetHeight > 1 then
					return math.min(props.centerSheetHeight, value)
				end
			end
			return nil
		end)
		else nil

	local animating, setAnimating = React.useState(true)

	local closing = React.useRef(false)
	local backdropTransparency, setBackdropTransparencyGoal = useAnimatedBinding(1, function()
		if closing.current then
			props.onClose()
		end
	end)

	local bottomPosition, setBottomPositionGoal = useAnimatedBinding(animationOffset, function()
		-- Stay faded until onClose unmounts the sheet, so it does not flash back as an opaque Frame.
		if Flags.FoundationCenterSheetOverlayShadow and closing.current then
			return
		end
		setAnimating(false)
	end)

	local hasActionsDivider, setHasActionsDivider = React.useBinding(false)
	local hasHeader, setHasHeader = React.useBinding(false)
	local hasFullBleed = childrenHasFullBleed(props.children)
	local fullBleedHeight, setFullBleedHeight = React.useBinding(0)

	local innerScrollY, setInnerScrollY = React.useBinding(0)
	local sheetHeight, setSheetHeight = React.useBinding(0)

	local closeAffordanceRef = React.useRef(nil) :: React.Ref<GuiObject>
	local contentStartRef, setContentStartRef = React.useState(nil :: React.Ref<GuiObject>?)

	-- Stable container for sheet content prevents children from remounting when
	-- GroupTransparency toggles and the host swaps (CanvasGroup <-> Frame).
	local stableContainer = React.useMemo(function()
		local frame = Instance.new("Frame")
		frame.BackgroundTransparency = 1
		frame.BorderSizePixel = 0
		frame.AutomaticSize = Enum.AutomaticSize.XY
		return frame
	end, {})
	React.useEffect(function()
		return function()
			stableContainer:Destroy()
		end
	end, {})

	-- Imperatively reparent the stable container under whichever host the View creates.
	local sheetContainerRef = React.useCallback(function(rbx: GuiObject?)
		if rbx then
			stableContainer.Parent = rbx
		else
			-- Rescue the stable container before React destroys the old host,
			-- which would otherwise cascade-destroy all descendants.
			stableContainer.Parent = nil
		end
	end, {})

	-- lute-lint-ignore(exhaustiveDeps) tokens.Ease and tokens.Time are stable between colorModes
	React.useEffect(function()
		if reducedMotion then
			setBottomPositionGoal(Otter.instant(0) :: Otter.Goal<any>)
			setBackdropTransparencyGoal(Otter.instant(0) :: Otter.Goal<any>)
		else
			setBottomPositionGoal(Otter.ease(0, {
				easingStyle = tokens.Ease.StandardOut,
				duration = tokens.Time.Time_300,
			}))
			setBackdropTransparencyGoal(Otter.ease(0, {
				duration = tokens.Time.Time_100,
			}))
		end
	end, {})

	-- lute-lint-ignore(exhaustiveDeps) tokens.Ease and tokens.Time are stable between colorModes
	local closeSheet = React.useCallback(function()
		if closing.current then
			return
		end
		if reducedMotion then
			closing.current = true
			setBottomPositionGoal(Otter.instant(animationOffset))
			setBackdropTransparencyGoal(Otter.instant(1))
		else
			setBottomPositionGoal(Otter.ease(animationOffset, {
				easingStyle = tokens.Ease.StandardIn,
				duration = tokens.Time.Time_100,
			}))
			setBackdropTransparencyGoal(Otter.ease(1, {
				duration = tokens.Time.Time_100,
			}))
			setAnimating(true)
			closing.current = true
		end
	end, { animationOffset, reducedMotion } :: { unknown })

	-- lute-lint-ignore(exhaustiveDeps) UIBLOX-5675
	React.useImperativeHandle(props.sheetRef, function()
		return {
			close = closeSheet,
		}
	end, {})

	local contextValue = React.useMemo(
		function()
			return {
				actionsHeight = 0,
				setActionsHeight = Dash.noop,
				hasActionsDivider = hasActionsDivider,
				setHasActionsDivider = setHasActionsDivider,
				sheetContentHeight = sheetContentHeight,
				setSheetContentHeight = Dash.noop,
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
				hasRadius = true,
				sheetType = SheetType.Center,
				testId = props.testId,
				closeAffordanceRef = closeAffordanceRef,
				contentStartRef = contentStartRef,
				setContentStartRef = setContentStartRef,
			}
		end,
		{ props.testId, closeSheet, contentStartRef, closeAffordanceRef, sheetContentHeight, hasFullBleed } :: { unknown }
	)

	local SheetNode = React.createElement(View, {
		ClipsDescendants = true,
		Size = if props.centerSheetHeight and sheetContentHeight
			then sheetContentHeight:map(function(value: number?)
				return if value then UDim2.new(1, 0, 0, value) else nil
			end)
			else nil,
		sizeConstraint = if props.centerSheetHeight and maxAvailableHeight
			then {
				MaxSize = maxAvailableHeight:map(function(value: number)
					return Vector2.new(math.huge, value)
				end),
			}
			else nil,
		stateLayer = {
			affordance = StateLayerAffordance.None,
		},
		ZIndex = 2,
		-- Needed to sink the onActivated event to the backdrop
		onActivated = Dash.noop,
		onAbsoluteSizeChanged = function(rbx: GuiObject)
			setSheetHeight(rbx.AbsoluteSize.Y)
		end,
		ref = ref,
		selection = SheetTypes.nonSelectable,
		selectionGroup = SheetTypes.isolatedSelectionGroup,
		tag = {
			-- lute-lint-ignore(formatFoundationTags) UIBLOX-5675
			["bg-surface-100 stroke-default stroke-standard radius-large"] = true,
			["size-full-0 auto-y"] = props.centerSheetHeight == nil,
		},
		testId = props.testId,
	}, {
		Content = React.createElement(
			View,
			{
				Size = if props.centerSheetHeight and sheetContentHeight
					then sheetContentHeight:map(function(value: number?)
						return if value then UDim2.new(1, 0, 0, value) else nil
					end)
					else nil,
				tag = "col items-center size-full-0 auto-y clip",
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
				variant = if hasFullBleed then ActionAffordanceVariant.OverMedia else ActionAffordanceVariant.Utility,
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
	})

	local ShadowNode = if Flags.FoundationCenterSheetOverlayShadow
		then React.createElement(View, {
			-- lute-lint-ignore(mixedTagStrings) UIBLOX-5675
			tag = "shadow-overlay-300 radius-large",
			Size = sheetHeight:map(function(value: number)
				return UDim2.new(1, 0, 0, value)
			end),
			ZIndex = 1,
			testId = `{props.testId}--shadow`,
		})
		else React.createElement(Image, {
			Image = SHADOW_IMAGE,
			Size = sheetHeight:map(function(value: number)
				return UDim2.new(1, SHADOW_SIZE * 2, 0, value + SHADOW_SIZE * 2)
			end),
			Position = UDim2.new(0, -SHADOW_SIZE, 0.5, 0),
			ZIndex = 1,
			slice = {
				center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE + 1, SHADOW_SIZE + 1),
				scale = 2,
			},
			imageStyle = tokens.Color.Extended.Black.Black_10,
			tag = "anchor-center-left",
		})

	return overlay
		and React.createElement(React.Fragment, nil, {
			OverlayPortal = ReactRoblox.createPortal(
				React.createElement(View, {
					ZIndex = elevation.zIndex,
					tag = "size-full",
					testId = `{props.testId}--surface`,
				}, {
					ShadowHost = if Flags.FoundationCenterSheetOverlayShadow
						then React.createElement(View, {
							ZIndex = 2,
							sizeConstraint = {
								MaxSize = Vector2.new(
									width + math.max(0, tokens.Size.Size_1400 - tokens.Padding.Medium) * 2,
									maxHeight
										+ math.max(0, tokens.Size.Size_1400 - tokens.Padding.Medium)
										+ math.max(
											0,
											tokens.Size.Size_1400 + tokens.Size.Size_1200 - tokens.Padding.Medium
										)
								),
							},
							Position = bottomPosition:map(function(value: number)
								return UDim2.new(0.5, 0, 0.5, value)
							end),
							tag = "anchor-center-center size-full",
							testId = `{props.testId}--shadow-host`,
							-- The sheet stays at its own size. This larger host keeps the overlay blur inside the CanvasGroup while it fades.
							GroupTransparency = if animating
								then bottomPosition:map(function(value: number)
									return value / animationOffset
								end)
								else nil,
							-- Bound rather than state-driven, so an instant reduced-motion close hides the host without waiting for a render.
							-- Keyed on closing so the host stays hit-testable before the open animation first steps.
							-- closeSheet must set closing.current before issuing the instant goal.
							Visible = bottomPosition:map(function(value: number)
								return not (closing.current and value >= animationOffset)
							end),
						}, {
							SheetContainer = React.createElement(View, {
								ref = sheetContainerRef,
								ZIndex = 2,
								sizeConstraint = {
									MaxSize = Vector2.new(width, maxHeight),
								},
								Position = UDim2.fromScale(0.5, 0.5),
								tag = "col align-y-center anchor-center-center size-full padding-medium",
								testId = `{props.testId}--center-sheet-container`,
								onAbsoluteSizeChanged = function(rbx: GuiObject)
									local padding = tokens.Margin.Medium * 2
									setMaxAvailableHeight(math.min(rbx.AbsoluteSize.Y - padding, maxHeight))
								end,
							}, nil),
						})
						else nil,
					SheetContainer = if Flags.FoundationCenterSheetOverlayShadow
						then nil
						else React.createElement(View, {
							ref = sheetContainerRef,
							ZIndex = 2,
							sizeConstraint = {
								MaxSize = Vector2.new(width, maxHeight),
							},
							Position = bottomPosition:map(function(value: number)
								return UDim2.new(0.5, 0, 0.5, value)
							end),
							tag = "col align-y-center anchor-center-center size-full padding-medium",
							testId = `{props.testId}--center-sheet-container`,
							GroupTransparency = if animating
								then bottomPosition:map(function(value: number)
									return value / animationOffset
								end)
								else nil,
							onAbsoluteSizeChanged = function(rbx: GuiObject)
								local padding = tokens.Margin.Medium * 2
								setMaxAvailableHeight(math.min(rbx.AbsoluteSize.Y - padding, maxHeight))
							end,
						}, nil),
					Backdrop = if Flags.FoundationCenterSheetInternalBackdrop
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
			),
			SheetContent = ReactRoblox.createPortal({
				Sheet = SheetNode,
				Shadow = ShadowNode,
			}, stableContainer),
		})
end

return React.memo(React.forwardRef(CenterSheet))
