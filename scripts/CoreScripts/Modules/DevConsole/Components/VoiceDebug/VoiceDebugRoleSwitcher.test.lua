local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Store = require(CorePackages.Packages.Rodux).Store
local DataContext = require(script.Parent.Parent.DataContext)
require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible) -- defines the flag
require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher) -- defines the flag
local it: typeof(JestGlobals.it.skip) = if game:GetFastFlag("DevConsoleVoiceDebugRoleSwitcher")
	then JestGlobals.it
	else JestGlobals.it.skip

local MainViewVoiceDebug = require(script.Parent.MainViewVoiceDebug)
local VoiceDebugData = require(script.Parent.VoiceDebugData)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleSwitcher = require(script.Parent.VoiceDebugRoleSwitcher)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local oldOverride

beforeEach(function()
	oldOverride = VoiceDebugConsoleV2TestOverride.setForTesting(true)
end)

afterEach(function()
	VoiceDebugConsoleV2TestOverride.setForTesting(oldOverride)
end)

local Text = RoleConstants.Text

local function collectTexts(container: Instance): { string }
	local texts = {}
	for _, descendant in container:GetDescendants() do
		if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
			table.insert(texts, descendant.Text)
		end
	end
	return texts
end

local function hasText(texts: { string }, wanted: string): boolean
	return table.find(texts, wanted) ~= nil
end

local function renderSwitcher(tabRole, selectedRole): { string }
	local container = Instance.new("Frame")
	local handle = Roact.mount(
		Roact.createElement(VoiceDebugRoleSwitcher, {
			tabRole = tabRole,
			selectedRole = selectedRole,
			onRoleSelected = function() end,
		}),
		container
	)
	local texts = collectTexts(container)
	Roact.unmount(handle)
	return texts
end

local function withMainView(viewerRole, switcherFlagValue: boolean, callback: (Instance) -> ())
	local oldPlayerVisibleFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", true)
	local oldSwitcherFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", switcherFlagValue)
	local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

	local store = Store.new(function()
		return {
			MainView = {
				currTabIndex = 0,
				isDeveloperView = true,
			},
		}
	end)

	local container = Instance.new("Frame")
	local ok, result = pcall(function()
		local handle = Roact.mount(
			Roact.createElement(RoactRodux.StoreProvider, {
				store = store,
			}, {
				DataContext = Roact.createElement(DataContext.Provider, {
					value = { VoiceDebugData = VoiceDebugData.new() },
				}, {
					MainViewVoiceDebug = Roact.createElement(MainViewVoiceDebug, {
						size = UDim2.new(),
						tabList = {},
						viewerRole = viewerRole,
					}),
				}),
			}),
			container
		)
		callback(container)
		Roact.unmount(handle)
	end)

	game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisibleFlag)
	game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", oldSwitcherFlag)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

	if not ok then
		error(result)
	end
end

describe("VoiceDebugViewerRole permissions", function()
	it("lets a builder tab switch to every role", function()
		expect(VoiceDebugViewerRole.permittedRoles(nil)).toEqual({
			VoiceDebugViewerRole.Player,
			VoiceDebugViewerRole.Creator,
			VoiceDebugViewerRole.Builder,
		})
	end)

	it("lets a creator tab switch only between player and creator", function()
		expect(VoiceDebugViewerRole.permittedRoles(VoiceDebugViewerRole.Creator)).toEqual({
			VoiceDebugViewerRole.Player,
			VoiceDebugViewerRole.Creator,
		})
		expect(VoiceDebugViewerRole.isPermitted(VoiceDebugViewerRole.Creator, VoiceDebugViewerRole.Builder)).toBe(false)
	end)

	it("keeps a player tab on the player role", function()
		expect(VoiceDebugViewerRole.permittedRoles(VoiceDebugViewerRole.Player)).toEqual({
			VoiceDebugViewerRole.Player,
		})
		expect(VoiceDebugViewerRole.isPermitted(VoiceDebugViewerRole.Player, VoiceDebugViewerRole.Creator)).toBe(false)
	end)

	it("rejects a missing role", function()
		expect(VoiceDebugViewerRole.isPermitted(nil, nil)).toBe(false)
	end)

	it("applies a permitted override", function()
		expect(VoiceDebugViewerRole.resolveViewerRole(nil, VoiceDebugViewerRole.Player)).toBe(
			VoiceDebugViewerRole.Player
		)
		expect(VoiceDebugViewerRole.resolveViewerRole(VoiceDebugViewerRole.Creator, VoiceDebugViewerRole.Player)).toBe(
			VoiceDebugViewerRole.Player
		)
	end)

	it("ignores an override the tab does not permit", function()
		expect(VoiceDebugViewerRole.resolveViewerRole(VoiceDebugViewerRole.Player, VoiceDebugViewerRole.Creator)).toBe(
			VoiceDebugViewerRole.Player
		)
		expect(VoiceDebugViewerRole.resolveViewerRole(VoiceDebugViewerRole.Creator, VoiceDebugViewerRole.Builder)).toBe(
			VoiceDebugViewerRole.Creator
		)
	end)

	it("keeps the tab role when there is no override", function()
		expect(VoiceDebugViewerRole.resolveViewerRole(nil, nil)).toBeNil()
		expect(VoiceDebugViewerRole.resolveViewerRole(VoiceDebugViewerRole.Creator, nil)).toBe(
			VoiceDebugViewerRole.Creator
		)
	end)
end)

describe("VoiceDebugRoleSwitcher", function()
	it("shows every role on a builder tab", function()
		local texts = renderSwitcher(nil, VoiceDebugViewerRole.Builder)
		expect(hasText(texts, Text.RoleSwitcherPlayer)).toBe(true)
		expect(hasText(texts, Text.RoleSwitcherCreator)).toBe(true)
		expect(hasText(texts, Text.RoleSwitcherBuilder)).toBe(true)
	end)

	it("hides the builder role on a creator tab", function()
		local texts = renderSwitcher(VoiceDebugViewerRole.Creator, VoiceDebugViewerRole.Creator)
		expect(hasText(texts, Text.RoleSwitcherPlayer)).toBe(true)
		expect(hasText(texts, Text.RoleSwitcherCreator)).toBe(true)
		expect(hasText(texts, Text.RoleSwitcherBuilder)).toBe(false)
	end)

	it("renders nothing on a player tab", function()
		local texts = renderSwitcher(VoiceDebugViewerRole.Player, VoiceDebugViewerRole.Player)
		expect(#texts).toBe(0)
	end)
end)

describe("MainViewVoiceDebug role switcher", function()
	it("hides the switcher when its flag is off", function()
		withMainView(nil, false, function(container)
			local texts = collectTexts(container)
			expect(hasText(texts, Text.RoleSwitcherBuilder)).toBe(false)
			expect(hasText(texts, Text.RoleSwitcherPlayer)).toBe(false)
		end)
	end)

	it("hides the switcher on a player tab", function()
		withMainView(VoiceDebugViewerRole.Player, true, function(container)
			local texts = collectTexts(container)
			expect(hasText(texts, Text.RoleSwitcherPlayer)).toBe(false)
			expect(hasText(texts, Text.RoleSwitcherCreator)).toBe(false)
		end)
	end)

	it("shows every role on a builder tab", function()
		withMainView(nil, true, function(container)
			local texts = collectTexts(container)
			expect(hasText(texts, Text.RoleSwitcherPlayer)).toBe(true)
			expect(hasText(texts, Text.RoleSwitcherCreator)).toBe(true)
			expect(hasText(texts, Text.RoleSwitcherBuilder)).toBe(true)
			expect(hasText(texts, "Incoming bytes")).toBe(true)
		end)
	end)
end)
