local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Constants = require(Foundation.Constants)
local Popover = require(Foundation.Components.Popover)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local Text = require(Foundation.Components.Text)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local usePlugin = require(Foundation.Providers.Plugin.usePlugin)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)

type NavigationRailTooltipProps = {
	anchorRef: { current: GuiObject? },
	isHovered: boolean,
	-- The row text is not already on screen, so hover may open the panel. The panel stays mounted either way.
	noLabel: boolean,
	testId: string,
	title: string,
}

-- Tooltip anchors by wrapping its children. The row is already mounted, so this panel points Popover.Anchor at that row's ref instead of taking the row as a child.
local function NavigationRailTooltipPanel(props: NavigationRailTooltipProps): React.Node
	local tokens = useTokens()
	local isOpen, setIsOpen = React.useState(false)

	React.useEffect(function()
		setIsOpen(props.isHovered and props.noLabel)
	end, { props.isHovered, props.noLabel } :: { unknown })

	local tooltipMaxWidth = useScaledValue(Constants.TOOLTIP_MAX_WIDTH)
	local side = React.useMemo(function()
		return {
			position = PopoverSide.Right,
			offset = tokens.Size.Size_200,
		}
	end, { tokens })

	return React.createElement(Popover.Root, {
		isOpen = isOpen and props.noLabel,
		testId = props.testId,
	}, {
		Anchor = React.createElement(Popover.Anchor, {
			-- Refs are invariant, so a GuiObject ref needs widening to the anchor ref Popover accepts.
			anchorRef = (props.anchorRef :: any) :: React.Ref<Types.PopoverAnchor>,
		}),
		Content = React.createElement(
			Popover.Content,
			{
				side = side,
				radius = Radius.Small,
				backgroundStyle = tokens.Inverse.Surface.Surface_0,
				selectionGroup = false,
			},
			React.createElement(View, {
				tag = "col gap-xsmall auto-xy",
				padding = {
					top = UDim.new(0, tokens.Size.Size_100),
					bottom = UDim.new(0, tokens.Size.Size_150),
					left = UDim.new(0, tokens.Size.Size_150),
					right = UDim.new(0, tokens.Size.Size_150),
				},
				sizeConstraint = {
					MaxSize = Vector2.new(tooltipMaxWidth, math.huge),
				},
			}, {
				Title = React.createElement(Text, {
					LayoutOrder = 1,
					Text = props.title,
					tag = "shrink auto-xy text-body-small text-truncate-end content-inverse-emphasis",
					testId = `{props.testId}--title`,
				}),
			})
		),
	})
end

local function NavigationRailTooltip(props: NavigationRailTooltipProps): React.Node
	local _plugin, isPluginElevated = usePlugin()
	-- The Studio panel popover breaks when a hover tooltip opens and closes immediately.
	if isPluginSecurity() and isPluginElevated then
		return nil
	end

	return React.createElement(NavigationRailTooltipPanel, props)
end

return NavigationRailTooltip
