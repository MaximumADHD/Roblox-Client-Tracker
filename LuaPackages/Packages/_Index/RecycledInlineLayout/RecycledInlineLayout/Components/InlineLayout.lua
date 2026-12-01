--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local Foundation = require(Packages.Foundation)
local React = require(Packages.React)
local Signals = require(Packages.Signals)

local RunService = game:GetService("RunService")
local ViewRecyclerReact = require(Packages.ViewRecyclerReact)

local Reactive = require(Root.Utils.Reactive)
local Types = require(Root.Types)
local ViewTypes = require(Root.Adapter.ViewTypes)
local flatten = require(Root.Layout.flatten)
local layout = require(Root.Layout.layout)
local measureText = require(Root.Measure.measureText)
local uiScale = require(Root.Utils.uiScale)
local Reconcile = require(Root.Layout.Reconcile)
local warnOnce = require(Root.Utils.warnOnce)

-- Vacant views kept per view type in a layout's own scope. Each holds roughly 27 KB of Lua
-- heap; one evicted and needed again costs a render and a mount.
local DEFAULT_MAX_POOL_SIZE = 8

-- Stable, so a layout without elements never relayouts for a new empty table.
local NO_ELEMENTS: { Types.Element } = table.freeze({})

-- How many frames a layout mounted outside the DataModel reads its width once it's parented.
local WIDTH_POLL_FRAMES = 60

local DECORATION_Z_INDEX = 1
local FRAGMENT_Z_INDEX = 2

-- `type` is "hostRender", "layoutPass", "viewRender" (with kind and key) or "pool" (with action and kind).
export type Diagnostic = {
	type: string,
	kind: string?,
	key: string?,
	action: string?,
}

export type Props = {
	elements: { Types.Element },
	-- "fill" (default) takes the parent's width. "fit" wraps at maxWidth and shrinks to the widest
	-- row, e.g. for a chat bubble with AutomaticSize around the layout.
	width: ("fill" | "fit")?,
	-- Required for "fit": a number, Binding or Signal, so the bound can follow a parent's size.
	maxWidth: any?,
	-- Combine adjacent text runs on a row into one RichText label: fewer views, less memory. Runs
	-- with a different LineHeight stay separate. A Binding or Signal style prop that every run of
	-- a label shares follows on the label; any other rebuilds the label's markup when it changes.
	mergeText: boolean?,
	HorizontalAlignment: Enum.HorizontalAlignment?,
	VerticalPadding: UDim?,
	-- Vacant views to keep per view type when this layout creates its own RecyclingScope.
	-- A shared RecyclingScope above the layout keeps its own setting.
	maxPoolSize: number?,
	-- Debug and profiling only, not part of the public API: reports renders, layout passes and pool
	-- changes. Pool changes are the scope's: under a shared RecyclingScope, every layout sees all of them.
	__diagnostics: ((event: Diagnostic) -> ())?,
	-- Test seam only: replaces TextService measurement.
	__measureText: ((text: string, font: Font?, size: number, richText: boolean?) -> Vector2)?,
}

type Sizing = { fit: boolean, maxWidth: any, mergeText: boolean }

type Inputs = {
	elements: Signals.getter<{ Types.Element }>,
	setElements: Signals.setter<{ Types.Element }>,
	alignment: Signals.getter<Enum.HorizontalAlignment?>,
	setAlignment: Signals.setter<Enum.HorizontalAlignment?>,
	padding: Signals.getter<UDim?>,
	setPadding: Signals.setter<UDim?>,
	-- Boxed, because a Signal setter treats a function value as an updater.
	sizing: Signals.getter<Sizing>,
	setSizing: Signals.setter<Sizing>,
	-- Read untracked through these, so changing them never relayouts on its own.
	latest: { diagnostics: ((Diagnostic) -> ())?, measureText: any },
	emit: (event: Diagnostic) -> (),
}

type SpanStore = {
	getters: { [string]: Signals.getter<any> },
	set: (name: string, value: any) -> (),
}

local function createSpanStore(definition: Types.SpanDefinition): SpanStore
	local getters = {}
	local setters = {}
	for name, initial in definition.state do
		getters[name], setters[name] = Signals.createSignal(initial)
	end
	return {
		getters = getters,
		set = function(name: string, value: any)
			local setter = setters[name]
			assert(setter ~= nil, `{definition.name} has no Span state "{name}"`)
			setter(value)
		end,
	}
end

type Size = { fit: boolean, width: number, height: number }

local function createLayoutController(inputs: Inputs, placement: any, setSize: (Size) -> ())
	local width, setWidth = Signals.createSignal(0)
	local bindingVersion, setBindingVersion = Signals.createSignal(0)
	local subscriptions: { [any]: () -> () } = {}
	local spanStores: { [string]: SpanStore } = {}
	local itemCache: { [string]: any } = {}
	-- Per Decoration: its row rects as a Binding, and a row capacity that only grows, so
	-- moving or dropping rows never renders it.
	local decorationRows: { [string]: { binding: React.Binding<any>, set: (any) -> (), capacity: number } } = {}
	-- Callback props reach views through one stable trampoline per Element and prop, so a new
	-- callback identity never changes an item.
	local latestCallbacks: { [string]: any } = {}
	local trampolines: { [string]: (...any) -> any } = {}
	-- Sizes Atomic Leaves' views reported, per Leaf key, with the props they were reported for;
	-- a report holds until a layout-affecting prop changes. Bumping reportVersion relayouts.
	local reportedSizes: { [string]: { size: Vector2, props: Types.Props } } = {}
	local reporters: { [string]: (Vector2) -> () } = {}
	local currentLeaves: { [string]: flatten.FlatLeaf } = {}
	local laidOutSizes: { [string]: Vector2 } = {}
	local reportVersion, setReportVersion = Signals.createSignal(0)
	local reportScheduled = false
	local previous: {
		items: { flatten.FlatItem },
		result: Types.LayoutResult,
		width: number,
		fit: boolean,
		mergeText: boolean,
		alignment: Enum.HorizontalAlignment?,
		padding: number,
		reportVersion: number,
	}? =
		nil

	local function sameLayoutProps(specs: Types.PropSpecs, a: Types.Props, b: Types.Props): boolean
		for name, spec in specs do
			if spec.layout ~= "none" and not spec.equals(a[name], b[name]) then
				return false
			end
		end
		return true
	end

	local function reportedSize(key: string, props: Types.Props): Vector2?
		local report = reportedSizes[key]
		local leaf = currentLeaves[key]
		if report == nil or leaf == nil or not sameLayoutProps(leaf.definition.props, report.props, props) then
			return nil
		end
		return report.size
	end

	-- Reports land in the next frame together, so a burst of them costs one layout pass.
	local function scheduleRelayout()
		if reportScheduled then
			return
		end
		reportScheduled = true
		task.defer(function()
			reportScheduled = false
			setReportVersion(function(version)
				return version + 1
			end)
		end)
	end

	local function reporterFor(key: string): (Vector2) -> ()
		local reporter = reporters[key]
		if reporter == nil then
			reporter = function(size: Vector2)
				local leaf = currentLeaves[key]
				if leaf == nil then
					return
				end
				local current = reportedSize(key, leaf.props)
				reportedSizes[key] = { size = size, props = leaf.props }
				if current == size or (current == nil and laidOutSizes[key] == size) then
					return
				end
				scheduleRelayout()
			end
			reporters[key] = reporter
		end
		return reporter
	end

	local function syncSubscriptions(read: { [any]: boolean })
		for binding in read do
			if subscriptions[binding] == nil then
				subscriptions[binding] = React.__subscribeToBinding(binding, function()
					setBindingVersion(function(version)
						return version + 1
					end)
				end)
			end
		end
		for binding, disconnect in subscriptions do
			if not read[binding] then
				disconnect()
				subscriptions[binding] = nil
			end
		end
	end

	local function trampolineFor(key: string): (...any) -> any
		local trampoline = trampolines[key]
		if trampoline == nil then
			trampoline = function(...)
				local callback = latestCallbacks[key]
				if callback ~= nil then
					return callback(...)
				end
				return nil
			end
			trampolines[key] = trampoline
		end
		return trampoline
	end

	local function withTrampolines(ownerKey: string, specs: Types.PropSpecs, props: Types.Props): Types.Props
		local routed: Types.Props? = nil
		for name, spec in specs do
			if spec.delivery == "callback" and props[name] ~= nil then
				routed = routed or table.clone(props);
				(routed :: Types.Props)[name] = trampolineFor(`{ownerKey}\0{name}`)
			end
		end
		return routed or props
	end

	local function recordCallbacks(items: { flatten.FlatItem })
		local live: { [string]: boolean } = {}
		local function record(ownerKey: string, specs: Types.PropSpecs, props: Types.Props)
			for name, spec in specs do
				if spec.delivery == "callback" then
					local key = `{ownerKey}\0{name}`
					latestCallbacks[key] = props[name]
					live[key] = true
				end
			end
		end
		for _, item in items do
			if item.type == "Leaf" then
				local leaf = item :: flatten.FlatLeaf
				record(leaf.key, leaf.definition.props, leaf.props)
				for _, span in leaf.spans do
					record(span.key, span.definition.props, span.props)
				end
			end
		end
		for key in latestCallbacks do
			if not live[key] then
				latestCallbacks[key] = nil
				trampolines[key] = nil
			end
		end
	end

	local function rowsFor(key: string, rows: { Types.DecorationRow }, live: { [string]: boolean })
		live[key] = true
		local entry = decorationRows[key]
		if entry == nil then
			local binding, set = React.createBinding(rows)
			entry = { binding = binding, set = set, capacity = 0 }
			decorationRows[key] = entry
		else
			entry.set(rows)
		end
		entry.capacity = math.max(entry.capacity, #rows)
		return entry
	end

	local function spanStoreFor(span: Types.SpanRef, live: { [string]: boolean }): SpanStore
		live[span.key] = true
		local store = spanStores[span.key]
		if store == nil then
			store = createSpanStore(span.definition)
			spanStores[span.key] = store
		end
		return store
	end

	-- Compared with each prop's spec equals, so a prop rebuilt with equal contents (e.g. new
	-- EngineTags tables) keeps the item and doesn't re-point the view's Bindings.
	local function sameProps(specs: Types.PropSpecs, a: Types.Props, b: Types.Props): boolean
		for name, spec in specs do
			if not spec.equals(a[name], b[name]) then
				return false
			end
		end
		return true
	end

	-- Reusing the previous item for an unchanged Fragment keeps a pure move geometry-only.
	local function cachedItem(key: string, nextItem: any, live: { [string]: boolean }): any
		live[key] = true
		local cached = itemCache[key]
		if
			cached ~= nil
			and cached.specs == nextItem.specs
			and cached.spanState == nextItem.spanState
			and cached.rows == nextItem.rows
			and cached.rowCapacity == nextItem.rowCapacity
			and cached.reportSize == nextItem.reportSize
			and sameProps(nextItem.specs, cached.props, nextItem.props)
		then
			return cached
		end
		itemCache[key] = nextItem
		return nextItem
	end

	local function toSlots(result: Types.LayoutResult): { any }
		local slots = table.create(#result.fragments + #result.decorations)
		local liveItems: { [string]: boolean } = {}
		local liveSpans: { [string]: boolean } = {}
		local liveRows: { [string]: boolean } = {}
		for _, decoration in result.decorations do
			local store = spanStoreFor(decoration.span, liveSpans)
			local rows = rowsFor(decoration.key, decoration.rows, liveRows)
			local span = decoration.span
			table.insert(slots, {
				key = decoration.key,
				viewType = ViewTypes.getViewType(decoration.definition),
				item = cachedItem(decoration.key, {
					key = decoration.key,
					kind = decoration.definition.name,
					specs = span.definition.props,
					props = withTrampolines(span.key, span.definition.props, span.props),
					spanState = store.getters,
					setSpanState = store.set,
					rows = rows.binding,
					rowCapacity = rows.capacity,
					diagnostics = inputs.emit,
				}, liveItems),
				position = decoration.position,
				size = decoration.size,
				zIndex = DECORATION_Z_INDEX,
			})
		end
		for _, fragment in result.fragments do
			table.insert(slots, {
				key = fragment.key,
				viewType = ViewTypes.getViewType(fragment.definition),
				item = cachedItem(fragment.key, {
					key = fragment.key,
					kind = fragment.definition.name,
					specs = fragment.definition.props,
					props = withTrampolines(fragment.leafKey, fragment.definition.props, fragment.props),
					-- Only Atomic Leaves report sizes: a Fragment of split text can't speak for its Leaf.
					reportSize = if fragment.definition.split == nil
							and currentLeaves[fragment.leafKey] ~= nil
						then reporterFor(fragment.leafKey)
						else nil,
					diagnostics = inputs.emit,
				}, liveItems),
				position = fragment.position,
				size = fragment.size,
				zIndex = FRAGMENT_Z_INDEX,
			})
		end
		for key in itemCache do
			if not liveItems[key] then
				itemCache[key] = nil
			end
		end
		for key in spanStores do
			if not liveSpans[key] then
				spanStores[key] = nil
			end
		end
		for key in decorationRows do
			if not liveRows[key] then
				decorationRows[key] = nil
			end
		end
		return slots
	end

	local function run(scope: Signals.scope, defaultPadding: number, tokens: any)
		local elements = inputs.elements(scope)
		local sizing = inputs.sizing(scope)
		local alignment = inputs.alignment(scope)
		local paddingInput = inputs.padding(scope)
		bindingVersion(scope)
		local reports = reportVersion(scope)

		local readBindings: { [any]: boolean } = {}
		local function read(value: any): any
			if Reactive.isBinding(value) then
				readBindings[value] = true
				return value:getValue()
			elseif Reactive.isSignal(value) then
				return value(scope)
			end
			return value
		end
		local items = flatten(elements, read)
		table.clear(currentLeaves)
		for _, item in items do
			if item.type == "Leaf" then
				local leaf = item :: flatten.FlatLeaf
				currentLeaves[leaf.key] = leaf
			end
		end
		for key in reportedSizes do
			if currentLeaves[key] == nil then
				reportedSizes[key] = nil
			end
		end
		for key in reporters do
			if currentLeaves[key] == nil then
				reporters[key] = nil
			end
		end
		-- A fitted container can't take its width from itself, so it wraps at maxWidth.
		local currentWidth: number = if sizing.fit then read(sizing.maxWidth) or 0 else width(scope)
		syncSubscriptions(readBindings)
		if currentWidth <= 0 then
			return
		end

		local padding = if paddingInput then paddingInput.Offset else defaultPadding
		-- Content that never wrapped lays out the same at any width it already fits in, as long
		-- as rows align within the content (fit) or to the left.
		local sameWidth = previous ~= nil
			and (
				previous.width == currentWidth
				or (
					not previous.result.wrapped
					and currentWidth >= previous.result.naturalWidth
					and (sizing.fit or alignment == nil or alignment == Enum.HorizontalAlignment.Left)
				)
			)
		local sameInputs = previous ~= nil
			and sameWidth
			and previous.fit == sizing.fit
			and previous.mergeText == sizing.mergeText
			and previous.alignment == alignment
			and previous.padding == padding
			and previous.reportVersion == reports
		recordCallbacks(items)
		if sameInputs and Reconcile.sameContent((previous :: any).items, items) then
			(previous :: any).items = items;
			(previous :: any).width = currentWidth
			return
		end

		local result
		-- A merged label's markup carries every run's style, so merged layouts aren't carried over.
		if sameInputs and not sizing.mergeText and not Reconcile.needsRelayout((previous :: any).items, items) then
			result = Reconcile.rebind((previous :: any).result, items)
		else
			result = layout(items, currentWidth, {
				HorizontalAlignment = alignment,
				VerticalPadding = padding,
				fitContent = sizing.fit,
				mergeText = sizing.mergeText,
			}, {
				measureText = inputs.latest.measureText,
				tokens = tokens,
				reportedSize = reportedSize,
			})
			inputs.emit({ type = "layoutPass" })
			table.clear(laidOutSizes)
			for _, fragment in result.fragments do
				laidOutSizes[fragment.leafKey] = fragment.size
			end
		end

		placement.sync(toSlots(result))
		setSize({ fit = sizing.fit, width = result.contentWidth, height = result.height })
		previous = {
			items = items,
			result = result,
			width = currentWidth,
			fit = sizing.fit,
			mergeText = sizing.mergeText,
			alignment = alignment,
			padding = padding,
			reportVersion = reports,
		}
	end

	local function destroy()
		for _, disconnect in subscriptions do
			disconnect()
		end
		table.clear(subscriptions)
	end

	return {
		run = run,
		setWidth = setWidth,
		destroy = destroy,
	}
end

-- The container's width in offsets, the units layout works in; AbsoluteSize includes any UIScale.
local function offsetWidth(container: GuiObject): number
	local scale = uiScale(container)
	return if scale == 0 then 0 else container.AbsoluteSize.X / scale
end

local function InlineLayoutHost(props: { inputs: Inputs })
	local inputs = props.inputs
	local tokens = Foundation.Hooks.useTokens()
	local containerRef = React.useRef(nil :: GuiObject?)
	local placement = ViewRecyclerReact.useRectPlacement(containerRef)
	local size, setSize = React.useBinding({ fit = false, width = 0, height = 0 } :: Size)
	local controllerRef = React.useRef(nil :: any)
	local defaultPadding = tokens.Gap.Small

	React.useLayoutEffect(function()
		local controller = createLayoutController(inputs, placement, setSize)
		controllerRef.current = controller
		local container = containerRef.current
		local waitingForWidth: RBXScriptConnection? = nil
		if container ~= nil then
			local width = offsetWidth(container)
			controller.setWidth(width)
			-- A container mounted outside the DataModel and parented later can get its width without
			-- an AbsoluteSize change event: Foundation's CenterSheet builds its content that way, and
			-- the event arrived only when the sheet unmounted. So read the width each frame until it
			-- has one, or for a second once it's in the DataModel. A fitted layout doesn't use it.
			if width == 0 and not container:IsDescendantOf(game) and not inputs.sizing(false).fit then
				local framesInDataModel = 0
				local connection
				connection = RunService.Heartbeat:Connect(function()
					local next = offsetWidth(container)
					if container:IsDescendantOf(game) then
						framesInDataModel += 1
					end
					if next > 0 or framesInDataModel > WIDTH_POLL_FRAMES then
						connection:Disconnect()
						waitingForWidth = nil
						controller.setWidth(next)
					end
				end)
				waitingForWidth = connection
			end
		end
		local dispose = Signals.createEffect(function(scope)
			controller.run(scope, defaultPadding, tokens)
		end)
		return function()
			if waitingForWidth ~= nil then
				waitingForWidth:Disconnect()
			end
			dispose()
			controller.destroy()
			controllerRef.current = nil
		end
	end, { inputs, placement, defaultPadding, tokens } :: { any })

	React.useLayoutEffect(function()
		inputs.emit({ type = "hostRender" })
	end)

	local onAbsoluteSizeChanged = React.useCallback(function(rbx: GuiObject)
		local controller = controllerRef.current
		if controller ~= nil then
			controller.setWidth(offsetWidth(rbx))
		end
	end, {})

	return React.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = size:map(function(value: Size)
			-- Rounded up so a fractional text width never clips the last glyph.
			return if value.fit
				then UDim2.fromOffset(math.ceil(value.width), value.height)
				else UDim2.new(1, 0, 0, value.height)
		end),
		ref = containerRef,
		[React.Change.AbsoluteSize] = onAbsoluteSizeChanged,
	})
end

local MemoizedHost = React.memo(InlineLayoutHost)

local function poolKind(viewType: any): string
	return ViewTypes.getName(viewType) or "unknown"
end

-- A thin wrapper: plain props go into stable signals, so the host renders once
-- and a parent re-render costs only this component.
local function InlineLayout(props: Props)
	local elements = props.elements
	if (props :: any).Elements ~= nil then
		warnOnce("RecycledInlineLayout: InlineLayout ignores `Elements`, the old InlineLayout's prop; pass `elements`")
	elseif elements == nil then
		warnOnce("RecycledInlineLayout: InlineLayout has no `elements`, so it shows nothing")
	end
	elements = elements or NO_ELEMENTS
	local inputs: Inputs = React.useState(function()
		local elementsSignal, setElements = Signals.createSignal(elements)
		local alignment, setAlignment = Signals.createSignal(props.HorizontalAlignment)
		local padding, setPadding = Signals.createSignal(props.VerticalPadding)
		local sizing, setSizing = Signals.createSignal(
			{ fit = props.width == "fit", maxWidth = props.maxWidth, mergeText = props.mergeText == true },
			function(a: Sizing, b: Sizing)
				return a.fit == b.fit and a.maxWidth == b.maxWidth and a.mergeText == b.mergeText
			end
		)
		local latest = { diagnostics = props.__diagnostics, measureText = props.__measureText or measureText }
		return {
			elements = elementsSignal,
			setElements = setElements,
			alignment = alignment,
			setAlignment = setAlignment,
			padding = padding,
			setPadding = setPadding,
			sizing = sizing,
			setSizing = setSizing,
			latest = latest,
			emit = function(event: Diagnostic)
				local diagnostics = latest.diagnostics
				if diagnostics ~= nil then
					diagnostics(event)
				end
			end,
		}
	end)

	inputs.latest.diagnostics = props.__diagnostics
	React.useLayoutEffect(function()
		inputs.latest.measureText = props.__measureText or measureText
		inputs.setAlignment(props.HorizontalAlignment)
		inputs.setPadding(props.VerticalPadding)
		inputs.setSizing({ fit = props.width == "fit", maxWidth = props.maxWidth, mergeText = props.mergeText == true })
		inputs.setElements(elements)
	end)

	local onPoolDiagnostic = React.useCallback(function(event: any)
		if event.kind == "poolChanged" then
			inputs.emit({ type = "pool", action = event.action, kind = poolKind(event.itemViewType) })
		end
	end, {})

	local maxPoolSize = props.maxPoolSize or DEFAULT_MAX_POOL_SIZE
	-- Returning the same element lets React skip this subtree on a parent re-render, including
	-- RecyclingScope, which otherwise re-creates an element for every pooled view.
	local subtree = React.useMemo(function()
		return React.createElement(ViewRecyclerReact.RecyclingScope, {
			maxPoolSize = maxPoolSize,
			diagnostics = onPoolDiagnostic,
		}, {
			Host = React.createElement(MemoizedHost, { inputs = inputs }),
		})
	end, { inputs, maxPoolSize, onPoolDiagnostic } :: { any })
	return subtree
end

return InlineLayout
