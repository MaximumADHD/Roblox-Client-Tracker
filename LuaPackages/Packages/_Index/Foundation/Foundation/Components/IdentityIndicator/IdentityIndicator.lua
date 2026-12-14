local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local React = require(Packages.React)

local IdentityIndicatorSize = require(Foundation.Enums.IdentityIndicatorSize)
type IdentityIndicatorSize = IdentityIndicatorSize.IdentityIndicatorSize

local Icon = require(Foundation.Components.Icon)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useIdentityIndicatorVariants = require(script.Parent.useIdentityIndicatorVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local IconName = BuilderIcons.Icon

export type IdentityIndicatorProps = {
	-- Size of the indicators. Match it to the typography of the adjacent text. Defaults to `IdentityIndicatorSize.Medium`.
	size: IdentityIndicatorSize?,
	-- Shows the Trusted indicator for a trusted connection. Defaults to `false`.
	isTrusted: boolean?,
	-- Shows the Verified indicator. Defaults to `false`.
	isVerified: boolean?,
	-- Shows the Plus indicator for a Roblox Plus member. Defaults to `false`.
	isPlus: boolean?,
	-- Shows the Builder indicator for a Roblox builder or admin. Defaults to `false`.
	isBuilder: boolean?,
} & Types.CommonProps

local defaultProps = {
	size = IdentityIndicatorSize.Medium,
	isTrusted = false,
	isVerified = false,
	isPlus = false,
	isBuilder = false,
	testId = "--foundation-identity-indicator",
}

type Indicator = "Trusted" | "Verified" | "Plus" | "Builder"

local INDICATORS: { { key: Indicator, icon: string, testIdSuffix: string } } = {
	{ key = "Trusted", icon = IconName.IndicatorCircleStar, testIdSuffix = "trusted" },
	{ key = "Verified", icon = IconName.IndicatorVerifiedMono, testIdSuffix = "verified" },
	{ key = "Plus", icon = IconName.IndicatorRobloxPlus, testIdSuffix = "plus" },
	{ key = "Builder", icon = IconName.IndicatorTilt, testIdSuffix = "builder" },
}

local function IdentityIndicator(
	identityIndicatorProps: IdentityIndicatorProps,
	ref: React.Ref<GuiObject>?
): React.ReactNode
	local props = withDefaults(identityIndicatorProps, defaultProps)
	local tokens = useTokens()
	local variantProps = useIdentityIndicatorVariants(tokens, props.size)

	local isShown: { [Indicator]: boolean } = {
		Trusted = props.isTrusted == true,
		Verified = props.isVerified == true,
		Plus = props.isPlus == true,
		Builder = props.isBuilder == true,
	}

	local icons: { [string]: React.ReactNode } = {}
	for layoutOrder, indicator in INDICATORS do
		if isShown[indicator.key] then
			icons[indicator.key] = React.createElement(Icon, {
				name = indicator.icon,
				size = variantProps.icon.size,
				style = variantProps.icon.style,
				LayoutOrder = layoutOrder,
				testId = `{props.testId}--{indicator.testIdSuffix}`,
			})
		end
	end

	if next(icons) == nil then
		return nil
	end

	return React.createElement(
		View,
		withCommonProps(props, {
			tag = variantProps.container.tag,
			padding = variantProps.container.padding,
			ref = ref,
		}),
		icons
	)
end

return React.memo(React.forwardRef(IdentityIndicator))
