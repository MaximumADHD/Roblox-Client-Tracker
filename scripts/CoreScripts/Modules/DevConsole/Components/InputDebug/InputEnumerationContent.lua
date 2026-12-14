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
	devices: { InputDebugUtils.InputDebugDevice },
}

local function InputEnumerationContent(props: Props)
	local display = InputDebugUtils.buildEnumerationDisplay(props.devices)

	local items: { [string]: React.ReactNode } = {}
	for index, section in ipairs(display.sections) do
		-- Uncontrolled: each item owns its expanded state, so a poll that re-renders keeps it.
		items[section.title] = React.createElement(AccordionItem, {
			id = section.title,
			text = string.format("%s (%d)", section.title, #section.devices),
			isExpanded = true,
			LayoutOrder = index,
		}, {
			Table = React.createElement(InputDebugTable, {
				headers = section.headers,
				cellWidths = if section.showUsage
					then Formatting.OtherDeviceCellWidths
					else Formatting.DeviceCellWidths,
				rows = section.rows,
				emptyText = section.emptyText,
			}),
		})
	end

	return React.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
	}, {
		Header = React.createElement(Text, {
			Text = display.header,
			tag = "size-full-0 auto-y text-title-medium text-align-x-left content-emphasis",
			LayoutOrder = 1,
		}),
		Sections = React.createElement(Accordion, {
			LayoutOrder = 2,
		}, items),
	})
end

return InputEnumerationContent
