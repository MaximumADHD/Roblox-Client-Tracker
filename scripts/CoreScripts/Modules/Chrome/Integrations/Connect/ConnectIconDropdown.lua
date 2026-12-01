local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")

local ChromeService = require(Chrome.Service)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local registerConnectIntegration = require(script.Parent.registerConnectIntegration)
local isConnectDropdownEnabled = require(script.Parent.isConnectDropdownEnabled)
-- "Connect" icon and option are used to open AppChat (InExperienceAppChat)
-- It will also serve as an entry point for Party

local integration = nil
if isConnectDropdownEnabled() then
	integration = registerConnectIntegration(IntegrationIds.ConnectDropdown, ChromeService.AvailabilitySignal.Available)
end

return integration
