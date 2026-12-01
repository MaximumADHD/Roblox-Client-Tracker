--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local React = require(Packages.React)
local Signals = require(Packages.Signals)
local SignalsReact = require(Packages.SignalsReact)
local ViewRecyclerReact = require(Packages.ViewRecyclerReact)

local ReportSizeContext = require(Root.Adapter.ReportSizeContext)
local Reactive = require(Root.Utils.Reactive)
local Types = require(Root.Types)
local pools = require(Root.Definitions.pools)
local useTestId = require(Root.Utils.useTestId)

-- What Rect placement delivers to a recycled view through its itemSignal.
export type ViewItem = {
	key: string,
	kind: string,
	specs: Types.PropSpecs,
	props: Types.Props,
	-- Present for Decorations: the Span state of the Span this view decorates.
	spanState: { [string]: Signals.getter<any> }?,
	setSpanState: ((name: string, value: any) -> ())?,
	-- Present for Decorations: one rect per row the Span covers, and how many rows to render.
	rows: React.Binding<any>?,
	rowCapacity: number?,
	-- Present for Atomic Leaves: reports the size the view really takes up.
	reportSize: ((size: Vector2) -> ())?,
	diagnostics: ((event: any) -> ())?,
}

type Forward = {
	raw: any,
	disconnect: (() -> ())?,
	subscribed: boolean,
}

local warnedStateBindings: { [string]: boolean } = {}

-- A state prop's view renders on change, and nothing re-renders it for a Binding (the layout only
-- follows Bindings on props with a Layout impact), so it would show the first value forever.
local function warnStateBinding(kind: string, name: string)
	local key = `{kind}.{name}`
	if not warnedStateBindings[key] then
		warnedStateBindings[key] = true
		warn(
			`RecycledInlineLayout: {key} is delivered as state, which doesn't follow a Binding; pass a plain value or a Signal`
		)
	end
end

local function readState(value: any, scope: Signals.scope): any
	if Reactive.isBinding(value) then
		return value:getValue()
	elseif Reactive.isSignal(value) then
		return value(scope)
	end
	return value
end

local function sameState(a: ViewItem, b: ViewItem): boolean
	if a.specs ~= b.specs then
		return false
	end
	local untracked: any = false
	for name, spec in a.specs do
		if
			spec.delivery == "state"
			and not spec.equals(readState(a.props[name], untracked), readState(b.props[name], untracked))
		then
			return false
		end
	end
	return true
end

-- Bindings and callbacks are created once per view and re-pointed when the
-- view is reassigned, so reassignment never renders the view. `poolSpecs` are the props of every
-- Leaf in the view's pool: all are wired up front, since a reused view can't render to pick up a
-- new one, and those the next Leaf doesn't set are cleared.
local function createWiring(isAtomic: boolean, poolSpecs: Types.PropSpecs?)
	local viewProps: { [string]: any } = {}
	local setters: { [string]: (any) -> () } = {}
	local forwards: { [string]: Forward } = {}
	local latestCallbacks: { [string]: any } = {}
	local latestSetSpanState: ((string, any) -> ())? = nil
	local latestReportSize: ((Vector2) -> ())? = nil
	local lastItem: ViewItem? = nil
	local lastReported: Vector2? = nil

	local function bindingFor(name: string)
		if setters[name] == nil then
			local binding, setBinding = React.createBinding(nil :: any)
			viewProps[name] = binding
			setters[name] = setBinding
		end
		return setters[name]
	end

	local function callbackFor(name: string)
		if viewProps[name] == nil then
			viewProps[name] = function(...)
				local callback = latestCallbacks[name]
				if callback ~= nil then
					return callback(...)
				end
				return nil
			end
		end
	end

	if poolSpecs ~= nil then
		for name, spec in poolSpecs do
			if spec.delivery == "binding" then
				bindingFor(name)
			elseif spec.delivery == "callback" then
				callbackFor(name)
			end
		end
	end

	-- Without `subscribe` (during render) only the current value is seeded: React may throw a render
	-- away, and only the layout effect's cleanup would undo a subscription made there.
	local function forward(name: string, raw: any, set: (any) -> (), subscribe: boolean)
		local current = forwards[name]
		if current ~= nil and current.raw == raw and (current.subscribed or not subscribe) then
			return
		end
		if current ~= nil and current.disconnect ~= nil then
			current.disconnect()
		end
		local disconnect = nil
		if Reactive.isBinding(raw) then
			set(raw:getValue())
			if subscribe then
				disconnect = React.__subscribeToBinding(raw, set)
			end
		elseif Reactive.isSignal(raw) then
			if subscribe then
				disconnect = Signals.createEffect(function(scope)
					set(raw(scope))
				end)
			else
				set(raw(false))
			end
		else
			set(raw)
		end
		forwards[name] = { raw = raw, disconnect = disconnect, subscribed = subscribe }
	end

	-- Created up front, so the view's ReportSizeContext value never changes.
	local reporter: ((Vector2) -> ())? = if isAtomic
		then function(size: Vector2)
			lastReported = size
			if latestReportSize ~= nil then
				latestReportSize(size)
			end
		end
		else nil

	local function assign(item: ViewItem, subscribe: boolean)
		-- Re-pointed before any Binding, so a report a Binding change fires lands on the new Leaf.
		local previousItem = lastItem
		lastItem = item
		latestReportSize = item.reportSize
		for name, spec in item.specs do
			local raw = item.props[name]
			if spec.delivery == "binding" then
				forward(name, raw, bindingFor(name), subscribe)
			elseif spec.delivery == "callback" then
				latestCallbacks[name] = raw
				callbackFor(name)
			end
		end
		if poolSpecs ~= nil then
			for name, spec in poolSpecs do
				if item.specs[name] == nil then
					if spec.delivery == "binding" then
						forward(name, nil, bindingFor(name), subscribe)
					elseif spec.delivery == "callback" then
						latestCallbacks[name] = nil
					end
				end
			end
		end
		if item.rows ~= nil then
			forward("rows", item.rows, bindingFor("rows"), subscribe)
		end
		-- A view moved to another Leaf with the same state won't render, so it won't report again;
		-- what it last reported is still what it shows.
		if
			item.reportSize ~= nil
			and lastReported ~= nil
			and previousItem ~= nil
			and previousItem.reportSize ~= item.reportSize
			and sameState(previousItem, item)
		then
			item.reportSize(lastReported)
		end
		local spanState = item.spanState
		if spanState ~= nil then
			local stateBindings = viewProps.spanState
			if stateBindings == nil then
				stateBindings = {}
				viewProps.spanState = stateBindings
			end
			for name, getter in spanState do
				local key = `spanState.{name}`
				local set = setters[key]
				if set == nil then
					local binding, setBinding = React.createBinding(getter(false))
					stateBindings[name] = binding
					setters[key] = setBinding
					set = setBinding
				end
				forward(key, getter, set, subscribe)
			end
			latestSetSpanState = item.setSpanState
			if viewProps.setSpanState == nil then
				viewProps.setSpanState = function(name: string, value: any)
					if latestSetSpanState ~= nil then
						latestSetSpanState(name, value)
					end
				end
			end
		end
	end

	local function disconnectAll()
		-- A vacant view's reports belong to nothing, and a hidden view keeping its testId would
		-- match a test's getByTestId.
		latestReportSize = nil
		if setters.testId ~= nil then
			setters.testId(nil)
		end
		for _, current in forwards do
			if current.disconnect ~= nil then
				current.disconnect()
			end
		end
		table.clear(forwards)
	end

	return {
		viewProps = viewProps,
		assign = assign,
		disconnectAll = disconnectAll,
		-- One stable function per view, for useReportedSize: a report applies to whatever the
		-- view shows when it's made, so reassignment never renders the view.
		getReporter = function(): ((Vector2) -> ())?
			return reporter
		end,
	}
end

local function isState(specs: Types.PropSpecs, name: string): boolean
	local spec = specs[name]
	return spec ~= nil and spec.delivery == "state"
end

-- By value, not by Leaf: a view moving to another Leaf in its pool renders only if its state changes.
local function stateEquals(a: { specs: Types.PropSpecs, values: { [string]: any } }?, b: any): boolean
	if a == nil or b == nil or a.values.rowCapacity ~= b.values.rowCapacity then
		return false
	end
	for name, spec in a.specs do
		if
			spec.delivery == "state" and (not isState(b.specs, name) or not spec.equals(a.values[name], b.values[name]))
		then
			return false
		end
	end
	for name, spec in b.specs do
		if spec.delivery == "state" and not isState(a.specs, name) then
			return false
		end
	end
	return true
end

local function createViewType(view: any, isAtomic: boolean, poolSpecs: Types.PropSpecs?)
	-- An Instance class like "Frame" has no testId property, so the host tags it instead.
	local isHostView = typeof(view) == "string"

	local function RecycledViewHost(props: { itemSignal: Signals.getter<ViewItem> })
		local itemSignal = props.itemSignal
		local wiring = React.useState(function()
			local created = createWiring(isAtomic, poolSpecs)
			-- Seed every binding before the first render so its first commit has them; subscribing
			-- waits for the layout effect.
			created.assign(itemSignal(false), false)
			return created
		end)

		local stateSignal = React.useMemo(function()
			return Signals.createComputed(function(scope)
				local item = itemSignal(scope)
				local values = {}
				for name, spec in item.specs do
					if spec.delivery == "state" then
						local raw = item.props[name]
						if spec.layout == "none" and Reactive.isBinding(raw) then
							warnStateBinding(item.kind, name)
						end
						values[name] = readState(raw, scope)
					end
				end
				values.rowCapacity = item.rowCapacity
				return { specs = item.specs, values = values }
			end, stateEquals)
		end, { itemSignal })
		local state = SignalsReact.useSignalState(stateSignal)

		-- A vacant view keeps its last item, so drop its upstream subscriptions until it's reused.
		local assignment = ViewRecyclerReact.useRecyclingAssignment()
		React.useLayoutEffect(function()
			local dispose = Signals.createEffect(function(scope)
				if assignment(scope) == nil then
					wiring.disconnectAll()
				else
					wiring.assign(itemSignal(scope), true)
				end
			end)
			return function()
				dispose()
				wiring.disconnectAll()
			end
		end, { itemSignal, assignment } :: { any })

		React.useLayoutEffect(function()
			local item = itemSignal(false)
			if item.diagnostics ~= nil then
				item.diagnostics({ type = "viewRender", kind = item.kind, key = item.key })
			end
		end)

		local viewProps = table.clone(wiring.viewProps)
		for name, value in state.values do
			viewProps[name] = value
		end
		local hostRef = React.useRef(nil :: Instance?)
		if isHostView then
			useTestId(viewProps.testId, { hostRef })
			viewProps.testId = nil
			viewProps.ref = hostRef
		end
		return React.createElement(ReportSizeContext.Provider, {
			value = wiring.getReporter() or false,
		}, {
			View = React.createElement(view, viewProps),
		})
	end

	return ViewRecyclerReact.createRecyclableView(RecycledViewHost)
end

local viewTypes: { [any]: any } = setmetatable({}, { __mode = "k" }) :: any
local names: { [any]: string } = setmetatable({}, { __mode = "k" }) :: any

-- One recyclable view type per pool, or per Leaf or Decoration definition without one, so each
-- has its own pool. A pool's view type is named after its Leaves, e.g. "MergedText+Text".
local function getViewType(definition: Types.LeafDefinition | Types.DecorationDefinition)
	local leaf = definition :: any
	local key = if leaf.pool ~= nil then leaf.pool else definition
	local viewType = viewTypes[key]
	if viewType == nil then
		local pool = if leaf.pool ~= nil then pools.get(leaf.pool) else nil
		if pool ~= nil then
			viewType = createViewType(pool.view, pool.atomic, pool.specs)
			names[viewType] = table.concat(pool.names, "+")
		else
			viewType = createViewType(definition.view, leaf.measure ~= nil and leaf.split == nil)
			names[viewType] = definition.name
		end
		viewTypes[key] = viewType
	end
	return viewType
end

return {
	getViewType = getViewType,
	getName = function(viewType: any): string?
		return names[viewType]
	end,
}
