local function createDark()
	return {
		ActionAlert = {
			Background = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.88 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(235, 121, 115), Transparency = 0 },
		},
		ActionEmphasis = {
			Background = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionLink = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionOverMedia = {
			Background = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(32, 34, 39), Transparency = 0 },
		},
		ActionSoftEmphasis = {
			Background = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0.6 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(235, 241, 255), Transparency = 0 },
		},
		ActionStandard = {
			Background = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.88 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionSubEmphasis = {
			Background = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(32, 34, 39), Transparency = 0 },
		},
		ActionSubtle = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(213, 215, 221), Transparency = 0 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionUtility = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		Common = {
			Backdrop = { Color3 = Color3.fromRGB(10, 10, 14), Transparency = 0.25 },
			HeavyDivider = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 0.5 },
			NavigationBar = { Color3 = Color3.fromRGB(0, 19, 87), Transparency = 0 },
			Scrim = { Color3 = Color3.fromRGB(10, 10, 14), Transparency = 0.25 },
			Shadow = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 0.5 },
			Shimmer = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.88 },
		},
		Content = {
			Default = { Color3 = Color3.fromRGB(213, 215, 221), Transparency = 0 },
			Emphasis = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
			Link = { Color3 = Color3.fromRGB(112, 160, 255), Transparency = 0 },
			Muted = { Color3 = Color3.fromRGB(188, 190, 200), Transparency = 0 },
		},
		None = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
		OverMedia = {
			OverMedia_0 = { Color3 = Color3.fromRGB(0, 19, 87), Transparency = 0.08 },
			OverMedia_100 = { Color3 = Color3.fromRGB(0, 23, 107), Transparency = 0.08 },
			OverMedia_200 = { Color3 = Color3.fromRGB(1, 27, 121), Transparency = 0.08 },
			OverMedia_300 = { Color3 = Color3.fromRGB(2, 32, 141), Transparency = 0.08 },
		},
		Selection = {
			End = { Color3 = Color3.fromRGB(255, 255, 255), Transparency = 0 },
			Start = { Color3 = Color3.fromRGB(255, 255, 255), Transparency = 0 },
		},
		Shift = {
			Shift_100 = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.96 },
			Shift_200 = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.92 },
			Shift_300 = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.88 },
			Shift_400 = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.84 },
		},
		State = {
			Hover = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.92 },
			Idle = { Color3 = Color3.fromRGB(255, 255, 255), Transparency = 1 },
			Press = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.88 },
		},
		Stroke = {
			Default = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.88 },
			Emphasis = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.84 },
			Muted = { Color3 = Color3.fromRGB(208, 217, 251), Transparency = 0.92 },
		},
		Surface = {
			Surface_0 = { Color3 = Color3.fromRGB(0, 19, 87), Transparency = 0 },
			Surface_100 = { Color3 = Color3.fromRGB(0, 23, 107), Transparency = 0 },
			Surface_200 = { Color3 = Color3.fromRGB(1, 27, 121), Transparency = 0 },
			Surface_300 = { Color3 = Color3.fromRGB(2, 32, 141), Transparency = 0 },
		},
		System = {
			Alert = { Color3 = Color3.fromRGB(223, 40, 31), Transparency = 0 },
			Contrast = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
			Emphasis = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Neutral = { Color3 = Color3.fromRGB(188, 190, 200), Transparency = 0 },
			Success = { Color3 = Color3.fromRGB(57, 197, 130), Transparency = 0 },
			Warning = { Color3 = Color3.fromRGB(242, 186, 42), Transparency = 0 },
		},
	}
end

local function createLight()
	return {
		ActionAlert = {
			Background = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.88 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(131, 15, 7), Transparency = 0 },
		},
		ActionEmphasis = {
			Background = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionLink = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(25, 26, 31), Transparency = 0 },
		},
		ActionOverMedia = {
			Background = { Color3 = Color3.fromRGB(25, 26, 31), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionSoftEmphasis = {
			Background = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0.7 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(0, 20, 92), Transparency = 0 },
		},
		ActionStandard = {
			Background = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.88 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(25, 26, 31), Transparency = 0 },
		},
		ActionSubEmphasis = {
			Background = { Color3 = Color3.fromRGB(32, 34, 39), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionSubtle = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(73, 77, 90), Transparency = 0 },
			Foreground = { Color3 = Color3.fromRGB(32, 34, 39), Transparency = 0 },
		},
		ActionUtility = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(25, 26, 31), Transparency = 0 },
		},
		Common = {
			Backdrop = { Color3 = Color3.fromRGB(10, 10, 14), Transparency = 0.5 },
			HeavyDivider = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.96 },
			NavigationBar = { Color3 = Color3.fromRGB(204, 221, 255), Transparency = 0 },
			Scrim = { Color3 = Color3.fromRGB(10, 10, 14), Transparency = 0.5 },
			Shadow = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 0.5 },
			Shimmer = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.88 },
		},
		Content = {
			Default = { Color3 = Color3.fromRGB(53, 55, 65), Transparency = 0 },
			Emphasis = { Color3 = Color3.fromRGB(25, 26, 31), Transparency = 0 },
			Link = { Color3 = Color3.fromRGB(0, 45, 214), Transparency = 0 },
			Muted = { Color3 = Color3.fromRGB(73, 77, 90), Transparency = 0 },
		},
		None = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
		OverMedia = {
			OverMedia_0 = { Color3 = Color3.fromRGB(204, 221, 255), Transparency = 0.08 },
			OverMedia_100 = { Color3 = Color3.fromRGB(185, 207, 255), Transparency = 0.08 },
			OverMedia_200 = { Color3 = Color3.fromRGB(204, 221, 255), Transparency = 0.08 },
			OverMedia_300 = { Color3 = Color3.fromRGB(185, 207, 255), Transparency = 0.08 },
		},
		Selection = {
			End = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Start = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
		},
		Shift = {
			Shift_100 = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.96 },
			Shift_200 = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.92 },
			Shift_300 = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.88 },
			Shift_400 = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.84 },
		},
		State = {
			Hover = { Color3 = Color3.fromRGB(27, 37, 75), Transparency = 0.92 },
			Idle = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Press = { Color3 = Color3.fromRGB(27, 37, 75), Transparency = 0.88 },
		},
		Stroke = {
			Default = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.88 },
			Emphasis = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.84 },
			Muted = { Color3 = Color3.fromRGB(12, 23, 111), Transparency = 0.92 },
		},
		Surface = {
			Surface_0 = { Color3 = Color3.fromRGB(204, 221, 255), Transparency = 0 },
			Surface_100 = { Color3 = Color3.fromRGB(185, 207, 255), Transparency = 0 },
			Surface_200 = { Color3 = Color3.fromRGB(204, 221, 255), Transparency = 0 },
			Surface_300 = { Color3 = Color3.fromRGB(185, 207, 255), Transparency = 0 },
		},
		System = {
			Alert = { Color3 = Color3.fromRGB(197, 18, 10), Transparency = 0 },
			Contrast = { Color3 = Color3.fromRGB(25, 26, 31), Transparency = 0 },
			Emphasis = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Neutral = { Color3 = Color3.fromRGB(53, 55, 65), Transparency = 0 },
			Success = { Color3 = Color3.fromRGB(2, 114, 64), Transparency = 0 },
			Warning = { Color3 = Color3.fromRGB(129, 93, 0), Transparency = 0 },
		},
	}
end

return {
	Dark = createDark,
	Light = createLight,
}
