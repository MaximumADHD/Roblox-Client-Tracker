local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Store = require(CorePackages.Packages.Rodux).Store
local DataContext = require(script.Parent.Parent.DataContext)
local MainViewVoiceDebug = require(script.Parent.MainViewVoiceDebug)
local VoiceDebugData = require(script.Parent.VoiceDebugData)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local function renderTexts(
	viewerRole,
	playerVisibleFlagValue: boolean,
	incomingStreams: number?,
	roleSwitcherFlagValue: boolean?
): { string }
	local oldPlayerVisibleFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", playerVisibleFlagValue)
	local oldRoleSwitcherFlag =
		game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", roleSwitcherFlagValue == true)
	local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

	local store = Store.new(function()
		return {
			MainView = {
				currTabIndex = 0,
				isDeveloperView = true,
			},
		}
	end)

	local voiceDebugData = VoiceDebugData.new()
	local statsData = voiceDebugData:getCurrentData()
	statsData.incomingStreams = incomingStreams

	local container = Instance.new("Frame")
	local ok, result = pcall(function()
		local handle = Roact.mount(
			Roact.createElement(RoactRodux.StoreProvider, {
				store = store,
			}, {
				DataContext = Roact.createElement(DataContext.Provider, {
					value = { VoiceDebugData = voiceDebugData },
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
		ReactRoblox.act(function()
			(voiceDebugData:Signal() :: any):Fire(statsData)
		end)

		local texts = {}
		for _, descendant in container:GetDescendants() do
			if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
				table.insert(texts, descendant.Text)
			end
		end
		Roact.unmount(handle)
		return texts
	end)

	game:SetFastFlagForTesting("DevConsoleVoiceDebugRoleSwitcher", oldRoleSwitcherFlag)
	game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisibleFlag)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

	if not ok then
		error(result)
	end
	return result
end

local function hasText(texts: { string }, wanted: string): boolean
	return table.find(texts, wanted) ~= nil
end

describe("MainViewVoiceDebug role views", function()
	it("renders the role view when only the role switcher flag is on", function()
		local texts = renderTexts(VoiceDebugViewerRole.Player, false, nil, true)
		expect(hasText(texts, RoleConstants.Text.HearingCaption)).toBe(true)
		expect(hasText(texts, "Round-trip")).toBe(false)
	end)

	it("renders the full view for a role tab when the flag is off", function()
		local texts = renderTexts(VoiceDebugViewerRole.Player, false)
		expect(hasText(texts, "Round-trip")).toBe(true)
		expect(hasText(texts, "Incoming bytes")).toBe(true)
		expect(hasText(texts, RoleConstants.Text.HearingCaption)).toBe(false)
	end)

	it("renders the full view when no role is given, even with the flag on", function()
		local texts = renderTexts(nil, true)
		expect(hasText(texts, "Incoming bytes")).toBe(true)
		expect(hasText(texts, RoleConstants.Text.ConnectionSubCaptionCreator)).toBe(false)
	end)

	it("renders the player summary without raw metric rows", function()
		local texts = renderTexts(VoiceDebugViewerRole.Player, true)
		expect(hasText(texts, RoleConstants.Text.HearingCaption)).toBe(true)
		expect(hasText(texts, RoleConstants.Text.VoiceConnectionLabel)).toBe(true)
		expect(hasText(texts, "Round-trip")).toBe(false)
		expect(hasText(texts, "Round-trip time")).toBe(false)
		expect(hasText(texts, RoleConstants.Text.TransportTitle)).toBe(false)
	end)

	it("does not claim the mic is disconnected before any stream count has arrived", function()
		local texts = renderTexts(VoiceDebugViewerRole.Player, true)
		expect(hasText(texts, RoleConstants.Text.NoMicConnected)).toBe(false)
		expect(hasText(texts, RoleConstants.Text.MicConnected)).toBe(false)
	end)

	it("renders the player Hearing value in singular and plural form", function()
		local singular = renderTexts(VoiceDebugViewerRole.Player, true, RoleConstants.SINGULAR_COUNT)
		local plural = renderTexts(VoiceDebugViewerRole.Player, true, RoleConstants.SINGULAR_COUNT + 2)
		expect(
			hasText(
				singular,
				string.format(RoleConstants.Text.HearingValueSingularFormat, RoleConstants.SINGULAR_COUNT)
			)
		).toBe(true)
		expect(hasText(plural, string.format(RoleConstants.Text.HearingValueFormat, RoleConstants.SINGULAR_COUNT + 2))).toBe(
			true
		)
	end)

	it("renders creator aggregates without builder-only rows", function()
		local texts = renderTexts(VoiceDebugViewerRole.Creator, true)
		expect(hasText(texts, "Round-trip")).toBe(true)
		expect(hasText(texts, "Round-trip time")).toBe(true)
		expect(hasText(texts, RoleConstants.Text.TransportTitle)).toBe(true)
		expect(hasText(texts, "Incoming bytes")).toBe(false)
		expect(hasText(texts, "Incoming FEC packets")).toBe(false)
		expect(hasText(texts, "Concealment events")).toBe(false)
	end)
end)
