local Main = script.Parent.Parent.Parent.Parent.Parent
local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

-- SplitPane only handles drags inside a PluginGui. Record its props so tests can
-- drive the resize callbacks, and keep rendering the real pane.
local mockSplitPane: { props: any } = { props = nil }
jest.mock(Main.Packages.Framework, function()
	local React = require(Main.Packages.React)
	local actual = jest.requireActual(Main.Packages.Framework) :: any
	local function SplitPane(props)
		mockSplitPane.props = props
		return React.createElement(actual.UI.SplitPane, props)
	end
	-- Framework is strict, so extend it through __index instead of cloning it.
	return setmetatable({
		UI = setmetatable({ SplitPane = SplitPane }, { __index = actual.UI }),
	}, { __index = actual })
end)

local Roact = require(Main.Packages.Roact)
local ReactRoblox = require(Main.Packages.ReactRoblox)
local Window = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)
local SelectStory = require(Main.Src.Actions.SelectStory)
local SetShowFlagsTab = require(Main.Src.Actions.SetShowFlagsTab)
local SetStories = require(Main.Src.Actions.SetStories)
local TestLoader = require(Main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act
local fireEvent = ReactTestingLibrary.fireEvent
local waitFor = ReactTestingLibrary.waitFor

local function isShown(inst: Instance): boolean
	local current: Instance? = inst
	while current do
		if current:IsA("GuiObject") and not current.Visible then
			return false
		end
		current = current.Parent
	end
	return true
end

local function findSearch(root: Instance): Instance?
	for _, descendant in root:GetDescendants() do
		if descendant:IsA("TextLabel") and descendant.Text == "Search..." then
			return descendant
		end
		if descendant:IsA("TextBox") and descendant.PlaceholderText == "Search..." then
			return descendant
		end
	end
	return nil
end

describe("Window", function()
	it("should create and destroy Window without errors", function()
		local result = render(MockWrap(Roact.createElement(Window, {})))
		expect(result.container:FindFirstChild("Element", true)).never.toBeNil()
	end)

	it("should render the sidebar collapse toggle", function()
		local result = render(MockWrap(Roact.createElement(Window, {})))
		expect(result.getByTestId("sidebar-toggle")).toBeDefined()
	end)

	it("should keep the story panel mounted when the sidebar collapses", function()
		local result = render(MockWrap(Roact.createElement(Window, {})))
		local prompt = result.getByText("Select a story from the tree")

		fireEvent.click(result.getByTestId("sidebar-toggle"))
		waitFor(function()
			expect(result.queryByTestId("sidebar-tabs")).toBeNil()
		end, {
			timeout = 1000,
		}):expect()
		expect(result.getByText("Select a story from the tree")).toBe(prompt)

		fireEvent.click(result.getByTestId("sidebar-toggle"))
		waitFor(function()
			expect(result.queryByTestId("sidebar-tabs")).never.toBeNil()
		end, {
			timeout = 1000,
		}):expect()
		expect(result.getByText("Select a story from the tree")).toBe(prompt)
	end)

	it("should switch the sidebar between stories and flags", function()
		local function clickTab(result, id: string)
			fireEvent.click(result.getByTestId("sidebar-tabs--item-" .. id))
		end

		local result = render(MockWrap(Roact.createElement(Window, {})))
		local search = findSearch(result.container)
		assert(search, "expected the search field")
		expect(isShown(search)).toBe(true)

		clickTab(result, "flags")
		search = findSearch(result.container)
		assert(search, "expected the search field")
		expect(isShown(search)).toBe(false)
		local status = result.getByTestId("flags-panel-status")
		expect(isShown(status)).toBe(true)

		clickTab(result, "stories")
		search = findSearch(result.container)
		assert(search, "expected the search field")
		expect(isShown(search)).toBe(true)
	end)

	it("should hide the flags tab when the setting is off and restore it", function()
		local store
		local result = render(MockWrap(Roact.createElement(Window, {}), {
			onStoreCreated = function(nextStore)
				store = nextStore
			end,
		}))
		expect(result.queryByTestId("sidebar-tabs--item-flags")).never.toBeNil()

		fireEvent.click(result.getByTestId("sidebar-tabs--item-flags"))
		local search = findSearch(result.container)
		assert(search, "expected the search field")
		expect(isShown(search)).toBe(false)

		store:dispatch(SetShowFlagsTab(false))
		waitFor(function()
			expect(result.queryByTestId("sidebar-tabs")).toBeNil()
			search = findSearch(result.container)
			assert(search, "expected the search field")
			expect(isShown(search)).toBe(true)
		end):expect()

		store:dispatch(SetShowFlagsTab(true))
		waitFor(function()
			expect(result.queryByTestId("sidebar-tabs--item-flags")).never.toBeNil()
			expect(isShown(result.getByTestId("flags-panel-status"))).toBe(true)
		end):expect()
	end)

	it("should leave the flags tab hidden when it starts off", function()
		local result = render(MockWrap(Roact.createElement(Window, {}), {
			onStoreCreated = function(nextStore)
				nextStore:dispatch(SetShowFlagsTab(false))
			end,
		}))
		expect(result.queryByTestId("sidebar-tabs")).toBeNil()
		expect(findSearch(result.container)).never.toBeNil()
	end)

	it("should swap in the collapsed rail and expand it again", function()
		local result = render(MockWrap(Roact.createElement(Window, {})))
		expect(findSearch(result.container)).never.toBeNil()

		fireEvent.click(result.getByTestId("sidebar-toggle"))
		waitFor(function()
			expect(findSearch(result.container)).toBeNil()
		end, {
			timeout = 1000,
		}):expect()

		fireEvent.click(result.getByTestId("sidebar-toggle"))
		waitFor(function()
			expect(findSearch(result.container)).never.toBeNil()
		end, {
			timeout = 1000,
		}):expect()
	end)

	it("should follow a drag at once and keep the expanded width while collapsed", function()
		local result = render(MockWrap(Roact.createElement(Window, {})))
		local function sidebarWidth(): number
			return mockSplitPane.props.Sizes[1].Offset
		end
		expect(sidebarWidth()).toBe(300)

		-- A drag snaps the pane to the pointer instead of easing toward it.
		act(function()
			mockSplitPane.props.OnResizeStart()
			mockSplitPane.props.OnSizesChange({ UDim.new(0, 420), UDim.new(1, -420) })
		end)
		expect(sidebarWidth()).toBe(420)
		act(function()
			mockSplitPane.props.OnResizeEnd()
		end)

		fireEvent.click(result.getByTestId("sidebar-toggle"))
		waitFor(function()
			expect(result.queryByTestId("sidebar-tabs")).toBeNil()
		end, {
			timeout = 1000,
		}):expect()
		act(function()
			mockSplitPane.props.OnSizesChange({ UDim.new(0, 500), UDim.new(1, -500) })
		end)

		-- Expanding restores the width from before the collapse.
		fireEvent.click(result.getByTestId("sidebar-toggle"))
		waitFor(function()
			expect(sidebarWidth()).toBe(420)
		end, {
			timeout = 1000,
		}):expect()
	end)

	it("should warn on the Flags tab while the component on view has matching flags", function()
		local place = Instance.new("Folder")
		local scripts: { ModuleScript } = {}
		local function moduleScript(name: string, source: string): ModuleScript
			local created = Instance.new("ModuleScript")
			created.Name = name
			created.Source = source
			created.Parent = place
			table.insert(scripts, created)
			return created
		end
		local book = {
			roact = Roact,
			reactRoblox = ReactRoblox,
		}
		local function storyItem(name: string, storyScript: ModuleScript)
			return {
				Name = name,
				Icon = "Story",
				Children = {},
				GetChildren = function()
					return {}
				end,
				Script = storyScript,
				Storybook = book,
			}
		end
		local function plainStory(text: string): string
			return 'return { story = function(props) return props.definition.roact.createElement("TextLabel", { Text = "'
				.. text
				.. '" }) end }'
		end
		-- Reports one match while the search names Button.
		local flags = storyItem(
			"Flags",
			moduleScript(
				"Flags.story",
				[=[
return {
	story = function(props)
		local count = if string.find(props.searchText, "Button", 1, true) then 1 else 0
		task.defer(props.onMatchCount, count)
		return props.definition.roact.createElement("TextLabel", { Text = "FlagsStory" })
	end,
}
]=]
			)
		)
		local button = storyItem("Button", moduleScript("Button.story", plainStory("ButtonStory")))
		local accordion = storyItem("Accordion", moduleScript("Accordion.story", plainStory("AccordionStory")))

		local ok, err = pcall(function()
			local store
			local result = render(MockWrap(Roact.createElement(Window, {}), {
				onStoreCreated = function(nextStore)
					store = nextStore
					nextStore:dispatch(SetStories({ flags, button, accordion }))
					nextStore:dispatch(SelectStory(button))
				end,
			}))
			waitFor(function()
				expect(result.getByTestId("sidebar-tabs--flags-warning")).toBeDefined()
			end, {
				timeout = 3000,
			}):expect()

			store:dispatch(SelectStory(accordion))
			act(function()
				store:flush()
			end)
			waitFor(function()
				expect(result.queryByTestId("sidebar-tabs--flags-warning")).toBeNil()
			end, {
				timeout = 3000,
			}):expect()
			result.unmount()
		end)

		for _, created in scripts do
			ModuleLoader:clear(created)
		end
		place:Destroy()
		if not ok then
			error(err)
		end
	end)
end)
