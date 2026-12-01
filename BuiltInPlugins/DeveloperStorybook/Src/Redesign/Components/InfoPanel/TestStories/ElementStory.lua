local Main = script.Parent.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)

-- lute-lint-ignore(noEnginePrimitives)
return Roact.createElement("TextLabel", {
	Text = "ElementStory",
})
