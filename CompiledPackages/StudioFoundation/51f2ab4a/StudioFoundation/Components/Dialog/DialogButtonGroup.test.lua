local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local FoundationTestingLibrary = require(Packages.Dev.FoundationTestingLibrary)
local JestGlobals = require(Packages.Dev.JestGlobals)
local React = require(Packages.React)
local ReactTestingLibrary = require(Packages.Dev.ReactTestingLibrary)
local Types = require(Main.Types)

local StudioUri = require(Main.Util.StudioUri)
local afterAll = JestGlobals.afterAll
local beforeEach = JestGlobals.beforeEach
local createRenderSpy = FoundationTestingLibrary.createRenderSpy
local describe = JestGlobals.describe
local e = React.createElement
local expect = JestGlobals.expect
local fireEvent = ReactTestingLibrary.fireEvent
local it = JestGlobals.it
local jest = JestGlobals.jest
local render = ReactTestingLibrary.render
local within = ReactTestingLibrary.within

local FFlagStudioFoundationDialogDeviceSimFixes =
	require(Main.SharedFlags.getFFlagStudioFoundationDialogDeviceSimFixes)()
local FFlagStudioFoundationDialogFooterContent = require(Main.SharedFlags.getFFlagStudioFoundationDialogFooterContent)()
local FFlagStudioFoundationThemeContext = require(Main.SharedFlags.getFFlagStudioFoundationThemeContext)()
local FFlagStudioDialogManagerTertiaryButtonVariant =
	require(Main.SharedFlags.getFFlagStudioDialogManagerTertiaryButtonVariant)()
-- Foundation buttons only get a non-zero width when the theme stylesheet is wired up, which happens
-- on the flag-on path; skip click-dependent tests when the flag is off (matches SF's flag gating).
local itIfThemeContext: any = if FFlagStudioFoundationThemeContext then it else it.skip
local itEachIfThemeContext: any = if FFlagStudioFoundationThemeContext then it.each else (it.skip :: any).each
local itIfDeviceSimFixes: any = if FFlagStudioFoundationDialogDeviceSimFixes then it else it.skip
local itIfNoDeviceSimFixes: any = if FFlagStudioFoundationDialogDeviceSimFixes then it.skip else it

local spyFoundationButton
jest.mock(Packages.Foundation, function()
	local actual = table.clone(jest.requireActual(Packages.Foundation))
	actual.Button, spyFoundationButton = createRenderSpy(actual.Button)
	return actual
end)

-- Mock useTooltip hook
local mockShowTooltip, rawMockShowTooltip = jest.fn()
local mockHideTooltip, rawMockHideTooltip = jest.fn()
jest.mock(Packages.Framework, function()
	local actual = table.clone(jest.requireActual(Packages.Framework))
	actual.UI.Hooks.useTooltip = function()
		return rawMockShowTooltip, rawMockHideTooltip
	end
	return actual
end)

-- Mock useButtonGroupFairWidth to control button width computation in tests
local mockButtonWidths: { [string]: number }? = nil
local mockRegisterButton = function(_id: string, _rbx: GuiObject?) end
local mockOnContainerSizeChanged = function(_rbx: GuiObject) end
jest.mock(Main.Components.Dialog.useButtonGroupFairWidth, function()
	return function(_gapSize: number)
		return mockButtonWidths, mockRegisterButton, mockOnContainerSizeChanged
	end
end)

-- When true, measurement yields forever so tests can observe the in-flight measurement thread
local mockMeasurementNeverFinishes = false
local mockMeasurementThread: thread? = nil
jest.mock(Main.Components.Dialog.isTextLabelTruncatedAsync, function()
	local isTextLabelTruncatedAsync = jest.requireActual(Main.Components.Dialog.isTextLabelTruncatedAsync)
	return function(label: TextLabel)
		if mockMeasurementNeverFinishes then
			mockMeasurementThread = coroutine.running()
			coroutine.yield()
		end
		return isTextLabelTruncatedAsync(label)
	end
end)

-- Must stay at file scope: resetting between describes would swap the React/Foundation modules
-- out from under the already-rendering reconciler.
afterAll(function()
	jest.resetModules()
end)

local DialogButtonGroup = require(script.Parent.DialogButtonGroup)
local mockContext = require(Main.Util.mockContext)

local function createTestElement(props: DialogButtonGroup.Props)
	return mockContext({
		Container = e("Frame", {
			Size = UDim2.fromOffset(318, 32),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
		}, {
			DialogButtonGroup = e(DialogButtonGroup, props),
		}),
	})
end

describe("DialogButtonGroup", function()
	beforeEach(function()
		mockShowTooltip.mockReset()
		mockHideTooltip.mockReset()
		mockMeasurementNeverFinishes = false
		mockMeasurementThread = nil
	end)

	it("should render without errors", function()
		render(createTestElement({}))
	end)

	-- Test all combinations of primary, secondary, and tertiary buttons
	local itEach = itEachIfThemeContext :: any
	itEach({
		{ name = "no buttons", primary = false, secondary = false, tertiary = false },
		{ name = "the primary button", primary = true, secondary = false, tertiary = false },
		{ name = "the secondary button", primary = false, secondary = true, tertiary = false },
		{ name = "the tertiary button", primary = false, secondary = false, tertiary = true },
		{ name = "the primary and secondary buttons", primary = true, secondary = true, tertiary = false },
		{ name = "the primary and tertiary buttons", primary = true, secondary = false, tertiary = true },
		{ name = "the secondary and tertiary buttons", primary = false, secondary = true, tertiary = true },
		{ name = "all buttons", primary = true, secondary = true, tertiary = true },
	})("should be able to render $name", function(case)
		local PRIMARY_URI = StudioUri.fromWidget("Test", "Primary")
		local SECONDARY_URI = StudioUri.fromWidget("Test", "Secondary")
		local TERTIARY_URI = StudioUri.fromWidget("Test", "Tertiary")

		local onActivated = jest.fn()
		local expectedCalls = 0

		local rendered = render(createTestElement({
			primaryAction = if case.primary
				then {
					uri = PRIMARY_URI,
					text = "Primary",
					onActivated = onActivated,
				}
				else nil,
			secondaryAction = if case.secondary
				then {
					uri = SECONDARY_URI,
					text = "Secondary",
					onActivated = onActivated,
				}
				else nil,
			tertiaryAction = if case.tertiary
				then {
					uri = TERTIARY_URI,
					text = "Tertiary",
					onActivated = onActivated,
				}
				else nil,
		}))

		if case.primary then
			local primary = rendered.getByTestId("--dialog-button-primary")
			within(primary).getByText("Primary")
			fireEvent.click(primary)
			expectedCalls += 1
			expect(onActivated).toHaveBeenLastCalledWith(PRIMARY_URI)
		else
			expect(rendered.queryByTestId("--dialog-button-primary")).toBeNil()
		end

		if case.secondary then
			local secondary = rendered.getByTestId("--dialog-button-secondary")
			within(secondary).getByText("Secondary")
			fireEvent.click(secondary)
			expectedCalls += 1
			expect(onActivated).toHaveBeenLastCalledWith(SECONDARY_URI)
		else
			expect(rendered.queryByTestId("--dialog-button-secondary")).toBeNil()
		end

		if case.tertiary then
			local tertiary = rendered.getByTestId("--dialog-button-tertiary")
			within(tertiary).getByText("Tertiary")
			fireEvent.click(tertiary)
			expectedCalls += 1
			expect(onActivated).toHaveBeenLastCalledWith(TERTIARY_URI)
		else
			expect(rendered.queryByTestId("--dialog-button-tertiary")).toBeNil()
		end

		expect(onActivated).toHaveBeenCalledTimes(expectedCalls)
	end)

	it("should respect LayoutOrder", function()
		local layoutOrderBinding, setLayoutOrderBinding = React.createBinding(5)
		local testComponent = createTestElement({
			LayoutOrder = layoutOrderBinding,
		})

		local rendered = render(testComponent)
		local buttonGroup = rendered.getByTestId("--dialog-button-group")

		expect(buttonGroup.LayoutOrder).toBe(5)

		setLayoutOrderBinding(10)
		expect(buttonGroup.LayoutOrder).toBe(10)
	end)

	itIfThemeContext("should show tooltips for buttons with truncated text", function()
		local rendered = render(createTestElement({
			primaryAction = {
				uri = StudioUri.fromWidget("Test", "TruncatedButton"),
				text = "This text is very long and it is so long that it will be truncated, surely right?",
				onActivated = function() end,
			},
		}))

		local button = rendered.getByTestId("--dialog-button-primary")
		fireEvent.click(button) -- MouseEnter event doesn't work with Foundation onStateChanged, for whatever reason
		expect(mockShowTooltip).toHaveBeenCalledTimes(1)
	end)

	if FFlagStudioDialogManagerTertiaryButtonVariant then
		-- Link buttons utilize RichText for underline formatting on hover; this affects text bounds calculations
		-- (see isTextLabelTruncatedAsync.lua)
		itIfThemeContext("should not show a tooltip for a Link button whose text fits", function()
			local rendered = render(createTestElement({
				tertiaryAction = {
					uri = StudioUri.fromWidget("Test", "LearnMore"),
					text = "Learn more",
					onActivated = function() end,
				},
				tertiaryActionVariant = "Link",
			}))

			fireEvent.click(rendered.getByTestId("--dialog-button-tertiary"))
			expect(mockShowTooltip).never.toHaveBeenCalled()
		end)

		itIfThemeContext("should show a tooltip for a Link button whose text is truncated", function()
			local rendered = render(createTestElement({
				tertiaryAction = {
					uri = StudioUri.fromWidget("Test", "LearnMore"),
					text = "Learn more about this very long help topic",
					onActivated = function() end,
				},
				tertiaryActionVariant = "Link",
			}))

			fireEvent.click(rendered.getByTestId("--dialog-button-tertiary"))
			expect(mockShowTooltip).toHaveBeenCalledTimes(1)
		end)

		itIfThemeContext("should cancel an in-flight measurement when the button unmounts", function()
			mockMeasurementNeverFinishes = true

			local rendered = render(createTestElement({
				tertiaryAction = {
					uri = StudioUri.fromWidget("Test", "LearnMore"),
					text = "Learn more about this very long help topic",
					onActivated = function() end,
				},
				tertiaryActionVariant = "Link",
			}))

			fireEvent.click(rendered.getByTestId("--dialog-button-tertiary"))
			local measurementThread = mockMeasurementThread :: thread
			expect(coroutine.status(measurementThread)).toBe("suspended")

			rendered.unmount()

			-- task.cancel resets the thread, so it reports dead rather than suspended
			expect(coroutine.status(measurementThread)).toBe("dead")
		end)
	end
end)

--[[
	These tests verify that DialogButtonGroup correctly applies width constraints
	from the useButtonGroupFairWidth hook. The hook is mocked (see top of file)
	so we can control its output and test the component's rendering behavior.

	When the hook returns nil (no overflow), buttons render unconstrained.
	When the hook returns per-button widths, each button's wrapper gets an explicit Size.
]]
describe("DialogButtonGroup overflow behavior", function()
	local noop = function() end
	local PRIMARY_URI = StudioUri.fromWidget("Test", "Primary")
	local SECONDARY_URI = StudioUri.fromWidget("Test", "Secondary")
	local TERTIARY_URI = StudioUri.fromWidget("Test", "Tertiary")

	local function makeAction(uri, text): Types.DialogAction
		return { uri = uri, text = text, onActivated = noop }
	end

	local function getButtonMaxWidth(rendered, testId: string): number?
		local wrapper = rendered.getByTestId(testId).Parent :: GuiObject
		local constraint = wrapper:FindFirstChildWhichIsA("UISizeConstraint")
		return if constraint then constraint.MaxSize.X else nil
	end

	beforeEach(function()
		mockShowTooltip.mockReset()
		mockHideTooltip.mockReset()
		mockButtonWidths = nil
	end)

	it("should leave buttons unconstrained when no overflow", function()
		mockButtonWidths = nil

		local rendered = render(createTestElement({
			primaryAction = makeAction(PRIMARY_URI, "Continue"),
			secondaryAction = makeAction(SECONDARY_URI, "Always Continue"),
			tertiaryAction = makeAction(TERTIARY_URI, "Cancel"),
		}))

		-- Unconstrained: UISizeConstraint with 120px max (MAX_BUTTON_WIDTH)
		expect(getButtonMaxWidth(rendered, "--dialog-button-primary")).toBe(120)
		expect(getButtonMaxWidth(rendered, "--dialog-button-secondary")).toBe(120)
		expect(getButtonMaxWidth(rendered, "--dialog-button-tertiary")).toBe(120)
	end)

	it("should constrain only the long button when one overflows", function()
		mockButtonWidths = { primary = 60, secondary = 174, tertiary = 50 }

		local rendered = render(createTestElement({
			primaryAction = makeAction(PRIMARY_URI, "OK"),
			secondaryAction = makeAction(SECONDARY_URI, "This is very long and should truncate"),
			tertiaryAction = makeAction(TERTIARY_URI, "Cancel"),
		}))

		expect(getButtonMaxWidth(rendered, "--dialog-button-primary")).toBe(60)
		expect(getButtonMaxWidth(rendered, "--dialog-button-secondary")).toBe(174)
		expect(getButtonMaxWidth(rendered, "--dialog-button-tertiary")).toBe(50)
	end)

	it("should constrain all buttons equally when all overflow", function()
		mockButtonWidths = { primary = 95, secondary = 95, tertiary = 95 }

		local rendered = render(createTestElement({
			primaryAction = makeAction(PRIMARY_URI, "Always Continue Without Saving"),
			secondaryAction = makeAction(SECONDARY_URI, "Don't Save Changes Forever"),
			tertiaryAction = makeAction(TERTIARY_URI, "Cancel and Go Back to Start"),
		}))

		expect(getButtonMaxWidth(rendered, "--dialog-button-primary")).toBe(95)
		expect(getButtonMaxWidth(rendered, "--dialog-button-secondary")).toBe(95)
		expect(getButtonMaxWidth(rendered, "--dialog-button-tertiary")).toBe(95)
	end)

	it("should place tertiary to the right of primary and secondary", function()
		mockButtonWidths = nil

		local rendered = render(createTestElement({
			primaryAction = makeAction(PRIMARY_URI, "Save"),
			secondaryAction = makeAction(SECONDARY_URI, "Cancel"),
			tertiaryAction = makeAction(TERTIARY_URI, "Help"),
		}))

		local primaryWrapper = rendered.getByTestId("--dialog-button-primary").Parent :: GuiObject
		local tertiaryWrapper = rendered.getByTestId("--dialog-button-tertiary").Parent :: GuiObject
		local primaryAndSecondary = primaryWrapper.Parent :: GuiObject

		expect(tertiaryWrapper.LayoutOrder).toBeGreaterThan(primaryAndSecondary.LayoutOrder)
	end)
end)

describe("DialogButtonGroup button variants", function()
	local noop = function() end

	local function makeAction(name: string): Types.DialogAction
		return { uri = StudioUri.fromWidget("Test", name), text = name, onActivated = noop }
	end

	local function renderButtons(tertiaryActionVariant: Types.DialogTertiaryActionVariant?)
		return render(createTestElement({
			primaryAction = makeAction("Primary"),
			secondaryAction = makeAction("Secondary"),
			tertiaryAction = makeAction("Tertiary"),
			tertiaryActionVariant = tertiaryActionVariant,
		}))
	end

	local function getVariant(text: string): string?
		for _, call in spyFoundationButton.mock.calls do
			local props = call[1]
			if props.text == text then
				return props.variant
			end
		end
		return nil
	end

	beforeEach(function()
		mockButtonWidths = nil
		spyFoundationButton.mockClear()
	end)

	it("should render the primary and secondary buttons with fixed variants", function()
		renderButtons()

		expect(getVariant("Primary")).toBe("Emphasis")
		expect(getVariant("Secondary")).toBe("Standard")
	end)

	it("should default the tertiary button to the standard variant", function()
		renderButtons()

		expect(getVariant("Tertiary")).toBe("Standard")
	end)

	if FFlagStudioFoundationDialogFooterContent then
		it("should show footer content", function()
			render(createTestElement({

				primaryAction = makeAction("Primary"),
				footerContent = e("TextLabel", {
					Text = "horse",
				}),
			}))

			ReactTestingLibrary.screen.getByText("horse")
		end)
	end

	itIfDeviceSimFixes("should render the tertiary button with the requested variant", function()
		renderButtons("Utility")

		expect(getVariant("Tertiary")).toBe("Utility")
	end)

	if FFlagStudioDialogManagerTertiaryButtonVariant then
		it("should render a Utility tertiary button", function()
			renderButtons("Utility")

			expect(getVariant("Tertiary")).toBe("Utility")
		end)
	else
		itIfNoDeviceSimFixes("should ignore tertiaryActionVariant when the flag is off", function()
			renderButtons("Utility")

			expect(getVariant("Tertiary")).toBe("Standard")
		end)
	end

	local function getLayout(rendered)
		local group: GuiObject = rendered.getByTestId("--dialog-button-group")
		local tertiaryWrapper: GuiObject = rendered.getByTestId("--dialog-button-tertiary-wrapper")
		local primaryAndSecondary: GuiObject = rendered.getByTestId("--dialog-button-primary-secondary-group")
		return group, tertiaryWrapper, primaryAndSecondary
	end

	if FFlagStudioDialogManagerTertiaryButtonVariant then
		local itEach: any = it.each

		itEach({
			{ variant = "Link" },
			{ variant = "Alert" },
		})("should isolate a $variant tertiary button on the left", function(case)
			local rendered = renderButtons(case.variant)
			local group, tertiaryWrapper, primaryAndSecondary = getLayout(rendered)

			expect(getVariant("Tertiary")).toBe(case.variant)
			expect(tertiaryWrapper.LayoutOrder).toBeLessThan(primaryAndSecondary.LayoutOrder)
			expect(group:HasTag("flex-x-between")).toBe(true)
			expect(group:HasTag("align-x-right")).toBe(false)
		end)

		it("should keep the buttons right-aligned when a Link variant has no tertiary action", function()
			local rendered = render(createTestElement({
				primaryAction = makeAction("Primary"),
				secondaryAction = makeAction("Secondary"),
				tertiaryActionVariant = "Link",
			}))

			local group = rendered.getByTestId("--dialog-button-group") :: GuiObject
			expect(group:HasTag("align-x-right")).toBe(true)
			expect(group:HasTag("flex-x-between")).toBe(false)
		end)

		local groupedCases: { { name: string, variant: Types.DialogTertiaryActionVariant? } } = {
			{ name = "no" },
			{ name = "a Standard", variant = "Standard" },
			{ name = "a Utility", variant = "Utility" },
		}
		itEach(groupedCases)("should keep the tertiary button grouped on the right with $name variant", function(case)
			local rendered = renderButtons(case.variant)
			local group, tertiaryWrapper, primaryAndSecondary = getLayout(rendered)

			expect(tertiaryWrapper.LayoutOrder).toBeGreaterThan(primaryAndSecondary.LayoutOrder)
			expect(group:HasTag("align-x-right")).toBe(true)
			expect(group:HasTag("flex-x-between")).toBe(false)
		end)
	end
end)
