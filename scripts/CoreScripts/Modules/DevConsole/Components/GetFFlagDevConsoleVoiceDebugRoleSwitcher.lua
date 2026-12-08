local getFFlagVoiceDebugConsoleV2 = require(script.Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)

game:DefineFastFlag("DevConsoleVoiceDebugRoleSwitcher", false)

return function()
	return game:GetFastFlag("DevConsoleVoiceDebugRoleSwitcher") and getFFlagVoiceDebugConsoleV2()
end
