local Main = script.Parent.Parent.Parent.Parent
local TestLoader = require(Main.Packages.TestLoader)
local ModuleLoader = TestLoader.ModuleLoader
local clearFlagDependents = require(script.Parent.clearFlagDependents)

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

describe("clearFlagDependents", function()
	local function moduleScript(name: string, parent: Instance): ModuleScript
		local created = Instance.new("ModuleScript")
		created.Name = name
		created.Parent = parent
		return created
	end

	local function withLoader(cache, requirers, callback)
		local loader = ModuleLoader :: any
		local savedCache = loader.cache
		local savedRequirers = loader.requirers
		loader.cache = cache
		loader.requirers = requirers
		local ok, err = pcall(callback)
		loader.cache = savedCache
		loader.requirers = savedRequirers
		if not ok then
			error(err)
		end
	end

	it("should do nothing when Flags is not in the loader cache", function()
		local cache = {}
		withLoader(cache, {}, function()
			clearFlagDependents()
		end)
		expect(next(cache)).toBeNil()
	end)

	it("should do nothing when Flags has no recorded requirers", function()
		local utility = Instance.new("Folder")
		utility.Name = "Utility"
		local flags = moduleScript("Flags", utility)
		local cache = { [flags] = {} }
		withLoader(cache, {}, function()
			clearFlagDependents()
		end)
		expect(cache[flags]).toEqual({})
		utility:Destroy()
	end)

	it("should drop flag dependents and keep the flags story and style providers", function()
		local utility = Instance.new("Folder")
		utility.Name = "Utility"
		local flags = moduleScript("Flags", utility)
		local flagsStory = moduleScript("Flags.story", utility)
		local button = moduleScript("Button", utility)

		local providers = Instance.new("Folder")
		providers.Name = "Providers"
		local style = Instance.new("Folder")
		style.Name = "Style"
		style.Parent = providers
		local tokens = moduleScript("Color", style)

		local cache = {
			[flags] = {},
			[flagsStory] = { kept = "story" },
			[button] = { kept = "button" },
			[tokens] = { kept = "tokens" },
		}
		withLoader(cache, {
			[flags] = {
				[flagsStory] = true,
				[button] = true,
				[tokens] = true,
			},
		}, function()
			clearFlagDependents()
		end)

		expect(cache[flags]).toEqual({})
		expect(cache[flagsStory]).toEqual({ kept = "story" })
		expect(cache[tokens]).toEqual({ kept = "tokens" })
		expect(cache[button]).toBeNil()

		utility:Destroy()
		providers:Destroy()
	end)
end)
