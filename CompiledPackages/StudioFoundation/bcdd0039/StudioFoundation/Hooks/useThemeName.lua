local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent
local React = require(Packages.React)
local Types = require(Main.Types)
local ThemeContext = require(Main.Contexts.ThemeContext)

local function useThemeName(): Types.ThemeName
	return React.useContext(ThemeContext.Context) :: Types.ThemeName
end

return useThemeName
