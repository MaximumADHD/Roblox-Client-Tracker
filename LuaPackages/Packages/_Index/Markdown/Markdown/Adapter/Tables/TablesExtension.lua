-- GFM tables for a Markdown profile: CommonMark's tables extension, plus the old parser's
-- streaming behavior. With `isStreaming`, a header row at the end of the source parses as a
-- table with no body while its delimiter row arrives (StreamingHeader). It brings the TableBlock
-- rule too, so a profile that doesn't list it has no table nodes.

local Root = script:FindFirstAncestor("Markdown")
local Packages = Root.Parent
local AdapterTypes = require(Root.Adapter.AdapterTypes)
local CommonMark = require(Packages.CommonMark)
local Rules = require(Root.Adapter.Rules)
local StreamingHeader = require(script.Parent.StreamingHeader)
local TableKind = require(script.Parent.TableKind)

type AdapterExtension = AdapterTypes.AdapterExtension
type Builder = AdapterTypes.Builder
type EntryOptions = AdapterTypes.EntryOptions
type ParseOptions = CommonMark.ParseOptions

-- Each cell becomes renderer nodes and React elements, so the core's 1,000,000 default would
-- freeze the UI thread long before it is reached. `safeParse` catches the error past the limit.
local MAX_CELLS = 10_000

local TablesExtension = {
	MAX_CELLS = MAX_CELLS,
}

function TablesExtension.create(): AdapterExtension
	local core: AdapterExtension =
		CommonMark.Ext.Gfm.Tables.TablesExtension.builder():maxCells(MAX_CELLS):build() :: any
	return table.freeze({
		extendParser = core.extendParser,
		extendHtmlRenderer = core.extendHtmlRenderer,
		extendAdapter = function(builder: Builder)
			builder:block(TableKind.TableBlock, Rules.tableBlock(MAX_CELLS))
		end,
		prepareSource = function(source: string, options: EntryOptions, parseOptions: ParseOptions): string
			return if options.isStreaming == true then StreamingHeader.complete(source, parseOptions) else source
		end,
	})
end

return TablesExtension
