--!strict
-- Computes the "Motion/Sound On/Off" message SelfieView shows when tracking
-- changes. Pure so the copy rules can be unit tested; useTrackerMessage owns
-- the React state and the vanish timer.

export type Strings = {
	controlMessageSound: string,
	controlMessageMotion: string,
	controlMessageOn: string,
	controlMessageOff: string,
}

export type Message = {
	text: string,
	status: string,
}

local TrackerMode = Enum.TrackerMode

local function getTrackerMessageText(
	trackerMode: Enum.TrackerMode,
	lastTrackerMode: Enum.TrackerMode,
	localized: Strings
): Message
	-- Defaults to "Motion Off"
	local text = localized.controlMessageMotion
	local status = localized.controlMessageOff

	if trackerMode ~= TrackerMode.None then
		-- Something is still on.
		status = localized.controlMessageOn
		if trackerMode == TrackerMode.AudioVideo or trackerMode == TrackerMode.Video then
			text = localized.controlMessageMotion
		else
			text = localized.controlMessageSound
		end
	else
		-- Both are off
		status = localized.controlMessageOff
		if lastTrackerMode == TrackerMode.Audio then
			text = localized.controlMessageSound
		else
			text = localized.controlMessageMotion
		end
	end

	return {
		text = text,
		status = status,
	}
end

return getTrackerMessageText
