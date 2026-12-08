-- Routes VR avatar scaling and gesture math through the pure, unit-tested helpers
-- in Modules/VR (VRHeadScale, VRAvatarGestures/VRGesturesMath) instead of the
-- inline legacy code. Both paths compute the same result.
return game:DefineFastFlag("VRAvatarUseExtractedModules", false)
