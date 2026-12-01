local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")

local React = require(CorePackages.Packages.React)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local Signals = require(CorePackages.Packages.Signals)
local useEventConnection = ReactUtils.useEventConnection
local ChromeService = require(Chrome.Service)
local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local closeWindowBesideSideSheet = require(Chrome.Integrations.closeWindowBesideSideSheet)
local WindowSizeSignal = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local Shop = require(CorePackages.Workspace.Packages.InExperienceShop)
local ShopContainer = Shop.ShopContainer

export type Props = {
	windowSize: WindowSizeSignal.WindowSizeSignal,
	maxWindowWidth: number,
	maxWindowHeight: number,
}

local function ShopChromeWrapper(props: Props)
	local windowSize = props.windowSize
	local fullScreen, setFullScreen = React.useState(false)

	local onScreenSizeChanged = React.useCallback(function(screenSize: Vector2)
		local topBarInset = GuiService.TopbarInset.Max.Y
		if FFlagKeepSideSheetOpenBesideMenu then
			-- Every surface beside the sheet uses this same rectangle, so the shop matches the
			-- menu pages and Switch Avatar instead of sizing itself from its own maximum.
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
	end, { windowSize, props.maxWindowWidth, props.maxWindowHeight } :: { any })

	useEventConnection(GuiService:GetPropertyChangedSignal("TopbarInset"), function()
		onScreenSizeChanged(ViewportUtil.screenSize:get())
	end)

	React.useEffect(function()
		local screenSizeConnection = ViewportUtil.screenSize:connect(onScreenSizeChanged)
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
			if FFlagKeepSideSheetOpenBesideMenu and disposeBesideSideSheetEffect then
				disposeBesideSideSheetEffect()
			end
		end
	end, { onScreenSizeChanged } :: { any })

	local toggleWindow = React.useCallback(function()
		if FFlagKeepSideSheetOpenBesideMenu then
			closeWindowBesideSideSheet(Constants.IN_EXPERIENCE_SHOP_ID)
		else
			ChromeService:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
		end
	end, {})

	return React.createElement(ShopContainer, {
		fullScreen = fullScreen,
		toggleWindow = toggleWindow,
	})
end

return ShopChromeWrapper
