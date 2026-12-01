local ChromeShared = script:FindFirstAncestor("ChromeShared")

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local Signals = require(CorePackages.Packages.Signals)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Rodux = require(CorePackages.Packages.Rodux)

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local ChromeService = require(ChromeShared.Service)
local Constants = require(ChromeShared.Unibar.Constants)
local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)
local ChromeUtils = require(ChromeShared.Service.ChromeUtils)
local WindowSizeSignal = require(ChromeShared.Service.WindowSizeSignal)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)

local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local WindowHost = require(script.Parent.WindowHost)

local SHOP_ID = Constants.IN_EXPERIENCE_SHOP_ID
local DRAG_PAST_THRESHOLD = 80

local container: Frame
local root: ReactRoblox.RootType
local store = Rodux.Store.new(function()
	return {
		displayOptions = {
			menuOpen = false,
			inspectMenuOpen = false,
		},
	}
end)

local function windowScreenGui(integrationId: string): ScreenGui?
	local screenGui = CoreGui:FindFirstChild("WindowHost:" .. integrationId)
	if screenGui and screenGui:IsA("ScreenGui") then
		return screenGui
	end
	return nil
end

local function windowFrame(integrationId: string): Frame
	local screenGui = windowScreenGui(integrationId)
	assert(screenGui, "Expected the window ScreenGui to mount")
	local frame = screenGui:FindFirstChild("WindowFrame")
	assert(frame and frame:IsA("Frame"), "Expected the window frame to mount")
	return frame
end

local activeInputConnection: RBXScriptConnection? = nil

local function renderWindow(
	integrationId: string,
	cachePosition: boolean?,
	windowAnchorPoint: Vector2?
): WindowSizeSignal.WindowSizeSignal
	local windowSize = WindowSizeSignal.new(400, 300)
	local integrationProps: ChromePackage.IntegrationProps = {
		id = integrationId,
		label = integrationId,
		initialAvailability = ChromeUtils.AvailabilitySignalState.Available,
		availability = ChromeUtils.AvailabilitySignal.new(ChromeUtils.AvailabilitySignalState.Available),
		components = {},
		activated = function() end,
		notification = ChromeUtils.NotifySignal.new(),
		hideNotificationCountWhileOpen = false,
		cachePosition = cachePosition or false,
		windowSize = windowSize,
		windowAnchorPoint = windowAnchorPoint,
		sideSheetPlacement = ChromePackage.Enums.SideSheetPlacement.AboveFold,
		sideSheetOpenBehavior = ChromePackage.Enums.SideSheetOpenBehavior.WindowBesideSheet,
	}
	ReactRoblox.act(function()
		root:render(React.createElement(RoactRodux.StoreProvider, {
			store = store,
		}, {
			Foundation = React.createElement(Foundation.FoundationProvider, {
				colorMode = Foundation.Enums.ColorMode.Dark,
			}, {
				WindowHost = React.createElement(WindowHost, {
					position = UDim2.fromOffset(80, 90),
					integration = {
						id = integrationId,
						component = function()
							return nil
						end,
						integration = integrationProps,
						activated = function() end,
						order = 1,
						children = {},
					},
				}),
			}),
		}))
	end)
	return windowSize
end

local function dragWindow(frame: Frame)
	local center = frame.AbsolutePosition + frame.AbsoluteSize / 2
	local screenGui = frame:FindFirstAncestorWhichIsA("ScreenGui")
	assert(screenGui, "Expected the window frame to be inside a ScreenGui")
	ReactRoblox.act(function()
		VirtualInputManager:SendMouseMoveEvent(center.X, center.Y, screenGui)
		VirtualInputManager:SendMouseButtonEvent(center.X, center.Y, 0, true, screenGui, 1)
		VirtualInputManager:SendMouseMoveEvent(
			center.X + DRAG_PAST_THRESHOLD,
			center.Y + DRAG_PAST_THRESHOLD,
			screenGui
		)
		VirtualInputManager:WaitForInputEventsProcessed()
		VirtualInputManager:SendMouseButtonEvent(
			center.X + DRAG_PAST_THRESHOLD,
			center.Y + DRAG_PAST_THRESHOLD,
			0,
			false,
			screenGui,
			1
		)
		VirtualInputManager:WaitForInputEventsProcessed()
	end)
end

describe("WindowHost dragging beside the side sheet", function()
	beforeEach(function()
		if FFlagKeepSideSheetOpenBesideMenu then
			InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
		end
		InExperienceSideSheet.toggleSideSheet(false)

		container = Instance.new("Frame")
		container.Parent = CoreGui
		root = ReactRoblox.createRoot(container)
	end)

	afterEach(function()
		if activeInputConnection then
			activeInputConnection:Disconnect()
			activeInputConnection = nil
		end
		if root then
			ReactRoblox.act(function()
				root:unmount()
			end)
		end
		if container then
			container:Destroy()
		end
		local screenGui = windowScreenGui(SHOP_ID)
		if screenGui then
			screenGui:Destroy()
		end
		ChromeService:gesture(SHOP_ID, nil)
		jest.restoreAllMocks()
		if FFlagKeepSideSheetOpenBesideMenu then
			InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
		end
		InExperienceSideSheet.toggleSideSheet(false)
		InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseMenuShownBesideSideSheet(function() end)
		InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseWindowShownBesideSideSheet(
			function() end
		)
	end)

	it("SHOULD move a window that is not held beside the side sheet", function()
		renderWindow(SHOP_ID)
		local frame = windowFrame(SHOP_ID)
		expect(frame.AbsoluteSize.X).toBeGreaterThan(0)
		local positionBeforeDrag = frame.Position

		dragWindow(frame)

		expect(frame.Position).never.toEqual(positionBeforeDrag)
	end)

	if FFlagKeepSideSheetOpenBesideMenu then
		it("SHOULD keep Shop fixed when a drag starts beside the side sheet", function()
			InExperienceSideSheet.toggleSideSheet(true)
			expect(InExperienceSideSheet.getHasRoomForPeoplePage()).toBe(true)

			renderWindow(SHOP_ID)
			local frame = windowFrame(SHOP_ID)
			local area = InExperienceSideSheet.getBesideSideSheetWindowArea()
			assert(area, "Expected a rectangle beside the side sheet")
			expect(frame.Position).toEqual(UDim2.fromOffset(area.position.X, area.position.Y))

			dragWindow(frame)

			expect(frame.Position).toEqual(UDim2.fromOffset(area.position.X, area.position.Y))
		end)

		it(
			"SHOULD replace the menu and any companion window when Shop opens beside the sheet without a claim",
			function()
				local closeMenu = jest.fn()
				local closeWindow = jest.fn()
				InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseMenuShownBesideSideSheet(
					closeMenu
				)
				InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseWindowShownBesideSideSheet(
					closeWindow
				)
				InExperienceSideSheet.toggleSideSheet(true)

				renderWindow(SHOP_ID)

				expect(InExperienceSideSheet.getWindowShownBesideSideSheet(false)).toBe(SHOP_ID)
				expect(closeWindow).toHaveBeenCalledTimes(1)
				expect(closeMenu).toHaveBeenCalledTimes(1)
			end
		)

		it("SHOULD not dismiss the menu a second time when Shop already holds the claim", function()
			local closeMenu = jest.fn()
			local closeWindow = jest.fn()
			InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseMenuShownBesideSideSheet(closeMenu)
			InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseWindowShownBesideSideSheet(
				closeWindow
			)
			InExperienceSideSheet.toggleSideSheet(true)
			InExperienceSideSheet.setWindowShownBesideSideSheet(SHOP_ID)

			renderWindow(SHOP_ID)

			expect(InExperienceSideSheet.getWindowShownBesideSideSheet(false)).toBe(SHOP_ID)
			expect(closeWindow).never.toHaveBeenCalled()
			expect(closeMenu).never.toHaveBeenCalled()
		end)

		it("SHOULD reposition a companion window when the beside-the-sheet area shifts", function()
			local getArea, setArea = Signals.createSignal({
				position = Vector2.new(340, 20),
				size = Vector2.new(600, 500),
			})
			local function mockGetBesideSideSheetWindowArea(
				scope: (Signals.scope | false)?
			): typeof(InExperienceSideSheet.getBesideSideSheetWindowArea())
				return getArea(scope or false)
			end
			jest.spyOn(InExperienceSideSheet, "getBesideSideSheetWindowArea")
				.mockImplementation(mockGetBesideSideSheetWindowArea)
			InExperienceSideSheet.toggleSideSheet(true)

			renderWindow(SHOP_ID)
			local frame = windowFrame(SHOP_ID)
			expect(frame.Position).toEqual(UDim2.fromOffset(340, 20))

			ReactRoblox.act(function()
				setArea({
					position = Vector2.new(400, 20),
					size = Vector2.new(600, 500),
				})
			end)

			expect(frame.Position).toEqual(UDim2.fromOffset(400, 20))
		end)

		it("SHOULD cache the new position after dragging once the window leaves the side sheet", function()
			local getHasRoom, setHasRoom = Signals.createSignal(true)
			local actualGetBesideSideSheetWindowArea = InExperienceSideSheet.getBesideSideSheetWindowArea
			local function mockGetHasRoomForPeoplePage(scope: (Signals.scope | false)?)
				return getHasRoom(scope or false)
			end
			local function mockGetBesideSideSheetWindowArea(
				scope: (Signals.scope | false)?
			): typeof(actualGetBesideSideSheetWindowArea())
				local area = actualGetBesideSideSheetWindowArea(scope)
				if not getHasRoom(scope or false) then
					return nil
				end
				return area
			end
			jest.spyOn(InExperienceSideSheet, "getHasRoomForPeoplePage").mockImplementation(mockGetHasRoomForPeoplePage)
			jest.spyOn(InExperienceSideSheet, "getBesideSideSheetWindowArea")
				.mockImplementation(mockGetBesideSideSheetWindowArea)

			ChromeService:updateWindowPosition(SHOP_ID, UDim2.fromOffset(80, 90))
			InExperienceSideSheet.toggleSideSheet(true)

			renderWindow(SHOP_ID, true)
			local frame = windowFrame(SHOP_ID)

			ReactRoblox.act(function()
				setHasRoom(false)
				InExperienceSideSheet.toggleSideSheet(false)
			end)

			dragWindow(frame)

			expect(ChromeService:windowPosition(SHOP_ID)).toEqual(frame.Position)
		end)

		it(
			"SHOULD leave the claim for the side sheet to clear when the screen loses room with the sheet open",
			function()
				local getHasRoom, setHasRoom = Signals.createSignal(true)
				local function mockGetHasRoomForPeoplePage(scope: (Signals.scope | false)?)
					return getHasRoom(scope or false)
				end
				jest.spyOn(InExperienceSideSheet, "getHasRoomForPeoplePage")
					.mockImplementation(mockGetHasRoomForPeoplePage)
				InExperienceSideSheet.toggleSideSheet(true)

				renderWindow(SHOP_ID)
				expect(InExperienceSideSheet.getWindowShownBesideSideSheet(false)).toBe(SHOP_ID)

				ReactRoblox.act(function()
					setHasRoom(false)
				end)

				expect(InExperienceSideSheet.getWindowShownBesideSideSheet(false)).toBe(SHOP_ID)
			end
		)

		it("SHOULD disconnect an inherited icon drag listener when refusing handoff beside the sheet", function()
			if not ChromeService:integrations()[SHOP_ID] then
				ChromeService:register({
					id = SHOP_ID,
					label = "Feature.Avatar.Action.Shop",
					initialAvailability = ChromeService.AvailabilitySignal.Available,
				})
			end
			local onIconInputChanged = jest.fn()
			local iconConnection = UserInputService.InputChanged:Connect(function(...)
				onIconInputChanged(...)
			end)
			activeInputConnection = iconConnection
			local handoffRef: { current: RBXScriptConnection? } = {
				current = iconConnection,
			}
			ChromeService:gesture(SHOP_ID, handoffRef, nil)
			InExperienceSideSheet.toggleSideSheet(true)

			renderWindow(SHOP_ID)
			local screenGui = windowScreenGui(SHOP_ID)
			assert(screenGui, "Expected the window ScreenGui to mount")
			onIconInputChanged.mockClear()

			ReactRoblox.act(function()
				VirtualInputManager:SendMouseMoveEvent(200, 200, screenGui)
				VirtualInputManager:WaitForInputEventsProcessed()
			end)

			expect(iconConnection.Connected).toBe(false)
			expect(handoffRef.current).toBeNil()
			expect((ChromeService:dragConnection(SHOP_ID) :: any).connection).toBeNil()
			expect(onIconInputChanged).never.toHaveBeenCalled()
		end)

		it("SHOULD end an inherited icon drag on release after the window resizes", function()
			if not ChromeService:integrations()[SHOP_ID] then
				ChromeService:register({
					id = SHOP_ID,
					label = "Feature.Avatar.Action.Shop",
					initialAvailability = ChromeService.AvailabilitySignal.Available,
				})
			end
			-- The press lands on the Unibar icon before the window exists.
			ReactRoblox.act(function()
				VirtualInputManager:SendMouseMoveEvent(10, 10, nil :: never)
				VirtualInputManager:SendMouseButtonEvent(10, 10, 0, true, nil :: never, 1)
				VirtualInputManager:WaitForInputEventsProcessed()
			end)
			local handoffRef: { current: RBXScriptConnection? } = { current = nil }
			ChromeService:gesture(SHOP_ID, handoffRef, nil)

			-- Centering the frame on the pointer keeps it under the release.
			local windowSize = renderWindow(SHOP_ID, false, Vector2.new(0.5, 0.5))
			local dragListener = handoffRef.current
			assert(dragListener, "Expected the window to take over the icon drag")
			activeInputConnection = dragListener

			ReactRoblox.act(function()
				windowSize:requestSize(420, 260, true)
			end)

			local screenGui = windowScreenGui(SHOP_ID)
			assert(screenGui, "Expected the window ScreenGui to mount")
			ReactRoblox.act(function()
				VirtualInputManager:SendMouseMoveEvent(300, 250, screenGui)
				VirtualInputManager:WaitForInputEventsProcessed()
				VirtualInputManager:SendMouseButtonEvent(300, 250, 0, false, screenGui, 1)
				VirtualInputManager:WaitForInputEventsProcessed()
			end)

			expect(dragListener.Connected).toBe(false)
			expect(handoffRef.current).toBeNil()
			expect((ChromeService:dragConnection(SHOP_ID) :: any).connection).toBeNil()
		end)
	end
end)
