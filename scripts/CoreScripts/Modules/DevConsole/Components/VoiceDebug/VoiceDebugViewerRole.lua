--!strict
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local getFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)

export type ViewerRole = "player" | "creator" | "builder"

local PLAYER: ViewerRole = "player"
local CREATOR: ViewerRole = "creator"
local BUILDER: ViewerRole = "builder"

local PERMITTED_ROLES: { [ViewerRole]: { ViewerRole } } = {
	[PLAYER] = { PLAYER },
	[CREATOR] = { PLAYER, CREATOR },
	[BUILDER] = { PLAYER, CREATOR, BUILDER },
}

local function isRoleView(role: ViewerRole?): boolean
	if not shouldShowVoiceDebugRoleViews() then
		return false
	end
	return role == PLAYER or role == CREATOR
end

local function resolveTabRole(tabRole: ViewerRole?): ViewerRole
	if not shouldShowVoiceDebugRoleViews() then
		return BUILDER
	end
	return tabRole or BUILDER
end

local function permittedRoles(tabRole: ViewerRole?): { ViewerRole }
	if not getFFlagDevConsoleVoiceDebugRoleSwitcher() then
		return {}
	end
	return PERMITTED_ROLES[tabRole or BUILDER] or { PLAYER }
end

local function isPermitted(tabRole: ViewerRole?, role: ViewerRole?): boolean
	if not getFFlagDevConsoleVoiceDebugRoleSwitcher() then
		return false
	end
	if role == nil then
		return false
	end
	return table.find(permittedRoles(tabRole), role) ~= nil
end

local function resolveViewerRole(tabRole: ViewerRole?, override: ViewerRole?): ViewerRole?
	if not getFFlagDevConsoleVoiceDebugRoleSwitcher() then
		return nil
	end
	if isPermitted(tabRole, override) then
		return override
	end
	return tabRole
end

type VoiceDebugViewerRoleModule = {
	Player: ViewerRole,
	Creator: ViewerRole,
	Builder: ViewerRole,
	isRoleView: (role: ViewerRole?) -> boolean,
	resolveTabRole: (tabRole: ViewerRole?) -> ViewerRole,
	permittedRoles: (tabRole: ViewerRole?) -> { ViewerRole },
	isPermitted: (tabRole: ViewerRole?, role: ViewerRole?) -> boolean,
	resolveViewerRole: (tabRole: ViewerRole?, override: ViewerRole?) -> ViewerRole?,
}

local VoiceDebugViewerRole: VoiceDebugViewerRoleModule = {
	Player = PLAYER,
	Creator = CREATOR,
	Builder = BUILDER,
	isRoleView = isRoleView,
	resolveTabRole = resolveTabRole,
	permittedRoles = permittedRoles,
	isPermitted = isPermitted,
	resolveViewerRole = resolveViewerRole,
}

return VoiceDebugViewerRole
