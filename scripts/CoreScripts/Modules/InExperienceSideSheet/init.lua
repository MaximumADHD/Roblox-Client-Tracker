--[[
	CoreScript entry point for the InExperienceSideSheet module.
]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local TopBar = require(RobloxGui.Modules.TopBar)

local FFlagMoveTraversalButtonToSideSheet = InExperienceSideSheet.Flags.FFlagMoveTraversalButtonToSideSheet
-- BackButtonController fetches the previous place name at require time, so this stays
-- behind the flag and off the startup path until the button moves into the sheet.
local TraversalButton = if FFlagMoveTraversalButtonToSideSheet
	then require(script.SideSheetTraversalButtonContainer)
	else nil

local FIntSideSheetLoadBehavior = InExperienceSideSheet.Flags.FIntSideSheetLoadBehavior

local function createSideSheet()
	return InExperienceSideSheet.createSideSheet({ VoiceStateContext.Provider }, {
		ChatSelector = ChatSelector,
		TraversalButton = TraversalButton,
	}, TopBar.store)
end

local InExperienceSideSheetApp: typeof(createSideSheet()) = nil
if FIntSideSheetLoadBehavior == InExperienceSideSheet.Constants.SideSheetLoadBehavior.Startup then
	InExperienceSideSheetApp = createSideSheet()
else
	InExperienceSideSheet.scheduleSideSheetCreation(createSideSheet)
end

return InExperienceSideSheetApp
