local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local PlayerList = script.Parent.Parent
local AddPlayer = require(PlayerList.Actions.AddPlayer)
local RemovePlayer = require(PlayerList.Actions.RemovePlayer)
local OpenPlayerDropDown = require(PlayerList.Actions.OpenPlayerDropDown)
local FFlagPlayerListDropDownGuardMissingRelationship =
	require(PlayerList.Flags.FFlagPlayerListDropDownGuardMissingRelationship)

local Reducer = require(script.Parent.Reducer)

-- Plain tables stand in for Player instances, which the test DataModel can't create. PlayerKeys reads DisplayName.
local function makePlayer(userId: number, name: string)
	return { UserId = userId, Name = name, DisplayName = name }
end

local function reduce(actions: { { type: string } })
	local state = Reducer(nil, { type = "@@INIT" })
	for _, action in actions do
		state = Reducer(state, action)
	end
	return state
end

describe("Reducer playerDropDown", function()
	it("should keep the dropdown open for a player with a relationship entry", function()
		local player = makePlayer(2, "X")

		local state = reduce({ AddPlayer(player), OpenPlayerDropDown(player) })

		expect(state.playerDropDown.selectedPlayer).toBe(player)
		expect(state.playerDropDown.isVisible).toBe(true)
	end)

	if FFlagPlayerListDropDownGuardMissingRelationship then
		it("should not select a player who already left", function()
			local player = makePlayer(2, "X")

			local state = reduce({ AddPlayer(player), RemovePlayer(player), OpenPlayerDropDown(player) })

			expect(state.playerDropDown.selectedPlayer).toBeNil()
			expect(state.playerDropDown.isVisible).toBe(false)
		end)

		it("should clear the selection when an older instance with the same UserId is removed", function()
			local oldPlayer = makePlayer(2, "X")
			local newPlayer = makePlayer(2, "X")

			local state = reduce({
				AddPlayer(oldPlayer),
				AddPlayer(newPlayer),
				OpenPlayerDropDown(newPlayer),
				RemovePlayer(oldPlayer),
			})

			expect(state.playerDropDown.selectedPlayer).toBeNil()
			expect(state.playerDropDown.isVisible).toBe(false)
		end)
	else
		it("should select a player who already left", function()
			local player = makePlayer(2, "X")

			local state = reduce({ AddPlayer(player), RemovePlayer(player), OpenPlayerDropDown(player) })

			expect(state.playerDropDown.selectedPlayer).toBe(player)
			expect(state.playerRelationship[player.UserId]).toBeNil()
		end)

		it("should keep the selection when an older instance with the same UserId is removed", function()
			local oldPlayer = makePlayer(2, "X")
			local newPlayer = makePlayer(2, "X")

			local state = reduce({
				AddPlayer(oldPlayer),
				AddPlayer(newPlayer),
				OpenPlayerDropDown(newPlayer),
				RemovePlayer(oldPlayer),
			})

			expect(state.playerDropDown.selectedPlayer).toBe(newPlayer)
			expect(state.playerRelationship[newPlayer.UserId]).toBeNil()
		end)
	end
end)
