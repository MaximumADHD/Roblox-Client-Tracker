--!nonstrict
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local shouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local InfoBanner = require(Components.InfoBanner)
local VirtualList = require(Components.VirtualList)

local Constants = require(script.Parent.Parent.Parent.Constants)

local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugOperationLabels = require(script.Parent.VoiceDebugOperationLabels)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleLabels = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleLogRow = require(script.Parent.VoiceDebugRoleLogRow)
local RoleConstants = require(script.Parent.VoiceDebugRoleConstants)

type Operation = {
	operationType: string,
	name: string,
	timestampSeconds: number,
}

local function visibleOperations(operations: { Operation }, viewerRole: string): { Operation }
	local visible = {}
	for _, entry in operations do
		if
			VoiceDebugRoleAccess.canSeeOperation(viewerRole, entry.operationType)
			and not VoiceDebugRoleAccess.canSeeOperationSummary(viewerRole, entry.operationType)
		then
			visible[#visible + 1] = entry
		end
	end
	table.sort(visible, function(a, b)
		return a.timestampSeconds > b.timestampSeconds
	end)
	return visible
end

local function labelRows(visible: { Operation }, viewerRole: string): { string }
	local labels = {}
	local previousLabel: string? = nil
	for _, entry in visible do
		local label = VoiceDebugRoleLabels.labelForOperation(viewerRole, entry.operationType, entry.name)
		if viewerRole ~= VoiceDebugViewerRole.Player or label ~= previousLabel then
			labels[#labels + 1] = label
		end
		previousLabel = label
	end
	return labels
end

local function SummaryRow(props: {
	layoutOrder: number,
	label: string,
	summary: VoiceDebugRoleDerived.OperationSummary,
})
	local valueBlockWidth = RoleConstants.SUMMARY_VALUE_WIDTH
		+ RoleConstants.SUMMARY_RATE_WIDTH
		+ RoleConstants.SUMMARY_COLUMN_GAP

	return Roact.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, RoleConstants.ROW_HEIGHT),
		LayoutOrder = props.layoutOrder,
		BackgroundTransparency = 1,
	}, {
		Label = Roact.createElement(CellLabel, {
			text = props.label,
			size = UDim2.new(1, -valueBlockWidth, 1, 0),
			pos = UDim2.new(0, 0, 0, 0),
			textTruncate = Enum.TextTruncate.AtEnd,
		}),
		Count = Roact.createElement("TextLabel", {
			Text = string.format(RoleConstants.Text.CountFormat, props.summary.count),
			Size = UDim2.new(0, RoleConstants.SUMMARY_VALUE_WIDTH, 1, 0),
			Position = UDim2.new(1, -valueBlockWidth, 0, 0),
			Font = Constants.Font.MainWindowBold,
			TextSize = Constants.DefaultFontSize.MainWindow,
			TextColor3 = Constants.Color.Text,
			TextXAlignment = Enum.TextXAlignment.Right,
			BackgroundTransparency = 1,
		}),
		Rate = Roact.createElement("TextLabel", {
			Text = string.format(RoleConstants.Text.RateFormat, props.summary.perMinute),
			Size = UDim2.new(0, RoleConstants.SUMMARY_RATE_WIDTH, 1, 0),
			Position = UDim2.new(1, -RoleConstants.SUMMARY_RATE_WIDTH, 0, 0),
			Font = Constants.Font.MainWindow,
			TextSize = Constants.DefaultFontSize.MainWindow,
			TextColor3 = Constants.Color.BorderGray,
			TextXAlignment = Enum.TextXAlignment.Right,
			BackgroundTransparency = 1,
		}),
	})
end

type RemoteOperations = {
	operations: { Operation }?,
	nativeNowSeconds: number?,
	opQueueCaptureEnabled: boolean?,
}

local function VoiceDebugRoleClientActivity(props: {
	remoteOperations: RemoteOperations?,
	viewerRole: string,
	layoutOrder: number?,
})
	if not shouldShowVoiceDebugRoleViews() then
		return nil
	end
	local remoteOperations: RemoteOperations = props.remoteOperations or {}
	local operations = remoteOperations.operations or {}
	local viewerRole = props.viewerRole

	local summaryRows = {}
	for index, operationType in VoiceDebugRoleAccess.getSummarizedOperationOrder() do
		if VoiceDebugRoleAccess.canSeeOperationSummary(viewerRole, operationType) then
			summaryRows[operationType] = Roact.createElement(SummaryRow, {
				label = VoiceDebugOperationLabels.labelForOperationType(operationType),
				summary = VoiceDebugRoleDerived.summarizeOperations(
					operations,
					operationType,
					remoteOperations.nativeNowSeconds
				),
				layoutOrder = index,
			})
		end
	end

	local captureOff = remoteOperations.operations ~= nil and remoteOperations.opQueueCaptureEnabled ~= true

	local labels = labelRows(visibleOperations(operations, viewerRole), viewerRole)
	local rowHeight = RoleConstants.LOG_ROW_HEIGHT
	local listHeight = if #labels > 0
		then math.min(#labels * rowHeight, RoleConstants.MAX_ACTIVITY_LIST_HEIGHT)
		else rowHeight * RoleConstants.EMPTY_LIST_ROW_COUNT

	return Roact.createElement(CollapsibleSection, {
		title = RoleConstants.Text.ClientActivityTitle,
		layoutOrder = props.layoutOrder,
	}, {
		CaptureNotice = if captureOff
			then Roact.createElement(InfoBanner, {
				layoutOrder = 0,
				text = RoleConstants.Text.ActivityCaptureOffBanner,
			})
			else nil,

		Summary = if next(summaryRows) ~= nil
			then Roact.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 1,
				BackgroundTransparency = 1,
			}, {
				UIListLayout = Roact.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
				Rows = Roact.createFragment(summaryRows),
			})
			else nil,

		List = Roact.createElement(VirtualList, {
			items = labels,
			rowHeight = rowHeight,
			renderItem = function(label, index)
				return Roact.createElement(VoiceDebugRoleLogRow, {
					text = label,
					layoutOrder = index,
				})
			end,
			size = UDim2.new(1, 0, 0, listHeight),
			layoutOrder = 2,
			emptyText = RoleConstants.Text.NoActivityYet,
		}),
	})
end

return VoiceDebugRoleClientActivity
