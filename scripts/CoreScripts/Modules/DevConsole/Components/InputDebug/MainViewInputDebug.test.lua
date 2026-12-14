local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local ReactTestingLibrary = require(CorePackages.Packages.Dev.ReactTestingLibrary)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Store = require(CorePackages.Packages.Rodux).Store

local afterEach = JestGlobals.afterEach
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local act = ReactRoblox.act
local cleanup = ReactTestingLibrary.cleanup
local fireEvent = ReactTestingLibrary.fireEvent
local render = ReactTestingLibrary.render

-- The real module looks up InputDebugService when required, which test engines may not have.
jest.mock(script.Parent.InputDebugApi, function()
	return {}
end)

local MainViewInputDebug = require(script.Parent.MainViewInputDebug)

local INSPECTION_SEGMENT = "InputDebugSubtabs--segment-Inspection"

-- A plain listener list rather than a BindableEvent: deferred signal behavior would run a BindableEvent's
-- handlers after act() returns.
local function mockRunService()
	local listeners = {}
	return {
		Heartbeat = {
			Connect = function(_, callback)
				table.insert(listeners, callback)
				return {
					Disconnect = function()
						local index = table.find(listeners, callback)
						if index then
							table.remove(listeners, index)
						end
					end,
				}
			end,
		},
		_listeners = listeners,
	}
end

local function heartbeat(runService, deltaTime: number?)
	act(function()
		for _, callback in runService._listeners do
			callback(deltaTime or 1 / 60)
		end
	end)
end

local function mockApi(overrides: { [string]: any }?): any
	local api = {
		setMonitoringEnabled = function() end,
		getDevices = function()
			return {}
		end,
		getStates = function()
			return { Keyboard = {}, Mouse = {}, Gamepad = {} }
		end,
	}
	if overrides then
		for key, value in pairs(overrides) do
			api[key] = value
		end
	end
	return api
end

local function renderView(api: any, runService: any?)
	local store = Store.new(function()
		return { MainView = { currTabIndex = 0 } }
	end)
	return render(React.createElement(RoactRodux.StoreProvider, { store = store }, {
		View = React.createElement(MainViewInputDebug, {
			size = UDim2.new(0, 800, 0, 600),
			tabList = {},
			inputDebugApi = api,
			runService = runService or mockRunService(),
		}),
	}))
end

afterEach(cleanup)

it("enables HID monitoring while mounted and disables it on unmount", function()
	local monitoring = {}
	local result = renderView(mockApi({
		setMonitoringEnabled = function(enabled)
			table.insert(monitoring, enabled)
		end,
	}))

	expect(monitoring).toEqual({ true })

	result.unmount()

	expect(monitoring).toEqual({ true, false })
end)

it("offers only the Enumeration and Inspection subtabs", function()
	local result = renderView(mockApi())

	expect(result.getByText("Enumeration")).never.toBeNil()
	expect(result.getByText("Inspection")).never.toBeNil()
	expect(result.queryByText("Event Log")).toBeNil()
end)

it("renders enumeration column headers and the product cell from the device list", function()
	local result = renderView(mockApi({
		getDevices = function()
			return {
				{
					product = "Apple Keyboard",
					manufacturer = "Apple",
					vendorId = 0x05AC,
					productId = 0x0256,
					usagePage = 1,
					usage = 6,
				},
			}
		end,
	}))

	expect(result.getByText("Connected HID Devices: 1")).never.toBeNil()
	expect(result.getByText("Keyboards (1)")).never.toBeNil()
	expect(#result.getAllByText("Vendor ID") > 0).toBe(true)
	expect(result.getByText("Apple Keyboard")).never.toBeNil()
	expect(result.getByText("0x05AC")).never.toBeNil()
end)

it("refreshes the device list once the poll interval has elapsed", function()
	local devices = {}
	local runService = mockRunService()
	local result = renderView(
		mockApi({
			getDevices = function()
				return devices
			end,
		}),
		runService
	)

	expect(result.getByText("Connected HID Devices: 0")).never.toBeNil()

	devices = { { product = "Pad", manufacturer = "Acme", vendorId = 1, productId = 2, usagePage = 1, usage = 5 } }
	heartbeat(runService)

	expect(result.queryByText("Pad")).toBeNil()

	heartbeat(runService, 0.5)

	expect(result.getByText("Gamepads (1)")).never.toBeNil()
	expect(result.getByText("Pad")).never.toBeNil()
end)

it("switches to inspection and renders key-table headers and cells from GetDeviceStates", function()
	local result = renderView(mockApi({
		getStates = function()
			return {
				Keyboard = {
					{
						keyName = "A",
						hidUsage = 4,
						pressCount = 1,
						sources = { { deviceName = "Board A" } },
					},
				},
				Mouse = {},
				Gamepad = {},
			}
		end,
	}))

	fireEvent.click(result.getByTestId(INSPECTION_SEGMENT))

	expect(result.getByText("Key Name")).never.toBeNil()
	expect(result.getByText("Keys pressed: 1")).never.toBeNil()
	expect(result.getByText("0x04 (4)")).never.toBeNil()
	expect(result.getByText("Board A")).never.toBeNil()
end)

it("keeps inspection gamepad cells live on Heartbeat after switching views", function()
	local leftX = 0
	local runService = mockRunService()
	local result = renderView(
		mockApi({
			getStates = function()
				return {
					Keyboard = {},
					Mouse = {},
					Gamepad = {
						{
							leftX = leftX,
							leftY = 0,
							rightX = 0,
							rightY = 0,
							triggerLeft = 0,
							triggerRight = 0,
							vendorId = 0x045E,
							productId = 0x028E,
							buttons = { false },
							source = { deviceName = "Xbox Pad" },
						},
					},
				}
			end,
		}),
		runService
	)

	fireEvent.click(result.getByTestId(INSPECTION_SEGMENT))
	leftX = 42
	heartbeat(runService)

	expect(result.getByText("(42, 0)")).never.toBeNil()
end)

it("auto-sizes inspection gamepad rows to fit a full 16-button snapshot", function()
	local buttons = {}
	for index = 1, 16 do
		buttons[index] = index == 1 or index == 12
	end
	local result = renderView(mockApi({
		getStates = function()
			return {
				Keyboard = {},
				Mouse = {},
				Gamepad = {
					{
						leftX = 0,
						leftY = 0,
						rightX = 0,
						rightY = 0,
						triggerLeft = 0,
						triggerRight = 0,
						vendorId = 0x045E,
						productId = 0x028E,
						buttons = buttons,
						source = { deviceName = "Xbox Pad" },
					},
				},
			}
		end,
	}))

	fireEvent.click(result.getByTestId(INSPECTION_SEGMENT))

	local buttonsCell = result.getByText("[A] B X Y Back Guide Start L3 R3 LB RB [Up] Down Left Right Misc")
	assert(buttonsCell:IsA("GuiObject"), "expected buttons cell to be a GuiObject")
	expect(buttonsCell.AutomaticSize).toBe(Enum.AutomaticSize.Y)
	local row = buttonsCell.Parent
	assert(row and row:IsA("GuiObject"), "expected buttons cell parent row to be a GuiObject")
	expect(row.AutomaticSize).toBe(Enum.AutomaticSize.Y)
end)

it("polls only the selected subtab's data", function()
	local deviceCalls = 0
	local stateCalls = 0
	local runService = mockRunService()
	local result = renderView(
		mockApi({
			getDevices = function()
				deviceCalls += 1
				return {}
			end,
			getStates = function()
				stateCalls += 1
				return { Keyboard = {}, Mouse = {}, Gamepad = {} }
			end,
		}),
		runService
	)

	heartbeat(runService)
	expect(stateCalls).toBe(0)

	fireEvent.click(result.getByTestId(INSPECTION_SEGMENT))
	local devicesAtSwitch = deviceCalls
	heartbeat(runService)
	expect(deviceCalls).toBe(devicesAtSwitch)
	expect(stateCalls > 0).toBe(true)
end)

it("stops polling on Heartbeat after unmount", function()
	local runService = mockRunService()
	local result = renderView(mockApi(), runService)

	expect(#runService._listeners).toBe(1)

	result.unmount()

	expect(#runService._listeners).toBe(0)
end)
