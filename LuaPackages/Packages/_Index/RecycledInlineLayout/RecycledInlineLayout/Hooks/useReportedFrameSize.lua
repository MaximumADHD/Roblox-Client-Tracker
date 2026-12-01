--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local React = require(Packages.React)
local Signals = require(Packages.Signals)

local uiScale = require(Root.Utils.uiScale)
local useReportedSize = require(Root.Hooks.useReportedSize)

-- AbsoluteSize is in screen pixels, but layout works in offsets. Rounded so float noise from the
-- division never counts as a change.
local function offsetSize(rbx: GuiObject): Vector2?
	local scale = uiScale(rbx)
	if scale == 0 then
		return nil
	end
	local size = rbx.AbsoluteSize / scale
	return Vector2.new(math.round(size.X * 100) / 100, math.round(size.Y * 100) / 100)
end

-- Returns a callback for an AbsoluteSize change, e.g. `[React.Change.AbsoluteSize]` or
-- Foundation's `onAbsoluteSizeChanged`, that reports the frame's size. Attach it to a frame sized
-- by its content (AutomaticSize, no scale size), not the view's own frame, which the layout sizes.
local function useReportedFrameSize(): (rbx: GuiObject) -> ()
	local signal = React.useState(function()
		local size, setSize = Signals.createSignal(nil :: Vector2?)
		return { size = size, setSize = setSize }
	end)
	useReportedSize(signal.size)
	return React.useCallback(function(rbx: GuiObject)
		local size = offsetSize(rbx)
		if size ~= nil then
			signal.setSize(size)
		end
	end, { signal })
end

return useReportedFrameSize
