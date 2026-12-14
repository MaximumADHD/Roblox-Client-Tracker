local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local React = require(Packages.React)

local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
type ActionAffordanceVariant = ActionAffordanceVariant.ActionAffordanceVariant
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local InputSize = require(Foundation.Enums.InputSize)

local Flags = require(Foundation.Utility.Flags)
local IconButton = require(Foundation.Components.IconButton)
local View = require(Foundation.Components.View)
local useCardVariants = require(script.Parent.Parent.useCardVariants)

type ActionAffordanceSize = ActionAffordance.ActionAffordanceSize

local IconName = BuilderIcons.Icon
local ACTION_SIZE: ActionAffordanceSize = InputSize.Small

type CardVariantProps = useCardVariants.CardVariantProps

type CardActionsProps = {
	testId: string,
	variantProps: CardVariantProps,
	onOverflow: (() -> ())?,
	onClose: (() -> ())?,
	overflowRef: React.Ref<GuiObject>?,
	isOverMedia: boolean,
	isInline: boolean,
}

local function CardActions(props: CardActionsProps)
	local variantProps = props.variantProps
	local affordanceVariant: ActionAffordanceVariant = if props.isOverMedia
		then ActionAffordanceVariant.OverMedia
		else ActionAffordanceVariant.Utility

	return React.createElement(View, {
		tag = variantProps.actions.tag,
		AnchorPoint = if props.isInline then nil else Vector2.new(1, 0),
		Position = if props.isInline then nil else UDim2.fromScale(1, 0),
		LayoutOrder = if props.isInline then 2 else nil,
		ZIndex = 2,
		testId = `{props.testId}--actions`,
	}, {
		Overflow = if props.onOverflow
			then if Flags.FoundationCardActionAffordance
				then React.createElement(ActionAffordance, {
					onActivated = props.onOverflow,
					action = ActionAffordanceAction.Overflow,
					variant = affordanceVariant,
					size = ACTION_SIZE,
					isCircular = true,
					ref = props.overflowRef,
					LayoutOrder = 1,
					testId = `{props.testId}--overflow`,
				})
				else React.createElement(IconButton, {
					onActivated = props.onOverflow,
					icon = IconName.ThreeDotsHorizontal,
					variant = if props.isOverMedia then ButtonVariant.OverMedia else ButtonVariant.Utility,
					size = ACTION_SIZE,
					isCircular = true,
					ref = props.overflowRef,
					LayoutOrder = 1,
					testId = `{props.testId}--overflow`,
				})
			else nil,
		Close = if props.onClose
			then if Flags.FoundationCardActionAffordance
				then React.createElement(ActionAffordance, {
					onActivated = props.onClose,
					action = ActionAffordanceAction.Dismiss,
					variant = affordanceVariant,
					size = ACTION_SIZE,
					isCircular = true,
					LayoutOrder = 2,
					testId = `{props.testId}--close`,
				})
				else React.createElement(IconButton, {
					onActivated = props.onClose,
					icon = IconName.X,
					variant = if props.isOverMedia then ButtonVariant.OverMedia else ButtonVariant.Utility,
					size = ACTION_SIZE,
					isCircular = true,
					LayoutOrder = 2,
					testId = `{props.testId}--close`,
				})
			else nil,
	})
end

return CardActions
