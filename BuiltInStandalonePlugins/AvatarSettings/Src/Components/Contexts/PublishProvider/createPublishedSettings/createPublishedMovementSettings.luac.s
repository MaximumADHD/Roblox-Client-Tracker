PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+15]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 JUMPIF                           R0 ; [+12]
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 1
        8 JUMPIF                           R0 ; [+9]
        9 GETUPVAL                         R0 3
       10 CALL                             R0 0 1
       11 JUMPIF                           R0 ; [+6]
       12 GETUPVAL                         R0 4
       13 CALL                             R0 0 1
       14 JUMPIF                           R0 ; [+3]
       15 GETUPVAL                         R0 5
       16 CALL                             R0 0 1
       17 JUMPIFNOT                        R0 ; [+56]
       18 DUPTABLE                         R0 K13 [{[1], ["collisionHitAndTouchDetectionSetting"], ["collisionSizeSetting"] = {0, 0, 0}, ["characterControllerModeSetting"], ["defaultAbilitiesEnableClimbingSetting"] = True, ["defaultAbilitiesEnableFallingDownSetting"] = True, ["defaultAbilitiesEnableGettingUpSetting"] = True, ["defaultAbilitiesEnableJumpingSetting"] = True, ["defaultAbilitiesEnableRunningSetting"] = True, ["defaultAbilitiesEnableSittingSetting"] = True, ["defaultAbilitiesEnableSwimmingSetting"] = True}]
       19 GETIMPORT                        R1 K17 [Enum.AvatarSettingsCollisionMode.Default]
       21 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
       23 GETIMPORT                        R1 K20 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
       25 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
       27 GETIMPORT                        R1 K23 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       29 SETTABLEKS                       R1 R0 K4 ["characterControllerModeSetting"]
       31 GETUPVAL                         R1 3
       32 CALL                             R1 0 1
       33 JUMPIFNOT                        R1 ; [+3]
       34 LOADB                            R1 1
       35 SETTABLEKS                       R1 R0 K24 ["collisionBodyPartsCollidableOnDeathSetting"]
       37 GETUPVAL                         R1 4
       38 CALL                             R1 0 1
       39 JUMPIFNOT                        R1 ; [+3]
       40 LOADK                            R1 K3 [{0, 0, 0}]
       41 SETTABLEKS                       R1 R0 K25 ["collisionHitboxSizeSetting"]
       43 GETUPVAL                         R1 1
       44 CALL                             R1 0 1
       45 JUMPIFNOT                        R1 ; [+6]
       46 LOADB                            R1 1
       47 SETTABLEKS                       R1 R0 K26 ["defaultAbilitiesEnableCrouchingSetting"]
       49 LOADB                            R1 1
       50 SETTABLEKS                       R1 R0 K27 ["defaultAbilitiesEnableSprintingSetting"]
       52 GETUPVAL                         R1 2
       53 CALL                             R1 0 1
       54 JUMPIFNOT                        R1 ; [+3]
       55 LOADB                            R1 1
       56 SETTABLEKS                       R1 R0 K28 ["defaultAbilitiesEnableTurningSetting"]
       58 GETUPVAL                         R1 5
       59 CALL                             R1 0 1
       60 JUMPIFNOT                        R1 ; [+3]
       61 LOADB                            R1 0
       62 SETTABLEKS                       R1 R0 K29 ["highFidelityMotionEnabledSetting"]
       64 GETUPVAL                         R1 0
       65 CALL                             R1 0 1
       66 JUMPIFNOT                        R1 ; [+6]
       67 LOADB                            R1 1
       68 SETTABLEKS                       R1 R0 K30 ["defaultAbilitiesEnableHoldingSetting"]
       70 LOADB                            R1 1
       71 SETTABLEKS                       R1 R0 K31 ["defaultAbilitiesEnableReachingSetting"]
       73 RETURN                           R0 1
       74 DUPTABLE                         R0 K32 [{[1], ["collisionHitAndTouchDetectionSetting"], ["collisionSizeSetting"] = {0, 0, 0}, ["characterControllerModeSetting"], ["defaultAbilitiesEnableRunningSetting"] = True, ["defaultAbilitiesEnableJumpingSetting"] = True, ["defaultAbilitiesEnableSittingSetting"] = True, ["defaultAbilitiesEnableFallingDownSetting"] = True, ["defaultAbilitiesEnableGettingUpSetting"] = True, ["defaultAbilitiesEnableClimbingSetting"] = True, ["defaultAbilitiesEnableSwimmingSetting"] = True}]
       75 GETIMPORT                        R1 K17 [Enum.AvatarSettingsCollisionMode.Default]
       77 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
       79 GETIMPORT                        R1 K20 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
       81 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
       83 GETIMPORT                        R1 K23 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       85 SETTABLEKS                       R1 R0 K4 ["characterControllerModeSetting"]
       87 RETURN                           R0 1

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
       53 GETTABLEKS                       R6 R6 K15 ["getFFlagAvatarSettingsCrouchSprintStrafe"]
       55 CALL                             R5 1 1
       56 GETIMPORT                        R6 K5 [require]
       58 GETTABLEKS                       R7 R0 K6 ["Src"]
       60 GETTABLEKS                       R7 R7 K11 ["Flags"]
       62 GETTABLEKS                       R7 R7 K16 ["getFFlagAvatarSettingsReachHold"]
       64 CALL                             R6 1 1
       65 GETIMPORT                        R7 K5 [require]
       67 GETTABLEKS                       R8 R0 K6 ["Src"]
       69 GETTABLEKS                       R8 R8 K11 ["Flags"]
       71 GETTABLEKS                       R8 R8 K17 ["getFFlagAvatarSettingsTurning"]
       73 CALL                             R7 1 1
       74 NEWTABLE                         R8 1 0
       76 DUPCLOSURE                       R9 K18 [PROTO_0]
       77 CAPTURE                          VAL R6
       78 CAPTURE                          VAL R5
       79 CAPTURE                          VAL R7
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R4
       82 CAPTURE                          VAL R3
       83 SETTABLEKS                       R9 R8 K19 ["primaryPreset"]
       85 RETURN                           R8 1
