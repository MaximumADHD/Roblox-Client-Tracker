--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")

local Types = require(Root.Types)

local HardBreak: Types.Element = table.freeze({ type = "HardBreak" :: "HardBreak" })

return HardBreak
