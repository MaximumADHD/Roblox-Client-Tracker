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
       30 GETTABLEKS                       R5 R2 K7 ["collisionSizeSetting"]
       32 GETUPVAL                         R6 1
       33 GETTABLEKS                       R6 R6 K7 ["collisionSizeSetting"]
       35 CALL                             R3 3 0
       36 GETUPVAL                         R3 2
       37 CALL                             R3 0 1
       38 JUMPIFNOT                        R3 ; [+15]
       39 GETTABLEKS                       R4 R2 K8 ["collisionBodyPartsCollidableOnDeathSetting"]
       41 FASTCALL2K                       ASSERT R4 K9 ; [+4]
       43 LOADK                            R5 K9 ["Expected body parts collidable on death setting"]
       44 GETIMPORT                        R3 K3 [assert]
       46 CALL                             R3 2 1
       47 GETUPVAL                         R4 0
       48 MOVE                             R5 R1
       49 MOVE                             R6 R3
       50 GETUPVAL                         R7 1
       51 GETTABLEKS                       R7 R7 K8 ["collisionBodyPartsCollidableOnDeathSetting"]
       53 CALL                             R4 3 0
       54 GETUPVAL                         R3 3
       55 CALL                             R3 0 1
       56 JUMPIFNOT                        R3 ; [+15]
       57 GETTABLEKS                       R4 R2 K10 ["collisionHitboxSizeSetting"]
       59 FASTCALL2K                       ASSERT R4 K11 ; [+4]
       61 LOADK                            R5 K11 ["Expected hitbox size setting"]
       62 GETIMPORT                        R3 K3 [assert]
       64 CALL                             R3 2 1
       65 GETUPVAL                         R4 0
       66 MOVE                             R5 R1
       67 MOVE                             R6 R3
       68 GETUPVAL                         R7 1
       69 GETTABLEKS                       R7 R7 K10 ["collisionHitboxSizeSetting"]
       71 CALL                             R4 3 0
       72 GETUPVAL                         R3 0
       73 MOVE                             R4 R1
       74 GETTABLEKS                       R5 R2 K12 ["characterControllerModeSetting"]
       76 GETUPVAL                         R6 1
       77 GETTABLEKS                       R6 R6 K12 ["characterControllerModeSetting"]
       79 CALL                             R3 3 0
       80 GETUPVAL                         R3 4
       81 CALL                             R3 0 1
       82 JUMPIFNOT                        R3 ; [+15]
       83 GETTABLEKS                       R4 R2 K13 ["highFidelityMotionEnabledSetting"]
       85 FASTCALL2K                       ASSERT R4 K14 ; [+4]
       87 LOADK                            R5 K14 ["Expected High-Fidelity Motion setting"]
       88 GETIMPORT                        R3 K3 [assert]
       90 CALL                             R3 2 1
       91 GETUPVAL                         R4 0
       92 MOVE                             R5 R1
       93 MOVE                             R6 R3
       94 GETUPVAL                         R7 1
       95 GETTABLEKS                       R7 R7 K13 ["highFidelityMotionEnabledSetting"]
       97 CALL                             R4 3 0
       98 GETUPVAL                         R3 0
       99 MOVE                             R4 R1
      100 GETTABLEKS                       R5 R2 K15 ["defaultAbilitiesEnableClimbingSetting"]
      102 GETUPVAL                         R6 1
      103 GETTABLEKS                       R6 R6 K15 ["defaultAbilitiesEnableClimbingSetting"]
      105 CALL                             R3 3 0
      106 GETUPVAL                         R3 5
      107 CALL                             R3 0 1
      108 JUMPIFNOT                        R3 ; [+15]
      109 GETTABLEKS                       R4 R2 K16 ["defaultAbilitiesEnableCrouchingSetting"]
      111 FASTCALL2K                       ASSERT R4 K17 ; [+4]
      113 LOADK                            R5 K17 ["Expected crouching setting"]
      114 GETIMPORT                        R3 K3 [assert]
      116 CALL                             R3 2 1
      117 GETUPVAL                         R4 0
      118 MOVE                             R5 R1
      119 MOVE                             R6 R3
      120 GETUPVAL                         R7 1
      121 GETTABLEKS                       R7 R7 K16 ["defaultAbilitiesEnableCrouchingSetting"]
      123 CALL                             R4 3 0
      124 GETUPVAL                         R3 0
      125 MOVE                             R4 R1
      126 GETTABLEKS                       R5 R2 K18 ["defaultAbilitiesEnableFallingDownSetting"]
      128 GETUPVAL                         R6 1
      129 GETTABLEKS                       R6 R6 K18 ["defaultAbilitiesEnableFallingDownSetting"]
      131 CALL                             R3 3 0
      132 GETUPVAL                         R3 0
      133 MOVE                             R4 R1
      134 GETTABLEKS                       R5 R2 K19 ["defaultAbilitiesEnableGettingUpSetting"]
      136 GETUPVAL                         R6 1
      137 GETTABLEKS                       R6 R6 K19 ["defaultAbilitiesEnableGettingUpSetting"]
      139 CALL                             R3 3 0
      140 GETUPVAL                         R3 6
      141 CALL                             R3 0 1
      142 JUMPIFNOT                        R3 ; [+15]
      143 GETTABLEKS                       R4 R2 K20 ["defaultAbilitiesEnableHoldingSetting"]
      145 FASTCALL2K                       ASSERT R4 K21 ; [+4]
      147 LOADK                            R5 K21 ["Expected holding setting"]
      148 GETIMPORT                        R3 K3 [assert]
      150 CALL                             R3 2 1
      151 GETUPVAL                         R4 0
      152 MOVE                             R5 R1
      153 MOVE                             R6 R3
      154 GETUPVAL                         R7 1
      155 GETTABLEKS                       R7 R7 K20 ["defaultAbilitiesEnableHoldingSetting"]
      157 CALL                             R4 3 0
      158 GETUPVAL                         R3 0
      159 MOVE                             R4 R1
      160 GETTABLEKS                       R5 R2 K22 ["defaultAbilitiesEnableJumpingSetting"]
      162 GETUPVAL                         R6 1
      163 GETTABLEKS                       R6 R6 K22 ["defaultAbilitiesEnableJumpingSetting"]
      165 CALL                             R3 3 0
      166 GETUPVAL                         R3 6
      167 CALL                             R3 0 1
      168 JUMPIFNOT                        R3 ; [+15]
      169 GETTABLEKS                       R4 R2 K23 ["defaultAbilitiesEnableReachingSetting"]
      171 FASTCALL2K                       ASSERT R4 K24 ; [+4]
      173 LOADK                            R5 K24 ["Expected reaching setting"]
      174 GETIMPORT                        R3 K3 [assert]
      176 CALL                             R3 2 1
      177 GETUPVAL                         R4 0
      178 MOVE                             R5 R1
      179 MOVE                             R6 R3
      180 GETUPVAL                         R7 1
      181 GETTABLEKS                       R7 R7 K23 ["defaultAbilitiesEnableReachingSetting"]
      183 CALL                             R4 3 0
      184 GETUPVAL                         R3 0
      185 MOVE                             R4 R1
      186 GETTABLEKS                       R5 R2 K25 ["defaultAbilitiesEnableRunningSetting"]
      188 GETUPVAL                         R6 1
      189 GETTABLEKS                       R6 R6 K25 ["defaultAbilitiesEnableRunningSetting"]
      191 CALL                             R3 3 0
      192 GETUPVAL                         R3 0
      193 MOVE                             R4 R1
      194 GETTABLEKS                       R5 R2 K26 ["defaultAbilitiesEnableSittingSetting"]
      196 GETUPVAL                         R6 1
      197 GETTABLEKS                       R6 R6 K26 ["defaultAbilitiesEnableSittingSetting"]
      199 CALL                             R3 3 0
      200 GETUPVAL                         R3 5
      201 CALL                             R3 0 1
      202 JUMPIFNOT                        R3 ; [+15]
      203 GETTABLEKS                       R4 R2 K27 ["defaultAbilitiesEnableSprintingSetting"]
      205 FASTCALL2K                       ASSERT R4 K28 ; [+4]
      207 LOADK                            R5 K28 ["Expected sprinting setting"]
      208 GETIMPORT                        R3 K3 [assert]
      210 CALL                             R3 2 1
      211 GETUPVAL                         R4 0
      212 MOVE                             R5 R1
      213 MOVE                             R6 R3
      214 GETUPVAL                         R7 1
      215 GETTABLEKS                       R7 R7 K27 ["defaultAbilitiesEnableSprintingSetting"]
      217 CALL                             R4 3 0
      218 GETUPVAL                         R3 0
      219 MOVE                             R4 R1
      220 GETTABLEKS                       R5 R2 K29 ["defaultAbilitiesEnableSwimmingSetting"]
      222 GETUPVAL                         R6 1
      223 GETTABLEKS                       R6 R6 K29 ["defaultAbilitiesEnableSwimmingSetting"]
      225 CALL                             R3 3 0
      226 GETUPVAL                         R3 7
      227 CALL                             R3 0 1
      228 JUMPIFNOT                        R3 ; [+15]
      229 GETTABLEKS                       R4 R2 K30 ["defaultAbilitiesEnableTurningSetting"]
      231 FASTCALL2K                       ASSERT R4 K31 ; [+4]
      233 LOADK                            R5 K31 ["Expected turning setting"]
      234 GETIMPORT                        R3 K3 [assert]
      236 CALL                             R3 2 1
      237 GETUPVAL                         R4 0
      238 MOVE                             R5 R1
      239 MOVE                             R6 R3
      240 GETUPVAL                         R7 1
      241 GETTABLEKS                       R7 R7 K30 ["defaultAbilitiesEnableTurningSetting"]
      243 CALL                             R4 3 0
      244 RETURN                           R0 0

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
