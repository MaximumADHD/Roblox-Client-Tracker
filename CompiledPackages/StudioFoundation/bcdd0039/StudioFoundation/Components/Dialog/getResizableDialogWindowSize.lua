local Main = script:FindFirstAncestor("StudioFoundation")
local Packages = Main.Parent

local Foundation = require(Packages.Foundation)

local getTokens = Foundation.Utility.getTokens

-- A resizable Dialog opens at minSize, and minSize is the whole window. DialogView lays the
-- title and buttons outside the children, so callers pass the content size and this adds the
-- chrome from the same tokens DialogView uses.
local function getResizableDialogWindowSize(contentSize: Vector2): Vector2
	local tokens = getTokens("Dark" :: any)
	local horizontal = tokens.Padding.Large * 2 + tokens.Gap.Small
	local vertical = tokens.Padding.Medium * 2
		+ tokens.Padding.Medium
		+ tokens.Gap.Medium
		+ tokens.Gap.Small
		+ tokens.Size.Size_600 * 2
	return contentSize + Vector2.new(horizontal, vertical)
end

return getResizableDialogWindowSize
