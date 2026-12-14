-- Ported from commonmark-java commonmark-ext-gfm-tables/src/main/java/org/commonmark/ext/gfm/tables/TableBlock.java @ commonmark-parent-0.30.0
-- Copyright (c) 2015, Robin Stocker. BSD-2-Clause; see LICENSE-commonmark-java.

local Root = script:FindFirstAncestor("CommonMark")
local CustomBlock = require(Root.node.CustomBlock)

type CustomBlock = CustomBlock.CustomBlock

-- Table block containing a TableHead and optionally a TableBody.
export type TableBlock = CustomBlock

-- PORT NOTE: `extends CustomBlock` is CustomBlock.new with the class name as the kind (see
-- node/CustomBlock.lua), and the module returns the constructor, as Strikethrough does.
local function TableBlock(): TableBlock
	return CustomBlock.new("TableBlock")
end

return TableBlock
