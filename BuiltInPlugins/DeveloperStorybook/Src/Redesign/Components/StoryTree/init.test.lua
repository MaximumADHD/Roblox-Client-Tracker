local Main = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local StoryTree = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)
local SetStories = require(Main.Src.Actions.SetStories)
local SetSearch = require(Main.Src.Actions.SetSearch)
local ToggleStory = require(Main.Src.Actions.ToggleStory)
local TestLoader = require(Main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act
local fireEvent = ReactTestingLibrary.fireEvent
local waitFor = ReactTestingLibrary.waitFor

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

describe("StoryTree", function()
	it("should render correctly", function()
		local result = render(MockWrap(Roact.createElement(StoryTree)))
		expect(result.container:FindFirstChild("Element", true)).never.toBeNil()
	end)

	local function renderFolderRow(callbacks: { OnPress: ((any) -> ())?, OnToggle: ((any) -> ())? })
		local item = {
			Name = "Components",
			Icon = "Folder",
		}
		local result = render(MockWrap(Roact.createElement("Frame", {
			Size = UDim2.fromOffset(400, 24),
		}, {
			Folder = Roact.createElement(StoryTree.Row, {
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.fromOffset(400, 24),
				Depth = 0,
				Selected = true,
				Expanded = true,
				Children = { {} },
				Item = item,
				OnPress = callbacks.OnPress or function() end,
				OnToggle = callbacks.OnToggle or function() end,
			}),
		})))
		return result, item
	end

	it("should render a folder row and a story row", function()
		local result = render(MockWrap(Roact.createElement("Frame", {
			Size = UDim2.fromOffset(400, 80),
		}, {
			Folder = Roact.createElement(StoryTree.Row, {
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.fromOffset(400, 24),
				Depth = 0,
				Selected = true,
				Expanded = true,
				Children = { {} },
				Item = {
					Name = "Components",
					Icon = "Folder",
				},
				OnPress = function() end,
				OnToggle = function() end,
			}),
			Story = Roact.createElement(StoryTree.Row, {
				Position = UDim2.fromOffset(0, 24),
				Size = UDim2.fromOffset(400, 24),
				Depth = 1,
				Selected = false,
				Expanded = false,
				Children = {},
				Item = {
					Name = "Button",
					Icon = "Story",
				},
				OnPress = function() end,
				OnToggle = function() end,
			}),
		})))

		expect(result.getByText("Components")).never.toBeNil()
		expect(result.getByText("Button")).never.toBeNil()
	end)

	it("should call OnPress when the row is pressed", function()
		local pressedItem = nil
		local result, item = renderFolderRow({
			OnPress = function(row)
				pressedItem = row.Item
			end,
		})

		local rowButton = result.getByText("Components"):FindFirstAncestorWhichIsA("GuiButton")
		expect(rowButton).never.toBeNil()
		fireEvent.click(rowButton)
		expect(pressedItem).toBe(item)
	end)

	it("should call OnToggle when the chevron is pressed", function()
		local toggledItem = nil
		local result, item = renderFolderRow({
			OnToggle = function(row)
				toggledItem = row.Item
			end,
		})

		local rowButton = result.getByText("Components"):FindFirstAncestorWhichIsA("GuiButton")
		expect(rowButton).never.toBeNil()
		assert(rowButton, "expected the story row")
		local toggle = rowButton:FindFirstChildWhichIsA("GuiButton", true)
		expect(toggle).never.toBeNil()
		fireEvent.click(toggle)
		expect(toggledItem).toBe(item)
	end)

	it("should not show a flag on a component without flags", function()
		local flaggedItem = {
			Name = "Accordion",
			Icon = "Folder",
		}
		local result = render(MockWrap(Roact.createElement("Frame", {
			Size = UDim2.fromOffset(400, 24),
		}, {
			Row = Roact.createElement(StoryTree.Row, {
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.fromOffset(400, 24),
				Depth = 1,
				Selected = false,
				Expanded = false,
				Children = {},
				Item = {
					Name = "Button",
					Icon = "Folder",
				},
				FlaggedItems = { [flaggedItem] = true },
				OnPress = function() end,
				OnToggle = function() end,
			}),
		})))

		expect(result.getByText("Button")).never.toBeNil()
		expect(result.queryByTestId("story-tree--flag-Button")).toBeNil()
	end)

	it("should show a flag on a component that has flags", function()
		local item = {
			Name = "Accordion",
			Icon = "Folder",
		}
		local result = render(MockWrap(Roact.createElement("Frame", {
			Size = UDim2.fromOffset(400, 24),
		}, {
			Row = Roact.createElement(StoryTree.Row, {
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.fromOffset(400, 24),
				Depth = 1,
				Selected = false,
				Expanded = false,
				Children = {},
				Item = item,
				FlaggedItems = { [item] = true },
				OnPress = function() end,
				OnToggle = function() end,
			}),
		})))

		expect(result.getByTestId("story-tree--flag-Accordion")).never.toBeNil()
	end)

	local function getItemChildren(item)
		return item.Children
	end

	-- Foundation/Utility/Flags next to Foundation/Button.story, under a Components book.
	local function foundationTree()
		local foundation = Instance.new("Folder")
		foundation.Name = "Foundation"
		local utility = Instance.new("Folder")
		utility.Name = "Utility"
		utility.Parent = foundation
		local flags = Instance.new("ModuleScript")
		flags.Name = "Flags"
		flags.Parent = utility
		local storyScript = Instance.new("ModuleScript")
		storyScript.Name = "Button.story"
		storyScript.Parent = foundation

		local story = {
			Name = "Button.story",
			Icon = "Story",
			Children = {},
			GetChildren = getItemChildren,
			Script = storyScript,
		}
		local button = {
			Name = "Button",
			Icon = "Folder",
			Children = { story },
			GetChildren = getItemChildren,
		}
		local book = {
			Name = "Components",
			Icon = "Storybook",
			Children = { button },
			GetChildren = getItemChildren,
		}
		return {
			foundation = foundation,
			flags = flags,
			story = story,
			button = button,
			book = book,
		}
	end

	local function renderConnectedTree(stories, expansion)
		local store
		local result = render(MockWrap(
			Roact.createElement("Frame", {
				Size = UDim2.fromOffset(400, 400),
			}, {
				Tree = Roact.createElement(StoryTree),
			}),
			{
				onStoreCreated = function(nextStore)
					store = nextStore
					nextStore:dispatch(SetStories(stories))
					nextStore:dispatch(ToggleStory(expansion))
				end,
			}
		))
		local function flush()
			act(function()
				store:flush()
			end)
		end
		-- TreeView mounts its rows once it has a measured size.
		waitFor(function()
			expect(result.getByText(stories[1].Name)).toBeDefined()
		end):expect()
		return result, store, flush
	end

	-- Run a test body, then always undo the module cache entry and the place tree.
	local function withFoundationTree(body: (any) -> ())
		local tree = foundationTree()
		local ok, err = pcall(body, tree)
		ModuleLoader.cache[tree.flags] = nil
		tree.foundation:Destroy()
		if not ok then
			error(err)
		end
	end

	it("should read Foundation flags from the module cache without loading them", function()
		withFoundationTree(function(tree)
			local requireCalls = 0
			local loadCalls = 0
			local originalRequire = ModuleLoader._require
			local originalLoad = ModuleLoader.load
			ModuleLoader._require = function(self, moduleScript)
				if moduleScript == tree.flags then
					requireCalls += 1
				end
				return originalRequire(self, moduleScript)
			end
			ModuleLoader.load = function(self, moduleScript)
				if moduleScript == tree.flags then
					loadCalls += 1
				end
				return originalLoad(self, moduleScript)
			end

			local ok, err = pcall(function()
				local result, store, flush = renderConnectedTree({ tree.book }, { [tree.book] = true })

				-- Nothing has loaded Flags yet. Searching re-renders the tree.
				store:dispatch(SetSearch("Button"))
				flush()
				expect(requireCalls).toBe(0)
				expect(loadCalls).toBe(0)

				-- A story load fills the cache later. The tree must read it, not require it.
				ModuleLoader.cache[tree.flags] = {
					FoundationButtonBeta = true,
				}
				store:dispatch(SetSearch(""))
				flush()
				waitFor(function()
					expect(result.getByTestId("story-tree--flag-Button")).toBeDefined()
				end):expect()
				expect(requireCalls).toBe(0)
				expect(loadCalls).toBe(0)
			end)

			ModuleLoader._require = originalRequire
			ModuleLoader.load = originalLoad
			if not ok then
				error(err)
			end
		end)
	end)

	it("should treat a non-table Flags cache entry as no flags until a table arrives", function()
		withFoundationTree(function(tree)
			-- A module that failed or returned a non-table value.
			ModuleLoader.cache[tree.flags] = true
			local result, store, flush = renderConnectedTree({ tree.book }, { [tree.book] = true })
			expect(result.getByText("Button")).toBeDefined()
			expect(result.queryByTestId("story-tree--flag-Button")).toBeNil()

			store:dispatch(SetSearch("Button"))
			flush()
			store:dispatch(SetSearch(""))
			flush()
			expect(result.queryByTestId("story-tree--flag-Button")).toBeNil()

			ModuleLoader.cache[tree.flags] = {
				FoundationButtonBeta = true,
			}
			store:dispatch(SetSearch("Button"))
			flush()
			store:dispatch(SetSearch(""))
			flush()
			waitFor(function()
				expect(result.getByTestId("story-tree--flag-Button")).toBeDefined()
			end):expect()
		end)
	end)

	it("should select rows and toggle folders through the store", function()
		withFoundationTree(function(tree)
			local result, store, flush = renderConnectedTree({ tree.book }, { [tree.book] = true })
			local function rowButton(text: string): GuiButton
				local row = result.getByText(text):FindFirstAncestorWhichIsA("GuiButton")
				assert(row, `expected a row for "{text}"`)
				return row
			end
			local function chevron(text: string): GuiButton
				local toggle = rowButton(text):FindFirstChildWhichIsA("GuiButton", true)
				assert(toggle, `expected a chevron for "{text}"`)
				return toggle
			end
			expect(result.queryByText("Button.story")).toBeNil()

			-- Pressing a folder row selects it and opens it.
			fireEvent.click(rowButton("Button"))
			flush()
			expect(store:getState().Stories.selectedStory).toBe(tree.button)
			expect(store:getState().Stories.expandedStories[tree.button]).toBe(true)
			waitFor(function()
				expect(result.getByText("Button.story")).toBeDefined()
			end):expect()

			-- The chevron only toggles.
			fireEvent.click(chevron("Button"))
			flush()
			expect(store:getState().Stories.expandedStories[tree.button]).toBe(false)
			expect(store:getState().Stories.selectedStory).toBe(tree.button)
			waitFor(function()
				expect(result.queryByText("Button.story")).toBeNil()
			end):expect()

			fireEvent.click(chevron("Button"))
			flush()
			waitFor(function()
				expect(result.getByText("Button.story")).toBeDefined()
			end):expect()
			fireEvent.click(rowButton("Button.story"))
			flush()
			expect(store:getState().Stories.selectedStory).toBe(tree.story)
		end)
	end)

	it("should leave the Flags storybook out of the tree", function()
		withFoundationTree(function(tree)
			local flagsBook = {
				Name = "Flags",
				Icon = "Storybook",
				Children = {},
				GetChildren = getItemChildren,
			}
			local result = renderConnectedTree({ tree.book, flagsBook }, { [tree.book] = true })
			expect(result.getByText("Components")).toBeDefined()
			expect(result.queryByText("Flags")).toBeNil()
		end)
	end)
end)
