local Foundation = script:FindFirstAncestor("Foundation")
local Packages = Foundation.Parent

local React = require(Packages.React)

local useTokens = require(Foundation.Providers.Style.useTokens)

local function useSectionHeaderLayout(
	hasSectionPadding: boolean,
	collapseProgress: React.Binding<number>?,
	railWidth: React.Binding<number>?,
	isHeld: boolean,
	heldWidth: number?
): (React.Binding<number>?, React.Binding<UDim2>?, React.Binding<UDim2>?, number?)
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

	-- The title shrinks from the icon row to nothing, and a title-only divider grows to padding-y-small
	-- around its line, so the rows below move with the rail.
	local titleSize = React.useMemo(function(): React.Binding<UDim2>?
		if not hasSectionPadding or collapseProgress == nil or railWidth == nil then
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
	end, { hasSectionPadding, collapseProgress, railWidth, isHeld, heldWidth, tokens } :: { unknown })

	local dividerRevealSize = React.useMemo(function(): React.Binding<UDim2>?
		if not hasSectionPadding or collapseProgress == nil or railWidth == nil then
			return nil
		end
		local dividerHeight = tokens.Size.Size_200 * 2 + tokens.Stroke.Standard
		return collapseProgress:map(function(progress: number)
			return UDim2.new(1, 0, 0, dividerHeight * progress)
		end)
	end, { hasSectionPadding, collapseProgress, railWidth, tokens } :: { unknown })

	local titleMinHeight = if hasSectionPadding then tokens.Size.Size_1000 else nil
	return incomingTransparency, titleSize, dividerRevealSize, titleMinHeight
end

return useSectionHeaderLayout
