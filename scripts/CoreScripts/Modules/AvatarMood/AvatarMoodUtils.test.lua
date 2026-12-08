local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local afterEach = JestGlobals.afterEach

local waitForEvents = require(CorePackages.Workspace.Packages.TestUtils).DeferredLuaHelpers.waitForEvents

local AvatarMoodUtils = require(script.Parent.AvatarMoodUtils)

describe("AvatarMoodUtils", function()
	describe("isAnimation", function()
		it("returns true for an Animation", function()
			expect(AvatarMoodUtils.isAnimation(Instance.new("Animation"))).toBe(true)
		end)

		it("returns false for nil", function()
			expect(AvatarMoodUtils.isAnimation(nil)).toBe(false)
		end)

		it("returns false for a non-Animation child of a mood folder", function()
			expect(AvatarMoodUtils.isAnimation(Instance.new("StringValue"))).toBe(false)
			expect(AvatarMoodUtils.isAnimation(Instance.new("Folder"))).toBe(false)
		end)
	end)

	describe("connectHumanoidAdded", function()
		local character: Model
		local connection: RBXScriptConnection?

		afterEach(function()
			if connection then
				connection:Disconnect()
				connection = nil
			end
			character:Destroy()
		end)

		it("passes the added Humanoid when the character had none at connect time", function()
			character = Instance.new("Model")
			local received = {}
			connection = AvatarMoodUtils.connectHumanoidAdded(character, function(humanoid)
				table.insert(received, humanoid)
			end)

			local humanoid = Instance.new("Humanoid")
			humanoid.Parent = character
			waitForEvents()

			expect(#received).toBe(1)
			expect(received[1]).toBe(humanoid)
		end)

		it("passes the newly added Humanoid instead of one that already existed", function()
			character = Instance.new("Model")
			local existingHumanoid = Instance.new("Humanoid")
			existingHumanoid.Parent = character
			waitForEvents()
			local received = {}
			connection = AvatarMoodUtils.connectHumanoidAdded(character, function(humanoid)
				table.insert(received, humanoid)
			end)

			local newHumanoid = Instance.new("Humanoid")
			newHumanoid.Parent = character
			waitForEvents()

			expect(#received).toBe(1)
			expect(received[1]).toBe(newHumanoid)
		end)

		it("ignores children that are not Humanoids", function()
			character = Instance.new("Model")
			local received = {}
			connection = AvatarMoodUtils.connectHumanoidAdded(character, function(humanoid)
				table.insert(received, humanoid)
			end)

			Instance.new("Part").Parent = character
			Instance.new("Script").Parent = character
			waitForEvents()

			expect(#received).toBe(0)
		end)
	end)
end)
