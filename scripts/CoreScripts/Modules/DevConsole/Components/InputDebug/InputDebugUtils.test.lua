local CorePackages = game:GetService("CorePackages")
local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it

local InputDebugUtils = require(script.Parent.InputDebugUtils)

local function device(overrides: InputDebugUtils.InputDebugDevice?): InputDebugUtils.InputDebugDevice
	local result: InputDebugUtils.InputDebugDevice = {
		product = "Device",
		manufacturer = "Maker",
		vendorId = 0x05AC,
		productId = 0x0256,
		usagePage = 1,
		usage = 6,
	}
	if overrides then
		for key, value in pairs(overrides :: { [string]: any }) do
			(result :: any)[key] = value
		end
	end
	return result
end

describe("classifyDevice", function()
	local cases: { { name: string, overrides: InputDebugUtils.InputDebugDevice, expected: string } } = {
		{ name = "generic-desktop keyboard usage", overrides = { usage = 6 }, expected = "keyboards" },
		{ name = "generic-desktop keypad usage", overrides = { usage = 7 }, expected = "keyboards" },
		{ name = "generic-desktop pointer usage", overrides = { usage = 1 }, expected = "mice" },
		{ name = "generic-desktop mouse usage", overrides = { usage = 2 }, expected = "mice" },
		{ name = "generic-desktop joystick usage", overrides = { usage = 4 }, expected = "gamepads" },
		{ name = "generic-desktop gamepad usage", overrides = { usage = 5 }, expected = "gamepads" },
		{ name = "unknown generic-desktop usage", overrides = { usage = 3 }, expected = "other" },
		{ name = "non-generic-desktop devices", overrides = { usagePage = 7, usage = 6 }, expected = "other" },
	}
	for _, case in cases do
		it(`classifies {case.name} as {case.expected}`, function()
			expect(InputDebugUtils.classifyDevice(device(case.overrides))).toBe(case.expected)
		end)
	end
end)

describe("groupDevices", function()
	it("returns empty buckets for an empty device list", function()
		expect(InputDebugUtils.groupDevices({})).toEqual({ keyboards = {}, mice = {}, gamepads = {}, other = {} })
	end)

	it("preserves encounter order inside each HID category", function()
		local grouped = InputDebugUtils.groupDevices({
			device({ product = "K1", usage = 6 }),
			device({ product = "M1", usage = 2 }),
			device({ product = "K2", usage = 7 }),
		})

		expect(#grouped.keyboards).toBe(2)
		expect(grouped.keyboards[1].product).toBe("K1")
		expect(grouped.keyboards[2].product).toBe("K2")
		expect(#grouped.mice).toBe(1)
		expect(grouped.mice[1].product).toBe("M1")
	end)
end)

describe("format helpers", function()
	local cases = {
		{ "a 16-bit id as a 4-digit hex string", InputDebugUtils.formatHex16(0x05AC), "0x05AC" },
		{ "a missing 16-bit id as zero", InputDebugUtils.formatHex16(nil), "0x0000" },
		{ "a HID usage as hex and decimal", InputDebugUtils.formatHidUsage(4), "0x04 (4)" },
		{ "an empty source device name as Unknown", InputDebugUtils.formatDeviceName({ deviceName = "" }), "Unknown" },
		{ "a missing source as Unknown", InputDebugUtils.formatDeviceName(nil), "Unknown" },
		{
			"the source device name when present",
			InputDebugUtils.formatDeviceName({ deviceName = "Keychron Q1" }),
			"Keychron Q1",
		},
		{ "missing sources as Unknown", InputDebugUtils.formatSources(nil), "Unknown" },
		{ "an empty source list as Unknown", InputDebugUtils.formatSources({}), "Unknown" },
		{
			"several sources joined, with Unknown for a nameless one",
			InputDebugUtils.formatSources({ { deviceName = "Board A" }, { deviceName = "" } }),
			"Board A, Unknown",
		},
		{
			"pressed mouse buttons in brackets",
			InputDebugUtils.formatMouseButtons({ true, false, true }),
			"[left] right [middle]",
		},
		{
			"pressed gamepad buttons in brackets",
			InputDebugUtils.formatGamepadButtons({ true, false, true }),
			"[A] B [X]",
		},
	}
	for _, case in cases do
		it(`formats {case[1]}`, function()
			expect(case[2]).toBe(case[3])
		end)
	end
end)

describe("buildEnumerationDisplay", function()
	it("reports the connected device count in the header", function()
		local display = InputDebugUtils.buildEnumerationDisplay({
			device({ usage = 6 }),
			device({ usage = 2 }),
		})
		expect(display.header).toBe("Connected HID Devices: 2")
	end)

	it("puts usage-bearing cells only in the Other Devices section", function()
		local display = InputDebugUtils.buildEnumerationDisplay({
			device({ product = "Board", usage = 6 }),
			device({ product = "Dongle", usagePage = 1, usage = 3 }),
		})

		expect(display.sections[1].title).toBe("Keyboards")
		expect(display.sections[1].headers[1]).toBe("Product")
		expect(display.sections[1].rows[1]).toEqual({ "Board", "Maker", "0x05AC", "0x0256" })
		expect(display.sections[4].title).toBe("Other Devices")
		expect(display.sections[4].headers[5]).toBe("Usage Page")
		expect(display.sections[4].rows[1]).toEqual({ "Dongle", "Maker", "0x05AC", "0x0256", "1", "3" })
	end)
end)

describe("buildInspectionDisplay", function()
	it("uses the ImGui empty-state copy when no devices report input", function()
		local display = InputDebugUtils.buildInspectionDisplay({}, {}, {})
		expect(display.keysPressed).toBe("Keys pressed: 0")
		expect(display.keyEmptyText).toBe("No keys pressed")
		expect(display.miceEmptyText).toBe("No mouse activity")
		expect(display.gamepadsEmptyText).toBe("No gamepads connected")
		expect(#display.keyRows + #display.mouseRows + #display.gamepadRows).toBe(0)
	end)

	it("formats a pressed key the same way as the ImGui inspection table", function()
		local display = InputDebugUtils.buildInspectionDisplay({
			{ keyName = "A", hidUsage = 4, pressCount = 2, sources = { { deviceName = "Board A" } } },
		}, {}, {})

		expect(display.keysPressed).toBe("Keys pressed: 1")
		expect(display.keyHeaders[1]).toBe("Key Name")
		expect(display.keyRows[1]).toEqual({ "A", "0x04 (4)", "2", "Board A" })
	end)

	it("formats mouse delta, scroll, and button state for each device", function()
		local display = InputDebugUtils.buildInspectionDisplay({}, {
			{
				deltaX = 3,
				deltaY = -1,
				scrollDeltaX = 0,
				scrollDeltaY = 2,
				buttons = { false, true, false },
				source = { deviceName = "MX Master" },
			},
		}, {})

		expect(display.mouseRows[1]).toEqual({ "MX Master", "(3, -1)", "(0, 2)", "left [right] middle" })
	end)

	it("formats gamepad identifiers, sticks, triggers, and buttons", function()
		local display = InputDebugUtils.buildInspectionDisplay({}, {}, {
			{
				leftX = 10,
				leftY = 20,
				rightX = 30,
				rightY = 40,
				triggerLeft = 5,
				triggerRight = 6,
				vendorId = 0x045E,
				productId = 0x028E,
				buttons = { false, true },
				source = { deviceName = "" },
			},
		})

		expect(display.gamepadRows[1]).toEqual({
			"Unknown",
			"0x045E",
			"0x028E",
			"(10, 20)",
			"(30, 40)",
			"L=5  R=6",
			"A [B]",
		})
	end)
end)

describe("deepEqual", function()
	it("compares HID snapshots by value", function()
		local function states(leftX)
			return { Keyboard = {}, Mouse = {}, Gamepad = { { leftX = leftX, buttons = { false, true } } } }
		end

		expect(InputDebugUtils.deepEqual(states(1), states(1))).toBe(true)
		expect(InputDebugUtils.deepEqual(states(1), states(2))).toBe(false)
		expect(InputDebugUtils.deepEqual({ { product = "A" } }, { { product = "A" }, { product = "B" } })).toBe(false)
		expect(InputDebugUtils.deepEqual({ { product = "A", usage = 6 } }, { { product = "A" } })).toBe(false)
	end)
end)
