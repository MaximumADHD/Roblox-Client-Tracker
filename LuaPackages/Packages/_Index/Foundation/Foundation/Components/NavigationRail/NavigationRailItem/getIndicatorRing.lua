local Foundation = script:FindFirstAncestor("Foundation")

local ControlState = require(Foundation.Enums.ControlState)
local Tokens = require(Foundation.Providers.Style.Tokens)
local Types = require(Foundation.Components.Types)
local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local mapBindable = require(Foundation.Utility.mapBindable)

type ControlState = ControlState.ControlState
type ColorStyle = Types.ColorStyle
type ColorStyleValue = Types.ColorStyleValue
type Tokens = Tokens.Tokens

-- Shift_200 is translucent. A solid plate gives the ring one layer to blend with, matching the selected fill.
local function getSolidColor(style: ColorStyle): ColorStyle
	return mapBindable(style, function(value: ColorStyleValue): ColorStyleValue
		return {
			Color3 = value.Color3,
			Transparency = 0,
		}
	end)
end

-- Hover and press are the state layer the row paints over the rail. Idle has no overlay.
local function getStateOverlay(tokens: Tokens, controlState: ControlState): { Color3: Color3, Transparency: number }?
	if
		controlState ~= ControlState.Hover
		and controlState ~= ControlState.Pressed
		and controlState ~= ControlState.SelectedPressed
	then
		return nil
	end
	local style = getStateLayerStyle(tokens, nil, controlState)
	if style.Color3 == nil then
		return nil
	end
	return { Color3 = style.Color3, Transparency = style.Transparency or 0 }
end

local function getBlendedSurface(base: ColorStyle, overlay: { Color3: Color3, Transparency: number }): ColorStyle
	return mapBindable(base, function(value: ColorStyleValue): ColorStyleValue
		return blendColors(value, overlay)
	end)
end

-- Icon-only counts stay on the rail color. Dots and labeled counts follow hover and press.
-- A checked labeled count follows the row fill, on a solid rail plate.
local function getIndicatorRing(
	tokens: Tokens,
	navbarMask: ColorStyle,
	count: number?,
	collapsedLabels: boolean,
	isActive: boolean,
	controlState: ControlState
): (ColorStyle, ColorStyle?)
	if count ~= nil and not collapsedLabels then
		return navbarMask, nil
	end
	local isFollowingSelection = count ~= nil and isActive
	local base = if isFollowingSelection then tokens.Color.Shift.Shift_200 else navbarMask
	local overlay = getStateOverlay(tokens, controlState)
	local indicatorMask = if overlay ~= nil then getBlendedSurface(base, overlay) else base
	local indicatorPlate = if isFollowingSelection then getSolidColor(navbarMask) else nil
	return indicatorMask, indicatorPlate
end

return getIndicatorRing
