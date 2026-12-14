-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/TableHead.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local CustomNode = require(Root.node.CustomNode)

type CustomNode = CustomNode.CustomNode

-- Table head of a TableBlock containing TableRow nodes.
export type TableHead = CustomNode

-- PORT NOTE: `extends CustomNode` is CustomNode.new with the class name as the kind (see
-- node/CustomNode.lua), and the module returns the constructor, as Strikethrough does.
local function TableHead(): TableHead
	return CustomNode.new("TableHead")
end

return TableHead
