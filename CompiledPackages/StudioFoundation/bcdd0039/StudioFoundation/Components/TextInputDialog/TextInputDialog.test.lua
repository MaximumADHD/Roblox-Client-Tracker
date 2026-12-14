local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local FoundationTestingLibrary = require(Packages.Dev.FoundationTestingLibrary)
local JestGlobals = require(Packages.Dev.JestGlobals)
local React = require(Packages.React)
local ReactTestingLibrary = require(Packages.Dev.ReactTestingLibrary)
local StudioUri = require(Main.Util.StudioUri)
local mockContext = require(Main.Util.mockContext)

local act = ReactTestingLibrary.act
local beforeAll = JestGlobals.beforeAll
local beforeEach = JestGlobals.beforeEach
local createRenderSpy = FoundationTestingLibrary.createRenderSpy
local describe = JestGlobals.describe
local e = React.createElement
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest
local render = ReactTestingLibrary.render

local dialogUri = StudioUri.join(plugin:GetUri(), {
	Category = "Panels",
	ItemId = "MyTextInputDialog",
})

describe("TextInputDialog", function()
	local TextInputDialog
	local mockDialog: any
	local spyTextInput: any

	local function getDialogProps()
		local calls = mockDialog.mock.calls
		expect(#calls).toBeGreaterThan(0)
		return calls[#calls][1]
	end

	-- Foundation.TextInput props for each input, from the most recent render
	local function getInputProps(index: number)
		local latest
		for _, call in spyTextInput.mock.calls do
			if call[1].LayoutOrder == index then
				latest = call[1]
			end
		end
		expect(latest).never.toBeNil()
		return latest
	end

	local function createTestElement(props: any)
		local allProps = table.clone(props)
		allProps.uri = dialogUri
		allProps.submitText = allProps.submitText or "Submit"
		allProps.cancelText = allProps.cancelText or "Cancel"
		allProps.inputs = allProps.inputs or { {} }
		allProps.onSubmit = allProps.onSubmit or jest.fn()
		allProps.onCancel = allProps.onCancel or jest.fn()

		return mockContext({
			Element = e(TextInputDialog, allProps),
		})
	end

	beforeAll(function()
		jest.mock(Main.Components.Dialog, function()
			mockDialog = jest.fn()
			return function(props)
				mockDialog(props)
				-- Render the children so the text inputs mount
				return e(React.Fragment, nil, props.children)
			end
		end)

		jest.mock(Packages.Foundation, function()
			local Foundation = jest.requireActual(Packages.Foundation)
			local spiedTextInput, spy = createRenderSpy(Foundation.TextInput)
			spyTextInput = spy
			return setmetatable({ TextInput = spiedTextInput }, { __index = Foundation })
		end)

		TextInputDialog = require(script.Parent.TextInputDialog)
	end)

	beforeEach(function()
		mockDialog.mockClear()
		spyTextInput.mockClear()
	end)

	it("should forward the uri, heading and body text to Dialog", function()
		render(createTestElement({
			title = "Heading",
			windowTitle = "Window",
			description = "Enter your email",
		}))

		local props = getDialogProps()
		expect(props.uri).toBe(dialogUri)
		expect(props.title).toBe("Heading")
		expect(props.windowTitle).toBe("Window")
		expect(props.description).toBe("Enter your email")
		expect(props.modal).toBe(true)
	end)

	it("should render one text input per configured input", function()
		render(createTestElement({
			inputs = {
				{ placeholder = "Email", text = "a@b.c" },
				{ placeholder = "Confirm email" },
			} :: { any },
		}))

		expect(getInputProps(1).placeholder).toBe("Email")
		expect(getInputProps(1).text).toBe("a@b.c")
		expect(getInputProps(2).placeholder).toBe("Confirm email")
		expect(getInputProps(2).text).toBe("")
	end)

	it("should show error text and mark only the errored input", function()
		render(createTestElement({
			inputs = {
				{ placeholder = "Email" },
				{ placeholder = "Confirm email", error = "Emails do not match" },
			} :: { any },
		}))

		expect(getInputProps(1).hasError).toBe(false)
		expect(getInputProps(2).hasError).toBe(true)
		expect(getInputProps(2).hint).toBe("Emails do not match")
	end)

	it("should pass the typed text of every input to onSubmit", function()
		local onSubmit = jest.fn()
		render(createTestElement({
			inputs = { { text = "initial" }, {} } :: { any },
			onSubmit = onSubmit,
		}))

		act(function()
			getInputProps(2).onChanged("second")
		end)
		act(function()
			getDialogProps().primaryAction.onActivated()
		end)

		expect(onSubmit).toHaveBeenCalledTimes(1)
		expect(onSubmit).toHaveBeenCalledWith({ "initial", "second" })
	end)

	it("should pass the typed text to onCancel from the cancel button and the escape action", function()
		local onCancel = jest.fn()
		render(createTestElement({ onCancel = onCancel }))

		act(function()
			getInputProps(1).onChanged("typed")
		end)

		local props = getDialogProps()
		expect(StudioUri.equals(props.secondaryAction.uri, StudioUri.child(dialogUri, "Cancel"))).toBe(true)
		expect(StudioUri.equals(props.escapeAction.uri, StudioUri.child(dialogUri, "Escape"))).toBe(true)
		expect(StudioUri.equals(props.primaryAction.uri, StudioUri.child(dialogUri, "Submit"))).toBe(true)

		props.secondaryAction.onActivated()
		props.escapeAction.onClose()
		expect(onCancel).toHaveBeenCalledTimes(2)
		expect(onCancel).toHaveBeenCalledWith({ "typed" })
	end)
end)
