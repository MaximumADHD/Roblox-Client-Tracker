local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local NavigationBarTab = require(script.Parent.NavigationBarTab)
local Orientation = require(Foundation.Enums.Orientation)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useAnimatedHighlightByOrientation = require(Foundation.Utility.useAnimatedHighlightByOrientation)
local useNavigationBarVariants = require(script.Parent.useNavigationBarVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

export type NavigationBarActiveIndicatorProps = {
	activeItemId: Types.ItemId?,
	isVisible: boolean,
	isCapsule: boolean,
	orientation: Orientation.Orientation,
	containerRef: { current: GuiObject? },
	tabRefs: { [Types.ItemId]: React.RefObject<GuiObject?> },
	items: { NavigationBarTab.NavigationBarItem },
	hasLabels: boolean,
	testId: string,
}

local function NavigationBarActiveIndicator(props: NavigationBarActiveIndicatorProps)
	local tokens = useTokens()
	local isVertical = props.orientation == Orientation.Vertical
	local variants = useNavigationBarVariants(tokens, props.orientation, not props.isCapsule, props.hasLabels)
	local indicator = variants.indicator
	local highlightDeps: { unknown } = { props.items, props.hasLabels }
	local highlight = useAnimatedHighlightByOrientation(
		props.orientation,
		props.activeItemId,
		props.containerRef,
		props.tabRefs,
		highlightDeps
	)

	local function toOffset(along: number, across: number)
		return if isVertical then UDim2.fromOffset(across, along) else UDim2.fromOffset(along, across)
	end

	return React.createElement(View, {
		tag = indicator.tag,
		backgroundStyle = indicator.backgroundStyle,
		Size = React.joinBindings({ highlight.size, highlight.crossSize }):map(function(values: { number })
			return toOffset(values[1] + 2 * indicator.overhang, indicator.thickness or values[2] - 2 * indicator.inset)
		end),
		Position = highlight.position:map(function(position: number)
			return toOffset(position - indicator.overhang, indicator.inset)
		end),
		Visible = props.isVisible,
		ZIndex = indicator.ZIndex,
		testId = props.testId,
	})
end

return NavigationBarActiveIndicator
