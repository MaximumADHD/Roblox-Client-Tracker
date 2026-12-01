local Main = script.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local Otter = require(Main.Packages.Dev.Otter)
local MockWrap = require(Main.Src.Resources.MockWrap)
local useEasedNumber = require(script.Parent.useEasedNumber)

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local function Harness(props)
	local value = useEasedNumber(props.target, props.snap)
	return Roact.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
	}, {
		EasingHarness = Roact.createElement("Frame", {
			Size = UDim2.fromOffset(value, 0),
		}),
	})
end

describe("useEasedNumber", function()
	local previousMock

	beforeEach(function()
		-- selene: allow(global_usage)
		previousMock = _G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__
		-- selene: allow(global_usage)
		_G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ = true
	end)

	afterEach(function()
		-- selene: allow(global_usage)
		_G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ = previousMock
	end)

	it("should snap while dragging and cancel an in-flight ease", function()
		local snap = { current = false }
		local function element(target: number)
			return MockWrap(Roact.createElement(Harness, {
				target = target,
				snap = snap,
			}))
		end

		local result = render(element(0))
		result.rerender(element(100))
		act(function()
			Otter.__devAnimationStepSignal:Fire(0.1)
		end)

		local mid = result.container:FindFirstChild("EasingHarness", true)
		assert(mid and mid:IsA("GuiObject"), "expected the easing harness")
		local midWidth = mid.Size.X.Offset
		expect(midWidth).toBeGreaterThan(0)
		expect(midWidth).toBeLessThan(100)

		snap.current = true
		result.rerender(element(10))
		local snapped = result.container:FindFirstChild("EasingHarness", true)
		assert(snapped and snapped:IsA("GuiObject"), "expected the easing harness")
		expect(snapped.Size.X.Offset).toBe(10)

		act(function()
			Otter.__devAnimationStepSignal:Fire(0.1)
		end)
		snapped = result.container:FindFirstChild("EasingHarness", true)
		assert(snapped and snapped:IsA("GuiObject"), "expected the easing harness")
		expect(snapped.Size.X.Offset).toBe(10)
	end)
end)
