local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local BuilderIcons = require(Packages.BuilderIcons)
local React = require(Packages.React)

local AccessoryType = require(Foundation.Enums.AccessoryType)
local Avatar = require(Foundation.Components.Avatar)
local AvatarSize = require(Foundation.Enums.AvatarSize)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local Icon = require(Foundation.Components.Icon)
local IconSize = require(Foundation.Enums.IconSize)
local Image = require(Foundation.Components.Image)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local Types = require(Foundation.Components.Types)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)

local IconVariant = BuilderIcons.IconVariant

type IconSize = IconSize.IconSize

export type NavigationRailItemIcon = string | {
	-- BuilderIcons name.
	name: string,
	-- Discriminator left nil so this config is a BuilderIcons icon.
	type: nil,
	-- BuilderIcons weight. Defaults to filled while selected and regular otherwise.
	variant: BuilderIcons.IconVariant?,
} | {
	-- Asset id or Foundation image key, drawn at the icon size.
	image: string,
	-- Selects an image for the leading slot.
	type: "Image",
} | Types.AvatarAccessoryConfig

type NavigationRailItemIconProps = {
	icon: NavigationRailItemIcon,
	isActive: boolean,
	size: IconSize,
	style: Types.ColorStyle,
	testId: string,
}

local ICON_PRESENTATION = { isIconSize = true, colorNamespace = ColorNamespace.Color }

local function NavigationRailItemIcon(props: NavigationRailItemIconProps): React.ReactNode
	local icon = props.icon
	local name: string?, variant: BuilderIcons.IconVariant? = nil, nil
	if typeof(icon) == "table" then
		if icon.type == "Image" then
			return React.createElement(Image, {
				Image = icon.image,
				ScaleType = Enum.ScaleType.Crop,
				tag = "size-600-600 radius-small",
				testId = props.testId,
			})
		elseif icon.type == AccessoryType.Avatar then
			return React.createElement(PresentationContext.Provider, {
				value = ICON_PRESENTATION,
			}, {
				Avatar = React.createElement(Avatar, {
					userId = icon.userId,
					size = AvatarSize.Large,
					testId = props.testId,
				}),
			})
		else
			name = icon.name
			variant = icon.variant
		end
	elseif typeof(icon) == "string" then
		name = icon
	end
	if name == nil then
		return nil
	end
	return React.createElement(Icon, {
		name = name,
		variant = variant
			or if props.isActive and iconMigrationUtils.isBuilderOrMigratedIcon(name) then IconVariant.Filled else nil,
		size = props.size,
		style = props.style,
		testId = props.testId,
	})
end

return NavigationRailItemIcon
