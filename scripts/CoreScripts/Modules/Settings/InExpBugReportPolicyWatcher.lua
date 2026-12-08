local CorePackages = game:GetService("CorePackages")

local Signals = require(CorePackages.Packages.Signals)
local GetAppPolicyStore = require(CorePackages.Workspace.Packages.UniversalAppPolicy).GetAppPolicyStore

local InExpBugReportPolicyWatcher = {}

InExpBugReportPolicyWatcher.disposer = Signals.createEffect(function(scope)
	if GetAppPolicyStore(false).getAppPolicy(scope).getEnableInAppFeedbackAbuseReport() then
		local success, ret = pcall(require, script.Parent.InExpBugReport)
		if not success then
			warn("Failure to Start CoreScript module InExpBugReport.\n" .. ret)
		end
	end
end)

return InExpBugReportPolicyWatcher
