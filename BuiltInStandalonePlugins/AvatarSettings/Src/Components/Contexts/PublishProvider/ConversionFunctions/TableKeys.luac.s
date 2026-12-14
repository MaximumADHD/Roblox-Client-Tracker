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
       99 NEWTABLE                         R10 0 9
      101 LOADK                            R11 K38 ["bodyAppearanceCustomPartsHead"]
      102 LOADK                            R12 K39 ["bodyAppearanceCustomPartsMood"]
      103 LOADK                            R13 K40 ["bodyAppearanceCustomPartsEyebrow"]
      104 LOADK                            R14 K41 ["bodyAppearanceCustomPartsEyelash"]
      105 LOADK                            R15 K42 ["bodyAppearanceCustomPartsTorso"]
      106 LOADK                            R16 K43 ["bodyAppearanceCustomPartsLeftArm"]
      107 LOADK                            R17 K44 ["bodyAppearanceCustomPartsRightArm"]
      108 LOADK                            R18 K45 ["bodyAppearanceCustomPartsLeftLeg"]
      109 LOADK                            R19 K46 ["bodyAppearanceCustomPartsRightLeg"]
      110 SETLIST                          R10 R11 9 [1]
      112 SETTABLEKS                       R10 R9 K20 ["bodySettingAssetIdKeys"]
      114 NEWTABLE                         R10 0 11
      116 LOADK                            R11 K47 ["collisionSetting"]
      117 LOADK                            R12 K48 ["collisionHitAndTouchDetectionSetting"]
      118 LOADK                            R13 K49 ["collisionSizeSetting"]
      119 LOADK                            R14 K50 ["characterControllerModeSetting"]
      120 LOADK                            R15 K51 ["defaultAbilitiesEnableRunningSetting"]
      121 LOADK                            R16 K52 ["defaultAbilitiesEnableJumpingSetting"]
      122 LOADK                            R17 K53 ["defaultAbilitiesEnableSittingSetting"]
      123 LOADK                            R18 K54 ["defaultAbilitiesEnableFallingDownSetting"]
      124 LOADK                            R19 K55 ["defaultAbilitiesEnableGettingUpSetting"]
      125 LOADK                            R20 K56 ["defaultAbilitiesEnableClimbingSetting"]
      126 LOADK                            R21 K57 ["defaultAbilitiesEnableSwimmingSetting"]
      127 SETLIST                          R10 R11 11 [1]
      129 SETTABLEKS                       R10 R9 K21 ["movementSettingKeys"]
      131 NEWTABLE                         R10 0 2
      133 LOADK                            R11 K58 ["animationPacksSetting"]
      134 LOADK                            R12 K59 ["animationClipsSetting"]
      135 SETLIST                          R10 R11 2 [1]
      137 SETTABLEKS                       R10 R9 K22 ["animationSettingKeys"]
      139 NEWTABLE                         R10 0 9
      141 LOADK                            R11 K60 ["animationClipsRunSetting"]
      142 LOADK                            R12 K61 ["animationClipsWalkSetting"]
      143 LOADK                            R13 K62 ["animationClipsFallSetting"]
      144 LOADK                            R14 K63 ["animationClipsJumpSetting"]
      145 LOADK                            R15 K64 ["animationClipsIdleSetting"]
      146 LOADK                            R16 K65 ["animationClipsIdleAlt1Setting"]
      147 LOADK                            R17 K66 ["animationClipsSwimSetting"]
      148 LOADK                            R18 K67 ["animationClipsSwimIdleSetting"]
      149 LOADK                            R19 K68 ["animationClipsClimbSetting"]
      150 SETLIST                          R10 R11 9 [1]
      152 SETTABLEKS                       R10 R9 K23 ["animationSettingAssetIdKeys"]
      154 NEWTABLE                         R10 0 7
      156 LOADK                            R11 K69 ["accessoryScaleSetting"]
      157 LOADK                            R12 K70 ["accessoryScaleLimitMethodSetting"]
      158 LOADK                            R13 K71 ["accessoryScaleLimitBoundsSetting"]
      159 LOADK                            R14 K72 ["customAccessoriesSetting"]
      160 LOADK                            R15 K73 ["accessoryBehaviorEnableSoundSetting"]
      161 LOADK                            R16 K74 ["accessoryBehaviorEnableVFXSetting"]
      162 LOADK                            R17 K75 ["accessoryBehaviorEnableEmissivesSetting"]
      163 SETLIST                          R10 R11 7 [1]
      165 SETTABLEKS                       R10 R9 K24 ["accessoriesSettingKeys"]
      167 NEWTABLE                         R10 0 8
      169 LOADK                            R11 K76 ["customAccessoriesHairSetting"]
      170 LOADK                            R12 K77 ["customAccessoriesHeadSetting"]
      171 LOADK                            R13 K78 ["customAccessoriesFaceSetting"]
      172 LOADK                            R14 K79 ["customAccessoriesNeckSetting"]
      173 LOADK                            R15 K80 ["customAccessoriesShoulderSetting"]
      174 LOADK                            R16 K81 ["customAccessoriesFrontSetting"]
      175 LOADK                            R17 K82 ["customAccessoriesBackSetting"]
      176 LOADK                            R18 K83 ["customAccessoriesWaistSetting"]
      177 SETLIST                          R10 R11 8 [1]
      179 SETTABLEKS                       R10 R9 K25 ["accessoriesSettingAssetIdKeys"]
      181 NEWTABLE                         R10 0 3
      183 LOADK                            R11 K84 ["clothingScaleSetting"]
      184 LOADK                            R12 K85 ["clothingScaleLimitBoundsSetting"]
      185 LOADK                            R13 K86 ["customClothingSetting"]
      186 SETLIST                          R10 R11 3 [1]
      188 SETTABLEKS                       R10 R9 K26 ["clothingSettingKeys"]
      190 NEWTABLE                         R10 0 15
      192 LOADK                            R11 K87 ["customClothingTopsSetting"]
      193 LOADK                            R12 K88 ["customClothingTShirtSetting"]
      194 LOADK                            R13 K89 ["customClothingShirtSetting"]
      195 LOADK                            R14 K90 ["customClothingOuterwearSetting"]
      196 LOADK                            R15 K91 ["customClothingJacketSetting"]
      197 LOADK                            R16 K92 ["customClothingSweaterSetting"]
      198 LOADK                            R17 K93 ["customClothingBottomsSetting"]
      199 LOADK                            R18 K94 ["customClothingPantsSetting"]
      200 LOADK                            R19 K95 ["customClothingShortsSetting"]
      201 LOADK                            R20 K96 ["customClothingDressSkirtSetting"]
      202 LOADK                            R21 K97 ["customClothingLeftShoesSetting"]
      203 LOADK                            R22 K98 ["customClothingRightShoesSetting"]
      204 LOADK                            R23 K99 ["customClothingClassicShirtsSetting"]
      205 LOADK                            R24 K100 ["customClothingClassicTShirtsSetting"]
      206 LOADK                            R25 K101 ["customClothingClassicPantsSetting"]
      207 SETLIST                          R10 R11 15 [1]
      209 SETTABLEKS                       R10 R9 K27 ["clothingSettingAssetIdKeys"]
      211 MOVE                             R10 R2
      212 CALL                             R10 0 1
      213 JUMPIFNOT                        R10 ; [+8]
      214 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      216 FASTCALL2K                       TABLE_INSERT R11 K102 ; [+4]
      218 LOADK                            R12 K102 ["collisionBodyPartsCollidableOnDeathSetting"]
      219 GETIMPORT                        R10 K105 [table.insert]
      221 CALL                             R10 2 0
      222 MOVE                             R10 R4
      223 CALL                             R10 0 1
      224 JUMPIFNOT                        R10 ; [+8]
      225 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      227 FASTCALL2K                       TABLE_INSERT R11 K106 ; [+4]
      229 LOADK                            R12 K106 ["collisionHitboxSizeSetting"]
      230 GETIMPORT                        R10 K105 [table.insert]
      232 CALL                             R10 2 0
      233 MOVE                             R10 R5
      234 CALL                             R10 0 1
      235 JUMPIFNOT                        R10 ; [+8]
      236 GETTABLEKS                       R11 R9 K24 ["accessoriesSettingKeys"]
      238 FASTCALL2K                       TABLE_INSERT R11 K107 ; [+4]
      240 LOADK                            R12 K107 ["accessoryBehaviorEnableSpawnEffectsSetting"]
      241 GETIMPORT                        R10 K105 [table.insert]
      243 CALL                             R10 2 0
      244 MOVE                             R10 R6
      245 CALL                             R10 0 1
      246 JUMPIFNOT                        R10 ; [+16]
      247 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      249 FASTCALL2K                       TABLE_INSERT R11 K108 ; [+4]
      251 LOADK                            R12 K108 ["defaultAbilitiesEnableCrouchingSetting"]
      252 GETIMPORT                        R10 K105 [table.insert]
      254 CALL                             R10 2 0
      255 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      257 FASTCALL2K                       TABLE_INSERT R11 K109 ; [+4]
      259 LOADK                            R12 K109 ["defaultAbilitiesEnableSprintingSetting"]
      260 GETIMPORT                        R10 K105 [table.insert]
      262 CALL                             R10 2 0
      263 MOVE                             R10 R8
      264 CALL                             R10 0 1
      265 JUMPIFNOT                        R10 ; [+8]
      266 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      268 FASTCALL2K                       TABLE_INSERT R11 K110 ; [+4]
      270 LOADK                            R12 K110 ["defaultAbilitiesEnableTurningSetting"]
      271 GETIMPORT                        R10 K105 [table.insert]
      273 CALL                             R10 2 0
      274 MOVE                             R10 R3
      275 CALL                             R10 0 1
      276 JUMPIFNOT                        R10 ; [+8]
      277 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      279 FASTCALL2K                       TABLE_INSERT R11 K111 ; [+4]
      281 LOADK                            R12 K111 ["highFidelityMotionEnabledSetting"]
      282 GETIMPORT                        R10 K105 [table.insert]
      284 CALL                             R10 2 0
      285 MOVE                             R10 R7
      286 CALL                             R10 0 1
      287 JUMPIFNOT                        R10 ; [+16]
      288 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      290 FASTCALL2K                       TABLE_INSERT R11 K112 ; [+4]
      292 LOADK                            R12 K112 ["defaultAbilitiesEnableHoldingSetting"]
      293 GETIMPORT                        R10 K105 [table.insert]
      295 CALL                             R10 2 0
      296 GETTABLEKS                       R11 R9 K21 ["movementSettingKeys"]
      298 FASTCALL2K                       TABLE_INSERT R11 K113 ; [+4]
      300 LOADK                            R12 K113 ["defaultAbilitiesEnableReachingSetting"]
      301 GETIMPORT                        R10 K105 [table.insert]
      303 CALL                             R10 2 0
      304 RETURN                           R9 1
