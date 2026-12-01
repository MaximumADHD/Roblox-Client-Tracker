return {
	name = "ButtonGroup.Item",
	summary = "A group of buttons",
	controls = {
		label = "Hello",
		count = 2,
		size = { "Small", "Large" },
	},
	story = function(props)
		-- lute-lint-ignore(noEnginePrimitives)
		return props.definition.roact.createElement("TextLabel", {
			Name = "LoadedStory",
			Text = "LoadedStory",
		})
	end,
	stories = {
		Example = function(props)
			-- lute-lint-ignore(noEnginePrimitives)
			return props.definition.roact.createElement("TextLabel", {
				Text = "ExampleSubStory",
			})
		end,
		Named = {
			name = "",
			summary = "A named example",
			story = function(props)
				-- lute-lint-ignore(noEnginePrimitives)
				return props.definition.roact.createElement("TextLabel", {
					Text = "NamedSubStory",
				})
			end,
		},
		Skipped = {
			name = "Skipped",
			story = false,
		},
	},
	docs = {
		Props = {
			{
				Name = "Text",
				Type = "string",
				IsOptional = true,
				Comment = "The label",
				Default = "Ok",
			},
		},
		Style = {
			{
				Name = "Padding",
				Type = "number",
				IsOptional = false,
			},
		},
	},
	create = function()
		script:SetAttribute("Created", true)
	end,
	destroy = function()
		script:SetAttribute("Destroyed", true)
	end,
}
