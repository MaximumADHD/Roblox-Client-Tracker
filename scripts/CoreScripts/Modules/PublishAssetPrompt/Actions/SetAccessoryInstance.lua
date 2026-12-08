-- Remove with FFlagUseSignalsForPublishAssetPrompt

local CorePackages = game:GetService("CorePackages")
local Action = require(CorePackages.Packages.Rodux).makeActionCreator

return Action(script.Name, function(accessoryInstance)
	return {
		accessoryInstance = accessoryInstance,
	}
end)
