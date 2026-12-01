---
category: Layout
---

## Overview

`Dialogs` create a temporary, purposeful exchange (or dialog) between a user and our platform, helping surface important information or require user input without disrupting the larger experience.

Dialog is modal and should always render through the overlay portal with a backdrop. Set `disablePortal = false` so the Dialog reliably overlays app content, and set `hasBackdrop = true` to visually and interactively separate it from the rest of the UI.

The `disablePortal` and `hasBackdrop` props are deprecated and retained for backwards compatibility. Do not use them to opt out of the portal or backdrop. Until their defaults are updated in a future breaking release, explicitly pass the recommended values shown above.

## Sizing Behavior

The Dialog component supports 3 fixed sizes:

- `DialogSize.Small` (320px wide)
- `DialogSize.Medium` (480px wide)
- `DialogSize.Large` (640px wide)

The dialog will automatically constrain itself to fit smaller viewports while maintaining appropriate spacing and proportions.

The dialog's height is automatically determined by its content.

## Close Behavior

The `onClose` callback is called when the dialog should be closed. It receives a `reason` parameter of type `OnCloseCallbackReason` that indicates how the dialog was closed:

- `OnCloseCallbackReason.BackdropClick`: User clicked the backdrop (overlay) behind the dialog

This allows you to handle different close scenarios appropriately, such as showing a confirmation prompt when closing via backdrop click.

## Dialog.Actions Behavior

The Dialog.Actions component handles the layout and behavior of action buttons in a dialog. Actions can be arranged either horizontally or vertically based on the dialog's size and the specified orientation.

### Orientation Behavior

The orientation of action buttons is determined by two factors:

1. The `orientation` prop (defaults to `Orientation.Horizontal`)
2. The dialog's size

The following rules apply:

- For `DialogSize.Medium` and `DialogSize.Large`, actions are always arranged horizontally (row layout with wrapping)
- For `DialogSize.Small`:
    - If `orientation = Orientation.Horizontal`, actions are arranged horizontally
    - If `orientation = Orientation.Vertical`, actions are arranged vertically with full width

This responsive behavior ensures optimal button layout across different dialog sizes and screen widths.

### Action Button Properties

Each action in the `actions` array can have the following properties:

- `text`: The button text
- `variant`: Button style variant (e.g., ButtonVariant.Standard, ButtonVariant.Emphasis)
- `icon`: Optional icon to display
- `onActivated`: Callback function when button is clicked
- `inputDelay`: Optional delay before the button can be clicked (in seconds)
- `isDisabled`: When true, the button does not accept input (defaults to `false`)

### Optional Label

You can provide a descriptive label below the action buttons using the `label` prop. This is useful for providing additional context about the actions.

---

## Usage

### Comprehensive Example

```luau
local Foundation = require(Packages.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize

return React.createElement(Dialog.Root, {
		size = DialogSize.Large,
		hasBackdrop = true,
		disablePortal = false,
		onClose = function(reason)
			print("Dialog closed! Reason:", reason)
		end,
	}, {
		DialogTitle = React.createElement(Dialog.Title, {
			text = "Dialog Title",
		}),
		DialogMedia = React.createElement(Dialog.HeroMedia, {
			media = "rbxassetid://0",
			aspectRatio = 16 / 9,
			scaleType = Enum.ScaleType.Fit,
		}),
		DialogContent = React.createElement(Dialog.Content, {
			LayoutOrder = 2,
		}, {
			DialogText = React.createElement(Dialog.Text, {
				Text = "Dialog body text",
			}),
		}),
		DialogActions = React.createElement(Dialog.Actions, {
			LayoutOrder = 3,
			actions = {
				{
					text = "No",
					variant = ButtonVariant.Standard,
					onActivated = function()
						print("No clicked!")
					end,
				},
				{
					text = "Yes",
					variant = ButtonVariant.Emphasis,
					icon = "icons/common/robux",
					onActivated = function()
						print("Yes clicked!")
					end,
					inputDelay = 3,
				},
			},
			label = "Actions Label",
		}),
	})
```

### Confirm Dialog Example

```luau
local Foundation = require(Packages.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant

local function ConfirmDialog(props)
    return React.createElement(Dialog.Root, {
        size = DialogSize.Small,
		hasBackdrop = true,
		disablePortal = false,
        onClose = function(reason)
            if reason == OnCloseCallbackReason.BackdropClick then
                -- Optionally prevent closing on backdrop click
                return
            end
            props.onClose()
        end,
    }, {
        DialogTitle = React.createElement(Dialog.Title, {
            text = "Confirm Action",
        }),
        DialogContent = React.createElement(Dialog.Content, nil, {
            DialogText = React.createElement(Dialog.Text, {
                Text = "Are you sure you want to proceed with this action?",
            }),
        }),
        DialogActions = React.createElement(Dialog.Actions, {
            actions = {
                {
                    text = "Cancel",
                    variant = ButtonVariant.Standard,
                    onActivated = props.onCancel,
                },
                {
                    text = "Confirm",
                    variant = ButtonVariant.Emphasis,
                    onActivated = props.onConfirm,
                },
            },
        }),
    })
end
```
