local CorePackages = game:GetService("CorePackages")

local FFlagEnablePioneerIGMAccountSection = require(script.Parent.FFlagEnablePioneerIGMAccountSection)
local defaultIsPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch

return function(isPioneerLaunch: (() -> boolean)?): boolean
	return FFlagEnablePioneerIGMAccountSection and (isPioneerLaunch or defaultIsPioneerLaunch)()
end
