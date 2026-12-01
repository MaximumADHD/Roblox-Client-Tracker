---
category: Inputs
---

## Overview

`DataSlider` is a [[Slider]] with an optional label above the track and an accessory at each end of it. Accessories are short text or icons that describe the ends of the range, such as "Min" and "Max". It supports single and range sliders, Slider's four sizes, and Slider's pointer, touch, keyboard, and gamepad input.

---

## Usage

DataSlider is controlled the same way as Slider: it displays `value` and reports every change through `onValueChanged`.

```luau
local Foundation = require(Packages.Foundation)
local DataSlider = Foundation.DataSlider
local IconName = Foundation.Enums.IconName

local function VolumeSlider()
	local volume, setVolume = React.useState(0.5)

	return React.createElement(DataSlider, {
		label = "Volume",
		leading = { text = "Mute", icon = IconName.SpeakerNoLines },
		trailing = { text = "Loud", icon = IconName.Speaker },
		value = volume,
		onValueChanged = setVolume,
	})
end
```

Pass `type = SliderType.Range` and a `NumberRange` value for a range slider:

```luau
React.createElement(DataSlider, {
	type = Foundation.Enums.SliderType.Range,
	label = "Price",
	leading = { text = "Low" },
	trailing = { text = "High" },
	value = priceRange,
	range = NumberRange.new(0, 100),
	onValueChanged = setPriceRange,
})
```

### Accessories

`leading` and `trailing` each take `text`, `icon`, or both. `icon` is a BuilderIcons name, or `{ name, variant }` to set its weight (`IconVariant.Regular` by default, or `IconVariant.Filled`). Use opposite terms for the two ends, in sentence case, and prefer a single word. Accessories describe the track and do not respond to input.

`accessoryPlacement` sets where they sit:

- `Bottom` (default): below the track, at its ends.
- `Sides`: in the same row as the track, which shortens it.
- `Top`: above the track. Top placement does not show `label`.

### Narrow tracks

DataSlider protects the track's hit area as it narrows. Below 200 px of track, an accessory with both `text` and `icon` shows only its icon. Below 120 px, the accessories hide. Give each accessory an icon when the DataSlider may be narrow. A label or text-only accessory that still does not fit truncates with an ellipsis.

`width` sets the width of the whole DataSlider, including any `Sides` accessories, and defaults to the width of its parent.

### Disabled

`isDisabled` stops input and dims the label and accessories along with the track.
