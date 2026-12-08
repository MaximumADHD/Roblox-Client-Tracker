--[[
	Connects IEC prompt components to selected Signals values and store operations.
	Call once at module scope so the wrapped component keeps its identity across renders.
]]
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local Signals = require(CorePackages.Packages.Signals)
local useSignalState = require(CorePackages.Packages.SignalsReact).useSignalState

local PublishPromptRoot = script.Parent
local GetIECPublishPromptStore = require(PublishPromptRoot.Stores.GetIECPublishPromptStore)
local createIECPublishPromptStore =
	require(PublishPromptRoot.Stores.GetIECPublishPromptStore.createIECPublishPromptStore)

type Store = createIECPublishPromptStore.Store
type Props = { [string]: any }

local function IECPromptWrapper(props: {
	component: React.ElementType,
	getMappedProps: Signals.getter<Props>,
	componentProps: Props,
})
	local mappedProps = useSignalState(props.getMappedProps)
	return React.createElement(props.component, Cryo.Dictionary.union(props.componentProps, mappedProps))
end

local function renderConnection(self)
	return React.createElement(IECPromptWrapper, {
		component = self.component,
		getMappedProps = self.getMappedProps,
		componentProps = self.props,
	})
end

local function connectIECPromptWrapper(mapSignalsToProps: (Store, Signals.scope) -> Props)
	return function(component: React.ElementType)
		local Connection = React.PureComponent:extend("IECPromptWrapper(" .. tostring(component) .. ")")
		Connection.component = component
		Connection.render = renderConnection
		Connection.getMappedProps = Signals.createComputed(function(scope)
			local store = GetIECPublishPromptStore(--[[scope =]] false)
			return mapSignalsToProps(store, scope)
		end, Cryo.Dictionary.equals)

		return Connection
	end
end

return connectIECPromptWrapper
