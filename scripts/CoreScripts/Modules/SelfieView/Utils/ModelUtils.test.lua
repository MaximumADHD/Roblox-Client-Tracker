--!nonstrict
local CorePackages = game:GetService("CorePackages")
local CollectionService = game:GetService("CollectionService")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local ModelUtils = require(script.Parent.ModelUtils)

-- Real Instances, kept out of the DataModel; each test builds its own rig.
local function part(className, name, parent, props)
	local instance = Instance.new(className)
	instance.Name = name
	for key, value in props or {} do
		instance[key] = value
	end
	instance.Parent = parent
	return instance
end

local function createRig(options)
	options = options or {}
	local rig = Instance.new("Model")
	rig.Name = "Rig"
	local humanoid = part("Humanoid", "Humanoid", rig)
	if options.animator ~= false then
		part("Animator", "Animator", humanoid)
	end
	local torso = part("MeshPart", "UpperTorso", rig)
	local head
	if options.head ~= false then
		head = part(options.headClass or "MeshPart", "Head", rig)
		if options.faceControls then
			part("FaceControls", "FaceControls", head)
		end
		if options.neck ~= false then
			part("Motor6D", "Neck", torso, { Part0 = torso, Part1 = head })
		end
	end
	return rig, head, torso
end

describe("ModelUtils", function()
	local rig

	afterEach(function()
		if rig then
			rig:Destroy()
			rig = nil
		end
	end)

	describe("getHead", function()
		it("SHOULD return the part holding FaceControls on a dynamic head", function()
			local head
			rig, head = createRig({ faceControls = true })

			expect(ModelUtils.getHead(rig)).toBe(head)
		end)

		it("SHOULD prefer the FaceControls parent over a part named Head", function()
			rig = createRig()
			local faceHead = part("MeshPart", "DynamicHead", rig)
			part("FaceControls", "FaceControls", faceHead)

			expect(ModelUtils.getHead(rig)).toBe(faceHead)
		end)

		it("SHOULD fall back to a MeshPart named Head on a classic head", function()
			local head
			rig, head = createRig()

			expect(ModelUtils.getHead(rig)).toBe(head)
		end)

		it("SHOULD fall back to a Part named Head when there is no Head MeshPart", function()
			local head
			rig, head = createRig({ headClass = "Part" })

			expect(ModelUtils.getHead(rig)).toBe(head)
		end)

		it("SHOULD ignore non-part instances named Head", function()
			rig = createRig({ head = false })
			part("Folder", "Head", rig)

			expect(ModelUtils.getHead(rig)).toBeNil()
		end)

		it("SHOULD return nil for a nil character", function()
			expect(ModelUtils.getHead(nil :: any)).toBeNil()
		end)
	end)

	describe("hasDynamicHead", function()
		it("SHOULD be true when the rig has FaceControls", function()
			rig = createRig({ faceControls = true })

			expect(ModelUtils.hasDynamicHead(rig)).toBe(true)
		end)

		it("SHOULD be false for a classic head", function()
			rig = createRig()

			expect(ModelUtils.hasDynamicHead(rig)).toBe(false)
		end)
	end)

	describe("getNeck", function()
		it("SHOULD find the Motor6D driving the head", function()
			local head
			rig, head = createRig()

			local neck = ModelUtils.getNeck(rig, head)
			expect(neck).never.toBeNil()
			expect(neck.Part1).toBe(head)
		end)

		it("SHOULD find an AnimationConstraint neck on the head when there is no Motor6D", function()
			local head
			rig, head = createRig({ neck = false })
			local attachment = part("Attachment", "NeckRigAttachment", head)
			local constraint = part("AnimationConstraint", "Constraint", head, { Attachment0 = attachment })

			expect(ModelUtils.getNeck(rig, head)).toBe(constraint)
		end)

		it("SHOULD return nil when the head has no neck", function()
			local head
			rig, head = createRig({ neck = false })

			expect(ModelUtils.getNeck(rig, head)).toBeNil()
		end)
	end)

	describe("getAnimator", function()
		it("SHOULD return the Humanoid's Animator without waiting", function()
			rig = createRig()

			expect(ModelUtils.getAnimator(rig, 0)).toBe(rig.Humanoid.Animator)
		end)

		it("SHOULD fall back to any Animator in the rig", function()
			rig = createRig({ animator = false })
			local animationController = part("AnimationController", "AnimationController", rig)
			local animator = part("Animator", "Animator", animationController)

			expect(ModelUtils.getAnimator(rig, 0)).toBe(animator)
		end)

		it("SHOULD return nil when the rig has no Animator", function()
			rig = createRig({ animator = false })

			expect(ModelUtils.getAnimator(rig, 0)).toBeNil()
		end)
	end)

	describe("isValidAvatar", function()
		it("SHOULD accept a rig with an Animator and a head", function()
			rig = createRig()

			expect(ModelUtils.isValidAvatar(rig)).toBe(true)
		end)

		it("SHOULD reject a rig without a head", function()
			rig = createRig({ head = false })

			expect(ModelUtils.isValidAvatar(rig)).toBe(false)
		end)
	end)

	describe("shouldMarkCloneDirtyForDescendant", function()
		it.each({
			{
				case = "a visible MeshPart",
				make = function()
					return Instance.new("MeshPart")
				end,
				expected = true,
			},
			{
				case = "a fully transparent Part",
				make = function()
					local p = Instance.new("Part")
					p.Transparency = 1
					return p
				end,
				expected = false,
			},
			{
				case = "an Accessory",
				make = function()
					return Instance.new("Accessory")
				end,
				expected = true,
			},
			{
				case = "a Shirt",
				make = function()
					return Instance.new("Shirt")
				end,
				expected = true,
			},
			{
				case = "a Sound",
				make = function()
					return Instance.new("Sound")
				end,
				expected = false,
			},
			{
				case = "a Script",
				make = function()
					return Instance.new("Script")
				end,
				expected = false,
			},
		})("SHOULD return $expected for $case", function(row)
			local instance = row.make()

			expect(ModelUtils.shouldMarkCloneDirtyForDescendant(instance)).toBe(row.expected)
			instance:Destroy()
		end)
	end)

	describe("sanitizeCharacter", function()
		it("SHOULD keep avatar parts and strip anything outside the allowlist", function()
			local head
			rig, head = createRig({ faceControls = true })
			part("Sound", "Footsteps", rig)
			part("BillboardGui", "NameTag", head)
			part("Script", "GameplayScript", rig)

			ModelUtils.sanitizeCharacter(rig)

			expect(rig:FindFirstChild("Footsteps")).toBeNil()
			expect(head:FindFirstChild("NameTag")).toBeNil()
			expect(rig:FindFirstChild("GameplayScript")).toBeNil()
			expect(rig:FindFirstChildWhichIsA("FaceControls", true)).never.toBeNil()
			expect(rig:FindFirstChild("Humanoid")).never.toBeNil()
		end)
	end)

	describe("removeScripts", function()
		it("SHOULD remove Animate, Health and every other script", function()
			rig = createRig()
			part("LocalScript", "Animate", rig)
			part("Script", "Health", rig)
			part("LocalScript", "Custom", rig.UpperTorso)

			ModelUtils.removeScripts(rig)

			expect(rig:FindFirstChildWhichIsA("BaseScript", true)).toBeNil()
		end)
	end)

	describe("removeTags", function()
		beforeEach(function()
			rig = createRig()
		end)

		it("SHOULD remove CollectionService tags except NoFace", function()
			CollectionService:AddTag(rig, "Gameplay")
			CollectionService:AddTag(rig, "NoFace")
			CollectionService:AddTag(rig.UpperTorso, "Hitbox")

			ModelUtils.removeTags(rig)

			expect(CollectionService:GetTags(rig)).toEqual({ "NoFace" })
			expect(CollectionService:GetTags(rig.UpperTorso)).toEqual({})
		end)
	end)

	describe("updateTransparency", function()
		it("SHOULD make body Parts, accessory Parts and decals visible", function()
			rig = createRig({ headClass = "Part" })
			rig.Head.Transparency = 1
			local decal = part("Decal", "face", rig.Head, { Transparency = 1 })

			ModelUtils.updateTransparency(rig, {})

			expect(rig.Head.Transparency).toBe(0)
			expect(decal.Transparency).toBe(0)
		end)

		it("SHOULD keep parts tagged as always-transparent hidden", function()
			rig = createRig({ headClass = "Part" })
			CollectionService:AddTag(rig.Head, "__RBX__LOCKED_TRANSPARENT")

			ModelUtils.updateTransparency(rig, {})

			expect(rig.Head.Transparency).toBe(1)
		end)

		it("SHOULD record a body MeshPart's original transparency on first sight", function()
			local head
			rig, head = createRig()
			head.Transparency = 0.5
			local partsOrgTransparency = {}

			ModelUtils.updateTransparency(rig, partsOrgTransparency)

			expect(partsOrgTransparency[head.MeshId]).toBe(0.5)
		end)

		-- COMM-747 (existing ticket): `table.find` on the MeshId-keyed map always returns nil,
		-- so the original transparency is never restored; a head made transparent mid-game
		-- (e.g. entering a vehicle) stays transparent in SelfieView.
		it.skip("SHOULD restore a body MeshPart's original transparency on later updates", function()
			local head
			rig, head = createRig()
			local partsOrgTransparency = {}
			ModelUtils.updateTransparency(rig, partsOrgTransparency)

			head.Transparency = 1
			ModelUtils.updateTransparency(rig, partsOrgTransparency)

			expect(head.Transparency).toBe(0)
		end)
	end)
end)
