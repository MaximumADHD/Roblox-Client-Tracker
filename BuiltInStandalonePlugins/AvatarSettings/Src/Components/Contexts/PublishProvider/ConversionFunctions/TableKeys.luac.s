MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["Contexts"]
       15 GETTABLEKS                       R2 R2 K9 ["PublishProvider"]
       17 GETTABLEKS                       R2 R2 K10 ["PublishedSettingsTypes"]
       19 CALL                             R1 1 1
       20 GETIMPORT                        R2 K5 [require]
       22 GETTABLEKS                       R3 R0 K6 ["Src"]
       24 GETTABLEKS                       R3 R3 K11 ["Flags"]
       26 GETTABLEKS                       R3 R3 K12 ["getEngineFeatureAvatarSettingsBodyPartsCollidableOnDeath"]
       28 CALL                             R2 1 1
       29 GETIMPORT                        R3 K5 [require]
       31 GETTABLEKS                       R4 R0 K6 ["Src"]
       33 GETTABLEKS                       R4 R4 K11 ["Flags"]
       35 GETTABLEKS                       R4 R4 K13 ["getEngineFeatureAvatarSettingsHighFidelityMotion"]
       37 CALL                             R3 1 1
       38 GETIMPORT                        R4 K5 [require]
       40 GETTABLEKS                       R5 R0 K6 ["Src"]
       42 GETTABLEKS                       R5 R5 K11 ["Flags"]
       44 GETTABLEKS                       R5 R5 K14 ["getEngineFeatureAvatarSettingsHitbox"]
       46 CALL                             R4 1 1
       47 GETIMPORT                        R5 K5 [require]
       49 GETTABLEKS                       R6 R0 K6 ["Src"]
       51 GETTABLEKS                       R6 R6 K11 ["Flags"]
       53 GETTABLEKS                       R6 R6 K15 ["getEngineFeatureAvatarSettingsSpawnEffects"]
       55 CALL                             R5 1 1
       56 GETIMPORT                        R6 K5 [require]
       58 GETTABLEKS                       R7 R0 K6 ["Src"]
       60 GETTABLEKS                       R7 R7 K11 ["Flags"]
       62 GETTABLEKS                       R7 R7 K16 ["getFFlagAvatarSettingsCrouchSprintStrafe"]
       64 CALL                             R6 1 1
       65 GETIMPORT                        R7 K5 [require]
       67 GETTABLEKS                       R8 R0 K6 ["Src"]
       69 GETTABLEKS                       R8 R8 K11 ["Flags"]
       71 GETTABLEKS                       R8 R8 K17 ["getFFlagAvatarSettingsReachHold"]
       73 CALL                             R7 1 1
       74 GETIMPORT                        R8 K5 [require]
       76 GETTABLEKS                       R9 R0 K6 ["Src"]
       78 GETTABLEKS                       R9 R9 K11 ["Flags"]
       80 GETTABLEKS                       R9 R9 K18 ["getFFlagAvatarSettingsTurning"]
       82 CALL                             R8 1 1
       83 DUPTABLE                         R9 K28 [{"bodySettingKeys", "bodySettingAssetIdKeys", "movementSettingKeys", "animationSettingKeys", "animationSettingAssetIdKeys", "accessoriesSettingKeys", "accessoriesSettingAssetIdKeys", "clothingSettingKeys", "clothingSettingAssetIdKeys"}]
       84 NEWTABLE                         R10 0 9
       86 LOADK                            R11 K29 ["bodyScaleSetting"]
       87 LOADK                            R12 K30 ["bodyScaleCustomHeight"]
       88 LOADK                            R13 K31 ["bodyAppearanceSetting"]
       89 LOADK                            R14 K32 ["bodyBuildSetting"]
       90 LOADK                            R15 K33 ["bodyBuildCustomHeight"]
       91 LOADK                            R16 K34 ["bodyBuildCustomWidth"]
       92 LOADK                            R17 K35 ["bodyBuildCustomHead"]
       93 LOADK                            R18 K36 ["bodyBuildCustomBodyType"]
       94 LOADK                            R19 K37 ["bodyBuildCustomProportions"]
       95 SETLIST                          R10 R11 9 [1]
       97 SETTABLEKS                       R10 R9 K19 ["bodySettingKeys"]
       99 NEWTABLE                         R10 0 10
      101 LOADK                            R11 K38 ["bodyAppearanceCustomPartsFace"]
      102 LOADK                            R12 K39 ["bodyAppearanceCustomPartsHead"]
      103 LOADK                            R13 K40 ["bodyAppearanceCustomPartsMood"]
      104 LOADK                            R14 K41 ["bodyAppearanceCustomPartsEyebrow"]
      105 LOADK                            R15 K42 ["bodyAppearanceCustomPartsEyelash"]
      106 LOADK                            R16 K43 ["bodyAppearanceCustomPartsTorso"]
      107 LOADK                            R17 K44 ["bodyAppearanceCustomPartsLeftArm"]
      108 LOADK                            R18 K45 ["bodyAppearanceCustomPartsRightArm"]
      109 LOADK                            R19 K46 ["bodyAppearanceCustomPartsLeftLeg"]
      110 LOADK                            R20 K47 ["bodyAppearanceCustomPartsRightLeg"]
      111 SETLIST                          R10 R11 10 [1]
      113 SETTABLEKS                       R10 R9 K20 ["bodySettingAssetIdKeys"]
      115 NEWTABLE                         R10 0 12
      117 LOADK                            R11 K48 ["collisionSetting"]
      118 LOADK                            R12 K49 ["collisionHitAndTouchDetectionSetting"]
      119 LOADK                            R13 K50 ["collisionMethodSetting"]
      120 LOADK                            R14 K51 ["collisionSizeSetting"]
      121 LOADK                            R15 K52 ["characterControllerModeSetting"]
      122 LOADK                            R16 K53 ["defaultAbilitiesEnableRunningSetting"]
      123 LOADK                            R17 K54 ["defaultAbilitiesEnableJumpingSetting"]
      124 LOADK                            R18 K55 ["defaultAbilitiesEnableSittingSetting"]
      125 LOADK                            R19 K56 ["defaultAbilitiesEnableFallingDownSetting"]
      126 LOADK                            R20 K57 ["defaultAbilitiesEnableGettingUpSetting"]
      127 LOADK                            R21 K58 ["defaultAbilitiesEnableClimbingSetting"]
      128 LOADK                            R22 K59 ["defaultAbilitiesEnableSwimmingSetting"]
      129 SETLIST                          R10 R11 12 [1]
      131 SETTABLEKS                       R10 R9 K21 ["movementSettingKeys"]
      133 NEWTABLE                         R10 0 2
      135 LOADK                            R11 K60 ["animationPacksSetting"]
      136 LOADK                            R12 K61 ["animationClipsSetting"]
      137 SETLIST                          R10 R11 2 [1]
      139 SETTABLEKS                       R10 R9 K22 ["animationSettingKeys"]
      141 NEWTABLE                         R10 0 10
      143 LOADK                            R11 K62 ["animationClipsRunSetting"]
      144 LOADK                            R12 K63 ["animationClipsWalkSetting"]
      145 LOADK                            R13 K64 ["animationClipsFallSetting"]
      146 LOADK                            R14 K65 ["animationClipsJumpSetting"]
      147 LOADK                            R15 K66 ["animationClipsIdleSetting"]
      148 LOADK                            R16 K67 ["animationClipsIdleAlt1Setting"]
      149 LOADK                            R17 K68 ["animationClipsIdleAlt2Setting"]
      150 LOADK                            R18 K69 ["animationClipsSwimSetting"]
      151 LOADK                            R19 K70 ["animationClipsSwimIdleSetting"]
      152 LOADK                            R20 K71 ["animationClipsClimbSetting"]
      153 SETLIST                          R10 R11 10 [1]
      155 SETTABLEKS                       R10 R9 K23 ["animationSettingAssetIdKeys"]
      157 NEWTABLE                         R10 0 7
      159 LOADK                            R11 K72 ["accessoryScaleSetting"]
      160 LOADK                            R12 K73 ["accessoryScaleLimitMethodSetting"]
      161 LOADK                            R13 K74 ["accessoryScaleLimitBoundsSetting"]
      162 LOADK                            R14 K75 ["customAccessoriesSetting"]
      163 LOADK                            R15 K76 ["accessoryBehaviorEnableSoundSetting"]
      164 LOADK                            R16 K77 ["accessoryBehaviorEnableVFXSetting"]
      165 LOADK                            R17 K78 ["accessoryBehaviorEnableEmissivesSetting"]
      166 SETLIST                          R10 R11 7 [1]
      168 SETTABLEKS                       R10 R9 K24 ["accessoriesSettingKeys"]
      170 NEWTABLE                         R10 0 8
      172 LOADK                            R11 K79 ["customAccessoriesHairSetting"]
      173 LOADK                            R12 K80 ["customAccessoriesHeadSetting"]
      174 LOADK                            R13 K81 ["customAccessoriesFaceSetting"]
      175 LOADK                            R14 K82 ["customAccessoriesNeckSetting"]
      176 LOADK                            R15 K83 ["customAccessoriesShoulderSetting"]
      177 LOADK                            R16 K84 ["customAccessoriesFrontSetting"]
      178 LOADK                            R17 K85 ["customAccessoriesBackSetting"]
      179 LOADK                            R18 K86 ["customAccessoriesWaistSetting"]
      180 SETLIST                          R10 R11 8 [1]
      182 SETTABLEKS                       R10 R9 K25 ["accessoriesSettingAssetIdKeys"]
      184 NEWTABLE                         R10 0 3
      186 LOADK                            R11 K87 ["clothingScaleSetting"]
      187 LOADK                            R12 K88 ["clothingScaleLimitBoundsSetting"]
      188 LOADK                            R13 K89 ["customClothingSetting"]
      189 SETLIST                          R10 R11 3 [1]
      191 SETTABLEKS                       R10 R9 K26 ["clothingSettingKeys"]
      193 NEWTABLE                         R10 0 15
      195 LOADK                            R11 K90 ["customClothingTopsSetting"]
      196 LOADK                            R12 K91 ["customClothingTShirtSetting"]
      197 LOADK                            R13 K92 ["customClothingShirtSetting"]
      198 LOADK                            R14 K93 ["customClothingOuterwearSetting"]
      199 LOADK                            R15 K94 ["customClothingJacketSetting"]
      200 LOADK                            R16 K95 ["customClothingSweaterSetting"]
      201 LOADK                            R17 K96 ["customClothingBottomsSetting"]
      202 LOADK                            R18 K97 ["customClothingPantsSetting"]
      203 LOADK                            R19 K98 ["customClothingShortsSetting"]
      204 LOADK                            R20 K99 ["customClothingDressSkirtSetting"]
      205 LOADK                            R21 K100 ["customClothingLeftShoesSetting"]
      206 LOADK                            R22 K101 ["customClothingRightShoesSetting"]
      207 LOADK                            R23 K102 ["customClothingClassicShirtsSetting"]
      208 LOADK                            R24 K103 ["customClothingClassicTShirtsSetting"]
      209 LOADK                            R25 K104 ["customClothingClassicPantsSetting"]
      210 SETLIST                          R10 R11 15 [1]
      212 SETTABLEKS                       R10 R9 K27 ["clothingSettingAssetIdKeys"]
      214 MOVE                             R10 R2
      215 CALL                             R10 0 1
      216 JUMPIFNOT                        R10 ; [+8]
      217 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      219 FASTCALL2K                       TABLE_INSERT R11 K105 ; [+4]
      221 LOADK                            R12 K105 ["collisionBodyPartsCollidableOnDeathSetting"]
      222 GETIMPORT                        R10 K108 [table.insert]
      224 CALL                             R10 2 0
      225 MOVE                             R10 R4
      226 CALL                             R10 0 1
      227 JUMPIFNOT                        R10 ; [+8]
      228 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      230 FASTCALL2K                       TABLE_INSERT R11 K109 ; [+4]
      232 LOADK                            R12 K109 ["collisionHitboxSizeSetting"]
      233 GETIMPORT                        R10 K108 [table.insert]
      235 CALL                             R10 2 0
      236 MOVE                             R10 R5
      237 CALL                             R10 0 1
      238 JUMPIFNOT                        R10 ; [+8]
      239 GETTABLEKS                       R11 R9 K24 ["accessoriesSettingKeys"]
      241 FASTCALL2K                       TABLE_INSERT R11 K110 ; [+4]
      243 LOADK                            R12 K110 ["accessoryBehaviorEnableSpawnEffectsSetting"]
      244 GETIMPORT                        R10 K108 [table.insert]
      246 CALL                             R10 2 0
      247 MOVE                             R10 R6
      248 CALL                             R10 0 1
      249 JUMPIFNOT                        R10 ; [+16]
      250 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      252 FASTCALL2K                       TABLE_INSERT R11 K111 ; [+4]
      254 LOADK                            R12 K111 ["defaultAbilitiesEnableCrouchingSetting"]
      255 GETIMPORT                        R10 K108 [table.insert]
      257 CALL                             R10 2 0
      258 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      260 FASTCALL2K                       TABLE_INSERT R11 K112 ; [+4]
      262 LOADK                            R12 K112 ["defaultAbilitiesEnableSprintingSetting"]
      263 GETIMPORT                        R10 K108 [table.insert]
      265 CALL                             R10 2 0
      266 MOVE                             R10 R8
      267 CALL                             R10 0 1
      268 JUMPIFNOT                        R10 ; [+8]
      269 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      271 FASTCALL2K                       TABLE_INSERT R11 K113 ; [+4]
      273 LOADK                            R12 K113 ["defaultAbilitiesEnableTurningSetting"]
      274 GETIMPORT                        R10 K108 [table.insert]
      276 CALL                             R10 2 0
      277 MOVE                             R10 R3
      278 CALL                             R10 0 1
      279 JUMPIFNOT                        R10 ; [+8]
      280 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      282 FASTCALL2K                       TABLE_INSERT R11 K114 ; [+4]
      284 LOADK                            R12 K114 ["highFidelityMotionEnabledSetting"]
      285 GETIMPORT                        R10 K108 [table.insert]
      287 CALL                             R10 2 0
      288 MOVE                             R10 R7
      289 CALL                             R10 0 1
      290 JUMPIFNOT                        R10 ; [+16]
      291 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      293 FASTCALL2K                       TABLE_INSERT R11 K115 ; [+4]
      295 LOADK                            R12 K115 ["defaultAbilitiesEnableHoldingSetting"]
      296 GETIMPORT                        R10 K108 [table.insert]
      298 CALL                             R10 2 0
      299 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      301 FASTCALL2K                       TABLE_INSERT R11 K116 ; [+4]
      303 LOADK                            R12 K116 ["defaultAbilitiesEnableReachingSetting"]
      304 GETIMPORT                        R10 K108 [table.insert]
      306 CALL                             R10 2 0
      307 RETURN                           R9 1
