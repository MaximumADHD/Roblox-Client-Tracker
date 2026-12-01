return {
	name = "Widget",
	summary = "Configurable",
	controls = {
		enabled = true,
	},
	stories = {
		Example = {
			name = "Example",
			summary = "An example",
			story = function(props)
				-- lute-lint-ignore(noEnginePrimitives)
				return props.definition.roact.createElement("TextLabel", {
					Text = "ControlsExample",
				})
			end,
		},
	},
}
