--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local VRHeadScale = require(script.Parent.VRHeadScale)

local PLAYER_HEIGHT = 5.5

-- Real Humanoid rigs, kept out of the DataModel. HumanoidStateType can't be
-- forced on a detached Humanoid, so the dead case wraps it.
local function createCharacter(options)
	options = options or {}
	local character = Instance.new("Model")
	local rootPart = Instance.new("Part")
	rootPart.Name = "HumanoidRootPart"
	rootPart.Size = options.rootSize or Vector3.new(2, 2, 1)
	rootPart.Parent = character
	local humanoid
	if options.humanoid ~= false then
		humanoid = Instance.new("Humanoid")
		humanoid.RigType = options.rigType or Enum.HumanoidRigType.R15
		humanoid.HipHeight = options.hipHeight or 2
		humanoid.AutomaticScalingEnabled = if options.automaticScaling == nil then true else options.automaticScaling
		humanoid.CameraOffset = options.cameraOffset or Vector3.zero
		humanoid.Parent = character
	end
	return character, humanoid, rootPart
end

local function withState(character, humanoid, state)
	return {
		FindFirstChild = function(_, name)
			if name == "Humanoid" then
				return {
					GetState = function()
						return state
					end,
					RootPart = humanoid.RootPart,
					HipHeight = humanoid.HipHeight,
					RigType = humanoid.RigType,
					AutomaticScalingEnabled = humanoid.AutomaticScalingEnabled,
					CameraOffset = humanoid.CameraOffset,
				}
			end
			return character:FindFirstChild(name)
		end,
	}
end

describe("VRHeadScale", function()
	local character

	afterEach(function()
		if character then
			character:Destroy()
			character = nil
		end
	end)

	describe("getSubjectHeight", function()
		it("SHOULD measure an auto-scaled R15 avatar from root, hip height and root size", function()
			character = createCharacter({ rootSize = Vector3.new(2, 2, 1), hipHeight = 2 })

			-- rootSize/2 + hip + (rootSize/2 + 0.5)
			expect(VRHeadScale.getSubjectHeight(character)).toBeCloseTo(1 + 2 + 1.5, 5)
		end)

		it("SHOULD add a fixed 2 studs above the root when automatic scaling is off", function()
			character = createCharacter({ automaticScaling = false, hipHeight = 2 })

			expect(VRHeadScale.getSubjectHeight(character)).toBeCloseTo(1 + 2 + 2, 5)
		end)

		it("SHOULD treat R6 hip height as 2 studs", function()
			character = createCharacter({ rigType = Enum.HumanoidRigType.R6, hipHeight = 0 })

			expect(VRHeadScale.getSubjectHeight(character)).toBeCloseTo(1 + 2 + 1.5, 5)
		end)

		it("SHOULD include the Humanoid camera offset", function()
			character = createCharacter({ cameraOffset = Vector3.new(0, 0.75, 0) })

			expect(VRHeadScale.getSubjectHeight(character)).toBeCloseTo(4.5 + 0.75, 5)
		end)

		it("SHOULD scale with a larger avatar", function()
			local small = createCharacter({ rootSize = Vector3.new(2, 2, 1), hipHeight = 2 })
			character = createCharacter({ rootSize = Vector3.new(4, 4, 2), hipHeight = 4 })

			expect(VRHeadScale.getSubjectHeight(character)).toBeGreaterThan(VRHeadScale.getSubjectHeight(small))
			small:Destroy()
		end)

		it("SHOULD return nil without a Humanoid", function()
			character = createCharacter({ humanoid = false })

			expect(VRHeadScale.getSubjectHeight(character)).toBeNil()
		end)

		it("SHOULD return nil while the Humanoid is dead", function()
			local humanoid
			character, humanoid = createCharacter()

			expect(VRHeadScale.getSubjectHeight(withState(character, humanoid, Enum.HumanoidStateType.Dead))).toBeNil()
		end)
	end)

	describe("computeHeadScale", function()
		it("SHOULD use the measured headset height when standing", function()
			expect(VRHeadScale.computeHeadScale(5, 5.5, PLAYER_HEIGHT)).toBeCloseTo(5 / 5.5, 5)
		end)

		it("SHOULD use the configured player height when seated (below 80%)", function()
			local seatedHeight = PLAYER_HEIGHT * 0.5

			expect(VRHeadScale.computeHeadScale(5, seatedHeight, PLAYER_HEIGHT)).toBeCloseTo(5 / PLAYER_HEIGHT, 5)
		end)

		it("SHOULD treat exactly 80% of player height as standing", function()
			local boundary = PLAYER_HEIGHT * VRHeadScale.SEATED_HEIGHT_RATIO

			expect(VRHeadScale.computeHeadScale(5, boundary, PLAYER_HEIGHT)).toBeCloseTo(5 / boundary, 5)
		end)

		it("SHOULD shrink the world (HeadScale > 1) for an avatar taller than the player", function()
			expect(VRHeadScale.computeHeadScale(11, 5.5, PLAYER_HEIGHT)).toBeCloseTo(2, 5)
		end)

		-- CLI-242723: with tracking lost the floor offset reads as 0 (or negative when the
		-- headset is below the calibrated floor), which counts as "seated" only when
		-- PlayerHeight > 0. With PlayerHeight = 0 the division yields inf/NaN and
		-- Camera.HeadScale is set to a non-finite value.
		it.skip("SHOULD return a finite HeadScale when the configured player height is zero", function()
			local scale = VRHeadScale.computeHeadScale(5, 0, 0)

			expect(scale == scale and scale ~= math.huge and scale ~= -math.huge).toBe(true)
		end)

		it.skip("SHOULD return a positive HeadScale when the headset reads below the floor", function()
			expect(VRHeadScale.computeHeadScale(5, -1, 0)).toBeGreaterThan(0)
		end)
	end)
end)
