local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local Dash = require(Packages.Dash)
local React = require(Packages.React)

local Breakpoint = require(Foundation.Enums.Breakpoint)
local BreakpointConfig = require(Foundation.Utility.Responsive.BreakpointConfig)
local Divider = require(Foundation.Components.Divider)
local NavigationBarActiveIndicator = require(script.Parent.NavigationBarActiveIndicator)
local NavigationBarTab = require(script.Parent.NavigationBarTab)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

export type NavigationBarItem = NavigationBarTab.NavigationBarItem

export type NavigationBarProps = {
	-- Destinations to show, one tab each. Use 3 to 5 items
	items: { NavigationBarItem },
	-- Active item id for a controlled component. Shouldn't be used along with defaultActiveItemId
	activeItemId: Types.ItemId?,
	-- Initial active item id for an uncontrolled component
	defaultActiveItemId: Types.ItemId?,
	-- Called with the item id when a tab is activated
	onActivated: ((id: Types.ItemId) -> ())?,
	-- Docked is a full-width bar with a divider; undocked is a capsule inset from the screen edges
	isDocked: boolean?,
	-- Shows a label under each icon
	hasLabels: boolean?,
} & Types.CommonProps

local MAX_TABS_WIDTH = BreakpointConfig.widths[Breakpoint.Small]

local defaultProps = {
	isDocked = true,
	hasLabels = true,
	testId = "--foundation-navigation-bar",
}

local function NavigationBar(navigationBarProps: NavigationBarProps, ref: React.Ref<GuiObject>?)
	local props = withDefaults(navigationBarProps, defaultProps)
	local internalActiveItemId, setInternalActiveItemId =
		React.useState(props.defaultActiveItemId or Dash.get(props.items, { 1, "id" }))
	local activeItemId = if props.activeItemId ~= nil then props.activeItemId else internalActiveItemId

	local onActivated = React.useCallback(function(id: Types.ItemId)
		setInternalActiveItemId(id)
		if props.onActivated then
			props.onActivated(id)
		end
	end, { props.onActivated })

	local tokens = useTokens()
	local isCapsule = not props.isDocked
	local containerRef = React.useRef<<GuiObject?>>(nil)
	local capsuleTabsRef = React.useRef<<GuiObject?>>(nil)
	local tabRefsCache = React.useRef<<{ [Types.ItemId]: React.RefObject<GuiObject?> }>>({})
	local tabRefs = React.useMemo(function()
		local cache = tabRefsCache.current
		for _, item in props.items do
			if not cache[item.id] then
				cache[item.id] = React.createRef()
			end
		end
		return cache
	end, { props.items })

	local hasActiveItem = Dash.some(props.items, function(item)
		return item.id == activeItemId
	end)
	local indicatorContainerRef = (if isCapsule then capsuleTabsRef elseif ref then ref else containerRef) :: {
		current: GuiObject?,
	}
	local activeIndicator = React.createElement(NavigationBarActiveIndicator, {
		activeItemId = activeItemId,
		isVisible = hasActiveItem,
		isCapsule = isCapsule,
		containerRef = indicatorContainerRef,
		tabRefs = tabRefs,
		items = props.items,
		hasLabels = props.hasLabels,
		testId = `{props.testId}--active-indicator`,
	})

	local tabs = Dash.map(props.items, function(item, index)
		return React.createElement(NavigationBarTab, {
			key = tostring(item.id),
			item = item,
			isActive = item.id == activeItemId,
			hasLabel = props.hasLabels,
			isCapsule = isCapsule,
			onActivated = onActivated,
			LayoutOrder = index,
			ref = tabRefs[item.id],
			testId = `{props.testId}--item-{item.id}`,
		})
	end)

	if isCapsule then
		return React.createElement(
			View,
			withCommonProps(props, {
				tag = "size-full-0 auto-y margin-x-small",
				ref = ref,
			}),
			{
				Capsule = React.createElement(View, {
					tag = "position-top-center anchor-top-center size-full-0 auto-y padding-x-medium padding-y-xsmall stroke-standard stroke-default radius-circle bg-over-media-100",
					sizeConstraint = { MaxSize = Vector2.new(MAX_TABS_WIDTH, math.huge) },
					onActivated = Dash.noop,
					stateLayer = { affordance = StateLayerAffordance.None },
					selection = { Selectable = false },
					testId = `{props.testId}--capsule`,
				}, {
					ActiveIndicator = activeIndicator,
					Tabs = React.createElement(View, {
						tag = "size-full-0 auto-y",
						layout = {
							FillDirection = Enum.FillDirection.Horizontal,
							Padding = UDim.new(0, tokens.Size.Size_150),
							SortOrder = Enum.SortOrder.LayoutOrder,
						},
						ref = capsuleTabsRef,
						ZIndex = 2,
						testId = `{props.testId}--tabs`,
					}, tabs),
				}),
			}
		)
	end

	return React.createElement(
		View,
		withCommonProps(props, {
			tag = "size-full-0 auto-y",
			backgroundStyle = tokens.Color.Common.NavigationBar,
			onActivated = Dash.noop,
			stateLayer = { affordance = StateLayerAffordance.None },
			selection = { Selectable = false },
			ref = ref or containerRef,
		}),
		{
			ActiveIndicator = activeIndicator,
			Divider = React.createElement(Divider, {
				testId = `{props.testId}--divider`,
			}),
			Tabs = React.createElement(View, {
				tag = "row gap-small position-top-center anchor-top-center size-full-0 auto-y margin-x-small",
				sizeConstraint = { MaxSize = Vector2.new(MAX_TABS_WIDTH, math.huge) },
				ZIndex = 2,
				testId = `{props.testId}--tabs`,
			}, tabs),
		}
	)
end

return React.memo(React.forwardRef(NavigationBar))
