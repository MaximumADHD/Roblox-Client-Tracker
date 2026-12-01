-- Latches a shop open that did not come from the trial dot or menu badge.
-- The integration callback runs before finish, so it can still see the latch.
local outsideTrialIndicator = false

local function beginOutsideTrialIndicator()
	outsideTrialIndicator = true
end

local function finishOutsideTrialIndicator()
	outsideTrialIndicator = false
end

local function isOutsideTrialIndicator(): boolean
	return outsideTrialIndicator
end

return {
	beginOutsideTrialIndicator = beginOutsideTrialIndicator,
	finishOutsideTrialIndicator = finishOutsideTrialIndicator,
	isOutsideTrialIndicator = isOutsideTrialIndicator,
}
