local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local ControlState = require(Foundation.Enums.ControlState)
local IconSize = require(Foundation.Enums.IconSize)
local MorphingRow = require(script.Parent.MorphingRow)
local MorphingRowIndicator = require(script.Parent.MorphingRowIndicator)
local NavigationRailItemContext = require(script.Parent.NavigationRailItemContext)
local NavigationRailItemIcon = require(script.Parent.NavigationRailItemIcon)
local NavigationRailTooltip = require(script.Parent.NavigationRailTooltip)
local SectionHeader = require(script.Parent.SectionHeader)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local getIndicatorRing = require(script.Parent.getIndicatorRing)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

type ControlState = ControlState.ControlState

export type NavigationRailItemIcon = NavigationRailItemIcon.NavigationRailItemIcon

export type NavigationRailItemIndicator = MorphingRowIndicator.NavigationRailItemIndicator

export type NavigationRailItemProps = {
	collapsedLabels: boolean?,
	hasDivider: boolean?,
	icon: NavigationRailItemIcon,
	id: Types.ItemId?,
	indicator: NavigationRailItemIndicator?,
	isActive: boolean?,
	isCollapsed: boolean?,
	onActivated: (() -> ())?,
	-- Called with `id` when the row has no `onActivated`.
	onRailActivated: ((id: Types.ItemId) -> ())?,
	sectionTitle: string?,
	selectedIcon: NavigationRailItemIcon?,
	text: string,
	tooltipText: string?,
} & Types.CommonProps

local defaultProps = {
	collapsedLabels = false,
	hasDivider = false,
	isActive = false,
	isCollapsed = false,
	testId = "--foundation-navigation-rail-item",
}

-- 256px expanded width in Size_100 (4px) steps.
local EXPANDED_SIZE_100_STEPS = 64

local function NavigationRailTab(navigationRailItemProps: NavigationRailItemProps, ref: React.Ref<GuiObject>?)
	local props = withDefaults(navigationRailItemProps, defaultProps)
	local tokens = useTokens()
	local itemContext = React.useContext(NavigationRailItemContext)
	local rowControlState, onRowStateChanged = React.useState<<ControlState>>(ControlState.Default)
	local rowRef = React.useRef<<GuiObject?>>(nil)
	React.useImperativeHandle(ref, function()
		return rowRef.current
	end, {})

	local isSectionHeld = itemContext.heldWidth ~= nil and not props.isCollapsed
	local settledRailWidth = React.useMemo(function()
		local width = if props.isCollapsed
			then tokens.Size.Size_1800
			else tokens.Size.Size_100 * EXPANDED_SIZE_100_STEPS
		return React.createBinding(width)
	end, { props.isCollapsed, tokens } :: { unknown })
	local settledCollapseProgress = React.useMemo(function()
		return React.createBinding(if props.isCollapsed then 1 else 0)
	end, { props.isCollapsed })
	local railWidth = itemContext.railWidth or settledRailWidth
	local collapseProgress = itemContext.collapseProgress or settledCollapseProgress

	local hasRowAction = props.onActivated ~= nil or props.onRailActivated ~= nil
	local onRowActivated = React.useCallback(function()
		local activate = props.onActivated
		if activate ~= nil then
			activate()
			return
		end
		local onRailActivated = props.onRailActivated
		local id = props.id
		if onRailActivated ~= nil and id ~= nil then
			onRailActivated(id)
		end
	end, { props.onActivated, props.onRailActivated, props.id } :: { unknown })

	local indicatorCount = props.indicator and props.indicator.value
	local iconElement: React.ReactNode = React.createElement(NavigationRailItemIcon, {
		icon = if props.isActive and props.selectedIcon then props.selectedIcon else props.icon,
		isActive = props.isActive,
		size = IconSize.Medium,
		style = if props.isActive then tokens.Color.Content.Emphasis else tokens.Color.Content.Default,
		testId = `{props.testId}--icon`,
	})
	local indicatorMask, indicatorPlate = getIndicatorRing(
		tokens,
		itemContext.backgroundStyle or tokens.Color.Common.NavigationBar,
		indicatorCount,
		props.collapsedLabels,
		props.isActive,
		-- Without an action the row paints no state layer, so the ring stays idle.
		(if hasRowAction then rowControlState else ControlState.Default) :: ControlState
	)
	return React.createElement(
		View,
		withCommonProps(props, {
			tag = "col size-full-0 auto-y",
		}),
		{
			SectionHeader = React.createElement(SectionHeader, {
				hasDivider = props.hasDivider,
				sectionTitle = props.sectionTitle,
				isCompact = props.isCollapsed,
				isTargetCollapsed = itemContext.isTargetCollapsed,
				testId = props.testId,
				isHeld = isSectionHeld,
				heldWidth = itemContext.heldWidth,
				hasSectionPadding = true,
				isResizing = itemContext.isResizing,
				collapseProgress = collapseProgress,
				railWidth = railWidth,
			}),
			Row = React.createElement(MorphingRow, {
				railWidth = railWidth,
				collapseProgress = collapseProgress,
				showCaption = props.collapsedLabels,
				showSideLabel = props.collapsedLabels or not props.isCollapsed,
				rowRef = rowRef,
				text = props.text,
				icon = iconElement,
				indicator = props.indicator,
				indicatorMask = indicatorMask,
				indicatorPlate = indicatorPlate,
				onStateChanged = onRowStateChanged,
				isActive = props.isActive,
				isResizing = itemContext.isResizing,
				onActivated = if hasRowAction then onRowActivated else nil,
				testId = props.testId,
			}),
			-- Attached by ref so collapsing doesn't remount the row, which would flash for a frame.
			-- Kept mounted so a collapse toggle does not create and destroy the panel.
			Tooltip = React.createElement(NavigationRailTooltip, {
				title = props.tooltipText or props.text,
				anchorRef = rowRef,
				noLabel = props.isCollapsed and not props.collapsedLabels,
				isHovered = rowControlState == ControlState.Hover,
				testId = `{props.testId}--tooltip`,
			}),
		}
	)
end

return React.memo(React.forwardRef(NavigationRailTab))
