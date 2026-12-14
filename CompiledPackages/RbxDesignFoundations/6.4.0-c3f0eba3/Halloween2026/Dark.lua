local Shared = require(script.Parent.Parent.Shared)
local Colors = require(script.Parent.Colors)

return function(scale)
	local shared = Shared.Tokens(scale)
	local typography = Shared.Typography(scale)
	return {
		Assets = {
			App = {
				BackgroundImage = "themes/halloween2026_app_background",
			},
			TopBar = {
				CenterImage = nil :: string?,
			},
			Wordmark = {
				Height = 20 * scale,
				Image = "themes/default_top_bar_wordmark",
				Tinted = true,
			},
		},
		Color = Shared.withExtended(Colors.Dark()),
		Config = {
			ColorMode = {
				Name = "Dark",
				IsDark = "true",
				IsLight = "false",
			},
			Text = {
				Font = "rbxasset://fonts/families/BuilderSans.json",
				Interval = 5.04 * scale,
				InverseScale = 1 / 1.26,
				NominalScale = 1.26,
				Scale = scale,
			},
			Theme = {
				Name = "Halloween2026",
				Text = {
					Font = "rbxasset://fonts/families/BuilderSans.json",
					FontWeight = {
						FontWeight_300 = "Light",
						FontWeight_400 = "Regular",
						FontWeight_500 = "Medium",
						FontWeight_600 = "SemiBold",
						FontWeight_700 = "Bold",
						FontWeight_800 = "ExtraBold",
					},
					NominalScale = 1.26,
				},
				IsClassic = "false",
				IsDefault = "false",
				IsFoundation = "false",
				IsKids = "false",
				IsUIBlox = "false",
			},
			UI = {
				Interval = 4,
				Scale = scale,
				StrokeBase = 1,
			},
		},
		DarkMode = Colors.Dark(),
		Ease = shared.Ease,
		FontSize = typography.FontSize,
		FontWeight = typography.FontWeight,
		Gap = shared.Gap,
		Gutter = shared.Gutter,
		IconSize = shared.IconSize,
		InputSize = shared.InputSize,
		Inverse = Colors.Light(),
		LetterSpacing = shared.LetterSpacing,
		LightMode = Colors.Light(),
		LineHeight = typography.LineHeight,
		Margin = shared.Margin,
		Padding = shared.Padding,
		Platform = shared.Platform,
		Radius = shared.Radius,
		Size = shared.Size,
		Stroke = shared.Stroke,
		Time = shared.Time,
		ToggleSize = shared.ToggleSize,
		Typography = typography.Typography,
	}
end
