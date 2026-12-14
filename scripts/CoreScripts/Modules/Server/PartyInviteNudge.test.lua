local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest

local PartyInviteNudge = require(script.Parent.PartyInviteNudge)

local PARTY_MEMBER_ID = 111
local JOINER_ID = 222

local function applyOverrides(player: { [string]: any }, overrides: { [string]: any }?): any
	if overrides then
		for key, value in overrides do
			player[key] = value
		end
	end
	return player
end

local function makePlayer(overrides: { [string]: any }?)
	local player = {
		UserId = 0,
		PartyId = "",
		VRDevice = "",
		OsPlatform = "Windows",
	}
	return applyOverrides(player, overrides)
end

local function makePartyMember(overrides: { [string]: any }?)
	return applyOverrides(makePlayer({ UserId = PARTY_MEMBER_ID, PartyId = "party-1" }), overrides)
end

local function makeJoiner(overrides: { [string]: any }?)
	return applyOverrides(makePlayer({ UserId = JOINER_ID }), overrides)
end

local function createPartyNudgeReturning(success: boolean, response: any)
	local spy = jest.fn()
	local function createPartyNudge(...)
		spy(...)
		return success, response
	end
	return createPartyNudge, spy
end

describe("PartyInviteNudge.tryCreate", function()
	it("creates the nudge with the Party member as inviter and the joiner as invitee", function()
		local createPartyNudge, spy = createPartyNudgeReturning(true, { nudge = { nudgeId = "n1" } })

		PartyInviteNudge.tryCreate(makePartyMember(), makeJoiner(), createPartyNudge)

		expect(spy).toHaveBeenCalledTimes(1)
		expect(spy).toHaveBeenCalledWith(PARTY_MEMBER_ID, JOINER_ID, "PartyInviteNudgeInExperience")
	end)

	it("returns true when the response contains a nudge", function()
		local createPartyNudge = createPartyNudgeReturning(true, { nudge = { nudgeId = "n1" } })

		expect(PartyInviteNudge.tryCreate(makePartyMember(), makeJoiner(), createPartyNudge)).toBe(true)
	end)

	it("returns false when the request fails", function()
		local createPartyNudge = createPartyNudgeReturning(false, "HTTP 403 (CreatePartyNudgeForbidden)")

		expect(PartyInviteNudge.tryCreate(makePartyMember(), makeJoiner(), createPartyNudge)).toBe(false)
	end)

	it("returns false when the response has no nudge", function()
		local createPartyNudge = createPartyNudgeReturning(true, { shouldAutoCreateOrJoinGroupUp = false })

		expect(PartyInviteNudge.tryCreate(makePartyMember(), makeJoiner(), createPartyNudge)).toBe(false)
	end)

	it("does not create a nudge when the followed player is missing", function()
		local createPartyNudge, spy = createPartyNudgeReturning(true, { nudge = {} })

		expect(PartyInviteNudge.tryCreate(nil, makeJoiner(), createPartyNudge)).toBe(false)
		expect(spy).never.toHaveBeenCalled()
	end)

	it("does not create a nudge when the followed player is not in a Party", function()
		local createPartyNudge, spy = createPartyNudgeReturning(true, { nudge = {} })

		expect(PartyInviteNudge.tryCreate(makePartyMember({ PartyId = "" }), makeJoiner(), createPartyNudge)).toBe(
			false
		)
		expect(spy).never.toHaveBeenCalled()
	end)

	it("does not create a nudge when the joiner is already in a Party", function()
		local createPartyNudge, spy = createPartyNudgeReturning(true, { nudge = {} })

		expect(PartyInviteNudge.tryCreate(makePartyMember(), makeJoiner({ PartyId = "party-2" }), createPartyNudge)).toBe(
			false
		)
		expect(spy).never.toHaveBeenCalled()
	end)

	it("does not create a nudge when either player uses a VR device", function()
		local createPartyNudge, spy = createPartyNudgeReturning(true, { nudge = {} })

		expect(PartyInviteNudge.tryCreate(makePartyMember({ VRDevice = "Quest" }), makeJoiner(), createPartyNudge)).toBe(
			false
		)
		expect(PartyInviteNudge.tryCreate(makePartyMember(), makeJoiner({ VRDevice = "Quest" }), createPartyNudge)).toBe(
			false
		)
		expect(spy).never.toHaveBeenCalled()
	end)

	it("does not create a nudge when either player is on an unsupported platform", function()
		local createPartyNudge, spy = createPartyNudgeReturning(true, { nudge = {} })

		expect(PartyInviteNudge.tryCreate(makePartyMember({ OsPlatform = "XboxOne" }), makeJoiner(), createPartyNudge)).toBe(
			false
		)
		expect(PartyInviteNudge.tryCreate(makePartyMember(), makeJoiner({ OsPlatform = "PS5" }), createPartyNudge)).toBe(
			false
		)
		expect(spy).never.toHaveBeenCalled()
	end)
end)

describe("PartyInviteNudge.isOnPartySupportedDevice", function()
	it("returns true for every platform the V0 nudge supported", function()
		for _, platform in { "Windows", "iOS", "Android", "OSX", "Win32", "Windows_Universal" } do
			expect(PartyInviteNudge.isOnPartySupportedDevice(makePlayer({ OsPlatform = platform }))).toBe(true)
		end
	end)

	it("returns false when the platform is not a string", function()
		expect(PartyInviteNudge.isOnPartySupportedDevice(makePlayer({ OsPlatform = 1 }))).toBe(false)
	end)
end)
