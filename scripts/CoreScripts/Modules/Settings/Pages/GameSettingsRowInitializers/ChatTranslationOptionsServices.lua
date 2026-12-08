-- Tests replace this module to supply fake services, since the CoreScripts test suite can't spy on game:GetService.
return {
	TextChatService = game:GetService("TextChatService"),
	HttpService = game:GetService("HttpService"),
	Players = game:GetService("Players"),
	GameSettings = UserSettings().GameSettings,
}
