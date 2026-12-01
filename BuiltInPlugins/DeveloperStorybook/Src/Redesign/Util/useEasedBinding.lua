--[[
	Eases a number toward a target with Otter and returns a binding,
	so the value updates without re-rendering.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)

local Foundation = require(Main.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens

local useEasedDriver = require(script.Parent.useEasedDriver)

local function useEasedBinding(target: number, duration: number?, onSettled: ((number) -> ())?): React.Binding<number>
	local defaultDuration = useTokens().Time.Time_200
	local binding, setBinding = React.useBinding(target)
	useEasedDriver(target, function()
		return if duration and duration > 0 then duration else defaultDuration
	end, function()
		return duration ~= nil and duration <= 0
	end, onSettled, setBinding)
	return binding
end

return useEasedBinding
