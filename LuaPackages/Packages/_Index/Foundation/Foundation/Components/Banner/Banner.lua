local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Button = require(Foundation.Components.Button)
local Card = require(Foundation.Components.Card)
local Types = require(Foundation.Components.Types)

local BannerSize = require(Foundation.Enums.BannerSize)
local BannerVariant = require(Foundation.Enums.BannerVariant)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local CardDensity = require(Foundation.Enums.CardDensity)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)
local CardVariant = require(Foundation.Enums.CardVariant)
local InputSize = require(Foundation.Enums.InputSize)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local Thumbnail = require(script.Parent.Subcomponents.Thumbnail)
local UpsellContent = require(script.Parent.Subcomponents.UpsellContent)

type CardProps = Card.CardProps
type CardVariant = CardVariant.CardVariant
type BannerVariant = BannerVariant.BannerVariant

export type BannerDensity = Thumbnail.BannerDensity

export type BannerThumbnail = Thumbnail.BannerThumbnail

-- End image. A string takes the banner height at 1:1. A table can set width.
export type BannerMedia = string | {
	-- Image asset or Foundation image key.
	image: string,
	-- Fixed pixel width. Omit to take the banner height at 1:1.
	width: number?,
}

type BannerSharedProps = {
	-- Standard is bordered; Emphasis is filled. Defaults to Emphasis.
	variant: BannerVariant?,
	-- Padding density of the banner card. Defaults to `CardDensity.Default`.
	density: BannerDensity?,
	-- Primary heading of the banner.
	title: string?,
	-- Supporting copy under the title.
	description: string?,
	-- Shows a close button. Medium uses Card's close button and keeps it when actions are set. On Small it is vertically centered and ignored when a primary action is set.
	onClose: (() -> ())?,
} & Types.CommonProps

export type MediumBannerProps = BannerSharedProps & {
	-- Medium banner size. Defaults to `BannerSize.Medium`.
	size: typeof(BannerSize.Medium)?,
	-- End media image for the medium banner.
	media: BannerMedia?,
	-- Optional primary and secondary actions.
	actions: {
		-- Primary action. Activates the banner.
		primary: {
			-- Called when the primary action is activated.
			onActivated: () -> (),
		}?,
		-- Optional secondary button.
		secondary: {
			-- Label shown on the secondary button.
			text: string,
			-- Called when the secondary action is activated.
			onActivated: () -> (),
		}?,
	}?,
}

export type SmallBannerProps = BannerSharedProps & {
	-- Discriminator for the small banner size.
	size: typeof(BannerSize.Small),
	-- Leading thumbnail for the small banner.
	thumbnail: BannerThumbnail?,
	-- Optional primary action.
	actions: {
		-- Primary action. Activates the banner.
		primary: {
			-- Called when the primary action is activated.
			onActivated: () -> (),
		}?,
	}?,
}

export type BannerProps = MediumBannerProps | SmallBannerProps

local cardVariantByBannerVariant: { [BannerVariant]: CardVariant } = {
	[BannerVariant.Standard] = CardVariant.Standard,
	[BannerVariant.Emphasis] = CardVariant.Emphasis,
}

local defaultProps = {
	size = BannerSize.Medium,
	variant = BannerVariant.Emphasis :: BannerVariant,
	density = CardDensity.Default :: BannerDensity,
	testId = "--foundation-banner",
}

local function Banner(bannerProps: BannerProps, ref: React.Ref<GuiObject>?)
	local props = withDefaults(bannerProps, defaultProps)
	local primaryAction = if bannerProps.actions then bannerProps.actions.primary else nil

	local cardProps: CardProps = {
		variant = cardVariantByBannerVariant[props.variant],
		density = props.density,
		headerSize = if props.density == CardDensity.Compact then CardHeaderSize.Small else CardHeaderSize.Medium,
		onActivated = if primaryAction then primaryAction.onActivated else nil,
		ref = ref,
	}

	local children: React.ReactNode = nil
	if bannerProps.size == BannerSize.Small then
		children = {
			UpsellContent = React.createElement(UpsellContent, {
				density = props.density :: BannerDensity,
				title = props.title,
				description = props.description,
				thumbnail = bannerProps.thumbnail,
				onActivated = if primaryAction then primaryAction.onActivated else nil,
				onClose = if primaryAction then nil else bannerProps.onClose,
				testId = props.testId,
			}),
		}
	else
		local secondaryAction = if bannerProps.actions then bannerProps.actions.secondary else nil
		if bannerProps.onClose then
			cardProps.onClose = bannerProps.onClose
		end
		cardProps.title = props.title
		cardProps.description = props.description
		cardProps.lineClamp = {
			description = if props.density == CardDensity.Compact then 2 else 3,
		}
		cardProps.media = if typeof(bannerProps.media) == "table"
			then { image = bannerProps.media.image, width = bannerProps.media.width }
			else bannerProps.media
		children = if secondaryAction
			then {
				SecondaryAction = React.createElement(Button, {
					text = secondaryAction.text,
					onActivated = secondaryAction.onActivated,
					variant = ButtonVariant.SoftEmphasis,
					size = InputSize.Small,
					LayoutOrder = 1,
					testId = `{props.testId}--secondary-action`,
				}),
			}
			else nil
	end

	return React.createElement(Card, withCommonProps(props, cardProps), children)
end

return React.memo(React.forwardRef(Banner))
