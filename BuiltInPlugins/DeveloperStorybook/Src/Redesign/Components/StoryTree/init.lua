--[[
	Display a list of available targets
]]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SelectComponent = ReplicatedStorage:FindFirstChild("SelectComponent")

local main = script.Parent.Parent.Parent.Parent
local RoactRodux = require(main.Packages.RoactRodux)
local React = require(main.Packages.React)
local ReactUtils = require(main.Packages.ReactUtils)
local useEventConnection = ReactUtils.useEventConnection

local Framework = require(main.Packages.Framework)

local UI = Framework.UI
local TreeView = UI.TreeView

local Foundation = require(main.Packages.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Tooltip = Foundation.Tooltip
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

local TestLoader = require(main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader

local Actions = main.Src.Actions
local SelectStory = require(Actions.SelectStory)
local ToggleStory = require(Actions.ToggleStory)

local StoryTreeUtils = require(main.Src.Redesign.Util.StoryTreeUtils)
local FlagsLookup = require(main.Src.Redesign.Util.FlagsLookup)

local useEasedBinding = require(main.Src.Redesign.Util.useEasedBinding)

local ITEM_ICONS = {
	Folder = "folder",
	Story = "page",
}

local function ExpandingChevron(props: { expanded: boolean })
	local rotation = useEasedBinding(if props.expanded then 90 else 0)
	return React.createElement(View, {
		tag = "size-full",
	}, {
		Icon = React.createElement(Icon, {
			name = "chevron-small-right",
			size = IconSize.Small,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Rotation = rotation,
		}),
	})
end

-- Read Flags only from ModuleLoader's cache. Loading during render would run Flags.lua
-- outside the storybook before hook, and a failed load would repeat on every StoryTree
-- render. ModuleLoader:load also copies the module, which blanks the open story, and a
-- builtin plugin cannot require place modules.
local cachedFlagsModule: ModuleScript? = nil
local cachedFlagsValue: any = nil
local cachedFlagKeys: { string } = {}
local NO_FLAG_KEYS: { string } = {}

local function getFlagKeys(stories): { string }
	local flagsModule = FlagsLookup.findFlagsModule(stories)
	if flagsModule == nil then
		return NO_FLAG_KEYS
	end
	local flags = ModuleLoader.cache[flagsModule]
	-- Remember a miss so a failed or not-yet-loaded module is not retried every render.
	-- A later cache fill is a different value, so the keys are picked up then.
	if flagsModule == cachedFlagsModule and flags == cachedFlagsValue then
		return cachedFlagKeys
	end
	cachedFlagsModule = flagsModule
	cachedFlagsValue = flags
	if typeof(flags) ~= "table" then
		cachedFlagKeys = {}
		return cachedFlagKeys
	end
	local keys = {}
	for key in flags do
		if typeof(key) == "string" then
			table.insert(keys, key)
		end
	end
	cachedFlagKeys = keys
	return cachedFlagKeys
end

local function StoryTreeRow(props)
	local tokens = useTokens()
	local step = tokens.Size.Size_400
	local hasChildren = #props.Children > 0
	local iconName = ITEM_ICONS[props.Item.Icon]
	return React.createElement(View, {
		Position = props.Position,
		Size = props.Size,
		padding = { left = UDim.new(0, props.Depth * step) },
		onActivated = function()
			props.OnPress(props)
		end,
		tag = {
			["row items-center gap-xsmall radius-small"] = true,
			["bg-shift-300"] = props.Selected == true,
		},
	}, {
		Toggle = React.createElement(View, {
			LayoutOrder = 1,
			Size = UDim2.fromOffset(step, step),
			onActivated = if hasChildren
				then function()
					props.OnToggle(props)
				end
				else nil,
			tag = "row align-x-center align-y-center",
		}, {
			Chevron = if hasChildren
				then React.createElement(ExpandingChevron, {
					expanded = props.Expanded,
				})
				else nil,
		}),
		ItemIcon = if iconName
			then React.createElement(Icon, {
				LayoutOrder = 2,
				name = iconName,
				size = IconSize.Small,
			})
			else nil,
		Label = React.createElement(Text, {
			LayoutOrder = 3,
			Text = props.Item.Name,
			tag = "size-0-full auto-x text-body-small text-align-x-left",
		}),
		Flag = if props.FlaggedItems ~= nil and props.FlaggedItems[props.Item] == true
			then React.createElement(Tooltip, {
				LayoutOrder = 4,
				title = "Has flags.",
			}, {
				Icon = React.createElement(Icon, {
					name = "flag",
					size = IconSize.Small,
					style = tokens.Color.System.Alert,
					testId = "story-tree--flag-" .. props.Item.Name,
				}),
			})
			else nil,
	})
end

local function getChildren(item)
	return StoryTreeUtils.omitFlagsStorybook(item:GetChildren())
end

local function getItemKey(item, index: number)
	return item.Name .. "#" .. tostring(index)
end

local function findComponent(root, componentName)
	for _, child in root.Children do
		if child.Name == componentName then
			return child
		end
		local result = findComponent(child, componentName)
		if result then
			return result
		end
	end
	return nil
end

-- TreeView is pure and joins RowProps into every row.
local function StoryTree(props)
	local stories = props.Stories
	local selectStory = props.selectStory
	local toggleStory = props.toggleStory

	local onSelectionChange = React.useCallback(function(selection)
		for story, _ in pairs(selection) do
			selectStory(story)
			-- Only select first story
			return
		end
	end, { selectStory })

	local onExpansionChange = React.useCallback(function(expansion)
		toggleStory(expansion)
	end, { toggleStory })

	local flagKeys = getFlagKeys(stories)
	local rowProps = React.useMemo(function()
		return {
			FlaggedItems = StoryTreeUtils.flaggedComponents(stories, flagKeys),
		}
	end, { stories, flagKeys })

	useEventConnection(
		if SelectComponent then SelectComponent.OnClientEvent else nil,
		function(storybookName, componentName)
			for _, story in ipairs(stories) do
				if story.Name == storybookName then
					local component = findComponent(story, componentName)
					if component ~= nil then
						selectStory(component)
					end
				end
			end
		end,
		{ stories, selectStory }
	)

	return React.createElement(TreeView, {
		RowComponent = StoryTreeRow,
		RowProps = rowProps,
		RootItems = stories,
		GetChildren = getChildren,
		GetItemKey = getItemKey,
		OnSelectionChange = onSelectionChange,
		OnExpansionChange = onExpansionChange,
		Selection = props.Selection,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Expansion = props.Expansion,
		-- Override builtin styles
		[React.Tag] = "",
	})
end

-- connect re-renders whenever a mapped value is a new table, and TreeView recomputes
-- its rows for a new RootItems or Selection.
local ConnectedStoryTree = RoactRodux.connect(function()
	local sourceStories = nil
	local stories = {}
	local selectedStory = nil
	local selection = {}
	return function(state)
		local searching = #state.Stories.searchFilter > 0
		local nextSourceStories = if searching then state.Stories.searchStories else state.Stories.stories
		if nextSourceStories ~= sourceStories then
			sourceStories = nextSourceStories
			stories = StoryTreeUtils.omitFlagsStorybook(nextSourceStories)
		end
		if state.Stories.selectedStory ~= selectedStory then
			selectedStory = state.Stories.selectedStory
			selection = if selectedStory then { [selectedStory] = true } else {}
		end
		return {
			Stories = stories,
			Selection = selection,
			Expansion = searching and state.Stories.expandedSearchStories or state.Stories.expandedStories,
		}
	end
end, function(dispatch)
	return {
		selectStory = function(story)
			dispatch(SelectStory(story))
		end,
		toggleStory = function(change)
			dispatch(ToggleStory(change))
		end,
	}
end)(StoryTree)

-- Row is rendered by TreeView, which does not mount rows in a zero-size test host.
ConnectedStoryTree.Row = StoryTreeRow

return ConnectedStoryTree
