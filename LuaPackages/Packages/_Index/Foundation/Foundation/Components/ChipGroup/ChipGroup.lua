local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local ChipGroupVariant = require(Foundation.Enums.ChipGroupVariant)
type ChipGroupVariant = ChipGroupVariant.ChipGroupVariant

local ChipSize = require(Foundation.Enums.ChipSize)
type ChipSize = ChipSize.ChipSize

-- We omit ChipSize.Large because it doesn't look great when used in a large
-- group of Chips. We'll consider supporting it in the future if we have
-- compelling use cases
--
-- This is exported so we can access it internally. Do not expose off the public
-- API. We expect consumers to use ChipSize directly.
export type ChipGroupSize = typeof(ChipSize.Small) | typeof(ChipSize.Medium)

local ChipVariant = require(Foundation.Enums.ChipVariant)
type ChipVariant = ChipVariant.ChipVariant

local Accessory = require(Foundation.Components.Chip.Accessory)
type Accessory = Accessory.Accessory

local Chip = require(Foundation.Components.Chip)
local OverflowScrollContainer = require(Foundation.Components.OverflowScrollContainer)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useChipGroupVariants = require(Foundation.Components.ChipGroup.useChipGroupVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

export type ChipGroupItem = {
	-- Label shown on the chip.
	text: string?,
	-- Accessory rendered before the label.
	leading: (string | Accessory)?,
	-- Accessory rendered after the label.
	trailing: (string | Accessory)?,
	-- Called when the chip is activated.
	onActivated: () -> (),
	-- When true, the chip renders in its selected appearance.
	isChecked: boolean?,
	-- Visual style of the chip.
	variant: ChipVariant?,
}

export type ChipGroupProps = {
	-- The chips to render in the group.
	chips: { ChipGroupItem },
	-- Size applied to every Chip in the group. Overrides each Chip's own
	-- `size`.
	size: ChipGroupSize?,
	-- Controls how chips are laid out. Row renders chips in a single
	-- scrollable row with edge scrims. It clips to the group bounds, or to the
	-- nearest clipping ancestor's bounds when there is one. Wrap flows chips
	-- onto multiple rows and clips to the group bounds.
	variant: ChipGroupVariant?,
} & Types.CommonProps

local defaultProps = {
	size = ChipSize.Medium,
	variant = ChipGroupVariant.Row :: ChipGroupVariant,
	testId = "--foundation-chip-group",
}

local function ChipGroup(chipGroupProps: ChipGroupProps, ref: React.Ref<GuiObject>?): React.ReactNode
	local props = withDefaults(chipGroupProps, defaultProps)
	local tokens = useTokens()

	local variant = useChipGroupVariants(tokens, props.variant, props.size)
	local size: ChipSize = props.size
	local chips: { [string]: React.ReactNode } = {}
	for i, chipItem in props.chips do
		chips[`Chip{i}`] = React.createElement(Chip, {
			text = chipItem.text,
			leading = chipItem.leading,
			trailing = chipItem.trailing,
			onActivated = chipItem.onActivated,
			isChecked = chipItem.isChecked,
			variant = chipItem.variant,
			size = size,
			LayoutOrder = i,
			testId = `{props.testId}--chip-{i}`,
		})
	end

	local chipContainer = React.createElement(View, {
		tag = "auto-xy",
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, variant.gap),
			Wraps = variant.isWrapped,
		},
	}, chips)

	if variant.isWrapped then
		return React.createElement(
			View,
			withCommonProps(props, {
				tag = "size-full-0 auto-y",
				ref = ref,
			}),
			{ ChipContainer = chipContainer }
		)
	end

	return React.createElement(
		OverflowScrollContainer,
		withCommonProps(props, {
			size = props.size,
			ref = ref,
		}),
		{ ChipContainer = chipContainer }
	)
end

return React.memo(React.forwardRef(ChipGroup))
