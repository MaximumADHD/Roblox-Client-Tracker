--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local MarkdownCore = require(Packages.MarkdownCore)

local TextService = game:GetService("TextService")

local MAX_ENTRIES = 4096

local cache: { [string]: Vector2 } = {}
local entryCount = 0

local function fontKey(font: Font?): string
	if font == nil then
		return ""
	end
	return `{font.Family}|{font.Weight.Value}|{font.Style.Value}`
end

-- The CLI has no text shaping; approximate so layout still makes progress. RichText counts only
-- what it shows: tags take no width, and an entity is one character.
local function approximate(text: string, size: number, richText: boolean?): Vector2
	if richText then
		text = string.gsub(string.gsub(text, "<[^>]*>", ""), "&#?%w+;", "x")
	end
	return Vector2.new((utf8.len(text) or #text) * size * 0.5, size)
end

local function measure(text: string, font: Font?, size: number, richText: boolean?): Vector2
	if MarkdownCore.Utils.isCli() then
		return approximate(text, size, richText)
	end
	local params = Instance.new("GetTextBoundsParams")
	params.Text = text
	params.Size = size
	params.RichText = richText == true
	if font ~= nil then
		params.Font = font
	end
	local ok, bounds = pcall(TextService.GetTextBoundsAsync, TextService, params)
	if ok then
		return bounds
	end
	params.RichText = false
	return TextService:GetTextBoundsAsync(params)
end

local function measureText(text: string, font: (Font | Enum.Font)?, size: number, richText: boolean?): Vector2
	if typeof(font) == "EnumItem" then
		font = Font.fromEnum(font)
	end
	local key = `{size}|{if richText then 1 else 0}|{fontKey(font :: Font?)}|{text}`
	local cached = cache[key]
	if cached then
		return cached
	end
	if entryCount >= MAX_ENTRIES then
		table.clear(cache)
		entryCount = 0
	end
	local bounds = measure(text, font :: Font?, size, richText)
	cache[key] = bounds
	entryCount += 1
	return bounds
end

return measureText
