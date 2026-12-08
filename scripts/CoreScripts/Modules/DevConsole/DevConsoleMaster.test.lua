local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)

local VoiceChatServiceManager = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceDebugConsoleV2TestOverride = require(script.Parent.Components.VoiceDebug.VoiceDebugConsoleV2TestOverride)

local overrideBeforeTest: boolean?
beforeEach(function()
	overrideBeforeTest = VoiceDebugConsoleV2TestOverride.setForTesting(nil)
end)
afterEach(function()
	VoiceDebugConsoleV2TestOverride.setForTesting(overrideBeforeTest)
end)

local oldConsoleV2FlagForRequire = VoiceDebugConsoleV2TestOverride.setForTesting(true)
local DevConsoleMasterModule = require(script.Parent.Parent.DevConsoleMaster)
local DevConsoleMasterKlass = DevConsoleMasterModule.Klass
VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2FlagForRequire)

-- Passed to error() when re-throwing a caught error below: level 0 means don't prepend
-- "file:line:" -- the pcall'd error value has already been through that once and may not
-- even be a string (a re-thrown table error, for instance), so adding position info again
-- would be wrong here.
local ERROR_LEVEL_NO_POSITION_INFO = 0

local function mockResolvedPromise()
	local promise = {}
	function promise:andThen(callback)
		callback()
		return self
	end
	function promise:catch(_callback)
		return self
	end
	return promise
end

describe("VoiceDebugConsoleV2 (reopen-refresh)", function()
	local function runAvailabilityFlipScenario(consoleV2FlagValue: boolean)
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		local available = false
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return available
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end

		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(consoleV2FlagValue)

		local instance = nil

		local ok, hasVoiceDebugAfterFirstOpen, hasVoiceDebugAfterReopen = pcall(function()
			instance = DevConsoleMasterKlass.new()
			-- VoiceDebug is admin/employee-only (NEW_ADMIN_TABS, merged in via getAdminTabList()),
			-- not exposed to a game's own developers via DEV_TAB_LIST -- isEmployee is what
			-- actually routes refreshTabList() to the admin tab list below.
			instance.isEmployee = true

			instance:SetVisibility(true)
			local afterFirstOpen = instance.store:getState().MainView.tabList.VoiceDebug ~= nil

			available = true
			instance:SetVisibility(true)
			local afterReopen = instance.store:getState().MainView.tabList.VoiceDebug ~= nil

			return afterFirstOpen, afterReopen
		end)

		if instance and instance.element then
			Roact.unmount(instance.element)
		end

		if instance then
			-- Run the corrective refresh while the mocks (available = false) are still
			-- installed so it settles synchronously, before restoring the originals --
			-- otherwise it goes through the real async VoiceChatServiceManager:asyncInit()
			-- and the reset isn't guaranteed to land before the next test runs.
			available = false
			instance:refreshVoiceDevConsoleAvailability()
		end
		VoiceChatServiceManager.VoiceChatAvailable = originalVoiceChatAvailable
		VoiceChatServiceManager.asyncInit = originalAsyncInit
		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

		if not ok then
			error(hasVoiceDebugAfterFirstOpen, ERROR_LEVEL_NO_POSITION_INFO)
		end

		return hasVoiceDebugAfterFirstOpen, hasVoiceDebugAfterReopen
	end

	it(
		"re-checks and re-dispatches the tab list on a second SetVisibility(true) call when the flag is on",
		function()
			local hasVoiceDebugAfterFirstOpen, hasVoiceDebugAfterReopen = runAvailabilityFlipScenario(true)

			expect(hasVoiceDebugAfterFirstOpen).toBe(false)
			expect(hasVoiceDebugAfterReopen).toBe(true)
		end
	)

	it("keeps the old no-recheck behavior when the flag is off", function()
		local hasVoiceDebugAfterFirstOpen, hasVoiceDebugAfterReopen = runAvailabilityFlipScenario(false)

		expect(hasVoiceDebugAfterFirstOpen).toBe(false)
		expect(hasVoiceDebugAfterReopen).toBe(false)
	end)
end)

describe("Start() routing on first visibility change", function()
	local function withMockedMasterStart(callback)
		local originalMasterStart = DevConsoleMasterModule.Start
		local masterStartCalled = false
		DevConsoleMasterModule.Start = function(...)
			masterStartCalled = true
		end

		local ok, err = pcall(callback)

		DevConsoleMasterModule.Start = originalMasterStart

		if not ok then
			error(err, ERROR_LEVEL_NO_POSITION_INFO)
		end

		return masterStartCalled
	end

	local function withMockedVoiceChatAvailability(callback)
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return false
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end

		local results = table.pack(pcall(callback))

		VoiceChatServiceManager.VoiceChatAvailable = originalVoiceChatAvailable
		VoiceChatServiceManager.asyncInit = originalAsyncInit

		if not results[1] then
			error(results[2], ERROR_LEVEL_NO_POSITION_INFO)
		end

		return results[2]
	end

	it("ToggleVisibility starts self, not the module singleton, when getFFlagVoiceDebugConsoleV2 is on", function()
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local instance = nil

		local masterStartCalled = withMockedVoiceChatAvailability(function()
			return withMockedMasterStart(function()
				instance = DevConsoleMasterKlass.new()
				instance:ToggleVisibility()
			end)
		end)

		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

		expect(masterStartCalled).toBe(false)
		expect(instance.init).toBe(true)

		if instance.element then
			Roact.unmount(instance.element)
		end
	end)

	it("ToggleVisibility starts the module singleton, not self, when getFFlagVoiceDebugConsoleV2 is off", function()
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(false)
		local instance = nil

		local masterStartCalled = withMockedMasterStart(function()
			instance = DevConsoleMasterKlass.new()
			instance:ToggleVisibility()
		end)

		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

		expect(masterStartCalled).toBe(true)
		expect(instance.init).toBe(false)

		if instance.element then
			Roact.unmount(instance.element)
		end
	end)

	it("SetVisibility starts self, not the module singleton, when getFFlagVoiceDebugConsoleV2 is on", function()
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)
		local instance = nil

		local masterStartCalled = withMockedVoiceChatAvailability(function()
			return withMockedMasterStart(function()
				instance = DevConsoleMasterKlass.new()
				instance:SetVisibility(true)
			end)
		end)

		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

		expect(masterStartCalled).toBe(false)
		expect(instance.init).toBe(true)

		if instance.element then
			Roact.unmount(instance.element)
		end
	end)

	it("SetVisibility starts the module singleton, not self, when getFFlagVoiceDebugConsoleV2 is off", function()
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(false)
		local instance = nil

		local masterStartCalled = withMockedMasterStart(function()
			instance = DevConsoleMasterKlass.new()
			instance:SetVisibility(true)
		end)

		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

		expect(masterStartCalled).toBe(true)
		expect(instance.init).toBe(false)

		if instance.element then
			Roact.unmount(instance.element)
		end
	end)
end)

-- DevConsoleVoiceDebugPlayerVisible: sole gate for whether a plain player's own
-- PLAYER_TAB_LIST includes Voice Debug (Log/Memory/VoiceDebug when on, Log/Memory only when
-- off -- byte-for-byte the pre-Voice-Debug behavior). No player action required -- every
-- prerequisite (V2, the engine feature, voice availability) works the same way it does for
-- DEV_TAB_LIST/ADMIN_TAB_LIST's own VoiceDebug keys.
-- Deliberately leaves isEmployee/isDeveloperTabListActive at their .new() defaults (both
-- false) except in the last guard-check test, so refreshPlayerVoiceDebugTab() itself is what's
-- under test, not refreshTabList()'s unrelated branches.
describe("DevConsoleVoiceDebugPlayerVisible (flag-gated player tab)", function()
	local function runPlayerTabScenario(
		playerVisibleFlagValue: boolean,
		consoleV2FlagValue: boolean,
		voiceAvailable: boolean
	): boolean
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		local available = voiceAvailable
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return available
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end

		local oldPlayerVisibleFlag =
			game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", playerVisibleFlagValue)
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(consoleV2FlagValue)

		-- See runAvailabilityFlipScenario's identical comment above for why this whole scenario
		-- runs inside a pcall with an unconditional restore block below.
		local instance = nil
		local ok, hasPlayerVoiceDebug = pcall(function()
			instance = DevConsoleMasterKlass.new()
			instance.isEmployee = false
			instance.isDeveloperTabListActive = false

			instance:SetVisibility(true) -- Start() -> refreshVoiceDevConsoleAvailability() -> apply()
			instance.isEmployee = false
			instance.isDeveloperTabListActive = false

			return instance.store:getState().MainView.tabList.VoiceDebug ~= nil
		end)

		if instance and instance.element then
			Roact.unmount(instance.element)
		end

		if instance then
			available = false
			instance:refreshVoiceDevConsoleAvailability()
		end
		VoiceChatServiceManager.VoiceChatAvailable = originalVoiceChatAvailable
		VoiceChatServiceManager.asyncInit = originalAsyncInit
		game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisibleFlag)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

		if not ok then
			error(hasPlayerVoiceDebug, 0)
		end

		return hasPlayerVoiceDebug
	end

	it("shows Log, Memory, and VoiceDebug (3 tabs) with the flag on, V2 on, and voice available", function()
		expect(runPlayerTabScenario(true, true, true)).toBe(true)
	end)

	-- The exact pre-Voice-Debug behavior: flag off means only Log and Memory show,
	-- regardless of every other prerequisite being satisfied.
	it("shows only Log and Memory (2 tabs) when the flag is off", function()
		expect(runPlayerTabScenario(false, true, true)).toBe(false)
	end)

	it("shows only Log and Memory (2 tabs) when the flag is on but voice isn't available yet", function()
		expect(runPlayerTabScenario(true, true, false)).toBe(false)
	end)

	it(
		"shows only Log and Memory (2 tabs) when the flag is on but V2 is off (stacked gate, not a replacement)",
		function()
			expect(runPlayerTabScenario(true, false, true)).toBe(false)
		end
	)

	-- Regression guard: this flag must never affect an employee/developer session's own tab
	-- list. Checks for a DEV_TAB_LIST-only tab (Network) rather than VoiceDebug's presence/absence,
	-- since VoiceDebug is admin/employee-only (NEW_ADMIN_TABS) and never lives on DEV_TAB_LIST at
	-- all -- what matters here is that the dispatched list is still DEV_TAB_LIST, not PLAYER_TAB_LIST.
	it("does not affect an employee/dev session's own tab list", function()
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		local available = true
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return available
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end
		local oldPlayerVisibleFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", true)
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

		local instance = nil
		local ok, stillHasDevOnlyTab = pcall(function()
			instance = DevConsoleMasterKlass.new()
			instance.isDeveloperTabListActive = true
			instance:SetVisibility(true)
			instance:refreshTabList() -- no real ClientReplicator in this test to fire the dispatch itself
			instance:refreshPlayerVoiceDebugTab()

			return instance.store:getState().MainView.tabList.Network ~= nil
		end)

		if instance and instance.element then
			Roact.unmount(instance.element)
		end

		if instance then
			available = false
			instance:refreshVoiceDevConsoleAvailability()
		end
		VoiceChatServiceManager.VoiceChatAvailable = originalVoiceChatAvailable
		VoiceChatServiceManager.asyncInit = originalAsyncInit
		game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisibleFlag)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

		if not ok then
			error(stillHasDevOnlyTab, 0)
		end

		expect(stillHasDevOnlyTab).toBe(true)
	end)

	it("does not replace a legacy admin session's tab list", function()
		local oldPlayerVisibleFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", true)
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

		local instance = nil
		local ok, result = pcall(function()
			instance = DevConsoleMasterKlass.new()
			local dispatchCount = 0
			local realDispatch = instance.store.dispatch
			instance.store.dispatch = function(store, action)
				dispatchCount += 1
				return realDispatch(store, action)
			end

			instance.isLegacyAdmin = true
			instance:refreshPlayerVoiceDebugTab()
			local dispatchesAsLegacyAdmin = dispatchCount

			instance.isLegacyAdmin = false
			instance:refreshPlayerVoiceDebugTab()
			return { legacyAdmin = dispatchesAsLegacyAdmin, plainPlayer = dispatchCount - dispatchesAsLegacyAdmin }
		end)

		if instance and instance.element then
			Roact.unmount(instance.element)
		end
		game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", oldPlayerVisibleFlag)
		VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2Flag)

		if not ok then
			error(result, 0)
		end

		expect(result.legacyAdmin).toBe(0)
		expect(result.plainPlayer).toBe(1)
	end)
end)
