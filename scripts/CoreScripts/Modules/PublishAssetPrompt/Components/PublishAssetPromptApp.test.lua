--[[
	Verifies prompt transitions with the real app and its subscribed prompt components mounted together.
]]
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe: typeof(JestGlobals.describe.skip) = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeAll = JestGlobals.beforeAll
local afterAll = JestGlobals.afterAll
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

local React = require(CorePackages.Packages.React)
local rtl = require(CorePackages.Packages.Dev.ReactTestingLibrary)
local act = require(CorePackages.Packages.ReactRoblox).act
local UnitTestHelpers = require(CorePackages.Workspace.Packages.UnitTestHelpers)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider

local PublishPromptRoot = script.Parent.Parent
local FFlagUseSignalsForPublishAssetPrompt = require(PublishPromptRoot.Flags.FFlagUseSignalsForPublishAssetPrompt)
local GetIECPublishPromptStore = require(PublishPromptRoot.Stores.GetIECPublishPromptStore)

if not FFlagUseSignalsForPublishAssetPrompt then
	describe = JestGlobals.describe.skip
end

local windowStateChangedEvent
local promptStateSetToNoneEvent

-- Purchase and attribution services are outside this subscription test and can issue network requests.
jest.mock(CorePackages.Workspace.Packages.PurchasePrompt, function()
	return {
		PublishAssetAnalytics = {
			Section = { BuyCreationPage = "buy_creation_page" },
			Element = { Name = "name", Description = "description" },
			sendPageLoad = jest.fn(),
			sendFieldTouched = jest.fn(),
			sendButtonClicked = jest.fn(),
		},
		windowStateChangedEvent = windowStateChangedEvent.Event,
		promptStateSetToNoneEvent = promptStateSetToNoneEvent.Event,
	}
end)

local function PublishInfoListStub()
	return nil
end

jest.mock(script.Parent.Common.PublishInfoList, function()
	return PublishInfoListStub
end)

describe("PublishAssetPromptApp Signals transitions", function()
	local PublishAssetPromptApp
	local store

	beforeAll(function()
		windowStateChangedEvent = Instance.new("BindableEvent")
		promptStateSetToNoneEvent = Instance.new("BindableEvent")
		PublishAssetPromptApp = require(script.Parent.PublishAssetPromptApp)
	end)

	afterAll(function()
		windowStateChangedEvent:Destroy()
		promptStateSetToNoneEvent:Destroy()
	end)

	beforeEach(function()
		store = GetIECPublishPromptStore(--[[scope =]] false)
		store.reset()
		store.openPublishAvatarAssetPrompt(Enum.AvatarAssetType.Hat, "hat", {})
	end)

	afterEach(function()
		rtl.cleanup()
		store.reset()
		jest.clearAllMocks()
	end)

	local function renderApp()
		local element = UnitTestHelpers.createStyleProvider({
			LocalizationProvider = React.createElement(LocalizationProvider, {
				localization = Localization.new("en-us"),
			}, {
				App = React.createElement(PublishAssetPromptApp),
			}),
		})
		return rtl.render(element)
	end

	it("removes the mounted accessory prompt when its active request closes", function()
		local result = renderApp()
		local defaultName = (Players.LocalPlayer :: Player).Name .. "'s Hat"
		expect(result.getAllByDisplayValue(defaultName)).toHaveLength(2)

		act(store.closeOpenPrompt)

		expect(result.queryAllByDisplayValue(defaultName)).toHaveLength(0)
	end)

	it("replaces the mounted accessory prompt with the next queued body prompt", function()
		store.openPublishAvatarPrompt("body", {})
		local result = renderApp()
		local playerName = (Players.LocalPlayer :: Player).Name
		expect(result.getAllByDisplayValue(playerName .. "'s Hat")).toHaveLength(2)

		act(store.closeOpenPrompt)

		expect(result.queryAllByDisplayValue(playerName .. "'s Hat")).toHaveLength(0)
		expect(result.getAllByDisplayValue(playerName .. "'s Body")).toHaveLength(2)
	end)
end)
