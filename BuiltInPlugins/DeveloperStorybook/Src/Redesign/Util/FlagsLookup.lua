--[[
	Locates a Flags module and the story that edits it.
	A package matches when it has Utility/Flags. Foundation wins when several do.
]]
local Main = script.Parent.Parent.Parent.Parent
local Types = require(Main.Src.Types)
local StoryTreeUtils = require(Main.Src.Redesign.Util.StoryTreeUtils)

local FLAGS_STORY_NAME = "Flags.story"

local function isFlagsModule(moduleScript: Instance): boolean
	local parent = moduleScript.Parent
	return moduleScript.Name == "Flags" and parent ~= nil and parent.Name == "Utility"
end

local function isFlagsStory(moduleScript: Instance): boolean
	return moduleScript.Name == FLAGS_STORY_NAME
end

local function findFlagsStory(stories: { Types.StoryItem }): Types.StoryItem?
	return StoryTreeUtils.findFirst(stories, function(item)
		return item.Script ~= nil and isFlagsStory(item.Script)
	end)
end

local function flagsModuleFrom(moduleScript: Instance): ModuleScript?
	local current: Instance? = moduleScript
	while current ~= nil do
		local utility = current:FindFirstChild("Utility")
		local flags = utility and utility:FindFirstChild("Flags")
		if flags ~= nil and flags:IsA("ModuleScript") then
			return flags
		end
		current = current.Parent
	end
	return nil
end

local function findFlagsModule(stories: { Types.StoryItem }): ModuleScript?
	local function resolve(onlyFoundation: boolean): ModuleScript?
		local story = StoryTreeUtils.findFirst(stories, function(item)
			local moduleScript = item.Script
			if moduleScript == nil then
				return false
			end
			if onlyFoundation and moduleScript:FindFirstAncestor("Foundation") == nil then
				return false
			end
			return flagsModuleFrom(moduleScript) ~= nil
		end)
		if story == nil or story.Script == nil then
			return nil
		end
		return flagsModuleFrom(story.Script)
	end

	return resolve(true) or resolve(false)
end

return {
	isFlagsModule = isFlagsModule,
	isFlagsStory = isFlagsStory,
	findFlagsStory = findFlagsStory,
	findFlagsModule = findFlagsModule,
}
