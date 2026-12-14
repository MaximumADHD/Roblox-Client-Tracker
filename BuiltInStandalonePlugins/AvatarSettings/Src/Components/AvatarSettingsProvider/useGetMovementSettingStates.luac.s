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
       30 LOADK                            R4 K7 [{2, 4, 1}]
       31 GETUPVAL                         R5 2
       32 MOVE                             R6 R0
       33 GETUPVAL                         R7 3
       34 GETTABLEKS                       R7 R7 K8 ["collisionSizeSetting"]
       36 CALL                             R5 2 -1
       37 CALL                             R3 -1 1
       38 SETTABLEKS                       R3 R2 K8 ["collisionSizeSetting"]
       40 GETUPVAL                         R3 4
       41 CALL                             R3 0 1
       42 JUMPIFNOT                        R3 ; [+11]
       43 GETUPVAL                         R3 1
       44 LOADB                            R4 1
       45 GETUPVAL                         R5 2
       46 MOVE                             R6 R0
       47 GETUPVAL                         R7 3
       48 GETTABLEKS                       R7 R7 K9 ["collisionBodyPartsCollidableOnDeathSetting"]
       50 CALL                             R5 2 -1
       51 CALL                             R3 -1 1
       52 SETTABLEKS                       R3 R2 K9 ["collisionBodyPartsCollidableOnDeathSetting"]
       54 GETUPVAL                         R3 5
       55 CALL                             R3 0 1
       56 JUMPIFNOT                        R3 ; [+11]
       57 GETUPVAL                         R3 1
       58 LOADK                            R4 K10 [{2, 5.5, 1}]
       59 GETUPVAL                         R5 2
       60 MOVE                             R6 R0
       61 GETUPVAL                         R7 3
       62 GETTABLEKS                       R7 R7 K11 ["collisionHitboxSizeSetting"]
       64 CALL                             R5 2 -1
       65 CALL                             R3 -1 1
       66 SETTABLEKS                       R3 R2 K11 ["collisionHitboxSizeSetting"]
       68 GETUPVAL                         R3 1
       69 GETIMPORT                        R4 K14 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       71 GETUPVAL                         R5 2
       72 MOVE                             R6 R0
       73 GETUPVAL                         R7 3
       74 GETTABLEKS                       R7 R7 K15 ["characterControllerModeSetting"]
       76 CALL                             R5 2 -1
       77 CALL                             R3 -1 1
       78 SETTABLEKS                       R3 R2 K15 ["characterControllerModeSetting"]
       80 GETUPVAL                         R3 6
       81 CALL                             R3 0 1
       82 JUMPIFNOT                        R3 ; [+11]
       83 GETUPVAL                         R3 1
       84 LOADB                            R4 0
       85 GETUPVAL                         R5 2
       86 MOVE                             R6 R0
       87 GETUPVAL                         R7 3
       88 GETTABLEKS                       R7 R7 K16 ["highFidelityMotionEnabledSetting"]
       90 CALL                             R5 2 -1
       91 CALL                             R3 -1 1
       92 SETTABLEKS                       R3 R2 K16 ["highFidelityMotionEnabledSetting"]
       94 GETUPVAL                         R3 1
       95 LOADB                            R4 1
       96 GETUPVAL                         R5 2
       97 MOVE                             R6 R0
       98 GETUPVAL                         R7 3
       99 GETTABLEKS                       R7 R7 K17 ["defaultAbilitiesEnableRunningSetting"]
      101 CALL                             R5 2 -1
      102 CALL                             R3 -1 1
      103 SETTABLEKS                       R3 R2 K17 ["defaultAbilitiesEnableRunningSetting"]
      105 GETUPVAL                         R3 1
      106 LOADB                            R4 1
      107 GETUPVAL                         R5 2
      108 MOVE                             R6 R0
      109 GETUPVAL                         R7 3
      110 GETTABLEKS                       R7 R7 K18 ["defaultAbilitiesEnableJumpingSetting"]
      112 CALL                             R5 2 -1
      113 CALL                             R3 -1 1
      114 SETTABLEKS                       R3 R2 K18 ["defaultAbilitiesEnableJumpingSetting"]
      116 GETUPVAL                         R3 1
      117 LOADB                            R4 1
      118 GETUPVAL                         R5 2
      119 MOVE                             R6 R0
      120 GETUPVAL                         R7 3
      121 GETTABLEKS                       R7 R7 K19 ["defaultAbilitiesEnableSittingSetting"]
      123 CALL                             R5 2 -1
      124 CALL                             R3 -1 1
      125 SETTABLEKS                       R3 R2 K19 ["defaultAbilitiesEnableSittingSetting"]
      127 GETUPVAL                         R3 1
      128 LOADB                            R4 1
      129 GETUPVAL                         R5 2
      130 MOVE                             R6 R0
      131 GETUPVAL                         R7 3
      132 GETTABLEKS                       R7 R7 K20 ["defaultAbilitiesEnableFallingDownSetting"]
      134 CALL                             R5 2 -1
      135 CALL                             R3 -1 1
      136 SETTABLEKS                       R3 R2 K20 ["defaultAbilitiesEnableFallingDownSetting"]
      138 GETUPVAL                         R3 1
      139 LOADB                            R4 1
      140 GETUPVAL                         R5 2
      141 MOVE                             R6 R0
      142 GETUPVAL                         R7 3
      143 GETTABLEKS                       R7 R7 K21 ["defaultAbilitiesEnableGettingUpSetting"]
      145 CALL                             R5 2 -1
      146 CALL                             R3 -1 1
      147 SETTABLEKS                       R3 R2 K21 ["defaultAbilitiesEnableGettingUpSetting"]
      149 GETUPVAL                         R3 1
      150 LOADB                            R4 1
      151 GETUPVAL                         R5 2
      152 MOVE                             R6 R0
      153 GETUPVAL                         R7 3
      154 GETTABLEKS                       R7 R7 K22 ["defaultAbilitiesEnableClimbingSetting"]
      156 CALL                             R5 2 -1
      157 CALL                             R3 -1 1
      158 SETTABLEKS                       R3 R2 K22 ["defaultAbilitiesEnableClimbingSetting"]
      160 GETUPVAL                         R3 1
      161 LOADB                            R4 1
      162 GETUPVAL                         R5 2
      163 MOVE                             R6 R0
      164 GETUPVAL                         R7 3
      165 GETTABLEKS                       R7 R7 K23 ["defaultAbilitiesEnableSwimmingSetting"]
      167 CALL                             R5 2 -1
      168 CALL                             R3 -1 1
      169 SETTABLEKS                       R3 R2 K23 ["defaultAbilitiesEnableSwimmingSetting"]
      171 GETUPVAL                         R3 7
      172 CALL                             R3 0 1
      173 JUMPIFNOT                        R3 ; [+22]
      174 GETUPVAL                         R3 1
      175 LOADB                            R4 1
      176 GETUPVAL                         R5 2
      177 MOVE                             R6 R0
      178 GETUPVAL                         R7 3
      179 GETTABLEKS                       R7 R7 K24 ["defaultAbilitiesEnableCrouchingSetting"]
      181 CALL                             R5 2 -1
      182 CALL                             R3 -1 1
      183 SETTABLEKS                       R3 R2 K24 ["defaultAbilitiesEnableCrouchingSetting"]
      185 GETUPVAL                         R3 1
      186 LOADB                            R4 1
      187 GETUPVAL                         R5 2
      188 MOVE                             R6 R0
      189 GETUPVAL                         R7 3
      190 GETTABLEKS                       R7 R7 K25 ["defaultAbilitiesEnableSprintingSetting"]
      192 CALL                             R5 2 -1
      193 CALL                             R3 -1 1
      194 SETTABLEKS                       R3 R2 K25 ["defaultAbilitiesEnableSprintingSetting"]
      196 GETUPVAL                         R3 8
      197 CALL                             R3 0 1
      198 JUMPIFNOT                        R3 ; [+11]
      199 GETUPVAL                         R3 1
      200 LOADB                            R4 1
      201 GETUPVAL                         R5 2
      202 MOVE                             R6 R0
      203 GETUPVAL                         R7 3
      204 GETTABLEKS                       R7 R7 K26 ["defaultAbilitiesEnableTurningSetting"]
      206 CALL                             R5 2 -1
      207 CALL                             R3 -1 1
      208 SETTABLEKS                       R3 R2 K26 ["defaultAbilitiesEnableTurningSetting"]
      210 GETUPVAL                         R3 9
      211 CALL                             R3 0 1
      212 JUMPIFNOT                        R3 ; [+22]
      213 GETUPVAL                         R3 1
      214 LOADB                            R4 1
      215 GETUPVAL                         R5 2
      216 MOVE                             R6 R0
      217 GETUPVAL                         R7 3
      218 GETTABLEKS                       R7 R7 K27 ["defaultAbilitiesEnableHoldingSetting"]
      220 CALL                             R5 2 -1
      221 CALL                             R3 -1 1
      222 SETTABLEKS                       R3 R2 K27 ["defaultAbilitiesEnableHoldingSetting"]
      224 GETUPVAL                         R3 1
      225 LOADB                            R4 1
      226 GETUPVAL                         R5 2
      227 MOVE                             R6 R0
      228 GETUPVAL                         R7 3
      229 GETTABLEKS                       R7 R7 K28 ["defaultAbilitiesEnableReachingSetting"]
      231 CALL                             R5 2 -1
      232 CALL                             R3 -1 1
      233 SETTABLEKS                       R3 R2 K28 ["defaultAbilitiesEnableReachingSetting"]
      235 RETURN                           R2 1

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
