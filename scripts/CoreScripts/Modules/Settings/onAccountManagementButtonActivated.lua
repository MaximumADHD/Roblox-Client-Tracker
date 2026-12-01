--!strict
local CorePackages = game:GetService("CorePackages")

local AccountSettingsEntryPoints = require(CorePackages.Workspace.Packages.AccountSettingsEntryPoints)

local SURFACE_KEY = "InExperienceSettings"

type OpenAccountSettings = typeof(AccountSettingsEntryPoints.openAccountSettings)
type ReportSettingsChange = (settingName: string, oldValue: string, newValue: string) -> ()

-- Test seams
export type Deps = {
	openAccountSettings: OpenAccountSettings?,
}

return function(reportSettingsChange: ReportSettingsChange?, deps: Deps?)
	local openAccountSettings = (deps and deps.openAccountSettings) or AccountSettingsEntryPoints.openAccountSettings
	openAccountSettings(AccountSettingsEntryPoints.Page.AccountDataDeactivationAndDeletion, {
		surfaceKey = SURFACE_KEY,
	})

	if reportSettingsChange then
		reportSettingsChange("account_management", "", "pressed")
	end
end
