local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local React = require(Packages.React)
local migrationLookup = BuilderIcons.Migration["uiblox"]

local InputSize = require(Foundation.Enums.InputSize)
type InputSize = InputSize.InputSize

local FillBehavior = require(Foundation.Enums.FillBehavior)
type FillBehavior = FillBehavior.FillBehavior

local IconSize = require(Foundation.Enums.IconSize)
type IconSize = IconSize.IconSize

local ButtonVariant = require(Foundation.Enums.ButtonVariant)
type ButtonVariant = ButtonVariant.ButtonVariant

local ControlState = require(Foundation.Enums.ControlState)
type ControlState = ControlState.ControlState

-- IconButton and Button variants are not currently aligned, but eventually it should be.
-- For now we don't want to create a new variant enum for IconButton, so we'll use the Button variant enum
-- and extract only the supported variants.
type SupportedIconButtonVariant =
	typeof(ButtonVariant.Standard)
	| typeof(ButtonVariant.Emphasis)
	| typeof(ButtonVariant.SoftEmphasis)
	| typeof(ButtonVariant.Utility)
	| typeof(ButtonVariant.OverMedia)
	| typeof(ButtonVariant.Alert)

local Radius = require(Foundation.Enums.Radius)
type Radius = Radius.Radius

local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local getIconScale = require(Foundation.Utility.getIconScale)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local isBuilderIcon = require(Foundation.Utility.isBuilderIcon)
local useIconButtonVariants = require(script.Parent.useIconButtonVariants)
local useIconSize = require(Foundation.Utility.useIconSize)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon

local devAssert = require(Foundation.Utility.devAssert)

local Constants = require(Foundation.Constants)

local IconButtonIndicator = require(script.Parent.IconButtonIndicator)
local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)

export type IconButtonIndicator = IconButtonIndicator.IconButtonIndicator

export type IconButtonProps = {
	-- Called when the icon button is activated.
	onActivated: () -> (),
	-- When true, the button does not accept input. Defaults to `false`.
	isDisabled: boolean?,
	-- When true, the hit target is circular. Defaults to `false`.
	isCircular: boolean?,
	-- Size of IconButton. Prefer `InputSize`; `IconSize` is deprecated (`Large`/`XLarge` map to `InputSize.Large`). Defaults to `InputSize.Medium`.
	size: (InputSize | IconSize)?,
	-- **DEPRECATED**: Sets a custom width. Prefer wrapping in a fixed-width container and using `fillBehavior = Fill` instead. Still accepted.
	width: UDim?,
	-- **DEPRECATED**: Controls how the IconButton fills space in a layout. Prefer wrapping in a fixed-width container instead. Still accepted.
	fillBehavior: FillBehavior?,
	-- Visual style of the button. Defaults to `ButtonVariant.Utility`.
	variant: SupportedIconButtonVariant?,
	-- BuilderIcons name or icon config rendered in the button.
	icon: string | {
		-- BuilderIcons name.
		name: string,
		-- BuilderIcons weight.
		variant: BuilderIcons.IconVariant?,
	},
	-- Dot or count overlaid on the icon, positioned and sized from the button's size and shape. Hidden while `isDisabled` is true. Square buttons only: not supported with `width` or `fillBehavior = Fill`. Omit for no indicator.
	indicator: IconButtonIndicator?,
} & Types.SelectionProps & Types.CommonProps

local defaultProps = {
	isDisabled = false,
	size = InputSize.Medium,
	width = UDim.new(0, 0),
	isCircular = false,
	variant = ButtonVariant.Utility,
	testId = "--foundation-icon-button",
}

local function IconButton(iconButtonProps: IconButtonProps, ref: React.Ref<GuiObject>?)
	local props = withDefaults(iconButtonProps, defaultProps)
	local tokens = useTokens()
	local presentationContext = usePresentationContext()

	local iconName = if typeof(props.icon) == "table" then props.icon.name else props.icon
	local iconVariant: BuilderIcons.IconVariant? = if typeof(props.icon) == "table" then props.icon.variant else nil

	local intrinsicIconSize: Vector2?, scale
	if isBuilderOrMigratedIcon(iconName) then
		intrinsicIconSize, scale = nil, 1
	else
		intrinsicIconSize, scale = getIconScale(iconName, props.size)
	end

	-- Use variant system for styling
	local variantProps = useIconButtonVariants(
		tokens,
		props.size,
		props.variant,
		if presentationContext then presentationContext.colorNamespace else nil
	)

	local containerSize = variantProps.container.size

	-- Override radius if circular
	local componentRadius = if props.isCircular
		then UDim.new(0, tokens.Radius.Circle)
		else UDim.new(0, variantProps.container.radius or tokens.Radius.Large)

	local iconSize = useIconSize(props.size, isBuilderIcon(iconName), true) :: UDim2 -- We don't support bindings for IconButton size

	local cursor = React.useMemo(function()
		return {
			radius = componentRadius,
			offset = tokens.Size.Size_150,
			borderWidth = tokens.Stroke.Thicker,
		}
	end, { tokens, componentRadius } :: { unknown })

	-- Width/fillBehavior logic: fillBehavior.Fill takes precedence over width.
	-- Unlike Button, IconButton defaults to a fixed square (containerSize) rather than AutomaticSize
	local fillOverridesWidth = props.fillBehavior == FillBehavior.Fill

	local hasExplicitWidth = props.width.Scale ~= 0 or props.width.Offset ~= 0
	local sizeX = if fillOverridesWidth then UDim.new(1, 0) elseif hasExplicitWidth then props.width else containerSize.X

	devAssert(
		props.indicator == nil or not (fillOverridesWidth or hasExplicitWidth),
		"IconButton: indicator is only supported on square buttons; remove width and fillBehavior = Fill."
	)

	local controlState, setControlState = React.useBinding<<ControlState>>(ControlState.Initialize)

	return React.createElement(
		View,
		withCommonProps(props, {
			onActivated = props.onActivated,
			onStateChanged = if props.indicator then setControlState else nil,
			Size = UDim2.new(sizeX, UDim.new(0, containerSize.Y.Offset)),
			flexItem = if props.fillBehavior
				then {
					FlexMode = if props.fillBehavior == FillBehavior.Fill
						then Enum.UIFlexMode.Fill
						else Enum.UIFlexMode.Shrink,
				}
				else nil,
			selection = {
				Selectable = if props.isDisabled then false else props.Selectable,
				NextSelectionUp = props.NextSelectionUp,
				NextSelectionDown = props.NextSelectionDown,
				NextSelectionLeft = props.NextSelectionLeft,
				NextSelectionRight = props.NextSelectionRight,
			},
			isDisabled = props.isDisabled,
			stateLayer = variantProps.container.stateLayer,
			padding = variantProps.container.padding,
			cornerRadius = componentRadius,
			backgroundStyle = variantProps.container.style,
			stroke = variantProps.container.stroke,
			cursor = cursor,
			GroupTransparency = if props.isDisabled then Constants.DISABLED_TRANSPARENCY else nil,
			ref = ref,
		}),
		{
			Icon = if isBuilderOrMigratedIcon(iconName)
				then React.createElement(Text, {
					Text = if isMigrated(iconName) then migrationLookup[iconName].name else iconName,
					fontStyle = {
						Font = BuilderIcons.Font[if isMigrated(iconName)
							then migrationLookup[iconName].variant
							else iconVariant or BuilderIcons.IconVariant.Regular],
						FontSize = iconSize.Y.Offset,
					},
					tag = "position-center-center anchor-center-center",
					Size = iconSize,
					textStyle = variantProps.content.style,
					testId = `{props.testId}--icon`,
				})
				else React.createElement(Image, {
					tag = "position-center-center anchor-center-center",
					Image = iconName,
					Size = if intrinsicIconSize
						then UDim2.fromOffset(intrinsicIconSize.X, intrinsicIconSize.Y)
						else iconSize,
					imageStyle = variantProps.content.style,
					scale = scale,
					testId = `{props.testId}--image`,
				}),
			-- A disabled button carries no signal; the disabled CanvasGroup would also clip the indicator's overhang.
			Indicator = if props.indicator and not props.isDisabled
				then React.createElement(IconButtonIndicator, {
					indicator = props.indicator,
					buttonSize = props.size :: InputSize,
					buttonVariant = props.variant,
					isCircular = props.isCircular,
					buttonHalfSize = containerSize.Y.Offset / 2,
					buttonRadius = componentRadius.Offset,
					controlState = controlState,
					stateLayerMode = variantProps.container.stateLayer.mode,
					testId = props.testId,
				})
				else nil,
		}
	)
end

return React.memo(React.forwardRef(IconButton))
