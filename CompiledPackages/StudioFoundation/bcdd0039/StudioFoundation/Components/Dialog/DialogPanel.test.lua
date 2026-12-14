local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local DialogPanel = require(script.Parent.DialogPanel)
local Framework = require(Packages.Framework)
local JestGlobals = require(Packages.Dev.JestGlobals)
local React = require(Packages.React)
local ReactTestingLibrary = require(Packages.Dev.ReactTestingLibrary)
local ReactTestingUtils = require(Packages.Dev.ReactTestingUtils)
local Signals = require(Packages.Signals)
local mockContext = require(Main.Util.mockContext)

local MockPlugin = Framework.TestHelpers.Instances.MockPlugin
local Plugin = Framework.ContextServices.Plugin
local StudioUri = require(Main.Util.StudioUri)
local DialogDmIdContext = require(Main.Contexts.DialogDmIdContext)
local ThemeContext = require(Main.Contexts.ThemeContext)
local describe = JestGlobals.describe
local e = React.createElement
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest
local provide = Framework.ContextServices.provide
local render = ReactTestingLibrary.render
local uriToTestId = require(Main.Util.uriToTestId)
local waitForEvents = ReactTestingUtils.waitForEvents

-- MockPlugin discards the window options it is given, so spy on the call to inspect them
local function createMockPluginWithSpy()
	local mockPlugin = MockPlugin.new()
	local spy = jest.fn(function(...)
		return MockPlugin.CreateQWidgetPluginGui(...)
	end)
	mockPlugin.CreateQWidgetPluginGui = spy
	return mockPlugin, spy
end

local function getWindowOptions(spy): any
	expect(spy).toHaveBeenCalled()
	local calls = spy.mock.calls
	-- First two arguments are self and the dialog id
	return calls[#calls][3]
end

local function createTestElement(props: DialogPanel.Props, children: React.Node?, mockPlugin: any?)
	local element = e(DialogPanel, props, children)

	return mockContext({
		Element = if mockPlugin
			then provide({
				Plugin = Plugin.new(mockPlugin),
			}, {
				Element = element,
			})
			else element,
	})
end

local dialogUri = StudioUri.join(plugin:GetUri(), {
	Category = "Panels",
	ItemId = "MyDialog",
})

describe("DialogPanel", function()
	it("should create a PluginGui when mounted", function()
		local mockPlugin = MockPlugin.new()
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))

		render(createTestElement({
			uri = dialogUri,
			getSize = getSize,
		}, nil, mockPlugin))

		expect(mockPlugin.subWindows).toHaveLength(1)
		local panel = mockPlugin.subWindows[1]
		expect(panel).toBeDefined()
		-- TODO (STUDIOPLAT-41649): MockPlugin creates ScreenGuis; uncomment when we migrate to PanelsManager in FTF
		-- expect(panel:IsA("PluginGui")).toBe(true)
	end)

	it("should destroy the PluginGui when unmounted", function()
		local mockPlugin = MockPlugin.new()
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))

		local rendered = render(createTestElement({
			uri = dialogUri,
			getSize = getSize,
		}, nil, mockPlugin))

		local panel = mockPlugin.subWindows[1]

		rendered.unmount()
		waitForEvents() -- With deferred signals on, destruction is deferred

		expect(mockPlugin.subWindows).toHaveLength(0)
		expect(panel.Parent).toBeNil()
	end)

	it("should resize the PluginGui based on the size signal", function()
		local mockPlugin = MockPlugin.new()
		local mockSetSizeAsync = jest.fn()
		mockPlugin.mockComponents.Panels.SetSizeAsync = mockSetSizeAsync
		local getSize, setSize = Signals.createSignal(Vector2.new(400, 300))

		render(createTestElement({
			uri = dialogUri,
			getSize = getSize,
		}, nil, mockPlugin))

		-- TODO (STUDIOPLAT-41649): We shouldn't need an additional StudioUri when migrating to PanelsManager
		local panelUri = StudioUri.join(mockPlugin:GetUri(), {
			Category = "Panels",
			ItemId = `Dialog_{uriToTestId(dialogUri)}`,
		})

		expect(mockSetSizeAsync).toHaveBeenCalledTimes(1)
		-- First argument is self, so we don't care about it
		expect(mockSetSizeAsync).toHaveBeenLastCalledWith(expect.anything(), panelUri, Vector2.new(400, 300))

		setSize(Vector2.new(500, 400))

		expect(mockSetSizeAsync).toHaveBeenCalledTimes(2)
		expect(mockSetSizeAsync).toHaveBeenLastCalledWith(expect.anything(), panelUri, Vector2.new(500, 400))
	end)

	it("should qualify the panel id with dmId when provided", function()
		local mockPlugin = MockPlugin.new()
		local mockSetSizeAsync = jest.fn()
		mockPlugin.mockComponents.Panels.SetSizeAsync = mockSetSizeAsync
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))

		render(createTestElement({
			uri = dialogUri,
			dmId = 5,
			getSize = getSize,
		}, nil, mockPlugin))

		-- The native panel id must include the dmId so two DataModels showing the same URI do not
		-- share (and fight over) a single native panel.
		local panelUri = StudioUri.join(mockPlugin:GetUri(), {
			Category = "Panels",
			ItemId = `Dialog_{uriToTestId(dialogUri)}_5`,
		})
		expect(mockSetSizeAsync).toHaveBeenLastCalledWith(expect.anything(), panelUri, Vector2.new(400, 300))
	end)

	it("should qualify the panel id with dmId from context", function()
		local mockPlugin = MockPlugin.new()
		local mockSetSizeAsync = jest.fn()
		mockPlugin.mockComponents.Panels.SetSizeAsync = mockSetSizeAsync
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))

		-- Custom dialogs render through arbitrary components that can't forward a dmId prop, so
		-- DialogPanel falls back to the context value.
		render(mockContext({
			Element = provide({
				Plugin = Plugin.new(mockPlugin),
			}, {
				Element = e(
					DialogDmIdContext.Provider,
					{
						value = 7,
					},
					e(DialogPanel, {
						uri = dialogUri,
						getSize = getSize,
					})
				),
			}),
		}))

		local panelUri = StudioUri.join(mockPlugin:GetUri(), {
			Category = "Panels",
			ItemId = `Dialog_{uriToTestId(dialogUri)}_7`,
		})
		expect(mockSetSizeAsync).toHaveBeenLastCalledWith(expect.anything(), panelUri, Vector2.new(400, 300))
	end)

	it("should render children into the PluginGui", function()
		local mockPlugin = MockPlugin.new()
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))
		local ref = React.createRef()

		local rendered = render(createTestElement(
			{
				uri = dialogUri,
				getSize = getSize,
			},
			e("Frame", {
				ref = ref,
			}),
			mockPlugin
		))

		local panel = mockPlugin.subWindows[1]
		local frame = ref.current
		expect(frame).toBeDefined()
		expect(frame:IsA("Frame")).toBe(true)
		expect(frame:IsDescendantOf(panel)).toBe(true)
		expect(frame:IsDescendantOf(rendered.container)).toBe(false)
	end)

	it("should not render children if the PluginGui is not yet created", function()
		local mockPlugin = MockPlugin.new()
		mockPlugin.CreateQWidgetPluginGui = coroutine.yield -- Infinite yield to simulate PluginGui not being ready
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))
		local ref = React.createRef()

		render(createTestElement(
			{
				uri = dialogUri,
				getSize = getSize,
			},
			e("Frame", {
				ref = ref,
			}),
			mockPlugin
		))

		expect(ref.current).toBeNil()
	end)

	it("should provide the Theme context to its children", function()
		local function TestDialogContents(props)
			local themeCtx = React.useContext(ThemeContext.Context)
			props.themeRef.current = themeCtx

			return nil
		end

		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))
		local themeRef = React.createRef()

		render(createTestElement(
			{
				uri = dialogUri,
				getSize = getSize,
			},
			e(TestDialogContents, {
				themeRef = themeRef,
			})
		))

		expect({ "Dark", "Light" }).toContain(themeRef.current)
	end)
end)

describe("DialogPanel window options", function()
	it("should create a modal dialog without a title bar by default", function()
		local mockPlugin, spy = createMockPluginWithSpy()
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))

		render(createTestElement({
			uri = dialogUri,
			getSize = getSize,
		}, nil, mockPlugin))

		local options = getWindowOptions(spy)
		expect(options.Modal).toBe(true)
		expect(options.ToolDialog).toBeNil()
		-- Without an onClose there is no way to close the dialog from the title bar
		expect(options.DisableTitleBar).toBe(true)
	end)

	it("should create the window when the caller has no FoundationProvider", function()
		local mockPlugin, spy = createMockPluginWithSpy()
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))

		render(Framework.TestHelpers.provideMockContext({ Plugin.new(mockPlugin) }, {
			Element = e(DialogPanel, {
				uri = dialogUri,
				getSize = getSize,
			}),
		}))

		expect(mockPlugin.subWindows).toHaveLength(1)
		expect(typeof(getWindowOptions(spy).TitleBarColor)).toBe("Color3")
	end)

	it("should show the title bar when the dialog can be closed", function()
		local mockPlugin, spy = createMockPluginWithSpy()
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))

		render(createTestElement({
			uri = dialogUri,
			getSize = getSize,
			onClose = jest.fn(),
		}, nil, mockPlugin))

		expect(getWindowOptions(spy).DisableTitleBar).toBe(false)
	end)

	it("should honor modal and toolDialog", function()
		local mockPlugin, spy = createMockPluginWithSpy()
		local getSize, _ = Signals.createSignal(Vector2.new(400, 300))

		render(createTestElement({
			uri = dialogUri,
			getSize = getSize,
			modal = false,
			toolDialog = true,
		}, nil, mockPlugin))

		local options = getWindowOptions(spy)
		expect(options.Modal).toBe(false)
		expect(options.ToolDialog).toBe(true)
	end)

	it("should be resizable without content sizing when asked", function()
		local mockPlugin, spy = createMockPluginWithSpy()
		local mockSetSizeAsync = jest.fn()
		mockPlugin.mockComponents.Panels.SetSizeAsync = mockSetSizeAsync
		local getSize, setSize = Signals.createSignal(Vector2.new(800, 650))
		local minSize = Vector2.new(800, 650)

		render(createTestElement({
			uri = dialogUri,
			getSize = getSize,
			resizable = true,
			minSize = minSize,
			onClose = jest.fn(),
		}, nil, mockPlugin))

		local options = getWindowOptions(spy)
		expect(options.Resizable).toBe(true)
		expect(options.MinSize).toBe(minSize)

		setSize(Vector2.new(900, 700))
		waitForEvents()
		expect(mockSetSizeAsync).never.toHaveBeenCalled()
	end)
end)
