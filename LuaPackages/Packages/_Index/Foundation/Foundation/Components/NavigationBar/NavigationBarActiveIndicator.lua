local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local NavigationBarTab = require(script.Parent.NavigationBarTab)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useAnimatedHighlight = require(Foundation.Utility.useAnimatedHighlight)
local useTokens = require(Foundation.Providers.Style.useTokens)

export type NavigationBarActiveIndicatorProps = {
	activeItemId: Types.ItemId?,
	isVisible: boolean,
	isCapsule: boolean,
	containerRef: { current: GuiObject? },
	tabRefs: { [Types.ItemId]: React.RefObject<GuiObject?> },
	items: { NavigationBarTab.NavigationBarItem },
	hasLabels: boolean,
	testId: string,
}

local function NavigationBarActiveIndicator(props: NavigationBarActiveIndicatorProps)
	local tokens = useTokens()
	local highlight =
		useAnimatedHighlight(props.activeItemId, props.containerRef, props.tabRefs, props.items, props.hasLabels)

	if props.isCapsule then
		return React.createElement(View, {
			tag = "radius-circle bg-shift-200",
			Size = React.joinBindings({ highlight.highlightWidth, highlight.activeItemHeight })
				:map(function(values: { number })
					return UDim2.fromOffset(values[1] + 2 * tokens.Size.Size_200, values[2])
				end),
			Position = highlight.highlightPosition:map(function(x: number)
				return UDim2.fromOffset(x - tokens.Size.Size_200, 0)
			end),
			Visible = props.isVisible,
			testId = props.testId,
		})
	end

	return React.createElement(View, {
		tag = "radius-circle bg-system-contrast",
		Size = highlight.highlightWidth:map(function(width: number)
			return UDim2.fromOffset(width, tokens.Size.Size_50)
		end),
		Position = highlight.highlightPosition:map(function(x: number)
			return UDim2.fromOffset(x, 0)
		end),
		Visible = props.isVisible,
		ZIndex = 3,
		testId = props.testId,
	})
end

return NavigationBarActiveIndicator
