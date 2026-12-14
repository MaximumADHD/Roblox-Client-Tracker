local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Divider = require(Foundation.Components.Divider)
local NavigationRailBreak = require(script.Parent.NavigationRailBreak)
local NavigationRailItemContext = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local NavigationRailTab = require(script.Parent.NavigationRailItem)
local Orientation = require(Foundation.Enums.Orientation)
local Pane = require(script.Parent.Pane.Pane)
local PaneTypes = require(script.Parent.Pane.PaneTypes)
local ScrollView = require(Foundation.Components.ScrollView)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local Visibility = require(Foundation.Enums.Visibility)
local useEasedProgress = require(script.Parent.Pane.useEasedProgress)
local useNavigationRailVariants = require(script.Parent.useNavigationRailVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

type NavigationRailItemIcon = NavigationRailTab.NavigationRailItemIcon
type NavigationRailItemIndicator = NavigationRailTab.NavigationRailItemIndicator

export type NavigationRailPane = PaneTypes.NavigationRailPane
export type NavigationRailPaneGroup = PaneTypes.NavigationRailPaneGroup
export type NavigationRailPaneItem = PaneTypes.NavigationRailPaneItem

export type NavigationRailSectionBreak = {
	-- Draws a divider above the title. Omit to show the title alone until the rail collapses, when the title becomes the line.
	hasDivider: boolean?,
	-- Stable identifier, unique among `items` and `footerItems`. Defaults the test id to `{rail testId}--break-{id}`.
	id: Types.ItemId,
	-- Title of the section. Omit it and set `hasDivider` to draw a line only. Becomes a divider while collapsed, unless `hasDivider` already draws one.
	sectionTitle: string?,
	-- Test id for the break. Defaults to `{rail testId}--break-{id}`.
	testId: string?,
}

export type NavigationRailItem = {
	-- **DEPRECATED**: Dividers moved to `NavigationRailSectionBreak`. Use a `NavigationRailSectionBreak` in `items` instead. Still accepted.
	hasDivider: boolean?,
	-- BuilderIcons name, `{ name, variant }`, `{ type = "Image", image }`, or `{ type = AccessoryType.Avatar, userId }`. A BuilderIcons name uses the filled weight while selected; an asset path, an image, or an avatar is left as given.
	icon: NavigationRailItemIcon,
	-- Stable identifier, matched against `activeItemId` and passed to the rail's `onActivated`.
	id: Types.ItemId,
	-- StatusIndicator overlaid on the icon. Omit for none, pass `{}` for a dot, or set `value` for a count.
	indicator: NavigationRailItemIndicator?,
	-- Called instead of the rail's `onActivated` when this row is activated, for rows that act rather than navigate.
	onActivated: (() -> ())?,
	-- **DEPRECATED**: Section titles moved to `NavigationRailSectionBreak`. Use a `NavigationRailSectionBreak` in `items` instead. Still accepted.
	sectionTitle: string?,
	-- Drawn instead of `icon` while the row is selected. Accepts the same values as `icon`. Defaults to `icon`.
	selectedIcon: NavigationRailItemIcon?,
	-- Test id for the row. Defaults to `{rail testId}--item-{id}`.
	testId: string?,
	-- Label of the row. Tooltip title while collapsed, or the caption under the icon while `collapsedLabels` is set.
	text: string,
}

export type NavigationRailEntry = NavigationRailItem | NavigationRailSectionBreak

export type NavigationRailProps = {
	-- Id of the selected row. Leave it out when no row should be selected.
	activeItemId: Types.ItemId?,
	-- Draws a caption under each icon while collapsed. Expanding crossfades that caption with the side label and eases the selected box from the square to the wide row. Defaults to false, which keeps tooltips.
	collapsedLabels: boolean?,
	-- Content at the bottom, above `footerItems`, such as a promo card. Use `useNavigationRailCollapse` so it follows the rail's collapse.
	footer: React.ReactNode?,
	-- Rows at the bottom, below `footer`, such as a "Hide sidebar" toggle. A `NavigationRailSectionBreak` may sit between them.
	footerItems: { NavigationRailEntry }?,
	-- Content at the top, such as a logo, a "New" button, or a menu toggle. Use `useNavigationRailCollapse` so it follows the rail's collapse.
	header: React.ReactNode?,
	-- Narrows the rail from 256px with icon and label to 72px icons with tooltips. An elevated Studio plugin omits those tooltips. Width eases between them, and snaps when reduced motion is on. Defaults to false.
	isCollapsed: boolean?,
	-- Rows in the body. A `NavigationRailSectionBreak` may sit between them.
	items: { NavigationRailEntry },
	-- Called with the row id when a row without its own `onActivated` is activated.
	onActivated: ((id: Types.ItemId) -> ())?,
	-- Pins `footer` and `footerItems` to the bottom instead of scrolling them with the rows. Defaults to false.
	stickyFooter: boolean?,
	-- Pins `header` to the top instead of scrolling it with the rows. Defaults to false.
	stickyHeader: boolean?,
	-- Secondary navigation pane beside the rail with a Back row and grouped rows. The rail widens to hold it while `isOpen` is true.
	pane: NavigationRailPane?,
} & Types.CommonProps

local defaultProps = {
	collapsedLabels = false,
	isCollapsed = false,
	stickyFooter = false,
	stickyHeader = false,
	testId = "--foundation-navigation-rail",
}

type RenderItemsProps = {
	activeItemId: Types.ItemId?,
	collapsedLabels: boolean,
	isCollapsed: boolean,
	items: { NavigationRailEntry },
	onActivated: ((id: Types.ItemId) -> ())?,
	testId: string,
}

local function renderItems(props: RenderItemsProps): { [string]: React.ReactNode }
	local elements: { [string]: React.ReactNode } = {}

	for index, entry in props.items do
		local row = entry :: NavigationRailItem
		if row.text == nil then
			local breakEntry = entry :: NavigationRailSectionBreak
			elements[tostring(breakEntry.id)] = React.createElement(NavigationRailBreak, {
				hasDivider = breakEntry.hasDivider,
				sectionTitle = breakEntry.sectionTitle,
				isCollapsed = props.isCollapsed,
				LayoutOrder = index,
				testId = breakEntry.testId or `{props.testId}--break-{breakEntry.id}`,
			})
		else
			elements[tostring(row.id)] = React.createElement(NavigationRailTab, {
				text = row.text,
				icon = row.icon,
				selectedIcon = row.selectedIcon,
				indicator = row.indicator,
				hasDivider = row.hasDivider,
				sectionTitle = row.sectionTitle,
				isActive = row.id == props.activeItemId,
				isCollapsed = props.isCollapsed,
				collapsedLabels = props.collapsedLabels,
				id = row.id,
				onActivated = row.onActivated,
				onRailActivated = props.onActivated,
				LayoutOrder = index,
				testId = row.testId or `{props.testId}--item-{row.id}`,
			})
		end
	end

	return elements
end

local function NavigationRail(navigationRailProps: NavigationRailProps, ref: React.Ref<GuiObject>?)
	local props = withDefaults(navigationRailProps, defaultProps)
	local tokens = useTokens()
	local variantProps = useNavigationRailVariants(tokens, props.isCollapsed)

	local backgroundStyle = tokens.Color.Common.NavigationBar
	local targetWidth = variantProps.container.width
	local widths = variantProps.widths

	local width, isResizing = useEasedProgress(targetWidth)

	-- Rows keep the expanded layout until the width settles, then switch to icons or captions.
	local areItemsCollapsed = props.isCollapsed and not isResizing

	-- Expanded-only content fades in step with the width, so it has fully faded out by the time rows collapse.
	local collapseProgress = React.useMemo(function()
		return width:map(function(value: number)
			return 1 - math.clamp((value - widths.collapsed) / (widths.expanded - widths.collapsed), 0, 1)
		end)
	end, { width, widths } :: { unknown })

	local size = React.useMemo(function()
		return width:map(function(value: number)
			return UDim2.new(0, value, 1, 0)
		end)
	end, { width })

	local pane = props.pane
	local paneOpenProgress, isPaneAnimating = useEasedProgress(if pane ~= nil and pane.isOpen then 1 else 0)
	local paneWidth = variantProps.widths.expanded

	local containerSize = React.useMemo(function()
		return React.joinBindings({ rail = width, pane = paneOpenProgress })
			:map(function(values: { rail: number, pane: number })
				return UDim2.new(0, values.rail + paneWidth * values.pane, 1, 0)
			end)
	end, { width, paneOpenProgress, paneWidth } :: { unknown })

	local panePosition = React.useMemo(function()
		return width:map(function(value: number)
			return UDim2.fromOffset(value, 0)
		end)
	end, { width })

	local itemContext = React.useMemo(
		function()
			return {
				backgroundStyle = backgroundStyle,
				collapseProgress = collapseProgress,
				heldWidth = if isResizing and not props.collapsedLabels then variantProps.items.heldWidth else nil,
				isResizing = isResizing,
				isTargetCollapsed = props.isCollapsed,
				railWidth = width,
			}
		end,
		{
			backgroundStyle,
			collapseProgress,
			isResizing,
			props.collapsedLabels,
			variantProps.items.heldWidth,
			props.isCollapsed,
			width,
		} :: { unknown }
	)

	-- The scrolled column is at least as tall as the viewport, so a scrolled footer still sits at the bottom.
	local viewportHeight, setViewportHeight = React.useBinding(0)

	local onWindowSizeChanged = React.useCallback(function(rbx: ScrollingFrame)
		setViewportHeight(rbx.AbsoluteWindowSize.Y)
	end, {})

	local columnSize = React.useMemo(function()
		return viewportHeight:map(function(value: number)
			return UDim2.new(1, 0, 0, value)
		end)
	end, { viewportHeight })

	-- Header, rows, and footer keep this inset in both layouts. The button width eases inside it, so collapse does not jump the padding.
	-- Captions position a 56px box from the rail edge, so their column does not add a second inset.
	local listTag = if props.collapsedLabels then variantProps.labeledList.tag else variantProps.items.tag

	local footerItemList = props.footerItems
	local footerItemsElement = if footerItemList ~= nil and #footerItemList > 0
		then React.createElement(
			View,
			{
				tag = if props.collapsedLabels
					then variantProps.labeledFooterItems.tag
					else variantProps.footerItems.tag,
				LayoutOrder = 2,
				testId = `{props.testId}--footer-items`,
			},
			renderItems({
				items = footerItemList,
				activeItemId = props.activeItemId,
				isCollapsed = areItemsCollapsed,
				collapsedLabels = props.collapsedLabels,
				onActivated = props.onActivated,
				testId = props.testId,
			})
		)
		else nil

	local header = if props.header ~= nil
		then React.createElement(View, {
			tag = variantProps.header.tag,
			LayoutOrder = 1,
			testId = `{props.testId}--header`,
		}, props.header)
		else nil

	local items = React.createElement(
		View,
		{
			tag = listTag,
			LayoutOrder = 2,
			testId = `{props.testId}--items`,
		},
		renderItems({
			items = props.items,
			activeItemId = props.activeItemId,
			isCollapsed = areItemsCollapsed,
			collapsedLabels = props.collapsedLabels,
			onActivated = props.onActivated,
			testId = props.testId,
		})
	)

	local footer = if props.footer ~= nil or footerItemsElement ~= nil
		then React.createElement(View, {
			tag = variantProps.block.tag,
			LayoutOrder = 3,
			testId = `{props.testId}--footer-block`,
		}, {
			Footer = if props.footer ~= nil
				then React.createElement(View, {
					tag = variantProps.footerItems.tag,
					LayoutOrder = 1,
					testId = `{props.testId}--footer`,
				}, props.footer)
				else nil,
			FooterItems = footerItemsElement,
		})
		else nil

	return React.createElement(
		View,
		withCommonProps(props, {
			tag = variantProps.container.tag,
			backgroundStyle = backgroundStyle,
			Size = if pane ~= nil then containerSize else size,
			selectionGroup = true,
			ref = ref,
		}),
		{
			Content = React.createElement(NavigationRailItemContext.Provider, { value = itemContext }, {
				Content = React.createElement(View, {
					tag = variantProps.content.tag,
					Size = size,
				}, {
					Header = if props.stickyHeader then header else nil,

					Body = React.createElement(ScrollView, {
						tag = variantProps.body.tag,
						LayoutOrder = 2,
						selection = {
							Selectable = false,
						},
						scroll = {
							AutomaticCanvasSize = Enum.AutomaticSize.Y,
							CanvasSize = UDim2.fromScale(1, 0),
							ScrollingDirection = Enum.ScrollingDirection.Y,
							scrollBarVisibility = if props.isCollapsed then Visibility.None else nil,
						},
						onAbsoluteWindowSizeChanged = onWindowSizeChanged,
						testId = `{props.testId}--body`,
					}, {
						Column = React.createElement(View, {
							tag = variantProps.column.tag,
							Size = columnSize,
							testId = `{props.testId}--column`,
						}, {
							Top = React.createElement(View, {
								tag = variantProps.block.tag,
								LayoutOrder = 1,
							}, {
								Header = if not props.stickyHeader then header else nil,
								Items = items,
							}),
							Bottom = if not props.stickyFooter then footer else nil,
						}),
					}),

					Footer = if props.stickyFooter then footer else nil,
				}),
			}),

			Pane = if pane ~= nil
				then React.createElement(Pane, {
					isAnimating = isPaneAnimating,
					openProgress = paneOpenProgress,
					Position = panePosition,
					railTestId = props.testId,
					pane = pane,
					testId = `{props.testId}--pane`,
					width = paneWidth,
				})
				else nil,

			Edge = React.createElement(Divider, {
				orientation = Orientation.Vertical,
				AnchorPoint = variantProps.edge.AnchorPoint,
				Position = variantProps.edge.Position,
				testId = `{props.testId}--edge`,
			}),
		}
	)
end

return React.memo(React.forwardRef(NavigationRail))
