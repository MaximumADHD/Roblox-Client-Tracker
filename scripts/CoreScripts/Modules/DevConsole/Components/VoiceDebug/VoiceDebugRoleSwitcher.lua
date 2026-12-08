--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

local Constants = require(script.Parent.Parent.Parent.Constants)
local getFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

type ViewerRole = VoiceDebugViewerRole.ViewerRole

local ROLE_LABELS = {
	[VoiceDebugViewerRole.Player] = RoleConstants.Text.RoleSwitcherPlayer,
	[VoiceDebugViewerRole.Creator] = RoleConstants.Text.RoleSwitcherCreator,
	[VoiceDebugViewerRole.Builder] = RoleConstants.Text.RoleSwitcherBuilder,
}

export type Props = {
	tabRole: ViewerRole?,
	selectedRole: ViewerRole,
	layoutOrder: number?,
	onRoleSelected: (ViewerRole) -> (),
}

local function Segment(role: ViewerRole, isSelected: boolean, segmentLayoutOrder: number, onActivated: () -> ())
	return Roact.createElement("TextButton", {
		Text = ROLE_LABELS[role] or role,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, RoleConstants.ROLE_SWITCHER_SEGMENT_HEIGHT),
		LayoutOrder = segmentLayoutOrder,
		Font = Constants.Font.MainWindow,
		TextSize = Constants.DefaultFontSize.MainWindow + RoleConstants.ROLE_SWITCHER_TEXT_SIZE_DELTA,
		TextColor3 = if isSelected then Constants.Color.Text else Constants.Color.BorderGray,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		[Roact.Event.Activated] = onActivated,
	}, {
		Padding = Roact.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, RoleConstants.ROLE_SWITCHER_SEGMENT_PADDING_X),
			PaddingRight = UDim.new(0, RoleConstants.ROLE_SWITCHER_SEGMENT_PADDING_X),
		}),
		Underline = if isSelected
			then Roact.createElement("Frame", {
				AnchorPoint = Vector2.new(RoleConstants.ROLE_SWITCHER_UNDERLINE_ANCHOR_X, 1),
				Position = UDim2.new(RoleConstants.ROLE_SWITCHER_UNDERLINE_ANCHOR_X, 0, 1, 0),
				Size = UDim2.new(
					1,
					-RoleConstants.ROLE_SWITCHER_UNDERLINE_INSET,
					0,
					RoleConstants.ROLE_SWITCHER_UNDERLINE_HEIGHT
				),
				BackgroundColor3 = Constants.Color.SelectedBlue,
				BorderSizePixel = 0,
			})
			else nil,
	})
end

local function VoiceDebugRoleSwitcher(props: Props)
	if not getFFlagDevConsoleVoiceDebugRoleSwitcher() then
		return nil
	end
	local roles = VoiceDebugViewerRole.permittedRoles(props.tabRole)
	if #roles < RoleConstants.MIN_SWITCHABLE_ROLES then
		return nil
	end

	local children = {
		UIListLayout = Roact.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	}

	for index, role in roles do
		local isSelected = props.selectedRole == role
		children[role] = Segment(role, isSelected, index, function()
			if not isSelected then
				props.onRoleSelected(role)
			end
		end)
	end

	return Roact.createElement("Frame", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, RoleConstants.ROLE_SWITCHER_SEGMENT_HEIGHT),
		BackgroundTransparency = 1,
		LayoutOrder = props.layoutOrder,
	}, children)
end

return VoiceDebugRoleSwitcher
