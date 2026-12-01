local ChromeShared = script:FindFirstAncestor("ChromeShared")

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local ReactTestingLibrary = require(CorePackages.Packages.Dev.ReactTestingLibrary)
local UnitTestHelpers = require(CorePackages.Workspace.Packages.UnitTestHelpers)
local Foundation = require(CorePackages.Packages.Foundation)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local FFlagAllowGrayUnsupportedFeatures =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagAllowGrayUnsupportedFeatures

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local ChromeUtils = require(ChromeShared.Service.ChromeUtils)
local currentSubMenu = ChromeUtils.ObservableValue.new("nine_dot")
local menuList = ChromeUtils.ObservableValue.new({})
local orderAlignment = ChromeUtils.ObservableValue.new(Enum.HorizontalAlignment.Right)

jest.mock(ChromeShared.Service, function()
	return {
		currentSubMenu = function()
			return currentSubMenu
		end,
		menuList = function()
			return menuList
		end,
		orderAlignment = function()
			return orderAlignment
		end,
		toggleSubMenu = function() end,
	}
end)

jest.mock(ChromeShared.Analytics.ChromeAnalytics, function()
	return { default = {} }
end)

local SubMenu = require(script.Parent.SubMenu)

local function createItem(id: string, order: number, isDisabled: boolean?)
	return {
		id = id,
		order = order,
		children = {},
		activated = function() end,
		component = function()
			return React.createElement("ImageLabel", { Name = "Icon" })
		end,
		integration = {
			id = id,
			label = id,
			isDisabled = isDisabled,
		},
	}
end

local container: Frame
local root: any

local function renderSubMenu(items)
	menuList:set({
		{
			id = "nine_dot",
			children = items,
		},
	})
	ReactRoblox.act(function()
		root:render(UnitTestHelpers.createStyleProvider({
			FoundationProvider = React.createElement(Foundation.FoundationProvider, {
				theme = Foundation.Enums.Theme.Dark,
			}, {
				UnibarStyleProvider = React.createElement(UnibarStyle.Provider, nil, {
					SubMenu = React.createElement(SubMenu, {}),
				}),
			}),
		}))
	end)
end

local function findRow(id: string): GuiObject
	local icon = container:FindFirstChild("Icon", true)
	assert(icon, "no icons rendered")
	for _, descendant in container:GetDescendants() do
		if descendant:IsA("GuiButton") and descendant:FindFirstChild("Icon", true) then
			local label = descendant:FindFirstChildWhichIsA("TextLabel", true)
			if label and label.Text == id then
				return descendant
			end
		end
	end
	error("row not found: " .. id)
end

describe("SubMenu", function()
	beforeEach(function()
		container = Instance.new("Frame")
		root = ReactRoblox.createRoot(container)
	end)

	afterEach(function()
		ReactRoblox.act(function()
			root:unmount()
		end)
		container:Destroy()
	end)

	if FFlagAllowGrayUnsupportedFeatures then
		it("SHOULD dim the row of a disabled integration but keep it clickable", function()
			renderSubMenu({ createItem("enabled", 1), createItem("disabled", 2, true) })

			local enabledRow = findRow("enabled")
			local disabledRow = findRow("disabled")
			local enabledLabel = enabledRow:FindFirstChildWhichIsA("TextLabel", true) :: TextLabel
			local disabledLabel = disabledRow:FindFirstChildWhichIsA("TextLabel", true) :: TextLabel
			-- Labels fade in with the open animation; any progress is enough for the disabled one to read dimmer
			ReactTestingLibrary.waitFor(function()
				expect(enabledLabel.TextTransparency).toBeLessThan(1)
			end):expect()

			expect(disabledRow.Active).toBe(true)
			expect(disabledRow.Interactable).toBe(true)
			expect(disabledLabel.TextTransparency).toBeGreaterThan(enabledLabel.TextTransparency)
		end)

		it("SHOULD dim the icon of a disabled integration", function()
			renderSubMenu({ createItem("disabled", 1, true) })

			local iconFrame = findRow("disabled"):FindFirstChild("IntegrationIconFrame", true)

			expect(iconFrame and iconFrame.ClassName).toBe("CanvasGroup")
			expect((iconFrame :: CanvasGroup).GroupTransparency).toBe(0.5)
		end)
	else
		it("SHOULD render disabled integrations like enabled ones", function()
			renderSubMenu({ createItem("disabled", 1, true) })

			local disabledRow = findRow("disabled")
			local iconFrame = disabledRow:FindFirstChild("IntegrationIconFrame", true)

			expect(disabledRow.Active).toBe(true)
			expect(iconFrame and iconFrame.ClassName).toBe("Frame")
		end)
	end

	it("SHOULD leave enabled integrations at full opacity", function()
		renderSubMenu({ createItem("enabled", 1) })

		local iconFrame = findRow("enabled"):FindFirstChild("IntegrationIconFrame", true)

		expect(iconFrame and iconFrame.ClassName).toBe("Frame")
	end)
end)
