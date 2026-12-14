local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Badge = require(Foundation.Components.Badge)
local BadgeVariant = require(Foundation.Enums.BadgeVariant)
local PaneTypes = require(script.Parent.PaneTypes)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local usePaneItemVariants = require(script.Parent.usePaneItemVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

type NavigationRailPaneItem = PaneTypes.NavigationRailPaneItem

type PaneItemProps = {
	-- Indent level after the group default is applied.
	depth: number,
	isActive: boolean,
	item: NavigationRailPaneItem,
	LayoutOrder: number,
	-- Stable across renders. Omitted when neither the row nor the pane has a callback.
	onActivated: ((item: NavigationRailPaneItem) -> ())?,
	testId: string,
}

local function PaneItem(props: PaneItemProps)
	local tokens = useTokens()
	local variantProps = usePaneItemVariants(tokens, props.depth, props.isActive)

	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		onActivated = if props.onActivated ~= nil
			then function()
				if props.onActivated ~= nil then
					props.onActivated(props.item)
				end
			end
			else nil,
		padding = variantProps.container.padding,
		tag = variantProps.container.tag,
		testId = props.testId,
	}, {
		Text = React.createElement(Text, {
			LayoutOrder = 1,
			tag = variantProps.text.tag,
			testId = `{props.testId}--text`,
			Text = props.item.text,
		}),
		Badge = if props.item.badge ~= nil
			then React.createElement(Badge, {
				LayoutOrder = 2,
				testId = `{props.testId}--badge`,
				text = props.item.badge,
				variant = BadgeVariant.Neutral,
			})
			else nil,
	})
end

return React.memo(PaneItem)
