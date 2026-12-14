---
category: Layout
---

## Overview

NavigationBar lets users switch between the primary destinations of an app, particularly on smaller screens. It sits at the bottom of the screen and holds 3 to 5 tabs. Destinations should stay the same across the user's journey.

---

## Usage

Pass the destinations as `items`. Each item has an `id`, a `text` label, and an `icon`, which is either a [[Icon]] name or an avatar (`{ type = "Avatar", userId }`). The active item's icon switches to its filled variant, and an indicator along the top edge slides to the active tab; an active avatar also gets a contrast ring. Set `indicator` on an item to show a dot on its icon (`indicator = {}`) or a count (`indicator = { value = 5 }`). Counts above `max` (99 by default) show as `99+`.

NavigationBar fills the width of its parent and splits it equally between the tabs. On wide screens a docked bar's tabs stop growing at 600px and center, while the background still fills the width. An undocked capsule stops growing once the active pill is 96px wide, so the capsule shrinks to the tabs.

```luau
local Foundation = require(Packages.Foundation)
local NavigationBar = Foundation.NavigationBar
local IconName = Foundation.Enums.IconName

React.createElement(NavigationBar, {
	items = {
		{ id = "home", text = "Home", icon = IconName.House },
		{ id = "chat", text = "Chat", icon = IconName.SpeechBubbleAlignCenter, indicator = { value = 5 } },
		{ id = "me", text = "Me", icon = { type = "Avatar", userId = 156 } },
	},
	activeItemId = activeItemId,
	onActivated = setActiveItemId,
})
```

Pass `activeItemId` to control the active item, or `defaultActiveItemId` to let NavigationBar track it; it defaults to the first item. `onActivated` is called with the item's `id` when a tab is activated.

### Docking

`isDocked` defaults to `true`, a full-width bar along the bottom edge with a divider on top. Set `isDocked = false` for a rounded capsule inset from the screen edges that sits over the content; a highlight behind the active tab slides between tabs. Place an undocked bar 24px above the bottom of the screen, and lay out page content so the last items can scroll clear of it. Badges on an undocked bar have no outline ring, since the capsule is see-through.

Set `hasLabels = false` to show icons only. This keeps an undocked bar compact, so make sure each icon is recognizable on its own.

```luau
React.createElement(NavigationBar, {
	items = items,
	isDocked = false,
	hasLabels = false,
})
```

### Orientation

Set `orientation = Orientation.Vertical` to stack the tabs in a column, for example along the side of a landscape screen. A vertical bar is always an undocked capsule that hugs its tabs and shows icons only, so `isDocked` and `hasLabels` have no effect; place it along a screen edge in your layout.

```luau
local Orientation = Foundation.Enums.Orientation

React.createElement(NavigationBar, {
	items = items,
	orientation = Orientation.Vertical,
})
```

---

## Accessibility

Keep labels short so they fit on one line. When labels are hidden, the icons alone must identify each destination.
