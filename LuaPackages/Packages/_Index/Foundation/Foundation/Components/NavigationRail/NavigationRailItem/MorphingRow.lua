local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Flags = require(Foundation.Utility.Flags)
local MorphingRowIndicator = require(script.Parent.MorphingRowIndicator)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local Text = require(Foundation.Components.Text)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local getLabelTransparency = require(script.Parent.Parent.getLabelTransparency)
local joinBindables = require(Foundation.Utility.joinBindables)
local useTokens = require(Foundation.Providers.Style.useTokens)

type ColorStyleValue = Types.ColorStyleValue

type MorphingRowProps = {
	collapseProgress: React.Binding<number>,
	icon: React.ReactNode,
	indicator: { value: number? }?,
	indicatorMask: Types.ColorStyle,
	indicatorPlate: Types.ColorStyle?,
	isActive: boolean,
	isResizing: boolean?,
	LayoutOrder: number,
	onActivated: (() -> ())?,
	onStateChanged: Types.StateChangedCallback,
	railWidth: React.Binding<number>,
	rowRef: React.Ref<GuiObject?>,
	showCaption: boolean,
	showSideLabel: boolean,
	testId: string,
	text: string,
}

-- The glyph stays on the expanded icon center. The box width eases around it.
type RowMetrics = {
	progress: number,
	flowWidth: number,
	boxWidth: number,
	boxLeft: number,
	height: number,
	slotLeft: number,
	glyphRight: number,
	trailingRight: number,
}

local function mapOffset(
	source: React.Binding<RowMetrics>,
	selectX: (RowMetrics) -> number,
	selectY: ((RowMetrics) -> number)?
): React.Binding<UDim2>
	return source:map(function(value: RowMetrics)
		local y = if selectY ~= nil then selectY(value) else 0
		return UDim2.fromOffset(selectX(value), y)
	end)
end

local function MorphingRow(props: MorphingRowProps)
	local tokens = useTokens()
	local iconSlotSize = tokens.Size.Size_1000
	local iconGlyphSize = tokens.Size.Size_600
	local rowPadding = tokens.Size.Size_200
	local captionBoxWidth = tokens.Size.Size_1400
	local collapsedBoxWidth = if props.showCaption then captionBoxWidth else iconSlotSize
	local captionHeight = tokens.Typography.CaptionSmall.FontSize * tokens.Typography.CaptionSmall.LineHeight
	local glyphInset = (iconSlotSize - iconGlyphSize) / 2
	local captionY = glyphInset + iconGlyphSize + tokens.Size.Size_100

	local count = props.indicator and props.indicator.value
	local isCount = count ~= nil
	local isWideCount = count ~= nil and count >= 10
	local indicatorStroke = tokens.Stroke.Thicker
	local cornerInset = tokens.Size.Size_50
	-- The height includes the mask stroke, which is drawn outside the indicator.
	-- auto-xy would follow the count text, which is taller.
	local collapsedIndicatorHeight = if isCount then tokens.Size.Size_400 else tokens.Size.Size_200
	local expandedIndicatorHeight = if isCount then tokens.Size.Size_500 else collapsedIndicatorHeight
	local expandedCountSize: StatusIndicatorSize.StatusIndicatorSize? = if isCount
		then StatusIndicatorSize.Large
		else nil
	local expandedBadgeWidth, setExpandedBadgeWidth = React.useBinding(0)
	local expandedBadgeLayoutHeight = expandedIndicatorHeight + indicatorStroke * 2
	local onExpandedBadgeSizeChanged = React.useCallback(function(instance: GuiObject)
		local width = instance.AbsoluteSize.X
		local absoluteHeight = instance.AbsoluteSize.Y
		-- AbsoluteSize includes a UIScale on the rail or its ancestors. The label
		-- reservation is a layout offset, so recover the width from this wrapper's
		-- offset height, which scales by the same factor.
		if expandedBadgeLayoutHeight > 0 and absoluteHeight > 0 then
			width = width * expandedBadgeLayoutHeight / absoluteHeight
		end
		setExpandedBadgeWidth(width)
	end, { setExpandedBadgeWidth, expandedBadgeLayoutHeight } :: { unknown })
	React.useEffect(function()
		if props.indicator == nil then
			setExpandedBadgeWidth(0)
		end
	end, { props.indicator, setExpandedBadgeWidth } :: { unknown })

	local rowMetrics: React.Binding<RowMetrics> = React.useMemo(
		function()
			local expandedInset = tokens.Size.Size_300
			local collapsedInset = tokens.Size.Size_100
			local expandedGlyphCenter = expandedInset + collapsedInset + iconSlotSize / 2
			local expandedHeight = iconSlotSize
			local collapsedHeight = if props.showCaption then captionY + captionHeight + rowPadding else iconSlotSize
			-- Captions are positioned from the rail edge. Icon-only rows sit inside the padded column.
			local expandedSlotLeft = expandedGlyphCenter - iconSlotSize / 2

			return React.joinBindings({
				railWidth = props.railWidth,
				progress = props.collapseProgress,
			}):map(function(values: { railWidth: number, progress: number }): RowMetrics
				local railWidth = values.railWidth
				local progress = values.progress
				local contentWidth = railWidth - 2 * expandedInset
				local boxWidth = collapsedBoxWidth + (1 - progress) * (contentWidth - collapsedBoxWidth)
				-- `UDim2` offsets are whole pixels and drop the fraction. The slot sits at the box offset plus its own,
				-- so two fractions would drop a pixel and shift the glyph and labels left of their resting place.
				local boxLeft = if Flags.FoundationNavigationRailPixelSnap
					then math.floor(
						if props.showCaption
							then (expandedGlyphCenter - collapsedBoxWidth / 2) * progress + expandedInset * (1 - progress)
							else collapsedInset * progress
					)
					else if props.showCaption
						then (expandedGlyphCenter - collapsedBoxWidth / 2) * progress + expandedInset * (1 - progress)
						else collapsedInset * progress
				local slotLeft = if Flags.FoundationNavigationRailPixelSnap
					then (if props.showCaption then expandedSlotLeft else collapsedInset) - boxLeft
					else if props.showCaption then expandedSlotLeft - boxLeft else collapsedInset * (1 - progress)
				local glyphRight = slotLeft + glyphInset + iconGlyphSize
				local trailingRight = boxWidth - rowPadding
				return {
					progress = progress,
					flowWidth = if props.showCaption then railWidth else contentWidth,
					boxWidth = boxWidth,
					boxLeft = boxLeft,
					height = expandedHeight + progress * (collapsedHeight - expandedHeight),
					slotLeft = slotLeft,
					glyphRight = glyphRight,
					trailingRight = trailingRight,
				}
			end)
		end,
		{
			props.railWidth,
			props.collapseProgress,
			props.showCaption,
			tokens,
			iconSlotSize,
			iconGlyphSize,
			rowPadding,
			collapsedBoxWidth,
			captionHeight,
			captionY,
			glyphInset,
		} :: { unknown }
	)

	local rowBindings = React.useMemo(
		function()
			return {
				containerSize = mapOffset(rowMetrics, function(value: RowMetrics)
					return value.flowWidth
				end, function(value: RowMetrics)
					return value.height
				end),
				boxSize = mapOffset(rowMetrics, function(value: RowMetrics)
					return value.boxWidth
				end, function(value: RowMetrics)
					return value.height
				end),
				boxPosition = mapOffset(rowMetrics, function(value: RowMetrics)
					return value.boxLeft
				end),
				iconPosition = mapOffset(rowMetrics, function(value: RowMetrics)
					return value.slotLeft
				end),
				sidePosition = mapOffset(rowMetrics, function(value: RowMetrics)
					return value.slotLeft + iconSlotSize
				end),
				sideSize = joinBindables(
					{ metrics = rowMetrics, badgeWidth = expandedBadgeWidth },
					function(values: { metrics: RowMetrics, badgeWidth: number })
						local metrics = values.metrics
						-- Right padding on the label is the gap in front of the badge. The stroke sits outside the badge body.
						local reserved = if values.badgeWidth > 0
							then values.badgeWidth + rowPadding - indicatorStroke
							else 0
						return UDim2.fromOffset(
							math.max(0, metrics.boxWidth - (metrics.slotLeft + iconSlotSize) - reserved),
							iconSlotSize
						)
					end
				),
				sideTransparency = rowMetrics:map(function(value: RowMetrics)
					return getLabelTransparency(value.progress)
				end),
				captionTransparency = rowMetrics:map(function(value: RowMetrics)
					return getLabelTransparency(1 - value.progress)
				end),
				captionPosition = mapOffset(rowMetrics, function(value: RowMetrics)
					return value.slotLeft + iconSlotSize / 2
				end, function(_value: RowMetrics)
					return captionY
				end),
				expandedIndicatorPosition = rowMetrics:map(function(value: RowMetrics)
					return UDim2.fromOffset(value.boxLeft + value.trailingRight + indicatorStroke, iconSlotSize / 2)
				end),
				collapsedIndicatorPosition = rowMetrics:map(function(value: RowMetrics)
					local glyphRightEdge = value.boxLeft + value.glyphRight
					if isCount then
						local countTop = if props.showCaption
							then glyphInset - (tokens.Size.Size_200 - indicatorStroke)
							else 0
						local wrapperTop = countTop - indicatorStroke
						if isWideCount then
							return UDim2.fromOffset(
								glyphRightEdge + tokens.Size.Size_250 + indicatorStroke * 2,
								wrapperTop
							)
						end
						return UDim2.fromOffset(glyphRightEdge + tokens.Size.Size_50, wrapperTop)
					end
					return UDim2.fromOffset(glyphRightEdge - cornerInset, glyphInset + cornerInset)
				end),
			}
		end,
		{
			rowMetrics,
			iconSlotSize,
			captionY,
			indicatorStroke,
			rowPadding,
			expandedBadgeWidth,
			isCount,
			isWideCount,
			props.showCaption,
			tokens,
			glyphInset,
			cornerInset,
		} :: { unknown }
	)

	local isFading = props.isResizing == true
	local hasIndicator = props.indicator ~= nil
	local showExpandedIndicator = hasIndicator and (isFading or rowBindings.sideTransparency:getValue() < 1)
	local showCollapsedIndicator = hasIndicator and (isFading or rowBindings.captionTransparency:getValue() < 1)

	return React.createElement(View, {
		Size = rowBindings.containerSize,
		LayoutOrder = props.LayoutOrder,
	}, {
		Box = React.createElement(View, {
			Position = rowBindings.boxPosition,
			Size = rowBindings.boxSize,
			tag = {
				["radius-medium clip"] = true,
				["bg-shift-200"] = props.isActive,
			},
			ZIndex = 2,
			onActivated = props.onActivated,
			onStateChanged = props.onStateChanged,
			selection = {
				Selectable = props.onActivated ~= nil,
			},
			stateLayer = if props.onActivated == nil then { affordance = StateLayerAffordance.None } else nil,
			ref = props.rowRef,
			testId = `{props.testId}--row`,
		}, {
			Caption = if props.showCaption
				then React.createElement(View, {
					AnchorPoint = Vector2.new(0.5, 0),
					Position = rowBindings.captionPosition,
					Size = UDim2.fromOffset(captionBoxWidth, captionHeight),
				}, {
					Text = React.createElement(Text, {
						Text = props.text,
						textStyle = rowBindings.captionTransparency:map(
							function(transparency: number): { Color3: Color3?, Transparency: number? }
								return { Transparency = transparency }
							end
						),
						tag = {
							["size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end"] = true,
							["content-emphasis"] = props.isActive,
							["content-default"] = not props.isActive,
						},
						testId = `{props.testId}--caption`,
					}),
				})
				else nil,
			Icon = React.createElement(View, {
				Position = rowBindings.iconPosition,
				tag = "row align-x-center align-y-center size-1000-1000",
			}, props.icon),
			Label = if props.showSideLabel
				then React.createElement(View, {
					Position = rowBindings.sidePosition,
					Size = rowBindings.sideSize,
					tag = "row align-y-center padding-x-small",
				}, {
					Text = React.createElement(Text, {
						Text = props.text,
						textStyle = rowBindings.sideTransparency:map(
							function(transparency: number): { Color3: Color3?, Transparency: number? }
								return { Transparency = transparency }
							end
						),
						tag = {
							["size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end"] = true,
							["content-emphasis"] = props.isActive,
							["content-default"] = not props.isActive,
						},
						testId = `{props.testId}--text`,
					}),
				})
				else nil,
		}),
		-- Outside the clipped box, so the collapsed indicator can overhang the selected background.
		ExpandedIndicator = if showExpandedIndicator
			then React.createElement(View, {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = rowBindings.expandedIndicatorPosition,
				onAbsoluteSizeChanged = onExpandedBadgeSizeChanged,
				ZIndex = 3,
				Size = UDim2.fromOffset(0, expandedBadgeLayoutHeight),
				padding = indicatorStroke,
				tag = "auto-x",
				testId = `{props.testId}--indicator-expanded`,
			}, {
				Badge = React.createElement(MorphingRowIndicator, {
					indicator = props.indicator,
					size = expandedCountSize,
					transparency = rowBindings.sideTransparency,
					testId = `{props.testId}--expanded-badge`,
				}),
			})
			else nil,
		CollapsedIndicator = if showCollapsedIndicator
			then React.createElement(View, {
				AnchorPoint = if not isCount
					then Vector2.new(0.5, 0.5)
					elseif isWideCount then Vector2.new(1, 0)
					else Vector2.new(0.5, 0),
				Position = rowBindings.collapsedIndicatorPosition,
				ZIndex = 3,
				Size = UDim2.fromOffset(0, collapsedIndicatorHeight + indicatorStroke * 2),
				backgroundStyle = if props.indicatorPlate ~= nil
					then joinBindables(
						{ style = props.indicatorPlate, fade = rowBindings.captionTransparency },
						function(values): ColorStyleValue
							return {
								Color3 = values.style.Color3,
								Transparency = blendTransparencies(values.style.Transparency, values.fade),
							}
						end
					)
					else nil,
				tag = "auto-x radius-circle",
				testId = `{props.testId}--indicator-collapsed`,
			}, {
				Badge = React.createElement(MorphingRowIndicator, {
					indicator = props.indicator,
					mask = props.indicatorMask,
					transparency = rowBindings.captionTransparency,
					testId = `{props.testId}--collapsed-badge`,
				}),
			})
			else nil,
	})
end

return MorphingRow
