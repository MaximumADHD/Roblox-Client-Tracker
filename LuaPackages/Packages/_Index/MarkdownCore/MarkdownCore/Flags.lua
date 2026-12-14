local Packages = script:FindFirstAncestor("MarkdownCore").Parent

local SafeFlags = require(Packages.SafeFlags)

return {
	FFlagMarkdownAssistantParity = SafeFlags.createGetFFlag("MarkdownAssistantParity")(),
	FFlagMarkdownTables = SafeFlags.createGetFFlag("MarkdownTables2")(),
	FFlagMarkdownTagFallbacks = SafeFlags.createGetFFlag("MarkdownTagFallbacks2")(),
}
