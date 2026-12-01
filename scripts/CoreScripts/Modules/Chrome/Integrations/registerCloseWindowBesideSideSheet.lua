local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local GameInviteModalManager = require(CorePackages.Workspace.Packages.GameInvite).GameInviteModalManager
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)

local ChromeService = require(Chrome.Service)

-- The sheet decides when the window beside it has to go, such as when another row replaces it
-- or the sheet closes, but only Chrome can close a window.
return function()
	InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseWindowShownBesideSideSheet(function()
		local windowId = InExperienceSideSheet.getWindowShownBesideSideSheet(false)
		if windowId == nil then
			return
		end

		-- Cleared up front so a claim for a window that never opened does not linger, and so
		-- closing the modal cannot toggle the sheet a second time.
		InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
		if windowId == IntegrationIds.InviteFriends then
			GameInviteModalManager:closeModal()
			return
		end
		if windowId == IntegrationIds.ConnectDropdown then
			if InExperienceAppChatModal:getVisible() then
				InExperienceAppChatModal.default:setVisible(false)
			end
			return
		end
		if ChromeService:integrations()[windowId] ~= nil and ChromeService:isWindowOpen(windowId) then
			ChromeService:toggleWindow(windowId)
		end
	end)
end
