---
category: Inputs
---

## Overview

`ColorSlider` picks a hue or alpha value from `0` to `1` along a color gradient track, for custom color tools that need a hue or alpha control outside [[ColorPicker]].

---

## Usage

ColorSlider is controlled by the consumer. Supply a `value`, either a number or a binding, and update it from `onValueChanged`. It fills its parent's width and comes in one size.

Directional navigation works the same way as [[Slider]]. Press A or Enter to capture the ColorSlider, use the arrow keys or D-pad to adjust it, and press B or Backspace to release it. `onDragStarted` and `onDragEnded` fire for pointer drags and for keyboard or gamepad capture.

### Hue

```luau
local Foundation = require(Packages.Foundation)
local ColorSlider = Foundation.ColorSlider

local function HueSlider()
	local hue, setHue = React.useBinding(0)

	return React.createElement(ColorSlider, {
		value = hue,
		onValueChanged = setHue,
	})
end
```

### Alpha

Set `type` to `ColorSliderType.Alpha` to fade `baseColor` from transparent to opaque over a checkerboard.

```luau
local Foundation = require(Packages.Foundation)
local ColorSlider = Foundation.ColorSlider
local ColorSliderType = Foundation.Enums.ColorSliderType

local function AlphaSlider(props: { color: React.Binding<Color3> })
	local alpha, setAlpha = React.useBinding(1)

	return React.createElement(ColorSlider, {
		type = ColorSliderType.Alpha,
		value = alpha,
		baseColor = props.color,
		onValueChanged = setAlpha,
	})
end
```

### Disabled

Set `isDisabled` to dim the gradient and hide the thumb. A disabled ColorSlider can't be dragged or captured.
