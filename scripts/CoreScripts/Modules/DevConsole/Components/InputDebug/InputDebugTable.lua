--!strict
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)

local Components = script.Parent.Parent
local CellLabel = require(Components.CellLabel)
local HeaderButton = require(Components.HeaderButton)

local Constants = require(script.Parent.Parent.Parent.Constants)
local Formatting = require(script.Parent.InputDebugConstants)
local LINE_WIDTH = Constants.GeneralFormatting.LineWidth
local LINE_COLOR = Formatting.LineColor
local CELL_PADDING = Formatting.CellPadding
local HEADER_HEIGHT = Formatting.HeaderFrameHeight
local ENTRY_HEIGHT = Formatting.EntryFrameHeight

export type Props = {
	headers: { string },
	cellWidths: { number },
	rows: { { string } },
	emptyText: string?,
	layoutOrder: number?,
}

local function columnOffsets(cellWidths: { number }): { number }
	local offsets = {}
	local cursor = 0
	for _, width in ipairs(cellWidths) do
		table.insert(offsets, cursor)
		cursor += width
	end
	return offsets
end

local function verticalLines(offsets: { number }, height: number?): { [string]: React.ReactNode }
	local lines: { [string]: React.ReactNode } = {}
	local lineSize = if height ~= nil then UDim2.fromOffset(LINE_WIDTH, height) else UDim2.new(0, LINE_WIDTH, 1, 0)
	for index = 2, #offsets do
		lines[string.format("VerticalLine_%d", index)] = Roact.createElement("Frame", {
			Size = lineSize,
			Position = UDim2.fromScale(offsets[index], 0),
			BackgroundColor3 = LINE_COLOR,
			BorderSizePixel = 0,
		})
	end
	return lines
end

local function horizontalLine(yScale: number, yOffset: number)
	return Roact.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, LINE_WIDTH),
		Position = UDim2.new(0, 0, yScale, yOffset),
		BackgroundColor3 = LINE_COLOR,
		BorderSizePixel = 0,
	})
end

local function InputDebugTable(props: Props)
	local headers = props.headers
	local cellWidths = props.cellWidths
	local rows = props.rows
	local offsets = columnOffsets(cellWidths)

	local children: { [string]: React.ReactNode } = {
		Layout = Roact.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	}

	local headerCells: { [string]: React.ReactNode } = verticalLines(offsets, HEADER_HEIGHT)
	for index, name in ipairs(headers) do
		headerCells[name] = Roact.createElement(HeaderButton, {
			text = name,
			size = UDim2.new(cellWidths[index], -CELL_PADDING, 0, HEADER_HEIGHT),
			pos = UDim2.new(offsets[index], CELL_PADDING, 0, 0),
		})
	end
	headerCells.upperHorizontalLine = horizontalLine(0, 0)
	headerCells.lowerHorizontalLine = horizontalLine(1, -LINE_WIDTH)
	children.Header = Roact.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, HEADER_HEIGHT),
		BackgroundColor3 = Formatting.TableHeaderColor,
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		LayoutOrder = 1,
	}, headerCells)

	if #rows == 0 then
		children.Empty = Roact.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, ENTRY_HEIGHT),
			BackgroundColor3 = Formatting.RowColor,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			LayoutOrder = 2,
		}, {
			Label = Roact.createElement(CellLabel, {
				text = props.emptyText or "None",
				size = UDim2.new(1, -CELL_PADDING, 1, 0),
				pos = UDim2.fromOffset(CELL_PADDING, 0),
			}),
		})
	else
		for rowIndex, row in ipairs(rows) do
			local rowCells: { [string]: React.ReactNode } = verticalLines(offsets)
			for columnIndex, value in ipairs(row) do
				rowCells[string.format("Cell_%d", columnIndex)] = Roact.createElement(CellLabel, {
					text = value,
					size = UDim2.new(cellWidths[columnIndex], -CELL_PADDING, 0, ENTRY_HEIGHT),
					pos = UDim2.new(offsets[columnIndex], CELL_PADDING, 0, 0),
					automaticSize = Enum.AutomaticSize.Y,
				})
			end
			rowCells.lowerHorizontalLine = horizontalLine(1, -LINE_WIDTH)
			children[string.format("Row_%d", rowIndex)] = Roact.createElement("Frame", {
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = if rowIndex % 2 == 0 then Formatting.AltRowColor else Formatting.RowColor,
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				LayoutOrder = rowIndex + 1,
			}, rowCells)
		end
	end

	return Roact.createElement("Frame", {
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = props.layoutOrder,
	}, children)
end

return InputDebugTable
