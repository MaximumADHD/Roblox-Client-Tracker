local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local it = JestGlobals.it
local expect = JestGlobals.expect

local mergeObservedNames = require(script.Parent.MergeObservedNames)

it("adds new field values and reports that something changed", function()
	local into: { [string]: boolean } = {}
	local changed = mergeObservedNames({ { name = "A" }, { name = "B" } }, into, "name")

	expect(changed).toBe(true)
	expect(into.A).toBe(true)
	expect(into.B).toBe(true)
end)

it("reports no change when every value was already observed", function()
	local into = { A = true }
	local changed = mergeObservedNames({ { name = "A" } }, into, "name")

	expect(changed).toBe(false)
end)

it("collapses different entries that share the same field value into one observed name", function()
	local into: { [string]: boolean } = {}
	local changed = mergeObservedNames({
		{ name = "ClientMuteUnmuteOperation::MuteUnmuteInitializeState", operationType = "ClientMuteUnmuteOperation" },
		{ name = "ClientMuteUnmuteOperation::Done", operationType = "ClientMuteUnmuteOperation" },
	}, into, "operationType")

	expect(changed).toBe(true)
	expect(into.ClientMuteUnmuteOperation).toBe(true)
	local count = 0
	for _ in into do
		count += 1
	end
	expect(count).toBe(1)
end)
