local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local React = require(Packages.React)

type IconVariant = BuilderIcons.IconVariant

local Constants = require(Foundation.Constants)
local Icon = require(Foundation.Components.Icon)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

local DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)
type DataSliderAccessoryPlacement = DataSliderAccessoryPlacement.DataSliderAccessoryPlacement

local getDataSliderAccessoryForm = require(script.Parent.getDataSliderAccessoryForm)
type DataSliderAccessoryForm = getDataSliderAccessoryForm.DataSliderAccessoryForm
local useDataSliderAccessoryVariants = require(script.Parent.useDataSliderAccessoryVariants)
type DataSliderAccessoryPosition = useDataSliderAccessoryVariants.DataSliderAccessoryPosition

type DataSliderAccessoryProps = {
	text: string?,
	icon: string?,
	iconVariant: IconVariant?,
	form: DataSliderAccessoryForm,
	placement: DataSliderAccessoryPlacement,
	position: DataSliderAccessoryPosition,
	isDisabled: boolean,
	LayoutOrder: number,
	testId: string,
}

-- One of a DataSlider's leading or trailing accessories. It shows its icon in
-- the Icon form or when it has no text, and its text otherwise.
local function DataSliderAccessory(props: DataSliderAccessoryProps)
	local tokens = useTokens()
	local variantProps = useDataSliderAccessoryVariants(tokens, props.placement, props.position)
	local shownIcon = if props.form == "Icon" or props.text == nil then props.icon else nil

	return React.createElement(View, {
		tag = variantProps.container.tag,
		GroupTransparency = if props.isDisabled then Constants.DISABLED_TRANSPARENCY else nil,
		LayoutOrder = props.LayoutOrder,
		testId = props.testId,
	}, {
		Icon = if shownIcon
			then React.createElement(Icon, {
				name = shownIcon,
				variant = props.iconVariant,
				LayoutOrder = 1,
				testId = `{props.testId}--icon`,
			})
			else nil,
		Text = if shownIcon == nil and props.text
			then React.createElement(Text, {
				Text = props.text,
				tag = variantProps.text.tag,
				LayoutOrder = 2,
				testId = `{props.testId}--text`,
			})
			else nil,
	})
end

return DataSliderAccessory
