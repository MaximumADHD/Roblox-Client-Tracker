local Root = script:FindFirstAncestor("Markdown")
local Packages = Root.Parent

local Types = require(Root.Types)

local warnedUnsupported = false

-- RecycledInlineLayout brings ViewRecyclerReact and Signals with it, so it loads only when a
-- MarkdownViewer first uses it. Nil when it can't render, without view-recycler's Rect placement
-- (FFlagViewRecyclerReact08 off): the viewer stays on the old InlineLayout.
local function loadRecycledInlineLayout(): Types.RecycledInlineLayout?
	local RecycledInlineLayout = require(Packages.RecycledInlineLayout) :: any
	if RecycledInlineLayout.isSupported then
		return RecycledInlineLayout
	end
	if not warnedUnsupported then
		warnedUnsupported = true
		warn("MarkdownViewer: RecycledInlineLayout needs FFlagViewRecyclerReact08; using the old InlineLayout.")
	end
	return nil
end

return loadRecycledInlineLayout
