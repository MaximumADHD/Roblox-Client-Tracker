local Foundation = script:FindFirstAncestor("Foundation")

local CardMediaAspectRatio = require(Foundation.Enums.CardMediaAspectRatio)
local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)
local MediaScrimType = require(Foundation.Enums.MediaScrimType)

local CardTypes = require(script.Parent.Types)
local Flags = require(Foundation.Utility.Flags)

local Constants = require(Foundation.Constants)

type CardMedia = CardTypes.CardMedia
type CardMediaAspectRatio = CardMediaAspectRatio.CardMediaAspectRatio
type CardMediaPlacement = CardMediaPlacement.CardMediaPlacement
type MediaScrimType = MediaScrimType.MediaScrimType

export type ResolvedMedia = {
	image: string,
	placement: CardMediaPlacement,
	width: number,
	-- Width / height used to size bottom media.
	aspectRatio: number,
	scrimType: MediaScrimType,
	-- Widest width / height for start and end media.
	sideAspectRatio: number,
	hasExplicitWidth: boolean,
}

local DEFAULT_ASPECT_RATIO: CardMediaAspectRatio = CardMediaAspectRatio.Ratio2x1
local DEFAULT_SIDE_ASPECT_RATIO: CardMediaAspectRatio = CardMediaAspectRatio.Ratio1x1
local DEFAULT_SCRIM_TYPE: MediaScrimType = MediaScrimType.LeftToRightHeavy

local ASPECT_RATIO_VALUE: { [CardMediaAspectRatio]: number } = {
	[CardMediaAspectRatio.Ratio1x1] = 1,
	[CardMediaAspectRatio.Ratio5x4] = 5 / 4,
	[CardMediaAspectRatio.Ratio4x3] = 4 / 3,
	[CardMediaAspectRatio.Ratio3x2] = 3 / 2,
	[CardMediaAspectRatio.Ratio16x9] = 16 / 9,
	[CardMediaAspectRatio.Ratio2x1] = 2,
}

local function isSidePlacement(placement: CardMediaPlacement): boolean
	return placement == CardMediaPlacement.Start or placement == CardMediaPlacement.End
end

local function resolve(media: CardMedia?): ResolvedMedia?
	if typeof(media) == "string" then
		return {
			image = media,
			placement = CardMediaPlacement.End,
			width = if Flags.FoundationCardSideMediaAspectRatio then 0 else Constants.CARD_SIDE_MEDIA_DEFAULT_WIDTH,
			aspectRatio = ASPECT_RATIO_VALUE[DEFAULT_ASPECT_RATIO],
			scrimType = DEFAULT_SCRIM_TYPE,
			sideAspectRatio = ASPECT_RATIO_VALUE[DEFAULT_SIDE_ASPECT_RATIO],
			hasExplicitWidth = false,
		}
	end

	if typeof(media) ~= "table" then
		return nil
	end

	local placement: CardMediaPlacement = media.placement or CardMediaPlacement.End
	local explicitWidth = if isSidePlacement(placement) then media.width else nil
	local aspectRatio: CardMediaAspectRatio = if placement == CardMediaPlacement.Bottom
			and media.aspectRatio ~= nil
		then media.aspectRatio
		else DEFAULT_ASPECT_RATIO
	local sideAspectRatio: CardMediaAspectRatio = if media.aspectRatio == CardMediaAspectRatio.Ratio16x9
		then CardMediaAspectRatio.Ratio16x9
		else DEFAULT_SIDE_ASPECT_RATIO

	return {
		image = media.image,
		placement = placement,
		width = if explicitWidth ~= nil
			then explicitWidth
			elseif Flags.FoundationCardSideMediaAspectRatio then 0
			else Constants.CARD_SIDE_MEDIA_DEFAULT_WIDTH,
		aspectRatio = ASPECT_RATIO_VALUE[aspectRatio],
		scrimType = if media.scrim and media.scrim.type then media.scrim.type else DEFAULT_SCRIM_TYPE,
		sideAspectRatio = ASPECT_RATIO_VALUE[sideAspectRatio],
		hasExplicitWidth = explicitWidth ~= nil,
	}
end

local function getBottomHeight(media: ResolvedMedia?, bodyWidth: number): number
	if media == nil or media.placement ~= CardMediaPlacement.Bottom then
		return 0
	end

	return math.round(bodyWidth / media.aspectRatio)
end

local function needsMeasuredHeight(media: ResolvedMedia?): boolean
	return Flags.FoundationCardSideMediaAspectRatio
		and media ~= nil
		and isSidePlacement(media.placement)
		and not media.hasExplicitWidth
end

local function getSideMediaWidth(media: ResolvedMedia, bodyWidth: number, bodyHeight: number): number
	if not needsMeasuredHeight(media) then
		return media.width
	end

	return math.round(
		math.min(bodyHeight * media.sideAspectRatio, bodyWidth * Constants.CARD_SIDE_MEDIA_MAX_WIDTH_SCALE)
	)
end

return {
	resolve = resolve,
	getBottomHeight = getBottomHeight,
	getSideMediaWidth = getSideMediaWidth,
	needsMeasuredHeight = needsMeasuredHeight,
	isSidePlacement = isSidePlacement,
}
