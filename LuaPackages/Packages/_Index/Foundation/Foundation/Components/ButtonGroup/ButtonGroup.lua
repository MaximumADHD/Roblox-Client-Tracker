local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local React = require(Packages.React)

local Button = require(Foundation.Components.Button)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local IconButton = require(Foundation.Components.IconButton)
local InputSize = require(Foundation.Enums.InputSize)
local Orientation = require(Foundation.Enums.Orientation)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local devAssert = require(Foundation.Utility.devAssert)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

type ButtonVariant = ButtonVariant.SupportedButtonVariant
type FillBehavior = FillBehavior.FillBehavior
type InputSize = InputSize.InputSize

type IconButtonVariant =
	typeof(ButtonVariant.Standard)
	| typeof(ButtonVariant.Emphasis)
	| typeof(ButtonVariant.SoftEmphasis)
	| typeof(ButtonVariant.Utility)
	| typeof(ButtonVariant.Alert)

type IconName = string | {
	name: string,
	variant: BuilderIcons.IconVariant?,
}

-- InputSize.Large is not supported by ButtonGroup.
export type ButtonGroupSize = typeof(InputSize.XSmall) | typeof(InputSize.Small) | typeof(InputSize.Medium)
type Orientation = Orientation.Orientation

export type ButtonGroupItem = {
	-- Item type. Omit or use `Button` to render a Button.
	kind: "Button" | "IconButton"?,
	-- Called when the group item is activated.
	onActivated: () -> (),
	-- Label shown on the button. Omit for an icon-only button.
	text: string?,
	-- BuilderIcons name or icon config. Button items use string names.
	icon: IconName?,
	-- Visual style of the group item.
	variant: ButtonVariant?,
	-- When true, the item does not accept input.
	isDisabled: boolean?,
	-- When true, shows a spinner and blocks activation on Button items.
	isLoading: boolean?,
	-- When true, the IconButton uses a circular hit target.
	isCircular: boolean?,
	-- Delay in seconds before the item is enabled.
	inputDelay: number?,
	-- Forwarded to the rendered instance.
	ref: React.Ref<GuiObject>?,
	-- Identifier for this item. Defaults from the group testId plus index.
	testId: string?,
}

export type ButtonGroupProps = {
	-- Ordered items to render in the group.
	buttons: { ButtonGroupItem },
	-- Maximum number of buttons accepted by the group.
	maxButtonCount: number?,
	-- Horizontal = side-by-side row (default).
	-- Vertical   = stacked column, buttons always fill full width.
	orientation: Orientation?,
	-- Only applies to Horizontal orientation. Vertical always forces fill.
	fillBehavior: FillBehavior?,
	-- Applies to all buttons in the group; individual items cannot override this.
	size: ButtonGroupSize?,
} & Types.CommonProps

local defaultProps = {
	maxButtonCount = 3,
	orientation = Orientation.Horizontal,
	size = InputSize.Medium,
	testId = "--foundation-button-group",
}

local iconButtonVariants: { [ButtonVariant]: IconButtonVariant } = {
	[ButtonVariant.Standard] = ButtonVariant.Standard,
	[ButtonVariant.Emphasis] = ButtonVariant.Emphasis,
	[ButtonVariant.SoftEmphasis] = ButtonVariant.SoftEmphasis,
	[ButtonVariant.Utility] = ButtonVariant.Utility,
	[ButtonVariant.Alert] = ButtonVariant.Alert,
}

local function ButtonGroup(buttonGroupProps: ButtonGroupProps, ref: React.Ref<GuiObject>?)
	local props = withDefaults(buttonGroupProps, defaultProps)

	devAssert(
		#props.buttons <= props.maxButtonCount,
		`ButtonGroup: a maximum of {props.maxButtonCount} buttons is supported, got {#props.buttons}.`
	)

	local isVertical = props.orientation :: Orientation == Orientation.Vertical
	local isFill = isVertical or props.fillBehavior == FillBehavior.Fill

	-- Horizontal fill: fillBehavior=Fill lets UIFlexItem distribute row space.
	-- Vertical fill: flex-x-fill on the container stretches children without
	-- touching their Size or AutomaticSize.
	local buttonFillBehavior: FillBehavior? = if not isVertical and isFill then FillBehavior.Fill else nil
	local buttons: { [string]: React.ReactNode } = {}

	for i, buttonItem in props.buttons do
		local itemType = buttonItem.kind or "Button"
		local itemKey = `{i}-{buttonItem.text}`

		if itemType == "IconButton" then
			devAssert(buttonItem.icon ~= nil, `ButtonGroup: icon is required for IconButton items (index {i}).`)
			buttons[itemKey] = React.createElement(IconButton, {
				icon = buttonItem.icon :: IconName,
				onActivated = buttonItem.onActivated,
				variant = if buttonItem.variant then iconButtonVariants[buttonItem.variant] else nil,
				isDisabled = buttonItem.isDisabled,
				isCircular = buttonItem.isCircular,
				inputDelay = buttonItem.inputDelay,
				ref = buttonItem.ref,
				-- Group always controls this.
				size = props.size,
				LayoutOrder = i,
				testId = buttonItem.testId or `{props.testId}--button-{i}`,
			})
		else
			buttons[itemKey] = React.createElement(Button, {
				text = buttonItem.text,
				onActivated = buttonItem.onActivated,
				variant = buttonItem.variant,
				isDisabled = buttonItem.isDisabled,
				isLoading = buttonItem.isLoading,
				icon = if typeof(buttonItem.icon) == "string" then buttonItem.icon else nil,
				inputDelay = buttonItem.inputDelay,
				ref = buttonItem.ref,
				-- Group always controls these.
				size = props.size,
				fillBehavior = buttonFillBehavior,
				LayoutOrder = i,
				testId = buttonItem.testId or `{props.testId}--button-{i}`,
			})
		end
	end

	return React.createElement(
		View,
		withCommonProps(props, {
			tag = {
				["gap-small"] = true,
				["col flex-x-fill"] = isVertical,
				-- Fill uses UIFlexItem to distribute space — no wrap, or each button
				-- (Size.X.Scale=1) would occupy its own line and look vertical.
				["row"] = not isVertical and isFill,
				["row wrap"] = not isVertical and not isFill,
				["size-full-0 auto-y"] = isFill,
				["auto-xy"] = not isFill,
			},
			ref = ref,
		}),
		buttons
	)
end

return React.memo(React.forwardRef(ButtonGroup))
