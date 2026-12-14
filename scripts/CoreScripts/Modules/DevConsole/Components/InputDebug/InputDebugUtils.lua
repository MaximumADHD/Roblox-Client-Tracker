--!strict
-- Grouping and display helpers for Input Debugger Dev Console tabs.
-- Categories match C++ InputDebugGUI::doEnumerationTab HID usage rules.

local HID_PAGE_GENERIC_DESKTOP = 1
local HID_USAGE_POINTER = 1
local HID_USAGE_MOUSE = 2
local HID_USAGE_JOYSTICK = 4
local HID_USAGE_GAMEPAD = 5
local HID_USAGE_KEYBOARD = 6
local HID_USAGE_KEYPAD = 7

local MOUSE_BUTTON_NAMES = { "left", "right", "middle" }
local GAMEPAD_BUTTON_NAMES = {
	"A",
	"B",
	"X",
	"Y",
	"Back",
	"Guide",
	"Start",
	"L3",
	"R3",
	"LB",
	"RB",
	"Up",
	"Down",
	"Left",
	"Right",
	"Misc",
}

export type DeviceCategory = "keyboards" | "mice" | "gamepads" | "other"

export type InputDebugDevice = {
	product: string?,
	manufacturer: string?,
	transport: string?,
	vendorId: number?,
	productId: number?,
	usagePage: number?,
	usage: number?,
	registryEntryId: number?,
}

export type InputDebugSource = {
	deviceName: string?,
	registryEntryId: number?,
}

export type InputDebugKeyState = {
	keyName: string?,
	hidUsage: number?,
	pressCount: number?,
	sources: { InputDebugSource }?,
}

export type InputDebugMouseState = {
	deltaX: number?,
	deltaY: number?,
	scrollDeltaX: number?,
	scrollDeltaY: number?,
	buttons: { boolean }?,
	source: InputDebugSource?,
}

export type InputDebugGamepadState = {
	leftX: number?,
	leftY: number?,
	rightX: number?,
	rightY: number?,
	triggerLeft: number?,
	triggerRight: number?,
	vendorId: number?,
	productId: number?,
	buttons: { boolean }?,
	source: InputDebugSource?,
}

-- What InputDebugService:GetDeviceStates returns.
export type InputDebugStates = {
	Keyboard: { InputDebugKeyState },
	Mouse: { InputDebugMouseState },
	Gamepad: { InputDebugGamepadState },
}

export type GroupedDevices = {
	keyboards: { InputDebugDevice },
	mice: { InputDebugDevice },
	gamepads: { InputDebugDevice },
	other: { InputDebugDevice },
}

export type EnumerationSection = {
	title: string,
	emptyText: string,
	showUsage: boolean,
	devices: { InputDebugDevice },
	headers: { string },
	rows: { { string } },
}

export type EnumerationDisplay = {
	header: string,
	sections: { EnumerationSection },
}

export type InspectionDisplay = {
	keysPressed: string,
	keyEmptyText: string,
	keyHeaders: { string },
	keyRows: { { string } },
	miceEmptyText: string,
	mouseHeaders: { string },
	mouseRows: { { string } },
	gamepadsEmptyText: string,
	gamepadHeaders: { string },
	gamepadRows: { { string } },
}

local InputDebugUtils = {}

function InputDebugUtils.classifyDevice(device: InputDebugDevice): DeviceCategory
	local usagePage = device.usagePage
	local usage = device.usage
	if usagePage == HID_PAGE_GENERIC_DESKTOP then
		if usage == HID_USAGE_KEYBOARD or usage == HID_USAGE_KEYPAD then
			return "keyboards"
		elseif usage == HID_USAGE_POINTER or usage == HID_USAGE_MOUSE then
			return "mice"
		elseif usage == HID_USAGE_JOYSTICK or usage == HID_USAGE_GAMEPAD then
			return "gamepads"
		end
	end
	return "other"
end

function InputDebugUtils.groupDevices(devices: { InputDebugDevice }): GroupedDevices
	local grouped: GroupedDevices = {
		keyboards = {},
		mice = {},
		gamepads = {},
		other = {},
	}
	for _, device in ipairs(devices) do
		local buckets = grouped :: { [DeviceCategory]: { InputDebugDevice } }
		table.insert(buckets[InputDebugUtils.classifyDevice(device)], device)
	end
	return grouped
end

function InputDebugUtils.formatHex16(id: number?): string
	return string.format("0x%04X", id or 0)
end

function InputDebugUtils.formatHidUsage(usage: number?): string
	local value = usage or 0
	return string.format("0x%02X (%d)", value, value)
end

function InputDebugUtils.formatDeviceName(source: InputDebugSource?): string
	if source and source.deviceName and source.deviceName ~= "" then
		return source.deviceName
	end
	return "Unknown"
end

function InputDebugUtils.formatSources(sources: { InputDebugSource }?): string
	if type(sources) ~= "table" or #sources == 0 then
		return "Unknown"
	end
	local names = {}
	for _, source in ipairs(sources) do
		table.insert(names, InputDebugUtils.formatDeviceName(source))
	end
	return table.concat(names, ", ")
end

local function formatButtons(buttons: { boolean }?, names: { string }): string
	if type(buttons) ~= "table" then
		return ""
	end
	local parts = {}
	for index, pressed in ipairs(buttons) do
		local name = names[index] or tostring(index)
		if pressed then
			table.insert(parts, string.format("[%s]", name))
		else
			table.insert(parts, name)
		end
	end
	return table.concat(parts, " ")
end

function InputDebugUtils.formatMouseButtons(buttons: { boolean }?): string
	return formatButtons(buttons, MOUSE_BUTTON_NAMES)
end

function InputDebugUtils.formatGamepadButtons(buttons: { boolean }?): string
	return formatButtons(buttons, GAMEPAD_BUTTON_NAMES)
end

local function formatDeviceCells(device: InputDebugDevice, showUsage: boolean): { string }
	local cells = {
		device.product or "",
		device.manufacturer or "",
		InputDebugUtils.formatHex16(device.vendorId),
		InputDebugUtils.formatHex16(device.productId),
	}
	if showUsage then
		table.insert(cells, tostring(device.usagePage or 0))
		table.insert(cells, tostring(device.usage or 0))
	end
	return cells
end

local DEVICE_HEADERS = { "Product", "Manufacturer", "Vendor ID", "Product ID" }
local OTHER_DEVICE_HEADERS = { "Product", "Manufacturer", "Vendor ID", "Product ID", "Usage Page", "Usage" }
local KEY_HEADERS = { "Key Name", "HID Usage", "Press Count", "Source Device(s)" }
local MOUSE_HEADERS = { "Device", "Delta", "Scroll", "Buttons" }
local GAMEPAD_HEADERS = { "Device", "Vendor ID", "Product ID", "Left Stick", "Right Stick", "Triggers", "Buttons" }

local function mapDeviceRows(devices: { InputDebugDevice }, showUsage: boolean): { { string } }
	local rows = {}
	for _, device in ipairs(devices) do
		table.insert(rows, formatDeviceCells(device, showUsage))
	end
	return rows
end

function InputDebugUtils.buildEnumerationDisplay(devices: { InputDebugDevice }): EnumerationDisplay
	local grouped = InputDebugUtils.groupDevices(devices)
	local function section(title: string, categoryDevices: { InputDebugDevice }, showUsage: boolean): EnumerationSection
		return {
			title = title,
			emptyText = "None",
			showUsage = showUsage,
			devices = categoryDevices,
			headers = if showUsage then OTHER_DEVICE_HEADERS else DEVICE_HEADERS,
			rows = mapDeviceRows(categoryDevices, showUsage),
		}
	end
	return {
		header = string.format("Connected HID Devices: %d", #devices),
		sections = {
			section("Keyboards", grouped.keyboards, false),
			section("Mice", grouped.mice, false),
			section("Gamepads", grouped.gamepads, false),
			section("Other Devices", grouped.other, true),
		},
	}
end

function InputDebugUtils.buildInspectionDisplay(
	keys: { InputDebugKeyState },
	mice: { InputDebugMouseState },
	gamepads: { InputDebugGamepadState }
): InspectionDisplay
	local keyRows = {}
	for _, key in ipairs(keys) do
		table.insert(keyRows, {
			key.keyName or "Unknown",
			InputDebugUtils.formatHidUsage(key.hidUsage),
			tostring(key.pressCount or 0),
			InputDebugUtils.formatSources(key.sources),
		})
	end

	local mouseRows = {}
	for _, mouse in ipairs(mice) do
		table.insert(mouseRows, {
			InputDebugUtils.formatDeviceName(mouse.source),
			string.format("(%d, %d)", mouse.deltaX or 0, mouse.deltaY or 0),
			string.format("(%d, %d)", mouse.scrollDeltaX or 0, mouse.scrollDeltaY or 0),
			InputDebugUtils.formatMouseButtons(mouse.buttons),
		})
	end

	local gamepadRows = {}
	for _, gamepad in ipairs(gamepads) do
		table.insert(gamepadRows, {
			InputDebugUtils.formatDeviceName(gamepad.source),
			InputDebugUtils.formatHex16(gamepad.vendorId),
			InputDebugUtils.formatHex16(gamepad.productId),
			string.format("(%d, %d)", gamepad.leftX or 0, gamepad.leftY or 0),
			string.format("(%d, %d)", gamepad.rightX or 0, gamepad.rightY or 0),
			string.format("L=%d  R=%d", gamepad.triggerLeft or 0, gamepad.triggerRight or 0),
			InputDebugUtils.formatGamepadButtons(gamepad.buttons),
		})
	end

	return {
		keysPressed = string.format("Keys pressed: %d", #keys),
		keyEmptyText = "No keys pressed",
		keyHeaders = KEY_HEADERS,
		keyRows = keyRows,
		miceEmptyText = "No mouse activity",
		mouseHeaders = MOUSE_HEADERS,
		mouseRows = mouseRows,
		gamepadsEmptyText = "No gamepads connected",
		gamepadHeaders = GAMEPAD_HEADERS,
		gamepadRows = gamepadRows,
	}
end

-- Structural equality of HID snapshots, so a poll that changed nothing does not re-render the view.
function InputDebugUtils.deepEqual(a: unknown, b: unknown): boolean
	if a == b then
		return true
	end
	if type(a) ~= "table" or type(b) ~= "table" then
		return false
	end
	local tableA = a :: { [unknown]: unknown }
	local tableB = b :: { [unknown]: unknown }
	for key, value in pairs(tableA) do
		if not InputDebugUtils.deepEqual(value, tableB[key]) then
			return false
		end
	end
	for key in pairs(tableB) do
		if tableA[key] == nil then
			return false
		end
	end
	return true
end

return InputDebugUtils
