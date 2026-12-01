--[[
	Flag values are snapshotted when a component module loads, and style variants are cached
	for the life of that story. Drop those modules so the next load reads the edited table.
	Leave Flags.lua itself cached, or the reload would rebuild the table from the engine.
]]
local Main = script.Parent.Parent.Parent.Parent
local TestLoader = require(Main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader

local FlagsLookup = require(Main.Src.Redesign.Util.FlagsLookup)

local function clearFlagDependents()
	local flagsModule = nil
	for moduleScript in pairs(ModuleLoader.cache) do
		if FlagsLookup.isFlagsModule(moduleScript) then
			flagsModule = moduleScript
			break
		end
	end
	local dependents = if flagsModule then ModuleLoader.requirers[flagsModule] else nil
	if not dependents then
		return
	end
	local pending = {}
	for dependent in pairs(dependents) do
		-- Reloading the token modules drops Color while mounted components still read it.
		if
			not FlagsLookup.isFlagsStory(dependent)
			and string.find(dependent:GetFullName(), "Providers.Style", 1, true) == nil
		then
			table.insert(pending, dependent)
		end
	end
	for _, dependent in pending do
		ModuleLoader:clear(dependent)
	end
end

return clearFlagDependents
