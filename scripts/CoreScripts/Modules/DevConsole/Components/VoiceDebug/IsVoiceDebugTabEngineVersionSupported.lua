local RunService = game:GetService("RunService")

local FIntVoiceDebugTabMinEngineVersion = game:DefineFastInt("VoiceDebugTabMinEngineVersion", 0)

local function isEngineVersionAtLeast(versionString: string, minEngineVersion: number): boolean
	if minEngineVersion <= 0 then
		return true
	end
	local engineVersion = tonumber(string.match(versionString, "%.(%d+)%."))
	return engineVersion ~= nil and engineVersion >= minEngineVersion
end

return {
	isEngineVersionAtLeast = isEngineVersionAtLeast,
	get = function(): boolean
		return isEngineVersionAtLeast(RunService:GetRobloxVersion(), FIntVoiceDebugTabMinEngineVersion)
	end,
}
