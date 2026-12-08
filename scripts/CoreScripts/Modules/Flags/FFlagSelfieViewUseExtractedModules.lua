-- Routes SelfieView's availability, tracker-message and SelfView-position decisions
-- through the pure, unit-tested helpers in Modules/SelfieView/Utils instead of the
-- inline legacy logic. Both paths compute the same result.
return game:DefineFastFlag("SelfieViewUseExtractedModules", false)
