--!strict

export type CornerLayout = {
	anchorPoint: Vector2,
	position: UDim2,
}

export type WindowCloseButtonLayout = {
	close: CornerLayout,
	expand: CornerLayout,
}

-- Close sits in the top-right corner. Expand takes the top-left corner the close button left.
local function getRightAlignedWindowCloseLayout(): WindowCloseButtonLayout
	return {
		close = {
			anchorPoint = Vector2.new(1, 0),
			position = UDim2.fromScale(1, 0),
		},
		expand = {
			anchorPoint = Vector2.zero,
			position = UDim2.fromScale(0, 0),
		},
	}
end

return getRightAlignedWindowCloseLayout
