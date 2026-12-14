-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/internal/TableBlockParser.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(Root.parser.block.AbstractBlockParser)
local BlockContinue = require(Root.parser.block.BlockContinue)
local BlockParserFactory = require(Root.parser.block.BlockParserFactory)
local BlockStart = require(Root.parser.block.BlockStart)
local Characters = require(Root.text.Characters)
local InlineParser = require(Root.parser.InlineParser)
local MatchedBlockParser = require(Root.parser.block.MatchedBlockParser)
local Node = require(Root.node.Node)
local ParserState = require(Root.parser.block.ParserState)
local SourceLine = require(Root.parser.SourceLine)
local SourceLines = require(Root.parser.SourceLines)
local SourceSpan = require(Root.node.SourceSpan)
local TableBlock = require(Root.ext.gfm.tables.TableBlock)
local TableBody = require(Root.ext.gfm.tables.TableBody)
local TableCell = require(Root.ext.gfm.tables.TableCell)
local TableHead = require(Root.ext.gfm.tables.TableHead)
local TableRow = require(Root.ext.gfm.tables.TableRow)

type AbstractBlockParser = AbstractBlockParser.AbstractBlockParser
type Alignment = TableCell.Alignment
type BlockContinue = BlockContinue.BlockContinue
type BlockParserFactory = BlockParserFactory.BlockParserFactory
type BlockStart = BlockStart.BlockStart
type InlineParser = InlineParser.InlineParser
type MatchedBlockParser = MatchedBlockParser.MatchedBlockParser
type Node = Node.Node
type ParserState = ParserState.ParserState
type SourceLine = SourceLine.SourceLine
type SourceSpan = SourceSpan.SourceSpan
type TableBlock = TableBlock.TableBlock
type TableCell = TableCell.TableCell

local byte, concat = string.byte, table.concat

local PIPE = byte("|")
local BACKSLASH = byte("\\")
local DASH = byte("-")
local COLON = byte(":")
local SPACE = byte(" ")
local TAB = byte("\t")

type TableCellInfo = {
	alignment: Alignment?,
	width: number,
}

local TableBlockParser = setmetatable({}, { __index = AbstractBlockParser })
TableBlockParser.__index = TableBlockParser

-- PORT NOTE: Java's canHaveLazyContinuationLines field is _canHaveLazyContinuationLines, because
-- the method of that name takes the field's own.
type TableBlockParserFields = {
	_block: TableBlock,
	_rowLines: { SourceLine },
	_columns: { TableCellInfo },
	_maxCells: number?,
	_cells: number,
	_canHaveLazyContinuationLines: boolean,
}

export type TableBlockParser = AbstractBlockParser & TableBlockParserFields

local function new(columns: { TableCellInfo }, headerLine: SourceLine, maxCells: number?): TableBlockParser
	return setmetatable({
		_block = TableBlock(),
		_rowLines = { headerLine },
		_columns = columns,
		_maxCells = maxCells,
		_cells = 0,
		_canHaveLazyContinuationLines = true,
	}, TableBlockParser) :: any
end

function TableBlockParser.canHaveLazyContinuationLines(self: TableBlockParser): boolean
	return self._canHaveLazyContinuationLines
end

function TableBlockParser.getBlock(self: TableBlockParser): Node
	return self._block
end

function TableBlockParser.tryContinue(self: TableBlockParser, state: ParserState): BlockContinue?
	local content = state:getLine():getContent()
	local pipe = Characters.find(PIPE, content, state:getNextNonSpaceIndex())
	if pipe ~= -1 then
		if pipe == state:getNextNonSpaceIndex() then
			-- If we *only* have a pipe character (and whitespace), that is not a valid table
			-- row and ends the table.
			if Characters.skipSpaceTab(content, pipe + 1, #content) == #content then
				-- We also don't want the pipe to be added via lazy continuation.
				self._canHaveLazyContinuationLines = false
				return BlockContinue.none()
			end
		end
		return BlockContinue.atIndex(state:getIndex())
	else
		return BlockContinue.none()
	end
end

function TableBlockParser.addLine(self: TableBlockParser, line: SourceLine)
	table.insert(self._rowLines, line)
end

-- PORT NOTE: Java appends each character to a StringBuilder. Here StringBuilder is an array of
-- strings, `concat`ed when a cell ends, and holds the slices of the row between special
-- characters plus the `|` and `\` pieces, to allocate one string per run rather than per byte.
local function flushRun(sb: { string }, row: string, runStart: number, upTo: number)
	if upTo > runStart then
		table.insert(sb, string.sub(row, runStart + 1, upTo))
	end
end

local function split(line: SourceLine): { SourceLine }
	local row = line:getContent()
	local nonSpace = Characters.skipSpaceTab(row, 0, #row)
	local cellStart = nonSpace
	local cellEnd = #row
	if byte(row, nonSpace + 1) == PIPE then
		-- This row has leading/trailing pipes - skip the leading pipe
		cellStart = nonSpace + 1
		-- Strip whitespace from the end but not the pipe or we could miss an empty ("||") cell
		local nonSpaceEnd = Characters.skipSpaceTabBackwards(row, #row - 1, cellStart)
		cellEnd = nonSpaceEnd + 1
	end
	local cells: { SourceLine } = {}
	local sb: { string } = {}
	-- PORT NOTE: the for loop is a while loop, because its body advances i past an escaped pipe.
	-- PORT NOTE: characters are collected as slices of the row between specials (`runStart` is
	-- where the current slice starts), not appended one at a time, to allocate far less on a
	-- table of many cells.
	local i = cellStart
	local runStart = cellStart
	while i < cellEnd do
		local c = byte(row, i + 1)
		if c == BACKSLASH then
			flushRun(sb, row, runStart, i)
			if i + 1 < cellEnd and byte(row, i + 2) == PIPE then
				-- Pipe is special for table parsing. An escaped pipe doesn't result in a new cell,
				-- but is passed down to inline parsing as an unescaped pipe. Note that that
				-- applies even for the `\|` in an input like `\\|` - in other words, table
				-- parsing doesn't support escaping backslashes.
				table.insert(sb, "|")
				i += 1
			else
				-- Preserve backslash before other characters or at end of line.
				table.insert(sb, "\\")
			end
			runStart = i + 1
		elseif c == PIPE then
			flushRun(sb, row, runStart, i)
			table.insert(cells, SourceLine.of(concat(sb), line:substring(cellStart, i):getSourceSpan()))
			table.clear(sb)
			-- + 1 to skip the pipe itself for the next cell's span
			cellStart = i + 1
			runStart = i + 1
		end
		i += 1
	end
	flushRun(sb, row, runStart, cellEnd)
	if #sb > 0 then
		table.insert(cells, SourceLine.of(concat(sb), line:substring(cellStart, #line:getContent()):getSourceSpan()))
	end
	return cells
end

local function parseCell(
	self: TableBlockParser,
	cell: SourceLine,
	column: number,
	inlineParser: InlineParser
): TableCell
	local maxCells = self._maxCells
	if maxCells ~= nil then
		if self._cells >= maxCells then
			error(`Aborting parsing because maximum number of cells reached (maxCells = {maxCells})`, 0)
		end
		self._cells += 1
	end
	local tableCell = TableCell.new()
	local sourceSpan = cell:getSourceSpan()
	if sourceSpan ~= nil then
		tableCell:addSourceSpan(sourceSpan)
	end

	-- PORT NOTE: columns are 1-based here, while column is 0-based.
	local cellInfo = self._columns[column + 1]
	if cellInfo ~= nil then
		tableCell.alignment = cellInfo.alignment
		tableCell.width = cellInfo.width
	end

	local content = cell:getContent()
	local start = Characters.skipSpaceTab(content, 0, #content)
	local finish = Characters.skipSpaceTabBackwards(content, #content - 1, start)
	inlineParser:parse(SourceLines.of(cell:substring(start, finish + 1)), tableCell)

	return tableCell
end

function TableBlockParser.parseInlines(self: TableBlockParser, inlineParser: InlineParser)
	local block = self._block
	local rowLines = self._rowLines
	local sourceSpans = block:getSourceSpans()

	local headerSourceSpan: SourceSpan? = sourceSpans[1]
	local head = TableHead()
	if headerSourceSpan ~= nil then
		head:addSourceSpan(headerSourceSpan)
	end
	block:appendChild(head)

	local headerRow = TableRow()
	headerRow:setSourceSpans(head:getSourceSpans())
	head:appendChild(headerRow)

	local headerCells = split(rowLines[1])
	local headerColumns = #headerCells
	for i = 0, headerColumns - 1 do
		local cell = headerCells[i + 1]
		local tableCell = parseCell(self, cell, i, inlineParser)
		tableCell.header = true
		headerRow:appendChild(tableCell)
	end

	local body = nil
	-- Body starts at index 2. 0 is header, 1 is separator.
	for rowIndex = 2, #rowLines - 1 do
		local rowLine = rowLines[rowIndex + 1]
		local sourceSpan: SourceSpan? = sourceSpans[rowIndex + 1]
		local cells = split(rowLine)
		local row = TableRow()
		if sourceSpan ~= nil then
			row:addSourceSpan(sourceSpan)
		end

		-- Body can not have more columns than head
		for i = 0, headerColumns - 1 do
			local cell = cells[i + 1] or SourceLine.of("", nil)
			local tableCell = parseCell(self, cell, i, inlineParser)
			row:appendChild(tableCell)
		end

		if body == nil then
			-- It's valid to have a table without body. In that case, don't add an empty TableBody
			-- node.
			body = TableBody()
			block:appendChild(body)
		end
		body:appendChild(row)
		-- PORT NOTE: Java's addSourceSpan(null) adds a null entry; this skips it, because a
		-- source span list holds no nil.
		if sourceSpan ~= nil then
			body:addSourceSpan(sourceSpan)
		end
	end
end

-- Examples of valid separators:
--
-- |-
-- -|
-- |-|
-- -|-
-- |-|-|
-- --- | ---
local function parseSeparator(s: string): { TableCellInfo }?
	local columns: { TableCellInfo } = {}
	local pipes = 0
	local valid = false
	local i = 0
	local width = 0
	local length = #s
	while i < length do
		local c = byte(s, i + 1)
		if c == PIPE then
			i += 1
			pipes += 1
			if pipes > 1 then
				-- More than one adjacent pipe not allowed
				return nil
			end
			-- Need at lest one pipe, even for a one column table
			valid = true
		elseif c == DASH or c == COLON then
			if pipes == 0 and #columns > 0 then
				-- Need a pipe after the first column (first column doesn't need to start with
				-- one)
				return nil
			end
			local left = false
			local right = false
			if c == COLON then
				left = true
				i += 1
				width += 1
			end
			local haveDash = false
			while i < length and byte(s, i + 1) == DASH do
				i += 1
				width += 1
				haveDash = true
			end
			if not haveDash then
				-- Need at least one dash
				return nil
			end
			if i < length and byte(s, i + 1) == COLON then
				right = true
				i += 1
				width += 1
			end
			local alignment: Alignment? = nil
			if left and right then
				alignment = TableCell.Alignment.CENTER
			elseif left then
				alignment = TableCell.Alignment.LEFT
			elseif right then
				alignment = TableCell.Alignment.RIGHT
			end
			table.insert(columns, { alignment = alignment, width = width })
			width = 0
			-- Next, need another pipe
			pipes = 0
		elseif c == SPACE or c == TAB then
			-- White space is allowed between pipes and columns
			i += 1
		else
			-- Any other character is invalid
			return nil
		end
	end
	if not valid then
		return nil
	end
	return columns
end

-- PORT NOTE: Factory implements BlockParserFactory directly, because AbstractBlockParserFactory
-- is dropped (ROACTCHAT-2833). Integer maxCells is number?, nil meaning no limit.
local Factory = {}
Factory.__index = Factory

type FactoryFields = {
	_maxCells: number?,
}

function Factory.new(maxCells: number?): BlockParserFactory
	return setmetatable({ _maxCells = maxCells } :: FactoryFields, Factory) :: any
end

function Factory.tryStart(self: any, state: ParserState, matchedBlockParser: MatchedBlockParser): BlockStart?
	local paragraphLines = matchedBlockParser:getParagraphLines():getLines()
	if #paragraphLines == 0 then
		return BlockStart.none()
	end
	local previousLine = paragraphLines[#paragraphLines]:getContent()
	if Characters.find(PIPE, previousLine, 0) ~= -1 then
		local line = state:getLine()
		local separatorLine = line:substring(state:getIndex(), #line:getContent())
		local columns = parseSeparator(separatorLine:getContent())
		if columns ~= nil and #columns > 0 then
			local paragraph = paragraphLines[#paragraphLines]
			local headerCells = split(paragraph)
			if #columns >= #headerCells then
				local parser = new(columns, paragraph, self._maxCells)
				return BlockStart.of(parser):atIndex(state:getIndex()):replaceParagraphLines(1)
			end
		end
	end
	return BlockStart.none()
end

TableBlockParser.Factory = Factory

return TableBlockParser
