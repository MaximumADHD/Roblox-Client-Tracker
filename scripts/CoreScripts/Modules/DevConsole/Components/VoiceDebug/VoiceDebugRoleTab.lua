--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

local Immutable = require(script.Parent.Parent.Parent.Immutable)

local MainViewVoiceDebug = require(script.Parent.MainViewVoiceDebug)
local getFFlagDevConsoleVoiceDebugPlayerVisible =
	require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)

local function makeRoleTab(viewerRole: VoiceDebugViewerRole.ViewerRole)
	return function(props)
		if not getFFlagDevConsoleVoiceDebugPlayerVisible() then
			return nil
		end
		return Roact.createElement(MainViewVoiceDebug, Immutable.JoinDictionaries(props, { viewerRole = viewerRole }))
	end
end

return {
	Player = makeRoleTab(VoiceDebugViewerRole.Player),
	Creator = makeRoleTab(VoiceDebugViewerRole.Creator),
}
