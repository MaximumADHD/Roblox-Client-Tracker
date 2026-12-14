local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local Dash = require(Packages.Dash)
local React = require(Packages.React)

local Divider = require(Foundation.Components.Divider)
local NavigationBarActiveIndicator = require(script.Parent.NavigationBarActiveIndicator)
local NavigationBarTab = require(script.Parent.NavigationBarTab)
local Orientation = require(Foundation.Enums.Orientation)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useNavigationBarVariants = require(script.Parent.useNavigationBarVariants)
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
	-- Shows a label under each icon. Vertical bars always show icons only
	hasLabels: boolean?,
	-- Lays the tabs out in a row or a column. A vertical bar is always an undocked capsule
	orientation: Orientation.Orientation?,
} & Types.CommonProps

local defaultProps = {
	isDocked = true,
	hasLabels = true,
	orientation = Orientation.Horizontal,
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
	local pillOverhang = tokens.Size.Size_200
	local orientation: Orientation.Orientation = props.orientation
	local variants = useNavigationBarVariants(tokens, orientation, props.isDocked, props.hasLabels)
	local isVertical = orientation == Orientation.Vertical
	local isCapsule = not props.isDocked or isVertical
	local hasLabels = props.hasLabels and not isVertical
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
		orientation = orientation,
		containerRef = indicatorContainerRef,
		tabRefs = tabRefs,
		items = props.items,
		hasLabels = hasLabels,
		testId = `{props.testId}--active-indicator`,
	})

	local tabs = Dash.map(props.items, function(item, index)
		return React.createElement(NavigationBarTab, {
			key = tostring(item.id),
			item = item,
			isActive = item.id == activeItemId,
			hasLabel = hasLabels,
			isCapsule = isCapsule,
			orientation = orientation,
			onActivated = onActivated,
			LayoutOrder = index,
			ref = tabRefs[item.id],
			testId = `{props.testId}--item-{item.id}`,
		})
	end)

	if isCapsule then
		local itemCount = #props.items
		local tabGap = tokens.Size.Size_150
		-- Size_2400 caps the pill, overhang included.
		local tabMaxWidth = tokens.Size.Size_2400 - 2 * pillOverhang
		local capsuleMaxWidth = itemCount * tabMaxWidth
			+ math.max(itemCount - 1, 0) * tabGap
			+ tokens.Padding.Medium * 2

		-- Separate keys so the indicator remounts and re-measures along the new axis
		local children: { [string]: React.ReactNode } = {
			[orientation] = React.createElement(View, {
				tag = variants.capsule.tag,
				sizeConstraint = if not isVertical then { MaxSize = Vector2.new(capsuleMaxWidth, math.huge) } else nil,
				onActivated = Dash.noop,
				stateLayer = { affordance = StateLayerAffordance.None },
				selection = { Selectable = false },
				testId = `{props.testId}--capsule`,
			}, {
				ActiveIndicator = activeIndicator,
				Tabs = React.createElement(View, {
					tag = variants.tabs.tag,
					layout = variants.tabs.layout,
					ref = capsuleTabsRef,
					ZIndex = 2,
					testId = `{props.testId}--tabs`,
				}, tabs),
			}),
		}

		return React.createElement(
			View,
			withCommonProps(props, {
				tag = variants.container.tag,
				ref = ref,
			}),
			children
		)
	end

	return React.createElement(
		View,
		withCommonProps(props, {
			tag = variants.container.tag,
			backgroundStyle = variants.container.backgroundStyle,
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
				tag = variants.tabs.tag,
				sizeConstraint = variants.tabs.sizeConstraint,
				ZIndex = 2,
				testId = `{props.testId}--tabs`,
			}, tabs),
		}
	)
end

return React.memo(React.forwardRef(NavigationBar))
