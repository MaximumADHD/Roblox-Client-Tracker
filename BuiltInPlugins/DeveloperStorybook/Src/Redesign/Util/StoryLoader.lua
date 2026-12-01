--[[
	Loads a story module through its storybook and builds its definition.
]]
local Main = script.Parent.Parent.Parent.Parent
local Types = require(Main.Src.Types)
local ReactIs = require(Main.Packages.ReactIs)
local Dash = require(Main.Packages.Dash)

local assign = Dash.assign
local join = Dash.join
local map = Dash.map

local makeInstanceHost = require(Main.Src.Components.InstanceHost)

local TestLoader = require(Main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader

local function getRoactComponent(input: Types.Story, roact: Types.Roact): Types.RoactComponent?
	local isInstance = typeof(input) == "Instance"
	local isRoactElement = ReactIs.isElement(input) or ReactIs.isFragment(input)
	local isRoactComponent = not isRoactElement and ReactIs.isValidElementType(input)
	local isRoactFn = typeof(input) == "function"
	if isInstance then
		return function()
			return roact.createElement(makeInstanceHost(roact), {
				Instance = input,
			})
		end
	elseif isRoactElement then
		return function()
			return input
		end
	elseif isRoactComponent or isRoactFn then
		return input
	else
		return nil
	end
end

--[[
	Allow stories to be provided in a range of different formats.
	@param storyItem - the item in the tree row that represents the story
	@param construct - the return value from the ModuleScript
	@param storybook - a table implementing Storybook from the spec
]]
local function getStoryDefinition(
	storyItem: Types.StoryItem,
	construct: Types.Story,
	storybook: Types.Storybook
): Types.StoryDefinition
	local definition = {
		name = storyItem.Name,
		summary = "",
		roact = storybook.roact or ModuleLoader:load(Main.Packages.React),
		reactRoblox = storybook.reactRoblox or ModuleLoader:load(Main.Packages.ReactRoblox),
		source = storyItem.Script,
		story = nil,
		stories = nil,
		props = {},
	}
	local isFnStory = typeof(construct) == "function"
	if isFnStory then
		-- TODO CLI-42229: Luau typeof "function" type guard
		local constructFn = construct :: Types.DeprecatedLifecycleFunction
		local host = Instance.new("Frame")
		host.Size = UDim2.fromScale(1, 1)
		host.BackgroundTransparency = 1
		local ok, result = pcall(function()
			return constructFn(host)
		end)
		local isDeprecatedLifecycleFunction = ok and typeof(result) == "function"
		if isDeprecatedLifecycleFunction then
			definition.story = getRoactComponent(host, definition.roact)
			definition.destroy = result
		else
			definition.story = constructFn
		end
	elseif typeof(construct) == "table" then
		local component = getRoactComponent(construct, definition.roact)
		if component then
			definition.story = component
		else
			-- The construct is a StoryDefinition
			assign(definition, construct)
			if definition.story then
				definition.story = getRoactComponent(definition.story, definition.roact)
			end
			if definition.stories then
				definition.stories = map(definition.stories, function(subStory, key)
					local subComponent = getRoactComponent(subStory, definition.roact)
					if subComponent then
						return {
							name = key,
							summary = "",
							story = subComponent,
						}
					else
						return join(subStory, {
							story = getRoactComponent(subStory.story, definition.roact),
						})
					end
				end)
			end
		end
	end
	if storybook.definition then
		assign(definition, storybook.definition)
	end
	if storybook.mapDefinition then
		-- TODO CLI-42230: Narrow type of property to truthy
		local mapDefinition = storybook.mapDefinition :: Types.MapStoryDefinition
		definition = mapDefinition(definition)
		assert(typeof(definition) == "table", "Storybook mapDefinition should return the definition")
	end
	if storybook.mapStory then
		-- TODO CLI-42230: Narrow type of property to truthy
		local mapStory = storybook.mapStory :: Types.MapStory
		if definition.story then
			definition.story = mapStory(definition.story)
		end
		if definition.stories then
			for _, subDefinition in pairs(definition.stories) do
				if subDefinition.story then
					subDefinition.story = mapStory(subDefinition.story)
				end
			end
		end
	end
	return definition
end

-- before() and ModuleLoader:load can yield. Returns nil if isCurrent turns false meanwhile.
local function loadDefinition(storyItem: Types.StoryItem, isCurrent: (() -> boolean)?): Types.StoryDefinition?
	local storybook = storyItem.Storybook
	local storyScript = storyItem.Script
	if storybook.before then
		storybook:before(storyScript)
	end
	if isCurrent and not isCurrent() then
		return nil
	end
	local construct = ModuleLoader:load(storyScript)
	if isCurrent and not isCurrent() then
		return nil
	end
	return getStoryDefinition(storyItem, construct, storybook)
end

return {
	getRoactComponent = getRoactComponent,
	loadDefinition = loadDefinition,
}
