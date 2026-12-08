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
       17 JUMPIFNOT                        R0 ; [+60]
       18 DUPTABLE                         R0 K14 [{[1], ["collisionHitAndTouchDetectionSetting"], ["collisionMethodSetting"], ["collisionSizeSetting"] = {0, 0, 0}, ["characterControllerModeSetting"], ["defaultAbilitiesEnableClimbingSetting"] = True, ["defaultAbilitiesEnableFallingDownSetting"] = True, ["defaultAbilitiesEnableGettingUpSetting"] = True, ["defaultAbilitiesEnableJumpingSetting"] = True, ["defaultAbilitiesEnableRunningSetting"] = True, ["defaultAbilitiesEnableSittingSetting"] = True, ["defaultAbilitiesEnableSwimmingSetting"] = True}]
       19 GETIMPORT                        R1 K18 [Enum.AvatarSettingsCollisionMode.Default]
       21 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
       23 GETIMPORT                        R1 K21 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
       25 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
       27 GETIMPORT                        R1 K24 [Enum.AvatarSettingsLegacyCollisionMode.InnerBoxColliders]
       29 SETTABLEKS                       R1 R0 K2 ["collisionMethodSetting"]
       31 GETIMPORT                        R1 K27 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       33 SETTABLEKS                       R1 R0 K5 ["characterControllerModeSetting"]
       35 GETUPVAL                         R1 3
       36 CALL                             R1 0 1
       37 JUMPIFNOT                        R1 ; [+3]
       38 LOADB                            R1 1
       39 SETTABLEKS                       R1 R0 K28 ["collisionBodyPartsCollidableOnDeathSetting"]
       41 GETUPVAL                         R1 4
       42 CALL                             R1 0 1
       43 JUMPIFNOT                        R1 ; [+3]
       44 LOADK                            R1 K4 [{0, 0, 0}]
       45 SETTABLEKS                       R1 R0 K29 ["collisionHitboxSizeSetting"]
       47 GETUPVAL                         R1 1
       48 CALL                             R1 0 1
       49 JUMPIFNOT                        R1 ; [+6]
       50 LOADB                            R1 1
       51 SETTABLEKS                       R1 R0 K30 ["defaultAbilitiesEnableCrouchingSetting"]
       53 LOADB                            R1 1
       54 SETTABLEKS                       R1 R0 K31 ["defaultAbilitiesEnableSprintingSetting"]
       56 GETUPVAL                         R1 2
       57 CALL                             R1 0 1
       58 JUMPIFNOT                        R1 ; [+3]
       59 LOADB                            R1 1
       60 SETTABLEKS                       R1 R0 K32 ["defaultAbilitiesEnableTurningSetting"]
       62 GETUPVAL                         R1 5
       63 CALL                             R1 0 1
       64 JUMPIFNOT                        R1 ; [+3]
       65 LOADB                            R1 0
       66 SETTABLEKS                       R1 R0 K33 ["highFidelityMotionEnabledSetting"]
       68 GETUPVAL                         R1 0
       69 CALL                             R1 0 1
       70 JUMPIFNOT                        R1 ; [+6]
       71 LOADB                            R1 1
       72 SETTABLEKS                       R1 R0 K34 ["defaultAbilitiesEnableHoldingSetting"]
       74 LOADB                            R1 1
       75 SETTABLEKS                       R1 R0 K35 ["defaultAbilitiesEnableReachingSetting"]
       77 RETURN                           R0 1
       78 DUPTABLE                         R0 K36 [{[1], ["collisionHitAndTouchDetectionSetting"], ["collisionMethodSetting"], ["collisionSizeSetting"] = {0, 0, 0}, ["characterControllerModeSetting"], ["defaultAbilitiesEnableRunningSetting"] = True, ["defaultAbilitiesEnableJumpingSetting"] = True, ["defaultAbilitiesEnableSittingSetting"] = True, ["defaultAbilitiesEnableFallingDownSetting"] = True, ["defaultAbilitiesEnableGettingUpSetting"] = True, ["defaultAbilitiesEnableClimbingSetting"] = True, ["defaultAbilitiesEnableSwimmingSetting"] = True}]
       79 GETIMPORT                        R1 K18 [Enum.AvatarSettingsCollisionMode.Default]
       81 SETTABLEKS                       R1 R0 K0 ["collisionSetting"]
       83 GETIMPORT                        R1 K21 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
       85 SETTABLEKS                       R1 R0 K1 ["collisionHitAndTouchDetectionSetting"]
       87 GETIMPORT                        R1 K24 [Enum.AvatarSettingsLegacyCollisionMode.InnerBoxColliders]
       89 SETTABLEKS                       R1 R0 K2 ["collisionMethodSetting"]
       91 GETIMPORT                        R1 K27 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       93 SETTABLEKS                       R1 R0 K5 ["characterControllerModeSetting"]
       95 RETURN                           R0 1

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
