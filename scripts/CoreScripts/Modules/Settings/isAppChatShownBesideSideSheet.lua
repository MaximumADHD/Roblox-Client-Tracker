local CorePackages = game:GetService("CorePackages")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)

local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local ConnectDropdown = InExperienceSideSheet.Constants.IntegrationIds.ConnectDropdown

return function(): boolean
	return FFlagKeepSideSheetOpenBesideMenu
		and InExperienceSideSheet.getWindowShownBesideSideSheet(false) == ConnectDropdown
end
