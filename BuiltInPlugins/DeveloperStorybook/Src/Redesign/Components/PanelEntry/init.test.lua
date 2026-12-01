local Main = script.Parent.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)
local Roact = require(Main.Packages.Roact)
local PanelEntry = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local waitFor = ReactTestingLibrary.waitFor

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

describe("PanelEntry", function()
	local function renderEntry(props, children: any?)
		local result = render(MockWrap(Roact.createElement(PanelEntry, props, children)))
		local entry = result.container:FindFirstChild("Element", true)
		assert(entry, "expected the PanelEntry root")
		return result, entry
	end

	it("should render a name and description", function()
		local _, entry = renderEntry({
			Header = "Test",
			Description = "Test",
		})
		-- `.Name` would read the Instance property, so look the children up.
		expect(entry:FindFirstChild("Name")).never.toBeNil()
		expect(entry:FindFirstChild("Description")).never.toBeNil()
	end)

	it("should put HeaderBeside next to the title without a spacer", function()
		local result, entry = renderEntry({
			Header = "Title",
			HeaderBeside = React.createElement("TextLabel", {
				Size = UDim2.fromOffset(20, 20),
				Text = "Beside",
			}),
		})
		local name = entry:FindFirstChild("Name")
		assert(name, "expected the header row")
		expect(name:FindFirstChild("Title")).never.toBeNil()
		expect(name:FindFirstChild("Beside")).never.toBeNil()
		expect(name:FindFirstChild("Spacer")).toBeNil()
		expect(name:FindFirstChild("Action")).toBeNil()
		expect(result.getByText("Beside")).toBeDefined()
	end)

	it("should push HeaderAction to the end of the row when HeaderBeside is also set", function()
		local result, entry = renderEntry({
			Header = "Title",
			HeaderBeside = React.createElement("TextLabel", {
				Size = UDim2.fromOffset(20, 20),
				Text = "Beside",
			}),
			HeaderAction = React.createElement("TextLabel", {
				Size = UDim2.fromOffset(60, 20),
				Text = "Action",
			}),
		})
		local name = entry:FindFirstChild("Name")
		assert(name and name:IsA("GuiObject"), "expected the header row")
		local spacer = name:FindFirstChild("Spacer")
		assert(spacer and spacer:IsA("GuiObject"), "expected the header spacer")

		waitFor(function()
			local beside = result.getByText("Beside")
			local action = result.getByText("Action")
			expect(spacer.AbsoluteSize.X).toBeGreaterThan(0)
			expect(action.AbsolutePosition.X).toBeGreaterThan(beside.AbsolutePosition.X + beside.AbsoluteSize.X)
			local rowRight = name.AbsolutePosition.X + name.AbsoluteSize.X
			local actionRight = action.AbsolutePosition.X + action.AbsoluteSize.X
			expect(math.abs(rowRight - actionRight)).toBeLessThanOrEqual(1)
		end):expect()
	end)

	it("should wrap children in a content area and drop it without children", function()
		local result, entry = renderEntry({
			Header = "Title",
		}, {
			Child = Roact.createElement("TextLabel", {
				Text = "ChildContent",
			}),
		})
		local content = entry:FindFirstChild("Content")
		assert(content, "expected the content area")
		expect(result.getByText("ChildContent"):IsDescendantOf(content)).toBe(true)

		result.rerender(MockWrap(Roact.createElement(PanelEntry, {
			Header = "Title",
		})))
		expect(entry:FindFirstChild("Content")).toBeNil()
	end)

	it("should omit the header row when HideHeader is set and the description when it is empty", function()
		local result, entry = renderEntry({
			Header = "Title",
			HideHeader = true,
			Description = "",
		}, {
			Child = Roact.createElement("TextLabel", {
				Text = "ChildContent",
			}),
		})
		expect(entry:FindFirstChild("Name")).toBeNil()
		expect(entry:FindFirstChild("Description")).toBeNil()
		expect(result.getByText("ChildContent")).toBeDefined()

		result.rerender(MockWrap(Roact.createElement(PanelEntry, {
			Header = "Title",
			Description = "",
		})))
		expect(entry:FindFirstChild("Name")).never.toBeNil()
		expect(entry:FindFirstChild("Description")).toBeNil()
	end)

	it("should place a header action beside the title", function()
		-- Host elements from React.createElement are not typed as React.ReactNode,
		-- so this goes through the untyped helper instead of Roact.createElement.
		local result = renderEntry({
			Header = "Title",
			IsTitle = true,
			HeaderAction = React.createElement("TextLabel", {
				Size = UDim2.fromOffset(60, 20),
				Text = "Action",
			}),
		})

		waitFor(function()
			local title = result.getByText("Title")
			local action = result.getByText("Action")
			local titleTop = title.AbsolutePosition.Y
			local actionTop = action.AbsolutePosition.Y
			expect(actionTop).toBeLessThan(titleTop + title.AbsoluteSize.Y)
			expect(titleTop).toBeLessThan(actionTop + action.AbsoluteSize.Y)
			expect(action.AbsolutePosition.X).toBeGreaterThanOrEqual(title.AbsolutePosition.X + title.AbsoluteSize.X)
		end):expect()
	end)
end)
