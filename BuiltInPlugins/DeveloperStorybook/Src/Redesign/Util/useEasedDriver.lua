--[[
	Shared Otter motor for the easing hooks.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)
local ReactOtter = require(Main.Packages.ReactOtter)

local Constants = require(Main.Src.Redesign.Constants)

-- Otter's Cubic style is ease-in. This bezier is ease-out cubic.
local EASE_OUT_CUBIC: { number } = { 0.33, 1, 0.68, 1 }

local function useEasedDriver(
	target: number,
	getDuration: () -> number,
	getSnap: () -> boolean,
	onSettled: ((number) -> ())?,
	publish: (number) -> ()
)
	local currentRef = React.useRef(target)
	local settledGoalRef = React.useRef<<number?>>(nil)
	local getDurationRef = React.useRef(getDuration)
	local getSnapRef = React.useRef(getSnap)
	local onSettledRef = React.useRef(onSettled)
	local publishRef = React.useRef(publish)

	getDurationRef.current = getDuration
	getSnapRef.current = getSnap
	onSettledRef.current = onSettled
	publishRef.current = publish

	local onStep = React.useCallback(function(value: number)
		currentRef.current = value
		publishRef.current(value)
	end, {})

	local onComplete = React.useCallback(function(value: number)
		currentRef.current = value
		local settled = settledGoalRef.current
		if settled ~= nil and math.abs(settled - value) < Constants.SETTLE_TOLERANCE then
			return
		end
		settledGoalRef.current = value
		local callback = onSettledRef.current
		if callback then
			callback(value)
		end
	end, {})

	local setGoal = ReactOtter.useMotor(target, onStep, onComplete)

	-- A running Otter motor ignores setGoal until its next step. Publish first
	-- so a snap or an already-reached goal is visible in this commit.
	local function jumpTo(goal: number)
		currentRef.current = goal
		publishRef.current(goal)
		settledGoalRef.current = goal
		setGoal(ReactOtter.instant(goal))
		local callback = onSettledRef.current
		if callback then
			callback(goal)
		end
	end

	React.useEffect(function()
		local goal = target
		if getSnapRef.current() or math.abs(currentRef.current - goal) < Constants.SETTLE_TOLERANCE then
			jumpTo(goal)
			return
		end

		local duration = getDurationRef.current()
		setGoal(ReactOtter.ease(goal, {
			duration = duration,
			easingStyle = EASE_OUT_CUBIC,
		}))

		-- RenderStepped may not run in tests. The delay snaps to the goal so
		-- callers still settle.
		local finishing = false
		local delayThread = task.delay(duration, function()
			finishing = true
			if math.abs(currentRef.current - goal) >= Constants.SETTLE_TOLERANCE then
				jumpTo(goal)
			end
			finishing = false
		end)

		return function()
			if not finishing then
				pcall(task.cancel, delayThread)
			end
		end
	end, { target, setGoal } :: { unknown })
end

return useEasedDriver
