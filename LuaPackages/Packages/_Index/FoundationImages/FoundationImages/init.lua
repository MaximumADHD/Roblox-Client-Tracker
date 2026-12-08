local Flags = require(script.Flags)
local ImagesTypes = require(script.ImagesTypes)
export type ImageSetImage = ImagesTypes.ImageSetImage
export type Images = ImagesTypes.Images

type DeprecatedIconImages = typeof(require(script.DeprecatedIconImages))

local FoundationImages = {
	getResolutionScale = require(script.getResolutionScale),
	Images = require(script.Images),
	-- Behind FoundationImagesLazyDeprecatedIcons this set is built on first access: it holds ~0.6 MB of Lua heap
	-- that sessions rendering no deprecated icon never use. Removing it outright needs more work: about 45 lua-apps
	-- files (e.g. ToggleMic's restricted-mic icon) still render deprecated names through Foundation Image, and those
	-- names have no cloud asset, so they would render blank until they move to Builder icons or cloud assets.
	IconImages_DEPRECATED = (if Flags.FoundationImagesLazyDeprecatedIcons
		then nil
		else require(script.DeprecatedIconImages)) :: DeprecatedIconImages,
	Flags = Flags,
}

if Flags.FoundationImagesLazyDeprecatedIcons then
	setmetatable(FoundationImages, {
		__index = function(self, key)
			if key ~= "IconImages_DEPRECATED" then
				return nil
			end
			local deprecatedIconImages = require(script.DeprecatedIconImages)
			rawset(self, key, deprecatedIconImages)
			return deprecatedIconImages
		end,
	})
end

return FoundationImages
