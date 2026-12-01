--[[
	The is a wrapper for the style provider for apps.
]]
local Style = script.Parent
local Core = Style.Parent
local UIBlox = Core.Parent
local getTextSizeOffset = require(UIBlox.Utility.getTextSizeOffset)

local Packages = UIBlox.Parent
local React = require(Packages.React)
local Roact = require(Packages.Roact)
local Cryo = require(Packages.Cryo)

local Foundation = require(Packages.Foundation)
local FoundationProvider = Foundation.FoundationProvider

local useTokens = Foundation.Hooks.useTokens
local LuauPolyfill = require(Packages.LuauPolyfill)
local Object = LuauPolyfill.Object

local getThemeFromName = require(Style.Themes.getThemeFromName)
local getFontFromName = require(Style.Fonts.getFontFromName)
local Constants = require(Style.Constants)
local StyleTypes = require(script.Parent.StyleTypes)
local TokenPackage = require(script.Parent.Tokens)
local StyleContext = require(UIBlox.Core.Style.StyleContext)
local Logger = require(UIBlox.Logger)
local UIBloxConfig = require(UIBlox.UIBloxConfig)

local getTokens = TokenPackage.getTokens
local getFoundationTokens = TokenPackage.getFoundationTokens
local TokensMappers = TokenPackage.Mappers
local foundationSurfaceTokensDiffer = require(script.Parent.foundationSurfaceTokensDiffer)

type AppStyle = StyleTypes.AppStyle
type BaseTokens = StyleTypes.BaseTokens
type Tokens = StyleTypes.Tokens
type Theme = StyleTypes.Theme
type RbxDesignFoundationsTokens = StyleTypes.RbxDesignFoundationsTokens
type ThemeName = Constants.ThemeName
type FontName = Constants.FontName
type DeviceType = Constants.DeviceType
type Settings = StyleTypes.Settings

local FOUNDATION_THEME_MAP = {
	["dark"] = Foundation.Enums.Theme.Dark,
	["light"] = Foundation.Enums.Theme.Light,
}

-- We accept both strings and enum values for theme and font name
-- in case there are any casing inconsistencies.
export type Props = {
	style: {
		themeName: ThemeName | string,
		fontName: FontName | string,
		deviceType: DeviceType?,
		settings: Settings?,
	},
	children: { [string]: React.ReactElement? }?,
}

-- After join, there are no optional values
type StyleProps = {
	themeName: ThemeName,
	fontName: FontName,
	deviceType: DeviceType,
	settings: Settings,
}

type DerivedStyle = {
	tokens: Tokens,
	theme: Theme,
	foundationTokens: RbxDesignFoundationsTokens,
}

local defaultStyle: StyleProps = {
	themeName = Constants.DefaultThemeName :: ThemeName,
	fontName = Constants.DefaultFontName :: FontName,
	deviceType = Constants.DefaultDeviceType :: DeviceType,
	settings = Constants.DefaultSettings :: Settings,
}

-- Derives the app tokens and theme from the Foundation context tokens they were built from.
local function deriveStyle(
	deviceType: DeviceType,
	themeName: ThemeName,
	scale: number?,
	contextTokens: any
): DerivedStyle
	local foundationProviderPresent = contextTokens.Config ~= nil
	local baseTokens: BaseTokens = getTokens(deviceType, themeName, scale)
	local foundationTokens: RbxDesignFoundationsTokens = getFoundationTokens(deviceType, themeName)

	-- Merge foundationTokens with contextTokens: contextTokens has Color/Config with overrides,
	-- foundationTokens has Semantic/Global/Component that mapColorTokensToFoundation needs
	local mergedTokens = if foundationProviderPresent
		then Cryo.Dictionary.join(foundationTokens, contextTokens)
		else foundationTokens
	baseTokens = TokensMappers.mapColorTokensToFoundation(baseTokens, mergedTokens)

	local theme = TokensMappers.mapThemeToFoundation(
		getThemeFromName(themeName),
		if foundationProviderPresent then contextTokens else foundationTokens
	)
	-- Use contextTokens (reactive with tokenOverrides) when FoundationProvider is present,
	-- otherwise fall back to static foundationTokens
	local tokens: Tokens = TokensMappers.addFoundationFlatKeys(
		baseTokens,
		if foundationProviderPresent then contextTokens else foundationTokens
	)
	return { tokens = tokens, theme = theme, foundationTokens = foundationTokens }
end

-- Derived styles shared across renders and provider instances, keyed by the context tokens they were built from
-- (weak, so they go away with those tokens). An experience mounts dozens of AppStyleProviders, and each would
-- otherwise rebuild ~130 KB of tokens on every render. Consumers must treat them as immutable.
local derivedStyleCache: { [any]: { [string]: DerivedStyle } } = setmetatable({}, { __mode = "k" }) :: any
local NO_FOUNDATION_PROVIDER = {}

local function getSharedDerivedStyle(deviceType: DeviceType, themeName: ThemeName, scale: number?, contextTokens: any)
	local cacheOwner = if contextTokens.Config ~= nil then contextTokens else NO_FOUNDATION_PROVIDER
	local byStyle = derivedStyleCache[cacheOwner]
	if byStyle == nil then
		byStyle = {}
		derivedStyleCache[cacheOwner] = byStyle
	end
	local key = `{themeName}|{deviceType}|{scale}`
	local derivedStyle = byStyle[key]
	if derivedStyle == nil then
		derivedStyle = deriveStyle(deviceType, themeName, scale, contextTokens)
		byStyle[key] = derivedStyle
	end
	return derivedStyle
end

local function AppStyleProvider(props: Props)
	local style: StyleProps = Object.assign({}, defaultStyle, props.style)
	local themeName, setThemeName: (ThemeName | string) -> () = React.useState(style.themeName)
	local scale = style.settings and style.settings.scale
	local textSizeOffset, setTextSizeOffset = React.useState(0)
	local contextTokens = useTokens()
	local foundationProviderPresent = contextTokens.Config ~= nil

	local derivedStyle = if UIBloxConfig.shareDerivedStyleTokens
		then getSharedDerivedStyle(style.deviceType, themeName, scale, contextTokens)
		else deriveStyle(style.deviceType, themeName, scale, contextTokens)
	local foundationTokens: RbxDesignFoundationsTokens = derivedStyle.foundationTokens
	local theme = derivedStyle.theme
	local tokens: Tokens = derivedStyle.tokens

	local appStyle: AppStyle = {
		Font = getFontFromName(style.fontName, tokens),
		Theme = theme,
		Tokens = tokens,
		Settings = if style.settings
			then {
				PreferredTransparency = style.settings.preferredTransparency,
				ReducedMotion = style.settings.reducedMotion,
				PreferredTextSize = style.settings.preferredTextSize,
				Scale = style.settings.scale,
			}
			else Constants.DefaultSettings,
	}

	local isMountedRef = React.useRef(false)
	React.useEffect(function()
		isMountedRef.current = true
		setThemeName(style.themeName)
		return function()
			isMountedRef.current = false
		end
	end, { isMountedRef, style.themeName, setThemeName } :: { any })

	React.useEffect(function()
		local success, newTextSizeOffset = getTextSizeOffset(tokens.Typography.BodyLarge.Font)
		if success then
			setTextSizeOffset(newTextSizeOffset :: number)
		end
	end, { style.settings.preferredTextSize })

	local handleThemeUpdate = React.useCallback(function(_self: any, newThemeName: ThemeName | string)
		if isMountedRef.current then
			setThemeName(newThemeName)
		end
	end, { isMountedRef, setThemeName } :: { any })

	local themeNameConstant = React.useMemo(function()
		if themeName:lower() == Constants.ThemeName.Dark:lower() then
			return Constants.ThemeName.Dark
		elseif themeName:lower() == Constants.ThemeName.Light:lower() then
			return Constants.ThemeName.Light
		else
			return Constants.DefaultThemeName
		end
	end, { themeName })

	local styleProvider = React.createElement(StyleContext.Provider, {
		value = {
			style = appStyle,
			updateTheme = handleThemeUpdate,
			derivedValues = {
				textSizeOffset = textSizeOffset,
			},
			styleMetadata = {
				ThemeName = themeNameConstant,
				-- True when `Color.Surface` Surface_0/100/200/300 differ from static `getFoundationTokens`
				HasSurfaceOverrides = if foundationProviderPresent
					then foundationSurfaceTokensDiffer(foundationTokens, contextTokens)
					else false,
			},
		},
	}, Roact.oneChild(props.children :: any))

	if not foundationProviderPresent then
		if _G.ENVIRONMENT ~= "PRODUCTION" and (_G.ENVIRONMENT == "DEVELOPMENT" or _G.__DEV__) then
			local UIBlox = script.Parent.Parent.Parent -- LUAUFORGE: ignore(script-global)
			local GlobalPackages = UIBlox:FindFirstAncestor("Packages")
				or UIBlox:FindFirstAncestor("CorePackages") :: any

			local isJest = if GlobalPackages
					and GlobalPackages:FindFirstChild("Dev")
					and GlobalPackages.Dev:FindFirstChild("JestGlobals")
				then pcall(require, GlobalPackages.Dev.JestGlobals)
				else false
			if not isJest then
				Logger:warning(
					debug.traceback(
						"FoundationProvider not found. Please ensure that the FoundationProvider is present in the component tree."
					)
				)
			end
		end

		return React.createElement(FoundationProvider, {
			theme = FOUNDATION_THEME_MAP[themeName:lower()],
			device = style.deviceType,
			preferences = style.settings,
		}, styleProvider)
	else
		return styleProvider
	end
end

return AppStyleProvider
