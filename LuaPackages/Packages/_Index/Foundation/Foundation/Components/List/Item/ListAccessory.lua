local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local BuilderIcons = require(Packages.BuilderIcons)
local migrationLookup = BuilderIcons.Migration["uiblox"]

local Icon = require(Foundation.Components.Icon)
local Image = require(Foundation.Components.Image)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local useTokens = require(Foundation.Providers.Style.useTokens)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderIconOrMigrated = iconMigrationUtils.isBuilderOrMigratedIcon
local StateLayerAffordance = require(Packages.Foundation.Enums.StateLayerAffordance)

local AccessoryType = require(Foundation.Enums.AccessoryType)
type ListAccessoryKind = typeof(AccessoryType.Icon) | typeof(AccessoryType.Media) | typeof(AccessoryType.Avatar)

local Avatar = require(Foundation.Components.Avatar)
type AvatarProps = Avatar.AvatarProps

local useListAccessoryVariants = require(script.Parent.useListAccessoryVariants)

local InputSize = require(Foundation.Enums.InputSize)
type InputSize = InputSize.InputSize

type IconAccessoryConfig = Types.IconAccessoryConfig
type AvatarAccessoryConfig = Types.AvatarAccessoryConfig

export type ListAccessory = IconAccessoryConfig | AvatarAccessoryConfig

type Config = string | ListAccessory

export type ListAccessoryProps<Config = Config> = {
	-- Accessory config: a BuilderIcons name, icon config, or avatar config.
	config: Config,
	-- Size of the accessory, cascaded from the list item.
	size: InputSize,
	-- When true, the accessory renders in a disabled appearance.
	isDisabled: boolean?,
	-- Identifier for the accessory instance.
	testId: string,
	-- **Engine**: Order of this accessory among list item siblings.
	LayoutOrder: number?,
}

local function ListAccessory(accessoryProps: ListAccessoryProps)
	local tokens = useTokens()
	local fullConfig: ListAccessory = React.useMemo(function()
		if type(accessoryProps.config) == "string" then
			return {
				iconName = accessoryProps.config,
			} :: ListAccessory
		else
			return accessoryProps.config
		end
	end, { accessoryProps.config })

	local accessoryType: ListAccessoryKind = if fullConfig.type == AccessoryType.Avatar
		then AccessoryType.Avatar
		elseif type(accessoryProps.config) == "string" or isBuilderIconOrMigrated(
			(fullConfig :: IconAccessoryConfig).iconName
		) then AccessoryType.Icon
		else AccessoryType.Media

	local variants = useListAccessoryVariants(tokens, accessoryProps.size, accessoryType)

	local element: React.ReactNode
	if fullConfig.type == AccessoryType.Avatar then
		element = React.createElement(Avatar, {
			userId = (fullConfig :: AvatarAccessoryConfig).userId,
			backplateStyle = tokens.Color.Shift.Shift_200,
			size = accessoryProps.size,
		})
	elseif isBuilderIconOrMigrated(fullConfig.iconName) then
		element = React.createElement(Icon, {
			name = if isMigrated(fullConfig.iconName)
				then migrationLookup[fullConfig.iconName].name
				else fullConfig.iconName,
			variant = if isMigrated(fullConfig.iconName)
				then migrationLookup[fullConfig.iconName].variant
				else fullConfig.iconVariant,
			size = variants.accessory.Size.Y.Offset,
		})
	else
		element = React.createElement(Image, {
			Image = fullConfig.iconName,
			Size = variants.accessory.Size,
			cornerRadius = variants.accessory.cornerRadius,
		})
	end

	return React.createElement(View, {
		Size = variants.container.Size,
		tag = "align-x-center align-y-center",
		stateLayer = {
			affordance = StateLayerAffordance.None,
		},
		isDisabled = accessoryProps.isDisabled,
		LayoutOrder = accessoryProps.LayoutOrder,
		testId = accessoryProps.testId,
	}, element)
end

return React.memo(ListAccessory)
