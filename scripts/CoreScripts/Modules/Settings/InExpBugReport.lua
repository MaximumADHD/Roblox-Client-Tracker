--[[
	Mounts the in-app bug report for in-experience use, in its own ScreenGui.
	It is opened through BugReporting's GetInExpBugReportStore (the Report
	menu's game issue tab does this) and shares nothing else with its opener.
]]
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider

-- BugReporterInExpApp is added by the companion PR (#55818). This PR is
-- typechecked on its own, so the export is cast to the shape used here.
local BugReporterInExpApp = ((require(CorePackages.Workspace.Packages.BugReporting) :: unknown) :: {
	BugReporterInExpApp: React.ComponentType<{}>,
}).BugReporterInExpApp

-- The layer the Report menu's other modals use, above the in-experience menu.
local DISPLAY_ORDER = 7

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "InExpBugReport"
screenGui.AutoLocalize = false
screenGui.DisplayOrder = DISPLAY_ORDER
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = CoreGui

local root = ReactRoblox.createRoot(screenGui)
root:render(React.createElement(CoreScriptsRootProvider, nil, {
	BugReporterInExpApp = React.createElement(BugReporterInExpApp),
}))

return root
