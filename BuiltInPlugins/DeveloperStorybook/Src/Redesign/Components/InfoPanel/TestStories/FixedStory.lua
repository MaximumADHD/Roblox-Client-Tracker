return {
	name = "FixedPane",
	story = function(props)
		-- lute-lint-ignore(noEnginePrimitives)
		return props.definition.roact.createElement("TextLabel", {
			Text = "FixedStory",
		})
	end,
}
