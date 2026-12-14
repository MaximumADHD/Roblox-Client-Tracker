local Packages = script:FindFirstAncestor("Markdown").Parent

local SafeFlags = require(Packages.SafeFlags)

local Flags = {
	-- MarkdownViewer may parse with the profile its ParserProfile prop names (Parsers.RobloxMarkdown
	-- or Parsers.CommonMark) instead of CommonMarkComplianceParser
	FFlagMarkdownUseRobloxProfileParser = SafeFlags.createGetFFlag("MarkdownUseRobloxProfileParser")(),
	-- MarkdownViewer parses with Parsers.RobloxMarkdown when ParserProfile is nil (turn on once every surface
	-- sets a profile); ParserProfile = "Legacy" keeps CommonMarkComplianceParser. Implies ParserProfile is honored.
	FFlagMarkdownDefaultRobloxProfile = SafeFlags.createGetFFlag("MarkdownDefaultRobloxProfile")(),
	-- Parsers.CommonMark parses GFM tables. The renderer draws them only with MarkdownCore's
	-- FFlagMarkdownTables2, so the profile needs both
	FFlagMarkdownCommonMarkTables = SafeFlags.createGetFFlag("MarkdownCommonMarkTables")(),
	-- Parsers.RobloxMarkdown and Parsers.CommonMark read the inline formatting tags <b>, <i>, <u> and <s>
	FFlagMarkdownFormattingTags = SafeFlags.createGetFFlag("MarkdownFormattingTags")(),
}

-- Reads as on only while its own flag is on and RecycledInlineLayout can render (isSupported).
-- Checking that loads RecycledInlineLayout, so it waits for the first read.
local recycledInlineLayoutFlags = {
	-- MarkdownViewer lays out inline content with RecycledInlineLayout, unless it has custom
	-- Renderers or AdditionalFeatureRenderers (they return old InlineLayout elements) and
	-- ForceRecycledInlineLayout isn't true
	FFlagMarkdownRecycledInlineLayout = SafeFlags.createGetFFlag("MarkdownRecycledInlineLayout")(),
}

setmetatable(Flags, {
	__index = function(flags, name)
		local value = recycledInlineLayoutFlags[name]
		if value == nil then
			return nil
		end
		if value and not require(Packages.RecycledInlineLayout).isSupported then
			warn(`Markdown: {name} reads as off: RecycledInlineLayout needs FFlagViewRecyclerReact08.`)
			value = false
		end
		rawset(flags, name, value)
		return value
	end,
})

return Flags :: typeof(Flags) & typeof(recycledInlineLayoutFlags)
