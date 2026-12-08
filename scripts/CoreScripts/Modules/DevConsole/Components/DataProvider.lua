local CorePackages = game:GetService("CorePackages")

local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)

local Components = script.Parent.Parent.Components
local Constants = require(script.Parent.Parent.Constants)
local LogData = require(Components.Log.LogData)
local ClientMemoryData = require(Components.Memory.ClientMemoryData)
local ServerMemoryData = require(Components.Memory.ServerMemoryData)
local NetworkData = require(Components.Network.NetworkData)
local ServerScriptsData = require(Components.Scripts.ServerScriptsData)
local DataStoresData = require(Components.DataStores.DataStoresData)
local ServerStatsData = require(Components.ServerStats.ServerStatsData)
local ActionBindingsData = require(Components.ActionBindings.ActionBindingsData)
local ServerJobsData = require(Components.ServerJobs.ServerJobsData)
local DebugVisualizationsData = require(Components.DebugVisualizations.DebugVisualizationsData)
local LuauHeapData = require(Components.LuauHeap.LuauHeapData)
local VoiceChatData = require(Components.VoiceChat.VoiceChatData)
local VoiceDebugData = require(Components.VoiceDebug.VoiceDebugData)
local getFFlagVoiceDebugConsoleV2 = require(Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local DataContext = require(Components.DataContext)

local DataProvider = Roact.Component:extend("DataProvider")

local VoiceChatDevConsoleEngineFeatureEnabled = game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab)
local FFlagDevConsoleStartDataOnMount = game:DefineFastFlag("DevConsoleStartDataOnMount", false)

function DataProvider:init()
	self:setState({
		DevConsoleData = {
			ClientLogData = LogData.new(true),
			ServerLogData = LogData.new(false),
			ClientMemoryData = ClientMemoryData.new(),
			ServerMemoryData = ServerMemoryData.new(),
			ClientNetworkData = NetworkData.new(true),
			ServerNetworkData = NetworkData.new(false),
			ServerScriptsData = ServerScriptsData.new(),
			DataStoresData = DataStoresData.new(),
			ServerStatsData = ServerStatsData.new(),
			ActionBindingsData = ActionBindingsData.new(),
			ServerJobsData = ServerJobsData.new(),
			DebugVisualizationsData = DebugVisualizationsData.new(),
			LuauHeapData = LuauHeapData.new(),
			VoiceChatData = if VoiceChatDevConsoleEngineFeatureEnabled and not getFFlagVoiceDebugConsoleV2()
				then VoiceChatData.new()
				else nil,
			VoiceDebugData = if getFFlagVoiceDebugConsoleV2() then VoiceDebugData.new() else nil,
		},
	})
end

function DataProvider:didMount()
	self.state.DevConsoleData.ClientLogData:start()
	self.state.DevConsoleData.ClientMemoryData:start()

	if getFFlagVoiceDebugConsoleV2() then
		self.state.DevConsoleData.VoiceDebugData:start()
		if not self.props.isVisible then
			self.state.DevConsoleData.VoiceDebugData:pausePartyPoll()
		end
	elseif VoiceChatDevConsoleEngineFeatureEnabled then
		self.state.DevConsoleData.VoiceChatData:start()
	end

	if FFlagDevConsoleStartDataOnMount and self.props.isDeveloperView then
		for _, dataProvider in pairs(self.state.DevConsoleData) do
			if not dataProvider:isRunning() then
				dataProvider:start()
			end
		end
	end
end

function DataProvider:didUpdate(previousProps)
	if getFFlagVoiceDebugConsoleV2() and self.props.isVisible ~= previousProps.isVisible then
		local voiceDebugData = self.state.DevConsoleData.VoiceDebugData
		if self.props.isVisible then
			voiceDebugData:resumePartyPoll()
		else
			voiceDebugData:pausePartyPoll()
		end
	end
end

function DataProvider:willUnmount()
	if getFFlagVoiceDebugConsoleV2() then
		self.state.DevConsoleData.VoiceDebugData:stop()
	end
end

function DataProvider:willUpdate(nextProps, nextState)
	if nextProps.isDeveloperView and not self.props.isDeveloperView then
		for _, dataProvider in pairs(self.state.DevConsoleData) do
			if not dataProvider:isRunning() then
				dataProvider:start()
			end
		end
	end
end

function DataProvider:render()
	return Roact.createElement(DataContext.Provider, {
		value = self.state.DevConsoleData,
	}, Roact.oneChild(self.props[Roact.Children]))
end

local function mapStateToProps(state, props)
	return {
		isDeveloperView = state.MainView.isDeveloperView,
		isVisible = if state.DisplayOptions then state.DisplayOptions.isVisible else true,
	}
end

return RoactRodux.UNSTABLE_connect2(mapStateToProps, nil)(DataProvider)
