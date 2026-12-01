local Main = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local Footer = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)
local SelectStory = require(Main.Src.Actions.SelectStory)

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

describe("Footer", function()
	it("should not render unless story is setup in the state", function()
		local result = render(MockWrap(Roact.createElement(Footer)))
		expect(result.container:FindFirstChild("Element", true)).toBeNil()
	end)

	it("should offer explore, tests, and source for the selected story", function()
		local result = render(MockWrap(
			Roact.createElement(Footer, {
				StoryRef = {
					current = Instance.new("Frame"),
				},
			}),
			{
				PluginExtensions = {
					OpenScript = function() end,
				},
				onStoreCreated = function(store)
					store:dispatch(SelectStory({
						Name = "Button",
						Icon = "Story",
						Children = {},
						GetChildren = function()
							return {}
						end,
						Script = Instance.new("ModuleScript"),
					}))
				end,
			}
		))

		expect(result.getByText("Explore")).never.toBeNil()
		expect(result.getByText("Run Tests")).never.toBeNil()
		expect(result.getByText("View Source")).never.toBeNil()
	end)

	it("should not offer story actions when the selection has no script", function()
		local result = render(MockWrap(
			Roact.createElement(Footer, {
				StoryRef = {
					current = Instance.new("Frame"),
				},
			}),
			{
				PluginExtensions = {
					OpenScript = function() end,
				},
				onStoreCreated = function(store)
					store:dispatch(SelectStory({
						Name = "Components",
						Icon = "Folder",
						Children = {},
						GetChildren = function()
							return {}
						end,
					}))
				end,
			}
		))

		expect(result.queryByText("Explore")).toBeNil()
		expect(result.queryByText("Run Tests")).toBeNil()
		expect(result.queryByText("View Source")).toBeNil()
	end)
end)
