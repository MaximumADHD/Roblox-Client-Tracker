--[[
	Wraps the AvatarSwitcher component to integrate with the Chrome windowing system,
	handling window size constraints and layout orientation.
]]

local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local React = require(CorePackages.Packages.React)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local Signals = require(CorePackages.Packages.Signals)
local useEventConnection = ReactUtils.useEventConnection
local Foundation = require(CorePackages.Packages.Foundation)
local ChromeService = require(Chrome.Service)
local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local closeWindowBesideSideSheet = require(Chrome.Integrations.closeWindowBesideSideSheet)
local WindowSizeSignal = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local AvatarSwitcher = require(CorePackages.Workspace.Packages.AvatarSwitcher)
local AvatarSwitcherContainer = AvatarSwitcher.Components.AvatarSwitcherContainer

local FFlagAvatarWorkshopReplacesAvatarSwitcher =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagAvatarWorkshopReplacesAvatarSwitcher
-- Required only with the flag on, so CoreScripts doesn't load the package while it's dark.
local AvatarWorkshopWindow = if FFlagAvatarWorkshopReplacesAvatarSwitcher
	then require(CorePackages.Workspace.Packages.AvatarWorkshop).Components.AvatarWorkshopWindow
	else nil

local VERTICAL_LAYOUT_THRESHOLD = 1.2 -- If the width-to-height ratio is less than this, use vertical layout

local function shouldUseVerticalLayout(size: UDim2)
	return size.X.Offset / size.Y.Offset < VERTICAL_LAYOUT_THRESHOLD
end

export type Props = {
	windowSize: WindowSizeSignal.WindowSizeSignal,
	maxWindowWidth: number,
	maxWindowHeight: number,
}

local function AvatarSwitcherChromeWrapper(props: Props)
	local windowSize = props.windowSize
	local verticalLayout, setVerticalLayout = React.useState(shouldUseVerticalLayout(windowSize:get()))
	local fullScreen, setFullScreen = React.useState(false)

	-- SettingsHub should not be required at the top of the file due to potential issues with require orders. See https://github.com/Roblox/lua-apps/pull/24897
	local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

	local onScreenSizeChanged = React.useCallback(function(screenSize: Vector2)
		local topBarInset = GuiService.TopbarInset.Max.Y
		if FFlagKeepSideSheetOpenBesideMenu then
			-- Every surface beside the sheet uses this same rectangle, so Switch Avatar matches
			-- the menu pages and the shop instead of sizing itself from its own maximum.
			local area = InExperienceSideSheet.getBesideSideSheetWindowArea()
			if area then
				-- Skip the mobile Chrome max. It is smaller than this rectangle, and the
				-- constraints toggle that would otherwise ignore it defaults to off.
				windowSize:requestSize(area.size.X, area.size.Y, true)
				setFullScreen(false)
				return
			end
		end
		local shouldEnableFullScreen = screenSize.X < props.maxWindowWidth
			or screenSize.Y - topBarInset < props.maxWindowHeight
		if shouldEnableFullScreen then
			windowSize:requestSize(screenSize.X, screenSize.Y - topBarInset)
		else
			windowSize:requestSize(
				math.min(props.maxWindowWidth, screenSize.X),
				math.min(props.maxWindowHeight, screenSize.Y - topBarInset)
			)
		end
		setFullScreen(shouldEnableFullScreen)
	end, { windowSize, props.maxWindowWidth, props.maxWindowHeight, fullScreen } :: { any })

	useEventConnection(GuiService:GetPropertyChangedSignal("TopbarInset"), function()
		onScreenSizeChanged(ViewportUtil.screenSize:get())
	end)

	React.useEffect(function()
		local screenSizeConnection = ViewportUtil.screenSize:connect(onScreenSizeChanged)
		local windowSizeConnection = windowSize:connect(function(size)
			setVerticalLayout(shouldUseVerticalLayout(size))
		end)
		local disposeBesideSideSheetEffect: (() -> ())? = nil
		if FFlagKeepSideSheetOpenBesideMenu then
			disposeBesideSideSheetEffect = Signals.createEffect(function(scope)
				InExperienceSideSheet.getBesideSideSheetWindowArea(scope)
				onScreenSizeChanged(ViewportUtil.screenSize:get())
			end)
		else
			onScreenSizeChanged(ViewportUtil.screenSize:get())
		end
		return function()
			screenSizeConnection:disconnect()
			windowSizeConnection:disconnect()
			if FFlagKeepSideSheetOpenBesideMenu and disposeBesideSideSheetEffect then
				disposeBesideSideSheetEffect()
			end
		end
	end, { onScreenSizeChanged } :: { any })

	if FFlagAvatarWorkshopReplacesAvatarSwitcher and AvatarWorkshopWindow then
		return React.createElement(Foundation.View, {
			tag = {
				["size-full"] = true,
				["padding-x-large padding-bottom-xlarge padding-top-medium"] = fullScreen,
			},
		}, {
			AvatarWorkshopWindow = React.createElement(AvatarWorkshopWindow, {
				verticalLayout = verticalLayout,
				onClose = function()
					if FFlagKeepSideSheetOpenBesideMenu then
						closeWindowBesideSideSheet(Constants.AVATAR_SWITCHER_ID)
					else
						ChromeService:toggleWindow(Constants.AVATAR_SWITCHER_ID)
					end
				end,
				getRespawnBehaviour = SettingsHub.GetRespawnBehaviour,
				respawnBehaviorChangedEvent = SettingsHub.RespawnBehaviourChangedEvent,
			}),
		})
	end

	return React.createElement(Foundation.View, {
		tag = `size-full {if fullScreen then "padding-x-large padding-top-medium padding-bottom-xlarge" else ""}`,
	}, {
		AvatarSwitcherContainer = React.createElement(AvatarSwitcherContainer, {
			getRespawnBehaviour = SettingsHub.GetRespawnBehaviour,
			respawnBehaviorChangedEvent = SettingsHub.RespawnBehaviourChangedEvent,
			toggleWindow = function()
				if FFlagKeepSideSheetOpenBesideMenu then
					closeWindowBesideSideSheet(Constants.AVATAR_SWITCHER_ID)
				else
					ChromeService:toggleWindow(Constants.AVATAR_SWITCHER_ID)
				end
			end,
			verticalLayout = verticalLayout,
		}),
	})
end

return AvatarSwitcherChromeWrapper
