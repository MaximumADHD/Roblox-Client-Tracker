local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local StatusIndicator = require(Foundation.Components.StatusIndicator)
local Types = require(Foundation.Components.Types)
local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local getStatusIndicatorMaskWidth = require(Foundation.Components.StatusIndicator.getStatusIndicatorMaskWidth)
local getStatusIndicatorSize = require(Foundation.Components.StatusIndicator.getStatusIndicatorSize)
local joinBindables = require(Foundation.Utility.joinBindables)
local useIconButtonIndicatorVariants = require(script.Parent.useIconButtonIndicatorVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local ControlState = require(Foundation.Enums.ControlState)
local IconButtonIndicatorType = require(Foundation.Enums.IconButtonIndicatorType)
local InputSize = require(Foundation.Enums.InputSize)
local StateLayerMode = require(Foundation.Enums.StateLayerMode)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)

type Bindable<T> = Types.Bindable<T>
type ButtonVariant = ButtonVariant.ButtonVariant
type ColorStyle = Types.ColorStyle
type ColorStyleValue = Types.ColorStyleValue
type ControlState = ControlState.ControlState
type IconButtonIndicatorType = IconButtonIndicatorType.IconButtonIndicatorType
type InputSize = InputSize.InputSize
type StateLayerMode = StateLayerMode.StateLayerMode

export type IconButtonIndicator = {
	-- What the indicator signals and where it sits: `Activity` is a top-right dot or count, `Status` a small bottom-right dot. Defaults to `Activity`.
	type: IconButtonIndicatorType?,
	-- Count shown in an `Activity` indicator; omit it for a dot. Small and XSmall buttons, and `Status` indicators, always show a dot.
	value: Bindable<number>?,
	-- Highest count shown before the indicator reads `max+`. Defaults to unlimited.
	max: number?,
	-- Set when the button sits over media or imagery, where no mask color would match; drops the mask. Implied when the button's `variant` is `OverMedia`. Defaults to `false`.
	isOverMedia: boolean?,
	-- Ring drawn around the indicator to separate it from the surface behind the button. Defaults to `Surface_0`; ignored over media.
	mask: ColorStyle?,
}

type IconButtonIndicatorProps = {
	indicator: IconButtonIndicator,
	buttonSize: InputSize,
	buttonVariant: ButtonVariant,
	isCircular: boolean,
	buttonHalfSize: number,
	buttonRadius: number,
	-- The button's interaction state. A button without a backplate tints the area behind the indicator with it,
	-- so the mask takes on the same tint.
	controlState: React.Binding<ControlState>,
	stateLayerMode: Bindable<StateLayerMode>?,
	testId: string,
}

local function IconButtonIndicator(props: IconButtonIndicatorProps)
	local tokens = useTokens()
	local indicator = props.indicator

	-- A Utility button has no backplate, so its indicator hugs the icon instead, even when circular.
	local hasBackplate = props.buttonVariant ~= ButtonVariant.Utility
	local isOverMedia = if indicator.isOverMedia ~= nil
		then indicator.isOverMedia
		else props.buttonVariant == ButtonVariant.OverMedia
	local indicatorType: IconButtonIndicatorType = indicator.type or IconButtonIndicatorType.Activity
	-- A count exists only on Medium and Large buttons; elsewhere a passed value falls back to the Activity dot.
	local count = if indicatorType == IconButtonIndicatorType.Activity
			and (props.buttonSize == InputSize.Medium or props.buttonSize == InputSize.Large)
		then indicator.value
		else nil
	local variantProps = useIconButtonIndicatorVariants(
		tokens,
		props.buttonSize,
		hasBackplate,
		props.isCircular,
		indicatorType,
		count ~= nil,
		isOverMedia
	)
	-- UDim offsets truncate, so round to the nearest pixel instead.
	local pixelOffset = math.round(variantProps.offset)

	-- The state layer only tints the button's own rounded shape, so a mask that reaches past it would sit partly
	-- over the untinted surface; it keeps the surface color instead. The indicator sits on the diagonal, so the
	-- ring has to fit both toward the sides and toward the corner.
	local ringRadius = getStatusIndicatorSize(tokens, variantProps.size, count ~= nil) / 2
		+ getStatusIndicatorMaskWidth(tokens)
	local cornerRadius = math.min(props.buttonRadius, props.buttonHalfSize)
	local cornerReach = math.sqrt(2) * (props.buttonHalfSize - cornerRadius) + cornerRadius
	local isWithinButton = pixelOffset + ringRadius <= props.buttonHalfSize
		and math.sqrt(2) * pixelOffset + ringRadius <= cornerReach
	local controlState = if not hasBackplate and isWithinButton then props.controlState else nil

	local baseMask: ColorStyle? = if isOverMedia then nil else indicator.mask or tokens.Color.Surface.Surface_0
	local mask = React.useMemo(function(): ColorStyle?
		if baseMask == nil or controlState == nil then
			return baseMask
		end
		return joinBindables(
			{ mask = baseMask, state = controlState, mode = props.stateLayerMode },
			function(values): ColorStyleValue
				return blendColors(values.mask, getStateLayerStyle(tokens, values.mode, values.state))
			end
		)
	end, { tokens, baseMask, controlState, props.stateLayerMode } :: { unknown })

	local anchorPoint = Vector2.new(0.5, 0.5)
	local position = UDim2.new(0.5, pixelOffset, 0.5, pixelOffset * variantProps.verticalDirection)
	local testId = `{props.testId}--indicator`

	return if count ~= nil
		then React.createElement(StatusIndicator, {
			value = count,
			max = indicator.max,
			variant = StatusIndicatorVariant.Emphasis,
			size = variantProps.size,
			mask = mask,
			AnchorPoint = anchorPoint,
			Position = position,
			ZIndex = 2,
			testId = testId,
		})
		else React.createElement(StatusIndicator, {
			variant = StatusIndicatorVariant.Emphasis,
			size = variantProps.size,
			mask = mask,
			AnchorPoint = anchorPoint,
			Position = position,
			ZIndex = 2,
			testId = testId,
		})
end

return React.memo(IconButtonIndicator)
