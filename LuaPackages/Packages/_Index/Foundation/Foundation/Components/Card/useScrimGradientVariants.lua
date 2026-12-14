local Foundation = script:FindFirstAncestor("Foundation")

local MediaScrimType = require(Foundation.Enums.MediaScrimType)
local Tokens = require(Foundation.Providers.Style.Tokens)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

type MediaScrimType = MediaScrimType.MediaScrimType
type Tokens = Tokens.Tokens

type CardMediaScrimGradient = {
	rotation: number,
	transparency: NumberSequence,
}

-- Transparency is 1 minus the design opacity. Keypoint time runs left to right, or top to bottom at rotation 90.
local function variantsFactory(_tokens: Tokens)
	local scrims: { [MediaScrimType]: CardMediaScrimGradient } = {
		[MediaScrimType.RightToLeft] = {
			rotation = 0,
			transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.3),
				NumberSequenceKeypoint.new(0.787, 0),
				NumberSequenceKeypoint.new(1, 0),
			}),
		},
		[MediaScrimType.LeftToRightHeavy] = {
			rotation = 0,
			transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(0.79, 0.3),
				NumberSequenceKeypoint.new(1, 0.3),
			}),
		},
		[MediaScrimType.LeftToRightLight] = {
			rotation = 0,
			transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(0.5, 0.4),
				NumberSequenceKeypoint.new(1, 0.9),
			}),
		},
		[MediaScrimType.BottomToTop] = {
			rotation = 90,
			transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.4),
				NumberSequenceKeypoint.new(0.25, 0.4),
				NumberSequenceKeypoint.new(1, 0),
			}),
		},
	}

	return {
		scrims = scrims,
	}
end

local function useScrimGradientVariants(tokens: Tokens, scrimType: MediaScrimType): CardMediaScrimGradient
	return VariantsContext.useVariants("CardMediaScrim", variantsFactory, tokens).scrims[scrimType]
end

return useScrimGradientVariants
