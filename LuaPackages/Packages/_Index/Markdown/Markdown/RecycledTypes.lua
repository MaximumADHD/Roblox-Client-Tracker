-- RecycledInlineLayout's types for Types.lua. Never executed: Types.lua reads it only inside
-- `typeof(require(...))` in type positions, which the analyzer resolves and the runtime never
-- evaluates, so requiring Markdown doesn't load RecycledInlineLayout. Each field is a typed nil
-- whose type Types.lua takes with typeof.

local Packages = script.Parent.Parent
local RecycledInlineLayout = require(Packages.RecycledInlineLayout)

local typed: any = nil

return {
	Element = typed :: RecycledInlineLayout.Element,
	Module = typed :: typeof(RecycledInlineLayout),
}
