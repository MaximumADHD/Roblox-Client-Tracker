-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/TableBody.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local CustomNode = require(Root.node.CustomNode)

type CustomNode = CustomNode.CustomNode

-- Table body of a TableBlock containing TableRow nodes.
export type TableBody = CustomNode

-- PORT NOTE: `extends CustomNode` is CustomNode.new with the class name as the kind (see
-- node/CustomNode.lua), and the module returns the constructor, as Strikethrough does.
local function TableBody(): TableBody
	return CustomNode.new("TableBody")
end

return TableBody
