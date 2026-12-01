--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Types = require(Root.Types)
local flatten = require(Root.Layout.flatten)
local mergeRow = require(Root.Layout.merge)

type FlatLeaf = flatten.FlatLeaf
type Props = Types.Props

type Pending = {
	leaf: FlatLeaf,
	props: Props,
	size: Vector2,
	index: number,
	-- Set when this entry is several runs merged into one label (see Layout/merge).
	members: { Pending }?,
	membersWidth: number?,
}

type Row = {
	pending: { Pending },
	width: number,
	height: number,
	-- Width before trailing whitespace is trimmed: what the row needs to fit unwrapped.
	rawWidth: number,
}

type Rows = {
	rows: { Row },
	-- Whether any row ended because content didn't fit, rather than at a HardBreak.
	wrapped: boolean,
}

-- An Atomic Leaf's view may have reported its real size; that wins over measure.
local function sizeOf(leaf: FlatLeaf, props: Props, context: Types.MeasureContext): Vector2
	local definition = leaf.definition
	if definition.split == nil and context.reportedSize ~= nil then
		local reported = context.reportedSize(leaf.key, props)
		if reported ~= nil then
			return reported
		end
	end
	return definition.measure(props, context)
end

-- Guarantees progress on pathological input, like the existing InlineLayout's iteration cap.
local BASE_ITERATIONS = 1000
local ITERATIONS_PER_ITEM = 16

local function closeRow(row: Row, context: Types.MeasureContext)
	local rawWidth = 0
	for _, pending in row.pending do
		rawWidth += pending.size.X
	end
	row.rawWidth = rawWidth
	local last = row.pending[#row.pending]
	if last ~= nil and last.leaf.definition.trimEnd ~= nil then
		local trimmed = last.leaf.definition.trimEnd(last.props)
		if trimmed ~= last.props then
			last.props = trimmed
			last.size = sizeOf(last.leaf, trimmed, context)
		end
	end
	local width, height = 0, 0
	for _, pending in row.pending do
		width += pending.size.X
		height = math.max(height, pending.size.Y)
	end
	row.width = width
	row.height = height
end

local function alignOffset(alignment: Enum.HorizontalAlignment, available: number, rowWidth: number): number
	if alignment == Enum.HorizontalAlignment.Center then
		return (available - rowWidth) / 2
	elseif alignment == Enum.HorizontalAlignment.Right then
		return available - rowWidth
	end
	return 0
end

local function breakIntoRows(items: { flatten.FlatItem }, width: number, context: Types.MeasureContext): Rows
	local rows: { Row } = {}
	local row: Row = { pending = {}, width = 0, height = 0, rawWidth = 0 }
	local wrapped = false
	local available = width
	local rowStartedByWrap = false
	local iterations = 0
	local maxIterations = BASE_ITERATIONS + #items * ITERATIONS_PER_ITEM

	local function flushRow(startedByWrap: boolean)
		closeRow(row, context)
		table.insert(rows, row)
		row = { pending = {}, width = 0, height = 0, rawWidth = 0 }
		available = width
		rowStartedByWrap = startedByWrap
		wrapped = wrapped or startedByWrap
	end

	local function push(leaf: FlatLeaf, props: Props, size: Vector2, index: number)
		table.insert(row.pending, { leaf = leaf, props = props, size = size, index = index })
		available -= size.X
	end

	for _, item in items do
		if item.type == "HardBreak" then
			flushRow(false)
			continue
		end
		local leaf = item :: FlatLeaf
		local definition = leaf.definition
		local props: Props? = leaf.props
		local index = 0

		while props ~= nil and iterations < maxIterations do
			iterations += 1
			if #row.pending == 0 and rowStartedByWrap and definition.trimStart ~= nil then
				props = definition.trimStart(props)
				if props == nil then
					break
				end
			end
			local current = props :: Props
			local size = sizeOf(leaf, current, context)
			if size.X <= available then
				index += 1
				push(leaf, current, size, index)
				break
			end

			if definition.split ~= nil then
				local head, tail = definition.split(current, available, false, context)
				local headSize = definition.measure(head, context)
				if tail ~= nil and headSize.X <= available then
					index += 1
					push(leaf, head, headSize, index)
					props = tail
					flushRow(true)
					continue
				end
			end

			if #row.pending == 0 then
				local head, tail = current, nil
				if definition.split ~= nil and definition.canForceSplit then
					head, tail = definition.split(current, available, true, context)
				end
				index += 1
				push(leaf, head, sizeOf(leaf, head, context), index)
				props = tail
			end
			flushRow(true)
		end
	end

	if #row.pending > 0 then
		closeRow(row, context)
		table.insert(rows, row)
	end
	return { rows = rows, wrapped = wrapped }
end

local function layout(
	items: { flatten.FlatItem },
	width: number,
	options: Types.LayoutOptions,
	context: Types.MeasureContext
): Types.LayoutResult
	local alignment = options.HorizontalAlignment or Enum.HorizontalAlignment.Left
	local padding = options.VerticalPadding or 0
	local broken: Rows = if width > 0 then breakIntoRows(items, width, context) else { rows = {}, wrapped = false }
	local rows = broken.rows
	if options.mergeText then
		for _, row in rows do
			row.pending = mergeRow(row.pending :: any, context) :: any
			local rowWidth = 0
			for _, pending in row.pending do
				rowWidth += pending.size.X
			end
			row.width = rowWidth
		end
	end
	local contentWidth, naturalWidth = 0, 0
	for _, row in rows do
		contentWidth = math.max(contentWidth, row.width)
		naturalWidth = math.max(naturalWidth, row.rawWidth)
	end
	-- Fitted content is as wide as its widest row, so rows align within that, not the available width.
	local alignWidth = if options.fitContent then contentWidth else width

	local fragments: { Types.Fragment } = {}
	-- One Decoration per Span, holding a rect for each row the Span covers.
	local spanRows: { [string]: { span: Types.SpanRef, rows: { Types.DecorationRow } } } = {}
	local spanOrder: { string } = {}
	local y = 0

	for rowIndex, row in rows do
		if rowIndex > 1 then
			y += padding
		end
		local x = alignOffset(alignment, alignWidth, row.width)
		local spanExtents: { [string]: { minX: number, maxX: number } } = {}
		local rowSpans: { Types.SpanRef } = {}

		for _, pending in row.pending do
			local position = Vector2.new(x, y + (row.height - pending.size.Y) / 2)
			table.insert(fragments, {
				key = `{pending.leaf.key}#{pending.index}`,
				leafKey = pending.leaf.key,
				definition = pending.leaf.definition,
				props = pending.props,
				spans = pending.leaf.spans,
				position = position,
				size = pending.size,
			})
			-- A merged label still has each run's own extent, so a link's Decoration covers only the link.
			local runs: { Pending } = pending.members or { pending }
			local scale = if pending.members then pending.size.X / math.max(pending.membersWidth or 1, 1) else 1
			local runX = x
			for _, run in runs do
				local runWidth = run.size.X * scale
				for _, span in run.leaf.spans do
					if span.definition.decoration == nil then
						continue
					end
					local extent = spanExtents[span.key]
					if extent == nil then
						spanExtents[span.key] = { minX = runX, maxX = runX + runWidth }
						table.insert(rowSpans, span)
					else
						extent.maxX = runX + runWidth
					end
				end
				runX += runWidth
			end
			x += pending.size.X
		end

		for _, span in rowSpans do
			local extent = spanExtents[span.key]
			local entry = spanRows[span.key]
			if entry == nil then
				entry = { span = span, rows = {} }
				spanRows[span.key] = entry
				table.insert(spanOrder, span.key)
			end
			table.insert(entry.rows, {
				position = Vector2.new(extent.minX, y),
				size = Vector2.new(extent.maxX - extent.minX, row.height),
			})
		end

		y += row.height
	end

	local decorations: { Types.DecorationFragment } = {}
	for _, spanKey in spanOrder do
		local entry = spanRows[spanKey]
		local definition = entry.span.definition.decoration :: Types.DecorationDefinition
		local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
		for _, row in entry.rows do
			minX = math.min(minX, row.position.X)
			minY = math.min(minY, row.position.Y)
			maxX = math.max(maxX, row.position.X + row.size.X)
			maxY = math.max(maxY, row.position.Y + row.size.Y)
		end
		local origin = Vector2.new(minX, minY)
		local relativeRows = table.create(#entry.rows)
		for index, row in entry.rows do
			relativeRows[index] = { position = row.position - origin, size = row.size }
		end
		table.insert(decorations, {
			key = spanKey,
			span = entry.span,
			definition = definition,
			position = origin,
			size = Vector2.new(maxX - minX, maxY - minY),
			rows = relativeRows,
		})
	end

	return {
		fragments = fragments,
		decorations = decorations,
		height = y,
		contentWidth = contentWidth,
		wrapped = broken.wrapped,
		naturalWidth = naturalWidth,
	}
end

return layout
