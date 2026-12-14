local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Divider = require(Foundation.Components.Divider)
local StableFadeHost = require(script.Parent.Parent.StableFadeHost)
local Text = require(Foundation.Components.Text)
local Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useSectionHeaderLayout = require(script.Parent.useSectionHeaderLayout)

type SectionHeaderProps = {
	collapseProgress: React.Binding<number>?,
	hasDivider: boolean,
	heldWidth: number?,
	isCompact: boolean,
	isHeld: boolean,
	isListBreak: boolean?,
	isResizing: boolean?,
	isTargetCollapsed: boolean?,
	LayoutOrder: number,
	railWidth: React.Binding<number>?,
	sectionTitle: string?,
	testId: string,
}

-- One line for the boundary above this row. A compact title is that line, so `hasDivider` does not add a second one.
local function getSectionBreak(hasDivider: boolean, sectionTitle: string?, isCompact: boolean): (boolean, string?)
	if isCompact and sectionTitle ~= nil then
		return true, nil
	end
	return hasDivider, sectionTitle
end

type SectionTitleProps = {
	animatedTitleRowSize: (UDim2 | React.Binding<UDim2>)?,
	heldWidth: number?,
	isHeld: boolean,
	sectionTitle: string,
	testId: string,
	textTransparency: React.Binding<number>?,
	titleMinHeight: number?,
}

local function SectionTitle(props: SectionTitleProps)
	-- auto-y would hold the line height, so a revealed title uses the eased height and clips.
	local hasAnimatedRowSize = props.animatedTitleRowSize ~= nil
	return React.createElement(View, {
		LayoutOrder = 2,
		Size = if hasAnimatedRowSize
			then props.animatedTitleRowSize
			elseif props.isHeld and props.heldWidth ~= nil then UDim2.fromOffset(props.heldWidth, 0)
			else UDim2.fromScale(1, 0),
		sizeConstraint = if props.titleMinHeight ~= nil and not hasAnimatedRowSize
			then { MinSize = Vector2.new(0, props.titleMinHeight) }
			else nil,
		tag = if hasAnimatedRowSize
			then "row align-y-center padding-left-medium padding-right-small clip"
			else "row align-y-center auto-y padding-left-medium padding-right-small",
		testId = `{props.testId}--section-title-row`,
	}, {
		Text = React.createElement(Text, {
			tag = "size-full-0 auto-y text-caption-medium text-align-x-left text-truncate-end content-muted",
			testId = `{props.testId}--section-title`,
			Text = props.sectionTitle,
			textStyle = if props.textTransparency ~= nil
				then props.textTransparency:map(
					function(transparency: number): { Color3: Color3?, Transparency: number? }
						return { Transparency = transparency }
					end
				)
				else nil,
		}),
	})
end

type PaddedDividerProps = {
	divider: React.ReactNode,
	dividerRevealSize: React.Binding<UDim2>?,
	isFading: boolean,
	paddingTag: string?,
	testId: string,
	transparency: React.Binding<number>?,
}

local function PaddedDivider(props: PaddedDividerProps)
	local paddingTag = props.paddingTag or "size-full-0 auto-y padding-y-small"
	local padded = if props.transparency ~= nil
		then React.createElement(StableFadeHost, {
			contentSize = Enum.AutomaticSize.Y,
			isFading = props.isFading,
			LayoutOrder = if props.dividerRevealSize == nil then 1 else nil,
			tag = paddingTag,
			testId = `{props.testId}--divider-padding`,
			transparency = props.transparency,
		}, props.divider)
		else React.createElement(View, {
			LayoutOrder = if props.dividerRevealSize == nil then 1 else nil,
			tag = paddingTag,
			testId = `{props.testId}--divider-padding`,
		}, {
			Line = props.divider,
		})
	-- The clip frame's height follows the rail width, from nothing up to the padded line.
	if props.dividerRevealSize == nil then
		return padded
	end
	return React.createElement(View, {
		LayoutOrder = 1,
		Size = props.dividerRevealSize,
		tag = "clip",
		testId = `{props.testId}--divider-clip`,
	}, {
		Padded = padded,
	})
end

type SectionDividerProps = {
	breakLinePadding: Types.PaddingTable?,
	divider: React.ReactNode,
	dividerRevealSize: React.Binding<UDim2>?,
	incomingTransparency: React.Binding<number>?,
	isListBreak: boolean,
	isReplacementDivider: boolean,
	isResizing: boolean?,
	sectionTitle: string?,
	testId: string,
}

local function SectionDivider(props: SectionDividerProps): React.ReactNode
	if props.isListBreak then
		if props.isReplacementDivider and props.incomingTransparency ~= nil then
			-- The list gap is the space around this line, so the reveal grows the stroke alone.
			return React.createElement(PaddedDivider, {
				divider = props.divider,
				dividerRevealSize = props.dividerRevealSize,
				isFading = props.isResizing == true,
				paddingTag = "size-full-0 auto-y",
				testId = props.testId,
				transparency = props.incomingTransparency,
			})
		elseif props.sectionTitle ~= nil and props.breakLinePadding ~= nil then
			-- Space between the line and the title eases out with the title. The list gap is the space above the line.
			return React.createElement(View, {
				LayoutOrder = 1,
				padding = props.breakLinePadding,
				tag = "size-full-0 auto-y",
				testId = `{props.testId}--divider-padding`,
			}, {
				Line = props.divider,
			})
		end
		return props.divider
	end
	return React.createElement(PaddedDivider, {
		divider = props.divider,
		dividerRevealSize = if props.isReplacementDivider then props.dividerRevealSize else nil,
		isFading = props.isResizing == true,
		testId = props.testId,
		transparency = if props.isReplacementDivider then props.incomingTransparency else nil,
	})
end

local function SectionHeader(props: SectionHeaderProps): React.ReactElement?
	local isHeld = props.isHeld
	local heldWidth = props.heldWidth
	local isListBreak = props.isListBreak == true
	local layout =
		useSectionHeaderLayout(props.collapseProgress, props.railWidth, isHeld, heldWidth, not isListBreak, isListBreak)
	local breakLinePadding = if isListBreak then layout.sectionPadding else nil

	local showDivider, sectionTitle = getSectionBreak(props.hasDivider, props.sectionTitle, props.isCompact)
	-- A title-only section has no divider until the rail collapses. Mount it as soon as the collapse starts
	-- so it can fade in with the width, instead of appearing after the rows switch.
	local isReplacementDivider = props.sectionTitle ~= nil and not props.hasDivider
	-- Stay mounted through the resize, including the expand back, so its height can ease to zero
	-- before it leaves the layout.
	local showSectionDivider = showDivider
		or (isReplacementDivider and (props.isTargetCollapsed == true or props.isResizing == true))
	if not showSectionDivider and sectionTitle == nil then
		return nil
	end

	local dividerProps: SectionDividerProps = {
		breakLinePadding = breakLinePadding,
		divider = React.createElement(Divider, {
			LayoutOrder = 1,
			testId = if props.hasDivider then `{props.testId}--divider` else `{props.testId}--section-divider`,
		}),
		dividerRevealSize = layout.dividerRevealSize,
		incomingTransparency = layout.incomingTransparency,
		isListBreak = isListBreak,
		isReplacementDivider = isReplacementDivider,
		isResizing = props.isResizing,
		sectionTitle = props.sectionTitle,
		testId = props.testId,
	}

	local headerTestId = if props.sectionTitle ~= nil then `{props.testId}--section` else nil
	local children = {
		Divider = if showSectionDivider then React.createElement(SectionDivider, dividerProps) else nil,
		Title = if sectionTitle ~= nil
			then React.createElement(SectionTitle, {
				animatedTitleRowSize = layout.titleSize,
				heldWidth = heldWidth,
				isHeld = isHeld,
				sectionTitle = sectionTitle,
				testId = props.testId,
				textTransparency = props.collapseProgress,
				titleMinHeight = layout.titleMinHeight,
			})
			else nil,
	}

	-- A break is already inside the row gap, so it adds no inset of its own.
	return React.createElement(View, {
		tag = {
			["col size-full-0 auto-y clip"] = true,
			["padding-bottom-small"] = not isListBreak and props.sectionTitle == nil,
		},
		padding = if not isListBreak and props.sectionTitle ~= nil then layout.sectionPadding else nil,
		LayoutOrder = props.LayoutOrder,
		testId = headerTestId,
	}, children)
end

return SectionHeader
