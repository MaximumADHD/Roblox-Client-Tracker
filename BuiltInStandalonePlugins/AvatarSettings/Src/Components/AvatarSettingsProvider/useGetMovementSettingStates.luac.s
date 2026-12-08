PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["PlayerSettingPresetValues"]
        3 NEWTABLE                         R2 32 0
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R4 R1 K1 ["collisionSetting"]
        8 GETUPVAL                         R5 2
        9 MOVE                             R6 R0
       10 GETUPVAL                         R7 3
       11 GETTABLEKS                       R7 R7 K1 ["collisionSetting"]
       13 CALL                             R5 2 -1
       14 CALL                             R3 -1 1
       15 SETTABLEKS                       R3 R2 K1 ["collisionSetting"]
       17 GETUPVAL                         R3 1
       18 GETIMPORT                        R4 K5 [Enum.AvatarSettingsHitAndTouchDetectionMode.UseCollider]
       20 GETUPVAL                         R5 2
       21 MOVE                             R6 R0
       22 GETUPVAL                         R7 3
       23 GETTABLEKS                       R7 R7 K6 ["collisionHitAndTouchDetectionSetting"]
       25 CALL                             R5 2 -1
       26 CALL                             R3 -1 1
       27 SETTABLEKS                       R3 R2 K6 ["collisionHitAndTouchDetectionSetting"]
       29 GETUPVAL                         R3 1
       30 GETIMPORT                        R4 K9 [Enum.AvatarSettingsLegacyCollisionMode.InnerBoxColliders]
       32 GETUPVAL                         R5 2
       33 MOVE                             R6 R0
       34 GETUPVAL                         R7 3
       35 GETTABLEKS                       R7 R7 K10 ["collisionMethodSetting"]
       37 CALL                             R5 2 -1
       38 CALL                             R3 -1 1
       39 SETTABLEKS                       R3 R2 K10 ["collisionMethodSetting"]
       41 GETUPVAL                         R3 1
       42 LOADK                            R4 K11 [{2, 4, 1}]
       43 GETUPVAL                         R5 2
       44 MOVE                             R6 R0
       45 GETUPVAL                         R7 3
       46 GETTABLEKS                       R7 R7 K12 ["collisionSizeSetting"]
       48 CALL                             R5 2 -1
       49 CALL                             R3 -1 1
       50 SETTABLEKS                       R3 R2 K12 ["collisionSizeSetting"]
       52 GETUPVAL                         R3 4
       53 CALL                             R3 0 1
       54 JUMPIFNOT                        R3 ; [+11]
       55 GETUPVAL                         R3 1
       56 LOADB                            R4 1
       57 GETUPVAL                         R5 2
       58 MOVE                             R6 R0
       59 GETUPVAL                         R7 3
       60 GETTABLEKS                       R7 R7 K13 ["collisionBodyPartsCollidableOnDeathSetting"]
       62 CALL                             R5 2 -1
       63 CALL                             R3 -1 1
       64 SETTABLEKS                       R3 R2 K13 ["collisionBodyPartsCollidableOnDeathSetting"]
       66 GETUPVAL                         R3 5
       67 CALL                             R3 0 1
       68 JUMPIFNOT                        R3 ; [+11]
       69 GETUPVAL                         R3 1
       70 LOADK                            R4 K14 [{2, 5.5, 1}]
       71 GETUPVAL                         R5 2
       72 MOVE                             R6 R0
       73 GETUPVAL                         R7 3
       74 GETTABLEKS                       R7 R7 K15 ["collisionHitboxSizeSetting"]
       76 CALL                             R5 2 -1
       77 CALL                             R3 -1 1
       78 SETTABLEKS                       R3 R2 K15 ["collisionHitboxSizeSetting"]
       80 GETUPVAL                         R3 1
       81 GETIMPORT                        R4 K18 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       83 GETUPVAL                         R5 2
       84 MOVE                             R6 R0
       85 GETUPVAL                         R7 3
       86 GETTABLEKS                       R7 R7 K19 ["characterControllerModeSetting"]
       88 CALL                             R5 2 -1
       89 CALL                             R3 -1 1
       90 SETTABLEKS                       R3 R2 K19 ["characterControllerModeSetting"]
       92 GETUPVAL                         R3 6
       93 CALL                             R3 0 1
       94 JUMPIFNOT                        R3 ; [+11]
       95 GETUPVAL                         R3 1
       96 LOADB                            R4 0
       97 GETUPVAL                         R5 2
       98 MOVE                             R6 R0
       99 GETUPVAL                         R7 3
      100 GETTABLEKS                       R7 R7 K20 ["highFidelityMotionEnabledSetting"]
      102 CALL                             R5 2 -1
      103 CALL                             R3 -1 1
      104 SETTABLEKS                       R3 R2 K20 ["highFidelityMotionEnabledSetting"]
      106 GETUPVAL                         R3 1
      107 LOADB                            R4 1
      108 GETUPVAL                         R5 2
      109 MOVE                             R6 R0
      110 GETUPVAL                         R7 3
      111 GETTABLEKS                       R7 R7 K21 ["defaultAbilitiesEnableRunningSetting"]
      113 CALL                             R5 2 -1
      114 CALL                             R3 -1 1
      115 SETTABLEKS                       R3 R2 K21 ["defaultAbilitiesEnableRunningSetting"]
      117 GETUPVAL                         R3 1
      118 LOADB                            R4 1
      119 GETUPVAL                         R5 2
      120 MOVE                             R6 R0
      121 GETUPVAL                         R7 3
      122 GETTABLEKS                       R7 R7 K22 ["defaultAbilitiesEnableJumpingSetting"]
      124 CALL                             R5 2 -1
      125 CALL                             R3 -1 1
      126 SETTABLEKS                       R3 R2 K22 ["defaultAbilitiesEnableJumpingSetting"]
      128 GETUPVAL                         R3 1
      129 LOADB                            R4 1
      130 GETUPVAL                         R5 2
      131 MOVE                             R6 R0
      132 GETUPVAL                         R7 3
      133 GETTABLEKS                       R7 R7 K23 ["defaultAbilitiesEnableSittingSetting"]
      135 CALL                             R5 2 -1
      136 CALL                             R3 -1 1
      137 SETTABLEKS                       R3 R2 K23 ["defaultAbilitiesEnableSittingSetting"]
      139 GETUPVAL                         R3 1
      140 LOADB                            R4 1
      141 GETUPVAL                         R5 2
      142 MOVE                             R6 R0
      143 GETUPVAL                         R7 3
      144 GETTABLEKS                       R7 R7 K24 ["defaultAbilitiesEnableFallingDownSetting"]
      146 CALL                             R5 2 -1
      147 CALL                             R3 -1 1
      148 SETTABLEKS                       R3 R2 K24 ["defaultAbilitiesEnableFallingDownSetting"]
      150 GETUPVAL                         R3 1
      151 LOADB                            R4 1
      152 GETUPVAL                         R5 2
      153 MOVE                             R6 R0
      154 GETUPVAL                         R7 3
      155 GETTABLEKS                       R7 R7 K25 ["defaultAbilitiesEnableGettingUpSetting"]
      157 CALL                             R5 2 -1
      158 CALL                             R3 -1 1
      159 SETTABLEKS                       R3 R2 K25 ["defaultAbilitiesEnableGettingUpSetting"]
      161 GETUPVAL                         R3 1
      162 LOADB                            R4 1
      163 GETUPVAL                         R5 2
      164 MOVE                             R6 R0
      165 GETUPVAL                         R7 3
      166 GETTABLEKS                       R7 R7 K26 ["defaultAbilitiesEnableClimbingSetting"]
      168 CALL                             R5 2 -1
      169 CALL                             R3 -1 1
      170 SETTABLEKS                       R3 R2 K26 ["defaultAbilitiesEnableClimbingSetting"]
      172 GETUPVAL                         R3 1
      173 LOADB                            R4 1
      174 GETUPVAL                         R5 2
      175 MOVE                             R6 R0
      176 GETUPVAL                         R7 3
      177 GETTABLEKS                       R7 R7 K27 ["defaultAbilitiesEnableSwimmingSetting"]
      179 CALL                             R5 2 -1
      180 CALL                             R3 -1 1
      181 SETTABLEKS                       R3 R2 K27 ["defaultAbilitiesEnableSwimmingSetting"]
      183 GETUPVAL                         R3 7
      184 CALL                             R3 0 1
      185 JUMPIFNOT                        R3 ; [+22]
      186 GETUPVAL                         R3 1
      187 LOADB                            R4 1
      188 GETUPVAL                         R5 2
      189 MOVE                             R6 R0
      190 GETUPVAL                         R7 3
      191 GETTABLEKS                       R7 R7 K28 ["defaultAbilitiesEnableCrouchingSetting"]
      193 CALL                             R5 2 -1
      194 CALL                             R3 -1 1
      195 SETTABLEKS                       R3 R2 K28 ["defaultAbilitiesEnableCrouchingSetting"]
      197 GETUPVAL                         R3 1
      198 LOADB                            R4 1
      199 GETUPVAL                         R5 2
      200 MOVE                             R6 R0
      201 GETUPVAL                         R7 3
      202 GETTABLEKS                       R7 R7 K29 ["defaultAbilitiesEnableSprintingSetting"]
      204 CALL                             R5 2 -1
      205 CALL                             R3 -1 1
      206 SETTABLEKS                       R3 R2 K29 ["defaultAbilitiesEnableSprintingSetting"]
      208 GETUPVAL                         R3 8
      209 CALL                             R3 0 1
      210 JUMPIFNOT                        R3 ; [+11]
      211 GETUPVAL                         R3 1
      212 LOADB                            R4 1
      213 GETUPVAL                         R5 2
      214 MOVE                             R6 R0
      215 GETUPVAL                         R7 3
      216 GETTABLEKS                       R7 R7 K30 ["defaultAbilitiesEnableTurningSetting"]
      218 CALL                             R5 2 -1
      219 CALL                             R3 -1 1
      220 SETTABLEKS                       R3 R2 K30 ["defaultAbilitiesEnableTurningSetting"]
      222 GETUPVAL                         R3 9
      223 CALL                             R3 0 1
      224 JUMPIFNOT                        R3 ; [+22]
      225 GETUPVAL                         R3 1
      226 LOADB                            R4 1
      227 GETUPVAL                         R5 2
      228 MOVE                             R6 R0
      229 GETUPVAL                         R7 3
      230 GETTABLEKS                       R7 R7 K31 ["defaultAbilitiesEnableHoldingSetting"]
      232 CALL                             R5 2 -1
      233 CALL                             R3 -1 1
      234 SETTABLEKS                       R3 R2 K31 ["defaultAbilitiesEnableHoldingSetting"]
      236 GETUPVAL                         R3 1
      237 LOADB                            R4 1
      238 GETUPVAL                         R5 2
      239 MOVE                             R6 R0
      240 GETUPVAL                         R7 3
      241 GETTABLEKS                       R7 R7 K32 ["defaultAbilitiesEnableReachingSetting"]
      243 CALL                             R5 2 -1
      244 CALL                             R3 -1 1
      245 SETTABLEKS                       R3 R2 K32 ["defaultAbilitiesEnableReachingSetting"]
      247 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AvatarPresetValues"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Util"]
       22 GETTABLEKS                       R3 R3 K9 ["AvatarSettingsProviderTypes"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K10 ["Flags"]
       31 GETTABLEKS                       R4 R4 K11 ["getEngineFeatureAvatarSettingsBodyPartsCollidableOnDeath"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K10 ["Flags"]
       40 GETTABLEKS                       R5 R5 K12 ["getEngineFeatureAvatarSettingsHighFidelityMotion"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K6 ["Src"]
       47 GETTABLEKS                       R6 R6 K10 ["Flags"]
       49 GETTABLEKS                       R6 R6 K13 ["getEngineFeatureAvatarSettingsHitbox"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K5 [require]
       54 GETTABLEKS                       R7 R0 K6 ["Src"]
       56 GETTABLEKS                       R7 R7 K10 ["Flags"]
       58 GETTABLEKS                       R7 R7 K14 ["getFFlagAvatarSettingsCrouchSprintStrafe"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K6 ["Src"]
       65 GETTABLEKS                       R8 R8 K10 ["Flags"]
       67 GETTABLEKS                       R8 R8 K15 ["getFFlagAvatarSettingsReachHold"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K5 [require]
       72 GETTABLEKS                       R9 R0 K6 ["Src"]
       74 GETTABLEKS                       R9 R9 K10 ["Flags"]
       76 GETTABLEKS                       R9 R9 K16 ["getFFlagAvatarSettingsTurning"]
       78 CALL                             R8 1 1
       79 GETIMPORT                        R9 K5 [require]
       81 GETTABLEKS                       R10 R0 K6 ["Src"]
       83 GETTABLEKS                       R10 R10 K7 ["Util"]
       85 GETTABLEKS                       R10 R10 K17 ["InvokeKeys"]
       87 CALL                             R9 1 1
       88 GETIMPORT                        R10 K5 [require]
       90 GETTABLEKS                       R11 R0 K6 ["Src"]
       92 GETTABLEKS                       R11 R11 K7 ["Util"]
       94 GETTABLEKS                       R11 R11 K18 ["settingUtil"]
       96 CALL                             R10 1 1
       97 GETTABLEKS                       R11 R10 K19 ["useSetting"]
       99 GETTABLEKS                       R12 R10 K20 ["createInvokeArgs"]
      101 DUPCLOSURE                       R13 K21 [PROTO_0]
      102 CAPTURE                          VAL R1
      103 CAPTURE                          VAL R11
      104 CAPTURE                          VAL R12
      105 CAPTURE                          VAL R9
      106 CAPTURE                          VAL R3
      107 CAPTURE                          VAL R5
      108 CAPTURE                          VAL R4
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R8
      111 CAPTURE                          VAL R7
      112 RETURN                           R13 1
