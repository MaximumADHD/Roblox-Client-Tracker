local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local NavigationRailItemContext = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local getLabelTransparency = require(script.Parent.getLabelTransparency)
local useSettledRailCollapse = require(script.Parent.useSettledRailCollapse)

export type NavigationRailCollapse = {
	-- True while the width eases. Bind GroupTransparency only while this is set.
	isAnimating: boolean,
	-- The rail's `isCollapsed` target, set on the first frame of the change.
	isCollapsed: boolean,
	-- Transparency of the row labels: 0 while expanded, 1 once they have faded out. Fade your own content with it so it keeps pace with the rows.
	labelTransparency: React.Binding<number>,
	-- Eases from 0 (expanded) to 1 (collapsed) in step with the rail width. Snaps under reduced motion.
	progress: React.Binding<number>,
}

local function useNavigationRailCollapse(): NavigationRailCollapse
	local context = React.useContext(NavigationRailItemContext)
	local settled = useSettledRailCollapse(false)
	local progress = context.collapseProgress or settled.collapseProgress
	local labelTransparency = React.useMemo(function()
		return progress:map(getLabelTransparency)
	end, { progress })

	return {
		isAnimating = context.isResizing == true,
		isCollapsed = context.isTargetCollapsed == true,
		labelTransparency = labelTransparency,
		progress = progress,
	}
end

return useNavigationRailCollapse
