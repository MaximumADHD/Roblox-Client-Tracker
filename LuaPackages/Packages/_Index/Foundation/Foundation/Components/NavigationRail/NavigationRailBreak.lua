local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local NavigationRailItemContext = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local SectionHeader = require(script.Parent.NavigationRailItem.SectionHeader)
local View = require(Foundation.Components.View)

type NavigationRailBreakProps = {
	hasDivider: boolean?,
	isCollapsed: boolean,
	LayoutOrder: number,
	sectionTitle: string?,
	testId: string,
}

local function NavigationRailBreak(props: NavigationRailBreakProps): React.ReactElement?
	local itemContext = React.useContext(NavigationRailItemContext)
	local isSectionHeld = itemContext.heldWidth ~= nil and not props.isCollapsed

	if props.sectionTitle == nil and props.hasDivider ~= true then
		return nil
	end

	return React.createElement(View, {
		tag = "col size-full-0 auto-y",
		LayoutOrder = props.LayoutOrder,
		testId = props.testId,
	}, {
		Header = React.createElement(SectionHeader, {
			hasDivider = props.hasDivider == true,
			sectionTitle = props.sectionTitle,
			isCompact = props.isCollapsed,
			isTargetCollapsed = itemContext.isTargetCollapsed,
			testId = props.testId,
			isHeld = isSectionHeld,
			heldWidth = itemContext.heldWidth,
			isListBreak = true,
			isResizing = itemContext.isResizing,
			collapseProgress = itemContext.collapseProgress,
			LayoutOrder = 1,
			railWidth = itemContext.railWidth,
		}),
	})
end

return NavigationRailBreak
