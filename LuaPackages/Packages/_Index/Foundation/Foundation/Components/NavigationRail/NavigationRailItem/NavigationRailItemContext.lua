local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Types = require(Foundation.Components.Types)

type NavigationRailItemContext = {
	-- Fill behind the rows. A collapsed count draws its ring in this color. Defaults to NavigationBar.
	backgroundStyle: Types.ColorStyle?,
	-- Collapse progress, from 0 (expanded) to 1 (collapsed). Fades the side label, section title, and trailing
	-- indicator, and drives the crossfade. A section title's divider uses the inverse, so the line eases in as the title eases out.
	collapseProgress: React.Binding<number>?,
	-- Width the section title keeps while the rail resizes, so the title clips instead of reflowing.
	heldWidth: number?,
	-- True while the rail width is still moving. A section title stays in the layout and eases its height
	-- across this resize, including while expanding back.
	isResizing: boolean?,
	-- True when the parent rail's target layout is collapsed, with or without captions. Stays set after the width settles.
	isTargetCollapsed: boolean?,
	-- Animated width of the rail. The row sizes from it, and a section title eases its height from it.
	railWidth: React.Binding<number>?,
}

return React.createContext<<NavigationRailItemContext>>({
	backgroundStyle = nil,
	collapseProgress = nil,
	heldWidth = nil,
	isResizing = nil,
	isTargetCollapsed = nil,
	railWidth = nil,
})
