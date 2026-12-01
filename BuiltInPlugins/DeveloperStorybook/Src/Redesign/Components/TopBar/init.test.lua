local Main = script.Parent.Parent.Parent.Parent.Parent
local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

-- Collapse all rediscovers the place's storybooks. Tests choose what it finds.
local mockFindStorybooks = jest.fn(function()
	return {}
end)
jest.mock(Main.Src.Util.findStorybooks, function()
	return function()
		return mockFindStorybooks()
	end
end)

local Roact = require(Main.Packages.Roact)
local TopBar = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)
local SelectStory = require(Main.Src.Actions.SelectStory)
local SelectColorMode = require(Main.Src.Actions.SelectColorMode)
local SetStories = require(Main.Src.Actions.SetStories)
local ToggleStory = require(Main.Src.Actions.ToggleStory)

local Foundation = require(Main.Packages.Foundation)
local ThemeName = Foundation.Enums.ThemeName

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act
local fireEvent = ReactTestingLibrary.fireEvent
local waitFor = ReactTestingLibrary.waitFor
local within = ReactTestingLibrary.within

local SetSettings = require(Main.Src.Actions.SetSettings)
-- The menu portals into CoreGui and is laid out a frame after it opens. waitFor
-- runs inside act, which holds that layout back, so poll directly.
local function chooseMenuItem(text: string)
	local overlay = within(game:GetService("CoreGui"))
	local option: GuiObject? = nil
	for _ = 1, 30 do
		for _, item in overlay.queryAllByTestId("--foundation-menu-item") do
			if item.AbsoluteSize.X > 0 and within(item).queryByText(text) ~= nil then
				option = item
			end
		end
		if option then
			break
		end
		task.wait()
	end
	assert(option, `expected a "{text}" menu item`)
	fireEvent.click(option)
end

describe("TopBar", function()
	local function renderTopBar(seed: ((any) -> ())?, pluginExtensions: { [string]: any }?)
		local store
		local result = render(MockWrap(Roact.createElement(TopBar, {}), {
			PluginExtensions = pluginExtensions,
			onStoreCreated = function(nextStore)
				store = nextStore
				if seed then
					seed(nextStore)
				end
			end,
		}))
		local function flush()
			act(function()
				store:flush()
			end)
		end
		return result, store, flush
	end

	-- Controls inside the accordion reject clicks until its open tween settles.
	local function openSettings(result)
		fireEvent.click(result.getByTestId("topbar-settings--item-settings--header"))
		waitFor(function()
			local content = result.getByTestId("topbar-settings--item-settings--content")
			local inner = result.getByTestId("topbar-settings--item-settings--animated-content")
			expect(content.AbsoluteSize.Y).toBeGreaterThan(1)
			expect(math.abs(content.AbsoluteSize.Y - inner.AbsoluteSize.Y)).toBeLessThan(2)
		end):expect()
	end

	-- The label covers the checkbox center, so click its box.
	local function clickCheckbox(result, label: string)
		local checkbox = result.getByText(label):FindFirstAncestorWhichIsA("GuiButton")
		assert(checkbox, `expected a "{label}" checkbox`)
		fireEvent.click(within(checkbox).getByTestId("--foundation-checkbox--container"))
	end

	local function chooseFromDropdown(result, label: string, option: string)
		local field = result.getByText(label).Parent
		assert(field, "expected the dropdown field")
		fireEvent.click(within(field).getByTestId("--foundation-dropdown--control"))
		chooseMenuItem(option)
	end

	it("should create and destroy without errors", function()
		local result = renderTopBar()
		expect(result.container:FindFirstChild("Element", true)).never.toBeNil()
	end)

	it("should open settings", function()
		local result = renderTopBar()
		expect(result.getByText("Settings")).never.toBeNil()
		expect(result.queryByText("Appearance")).toBeNil()
		openSettings(result)

		expect(result.getByText("Appearance")).never.toBeNil()
		expect(result.getByText("Live reload")).never.toBeNil()
		expect(result.getByText("Flags tab")).never.toBeNil()
	end)

	it("should show the Report or Ask button", function()
		local result = renderTopBar()
		expect(result.getByText("Report or Ask")).never.toBeNil()
	end)

	it("should check the Flags tab box by default", function()
		local result = renderTopBar()
		openSettings(result)
		expect(result.getByTestId("settings-show-flags-tab--checkmark")).toBeDefined()
	end)

	it("should hide story actions for a folder selection", function()
		local result = renderTopBar(function(nextStore)
			nextStore:dispatch(SelectStory({
				Name = "Components",
				Icon = "Folder",
				Children = {},
				GetChildren = function()
					return {}
				end,
			}))
		end, {
			OpenScript = function() end,
		})
		openSettings(result)

		expect(result.queryByText("Run Tests")).toBeNil()
		expect(result.queryByText("View Source")).toBeNil()
		expect(result.getByText("Appearance")).never.toBeNil()
	end)

	it("should toggle the flags tab checkbox", function()
		local result, store, flush = renderTopBar()
		openSettings(result)
		expect(result.queryByTestId("settings-show-flags-tab--checkmark")).never.toBeNil()

		-- The checkmark follows isChecked through an effect, so it changes a flush later.
		fireEvent.click(result.getByTestId("settings-show-flags-tab--container"))
		expect(store:getState().Stories.showFlagsTab).toBe(false)
		flush()
		waitFor(function()
			expect(result.queryByTestId("settings-show-flags-tab--checkmark")).toBeNil()
		end):expect()

		fireEvent.click(result.getByTestId("settings-show-flags-tab--container"))
		expect(store:getState().Stories.showFlagsTab).toBe(true)
		flush()
		waitFor(function()
			expect(result.queryByTestId("settings-show-flags-tab--checkmark")).never.toBeNil()
		end):expect()
	end)

	it("should show scale decimals above 1", function()
		local result, store = renderTopBar()
		openSettings(result)

		local settings = store:getState().Stories.settings
		store:dispatch(SetSettings({
			reducedMotion = settings.reducedMotion,
			preferredTransparency = settings.preferredTransparency,
			preferredTextSize = settings.preferredTextSize,
			scale = 1.75,
		}))

		waitFor(function()
			local found = false
			for _, descendant in result.container:GetDescendants() do
				if descendant:IsA("TextBox") and descendant.Text == "1.75" then
					found = true
					break
				end
			end
			expect(found).toBe(true)
		end):expect()
	end)

	it("should toggle live reload", function()
		local result, store, flush = renderTopBar()
		openSettings(result)
		expect(store:getState().Stories.live).toBe(false)

		clickCheckbox(result, "Live reload")
		expect(store:getState().Stories.live).toBe(true)
		flush()
		clickCheckbox(result, "Live reload")
		expect(store:getState().Stories.live).toBe(false)
	end)

	it("should toggle reduced motion and keep the other settings", function()
		local result, store = renderTopBar(function(nextStore)
			local settings = nextStore:getState().Stories.settings
			nextStore:dispatch(SetSettings({
				reducedMotion = false,
				preferredTransparency = 0.5,
				preferredTextSize = settings.preferredTextSize,
				scale = 1.5,
			}))
		end)
		openSettings(result)

		clickCheckbox(result, "Reduced motion")
		local settings = store:getState().Stories.settings
		expect(settings.reducedMotion).toBe(true)
		expect(settings.preferredTransparency).toBe(0.5)
		expect(settings.scale).toBe(1.5)
	end)

	it("should apply the scale and preferred transparency typed into their inputs", function()
		local result, store, flush = renderTopBar()
		openSettings(result)
		local function typeNumber(label: string, text: string)
			local field = result.getByText(label).Parent:FindFirstChildWhichIsA("TextBox", true)
			assert(field, `expected a "{label}" input`)
			-- NumberInput only reports edits made while it has focus.
			act(function()
				field:CaptureFocus()
				field.Text = text
			end)
			-- Losing focus re-emits the value prop, so let the store catch up first.
			flush()
			act(function()
				field:ReleaseFocus()
			end)
			flush()
		end

		typeNumber("Scale", "2.5")
		expect(store:getState().Stories.settings.scale).toBe(2.5)

		typeNumber("Preferred transparency", "0.4")
		local settings = store:getState().Stories.settings
		expect(settings.preferredTransparency).toBeCloseTo(0.4)
		expect(settings.scale).toBe(2.5)
	end)

	it("should store the color mode, theme, and platform picked from their menus", function()
		local result, store = renderTopBar(function(nextStore)
			nextStore:dispatch(SelectColorMode("Dark"))
		end)
		openSettings(result)

		-- Default is not a color mode. It clears the stored one so Studio's theme applies.
		chooseFromDropdown(result, "Color mode", "Default")
		expect(store:getState().Stories.colorMode).toBeNil()

		chooseFromDropdown(result, "Theme", "The Hollow")
		expect(store:getState().Stories.themeName).toBe(ThemeName.Halloween2026)

		chooseFromDropdown(result, "Platform", "Console")
		expect(store:getState().Stories.platform).toBe("Console")
	end)

	it("should rediscover the storybooks when Collapse all is pressed", function()
		local function noChildren()
			return {}
		end
		local stale = {
			Name = "Stale",
			Icon = "Storybook",
			Children = {},
			GetChildren = noChildren,
		}
		local result, store = renderTopBar(function(nextStore)
			nextStore:dispatch(SetStories({ stale }))
			nextStore:dispatch(ToggleStory({ [stale] = true }))
		end)

		-- Fresh items have no expansion entry, so the rebuilt tree starts collapsed.
		local discovered = {
			{
				Name = "Fresh",
				Icon = "Storybook",
				Children = {},
				GetChildren = noChildren,
			},
		}
		mockFindStorybooks.mockClear()
		mockFindStorybooks.mockReturnValue(discovered)
		local leading = result.container:FindFirstChild("Leading", true)
		assert(leading, "expected the leading bar")
		local collapse = leading:FindFirstChildWhichIsA("GuiButton", true)
		assert(collapse, "expected the Collapse all button")
		fireEvent.click(collapse)

		expect(mockFindStorybooks).toHaveBeenCalledTimes(1)
		expect(store:getState().Stories.stories).toBe(discovered)
		expect(store:getState().Stories.expandedStories[discovered[1]]).toBeNil()
	end)
end)
