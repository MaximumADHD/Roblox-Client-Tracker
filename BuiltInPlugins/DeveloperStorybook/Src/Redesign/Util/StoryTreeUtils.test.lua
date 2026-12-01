local Main = script.Parent.Parent.Parent.Parent
local StoryTreeUtils = require(script.Parent.StoryTreeUtils)

local JestGlobals = require(Main.Packages.Dev.JestGlobals)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

describe("Redesign.StoryTreeUtils", function()
	describe("omitFlagsStorybook", function()
		it("should omit the Flags storybook and keep other rows", function()
			local flagsBook = {
				Name = " Flags",
				Icon = "Storybook",
				Children = {},
				GetChildren = function()
					return {}
				end,
			}
			local button = {
				Name = "Button",
				Icon = "Story",
				Children = {},
				GetChildren = function()
					return {}
				end,
			}
			expect(StoryTreeUtils.omitFlagsStorybook({ flagsBook, button })).toEqual({ button })
		end)

		it("should keep Flags rows that are not storybooks and books that only contain Flags", function()
			local function row(name: string, icon: string)
				return {
					Name = name,
					Icon = icon,
					Children = {},
					GetChildren = function()
						return {}
					end,
				}
			end
			local items = {
				row("Flags", "Folder"),
				row("Flags", "Story"),
				row("FeatureFlags", "Storybook"),
			}
			expect(StoryTreeUtils.omitFlagsStorybook(items)).toEqual(items)
		end)
	end)

	describe("componentName", function()
		it("should name a subpart after its parent component", function()
			expect(StoryTreeUtils.componentName("Accordion.Item")).toBe("Accordion")
			expect(StoryTreeUtils.componentName("ButtonGroup")).toBe("ButtonGroup")
		end)
	end)

	describe("flaggedComponents", function()
		local function storyItem(name: string, icon: string, children, path: string?)
			local item = {
				Name = name,
				Icon = icon,
				Path = path,
				Children = children or {},
			}
			item.GetChildren = function()
				return item.Children
			end
			return item
		end

		local function leaf(name: string)
			return storyItem(name, "Story", {})
		end

		local accordion = storyItem("Accordion", "Folder", {
			leaf("Accordion.Root"),
			storyItem("Item", "Folder", { leaf("Accordion.Item") }),
		})
		local avatar = storyItem("Avatar", "Folder", { leaf("Avatar") })
		local components = storyItem("Components", "Storybook", { accordion, avatar })
		local flagKeys = { "FoundationAccordionBeta", "FoundationListItemDecoupledInput" }

		it("should mark a component folder whose name is in a flag", function()
			local flagged = StoryTreeUtils.flaggedComponents({ components }, flagKeys, function()
				return true
			end)
			expect(flagged[accordion]).toBe(true)
			expect(flagged[avatar]).toBeNil()
		end)

		it("should not mark a nested part just because its name appears in a flag", function()
			local flagged = StoryTreeUtils.flaggedComponents({ components }, flagKeys, function()
				return true
			end)
			expect(flagged[accordion.Children[2]]).toBeNil()
		end)

		it("should use the folder path when a single story was compacted", function()
			local compacted = storyItem("Accordion.Root", "Story", {}, "Accordion")
			local book = storyItem("Components", "Storybook", { compacted })
			local flagged = StoryTreeUtils.flaggedComponents({ book }, flagKeys, function()
				return true
			end)
			expect(flagged[compacted]).toBe(true)
		end)

		it("should name a dotted story row after its component", function()
			local root = storyItem("Accordion.Root", "Story", {})
			local book = storyItem("Components", "Storybook", { root })
			local flagged = StoryTreeUtils.flaggedComponents({ book }, flagKeys, function()
				return true
			end)
			expect(flagged[root]).toBe(true)
		end)

		it("should name a row after the first folder of a nested path", function()
			local item = storyItem("Item", "Story", {}, "Accordion/Item")
			-- The path wins over the row name.
			local avatarAccordion = storyItem("Accordion", "Story", {}, "Avatar/Accordion")
			local book = storyItem("Components", "Storybook", { item, avatarAccordion })
			local flagged = StoryTreeUtils.flaggedComponents({ book }, flagKeys, function()
				return true
			end)
			expect(flagged[item]).toBe(true)
			expect(flagged[avatarAccordion]).toBeNil()
		end)

		it("should skip components that are not in Foundation", function()
			local flagged = StoryTreeUtils.flaggedComponents({ components }, flagKeys, function()
				return false
			end)
			expect(flagged[accordion]).toBeNil()
		end)

		it("should not treat an empty component name as flagged", function()
			expect(StoryTreeUtils.componentHasFlags("", flagKeys)).toBe(false)
		end)

		it("should flag a component whose script lives in Foundation", function()
			local foundation = Instance.new("Folder")
			foundation.Name = "Foundation"
			local storyScript = Instance.new("ModuleScript")
			storyScript.Parent = foundation
			local accordionInFoundation = storyItem("Accordion", "Folder", {})
			accordionInFoundation.Script = storyScript
			local book = storyItem("Components", "Storybook", { accordionInFoundation })

			local flagged = StoryTreeUtils.flaggedComponents({ book }, flagKeys)
			expect(flagged[accordionInFoundation]).toBe(true)

			foundation:Destroy()
		end)

		it("should flag a component when a child script lives in Foundation", function()
			local foundation = Instance.new("Folder")
			foundation.Name = "Foundation"
			local storyScript = Instance.new("ModuleScript")
			storyScript.Parent = foundation
			local root = leaf("Accordion.Root")
			root.Script = storyScript
			local accordionInFoundation = storyItem("Accordion", "Folder", { root })
			local book = storyItem("Components", "Storybook", { accordionInFoundation })

			local flagged = StoryTreeUtils.flaggedComponents({ book }, flagKeys)
			expect(flagged[accordionInFoundation]).toBe(true)

			foundation:Destroy()
		end)

		it("should skip a component that is outside Foundation", function()
			local other = Instance.new("Folder")
			other.Name = "Other"
			local storyScript = Instance.new("ModuleScript")
			storyScript.Parent = other
			local outside = storyItem("Accordion", "Folder", {})
			outside.Script = storyScript
			local book = storyItem("Components", "Storybook", { outside })

			local flagged = StoryTreeUtils.flaggedComponents({ book }, flagKeys)
			expect(flagged[outside]).toBeNil()

			other:Destroy()
		end)

		it("should skip a component with no script and no children", function()
			local empty = storyItem("Accordion", "Folder", {})
			empty.Children = nil :: any
			local book = storyItem("Components", "Storybook", { empty })

			local flagged = StoryTreeUtils.flaggedComponents({ book }, flagKeys)
			expect(flagged[empty]).toBeNil()
		end)
	end)
end)
