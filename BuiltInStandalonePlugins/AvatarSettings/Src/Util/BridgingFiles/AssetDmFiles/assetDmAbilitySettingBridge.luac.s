PROTO_0:
        0 DUPTABLE                         R1 K2 [{"ruleInstance", "property"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["ruleInstance"]
        4 SETTABLEKS                       R0 R1 K1 ["property"]
        6 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["avatarAbilityRules"]
        3 CALL                             R1 0 1
        4 FASTCALL1                        ASSERT R1 ; [+3]
        5 MOVE                             R3 R1
        6 GETIMPORT                        R2 K2 [assert]
        8 CALL                             R2 1 0
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          VAL R1
       11 GETUPVAL                         R3 1
       12 MOVE                             R4 R0
       13 DUPTABLE                         R5 K6 [{["ruleInstance"], ["property"] = "CharacterControllerMode"}]
       14 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       16 GETUPVAL                         R6 2
       17 GETTABLEKS                       R6 R6 K7 ["characterControllerModeSetting"]
       19 CALL                             R3 3 0
       20 GETUPVAL                         R3 3
       21 CALL                             R3 0 1
       22 JUMPIFNOT                        R3 ; [+9]
       23 GETUPVAL                         R3 1
       24 MOVE                             R4 R0
       25 DUPTABLE                         R5 K9 [{["ruleInstance"], ["property"] = "HighFidelityMotionEnabled"}]
       26 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       28 GETUPVAL                         R6 2
       29 GETTABLEKS                       R6 R6 K10 ["highFidelityMotionEnabledSetting"]
       31 CALL                             R3 3 0
       32 GETUPVAL                         R3 1
       33 MOVE                             R4 R0
       34 DUPTABLE                         R5 K12 [{["ruleInstance"], ["property"] = "EnableRunning"}]
       35 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       37 GETUPVAL                         R6 2
       38 GETTABLEKS                       R6 R6 K13 ["defaultAbilitiesEnableRunningSetting"]
       40 CALL                             R3 3 0
       41 GETUPVAL                         R3 1
       42 MOVE                             R4 R0
       43 DUPTABLE                         R5 K15 [{["ruleInstance"], ["property"] = "EnableJumping"}]
       44 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       46 GETUPVAL                         R6 2
       47 GETTABLEKS                       R6 R6 K16 ["defaultAbilitiesEnableJumpingSetting"]
       49 CALL                             R3 3 0
       50 GETUPVAL                         R3 1
       51 MOVE                             R4 R0
       52 DUPTABLE                         R5 K18 [{["ruleInstance"], ["property"] = "EnableSitting"}]
       53 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       55 GETUPVAL                         R6 2
       56 GETTABLEKS                       R6 R6 K19 ["defaultAbilitiesEnableSittingSetting"]
       58 CALL                             R3 3 0
       59 GETUPVAL                         R3 1
       60 MOVE                             R4 R0
       61 DUPTABLE                         R5 K21 [{["ruleInstance"], ["property"] = "EnableFallingDown"}]
       62 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       64 GETUPVAL                         R6 2
       65 GETTABLEKS                       R6 R6 K22 ["defaultAbilitiesEnableFallingDownSetting"]
       67 CALL                             R3 3 0
       68 GETUPVAL                         R3 1
       69 MOVE                             R4 R0
       70 DUPTABLE                         R5 K24 [{["ruleInstance"], ["property"] = "EnableGettingUp"}]
       71 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       73 GETUPVAL                         R6 2
       74 GETTABLEKS                       R6 R6 K25 ["defaultAbilitiesEnableGettingUpSetting"]
       76 CALL                             R3 3 0
       77 GETUPVAL                         R3 1
       78 MOVE                             R4 R0
       79 DUPTABLE                         R5 K27 [{["ruleInstance"], ["property"] = "EnableClimbing"}]
       80 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       82 GETUPVAL                         R6 2
       83 GETTABLEKS                       R6 R6 K28 ["defaultAbilitiesEnableClimbingSetting"]
       85 CALL                             R3 3 0
       86 GETUPVAL                         R3 1
       87 MOVE                             R4 R0
       88 DUPTABLE                         R5 K30 [{["ruleInstance"], ["property"] = "EnableSwimming"}]
       89 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
       91 GETUPVAL                         R6 2
       92 GETTABLEKS                       R6 R6 K31 ["defaultAbilitiesEnableSwimmingSetting"]
       94 CALL                             R3 3 0
       95 GETUPVAL                         R3 4
       96 CALL                             R3 0 1
       97 JUMPIFNOT                        R3 ; [+18]
       98 GETUPVAL                         R3 1
       99 MOVE                             R4 R0
      100 DUPTABLE                         R5 K33 [{["ruleInstance"], ["property"] = "EnableCrouching"}]
      101 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
      103 GETUPVAL                         R6 2
      104 GETTABLEKS                       R6 R6 K34 ["defaultAbilitiesEnableCrouchingSetting"]
      106 CALL                             R3 3 0
      107 GETUPVAL                         R3 1
      108 MOVE                             R4 R0
      109 DUPTABLE                         R5 K36 [{["ruleInstance"], ["property"] = "EnableSprinting"}]
      110 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
      112 GETUPVAL                         R6 2
      113 GETTABLEKS                       R6 R6 K37 ["defaultAbilitiesEnableSprintingSetting"]
      115 CALL                             R3 3 0
      116 GETUPVAL                         R3 5
      117 CALL                             R3 0 1
      118 JUMPIFNOT                        R3 ; [+9]
      119 GETUPVAL                         R3 1
      120 MOVE                             R4 R0
      121 DUPTABLE                         R5 K39 [{["ruleInstance"], ["property"] = "EnableTurning"}]
      122 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
      124 GETUPVAL                         R6 2
      125 GETTABLEKS                       R6 R6 K40 ["defaultAbilitiesEnableTurningSetting"]
      127 CALL                             R3 3 0
      128 GETUPVAL                         R3 6
      129 CALL                             R3 0 1
      130 JUMPIFNOT                        R3 ; [+18]
      131 GETUPVAL                         R3 1
      132 MOVE                             R4 R0
      133 DUPTABLE                         R5 K42 [{["ruleInstance"], ["property"] = "EnableHolding"}]
      134 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
      136 GETUPVAL                         R6 2
      137 GETTABLEKS                       R6 R6 K43 ["defaultAbilitiesEnableHoldingSetting"]
      139 CALL                             R3 3 0
      140 GETUPVAL                         R3 1
      141 MOVE                             R4 R0
      142 DUPTABLE                         R5 K45 [{["ruleInstance"], ["property"] = "EnableReaching"}]
      143 SETTABLEKS                       R1 R5 K3 ["ruleInstance"]
      145 GETUPVAL                         R6 2
      146 GETTABLEKS                       R6 R6 K46 ["defaultAbilitiesEnableReachingSetting"]
      148 CALL                             R3 3 0
      149 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["BridgingFiles"]
       15 GETTABLEKS                       R2 R2 K9 ["AssetDmFiles"]
       17 GETTABLEKS                       R2 R2 K10 ["assetDmInvokeUtils"]
       19 CALL                             R1 1 1
       20 GETIMPORT                        R2 K5 [require]
       22 GETTABLEKS                       R3 R0 K6 ["Src"]
       24 GETTABLEKS                       R3 R3 K7 ["Util"]
       26 GETTABLEKS                       R3 R3 K8 ["BridgingFiles"]
       28 GETTABLEKS                       R3 R3 K9 ["AssetDmFiles"]
       30 GETTABLEKS                       R3 R3 K11 ["assetDmTypes"]
       32 CALL                             R2 1 1
       33 GETIMPORT                        R3 K5 [require]
       35 GETTABLEKS                       R4 R0 K6 ["Src"]
       37 GETTABLEKS                       R4 R4 K7 ["Util"]
       39 GETTABLEKS                       R4 R4 K8 ["BridgingFiles"]
       41 GETTABLEKS                       R4 R4 K9 ["AssetDmFiles"]
       43 GETTABLEKS                       R4 R4 K12 ["assetDmUtils"]
       45 CALL                             R3 1 1
       46 GETIMPORT                        R4 K5 [require]
       48 GETTABLEKS                       R5 R0 K6 ["Src"]
       50 GETTABLEKS                       R5 R5 K13 ["Flags"]
       52 GETTABLEKS                       R5 R5 K14 ["getEngineFeatureAvatarSettingsHighFidelityMotion"]
       54 CALL                             R4 1 1
       55 GETIMPORT                        R5 K5 [require]
       57 GETTABLEKS                       R6 R0 K6 ["Src"]
       59 GETTABLEKS                       R6 R6 K13 ["Flags"]
       61 GETTABLEKS                       R6 R6 K15 ["getFFlagAvatarSettingsCrouchSprintStrafe"]
       63 CALL                             R5 1 1
       64 GETIMPORT                        R6 K5 [require]
       66 GETTABLEKS                       R7 R0 K6 ["Src"]
       68 GETTABLEKS                       R7 R7 K13 ["Flags"]
       70 GETTABLEKS                       R7 R7 K16 ["getFFlagAvatarSettingsReachHold"]
       72 CALL                             R6 1 1
       73 GETIMPORT                        R7 K5 [require]
       75 GETTABLEKS                       R8 R0 K6 ["Src"]
       77 GETTABLEKS                       R8 R8 K13 ["Flags"]
       79 GETTABLEKS                       R8 R8 K17 ["getFFlagAvatarSettingsTurning"]
       81 CALL                             R7 1 1
       82 GETIMPORT                        R8 K5 [require]
       84 GETTABLEKS                       R9 R0 K6 ["Src"]
       86 GETTABLEKS                       R9 R9 K7 ["Util"]
       88 GETTABLEKS                       R9 R9 K18 ["InvokeKeys"]
       90 CALL                             R8 1 1
       91 GETTABLEKS                       R9 R1 K19 ["createInvokes"]
       93 DUPCLOSURE                       R10 K20 [PROTO_1]
       94 CAPTURE                          VAL R3
       95 CAPTURE                          VAL R9
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R4
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R6
      101 RETURN                           R10 1
