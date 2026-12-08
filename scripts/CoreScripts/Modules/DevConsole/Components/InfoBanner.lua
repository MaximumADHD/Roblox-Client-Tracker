--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

local CellLabel = require(script.Parent.CellLabel)
local Constants = require(script.Parent.Parent.Constants)

local BANNER_HEIGHT = 20
local ACCENT_WIDTH = 2
local LABEL_PADDING_LEFT = 10

export type Props = {
	text: string,
	layoutOrder: number?,
	autoHeight: boolean?,
}

local function InfoBanner(props: Props)
	return Roact.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, BANNER_HEIGHT),
		AutomaticSize = if props.autoHeight then Enum.AutomaticSize.Y else nil,
		LayoutOrder = props.layoutOrder,
		BackgroundColor3 = Constants.Color.TextBoxGray,
		BorderSizePixel = 0,
	}, {
		Accent = Roact.createElement("Frame", {
			Size = UDim2.new(0, ACCENT_WIDTH, 1, 0),
			BackgroundColor3 = Constants.Color.HighlightBlue,
			BorderSizePixel = 0,
		}),
		Label = Roact.createElement(CellLabel, {
			text = props.text,
			size = UDim2.new(1, -LABEL_PADDING_LEFT, if props.autoHeight then 0 else 1, 0),
			automaticSize = if props.autoHeight then Enum.AutomaticSize.Y else nil,
			pos = UDim2.new(0, LABEL_PADDING_LEFT, 0, 0),
		}),
	})
end

return InfoBanner
