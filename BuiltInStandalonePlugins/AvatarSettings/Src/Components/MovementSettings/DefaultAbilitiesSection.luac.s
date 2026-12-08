PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R0 R1 ; [+11]
        3 GETUPVAL                         R1 1
        4 LOADK                            R3 K0 ["AbilityCharacterControllerModeSelected"]
        5 DUPTABLE                         R4 K2 [{"abilityCharacterControllerMode"}]
        6 GETTABLEKS                       R5 R0 K3 ["Name"]
        8 SETTABLEKS                       R5 R4 K1 ["abilityCharacterControllerMode"]
       10 NAMECALL                         R1 R1 K4 ["logCounter"]
       12 CALL                             R1 3 0
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K5 ["characterControllerModeSetting"]
       16 GETTABLEKS                       R1 R1 K6 ["set"]
       18 MOVE                             R2 R0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableClimbingSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityClimbingToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableClimbingSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["value"]
        3 NOT                              R0 R1
        4 GETUPVAL                         R1 1
        5 LOADK                            R3 K1 ["AbilityCrouchingToggled"]
        6 DUPTABLE                         R4 K3 [{"enabled"}]
        7 SETTABLEKS                       R0 R4 K2 ["enabled"]
        9 NAMECALL                         R1 R1 K4 ["logCounter"]
       11 CALL                             R1 3 0
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K5 ["set"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableFallingDownSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityFallingDownToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableFallingDownSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableGettingUpSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityGettingUpToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableGettingUpSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["value"]
        3 NOT                              R0 R1
        4 GETUPVAL                         R1 1
        5 LOADK                            R3 K1 ["AbilityHoldingToggled"]
        6 DUPTABLE                         R4 K3 [{"enabled"}]
        7 SETTABLEKS                       R0 R4 K2 ["enabled"]
        9 NAMECALL                         R1 R1 K4 ["logCounter"]
       11 CALL                             R1 3 0
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K5 ["set"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableJumpingSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityJumpingToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableJumpingSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["value"]
        3 NOT                              R0 R1
        4 GETUPVAL                         R1 1
        5 LOADK                            R3 K1 ["AbilityReachingToggled"]
        6 DUPTABLE                         R4 K3 [{"enabled"}]
        7 SETTABLEKS                       R0 R4 K2 ["enabled"]
        9 NAMECALL                         R1 R1 K4 ["logCounter"]
       11 CALL                             R1 3 0
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K5 ["set"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableRunningSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityRunningToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableRunningSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableSittingSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilitySittingToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableSittingSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["value"]
        3 NOT                              R0 R1
        4 GETUPVAL                         R1 1
        5 LOADK                            R3 K1 ["AbilitySprintingToggled"]
        6 DUPTABLE                         R4 K3 [{"enabled"}]
        7 SETTABLEKS                       R0 R4 K2 ["enabled"]
        9 NAMECALL                         R1 R1 K4 ["logCounter"]
       11 CALL                             R1 3 0
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K5 ["set"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableSwimmingSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilitySwimmingToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableSwimmingSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["value"]
        3 NOT                              R0 R1
        4 GETUPVAL                         R1 1
        5 LOADK                            R3 K1 ["AbilityTurningToggled"]
        6 DUPTABLE                         R4 K3 [{"enabled"}]
        7 SETTABLEKS                       R0 R4 K2 ["enabled"]
        9 NAMECALL                         R1 R1 K4 ["logCounter"]
       11 CALL                             R1 3 0
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K5 ["set"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R0 R1 ; [+11]
        3 GETUPVAL                         R1 1
        4 LOADK                            R3 K0 ["AbilityCharacterControllerModeSelected"]
        5 DUPTABLE                         R4 K2 [{"abilityCharacterControllerMode"}]
        6 GETTABLEKS                       R5 R0 K3 ["Name"]
        8 SETTABLEKS                       R5 R4 K1 ["abilityCharacterControllerMode"]
       10 NAMECALL                         R1 R1 K4 ["logCounter"]
       12 CALL                             R1 3 0
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K5 ["characterControllerModeSetting"]
       16 GETTABLEKS                       R1 R1 K6 ["set"]
       18 MOVE                             R2 R0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableRunningSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityRunningToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableRunningSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableJumpingSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityJumpingToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableJumpingSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableSittingSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilitySittingToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableSittingSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableFallingDownSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityFallingDownToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableFallingDownSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableGettingUpSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityGettingUpToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableGettingUpSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableClimbingSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilityClimbingToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableClimbingSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableSwimmingSetting"]
        3 GETTABLEKS                       R1 R1 K1 ["value"]
        5 NOT                              R0 R1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K2 ["AbilitySwimmingToggled"]
        8 DUPTABLE                         R4 K4 [{"enabled"}]
        9 SETTABLEKS                       R0 R4 K3 ["enabled"]
       11 NAMECALL                         R1 R1 K5 ["logCounter"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K0 ["defaultAbilitiesEnableSwimmingSetting"]
       17 GETTABLEKS                       R1 R1 K6 ["set"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K1 ["useContext"]
       13 GETUPVAL                         R5 4
       14 CALL                             R4 1 1
       15 GETTABLEKS                       R7 R4 K2 ["settings"]
       17 JUMPIFNOTEQKNIL                  R7 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 FASTCALL2K                       ASSERT R6 K3 ; [+4]
       23 LOADK                            R7 K3 ["Settings must not be nil in AvatarSettingsContext"]
       24 GETIMPORT                        R5 K5 [assert]
       26 CALL                             R5 2 0
       27 GETTABLEKS                       R5 R4 K2 ["settings"]
       29 GETTABLEKS                       R5 R5 K6 ["movementSettings"]
       31 GETUPVAL                         R6 5
       32 CALL                             R6 0 1
       33 GETTABLEKS                       R7 R5 K7 ["characterControllerModeSetting"]
       35 GETTABLEKS                       R7 R7 K8 ["value"]
       37 GETIMPORT                        R9 K12 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
       39 JUMPIFEQ                         R7 R9 ; [+2]
       41 LOADB                            R8 0 +1
       42 LOADB                            R8 1
       43 NEWTABLE                         R9 0 2
       45 DUPTABLE                         R10 K15 [{"Id", "Label"}]
       46 GETIMPORT                        R11 K17 [Enum.AvatarSettingsCharacterControllerMode.LegacyHumanoid]
       48 SETTABLEKS                       R11 R10 K13 ["Id"]
       50 LOADK                            R13 K18 ["MovementSettings"]
       51 LOADK                            R14 K19 ["AbilitiesSectionLegacyHumanoidButtonText"]
       52 NAMECALL                         R11 R1 K20 ["getText"]
       54 CALL                             R11 3 1
       55 SETTABLEKS                       R11 R10 K14 ["Label"]
       57 DUPTABLE                         R11 K15 [{"Id", "Label"}]
       58 GETIMPORT                        R12 K12 [Enum.AvatarSettingsCharacterControllerMode.LuaCharacterController]
       60 SETTABLEKS                       R12 R11 K13 ["Id"]
       62 LOADK                            R14 K18 ["MovementSettings"]
       63 LOADK                            R15 K21 ["AbilitiesSectionLuaCharControllerButtonText"]
       64 NAMECALL                         R12 R1 K20 ["getText"]
       66 CALL                             R12 3 1
       67 SETTABLEKS                       R12 R11 K14 ["Label"]
       69 SETLIST                          R9 R10 2 [1]
       71 GETUPVAL                         R10 6
       72 CALL                             R10 0 1
       73 JUMPIF                           R10 ; [+6]
       74 GETUPVAL                         R10 7
       75 CALL                             R10 0 1
       76 JUMPIF                           R10 ; [+3]
       77 GETUPVAL                         R10 8
       78 CALL                             R10 0 1
       79 JUMPIFNOT                        R10 ; [+456]
       80 DUPTABLE                         R10 K24 [{"CharacterControllerModeSelector", "EnableClimbingCheckbox"}]
       81 JUMPIFNOT                        R6 ; [+2]
       82 LOADNIL                          R11
       83 JUMP                             ; [+28]
       84 GETUPVAL                         R11 9
       85 GETUPVAL                         R12 10
       86 DUPTABLE                         R13 K30 [{"layoutOrder", "items", "selected", "onItemActivated", "subText"}]
       87 MOVE                             R14 R3
       88 CALL                             R14 0 1
       89 SETTABLEKS                       R14 R13 K25 ["layoutOrder"]
       91 SETTABLEKS                       R9 R13 K26 ["items"]
       93 SETTABLEKS                       R7 R13 K27 ["selected"]
       95 NEWCLOSURE                       R14 P0
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R2
       98 CAPTURE                          VAL R5
       99 SETTABLEKS                       R14 R13 K28 ["onItemActivated"]
      101 LOADK                            R16 K18 ["MovementSettings"]
      102 JUMPIFNOT                        R8 ; [+2]
      103 LOADK                            R17 K31 ["AbilitiesSectionControllerModeLuaSubText"]
      104 JUMP                             ; [+1]
      105 LOADK                            R17 K32 ["AbilitiesSectionControllerModeLegacySubText"]
      106 NAMECALL                         R14 R1 K20 ["getText"]
      108 CALL                             R14 3 1
      109 SETTABLEKS                       R14 R13 K29 ["subText"]
      111 CALL                             R11 2 1
      112 SETTABLEKS                       R11 R10 K22 ["CharacterControllerModeSelector"]
      114 MOVE                             R11 R8
      115 JUMPIFNOT                        R11 ; [+26]
      116 GETUPVAL                         R11 9
      117 GETUPVAL                         R12 11
      118 DUPTABLE                         R13 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      119 MOVE                             R14 R3
      120 CALL                             R14 0 1
      121 SETTABLEKS                       R14 R13 K33 ["LayoutOrder"]
      123 GETTABLEKS                       R14 R5 K38 ["defaultAbilitiesEnableClimbingSetting"]
      125 GETTABLEKS                       R14 R14 K8 ["value"]
      127 SETTABLEKS                       R14 R13 K34 ["Checked"]
      129 LOADK                            R16 K18 ["MovementSettings"]
      130 LOADK                            R17 K39 ["DefaultAbilitiesSectionEnableClimbing"]
      131 NAMECALL                         R14 R1 K20 ["getText"]
      133 CALL                             R14 3 1
      134 SETTABLEKS                       R14 R13 K35 ["Text"]
      136 NEWCLOSURE                       R14 P1
      137 CAPTURE                          VAL R5
      138 CAPTURE                          VAL R2
      139 SETTABLEKS                       R14 R13 K36 ["OnClick"]
      141 CALL                             R11 2 1
      142 SETTABLEKS                       R11 R10 K23 ["EnableClimbingCheckbox"]
      144 GETUPVAL                         R11 7
      145 CALL                             R11 0 1
      146 JUMPIFNOT                        R11 ; [+36]
      147 GETTABLEKS                       R12 R5 K40 ["defaultAbilitiesEnableCrouchingSetting"]
      149 FASTCALL2K                       ASSERT R12 K41 ; [+4]
      151 LOADK                            R13 K41 ["Expected crouching setting"]
      152 GETIMPORT                        R11 K5 [assert]
      154 CALL                             R11 2 1
      155 MOVE                             R12 R8
      156 JUMPIFNOT                        R12 ; [+24]
      157 GETUPVAL                         R12 9
      158 GETUPVAL                         R13 11
      159 DUPTABLE                         R14 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      160 MOVE                             R15 R3
      161 CALL                             R15 0 1
      162 SETTABLEKS                       R15 R14 K33 ["LayoutOrder"]
      164 GETTABLEKS                       R15 R11 K8 ["value"]
      166 SETTABLEKS                       R15 R14 K34 ["Checked"]
      168 LOADK                            R17 K18 ["MovementSettings"]
      169 LOADK                            R18 K42 ["DefaultAbilitiesSectionEnableCrouching"]
      170 NAMECALL                         R15 R1 K20 ["getText"]
      172 CALL                             R15 3 1
      173 SETTABLEKS                       R15 R14 K35 ["Text"]
      175 NEWCLOSURE                       R15 P2
      176 CAPTURE                          VAL R11
      177 CAPTURE                          VAL R2
      178 SETTABLEKS                       R15 R14 K36 ["OnClick"]
      180 CALL                             R12 2 1
      181 SETTABLEKS                       R12 R10 K43 ["EnableCrouchingCheckbox"]
      183 MOVE                             R11 R8
      184 JUMPIFNOT                        R11 ; [+26]
      185 GETUPVAL                         R11 9
      186 GETUPVAL                         R12 11
      187 DUPTABLE                         R13 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      188 MOVE                             R14 R3
      189 CALL                             R14 0 1
      190 SETTABLEKS                       R14 R13 K33 ["LayoutOrder"]
      192 GETTABLEKS                       R14 R5 K44 ["defaultAbilitiesEnableFallingDownSetting"]
      194 GETTABLEKS                       R14 R14 K8 ["value"]
      196 SETTABLEKS                       R14 R13 K34 ["Checked"]
      198 LOADK                            R16 K18 ["MovementSettings"]
      199 LOADK                            R17 K45 ["DefaultAbilitiesSectionEnableFallingDown"]
      200 NAMECALL                         R14 R1 K20 ["getText"]
      202 CALL                             R14 3 1
      203 SETTABLEKS                       R14 R13 K35 ["Text"]
      205 NEWCLOSURE                       R14 P3
      206 CAPTURE                          VAL R5
      207 CAPTURE                          VAL R2
      208 SETTABLEKS                       R14 R13 K36 ["OnClick"]
      210 CALL                             R11 2 1
      211 SETTABLEKS                       R11 R10 K46 ["EnableFallingDownCheckbox"]
      213 MOVE                             R11 R8
      214 JUMPIFNOT                        R11 ; [+26]
      215 GETUPVAL                         R11 9
      216 GETUPVAL                         R12 11
      217 DUPTABLE                         R13 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      218 MOVE                             R14 R3
      219 CALL                             R14 0 1
      220 SETTABLEKS                       R14 R13 K33 ["LayoutOrder"]
      222 GETTABLEKS                       R14 R5 K47 ["defaultAbilitiesEnableGettingUpSetting"]
      224 GETTABLEKS                       R14 R14 K8 ["value"]
      226 SETTABLEKS                       R14 R13 K34 ["Checked"]
      228 LOADK                            R16 K18 ["MovementSettings"]
      229 LOADK                            R17 K48 ["DefaultAbilitiesSectionEnableGettingUp"]
      230 NAMECALL                         R14 R1 K20 ["getText"]
      232 CALL                             R14 3 1
      233 SETTABLEKS                       R14 R13 K35 ["Text"]
      235 NEWCLOSURE                       R14 P4
      236 CAPTURE                          VAL R5
      237 CAPTURE                          VAL R2
      238 SETTABLEKS                       R14 R13 K36 ["OnClick"]
      240 CALL                             R11 2 1
      241 SETTABLEKS                       R11 R10 K49 ["EnableGettingUpCheckbox"]
      243 GETUPVAL                         R11 6
      244 CALL                             R11 0 1
      245 JUMPIFNOT                        R11 ; [+36]
      246 GETTABLEKS                       R12 R5 K50 ["defaultAbilitiesEnableHoldingSetting"]
      248 FASTCALL2K                       ASSERT R12 K51 ; [+4]
      250 LOADK                            R13 K51 ["Expected holding setting"]
      251 GETIMPORT                        R11 K5 [assert]
      253 CALL                             R11 2 1
      254 MOVE                             R12 R8
      255 JUMPIFNOT                        R12 ; [+24]
      256 GETUPVAL                         R12 9
      257 GETUPVAL                         R13 11
      258 DUPTABLE                         R14 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      259 MOVE                             R15 R3
      260 CALL                             R15 0 1
      261 SETTABLEKS                       R15 R14 K33 ["LayoutOrder"]
      263 GETTABLEKS                       R15 R11 K8 ["value"]
      265 SETTABLEKS                       R15 R14 K34 ["Checked"]
      267 LOADK                            R17 K18 ["MovementSettings"]
      268 LOADK                            R18 K52 ["DefaultAbilitiesSectionEnableHolding"]
      269 NAMECALL                         R15 R1 K20 ["getText"]
      271 CALL                             R15 3 1
      272 SETTABLEKS                       R15 R14 K35 ["Text"]
      274 NEWCLOSURE                       R15 P5
      275 CAPTURE                          VAL R11
      276 CAPTURE                          VAL R2
      277 SETTABLEKS                       R15 R14 K36 ["OnClick"]
      279 CALL                             R12 2 1
      280 SETTABLEKS                       R12 R10 K53 ["EnableHoldingCheckbox"]
      282 MOVE                             R11 R8
      283 JUMPIFNOT                        R11 ; [+26]
      284 GETUPVAL                         R11 9
      285 GETUPVAL                         R12 11
      286 DUPTABLE                         R13 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      287 MOVE                             R14 R3
      288 CALL                             R14 0 1
      289 SETTABLEKS                       R14 R13 K33 ["LayoutOrder"]
      291 GETTABLEKS                       R14 R5 K54 ["defaultAbilitiesEnableJumpingSetting"]
      293 GETTABLEKS                       R14 R14 K8 ["value"]
      295 SETTABLEKS                       R14 R13 K34 ["Checked"]
      297 LOADK                            R16 K18 ["MovementSettings"]
      298 LOADK                            R17 K55 ["DefaultAbilitiesSectionEnableJumping"]
      299 NAMECALL                         R14 R1 K20 ["getText"]
      301 CALL                             R14 3 1
      302 SETTABLEKS                       R14 R13 K35 ["Text"]
      304 NEWCLOSURE                       R14 P6
      305 CAPTURE                          VAL R5
      306 CAPTURE                          VAL R2
      307 SETTABLEKS                       R14 R13 K36 ["OnClick"]
      309 CALL                             R11 2 1
      310 SETTABLEKS                       R11 R10 K56 ["EnableJumpingCheckbox"]
      312 GETUPVAL                         R11 6
      313 CALL                             R11 0 1
      314 JUMPIFNOT                        R11 ; [+36]
      315 GETTABLEKS                       R12 R5 K57 ["defaultAbilitiesEnableReachingSetting"]
      317 FASTCALL2K                       ASSERT R12 K58 ; [+4]
      319 LOADK                            R13 K58 ["Expected reaching setting"]
      320 GETIMPORT                        R11 K5 [assert]
      322 CALL                             R11 2 1
      323 MOVE                             R12 R8
      324 JUMPIFNOT                        R12 ; [+24]
      325 GETUPVAL                         R12 9
      326 GETUPVAL                         R13 11
      327 DUPTABLE                         R14 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      328 MOVE                             R15 R3
      329 CALL                             R15 0 1
      330 SETTABLEKS                       R15 R14 K33 ["LayoutOrder"]
      332 GETTABLEKS                       R15 R11 K8 ["value"]
      334 SETTABLEKS                       R15 R14 K34 ["Checked"]
      336 LOADK                            R17 K18 ["MovementSettings"]
      337 LOADK                            R18 K59 ["DefaultAbilitiesSectionEnableReaching"]
      338 NAMECALL                         R15 R1 K20 ["getText"]
      340 CALL                             R15 3 1
      341 SETTABLEKS                       R15 R14 K35 ["Text"]
      343 NEWCLOSURE                       R15 P7
      344 CAPTURE                          VAL R11
      345 CAPTURE                          VAL R2
      346 SETTABLEKS                       R15 R14 K36 ["OnClick"]
      348 CALL                             R12 2 1
      349 SETTABLEKS                       R12 R10 K60 ["EnableReachingCheckbox"]
      351 MOVE                             R11 R8
      352 JUMPIFNOT                        R11 ; [+26]
      353 GETUPVAL                         R11 9
      354 GETUPVAL                         R12 11
      355 DUPTABLE                         R13 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      356 MOVE                             R14 R3
      357 CALL                             R14 0 1
      358 SETTABLEKS                       R14 R13 K33 ["LayoutOrder"]
      360 GETTABLEKS                       R14 R5 K61 ["defaultAbilitiesEnableRunningSetting"]
      362 GETTABLEKS                       R14 R14 K8 ["value"]
      364 SETTABLEKS                       R14 R13 K34 ["Checked"]
      366 LOADK                            R16 K18 ["MovementSettings"]
      367 LOADK                            R17 K62 ["DefaultAbilitiesSectionEnableRunning"]
      368 NAMECALL                         R14 R1 K20 ["getText"]
      370 CALL                             R14 3 1
      371 SETTABLEKS                       R14 R13 K35 ["Text"]
      373 NEWCLOSURE                       R14 P8
      374 CAPTURE                          VAL R5
      375 CAPTURE                          VAL R2
      376 SETTABLEKS                       R14 R13 K36 ["OnClick"]
      378 CALL                             R11 2 1
      379 SETTABLEKS                       R11 R10 K63 ["EnableRunningCheckbox"]
      381 MOVE                             R11 R8
      382 JUMPIFNOT                        R11 ; [+26]
      383 GETUPVAL                         R11 9
      384 GETUPVAL                         R12 11
      385 DUPTABLE                         R13 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      386 MOVE                             R14 R3
      387 CALL                             R14 0 1
      388 SETTABLEKS                       R14 R13 K33 ["LayoutOrder"]
      390 GETTABLEKS                       R14 R5 K64 ["defaultAbilitiesEnableSittingSetting"]
      392 GETTABLEKS                       R14 R14 K8 ["value"]
      394 SETTABLEKS                       R14 R13 K34 ["Checked"]
      396 LOADK                            R16 K18 ["MovementSettings"]
      397 LOADK                            R17 K65 ["DefaultAbilitiesSectionEnableSitting"]
      398 NAMECALL                         R14 R1 K20 ["getText"]
      400 CALL                             R14 3 1
      401 SETTABLEKS                       R14 R13 K35 ["Text"]
      403 NEWCLOSURE                       R14 P9
      404 CAPTURE                          VAL R5
      405 CAPTURE                          VAL R2
      406 SETTABLEKS                       R14 R13 K36 ["OnClick"]
      408 CALL                             R11 2 1
      409 SETTABLEKS                       R11 R10 K66 ["EnableSittingCheckbox"]
      411 GETUPVAL                         R11 7
      412 CALL                             R11 0 1
      413 JUMPIFNOT                        R11 ; [+36]
      414 GETTABLEKS                       R12 R5 K67 ["defaultAbilitiesEnableSprintingSetting"]
      416 FASTCALL2K                       ASSERT R12 K68 ; [+4]
      418 LOADK                            R13 K68 ["Expected sprinting setting"]
      419 GETIMPORT                        R11 K5 [assert]
      421 CALL                             R11 2 1
      422 MOVE                             R12 R8
      423 JUMPIFNOT                        R12 ; [+24]
      424 GETUPVAL                         R12 9
      425 GETUPVAL                         R13 11
      426 DUPTABLE                         R14 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      427 MOVE                             R15 R3
      428 CALL                             R15 0 1
      429 SETTABLEKS                       R15 R14 K33 ["LayoutOrder"]
      431 GETTABLEKS                       R15 R11 K8 ["value"]
      433 SETTABLEKS                       R15 R14 K34 ["Checked"]
      435 LOADK                            R17 K18 ["MovementSettings"]
      436 LOADK                            R18 K69 ["DefaultAbilitiesSectionEnableSprinting"]
      437 NAMECALL                         R15 R1 K20 ["getText"]
      439 CALL                             R15 3 1
      440 SETTABLEKS                       R15 R14 K35 ["Text"]
      442 NEWCLOSURE                       R15 P10
      443 CAPTURE                          VAL R11
      444 CAPTURE                          VAL R2
      445 SETTABLEKS                       R15 R14 K36 ["OnClick"]
      447 CALL                             R12 2 1
      448 SETTABLEKS                       R12 R10 K70 ["EnableSprintingCheckbox"]
      450 MOVE                             R11 R8
      451 JUMPIFNOT                        R11 ; [+26]
      452 GETUPVAL                         R11 9
      453 GETUPVAL                         R12 11
      454 DUPTABLE                         R13 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      455 MOVE                             R14 R3
      456 CALL                             R14 0 1
      457 SETTABLEKS                       R14 R13 K33 ["LayoutOrder"]
      459 GETTABLEKS                       R14 R5 K71 ["defaultAbilitiesEnableSwimmingSetting"]
      461 GETTABLEKS                       R14 R14 K8 ["value"]
      463 SETTABLEKS                       R14 R13 K34 ["Checked"]
      465 LOADK                            R16 K18 ["MovementSettings"]
      466 LOADK                            R17 K72 ["DefaultAbilitiesSectionEnableSwimming"]
      467 NAMECALL                         R14 R1 K20 ["getText"]
      469 CALL                             R14 3 1
      470 SETTABLEKS                       R14 R13 K35 ["Text"]
      472 NEWCLOSURE                       R14 P11
      473 CAPTURE                          VAL R5
      474 CAPTURE                          VAL R2
      475 SETTABLEKS                       R14 R13 K36 ["OnClick"]
      477 CALL                             R11 2 1
      478 SETTABLEKS                       R11 R10 K73 ["EnableSwimmingCheckbox"]
      480 GETUPVAL                         R11 8
      481 CALL                             R11 0 1
      482 JUMPIFNOT                        R11 ; [+36]
      483 GETTABLEKS                       R12 R5 K74 ["defaultAbilitiesEnableTurningSetting"]
      485 FASTCALL2K                       ASSERT R12 K75 ; [+4]
      487 LOADK                            R13 K75 ["Expected turning setting"]
      488 GETIMPORT                        R11 K5 [assert]
      490 CALL                             R11 2 1
      491 MOVE                             R12 R8
      492 JUMPIFNOT                        R12 ; [+24]
      493 GETUPVAL                         R12 9
      494 GETUPVAL                         R13 11
      495 DUPTABLE                         R14 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      496 MOVE                             R15 R3
      497 CALL                             R15 0 1
      498 SETTABLEKS                       R15 R14 K33 ["LayoutOrder"]
      500 GETTABLEKS                       R15 R11 K8 ["value"]
      502 SETTABLEKS                       R15 R14 K34 ["Checked"]
      504 LOADK                            R17 K18 ["MovementSettings"]
      505 LOADK                            R18 K76 ["DefaultAbilitiesSectionEnableTurning"]
      506 NAMECALL                         R15 R1 K20 ["getText"]
      508 CALL                             R15 3 1
      509 SETTABLEKS                       R15 R14 K35 ["Text"]
      511 NEWCLOSURE                       R15 P12
      512 CAPTURE                          VAL R11
      513 CAPTURE                          VAL R2
      514 SETTABLEKS                       R15 R14 K36 ["OnClick"]
      516 CALL                             R12 2 1
      517 SETTABLEKS                       R12 R10 K77 ["EnableTurningCheckbox"]
      519 GETUPVAL                         R11 9
      520 GETUPVAL                         R12 12
      521 DUPTABLE                         R13 K79 [{"text", "layoutOrder"}]
      522 LOADK                            R16 K18 ["MovementSettings"]
      523 LOADK                            R17 K80 ["DefaultAbilitiesSection"]
      524 NAMECALL                         R14 R1 K20 ["getText"]
      526 CALL                             R14 3 1
      527 SETTABLEKS                       R14 R13 K78 ["text"]
      529 GETTABLEKS                       R14 R0 K25 ["layoutOrder"]
      531 SETTABLEKS                       R14 R13 K25 ["layoutOrder"]
      533 MOVE                             R14 R10
      534 CALL                             R11 3 -1
      535 RETURN                           R11 -1
      536 GETUPVAL                         R10 9
      537 GETUPVAL                         R11 12
      538 DUPTABLE                         R12 K79 [{"text", "layoutOrder"}]
      539 LOADK                            R15 K18 ["MovementSettings"]
      540 LOADK                            R16 K80 ["DefaultAbilitiesSection"]
      541 NAMECALL                         R13 R1 K20 ["getText"]
      543 CALL                             R13 3 1
      544 SETTABLEKS                       R13 R12 K78 ["text"]
      546 GETTABLEKS                       R13 R0 K25 ["layoutOrder"]
      548 SETTABLEKS                       R13 R12 K25 ["layoutOrder"]
      550 DUPTABLE                         R13 K81 [{"CharacterControllerModeSelector", "EnableRunningCheckbox", "EnableJumpingCheckbox", "EnableSittingCheckbox", "EnableFallingDownCheckbox", "EnableGettingUpCheckbox", "EnableClimbingCheckbox", "EnableSwimmingCheckbox"}]
      551 JUMPIFNOT                        R6 ; [+2]
      552 LOADNIL                          R14
      553 JUMP                             ; [+28]
      554 GETUPVAL                         R14 9
      555 GETUPVAL                         R15 10
      556 DUPTABLE                         R16 K30 [{"layoutOrder", "items", "selected", "onItemActivated", "subText"}]
      557 MOVE                             R17 R3
      558 CALL                             R17 0 1
      559 SETTABLEKS                       R17 R16 K25 ["layoutOrder"]
      561 SETTABLEKS                       R9 R16 K26 ["items"]
      563 SETTABLEKS                       R7 R16 K27 ["selected"]
      565 NEWCLOSURE                       R17 P13
      566 CAPTURE                          VAL R7
      567 CAPTURE                          VAL R2
      568 CAPTURE                          VAL R5
      569 SETTABLEKS                       R17 R16 K28 ["onItemActivated"]
      571 LOADK                            R19 K18 ["MovementSettings"]
      572 JUMPIFNOT                        R8 ; [+2]
      573 LOADK                            R20 K31 ["AbilitiesSectionControllerModeLuaSubText"]
      574 JUMP                             ; [+1]
      575 LOADK                            R20 K32 ["AbilitiesSectionControllerModeLegacySubText"]
      576 NAMECALL                         R17 R1 K20 ["getText"]
      578 CALL                             R17 3 1
      579 SETTABLEKS                       R17 R16 K29 ["subText"]
      581 CALL                             R14 2 1
      582 SETTABLEKS                       R14 R13 K22 ["CharacterControllerModeSelector"]
      584 MOVE                             R14 R8
      585 JUMPIFNOT                        R14 ; [+26]
      586 GETUPVAL                         R14 9
      587 GETUPVAL                         R15 11
      588 DUPTABLE                         R16 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      589 MOVE                             R17 R3
      590 CALL                             R17 0 1
      591 SETTABLEKS                       R17 R16 K33 ["LayoutOrder"]
      593 GETTABLEKS                       R17 R5 K61 ["defaultAbilitiesEnableRunningSetting"]
      595 GETTABLEKS                       R17 R17 K8 ["value"]
      597 SETTABLEKS                       R17 R16 K34 ["Checked"]
      599 LOADK                            R19 K18 ["MovementSettings"]
      600 LOADK                            R20 K62 ["DefaultAbilitiesSectionEnableRunning"]
      601 NAMECALL                         R17 R1 K20 ["getText"]
      603 CALL                             R17 3 1
      604 SETTABLEKS                       R17 R16 K35 ["Text"]
      606 NEWCLOSURE                       R17 P14
      607 CAPTURE                          VAL R5
      608 CAPTURE                          VAL R2
      609 SETTABLEKS                       R17 R16 K36 ["OnClick"]
      611 CALL                             R14 2 1
      612 SETTABLEKS                       R14 R13 K63 ["EnableRunningCheckbox"]
      614 MOVE                             R14 R8
      615 JUMPIFNOT                        R14 ; [+26]
      616 GETUPVAL                         R14 9
      617 GETUPVAL                         R15 11
      618 DUPTABLE                         R16 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      619 MOVE                             R17 R3
      620 CALL                             R17 0 1
      621 SETTABLEKS                       R17 R16 K33 ["LayoutOrder"]
      623 GETTABLEKS                       R17 R5 K54 ["defaultAbilitiesEnableJumpingSetting"]
      625 GETTABLEKS                       R17 R17 K8 ["value"]
      627 SETTABLEKS                       R17 R16 K34 ["Checked"]
      629 LOADK                            R19 K18 ["MovementSettings"]
      630 LOADK                            R20 K55 ["DefaultAbilitiesSectionEnableJumping"]
      631 NAMECALL                         R17 R1 K20 ["getText"]
      633 CALL                             R17 3 1
      634 SETTABLEKS                       R17 R16 K35 ["Text"]
      636 NEWCLOSURE                       R17 P15
      637 CAPTURE                          VAL R5
      638 CAPTURE                          VAL R2
      639 SETTABLEKS                       R17 R16 K36 ["OnClick"]
      641 CALL                             R14 2 1
      642 SETTABLEKS                       R14 R13 K56 ["EnableJumpingCheckbox"]
      644 MOVE                             R14 R8
      645 JUMPIFNOT                        R14 ; [+26]
      646 GETUPVAL                         R14 9
      647 GETUPVAL                         R15 11
      648 DUPTABLE                         R16 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      649 MOVE                             R17 R3
      650 CALL                             R17 0 1
      651 SETTABLEKS                       R17 R16 K33 ["LayoutOrder"]
      653 GETTABLEKS                       R17 R5 K64 ["defaultAbilitiesEnableSittingSetting"]
      655 GETTABLEKS                       R17 R17 K8 ["value"]
      657 SETTABLEKS                       R17 R16 K34 ["Checked"]
      659 LOADK                            R19 K18 ["MovementSettings"]
      660 LOADK                            R20 K65 ["DefaultAbilitiesSectionEnableSitting"]
      661 NAMECALL                         R17 R1 K20 ["getText"]
      663 CALL                             R17 3 1
      664 SETTABLEKS                       R17 R16 K35 ["Text"]
      666 NEWCLOSURE                       R17 P16
      667 CAPTURE                          VAL R5
      668 CAPTURE                          VAL R2
      669 SETTABLEKS                       R17 R16 K36 ["OnClick"]
      671 CALL                             R14 2 1
      672 SETTABLEKS                       R14 R13 K66 ["EnableSittingCheckbox"]
      674 MOVE                             R14 R8
      675 JUMPIFNOT                        R14 ; [+26]
      676 GETUPVAL                         R14 9
      677 GETUPVAL                         R15 11
      678 DUPTABLE                         R16 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      679 MOVE                             R17 R3
      680 CALL                             R17 0 1
      681 SETTABLEKS                       R17 R16 K33 ["LayoutOrder"]
      683 GETTABLEKS                       R17 R5 K44 ["defaultAbilitiesEnableFallingDownSetting"]
      685 GETTABLEKS                       R17 R17 K8 ["value"]
      687 SETTABLEKS                       R17 R16 K34 ["Checked"]
      689 LOADK                            R19 K18 ["MovementSettings"]
      690 LOADK                            R20 K45 ["DefaultAbilitiesSectionEnableFallingDown"]
      691 NAMECALL                         R17 R1 K20 ["getText"]
      693 CALL                             R17 3 1
      694 SETTABLEKS                       R17 R16 K35 ["Text"]
      696 NEWCLOSURE                       R17 P17
      697 CAPTURE                          VAL R5
      698 CAPTURE                          VAL R2
      699 SETTABLEKS                       R17 R16 K36 ["OnClick"]
      701 CALL                             R14 2 1
      702 SETTABLEKS                       R14 R13 K46 ["EnableFallingDownCheckbox"]
      704 MOVE                             R14 R8
      705 JUMPIFNOT                        R14 ; [+26]
      706 GETUPVAL                         R14 9
      707 GETUPVAL                         R15 11
      708 DUPTABLE                         R16 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      709 MOVE                             R17 R3
      710 CALL                             R17 0 1
      711 SETTABLEKS                       R17 R16 K33 ["LayoutOrder"]
      713 GETTABLEKS                       R17 R5 K47 ["defaultAbilitiesEnableGettingUpSetting"]
      715 GETTABLEKS                       R17 R17 K8 ["value"]
      717 SETTABLEKS                       R17 R16 K34 ["Checked"]
      719 LOADK                            R19 K18 ["MovementSettings"]
      720 LOADK                            R20 K48 ["DefaultAbilitiesSectionEnableGettingUp"]
      721 NAMECALL                         R17 R1 K20 ["getText"]
      723 CALL                             R17 3 1
      724 SETTABLEKS                       R17 R16 K35 ["Text"]
      726 NEWCLOSURE                       R17 P18
      727 CAPTURE                          VAL R5
      728 CAPTURE                          VAL R2
      729 SETTABLEKS                       R17 R16 K36 ["OnClick"]
      731 CALL                             R14 2 1
      732 SETTABLEKS                       R14 R13 K49 ["EnableGettingUpCheckbox"]
      734 MOVE                             R14 R8
      735 JUMPIFNOT                        R14 ; [+26]
      736 GETUPVAL                         R14 9
      737 GETUPVAL                         R15 11
      738 DUPTABLE                         R16 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      739 MOVE                             R17 R3
      740 CALL                             R17 0 1
      741 SETTABLEKS                       R17 R16 K33 ["LayoutOrder"]
      743 GETTABLEKS                       R17 R5 K38 ["defaultAbilitiesEnableClimbingSetting"]
      745 GETTABLEKS                       R17 R17 K8 ["value"]
      747 SETTABLEKS                       R17 R16 K34 ["Checked"]
      749 LOADK                            R19 K18 ["MovementSettings"]
      750 LOADK                            R20 K39 ["DefaultAbilitiesSectionEnableClimbing"]
      751 NAMECALL                         R17 R1 K20 ["getText"]
      753 CALL                             R17 3 1
      754 SETTABLEKS                       R17 R16 K35 ["Text"]
      756 NEWCLOSURE                       R17 P19
      757 CAPTURE                          VAL R5
      758 CAPTURE                          VAL R2
      759 SETTABLEKS                       R17 R16 K36 ["OnClick"]
      761 CALL                             R14 2 1
      762 SETTABLEKS                       R14 R13 K23 ["EnableClimbingCheckbox"]
      764 MOVE                             R14 R8
      765 JUMPIFNOT                        R14 ; [+26]
      766 GETUPVAL                         R14 9
      767 GETUPVAL                         R15 11
      768 DUPTABLE                         R16 K37 [{"LayoutOrder", "Checked", "Text", "OnClick"}]
      769 MOVE                             R17 R3
      770 CALL                             R17 0 1
      771 SETTABLEKS                       R17 R16 K33 ["LayoutOrder"]
      773 GETTABLEKS                       R17 R5 K71 ["defaultAbilitiesEnableSwimmingSetting"]
      775 GETTABLEKS                       R17 R17 K8 ["value"]
      777 SETTABLEKS                       R17 R16 K34 ["Checked"]
      779 LOADK                            R19 K18 ["MovementSettings"]
      780 LOADK                            R20 K72 ["DefaultAbilitiesSectionEnableSwimming"]
      781 NAMECALL                         R17 R1 K20 ["getText"]
      783 CALL                             R17 3 1
      784 SETTABLEKS                       R17 R16 K35 ["Text"]
      786 NEWCLOSURE                       R17 P20
      787 CAPTURE                          VAL R5
      788 CAPTURE                          VAL R2
      789 SETTABLEKS                       R17 R16 K36 ["OnClick"]
      791 CALL                             R14 2 1
      792 SETTABLEKS                       R14 R13 K73 ["EnableSwimmingCheckbox"]
      794 CALL                             R10 3 -1
      795 RETURN                           R10 -1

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
       22 GETTABLEKS                       R3 R3 K7 ["Components"]
       24 GETTABLEKS                       R3 R3 K10 ["ExpandableSection"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K11 ["Packages"]
       31 GETTABLEKS                       R4 R4 K12 ["Framework"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K7 ["Components"]
       40 GETTABLEKS                       R5 R5 K13 ["GenericModeSelector"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K11 ["Packages"]
       47 GETTABLEKS                       R6 R6 K14 ["React"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K11 ["Packages"]
       54 GETTABLEKS                       R7 R7 K15 ["ReactUtils"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K6 ["Src"]
       61 GETTABLEKS                       R8 R8 K16 ["Flags"]
       63 GETTABLEKS                       R8 R8 K17 ["getEngineFeatureAvatarSettingsHighFidelityMotion"]
       65 CALL                             R7 1 1
       66 GETTABLEKS                       R8 R3 K18 ["ContextServices"]
       68 GETTABLEKS                       R9 R8 K19 ["Localization"]
       70 GETIMPORT                        R10 K5 [require]
       72 GETTABLEKS                       R11 R0 K6 ["Src"]
       74 GETTABLEKS                       R11 R11 K20 ["Util"]
       76 GETTABLEKS                       R11 R11 K21 ["Telemetry"]
       78 GETTABLEKS                       R11 R11 K22 ["TelemetryContext"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K6 ["Src"]
       85 GETTABLEKS                       R12 R12 K16 ["Flags"]
       87 GETTABLEKS                       R12 R12 K23 ["getFFlagAvatarSettingsCrouchSprintStrafe"]
       89 CALL                             R11 1 1
       90 GETIMPORT                        R12 K5 [require]
       92 GETTABLEKS                       R13 R0 K6 ["Src"]
       94 GETTABLEKS                       R13 R13 K16 ["Flags"]
       96 GETTABLEKS                       R13 R13 K24 ["getFFlagAvatarSettingsReachHold"]
       98 CALL                             R12 1 1
       99 GETIMPORT                        R13 K5 [require]
      101 GETTABLEKS                       R14 R0 K6 ["Src"]
      103 GETTABLEKS                       R14 R14 K16 ["Flags"]
      105 GETTABLEKS                       R14 R14 K25 ["getFFlagAvatarSettingsTurning"]
      107 CALL                             R13 1 1
      108 GETTABLEKS                       R14 R6 K26 ["createNextOrder"]
      110 GETTABLEKS                       R15 R5 K27 ["createElement"]
      112 GETTABLEKS                       R16 R3 K28 ["UI"]
      114 GETTABLEKS                       R17 R16 K29 ["Checkbox"]
      116 DUPCLOSURE                       R18 K30 [PROTO_21]
      117 CAPTURE                          VAL R9
      118 CAPTURE                          VAL R10
      119 CAPTURE                          VAL R14
      120 CAPTURE                          VAL R5
      121 CAPTURE                          VAL R1
      122 CAPTURE                          VAL R7
      123 CAPTURE                          VAL R12
      124 CAPTURE                          VAL R11
      125 CAPTURE                          VAL R13
      126 CAPTURE                          VAL R15
      127 CAPTURE                          VAL R4
      128 CAPTURE                          VAL R17
      129 CAPTURE                          VAL R2
      130 RETURN                           R18 1
