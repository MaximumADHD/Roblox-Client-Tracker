--!nonstrict
local Tokens = script.Parent
local Style = Tokens.Parent
local Core = Style.Parent
local UIBlox = Core.Parent
local Packages = UIBlox.Parent
local Foundation = require(Packages.Foundation)
local RbxDesignFoundationsV1 = require(Packages.RbxDesignFoundationsV1)
local Constants = require(Style.Constants)

local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device

type ThemeName = Constants.ThemeName

local function createFoundationTokens(colorMode: Foundation.ColorMode)
	return function(scale: number)
		return Foundation.Utility.getTokens(colorMode, Device.Desktop, scale)
	end
end

return {
	GetTokenGenerators = function(themeName: ThemeName | string)
		local theme = themeName:lower()
		if theme == Constants.ThemeName.Dark:lower() then
			return RbxDesignFoundationsV1.tokens.Common.Builder.Dark
		elseif theme == Constants.ThemeName.Light:lower() then
			return RbxDesignFoundationsV1.tokens.Common.Builder.Light
		else
			return nil
		end
	end,
	GetFoundationTokens = function(themeName: ThemeName | string)
		local theme = themeName:lower()

		if theme == Constants.ThemeName.Dark:lower() then
			return createFoundationTokens(ColorMode.Dark)
		elseif theme == Constants.ThemeName.Light:lower() then
			return createFoundationTokens(ColorMode.Light)
		else
			return nil
		end
	end,
}
