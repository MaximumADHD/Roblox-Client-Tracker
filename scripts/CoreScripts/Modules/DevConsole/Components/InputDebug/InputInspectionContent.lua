--!strict
local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)

local InputDebugTable = require(script.Parent.InputDebugTable)
local InputDebugUtils = require(script.Parent.InputDebugUtils)

local Formatting = require(script.Parent.InputDebugConstants)

local Accordion = Foundation.Accordion.Root
local AccordionItem = Foundation.Accordion.Item
local Text = Foundation.Text
local View = Foundation.View

export type Props = {
	keys: { InputDebugUtils.InputDebugKeyState },
	mice: { InputDebugUtils.InputDebugMouseState },
	gamepads: { InputDebugUtils.InputDebugGamepadState },
}

local function section(title: string, layoutOrder: number, children: { [string]: React.ReactNode })
	return React.createElement(AccordionItem, {
		id = title,
		text = title,
		isExpanded = true,
		LayoutOrder = layoutOrder,
	}, children)
end

local function InputInspectionContent(props: Props)
	local display = InputDebugUtils.buildInspectionDisplay(props.keys, props.mice, props.gamepads)

	return React.createElement(Accordion, nil, {
		Keyboard = section("Keyboard State", 1, {
			Body = React.createElement(View, {
				tag = "col gap-small size-full-0 auto-y",
			}, {
				KeysPressed = React.createElement(Text, {
					Text = display.keysPressed,
					tag = "size-full-0 auto-y text-label-medium text-align-x-left content-emphasis",
					LayoutOrder = 1,
				}),
				KeyTable = React.createElement(InputDebugTable, {
					headers = display.keyHeaders,
					cellWidths = Formatting.KeyCellWidths,
					rows = display.keyRows,
					emptyText = display.keyEmptyText,
					layoutOrder = 2,
				}),
			}),
		}),
		Mouse = section("Mouse State", 2, {
			MouseTable = React.createElement(InputDebugTable, {
				headers = display.mouseHeaders,
				cellWidths = Formatting.MouseCellWidths,
				rows = display.mouseRows,
				emptyText = display.miceEmptyText,
			}),
		}),
		Gamepad = section("Gamepad State", 3, {
			GamepadTable = React.createElement(InputDebugTable, {
				headers = display.gamepadHeaders,
				cellWidths = Formatting.GamepadCellWidths,
				rows = display.gamepadRows,
				emptyText = display.gamepadsEmptyText,
			}),
		}),
	})
end

return InputInspectionContent
