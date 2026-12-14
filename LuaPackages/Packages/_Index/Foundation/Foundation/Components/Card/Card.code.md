---
category: Layout
---

## Overview

`Card` groups related content in a configurable surface.

## Usage

```luau
local Foundation = require(Packages.Foundation)

React.createElement(Foundation.Card, {
	title = "Title",
	description = "Description",
}, {
	Content = React.createElement(Foundation.View),
})
```

Use `variant`, `density`, `height`, and `headerSize` to adjust appearance and layout. Optional `badge` adds a header badge: a string is a Contrast pill, and `{ type = AccessoryType.Badge, text?, icon?, variant? }` sets the label, icon, and an optional variant. Optional `media`, `onActivated`, `onOverflow`, and `onClose` props add media and interactions.

Set `media.placement` to `CardMediaPlacement.Start` to put the image on the leading side, or `End` for the trailing side. Side images take the card height at `media.aspectRatio`: `CardMediaAspectRatio.Ratio1x1` (default) or `Ratio16x9`. A side image never takes more than half the card width, so on a narrow or tall card it narrows and crops to keep room for the content. Set `media.width` for a fixed side width instead; it ignores `aspectRatio` and the half-width cap. Bottom images fill the card width and default to 2:1.

Set `media.placement` to `CardMediaPlacement.Background` to fill the card with the image behind the header and content. A scrim keeps the text readable; choose its direction with `media.scrim.type`. The scrim color is always Surface_0.
