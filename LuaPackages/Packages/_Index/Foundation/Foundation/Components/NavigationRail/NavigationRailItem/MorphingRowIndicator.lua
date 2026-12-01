local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local StatusIndicator = require(Foundation.Components.StatusIndicator)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

type ColorStyle = Types.ColorStyle

export type NavigationRailItemIndicator = {
	-- Count drawn on the icon. Omit for a dot.
	value: number?,
}

local MAX_NOTIFICATION_COUNT = 99

type MorphingRowIndicatorProps = {
	indicator: NavigationRailItemIndicator?,
	mask: ColorStyle?,
	size: StatusIndicatorSize.StatusIndicatorSize?,
	testId: string?,
	transparency: React.Binding<number>,
}

-- Stays a CanvasGroup for its whole life: swapping the host blanks the badge. Padding keeps the mask stroke inside the canvas.
local function MorphingRowIndicator(props: MorphingRowIndicatorProps)
	local tokens = useTokens()
	local value = props.indicator and props.indicator.value

	local badge = if value ~= nil
		then React.createElement(StatusIndicator, {
			value = value,
			max = MAX_NOTIFICATION_COUNT,
			variant = StatusIndicatorVariant.Emphasis,
			size = props.size,
			mask = props.mask,
			testId = props.testId,
		})
		elseif props.indicator ~= nil then React.createElement(StatusIndicator, {
			variant = StatusIndicatorVariant.Emphasis,
			mask = props.mask,
			testId = props.testId,
		})
		else nil

	return if badge ~= nil
		then React.createElement(View, {
			GroupTransparency = props.transparency,
			padding = if props.mask ~= nil then tokens.Stroke.Thicker else nil,
			tag = "auto-xy",
		}, {
			Badge = badge,
		})
		else nil
end

return MorphingRowIndicator
