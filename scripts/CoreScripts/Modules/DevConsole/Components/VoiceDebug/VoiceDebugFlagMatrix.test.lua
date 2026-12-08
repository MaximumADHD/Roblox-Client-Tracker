local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local getPlayerVisible = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local getRoleSwitcher = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local V2Override = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local Role = require(script.Parent.VoiceDebugViewerRole)

describe("FlagMatrix", function()
	for _, v2 in { true, false } do
		for _, pv in { true, false } do
			for _, rs in { true, false } do
				it(string.format("v2=%s playerVisible=%s roleSwitcher=%s", tostring(v2), tostring(pv), tostring(rs)), function()
					local oldPv = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", pv)
					local oldRs = game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", rs)
					local oldV2 = V2Override.setForTesting(v2)

					local pvOn = pv and v2
					local rsOn = rs and v2
					local viewsOn = pvOn or rsOn
					expect(getPlayerVisible()).toBe(pvOn)
					expect(getRoleSwitcher()).toBe(rsOn)
					expect(Role.isRoleView(Role.Creator)).toBe(viewsOn)
					expect(Role.isRoleView(Role.Player)).toBe(viewsOn)
					expect(Role.isRoleView(Role.Builder)).toBe(false)
					expect(Role.resolveTabRole(Role.Creator)).toBe(if viewsOn then Role.Creator else Role.Builder)
					expect(#Role.permittedRoles(Role.Builder)).toBe(if rsOn then 3 else 0)
					expect(#Role.permittedRoles(Role.Creator)).toBe(if rsOn then 2 else 0)
					expect(#Role.permittedRoles(Role.Player)).toBe(if rsOn then 1 else 0)
					expect(Role.isPermitted(Role.Creator, Role.Player)).toBe(rsOn)
					expect(Role.isPermitted(Role.Player, Role.Creator)).toBe(false)
					expect(Role.resolveViewerRole(Role.Creator, Role.Player)).toBe(if rsOn then Role.Player else nil)
					expect(Role.resolveViewerRole(Role.Player, Role.Creator)).toBe(if rsOn then Role.Player else nil)

					V2Override.setForTesting(oldV2)
					game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", oldRs)
					game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPv)
				end)
			end
		end
	end
end)
