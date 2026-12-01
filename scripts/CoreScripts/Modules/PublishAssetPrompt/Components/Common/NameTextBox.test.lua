--[[
	To test the NameTextBox component
]]
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local waitForEvents = require(CorePackages.Workspace.Packages.TestUtils).DeferredLuaHelpers.waitForEvents
local UnitTestHelpers = require(CorePackages.Workspace.Packages.UnitTestHelpers)

local Reducer = require(script.Parent.Parent.Parent.Reducer)

local NameTextBox = require(script.Parent.NameTextBox)

local FFlagPublishAssetPromptHandleInvalidUtf8 =
	require(script.Parent.Parent.Parent.Flags.FFlagPublishAssetPromptHandleInvalidUtf8)

it("should create and destroy without errors", function()
	local ref = Roact.createRef()

	local store = Rodux.Store.new(Reducer, nil, {
		Rodux.thunkMiddleware,
	})

	local element = Roact.createElement(RoactRodux.StoreProvider, {
		store = store,
	}, {
		ThemeProvider = UnitTestHelpers.createStyleProvider({
			NameTextBox = Roact.createElement(NameTextBox, {
				onNameUpdated = function() end,
				nameTextBoxRef = ref,
			}),
		}),
	})

	local instance = Roact.mount(element)
	Roact.unmount(instance)
end)

it("should call onNameUpdated when the user enters text", function()
	local textChangedMock, textChangedFn = jest.fn()
	local ref = Roact.createRef()

	local store = Rodux.Store.new(Reducer, nil, {
		Rodux.thunkMiddleware,
	})

	local element = Roact.createElement(RoactRodux.StoreProvider, {
		store = store,
	}, {
		ThemeProvider = UnitTestHelpers.createStyleProvider({
			NameTextBox = Roact.createElement(NameTextBox, {
				onNameUpdated = textChangedFn,
				nameTextBoxRef = ref,
			}),
		}),
	})

	local folder = Instance.new("Folder")

	local instance = Roact.mount(element, folder)

	local textBox = folder:FindFirstChildWhichIsA("TextBox", true)
	assert(textBox, "textBox is not nil, silence type checker")
	textBox.Text = "Hello world"

	waitForEvents.act()
	expect(textChangedMock).toHaveBeenCalled()

	Roact.unmount(instance)
end)

it("should handle when new text exceeds max length or is invalid", function()
	local updatedText
	local isNameValid = true
	local textChangedMock, textChangedFn = jest.fn(function(newName, valid)
		updatedText = newName
		isNameValid = valid
	end)
	local test50Chars = "Lorem ipsum dolor sit amet consectetur adipisci ve"
	local test51Chars = "Lorem ipsum dolor sit amet consectetur adipisci vel"
	local ref = Roact.createRef()

	local store = Rodux.Store.new(Reducer, nil, {
		Rodux.thunkMiddleware,
	})

	local element = Roact.createElement(RoactRodux.StoreProvider, {
		store = store,
	}, {
		ThemeProvider = UnitTestHelpers.createStyleProvider({
			NameTextBox = Roact.createElement(NameTextBox, {
				onNameUpdated = textChangedFn,
				nameTextBoxRef = ref,
			}),
		}),
	})

	local folder = Instance.new("Folder")
	local instance = Roact.mount(element, folder)
	local textBox = folder:FindFirstChildWhichIsA("TextBox", true)
	assert(textBox, "textBox is not nil, silence type checker")

	textBox.Text = test50Chars
	waitForEvents.act()

	expect(textChangedMock).toHaveBeenCalled()
	expect(textBox.Text).toBe(test50Chars)
	expect(updatedText).toBe(test50Chars)
	expect(isNameValid).toBe(true)

	textBox.Text = test51Chars
	waitForEvents.act()

	expect(textBox.Text).toBe(test50Chars)
	expect(updatedText).toBe(test50Chars)
	expect(isNameValid).toBe(true)

	local invalidName = "      " -- Empty name is invalid
	textBox.Text = invalidName
	waitForEvents.act()

	expect(updatedText).toBe(invalidName)
	expect(isNameValid).toBe(false)

	Roact.unmount(instance)
end)

describe("when the text box reports invalid UTF-8", function()
	-- TextBox.Text rejects invalid UTF-8 assigned from Lua, so the handler is called with a stand-in.
	local INVALID_UTF8_NAME = "abc\xff"

	local function mountNameTextBox(onNameUpdated)
		local componentRef = Roact.createRef()
		local store = Rodux.Store.new(Reducer, nil, {
			Rodux.thunkMiddleware,
		})

		local element = Roact.createElement(RoactRodux.StoreProvider, {
			store = store,
		}, {
			ThemeProvider = UnitTestHelpers.createStyleProvider({
				NameTextBox = Roact.createElement(NameTextBox, {
					onNameUpdated = onNameUpdated,
					[Roact.Ref] = componentRef,
				}),
			}),
		})

		local folder = Instance.new("Folder")
		local instance = Roact.mount(element, folder)
		waitForEvents.act()

		return instance, componentRef.current, folder
	end

	if FFlagPublishAssetPromptHandleInvalidUtf8 then
		it("should report the name as invalid and show the warning", function()
			local textChangedMock, textChangedFn = jest.fn()
			local instance, nameTextBox, folder = mountNameTextBox(textChangedFn)
			local rbx = { Text = INVALID_UTF8_NAME }

			Roact.act(function()
				nameTextBox.onTextChanged(rbx)
			end)

			expect(textChangedMock).toHaveBeenLastCalledWith(INVALID_UTF8_NAME, false)
			expect(rbx.Text).toBe(INVALID_UTF8_NAME)
			expect(folder:FindFirstChild("WarningText", true)).never.toBeNil()

			Roact.unmount(instance)
		end)
	else
		it("should throw from utf8.nfcnormalize", function()
			local textChangedMock, textChangedFn = jest.fn()
			local instance, nameTextBox = mountNameTextBox(textChangedFn)
			-- With deferred signals, the mount-time Text change reaches the callback after mount.
			textChangedMock.mockClear()

			expect(function()
				nameTextBox.onTextChanged({ Text = INVALID_UTF8_NAME })
			end).toThrow("String contains invalid UTF-8")
			expect(textChangedMock).never.toHaveBeenCalled()

			Roact.unmount(instance)
		end)
	end
end)
