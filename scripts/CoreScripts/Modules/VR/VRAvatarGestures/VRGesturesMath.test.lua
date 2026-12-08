local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local VRGesturesMath = require(script.Parent.VRGesturesMath)

local THRESHOLD = VRGesturesMath.FIRST_PERSON_THRESHOLD_DISTANCE

describe("VRGesturesMath", function()
	describe("isVRFirstPerson", function()
		it("SHOULD be first person when the camera is at its focus", function()
			expect(VRGesturesMath.isVRFirstPerson(Vector3.zero, Vector3.zero, 1, false)).toBe(true)
		end)

		it("SHOULD be first person exactly at the threshold distance", function()
			expect(VRGesturesMath.isVRFirstPerson(Vector3.new(0, 0, THRESHOLD), Vector3.zero, 1, false)).toBe(true)
		end)

		it("SHOULD be third person beyond the threshold distance", function()
			expect(VRGesturesMath.isVRFirstPerson(Vector3.new(0, 0, THRESHOLD + 0.01), Vector3.zero, 1, false)).toBe(
				false
			)
		end)

		it("SHOULD ignore HeadScale without the scaled-threshold fix", function()
			local smallAvatarThirdPerson = Vector3.new(0, 0, THRESHOLD * 0.5)

			expect(VRGesturesMath.isVRFirstPerson(smallAvatarThirdPerson, Vector3.zero, 0.25, false)).toBe(true)
		end)

		it(
			"SHOULD scale the threshold by HeadScale with the fix, so small avatars in third person aren't first person",
			function()
				local smallAvatarThirdPerson = Vector3.new(0, 0, THRESHOLD * 0.5)

				expect(VRGesturesMath.isVRFirstPerson(smallAvatarThirdPerson, Vector3.zero, 0.25, true)).toBe(false)
			end
		)

		it("SHOULD widen the threshold for large avatars with the fix", function()
			local largeAvatarFirstPerson = Vector3.new(0, 0, THRESHOLD * 1.5)

			expect(VRGesturesMath.isVRFirstPerson(largeAvatarFirstPerson, Vector3.zero, 2, true)).toBe(true)
		end)
	end)

	describe("getThirdPersonHeadTargetPosition", function()
		it("SHOULD place the head above and in front of the root part by its height ratios", function()
			local root = CFrame.new(0, 8, 0)

			local target = VRGesturesMath.getThirdPersonHeadTargetPosition(root)

			expect(target.X).toBeCloseTo(0, 5)
			expect(target.Y).toBeCloseTo(8 + 8 * VRGesturesMath.HEAD_OFFSET_HEIGHT_RATIO, 5)
			expect(target.Z).toBeCloseTo(-8 * VRGesturesMath.HEAD_OFFSET_FORWARD_RATIO, 5)
		end)

		it("SHOULD follow the root part's facing direction", function()
			local root = CFrame.new(0, 8, 0) * CFrame.Angles(0, math.rad(180), 0)

			local target = VRGesturesMath.getThirdPersonHeadTargetPosition(root)

			expect(target.Z).toBeCloseTo(8 * VRGesturesMath.HEAD_OFFSET_FORWARD_RATIO, 4)
		end)

		-- CLI-242722: the head offset is scaled by the root part's world Y position
		-- instead of the avatar's size, so the same avatar's head target moves when
		-- the player walks up stairs or stands on a tall map.
		it.skip("SHOULD not depend on how high in the world the avatar stands", function()
			local low = VRGesturesMath.getThirdPersonHeadTargetPosition(CFrame.new(0, 3, 0))
			local high = VRGesturesMath.getThirdPersonHeadTargetPosition(CFrame.new(0, 503, 0))

			expect((high - Vector3.new(0, 503, 0)) - (low - Vector3.new(0, 3, 0))).toEqual(Vector3.zero)
		end)
	end)
end)
