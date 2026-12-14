---
category: Display
---

## Overview

`IdentityIndicator` is a row of non-interactive badges that communicate a user's relationship, role or status. It sits inline after a username or display name.

There are four indicators, each turned on by its own boolean prop, and they always render in this order:

| Prop | Indicator |
| --- | --- |
| `isTrusted` | Trusted connection |
| `isVerified` | Verified account |
| `isPlus` | Roblox Plus member |
| `isBuilder` | Roblox builder |

Hidden indicators take no space. When every prop is `false`, nothing renders.

There are five sizes defined in [[IdentityIndicatorSize]]: `Small`, `Medium` (default), `Large`, `XLarge` and `XXLarge`.

## Usage

Place the indicator directly after the text with no added gap, because it carries its own left padding. Choose the size that matches the adjacent typography:

| Size | Typography |
| --- | --- |
| `Small` | title-xsmall, body-xsmall, label-xsmall, caption-small; title-small, body-small, label-small, caption-medium |
| `Medium` | title-medium, body-medium, label-medium, caption-large |
| `Large` | title-large, body-large, label-large; heading-small |
| `XLarge` | heading-medium |
| `XXLarge` | heading-large |

`IdentityIndicator` has no tap target. To make it interactive, wrap it in a selectable `View`.

```luau
local Foundation = require(Packages.Foundation)
local IdentityIndicator = Foundation.IdentityIndicator
local IdentityIndicatorSize = Foundation.Enums.IdentityIndicatorSize
local Text = Foundation.Text
local View = Foundation.View

return React.createElement(View, {
	tag = "row align-y-center auto-xy",
}, {
	Name = React.createElement(Text, {
		Text = "@Username",
		tag = "auto-xy text-body-medium content-emphasis",
		LayoutOrder = 1,
	}),
	IdentityIndicator = React.createElement(IdentityIndicator, {
		size = IdentityIndicatorSize.Medium,
		isTrusted = true,
		isVerified = true,
		LayoutOrder = 2,
	}),
})
```
