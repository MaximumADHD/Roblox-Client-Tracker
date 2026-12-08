--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)

local Constants = require(script.Parent.Parent.Parent.Constants)

local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local VoiceDebugRoleHeaderCell = require(script.Parent.VoiceDebugRoleHeaderCell)

local Text = RoleConstants.Text

local COL_WIDTH = UDim.new(RoleConstants.SUBSCRIPTION_COL_SCALE, 0)
local SSRC_COLUMN_INDEX = RoleConstants.SSRC_COLUMN_INDEX

local FLAG_COLUMNS = {
	{ key = "culled", header = Text.CulledHeader },
	{ key = "isMuted", header = Text.MutedHeader },
	{ key = "isMutedLocally", header = Text.MutedLocallyHeader },
}

local function columnPos(index: number): UDim2
	return UDim2.new(UDim.new(RoleConstants.SUBSCRIPTION_COL_SCALE * index, 0), UDim.new(0, 0))
end

local function formatHexSsrc(ssrc: number?): string
	if type(ssrc) ~= "number" or ssrc ~= ssrc or ssrc % 1 ~= 0 then
		return Text.Unknown
	end
	return string.format(Text.SsrcFormat, ssrc)
end

local function formatYesNo(value: boolean?): string
	if type(value) ~= "boolean" then
		return Text.Unknown
	end
	return if value then Text.Yes else Text.No
end

type SubscriptionRow = {
	audioSsrc: number?,
	culled: boolean?,
	isMuted: boolean?,
	isMutedLocally: boolean?,
}

local function Badge(props: { size: UDim2, pos: UDim2, text: string })
	return Roact.createElement("Frame", {
		Size = props.size,
		Position = props.pos,
		BackgroundTransparency = 1,
	}, {
		Pill = Roact.createElement("TextLabel", {
			AnchorPoint = Vector2.new(0, RoleConstants.CENTER_Y_SCALE),
			Position = UDim2.new(0, 0, RoleConstants.CENTER_Y_SCALE, 0),
			Size = UDim2.new(0, 0, 0, RoleConstants.BADGE_HEIGHT),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = props.text,
			Font = Constants.Font.MainWindow,
			TextSize = Constants.DefaultFontSize.MainWindow + RoleConstants.BADGE_TEXT_SIZE_DELTA,
			TextColor3 = RoleConstants.BADGE_TEXT_COLOR,
			BackgroundColor3 = RoleConstants.BADGE_BACKGROUND_COLOR,
			BorderSizePixel = 0,
		}, {
			Corner = Roact.createElement("UICorner", {
				CornerRadius = UDim.new(0, RoleConstants.BADGE_CORNER_RADIUS),
			}),
			Padding = Roact.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, RoleConstants.BADGE_PADDING_X),
				PaddingRight = UDim.new(0, RoleConstants.BADGE_PADDING_X),
			}),
		}),
	})
end

local function FlagCell(props: {
	subscription: SubscriptionRow,
	field: string,
	index: number,
	viewerRole: string,
})
	local value = props.subscription[props.field]
	local size = UDim2.new(COL_WIDTH, UDim.new(1, 0))
	local pos = columnPos(props.index)

	if props.viewerRole == VoiceDebugViewerRole.Player then
		if value == true then
			return Roact.createElement(Badge, {
				text = RoleConstants.PlayerSubscriptionBadges[props.field],
				size = size,
				pos = pos,
			})
		end
		return nil
	end

	return Roact.createElement(CellLabel, {
		text = formatYesNo(value),
		size = size,
		pos = pos,
	})
end

local function HeaderCell(props: { text: string, index: number })
	return Roact.createElement(VoiceDebugRoleHeaderCell, {
		text = props.text,
		size = UDim2.new(COL_WIDTH, UDim.new(1, 0)),
		pos = columnPos(props.index),
	})
end

local function VoiceDebugRoleSubscriptions(props: {
	subscriptions: { SubscriptionRow }?,
	viewerRole: string,
	layoutOrder: number?,
})
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	local subscriptions = props.subscriptions or {}
	local viewerRole = props.viewerRole

	local headerCells = {
		AudioSsrc = Roact.createElement(HeaderCell, { text = Text.AudioSsrcHeader, index = SSRC_COLUMN_INDEX }),
	}
	for index, column in FLAG_COLUMNS do
		headerCells[column.key] = Roact.createElement(HeaderCell, { text = column.header, index = index })
	end

	local rows = {}
	for i, subscription in subscriptions do
		local cells = {
			AudioSsrc = Roact.createElement(CellLabel, {
				text = formatHexSsrc(subscription.audioSsrc),
				size = UDim2.new(COL_WIDTH, UDim.new(1, 0)),
				pos = columnPos(SSRC_COLUMN_INDEX),
			}),
		}
		for index, column in FLAG_COLUMNS do
			cells[column.key] = Roact.createElement(FlagCell, {
				subscription = subscription,
				field = column.key,
				index = index,
				viewerRole = viewerRole,
			})
		end

		rows["subscription" .. i] = Roact.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, RoleConstants.ROW_HEIGHT),
			LayoutOrder = i,
			BackgroundColor3 = Constants.Color.TextBoxGray,
			BackgroundTransparency = if subscription.culled == true then RoleConstants.CULLED_ROW_TRANSPARENCY else 1,
			BorderSizePixel = 0,
		}, cells)
	end

	if next(rows) == nil then
		rows.placeholder = Roact.createElement(CellLabel, {
			text = Text.Unknown,
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, RoleConstants.ROW_HEIGHT),
			pos = UDim2.new(),
		})
	end

	return Roact.createElement(CollapsibleSection, {
		title = Text.SubscriptionsTitle,
		layoutOrder = props.layoutOrder,
	}, {
		Table = Roact.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = 1,
		}, {
			UIListLayout = Roact.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
			Header = Roact.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, RoleConstants.ROW_HEIGHT),
				LayoutOrder = 1,
				BackgroundTransparency = 1,
			}, headerCells),
			Rows = Roact.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 2,
				BackgroundTransparency = 1,
			}, {
				UIListLayout = Roact.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
				Rows = Roact.createFragment(rows),
			}),
		}),
	})
end

return VoiceDebugRoleSubscriptions
