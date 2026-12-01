local Main = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local ReactRoblox = require(Main.Packages.ReactRoblox)
local FlagsPanel = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)
local SelectStory = require(Main.Src.Actions.SelectStory)
local SetStories = require(Main.Src.Actions.SetStories)
local TestLoader = require(Main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act
local cleanup = ReactTestingLibrary.cleanup
local fireEvent = ReactTestingLibrary.fireEvent
local waitFor = ReactTestingLibrary.waitFor

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local afterEach = JestGlobals.afterEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local FLAGS_STORY_SOURCE = [=[
local reported = false
return {
	summary = "Foundation flags",
	story = function(props)
		if not reported then
			reported = true
			task.defer(function()
				if props.onMatchCount then
					props.onMatchCount(props.matchCount or 1)
				end
				if props.onFlagsChanged then
					props.onFlagsChanged()
				end
			end)
		end
		return props.definition.roact.createElement("TextLabel", {
			Text = "FlagsStory",
		})
	end,
}
]=]

-- Echoes the search it is given and reports one match when the search names Button.
local SEARCH_STORY_SOURCE = [=[
local lastSearch = nil
return {
	story = function(props)
		if props.searchText ~= lastSearch then
			lastSearch = props.searchText
			local count = if string.find(props.searchText, "Button", 1, true) then 1 else 0
			task.defer(function()
				props.onMatchCount(count)
			end)
		end
		return props.definition.roact.createElement("TextLabel", {
			Text = "Search: [" .. props.searchText .. "]",
		})
	end,
}
]=]

local function storyItem(name: string, storyScript: ModuleScript?, storybook)
	return {
		Name = name,
		Icon = "Story",
		Children = {},
		GetChildren = function()
			return {}
		end,
		Script = storyScript,
		Storybook = storybook,
	}
end

local function storybook()
	return {
		roact = Roact,
		reactRoblox = ReactRoblox,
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

local createdScripts: { ModuleScript } = {}

local function flagsScript(source: string): ModuleScript
	local folder = Instance.new("Folder")
	folder.Name = "FlagsHost"
	local created = Instance.new("ModuleScript")
	created.Name = "Flags.story"
	created.Source = source
	created.Parent = folder
	table.insert(createdScripts, created)
	return created
end

local function waitForText(queries, text: string)
	waitFor(function()
		expect(queries.getByText(text)).never.toBeNil()
	end, {
		timeout = 3000,
	}):expect()
end

describe("FlagsPanel", function()
	-- A load blocked on this event stays parked if its test fails before firing it.
	local pendingRelease: BindableEvent? = nil

	afterEach(function()
		-- Unmount before the story module is cleared. RTL's own cleanup runs after this hook.
		cleanup()
		if pendingRelease then
			pendingRelease:Fire()
			pendingRelease:Destroy()
			pendingRelease = nil
		end
		for _, scriptInstance in createdScripts do
			ModuleLoader:clear(scriptInstance)
			local host = scriptInstance.Parent
			if host then
				host:Destroy()
			end
		end
		table.clear(createdScripts)
	end)

	it("should explain when the flags story is missing", function()
		local result = render(MockWrap(Roact.createElement(FlagsPanel)))
		local status = result.getByTestId("flags-panel-status")
		expect(status.Text).toBe("Flags story is not in this place.")
	end)

	local function renderHostedFlagsStory()
		local scriptInstance = flagsScript(FLAGS_STORY_SOURCE)
		local book = storybook()
		local flags = storyItem("Flags", scriptInstance, book)
		local selected = storyItem("Accordion.Item", Instance.new("ModuleScript"), book)
		local store

		local result = render(MockWrap(Roact.createElement(FlagsPanel), {
			onStoreCreated = function(nextStore)
				store = nextStore
				nextStore:dispatch(SetStories({ flags, selected }))
				nextStore:dispatch(SelectStory(selected))
			end,
		}))
		return result, scriptInstance, store
	end

	it("should host the flags story and describe matches for the component on view", function()
		local result = renderHostedFlagsStory()
		waitForText(result, "FlagsStory")
		waitForText(result, "Showing flags for Accordion")
	end)

	it("should run the storybook hooks on the flags story", function()
		local result, scriptInstance = renderHostedFlagsStory()
		waitForText(result, "FlagsStory")
		expect(scriptInstance:GetAttribute("Before")).toBe(true)
		expect(scriptInstance:GetAttribute("Mapped")).toBe(true)
	end)

	it("should reload the preview when the flags change", function()
		local _, _, store = renderHostedFlagsStory()
		expect(store:getState().Stories.previewGeneration).toBe(0)
		waitFor(function()
			expect(store:getState().Stories.previewGeneration).toBe(1)
		end, {
			timeout = 3000,
		}):expect()
	end)

	it("should say when the component on view has no matching flags", function()
		local source = FLAGS_STORY_SOURCE:gsub("props.matchCount or 1", "0")
		local scriptInstance = flagsScript(source)
		local book = storybook()
		local flags = storyItem("Flags", scriptInstance, book)
		local selected = storyItem("Accordion.Item", Instance.new("ModuleScript"), book)

		local result = render(MockWrap(Roact.createElement(FlagsPanel), {
			onStoreCreated = function(store)
				store:dispatch(SetStories({ flags }))
				store:dispatch(SelectStory(selected))
			end,
		}))

		waitForText(result, "No flags seem to apply to Accordion. Clear the search to inspect all flags.")
	end)

	it("should surface an error when the flags story does not return a component", function()
		local scriptInstance = flagsScript("return {}")
		local flags = storyItem("Flags", scriptInstance, storybook())

		local result = render(MockWrap(Roact.createElement(FlagsPanel), {
			onStoreCreated = function(store)
				store:dispatch(SetStories({ flags }))
			end,
		}))

		waitFor(function()
			expect(result.getByText("did not return a story component", { exact = false })).never.toBeNil()
		end, {
			timeout = 3000,
		}):expect()
	end)

	local function renderSearchStory(props: { [string]: any }?)
		local book = storybook()
		local flags = storyItem("Flags", flagsScript(SEARCH_STORY_SOURCE), book)
		local button = storyItem("Button", Instance.new("ModuleScript"), book)
		local accordion = storyItem("Accordion", Instance.new("ModuleScript"), book)
		local store
		local result = render(MockWrap(Roact.createElement(FlagsPanel, props), {
			onStoreCreated = function(nextStore)
				store = nextStore
				nextStore:dispatch(SetStories({ flags, button, accordion }))
				nextStore:dispatch(SelectStory(button))
			end,
		}))
		local function selectStory(item)
			store:dispatch(SelectStory(item))
			act(function()
				store:flush()
			end)
		end
		return result, selectStory, accordion
	end

	it("should report whether the component on view has matching flags", function()
		local reports: { boolean } = {}
		local result, selectStory, accordion = renderSearchStory({
			onHasMatchingFlagsChange = function(hasMatches: boolean)
				table.insert(reports, hasMatches)
			end,
		})
		waitForText(result, "Showing flags for Button")
		expect(reports).toEqual({ false, true })

		selectStory(accordion)
		waitForText(result, "No flags seem to apply to Accordion. Clear the search to inspect all flags.")
		expect(reports).toEqual({ false, true, false })
	end)

	it("should clear the search from its button and say when a search matches nothing", function()
		local result = renderSearchStory()
		waitForText(result, "Search: [Button]")

		fireEvent.click(result.getByTestId("--foundation-text-input--trailing-icon-button"))
		waitForText(result, "Search: []")
		expect(result.queryByTestId("flags-search-caption")).toBeNil()

		local textBox = result.getByTestId("--foundation-text-input--internal-text-input--textbox")
		assert(textBox and textBox:IsA("TextBox"), "expected the search box")
		act(function()
			textBox.Text = "Missing"
		end)
		waitForText(result, "Search: [Missing]")
		waitForText(result, "No matching flags.")
	end)

	it("should drop a load that finishes after the Flags story left the place", function()
		local release = Instance.new("BindableEvent")
		pendingRelease = release
		local scriptInstance = flagsScript(FLAGS_STORY_SOURCE)
		local book = storybook()
		book.before = function(_self, target: ModuleScript)
			target:SetAttribute("Loading", true)
			release.Event:Wait()
			target:SetAttribute("Resumed", true)
		end
		local store
		local result = render(MockWrap(Roact.createElement(FlagsPanel), {
			onStoreCreated = function(nextStore)
				store = nextStore
				nextStore:dispatch(SetStories({ storyItem("Flags", scriptInstance, book) }))
			end,
		}))
		waitFor(function()
			expect(scriptInstance:GetAttribute("Loading")).toBe(true)
		end):expect()

		store:dispatch(SetStories({}))
		act(function()
			store:flush()
		end)
		release:Fire()
		waitFor(function()
			expect(scriptInstance:GetAttribute("Resumed")).toBe(true)
		end, {
			timeout = 3000,
		}):expect()
		-- Long enough for a stale story to mount if the panel kept it.
		task.wait(0.2)
		expect(result.queryByText("FlagsStory")).toBeNil()
		expect(result.getByTestId("flags-panel-status").Text).toBe("Flags story is not in this place.")
	end)
end)
