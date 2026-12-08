local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local it = JestGlobals.it
local expect = JestGlobals.expect
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Store = require(CorePackages.Packages.Rodux).Store

local UtilAndTab = require(script.Parent.UtilAndTab)
local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebug.VoiceDebugConsoleV2TestOverride)
local Constants = require(script.Parent.Parent.Constants)

it("should create and destroy without errors", function()
	local store = Store.new(function()
		return {
			MainView = {
				currTabIndex = 1,
			},
		}
	end)

	local element = Roact.createElement(RoactRodux.StoreProvider, {
		store = store,
	}, {
		utilAndTab = Roact.createElement(UtilAndTab, {
			tabList = {},
			windowWidth = 0,
		}),
	})

	local instance = Roact.mount(element)
	Roact.unmount(instance)
end)

local function mountSmall(hideSearch: boolean?)
	local store = Store.new(function()
		return {
			MainView = {
				currTabIndex = "Voice",
			},
		}
	end)
	local parent = Instance.new("Folder")
	local element = Roact.createElement(RoactRodux.StoreProvider, {
		store = store,
	}, {
		utilAndTab = Roact.createElement(UtilAndTab, {
			tabList = {
				Voice = {
					layoutOrder = 1,
					displayName = "Voice",
				},
			},
			windowWidth = 0,
			formFactor = Constants.FormFactor.Small,
			hideSearch = hideSearch,
		}),
	})
	local instance = Roact.mount(element, parent)
	return parent, instance
end

it("shows the search button on small form factors by default", function()
	local parent, instance = mountSmall(nil)
	expect(parent:FindFirstChild("SearchButton", true)).never.toBeNil()
	Roact.unmount(instance)
end)

it("hides the search button when hideSearch is set and Voice Debug V2 is on", function()
	local oldFlag = VoiceDebugConsoleV2TestOverride.setForTesting(true)
	local parent, instance = mountSmall(true)
	expect(parent:FindFirstChild("SearchButton", true)).toBeNil()
	Roact.unmount(instance)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldFlag)
end)

it("keeps the search button when hideSearch is set but Voice Debug V2 is off", function()
	local oldFlag = VoiceDebugConsoleV2TestOverride.setForTesting(false)
	local parent, instance = mountSmall(true)
	expect(parent:FindFirstChild("SearchButton", true)).never.toBeNil()
	Roact.unmount(instance)
	VoiceDebugConsoleV2TestOverride.setForTesting(oldFlag)
end)
