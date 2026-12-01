local Main = script.Parent.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)

local ComponentStory = Roact.Component:extend("ComponentStory")

function ComponentStory:render()
	-- lute-lint-ignore(noEnginePrimitives)
	return Roact.createElement("TextLabel", {
		Text = "ComponentStory",
	})
end

return ComponentStory
