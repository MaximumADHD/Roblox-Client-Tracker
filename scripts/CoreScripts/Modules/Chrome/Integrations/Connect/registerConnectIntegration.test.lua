-- Activating the Connect icon opens AppChat. connect_unibar is the unibar chat
-- entry point, so it reports ChromeUnibar when the feature is
-- on; connect_dropdown keeps the shared ChromeDropdown fallback. Both flag states
-- are covered by the runner's flag sweep.

local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local describe = JestGlobals.describe
local it = JestGlobals.it
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach

-- SocialCommon initializes UIBlox at require time (unavailable here), so stub it to
-- the enum the integration reads. Values match the real ChatEntryPointNames.
jest.mock(CorePackages.Workspace.Packages.SocialCommon, function()
	return {
		Enums = {
			ChatEntryPointNames = {
				ChromeUnibar = "ChromeUnibar",
				ChromeDropdown = "ChromeDropdown",
			},
		},
	}
end)

local lastRegisterProps: any = nil
local fakeChromeService = {
	register = function(_self, props)
		lastRegisterProps = props
		return {
			id = props.id,
			notification = {
				clear = function() end,
				fireCount = function() end,
			},
		}
	end,
}
jest.mock(Chrome.Service, function()
	return fakeChromeService
end)

jest.mock(Chrome.ChromeShared.Service.ChromeUtils, function()
	return {
		MappedSignal = {
			new = function(_event, _getValue)
				return {
					get = function()
						return false
					end,
					connect = function()
						return { disconnect = function() end }
					end,
				}
			end,
		},
	}
end)

-- Run the dismissal action synchronously so the open path is exercised inline.
local dismissCalls = 0
jest.mock(Chrome.Integrations.ChromeIntegrationUtils, function()
	return {
		dismissRobloxMenuAndRun = function(action)
			dismissCalls += 1
			action()
		end,
	}
end)

jest.mock(Chrome.Flags.GetFStringConnectTooltipLocalStorageKey, function()
	return function()
		return "connect_tooltip_key"
	end
end)

jest.mock(Chrome.ChromeShared.Service.LocalStore, function()
	return {
		storeForLocalPlayer = function() end,
	}
end)

jest.mock(script.Parent.ConnectIcon, function()
	return function()
		return nil
	end
end)

-- Non-directional input keeps activation out of the focus-nav branch.
jest.mock(CorePackages.Workspace.Packages.Responsive, function()
	return {
		GetInputModeStore = function()
			return {
				getLastInputType = function()
					return "Touch"
				end,
			}
		end,
		Input = {
			Directional = "Directional",
		},
	}
end)

jest.mock(CorePackages.Workspace.Packages.UniversalAppPolicy, function()
	return {
		getAppFeaturePolicies = function()
			return {
				getCanSeeChatTerminology = function()
					return false
				end,
				getCanAccessParty = function()
					return true
				end,
			}
		end,
	}
end)

local appChatModalVisible = false
local setVisibleCalls: { { visible: boolean, entryPoint: string? } } = {}
jest.mock(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal, function()
	local function fakeSignal()
		return {
			Event = {
				Connect = function(_self, _callback)
					return { Disconnect = function() end }
				end,
			},
		}
	end
	return {
		getVisible = function(_self)
			return appChatModalVisible
		end,
		default = {
			currentSquadId = "",
			unreadCount = 0,
			visibilitySignal = fakeSignal(),
			currentSquadIdSignal = fakeSignal(),
			unreadCountSignal = fakeSignal(),
			setVisible = function(_self, visible, entryPoint)
				table.insert(setVisibleCalls, { visible = visible, entryPoint = entryPoint })
			end,
		},
	}
end)

local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromePackage.Enums.SideSheetOpenBehavior
local ChatEntryPointNames = require(CorePackages.Workspace.Packages.SocialCommon).Enums.ChatEntryPointNames
local FFlagAppChatDistinctUnibarEntryPoint =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagAppChatDistinctUnibarEntryPoint
local FFlagKeepSideSheetOpenBesideMenu =
	require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local IntegrationIds = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Constants.IntegrationIds
local registerConnectIntegration = require(script.Parent.registerConnectIntegration)

local function activate(id: string)
	registerConnectIntegration(id, 0)
	assert(lastRegisterProps ~= nil, "expected the integration to register with ChromeService")
	lastRegisterProps.activated()
end

describe("registerConnectIntegration entry point", function()
	beforeEach(function()
		appChatModalVisible = false
		table.clear(setVisibleCalls)
		dismissCalls = 0
		if FFlagKeepSideSheetOpenBesideMenu then
			require(CorePackages.Workspace.Packages.InExperienceSideSheet).setWindowShownBesideSideSheet(nil)
		end
	end)

	it("SHOULD open AppChat from connect_unibar with the unibar-specific entry point", function()
		activate("connect_unibar")

		expect(#setVisibleCalls).toBe(1)
		expect(setVisibleCalls[1].visible).toBe(true)
		if FFlagAppChatDistinctUnibarEntryPoint then
			expect(setVisibleCalls[1].entryPoint).toBe(ChatEntryPointNames.ChromeUnibar)
		else
			expect(setVisibleCalls[1].entryPoint).toBeNil()
		end
	end)

	if FFlagKeepSideSheetOpenBesideMenu then
		it("SHOULD replace the menu from the unibar connect icon", function()
			registerConnectIntegration("connect_unibar", 0)

			expect(lastRegisterProps.sideSheetOpenBehavior).toBe(SideSheetOpenBehavior.WindowBesideSheet)
		end)

		it("SHOULD replace the menu from the connect dropdown", function()
			registerConnectIntegration(IntegrationIds.ConnectDropdown, 0)

			expect(lastRegisterProps.sideSheetOpenBehavior).toBe(SideSheetOpenBehavior.WindowBesideSheet)
		end)
	else
		it("SHOULD omit side sheet open behavior for the unibar connect icon", function()
			registerConnectIntegration("connect_unibar", 0)

			expect(lastRegisterProps.sideSheetOpenBehavior).toBeNil()
		end)

		it("SHOULD omit side sheet open behavior for the connect dropdown", function()
			registerConnectIntegration(IntegrationIds.ConnectDropdown, 0)

			expect(lastRegisterProps.sideSheetOpenBehavior).toBeNil()
		end)
	end

	it("SHOULD open AppChat from connect_dropdown without an entry-point override", function()
		activate(IntegrationIds.ConnectDropdown)

		expect(#setVisibleCalls).toBe(1)
		expect(setVisibleCalls[1].visible).toBe(true)
		expect(setVisibleCalls[1].entryPoint).toBeNil()
		expect(dismissCalls).toBe(1)
	end)

	local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
	if InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu then
		it("SHOULD open Friends Chat beside the sheet without dismissing the menu", function()
			InExperienceSideSheet.setWindowShownBesideSideSheet(IntegrationIds.ConnectDropdown)

			activate(IntegrationIds.ConnectDropdown)

			expect(dismissCalls).toBe(0)
			expect(#setVisibleCalls).toBe(1)
			expect(setVisibleCalls[1].visible).toBe(true)
		end)

		it("SHOULD keep chat open when its row claimed the spot", function()
			appChatModalVisible = true
			InExperienceSideSheet.setWindowShownBesideSideSheet(IntegrationIds.ConnectDropdown)

			activate(IntegrationIds.ConnectDropdown)

			expect(dismissCalls).toBe(0)
			expect(#setVisibleCalls).toBe(0)
		end)
	end

	it("SHOULD hide chat that is already open when its row did not claim the spot", function()
		appChatModalVisible = true

		activate(IntegrationIds.ConnectDropdown)

		expect(#setVisibleCalls).toBe(1)
		expect(setVisibleCalls[1].visible).toBe(false)
	end)
end)
