local Main = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local Controls = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act
local fireEvent = ReactTestingLibrary.fireEvent
local waitFor = ReactTestingLibrary.waitFor
local within = ReactTestingLibrary.within

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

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

describe("Controls", function()
	it("should render correctly", function()
		local result = render(MockWrap(Roact.createElement(Controls, {
			LayoutOrder = 1,
			Controls = {
				simpleToggle = true,
			},
			ControlState = {
				simpleToggle = true,
			},
			SetControls = function() end,
		})))
		expect(result.container:FindFirstChild("simpleToggle", true)).never.toBeNil()
	end)

	it("should start collapsed when inline", function()
		local result = render(MockWrap(Roact.createElement(Controls, {
			LayoutOrder = 1,
			Inline = true,
			Controls = {
				simpleToggle = true,
			},
			ControlState = {
				simpleToggle = false,
			},
			SetControls = function() end,
		})))
		expect(result.container:FindFirstChild("simpleToggle", true)).toBeNil()
		expect(result.queryByTestId("controls-reset")).toBeNil()
	end)

	it("should expand inline controls and reset them to defaults", function()
		local received = {}
		local result = render(MockWrap(Roact.createElement(Controls, {
			LayoutOrder = 1,
			Inline = true,
			Controls = {
				label = "Hello",
				count = 2,
				size = { "Small", "Large" },
			},
			ControlState = {
				label = "Changed",
				count = 5,
				size = "Large",
			},
			SetControls = function(changes)
				table.insert(received, changes)
			end,
		})))

		fireEvent.click(result.getByTestId("controls-expand--item-controls--header"))
		-- Reset sits inside the clip, so wait until the open tween finishes.
		waitFor(function()
			local content = result.getByTestId("controls-expand--item-controls--content")
			local inner = result.getByTestId("controls-expand--item-controls--animated-content")
			expect(content.AbsoluteSize.Y).toBeGreaterThan(1)
			expect(math.abs(content.AbsoluteSize.Y - inner.AbsoluteSize.Y)).toBeLessThan(2)
		end):expect()
		expect(result.container:FindFirstChild("label", true)).never.toBeNil()

		local reset = result.queryByTestId("controls-reset")
		expect(reset).never.toBeNil()
		fireEvent.click(reset)
		expect(received).toEqual({
			{ label = "Hello", count = 2, size = "Small" },
		})
	end)

	it("should render a titled Controls section without the inline toggle and reset", function()
		local result = render(MockWrap(Roact.createElement(Controls, {
			LayoutOrder = 1,
			Controls = {
				simpleToggle = true,
			},
			ControlState = {
				simpleToggle = true,
			},
			SetControls = function() end,
		})))
		expect(result.getByText("Controls")).toBeDefined()
		-- Markdown lays the description out as one label per word.
		local entry = result.container:FindFirstChild("Element", true)
		assert(entry, "expected the controls entry")
		expect(entry:FindFirstChild("Description")).never.toBeNil()
		expect(result.queryByText("Playground controls")).toBeNil()
		expect(result.queryByTestId("controls-expand")).toBeNil()
		expect(result.queryByTestId("controls-reset")).toBeNil()
	end)

	it("should send each control kind's new value to SetControls", function()
		local received = {}
		local result = render(MockWrap(Roact.createElement(Controls, {
			LayoutOrder = 1,
			Controls = {
				visibleFlag = true,
				captionText = "Hello",
				itemCount = 2,
				sizeChoice = { "Small", "Large" },
			},
			ControlState = {
				visibleFlag = true,
				captionText = "Hello",
				itemCount = 2,
				sizeChoice = "Small",
			},
			SetControls = function(changes)
				table.insert(received, changes)
			end,
		})))

		expect(result.getByText("Booleans")).toBeDefined()
		expect(result.getByText("Strings")).toBeDefined()
		expect(result.getByText("Numbers")).toBeDefined()
		expect(result.getByText("Selection")).toBeDefined()

		-- Each control cell is named after its key.
		local function cell(key: string): Instance
			local found = result.container:FindFirstChild(key, true)
			assert(found, `expected a "{key}" control`)
			return found
		end
		local function textBoxIn(key: string): TextBox
			local textBox = cell(key):FindFirstChildWhichIsA("TextBox", true)
			assert(textBox and textBox:IsA("TextBox"), `expected a "{key}" text box`)
			return textBox
		end
		local function typeInto(key: string, text: string)
			local textBox = textBoxIn(key)
			act(function()
				textBox.Text = text
			end)
		end

		-- NumberInput only commits a parsed value while the field is focused.
		local function typeNumber(key: string, text: string)
			local textBox = textBoxIn(key)
			act(function()
				textBox:CaptureFocus()
				textBox.Text = text
			end)
		end

		local visibleFlag = cell("visibleFlag"):FindFirstChildWhichIsA("GuiButton", true)
		assert(visibleFlag, "expected the visibleFlag checkbox")
		fireEvent.click(visibleFlag)
		expect(received[#received]).toEqual({ visibleFlag = false })

		typeInto("captionText", "World")
		expect(received[#received]).toEqual({ captionText = "World" })

		typeNumber("itemCount", "7")
		expect(received[#received]).toEqual({ itemCount = 7 })
		local committed = #received
		typeNumber("itemCount", "seven")
		expect(#received).toBe(committed)

		fireEvent.click(within(cell("sizeChoice")).getByTestId("--foundation-dropdown--control"))
		chooseMenuItem("Large")
		expect(received[#received]).toEqual({ sizeChoice = "Large" })
	end)
end)
