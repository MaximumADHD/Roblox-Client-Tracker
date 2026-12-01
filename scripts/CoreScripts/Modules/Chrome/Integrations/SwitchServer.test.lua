local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetPlacement = ChromePackage.Enums.SideSheetPlacement
local Signals = require(CorePackages.Packages.Signals)
local UIBlox = require(CorePackages.Packages.UIBlox)
local FFlagShowSwitchServerButton = require(CorePackages.Workspace.Packages.SharedFlags).FFlagShowSwitchServerButton

local UNAVAILABLE = 0

local mockIsPioneerLaunch = false
local setShouldEnableSwitchServer: (boolean) -> ()
local setIsConfirmationOpen: (boolean) -> ()
local setConfirmationOpenSpy = jest.fn()
local availableMock = jest.fn()
local unavailableMock = jest.fn()
local lastRegisterProps: ChromePackage.IntegrationRegisterProps? = nil
local effectDisposers: { () -> () } = {}

jest.mock(CorePackages.Packages.Signals, function()
	return Signals
end)

jest.mock(CorePackages.Packages.UIBlox, function()
	return UIBlox
end)

jest.mock(Chrome.Service, function()
	return {
		AvailabilitySignal = {
			Unavailable = UNAVAILABLE,
		},
		register = function(_self, props: ChromePackage.IntegrationRegisterProps)
			lastRegisterProps = props
			return {
				id = props.id,
				availability = {
					available = availableMock,
					unavailable = unavailableMock,
				},
			}
		end,
	}
end)

jest.mock(Chrome.Integrations.CommonIcon, function()
	return function()
		return nil
	end
end)

jest.mock(CorePackages.Workspace.Packages.PioneerUtils, function()
	return {
		isPioneerLaunch = function()
			return mockIsPioneerLaunch
		end,
	}
end)

jest.mock(CorePackages.Workspace.Packages.SwitchServer, function()
	local shouldEnable, setShouldEnable = Signals.createSignal(false :: boolean)
	local isConfirmationOpen, setConfirmationOpen = Signals.createSignal(false :: boolean)
	setShouldEnableSwitchServer = setShouldEnable
	setIsConfirmationOpen = setConfirmationOpen

	return {
		Constants = {
			BUTTON = {
				LABEL = "CoreScripts.InGameMenu.PeoplePage.SwitchServer",
			},
		},
		GetSwitchServerStore = function()
			return {
				shouldEnableSwitchServer = shouldEnable,
				isConfirmationOpen = isConfirmationOpen,
				setConfirmationOpen = setConfirmationOpenSpy,
			}
		end,
	}
end)

jest.mock(CorePackages.Workspace.Packages.SignalsUtils, function()
	return {
		createDetachedEffect = function(effect)
			local dispose = Signals.createEffect(function(scope)
				effect(scope, function() end)
			end)
			table.insert(effectDisposers, dispose)
		end,
	}
end)

local function loadIntegration(isPioneer: boolean): ChromePackage.IntegrationRegisterProps
	mockIsPioneerLaunch = isPioneer
	lastRegisterProps = nil
	jest.resetModules()
	require(script.Parent.SwitchServer)
	return assert(lastRegisterProps, "SwitchServer should register an integration")
end

describe("SwitchServer integration", function()
	beforeEach(function()
		mockIsPioneerLaunch = false
		availableMock:mockClear()
		unavailableMock:mockClear()
		setConfirmationOpenSpy:mockClear()
	end)

	afterEach(function()
		for _, dispose in effectDisposers do
			dispose()
		end
		table.clear(effectDisposers)
		if setShouldEnableSwitchServer then
			setShouldEnableSwitchServer(false)
		end
		if setIsConfirmationOpen then
			setIsConfirmationOpen(false)
		end
	end)

	it("SHOULD place SwitchServer as a session action on Pioneer instead of the side sheet list", function()
		local props = loadIntegration(true)

		expect(props.sideSheetPlacement).toBe(SideSheetPlacement.SessionAction)
	end)

	if FFlagShowSwitchServerButton then
		it("SHOULD place SwitchServer as a session action outside Pioneer instead of the side sheet list", function()
			local props = loadIntegration(false)

			expect(props.sideSheetPlacement).toBe(SideSheetPlacement.SessionAction)
		end)

		it("SHOULD mark SwitchServer available when FFlagShowSwitchServerButton is enabled", function()
			loadIntegration(false)

			expect(availableMock).toHaveBeenCalledTimes(1)
			expect(unavailableMock).never.toHaveBeenCalled()
		end)
	else
		it(
			"SHOULD keep SwitchServer below the fold outside Pioneer when FFlagShowSwitchServerButton is disabled",
			function()
				local props = loadIntegration(false)

				expect(props.sideSheetPlacement).toBe(SideSheetPlacement.BelowFold)
			end
		)

		it("SHOULD keep SwitchServer unavailable outside Pioneer until switching servers is enabled", function()
			loadIntegration(false)

			expect(unavailableMock).toHaveBeenCalledTimes(1)
			expect(availableMock).never.toHaveBeenCalled()

			setShouldEnableSwitchServer(true)

			expect(availableMock).toHaveBeenCalledTimes(1)
		end)
	end

	it("SHOULD open the confirmation modal when activated", function()
		local props = loadIntegration(true)

		assert(props.activated)({} :: ChromePackage.IntegrationProps)

		expect(setConfirmationOpenSpy).toHaveBeenCalledWith(true)
	end)
end)
