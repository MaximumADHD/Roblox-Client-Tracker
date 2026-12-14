local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local Icon = require(Foundation.Components.Icon)
local React = require(Packages.React)

local InputSize = require(Foundation.Enums.InputSize)

local IconName = BuilderIcons.Icon
local IconVariant = BuilderIcons.IconVariant

local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
type ActionAffordanceAction = ActionAffordanceAction.ActionAffordanceAction

local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
type ActionAffordanceVariant = ActionAffordanceVariant.ActionAffordanceVariant

local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local Constants = require(Foundation.Constants)

local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)

local useActionAffordanceVariants = require(script.Parent.useActionAffordanceVariants)

export type ActionAffordanceSize = typeof(InputSize.XSmall) | typeof(InputSize.Small) | typeof(InputSize.Medium)

type ActionAffordanceProps = {
	onActivated: () -> (),
	isDisabled: boolean?,
	size: ActionAffordanceSize?,
	variant: ActionAffordanceVariant?,
	-- `Dismiss` is the close glyph and `Overflow` is the three-dot glyph. Defaults to `Dismiss`.
	action: ActionAffordanceAction?,
	isCircular: boolean?,
} & Types.SelectionProps & Types.CommonProps

local defaultProps = {
	isDisabled = false,
	size = InputSize.Medium,
	variant = ActionAffordanceVariant.OverMedia,
	action = ActionAffordanceAction.Dismiss,
	isCircular = false,
	testId = "--foundation-action-affordance",
}

local ACTION_TO_ICON_NAME: { [ActionAffordanceAction]: string } = {
	[ActionAffordanceAction.Dismiss] = IconName.X,
	[ActionAffordanceAction.Overflow] = IconName.ThreeDotsHorizontal,
}

local function ActionAffordance(actionAffordanceProps: ActionAffordanceProps, ref: React.Ref<GuiObject>?)
	local props = withDefaults(actionAffordanceProps, defaultProps)
	local tokens = useTokens()
	local presentationContext = usePresentationContext()

	local variantProps = useActionAffordanceVariants(
		tokens,
		props.size,
		props.variant,
		presentationContext.colorNamespace,
		props.isCircular
	)
	local componentRadius = UDim.new(0, variantProps.container.radius)

	local cursor = React.useMemo(function()
		return {
			radius = componentRadius,
			offset = tokens.Size.Size_150,
			borderWidth = tokens.Stroke.Thicker,
		}
	end, { tokens, componentRadius } :: { unknown })

	return React.createElement(
		View,
		withCommonProps(props, {
			Size = variantProps.container.size,
			onActivated = props.onActivated,
			selection = {
				Selectable = if props.isDisabled then false else props.Selectable,
				NextSelectionUp = props.NextSelectionUp,
				NextSelectionDown = props.NextSelectionDown,
				NextSelectionLeft = props.NextSelectionLeft,
				NextSelectionRight = props.NextSelectionRight,
			},
			isDisabled = props.isDisabled,
			padding = variantProps.container.padding,
			cornerRadius = componentRadius,
			stateLayer = variantProps.container.stateLayer,
			cursor = cursor,
			tag = variantProps.container.tag,
			GroupTransparency = if props.isDisabled then Constants.DISABLED_TRANSPARENCY else nil,
			ref = ref,
		}),
		{
			Icon = React.createElement(Icon, {
				name = ACTION_TO_ICON_NAME[props.action],
				variant = IconVariant.Regular,
				size = variantProps.content.iconSize,
				style = variantProps.content.style,
				testId = `{props.testId}--icon`,
			}),
		}
	)
end

return React.memo(React.forwardRef(ActionAffordance))
