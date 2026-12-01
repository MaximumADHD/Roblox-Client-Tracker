local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

jest.mock(CorePackages.Workspace.Packages.RobloxTranslator, function()
	return {
		FormatByKey = function(_self, key: string)
			return key
		end,
	}
end)

local FFlagEnablePioneerIGMAccountSection =
	require(CoreGui.RobloxGui.Modules.Settings.Flags.FFlagEnablePioneerIGMAccountSection)
local createAccountSection = require(script.Parent.AccountSectionInitializer)

local DESCRIPTION_KEY = "CoreScripts.InGameMenu.GameSettings.AccountManagementDescription"
local LAYOUT_ORDER = {
	AccountManagementFrame = 8,
}

local function createMenu(): any
	return {
		Page = Instance.new("Frame"),
		AddRow = function() end,
	}
end

local function findTextLabel(root: Instance, text: string): TextLabel?
	for _, descendant in root:GetDescendants() do
		if descendant:IsA("TextLabel") and descendant.Text == text then
			return descendant
		end
	end
	return nil
end

describe("AccountSectionInitializer", function()
	it("SHOULD add the account management row with a View button", function()
		local menu = createMenu()

		local row, viewButton = createAccountSection(menu, LAYOUT_ORDER, function() end)

		expect(menu.AccountManagementFrame).toBe(row)
		expect(row.Parent).toBe(menu.Page)
		expect(row.LayoutOrder).toBe(LAYOUT_ORDER.AccountManagementFrame)
		expect(findTextLabel(row, "CoreScripts.InGameMenu.GameSettings.AccountManagement")).never.toBeNil()
		expect(viewButton.Parent).toBe(row)
		expect(findTextLabel(viewButton, "CommonUI.Messages.Action.View")).never.toBeNil()
	end)

	it("SHOULD size the View button like the other settings buttons", function()
		local menu = createMenu()

		local _, viewButton = createAccountSection(menu, LAYOUT_ORDER, function() end)

		expect(viewButton.Size).toEqual(UDim2.new(0.6, -10, 0, 35))
		expect(viewButton.Position).toEqual(UDim2.new(0.4, 10, 0.5, 0))
		expect(viewButton.AnchorPoint).toEqual(Vector2.new(0, 0.5))
	end)

	if FFlagEnablePioneerIGMAccountSection then
		it("SHOULD show the description under the label", function()
			local menu = createMenu()

			local row = createAccountSection(menu, LAYOUT_ORDER, function() end)

			expect(findTextLabel(row, DESCRIPTION_KEY)).never.toBeNil()
		end)
	end
end)
