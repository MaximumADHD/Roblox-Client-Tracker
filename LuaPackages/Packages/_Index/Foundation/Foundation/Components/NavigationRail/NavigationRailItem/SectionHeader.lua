local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Divider = require(Foundation.Components.Divider)
local SectionHeaderFade = require(script.Parent.SectionHeaderFade)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useSectionHeaderLayout = require(script.Parent.useSectionHeaderLayout)

type SectionHeaderProps = {
	collapseProgress: React.Binding<number>?,
	hasDivider: boolean,
	hasSectionPadding: boolean,
	heldWidth: number?,
	isCompact: boolean,
	isHeld: boolean,
	isResizing: boolean?,
	isTargetCollapsed: boolean?,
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
	testId: string,
	transparency: React.Binding<number>?,
}

local function PaddedDivider(props: PaddedDividerProps)
	local padded = if props.transparency ~= nil
		then React.createElement(SectionHeaderFade, {
			contentSize = Enum.AutomaticSize.Y,
			isFading = props.isFading,
			LayoutOrder = if props.dividerRevealSize == nil then 1 else nil,
			tag = "size-full-0 auto-y padding-y-small",
			testId = `{props.testId}--divider-padding`,
			transparency = props.transparency,
		}, props.divider)
		else React.createElement(View, {
			LayoutOrder = if props.dividerRevealSize == nil then 1 else nil,
			tag = "size-full-0 auto-y padding-y-small",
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

local function SectionHeader(props: SectionHeaderProps): React.ReactElement?
	local isHeld = props.isHeld
	local heldWidth = props.heldWidth
	local hasSectionPadding = props.hasSectionPadding
	local incomingTransparency, titleSize, dividerRevealSize, titleMinHeight =
		useSectionHeaderLayout(hasSectionPadding, props.collapseProgress, props.railWidth, isHeld, heldWidth)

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

	local divider: React.ReactNode = if showSectionDivider
		then React.createElement(Divider, {
			LayoutOrder = 1,
			testId = if props.hasDivider then `{props.testId}--divider` else `{props.testId}--section-divider`,
		})
		else nil
	if divider ~= nil and hasSectionPadding then
		divider = React.createElement(PaddedDivider, {
			divider = divider,
			dividerRevealSize = if isReplacementDivider then dividerRevealSize else nil,
			isFading = props.isResizing == true,
			testId = props.testId,
			transparency = if isReplacementDivider then incomingTransparency else nil,
		})
	elseif divider ~= nil and isReplacementDivider and incomingTransparency ~= nil then
		divider = React.createElement(SectionHeaderFade, {
			isFading = props.isResizing == true,
			transparency = incomingTransparency,
			contentSize = Enum.AutomaticSize.Y,
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
		}, divider)
	end

	return React.createElement(View, {
		tag = "col size-full-0 auto-y padding-bottom-xxsmall clip",
		LayoutOrder = 1,
		testId = if props.sectionTitle ~= nil then `{props.testId}--section` else nil,
	}, {
		Divider = divider,
		Title = if sectionTitle ~= nil
			then React.createElement(SectionTitle, {
				animatedTitleRowSize = titleSize,
				heldWidth = heldWidth,
				isHeld = isHeld,
				sectionTitle = sectionTitle,
				testId = props.testId,
				textTransparency = props.collapseProgress,
				titleMinHeight = titleMinHeight,
			})
			else nil,
	})
end

return SectionHeader
