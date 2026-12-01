local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens
local getCloudClientService = require(CorePackages.Workspace.Packages.InExperienceCloudPlay).getCloudClientService
local FFlagLuaAppCloudClientRobloxRealityNameParam =
	require(CorePackages.Workspace.Packages.InExperienceCloudPlay.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName =
	require(CorePackages.Workspace.Packages.InExperienceCloudPlay.FStringLuaAppCloudClientRobloxRealityName)

local CLOUD_PLAY_KEYS = {
	title = "Feature.CloudClient.Heading.GalleryUnavailableCloudPlay",
	body = "Feature.CloudClient.Description.GalleryUnavailableCloudPlay",
}

local RESTYLE_KEYS = if FFlagLuaAppCloudClientRobloxRealityNameParam
	then {
		title = {
			"Feature.CloudClient.Heading.GalleryUnavailableRobloxRealityV2",
			productName = FStringLuaAppCloudClientRobloxRealityName,
		},
		body = {
			"Feature.CloudClient.Description.GalleryUnavailableRobloxRealityV2",
			productName = FStringLuaAppCloudClientRobloxRealityName,
		},
	}
	else {
		title = "Feature.CloudClient.Heading.GalleryUnavailableRobloxReality",
		body = "Feature.CloudClient.Description.GalleryUnavailableRobloxReality",
	}

local function GalleryUnavailable()
	local tokens = useTokens()
	local cloudClientService = getCloudClientService()
	local keys = if cloudClientService and cloudClientService.IsRobloxRealityEnvironment
		then RESTYLE_KEYS
		else CLOUD_PLAY_KEYS
	local text = useLocalization({ title = keys.title, body = keys.body })

	return React.createElement(View, {
		tag = "col align-x-center align-y-center size-full",
		padding = { bottom = UDim.new(0, tokens.Margin.Large) },
		testId = "gallery-unavailable",
	}, {
		IconFrame = React.createElement(View, {
			tag = "col align-x-center align-y-center size-2400-2400",
			LayoutOrder = 1,
		}, {
			Icon = React.createElement(Icon, {
				name = IconName.TriangleExclamation,
				size = tokens.Size.Size_1800,
			}),
		}),
		Message = React.createElement(View, {
			tag = "col gap-xsmall size-full-0 auto-y",
			LayoutOrder = 2,
		}, {
			Title = React.createElement(Text, {
				tag = "size-full-0 auto-y text-label-large text-wrap content-emphasis",
				Text = text.title,
				testId = "gallery-unavailable-title",
				LayoutOrder = 1,
			}),
			Body = React.createElement(Text, {
				tag = "size-full-0 auto-y text-body-medium text-wrap content-default",
				Text = text.body,
				testId = "gallery-unavailable-body",
				LayoutOrder = 2,
			}),
		}),
	})
end

return GalleryUnavailable
