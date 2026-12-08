--!nonstrict
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it

local getSelfieViewAvailability = require(script.Parent.getSelfieViewAvailability)

local function permissions(overrides)
	local base = {
		placeCamEnabled = true,
		placeMicEnabled = true,
		userCamEnabled = true,
		userCamEligible = true,
		userMicEnabled = true,
		userMicEligible = true,
	}
	for key, value in overrides or {} do
		base[key] = value
	end
	return base
end

local function availability(overrides)
	local inputs = {
		coreGuiEnabled = true,
		ignoreCoreGui = false,
		isUnsupportedInCloudPlay = false,
		permissions = permissions(),
	}
	for key, value in overrides do
		inputs[key] = value
	end
	return getSelfieViewAvailability(inputs)
end

describe("getSelfieViewAvailability", function()
	it("SHOULD be available when the place and user allow camera and mic", function()
		expect(availability({})).toBe("available")
	end)

	describe("CoreGui", function()
		it("SHOULD be unavailable when the SelfView CoreGui is disabled", function()
			expect(availability({ coreGuiEnabled = false })).toBe("unavailable")
		end)

		it("SHOULD ignore a disabled SelfView CoreGui when told to", function()
			expect(availability({ coreGuiEnabled = false, ignoreCoreGui = true })).toBe("available")
		end)

		it("SHOULD apply the CoreGui rule before the Cloud Play rule", function()
			expect(availability({ coreGuiEnabled = false, isUnsupportedInCloudPlay = true })).toBe("unavailable")
		end)
	end)

	describe("Cloud Play", function()
		it("SHOULD stay available (grayed out) regardless of permissions", function()
			local noPermissions = permissions({
				placeCamEnabled = false,
				placeMicEnabled = false,
				userCamEligible = false,
				userMicEligible = false,
			})

			expect(availability({ isUnsupportedInCloudPlay = true, permissions = noPermissions })).toBe("available")
		end)
	end)

	describe("place and user permissions", function()
		it.each({
			{ case = "camera only", overrides = { placeMicEnabled = false }, expected = "available" },
			{ case = "mic only", overrides = { placeCamEnabled = false }, expected = "available" },
			{
				case = "neither camera nor mic",
				overrides = { placeCamEnabled = false, placeMicEnabled = false },
				expected = "unavailable",
			},
		})("SHOULD be $expected when the place enables $case", function(row)
			expect(availability({ permissions = permissions(row.overrides) })).toBe(row.expected)
		end)

		it.each({
			{ case = "camera only", overrides = { userMicEligible = false }, expected = "available" },
			{ case = "mic only", overrides = { userCamEligible = false }, expected = "available" },
			{
				case = "neither (e.g. under 13)",
				overrides = { userCamEligible = false, userMicEligible = false },
				expected = "unavailable",
			},
		})("SHOULD be $expected when the user is eligible for $case", function(row)
			expect(availability({ permissions = permissions(row.overrides) })).toBe(row.expected)
		end)

		it(
			"SHOULD stay available when an eligible user has turned camera and mic off, to show a call to action",
			function()
				local userOff = permissions({ userCamEnabled = false, userMicEnabled = false })

				expect(availability({ permissions = userOff })).toBe("available")
			end
		)
	end)
end)
