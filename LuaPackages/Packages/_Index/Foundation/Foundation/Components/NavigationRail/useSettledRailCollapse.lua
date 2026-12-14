local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local useNavigationRailVariants = require(script.Parent.useNavigationRailVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

export type SettledRailCollapse = {
	collapseProgress: React.Binding<number>,
	railWidth: React.Binding<number>,
}

local function useSettledRailCollapse(isCollapsed: boolean): SettledRailCollapse
	local tokens = useTokens()
	local widths = useNavigationRailVariants(tokens, isCollapsed).widths
	local width = if isCollapsed then widths.collapsed else widths.expanded

	local railWidth = React.useMemo(function()
		return React.createBinding(width)
	end, { width })
	local collapseProgress = React.useMemo(function()
		return React.createBinding(if isCollapsed then 1 else 0)
	end, { isCollapsed })

	return {
		collapseProgress = collapseProgress,
		railWidth = railWidth,
	}
end

return useSettledRailCollapse
