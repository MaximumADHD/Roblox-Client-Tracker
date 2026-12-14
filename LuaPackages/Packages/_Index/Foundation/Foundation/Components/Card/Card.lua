local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local AccessoryType = require(Foundation.Enums.AccessoryType)
local CardDensity = require(Foundation.Enums.CardDensity)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)
local CardHeight = require(Foundation.Enums.CardHeight)
local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)
local CardVariant = require(Foundation.Enums.CardVariant)
local ControlState = require(Foundation.Enums.ControlState)

local CardActions = require(script.Parent.Subcomponents.CardActions)
local CardHeader = require(script.Parent.Subcomponents.CardHeader)
local CardMedia = require(script.Parent.Subcomponents.CardMedia)
local CardTypes = require(script.Parent.Types)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)

local cardMediaLayout = require(script.Parent.cardMediaLayout)
local constants = require(script.Parent.constants)
local useCardBody = require(script.Parent.useCardBody)
local useCardVariants = require(script.Parent.useCardVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

type BadgeAccessoryConfig = Types.BadgeAccessoryConfig
type CardDensity = CardDensity.CardDensity
type ControlState = ControlState.ControlState
type CardHeaderSize = CardHeaderSize.CardHeaderSize
type CardHeight = CardHeight.CardHeight
type CardVariant = CardVariant.CardVariant

export type CardMediaScrim = CardTypes.CardMediaScrim
export type CardMedia = CardTypes.CardMedia

type CardLineClamp = {
	description: number,
}

export type CardProps = {
	-- Standard is bordered; Emphasis is filled. Defaults to Standard.
	variant: CardVariant?,
	-- Padding and corner radius: Compact, Default, or Comfortable. Defaults to Default.
	density: CardDensity?,
	-- Fit hugs content. Fill uses the height the parent layout assigns: leftover height in a column, or the row height in a row.
	height: CardHeight?,
	-- Header typography. Omit to inherit from density.
	headerSize: CardHeaderSize?,
	-- Shorthand label, or `{ type = AccessoryType.Badge, text?, icon?, variant? }`. A string is a Contrast pill. Size follows headerSize. Renders without a title.
	badge: (string | BadgeAccessoryConfig)?,
	-- Renders above the title, and only when title is set.
	eyebrow: string?,
	-- Icon beside the title. Renders only when title is set.
	icon: Types.IconConfig?,
	-- Primary heading shown in the card header.
	title: string?,
	-- Supporting copy shown below the title.
	description: string?,
	-- Caps description wrapping, for example `{ description = 2 }`. Omit for no limit.
	lineClamp: CardLineClamp?,
	-- Shorthand image, or `{ image, placement?, width?, aspectRatio?, scrim? }`. A string is an end image.
	media: CardMedia?,
	-- Activates the whole card.
	onActivated: (() -> ())?,
	-- Shows the overflow button. Does not activate the card.
	onOverflow: (() -> ())?,
	-- Shows the close button. Does not activate the card.
	onClose: (() -> ())?,
	-- Reference to the overflow button, for anchoring a menu to it
	overflowRef: React.Ref<GuiObject>?,
	-- Slot below the header.
	children: React.ReactNode?,
} & Types.CommonProps

local defaultProps = {
	variant = CardVariant.Standard :: CardVariant,
	density = CardDensity.Default :: CardDensity,
	height = CardHeight.Fit :: CardHeight,
	testId = "--foundation-card",
}

local function isEmpty(value: string?): boolean
	return value == nil or #value == 0
end

local function resolveBadge(badge: (string | BadgeAccessoryConfig)?): BadgeAccessoryConfig?
	local config: BadgeAccessoryConfig? = if typeof(badge) == "string"
		then { type = AccessoryType.Badge, text = badge }
		else badge
	if config == nil or (isEmpty(config.text) and isEmpty(config.icon)) then
		return nil
	end
	return config
end

local function Card(cardProps: CardProps, ref: React.Ref<GuiObject>?)
	local props = withDefaults(cardProps, defaultProps)
	local tokens = useTokens()
	local headerSize: CardHeaderSize = props.headerSize or constants.DEFAULT_HEADER_SIZES[props.density]

	local badgeConfig = resolveBadge(props.badge)
	local hasHeader = props.title ~= nil or props.description ~= nil or badgeConfig ~= nil
	local mediaConfig = cardMediaLayout.resolve(props.media)
	local hasEndMedia = mediaConfig ~= nil and mediaConfig.placement == CardMediaPlacement.End
	local hasImmersiveBackground = mediaConfig ~= nil and mediaConfig.placement == CardMediaPlacement.Background
	local hasActions = props.onOverflow ~= nil or props.onClose ~= nil
	local actionsAreInline = hasHeader and not hasEndMedia
	local isFillHeight = props.height == CardHeight.Fill

	local variantProps =
		useCardVariants(tokens, props.variant, props.density, headerSize, props.height, mediaConfig, actionsAreInline)
	local contentHeight, setContentHeight = React.useState(0)
	local controlState, setControlState = React.useBinding<<ControlState>>(ControlState.Initialize)
	local showBackgroundState = hasImmersiveBackground and props.onActivated ~= nil
	local body = useCardBody(hasImmersiveBackground, cardMediaLayout.needsMeasuredHeight(mediaConfig))

	local onContentAbsoluteSizeChanged = React.useCallback(function(rbx: GuiObject)
		setContentHeight(rbx.AbsoluteSize.Y)
	end, {})

	local actions: React.ReactElement? = if hasActions
		then React.createElement(CardActions, {
			testId = props.testId,
			variantProps = variantProps,
			onOverflow = props.onOverflow,
			onClose = props.onClose,
			overflowRef = props.overflowRef,
			isOverMedia = hasEndMedia or hasImmersiveBackground,
			isInline = actionsAreInline,
		})
		else nil

	local bottomMediaHeight = cardMediaLayout.getBottomHeight(mediaConfig, body.width)
	local fillMinHeight = contentHeight + bottomMediaHeight

	local media: React.ReactElement? = if mediaConfig
		then React.createElement(CardMedia, {
			image = mediaConfig.image,
			width = cardMediaLayout.getSideMediaWidth(mediaConfig, body.width / body.scale, body.height / body.scale),
			placement = mediaConfig.placement,
			bodyAbsoluteSize = body.bodyAbsoluteSize,
			scrimType = mediaConfig.scrimType,
			controlState = if showBackgroundState then controlState else nil,
			isFillHeight = isFillHeight,
			bottomHeight = bottomMediaHeight,
			tag = variantProps.media.tag,
			testId = props.testId,
		})
		else nil

	return React.createElement(
		View,
		withCommonProps(props, {
			-- Fill uses a measured min height so the body can size-full while stretching with siblings.
			tag = variantProps.container.tag,
			sizeConstraint = if isFillHeight then { MinSize = Vector2.new(0, fillMinHeight) } else nil,
			onActivated = props.onActivated,
			onStateChanged = if showBackgroundState then setControlState else nil,
			ref = ref,
		}),
		{
			Body = React.createElement(View, {
				tag = variantProps.body.tag,
				ref = body.sizeProps.ref,
				-- Bottom media needs a pixel height; AbsoluteSize only reports changes, so width is
				-- tracked even before media exists.
				onAbsoluteSizeChanged = body.sizeProps.onAbsoluteSizeChanged,
			}, {
				Content = React.createElement(View, {
					tag = variantProps.content.tag,
					onAbsoluteSizeChanged = onContentAbsoluteSizeChanged,
					LayoutOrder = 1,
				}, {
					Header = if hasHeader
						then React.createElement(CardHeader, {
							testId = props.testId,
							headerSize = headerSize,
							badge = badgeConfig,
							eyebrow = props.eyebrow,
							icon = props.icon,
							title = props.title,
							description = props.description,
							descriptionLineClamp = if props.lineClamp then props.lineClamp.description else nil,
							actions = if actionsAreInline then actions else nil,
						})
						else nil,
					Children = if props.children
						then React.createElement(View, {
							tag = variantProps.children.tag,
							LayoutOrder = 2,
							testId = `{props.testId}--content`,
						}, props.children)
						else nil,
				}),
				Media = if hasImmersiveBackground then nil else media,
			}),
			ImmersiveBackground = if hasImmersiveBackground then media else nil,
			Actions = if actionsAreInline then nil else actions,
		}
	)
end

return React.memo(React.forwardRef(Card))
