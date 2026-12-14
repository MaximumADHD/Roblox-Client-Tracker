export type Flags = {
	FFlagMarkdownRecycledInlineLayout: boolean,
}

export type Props = {
	Renderers: { [string]: any }?,
	AdditionalFeatureRenderers: { [string]: any }?,
	ForceRecycledInlineLayout: boolean?,
	__inlineLayout: ("legacy" | "recycled")?,
}

local function hasCustomRenderers(props: Props): boolean
	return next(props.Renderers or {}) ~= nil or next(props.AdditionalFeatureRenderers or {}) ~= nil
end

-- TODO: delete this module once FFlagMarkdownRecycledInlineLayout is retired as true
-- Whether MarkdownViewer lays out inline content with RecycledInlineLayout, and whether custom
-- renderers are what's keeping it on the old InlineLayout (worth a migration warning). Only the
-- viewer's owner knows whether its renderers return RecycledInlineLayout Elements, so no flag moves
-- a viewer with custom renderers: it moves when it sets ForceRecycledInlineLayout. Setting it to
-- false says it isn't migrated yet, which stays on the old layout without the warning.
local function shouldUseRecycledInlineLayout(props: Props, flags: Flags): (boolean, boolean)
	if props.__inlineLayout ~= nil then
		return props.__inlineLayout == "recycled", false
	end
	if not flags.FFlagMarkdownRecycledInlineLayout then
		return false, false
	end
	if props.ForceRecycledInlineLayout or not hasCustomRenderers(props) then
		return true, false
	end
	return false, props.ForceRecycledInlineLayout == nil
end

return shouldUseRecycledInlineLayout
