local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local JestGlobals = require(Packages.Dev.JestGlobals)
local React = require(Packages.React)
local ReactTestingLibrary = require(Packages.Dev.ReactTestingLibrary)
local StudioUri = require(Main.Util.StudioUri)
local mockContext = require(Main.Util.mockContext)

local beforeAll = JestGlobals.beforeAll
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local e = React.createElement
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest
local render = ReactTestingLibrary.render

local dialogUri = StudioUri.join(plugin:GetUri(), {
	Category = "Panels",
	ItemId = "MyConfirmDialog",
})

describe("ConfirmDialog", function()
	local ConfirmDialog
	local mockDialog: any

	local function getDialogProps()
		local calls = mockDialog.mock.calls
		expect(#calls).toBeGreaterThan(0)
		return calls[#calls][1]
	end

	local function createTestElement(props: any)
		local allProps = table.clone(props)
		allProps.uri = dialogUri
		allProps.description = allProps.description or "Are you sure?"
		allProps.confirmText = allProps.confirmText or "OK"
		allProps.onConfirm = allProps.onConfirm or jest.fn()
		allProps.onClose = allProps.onClose or jest.fn()

		return mockContext({
			Element = e(ConfirmDialog, allProps),
		})
	end

	beforeAll(function()
		jest.mock(Main.Components.Dialog, function()
			mockDialog = jest.fn()
			return function(props)
				mockDialog(props)
				return nil
			end
		end)

		ConfirmDialog = require(script.Parent.ConfirmDialog)
	end)

	beforeEach(function()
		mockDialog.mockClear()
	end)

	it("should forward the uri, message and heading to Dialog", function()
		render(createTestElement({
			title = "Heading",
			windowTitle = "Window",
			description = "Delete this?",
		}))

		local props = getDialogProps()
		expect(props.uri).toBe(dialogUri)
		expect(props.type).toBe("Default")
		expect(props.title).toBe("Heading")
		expect(props.windowTitle).toBe("Window")
		expect(props.description).toBe("Delete this?")
	end)

	it("should be modal by default and allow opting out", function()
		render(createTestElement({}))
		expect(getDialogProps().modal).toBe(true)

		mockDialog.mockClear()
		render(createTestElement({ modal = false }))
		expect(getDialogProps().modal).toBe(false)
	end)

	it("should render only a confirm button when there is no cancel text", function()
		local onConfirm = jest.fn()
		render(createTestElement({ confirmText = "Got it", onConfirm = onConfirm }))

		local props = getDialogProps()
		expect(props.primaryAction.text).toBe("Got it")
		expect(props.secondaryAction).toBeNil()
		expect(props.tertiaryAction).toBeNil()
		expect(StudioUri.equals(props.primaryAction.uri, StudioUri.child(dialogUri, "Confirm"))).toBe(true)

		props.primaryAction.onActivated()
		expect(onConfirm).toHaveBeenCalledTimes(1)
	end)

	it("should render a cancel button that calls onCancel", function()
		local onConfirm = jest.fn()
		local onCancel = jest.fn()
		local onClose = jest.fn()
		render(createTestElement({
			cancelText = "Nope",
			onConfirm = onConfirm,
			onCancel = onCancel,
			onClose = onClose,
		}))

		local props = getDialogProps()
		expect(props.secondaryAction.text).toBe("Nope")
		expect(StudioUri.equals(props.secondaryAction.uri, StudioUri.child(dialogUri, "Cancel"))).toBe(true)

		props.secondaryAction.onActivated()
		expect(onCancel).toHaveBeenCalledTimes(1)
		expect(onClose).never.toHaveBeenCalled()
		expect(onConfirm).never.toHaveBeenCalled()
	end)

	it("should fall back to onClose for the cancel button when onCancel is omitted", function()
		local onClose = jest.fn()
		render(createTestElement({ cancelText = "Nope", onClose = onClose }))

		getDialogProps().secondaryAction.onActivated()
		expect(onClose).toHaveBeenCalledTimes(1)
	end)

	it("should call onClose when dismissed with the escape action", function()
		local onClose = jest.fn()
		render(createTestElement({ onClose = onClose }))

		local props = getDialogProps()
		expect(StudioUri.equals(props.escapeAction.uri, StudioUri.child(dialogUri, "Escape"))).toBe(true)

		props.escapeAction.onClose()
		expect(onClose).toHaveBeenCalledTimes(1)
	end)

	it("should render a link-style tertiary action when given a link", function()
		render(createTestElement({
			link = { text = "Learn more", url = "https://create.roblox.com" },
		}))

		local props = getDialogProps()
		expect(props.tertiaryAction.text).toBe("Learn more")
		expect(props.tertiaryActionVariant).toBe("Link")
		expect(StudioUri.equals(props.tertiaryAction.uri, StudioUri.child(dialogUri, "Link"))).toBe(true)
	end)
end)
