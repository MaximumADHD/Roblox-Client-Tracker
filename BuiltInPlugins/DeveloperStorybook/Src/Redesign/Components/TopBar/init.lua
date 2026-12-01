local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)
local Types = require(Main.Src.Types)
local RoactRodux = require(Main.Packages.RoactRodux)
local Dash = require(Main.Packages.Dash)

local Foundation = require(Main.Packages.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Tooltip = Foundation.Tooltip
local Dropdown = Foundation.Dropdown
local NumberInput = Foundation.NumberInput
local FoundationSlider = Foundation.Slider
local Checkbox = Foundation.Checkbox
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Accordion = Foundation.Accordion
local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local Visibility = Foundation.Enums.Visibility
local ColorMode = Foundation.Enums.ColorMode
local ThemeName = Foundation.Enums.ThemeName
local useTokens = Foundation.Hooks.useTokens

local Framework = require(Main.Packages.Framework)
local ThemeSwitcher = Framework.Style.ThemeSwitcher

local Actions = Main.Src.Actions
local Thunks = Main.Src.Thunks
local SelectColorMode = require(Actions.SelectColorMode)
local SelectThemeName = require(Actions.SelectThemeName)
local SelectPlatform = require(Actions.SelectPlatform)
local SetLive = require(Actions.SetLive)
local SetShowFlagsTab = require(Actions.SetShowFlagsTab)
local SetSettings = require(Actions.SetSettings)
local EmbedStorybook = require(Thunks.EmbedStorybook)
local GetStories = require(Thunks.GetStories)
local Footer = require(Main.Src.Redesign.Components.Footer)
local SelectedStoryRef = require(Main.Src.Redesign.Util.SelectedStoryRef)

local GuiService = game:GetService("GuiService")
-- OpenBrowserWindow only allows Roblox domains, so external links go through StudioService.
local canOpenInBrowser = require(Main.Src.Redesign.Util.canOpenInBrowser)
local StudioService = canOpenInBrowser.StudioService

local FEEDBACK_URL = "https://rbx.enterprise.slack.com/archives/C07HG449HNZ"

-- Not a Foundation ColorMode: picking it clears the stored color mode so the
-- storybook follows Studio's Light/Dark setting again.
local DEFAULT_COLOR_MODE = "Default"

-- Product names for enum ids. A theme added to ThemeName still appears, with its id spaced out.
local THEME_LABELS: { [string]: string } = {
	[ThemeName.Halloween2026] = "The Hollow",
}

local THEME_GROUPS = {
	{
		ids = { ThemeName.Default, ThemeName.Halloween2026 },
	},
	{
		title = "Dynamic",
		ids = {
			ThemeName.CosmicDust,
			ThemeName.PolarFreeze,
			ThemeName.SuperCharge,
			ThemeName.ElectricLime,
			ThemeName.LavaGlow,
			ThemeName.StarBurst,
			ThemeName.PixelPop,
		},
	},
	{
		title = "Calm",
		ids = {
			ThemeName.NebulaDrift,
			ThemeName.NitroFrost,
			ThemeName.CircuitRush,
			ThemeName.KineticEnergy,
			ThemeName.InfernoBlast,
			ThemeName.HyperPlum,
			ThemeName.QuantumPulse,
		},
	},
	{
		title = "Special",
		ids = { ThemeName.Classic, ThemeName.Kids },
	},
}

local function themeItem(id: string)
	return { id = id, text = THEME_LABELS[id] or (id:gsub("(%l)(%u)", "%1 %2")) }
end

local function buildColorModes()
	local modes = { { id = DEFAULT_COLOR_MODE, text = DEFAULT_COLOR_MODE } }
	local rest = {}
	for _, mode in ColorMode do
		if typeof(mode) == "string" then
			table.insert(rest, mode)
		end
	end
	local rank = { [ColorMode.Light] = 1, [ColorMode.Dark] = 2 }
	table.sort(rest, function(left, right)
		local leftRank = rank[left] or 100
		local rightRank = rank[right] or 100
		if leftRank ~= rightRank then
			return leftRank < rightRank
		end
		return left < right
	end)
	for _, mode in rest do
		table.insert(modes, { id = mode, text = mode })
	end
	return modes
end

local function buildThemeNames()
	local used = {}
	local groups = {}
	for _, group in THEME_GROUPS do
		local items = {}
		for _, id in group.ids do
			used[id] = true
			table.insert(items, themeItem(id))
		end
		table.insert(groups, {
			title = group.title,
			items = items,
		})
	end
	local extra = {}
	for _, id in ThemeName do
		if typeof(id) == "string" and not used[id] then
			table.insert(extra, id)
		end
	end
	table.sort(extra)
	if #extra > 0 then
		local items = {}
		for _, id in extra do
			table.insert(items, themeItem(id))
		end
		table.insert(groups, {
			title = "More",
			items = items,
		})
	end
	return groups
end

local COLOR_MODES = buildColorModes()
local THEME_NAMES = buildThemeNames()

local PLATFORM_STRING = "Default,Console,Desktop"
local ok, platforms = pcall(function()
	return game:GetFastString("DebugStorybookPlatformList")
end)
if ok then
	PLATFORM_STRING = platforms
end
local PLATFORMS = Dash.map(PLATFORM_STRING:split(","), function(platform)
	return { id = platform, text = platform }
end)

-- TODO (AleksandrSl 31/07/2024): Consider joining this and `local isRunningAsPlugin = typeof(props.Plugin:get().OpenScript) == "function"` check in InfoPanel
local isEmbedded = script:FindFirstAncestor("RunStorybook")

function SliderWithInput(props: {
	value: number,
	onValueChanged: (v: number) -> (),
	label: string,
	range: NumberRange,
	LayoutOrder: number,
})
	local tokens = useTokens()
	local inputWidth = tokens.Size.Size_1500
	return React.createElement(View, {
		tag = "col gap-xsmall size-full-0 auto-y",
		LayoutOrder = props.LayoutOrder,
	}, {
		Label = React.createElement(Text, {
			Text = props.label,
			tag = "auto-xy text-label-small text-align-x-left",
			LayoutOrder = 1,
		}),
		Inputs = React.createElement(View, {
			tag = "row items-center gap-small size-full-0 auto-y",
			LayoutOrder = 2,
		}, {
			Slider = React.createElement(FoundationSlider, {
				range = props.range,
				width = UDim.new(1, -(inputWidth + tokens.Gap.Small)),
				value = props.value,
				size = InputSize.Small,
				knobVisibility = Visibility.Always,
				onValueChanged = props.onValueChanged,
				LayoutOrder = 1,
			}),
			Input = React.createElement(NumberInput, {
				label = "",
				onChanged = props.onValueChanged,
				LayoutOrder = 2,
				value = props.value,
				size = InputSize.XSmall,
				width = UDim.new(0, inputWidth),
				step = 0.1,
				precision = 2,
				minimum = props.range.Min,
				maximum = props.range.Max,
			}),
		}),
	})
end

local function DropdownField(props: {
	label: string,
	items: Foundation.DropdownItems,
	value: string?,
	onItemChanged: (id: string | number) -> (),
	LayoutOrder: number,
})
	local tokens = useTokens()
	local labelWidth = tokens.Size.Size_2400
	return React.createElement(View, {
		tag = "row items-center gap-small size-full-0 auto-y",
		LayoutOrder = props.LayoutOrder,
	}, {
		Label = React.createElement(Text, {
			Text = props.label,
			Size = UDim2.fromOffset(labelWidth, 0),
			tag = "auto-y text-label-small text-align-x-left text-truncate-end",
			LayoutOrder = 1,
		}),
		Select = React.createElement(Dropdown.Root, {
			label = "",
			width = UDim.new(1, -(labelWidth + tokens.Gap.Small)),
			items = props.items,
			value = props.value,
			onItemChanged = props.onItemChanged,
			LayoutOrder = 2,
			size = InputSize.XSmall,
		}),
	})
end

local function Section(props: { title: string, LayoutOrder: number, children: React.ReactNode })
	return React.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = props.LayoutOrder,
	}, {
		Title = React.createElement(Text, {
			Text = props.title,
			tag = "auto-xy text-caption-medium content-muted",
			LayoutOrder = 0,
		}),
		Content = React.createElement(React.Fragment, nil, props.children),
	})
end

local function TopBar(props)
	local canOpenExternal = canOpenInBrowser.useCanOpenInBrowser()
	local showFlagsTab = props.ShowFlagsTab ~= false
	local onToggleLive = function()
		props.setLive(not props.Live)
	end
	local onToggleFlagsTab = function()
		props.setShowFlagsTab(not showFlagsTab)
	end
	local onToggleReducedMotion = function()
		local settings = {
			reducedMotion = not props.Settings.reducedMotion,
			preferredTransparency = props.Settings.preferredTransparency,
			preferredTextSize = props.Settings.preferredTextSize,
			scale = props.Settings.scale,
		}
		props.setSettings(settings)
	end

	local onPreferredTransparencyChanged = function(value: number)
		local settings = {
			reducedMotion = props.Settings.reducedMotion,
			preferredTransparency = value,
			preferredTextSize = props.Settings.preferredTextSize,
			scale = props.Settings.scale,
		}
		props.setSettings(settings)
	end

	local onScaleChanged = function(value: number)
		local settings = {
			reducedMotion = props.Settings.reducedMotion,
			preferredTransparency = props.Settings.preferredTransparency,
			preferredTextSize = props.Settings.preferredTextSize,
			scale = value,
		}
		props.setSettings(settings)
	end

	local onEmbedStorybook = function()
		props.embedStorybook()
	end

	React.useEffect(
		function()
			-- Listen for PreferredTextSize changes
			local connection = GuiService:GetPropertyChangedSignal("PreferredTextSize"):Connect(function()
				-- TODO (AleksandrSl 19/05/2025): Turn setSettings into updateSettings so we don't have to keep unrelated values here.
				local settings = {
					reducedMotion = props.Settings.reducedMotion,
					preferredTransparency = props.Settings.preferredTransparency,
					preferredTextSize = GuiService.PreferredTextSize,
					scale = props.Settings.scale,
				}
				props.setSettings(settings)
			end)

			return function()
				if connection then
					connection:Disconnect()
				end
			end
		end,
		{ props.Settings.reducedMotion, props.Settings.preferredTransparency, props.Settings.scale, props.setSettings }
	)

	return React.createElement(View, {
		LayoutOrder = props.LayoutOrder,
		tag = "col gap-small size-full-0 auto-y",
	}, {
		Actions = React.createElement(View, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y",
		}, {
			Trailing = React.createElement(View, {
				tag = "anchor-center-right row items-center gap-small position-center-right auto-xy",
			}, {
				-- OpenInBrowser does nothing in Play or Run, and StudioService is stubbed in the play embed.
				Feedback = if canOpenExternal
					then React.createElement(Button, {
						LayoutOrder = 0,
						text = "Report or Ask",
						variant = ButtonVariant.Utility,
						size = InputSize.Small,
						onActivated = function()
							if StudioService then
								StudioService:OpenInBrowser_DONOTUSE(FEEDBACK_URL)
							end
						end,
					})
					else nil,
				Action = if props.TrailingAction
					then React.createElement(View, { LayoutOrder = 2, tag = "auto-xy" }, {
						Action = props.TrailingAction,
					})
					else nil,
			}),
			Leading = React.createElement(View, {
				tag = "row items-center gap-small auto-xy",
			}, {
				Collapse = React.createElement(
					Tooltip,
					{ title = "Collapse all stories", LayoutOrder = 1 },
					React.createElement(IconButton, {
						icon = "square-minus",
						size = InputSize.Small,
						onActivated = props.getStories,
					})
				),
			}),
		}),
		Settings = React.createElement(Accordion.Root, {
			LayoutOrder = 2,
			size = InputSize.Small,
			testId = "topbar-settings",
		}, {
			Settings = React.createElement(Accordion.Item, {
				id = "settings",
				text = "Settings",
				hasDivider = false,
			}, {
				-- Sidebar is surface-100, so this well reads as its own area.
				Body = React.createElement(View, {
					tag = "col gap-large size-full-0 auto-y padding-medium stroke-standard stroke-default bg-surface-0",
				}, {
					Story = if not isEmbedded
							and props.SelectedStory
							and props.SelectedStory.Script
						then React.createElement(Section, { title = "Story", LayoutOrder = 1 }, {
							Actions = React.createElement(Footer, {
								LayoutOrder = 1,
								StoryRef = SelectedStoryRef,
							}),
						})
						else nil,
					Development = if not isEmbedded
						then React.createElement(Section, { title = "Development", LayoutOrder = 2 }, {
							Live = React.createElement(Checkbox, {
								LayoutOrder = 1,
								isChecked = props.Live,
								onActivated = onToggleLive,
								label = "Live reload",
								size = InputSize.XSmall,
							}),
							Embed = React.createElement(Checkbox, {
								LayoutOrder = 2,
								isChecked = props.Embedded,
								onActivated = onEmbedStorybook,
								label = "Embed in place",
								size = InputSize.XSmall,
							}),
							FlagsTab = React.createElement(Checkbox, {
								LayoutOrder = 3,
								isChecked = showFlagsTab,
								onActivated = onToggleFlagsTab,
								label = "Flags tab",
								size = InputSize.XSmall,
								testId = "settings-show-flags-tab",
							}),
						})
						else nil,
					Appearance = React.createElement(Section, { title = "Appearance", LayoutOrder = 3 }, {
						ColorMode = React.createElement(DropdownField, {
							label = "Color mode",
							items = COLOR_MODES,
							value = props.ColorMode or DEFAULT_COLOR_MODE,
							onItemChanged = props.selectColorMode,
							LayoutOrder = 1,
						}),
						Theme = React.createElement(DropdownField, {
							label = "Theme",
							items = THEME_NAMES,
							value = props.ThemeName or ThemeName.Default,
							onItemChanged = props.selectThemeName,
							LayoutOrder = 2,
						}),
						Platform = React.createElement(DropdownField, {
							label = "Platform",
							items = PLATFORMS,
							value = props.Platform,
							onItemChanged = props.selectPlatform,
							LayoutOrder = 3,
						}),
						Scale = React.createElement(SliderWithInput, {
							range = NumberRange.new(0, 3),
							value = props.Settings.scale,
							onValueChanged = onScaleChanged,
							label = "Scale",
							LayoutOrder = 4,
						}),
					}),
					Accessibility = React.createElement(Section, { title = "Accessibility", LayoutOrder = 4 }, {
						ReducedMotion = React.createElement(Checkbox, {
							LayoutOrder = 1,
							isChecked = props.Settings.reducedMotion,
							onActivated = onToggleReducedMotion,
							label = "Reduced motion",
							size = InputSize.XSmall,
						}),
						PreferredTransparencySlider = React.createElement(SliderWithInput, {
							range = NumberRange.new(0, 1),
							LayoutOrder = 2,
							value = props.Settings.preferredTransparency,
							onValueChanged = onPreferredTransparencyChanged,
							label = "Preferred transparency",
						}),
						PreferredTextSizeLabel = React.createElement(Text, {
							Text = `Preferred text size: <b>{props.Settings.preferredTextSize.Name}</b>`,
							RichText = true,
							tag = "size-full-0 auto-y text-label-small text-wrap text-align-x-left",
							LayoutOrder = 3,
						}),
					}),
				}),
			}),
		}),
	})
end

return RoactRodux.connect(function(state)
	return {
		Embedded = state.Stories.embedded,
		ColorMode = state.Stories.colorMode,
		ThemeName = state.Stories.themeName,
		Live = state.Stories.live,
		ShowFlagsTab = state.Stories.showFlagsTab,
		Platform = state.Stories.platform,
		Settings = state.Stories.settings,
		SelectedStory = state.Stories.selectedStory,
	}
end, function(dispatch)
	return {
		selectColorMode = function(colorMode)
			ThemeSwitcher.setTheme(colorMode)
			dispatch(SelectColorMode(if colorMode == DEFAULT_COLOR_MODE then nil else colorMode))
		end,
		selectThemeName = function(themeName)
			dispatch(SelectThemeName(themeName))
		end,
		selectPlatform = function(platform)
			dispatch(SelectPlatform(platform))
		end,
		setLive = function(live: boolean)
			dispatch(SetLive(live))
		end,
		setShowFlagsTab = function(showFlagsTab: boolean)
			dispatch(SetShowFlagsTab(showFlagsTab))
		end,
		setSettings = function(settings: Types.Settings)
			dispatch(SetSettings(settings))
		end,
		embedStorybook = function()
			dispatch(EmbedStorybook())
		end,
		getStories = function()
			dispatch(GetStories())
		end,
	}
end)(TopBar)
