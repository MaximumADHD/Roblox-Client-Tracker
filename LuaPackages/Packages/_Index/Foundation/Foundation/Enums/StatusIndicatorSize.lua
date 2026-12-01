export type StatusIndicatorSize = "XXSmall" | "XSmall" | "Small" | "Medium" | "Large" | "Pictogram"

local StatusIndicatorSize = {
	XXSmall = "XXSmall" :: "XXSmall",
	XSmall = "XSmall" :: "XSmall",
	Small = "Small" :: "Small",
	Medium = "Medium" :: "Medium",
	Large = "Large" :: "Large",
	-- Deprecated: use Large
	Pictogram = "Pictogram" :: "Pictogram",
}

return StatusIndicatorSize
