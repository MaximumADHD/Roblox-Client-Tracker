---
category: Actions
---

## Overview

The `IconButton` component allows you to render an interactive icon at one of the standard [[InputSize]]s.

To browse icons available for use through this component, visit [[Images]].

---

## Usage

```luau
local Foundation = require(Packages.Foundation)
local IconButton = Foundation.IconButton

local InputSize = require(Foundation.Enums.InputSize)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)

return React.createElement(IconButton, {
  size = InputSize.Medium,
  icon = "icons/common/search_small",
  variant = ButtonVariant.SoftEmphasis,
})
```

---

## Indicator

Pass `indicator` to overlay a dot or count on the icon.

- `type` is `Activity` (default), a top-right dot or count, or `Status`, a smaller bottom-right dot.
- `value` turns an `Activity` indicator into a count on Medium and Large buttons. Small and XSmall buttons ignore the passed value and always display a dot
- `mask` is the ring that separates the indicator from the surface behind the button. It defaults to `Surface_0`; pass the surface the button sits on when it differs. On a `Utility` button, the mask takes on the hover and press tint so it matches the background behind it, unless the indicator reaches past the button's shape (including its rounded corners), where that tint doesn't extend.
- `isOverMedia` drops the mask for buttons over media or imagery, where no single color would match. It is implied when `variant` is `OverMedia`, so set it only for other variants, such as a `Utility` button over an image. Without the mask, an `Activity` or `Status` dot on a rounded (non-circular) backplate moves inside the backplate, and a count on a Large `Utility` button moves closer to the icon; everything else keeps its usual placement.

A disabled `IconButton` hides its indicator. Indicators are supported only on square buttons; passing `width` or `fillBehavior = Fill` alongside `indicator` asserts in development.

```luau
local IconButtonIndicatorType = Foundation.Enums.IconButtonIndicatorType

return React.createElement(IconButton, {
  icon = IconName.Bell,
  onActivated = onActivated,
  indicator = { value = unreadCount, max = 99 },
})

return React.createElement(IconButton, {
  icon = IconName.Person,
  onActivated = onActivated,
  indicator = { type = IconButtonIndicatorType.Status, isOverMedia = true },
})
```
