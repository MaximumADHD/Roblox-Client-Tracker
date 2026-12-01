--[[
	Eases a number toward a target with Otter and returns state,
	for props that cannot take a binding.
	Pass a snap ref to jump to the target while it is true (for example, while dragging).
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)

local Foundation = require(Main.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens

local useEasedDriver = require(script.Parent.useEasedDriver)

local NEVER_SNAP = { current = false }

local function useEasedNumber(target: number, snap: { current: boolean }?): number
	local defaultDuration = useTokens().Time.Time_200
	local value, setValue = React.useState(target)
	useEasedDriver(target, function()
		return defaultDuration
	end, function()
		return (snap or NEVER_SNAP).current
	end, nil, setValue)
	return value
end

return useEasedNumber
