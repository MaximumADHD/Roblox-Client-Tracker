-- Loads CoreScripts/FacialAnimationStreamingV2, which runs the same logic as
-- CoreScripts/FacialAnimationStreaming through the injectable modules in
-- Modules/FacialAnimationStreaming, instead of the legacy script.
return game:DefineFastFlag("FacialAnimationStreamingUseExtractedModules", false)
