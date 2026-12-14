# Markdown

Roblox components for markdown parsing and rendering.

## Overview

This module provides a complete markdown solution including a parser and renderer for displaying markdown content in Roblox experiences.

## Public surface

The exports of `src/init.lua`, values and types. Every change to them gets an entry in [CHANGELOG.md](CHANGELOG.md).

- **Stable:** `Components` (including `MarkdownViewer`), `Enums`, `Parsers` (`CommonMark`, `CommonMarkComplianceParser`, `RobloxMarkdown`, `WikiMarkdownParser`), `Utils`, `parse`, `safeParse`, `toRendererAst`, `parseOptions` (the Roblox profile), `Flags`, the renderer types (`Node`, `Context`, `RenderersType`, ...) and `ParserDocument`, `ParserNode`, `Mention`, `Underline`, `FormattingTag`, `FormattingTagText`. Stable also covers the renderer AST these parsers produce for a given input.
- **Temporary:** `MarkdownViewer`'s `ParserProfile` prop (`"RobloxMarkdown" | "CommonMark" | "Legacy"`) is temporary cutover config, not long-term API. It's honored only while `FFlagMarkdownUseRobloxProfileParser` or `FFlagMarkdownDefaultRobloxProfile` is on, and goes away when the cutover ends. `"Legacy"` keeps `CommonMarkComplianceParser`.
- **Beta:** `createParser`, `Adapter`, and the types `Parser`, `ParserConfig`, `Extension` and `Adapter*`. They may change in any release; the changelog lists the changes under _Beta_.
- **Leaving beta:** when one extension written outside this repo, or GFM tables, has been built on the adapter with no change to the beta API. Then the beta marks come off here, in `src/init.lua` and in [docs/extensions.md](docs/extensions.md), and the changelog records it.
- `Flags` is read once at require time through SafeFlags: `FFlagMarkdownUseRobloxProfileParser` (whether `MarkdownViewer` may parse with the profile its `ParserProfile` prop names) `FFlagMarkdownDefaultRobloxProfile` (whether a viewer with no `ParserProfile` parses with `Parsers.RobloxMarkdown` instead of `CommonMarkComplianceParser`; implies the prop is honored) `FFlagMarkdownFormattingTags` (whether both profiles read the inline formatting tags `<b>`, `<i>`, `<u>`, `<s>`; [docs/roblox-profile.md](docs/roblox-profile.md#inline-formatting-tags)) `FFlagMarkdownCommonMarkTables` (whether `Parsers.CommonMark` parses GFM tables; it also needs MarkdownCore's `FFlagMarkdownTables2`, which makes the renderer draw them) and `FFlagMarkdownRecycledInlineLayout` (whether viewers without custom renderers, or with `ForceRecycledInlineLayout = true`, lay out inline content with RecycledInlineLayout; [RecycledInlineLayout migration](#recycledinlinelayout-migration)). It also reads as off while `RecycledInlineLayout.isSupported` is false; checking it loads RecycledInlineLayout, so it waits until the flag is first read while it's on.

## Versioning

Markdown keeps its `1.0.0-alpha-N` line; each publish bumps N. The version doesn't encode compatibility, so the changelog lists breaking changes under _Breaking_. These count as breaking:

- removing or renaming a stable export, or changing its signature;
- a change to the renderer AST a stable parser produces for some input (node names, attributes, nesting): a profile rule change, a new default rule, or a CommonMark update that changes the output;
- a change to a flag's name or to what its values select.

`ParserProfile` is temporary: removing it, or changing which profile a value selects, is still listed under _Breaking_, with migration steps.

Not breaking: changes to the beta surface (listed under _Beta_), and fixes that bring a profile's output in line with its spec (listed under _Fixed_).

## RecycledInlineLayout migration

MarkdownViewer can lay out inline content (text, links, inline images) with
RecycledInlineLayout instead of InlineLayout. `FFlagMarkdownRecycledInlineLayout`,
exported as `Markdown.Flags`, moves the viewers whose inline content is
Markdown's own, the ones without custom `Renderers` or
`AdditionalFeatureRenderers`. A viewer with custom renderers moves only when it
says its renderers are ready, with its `ForceRecycledInlineLayout` prop:

- `true`: its renderers return RecycledInlineLayout Elements, so it moves with
  the flag. Set it from your own flag to roll the migration out separately.
- `false`: not migrated yet. It stays on InlineLayout, without a warning.
- not set: it stays on InlineLayout and warns once.

No flag moves a viewer with custom renderers on its own, because only its owner
knows what its renderers return. The flag is also the kill switch for every
viewer on the new layout. Once every viewer is on it, a release removes the old
layout and retires the flag as true; a viewer whose renderers still return old
InlineLayout elements then finds out from its tests, when it takes that release.

RecycledInlineLayout needs view-recycler's Rect placement, which
`ViewRecyclerReact` 0.8.1 has only with `FFlagViewRecyclerReact08` on. Turn that
flag on first: without it, the flag reads as off, with a warning, so viewers
stay on InlineLayout and `Markdown.Flags` says so.

On the new layout, inline renderers build Elements with
`context.recycledInlineLayout` (`Text`, `SelectableText`, `Link`, `Image`,
`HardBreak`), for example `context.recycledInlineLayout.Text({ Text = "hi" })`.
It's nil whenever the viewer is on the old layout, including with
`ForceRecycledInlineLayout` set while the flag is off, so a migrated renderer
keeps returning old InlineLayout elements when it's nil:

```lua
TEXT = function(node, context)
	local recycled = context.recycledInlineLayout
	if recycled == nil then
		return renderOldText(node, context)
	end
	return recycled.Text({ Text = node.text })
end,
```

RecycledInlineLayout loads only when a viewer first uses it.

Each viewer shares recycled views across its document. To share them across
viewers too, such as the messages of a chat feed, wrap the feed in
RecycledInlineLayout's `RecyclingScope`. Viewers below it use that scope instead
of their own. Requiring RecycledInlineLayout loads it, so do that only when
`Markdown.Flags` says viewers use it.

What changes on the new layout:

- `imageStyles.tags` is ignored.
- Inline code has no strikethrough: it's selectable text, which can't hold RichText tags.
- Image sizes are in pixels: the scale part of `imageStyles.size` is ignored.

## Strikethrough

The CommonMark parser supports `~foo~` and `~~foo~~`. Both forms produce
`STYLED_TEXT` nodes with `attributes.style` set to `STRIKE`, so they share the
existing strikethrough renderer and custom `STYLED_TEXT` handling.

The WikiMarkdown parser supports only the existing single-tilde `STRIKE` delimiter.

## Adapter (beta)

`Markdown.createParser({ extensions, parserOptions })` builds a parser: CommonMark's parse, then an adapter from the CommonMark `Document` to the renderer AST. Extensions add parser syntax and adapter rules (`extendAdapter`). RobloxMarkdown (`Markdown.parse`, `Markdown.Parsers.RobloxMarkdown`) and CommonMark (`Markdown.Parsers.CommonMark`: plain CommonMark, plus the formatting tags under `FFlagMarkdownFormattingTags` and GFM tables under `FFlagMarkdownCommonMarkTables`) are two configurations of it. `parse(source, options?)` and `safeParse(source, options?)` take the old parser's options (`{ isStreaming }`) and hand them to the adapter as `ctx.options`. Beta (see _Public surface_): rule forms, context and pass names may change. The rule forms, context, passes and built-in rules are documented in [docs/extensions.md](docs/extensions.md).

## Docs

- [docs/architecture.md](docs/architecture.md): the layers (CommonMark, profiles, adapter, renderer AST, MarkdownViewer), the data flow, the renderer AST invariants, and where each kind of change goes.
- [docs/extensions.md](docs/extensions.md): writing an extension end to end (parser side, adapter rules, tests), with Underline and Mention as worked examples, and porting a commonmark-java extension.
- [docs/roblox-profile.md](docs/roblox-profile.md): the Roblox profile's rules, the spec pin and fixture, the profile suites and ratchet, the DeviationsManifest, the spec-move procedure, and the open decisions.
- CommonMark itself: [modules/commonmark/README.md](../commonmark/README.md).

## License

The Underline files and `Parsers/FormattingTags/FormattingTagHtmlNodeRenderer.lua` are adapted from commonmark-java (BSD-2-Clause, Copyright (c) 2015, Robin Stocker); see `LICENSE-commonmark-java`. [modules/commonmark/NOTICE.md](../commonmark/NOTICE.md) lists every third-party source in Markdown and CommonMark.
