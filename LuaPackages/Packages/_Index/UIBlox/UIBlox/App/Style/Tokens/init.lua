local dependencies = require(script.dependencies)
local Style = script.Parent
local Core = Style.Parent
local UIBlox = Core.Parent

local GetTokenGenerators = dependencies.GetTokenGenerators
local GetFoundationTokens = dependencies.GetFoundationTokens

local UIBloxConfig = require(UIBlox.UIBloxConfig)
local Types = require(script.Types)
local Constants = require(script.Parent.Constants)

type ThemeName = Constants.ThemeName
type DeviceType = Constants.DeviceType

-- Foundation token sets shared across providers, keyed by theme and scale; treat them as immutable.
local sharedFoundationTokens: { [string]: Types.RbxDesignFoundationsTokens } = {}

local function getPlatformScale(deviceType: DeviceType, scaleFactor: number?)
	if UIBloxConfig.disableTokenScaling then
		return 1
	end

	scaleFactor = if scaleFactor ~= nil then scaleFactor else 1
	scaleFactor = math.clamp(scaleFactor :: number, 0, math.huge)

	local baseScale = 1
	-- Platform scale will be from engine API as soon as it's ready.
	-- For now scale values are hard-coded, and only console uses 1.5
	-- differently according to design specs.
	if deviceType == Constants.DeviceType.Console then
		baseScale = 1.5
	end

	return baseScale * scaleFactor :: number
end

return {
	getTokens = function(deviceType: DeviceType, themeName: ThemeName | string, scaleFactor: number?): Types.BaseTokens
		local tokenGenerators = GetTokenGenerators(themeName) or GetTokenGenerators(Constants.DefaultThemeName)
		local scale = getPlatformScale(deviceType, scaleFactor)

		return {
			Global = tokenGenerators.Global(scale),
			Semantic = tokenGenerators.Semantic(scale),
			Component = tokenGenerators.Component(scale),
		} :: Types.BaseTokens
	end,
	Types = Types,
	getFoundationTokens = function(
		deviceType: DeviceType,
		themeName: ThemeName | string,
		scaleFactor: number?
	): Types.RbxDesignFoundationsTokens
		local scale = getPlatformScale(deviceType, scaleFactor)
		if UIBloxConfig.shareDerivedStyleTokens then
			local cacheKey = `{themeName}|{scale}`
			local cached = sharedFoundationTokens[cacheKey]
			if cached == nil then
				local foundationTokens = GetFoundationTokens(themeName)
					or GetFoundationTokens(Constants.DefaultThemeName)
				cached = foundationTokens(scale)
				sharedFoundationTokens[cacheKey] = cached
			end
			return cached
		end

		local foundationTokens = GetFoundationTokens(themeName) or GetFoundationTokens(Constants.DefaultThemeName)

		return foundationTokens(scale)
	end,
	getFoundationTokensDefaultScale = function(themeName: ThemeName | string): Types.RbxDesignFoundationsTokens
		local foundationTokens = GetFoundationTokens(themeName) or GetFoundationTokens(Constants.DefaultThemeName)
		return foundationTokens(1)
	end,
	Mappers = require(script.mappers),
}
