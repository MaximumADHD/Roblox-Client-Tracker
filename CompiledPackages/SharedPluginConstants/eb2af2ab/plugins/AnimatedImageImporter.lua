export type OpenWithAssetsConfig = {
	-- Image assets to start the import from, in no particular order
	Assets: { { Id: number, Name: string } },
}

local AnimatedImageImporter = {
	MEMSTORAGE_EVENTS = {
		OPEN_WITH_ASSETS = "OpenAnimatedImageImporterWithAssets",
	},
}

return AnimatedImageImporter
