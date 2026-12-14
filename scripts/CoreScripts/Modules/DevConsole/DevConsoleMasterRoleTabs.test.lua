local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect

local VoiceChatServiceManager = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceDebugRoleTab = require(script.Parent.Components.VoiceDebug.VoiceDebugRoleTab)
local MainViewVoiceDebug = require(script.Parent.Components.VoiceDebug.MainViewVoiceDebug)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.Components.VoiceDebug.VoiceDebugConsoleV2TestOverride)
local oldConsoleV2FlagForRequire = VoiceDebugConsoleV2TestOverride.setForTesting(true)
local DevConsoleMasterKlass = require(script.Parent.Parent.DevConsoleMaster).Klass
VoiceDebugConsoleV2TestOverride.setForTesting(oldConsoleV2FlagForRequire)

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

describe("DevConsoleVoiceDebugPlayerVisible role tabs", function()
	local function runRoleTabScenario(playerVisibleFlagValue: boolean, isDeveloper: boolean, isEmployee: boolean?)
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		local available = true
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return available
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end
		local oldPlayerVisibleFlag =
			game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", playerVisibleFlagValue)
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

		local instance = nil
		local ok, voiceDebugEntry = pcall(function()
			instance = DevConsoleMasterKlass.new()
			instance.isEmployee = isEmployee == true
			instance.isDeveloperTabListActive = isDeveloper
			instance:SetVisibility(true)
			instance:refreshTabList()
			return instance.store:getState().MainView.tabList.VoiceDebug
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
			error(voiceDebugEntry, ERROR_LEVEL_NO_POSITION_INFO)
		end

		return voiceDebugEntry
	end

	it("gives a developer session the Creator view with the flag on", function()
		local entry = runRoleTabScenario(true, true)
		expect(entry).never.toBeNil()
		expect(entry.tab).toBe(VoiceDebugRoleTab.Creator)
	end)

	it("gives a developer session no Voice Debug tab with the flag off", function()
		expect(runRoleTabScenario(false, true)).toBeNil()
	end)

	it("gives an employee session the full Voice Debug view, not the Creator view, with the flag on", function()
		local entry = runRoleTabScenario(true, true, true)
		expect(entry).never.toBeNil()
		expect(entry.tab).toBe(MainViewVoiceDebug)
	end)

	it("gives a player session the Player view with the flag on", function()
		local entry = runRoleTabScenario(true, false)
		expect(entry).never.toBeNil()
		expect(entry.tab).toBe(VoiceDebugRoleTab.Player)
	end)

	it("dispatches a new developer tab list when Voice Debug becomes available", function()
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		local available = false
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return available
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end
		local oldPlayerVisibleFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", true)
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

		local instance = nil
		local ok, result = pcall(function()
			instance = DevConsoleMasterKlass.new()
			instance.isDeveloperTabListActive = true
			instance:SetVisibility(true)
			instance:refreshTabList()
			local before = instance.store:getState().MainView.tabList
			available = true
			instance:refreshVoiceDevConsoleAvailability()
			local after = instance.store:getState().MainView.tabList
			return { before = before, after = after }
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
			error(result, ERROR_LEVEL_NO_POSITION_INFO)
		end
		expect(result.before.VoiceDebug).toBeNil()
		expect(result.after.VoiceDebug).never.toBeNil()
		expect(result.after).never.toBe(result.before)
	end)

	it("dispatches a new player tab list when Voice Debug becomes available", function()
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		local available = false
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return available
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end
		local oldPlayerVisibleFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", true)
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

		local instance = nil
		local ok, result = pcall(function()
			instance = DevConsoleMasterKlass.new()
			instance.isDeveloperTabListActive = false
			instance:SetVisibility(true)
			local before = instance.store:getState().MainView.tabList
			available = true
			instance:refreshVoiceDevConsoleAvailability()
			local after = instance.store:getState().MainView.tabList
			return { before = before, after = after }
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
			error(result, ERROR_LEVEL_NO_POSITION_INFO)
		end
		expect(result.before.VoiceDebug).toBeNil()
		expect(result.after.VoiceDebug).never.toBeNil()
		expect(result.after).never.toBe(result.before)
	end)

	it("gives an employee tab list without layoutOrder gaps so index-based dropdowns list every tab", function()
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		local available = false
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return available
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end
		local oldPlayerVisibleFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", true)
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

		local instance = nil
		local ok, result = pcall(function()
			instance = DevConsoleMasterKlass.new()
			instance.isEmployee = true
			instance:SetVisibility(true)
			local before = instance.store:getState().MainView.tabList
			available = true
			instance:refreshVoiceDevConsoleAvailability()
			local after = instance.store:getState().MainView.tabList
			return { before = before, after = after }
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
			error(result, ERROR_LEVEL_NO_POSITION_INFO)
		end
		local orders = {}
		for name, tab in result.after do
			if name ~= "RequestOrchestrator" then
				table.insert(orders, tab.layoutOrder)
			end
		end
		table.sort(orders)
		expect(result.after.VoiceDebug).never.toBeNil()
		for index, order in orders do
			expect(order).toBe(index)
		end
	end)

	it("keeps the master layoutOrder for the employee Voice Debug tab while the player-visible flag is off", function()
		local originalVoiceChatAvailable = VoiceChatServiceManager.VoiceChatAvailable
		local originalAsyncInit = VoiceChatServiceManager.asyncInit
		local available = false
		VoiceChatServiceManager.VoiceChatAvailable = function()
			return available
		end
		VoiceChatServiceManager.asyncInit = function()
			return mockResolvedPromise()
		end
		local oldPlayerVisibleFlag = game:SetFastFlagForTesting("DevConsoleVoiceDebugPlayerVisible", false)
		local oldConsoleV2Flag = VoiceDebugConsoleV2TestOverride.setForTesting(true)

		local instance = nil
		local ok, result = pcall(function()
			instance = DevConsoleMasterKlass.new()
			instance.isEmployee = true
			instance:SetVisibility(true)
			local before = instance.store:getState().MainView.tabList
			available = true
			instance:refreshVoiceDevConsoleAvailability()
			local after = instance.store:getState().MainView.tabList
			return { before = before, after = after }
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
			error(result, ERROR_LEVEL_NO_POSITION_INFO)
		end
		local maxBaseLayoutOrder = 0
		for name, tab in result.after do
			if name ~= "VoiceDebug" and name ~= "RequestOrchestrator" and tab.layoutOrder > maxBaseLayoutOrder then
				maxBaseLayoutOrder = tab.layoutOrder
			end
		end
		expect(result.after.VoiceDebug.layoutOrder).toBe(maxBaseLayoutOrder + 2)
	end)
end)
