local Main = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local Dash = require(Main.Packages.Dash)
local Types = require(Main.Src.Types)
local StoryHost = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local waitFor = ReactTestingLibrary.waitFor

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local SETTINGS: Types.Settings = {
	reducedMotion = false,
	preferredTransparency = 1,
	preferredTextSize = Enum.PreferredTextSize.Medium,
	scale = 1,
}

describe("StoryHost", function()
	-- Roact host elements are not typed as React.ReactNode.
	local function getProps(controls: any?)
		local definition = {
			story = function()
				return Roact.createElement("TextLabel", {
					Text = "Test",
				})
			end,
			roact = Roact,
		}
		return {
			StoryProps = {
				story = definition.story,
				definition = definition,
			},
			Controls = controls,
			ColorMode = "Light",
			ThemeName = "Default",
			Platform = "Console",
		}
	end

	it("should render correctly", function()
		local result = render(MockWrap(Roact.createElement(StoryHost, getProps())))
		expect(result.container:FindFirstChild("Element", true).Name).never.toBeNil()
	end)

	it("should wrap the story when controls are shown", function()
		local result = render(MockWrap(Roact.createElement(
			StoryHost,
			getProps(Roact.createElement("TextLabel", {
				Text = "StoryControls",
			}))
		)))

		waitFor(function()
			local story = result.getByText("Test")
			local controls = result.getByText("StoryControls")
			expect(story.AbsolutePosition.X).toBeGreaterThan(controls.AbsolutePosition.X)
		end):expect()
		expect(result.queryByText("Story")).toBeNil()
	end)

	local function renderHost(props)
		-- The inspector waits for StoryRef. Leaving it empty keeps that wait
		-- going quietly until unmount.
		local function element(overrides)
			return MockWrap(Roact.createElement(
				StoryHost,
				Dash.join({
					StoryRef = { current = nil },
					ColorMode = "Light",
					ThemeName = "Default",
					Platform = "Default",
					Settings = SETTINGS,
				}, overrides)
			))
		end
		local result = render(element(props))
		return result, element
	end

	local function textStory(text: string)
		local function story()
			return Roact.createElement("TextLabel", {
				Text = text,
			})
		end
		return {
			story = story,
			definition = {
				story = story,
				roact = Roact,
			},
		}
	end

	it("should show the mount error and clear it once a working story loads", function()
		local failing = {
			story = function()
				return nil
			end,
			definition = {
				roact = {
					createElement = Roact.createElement,
					-- Legacy Roact renders in mount, so a throwing story errors out of it.
					mount = function()
						error("story failed to render")
					end,
				},
			},
		}
		local result, element = renderHost({ StoryProps = failing })
		local errorText = result.getByText("An error occurred when loading the story", { exact = false })
		expect(errorText.Text).toContain("story failed to render")

		result.rerender(element({ StoryProps = textStory("Recovered") }))
		waitFor(function()
			expect(result.getByText("Recovered")).toBeDefined()
		end):expect()
		expect(result.queryByText("An error occurred when loading the story", { exact = false })).toBeNil()
	end)

	it("should let FixedSize stories fill the pane instead of sizing to their content", function()
		local storyProps = textStory("Fixed")
		local result, element = renderHost({ StoryProps = storyProps, FixedSize = true })
		local entry = result.container:FindFirstChild("Element", true)
		assert(entry and entry:IsA("GuiObject"), "expected the story host")
		local content = entry:FindFirstChild("Content")
		assert(content, "expected the story content")
		local frame = content:FindFirstChild("Frame")
		assert(frame and frame:IsA("Frame"), "expected the story frame")
		expect(entry.Size).toEqual(UDim2.fromScale(1, 1))
		expect(frame.Size).toEqual(UDim2.fromScale(1, 1))
		expect(frame.AutomaticSize).toBe(Enum.AutomaticSize.None)

		result.rerender(element({ StoryProps = storyProps }))
		expect(frame.Size).toEqual(UDim2.fromScale(1, 0))
		expect(frame.AutomaticSize).toBe(Enum.AutomaticSize.Y)
	end)

	it("should render only the story frame when Bare", function()
		local result = renderHost({
			Name = "Bare story",
			Summary = "Bare summary",
			StoryProps = textStory("Bare content"),
			Bare = true,
		})
		waitFor(function()
			expect(result.getByText("Bare content")).toBeDefined()
		end):expect()
		local root = result.container:FindFirstChild("Element", true)
		assert(root, "expected the story root")
		expect(root:FindFirstChild("Frame")).never.toBeNil()
		expect(root:FindFirstChild("Content")).toBeNil()
		expect(result.queryByText("Bare story")).toBeNil()
		expect(result.queryByText("Bare summary", { exact = false })).toBeNil()
	end)

	it("should rerender the mounted story when the color mode or settings change", function()
		local unmounts = 0
		local Story = Roact.Component:extend("Story")
		function Story:render()
			return Roact.createElement("TextLabel", {
				Text = `{self.props.colorMode} at {self.props.settings.scale}`,
			})
		end
		function Story:willUnmount()
			unmounts += 1
		end
		local storyProps = {
			story = Story,
			definition = {
				story = Story,
				roact = Roact,
			},
		}

		local result, element = renderHost({ StoryProps = storyProps })
		waitFor(function()
			expect(result.getByText("Light at 1")).toBeDefined()
		end):expect()

		result.rerender(element({ StoryProps = storyProps, ColorMode = "Dark" }))
		waitFor(function()
			expect(result.getByText("Dark at 1")).toBeDefined()
		end):expect()

		result.rerender(element({
			StoryProps = storyProps,
			ColorMode = "Dark",
			Settings = Dash.join(SETTINGS, { scale = 2 }),
		}))
		waitFor(function()
			expect(result.getByText("Dark at 2")).toBeDefined()
		end):expect()
		expect(unmounts).toBe(0)
	end)

	it("should unmount the old story and mount a reloaded one with its own library", function()
		local unmounts = 0
		local OldStory = Roact.Component:extend("OldStory")
		function OldStory:render()
			return Roact.createElement("TextLabel", {
				Text = `Old story {self.props.colorMode}`,
			})
		end
		function OldStory:willUnmount()
			unmounts += 1
		end
		local oldProps = {
			story = OldStory,
			definition = {
				story = OldStory,
				roact = Roact,
			},
		}

		-- A reload brings a fresh copy of the story's library.
		local reloadedMounts = 0
		local reloadedRoact = setmetatable({
			mount = function(...)
				reloadedMounts += 1
				return Roact.mount(...)
			end,
		}, { __index = Roact })
		local function NewStory()
			return Roact.createElement("TextLabel", {
				Text = "New story",
			})
		end
		local newProps = {
			story = NewStory,
			definition = {
				story = NewStory,
				roact = reloadedRoact,
			},
		}

		local result, element = renderHost({ StoryProps = oldProps })
		waitFor(function()
			expect(result.getByText("Old story Light")).toBeDefined()
		end):expect()
		result.rerender(element({ StoryProps = oldProps, ColorMode = "Dark" }))
		waitFor(function()
			expect(result.getByText("Old story Dark")).toBeDefined()
		end):expect()
		expect(unmounts).toBe(0)

		result.rerender(element({ StoryProps = newProps, ColorMode = "Dark" }))
		waitFor(function()
			expect(result.getByText("New story")).toBeDefined()
			expect(result.queryByText("Old story Dark")).toBeNil()
			expect(unmounts).toBe(1)
		end):expect()
		expect(reloadedMounts).toBe(1)
	end)
end)
