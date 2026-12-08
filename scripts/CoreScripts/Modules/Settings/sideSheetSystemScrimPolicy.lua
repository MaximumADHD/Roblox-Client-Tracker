--!strict

-- The menu shield and DarkenBackground live in RobloxGui, which stops at the device safe zone.
-- The system scrim is the only full-screen tap target, so it has to stay up whenever either
-- backdrop is expected to dismiss, including a window beside the side sheet with no menu open.

export type ScrimTapAction = "Resume" | "CloseSideSheet" | "CloseStandaloneChat" | "Ignore"

-- isDimUpForStandaloneChat covers the dim outliving the sheet's hold while a standalone chat is open.
local function shouldShowSystemScrim(
	isShieldVisible: boolean,
	isDimHeldForSideSheet: boolean,
	isDimUpForStandaloneChat: boolean
): boolean
	return isShieldVisible or isDimHeldForSideSheet or isDimUpForStandaloneChat
end

-- With the menu open, the usual menu close takes the sheet with it. With no menu open, whatever
-- backdrop is still up is all there is to dismiss, so the tap has to close it itself. A tap with
-- nothing left to dismiss, such as during the menu close tween, must not resume the game again.
local function getScrimTapAction(
	isMenuVisible: boolean,
	isDimHeldForSideSheet: boolean,
	isStandaloneChatVisible: boolean
): ScrimTapAction
	if isMenuVisible then
		return "Resume"
	end
	if isDimHeldForSideSheet then
		return "CloseSideSheet"
	end
	if isStandaloneChatVisible then
		return "CloseStandaloneChat"
	end
	return "Ignore"
end

return {
	shouldShowSystemScrim = shouldShowSystemScrim,
	getScrimTapAction = getScrimTapAction,
}
