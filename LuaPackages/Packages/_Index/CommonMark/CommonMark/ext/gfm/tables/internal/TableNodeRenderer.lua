-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/internal/TableNodeRenderer.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local Node = require(Root.node.Node)
local NodeRenderer = require(Root.renderer.NodeRenderer)

type Node = Node.Node
type NodeRenderer = NodeRenderer.NodeRenderer

-- PORT NOTE: the abstract base has no fields of its own, so it takes its interface's type
-- (porting-from-java.md, Inheritance), and subclasses chain their `__index` to this table and
-- define the abstract renderBlock, renderHead, renderBody, renderRow and renderCell.
-- instanceof dispatches on the node's kind.
export type TableNodeRenderer = NodeRenderer

local TableNodeRenderer = {}
TableNodeRenderer.__index = TableNodeRenderer

-- PORT NOTE: Set.of(TableBlock.class, ...) is an array of their kinds (see renderer/NodeRenderer.lua).
function TableNodeRenderer.getNodeTypes(_self: TableNodeRenderer): { string }
	return { "TableBlock", "TableHead", "TableBody", "TableRow", "TableCell" }
end

function TableNodeRenderer.render(self: any, node: Node)
	local kind = node.kind
	if kind == "TableBlock" then
		self:renderBlock(node)
	elseif kind == "TableHead" then
		self:renderHead(node)
	elseif kind == "TableBody" then
		self:renderBody(node)
	elseif kind == "TableRow" then
		self:renderRow(node)
	elseif kind == "TableCell" then
		self:renderCell(node)
	end
end

return TableNodeRenderer
