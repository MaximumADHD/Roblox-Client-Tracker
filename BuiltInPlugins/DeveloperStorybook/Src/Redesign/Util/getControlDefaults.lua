--[[
	The values a story's controls start at, and return to on Reset.
	A multi-select control starts at its first option.
]]
local Main = script.Parent.Parent.Parent.Parent
local Types = require(Main.Src.Types)
local Dash = require(Main.Packages.Dash)

local function getControlDefaults(controls: Types.StoryControls): Types.StoryControls
	return Dash.map(controls, function(value: any)
		if typeof(value) == "table" then
			return value[1]
		end
		return value
	end)
end

return getControlDefaults
