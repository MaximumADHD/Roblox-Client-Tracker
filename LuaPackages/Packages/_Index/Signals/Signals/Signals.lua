local Packages = script.Parent.Parent
local SignalsScheduler = require(Packages.SignalsScheduler)
local SignalsFlags = require(Packages.SignalsFlags)
local SignalsEffectCleanup = SignalsFlags.SignalsEffectCleanup
local SignalsCompactSignal = SignalsFlags.SignalsCompactSignal
local SignalsCompactComputed = SignalsFlags.SignalsCompactComputed
local SignalsCompactEffect = SignalsFlags.SignalsCompactEffect
local flush = SignalsScheduler.flush
local schedule = SignalsScheduler.schedule

local callUserSpace = require(script.Parent.callUserSpace)

export type getter<T> = (scope | false | nil) -> T
export type setter<T> = (update<T>) -> ()
export type update<T> = ((previous: T) -> T) | T
export type equals<T> = (current: T, incoming: T) -> boolean
export type dispose = () -> ()
export type work = () -> ()
export type SignalOptions = { flushOnSet: boolean? }

-- The "scope" function is used by a source (signals and computeds) to register itself with
-- an observer (computeds and effects) when the source is read
export type scope = (source) -> observer?

-- The "source" function is used by an observer to:
-- 1. Ask the source to update, then return its latest version
--		() -> number
-- 2. Rettach an observer to the source
--		(observer) -> ()
-- 3. Remove an observer from the source
--		(observer, true) -> ()
type source = (observer?, true?) -> number

-- The "observer" function is used by a source to notify the observer that one of its sources may be stale
type observer = () -> ()

--[[
	Diagnostics are configured by the host rather than compiled in, because what
	counts as a problem depends on the runtime driving these signals, and none of
	it should cost anything when it has not been asked for.
]]
export type Config = {
	-- Records state for signals and computeds created while enabled. Inspect it
	-- with `getDebugState`. Off by default: it is an allocation per source.
	showInternals: boolean?,
	-- Reports a read that named no scope.
	warnScopelessReads: boolean?,
	-- Where a report goes. Defaults to `warn`.
	report: ((message: string) -> ())?,
}

local showInternals = false
local warnScopelessReads = false
local activeEvaluationDepth = 0
local debugStates: { [any]: any } = setmetatable({}, { __mode = "k" }) :: any

local function getDebugState(getter: any): any
	return debugStates[getter]
end
local report: (message: string) -> () = function(message: string)
	warn(message)
end

local function configure(options: Config)
	if options.showInternals ~= nil then
		showInternals = options.showInternals
	end
	if options.warnScopelessReads ~= nil then
		warnScopelessReads = options.warnScopelessReads
	end
	if options.report ~= nil then
		report = options.report
	end
end

--[[
	Timings for a profiler, supplied by the host rather than required, so nothing
	here knows about the runtime using it. Bound as upvalues rather than read out of
	a table per call; unhooked paths branch before doing instrumentation work.

	The `begin` hooks return whatever the host measures in, and it comes back to the
	matching `end`, so this file never decides what a timestamp is.
]]
export type Hooks = {
	onSignalSet: (() -> ())?,
	onSignalNotify: ((count: number) -> ())?,
	beginComputedEval: (() -> number)?,
	endComputedEval: ((startedAt: number) -> ())?,
	beginEffectRun: (() -> number)?,
	endEffectRun: ((startedAt: number, debugName: string?) -> ())?,
}

local function noop() end
local function noopReturningZero()
	return 0
end

local onSignalSet: () -> () = noop
local onSignalNotify: (count: number) -> () = noop
local beginComputedEval: () -> number = noopReturningZero
local endComputedEval: (startedAt: number) -> () = noop
local beginEffectRun: () -> number = noopReturningZero
local endEffectRun: (startedAt: number, debugName: string?) -> () = noop
local hooksInstalled = false

local function setHooks(hooks: Hooks?)
	local given: any = if hooks ~= nil then hooks else {}
	hooksInstalled = next(given) ~= nil
	onSignalSet = given.onSignalSet or noop
	onSignalNotify = given.onSignalNotify or noop
	beginComputedEval = given.beginComputedEval or noopReturningZero
	endComputedEval = given.endComputedEval or noop
	beginEffectRun = given.beginEffectRun or noopReturningZero
	endEffectRun = given.endEffectRun or noop
end

type set<T> = { [T]: true? }
local WeakSetMetatable = table.freeze({ __mode = "k" })
local function createWeakSet<T>(set: set<T>)
	return (setmetatable(set, WeakSetMetatable) :: unknown) :: set<T>
end

local function defaultEquals<T>(current: T, incoming: T)
	return current == incoming
end

--[[
	Reports a read that named no scope, so nothing re-runs when the value changes.

	Deduplicated by source line, because the reads worth finding are the ones
	inside an evaluation that runs repeatedly.
]]
local reportedScopelessReads: { [string]: true } = {}

local function reportScopelessRead()
	local source, line = debug.info(4, "sl")
	local where = `{tostring(source)}:{tostring(line)}`
	if reportedScopelessReads[where] == nil then
		reportedScopelessReads[where] = true
		report(`Signals: a source was read without naming a scope at {where}, so nothing re-runs when it changes`)
	end
end

-- A table carrying `__call` is callable when its metatable is visible.
-- Protected metatables hide `__call`, so they return false here.
local function isCallable(value: any): boolean
	if type(value) == "function" then
		return true
	end
	if type(value) == "table" then
		local mt = getmetatable(value)
		return type(mt) == "table" and typeof(mt.__call) == "function"
	end
	return false
end

local function handleError(ok: boolean, ...)
	if not ok then
		local err = (...)
		error(err)
	end
end

local function handleScopeValidation<Ts...>(kill: () -> (), ok: boolean, ...: Ts...): Ts...
	kill()
	handleError(ok, ...)
	return ...
end

local function callUserSpaceWithScopeValidation<Ts...>(fn: (scope) -> Ts..., scope: scope): Ts...
	local isAlive = true

	local function wrappedScope(source: source)
		if not isAlive then
			error("attempted to use scope beyond scope's lifetime")
		end
		return scope(source)
	end

	local function kill()
		isAlive = false
	end

	return handleScopeValidation(kill, pcall(callUserSpace, fn, wrappedScope))
end

local validationEnabled = _G.__SIGNALS_VALIDATION_ENABLED__ or _G.__DEV__
local callUserSpaceWithScope = if validationEnabled then callUserSpaceWithScopeValidation else callUserSpace :: never

local function evaluateWithScope(fn: (scope) -> any, scopeValue: scope): any
	if not warnScopelessReads then
		return callUserSpaceWithScope(fn, scopeValue)
	end
	activeEvaluationDepth += 1
	local ok, result = xpcall(function()
		return callUserSpaceWithScope(fn, scopeValue)
	end, debug.traceback)
	activeEvaluationDepth -= 1
	if not ok then
		error(result, 0)
	end
	return result
end

-- Keep the third position for the optional debug name added by the diagnostics
-- branch, so the no-flush option has the same position when both land.
local function createSignal<T>(
	initial: (() -> T) | T,
	equals: equals<T>?,
	debugName: string?,
	options: SignalOptions?
): (getter<T>, setter<T>)
	local isInitialized = false
	local version = 0

	local value: T
	local observers: set<observer>

	local isEqual: equals<T> = if equals ~= nil then equals else defaultEquals
	local debugState: any = if showInternals then { name = debugName, version = 0, value = initial } else nil

	local function ensureInitialized()
		if not isInitialized then
			isInitialized = true
			value = if typeof(initial) == "function" then callUserSpace(initial) else initial
			version = os.clock()
			observers = createWeakSet({})
			if debugState then
				debugState.version = version
				debugState.value = value
				debugState.observers = observers
			end
		end
	end

	local function source(childObserver: observer?, delete: true?)
		if childObserver ~= nil then
			if delete then
				observers[childObserver] = nil
			else
				observers[childObserver] = true
			end
			return 0
		else
			return version
		end
	end

	local function connectToScope(requestor: scope | false | nil)
		if requestor then
			local childObserver = requestor(source)
			-- A scope may decline to observe, and a nil key would raise here instead
			-- of at the scope that returned it.
			if childObserver ~= nil then
				observers[childObserver] = true
			end
		elseif requestor == nil and warnScopelessReads and activeEvaluationDepth > 0 then
			-- `false` is a deliberate untracked read. Omitting the argument entirely
			-- is the mistake worth reporting.
			reportScopelessRead()
		end
	end

	local function notifyObservers()
		if hooksInstalled then
			local count = 0
			for childObserver in observers do
				childObserver()
				count += 1
			end
			onSignalNotify(count)
		else
			for childObserver in observers do
				childObserver()
			end
		end
		table.clear(observers)
	end

	local function getter(requestor: scope | false | nil): T
		ensureInitialized()
		connectToScope(requestor)
		return value
	end

	--[[
		Every function reaching a setter is a functional update, called with the
		stored value. To store a function as the value, return it from an updater:
		`set(function() return callback end)`.
	]]
	local function setter(update: update<T>)
		ensureInitialized()
		local newValue = if typeof(update) == "function" then callUserSpace(update, value) else update
		if not callUserSpace(isEqual, value, newValue) then
			if hooksInstalled then
				onSignalSet()
			end
			value = newValue
			version = os.clock()
			if debugState then
				debugState.version = version
				debugState.value = value
			end
			notifyObservers()
			if options == nil or options.flushOnSet ~= false then
				flush()
			end
		end
	end

	if debugState then
		debugStates[getter] = debugState
	end
	return getter, setter
end

--[[
	createSignal with the same behavior and a smaller footprint, for code that holds
	many signals (an entity cache keeps two per item). Its state lives in one array
	shared by the getter and setter, instead of six closures over separate locals,
	and the observer set and `source` closure are created when something first
	subscribes, which many signals never see.
]]
local INITIALIZED = 1
local VALUE = 2
local VERSION = 3
local OBSERVERS = 4
local INITIAL = 5
local EQUALS = 6
local SOURCE = 7
local OPTIONS = 8
local DEBUG_STATE = 9

local function ensureCompactInitialized(state: { any })
	if not state[INITIALIZED] then
		state[INITIALIZED] = true
		local initial = state[INITIAL]
		state[VALUE] = if typeof(initial) == "function" then callUserSpace(initial) else initial
		state[INITIAL] = nil
		state[VERSION] = os.clock()
		local debugState = state[DEBUG_STATE]
		if debugState then
			state[OBSERVERS] = createWeakSet({})
			debugState.version = state[VERSION]
			debugState.value = state[VALUE]
			debugState.observers = state[OBSERVERS]
		end
	end
end

local function compactObservers(state: { any }): set<observer>
	local observers = state[OBSERVERS]
	if observers == nil then
		observers = createWeakSet({})
		state[OBSERVERS] = observers
	end
	return observers
end

local function compactSource(state: { any }): source
	local existing = state[SOURCE]
	if existing then
		return existing
	end
	local function source(childObserver: observer?, delete: true?)
		if childObserver ~= nil then
			if delete then
				local observers = state[OBSERVERS]
				if observers then
					observers[childObserver] = nil
				end
			else
				compactObservers(state)[childObserver] = true
			end
			return 0
		else
			return state[VERSION]
		end
	end
	state[SOURCE] = source
	return source
end

-- A separate function so reportScopelessRead finds the caller at the same stack depth as createSignal's
local function connectCompactToScope(state: { any }, requestor: scope | false | nil)
	if requestor then
		local childObserver = requestor(compactSource(state))
		if childObserver ~= nil then
			compactObservers(state)[childObserver] = true
		end
	elseif requestor == nil and warnScopelessReads and activeEvaluationDepth > 0 then
		reportScopelessRead()
	end
end

local function notifyCompactObservers(state: { any })
	local observers = state[OBSERVERS]
	local count = 0
	if observers then
		for childObserver in observers do
			childObserver()
			count += 1
		end
		table.clear(observers)
	end
	if hooksInstalled then
		onSignalNotify(count)
	end
end

local function createCompactSignal<T>(
	initial: (() -> T) | T,
	equals: equals<T>?,
	debugName: string?,
	options: SignalOptions?
): (getter<T>, setter<T>)
	local debugState: any = if showInternals then { name = debugName, version = 0, value = initial } else nil
	local state: { any } = {
		false,
		nil,
		0,
		nil,
		initial,
		if equals ~= nil then equals else defaultEquals,
		nil,
		options,
		debugState,
	}

	local function getter(requestor: scope | false | nil): T
		ensureCompactInitialized(state)
		connectCompactToScope(state, requestor)
		return state[VALUE]
	end

	local function setter(update: update<T>)
		ensureCompactInitialized(state)
		local value = state[VALUE]
		local newValue = if typeof(update) == "function" then callUserSpace(update, value) else update
		if not callUserSpace(state[EQUALS], value, newValue) then
			if hooksInstalled then
				onSignalSet()
			end
			state[VALUE] = newValue
			state[VERSION] = os.clock()
			if debugState then
				debugState.version = state[VERSION]
				debugState.value = newValue
			end
			notifyCompactObservers(state)
			local signalOptions = state[OPTIONS]
			if signalOptions == nil or signalOptions.flushOnSet ~= false then
				flush()
			end
		end
	end

	if debugState then
		debugStates[getter] = debugState
	end
	return getter, setter
end

local function createComputed<T>(computed: (scope) -> T, equals: equals<T>?, debugName: string?): getter<T>
	local isInitialized = false
	local isStale = false
	local cachedVersion = 0
	local absoluteVersion = 0

	local value: T
	local sources: set<source>
	local observers: set<observer>

	local isEqual: equals<T> = if equals ~= nil then equals else defaultEquals
	local debugState: any = if showInternals then { name = debugName, version = 0 } else nil

	local function notifyObservers()
		for childObserver in observers do
			childObserver()
		end
		table.clear(observers)
	end

	local function observer()
		if not isStale then
			isStale = true
			notifyObservers()
		end
	end

	local function scope(parentSource: source)
		sources[parentSource] = true
		return observer
	end

	local function evaluate(): T
		if not hooksInstalled then
			return evaluateWithScope(computed, scope)
		end
		local startedAt = beginComputedEval()
		local ok, result = xpcall(function()
			return evaluateWithScope(computed, scope)
		end, debug.traceback)
		endComputedEval(startedAt)
		if not ok then
			error(result, 0)
		end
		return result
	end

	local function ensureInitialized()
		if not isInitialized then
			isInitialized = true
			observers = createWeakSet({})
			sources = {}
			value = evaluate()
			absoluteVersion = os.clock()
			cachedVersion = absoluteVersion
			if debugState then
				debugState.version = absoluteVersion
				debugState.value = value
			end
		end
	end

	local function disconnectSources()
		for parentSource in sources do
			parentSource(observer, true)
		end
		table.clear(sources)
	end

	local function flushNotifications()
		if isStale then
			isStale = false
			for parentSource in sources do
				local newVersion = parentSource()
				if newVersion > absoluteVersion then
					disconnectSources()
					local newValue = evaluate()
					absoluteVersion = os.clock()
					if not callUserSpace(isEqual, value, newValue) then
						value = newValue
						cachedVersion = absoluteVersion
						if debugState then
							debugState.version = absoluteVersion
							debugState.value = value
						end
					end
					return
				end
			end
			for parentSource in sources do
				parentSource(observer)
			end
		end
	end

	local function source(childObserver: observer?, delete: true?)
		if childObserver ~= nil then
			if delete then
				observers[childObserver] = nil
			else
				observers[childObserver] = true
			end
			return 0
		else
			flushNotifications()
			return cachedVersion
		end
	end

	local function connectToScope(requestor: scope | false | nil)
		if requestor then
			local childObserver = requestor(source)
			-- A scope may decline to observe, and a nil key would raise here instead
			-- of at the scope that returned it.
			if childObserver ~= nil then
				observers[childObserver] = true
			end
		elseif requestor == nil and warnScopelessReads and activeEvaluationDepth > 0 then
			-- `false` is a deliberate untracked read. Omitting the argument entirely
			-- is the mistake worth reporting.
			reportScopelessRead()
		end
	end

	local function getter(requestor: scope | false | nil): T
		ensureInitialized()
		flushNotifications()
		connectToScope(requestor)
		return value
	end

	if debugState then
		debugStates[getter] = debugState
	end
	return getter
end

--[[
	Compact createComputed: one state array shared across module-level helpers instead
	of 10 closures and 2 hash tables per instance. Downstream `observers` and `source`
	are created only when another computed or effect subscribes, `observer` and `scope`
	are created lazily on first evaluation, and the common 1-source case stores that
	source function inline rather than allocating a table.
]]
local function addSourceToSlot(state: { any }, slot: number, parentSource: source)
	local sources = state[slot]
	if sources == nil then
		state[slot] = parentSource
	elseif sources ~= parentSource then
		if type(sources) == "function" then
			state[slot] = { [sources] = true, [parentSource] = true }
		else
			sources[parentSource] = true
		end
	end
end

local function disconnectSourceSlot(state: { any }, slot: number, obs: observer)
	local sources = state[slot]
	if sources ~= nil then
		if type(sources) == "function" then
			sources(obs, true)
			state[slot] = nil
		else
			for parentSource in sources do
				parentSource(obs, true)
			end
			table.clear(sources)
		end
	end
end

local C_ABS_VERSION = 1 -- -1 until initialized, then os.clock()
local C_VALUE = 2
local C_CACHED_VERSION = 3
local C_STALE = 4
local C_COMPUTED = 5
local C_SOURCES = 6 -- nil | source | { [source]: true }
local C_OBSERVERS = 7 -- nil | weak set (allocated on first downstream observer)
local C_OBSERVER = 8 -- nil until initialized
local C_SCOPE = 9 -- nil until initialized (bound to this computed)
local C_SOURCE = 10 -- nil until first downstream observer
local C_EQUALS = 11 -- nil when defaultEquals
local C_DEBUG_STATE = 12 -- nil unless showInternals

local function notifyCompactComputedObservers(state: { any })
	local observers = state[C_OBSERVERS]
	if observers then
		for childObserver in observers do
			childObserver()
		end
		table.clear(observers)
	end
end

local function markCompactComputedStale(state: { any })
	if not state[C_STALE] then
		state[C_STALE] = true
		notifyCompactComputedObservers(state)
	end
end

local function evaluateCompactComputed(state: { any }): any
	local scope = state[C_SCOPE]
	if scope == nil then
		local obs = function()
			markCompactComputedStale(state)
		end
		scope = function(parentSource: source): observer
			addSourceToSlot(state, C_SOURCES, parentSource)
			return obs
		end
		state[C_OBSERVER] = obs
		state[C_SCOPE] = scope
	end
	local computed = state[C_COMPUTED]
	if not hooksInstalled then
		return evaluateWithScope(computed, scope)
	end
	local startedAt = beginComputedEval()
	local ok, result = xpcall(function()
		return evaluateWithScope(computed, scope)
	end, debug.traceback)
	endComputedEval(startedAt)
	if not ok then
		error(result, 0)
	end
	return result
end

local function ensureCompactComputedInitialized(state: { any })
	if state[C_ABS_VERSION] < 0 then
		state[C_ABS_VERSION] = 0
		local value = evaluateCompactComputed(state)
		local now = os.clock()
		state[C_VALUE] = value
		state[C_ABS_VERSION] = now
		state[C_CACHED_VERSION] = now
		local debugState = state[C_DEBUG_STATE]
		if debugState then
			debugState.version = now
			debugState.value = value
		end
	end
end

local function flushCompactComputed(state: { any })
	if not state[C_STALE] then
		return
	end
	state[C_STALE] = false
	local sources = state[C_SOURCES]
	local absoluteVersion = state[C_ABS_VERSION]
	local changed = false
	if type(sources) == "function" then
		changed = sources() > absoluteVersion
	elseif sources ~= nil then
		for parentSource in sources do
			if parentSource() > absoluteVersion then
				changed = true
				break
			end
		end
	end
	if changed then
		disconnectSourceSlot(state, C_SOURCES, state[C_OBSERVER])
		local newValue = evaluateCompactComputed(state)
		local now = os.clock()
		state[C_ABS_VERSION] = now
		local customEquals = state[C_EQUALS]
		local isSame = if customEquals == nil
			then state[C_VALUE] == newValue
			else callUserSpace(customEquals, state[C_VALUE], newValue)
		if not isSame then
			state[C_VALUE] = newValue
			state[C_CACHED_VERSION] = now
			local debugState = state[C_DEBUG_STATE]
			if debugState then
				debugState.version = now
				debugState.value = newValue
			end
		end
		return
	end
	local obs = state[C_OBSERVER]
	if type(sources) == "function" then
		sources(obs)
	elseif sources ~= nil then
		for parentSource in sources do
			parentSource(obs)
		end
	end
end

local function compactComputedObservers(state: { any }): set<observer>
	local observers = state[C_OBSERVERS]
	if observers == nil then
		observers = createWeakSet({})
		state[C_OBSERVERS] = observers
	end
	return observers
end

local function compactComputedSource(state: { any }): source
	local existing = state[C_SOURCE]
	if existing then
		return existing
	end
	local function source(childObserver: observer?, delete: true?)
		if childObserver ~= nil then
			if delete then
				local observers = state[C_OBSERVERS]
				if observers then
					observers[childObserver] = nil
				end
			else
				compactComputedObservers(state)[childObserver] = true
			end
			return 0
		else
			flushCompactComputed(state)
			return state[C_CACHED_VERSION]
		end
	end
	state[C_SOURCE] = source
	return source
end

-- Separate function so reportScopelessRead sees the same stack depth as createComputed
local function connectCompactComputedToScope(state: { any }, requestor: scope | false | nil)
	if requestor then
		local childObserver = requestor(compactComputedSource(state))
		if childObserver ~= nil then
			compactComputedObservers(state)[childObserver] = true
		end
	elseif requestor == nil and warnScopelessReads and activeEvaluationDepth > 0 then
		reportScopelessRead()
	end
end

local function createCompactComputed<T>(computed: (scope) -> T, equals: equals<T>?, debugName: string?): getter<T>
	local debugState: any = if showInternals then { name = debugName, version = 0 } else nil
	local state: { any }
	if equals == nil and debugState == nil then
		state = { -1, nil, 0, false, computed, nil, nil, nil, nil, nil }
	else
		state = { -1, nil, 0, false, computed, nil, nil, nil, nil, nil, equals, debugState }
	end

	local function getter(requestor: scope | false | nil): T
		if state[C_ABS_VERSION] < 0 then
			ensureCompactComputedInitialized(state)
		elseif state[C_STALE] then
			flushCompactComputed(state)
		end
		if requestor then
			local childObserver = requestor(state[C_SOURCE] or compactComputedSource(state))
			if childObserver ~= nil then
				(state[C_OBSERVERS] or compactComputedObservers(state))[childObserver] = true
			end
		elseif requestor == nil and warnScopelessReads and activeEvaluationDepth > 0 then
			connectCompactComputedToScope(state, nil)
		end
		return state[C_VALUE]
	end

	if debugState then
		debugStates[getter] = debugState
	end
	return getter
end

--[[
	An effect may return a cleanup function, which runs before the next run of the
	body and once more on dispose.

	`scheduleWork` hands the timing of every run, including the first, to a host
	that has its own queue to order this against. Without it the scheduler above
	is used and the first run is immediate, as before.
]]
local function createEffect(
	effect: (scope) -> ...(() -> ()),
	scheduleWork: ((work) -> ())?,
	debugName: string?
): dispose
	local isInitialized = false
	local isScheduled = false
	local isDisposed = false
	local version = 0
	local cleanup: (() -> ())? = nil

	local sources: set<source> = {}

	local observer: observer

	local function runCleanup()
		if cleanup then
			local fn = cleanup
			cleanup = nil
			-- Swallowed so a failing cleanup cannot stop the effect re-running, but
			-- reported, because it is otherwise a completely silent failure.
			local ok, err: any = xpcall(fn, debug.traceback)
			if not ok then
				warn(`Signals: effect cleanup errored{if debugName then ` in '{debugName}'` else ""}: {err}`)
			end
		end
	end

	local function disconnectSources()
		for source in sources do
			source(observer, true)
		end
		table.clear(sources)
	end

	local function dispose()
		isDisposed = true
		runCleanup()
		disconnectSources()
	end

	local function scope(parentSource: source)
		sources[parentSource] = true
		return observer
	end

	local function runEffect()
		runCleanup()
		local result
		if hooksInstalled then
			local startedAt = beginEffectRun()
			local ok, value = xpcall(function()
				return evaluateWithScope(effect, scope)
			end, debug.traceback)
			endEffectRun(startedAt, debugName)
			if not ok then
				error(value, 0)
			end
			result = value
		else
			result = evaluateWithScope(effect, scope)
		end
		if SignalsEffectCleanup and typeof(result) == "function" then
			cleanup = result
			if isDisposed then
				runCleanup()
			end
		end
	end

	local processNotification: () -> ()

	-- A host scheduler must defer work until after the current notification pass.
	-- Running it inline can drop the effect's new subscription when the source
	-- clears its observer set at the end of that pass.
	local function enqueueExternal()
		local returned = false
		local ok, err: any = xpcall(function()
			(scheduleWork :: (work) -> ())(function()
				assert(returned, "Signals: scheduleWork must defer effect work")
				processNotification()
			end)
		end, debug.traceback)
		returned = true
		if not ok then
			isScheduled = false
			error(err, 0)
		end
	end

	function processNotification()
		if isDisposed then
			return
		end
		isScheduled = false
		-- A deferred first run has no sources to compare versions against yet.
		if not isInitialized then
			runEffect()
			version = os.clock()
			isInitialized = true
			return
		end
		for parentSource in sources do
			local newVersion = parentSource()
			if newVersion > version then
				disconnectSources()
				runEffect()
				version = os.clock()
				return
			end
		end
		-- Nothing moved, so re-attach and skip the body.
		for parentSource in sources do
			parentSource(observer)
		end
	end

	function observer()
		if not isDisposed and not isScheduled then
			isScheduled = true
			if scheduleWork then
				enqueueExternal()
			else
				schedule(processNotification)
			end
		end
	end

	if scheduleWork then
		isScheduled = true
		enqueueExternal()
	else
		runEffect()
		version = os.clock()
		isInitialized = true
	end

	return dispose
end

--[[
	Compact createEffect: one state array + retained `dispose`, `observer`, and `scope`
	closures (with `process` created lazily on first notification) instead of 8 closures +
	a `sources` hash table per effect. Reuses the inline single-source slot so 1-source
	effects (e.g. SignalsReact hooks) allocate no sources table.
]]
local E_VERSION = 1 -- -1 until initialized, then os.clock()
local E_FLAGS = 2 -- bit 1: scheduled, bit 2: disposed
local E_EFFECT = 3
local E_SOURCES = 4 -- nil | source | { [source]: true }
local E_CLEANUP = 5
local E_OBSERVER = 6
local E_SCOPE = 7 -- nil until first run (bound to this effect)
local E_PROCESS = 8 -- lazy notification callback
local E_SCHEDULE_WORK = 9
local E_DEBUG_NAME = 10

local E_FLAG_SCHEDULED = 1
local E_FLAG_DISPOSED = 2

local function runCompactCleanup(state: { any })
	local cleanup = state[E_CLEANUP]
	if cleanup then
		state[E_CLEANUP] = nil
		local ok, err: any = xpcall(cleanup, debug.traceback)
		if not ok then
			local debugName = state[E_DEBUG_NAME]
			warn(`Signals: effect cleanup errored{if debugName then ` in '{debugName}'` else ""}: {err}`)
		end
	end
end

local function runCompactEffect(state: { any })
	runCompactCleanup(state)
	local scope = state[E_SCOPE]
	if scope == nil then
		local obs = state[E_OBSERVER]
		scope = function(parentSource: source): observer
			addSourceToSlot(state, E_SOURCES, parentSource)
			return obs
		end
		state[E_SCOPE] = scope
	end
	local effect = state[E_EFFECT]
	local result
	if hooksInstalled then
		local startedAt = beginEffectRun()
		local ok, value = xpcall(function()
			return evaluateWithScope(effect, scope)
		end, debug.traceback)
		endEffectRun(startedAt, state[E_DEBUG_NAME])
		if not ok then
			error(value, 0)
		end
		result = value
	else
		result = evaluateWithScope(effect, scope)
	end
	if SignalsEffectCleanup and typeof(result) == "function" then
		state[E_CLEANUP] = result
		if bit32.btest(state[E_FLAGS], E_FLAG_DISPOSED) then
			runCompactCleanup(state)
		end
	end
end

local function processCompactEffect(state: { any })
	if bit32.btest(state[E_FLAGS], E_FLAG_DISPOSED) then
		return
	end
	state[E_FLAGS] = bit32.band(state[E_FLAGS], bit32.bnot(E_FLAG_SCHEDULED))
	local version = state[E_VERSION]
	if version < 0 then
		runCompactEffect(state)
		state[E_VERSION] = os.clock()
		return
	end
	local sources = state[E_SOURCES]
	local changed = false
	if type(sources) == "function" then
		changed = sources() > version
	elseif sources ~= nil then
		for parentSource in sources do
			if parentSource() > version then
				changed = true
				break
			end
		end
	end
	if changed then
		disconnectSourceSlot(state, E_SOURCES, state[E_OBSERVER])
		runCompactEffect(state)
		state[E_VERSION] = os.clock()
		return
	end
	local obs = state[E_OBSERVER]
	if type(sources) == "function" then
		sources(obs)
	elseif sources ~= nil then
		for parentSource in sources do
			parentSource(obs)
		end
	end
end

local function enqueueCompactExternal(state: { any })
	local returned = false
	local scheduleWork = state[E_SCHEDULE_WORK] :: (work) -> ()
	local ok, err: any = xpcall(function()
		scheduleWork(function()
			assert(returned, "Signals: scheduleWork must defer effect work")
			processCompactEffect(state)
		end)
	end, debug.traceback)
	returned = true
	if not ok then
		state[E_FLAGS] = bit32.band(state[E_FLAGS], bit32.bnot(E_FLAG_SCHEDULED))
		error(err, 0)
	end
end

local function notifyCompactEffect(state: { any })
	local flags = state[E_FLAGS]
	if flags == 0 then
		state[E_FLAGS] = E_FLAG_SCHEDULED
		if state[E_SCHEDULE_WORK] then
			enqueueCompactExternal(state)
		else
			local process = state[E_PROCESS]
			if process == nil then
				process = function()
					processCompactEffect(state)
				end
				state[E_PROCESS] = process
			end
			schedule(process)
		end
	end
end

local function createCompactEffect(
	effect: (scope) -> ...(() -> ()),
	scheduleWork: ((work) -> ())?,
	debugName: string?
): dispose
	local state: { any }
	if scheduleWork == nil and debugName == nil then
		state = { -1, 0, effect, nil, nil, nil, nil, nil }
	else
		state = { -1, 0, effect, nil, nil, nil, nil, nil, scheduleWork, debugName }
	end

	local function obs()
		notifyCompactEffect(state)
	end
	state[E_OBSERVER] = obs

	local function dispose()
		state[E_FLAGS] = bit32.bor(state[E_FLAGS], E_FLAG_DISPOSED)
		runCompactCleanup(state)
		disconnectSourceSlot(state, E_SOURCES, obs)
	end

	if scheduleWork then
		state[E_FLAGS] = E_FLAG_SCHEDULED
		enqueueCompactExternal(state)
	else
		runCompactEffect(state)
		state[E_VERSION] = os.clock()
	end

	return dispose
end

return {
	createSignal = (if SignalsCompactSignal then createCompactSignal else createSignal) :: typeof(createSignal),
	createComputed = (
			if SignalsCompactComputed then createCompactComputed else createComputed
		) :: typeof(createComputed),
	createEffect = (if SignalsCompactEffect then createCompactEffect else createEffect) :: typeof(createEffect),

	configure = configure,
	getDebugState = getDebugState,
	setHooks = setHooks,
	isCallable = isCallable,
}
