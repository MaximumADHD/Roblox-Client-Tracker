--[[
	Redesign extensions to StoryTreeUtils (Flags book filtering and Foundation flag markers).
]]
local Main = script.Parent.Parent.Parent.Parent
local Types = require(Main.Src.Types)
local Legacy = require(Main.Src.Util.StoryTreeUtils)

-- The Foundation Flags book is hosted in the sidebar, so it is not a tree row.
local function isFlagsStorybook(item: Types.StoryItem): boolean
	return item.Icon == "Storybook" and item.Name:match("^%s*Flags$") ~= nil
end

-- Same match as the Flags story search: the component name is a substring of a flag key.
local function componentHasFlags(componentName: string, flagKeys: { string }): boolean
	if componentName == "" then
		return false
	end
	local needle = string.lower(componentName)
	for _, key in flagKeys do
		if string.find(string.lower(key), needle, 1, true) then
			return true
		end
	end
	return false
end

-- Subparts share their parent: "Accordion.Item" -> "Accordion".
local function componentName(storyName: string): string
	return storyName:match("^[^%.]+") or storyName
end

-- Folder rows are the component. A compacted single story keeps the folder on Path
-- ("Accordion") while Name is the story ("Accordion.Root").
local function componentLabel(item: Types.StoryItem): string
	local source = item.Name
	if item.Path and item.Path ~= "" then
		source = item.Path:match("^[^/]+") or item.Path
	end
	return componentName(source)
end

local function itemInFoundation(item: Types.StoryItem): boolean
	local moduleScript = item.Script
	if typeof(moduleScript) == "Instance" and moduleScript:FindFirstAncestor("Foundation") ~= nil then
		return true
	end
	local children = item.Children
	if not children then
		return false
	end
	for _, child in children do
		if itemInFoundation(child) then
			return true
		end
	end
	return false
end

-- Component rows are the direct children of a storybook. Nested parts such as
-- Accordion's "Item" folder are not components, even when a flag key contains that word.
local function flaggedComponents(
	items: { Types.StoryItem },
	flagKeys: { string },
	isFoundation: ((Types.StoryItem) -> boolean)?
): { [Types.StoryItem]: boolean }
	local belongs = isFoundation or itemInFoundation
	local result: { [Types.StoryItem]: boolean } = {}
	local function visit(nodes: { Types.StoryItem }, parentIsStorybook: boolean)
		for _, item in nodes do
			if parentIsStorybook and belongs(item) and componentHasFlags(componentLabel(item), flagKeys) then
				result[item] = true
			end
			local children = item.Children
			if children and #children > 0 then
				visit(children, item.Icon == "Storybook")
			end
		end
	end
	visit(items, false)
	return result
end

local function omitFlagsStorybook(items: { Types.StoryItem }): { Types.StoryItem }
	local visible = table.create(#items)
	for _, item in items do
		if not isFlagsStorybook(item) then
			table.insert(visible, item)
		end
	end
	return visible
end

return {
	findFirst = Legacy.findFirst,
	omitFlagsStorybook = omitFlagsStorybook,
	componentName = componentName,
	componentHasFlags = componentHasFlags,
	flaggedComponents = flaggedComponents,
}
