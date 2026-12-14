---
category: Actions
---

## Overview

`Chip` is a stylized interactive, clickable user interface element.

`Chip` has text and leading and trailing accessories. They can be icons, reactions, or `AvatarGroup`s.

---

## Usage

`Chip`s will grow to fit their text until they reach their parents' boundaries, in which case they will not exceed that width. Chip text does _not_ wrap to multiple lines.

```luau
local Foundation = require(Packages.Foundation)
local Chip = Foundation.Chip
...
return React.createElement(Chip, {
	leading = "icons/common/filter",
	text = "Filter",
	onActivated = function()
		print("Chip Clicked!")
	end,
})
...
```

`Chip` with an `AvatarGroup` looks like this.

```luau
local Foundation = require(Packages.Foundation)
local Chip = Foundation.Chip

...
return React.createElement(Chip, {
    text = "Filter",
    onActivated = function()
        print(`Chip activated`)
    end,
    leading = {
        type = "AvatarGroup" :: "AvatarGroup",
        props = {
            avatars = {
                24813339,
                24813338,
            },
            type = AvatarGroupType.Stacked,
            max = 3,
        },
    },
})
```

Icons take the chip's content color. To show reaction emoji, use a `ReactionGroup` accessory with a list of `ReactionName`s. Reactions keep their own colors in every theme and when the chip is checked. Each is drawn in a square at the chip size's standard icon size, and up to three are drawn in a row.

```luau
local Foundation = require(Packages.Foundation)
local Chip = Foundation.Chip
local ReactionName = Foundation.Enums.ReactionName

...
return React.createElement(Chip, {
    text = "12",
    onActivated = function()
        print(`Chip activated`)
    end,
    leading = {
        type = "ReactionGroup",
        reactions = { ReactionName.Heart, ReactionName.LaughJoy, ReactionName.Fire },
    },
})
```

!!! warning "AvatarGroup"

    If you `Chip` with `AvatarGroup` group is placed on a not default (Surface_0) background, then you need to use `BackgroundStyleContext`.
