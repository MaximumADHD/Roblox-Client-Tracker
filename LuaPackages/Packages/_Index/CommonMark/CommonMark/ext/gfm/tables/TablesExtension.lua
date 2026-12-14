-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/TablesExtension.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local Extension = require(Root.Extension)
local TableBlockParser = require(Root.ext.gfm.tables.internal.TableBlockParser)

type Extension = Extension.Extension
type HtmlNodeRendererContext = typeof(require(Root.internal.port.RendererTypes).HtmlNodeRendererContext)
type HtmlNodeRendererFactory = typeof(require(Root.internal.port.RendererTypes).HtmlNodeRendererFactory)
type HtmlRendererBuilder = Extension.HtmlRendererBuilder
type NodeRenderer = typeof(require(Root.internal.port.RendererTypes).NodeRenderer)
type ParserBuilder = Extension.ParserBuilder

-- The default limit for the maximum number of cells, see Builder.maxCells
local DEFAULT_MAX_CELLS = 1_000_000

-- Extension for GFM tables using "|" pipes (GitHub Flavored Markdown).
--
-- Create it with create() and then configure it on the builders (Parser.Builder.extensions,
-- HtmlRenderer.Builder.extensions).
--
-- The parsed tables are turned into TableBlock blocks.
--
-- See https://github.github.com/gfm/#tables-extension-
--
-- PORT NOTE: the class is an Extension table (see Extension.lua), as StrikethroughExtension's is,
-- and its hooks close over the private maxCells field. TextContentRenderer and MarkdownRenderer
-- are out of scope, so their two extend overloads, and the TableTextContentNodeRenderer and
-- TableMarkdownNodeRenderer they register, aren't ported.
local TablesExtension = {
	DEFAULT_MAX_CELLS = DEFAULT_MAX_CELLS,
}

-- PORT NOTE: declared here so that builder() can reference it; its methods follow Java's order,
-- at the end of the file.
local Builder = {}
Builder.__index = Builder

type BuilderFields = {
	_maxCells: number?,
	maxCells: (self: Builder, maxCells: number?) -> Builder,
	build: (self: Builder) -> Extension,
}

export type Builder = typeof(setmetatable({} :: BuilderFields, Builder))

-- PORT NOTE: the private constructor is a local function rather than TablesExtension.new, so only
-- Builder.build can call it.
local function new(builder: Builder): Extension
	local maxCells = builder._maxCells
	return {
		extendParser = function(parserBuilder: ParserBuilder)
			parserBuilder:customBlockParserFactory(TableBlockParser.Factory.new(maxCells))
		end,
		extendHtmlRenderer = function(rendererBuilder: HtmlRendererBuilder)
			-- PORT NOTE: TableHtmlNodeRenderer is required here, not at module scope, so that
			-- parsing doesn't load the HTML renderer (see StrikethroughExtension).
			local TableHtmlNodeRenderer = require(Root.ext.gfm.tables.internal.TableHtmlNodeRenderer)
			-- PORT NOTE: the method reference TableHtmlNodeRenderer::new is a table implementing
			-- HtmlNodeRendererFactory.
			local factory: HtmlNodeRendererFactory = {
				create = function(_self: HtmlNodeRendererFactory, context: HtmlNodeRendererContext): NodeRenderer
					return TableHtmlNodeRenderer.new(context)
				end,
			}
			rendererBuilder:nodeRendererFactory(factory)
		end,
	}
end

-- Returns the extension with default options
function TablesExtension.create(): Extension
	return TablesExtension.builder():build()
end

-- Returns a builder to configure the behavior of the extension.
function TablesExtension.builder(): Builder
	return Builder.new()
end

-- PORT NOTE: Java's implicit default constructor, with the field initializer
-- `maxCells = DEFAULT_MAX_CELLS`.
function Builder.new(): Builder
	return setmetatable({ _maxCells = DEFAULT_MAX_CELLS }, Builder) :: any
end

-- Set the maximum number of cells that are parsed for a single table; if more cells are present
-- in the source, parsing will raise an error. This is to guard against malicious input.
--
-- The default is DEFAULT_MAX_CELLS; use nil for no limit.
function Builder.maxCells(self: Builder, maxCells: number?): Builder
	self._maxCells = maxCells
	return self
end

function Builder.build(self: Builder): Extension
	return new(self)
end

TablesExtension.Builder = Builder

return TablesExtension
