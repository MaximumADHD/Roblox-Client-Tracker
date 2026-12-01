local Main = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local SectionToc = require(script.Parent)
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

describe("SectionToc", function()
	it("should list each section", function()
		local result = render(MockWrap(Roact.createElement(SectionToc, {
			expanded = true,
			sections = {
				{ id = "variants", label = "Variants", ref = Roact.createRef() },
				{ id = "severity", label = "Severity", ref = Roact.createRef() },
			},
			activeId = "variants",
			onSelect = function() end,
		})))

		expect(result.getByText("Variants")).never.toBeNil()
		expect(result.getByText("Severity")).never.toBeNil()
		expect(result.getByText("On this page")).never.toBeNil()
	end)

	it("should collapse and expand", function()
		local result = render(MockWrap(Roact.createElement(SectionToc, {
			sections = {
				{ id = "variants", label = "Variants", ref = Roact.createRef() },
				{ id = "severity", label = "Severity", ref = Roact.createRef() },
			},
			activeId = "variants",
			onSelect = function() end,
		})))

		expect(result.queryByText("Variants")).toBeNil()

		local toggle = result.queryByTestId("section-toc-toggle")
		expect(toggle).never.toBeNil()
		fireEvent.click(toggle)

		expect(result.getByText("Variants")).never.toBeNil()
		expect(result.getByText("On this page")).never.toBeNil()

		toggle = result.queryByTestId("section-toc-toggle")
		expect(toggle).never.toBeNil()
		fireEvent.click(toggle)

		-- The list eases shut before it unmounts.
		waitFor(function()
			expect(result.queryByText("Variants")).toBeNil()
		end):expect()
		expect(result.queryByText("On this page")).toBeNil()

		-- A second open must not stay stuck shut after the close animation.
		toggle = result.queryByTestId("section-toc-toggle")
		expect(toggle).never.toBeNil()
		fireEvent.click(toggle)

		expect(result.getByText("Variants")).never.toBeNil()
		expect(result.getByText("On this page")).never.toBeNil()
		waitFor(function()
			local item = result.getByTestId("section-toc-item-variants")
			local list = item:FindFirstAncestorWhichIsA("ScrollingFrame")
			assert(list, "expected the contents list")
			expect(item.AbsoluteSize.Y).toBeGreaterThan(0)
			expect(list.AbsoluteSize.Y).toBeGreaterThanOrEqual(item.AbsoluteSize.Y)
		end):expect()
	end)

	it("should render only the toggle when placed in the header", function()
		local result = render(MockWrap(Roact.createElement(SectionToc, {
			placement = "header",
			expanded = false,
			onExpandedChange = function() end,
			sections = {
				{ id = "variants", label = "Variants", ref = Roact.createRef() },
			},
			activeId = "variants",
			onSelect = function() end,
		})))

		expect(result.queryByTestId("section-toc-toggle")).never.toBeNil()
		expect(result.queryByText("Variants")).toBeNil()
	end)

	it("should hide the list while a docked contents card is closed", function()
		local result = render(MockWrap(Roact.createElement(SectionToc, {
			docked = true,
			expanded = false,
			sections = {
				{ id = "variants", label = "Variants", ref = Roact.createRef() },
			},
			activeId = "variants",
			onSelect = function() end,
		})))

		expect(result.queryByTestId("section-toc-toggle")).toBeNil()
		expect(result.queryByText("Variants")).toBeNil()
	end)

	it("should select a section from the docked list", function()
		local top = Roact.createBinding(24)
		local selected = nil
		local result = render(MockWrap(Roact.createElement(SectionToc, {
			docked = true,
			expanded = true,
			top = top,
			sections = {
				{ id = "variants", label = "Variants", ref = Roact.createRef() },
				{ id = "severity", label = "Severity", ref = Roact.createRef() },
			},
			activeId = "variants",
			onSelect = function(section)
				selected = section.id
			end,
		})))

		expect(result.queryByText("On this page")).toBeNil()
		local severity = result.queryByTestId("section-toc-item-severity")
		expect(severity).never.toBeNil()
		fireEvent.click(severity)
		expect(selected).toBe("severity")
	end)

	local function twoSections()
		return {
			{ id = "variants", label = "Variants", ref = Roact.createRef() },
			{ id = "severity", label = "Severity", ref = Roact.createRef() },
		}
	end

	it("should report toggles through onExpandedChange and leave the open state to the owner", function()
		local changes = {}
		local sections = twoSections()
		local function element(expanded: boolean)
			return MockWrap(Roact.createElement(SectionToc, {
				expanded = expanded,
				onExpandedChange = function(nextExpanded: boolean)
					table.insert(changes, nextExpanded)
				end,
				sections = sections,
				activeId = "variants",
				onSelect = function() end,
			}))
		end

		local result = render(element(false))
		fireEvent.click(result.getByTestId("section-toc-toggle"))
		expect(changes).toEqual({ true })
		expect(result.queryByText("Variants")).toBeNil()

		result.rerender(element(true))
		expect(result.getByText("Variants")).toBeDefined()
		fireEvent.click(result.getByTestId("section-toc-toggle"))
		expect(changes).toEqual({ true, false })
		expect(result.getByText("Variants")).toBeDefined()
	end)

	it("should highlight the active section and move the highlight with activeId", function()
		local sections = twoSections()
		local function element(activeId: string)
			return MockWrap(Roact.createElement(SectionToc, {
				expanded = true,
				sections = sections,
				activeId = activeId,
				onSelect = function() end,
			}))
		end

		local result = render(element("variants"))
		local variants = result.getByTestId("section-toc-item-variants")
		local severity = result.getByTestId("section-toc-item-severity")
		expect(variants:HasTag("bg-shift-200")).toBe(true)
		expect(severity:HasTag("bg-shift-200")).toBe(false)
		expect(within(variants).getByText("Variants"):HasTag("content-emphasis")).toBe(true)
		expect(within(severity).getByText("Severity"):HasTag("content-muted")).toBe(true)

		result.rerender(element("severity"))
		expect(variants:HasTag("bg-shift-200")).toBe(false)
		expect(severity:HasTag("bg-shift-200")).toBe(true)
		expect(within(severity).getByText("Severity"):HasTag("content-emphasis")).toBe(true)
	end)

	it("should follow the top binding while docked and sit one margin down once floating", function()
		local sections = twoSections()
		local top, setTop = Roact.createBinding(24)
		local function element(docked: boolean)
			return MockWrap(Roact.createElement(SectionToc, {
				docked = docked,
				expanded = true,
				top = top,
				sections = sections,
				activeId = "variants",
				onSelect = function() end,
			}))
		end
		local function card(result): GuiObject
			local found = result.container:FindFirstChild("Element", true)
			assert(found and found:IsA("GuiObject"), "expected the contents card")
			return found
		end

		local result = render(element(true))
		expect(card(result).Position.Y.Offset).toBe(24)
		act(function()
			setTop(60)
		end)
		expect(card(result).Position.Y.Offset).toBe(60)

		result.rerender(element(false))
		local position = card(result).Position
		expect(position.Y.Offset).never.toBe(60)
		expect(position.Y.Offset).toBe(-position.X.Offset)
	end)

	it("should cap a long list at the max height and release the cap once it is short again", function()
		local manySections = {}
		for index = 1, 80 do
			table.insert(manySections, {
				id = `s{index}`,
				label = `Section {index}`,
				ref = Roact.createRef(),
			})
		end
		local function element(sections)
			return MockWrap(Roact.createElement(SectionToc, {
				expanded = true,
				sections = sections,
				activeId = "s1",
				onSelect = function() end,
			}))
		end
		local function listFrame(result): ScrollingFrame
			local item = result.getByTestId("section-toc-item-s1")
			local list = item:FindFirstAncestorWhichIsA("ScrollingFrame")
			assert(list, "expected the contents list")
			return list
		end

		local result = render(element(manySections))
		waitFor(function()
			local list = listFrame(result)
			expect(list.AutomaticSize).toBe(Enum.AutomaticSize.None)
			expect(list.Size.Y.Offset).toBe(320)
			expect(list.AbsoluteCanvasSize.Y).toBeGreaterThan(320)
		end):expect()

		result.rerender(element({ manySections[1], manySections[2] }))
		waitFor(function()
			expect(listFrame(result).AutomaticSize).toBe(Enum.AutomaticSize.Y)
		end):expect()
	end)
end)
