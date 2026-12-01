local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

--[[
	An empty, zero-size element that keeps a Slider from stretching an
	auto-sized container, such as a menu or a plugin popover, to all the space
	it can get.

	To size an auto-sized container, the engine measures each element inside
	it, and it treats elements with and without children differently. An
	element with children ignores its own Scale size and measures by the
	bounds of its children and its own Offset size. An element with no
	children resolves its Scale against its parent's size, and that size is
	measured against all the space the container could grow into rather than
	the container's final size. The rule lives in
	`LayoutDefault::calculateMinSizeImpl` in the engine's
	`Client/App/ui/src/layout/LayoutDefault.cpp`.

	By default a Slider fills its parent along its length, and the parts
	inside it, such as the focus target and the bar, fill the Slider. So any
	part sized with Scale that has no children, like the fill, which takes a
	fraction of the bar, measures as a fraction of all that space. The
	container then grows to fit it.

	Parenting a SizeAnchor to that part gives it a child, so the engine
	measures it by its children instead. The anchor has neither Scale nor
	Offset size, so even as an element with no children it adds nothing to
	that measurement. Another GuiObject or a UIListLayout counts as a child.
	A UIDragDetector doesn't, which is why the focus target, whose only
	other child is a UIDragDetector, needs an anchor too.
]]
local function SizeAnchor()
	-- lute-lint-ignore(noEnginePrimitives) An empty child needs none of View's styling, and a bare Frame is cheaper.
	return React.createElement("Frame", {
		Size = UDim2.new(),
		BackgroundTransparency = 1,
	})
end

return SizeAnchor
