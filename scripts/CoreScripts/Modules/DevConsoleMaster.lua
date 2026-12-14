--!nonstrict
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")

local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)

local DevConsole = script.Parent.DevConsole
local Constants = require(DevConsole.Constants)

local Components = DevConsole.Components
local DevConsoleWindow = require(Components.DevConsoleWindow)
local DataProvider = require(Components.DataProvider)
local Log = require(Components.Log.MainViewLog)
local Memory = require(Components.Memory.MainViewMemory)
local Network = require(Components.Network.MainViewNetwork)
local Scripts = require(Components.Scripts.MainViewScripts)
local DataStores = require(Components.DataStores.MainViewDataStores)
local ServerStats = require(Components.ServerStats.MainViewServerStats)
local ActionBindings = require(Components.ActionBindings.MainViewActionBindings)
local ServerJobs = require(Components.ServerJobs.MainViewServerJobs)
local MicroProfiler = require(Components.MicroProfiler.MainViewMicroProfiler)
local ScriptProfiler = require(Components.ScriptProfiler.MainViewScriptProfiler)
local DebugVisualizations = require(Components.DebugVisualizations.MainViewDebugVisualizations)
local LuauHeap = require(Components.LuauHeap.MainViewLuauHeap)
local VoiceChat = require(Components.VoiceChat.MainViewVoiceChat)
local VoiceDebug = require(Components.VoiceDebug.MainViewVoiceDebug)
local getFFlagVoiceDebugConsoleV2 = require(Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local IsVoiceDebugTabEngineVersionSupported = require(Components.VoiceDebug.IsVoiceDebugTabEngineVersionSupported)
local getFFlagDevConsoleVoiceDebugPlayerVisible = require(Components.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugRoleTab = require(Components.VoiceDebug.VoiceDebugRoleTab)
local VoiceDebugRoleConstants = require(Components.VoiceDebug.VoiceDebugRoleConstants)
local RequestOrchestrator = require(Components.RequestOrchestrator.MainViewRequestOrchestrator)

local RCCProfilerDataCompleteListener = require(Components.MicroProfiler.RCCProfilerDataCompleteListener)
local getClientReplicator = require(DevConsole.Util.getClientReplicator)

local MainView = require(DevConsole.Reducers.MainView)
local DevConsoleReducer = require(DevConsole.Reducers.DevConsoleReducer)

local Actions = DevConsole.Actions
local SetDevConsoleVisibility = require(Actions.SetDevConsoleVisibility)
local SetTabList = require(Actions.SetTabList)

local MiddleWare = DevConsole.MiddleWare
local DevConsoleAnalytics = require(MiddleWare.DevConsoleAnalytics)

local PlayerPermissionsModule = require(CoreGui.RobloxGui.Modules.PlayerPermissionsModule)

local ScriptProfilerEngineFeature = game:GetEngineFeature("ScriptProfiler")

local FFlagDevConsoleRequestOrchestratorTab = game:DefineFastFlag("DevConsoleRequestOrchestratorTab2", false)
local FFlagDevConsoleAdminSeesDevTabs = game:DefineFastFlag("DevConsoleAdminSeesDevTabs", false)
-- Tracks the engine's FFlagInputDebugDevConsole, which also gates the InputDebugService APIs the tab calls.
local inputDebugTabEnabled = game:GetEngineFeature("InputDebugDevConsole")
local inputDebugLayoutOffset = if inputDebugTabEnabled then 1 else 0
local InputDebug = if inputDebugTabEnabled then require(Components.InputDebug.MainViewInputDebug) else nil :: never

local VoiceChatServiceManager = require(CoreGui.RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

local voiceDevConsoleAvailable = false

local DEV_TAB_LIST = {
	Log = {
		tab = Log,
		layoutOrder = 1,
		hasClientServer = true,
	},
	Memory = {
		tab = Memory,
		layoutOrder = 2,
		hasClientServer = true,
	},
	Network = {
		tab = Network,
		layoutOrder = 3,
		hasClientServer = true,
	},
	Scripts = {
		tab = Scripts,
		layoutOrder = 4,
	},
	DataStores = {
		tab = DataStores,
		layoutOrder = 5,
	},
	ServerStats = {
		tab = ServerStats,
		layoutOrder = 6,
	},
	ActionBindings = {
		tab = ActionBindings,
		layoutOrder = 7,
	},
	ServerJobs = {
		tab = ServerJobs,
		layoutOrder = 8,
	},
	MicroProfiler = {
		tab = MicroProfiler,
		layoutOrder = 9,
	},
	DebugVisualizations = {
		tab = DebugVisualizations,
		layoutOrder = 10,
	},
	ScriptProfiler = if ScriptProfilerEngineFeature
		then {
			tab = ScriptProfiler,
			layoutOrder = 11,
		}
		else nil,
	LuauHeap = {
		tab = LuauHeap,
		layoutOrder = 12,
	},
	["Input Debug"] = if inputDebugTabEnabled
		then {
			tab = InputDebug,
			layoutOrder = 13,
		}
		else nil,
}

local ADMIN_TAB_LIST = {
	Log = {
		tab = Log,
		layoutOrder = 1,
	},
	Memory = {
		tab = Memory,
		layoutOrder = 2,
	},
	ScriptProfiler = if ScriptProfilerEngineFeature
		then {
			tab = ScriptProfiler,
			layoutOrder = 3,
		}
		else nil,
	LuauHeap = {
		tab = LuauHeap,
		layoutOrder = 4,
	},
	-- Legacy tab. getFFlagVoiceDebugConsoleV2() follows the same engine feature, so this resolves only
	-- when VoiceDebugConsoleV2TestOverride forces V2 off. It deliberately uses the synchronous
	-- VoiceChatServiceManager:canUseService(), not the async voiceDevConsoleAvailable.
	VoiceChat = if not getFFlagVoiceDebugConsoleV2()
			and game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab)
			and VoiceChatServiceManager
			and VoiceChatServiceManager:canUseService()
		then {
			tab = VoiceChat,
			layoutOrder = 5,
		}
		else nil,
}

-- VoiceDebug is deliberately absent (nil) here at load time -- populated lazily once voice
-- availability resolves rather than baked into the table literal (same reasoning as
-- DEV_TAB_LIST/ADMIN_TAB_LIST's own VoiceDebug keys). See refreshPlayerVoiceDebugTab() below,
-- which is the sole writer of this key: shows automatically once
-- FFlagDevConsoleVoiceDebugPlayerVisible is on and voice has finished initializing -- no player
-- action required.
local PLAYER_TAB_LIST = {
	Log = {
		tab = Log,
		layoutOrder = 1,
	},
	Memory = {
		tab = Memory,
		layoutOrder = 2,
	},
}

-- Admin/employee-only tabs appended to DEV_TAB_LIST for admins (see getAdminTabList).
-- To expose a new admin-only tab, add an entry here; isEnabled is optional and gates
-- the tab at call-time (omit for an always-on tab). layoutOrder values sit above the
-- developer tabs (1–12, or 1–13 with Input Debug) so admin tabs render after them.
local NEW_ADMIN_TABS = {
	VoiceChat = {
		tab = VoiceChat,
		layoutOrder = 13 + inputDebugLayoutOffset,
		isEnabled = function()
			-- Same as ADMIN_TAB_LIST.VoiceChat above: reachable only when the V2 override is off.
			return not getFFlagVoiceDebugConsoleV2()
				and game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab)
				and VoiceChatServiceManager ~= nil
				and VoiceChatServiceManager:canUseService()
		end,
	},
	-- Admin/employee-only, matching VoiceChat above -- not exposed to a game's own developers via
	-- DEV_TAB_LIST. voiceDevConsoleAvailable is set by refreshVoiceDevConsoleAvailability()'s
	-- apply() once the async availability check resolves.
	VoiceDebug = {
		tab = VoiceDebug,
		layoutOrder = 14 + inputDebugLayoutOffset,
		playerVisibleLayoutOrder = 13 + inputDebugLayoutOffset,
		isEnabled = function()
			return voiceDevConsoleAvailable
		end,
	},
	RequestOrchestrator = {
		tab = RequestOrchestrator,
		layoutOrder = 100,
		isEnabled = function()
			return FFlagDevConsoleRequestOrchestratorTab
		end,
	},
}

local DevConsoleMaster = {}
DevConsoleMaster.__index = DevConsoleMaster

local platformConversion = {
	[Enum.Platform.Windows] = Constants.FormFactor.Large,
	[Enum.Platform.OSX] = Constants.FormFactor.Large,
	[Enum.Platform.IOS] = Constants.FormFactor.Small,
	[Enum.Platform.Android] = Constants.FormFactor.Small,
	[Enum.Platform.XBoxOne] = Constants.FormFactor.Console,
	[Enum.Platform.PS4] = Constants.FormFactor.Console,
	[Enum.Platform.PS3] = Constants.FormFactor.Console,
	[Enum.Platform.XBox360] = Constants.FormFactor.Console,
	[Enum.Platform.WiiU] = Constants.FormFactor.Console,
	[Enum.Platform.NX] = Constants.FormFactor.Console,
	[Enum.Platform.Ouya] = Constants.FormFactor.Console,
	[Enum.Platform.AndroidTV] = Constants.FormFactor.Console,
	[Enum.Platform.Chromecast] = Constants.FormFactor.Console,
	[Enum.Platform.Linux] = Constants.FormFactor.Large,
	[Enum.Platform.SteamOS] = Constants.FormFactor.Console,
	[Enum.Platform.WebOS] = Constants.FormFactor.Large,
	[Enum.Platform.DOS] = Constants.FormFactor.Large,
	[Enum.Platform.BeOS] = Constants.FormFactor.Large,
	[Enum.Platform.UWP] = Constants.FormFactor.Large,
	[Enum.Platform.None] = Constants.FormFactor.Large,
}

local function isAdminAsync()
	return PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer)
end

-- Admins/employees see the developer tabs PLUS the admin-only tabs in NEW_ADMIN_TABS,
-- regardless of whether they own the experience. Built from DEV_TAB_LIST so admins gain
-- the full developer tab set on any game.
local function getAdminTabList()
	local merged = table.clone(DEV_TAB_LIST)

	for name, adminTab in pairs(NEW_ADMIN_TABS) do
		if adminTab.isEnabled == nil or adminTab.isEnabled() then
			if getFFlagDevConsoleVoiceDebugPlayerVisible() then
				merged[name] = {
					tab = adminTab.tab,
					layoutOrder = adminTab.playerVisibleLayoutOrder or adminTab.layoutOrder,
				}
			else
				merged[name] = {
					tab = adminTab.tab,
					layoutOrder = adminTab.layoutOrder,
				}
			end
		end
	end

	return merged
end

function DevConsoleMaster.new()
	local self = {}
	setmetatable(self, DevConsoleMaster)

	self.init = false

	self.isDeveloperTabListActive = false
	self.isEmployee = false

	self.waitForStart = true
	self.waitForStartBindable = Instance.new("BindableEvent")
	coroutine.wrap(function()
		self:SetupDevConsole()
	end)()

	return self
end

function DevConsoleMaster:SetupDevConsole()
	-- will need to decide on whether to use DPI and screensize or
	-- to use Platform to distinguish between the different form factors
	local platformEnum = UserInputService:GetPlatform()
	local formFactor = platformConversion[platformEnum]

	local initTabListForStore = {
		MainView = MainView(nil, SetTabList(PLAYER_TAB_LIST, "Log")),
	}

	-- create store
	local middleWare = { DevConsoleAnalytics }
	self.store = Rodux.Store.new(DevConsoleReducer, initTabListForStore, middleWare)

	local isVisible = self.store:getState().DisplayOptions.isVisible

	-- use connector to wrap store and root together
	self.root = Roact.createElement(RoactRodux.StoreProvider, {
		store = self.store,
	}, {
		DataProvider = Roact.createElement(DataProvider, {
			isDeveloperView = false,
		}, {
			App = Roact.createElement("ScreenGui", {
				OnTopOfCoreBlur = true,
				DisplayOrder = 10,
			}, {
				DevConsoleWindow = Roact.createElement(DevConsoleWindow, {
					formFactor = formFactor,
					isDeveloperView = false,
					isVisible = isVisible, -- determines if visible or not
					isMinimized = false, -- false means windowed, otherwise shows up as a minimized bar
					position = Constants.MainWindowInit.Position,
					size = Constants.MainWindowInit.Size,
					tabList = PLAYER_TAB_LIST,
					onCloseCallback = function(value)
						self:SetServerStatsConnection(value)
					end,
				}),

				RCCProfilerDataCompleteListener = Roact.createElement(RCCProfilerDataCompleteListener),
			}),
		}),
	})

	self.waitForStart = false
	self.waitForStartBindable:Fire()
end

local master = DevConsoleMaster.new()

-- The employee and developer-access signals resolve asynchronously and can land in
-- either order, so derive the tab list from current state rather than branching on
-- arrival order. Idempotent: once isEmployee is true this always yields the union.
function DevConsoleMaster:refreshTabList()
	if self.isEmployee then
		self.store:dispatch(SetTabList(getAdminTabList(), "Log", true))
	elseif self.isDeveloperTabListActive then
		if getFFlagDevConsoleVoiceDebugPlayerVisible() then
			self.store:dispatch(SetTabList(table.clone(DEV_TAB_LIST), "Log", true))
		else
			self.store:dispatch(SetTabList(DEV_TAB_LIST, "Log", true))
		end
	end
end

function DevConsoleMaster:refreshVoiceDevConsoleAvailability()
	-- This entire async mechanism (and the VoiceChatServiceManager:asyncInit() call it triggers) only
	-- exists to drive NEW_ADMIN_TABS.VoiceDebug's isEnabled() check -- with the flag off, nothing
	-- reads voiceDevConsoleAvailable, so calling this would just be a pointless new side effect (an
	-- extra async RPC on every Dev Console open) for every client, not a behavior change worth
	-- making unconditionally. ADMIN_TAB_LIST.VoiceChat / NEW_ADMIN_TABS.VoiceChat's own availability
	-- check calls VoiceChatServiceManager:canUseService() directly and is unaffected by this flag.
	if not getFFlagVoiceDebugConsoleV2() then
		return
	end

	if not VoiceChatServiceManager then
		return
	end

	if not IsVoiceDebugTabEngineVersionSupported.get() then
		return
	end

	local function apply()
		local available = VoiceChatServiceManager:VoiceChatAvailable()
		if available == voiceDevConsoleAvailable then
			return
		end
		voiceDevConsoleAvailable = available

		if getFFlagDevConsoleVoiceDebugPlayerVisible() then
			DEV_TAB_LIST.VoiceDebug = if voiceDevConsoleAvailable
				then {
					tab = VoiceDebugRoleTab.Creator,
					layoutOrder = VoiceDebugRoleConstants.CREATOR_TAB_LAYOUT_ORDER + inputDebugLayoutOffset,
				}
				else nil
		end

		self:refreshTabList()
		if getFFlagDevConsoleVoiceDebugPlayerVisible() then
			self:refreshPlayerVoiceDebugTab()
		end
	end

	VoiceChatServiceManager:asyncInit():andThen(apply):catch(apply)
end

-- Sole writer of PLAYER_TAB_LIST.VoiceDebug. Deliberately separate from refreshTabList() above:
-- that function is shared with the employee/developer branches, and mutating/redispatching
-- PLAYER_TAB_LIST from there would mean a code path meant for plain players could, in principle,
-- run for any session type. This only ever touches PLAYER_TAB_LIST, and only ever redispatches
-- while a session is actually showing it -- an employee/developer session's own tab list (and
-- every tab on it) is completely unaffected by this flag, in either direction.
function DevConsoleMaster:refreshPlayerVoiceDebugTab()
	if not getFFlagDevConsoleVoiceDebugPlayerVisible() then
		return
	end

	local voiceDebugEnabled = getFFlagVoiceDebugConsoleV2()
		and VoiceChatServiceManager
		and voiceDevConsoleAvailable

	PLAYER_TAB_LIST.VoiceDebug = nil
	if voiceDebugEnabled then
		if getFFlagDevConsoleVoiceDebugPlayerVisible() then
			PLAYER_TAB_LIST.VoiceDebug = {
				tab = VoiceDebugRoleTab.Player,
				layoutOrder = VoiceDebugRoleConstants.PLAYER_TAB_LAYOUT_ORDER,
			}
		else
			PLAYER_TAB_LIST.VoiceDebug = {
				tab = VoiceDebug,
				layoutOrder = 3,
			}
		end
	end

	if not self.isEmployee and not self.isDeveloperTabListActive and not self.isLegacyAdmin then
		if getFFlagDevConsoleVoiceDebugPlayerVisible() then
			self.store:dispatch(SetTabList(table.clone(PLAYER_TAB_LIST), "Log", false))
		else
			self.store:dispatch(SetTabList(PLAYER_TAB_LIST, "Log", false))
		end
	end
end

function DevConsoleMaster:Start()
	if not self.init then
		if self.waitForStart then
			self.waitForStartBindable.Event:Wait()
		end
		self.init = true
		self.element = Roact.mount(self.root, CoreGui, "DevConsoleMaster")
		local clientReplicator = getClientReplicator()

		-- Because the request is async, we spawn it as a separate task
		task.spawn(function()
			if FFlagDevConsoleAdminSeesDevTabs then
				if isAdminAsync() then
					self.isEmployee = true
					self:refreshTabList()
				end
			else
				-- Switch to Admin tab list if we didn't already switch to the developer list
				if isAdminAsync() and not self.isDeveloperTabListActive then
					if getFFlagDevConsoleVoiceDebugPlayerVisible() then
						self.isLegacyAdmin = true
					end
					self.store:dispatch(SetTabList(ADMIN_TAB_LIST, "Log", false))
				end
			end
		end)

		task.spawn(function()
			self:refreshVoiceDevConsoleAvailability()
		end)

		if clientReplicator then
			self._statsConnector = clientReplicator.StatsReceived:connect(function(stats)
				if not self._statsConnector then
					return
				end
				self._statsConnector:Disconnect()
				self._statsConnector = nil

				self.isDeveloperTabListActive = true

				if FFlagDevConsoleAdminSeesDevTabs then
					self:refreshTabList()
				else
					self.store:dispatch(SetTabList(DEV_TAB_LIST, "Log", true))
				end
			end)

			self:SetServerStatsConnection(true)
		end
	end
end

function DevConsoleMaster:ToggleVisibility()
	if not self.init then
		if getFFlagVoiceDebugConsoleV2() then
			self:Start()
		else
			master:Start()
		end
	end

	local isVisible = not self.store:getState().DisplayOptions.isVisible
	self:SetVisibility(isVisible)
end

function DevConsoleMaster:GetVisibility()
	if not self.init then
		return false
	end

	local state = self.store:getState()
	if state then
		if state.DisplayOptions then
			return state.DisplayOptions.isVisible and not state.DisplayOptions.isMinimized
		end
	end

	return false
end

function DevConsoleMaster:SetServerStatsConnection(value)
	local clientReplicator = getClientReplicator()
	if clientReplicator then
		clientReplicator:RequestServerStats(value)
	end
end

function DevConsoleMaster:SetVisibility(value)
	if type(value) == "boolean" then
		if not self.init and value then
			if getFFlagVoiceDebugConsoleV2() then
				self:Start()
			else
				master:Start()
			end
		elseif getFFlagVoiceDebugConsoleV2() and value then
			self:refreshVoiceDevConsoleAvailability()
		end

		self:SetServerStatsConnection(value)

		self.store:dispatch(SetDevConsoleVisibility(value))
	end
end

StarterGui:RegisterGetCore("DevConsoleVisible", function()
	return master:GetVisibility()
end)

StarterGui:RegisterSetCore("DevConsoleVisible", function(visible)
	if type(visible) ~= "boolean" then
		error("DevConsoleVisible must be given a boolean value.")
	end

	master:SetVisibility(visible)
end)

if getFFlagVoiceDebugConsoleV2() then
	master.Klass = DevConsoleMaster
end

return master
