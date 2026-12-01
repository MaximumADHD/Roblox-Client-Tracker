local Tokens = script.Parent
local Style = Tokens.Parent
local Core = Style.Parent
local UIBlox = Core.Parent
local Packages = UIBlox.Parent

local Foundation = require(Packages.Foundation)
local TokenDefaults = require(script.Parent.TokenDefaults)

export type ColorToken = {
	Color3: Color3?,
	Transparency: number,
}

export type TypographyToken = {
	Font: Font | Enum.Font,
	FontSize: number,
	LineHeight: number,
	LetterSpacing: number,
}

export type GlobalTokens = typeof(TokenDefaults.Global)
export type SemanticTokens = typeof(TokenDefaults.Semantic)
export type ComponentTokens = typeof(TokenDefaults.Component)

export type RbxDesignFoundationsTokens = Foundation.Tokens

-- Only read inside `typeof`, which is never evaluated at runtime.
local themeTokens: RbxDesignFoundationsTokens = nil :: any

export type FoundationTokens = typeof({
	Color = themeTokens.Color,
	Config = themeTokens.Config,
	DarkMode = themeTokens.DarkMode,
	Ease = themeTokens.Ease,
	LightMode = themeTokens.LightMode,
	Inverse = themeTokens.Inverse,
	Size = themeTokens.Size,
	Padding = themeTokens.Padding,
	Margin = themeTokens.Margin,
	Gap = themeTokens.Gap,
	Gutter = themeTokens.Gutter,
	Radius = themeTokens.Radius,
	Stroke = themeTokens.Stroke,
	LineHeight = themeTokens.LineHeight,
	FontSize = themeTokens.FontSize,
	FontWeight = themeTokens.FontWeight,
	Time = themeTokens.Time,
	Typography = themeTokens.Typography,
})

export type BaseTokens = {
	Global: GlobalTokens,
	Semantic: SemanticTokens,
	Component: ComponentTokens,
}

export type Tokens = BaseTokens & FoundationTokens

-- Public-facing token type. Intentionally excludes `Global`, `Semantic` and
-- `Component` so consumers outside of UIBlox cannot depend on internal tokens.
export type PublicTokens = typeof({
	Color = themeTokens.Color,
	Config = themeTokens.Config,
	DarkMode = themeTokens.DarkMode,
	Ease = themeTokens.Ease,
	LightMode = themeTokens.LightMode,
	Inverse = themeTokens.Inverse,
	Size = themeTokens.Size,
	Padding = themeTokens.Padding,
	Margin = themeTokens.Margin,
	Gap = themeTokens.Gap,
	Gutter = themeTokens.Gutter,
	Radius = themeTokens.Radius,
	Stroke = themeTokens.Stroke,
	LineHeight = themeTokens.LineHeight,
	FontSize = themeTokens.FontSize,
	FontWeight = themeTokens.FontWeight,
	Time = themeTokens.Time,
	Typography = themeTokens.Typography,
})

return {}
