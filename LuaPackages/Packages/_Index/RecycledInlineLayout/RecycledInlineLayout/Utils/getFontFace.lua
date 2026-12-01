--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local Foundation = require(Packages.Foundation)

export type FontFace = Enum.Font | Font

export type FontStyle = {
	Font: FontFace?,
	FontSize: number?,
	LineHeight: number?,
}

-- A fontStyle's Font as a Font, through Foundation's normalizer.
local function getFontFace(fontStyle: FontStyle?): Font?
	return Foundation.Utility.normalizeFontFace(fontStyle and fontStyle.Font) :: any
end

return getFontFace
