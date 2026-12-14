local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)
local ReactOtter = require(Packages.ReactOtter)

local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useTokens = require(Foundation.Providers.Style.useTokens)

--[[
	Eases a number to `goal` and snaps under reduced motion.
	The boolean stays true until the binding settles, so a caller can keep
	moving content mounted until it has finished.
]]
local function useEasedProgress(goal: number): (React.Binding<number>, boolean)
	local tokens = useTokens()
	local preferences = usePreferences()

	local isAnimating, setIsAnimating = React.useState(false)

	local onSettled = React.useCallback(function()
		setIsAnimating(false)
	end, {})

	local progress, setGoal = ReactOtter.useAnimatedBinding(goal, onSettled)

	local previousGoal = React.useRef(goal)
	if previousGoal.current ~= goal then
		previousGoal.current = goal
		if not preferences.reducedMotion then
			setIsAnimating(true)
		end
	end

	React.useEffect(function()
		if preferences.reducedMotion then
			setGoal(ReactOtter.instant(goal) :: ReactOtter.Goal)
			setIsAnimating(false)
		else
			setGoal(ReactOtter.ease(goal, {
				duration = tokens.Time.Time_200,
				easingStyle = tokens.Ease.StandardOut,
			}))
		end
	end, { goal, preferences.reducedMotion, tokens.Ease.StandardOut, tokens.Time.Time_200 } :: { unknown })

	return progress, isAnimating
end

return useEasedProgress
