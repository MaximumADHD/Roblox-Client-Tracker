--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)

local Constants = require(script.Parent.Parent.Parent.Constants)

local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local HeaderCell = require(script.Parent.VoiceDebugRoleHeaderCell)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local ConnectionState = RoleConstants.ConnectionState
local Text = RoleConstants.Text

local LABEL_COL_WIDTH = UDim.new(RoleConstants.LABEL_COL_SCALE, 0)
local LEG_COL_WIDTH = UDim.new(RoleConstants.LEG_COL_SCALE, 0)

local CONNECTION_STATE_COLORS = {
	[ConnectionState.Connected] = Constants.Color.HoverGreen,
	[ConnectionState.Connecting] = Constants.Color.WarningYellow,
	[ConnectionState.Reconnecting] = Constants.Color.WarningYellow,
	[ConnectionState.Disconnected] = Constants.Color.ErrorRed,
}

local function orUnknown(value: string?): string
	if value == nil or value == "" then
		return Text.Unknown
	end
	return value
end

type ConnectivityFields = {
	iceConnectionStatePublish: string?,
	iceConnectionStateSubscribe: string?,
	rebootCount: number?,
	timeToConnectedMs: number?,
	selectedCandidatePairLocalTypePublish: string?,
	selectedCandidatePairRemoteTypePublish: string?,
	selectedCandidatePairLocalTypeSubscribe: string?,
	selectedCandidatePairRemoteTypeSubscribe: string?,
}

local function StatusCell(props: { size: UDim2, pos: UDim2, color: Color3?, text: string })
	local textOffset = RoleConstants.STATUS_DOT_SIZE + RoleConstants.STATUS_DOT_GAP

	return Roact.createElement("Frame", {
		Size = props.size,
		Position = props.pos,
		BackgroundTransparency = 1,
	}, {
		Dot = Roact.createElement("Frame", {
			AnchorPoint = Vector2.new(0, RoleConstants.CENTER_Y_SCALE),
			Position = UDim2.new(0, 0, RoleConstants.CENTER_Y_SCALE, 0),
			Size = UDim2.new(0, RoleConstants.STATUS_DOT_SIZE, 0, RoleConstants.STATUS_DOT_SIZE),
			BackgroundColor3 = props.color or Constants.Color.UnselectedGray,
			BorderSizePixel = 0,
		}, {
			Corner = Roact.createElement("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
		}),
		Value = Roact.createElement(CellLabel, {
			text = props.text,
			size = UDim2.new(1, -textOffset, 1, 0),
			pos = UDim2.new(0, textOffset, 0, 0),
		}),
	})
end

local function LegRow(props: { layoutOrder: number, label: string, publish: string?, subscribe: string? })
	return Roact.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, RoleConstants.ROW_HEIGHT),
		LayoutOrder = props.layoutOrder,
		BackgroundTransparency = 1,
	}, {
		Label = Roact.createElement(CellLabel, {
			text = props.label,
			size = UDim2.new(LABEL_COL_WIDTH, UDim.new(1, 0)),
			pos = UDim2.new(0, 0, 0, 0),
			textTruncate = Enum.TextTruncate.AtEnd,
		}),
		Publish = Roact.createElement(CellLabel, {
			text = orUnknown(props.publish),
			size = UDim2.new(LEG_COL_WIDTH, UDim.new(1, 0)),
			pos = UDim2.new(LABEL_COL_WIDTH, UDim.new(0, 0)),
		}),
		Subscribe = Roact.createElement(CellLabel, {
			text = orUnknown(props.subscribe),
			size = UDim2.new(LEG_COL_WIDTH, UDim.new(1, 0)),
			pos = UDim2.new(LABEL_COL_WIDTH + LEG_COL_WIDTH, UDim.new(0, 0)),
		}),
	})
end

local function TransportTable(props: { connectivity: ConnectivityFields, layoutOrder: number })
	local connectivity = props.connectivity

	local restartText = if connectivity.rebootCount ~= nil then tostring(connectivity.rebootCount) else nil
	local timeToConnectedText = nil
	if connectivity.timeToConnectedMs and connectivity.timeToConnectedMs > 0 then
		timeToConnectedText = string.format(Text.TimeToConnectedFormat, connectivity.timeToConnectedMs)
	end

	return Roact.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = props.layoutOrder,
	}, {
		UIListLayout = Roact.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
		Title = Roact.createElement(CellLabel, {
			text = Text.TransportTitle,
			bold = true,
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, RoleConstants.ROW_HEIGHT),
			pos = UDim2.new(),
		}),
		Header = Roact.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, RoleConstants.ROW_HEIGHT),
			LayoutOrder = 2,
			BackgroundTransparency = 1,
		}, {
			Publish = Roact.createElement(HeaderCell, {
				text = Text.PublishHeader,
				size = UDim2.new(LEG_COL_WIDTH, UDim.new(1, 0)),
				pos = UDim2.new(LABEL_COL_WIDTH, UDim.new(0, 0)),
			}),
			Subscribe = Roact.createElement(HeaderCell, {
				text = Text.SubscribeHeader,
				size = UDim2.new(LEG_COL_WIDTH, UDim.new(1, 0)),
				pos = UDim2.new(LABEL_COL_WIDTH + LEG_COL_WIDTH, UDim.new(0, 0)),
			}),
		}),
		Restarts = Roact.createElement(LegRow, {
			label = Text.IceRestartsLabel,
			publish = restartText,
			subscribe = restartText,
			layoutOrder = 3,
		}),
		TimeToConnected = Roact.createElement(LegRow, {
			label = Text.TimeToConnectedLabel,
			publish = timeToConnectedText,
			subscribe = timeToConnectedText,
			layoutOrder = 4,
		}),
		ConnectionPath = Roact.createElement(LegRow, {
			label = Text.ConnectionPathLabel,
			publish = VoiceDebugRoleDerived.candidatePathFromPair(
				connectivity.selectedCandidatePairLocalTypePublish,
				connectivity.selectedCandidatePairRemoteTypePublish
			),
			subscribe = VoiceDebugRoleDerived.candidatePathFromPair(
				connectivity.selectedCandidatePairLocalTypeSubscribe,
				connectivity.selectedCandidatePairRemoteTypeSubscribe
			),
			layoutOrder = 5,
		}),
	})
end

local function VoiceDebugRoleConnectivity(props: {
	connectivity: ConnectivityFields?,
	viewerRole: string,
	layoutOrder: number?,
})
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	local connectivity = props.connectivity or {}
	local viewerRole = props.viewerRole

	local connectionState = VoiceDebugRoleDerived.connectionStateFromIce(
		connectivity.iceConnectionStatePublish,
		connectivity.iceConnectionStateSubscribe
	)

	return Roact.createElement(CollapsibleSection, {
		title = Text.ConnectivityTitle,
		layoutOrder = props.layoutOrder,
	}, {
		VoiceConnection = Roact.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, RoleConstants.ROW_HEIGHT),
			LayoutOrder = 1,
			BackgroundTransparency = 1,
		}, {
			Label = Roact.createElement(CellLabel, {
				text = Text.VoiceConnectionLabel,
				size = UDim2.new(LABEL_COL_WIDTH, UDim.new(1, 0)),
				pos = UDim2.new(0, 0, 0, 0),
			}),
			State = Roact.createElement(StatusCell, {
				text = orUnknown(connectionState),
				color = connectionState and CONNECTION_STATE_COLORS[connectionState],
				size = UDim2.new(UDim.new(1, 0) - LABEL_COL_WIDTH, UDim.new(1, 0)),
				pos = UDim2.new(LABEL_COL_WIDTH, UDim.new(0, 0)),
			}),
		}),

		Transport = if viewerRole == VoiceDebugViewerRole.Creator
			then Roact.createElement(TransportTable, {
				connectivity = connectivity,
				layoutOrder = 2,
			})
			else nil,
	})
end

return VoiceDebugRoleConnectivity
