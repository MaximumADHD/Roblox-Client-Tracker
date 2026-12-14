local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local React = require(Packages.React)

local Divider = require(Foundation.Components.Divider)
local Icon = require(Foundation.Components.Icon)
local Orientation = require(Foundation.Enums.Orientation)
local PaneGroup = require(script.Parent.PaneGroup)
local PaneTypes = require(script.Parent.PaneTypes)
local ScrollView = require(Foundation.Components.ScrollView)
local StableFadeHost = require(script.Parent.Parent.StableFadeHost)
local Text = require(Foundation.Components.Text)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local usePaneVariants = require(script.Parent.usePaneVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

local IconName = BuilderIcons.Icon

type NavigationRailPane = PaneTypes.NavigationRailPane
type NavigationRailPaneItem = PaneTypes.NavigationRailPaneItem

type PaneProps = {
	-- True while `openProgress` is moving. The pane fades through a CanvasGroup only then.
	isAnimating: boolean,
	-- From 0 (closed) to 1 (open).
	openProgress: React.Binding<number>,
	-- Left edge of the pane, at the rail width.
	Position: React.Binding<UDim2>,
	railTestId: string,
	pane: NavigationRailPane,
	testId: string,
	width: number,
}

local function Pane(props: PaneProps)
	local tokens = useTokens()
	-- The pane is not a group, so it does not use the hasHeader variants.
	local variantProps = usePaneVariants(tokens, false)
	local pane = props.pane

	-- Handlers read the latest table, so rows and groups get callbacks that never change identity.
	local latestPane = React.useRef(pane)
	latestPane.current = pane

	local onItemActivated = React.useCallback(function(item: NavigationRailPaneItem)
		if item.onActivated ~= nil then
			item.onActivated()
		elseif latestPane.current.onActivated ~= nil then
			latestPane.current.onActivated(item.id)
		end
	end, {})

	local onExpandedGroupChanged = React.useCallback(function(id: Types.ItemId, isExpanded: boolean)
		latestPane.current.onExpandedGroupChanged(id, isExpanded)
	end, {})

	local activeGroupId: Types.ItemId? = nil
	local hasActiveGroupHeader = false
	if pane.activeItemId ~= nil then
		for _, group in pane.groups do
			for _, item in group.items do
				if item.id == pane.activeItemId then
					activeGroupId = group.id
					hasActiveGroupHeader = group.text ~= nil
					break
				end
			end
			if activeGroupId ~= nil then
				break
			end
		end
	end

	-- Selecting a row inside a closed group asks the consumer to open it, so the selection is not hidden.
	React.useEffect(function()
		if activeGroupId == nil or not hasActiveGroupHeader then
			return
		end
		local current = latestPane.current
		if current.expandedGroups[activeGroupId] ~= true then
			current.onExpandedGroupChanged(activeGroupId, true)
		end
	end, { activeGroupId, hasActiveGroupHeader, pane.activeItemId } :: { unknown })

	local transparency = React.useMemo(function()
		return props.openProgress:map(function(progress: number)
			return 1 - progress
		end)
	end, { props.openProgress })

	local groupElements: { [string]: React.ReactNode } = {}
	for index, group in pane.groups do
		groupElements[tostring(group.id)] = React.createElement(PaneGroup, {
			activeItemId = if group.id == activeGroupId then pane.activeItemId else nil,
			group = group,
			hasPaneAction = pane.onActivated ~= nil,
			isExpanded = pane.expandedGroups[group.id] == true,
			LayoutOrder = index,
			onItemActivated = onItemActivated,
			onToggled = onExpandedGroupChanged,
			railTestId = props.railTestId,
			testId = `{props.testId}--group-{group.id}`,
		})
	end

	return React.createElement(View, {
		Position = props.Position,
		Size = UDim2.new(0, props.width, 1, 0),
		testId = props.testId,
		Visible = pane.isOpen or props.isAnimating,
	}, {
		Separator = React.createElement(Divider, {
			orientation = Orientation.Vertical,
			testId = `{props.testId}--separator`,
			ZIndex = variantProps.separator.ZIndex,
		}),
		FadingContent = React.createElement(StableFadeHost, {
			contentSize = Enum.AutomaticSize.None,
			isFading = props.isAnimating,
			tag = variantProps.fadingContent.tag,
			transparency = transparency,
		}, {
			Content = React.createElement(View, {
				tag = variantProps.content.tag,
			}, {
				Header = React.createElement(View, {
					LayoutOrder = 1,
					tag = variantProps.header.tag,
					testId = `{props.testId}--header`,
				}, {
					Content = React.createElement(View, {
						tag = variantProps.headerContent.tag,
					}, {
						Back = React.createElement(View, {
							onActivated = function()
								latestPane.current.onClose()
							end,
							tag = variantProps.backRow.tag,
							testId = `{props.testId}--back`,
						}, {
							Leading = React.createElement(View, {
								LayoutOrder = 1,
								tag = variantProps.backLeading.tag,
							}, {
								Icon = React.createElement(Icon, {
									LayoutOrder = 1,
									name = IconName.ChevronLargeLeft,
								}),
							}),
							Text = React.createElement(Text, {
								LayoutOrder = 2,
								tag = variantProps.backText.tag,
								testId = `{props.testId}--label`,
								Text = pane.text,
							}),
						}),
					}),
					HeaderDivider = React.createElement(View, {
						tag = variantProps.headerDivider.tag,
					}, {
						Line = React.createElement(Divider, {}),
					}),
				}),
				Body = React.createElement(ScrollView, {
					LayoutOrder = 2,
					scroll = {
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.fromScale(1, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y,
					},
					selection = {
						Selectable = false,
					},
					tag = variantProps.body.tag,
					testId = `{props.testId}--body`,
				}, {
					List = React.createElement(View, {
						tag = variantProps.list.tag,
					}, groupElements),
				}),
			}),
		}),
	})
end

return React.memo(Pane)
