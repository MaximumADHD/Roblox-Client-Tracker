local Main = script.Parent.Parent.Parent.Parent
local Roact = require(Main.Packages.Roact)
local Otter = require(Main.Packages.Dev.Otter)
local MockWrap = require(Main.Src.Resources.MockWrap)
local useEasedBinding = require(script.Parent.useEasedBinding)

local ReactTestingLibrary = require(Main.Packages.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

local function Harness(props)
	props.captured.binding = useEasedBinding(props.target, props.duration, props.onSettled)
	return nil
end

describe("useEasedBinding", function()
	local previousMock

	beforeEach(function()
		-- selene: allow(global_usage)
		previousMock = _G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__
		-- selene: allow(global_usage)
		_G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ = true
		jest.useFakeTimers()
	end)

	afterEach(function()
		-- selene: allow(global_usage)
		_G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ = previousMock
		jest.useRealTimers()
	end)

	it("should ease the binding toward a new target", function()
		local captured: { [string]: any } = {}
		local function element(target: number)
			return MockWrap(Roact.createElement(Harness, {
				target = target,
				duration = 1,
				captured = captured,
			}))
		end

		local result = render(element(0))
		expect(captured.binding:getValue()).toBe(0)

		result.rerender(element(100))
		act(function()
			Otter.__devAnimationStepSignal:Fire(0.1)
		end)
		local midway = captured.binding:getValue()
		expect(midway).toBeGreaterThan(0)
		expect(midway).toBeLessThan(100)

		act(function()
			Otter.__devAnimationStepSignal:Fire(1)
		end)
		expect(captured.binding:getValue()).toBe(100)
	end)

	-- Shorter than the one-second step a test fires, so that step finishes the ease.
	local SHORT_DURATION = 0.05

	local function advanceByDuration()
		act(function()
			jest.advanceTimersByTime(SHORT_DURATION * 1000)
		end)
	end

	local function renderTracked(duration: number)
		local captured: { [string]: any } = {}
		local settled: { number } = {}
		local function element(target: number)
			return MockWrap(Roact.createElement(Harness, {
				target = target,
				duration = duration,
				captured = captured,
				onSettled = function(value: number)
					table.insert(settled, value)
				end,
			}))
		end
		local result = render(element(0))
		return result, element, captured, settled
	end

	it("should jump straight to the target when duration is zero", function()
		local result, element, captured, settled = renderTracked(0)
		result.rerender(element(100))
		expect(captured.binding:getValue()).toBe(100)
		expect(settled).toEqual({ 0, 100 })
	end)

	it("should report each settled target once", function()
		local result, element, captured, settled = renderTracked(SHORT_DURATION)
		-- Mounting settles at the starting value.
		expect(settled).toEqual({ 0 })

		result.rerender(element(100))
		expect(settled).toEqual({ 0 })
		act(function()
			Otter.__devAnimationStepSignal:Fire(1)
		end)
		expect(captured.binding:getValue()).toBe(100)
		expect(settled).toEqual({ 0, 100 })

		-- The fallback timer finds the goal reached and stays quiet.
		advanceByDuration()
		expect(settled).toEqual({ 0, 100 })
	end)

	it("should settle on the fallback timer when frames never step", function()
		local result, element, captured, settled = renderTracked(SHORT_DURATION)
		result.rerender(element(100))
		expect(captured.binding:getValue()).toBe(0)

		advanceByDuration()
		expect(captured.binding:getValue()).toBe(100)
		expect(settled).toEqual({ 0, 100 })
	end)

	it("should cancel the pending timer when the target changes or the hook unmounts", function()
		local result, element, captured, settled = renderTracked(SHORT_DURATION)
		result.rerender(element(100))
		result.rerender(element(50))
		advanceByDuration()
		-- Only the latest target settles. The timer for 100 never fires.
		expect(captured.binding:getValue()).toBe(50)
		expect(settled).toEqual({ 0, 50 })

		result.rerender(element(80))
		result.unmount()
		advanceByDuration()
		expect(settled).toEqual({ 0, 50 })
	end)
end)
