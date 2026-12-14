local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local Types = require(Foundation.Components.Types)
local useTokens = require(Foundation.Providers.Style.useTokens)

export type SectionHeaderLayout = {
	dividerRevealSize: React.Binding<UDim2>?,
	incomingTransparency: React.Binding<number>?,
	sectionPadding: Types.PaddingTable?,
	titleMinHeight: number?,
	titleSize: React.Binding<UDim2>?,
}

local function useSectionHeaderLayout(
	collapseProgress: React.Binding<number>?,
	railWidth: React.Binding<number>?,
	isHeld: boolean,
	heldWidth: number?,
	padDivider: boolean?,
	isListBreak: boolean?
): SectionHeaderLayout
	local tokens = useTokens()

	-- Inverse of the expanded-content fade. A section divider eases in as the title eases out.
	local incomingTransparency = React.useMemo(function(): React.Binding<number>?
		if collapseProgress == nil then
			return nil
		end
		return collapseProgress:map(function(value: number)
			return 1 - value
		end)
	end, { collapseProgress })

	-- The title shrinks from the icon row to nothing, and a title-only divider grows in, so the rows
	-- below move with the rail. A row header pads that line; a list break grows the stroke alone.
	local titleSize = React.useMemo(function(): React.Binding<UDim2>?
		if collapseProgress == nil or railWidth == nil then
			return nil
		end
		local titleHeight = tokens.Size.Size_1000
		return collapseProgress:map(function(progress: number)
			local height = titleHeight * (1 - progress)
			if isHeld and heldWidth ~= nil then
				return UDim2.fromOffset(heldWidth, height)
			end
			return UDim2.new(1, 0, 0, height)
		end)
	end, { collapseProgress, railWidth, isHeld, heldWidth, tokens } :: { unknown })

	local padsDivider = if padDivider == nil then true else padDivider
	local dividerRevealSize = React.useMemo(function(): React.Binding<UDim2>?
		if collapseProgress == nil or railWidth == nil then
			return nil
		end
		local dividerHeight = if padsDivider
			then tokens.Size.Size_200 * 2 + tokens.Stroke.Standard
			else tokens.Stroke.Standard
		return collapseProgress:map(function(progress: number)
			return UDim2.new(1, 0, 0, dividerHeight * progress)
		end)
	end, { collapseProgress, padsDivider, railWidth, tokens } :: { unknown })

	-- A titled row eases from the small inset under its title to the divider inset.
	-- A titled list break eases the gap under its line to nothing, so the rows below do not jump.
	local sectionPadding = React.useMemo(function(): Types.PaddingTable?
		if collapseProgress == nil then
			return nil
		end
		local expandedPadding = if isListBreak == true then tokens.Padding.Small else tokens.Padding.XXSmall
		local collapsedPadding = if isListBreak == true then 0 else tokens.Padding.Small
		local bottom = collapseProgress:map(function(progress: number)
			return UDim.new(0, math.lerp(expandedPadding, collapsedPadding, progress))
		end)
		return { bottom = bottom }
	end, { isListBreak, collapseProgress, tokens } :: { unknown })

	return {
		dividerRevealSize = dividerRevealSize,
		incomingTransparency = incomingTransparency,
		sectionPadding = sectionPadding,
		titleMinHeight = tokens.Size.Size_1000,
		titleSize = titleSize,
	}
end

return useSectionHeaderLayout
