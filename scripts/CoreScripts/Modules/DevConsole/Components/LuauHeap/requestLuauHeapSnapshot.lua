--!strict
local HeapProfilerService = game:GetService("HeapProfilerService")
local Players = game:GetService("Players")

local function requestLuauHeapSnapshot(isClient: boolean): string
	if isClient then
		return HeapProfilerService:ClientRequestDataAsync(Players.LocalPlayer :: Player)
	end
	return HeapProfilerService:ServerRequestDataAsync()
end

return requestLuauHeapSnapshot
