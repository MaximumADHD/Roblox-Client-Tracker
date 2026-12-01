return {
	name = "Toggle",
	controls = {
		enabled = true,
	},
	stories = {
		Example = function(props)
			-- lute-lint-ignore(noEnginePrimitives)
			return props.definition.roact.createElement("TextLabel", {
				Text = `Enabled: {props.controls.enabled}`,
			})
		end,
	},
}
