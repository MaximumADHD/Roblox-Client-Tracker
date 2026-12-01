local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)

local ChromeService = require(Chrome.Service)

local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

-- Closes a Chrome window. When that window is the one laid out beside the side sheet, the sheet
-- closes with it. The sheet's own cleanup also closes the window, so the window is cleared first
-- and the sheet cannot toggle it back open.
return function(windowId: string)
	local closeSideSheet = FFlagKeepSideSheetOpenBesideMenu
		and InExperienceSideSheet.getWindowShownBesideSideSheet(false) == windowId
	if closeSideSheet then
		InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
	end

	ChromeService:toggleWindow(windowId)

	if closeSideSheet then
		InExperienceSideSheet.toggleSideSheet(false)
		InExperienceSideSheet.logSidesheetClosed(InExperienceSideSheet.Analytics.Source.WindowClosed)
	end
end
