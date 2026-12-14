---
category: Layout
---

## Overview

`NavigationRail` is the primary vertical navigation for landscape viewports. It is controlled: pass `activeItemId` and `isCollapsed`, and handle navigation in `onActivated`.

## Usage

Each item needs an `id`, `text`, and `icon`. The expanded rail is 256px with an icon and label. `isCollapsed` narrows it to 72px and shows only the icon; the label becomes a tooltip. `collapsedLabels` draws that label under the icon and skips the tooltip.

`header` sits at the top. `footer` sits above `footerItems` at the bottom. `stickyHeader` and `stickyFooter` pin those slots so only the body scrolls. Use `useNavigationRailCollapse` so slot content follows the rail's collapse. A row with its own `onActivated` calls that instead of the rail's. The width eases between the two and snaps when reduced motion is on.

A `NavigationRailSectionBreak` in `items` or `footerItems` separates the rows around it. Give it a `sectionTitle` to name the section, set `hasDivider` to draw a line above that title, or omit the title to draw the line only. While the rail is collapsed, a title with no line of its own becomes the divider.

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
			{ id = "shop", sectionTitle = "Shop" },
			{ id = "marketplace", text = "Marketplace", icon = IconName.ShoppingBasket },
		},
		footerItems = {
			{
				id = "toggle",
				text = if isCollapsed then "Show sidebar" else "Hide sidebar",
				icon = IconName.Sidebar,
				onActivated = function()
					setIsCollapsed(not isCollapsed)
				end,
			},
		},
	})
end
```

### Collapse-aware slots

`Foundation.Hooks.useNavigationRailCollapse()` returns the rail's collapse animation so `header` and `footer` content can react with the rows. It reports the settled expanded layout outside a rail. `progress` is the same binding the rows use, from 0 expanded to 1 collapsed: map it when size or position should follow the rail while it eases. Content sized by scale already follows the width, because the slots resize with the rail. `labelTransparency` is the row labels' own fade, for content that should disappear with them.

#### Fade with the row labels

Map `labelTransparency` onto a property that accepts a transparency binding, such as an icon's `style`. Nothing re-renders while the width moves, and no CanvasGroup is involved.

```luau
local function Logo()
	local collapse = Foundation.Hooks.useNavigationRailCollapse()
	local color = Foundation.Hooks.useTokens().Color.Content.Default
	local style = React.useMemo(function()
		return collapse.labelTransparency:map(function(transparency)
			return { Color3 = color.Color3, Transparency = transparency }
		end)
	end, { collapse.labelTransparency, color } :: { unknown })

	return React.createElement(Icon, { name = IconName.RobloxClassic, style = style })
end
```

#### Fade a whole block

Pass `labelTransparency` as `GroupTransparency` only while `isAnimating`, so [[View]] is a CanvasGroup during the fade and a Frame at rest. Remove the block once the collapse settles. Adding or removing that binding remounts the block's children, so keep stateful content out of a faded block.

```luau
local function PromoCard()
	local collapse = Foundation.Hooks.useNavigationRailCollapse()

	if collapse.isCollapsed and not collapse.isAnimating then
		return nil
	end

	return React.createElement(View, {
		tag = "col gap-small size-full-0 auto-y padding-medium radius-medium bg-shift-200",
		GroupTransparency = if collapse.isAnimating then collapse.labelTransparency else nil,
	}, {
		-- card content
	})
end
```

#### Switch layout when the rows switch

`isCollapsed and not isAnimating` is the same rule the rows use: the wide layout stays, clipped, until a collapse settles, and it comes back on the first frame of an expand. For anything that should change on the first frame, such as a toggle's text, read `isCollapsed` on its own.

```luau
local function NewButton(props)
	local collapse = Foundation.Hooks.useNavigationRailCollapse()
	if collapse.isCollapsed and not collapse.isAnimating then
		return React.createElement(IconButton, { icon = IconName.PlusSmall, onActivated = props.onActivated })
	end
	return React.createElement(Button, { text = "New", icon = IconName.PlusSmall, onActivated = props.onActivated })
end
```

### Pane

`pane` opens a secondary pane beside the rail with a Back row and grouped rows. While `isOpen` is true, the rail widens by the pane width. That width eases, and snaps when reduced motion is on. It is controlled via `isOpen`, `activeItemId`, and `expandedGroups` with matching change handlers (`onClose`, `onActivated`, `onExpandedGroupChanged`).

Rows default to depth 1 in a group with `text` and 0 in an untitled group. `depth` from 0 to 2 overrides that. Rows also support `badge`. Groups with `text` render a collapsible header, and untitled groups omit it. Moving `activeItemId` into a closed group triggers `onExpandedGroupChanged(id, true)`.

```luau
local GROUPS = {
	{ id = "main", items = { { id = "overview", text = "Overview" } } },
	{
		id = "monetization",
		items = {
			{ badge = "Badge", id = "passes", text = "Passes" },
			{ depth = 2, id = "products", text = "Developer products" },
		},
		text = "Monetization",
	},
}

local function ExperienceNavigation()
	local isOpen, setIsOpen = React.useState(false)
	local page, setPage = React.useState("overview")
	local expanded, setExpanded = React.useState({ monetization = true })

	local onExpandedGroupChanged = React.useCallback(function(id, isExpanded)
		setExpanded(function(current)
			local nextGroups = table.clone(current)
			nextGroups[id] = isExpanded
			return nextGroups
		end)
	end, {})

	return React.createElement(NavigationRail, {
		isCollapsed = true,
		items = {
			{ id = "experience", text = "Experience", icon = IconName.House, onActivated = function()
				setIsOpen(true)
			end },
		},
		pane = {
			activeItemId = page,
			expandedGroups = expanded,
			groups = GROUPS,
			isOpen = isOpen,
			text = "Experience",
			onActivated = setPage,
			onClose = function()
				setIsOpen(false)
			end,
			onExpandedGroupChanged = onExpandedGroupChanged,
		},
	})
end
```

Keep `groups` stable (a module constant or `useMemo`) so rows only re-render when selection changes.
