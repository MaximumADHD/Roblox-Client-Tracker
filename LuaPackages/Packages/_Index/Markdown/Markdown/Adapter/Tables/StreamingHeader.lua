-- While a message streams in, a table's header row arrives before its delimiter row, and GFM
-- parses the header as a paragraph until then. For a source that may still grow, `complete` adds
-- the delimiter row the header will get (or finishes a partial one), so the header draws as a
-- table with no body, as the old parser draws it. It only touches a header at the end of the
-- source that starts a block with a pipe, as the old parser does.

local Root = script:FindFirstAncestor("Markdown")
local Packages = Root.Parent
local CommonMark = require(Packages.CommonMark)

type ParseOptions = CommonMark.ParseOptions

local byte, find, gsub, match, rep, split =
	string.byte, string.find, string.gsub, string.match, string.rep, string.split

local PIPE = byte("|")
local NEWLINE = 10

local function cellCount(line: string): number
	local trimmed = match(line, "^%s*(.-)%s*$") or ""
	trimmed = gsub(trimmed, "^|", "")
	trimmed = gsub(trimmed, "|$", "")
	trimmed = gsub(trimmed, "\\|", "")
	local _, pipes = gsub(trimmed, "|", "")
	return pipes + 1
end

local function isBlank(line: string): boolean
	return find(line, "%S") == nil
end

local function isDelimiterRow(line: string): boolean
	if not find(line, "|", 1, true) then
		return false
	end
	local trimmed = match(line, "^%s*(.-)%s*$") or ""
	trimmed = gsub(trimmed, "^|", "")
	trimmed = gsub(trimmed, "|$", "")
	for cell in string.gmatch(trimmed .. "|", "([^|]*)|") do
		if not match(cell, "^%s*:?%-+:?%s*$") then
			return false
		end
	end
	return true
end

local function couldBecomeDelimiterRow(line: string, headerCellCount: number): boolean
	return find(line, "^[%s|:%-]*$") ~= nil
		and (isBlank(line) or find(line, "|", 1, true) ~= nil)
		and cellCount(line) <= headerCellCount
end

local function delimiterRow(cells: number): string
	return "|" .. rep(" --- |", cells)
end

local function startsHeader(lines: { string }, index: number): boolean
	return byte(lines[index], 1) == PIPE and (index == 1 or isBlank(lines[index - 1]))
end

-- CommonMark caches a parser per options table, so the span-keeping copy of each is made once
local spanOptionsCache: { [ParseOptions]: ParseOptions } = setmetatable({}, { __mode = "k" }) :: any

local function withBlockSpans(parseOptions: ParseOptions): ParseOptions
	local cached = spanOptionsCache[parseOptions]
	if cached == nil then
		local copy = table.clone(parseOptions)
		copy.includeSourceSpans = "BLOCKS"
		cached = table.freeze(copy)
		spanOptionsCache[parseOptions] = cached
	end
	return cached
end

-- Whether the source's last block is a paragraph of exactly the lines from `firstLine` to
-- `lastLine` (0-based), by the parser that will parse it. Asking the parser, with the profile's
-- own options, is the one way to agree with it about what a fence, an HTML block, a table row or
-- a list item holds, which a line-by-line scan can only approximate. A header the parser reads as
-- part of any other block is left alone, so it waits for more source and no row is ever added
-- to a line of real code.
local function endsInParagraph(source: string, firstLine: number, lastLine: number, parseOptions: ParseOptions): boolean
	local block = CommonMark.parse(source, withBlockSpans(parseOptions)):getLastChild()
	if block == nil or block.kind ~= "Paragraph" then
		return false
	end
	local spans = block:getSourceSpans()
	return #spans == lastLine - firstLine + 1
		and spans[1]:getLineIndex() == firstLine
		and spans[#spans]:getLineIndex() == lastLine
end

local StreamingHeader = {}

local function lineStart(source: string, before: number): number
	local position = before
	while position > 1 and byte(source, position - 1) ~= NEWLINE do
		position -= 1
	end
	return position
end

-- Whether the last line, or the one before it, starts with a pipe: the only sources `complete`
-- changes, found without splitting a long message on every streamed chunk.
local function endsNearPipe(source: string): boolean
	local last = lineStart(source, #source + 1)
	if byte(source, last) == PIPE then
		return true
	end
	return last > 1 and byte(source, lineStart(source, last - 1)) == PIPE
end

-- `parseOptions` are the options the completed source will be parsed with
function StreamingHeader.complete(source: string, parseOptions: ParseOptions): string
	-- CommonMark ends a line at "\r\n" and at a lone "\r" as well as at "\n"
	local text = if find(source, "\r", 1, true) ~= nil then (gsub(source, "\r\n?", "\n")) else source
	if not endsNearPipe(text) then
		return source
	end
	local lines = split(text, "\n")
	local last = #lines

	-- A header whose delimiter row has started, or has not arrived at the end of the last line
	if last >= 2 and startsHeader(lines, last - 1) then
		local header = lines[last - 1]
		local count = cellCount(header)
		local partial = lines[last]
		-- a blank last line ends the paragraph at the header, where a partial row continues it
		local lastLine = if isBlank(partial) then last - 2 else last - 1
		if
			couldBecomeDelimiterRow(partial, count)
			and not (isDelimiterRow(partial) and cellCount(partial) == count)
			and endsInParagraph(text, last - 2, lastLine, parseOptions)
		then
			lines[last] = delimiterRow(count)
			return table.concat(lines, "\n")
		end
		return source
	end

	if startsHeader(lines, last) and endsInParagraph(text, last - 1, last - 1, parseOptions) then
		return text .. "\n" .. delimiterRow(cellCount(lines[last]))
	end
	return source
end

return StreamingHeader
