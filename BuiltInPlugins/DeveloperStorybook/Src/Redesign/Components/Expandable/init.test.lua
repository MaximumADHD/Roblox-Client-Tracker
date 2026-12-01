local Main = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local Expandable = require(script.Parent)
local MockWrap = require(Main.Src.Resources.MockWrap)

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act
local waitFor = ReactTestingLibrary.waitFor

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local afterEach = JestGlobals.afterEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

describe("Expandable", function()
	afterEach(function()
		jest.useRealTimers()
	end)

	it("should omit children while collapsed", function()
		local result = render(MockWrap(Roact.createElement(Expandable, {
			expanded = false,
		}, {
			Marker = Roact.createElement("Frame"),
		})))
		expect(result.container:FindFirstChild("Marker", true)).toBeNil()
	end)

	it("should mount children while expanded", function()
		local result = render(MockWrap(Roact.createElement(Expandable, {
			expanded = true,
		}, {
			Marker = Roact.createElement("Frame"),
		})))
		expect(result.container:FindFirstChild("Marker", true)).never.toBeNil()
	end)

	local function renderTracked(expanded: boolean)
		local tracker = { collapsed = 0 }
		local function element(nextExpanded: boolean)
			return MockWrap(Roact.createElement(Expandable, {
				expanded = nextExpanded,
				onCollapsed = function()
					tracker.collapsed += 1
				end,
			}, {
				Marker = Roact.createElement("Frame", {
					Size = UDim2.fromOffset(10, 40),
				}),
			}))
		end
		local result = render(element(expanded))
		return result, element, tracker
	end

	it("should close and reopen as expanded changes, unmounting once shut", function()
		local function expectSettledOpen(result)
			-- Once fully open it stops clipping, so later content growth is not cut off.
			waitFor(function()
				local clip = result.container:FindFirstChild("Element", true)
				assert(clip and clip:IsA("GuiObject"), "expected the expandable clip")
				expect(clip.ClipsDescendants).toBe(false)
				expect(clip.AutomaticSize).toBe(Enum.AutomaticSize.Y)
			end):expect()
		end

		local result, element, tracker = renderTracked(true)
		expectSettledOpen(result)

		result.rerender(element(false))
		-- The children stay while the height eases shut.
		expect(result.container:FindFirstChild("Marker", true)).never.toBeNil()
		waitFor(function()
			expect(result.container:FindFirstChild("Marker", true)).toBeNil()
		end):expect()
		expect(tracker.collapsed).toBe(1)

		result.rerender(element(true))
		expect(result.container:FindFirstChild("Marker", true)).never.toBeNil()
		expectSettledOpen(result)
		expect(tracker.collapsed).toBe(1)
	end)

	it("should keep its children when reopened before it finishes closing", function()
		jest.useFakeTimers()
		local result, element, tracker = renderTracked(true)
		result.rerender(element(false))
		result.rerender(element(true))

		-- Longer than a full close. Reopening must cancel it.
		act(function()
			jest.advanceTimersByTime(500)
		end)
		expect(result.container:FindFirstChild("Marker", true)).never.toBeNil()
		expect(tracker.collapsed).toBe(0)
	end)
end)
