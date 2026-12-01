--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local React = require(Packages.React)
local ViewRecyclerReact = require(Packages.ViewRecyclerReact)

local ViewTypes = require(Root.Adapter.ViewTypes)

-- In a feed, a released message's views wait vacant for the next message, so a shared scope keeps
-- more than a layout's own scope: about two typical messages' worth of Text views.
local DEFAULT_MAX_POOL_SIZE = 32

export type Props = {
	-- Vacant views to keep per view type, shared by every InlineLayout below. Ignored when this
	-- joins a RecyclingScope above it.
	maxPoolSize: number?,
	-- Debug and profiling only: reports `{ type = "pool", action, kind }` for every pool change.
	__diagnostics: ((event: { type: string, action: string, kind: string }) -> ())?,
	children: React.Node?,
}

local function usePoolDiagnostics(diagnostics: any): any
	-- Stable unless the callback changes, since a new one re-renders every consumer of the scope.
	return React.useMemo(function(): any
		if diagnostics == nil then
			return nil
		end
		return function(event: any)
			if event.kind == "poolChanged" then
				diagnostics({
					type = "pool",
					action = event.action,
					kind = ViewTypes.getName(event.itemViewType) or "row",
				})
			end
		end
	end, { diagnostics })
end

-- Shares recycled views between every InlineLayout below it, e.g. the messages of a feed. Inside
-- another RecyclingScope it joins that one, so a component that shares views among its own
-- layouts (e.g. a markdown document) also shares them with its feed. `maxPoolSize` applies only
-- to a scope this creates; `__diagnostics` reports the pool of whichever scope it uses.
local function RecyclingScope(props: Props)
	return React.createElement(ViewRecyclerReact.RecyclingScope, {
		maxPoolSize = props.maxPoolSize or DEFAULT_MAX_POOL_SIZE,
		diagnostics = usePoolDiagnostics(props.__diagnostics),
	}, props.children)
end

return {
	RecyclingScope = RecyclingScope,
}
