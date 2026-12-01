local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest

local AccountSettingsEntryPoints = require(CorePackages.Workspace.Packages.AccountSettingsEntryPoints)
local onAccountManagementButtonActivated = require(script.Parent.onAccountManagementButtonActivated)

describe("onAccountManagementButtonActivated", function()
	it("SHOULD open the account deactivation and deletion page for the in-experience settings surface", function()
		local openAccountSettings = jest.fn()

		onAccountManagementButtonActivated(nil, { openAccountSettings = openAccountSettings })

		expect(openAccountSettings).toHaveBeenCalledTimes(1)
		expect(openAccountSettings).toHaveBeenCalledWith(
			AccountSettingsEntryPoints.Page.AccountDataDeactivationAndDeletion,
			{ surfaceKey = "InExperienceSettings" }
		)
	end)

	it("SHOULD report the press to settings analytics", function()
		local reportSettingsChange = jest.fn()

		onAccountManagementButtonActivated(reportSettingsChange, { openAccountSettings = jest.fn() })

		expect(reportSettingsChange).toHaveBeenCalledTimes(1)
		expect(reportSettingsChange).toHaveBeenCalledWith("account_management", "", "pressed")
	end)
end)
