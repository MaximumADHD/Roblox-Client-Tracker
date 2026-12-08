--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Constants = require(script.Parent.Parent.Parent.Constants)

type Props = {
	text: string,
	size: UDim2,
	pos: UDim2,
}

local function VoiceDebugRoleHeaderCell(props: Props)
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	return Roact.createElement("TextLabel", {
		Text = string.upper(props.text),
		Size = props.size,
		Position = props.pos,
		Font = Constants.Font.MainWindowHeader,
		TextSize = Constants.DefaultFontSize.MainWindowHeader,
		TextColor3 = Constants.Color.BorderGray,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
	})
end

return VoiceDebugRoleHeaderCell
