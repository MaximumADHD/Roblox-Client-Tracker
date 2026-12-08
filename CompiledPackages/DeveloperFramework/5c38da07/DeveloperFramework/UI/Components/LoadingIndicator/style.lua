local Framework = script:FindFirstAncestor("UI").Parent

local StyleKey = require(Framework.Style.StyleKey)

return {
	StartColor = StyleKey.DimmedText,
	EndColor = StyleKey.DialogMainButtonSelected,
	Size = UDim2.fromOffset(92, 24),
}
