--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

local PublishAssetPromptFolder = script.Parent.Parent

-- Captures the unconnected component so tests can hold a ref to its instance; both connectors still wrap it as usual.
local UnconnectedAssetDescriptionTextBox
jest.mock(CorePackages.Packages.RoactRodux, function()
	local RoactRoduxActual = jest.requireActual(CorePackages.Packages.RoactRodux)
	local mockRoactRodux = table.clone(RoactRoduxActual)
	mockRoactRodux.connect = function(...)
		local wrap = RoactRoduxActual.connect(...)
		return function(component)
			UnconnectedAssetDescriptionTextBox = component
			return wrap(component)
		end
	end
	return mockRoactRodux
end)

jest.mock(PublishAssetPromptFolder.connectIECPromptWrapper, function()
	local connectIECPromptWrapper = jest.requireActual(PublishAssetPromptFolder.connectIECPromptWrapper)
	return function(...)
		local wrap = connectIECPromptWrapper(...)
		return function(component)
			UnconnectedAssetDescriptionTextBox = component
			return wrap(component)
		end
	end
end)

local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UnitTestHelpers = require(CorePackages.Workspace.Packages.UnitTestHelpers)
local UIBlox = require(CorePackages.Packages.UIBlox)
local waitForEvents = require(CorePackages.Workspace.Packages.TestUtils).DeferredLuaHelpers.waitForEvents

local Reducer = require(PublishAssetPromptFolder.Reducer)

local AssetDescriptionTextBox = require(script.Parent.AssetDescriptionTextBox)

local FFlagPublishAssetPromptHandleInvalidUtf8 =
	require(PublishAssetPromptFolder.Flags.FFlagPublishAssetPromptHandleInvalidUtf8)

it("should create and destroy without errors", function()
	local ref = Roact.createRef()

	local store = Rodux.Store.new(Reducer, nil, {
		Rodux.thunkMiddleware,
	})

	local element = Roact.createElement(RoactRodux.StoreProvider, {
		store = store,
	}, {
		ThemeProvider = UnitTestHelpers.createStyleProvider({
			AssetDescriptionTextBox = Roact.createElement(AssetDescriptionTextBox, {
				onAssetDescriptionUpdated = function() end,
				descriptionTextBoxRef = ref,
			}),
		}),
	})

	local instance = Roact.mount(element)
	Roact.unmount(instance)
end)

it("should call onAssetDescriptionUpdated when the user enters text", function()
	local textChangedMock, textChangedFn = jest.fn()
	local ref = Roact.createRef()

	local store = Rodux.Store.new(Reducer, nil, {
		Rodux.thunkMiddleware,
	})

	local element = Roact.createElement(RoactRodux.StoreProvider, {
		store = store,
	}, {
		ThemeProvider = UnitTestHelpers.createStyleProvider({
			TextEntryField = Roact.createElement(AssetDescriptionTextBox, {
				onAssetDescriptionUpdated = textChangedFn,
				descriptionTextBoxRef = ref,
			}),
		}),
	})

	local folder = Instance.new("Folder")

	local instance = Roact.mount(element, folder)

	local textBox = folder:FindFirstChildWhichIsA("TextBox", true)
	textBox.Text = "Hello world"

	waitForEvents.act()
	expect(textChangedMock).toHaveBeenCalled()

	Roact.unmount(instance)
end)

describe("when the text box reports invalid UTF-8", function()
	-- TextBox.Text rejects invalid UTF-8 assigned from Lua, so the handler is called with a stand-in.
	local INVALID_UTF8_DESCRIPTION = "abc\xff"

	local function mountAssetDescriptionTextBox(onAssetDescriptionUpdated, defaultDescription: string?)
		local componentRef = Roact.createRef()
		local style
		local function StyleCapture()
			return UIBlox.Style.withStyle(function(stylePalette)
				style = stylePalette
				return Roact.createElement(UnconnectedAssetDescriptionTextBox, {
					onAssetDescriptionUpdated = onAssetDescriptionUpdated,
					descriptionTextBoxRef = Roact.createRef(),
					defaultDescription = defaultDescription,
					[Roact.Ref] = componentRef,
				})
			end)
		end

		local element = UnitTestHelpers.createStyleProvider({
			StyleCapture = Roact.createElement(StyleCapture),
		})

		local folder = Instance.new("Folder")
		local instance = Roact.mount(element, folder)
		waitForEvents.act()

		return instance, componentRef.current, style, folder
	end

	if FFlagPublishAssetPromptHandleInvalidUtf8 then
		it("should revert to the last valid description", function()
			local textChangedMock, textChangedFn = jest.fn()
			local instance, descriptionTextBox, style, folder = mountAssetDescriptionTextBox(textChangedFn)
			local textBox = folder:FindFirstChildWhichIsA("TextBox", true)
			assert(textBox, "textBox is not nil, silence type checker")
			textBox.Text = "Hello world"
			waitForEvents.act()
			local rbx = { Text = INVALID_UTF8_DESCRIPTION }

			Roact.act(function()
				descriptionTextBox:onTextChanged(rbx, style, style.Font.CaptionBody)
			end)

			expect(rbx.Text).toBe("Hello world")
			expect(textChangedMock).toHaveBeenLastCalledWith("Hello world")

			Roact.unmount(instance)
		end)

		it("should revert to the default description before any accepted edit", function()
			local textChangedMock, textChangedFn = jest.fn()
			local instance, descriptionTextBox, style = mountAssetDescriptionTextBox(textChangedFn, "Default")
			local rbx = { Text = INVALID_UTF8_DESCRIPTION }

			Roact.act(function()
				descriptionTextBox:onTextChanged(rbx, style, style.Font.CaptionBody)
			end)

			expect(rbx.Text).toBe("Default")
			expect(textChangedMock).toHaveBeenLastCalledWith("Default")

			Roact.unmount(instance)
		end)
	else
		it("should throw from utf8.nfcnormalize", function()
			local textChangedMock, textChangedFn = jest.fn()
			local instance, descriptionTextBox, style = mountAssetDescriptionTextBox(textChangedFn)
			-- With deferred signals, the mount-time Text change reaches the callback after mount.
			textChangedMock.mockClear()

			expect(function()
				descriptionTextBox:onTextChanged({ Text = INVALID_UTF8_DESCRIPTION }, style, style.Font.CaptionBody)
			end).toThrow("String contains invalid UTF-8")
			expect(textChangedMock).never.toHaveBeenCalled()

			Roact.unmount(instance)
		end)
	end
end)
