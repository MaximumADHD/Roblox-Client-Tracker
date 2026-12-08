PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["settings"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["Expected settings to be present in AvatarSettingsContext"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R2 R0 K0 ["settings"]
       10 GETTABLEKS                       R2 R2 K4 ["movementSettings"]
       12 GETUPVAL                         R3 0
       13 MOVE                             R4 R1
       14 GETTABLEKS                       R5 R2 K5 ["collisionSetting"]
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K5 ["collisionSetting"]
       19 CALL                             R3 3 0
       20 GETUPVAL                         R3 0
       21 MOVE                             R4 R1
       22 GETTABLEKS                       R5 R2 K6 ["collisionHitAndTouchDetectionSetting"]
       24 GETUPVAL                         R6 1
       25 GETTABLEKS                       R6 R6 K6 ["collisionHitAndTouchDetectionSetting"]
       27 CALL                             R3 3 0
       28 GETUPVAL                         R3 0
       29 MOVE                             R4 R1
       30 GETTABLEKS                       R5 R2 K7 ["collisionMethodSetting"]
       32 GETUPVAL                         R6 1
       33 GETTABLEKS                       R6 R6 K7 ["collisionMethodSetting"]
       35 CALL                             R3 3 0
       36 GETUPVAL                         R3 0
       37 MOVE                             R4 R1
       38 GETTABLEKS                       R5 R2 K8 ["collisionSizeSetting"]
       40 GETUPVAL                         R6 1
       41 GETTABLEKS                       R6 R6 K8 ["collisionSizeSetting"]
       43 CALL                             R3 3 0
       44 GETUPVAL                         R3 2
       45 CALL                             R3 0 1
       46 JUMPIFNOT                        R3 ; [+15]
       47 GETTABLEKS                       R4 R2 K9 ["collisionBodyPartsCollidableOnDeathSetting"]
       49 FASTCALL2K                       ASSERT R4 K10 ; [+4]
       51 LOADK                            R5 K10 ["Expected body parts collidable on death setting"]
       52 GETIMPORT                        R3 K3 [assert]
       54 CALL                             R3 2 1
       55 GETUPVAL                         R4 0
       56 MOVE                             R5 R1
       57 MOVE                             R6 R3
       58 GETUPVAL                         R7 1
       59 GETTABLEKS                       R7 R7 K9 ["collisionBodyPartsCollidableOnDeathSetting"]
       61 CALL                             R4 3 0
       62 GETUPVAL                         R3 3
       63 CALL                             R3 0 1
       64 JUMPIFNOT                        R3 ; [+15]
       65 GETTABLEKS                       R4 R2 K11 ["collisionHitboxSizeSetting"]
       67 FASTCALL2K                       ASSERT R4 K12 ; [+4]
       69 LOADK                            R5 K12 ["Expected hitbox size setting"]
       70 GETIMPORT                        R3 K3 [assert]
       72 CALL                             R3 2 1
       73 GETUPVAL                         R4 0
       74 MOVE                             R5 R1
       75 MOVE                             R6 R3
       76 GETUPVAL                         R7 1
       77 GETTABLEKS                       R7 R7 K11 ["collisionHitboxSizeSetting"]
       79 CALL                             R4 3 0
       80 GETUPVAL                         R3 0
       81 MOVE                             R4 R1
       82 GETTABLEKS                       R5 R2 K13 ["characterControllerModeSetting"]
       84 GETUPVAL                         R6 1
       85 GETTABLEKS                       R6 R6 K13 ["characterControllerModeSetting"]
       87 CALL                             R3 3 0
       88 GETUPVAL                         R3 4
       89 CALL                             R3 0 1
       90 JUMPIFNOT                        R3 ; [+15]
       91 GETTABLEKS                       R4 R2 K14 ["highFidelityMotionEnabledSetting"]
       93 FASTCALL2K                       ASSERT R4 K15 ; [+4]
       95 LOADK                            R5 K15 ["Expected High-Fidelity Motion setting"]
       96 GETIMPORT                        R3 K3 [assert]
       98 CALL                             R3 2 1
       99 GETUPVAL                         R4 0
      100 MOVE                             R5 R1
      101 MOVE                             R6 R3
      102 GETUPVAL                         R7 1
      103 GETTABLEKS                       R7 R7 K14 ["highFidelityMotionEnabledSetting"]
      105 CALL                             R4 3 0
      106 GETUPVAL                         R3 0
      107 MOVE                             R4 R1
      108 GETTABLEKS                       R5 R2 K16 ["defaultAbilitiesEnableClimbingSetting"]
      110 GETUPVAL                         R6 1
      111 GETTABLEKS                       R6 R6 K16 ["defaultAbilitiesEnableClimbingSetting"]
      113 CALL                             R3 3 0
      114 GETUPVAL                         R3 5
      115 CALL                             R3 0 1
      116 JUMPIFNOT                        R3 ; [+15]
      117 GETTABLEKS                       R4 R2 K17 ["defaultAbilitiesEnableCrouchingSetting"]
      119 FASTCALL2K                       ASSERT R4 K18 ; [+4]
      121 LOADK                            R5 K18 ["Expected crouching setting"]
      122 GETIMPORT                        R3 K3 [assert]
      124 CALL                             R3 2 1
      125 GETUPVAL                         R4 0
      126 MOVE                             R5 R1
      127 MOVE                             R6 R3
      128 GETUPVAL                         R7 1
      129 GETTABLEKS                       R7 R7 K17 ["defaultAbilitiesEnableCrouchingSetting"]
      131 CALL                             R4 3 0
      132 GETUPVAL                         R3 0
      133 MOVE                             R4 R1
      134 GETTABLEKS                       R5 R2 K19 ["defaultAbilitiesEnableFallingDownSetting"]
      136 GETUPVAL                         R6 1
      137 GETTABLEKS                       R6 R6 K19 ["defaultAbilitiesEnableFallingDownSetting"]
      139 CALL                             R3 3 0
      140 GETUPVAL                         R3 0
      141 MOVE                             R4 R1
      142 GETTABLEKS                       R5 R2 K20 ["defaultAbilitiesEnableGettingUpSetting"]
      144 GETUPVAL                         R6 1
      145 GETTABLEKS                       R6 R6 K20 ["defaultAbilitiesEnableGettingUpSetting"]
      147 CALL                             R3 3 0
      148 GETUPVAL                         R3 6
      149 CALL                             R3 0 1
      150 JUMPIFNOT                        R3 ; [+15]
      151 GETTABLEKS                       R4 R2 K21 ["defaultAbilitiesEnableHoldingSetting"]
      153 FASTCALL2K                       ASSERT R4 K22 ; [+4]
      155 LOADK                            R5 K22 ["Expected holding setting"]
      156 GETIMPORT                        R3 K3 [assert]
      158 CALL                             R3 2 1
      159 GETUPVAL                         R4 0
      160 MOVE                             R5 R1
      161 MOVE                             R6 R3
      162 GETUPVAL                         R7 1
      163 GETTABLEKS                       R7 R7 K21 ["defaultAbilitiesEnableHoldingSetting"]
      165 CALL                             R4 3 0
      166 GETUPVAL                         R3 0
      167 MOVE                             R4 R1
      168 GETTABLEKS                       R5 R2 K23 ["defaultAbilitiesEnableJumpingSetting"]
      170 GETUPVAL                         R6 1
      171 GETTABLEKS                       R6 R6 K23 ["defaultAbilitiesEnableJumpingSetting"]
      173 CALL                             R3 3 0
      174 GETUPVAL                         R3 6
      175 CALL                             R3 0 1
      176 JUMPIFNOT                        R3 ; [+15]
      177 GETTABLEKS                       R4 R2 K24 ["defaultAbilitiesEnableReachingSetting"]
      179 FASTCALL2K                       ASSERT R4 K25 ; [+4]
      181 LOADK                            R5 K25 ["Expected reaching setting"]
      182 GETIMPORT                        R3 K3 [assert]
      184 CALL                             R3 2 1
      185 GETUPVAL                         R4 0
      186 MOVE                             R5 R1
      187 MOVE                             R6 R3
      188 GETUPVAL                         R7 1
      189 GETTABLEKS                       R7 R7 K24 ["defaultAbilitiesEnableReachingSetting"]
      191 CALL                             R4 3 0
      192 GETUPVAL                         R3 0
      193 MOVE                             R4 R1
      194 GETTABLEKS                       R5 R2 K26 ["defaultAbilitiesEnableRunningSetting"]
      196 GETUPVAL                         R6 1
      197 GETTABLEKS                       R6 R6 K26 ["defaultAbilitiesEnableRunningSetting"]
      199 CALL                             R3 3 0
      200 GETUPVAL                         R3 0
      201 MOVE                             R4 R1
      202 GETTABLEKS                       R5 R2 K27 ["defaultAbilitiesEnableSittingSetting"]
      204 GETUPVAL                         R6 1
      205 GETTABLEKS                       R6 R6 K27 ["defaultAbilitiesEnableSittingSetting"]
      207 CALL                             R3 3 0
      208 GETUPVAL                         R3 5
      209 CALL                             R3 0 1
      210 JUMPIFNOT                        R3 ; [+15]
      211 GETTABLEKS                       R4 R2 K28 ["defaultAbilitiesEnableSprintingSetting"]
      213 FASTCALL2K                       ASSERT R4 K29 ; [+4]
      215 LOADK                            R5 K29 ["Expected sprinting setting"]
      216 GETIMPORT                        R3 K3 [assert]
      218 CALL                             R3 2 1
      219 GETUPVAL                         R4 0
      220 MOVE                             R5 R1
      221 MOVE                             R6 R3
      222 GETUPVAL                         R7 1
      223 GETTABLEKS                       R7 R7 K28 ["defaultAbilitiesEnableSprintingSetting"]
      225 CALL                             R4 3 0
      226 GETUPVAL                         R3 0
      227 MOVE                             R4 R1
      228 GETTABLEKS                       R5 R2 K30 ["defaultAbilitiesEnableSwimmingSetting"]
      230 GETUPVAL                         R6 1
      231 GETTABLEKS                       R6 R6 K30 ["defaultAbilitiesEnableSwimmingSetting"]
      233 CALL                             R3 3 0
      234 GETUPVAL                         R3 7
      235 CALL                             R3 0 1
      236 JUMPIFNOT                        R3 ; [+15]
      237 GETTABLEKS                       R4 R2 K31 ["defaultAbilitiesEnableTurningSetting"]
      239 FASTCALL2K                       ASSERT R4 K32 ; [+4]
      241 LOADK                            R5 K32 ["Expected turning setting"]
      242 GETIMPORT                        R3 K3 [assert]
      244 CALL                             R3 2 1
      245 GETUPVAL                         R4 0
      246 MOVE                             R5 R1
      247 MOVE                             R6 R3
      248 GETUPVAL                         R7 1
      249 GETTABLEKS                       R7 R7 K31 ["defaultAbilitiesEnableTurningSetting"]
      251 CALL                             R4 3 0
      252 RETURN                           R0 0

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
       15 GETTABLEKS                       R2 R2 K9 ["AvatarSettingsContext"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K6 ["Src"]
       22 GETTABLEKS                       R3 R3 K10 ["Flags"]
       24 GETTABLEKS                       R3 R3 K11 ["getEngineFeatureAvatarSettingsBodyPartsCollidableOnDeath"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K6 ["Src"]
       31 GETTABLEKS                       R4 R4 K10 ["Flags"]
       33 GETTABLEKS                       R4 R4 K12 ["getEngineFeatureAvatarSettingsHighFidelityMotion"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K6 ["Src"]
       40 GETTABLEKS                       R5 R5 K10 ["Flags"]
       42 GETTABLEKS                       R5 R5 K13 ["getEngineFeatureAvatarSettingsHitbox"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K6 ["Src"]
       49 GETTABLEKS                       R6 R6 K10 ["Flags"]
       51 GETTABLEKS                       R6 R6 K14 ["getFFlagAvatarSettingsCrouchSprintStrafe"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K5 [require]
       56 GETTABLEKS                       R7 R0 K6 ["Src"]
       58 GETTABLEKS                       R7 R7 K10 ["Flags"]
       60 GETTABLEKS                       R7 R7 K15 ["getFFlagAvatarSettingsReachHold"]
       62 CALL                             R6 1 1
       63 GETIMPORT                        R7 K5 [require]
       65 GETTABLEKS                       R8 R0 K6 ["Src"]
       67 GETTABLEKS                       R8 R8 K10 ["Flags"]
       69 GETTABLEKS                       R8 R8 K16 ["getFFlagAvatarSettingsTurning"]
       71 CALL                             R7 1 1
       72 GETIMPORT                        R8 K5 [require]
       74 GETTABLEKS                       R9 R0 K6 ["Src"]
       76 GETTABLEKS                       R9 R9 K17 ["Util"]
       78 GETTABLEKS                       R9 R9 K18 ["InvokeKeys"]
       80 CALL                             R8 1 1
       81 GETIMPORT                        R9 K5 [require]
       83 GETTABLEKS                       R10 R0 K6 ["Src"]
       85 GETTABLEKS                       R10 R10 K17 ["Util"]
       87 GETTABLEKS                       R10 R10 K19 ["BridgingFiles"]
       89 GETTABLEKS                       R10 R10 K20 ["StandaloneFiles"]
       91 GETTABLEKS                       R10 R10 K21 ["standaloneInvokeUtils"]
       93 CALL                             R9 1 1
       94 GETTABLEKS                       R10 R9 K22 ["useCreateInvokes"]
       96 DUPCLOSURE                       R11 K23 [PROTO_0]
       97 CAPTURE                          VAL R10
       98 CAPTURE                          VAL R8
       99 CAPTURE                          VAL R2
      100 CAPTURE                          VAL R4
      101 CAPTURE                          VAL R3
      102 CAPTURE                          VAL R5
      103 CAPTURE                          VAL R6
      104 CAPTURE                          VAL R7
      105 RETURN                           R11 1
