--[[
	Actions for the selected story, shown in the sidebar settings panel.
]]

local Main = script.Parent.Parent.Parent.Parent
local Types = require(Main.Src.Types)
local React = require(Main.Packages.React)
local RoactRodux = require(Main.Packages.RoactRodux)

local Framework = require(Main.Packages.Framework)
local ContextServices = Framework.ContextServices
local Plugin = ContextServices.Plugin

local TestLoader = require(Main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader

local Foundation = require(Main.Packages.Foundation)
local View = Foundation.View
local Button = Foundation.Button
local InputSize = Foundation.Enums.InputSize

local SelectionService = game:GetService("Selection")

local function Footer(
	props: { StoryRef: React.RefObject<GuiObject?>, LayoutOrder: number, SelectedStory: Types.StoryItem? }
)
	local plugin = Plugin.use():get()

	local selectedStory = props.SelectedStory
	-- Folders and storybooks are selectable rows, but they have no story script.
	if selectedStory == nil or selectedStory.Script == nil or typeof(plugin.OpenScript) ~= "function" then
		return nil
	end
	local storyScript = selectedStory.Script

	local runTests = function()
		local TestEZ = ModuleLoader:load(Main.Packages.Dev.TestEZ)
		local TestBootstrap = TestEZ.TestBootstrap
		local TextReporter = TestEZ.Reporters.TextReporter
		local children
		if selectedStory.Storybook and selectedStory.Storybook.mapTests then
			children = selectedStory.Storybook:mapTests(storyScript)
		else
			children = { storyScript.Parent }
		end
		TestBootstrap:run(children, TextReporter)
	end

	local viewStorySource = function()
		plugin:OpenScript(storyScript)
		SelectionService:Set({ storyScript })
	end

	local explore = function()
		SelectionService:Set({ props.StoryRef.current })
	end

	return React.createElement(View, {
		tag = "row wrap gap-small size-full-0 auto-y",
		LayoutOrder = props.LayoutOrder,
	}, {
		Explore = React.createElement(Button, {
			LayoutOrder = 2,
			text = "Explore",
			size = InputSize.XSmall,
			onActivated = explore,
		}),
		RunTests = React.createElement(Button, {
			LayoutOrder = 3,
			text = "Run Tests",
			size = InputSize.XSmall,
			onActivated = runTests,
		}),
		StorySource = React.createElement(Button, {
			LayoutOrder = 4,
			text = "View Source",
			size = InputSize.XSmall,
			onActivated = viewStorySource,
		}),
	})
end

return RoactRodux.connect(function(state: Types.RoduxStore)
	return {
		SelectedStory = state.Stories.selectedStory,
	}
end)(Footer)
