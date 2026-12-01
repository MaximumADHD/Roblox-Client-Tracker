--[[
	Ref to the root of the rendered story, shared between the story panel that
	renders it and the sidebar actions that act on it.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)

return React.createRef()
