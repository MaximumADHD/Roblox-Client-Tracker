--[[
	Controls allow a story to define simple state in its schema.
	The state can be change by interacting with this component, which generates UI controls for
	each type of state. For example, a boolean control will display a toggle button in this
	component that the user can set to true/false.

	See https://confluence.rbx.com/display/RDE/Developer+Storybook for the story API.
]]
local Main = script.Parent.Parent.Parent.Parent
local React = require(Main.Packages.React)
local Dash = require(Main.Packages.Dash)

local Foundation = require(Main.Packages.Foundation)
local Accordion = Foundation.Accordion
local View = Foundation.View
local Text = Foundation.Text
local Checkbox = Foundation.Checkbox
local CheckboxGroup = Foundation.CheckboxGroup
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local TextInput = Foundation.TextInput
local NumberInput = Foundation.NumberInput
local Dropdown = Foundation.Dropdown

local map = Dash.map
local findIndex = Dash.findIndex

local sort = table.sort

local PanelEntry = require(Main.Src.Redesign.Components.PanelEntry)
local getControlDefaults = require(Main.Src.Redesign.Util.getControlDefaults)

local Types = require(Main.Src.Types)

-- Field width. Size tokens stop at 120, so this stays local.
local INPUT_WIDTH = UDim.new(0, 160)
-- NumberInput rounds to 3 decimals by default, which clips story values.
local NUMBER_PRECISION = 6

type Props = {
	LayoutOrder: number,
	Controls: Types.StoryControls,
	ControlState: Types.StoryControls,
	SetControls: (Types.StoryControls) -> (),
	-- Render without a section header, for use inside a story section.
	Inline: boolean?,
}

-- A checkbox for boolean values. The label is the control's own.
local function getCheckbox(key: string, value: any, props: Props, layoutOrder: number)
	return React.createElement(Checkbox, {
		LayoutOrder = layoutOrder,
		isChecked = value,
		label = key,
		onActivated = function()
			props.SetControls({ [key] = not value })
		end,
	})
end

-- A text input for string values. The label is the control's own.
local function getTextInput(key: string, value: any, props: Props, layoutOrder: number)
	return React.createElement(TextInput, {
		label = key,
		width = INPUT_WIDTH,
		size = InputSize.Small,
		text = tostring(value),
		LayoutOrder = layoutOrder,
		onChanged = function(newValue: string)
			props.SetControls({
				[key] = newValue,
			})
		end,
	})
end

-- A number input. Invalid text stays local until it parses.
local function getNumberInput(key: string, value: any, props: Props, layoutOrder: number)
	return React.createElement(NumberInput, {
		label = key,
		width = INPUT_WIDTH,
		size = InputSize.Small,
		value = if typeof(value) == "number" then value else 0,
		precision = NUMBER_PRECISION,
		LayoutOrder = layoutOrder,
		onChanged = function(newValue: number)
			props.SetControls({
				[key] = newValue,
			})
		end,
	})
end

-- A select input for table values. The label is the control's own.
local function getSelectInput(key: string, value: any, props: Props, layoutOrder: number)
	local values = props.Controls[key]
	local items = map(values, function(item, index)
		return { id = index, text = tostring(item) }
	end)
	local index = findIndex(values, function(current)
		return tostring(value) == tostring(current)
	end) or 1
	return React.createElement(Dropdown.Root, {
		width = INPUT_WIDTH,
		label = key,
		LayoutOrder = layoutOrder,
		items = items,
		value = index,
		onItemChanged = function(id)
			props.SetControls({
				[key] = values[id],
			})
		end,
		size = InputSize.Small,
	})
end

local function fieldRow(children: React.ReactNode)
	return React.createElement(View, {
		tag = "row wrap items-center gap-medium size-full-0 auto-y",
	}, children)
end

local function controlSection(layoutOrder: number, title: string, body: React.ReactElement)
	return React.createElement(View, {
		LayoutOrder = layoutOrder,
		tag = "col gap-small size-full-0 auto-y",
	}, {
		Title = React.createElement(Text, {
			LayoutOrder = 1,
			Text = title,
			tag = "auto-xy text-title-small text-align-x-left",
		}),
		Body = React.createElement(View, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y",
		}, {
			Content = body,
		}),
	})
end

-- One section per control kind, so booleans, strings, numbers, and selects stay together.
local function renderControlGroups(props: Props)
	local booleans: { string } = {}
	local texts: { string } = {}
	local numbers: { string } = {}
	local selects: { string } = {}

	for key, _ in props.ControlState do
		local initialValue = props.Controls[key]
		if typeof(initialValue) == "boolean" then
			table.insert(booleans, key)
		elseif typeof(initialValue) == "number" then
			table.insert(numbers, key)
		elseif typeof(initialValue) == "table" then
			table.insert(selects, key)
		else
			table.insert(texts, key)
		end
	end

	sort(booleans)
	sort(texts)
	sort(numbers)
	sort(selects)

	local groups: { [string]: React.ReactElement } = {}

	if #booleans > 0 then
		local children = {}
		for index, key in booleans do
			children[key] = getCheckbox(key, props.ControlState[key], props, index)
		end
		groups.Booleans = controlSection(
			1,
			"Booleans",
			React.createElement(CheckboxGroup, {
				size = InputSize.XSmall,
			}, children)
		)
	end

	if #texts > 0 then
		local children = {}
		for index, key in texts do
			children[key] = getTextInput(key, props.ControlState[key], props, index)
		end
		groups.Strings = controlSection(2, "Strings", fieldRow(children))
	end

	if #numbers > 0 then
		local children = {}
		for index, key in numbers do
			children[key] = getNumberInput(key, props.ControlState[key], props, index)
		end
		groups.Numbers = controlSection(3, "Numbers", fieldRow(children))
	end

	if #selects > 0 then
		local children = {}
		for index, key in selects do
			-- Dropdown's root is a popover, so the row host carries the control name.
			children[key] = React.createElement(View, {
				LayoutOrder = index,
				tag = "auto-xy",
			}, {
				Select = getSelectInput(key, props.ControlState[key], props, 1),
			})
		end
		groups.Selection = controlSection(4, "Selection", fieldRow(children))
	end

	return groups
end

local function Controls(props: Props)
	local controls = renderControlGroups(props)

	if props.Inline then
		return React.createElement(View, {
			LayoutOrder = props.LayoutOrder,
			tag = "col size-full-0 auto-y padding-medium radius-medium bg-surface-100",
		}, {
			Controls = React.createElement(Accordion.Root, {
				size = InputSize.XSmall,
				width = UDim.new(1, 0),
				testId = "controls-expand",
			}, {
				Controls = React.createElement(Accordion.Item, {
					id = "controls",
					text = "Playground controls",
					hasDivider = false,
				}, {
					Body = React.createElement(View, {
						tag = "col gap-medium size-full-0 auto-y",
					}, {
						Fields = React.createElement(View, {
							LayoutOrder = 1,
							tag = "col gap-medium size-full-0 auto-y",
						}, controls),
						Reset = React.createElement(View, {
							LayoutOrder = 2,
							tag = "row align-x-right size-full-0 auto-y",
						}, {
							Button = React.createElement(Button, {
								text = "Reset",
								variant = ButtonVariant.Standard,
								size = InputSize.XSmall,
								testId = "controls-reset",
								onActivated = function()
									props.SetControls(getControlDefaults(props.Controls))
								end,
							}),
						}),
					}),
				}),
			}),
		})
	end

	return React.createElement(PanelEntry, {
		Header = "Controls",
		Description = "Configuration options for the story",
		LayoutOrder = props.LayoutOrder,
	}, {
		View = React.createElement(View, {
			tag = "col gap-large size-full-0 auto-y",
		}, controls),
	})
end

return Controls
