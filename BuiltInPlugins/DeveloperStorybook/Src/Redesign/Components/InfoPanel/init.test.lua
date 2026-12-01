local Main = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local ReactRoblox = require(Main.Packages.ReactRoblox)
local InfoPanel = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)
local PreviewFlagsChanged = require(Main.Src.Actions.PreviewFlagsChanged)
local SelectStory = require(Main.Src.Actions.SelectStory)

local TestStories = script.Parent.TestStories

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act
local fireEvent = ReactTestingLibrary.fireEvent
local waitFor = ReactTestingLibrary.waitFor
local within = ReactTestingLibrary.within

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local afterEach = JestGlobals.afterEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local function storyItem(name: string, storyScript: ModuleScript?, storybook, loadError: string?)
	return {
		Name = name,
		Icon = "Story",
		Children = {},
		GetChildren = function(item)
			return item.Children
		end,
		Script = storyScript,
		Storybook = storybook,
		StorybookLoadError = loadError,
	}
end

local function storybook(extra: { fixedSize: boolean? }?)
	local options = extra or {}
	return {
		roact = Roact,
		reactRoblox = ReactRoblox,
		fixedSize = options.fixedSize,
		definition = {
			summary = "Book summary",
		},
		before = function(_self, target: ModuleScript)
			target:SetAttribute("Before", true)
		end,
		mapDefinition = function(definition)
			if definition.source then
				definition.source:SetAttribute("Mapped", true)
			end
			return definition
		end,
		mapStory = function(story)
			return story
		end,
	}
end

-- RichStory records create and destroy as attributes on its module, and the hooks mark it too.
-- A copy per test keeps those attributes and the loaded definition from leaking between tests.
local function richStory(parent: Instance?): ModuleScript
	local copy = TestStories.RichStory:Clone()
	copy.Parent = parent
	return copy
end

local function renderWith(item)
	local store
	local result = render(MockWrap(Roact.createElement(InfoPanel), {
		onStoreCreated = function(nextStore)
			store = nextStore
			nextStore:dispatch(SelectStory(item))
		end,
	}))
	return result, store
end

local function waitForText(queries, text: string)
	waitFor(function()
		expect(queries.getByText(text)).toBeDefined()
	end, {
		timeout = 3000,
	}):expect()
end

local function waitForSnippet(queries, snippet: string)
	waitFor(function()
		expect(queries.getByText(function(content: string)
			return string.find(content, snippet, 1, true) ~= nil
		end)).toBeDefined()
	end, {
		timeout = 3000,
	}):expect()
end

-- The contents list eases open inside a clip, and a click on a clipped row is rejected.
local function openTocItem(result, id: string): GuiObject
	local testId = "section-toc-item-" .. id
	-- Until the header is laid out the list floats open. It then docks under the
	-- header and eases shut, so wait for that before opening it again.
	waitFor(function()
		expect(result.queryByText("On this page")).toBeNil()
		expect(result.queryByTestId(testId)).toBeNil()
	end):expect()
	fireEvent.click(result.getByTestId("section-toc-toggle"))
	local item: GuiObject? = nil
	waitFor(function()
		local found = result.getByTestId(testId)
		assert(found and found:IsA("GuiObject"), "expected the contents row")
		item = found
		local clip = found:FindFirstAncestor("Scroll")
		assert(clip and clip:IsA("GuiObject"), "expected the contents clip")
		expect(clip.ClipsDescendants).toBe(false)
	end):expect()
	assert(item, "expected the contents row")
	return item
end

describe("InfoPanel", function()
	-- A load blocked on this event stays parked if its test fails before firing it.
	local pendingRelease: BindableEvent? = nil

	afterEach(function()
		if pendingRelease then
			pendingRelease:Fire()
			pendingRelease:Destroy()
			pendingRelease = nil
		end
	end)

	it("should prompt for a story when nothing is selected", function()
		local result = render(MockWrap(Roact.createElement(InfoPanel)))
		expect(result.getByText("Select a story from the tree")).toBeDefined()
	end)

	it("should render docs, controls, and substories for the selected story", function()
		-- Docs links only show for stories under a Foundation folder.
		local foundation = Instance.new("Folder")
		foundation.Name = "Foundation"

		local result = renderWith(storyItem("ButtonGroup.Item", richStory(foundation), storybook()))
		waitForText(result, "LoadedStory")
		waitForText(result, "ButtonGroup.Item")
		waitForText(result, "NamedSubStory")
		expect(result.getByText("Docs")).toBeDefined()
		expect(result.getByText("GitHub")).toBeDefined()
		expect(result.getByText("Changelog")).toBeDefined()

		fireEvent.click(result.getByTestId("controls-expand--item-controls--header"))
		expect(result.getByText("label")).toBeDefined()
		expect(result.getByText("count")).toBeDefined()
		expect(result.getByText("size")).toBeDefined()

		-- The props row sits below the page scroller. fireEvent.click rejects it
		-- while an ancestor clips it. Turning clipping off keeps this instance:
		-- resizing those ancestors re-renders the list and destroys the row, and
		-- the click then parents the detached "Section props" row under a ScreenGui.
		local propsItem = openTocItem(result, "props")
		local ancestor = propsItem.Parent
		while ancestor and ancestor ~= result.container do
			if ancestor:IsA("GuiObject") then
				ancestor.ClipsDescendants = false
			end
			ancestor = ancestor.Parent
		end
		fireEvent.click(propsItem)

		foundation:Destroy()
	end)

	it("should open the summary popover from the info button", function()
		local result = renderWith(storyItem("ButtonGroup.Item", richStory(), storybook()))
		waitForText(result, "LoadedStory")
		-- The popover portals into CoreGui, outside the rendered panel.
		local coreGui = within(game:GetService("CoreGui"))
		expect(coreGui.queryByText("Book summary")).toBeNil()
		fireEvent.click(result.getByTestId("story-summary-info"))
		waitForText(coreGui, "Book summary")
	end)

	it("should run the storybook hooks on the selected story", function()
		local richScript = richStory()
		local result = renderWith(storyItem("ButtonGroup.Item", richScript, storybook()))
		waitForText(result, "LoadedStory")
		expect(richScript:GetAttribute("Before")).toBe(true)
		expect(richScript:GetAttribute("Mapped")).toBe(true)
	end)

	it("should create the story and destroy it when another story is selected", function()
		local richScript = richStory()
		local result, store = renderWith(storyItem("ButtonGroup.Item", richScript, storybook()))
		waitForText(result, "LoadedStory")
		expect(richScript:GetAttribute("Created")).toBe(true)
		expect(richScript:GetAttribute("Destroyed")).toBeNil()

		store:dispatch(SelectStory(storyItem("Widget", TestStories.ControlsStory, storybook())))
		waitForText(result, "ControlsExample")
		expect(richScript:GetAttribute("Destroyed")).toBe(true)
	end)

	it("should load each story shape and surface load errors", function()
		local result, store = renderWith(storyItem("Input", TestStories.PlaygroundStory, storybook()))
		waitForText(result, "PlaygroundStory")

		store:dispatch(SelectStory(storyItem(
			"FixedPane",
			TestStories.FixedStory,
			storybook({
				fixedSize = true,
			})
		)))
		waitForText(result, "FixedStory")

		store:dispatch(SelectStory(storyItem("Lifecycle", TestStories.LifecycleStory, storybook())))
		waitForText(result, "LifecycleStory")

		store:dispatch(SelectStory(storyItem("Plain", TestStories.PlainStory, storybook())))
		waitForText(result, "PlainStory")

		store:dispatch(SelectStory(storyItem("Instance", TestStories.InstanceStory, storybook())))
		waitForText(result, "InstanceStory")

		store:dispatch(SelectStory(storyItem("Element", TestStories.ElementStory, storybook())))
		waitForText(result, "ElementStory")

		store:dispatch(SelectStory(storyItem("Component", TestStories.ComponentStory, storybook())))
		waitForText(result, "ComponentStory")

		store:dispatch(SelectStory(storyItem("Broken", TestStories.BrokenStory, storybook())))
		waitForSnippet(result, "story failed")

		store:dispatch(SelectStory(storyItem("Missing", nil, storybook(), "load failed")))
		waitForSnippet(result, "load failed")

		store:dispatch(SelectStory(storyItem("Empty", nil, storybook())))
		waitForText(result, "Select a story from the tree")
	end)

	it("should keep showing stories after a flag change with nothing loadable selected", function()
		local store
		local result = render(MockWrap(Roact.createElement(InfoPanel), {
			onStoreCreated = function(nextStore)
				store = nextStore
			end,
		}))
		local plain = storyItem("Plain", TestStories.PlainStory, storybook())

		-- Rodux delivers dispatches on the next frame. Flush so the reload lands on its own,
		-- before the next selection arrives.
		local function reloadPreview()
			store:dispatch(PreviewFlagsChanged())
			act(function()
				store:flush()
			end)
		end

		-- No story selected yet.
		reloadPreview()
		store:dispatch(SelectStory(plain))
		waitForText(result, "PlainStory")

		-- A folder row has no script to reload.
		store:dispatch(SelectStory(storyItem("Folder", nil, storybook())))
		waitForText(result, "Select a story from the tree")
		reloadPreview()
		store:dispatch(SelectStory(plain))
		waitForText(result, "PlainStory")

		-- A broken storybook cannot reload either, and its error must stay visible.
		store:dispatch(SelectStory(storyItem("Missing", nil, storybook(), "load failed")))
		waitForSnippet(result, "load failed")
		reloadPreview()
		waitForSnippet(result, "load failed")

		store:dispatch(SelectStory(storyItem("Broken", TestStories.BrokenStory, storybook())))
		waitForSnippet(result, "story failed")

		-- A real story still reloads and comes back.
		store:dispatch(SelectStory(plain))
		waitForText(result, "PlainStory")
		reloadPreview()
		waitForText(result, "PlainStory")
	end)

	it("should ignore a flag reload that finishes after another story is selected", function()
		local releaseReload = Instance.new("BindableEvent")
		pendingRelease = releaseReload
		local loads = 0
		local book = storybook()
		local originalBefore = book.before
		book.before = function(self, target: ModuleScript)
			originalBefore(self, target)
			loads += 1
			if loads >= 2 then
				releaseReload.Event:Wait()
				target:SetAttribute("StaleReloadResumed", true)
			end
		end

		local slowScript = TestStories.PlainStory
		local result, store = renderWith(storyItem("Slow", slowScript, book))
		waitForText(result, "PlainStory")

		store:dispatch(PreviewFlagsChanged())
		waitFor(function()
			expect(loads).toBe(2)
		end):expect()

		store:dispatch(SelectStory(storyItem("Widget", TestStories.ControlsStory, storybook())))
		waitForText(result, "ControlsExample")

		releaseReload:Fire()
		waitFor(function()
			expect(slowScript:GetAttribute("StaleReloadResumed")).toBe(true)
		end):expect()
		waitForText(result, "ControlsExample")
		expect(result.queryByText("PlainStory")).toBeNil()

		slowScript:SetAttribute("StaleReloadResumed", nil)
	end)

	it("should highlight the section picked from the contents list", function()
		local result = renderWith(storyItem("Widget", TestStories.ControlsStory, storybook()))
		waitForText(result, "ControlsExample")

		local example = openTocItem(result, "story:Example")
		local controls = result.getByTestId("section-toc-item-controls")
		expect(controls:HasTag("bg-shift-200")).toBe(true)
		expect(example:HasTag("bg-shift-200")).toBe(false)

		fireEvent.click(example)
		waitFor(function()
			expect(example:HasTag("bg-shift-200")).toBe(true)
			expect(controls:HasTag("bg-shift-200")).toBe(false)
		end):expect()
	end)

	it("should leave out substories whose story is false and label unnamed ones by key", function()
		local result = renderWith(storyItem("ButtonGroup.Item", richStory(), storybook()))
		waitForText(result, "NamedSubStory")

		local named = openTocItem(result, "story:Named")
		expect(within(named).getByText("Named")).toBeDefined()
		expect(result.getByTestId("section-toc-item-story:Example")).toBeDefined()
		expect(result.queryByTestId("section-toc-item-story:Skipped")).toBeNil()
		expect(result.queryByText("Skipped")).toBeNil()
	end)

	it("should keep control changes across a flag reload and reset them on a fresh selection", function()
		local loads = 0
		local book = storybook()
		local originalBefore = book.before
		book.before = function(self, target: ModuleScript)
			originalBefore(self, target)
			loads += 1
		end
		local result, store = renderWith(storyItem("Toggle", TestStories.ControlledStory, book))
		waitForText(result, "Enabled: true")

		local cell = result.container:FindFirstChild("enabled", true)
		assert(cell, "expected the enabled control")
		local checkbox = cell:FindFirstChildWhichIsA("GuiButton", true)
		assert(checkbox, "expected the enabled checkbox")
		fireEvent.click(checkbox)
		waitForText(result, "Enabled: false")

		store:dispatch(PreviewFlagsChanged())
		waitFor(function()
			expect(loads).toBe(2)
		end):expect()
		waitForText(result, "Enabled: false")
		expect(result.queryByText("Enabled: true")).toBeNil()

		-- A fresh selection starts again from the story's defaults.
		store:dispatch(SelectStory(storyItem("Toggle", TestStories.ControlledStory, book)))
		waitFor(function()
			expect(loads).toBe(3)
		end):expect()
		waitForText(result, "Enabled: true")
	end)
end)
