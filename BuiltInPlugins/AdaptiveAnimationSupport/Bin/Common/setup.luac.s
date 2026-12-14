PROTO_0:
        0 LOADK                            R3 K0 ["HumanoidRigDescription"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+2]
        5 LOADB                            R1 1
        6 RETURN                           R1 1
        7 LOADK                            R3 K2 ["DigitsRigDescription"]
        8 NAMECALL                         R1 R0 K1 ["IsA"]
       10 CALL                             R1 2 1
       11 JUMPIFNOT                        R1 ; [+2]
       12 LOADB                            R1 1
       13 RETURN                           R1 1
       14 LOADB                            R1 0
       15 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+29]
        5 LENGTH                           R1 R0
        6 LOADN                            R2 0
        7 JUMPIFNOTLT                      R2 R1 ; [+26]
        9 GETIMPORT                        R1 K2 [pairs]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 3
       13 FORGPREP_NEXT                    R1
       14 LOADK                            R9 K3 ["HumanoidRigDescription"]
       15 NAMECALL                         R7 R5 K4 ["IsA"]
       17 CALL                             R7 2 1
       18 JUMPIFNOT                        R7 ; [+2]
       19 LOADB                            R6 1
       20 JUMP                             ; [+8]
       21 LOADK                            R9 K5 ["DigitsRigDescription"]
       22 NAMECALL                         R7 R5 K4 ["IsA"]
       24 CALL                             R7 2 1
       25 JUMPIFNOT                        R7 ; [+2]
       26 LOADB                            R6 1
       27 JUMP                             ; [+1]
       28 LOADB                            R6 0
       29 JUMPIFNOT                        R6 ; [+2]
       30 LOADB                            R6 1
       31 RETURN                           R6 1
       32 FORGLOOP                         R1 2 ; [-19]
       34 LOADB                            R1 0
       35 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+40]
        5 LENGTH                           R1 R0
        6 LOADN                            R2 0
        7 JUMPIFNOTLT                      R2 R1 ; [+37]
        9 GETIMPORT                        R1 K2 [pairs]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 3
       13 FORGPREP_NEXT                    R1
       14 LOADK                            R9 K3 ["HumanoidRigDescription"]
       15 NAMECALL                         R7 R5 K4 ["IsA"]
       17 CALL                             R7 2 1
       18 JUMPIFNOT                        R7 ; [+2]
       19 LOADB                            R6 1
       20 JUMP                             ; [+8]
       21 LOADK                            R9 K5 ["DigitsRigDescription"]
       22 NAMECALL                         R7 R5 K4 ["IsA"]
       24 CALL                             R7 2 1
       25 JUMPIFNOT                        R7 ; [+2]
       26 LOADB                            R6 1
       27 JUMP                             ; [+1]
       28 LOADB                            R6 0
       29 JUMPIFNOT                        R6 ; [+13]
       30 GETUPVAL                         R6 1
       31 GETTABLEKS                       R6 R6 K6 ["pluginLoader"]
       33 GETTABLEKS                       R6 R6 K7 ["_userHasInteracted"]
       35 JUMPIF                           R6 ; [+9]
       36 GETUPVAL                         R6 1
       37 GETTABLEKS                       R6 R6 K6 ["pluginLoader"]
       39 NAMECALL                         R6 R6 K8 ["_onUserInteracted"]
       41 CALL                             R6 1 0
       42 RETURN                           R0 0
       43 FORGLOOP                         R1 2 ; [-30]
       45 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["pluginLoader"]
        7 NAMECALL                         R0 R0 K2 ["_onUserInteracted"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Name"]
        3 SETTABLEKS                       R2 R0 K0 ["Name"]
        5 NEWTABLE                         R2 0 1
        7 DUPTABLE                         R3 K4 [{["uri"], ["isPreexistingAction"] = True}]
        8 DUPTABLE                         R4 K13 [{["DataModel"] = "Standalone", ["PluginId"] = "AdaptiveAnimationSupport", ["Category"] = "Actions", ["ItemId"] = "Toggle"}]
        9 SETTABLEKS                       R4 R3 K1 ["uri"]
       11 SETLIST                          R2 R3 1 [1]
       13 DUPTABLE                         R3 K20 [{["plugin"], ["pluginName"] = "AdaptiveAnimationSupport", ["translationResourceTable"], ["fallbackResourceTable"], ["noToolbar"] = True, ["actionInfos"]}]
       14 SETTABLEKS                       R0 R3 K14 ["plugin"]
       16 GETUPVAL                         R4 1
       17 SETTABLEKS                       R4 R3 K16 ["translationResourceTable"]
       19 GETUPVAL                         R4 2
       20 SETTABLEKS                       R4 R3 K17 ["fallbackResourceTable"]
       22 SETTABLEKS                       R2 R3 K19 ["actionInfos"]
       24 GETIMPORT                        R4 K22 [game]
       26 LOADK                            R6 K23 ["RunService"]
       27 NAMECALL                         R4 R4 K24 ["GetService"]
       29 CALL                             R4 2 1
       30 GETUPVAL                         R6 3
       31 GETTABLEKS                       R6 R6 K25 ["get"]
       33 CALL                             R6 0 1
       34 GETUPVAL                         R7 3
       35 GETTABLEKS                       R7 R7 K6 ["Standalone"]
       37 JUMPIFEQ                         R6 R7 ; [+2]
       39 LOADB                            R5 0 +1
       40 LOADB                            R5 1
       41 NAMECALL                         R6 R4 K26 ["IsEdit"]
       43 CALL                             R6 1 1
       44 JUMPIF                           R5 ; [+1]
       45 JUMPIFNOT                        R6 ; [+55]
       46 GETUPVAL                         R7 4
       47 GETTABLEKS                       R7 R7 K27 ["build"]
       49 MOVE                             R8 R3
       50 CALL                             R7 1 1
       51 GETIMPORT                        R8 K22 [game]
       53 LOADK                            R10 K28 ["Selection"]
       54 NAMECALL                         R8 R8 K24 ["GetService"]
       56 CALL                             R8 2 1
       57 DUPCLOSURE                       R9 K29 [PROTO_0]
       58 NEWCLOSURE                       R10 P1
       59 CAPTURE                          VAL R8
       60 GETTABLEKS                       R11 R8 K30 ["SelectionChangedThisFrame"]
       62 NEWCLOSURE                       R13 P2
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R7
       65 NAMECALL                         R11 R11 K31 ["Connect"]
       67 CALL                             R11 2 1
       68 GETTABLEKS                       R12 R0 K32 ["Unloading"]
       70 NEWCLOSURE                       R14 P3
       71 CAPTURE                          VAL R11
       72 NAMECALL                         R12 R12 K31 ["Connect"]
       74 CALL                             R12 2 0
       75 MOVE                             R12 R10
       76 CALL                             R12 0 1
       77 JUMPIFNOT                        R12 ; [+11]
       78 LOADNIL                          R13
       79 GETTABLEKS                       R14 R4 K33 ["Heartbeat"]
       81 NEWCLOSURE                       R16 P4
       82 CAPTURE                          REF R13
       83 CAPTURE                          VAL R7
       84 NAMECALL                         R14 R14 K31 ["Connect"]
       86 CALL                             R14 2 1
       87 MOVE                             R13 R14
       88 CLOSEUPVALS                      R13
       89 GETTABLEKS                       R13 R7 K34 ["pluginLoader"]
       91 NAMECALL                         R13 R13 K35 ["waitForUserInteraction"]
       93 CALL                             R13 1 1
       94 JUMPIF                           R13 ; [+1]
       95 RETURN                           R0 0
       96 MOVE                             R14 R1
       97 MOVE                             R15 R0
       98 MOVE                             R16 R7
       99 CALL                             R14 2 0
      100 RETURN                           R0 0
      101 GETUPVAL                         R7 4
      102 GETTABLEKS                       R7 R7 K27 ["build"]
      104 MOVE                             R8 R3
      105 CALL                             R7 1 0
      106 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["PluginLoader"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["PluginLoaderBuilder"]
       16 GETTABLEKS                       R3 R0 K9 ["Src"]
       18 GETTABLEKS                       R3 R3 K10 ["Resources"]
       20 GETTABLEKS                       R3 R3 K11 ["Localization"]
       22 GETTABLEKS                       R3 R3 K12 ["SourceStrings"]
       24 GETTABLEKS                       R4 R0 K9 ["Src"]
       26 GETTABLEKS                       R4 R4 K10 ["Resources"]
       28 GETTABLEKS                       R4 R4 K11 ["Localization"]
       30 GETTABLEKS                       R4 R4 K13 ["LocalizedStrings"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K14 ["Bin"]
       36 GETTABLEKS                       R6 R6 K15 ["Common"]
       38 GETTABLEKS                       R6 R6 K16 ["pluginType"]
       40 CALL                             R5 1 1
       41 DUPCLOSURE                       R6 K17 [PROTO_5]
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R4
       44 CAPTURE                          VAL R3
       45 CAPTURE                          VAL R5
       46 CAPTURE                          VAL R2
       47 RETURN                           R6 1
