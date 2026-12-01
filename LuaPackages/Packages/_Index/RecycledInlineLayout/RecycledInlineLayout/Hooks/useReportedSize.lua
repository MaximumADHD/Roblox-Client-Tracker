--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local React = require(Packages.React)
local Signals = require(Packages.Signals)

local ReportSizeContext = require(Root.Adapter.ReportSizeContext)
local Reactive = require(Root.Utils.Reactive)

local warned = false

export type ReportedSize = Vector2 | React.Binding<Vector2?> | Signals.getter<Vector2?> | nil

-- Reports the size an Atomic Leaf's view takes up: a Vector2, or a Binding or Signal of one, which
-- reports on every change without rendering. Anywhere else it warns once and does nothing.
-- Call it in the Leaf's view component itself: a memoized child that doesn't render with the view
-- wouldn't report for the view's new Leaf.
local function useReportedSize(size: ReportedSize)
	local provided: any = React.useContext(ReportSizeContext)
	local report: ((Vector2) -> ())? = if provided then provided else nil

	-- Every commit, since a view that renders may now show another Leaf of the same size; the
	-- layout ignores a report that changes nothing.
	React.useLayoutEffect(function()
		if report == nil then
			if not warned then
				warned = true
				warn("useReportedSize does nothing outside an Atomic Leaf's view (a Leaf without split)")
			end
			return
		end
		local value: Vector2? = Reactive.peek(size)
		if value ~= nil then
			report(value)
		end
	end)

	React.useLayoutEffect(function(): (() -> ())?
		if report == nil then
			return nil
		end
		local function reportValue(value: Vector2?)
			if value ~= nil then
				report(value)
			end
		end
		local reactive: any = size
		if Reactive.isBinding(reactive) then
			return React.__subscribeToBinding(reactive, reportValue)
		elseif Reactive.isSignal(reactive) then
			return Signals.createEffect(function(scope)
				reportValue(reactive(scope))
			end)
		end
		return nil
	end, { report, size } :: { any })
end

return useReportedSize
