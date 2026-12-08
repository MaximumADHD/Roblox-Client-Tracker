--!strict
-- Window position for SocialService:ShowSelfView(position): pins the closed
-- SelfieView window to a screen corner, clear of the top bar. Pure so the
-- corner math can be unit tested; the Chrome integration applies the result.

export type Layout = {
	screenSize: Vector2,
	windowSize: UDim2,
	topBarHeight: number,
	screenSideOffset: number,
	windowPadding: number,
}

local function getSelfViewCornerPosition(selfViewPosition: Enum.SelfViewPosition, layout: Layout): UDim2?
	local screenSize = layout.screenSize
	local windowSize = layout.windowSize
	local topBarScreenSideOffset = layout.screenSideOffset

	if selfViewPosition == Enum.SelfViewPosition.TopLeft then
		return UDim2.fromOffset(topBarScreenSideOffset, layout.windowPadding)
	elseif selfViewPosition == Enum.SelfViewPosition.TopRight then
		return UDim2.fromOffset(screenSize.X - (windowSize.X.Offset + topBarScreenSideOffset), layout.windowPadding)
	elseif selfViewPosition == Enum.SelfViewPosition.BottomLeft then
		return UDim2.fromOffset(
			topBarScreenSideOffset,
			screenSize.Y - (layout.topBarHeight + windowSize.Y.Offset + layout.windowPadding)
		)
	elseif selfViewPosition == Enum.SelfViewPosition.BottomRight then
		return UDim2.fromOffset(
			screenSize.X - (windowSize.X.Offset + topBarScreenSideOffset),
			screenSize.Y - (layout.topBarHeight + windowSize.Y.Offset + layout.windowPadding)
		)
	end
	return nil
end

return getSelfViewCornerPosition
