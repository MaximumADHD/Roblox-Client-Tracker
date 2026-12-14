export type TableKind = "TableBlock" | "TableHead" | "TableBody" | "TableRow" | "TableCell"

local TABLE_KIND = table.freeze({
	TableBlock = "TableBlock" :: "TableBlock",
	TableHead = "TableHead" :: "TableHead",
	TableBody = "TableBody" :: "TableBody",
	TableRow = "TableRow" :: "TableRow",
	TableCell = "TableCell" :: "TableCell",
})

return TABLE_KIND
