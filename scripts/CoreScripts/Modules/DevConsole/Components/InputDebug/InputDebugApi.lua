--!strict
-- The Input Debug tab's only caller of InputDebugService. Require only when the InputDebugDevConsole engine
-- feature is on: engines without InputDebugService throw on the lookup below.

local InputDebugUtils = require(script.Parent.InputDebugUtils)

export type InputDebugApi = {
	-- The device and state lists stay empty until monitoring is enabled.
	setMonitoringEnabled: (boolean) -> (),
	getDevices: () -> { InputDebugUtils.InputDebugDevice },
	getStates: () -> InputDebugUtils.InputDebugStates,
}

type InputDebugService = {
	SetDeviceMonitoringEnabled: (self: InputDebugService, enabled: boolean) -> (),
	GetDevices: (self: InputDebugService) -> { InputDebugUtils.InputDebugDevice },
	GetDeviceStates: (self: InputDebugService) -> InputDebugUtils.InputDebugStates,
}

-- Pass a string variable rather than a literal so Luau does not fail service-name lookup on engines
-- that predate InputDebugService.
local INPUT_DEBUG_SERVICE_NAME: string = "InputDebugService"
local rawInputDebugService: unknown = game:GetService(INPUT_DEBUG_SERVICE_NAME)
local InputDebugService = rawInputDebugService :: InputDebugService

local InputDebugApi: InputDebugApi = {
	setMonitoringEnabled = function(enabled: boolean)
		InputDebugService:SetDeviceMonitoringEnabled(enabled)
	end,

	getDevices = function()
		return InputDebugService:GetDevices()
	end,

	getStates = function()
		return InputDebugService:GetDeviceStates()
	end,
}

return InputDebugApi
