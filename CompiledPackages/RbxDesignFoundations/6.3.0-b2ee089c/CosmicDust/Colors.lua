local function createDark()
	return {
		ActionAlert = {
			Background = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.88 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(253, 121, 104), Transparency = 0 },
		},
		ActionEmphasis = {
			Background = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionLink = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(246, 246, 248), Transparency = 0 },
		},
		ActionOverMedia = {
			Background = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(24, 23, 29), Transparency = 0 },
		},
		ActionSoftEmphasis = {
			Background = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0.6 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(235, 241, 255), Transparency = 0 },
		},
		ActionStandard = {
			Background = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.88 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(246, 246, 248), Transparency = 0 },
		},
		ActionSubEmphasis = {
			Background = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(24, 23, 29), Transparency = 0 },
		},
		ActionSubtle = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(228, 227, 233), Transparency = 0 },
			Foreground = { Color3 = Color3.fromRGB(246, 246, 248), Transparency = 0 },
		},
		ActionUtility = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(246, 246, 248), Transparency = 0 },
		},
		Common = {
			Backdrop = { Color3 = Color3.fromRGB(10, 10, 14), Transparency = 0.25 },
			HeavyDivider = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 0.5 },
			NavigationBar = { Color3 = Color3.fromRGB(48, 3, 99), Transparency = 0 },
			Scrim = { Color3 = Color3.fromRGB(10, 10, 14), Transparency = 0.25 },
			Shadow = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 0.5 },
			Shimmer = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.88 },
		},
		Content = {
			Default = { Color3 = Color3.fromRGB(228, 227, 233), Transparency = 0 },
			Emphasis = { Color3 = Color3.fromRGB(246, 246, 248), Transparency = 0 },
			Link = { Color3 = Color3.fromRGB(200, 222, 254), Transparency = 0 },
			Muted = { Color3 = Color3.fromRGB(190, 187, 196), Transparency = 0 },
		},
		None = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
		OverMedia = {
			OverMedia_0 = { Color3 = Color3.fromRGB(72, 11, 152), Transparency = 0.08 },
			OverMedia_100 = { Color3 = Color3.fromRGB(79, 12, 166), Transparency = 0.08 },
			OverMedia_200 = { Color3 = Color3.fromRGB(88, 14, 185), Transparency = 0.08 },
			OverMedia_300 = { Color3 = Color3.fromRGB(95, 27, 196), Transparency = 0.08 },
		},
		Selection = {
			End = { Color3 = Color3.fromRGB(255, 255, 255), Transparency = 0 },
			Start = { Color3 = Color3.fromRGB(255, 255, 255), Transparency = 0 },
		},
		Shift = {
			Shift_100 = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.96 },
			Shift_200 = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.92 },
			Shift_300 = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.88 },
			Shift_400 = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.84 },
		},
		State = {
			Hover = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.92 },
			Idle = { Color3 = Color3.fromRGB(255, 255, 255), Transparency = 1 },
			Press = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.88 },
		},
		Stroke = {
			Default = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.88 },
			Emphasis = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.84 },
			Muted = { Color3 = Color3.fromRGB(238, 231, 255), Transparency = 0.92 },
		},
		Surface = {
			Surface_0 = { Color3 = Color3.fromRGB(72, 11, 152), Transparency = 0 },
			Surface_100 = { Color3 = Color3.fromRGB(79, 12, 166), Transparency = 0 },
			Surface_200 = { Color3 = Color3.fromRGB(88, 14, 185), Transparency = 0 },
			Surface_300 = { Color3 = Color3.fromRGB(95, 27, 196), Transparency = 0 },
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
			Background = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.88 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(192, 24, 12), Transparency = 0 },
		},
		ActionEmphasis = {
			Background = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(247, 247, 248), Transparency = 0 },
		},
		ActionLink = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(24, 23, 29), Transparency = 0 },
		},
		ActionOverMedia = {
			Background = { Color3 = Color3.fromRGB(18, 18, 21), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(246, 246, 248), Transparency = 0 },
		},
		ActionSoftEmphasis = {
			Background = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0.7 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(0, 20, 92), Transparency = 0 },
		},
		ActionStandard = {
			Background = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.88 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(24, 23, 29), Transparency = 0 },
		},
		ActionSubEmphasis = {
			Background = { Color3 = Color3.fromRGB(18, 18, 21), Transparency = 0 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(246, 246, 248), Transparency = 0 },
		},
		ActionSubtle = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(73, 83, 90), Transparency = 0 },
			Foreground = { Color3 = Color3.fromRGB(24, 23, 29), Transparency = 0 },
		},
		ActionUtility = {
			Background = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Border = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Foreground = { Color3 = Color3.fromRGB(24, 23, 29), Transparency = 0 },
		},
		Common = {
			Backdrop = { Color3 = Color3.fromRGB(10, 10, 14), Transparency = 0.5 },
			HeavyDivider = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.96 },
			NavigationBar = { Color3 = Color3.fromRGB(213, 195, 253), Transparency = 0 },
			Scrim = { Color3 = Color3.fromRGB(10, 10, 14), Transparency = 0.5 },
			Shadow = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 0.5 },
			Shimmer = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.88 },
		},
		Content = {
			Default = { Color3 = Color3.fromRGB(83, 81, 93), Transparency = 0 },
			Emphasis = { Color3 = Color3.fromRGB(24, 23, 29), Transparency = 0 },
			Link = { Color3 = Color3.fromRGB(15, 25, 138), Transparency = 0 },
			Muted = { Color3 = Color3.fromRGB(99, 97, 109), Transparency = 0 },
		},
		None = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
		OverMedia = {
			OverMedia_0 = { Color3 = Color3.fromRGB(237, 230, 255), Transparency = 0.08 },
			OverMedia_100 = { Color3 = Color3.fromRGB(230, 219, 255), Transparency = 0.08 },
			OverMedia_200 = { Color3 = Color3.fromRGB(237, 230, 255), Transparency = 0.08 },
			OverMedia_300 = { Color3 = Color3.fromRGB(230, 219, 255), Transparency = 0.08 },
		},
		Selection = {
			End = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Start = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
		},
		Shift = {
			Shift_100 = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.96 },
			Shift_200 = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.92 },
			Shift_300 = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.88 },
			Shift_400 = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.84 },
		},
		State = {
			Hover = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.92 },
			Idle = { Color3 = Color3.fromRGB(0, 0, 0), Transparency = 1 },
			Press = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.88 },
		},
		Stroke = {
			Default = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.88 },
			Emphasis = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.84 },
			Muted = { Color3 = Color3.fromRGB(57, 51, 77), Transparency = 0.92 },
		},
		Surface = {
			Surface_0 = { Color3 = Color3.fromRGB(237, 230, 255), Transparency = 0 },
			Surface_100 = { Color3 = Color3.fromRGB(230, 219, 255), Transparency = 0 },
			Surface_200 = { Color3 = Color3.fromRGB(237, 230, 255), Transparency = 0 },
			Surface_300 = { Color3 = Color3.fromRGB(230, 219, 255), Transparency = 0 },
		},
		System = {
			Alert = { Color3 = Color3.fromRGB(223, 40, 31), Transparency = 0 },
			Contrast = { Color3 = Color3.fromRGB(18, 18, 21), Transparency = 0 },
			Emphasis = { Color3 = Color3.fromRGB(51, 95, 255), Transparency = 0 },
			Neutral = { Color3 = Color3.fromRGB(73, 77, 90), Transparency = 0 },
			Success = { Color3 = Color3.fromRGB(57, 197, 130), Transparency = 0 },
			Warning = { Color3 = Color3.fromRGB(140, 83, 3), Transparency = 0 },
		},
	}
end

return {
	Dark = createDark,
	Light = createLight,
}
