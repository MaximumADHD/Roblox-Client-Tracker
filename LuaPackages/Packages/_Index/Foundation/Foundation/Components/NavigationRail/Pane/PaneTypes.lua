local Foundation = script:FindFirstAncestor("Foundation")

local Types = require(Foundation.Components.Types)

export type NavigationRailPaneItem = {
	-- Text of the Badge after the label. Omit for none.
	badge: string?,
	-- Indent level, 0 to 2. Defaults to 1 inside a titled group, 0 otherwise.
	depth: number?,
	-- Stable identifier, matched against `activeItemId` and passed to the pane's `onActivated`.
	id: Types.ItemId,
	-- Called instead of the pane's `onActivated` when this row is activated, for rows that act rather than navigate. A row with neither callback is not selectable.
	onActivated: (() -> ())?,
	-- Test id for the row. Defaults to `{rail testId}--pane-item-{id}`.
	testId: string?,
	-- Label of the row. Truncates with an ellipsis.
	text: string,
}

export type NavigationRailPaneGroup = {
	-- Stable identifier, the key into `expandedGroups` and passed to `onExpandedGroupChanged`.
	id: Types.ItemId,
	-- Rows in this group, in order. Hidden while a titled group is collapsed, and always shown when `text` is omitted.
	items: { NavigationRailPaneItem },
	-- Header label. Without one the group has no header, cannot collapse, and its rows indent from depth 0.
	text: string?,
}

export type NavigationRailPane = {
	-- Id of the selected row. Leave it out when no row should be selected.
	activeItemId: Types.ItemId?,
	-- Open state per group id. A titled group missing from the map is closed. A group without `text` stays open.
	expandedGroups: { [Types.ItemId]: boolean },
	-- Groups of rows from top to bottom.
	groups: { NavigationRailPaneGroup },
	-- Shows the pane beside the rail. The rail widens by the pane width, easing unless reduced motion is on.
	isOpen: boolean,
	-- Called with the row id when a row without its own `onActivated` is activated. A row with neither callback is not selectable.
	onActivated: ((id: Types.ItemId) -> ())?,
	-- Called when the Back row is activated. Set `isOpen` to false to close the pane.
	onClose: () -> (),
	-- Called when a group header is activated, or when `activeItemId` moves into a closed group. Update `expandedGroups` to apply it.
	onExpandedGroupChanged: (id: Types.ItemId, isExpanded: boolean) -> (),
	-- Text of the Back row at the top of the pane.
	text: string,
}

return nil
