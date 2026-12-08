--!strict
local HttpService = game:GetService("HttpService")

local LuauHeapTypes = require(script.Parent.LuauHeapTypes)
local requestLuauHeapSnapshot = require(script.Parent.requestLuauHeapSnapshot)

local function getLuauHeapSnapshot(isClient: boolean): LuauHeapTypes.HeapReport
	local message = requestLuauHeapSnapshot(isClient)

	local data: { Report: LuauHeapTypes.HeapReport, Refs: LuauHeapTypes.UniqueRefReport? } =
		HttpService:JSONDecode(message)

	if type(data) ~= "table" or type(data.Report) ~= "table" then
		error("The profiler returned an invalid snapshot.", 0)
	end

	local snapshot = data.Report

	if
		type(snapshot.Graph) ~= "table"
		or type(snapshot.Graph.Children) ~= "table"
		or type(snapshot.TagBreakdown) ~= "table"
		or type(snapshot.MemcatBreakdown) ~= "table"
		or type(snapshot.UserdataBreakdown) ~= "table"
	then
		error("The profiler returned an invalid snapshot.", 0)
	end

	snapshot.Refs = data.Refs
	return snapshot
end

return getLuauHeapSnapshot
