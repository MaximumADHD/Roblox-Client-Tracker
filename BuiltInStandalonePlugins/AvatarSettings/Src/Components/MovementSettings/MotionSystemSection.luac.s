PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R0 R1 ; [+9]
        3 GETUPVAL                         R1 1
        4 LOADK                            R3 K0 ["MotionSystemSelected"]
        5 DUPTABLE                         R4 K2 [{"motionSystem"}]
        6 SETTABLEKS                       R0 R4 K1 ["motionSystem"]
        8 NAMECALL                         R1 R1 K3 ["logCounter"]
       10 CALL                             R1 3 0
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K4 ["selectMotionSystem"]
       14 FASTCALL2K                       ASSERT R2 K5 ; [+4]
       16 LOADK                            R3 K5 ["Expected selectMotionSystem"]
       17 GETIMPORT                        R1 K7 [assert]
       19 CALL                             R1 2 1
       20 MOVE                             R2 R1
       21 MOVE                             R3 R0
       22 CALL                             R2 1 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K1 ["useContext"]
       11 GETUPVAL                         R4 3
       12 CALL                             R3 1 1
       13 GETTABLEKS                       R6 R3 K2 ["settings"]
       15 JUMPIFNOTEQKNIL                  R6 ; [+2]
       17 LOADB                            R5 0 +1
       18 LOADB                            R5 1
       19 FASTCALL2K                       ASSERT R5 K3 ; [+4]
       21 LOADK                            R6 K3 ["Settings must not be nil in AvatarSettingsContext"]
       22 GETIMPORT                        R4 K5 [assert]
       24 CALL                             R4 2 0
       25 GETTABLEKS                       R4 R3 K2 ["settings"]
       27 GETTABLEKS                       R4 R4 K6 ["movementSettings"]
       29 GETUPVAL                         R5 4
       30 GETTABLEKS                       R5 R5 K7 ["get"]
       32 MOVE                             R6 R4
       33 CALL                             R5 1 1
       34 NEWTABLE                         R6 0 3
       36 DUPTABLE                         R7 K11 [{["Id"] = "HighFidelity", ["Label"]}]
       37 LOADK                            R10 K12 ["MovementSettings"]
       38 LOADK                            R11 K13 ["MotionSystemHighFidelity"]
       39 NAMECALL                         R8 R1 K14 ["getText"]
       41 CALL                             R8 3 1
       42 SETTABLEKS                       R8 R7 K10 ["Label"]
       44 DUPTABLE                         R8 K16 [{["Id"] = "ClassicMovement", ["Label"]}]
       45 LOADK                            R11 K12 ["MovementSettings"]
       46 LOADK                            R12 K17 ["MotionSystemClassicMovement"]
       47 NAMECALL                         R9 R1 K14 ["getText"]
       49 CALL                             R9 3 1
       50 SETTABLEKS                       R9 R8 K10 ["Label"]
       52 DUPTABLE                         R9 K19 [{["Id"] = "LegacyHumanoid", ["Label"]}]
       53 LOADK                            R12 K12 ["MovementSettings"]
       54 LOADK                            R13 K20 ["AbilitiesSectionLegacyHumanoidButtonText"]
       55 NAMECALL                         R10 R1 K14 ["getText"]
       57 CALL                             R10 3 1
       58 SETTABLEKS                       R10 R9 K10 ["Label"]
       60 SETLIST                          R6 R7 3 [1]
       62 GETUPVAL                         R7 5
       63 GETUPVAL                         R8 6
       64 DUPTABLE                         R9 K25 [{["text"], ["layoutOrder"], ["alwaysExpanded"] = True}]
       65 LOADK                            R12 K12 ["MovementSettings"]
       66 LOADK                            R13 K26 ["MotionSystemTitle"]
       67 NAMECALL                         R10 R1 K14 ["getText"]
       69 CALL                             R10 3 1
       70 SETTABLEKS                       R10 R9 K21 ["text"]
       72 GETTABLEKS                       R10 R0 K22 ["layoutOrder"]
       74 SETTABLEKS                       R10 R9 K22 ["layoutOrder"]
       76 DUPTABLE                         R10 K28 [{"MotionSystemSelector"}]
       77 GETUPVAL                         R11 5
       78 GETUPVAL                         R12 7
       79 DUPTABLE                         R13 K34 [{["layoutOrder"] = 1, ["items"], ["selected"], ["onItemActivated"], ["subText"]}]
       80 SETTABLEKS                       R6 R13 K30 ["items"]
       82 SETTABLEKS                       R5 R13 K31 ["selected"]
       84 NEWCLOSURE                       R14 P0
       85 CAPTURE                          VAL R5
       86 CAPTURE                          VAL R2
       87 CAPTURE                          VAL R4
       88 SETTABLEKS                       R14 R13 K32 ["onItemActivated"]
       90 LOADK                            R16 K12 ["MovementSettings"]
       91 GETUPVAL                         R18 8
       92 GETTABLE                         R17 R18 R5
       93 NAMECALL                         R14 R1 K14 ["getText"]
       95 CALL                             R14 3 1
       96 SETTABLEKS                       R14 R13 K33 ["subText"]
       98 CALL                             R11 2 1
       99 SETTABLEKS                       R11 R10 K27 ["MotionSystemSelector"]
      101 CALL                             R7 3 -1
      102 RETURN                           R7 -1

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
       52 GETTABLEKS                       R7 R0 K6 ["Src"]
       54 GETTABLEKS                       R7 R7 K15 ["Util"]
       56 GETTABLEKS                       R7 R7 K16 ["Telemetry"]
       58 GETTABLEKS                       R7 R7 K17 ["TelemetryContext"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K6 ["Src"]
       65 GETTABLEKS                       R8 R8 K15 ["Util"]
       67 GETTABLEKS                       R8 R8 K18 ["motionSystemUtil"]
       69 CALL                             R7 1 1
       70 GETTABLEKS                       R8 R3 K19 ["ContextServices"]
       72 GETTABLEKS                       R9 R8 K20 ["Localization"]
       74 GETTABLEKS                       R10 R5 K21 ["createElement"]
       76 DUPTABLE                         R11 K28 [{["HighFidelity"] = "MotionSystemHighFidelitySubText", ["ClassicMovement"] = "MotionSystemClassicMovementSubText", ["LegacyHumanoid"] = "AbilitiesSectionControllerModeLegacySubText"}]
       77 DUPCLOSURE                       R12 K29 [PROTO_1]
       78 CAPTURE                          VAL R9
       79 CAPTURE                          VAL R6
       80 CAPTURE                          VAL R5
       81 CAPTURE                          VAL R1
       82 CAPTURE                          VAL R7
       83 CAPTURE                          VAL R10
       84 CAPTURE                          VAL R2
       85 CAPTURE                          VAL R4
       86 CAPTURE                          VAL R11
       87 RETURN                           R12 1
