--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Constants = require(script.Parent.Parent.Parent.Constants)

export type Props = {
	text: string,
	textColor: Color3?,
	layoutOrder: number?,
}

local function VoiceDebugRoleLogRow(props: Props)
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	return Roact.createElement("TextLabel", {
		Text = props.text,
		Size = UDim2.new(1, 0, 1, 0),
		LayoutOrder = props.layoutOrder,
		Font = Constants.Font.MainWindow,
		TextSize = Constants.DefaultFontSize.MainWindow,
		TextColor3 = props.textColor or Constants.Color.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BackgroundTransparency = 1,
	})
end

return VoiceDebugRoleLogRow
