# RecycledInlineLayout

Inline layout for text, links, images and custom elements, displayed through recycled views. It lays out a list of Elements into rows, splitting text where it wraps, and hands each piece (a Fragment) to a pooled view from [view-recycler](https://github.com/Roblox/view-recycler), so a relayout or a new message reuses existing views instead of mounting new ones.

## Requirements

`ViewRecyclerReact` 0.8.1 with `FFlagViewRecyclerReact08` on: it needs view-recycler's Rect placement, which 0.8.x exports only under that flag. `isSupported` says whether it's available; when it's false, `InlineLayout` can't render. It's always true once RecycledInlineLayout moves to view-recycler's release without that flag.

## Usage

```lua
local RecycledInlineLayout = require(Packages.RecycledInlineLayout)
local Text = RecycledInlineLayout.Text

React.createElement(RecycledInlineLayout.InlineLayout, {
	elements = {
		Text({ key = "greeting", Text = "Hello ", fontStyle = regular }),
		Text({ key = "name", Text = "world", fontStyle = bold }),
	},
	mergeText = true,
})
```

Each `InlineLayout` recycles views in its own scope. Wrap many of them, such as the rows of a list, in one `RecyclingScope` so they share a pool.

## Public surface

The exports of `src/init.lua`, values and types, and the props they document. Every change to them gets an entry in [CHANGELOG.md](CHANGELOG.md).

- **Components:** `InlineLayout`, `RecyclingScope`.
- **Elements:** `Text`, `SelectableText`, `Image`, `Link`, `HardBreak`, `isElement`.
- **Defining Elements:** `defineLeaf`, `defineSpan`, `defineDecoration`, with the Prop spec, measure, split and merge contracts their types document, and the types they take (`LeafConfig`, `PropSpecInput`, `MergeCapability`, …).
- **Building blocks:** what the built-in Elements are made of, and all they use (`src/Toolkit.lua`), so a Leaf like `Text` can be written in another package, for styling the built-ins don't offer:
  - `TextLeaf`: Text's view (`View`, to pool with Text) and merged label (`label`), and its measure, split, trim, merge and style helpers;
  - `RichText` (`format`, `escape`, `hasTags`, `openTag`, type `EngineTag`) and `SplitText` (`split`, `SplitBy`);
  - `definitions`: the built-in Leaves', Span's and Decoration's definitions;
  - `Utils`: `getFontFace`, `measureText`, `useTestId`, `deepEqual`, `useRecyclingAssignment`.
- **testId:** every Leaf and Span has one built in, a Binding without a Layout impact; a declared `testId` is ignored, with a warning. Built-in views tag their Instances with it, as Foundation components do, so `getByTestId` finds them. A view that's an Instance class (`view = "Frame"`) is tagged for you; any other custom view tags its own with `Utils.useTestId`. A run with a testId isn't merged.
- **Sizing:** `measureNaturalWidth`, `useReportedSize`, `useReportedFrameSize`.
- `isSupported`.

Props whose names start with `__` (`__diagnostics`, `__measureText`) are for debugging and tests, not part of the surface. Neither is any module reached by path.

## Versioning

Semver from 0.1.0.

- **Minor** (before 1.0; major after): a breaking change to the public surface (an export removed or renamed, a signature or Prop spec changed), or a change to how a given set of Elements lays out or renders.
- **Patch**: fixes, and additive changes that keep existing layouts the same (a new export, a new optional prop).

A new `ViewRecyclerReact` requirement is a minor bump.
