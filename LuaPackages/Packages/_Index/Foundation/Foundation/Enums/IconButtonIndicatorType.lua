export type IconButtonIndicatorType = "Activity" | "Status"

local IconButtonIndicatorTypeEnum = {
	-- Top-right dot or count, for unread or new activity.
	Activity = "Activity" :: "Activity",
	-- Small bottom-right dot, for a state such as live or online.
	Status = "Status" :: "Status",
}

return IconButtonIndicatorTypeEnum
