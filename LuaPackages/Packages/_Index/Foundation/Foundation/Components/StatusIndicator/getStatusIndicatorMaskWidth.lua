local Foundation = script:FindFirstAncestor("Foundation")

local Tokens = require(Foundation.Providers.Style.Tokens)
type Tokens = Tokens.Tokens

-- Width of the mask stroke drawn outside a StatusIndicator's container, for every size and shape.
local function getStatusIndicatorMaskWidth(tokens: Tokens): number
	return tokens.Stroke.Thicker
end

return getStatusIndicatorMaskWidth
