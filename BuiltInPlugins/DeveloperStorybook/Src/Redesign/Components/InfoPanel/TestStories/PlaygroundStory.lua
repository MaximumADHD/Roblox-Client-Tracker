return {
	name = "Input",
	controls = {
		text = "hi",
	},
	stories = {
		Playground = {
			name = "Playground",
			summary = "Interactive",
			story = function(props)
				-- lute-lint-ignore(noEnginePrimitives)
				return props.definition.roact.createElement("TextLabel", {
					Text = "PlaygroundStory",
				})
			end,
		},
	},
}
