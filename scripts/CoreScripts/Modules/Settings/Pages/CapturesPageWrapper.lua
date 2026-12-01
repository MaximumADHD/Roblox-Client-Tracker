--[[
	Wrapper page for Captures page in the SettingsHub

	The Captures page is implemented in Roact, so this page acts as a container for the Roact portal.

	Captures is the tab in the in-game menu that contains screenshots (and potentially video captures) taken in game.
--]]

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")

local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Modules = RobloxGui.Modules 

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local SettingsPageFactory = require(Modules.Settings.SettingsPageFactory)
local ChromeEnabled = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local migrationLookup = BuilderIcons.Migration['uiblox']
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local SettingsUtils = require(Modules.Settings.Integrations.Utils)
local GalleryUnavailable = require(Modules.Settings.Components.GalleryUnavailable)
local CloudPlayTelemetry = require(CorePackages.Workspace.Packages.InExperienceCloudPlay).CloudPlayTelemetry

local GetFFlagFixIGMTabTransitions = require(script.Parent.Parent.Flags.GetFFlagFixIGMTabTransitions)
local FFlagIGMChangeCapturesToGallery = require(script.Parent.Parent.Flags.FFlagIGMChangeCapturesToGallery)
local FFlagIGMChangeGalleryHeaderIcon = require(script.Parent.Parent.Flags.FFlagIGMChangeGalleryHeaderIcon)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)

-- Initialize page
local this = SettingsPageFactory:CreateNewPage()

-- Tab Header customization
this.TabHeader.Name = "CapturesTab"
local icon
if FFlagIGMChangeGalleryHeaderIcon then
	icon = {
		name = "image",
		variant = Foundation.Enums.IconVariant.Regular
	}
else
	icon = if ChromeEnabled then migrationLookup["icons/controls/cameraOff"] else migrationLookup["icons/controls/screenshot"]
end
this.TabHeader.TabLabel.Icon.Text = icon.name
this.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[icon.variant]

this.TabHeader.TabLabel.Title.AutoLocalize = false
if FFlagIGMChangeCapturesToGallery then
	this.TabHeader.TabLabel.Title.Text = RobloxTranslator:FormatByKey("Feature.Captures.Title.Gallery")
else
	this.TabHeader.TabLabel.Title.Text = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Captures")
end

this.PageListLayout.Parent = nil
this.ShouldShowBottomBar = not isSideSheetEnabled
this.ShouldShowHubBar = true

this.Page.Name = "Captures"
this.Page.Size = UDim2.fromScale(1, 0)

local paddingInstance = this.Page:FindFirstChildWhichIsA("UIPadding")
if paddingInstance then
	paddingInstance:Destroy()
end

local SETTINGS_HUB_PADDING = 20

-- Shows a message explaining why the Gallery can't be used, for when the Captures app can't run, e.g. in Cloud Play
function this:ShowUnavailable(settingsHub, pageViewClipper: GuiObject)
	this:SetHub(settingsHub)

	local availableSizeY = pageViewClipper.AbsoluteSize.Y - SETTINGS_HUB_PADDING
	this.Page.Size = UDim2.new(1, 0, 0, availableSizeY)
	pageViewClipper:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		availableSizeY = pageViewClipper.AbsoluteSize.Y - SETTINGS_HUB_PADDING
		this.Page.Size = UDim2.new(1, 0, 0, availableSizeY)
	end)

	local root = ReactRoblox.createRoot(this.Page)
	root:render(React.createElement(LocalizationProvider, {
		localization = Localization.new(LocalizationService.RobloxLocaleId),
	}, {
		Foundation = React.createElement(Foundation.FoundationProvider, {
			colorMode = Foundation.Enums.ColorMode.Dark,
			device = SettingsUtils.getDeviceType(),
		}, {
			GalleryUnavailable = React.createElement(GalleryUnavailable),
		}),
	}))

	local display = this.Display
	function this:Display(...)
		CloudPlayTelemetry.logUnsupportedFeatureShown("gallery")
		display(this, ...)
	end
end

function this:ConnectHubToApp(settingsHub, pageViewClipper, capturesApp)
	this:SetHub(settingsHub)

	local availableSizeY = pageViewClipper.AbsoluteSize.Y - SETTINGS_HUB_PADDING
	this.Page.Size = UDim2.new(1, 0, 0, availableSizeY)
	pageViewClipper:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		availableSizeY = pageViewClipper.AbsoluteSize.Y - SETTINGS_HUB_PADDING
		this.Page.Size = UDim2.new(1, 0, 0, availableSizeY)
	end)

	local display = this.Display
	function this:Display(...)
		capturesApp.openMenu()
		display(this, ...)
	end

	this.Hidden.Event:Connect(function()
		-- On flag cleanup, remove the entire this.Hidden.Event:Connect function
		if not GetFFlagFixIGMTabTransitions() then
			capturesApp.closeMenu()
		end
	end)


	local hide = this.Hide
	function this:Hide(...)
		if GetFFlagFixIGMTabTransitions() then
			capturesApp.closeMenu()
		end
		hide(this, ...)
	end
end

return this
