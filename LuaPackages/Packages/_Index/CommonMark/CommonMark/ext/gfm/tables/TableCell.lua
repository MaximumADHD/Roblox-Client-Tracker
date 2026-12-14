-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/TableCell.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local CustomNode = require(Root.node.CustomNode)

type CustomNode = CustomNode.CustomNode

-- How the cell is aligned horizontally.
export type Alignment = "LEFT" | "CENTER" | "RIGHT"

local ALIGNMENT = table.freeze({
	LEFT = "LEFT" :: "LEFT",
	CENTER = "CENTER" :: "CENTER",
	RIGHT = "RIGHT" :: "RIGHT",
})

-- Table cell of a TableRow containing inline nodes.
--
-- header: whether the cell is a header or not
-- alignment: the cell alignment or nil if no specific alignment
-- width: the number of dash and colon characters in the delimiter row of the table for this
-- column
export type TableCell = CustomNode & {
	header: boolean,
	alignment: Alignment?,
	width: number,
}

-- PORT NOTE: the private fields and their getters and setters are public fields (see
-- Strikethrough's delimiter), and the nested enum Alignment is the string-literal union plus the
-- constants table. The module returns a table, not the bare constructor, to carry the constants.
local TableCell = {
	Alignment = ALIGNMENT,
}

function TableCell.new(): TableCell
	local tableCell: TableCell = CustomNode.new("TableCell") :: any
	tableCell.header = false
	tableCell.alignment = nil
	tableCell.width = 0
	return tableCell
end

return TableCell
