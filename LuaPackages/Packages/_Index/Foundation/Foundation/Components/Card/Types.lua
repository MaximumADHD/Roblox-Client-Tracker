local Foundation = script:FindFirstAncestor("Foundation")

local CardMediaAspectRatio = require(Foundation.Enums.CardMediaAspectRatio)
local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)
local MediaScrimType = require(Foundation.Enums.MediaScrimType)

type CardMediaAspectRatio = CardMediaAspectRatio.CardMediaAspectRatio
type CardMediaPlacement = CardMediaPlacement.CardMediaPlacement
type MediaScrimType = MediaScrimType.MediaScrimType

export type CardMediaScrim = {
	-- Direction the scrim fades. Defaults to LeftToRightHeavy.
	type: MediaScrimType?,
}

-- A string is an end image.
export type CardMedia = string | {
	-- Image asset or Foundation image key.
	image: string,
	-- Where the media sits. Defaults to End. Start leads the content; End follows it. Background fills the card behind the header and content.
	placement: CardMediaPlacement?,
	-- Fixed pixel width for Start and End. Omit to size from the card height and `aspectRatio`. Bottom and Background ignore it.
	width: number?,
	-- Bottom defaults to 2:1. Start and End use 16:9 when set, and 1:1 for every other ratio, but never more than half the card width. Background ignores it.
	aspectRatio: CardMediaAspectRatio?,
	-- Background only. Darkens the image so the text stays readable; omit for the default scrim.
	scrim: CardMediaScrim?,
}

return {}
