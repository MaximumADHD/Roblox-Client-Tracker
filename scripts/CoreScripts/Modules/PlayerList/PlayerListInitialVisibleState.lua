local VRService = game:GetService("VRService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local SettingsUtil = require(RobloxGui.Modules.Settings.Utility)

local PlayerListPackage = require(CorePackages.Workspace.Packages.PlayerList)

local PlayerList = script.Parent

local FFlagPlayerListPersistVisibility = require(PlayerList.Flags.FFlagPlayerListPersistVisibility)
local FStringPlayerListOverrideType = require(PlayerList.Flags.FStringPlayerListOverrideType)
local isReskinConsoleMobileRoute = PlayerListPackage.Common.isReskinConsoleMobileRoute
local FFlagLuaSupportMicroGamepadPreferredInput =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput

local function isTouchOrGamepad(preferredInput: Enum.PreferredInput): boolean
	return preferredInput == Enum.PreferredInput.Touch
		or preferredInput == Enum.PreferredInput.Gamepad
		or (
			FFlagLuaSupportMicroGamepadPreferredInput
			and preferredInput == Enum.PreferredInput.MicroGamepad
		)
end

-- Same reskin console route as PlayerListController, including PC gamepad when
-- FFlagEnableMobilePlayerListOnGamepad is on. FFlagPlayerListReskin keeps this
-- off the legacy player list.
local function isCurrentReskinConsoleMobileRoute(preferredInput: Enum.PreferredInput): boolean
	return isReskinConsoleMobileRoute({
		displaySize = GuiService.ViewportDisplaySize,
		preferredInput = preferredInput,
	})
end

local function isSmallTouchScreen(preferredInput: Enum.PreferredInput): boolean
	if isCurrentReskinConsoleMobileRoute(preferredInput) then
		return true
	end
	local isSmallDisplaySize = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
	local isLargeDisplaySize = GuiService.ViewportDisplaySize == Enum.DisplaySize.Large
	local isTouchOrGamepadForFallback = isTouchOrGamepad(preferredInput)
	return SettingsUtil:IsSmallTouchScreen()
		or (isLargeDisplaySize and isTouchOrGamepadForFallback)
		or (isSmallDisplaySize and isTouchOrGamepadForFallback)
		or (FStringPlayerListOverrideType == "mobile")
end

return function(preferredInput: Enum.PreferredInput?)
	local input = if preferredInput ~= nil then preferredInput else UserInputService.PreferredInput
	return not isSmallTouchScreen(input)
		and not VRService.VREnabled
		and (if FFlagPlayerListPersistVisibility then UserSettings().GameSettings.PlayerListVisible else true)
end
