---
category: Layout
---

## Overview

`NavigationRail` is the primary vertical navigation for landscape viewports. It is controlled: pass `activeItemId` and `isCollapsed`, and handle navigation in `onActivated`.

## Usage

Each item needs an `id`, `text`, and `icon`. The expanded rail is 256px with an icon and label. `isCollapsed` narrows it to 72px and shows only the icon; the label becomes a tooltip. `collapsedLabels` draws that label under the icon and skips the tooltip.

`header` sits at the top. `footer` sits above `footerItems` at the bottom. `stickyHeader` and `stickyFooter` pin those slots so only the body scrolls. A row with its own `onActivated` calls that instead of the rail's. The width eases between the two and snaps when reduced motion is on.

```luau
local Foundation = require(Packages.Foundation)
local NavigationRail = Foundation.NavigationRail
local IconName = Foundation.Enums.IconName

local function AppNavigation()
	local activeItemId, setActiveItemId = React.useState("home")
	local isCollapsed, setIsCollapsed = React.useState(false)

	return React.createElement(NavigationRail, {
		activeItemId = activeItemId,
		onActivated = setActiveItemId,
		isCollapsed = isCollapsed,
		items = {
			{ id = "home", text = "Home", icon = IconName.House },
			{ id = "chat", text = "Chat", icon = IconName.SpeechBubbleRound, indicator = { value = 3 } },
			{ id = "marketplace", text = "Marketplace", icon = IconName.ShoppingBasket, sectionTitle = "Shop" },
		},
		footerItems = {
			{
				id = "toggle",
				text = "Hide sidebar",
				icon = IconName.Sidebar,
				onActivated = function()
					setIsCollapsed(not isCollapsed)
				end,
			},
		},
	})
end
```
