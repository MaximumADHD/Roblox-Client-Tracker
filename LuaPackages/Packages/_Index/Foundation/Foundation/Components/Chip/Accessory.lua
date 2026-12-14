local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local BuilderIcons = require(Packages.BuilderIcons)
local migrationLookup = BuilderIcons.Migration["uiblox"]
type IconVariant = BuilderIcons.IconVariant

local Icon = require(Foundation.Components.Icon)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local useCumulativeBackground = require(Foundation.Utility.useCumulativeBackground)
local useTokens = require(Foundation.Providers.Style.useTokens)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderIconOrMigrated = iconMigrationUtils.isBuilderOrMigratedIcon
local AvatarGroup = require(Foundation.Components.AvatarGroup)
type AvatarGroupItem = AvatarGroup.AvatarGroupItem
type AvatarGroupProps = AvatarGroup.AvatarGroupProps
local AvatarGroupType = require(Foundation.Enums.AvatarGroupType)
type AvatarGroupType = AvatarGroupType.AvatarGroupType
local useBackgroundStyle = require(Foundation.Providers.Style.BackgroundStyleContext).useBackgroundStyle

local Types = require(Foundation.Components.Types)

local useAccessoryVariants = require(script.Parent.useAccessoryVariants)

local ChipSize = require(Foundation.Enums.ChipSize)
type ChipSize = ChipSize.ChipSize
local ReactionName = require(Foundation.Enums.ReactionName)
type ReactionName = ReactionName.ReactionName

local MAX_REACTIONS = 3

local REACTION_IMAGES: { [ReactionName]: string } = {
	[ReactionName.Heart :: ReactionName] = "reactions/heart",
	[ReactionName.Fire] = "reactions/fire",
	[ReactionName.LaughJoy] = "reactions/laughJoy",
	[ReactionName.Skull] = "reactions/skull",
	[ReactionName.Wow] = "reactions/wow",
	[ReactionName.Crying] = "reactions/crying",
	[ReactionName.ThumbsUp] = "reactions/thumbsUp",
}

type IconConfig = {
	iconName: string,
	iconVariant: IconVariant?,
	isCircular: boolean?,
	onActivated: (() -> ())?,
	type: nil,
}

export type AvatarGroupConfig = {
	type: "AvatarGroup",
	-- Only subset of the properties is allowed explicitly, the rest come from the Chip
	props: {
		avatars: { { userId: number } | number },
		type: AvatarGroupType?,
		max: number?,
	},
	onActivated: nil,
	isCircular: nil,
}

export type ReactionGroupConfig = {
	type: "ReactionGroup",
	-- Reaction emoji drawn in a row, such as the most-used reactions on a message. Each is drawn as a square at
	-- this chip size's standard icon size. Unlike an icon, a reaction keeps its own colors instead of taking the
	-- chip's content color, which changes with the theme and when the chip is checked. Only the first three are
	-- drawn, and the rest are dropped without an overflow count.
	reactions: { ReactionName },
	onActivated: nil,
	isCircular: nil,
}

export type Accessory = IconConfig | AvatarGroupConfig | ReactionGroupConfig

type Config = string | Accessory

type AccessoryProps<Config = Config> = {
	isLeading: boolean,
	config: Config,
	size: ChipSize,
	contentStyle: any,
	chipBackgroundStyle: Types.ColorStyle,
	isDisabled: boolean?,
	isIconOnly: boolean?,
	testId: string,
}

local function AvatarGroupWrapper(props: AccessoryProps<AvatarGroupConfig>)
	local backgroundStyle = useBackgroundStyle()
	local avatarGroupProps = (table.clone(props.config.props) :: unknown) :: AvatarGroupProps
	avatarGroupProps.size = props.size
	avatarGroupProps.backplateStyle = useCumulativeBackground(backgroundStyle, props.chipBackgroundStyle)
	return React.createElement(AvatarGroup, avatarGroupProps)
end

local function Accessory(accessoryProps: AccessoryProps)
	local tokens = useTokens()
	local fullConfig: Accessory = React.useMemo(function()
		if type(accessoryProps.config) == "string" then
			return {
				iconName = accessoryProps.config,
				isCircular = false :: boolean?,
			} :: Accessory
		else
			return accessoryProps.config
		end
	end, { accessoryProps.config })

	local variants = useAccessoryVariants(
		tokens,
		accessoryProps.size,
		accessoryProps.isLeading,
		fullConfig.type == "AvatarGroup",
		accessoryProps.isIconOnly
	)

	local element: React.ReactNode
	if fullConfig.type == "AvatarGroup" then
		element = React.createElement(AvatarGroupWrapper, accessoryProps :: AccessoryProps<AvatarGroupConfig>)
	elseif fullConfig.type == "ReactionGroup" then
		local reactions: { React.ReactNode } = {}
		for index = 1, math.min(#fullConfig.reactions, MAX_REACTIONS) do
			reactions[index] = React.createElement(Image, {
				key = index,
				Image = REACTION_IMAGES[fullConfig.reactions[index]],
				Size = variants.accessory.Size,
				LayoutOrder = index,
				testId = `{accessoryProps.testId}--reaction-{index}`,
			})
		end
		element = React.createElement(View, {
			tag = "row align-y-center auto-xy",
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = variants.reactions.gap,
				SortOrder = Enum.SortOrder.LayoutOrder,
			},
			testId = `{accessoryProps.testId}--reaction-group`,
		}, reactions)
	elseif isBuilderIconOrMigrated(fullConfig.iconName) then
		element = React.createElement(Icon, {
			name = if isMigrated(fullConfig.iconName)
				then migrationLookup[fullConfig.iconName].name
				else fullConfig.iconName,
			variant = if isMigrated(fullConfig.iconName)
				then migrationLookup[fullConfig.iconName].variant
				else fullConfig.iconVariant,
			size = variants.accessory.Size.Y.Offset,
			style = accessoryProps.contentStyle,
		})
	else
		element = React.createElement(Image, {
			Image = fullConfig.iconName,
			Size = variants.accessory.Size,
			imageStyle = accessoryProps.contentStyle,
		})
	end

	return React.createElement(View, {
		tag = "auto-xy",
		padding = variants.accessory.padding,
		onActivated = fullConfig.onActivated,
		-- No transparency is needed here when disabled, it's handled by the Chip.
		isDisabled = accessoryProps.isDisabled,
		LayoutOrder = if accessoryProps.isLeading then 1 else 3,
		testId = accessoryProps.testId,
	}, element)
end

return React.memo(Accessory)
