--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local React = require(Packages.React)

-- Every recycled view provides this: its stable reporter when it shows an Atomic Leaf, false
-- otherwise (React requires a Provider value), so a Leaf view nested inside another view never
-- reports for its host.
return React.createContext(false :: ((Vector2) -> ()) | false)
