local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local React = require(Packages.React)

local Icon = require(Foundation.Components.Icon)
local PaneItem = require(script.Parent.PaneItem)
local PaneTypes = require(script.Parent.PaneTypes)
local Text = require(Foundation.Components.Text)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useEasedProgress = require(script.Parent.useEasedProgress)
local usePaneVariants = require(script.Parent.usePaneVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

local IconName = BuilderIcons.Icon

type NavigationRailPaneGroup = PaneTypes.NavigationRailPaneGroup
type NavigationRailPaneItem = PaneTypes.NavigationRailPaneItem

type PaneGroupProps = {
	-- Only set when one of this group's rows is selected, so other groups skip the render.
	activeItemId: Types.ItemId?,
	group: NavigationRailPaneGroup,
	-- True when the pane has `onActivated`. A row is selectable when this is set or the row has its own callback.
	hasPaneAction: boolean,
	isExpanded: boolean,
	LayoutOrder: number,
	-- Stable across renders.
	onItemActivated: (item: NavigationRailPaneItem) -> (),
	-- Stable across renders.
	onToggled: (id: Types.ItemId, isExpanded: boolean) -> (),
	railTestId: string,
	testId: string,
}

local function PaneGroup(props: PaneGroupProps)
	local tokens = useTokens()
	local group = props.group
	local hasHeader = group.text ~= nil
	local variantProps = usePaneVariants(tokens, hasHeader)
	local isExpanded = props.isExpanded or not hasHeader

	local openProgress, isAnimating = useEasedProgress(if isExpanded then 1 else 0)
	local contentHeight, setContentHeight = React.useBinding(0)
	local layoutScale, setLayoutScale = React.useBinding(1)
	-- AbsoluteSize includes a UIScale on the pane or its ancestors. The header is a fixed layout
	-- height, so its ratio to the absolute height is that scale.
	local headerLayoutHeight = tokens.Size.Size_1000
	local onHeaderSizeChanged = React.useCallback(function(rbx: GuiObject)
		local absoluteHeight = rbx.AbsoluteSize.Y
		if absoluteHeight > 0 then
			setLayoutScale(absoluteHeight / headerLayoutHeight)
		end
	end, { headerLayoutHeight })

	local bodySize = React.useMemo(function()
		return React.joinBindings({ height = contentHeight, progress = openProgress, scale = layoutScale })
			:map(function(values: { height: number, progress: number, scale: number })
				local scale = if values.scale > 0 then values.scale else 1
				return UDim2.new(1, 0, 0, values.height / scale * values.progress)
			end)
	end, { contentHeight, openProgress, layoutScale } :: { unknown })

	local chevronRotation = React.useMemo(function()
		return openProgress:map(function(progress: number)
			return -180 * progress
		end)
	end, { openProgress })

	local rows: { [string]: React.ReactNode } = {}
	for index, item in group.items do
		rows[tostring(item.id)] = React.createElement(PaneItem, {
			depth = item.depth or if hasHeader then 1 else 0,
			isActive = item.id == props.activeItemId,
			item = item,
			LayoutOrder = index,
			onActivated = if item.onActivated ~= nil or props.hasPaneAction then props.onItemActivated else nil,
			testId = item.testId or `{props.railTestId}--pane-item-{item.id}`,
		})
	end

	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		tag = variantProps.group.tag,
		testId = props.testId,
	}, {
		Header = if hasHeader
			then React.createElement(View, {
				LayoutOrder = 1,
				onActivated = function()
					props.onToggled(group.id, not props.isExpanded)
				end,
				onAbsoluteSizeChanged = onHeaderSizeChanged,
				tag = variantProps.groupHeader.tag,
				testId = `{props.testId}--header`,
			}, {
				Text = React.createElement(Text, {
					LayoutOrder = 1,
					tag = variantProps.groupHeaderText.tag,
					testId = `{props.testId}--text`,
					Text = group.text,
				}),
				Chevron = React.createElement(Icon, {
					LayoutOrder = 2,
					name = IconName.ChevronLargeDown,
					Rotation = chevronRotation,
					testId = `{props.testId}--chevron`,
				}),
			})
			else nil,
		-- Stays mounted while closed, so reopening does not rebuild the rows.
		Items = React.createElement(View, {
			LayoutOrder = 2,
			Size = if hasHeader then bodySize else nil,
			tag = variantProps.groupItems.tag,
			testId = `{props.testId}--items`,
			Visible = isExpanded or isAnimating,
		}, {
			Rows = React.createElement(View, {
				onAbsoluteSizeChanged = if hasHeader
					then function(rbx: GuiObject)
						setContentHeight(rbx.AbsoluteSize.Y)
					end
					else nil,
				tag = variantProps.groupRows.tag,
				testId = `{props.testId}--rows`,
			}, rows),
		}),
	})
end

return React.memo(PaneGroup)
