local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local Constants = require(script.Parent.Parent.Parent.Constants)

-- Deliberately the legacy getter form, not the preferred FFlagX value convention: many specs across
-- this component tree force this value per-test via VoiceDebugConsoleV2TestOverride and expect every
-- call site to observe the new value immediately, without re-requiring the module. A plain FFlagX
-- value would only be re-resolved via jest.resetModules(), which none of those specs do.
return function(): boolean
	local override = VoiceDebugConsoleV2TestOverride.get()
	if override ~= nil then
		return override
	end
	return game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab2)
end
