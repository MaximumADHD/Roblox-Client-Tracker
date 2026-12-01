------------------------- Account Section -----------
-- This file is only intended for use as a helper initializer for the GameSettings page. See that page for usage.

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Settings = RobloxGui.Modules.Settings
local utility = require(Settings.Utility)
local Theme = require(Settings.Theme)
local onAccountManagementButtonActivated = require(Settings.onAccountManagementButtonActivated)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local VIEW_BUTTON_SIZE = UDim2.new(0.6, -10, 0, 35)
local VIEW_BUTTON_POSITION = UDim2.new(0.4, 10, 0.5, 0)

return function(
	menu,
	layoutOrderTable,
	reportSettingsChangeForAnalyticsFunc,
	deps: onAccountManagementButtonActivated.Deps?
)
	local viewButton, viewButtonText, setButtonRowRef = utility:MakeStyledButton(
		"AccountManagementButton",
		RobloxTranslator:FormatByKey("CommonUI.Messages.Action.View"),
		VIEW_BUTTON_SIZE,
		function()
			onAccountManagementButtonActivated(reportSettingsChangeForAnalyticsFunc, deps)
		end,
		menu
	)
	viewButtonText.Font = Theme.font(Enum.Font.SourceSans)
	viewButton.Size = VIEW_BUTTON_SIZE
	viewButton.AnchorPoint = Vector2.new(0, 0.5)
	viewButton.Position = VIEW_BUTTON_POSITION

	menu.AccountManagementFrame = utility:AddNewRowObject(
		menu,
		RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AccountManagement"),
		viewButton,
		nil,
		nil,
		RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AccountManagementDescription")
	)
	menu.AccountManagementFrame.LayoutOrder = layoutOrderTable["AccountManagementFrame"]
	setButtonRowRef(menu.AccountManagementFrame)

	return menu.AccountManagementFrame, viewButton
end
