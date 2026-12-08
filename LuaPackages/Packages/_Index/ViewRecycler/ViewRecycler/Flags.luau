-- With FFlagViewRecyclerReact08 off, the package runs ViewRecycler 0.7.1's behavior.
-- With it on and FFlagViewRecyclerReact084 off, the package runs 0.8.1's.
-- With both on and FFlagViewRecyclerReact085 off, the package runs 0.8.4's.
local FFlagViewRecyclerReact08 = game:DefineFastFlag("ViewRecyclerReact08", false)
local FFlagViewRecyclerReact084 = game:DefineFastFlag("ViewRecyclerReact084", false)
local FFlagViewRecyclerReact085 = game:DefineFastFlag("ViewRecyclerReact085", false)

return table.freeze({
	FFlagViewRecyclerReact08 = FFlagViewRecyclerReact08,
	FFlagViewRecyclerReact084 = FFlagViewRecyclerReact08 and FFlagViewRecyclerReact084,
	FFlagViewRecyclerReact085 = FFlagViewRecyclerReact08 and FFlagViewRecyclerReact084 and FFlagViewRecyclerReact085,
})
