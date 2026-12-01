local Main = script.Parent.Parent.Parent.Parent
local FlagsLookup = require(script.Parent.FlagsLookup)

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

describe("FlagsLookup", function()
	local foundation: Folder
	local utility: Folder
	local flags: ModuleScript
	local flagsStory: ModuleScript
	local button: ModuleScript

	local function folder(name: string, parent: Instance?): Folder
		local created = Instance.new("Folder")
		created.Name = name
		created.Parent = parent
		return created
	end

	local function moduleScript(name: string, parent: Instance?): ModuleScript
		local created = Instance.new("ModuleScript")
		created.Name = name
		created.Parent = parent
		return created
	end

	local function storyItem(name: string, moduleScript: ModuleScript?, children: { any }?): any
		return {
			Name = name,
			Icon = if moduleScript then "Story" else "Folder",
			Script = moduleScript,
			Children = children or {},
		}
	end

	beforeEach(function()
		foundation = folder("Foundation")
		utility = folder("Utility", foundation)
		flags = moduleScript("Flags", utility)
		flagsStory = moduleScript("Flags.story", utility)
		button = moduleScript("Button.story", foundation)
	end)

	afterEach(function()
		foundation:Destroy()
	end)

	describe("isFlagsModule", function()
		it("should match Flags under Utility", function()
			expect(FlagsLookup.isFlagsModule(flags)).toBe(true)
		end)

		it("should not match Flags elsewhere", function()
			local other = moduleScript("Flags", foundation)
			expect(FlagsLookup.isFlagsModule(other)).toBe(false)
		end)

		it("should not match an unparented Flags", function()
			local orphan = moduleScript("Flags")
			expect(FlagsLookup.isFlagsModule(orphan)).toBe(false)
		end)
	end)

	describe("isFlagsStory", function()
		it("should match only the Flags story", function()
			expect(FlagsLookup.isFlagsStory(flagsStory)).toBe(true)
			expect(FlagsLookup.isFlagsStory(flags)).toBe(false)
		end)
	end)

	describe("findFlagsStory", function()
		it("should find the Flags story in a nested tree", function()
			local item = storyItem("Flags", flagsStory)
			local stories = { storyItem("Foundation", nil, { storyItem("Button", button), item }) }
			expect(FlagsLookup.findFlagsStory(stories)).toBe(item)
		end)

		it("should return nil when the tree has no Flags story", function()
			expect(FlagsLookup.findFlagsStory({ storyItem("Button", button) })).toBeNil()
		end)
	end)

	describe("findFlagsModule", function()
		it("should resolve Flags from any Foundation story", function()
			local stories = { storyItem("Foundation", nil, { storyItem("Button", button) }) }
			expect(FlagsLookup.findFlagsModule(stories)).toBe(flags)
		end)

		it("should return nil when the story has no Utility/Flags", function()
			local outside = Instance.new("ModuleScript")
			expect(FlagsLookup.findFlagsModule({ storyItem("Other", outside) })).toBeNil()
			outside:Destroy()
		end)

		it("should resolve Flags from a storybook that is not Foundation", function()
			local packageRoot = folder("OtherStorybook")
			local otherFlags = moduleScript("Flags", folder("Utility", packageRoot))
			local story = moduleScript("Button.story", packageRoot)
			expect(FlagsLookup.findFlagsModule({ storyItem("Button", story) })).toBe(otherFlags)
			packageRoot:Destroy()
		end)

		it("should prefer Foundation when another package also has Flags", function()
			local packageRoot = folder("OtherStorybook")
			moduleScript("Flags", folder("Utility", packageRoot))
			local story = moduleScript("Button.story", packageRoot)
			local stories = {
				storyItem("Other", nil, { storyItem("Button", story) }),
				storyItem("Foundation", nil, { storyItem("Button", button) }),
			}
			expect(FlagsLookup.findFlagsModule(stories)).toBe(flags)
			packageRoot:Destroy()
		end)

		it("should return nil when Foundation has no Flags module", function()
			flags:Destroy()
			expect(FlagsLookup.findFlagsModule({ storyItem("Button", button) })).toBeNil()
		end)
	end)
end)
