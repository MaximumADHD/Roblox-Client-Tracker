--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local React = require(Packages.React)
local ReactIs = require(Packages.ReactIs)
local Signals = require(Packages.Signals)

local function isBinding(value: any): boolean
	return ReactIs.isBinding(value)
end

-- A function is a Signal getter unless its prop is callback-delivered; callers
-- must not pass callback props here.
local function isSignal(value: any): boolean
	return type(value) == "function"
end

local function peek(value: any): any
	if isBinding(value) then
		return value:getValue()
	elseif isSignal(value) then
		return value(false)
	end
	return value
end

export type Kind = "binding" | "signal"

local function kindOf(value: any): Kind?
	if isBinding(value) then
		return "binding"
	elseif isSignal(value) then
		return "signal"
	end
	return nil
end

-- One value of the same kind as `sources` (all Bindings or all Signals), mapped from their current
-- values, keyed as `sources` is.
local function combine(kind: Kind, sources: { [any]: any }, map: (values: { [any]: any }) -> any): any
	if kind == "binding" then
		return React.joinBindings(sources):map(map)
	end
	return Signals.createComputed(function(scope)
		local values = {}
		for key, source in sources do
			values[key] = source(scope)
		end
		return map(values)
	end)
end

return {
	isBinding = isBinding,
	isSignal = isSignal,
	peek = peek,
	kindOf = kindOf,
	combine = combine,
}
