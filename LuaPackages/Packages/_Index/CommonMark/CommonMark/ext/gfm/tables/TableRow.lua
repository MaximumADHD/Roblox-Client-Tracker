-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/TableRow.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local CustomNode = require(Root.node.CustomNode)

type CustomNode = CustomNode.CustomNode

-- Table row of a TableHead or TableBody containing TableCell nodes.
export type TableRow = CustomNode

-- PORT NOTE: `extends CustomNode` is CustomNode.new with the class name as the kind (see
-- node/CustomNode.lua), and the module returns the constructor, as Strikethrough does.
local function TableRow(): TableRow
	return CustomNode.new("TableRow")
end

return TableRow
