local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest

-- PublishInfoList fetches the game name over real HTTP on mount; a request still in flight when
-- the suite ends makes the promise-rejection afterAll hook wait on Heartbeat, which can exceed the
-- hook timeout on loaded CI runners.
jest.mock(CorePackages.Workspace.Packages.GameDetailRodux, function()
	local Promise = require(CorePackages.Packages.Promise)
	local GameDetailRodux = table.clone(jest.requireActual(CorePackages.Workspace.Packages.GameDetailRodux))
	GameDetailRodux.GetGameNameAndDescription = function()
		return Promise.resolve({ Name = "Test Game", Description = "" })
	end
	return GameDetailRodux
end)

local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UnitTestHelpers = require(CorePackages.Workspace.Packages.UnitTestHelpers)

local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider

local PublishAvatarPromptFolder = script.Parent.Parent.Parent
local Reducer = require(PublishAvatarPromptFolder.Reducer)
local OpenPublishAvatarPrompt = require(PublishAvatarPromptFolder.Actions.OpenPublishAvatarPrompt)
local PromptType = require(PublishAvatarPromptFolder.PromptType)
local FFlagUseSignalsForPublishAssetPrompt =
	require(PublishAvatarPromptFolder.Flags.FFlagUseSignalsForPublishAssetPrompt)
local GetIECPublishPromptStore = require(PublishAvatarPromptFolder.Stores.GetIECPublishPromptStore)

JestGlobals.afterEach(function()
	if FFlagUseSignalsForPublishAssetPrompt then
		GetIECPublishPromptStore(--[[scope =]] false).reset()
	end
end)

describe("PublishAvatarPrompt", function()
	it("should create and destroy without errors", function()
		local PublishAvatarPrompt = require(script.Parent.PublishAvatarPrompt)

		local store = Rodux.Store.new(Reducer, nil, {
			Rodux.thunkMiddleware,
		})

		store:dispatch(
			OpenPublishAvatarPrompt(PromptType.PublishAvatar, "12345", { Enum.ExperienceAuthScope.CreatorAssetsCreate })
		)

		if FFlagUseSignalsForPublishAssetPrompt then
			GetIECPublishPromptStore(--[[scope =]] false).openPublishAvatarPrompt(
				"12345",
				{ Enum.ExperienceAuthScope.CreatorAssetsCreate }
			)
		end

		local element = Roact.createElement(RoactRodux.StoreProvider, {
			store = store,
		}, {
			ThemeProvider = UnitTestHelpers.createStyleProvider({
				LocalizationProvider = Roact.createElement(LocalizationProvider, {
					localization = Localization.new("en-us"),
				}, {
					PublishAvatarPrompt = Roact.createElement(PublishAvatarPrompt, {
						screenSize = Vector2.new(1920, 1080),
					}),
				}),
			}),
		})

		local instance = Roact.mount(element)
		Roact.unmount(instance)
	end)
end)
