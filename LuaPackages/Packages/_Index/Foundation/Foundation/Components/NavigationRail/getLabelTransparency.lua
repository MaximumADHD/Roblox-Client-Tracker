-- A label finishes fading within this fraction of the width span, so the middle of a resize shows neither placement.
local LABEL_FADE_FRACTION = 0.25

local function getLabelTransparency(distance: number): number
	return math.clamp(distance / LABEL_FADE_FRACTION, 0, 1)
end

return getLabelTransparency
