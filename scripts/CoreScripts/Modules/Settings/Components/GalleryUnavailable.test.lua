local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local mockCloudClientService: { IsRobloxRealityEnvironment: boolean }? = nil

jest.mock(CorePackages.Workspace.Packages.InExperienceCloudPlay, function()
	return setmetatable({
		getCloudClientService = function()
			return mockCloudClientService
		end,
	}, { __index = jest.requireActual(CorePackages.Workspace.Packages.InExperienceCloudPlay) })
end)

local function mockLocalization()
	return {
		Format = function(_self, key: string, params: { productName: string? }?): string
			return if params and params.productName then `localized:{key}:{params.productName}` else `localized:{key}`
		end,
		GetLocale = function()
			return "en-us"
		end,
		changed = {
			connect = function()
				return { disconnect = function() end }
			end,
		},
	}
end

local Foundation = require(CorePackages.Packages.Foundation)
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)

local FFlagLuaAppCloudClientRobloxRealityNameParam =
	require(CorePackages.Workspace.Packages.InExperienceCloudPlay.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName =
	require(CorePackages.Workspace.Packages.InExperienceCloudPlay.FStringLuaAppCloudClientRobloxRealityName)
local GalleryUnavailable = require(script.Parent.GalleryUnavailable)

local function findText(root: Instance, text: string): TextLabel?
	for _, descendant in root:GetDescendants() do
		if descendant:IsA("TextLabel") and descendant.Text == text then
			return descendant
		end
	end
	return nil
end

describe("GalleryUnavailable", function()
	local container: Frame
	local root

	beforeEach(function()
		container = Instance.new("Frame")
		root = ReactRoblox.createRoot(container)
	end)

	afterEach(function()
		ReactRoblox.act(function()
			root:unmount()
		end)
		container:Destroy()
		mockCloudClientService = nil
	end)

	local function render()
		ReactRoblox.act(function()
			root:render(React.createElement(LocalizationProvider, {
				localization = mockLocalization(),
			}, {
				Foundation = React.createElement(Foundation.FoundationProvider, {}, {
					GalleryUnavailable = React.createElement(GalleryUnavailable),
				}),
			}))
		end)
	end

	it.each({
		{
			isRestyle = false,
			title = "localized:Feature.CloudClient.Heading.GalleryUnavailableCloudPlay",
			body = "localized:Feature.CloudClient.Description.GalleryUnavailableCloudPlay",
		},
		{
			isRestyle = true,
			title = if FFlagLuaAppCloudClientRobloxRealityNameParam
				then `localized:Feature.CloudClient.Heading.GalleryUnavailableRobloxRealityV2:{FStringLuaAppCloudClientRobloxRealityName}`
				else "localized:Feature.CloudClient.Heading.GalleryUnavailableRobloxReality",
			body = if FFlagLuaAppCloudClientRobloxRealityNameParam
				then `localized:Feature.CloudClient.Description.GalleryUnavailableRobloxRealityV2:{FStringLuaAppCloudClientRobloxRealityName}`
				else "localized:Feature.CloudClient.Description.GalleryUnavailableRobloxReality",
		},
	})("SHOULD show the matching message WHEN isRestyle is $isRestyle", function(case)
		mockCloudClientService = { IsRobloxRealityEnvironment = case.isRestyle }

		render()

		expect(findText(container, case.title)).never.toBeNil()
		expect(findText(container, case.body)).never.toBeNil()
	end)

	it("SHOULD show the Cloud Play message WHEN CloudClientService is unavailable", function()
		mockCloudClientService = nil

		render()

		expect(findText(container, "localized:Feature.CloudClient.Heading.GalleryUnavailableCloudPlay")).never.toBeNil()
		expect(findText(container, "localized:Feature.CloudClient.Description.GalleryUnavailableCloudPlay")).never.toBeNil()
	end)
end)
