-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/internal/TableHtmlNodeRenderer.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local HtmlNodeRendererContext = require(Root.renderer.html.HtmlNodeRendererContext)
local HtmlWriter = require(Root.renderer.html.HtmlWriter)
local LinkedHashMap = require(Root.internal.port.LinkedHashMap)
local Node = require(Root.node.Node)
local TableBlock = require(Root.ext.gfm.tables.TableBlock)
local TableBody = require(Root.ext.gfm.tables.TableBody)
local TableCell = require(Root.ext.gfm.tables.TableCell)
local TableHead = require(Root.ext.gfm.tables.TableHead)
local TableNodeRenderer = require(Root.ext.gfm.tables.internal.TableNodeRenderer)
local TableRow = require(Root.ext.gfm.tables.TableRow)

type Alignment = TableCell.Alignment
type HtmlNodeRendererContext = HtmlNodeRendererContext.HtmlNodeRendererContext
type HtmlWriter = HtmlWriter.HtmlWriter
type LinkedHashMap<K, V> = LinkedHashMap.LinkedHashMap<K, V>
type Node = Node.Node
type TableBlock = TableBlock.TableBlock
type TableBody = TableBody.TableBody
type TableCell = TableCell.TableCell
type TableHead = TableHead.TableHead
type TableNodeRenderer = TableNodeRenderer.TableNodeRenderer
type TableRow = TableRow.TableRow

local TableHtmlNodeRenderer = setmetatable({}, { __index = TableNodeRenderer })
TableHtmlNodeRenderer.__index = TableHtmlNodeRenderer

type TableHtmlNodeRendererFields = {
	_htmlWriter: HtmlWriter,
	_context: HtmlNodeRendererContext,
	renderBlock: (self: TableHtmlNodeRenderer, tableBlock: TableBlock) -> (),
	renderHead: (self: TableHtmlNodeRenderer, tableHead: TableHead) -> (),
	renderBody: (self: TableHtmlNodeRenderer, tableBody: TableBody) -> (),
	renderRow: (self: TableHtmlNodeRenderer, tableRow: TableRow) -> (),
	renderCell: (self: TableHtmlNodeRenderer, tableCell: TableCell) -> (),
	renderChildren: (self: TableHtmlNodeRenderer, parent: Node) -> (),
}

export type TableHtmlNodeRenderer = TableNodeRenderer & TableHtmlNodeRendererFields

local ALIGN_VALUES: { [Alignment]: string } = {
	LEFT = "left",
	CENTER = "center",
	RIGHT = "right",
}

function TableHtmlNodeRenderer.new(context: HtmlNodeRendererContext): TableHtmlNodeRenderer
	return setmetatable({ _htmlWriter = context:getWriter(), _context = context }, TableHtmlNodeRenderer) :: any
end

-- PORT NOTE: Map.of() is LinkedHashMap.of().
local function getAttributes(self: TableHtmlNodeRenderer, node: Node, tagName: string): LinkedHashMap<string, string?>
	return self._context:extendAttributes(node, tagName, LinkedHashMap.of())
end

-- PORT NOTE: Map.of("align", ...) is a one-entry LinkedHashMap, because LinkedHashMap.of() only
-- builds the empty map. getAlignValue's lookup table has no IllegalStateException branch: the
-- Alignment union has no other value.
local function getCellAttributes(
	self: TableHtmlNodeRenderer,
	tableCell: TableCell,
	tagName: string
): LinkedHashMap<string, string?>
	local alignment: Alignment? = tableCell.alignment
	if alignment ~= nil then
		local attributes: LinkedHashMap<string, string?> = LinkedHashMap.new()
		attributes:put("align", ALIGN_VALUES[alignment])
		return self._context:extendAttributes(tableCell, tagName, attributes)
	else
		return self._context:extendAttributes(tableCell, tagName, LinkedHashMap.of())
	end
end

function TableHtmlNodeRenderer.renderBlock(self: TableHtmlNodeRenderer, tableBlock: TableBlock)
	self._htmlWriter:line()
	self._htmlWriter:tag("table", getAttributes(self, tableBlock, "table"))
	self:renderChildren(tableBlock)
	self._htmlWriter:tag("/table")
	self._htmlWriter:line()
end

function TableHtmlNodeRenderer.renderHead(self: TableHtmlNodeRenderer, tableHead: TableHead)
	self._htmlWriter:line()
	self._htmlWriter:tag("thead", getAttributes(self, tableHead, "thead"))
	self:renderChildren(tableHead)
	self._htmlWriter:tag("/thead")
	self._htmlWriter:line()
end

function TableHtmlNodeRenderer.renderBody(self: TableHtmlNodeRenderer, tableBody: TableBody)
	self._htmlWriter:line()
	self._htmlWriter:tag("tbody", getAttributes(self, tableBody, "tbody"))
	self:renderChildren(tableBody)
	self._htmlWriter:tag("/tbody")
	self._htmlWriter:line()
end

function TableHtmlNodeRenderer.renderRow(self: TableHtmlNodeRenderer, tableRow: TableRow)
	self._htmlWriter:line()
	self._htmlWriter:tag("tr", getAttributes(self, tableRow, "tr"))
	self:renderChildren(tableRow)
	self._htmlWriter:tag("/tr")
	self._htmlWriter:line()
end

function TableHtmlNodeRenderer.renderCell(self: TableHtmlNodeRenderer, tableCell: TableCell)
	local tagName = if tableCell.header then "th" else "td"
	self._htmlWriter:line()
	self._htmlWriter:tag(tagName, getCellAttributes(self, tableCell, tagName))
	self:renderChildren(tableCell)
	self._htmlWriter:tag("/" .. tagName)
	self._htmlWriter:line()
end

function TableHtmlNodeRenderer.renderChildren(self: TableHtmlNodeRenderer, parent: Node)
	local node = parent:getFirstChild()
	while node ~= nil do
		local next = node:getNext()
		self._context:render(node)
		node = next
	end
end

return TableHtmlNodeRenderer
