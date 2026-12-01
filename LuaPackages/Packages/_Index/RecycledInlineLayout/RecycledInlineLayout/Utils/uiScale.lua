--!strict
-- Every UIScale applying to a GuiObject, its own included, up to its ScreenGui. AbsoluteSize is in
-- screen pixels, but layout works in offsets: divide by this to convert.
local function uiScale(rbx: GuiObject): number
	local scale = 1
	local node: Instance? = rbx
	while node ~= nil and not node:IsA("LayerCollector") do
		local child = node:FindFirstChildWhichIsA("UIScale")
		if child ~= nil then
			scale *= child.Scale
		end
		node = node.Parent
	end
	return scale
end

return uiScale
