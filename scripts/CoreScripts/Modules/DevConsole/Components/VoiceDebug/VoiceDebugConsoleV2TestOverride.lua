--!strict

-- Test-only override consulted by GetFFlagVoiceDebugConsoleV2. Specs use it to force the V2 console on or
-- off regardless of whether the build reports the VoiceChatDevConsoleTab2Enabled engine feature. A
-- separate module (rather than a field on the getter itself) keeps the getter a plain callable function,
-- since Luau can't typecheck call sites of a __call-metatable table as a function.
local override: boolean? = nil

local function get(): boolean?
	return override
end

local function setForTesting(value: boolean?): boolean?
	local old = override
	override = value
	return old
end

return {
	get = get,
	setForTesting = setForTesting,
}
