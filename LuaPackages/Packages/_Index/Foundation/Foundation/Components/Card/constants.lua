local Foundation = script:FindFirstAncestor("Foundation")

local CardDensity = require(Foundation.Enums.CardDensity)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)

type CardDensity = CardDensity.CardDensity
type CardHeaderSize = CardHeaderSize.CardHeaderSize

local DEFAULT_HEADER_SIZES: { [CardDensity]: CardHeaderSize } = {
	[CardDensity.Compact] = CardHeaderSize.Small,
	[CardDensity.Default] = CardHeaderSize.Medium,
	[CardDensity.Comfortable] = CardHeaderSize.Large,
}

return {
	DEFAULT_HEADER_SIZES = DEFAULT_HEADER_SIZES,
}
