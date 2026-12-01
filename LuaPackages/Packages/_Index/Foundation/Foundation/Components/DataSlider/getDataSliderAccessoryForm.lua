export type DataSliderAccessoryForm = "Text" | "Icon" | "Hidden"

export type MeasuredDataSliderAccessory = {
	hasText: boolean,
	hasIcon: boolean,
	-- Width of the accessory's text, or nil until it has been measured.
	textWidth: number?,
}

type DataSliderAccessoryFormParams = {
	-- Width available to the track and any Sides accessories, in the same
	-- layout units as `gap` and `iconWidth`.
	width: number,
	-- Under this track width, accessories that have an icon show it instead
	-- of their text.
	textMinTrackWidth: number,
	-- Under this track width, the accessories hide.
	accessoryMinTrackWidth: number,
	-- Sides accessories sit in the same row as the track and shorten it.
	-- Bottom and Top accessories sit in their own row and leave it full width.
	isSides: boolean,
	-- Space between a Sides accessory and the track.
	gap: number,
	iconWidth: number,
	accessories: { MeasuredDataSliderAccessory },
}

local function getTrackWidth(params: DataSliderAccessoryFormParams, isIconPreferred: boolean): number?
	if not params.isSides then
		return params.width
	end

	local trackWidth = params.width
	for _, accessory in params.accessories do
		local isIconShown = accessory.hasIcon and (isIconPreferred or not accessory.hasText)
		local accessoryWidth = if isIconShown then params.iconWidth else accessory.textWidth
		if accessoryWidth == nil then
			return nil
		end
		trackWidth -= accessoryWidth + params.gap
	end
	return trackWidth
end

-- Picks how a DataSlider's accessories render at its current width. Text
-- needs a track of at least `textMinTrackWidth`, icons need
-- `accessoryMinTrackWidth`, and below that the accessories hide. An accessory
-- with only text keeps its text in the Icon form, and one with only an icon
-- shows it in every form but Hidden.
--
-- A Sides accessory's text is measured after the first render, so the result
-- is Text until every text width the decision needs is known.
local function getDataSliderAccessoryForm(params: DataSliderAccessoryFormParams): DataSliderAccessoryForm
	local textTrackWidth = getTrackWidth(params, false)
	if textTrackWidth == nil or textTrackWidth >= params.textMinTrackWidth then
		return "Text"
	end

	local iconTrackWidth = getTrackWidth(params, true)
	if iconTrackWidth and iconTrackWidth >= params.accessoryMinTrackWidth then
		return "Icon"
	end
	return "Hidden"
end

return getDataSliderAccessoryForm
