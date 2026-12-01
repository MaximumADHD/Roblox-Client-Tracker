local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach

jest.mock(CorePackages.Workspace.Packages.RobloxTranslator, function()
	return {
		FormatByKey = function(_self, _key)
			return "mock translated text"
		end,
	}
end)

local SpawnEffectTooltipApp = require(script.Parent.SpawnEffectTooltipApp)

local FRAME_MILLIS = 15

describe("SpawnEffectTooltipApp", function()
	local root
	local container

	beforeEach(function()
		jest.useFakeTimers().setEngineFrameTime(FRAME_MILLIS)
	end)

	afterEach(function()
		if root then
			root:unmount()
			root = nil :: any
		end
		if container then
			container:Destroy()
			container = nil :: any
		end
		jest.useRealTimers()
	end)

	local function renderApp(onDismissed: () -> ()?)
		container = Instance.new("Frame")
		root = ReactRoblox.createRoot(container)

		ReactRoblox.act(function()
			root:render(React.createElement(Foundation.FoundationProvider, {
				colorMode = Foundation.Enums.ColorMode.Dark,
			}, {
				App = React.createElement(SpawnEffectTooltipApp, {
					onDismissed = onDismissed or function() end,
				}),
			}))
		end)
	end

	it("SHOULD render content on mount", function()
		renderApp()

		local descendants = container:GetDescendants()
		expect(#descendants > 0).toBe(true)
	end)

	it("SHOULD not call onDismissed on initial render", function()
		local onDismissed = jest.fn()
		renderApp(onDismissed)

		expect(onDismissed).never.toHaveBeenCalled()
	end)

	it("SHOULD call onDismissed after the duration timer elapses", function()
		local onDismissed = jest.fn()
		renderApp(onDismissed)

		ReactRoblox.act(function()
			jest.advanceTimersByTime(4000)
		end)

		expect(onDismissed).toHaveBeenCalledTimes(1)
	end)

	it("SHOULD remove snackbar content after the duration timer elapses", function()
		local onDismissed = jest.fn()
		renderApp(onDismissed)

		local descendantCountBefore = #container:GetDescendants()
		expect(descendantCountBefore > 0).toBe(true)

		ReactRoblox.act(function()
			jest.advanceTimersByTime(4000)
		end)

		local descendantCountAfter = #container:GetDescendants()
		expect(descendantCountAfter < descendantCountBefore).toBe(true)
	end)

	it("SHOULD not call onDismissed before the duration timer elapses", function()
		local onDismissed = jest.fn()
		renderApp(onDismissed)

		ReactRoblox.act(function()
			jest.advanceTimersByTime(3000)
		end)

		expect(onDismissed).never.toHaveBeenCalled()
	end)
end)
