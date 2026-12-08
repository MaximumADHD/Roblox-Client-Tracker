local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local jest = JestGlobals.jest

local TOGGLE_ROW_LABEL = "Feature.SettingsHub.Chat.TranslationToggleSetting"
local TOGGLE_ON_INDEX = 1
local TOGGLE_OFF_INDEX = 2

local rowIndexChangedHandlers: { [string]: (number) -> () } = {}
local fakeServices: { [string]: any } = {}

jest.mock(CorePackages.Workspace.Packages.RobloxTranslator, function()
	return {
		FormatByKey = function(_self, key: string)
			return key
		end,
	}
end)

jest.mock(CoreGui.RobloxGui.Modules.Settings.Utility, function()
	return {
		AddNewRow = function(_self, _menu, label: string)
			local selector = {
				IndexChanged = {
					connect = function(_signal, handler: (number) -> ())
						rowIndexChangedHandlers[label] = handler
					end,
				},
			}
			return {}, {}, selector
		end,
	}
end)

jest.mock(script.Parent.ChatTranslationOptionsServices, function()
	return fakeServices
end)

local FFlagChatTranslationReadsUserGameSettings =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagChatTranslationReadsUserGameSettings

describe("ChatTranslationOptionsWithChatLanguageSwitcherInitializer translation toggle", function()
	-- The fake TextChatService never picks up GameSettings writes, standing in for the engine's deferred mirror.
	local staleTextChatService
	local gameSettings

	beforeEach(function()
		rowIndexChangedHandlers = {}
		staleTextChatService = {
			ChatTranslationEnabled = true,
			ChatTranslationToggleEnabled = true,
		}
		gameSettings = {
			ChatTranslationEnabled = true,
			ChatTranslationToggleEnabled = true,
			ChatTranslationLocale = "en_us",
		}
		fakeServices = {
			TextChatService = staleTextChatService,
			GameSettings = gameSettings,
			HttpService = {
				RequestInternal = function()
					return {
						Start = function(_request, callback)
							callback(false, nil)
						end,
					}
				end,
			},
			Players = {
				LocalPlayer = {
					LocaleId = "en-us",
					SetChatTranslationSettingsLocaleId = function() end,
				},
			},
		}

		jest.resetModules()
		local initializeChatTranslationOptions =
			require(script.Parent.ChatTranslationOptionsWithChatLanguageSwitcherInitializer)
		initializeChatTranslationOptions({}, {}, function() end)
	end)

	afterEach(function()
		jest.resetModules()
	end)

	local function tapToggle(index: number)
		rowIndexChangedHandlers[TOGGLE_ROW_LABEL](index)
	end

	if FFlagChatTranslationReadsUserGameSettings then
		it("keeps the setting on WHEN Off then On are tapped before TextChatService catches up", function()
			tapToggle(TOGGLE_OFF_INDEX)
			tapToggle(TOGGLE_ON_INDEX)

			expect(gameSettings.ChatTranslationToggleEnabled).toBe(true)
		end)
	else
		it("compares each tap against TextChatService, so On is dropped WHEN TextChatService has not caught up", function()
			tapToggle(TOGGLE_OFF_INDEX)
			tapToggle(TOGGLE_ON_INDEX)

			expect(gameSettings.ChatTranslationToggleEnabled).toBe(false)
		end)
	end
end)
