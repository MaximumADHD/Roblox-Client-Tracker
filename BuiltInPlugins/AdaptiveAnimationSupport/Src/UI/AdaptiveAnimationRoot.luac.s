PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["applyTposeAdjustment"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+16]
        9 NAMECALL                         R2 R0 K1 ["GetChildren"]
       11 CALL                             R2 1 3
       12 FORGPREP                         R2
       13 LOADK                            R9 K2 ["DigitsRigDescription"]
       14 NAMECALL                         R7 R6 K3 ["IsA"]
       16 CALL                             R7 2 1
       17 JUMPIFNOT                        R7 ; [+5]
       18 GETUPVAL                         R7 2
       19 GETTABLEKS                       R7 R7 K0 ["applyTposeAdjustment"]
       21 MOVE                             R8 R6
       22 CALL                             R7 1 0
       23 FORGLOOP                         R2 2 ; [-11]
       25 RETURN                           R0 0

PROTO_1:
        0 MOVE                             R3 R2
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 MOVE                             R10 R7
        5 NAMECALL                         R8 R0 K0 ["GetJoint"]
        7 CALL                             R8 2 1
        8 JUMPIFNOTEQ                      R8 R1 ; [+2]
       10 RETURN                           R7 1
       11 FORGLOOP                         R3 2 ; [-8]
       13 LOADNIL                          R3
       14 RETURN                           R3 1

PROTO_2:
        0 LOADN                            R3 1
        1 LOADN                            R4 4
        2 NAMECALL                         R1 R0 K0 ["sub"]
        4 CALL                             R1 3 1
        5 JUMPIFNOTEQKS                    R1 K1 ["Left"] ; [+8]
        7 LOADK                            R2 K2 ["Right"]
        8 LOADN                            R5 5
        9 NAMECALL                         R3 R0 K0 ["sub"]
       11 CALL                             R3 2 1
       12 CONCAT                           R1 R2 R3
       13 RETURN                           R1 1
       14 LOADN                            R3 1
       15 LOADN                            R4 5
       16 NAMECALL                         R1 R0 K0 ["sub"]
       18 CALL                             R1 3 1
       19 JUMPIFNOTEQKS                    R1 K2 ["Right"] ; [+8]
       21 LOADK                            R2 K1 ["Left"]
       22 LOADN                            R5 6
       23 NAMECALL                         R3 R0 K0 ["sub"]
       25 CALL                             R3 2 1
       26 CONCAT                           R1 R2 R3
       27 RETURN                           R1 1
       28 LOADNIL                          R1
       29 RETURN                           R1 1

PROTO_3:
        0 MOVE                             R4 R3
        1 LOADNIL                          R5
        2 LOADNIL                          R6
        3 FORGPREP                         R4
        4 JUMPIFEQ                         R8 R2 ; [+12]
        6 MOVE                             R11 R8
        7 NAMECALL                         R9 R0 K0 ["GetJoint"]
        9 CALL                             R9 2 1
       10 JUMPIFNOTEQ                      R9 R1 ; [+6]
       12 MOVE                             R11 R8
       13 LOADNIL                          R12
       14 NAMECALL                         R9 R0 K1 ["SetJoint"]
       16 CALL                             R9 3 0
       17 FORGLOOP                         R4 2 ; [-14]
       19 RETURN                           R0 0

PROTO_4:
        0 NEWTABLE                         R2 0 0
        2 LOADK                            R5 K0 ["HumanoidRigDescription"]
        3 NAMECALL                         R3 R0 K1 ["IsA"]
        5 CALL                             R3 2 1
        6 JUMPIFNOT                        R3 ; [+19]
        7 NAMECALL                         R3 R0 K2 ["GetChildren"]
        9 CALL                             R3 1 3
       10 FORGPREP                         R3
       11 LOADK                            R10 K3 ["DigitsRigDescription"]
       12 NAMECALL                         R8 R7 K1 ["IsA"]
       14 CALL                             R8 2 1
       15 JUMPIFNOT                        R8 ; [+7]
       16 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       18 MOVE                             R9 R2
       19 MOVE                             R10 R7
       20 GETIMPORT                        R8 K6 [table.insert]
       22 CALL                             R8 2 0
       23 FORGLOOP                         R3 2 ; [-13]
       25 JUMP                             ; [+40]
       26 LOADK                            R5 K3 ["DigitsRigDescription"]
       27 NAMECALL                         R3 R0 K1 ["IsA"]
       29 CALL                             R3 2 1
       30 JUMPIFNOT                        R3 ; [+35]
       31 GETTABLEKS                       R3 R0 K7 ["Parent"]
       33 JUMPIFNOT                        R3 ; [+32]
       34 LOADK                            R6 K0 ["HumanoidRigDescription"]
       35 NAMECALL                         R4 R3 K1 ["IsA"]
       37 CALL                             R4 2 1
       38 JUMPIFNOT                        R4 ; [+27]
       39 FASTCALL2                        TABLE_INSERT R2 R3 ; [+5]
       41 MOVE                             R5 R2
       42 MOVE                             R6 R3
       43 GETIMPORT                        R4 K6 [table.insert]
       45 CALL                             R4 2 0
       46 NAMECALL                         R4 R3 K2 ["GetChildren"]
       48 CALL                             R4 1 3
       49 FORGPREP                         R4
       50 LOADK                            R11 K3 ["DigitsRigDescription"]
       51 NAMECALL                         R9 R8 K1 ["IsA"]
       53 CALL                             R9 2 1
       54 JUMPIFNOT                        R9 ; [+9]
       55 JUMPIFEQ                         R8 R0 ; [+8]
       57 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       59 MOVE                             R10 R2
       60 MOVE                             R11 R8
       61 GETIMPORT                        R9 K6 [table.insert]
       63 CALL                             R9 2 0
       64 FORGLOOP                         R4 2 ; [-15]
       66 MOVE                             R3 R2
       67 LOADNIL                          R4
       68 LOADNIL                          R5
       69 FORGPREP                         R3
       70 LOADK                            R11 K3 ["DigitsRigDescription"]
       71 NAMECALL                         R9 R7 K1 ["IsA"]
       73 CALL                             R9 2 1
       74 JUMPIFNOT                        R9 ; [+4]
       75 GETUPVAL                         R8 0
       76 GETTABLEKS                       R8 R8 K8 ["handRigLabels"]
       78 JUMP                             ; [+3]
       79 GETUPVAL                         R8 0
       80 GETTABLEKS                       R8 R8 K9 ["bodyRigLabels"]
       82 MOVE                             R9 R8
       83 LOADNIL                          R10
       84 LOADNIL                          R11
       85 FORGPREP                         R9
       86 MOVE                             R16 R13
       87 NAMECALL                         R14 R7 K10 ["GetJoint"]
       89 CALL                             R14 2 1
       90 JUMPIFNOTEQ                      R14 R1 ; [+6]
       92 MOVE                             R16 R13
       93 LOADNIL                          R17
       94 NAMECALL                         R14 R7 K11 ["SetJoint"]
       96 CALL                             R14 3 0
       97 FORGLOOP                         R9 2 ; [-12]
       99 FORGLOOP                         R3 2 ; [-30]
      101 RETURN                           R0 0

PROTO_5:
        0 NAMECALL                         R2 R0 K0 ["GetChildren"]
        2 CALL                             R2 1 3
        3 FORGPREP                         R2
        4 LOADK                            R9 K1 ["DigitsRigDescription"]
        5 NAMECALL                         R7 R6 K2 ["IsA"]
        7 CALL                             R7 2 1
        8 JUMPIFNOT                        R7 ; [+5]
        9 GETTABLEKS                       R7 R6 K3 ["Side"]
       11 JUMPIFNOTEQ                      R7 R1 ; [+2]
       13 RETURN                           R6 1
       14 FORGLOOP                         R2 2 ; [-11]
       16 LOADNIL                          R2
       17 RETURN                           R2 1

PROTO_6:
        0 LOADK                            R3 K0 ["HumanoidRigDescription"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R0 1
        6 LOADK                            R3 K2 ["DigitsRigDescription"]
        7 NAMECALL                         R1 R0 K1 ["IsA"]
        9 CALL                             R1 2 1
       10 JUMPIFNOT                        R1 ; [+9]
       11 GETTABLEKS                       R1 R0 K3 ["Parent"]
       13 JUMPIFNOT                        R1 ; [+6]
       14 LOADK                            R4 K0 ["HumanoidRigDescription"]
       15 NAMECALL                         R2 R1 K1 ["IsA"]
       17 CALL                             R2 2 1
       18 JUMPIFNOT                        R2 ; [+1]
       19 RETURN                           R1 1
       20 LOADNIL                          R1
       21 RETURN                           R1 1

PROTO_7:
        0 JUMPIFNOT                        R0 ; [+1]
        1 JUMPIF                           R1 ; [+2]
        2 LOADB                            R2 0
        3 RETURN                           R2 1
        4 JUMPIFNOTEQ                      R0 R1 ; [+3]
        6 LOADB                            R2 1
        7 RETURN                           R2 1
        8 DUPCLOSURE                       R2 K0 [PROTO_6]
        9 LOADK                            R6 K1 ["HumanoidRigDescription"]
       10 NAMECALL                         R4 R0 K2 ["IsA"]
       12 CALL                             R4 2 1
       13 JUMPIFNOT                        R4 ; [+2]
       14 MOVE                             R3 R0
       15 JUMP                             ; [+16]
       16 LOADK                            R6 K3 ["DigitsRigDescription"]
       17 NAMECALL                         R4 R0 K2 ["IsA"]
       19 CALL                             R4 2 1
       20 JUMPIFNOT                        R4 ; [+10]
       21 GETTABLEKS                       R4 R0 K4 ["Parent"]
       23 JUMPIFNOT                        R4 ; [+7]
       24 LOADK                            R7 K1 ["HumanoidRigDescription"]
       25 NAMECALL                         R5 R4 K2 ["IsA"]
       27 CALL                             R5 2 1
       28 JUMPIFNOT                        R5 ; [+2]
       29 MOVE                             R3 R4
       30 JUMP                             ; [+1]
       31 LOADNIL                          R3
       32 LOADK                            R7 K1 ["HumanoidRigDescription"]
       33 NAMECALL                         R5 R1 K2 ["IsA"]
       35 CALL                             R5 2 1
       36 JUMPIFNOT                        R5 ; [+2]
       37 MOVE                             R4 R1
       38 JUMP                             ; [+16]
       39 LOADK                            R7 K3 ["DigitsRigDescription"]
       40 NAMECALL                         R5 R1 K2 ["IsA"]
       42 CALL                             R5 2 1
       43 JUMPIFNOT                        R5 ; [+10]
       44 GETTABLEKS                       R5 R1 K4 ["Parent"]
       46 JUMPIFNOT                        R5 ; [+7]
       47 LOADK                            R8 K1 ["HumanoidRigDescription"]
       48 NAMECALL                         R6 R5 K2 ["IsA"]
       50 CALL                             R6 2 1
       51 JUMPIFNOT                        R6 ; [+2]
       52 MOVE                             R4 R5
       53 JUMP                             ; [+1]
       54 LOADNIL                          R4
       55 LOADB                            R5 0
       56 JUMPIFEQKNIL                     R3 ; [+5]
       58 JUMPIFEQ                         R3 R4 ; [+2]
       60 LOADB                            R5 0 +1
       61 LOADB                            R5 1
       62 RETURN                           R5 1

PROTO_8:
        0 JUMPIFNOT                        R0 ; [+5]
        1 LOADK                            R4 K0 ["HumanoidRigDescription"]
        2 NAMECALL                         R2 R0 K1 ["IsA"]
        4 CALL                             R2 2 1
        5 JUMPIF                           R2 ; [+2]
        6 LOADNIL                          R2
        7 RETURN                           R2 1
        8 NAMECALL                         R2 R0 K2 ["GetChildren"]
       10 CALL                             R2 1 3
       11 FORGPREP                         R2
       12 LOADK                            R9 K3 ["DigitsRigDescription"]
       13 NAMECALL                         R7 R6 K1 ["IsA"]
       15 CALL                             R7 2 1
       16 JUMPIFNOT                        R7 ; [+15]
       17 GETUPVAL                         R7 0
       18 GETTABLEKS                       R7 R7 K4 ["handRigLabels"]
       20 LOADNIL                          R8
       21 LOADNIL                          R9
       22 FORGPREP                         R7
       23 MOVE                             R14 R11
       24 NAMECALL                         R12 R6 K5 ["GetJoint"]
       26 CALL                             R12 2 1
       27 JUMPIFNOTEQ                      R12 R1 ; [+2]
       29 RETURN                           R6 1
       30 FORGLOOP                         R7 2 ; [-8]
       32 FORGLOOP                         R2 2 ; [-21]
       34 LOADNIL                          R2
       35 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+1]
        5 RETURN                           R2 1
        6 GETIMPORT                        R3 K2 [Instance.new]
        8 LOADK                            R4 K3 ["DigitsRigDescription"]
        9 CALL                             R3 1 1
       10 SETTABLEKS                       R1 R3 K4 ["Side"]
       12 GETIMPORT                        R5 K8 [Enum.DigitsRigDescriptionSide.Left]
       14 JUMPIFNOTEQ                      R1 R5 ; [+3]
       16 LOADK                            R4 K9 ["LeftHandDescription"]
       17 JUMP                             ; [+1]
       18 LOADK                            R4 K10 ["RightHandDescription"]
       19 SETTABLEKS                       R4 R3 K11 ["Name"]
       21 SETTABLEKS                       R0 R3 K12 ["Parent"]
       23 GETIMPORT                        R5 K8 [Enum.DigitsRigDescriptionSide.Left]
       25 JUMPIFNOTEQ                      R1 R5 ; [+4]
       27 GETIMPORT                        R4 K15 [Enum.RigLabel.LeftWrist]
       29 JUMP                             ; [+2]
       30 GETIMPORT                        R4 K17 [Enum.RigLabel.RightWrist]
       32 MOVE                             R7 R4
       33 NAMECALL                         R5 R0 K18 ["GetJoint"]
       35 CALL                             R5 2 1
       36 JUMPIFNOT                        R5 ; [+12]
       37 GETUPVAL                         R6 1
       38 GETTABLEKS                       R6 R6 K19 ["HandAutomapper"]
       40 GETTABLEKS                       R6 R6 K20 ["setupHand"]
       42 MOVE                             R7 R3
       43 MOVE                             R8 R5
       44 MOVE                             R9 R1
       45 GETUPVAL                         R10 1
       46 GETTABLEKS                       R10 R10 K21 ["handRigLabels"]
       48 CALL                             R6 4 0
       49 RETURN                           R3 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["createPortal"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K2 ["createElement"]
       11 LOADK                            R5 K3 ["ScreenGui"]
       12 DUPTABLE                         R6 K9 [{["Archivable"] = False, ["DisplayOrder"], ["ZIndexBehavior"], ["ref"]}]
       13 GETUPVAL                         R7 2
       14 GETTABLEKS                       R7 R7 K10 ["DISPLAY_ORDER_MANNEQUIN"]
       16 SETTABLEKS                       R7 R6 K6 ["DisplayOrder"]
       18 GETIMPORT                        R7 K13 [Enum.ZIndexBehavior.Sibling]
       20 SETTABLEKS                       R7 R6 K7 ["ZIndexBehavior"]
       22 SETTABLEKS                       R2 R6 K8 ["ref"]
       24 GETUPVAL                         R7 0
       25 GETTABLEKS                       R7 R7 K2 ["createElement"]
       27 GETUPVAL                         R8 3
       28 GETTABLEKS                       R8 R8 K14 ["Components"]
       30 GETTABLEKS                       R8 R8 K15 ["FoundationProviderAdapter"]
       32 DUPTABLE                         R9 K17 [{"overlayGui"}]
       33 MOVE                             R10 R1
       34 JUMPIF                           R10 ; [+1]
       35 GETUPVAL                         R10 4
       36 SETTABLEKS                       R10 R9 K16 ["overlayGui"]
       38 GETTABLEKS                       R11 R0 K18 ["mannequin"]
       40 ORK                              R10 R11 K5 [False]
       41 GETTABLEKS                       R12 R0 K19 ["handMannequin"]
       43 ORK                              R11 R12 K5 [False]
       44 CALL                             R7 4 -1
       45 CALL                             R4 -1 1
       46 GETUPVAL                         R5 4
       47 LOADK                            R6 K20 ["MannequinPanel"]
       48 CALL                             R3 3 -1
       49 RETURN                           R3 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Changed"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 NAMECALL                         R0 R0 K1 ["Connect"]
        7 CALL                             R0 2 1
        8 GETUPVAL                         R1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K2 ["get"]
       12 CALL                             R2 0 -1
       13 CALL                             R1 -1 0
       14 NEWCLOSURE                       R1 P1
       15 CAPTURE                          VAL R0
       16 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["set"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["pluginLoaderContext"]
        7 JUMPIFNOT                        R0 ; [+3]
        8 GETTABLEKS                       R1 R0 K1 ["mainButton"]
       10 JUMPIF                           R1 ; [+1]
       11 RETURN                           R0 0
       12 GETTABLEKS                       R1 R0 K1 ["mainButton"]
       14 GETUPVAL                         R3 2
       15 NAMECALL                         R1 R1 K2 ["SetActive"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K8 [{[1] = "Standalone", ["PluginId"] = "AdaptiveAnimationSupport", ["Category"] = "Actions", ["ItemId"] = "Toggle"}]
        2 NAMECALL                         R0 R0 K9 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 JUMPIFEQKNIL                     R0 ; [+28]
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K0 ["current"]
       10 JUMPIF                           R0 ; [+23]
       11 GETUPVAL                         R0 3
       12 GETTABLEKS                       R0 R0 K1 ["pluginLoaderContext"]
       14 JUMPIFNOT                        R0 ; [+16]
       15 GETTABLEKS                       R1 R0 K2 ["actionTriggeredSignals"]
       17 JUMPIFNOT                        R1 ; [+13]
       18 GETUPVAL                         R1 3
       19 GETTABLEKS                       R1 R1 K3 ["Plugin"]
       21 LOADK                            R3 K4 ["Actions"]
       22 NAMECALL                         R1 R1 K5 ["GetPluginComponent"]
       24 CALL                             R1 2 1
       25 GETIMPORT                        R2 K8 [task.spawn]
       27 NEWCLOSURE                       R3 P0
       28 CAPTURE                          VAL R1
       29 CALL                             R2 1 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R1 4
       32 LOADB                            R2 1
       33 CALL                             R1 1 0
       34 RETURN                           R0 0

PROTO_18:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+20]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 JUMPIFNOT                        R0 ; [+16]
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K0 ["current"]
       10 JUMPIF                           R0 ; [+12]
       11 GETUPVAL                         R0 3
       12 NEWTABLE                         R2 0 1
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K0 ["current"]
       17 SETLIST                          R2 R3 1 [1]
       19 NAMECALL                         R0 R0 K1 ["Set"]
       21 CALL                             R0 2 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R0 4
       24 DUPCLOSURE                       R1 K2 [PROTO_18]
       25 CALL                             R0 1 0
       26 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+4]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 JUMPIF                           R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K0 ["pluginLoaderContext"]
       10 JUMPIF                           R0 ; [+1]
       11 RETURN                           R0 0
       12 GETTABLEKS                       R2 R0 K1 ["actionTriggeredSignals"]
       14 JUMPIFNOT                        R2 ; [+8]
       15 GETTABLEKS                       R3 R0 K1 ["actionTriggeredSignals"]
       17 GETTABLEN                        R2 R3 1
       18 JUMPIFNOT                        R2 ; [+4]
       19 GETTABLEKS                       R2 R0 K1 ["actionTriggeredSignals"]
       21 GETTABLEN                        R1 R2 1
       22 JUMP                             ; [+2]
       23 GETTABLEKS                       R1 R0 K2 ["mainButtonClickedSignal"]
       25 JUMPIF                           R1 ; [+1]
       26 RETURN                           R0 0
       27 NEWCLOSURE                       R4 P0
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U3
       30 CAPTURE                          UPVAL U4
       31 CAPTURE                          UPVAL U5
       32 CAPTURE                          UPVAL U6
       33 NAMECALL                         R2 R1 K3 ["Connect"]
       35 CALL                             R2 2 1
       36 NEWCLOSURE                       R3 P1
       37 CAPTURE                          VAL R2
       38 RETURN                           R3 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+8]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["clearTransforms"]
        7 GETUPVAL                         R1 0
        8 GETUPVAL                         R2 1
        9 CALL                             R0 2 0
       10 GETUPVAL                         R0 3
       11 JUMPIFNOT                        R0 ; [+5]
       12 GETUPVAL                         R0 3
       13 LOADN                            R2 0
       14 NAMECALL                         R0 R0 K1 ["StepAnimations"]
       16 CALL                             R0 2 0
       17 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K8 [{[1] = "Standalone", ["PluginId"] = "AdaptiveAnimationSupport", ["Category"] = "Actions", ["ItemId"] = "Toggle"}]
        2 NAMECALL                         R0 R0 K9 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 2
        5 LOADK                            R1 K0 ["mapping"]
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 3
        8 JUMPIFNOT                        R0 ; [+11]
        9 GETUPVAL                         R0 4
       10 NEWTABLE                         R2 0 1
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K1 ["Parent"]
       15 SETLIST                          R2 R3 1 [1]
       17 NAMECALL                         R0 R0 K2 ["Set"]
       19 CALL                             R0 2 0
       20 GETUPVAL                         R0 5
       21 CALL                             R0 0 1
       22 JUMPIFNOT                        R0 ; [+6]
       23 GETUPVAL                         R0 6
       24 GETTABLEKS                       R0 R0 K3 ["Plugin"]
       26 NAMECALL                         R0 R0 K4 ["Deactivate"]
       28 CALL                             R0 1 0
       29 GETUPVAL                         R0 6
       30 GETTABLEKS                       R0 R0 K5 ["pluginLoaderContext"]
       32 JUMPIFNOT                        R0 ; [+16]
       33 GETTABLEKS                       R1 R0 K6 ["actionTriggeredSignals"]
       35 JUMPIFNOT                        R1 ; [+13]
       36 GETUPVAL                         R1 6
       37 GETTABLEKS                       R1 R1 K3 ["Plugin"]
       39 LOADK                            R3 K7 ["Actions"]
       40 NAMECALL                         R1 R1 K8 ["GetPluginComponent"]
       42 CALL                             R1 2 1
       43 GETIMPORT                        R2 K11 [task.spawn]
       45 NEWCLOSURE                       R3 P0
       46 CAPTURE                          VAL R1
       47 CALL                             R2 1 0
       48 RETURN                           R0 0
       49 GETUPVAL                         R1 7
       50 LOADB                            R2 0
       51 CALL                             R1 1 0
       52 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R2 R2 K1 ["getValue"]
        4 CALL                             R2 1 1
        5 ADDK                             R1 R2 K0 [1]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETIMPORT                        R0 K1 [game]
        5 LOADK                            R2 K2 ["RunService"]
        6 NAMECALL                         R0 R0 K3 ["GetService"]
        8 CALL                             R0 2 1
        9 GETTABLEKS                       R0 R0 K4 ["Heartbeat"]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 NAMECALL                         R0 R0 K5 ["Connect"]
       16 CALL                             R0 2 1
       17 NEWCLOSURE                       R1 P1
       18 CAPTURE                          VAL R0
       19 RETURN                           R1 1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getJointPosition"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 LOADK                            R2 K1 [{0.5, 0.5, 0.5}]
        6 SUB                              R1 R0 R2
        7 LOADK                            R3 K1 [{0.5, 0.5, 0.5}]
        8 ADD                              R2 R0 R3
        9 RETURN                           R1 2

PROTO_30:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 JUMPIF                           R0 ; [+2]
        7 LOADNIL                          R0
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 2
       10 LOADN                            R2 1
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U1
       14 NAMECALL                         R0 R0 K0 ["AddFocusCallback"]
       16 CALL                             R0 3 1
       17 NEWCLOSURE                       R1 P1
       18 CAPTURE                          VAL R0
       19 RETURN                           R1 1

PROTO_32:
        0 GETUPVAL                         R5 0
        1 LOADB                            R6 1
        2 SETTABLEKS                       R6 R5 K0 ["current"]
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K0 ["current"]
        7 JUMPIFEQ                         R5 R3 ; [+9]
        9 GETUPVAL                         R5 2
       10 NEWTABLE                         R6 0 0
       12 SETTABLEKS                       R6 R5 K0 ["current"]
       14 GETUPVAL                         R5 1
       15 SETTABLEKS                       R3 R5 K0 ["current"]
       17 JUMPIF                           R2 ; [+5]
       18 GETUPVAL                         R5 0
       19 LOADB                            R6 0
       20 SETTABLEKS                       R6 R5 K0 ["current"]
       22 RETURN                           R0 0
       23 GETTABLEKS                       R5 R1 K1 ["Position"]
       25 JUMPIFEQKNIL                     R4 ; [+3]
       27 MOVE                             R6 R4
       28 JUMP                             ; [+31]
       29 LOADB                            R6 0
       30 GETTABLEKS                       R8 R5 K2 ["X"]
       32 FASTCALL1                        MATH_ABS R8 ; [+2]
       33 GETIMPORT                        R7 K5 [math.abs]
       35 CALL                             R7 1 1
       36 LOADK                            R8 K6 [1E-06]
       37 JUMPIFNOTLT                      R7 R8 ; [+22]
       39 LOADB                            R6 0
       40 GETTABLEKS                       R8 R5 K7 ["Y"]
       42 FASTCALL1                        MATH_ABS R8 ; [+2]
       43 GETIMPORT                        R7 K5 [math.abs]
       45 CALL                             R7 1 1
       46 LOADK                            R8 K6 [1E-06]
       47 JUMPIFNOTLT                      R7 R8 ; [+12]
       49 GETTABLEKS                       R8 R5 K8 ["Z"]
       51 FASTCALL1                        MATH_ABS R8 ; [+2]
       52 GETIMPORT                        R7 K5 [math.abs]
       54 CALL                             R7 1 1
       55 LOADK                            R8 K6 [1E-06]
       56 JUMPIFLT                         R7 R8 ; [+2]
       58 LOADB                            R6 0 +1
       59 LOADB                            R6 1
       60 LOADNIL                          R7
       61 JUMPIFNOT                        R6 ; [+20]
       62 GETUPVAL                         R8 3
       63 GETTABLEKS                       R8 R8 K9 ["axisAngleFromRotation"]
       65 MOVE                             R9 R1
       66 CALL                             R8 1 2
       67 MOVE                             R12 R8
       68 NAMECALL                         R10 R2 K10 ["VectorToObjectSpace"]
       70 CALL                             R10 2 1
       71 GETIMPORT                        R11 K13 [CFrame.fromAxisAngle]
       73 MOVE                             R12 R10
       74 MOVE                             R13 R9
       75 CALL                             R11 2 1
       76 MUL                              R12 R2 R11
       77 NAMECALL                         R13 R2 K14 ["Inverse"]
       79 CALL                             R13 1 1
       80 MUL                              R7 R13 R12
       81 JUMP                             ; [+5]
       82 MUL                              R8 R1 R2
       83 NAMECALL                         R9 R2 K14 ["Inverse"]
       85 CALL                             R9 1 1
       86 MUL                              R7 R9 R8
       87 LOADNIL                          R8
       88 GETUPVAL                         R9 4
       89 JUMPIFNOT                        R9 ; [+8]
       90 GETUPVAL                         R9 5
       91 GETTABLEKS                       R9 R9 K15 ["getRigLabelForJoint"]
       93 GETUPVAL                         R10 6
       94 MOVE                             R11 R0
       95 CALL                             R9 2 1
       96 MOVE                             R8 R9
       97 JUMP                             ; [+7]
       98 GETUPVAL                         R9 7
       99 GETTABLEKS                       R9 R9 K15 ["getRigLabelForJoint"]
      101 GETUPVAL                         R10 6
      102 MOVE                             R11 R0
      103 CALL                             R9 2 1
      104 MOVE                             R8 R9
      105 JUMPIFNOT                        R8 ; [+12]
      106 MOVE                             R9 R3
      107 JUMPIF                           R9 ; [+3]
      108 GETIMPORT                        R9 K17 [CFrame.new]
      110 CALL                             R9 0 1
      111 MUL                              R10 R9 R7
      112 GETUPVAL                         R11 6
      113 MOVE                             R13 R8
      114 MOVE                             R14 R10
      115 NAMECALL                         R11 R11 K18 ["SetTposeAdjustment"]
      117 CALL                             R11 3 0
      118 GETUPVAL                         R9 8
      119 JUMPIFNOT                        R9 ; [+106]
      120 JUMPIFNOT                        R8 ; [+105]
      121 GETUPVAL                         R9 4
      122 JUMPIF                           R9 ; [+103]
      123 GETUPVAL                         R9 7
      124 GETTABLEKS                       R9 R9 K19 ["symmetryCounterparts"]
      126 JUMPIFNOT                        R9 ; [+4]
      127 GETUPVAL                         R10 7
      128 GETTABLEKS                       R10 R10 K19 ["symmetryCounterparts"]
      130 GETTABLE                         R9 R10 R8
      131 JUMPIFNOT                        R9 ; [+217]
      132 GETUPVAL                         R10 9
      133 MOVE                             R11 R7
      134 CALL                             R10 1 1
      135 JUMPIF                           R10 ; [+213]
      136 GETUPVAL                         R10 2
      137 GETTABLEKS                       R10 R10 K0 ["current"]
      139 GETTABLE                         R11 R10 R9
      140 JUMPIF                           R11 ; [+11]
      141 GETUPVAL                         R12 6
      142 MOVE                             R14 R9
      143 NAMECALL                         R12 R12 K20 ["GetTposeAdjustment"]
      145 CALL                             R12 2 1
      146 JUMPIF                           R12 ; [+3]
      147 GETIMPORT                        R12 K17 [CFrame.new]
      149 CALL                             R12 0 1
      150 MOVE                             R11 R12
      151 SETTABLE                         R11 R10 R9
      152 LOADNIL                          R12
      153 LOADK                            R15 K21 ["Motor6D"]
      154 NAMECALL                         R13 R0 K22 ["IsA"]
      156 CALL                             R13 2 1
      157 JUMPIFNOT                        R13 ; [+7]
      158 GETUPVAL                         R13 10
      159 GETTABLEKS                       R13 R13 K23 ["mirrorTransformMotor6DDelta"]
      161 MOVE                             R14 R7
      162 CALL                             R13 1 1
      163 MOVE                             R12 R13
      164 JUMP                             ; [+53]
      165 LOADK                            R15 K24 ["Bone"]
      166 NAMECALL                         R13 R0 K22 ["IsA"]
      168 CALL                             R13 2 1
      169 JUMPIFNOT                        R13 ; [+42]
      170 GETUPVAL                         R13 6
      171 MOVE                             R15 R9
      172 NAMECALL                         R13 R13 K25 ["GetJoint"]
      174 CALL                             R13 2 1
      175 JUMPIFNOT                        R13 ; [+34]
      176 LOADK                            R16 K24 ["Bone"]
      177 NAMECALL                         R14 R13 K22 ["IsA"]
      179 CALL                             R14 2 1
      180 JUMPIFNOT                        R14 ; [+29]
      181 GETIMPORT                        R14 K27 [CFrame.fromMatrix]
      183 LOADK                            R15 K28 [{0, 0, 0}]
      184 LOADK                            R16 K29 [{-1, -0, -0}]
      185 LOADK                            R17 K30 [{0, 1, 0}]
      186 LOADK                            R18 K31 [{0, 0, 1}]
      187 CALL                             R14 4 1
      188 GETTABLEKS                       R15 R2 K32 ["Rotation"]
      190 GETTABLEKS                       R16 R13 K33 ["WorldCFrame"]
      192 GETTABLEKS                       R16 R16 K32 ["Rotation"]
      194 GETTABLEKS                       R18 R11 K32 ["Rotation"]
      196 MUL                              R17 R16 R18
      197 NAMECALL                         R23 R17 K14 ["Inverse"]
      199 CALL                             R23 1 1
      200 MUL                              R22 R23 R14
      201 MUL                              R21 R22 R15
      202 MUL                              R20 R21 R7
      203 NAMECALL                         R21 R15 K14 ["Inverse"]
      205 CALL                             R21 1 1
      206 MUL                              R19 R20 R21
      207 MUL                              R18 R19 R14
      208 MUL                              R12 R18 R17
      209 JUMP                             ; [+8]
      210 MOVE                             R12 R7
      211 JUMP                             ; [+6]
      212 GETUPVAL                         R13 10
      213 GETTABLEKS                       R13 R13 K34 ["mirrorTransformAnimationConstraint"]
      215 MOVE                             R14 R7
      216 CALL                             R13 1 1
      217 MOVE                             R12 R13
      218 MUL                              R13 R11 R12
      219 GETUPVAL                         R14 6
      220 MOVE                             R16 R9
      221 MOVE                             R17 R13
      222 NAMECALL                         R14 R14 K18 ["SetTposeAdjustment"]
      224 CALL                             R14 3 0
      225 JUMP                             ; [+123]
      226 GETUPVAL                         R9 8
      227 JUMPIFNOT                        R9 ; [+121]
      228 JUMPIFNOT                        R8 ; [+120]
      229 GETUPVAL                         R9 4
      230 JUMPIFNOT                        R9 ; [+118]
      231 GETUPVAL                         R9 11
      232 CALL                             R9 0 1
      233 JUMPIFNOT                        R9 ; [+115]
      234 GETUPVAL                         R9 6
      235 GETTABLEKS                       R9 R9 K35 ["Parent"]
      237 JUMPIFNOT                        R9 ; [+111]
      238 LOADK                            R12 K36 ["HumanoidRigDescription"]
      239 NAMECALL                         R10 R9 K22 ["IsA"]
      241 CALL                             R10 2 1
      242 JUMPIFNOT                        R10 ; [+106]
      243 GETUPVAL                         R10 6
      244 GETTABLEKS                       R10 R10 K37 ["Side"]
      246 GETIMPORT                        R12 K41 [Enum.DigitsRigDescriptionSide.Left]
      248 JUMPIFNOTEQ                      R10 R12 ; [+4]
      250 GETIMPORT                        R11 K43 [Enum.DigitsRigDescriptionSide.Right]
      252 JUMP                             ; [+2]
      253 GETIMPORT                        R11 K41 [Enum.DigitsRigDescriptionSide.Left]
      255 GETUPVAL                         R12 12
      256 MOVE                             R13 R9
      257 MOVE                             R14 R11
      258 CALL                             R12 2 1
      259 JUMPIFNOT                        R12 ; [+89]
      260 GETUPVAL                         R13 9
      261 MOVE                             R14 R7
      262 CALL                             R13 1 1
      263 JUMPIF                           R13 ; [+85]
      264 GETUPVAL                         R13 2
      265 GETTABLEKS                       R13 R13 K0 ["current"]
      267 GETTABLE                         R14 R13 R12
      268 JUMPIF                           R14 ; [+10]
      269 MOVE                             R17 R8
      270 NAMECALL                         R15 R12 K20 ["GetTposeAdjustment"]
      272 CALL                             R15 2 1
      273 JUMPIF                           R15 ; [+3]
      274 GETIMPORT                        R15 K17 [CFrame.new]
      276 CALL                             R15 0 1
      277 MOVE                             R14 R15
      278 SETTABLE                         R14 R13 R12
      279 MOVE                             R17 R8
      280 NAMECALL                         R15 R12 K25 ["GetJoint"]
      282 CALL                             R15 2 1
      283 LOADNIL                          R16
      284 JUMPIFNOT                        R15 ; [+34]
      285 LOADK                            R19 K24 ["Bone"]
      286 NAMECALL                         R17 R15 K22 ["IsA"]
      288 CALL                             R17 2 1
      289 JUMPIFNOT                        R17 ; [+29]
      290 GETIMPORT                        R17 K27 [CFrame.fromMatrix]
      292 LOADK                            R18 K28 [{0, 0, 0}]
      293 LOADK                            R19 K29 [{-1, -0, -0}]
      294 LOADK                            R20 K30 [{0, 1, 0}]
      295 LOADK                            R21 K31 [{0, 0, 1}]
      296 CALL                             R17 4 1
      297 GETTABLEKS                       R18 R2 K32 ["Rotation"]
      299 GETTABLEKS                       R19 R15 K33 ["WorldCFrame"]
      301 GETTABLEKS                       R19 R19 K32 ["Rotation"]
      303 GETTABLEKS                       R21 R14 K32 ["Rotation"]
      305 MUL                              R20 R19 R21
      306 NAMECALL                         R26 R20 K14 ["Inverse"]
      308 CALL                             R26 1 1
      309 MUL                              R25 R26 R17
      310 MUL                              R24 R25 R18
      311 MUL                              R23 R24 R7
      312 NAMECALL                         R24 R18 K14 ["Inverse"]
      314 CALL                             R24 1 1
      315 MUL                              R22 R23 R24
      316 MUL                              R21 R22 R17
      317 MUL                              R16 R21 R20
      318 JUMP                             ; [+19]
      319 JUMPIFNOT                        R15 ; [+12]
      320 LOADK                            R19 K21 ["Motor6D"]
      321 NAMECALL                         R17 R15 K22 ["IsA"]
      323 CALL                             R17 2 1
      324 JUMPIFNOT                        R17 ; [+7]
      325 GETUPVAL                         R17 10
      326 GETTABLEKS                       R17 R17 K23 ["mirrorTransformMotor6DDelta"]
      328 MOVE                             R18 R7
      329 CALL                             R17 1 1
      330 MOVE                             R16 R17
      331 JUMP                             ; [+6]
      332 GETUPVAL                         R17 10
      333 GETTABLEKS                       R17 R17 K34 ["mirrorTransformAnimationConstraint"]
      335 MOVE                             R18 R7
      336 CALL                             R17 1 1
      337 MOVE                             R16 R17
      338 MUL                              R17 R14 R16
      339 MOVE                             R20 R8
      340 MOVE                             R21 R17
      341 NAMECALL                         R18 R12 K18 ["SetTposeAdjustment"]
      343 CALL                             R18 3 0
      344 GETUPVAL                         R18 5
      345 GETTABLEKS                       R18 R18 K44 ["applyTposeAdjustment"]
      347 MOVE                             R19 R12
      348 CALL                             R18 1 0
      349 GETUPVAL                         R9 0
      350 LOADB                            R10 0
      351 SETTABLEKS                       R10 R9 K0 ["current"]
      353 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 0
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K0 ["current"]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K0 ["current"]
       10 GETUPVAL                         R2 2
       11 LOADNIL                          R3
       12 SETTABLEKS                       R3 R2 K0 ["current"]
       14 LOADB                            R2 0
       15 GETUPVAL                         R3 3
       16 CALL                             R3 0 1
       17 JUMPIFNOT                        R3 ; [+35]
       18 JUMPIFNOT                        R1 ; [+34]
       19 GETUPVAL                         R3 1
       20 JUMPIFNOT                        R3 ; [+32]
       21 GETUPVAL                         R3 4
       22 JUMPIFNOT                        R3 ; [+9]
       23 GETUPVAL                         R3 5
       24 GETTABLEKS                       R3 R3 K1 ["getRigLabelForJoint"]
       26 GETUPVAL                         R4 1
       27 MOVE                             R5 R1
       28 CALL                             R3 2 1
       29 JUMPIFNOT                        R3 ; [+23]
       30 LOADB                            R2 1
       31 JUMP                             ; [+21]
       32 GETUPVAL                         R4 1
       33 GETUPVAL                         R5 6
       34 GETTABLEKS                       R5 R5 K2 ["bodyRigLabels"]
       36 MOVE                             R6 R5
       37 LOADNIL                          R7
       38 LOADNIL                          R8
       39 FORGPREP                         R6
       40 MOVE                             R13 R10
       41 NAMECALL                         R11 R4 K3 ["GetJoint"]
       43 CALL                             R11 2 1
       44 JUMPIFNOTEQ                      R11 R1 ; [+3]
       46 MOVE                             R3 R10
       47 JUMP                             ; [+3]
       48 FORGLOOP                         R6 2 ; [-9]
       50 LOADNIL                          R3
       51 JUMPIFNOT                        R3 ; [+1]
       52 LOADB                            R2 1
       53 JUMPIFNOT                        R2 ; [+4]
       54 GETUPVAL                         R3 7
       55 MOVE                             R4 R1
       56 CALL                             R3 1 0
       57 JUMP                             ; [+3]
       58 GETUPVAL                         R3 7
       59 LOADNIL                          R4
       60 CALL                             R3 1 0
       61 GETUPVAL                         R3 8
       62 LOADNIL                          R4
       63 CALL                             R3 1 0
       64 GETUPVAL                         R3 9
       65 CALL                             R3 0 1
       66 JUMPIF                           R3 ; [+4]
       67 GETUPVAL                         R3 10
       68 LOADK                            R4 K4 ["preview"]
       69 CALL                             R3 1 0
       70 JUMP                             ; [+80]
       71 GETUPVAL                         R3 3
       72 CALL                             R3 0 1
       73 JUMPIFNOT                        R3 ; [+74]
       74 GETUPVAL                         R4 1
       75 JUMPIFNOT                        R0 ; [+1]
       76 JUMPIF                           R4 ; [+2]
       77 LOADB                            R3 0
       78 JUMP                             ; [+58]
       79 JUMPIFNOTEQ                      R0 R4 ; [+3]
       81 LOADB                            R3 1
       82 JUMP                             ; [+54]
       83 DUPCLOSURE                       R5 K5 [PROTO_6]
       84 LOADK                            R9 K6 ["HumanoidRigDescription"]
       85 NAMECALL                         R7 R0 K7 ["IsA"]
       87 CALL                             R7 2 1
       88 JUMPIFNOT                        R7 ; [+2]
       89 MOVE                             R6 R0
       90 JUMP                             ; [+16]
       91 LOADK                            R9 K8 ["DigitsRigDescription"]
       92 NAMECALL                         R7 R0 K7 ["IsA"]
       94 CALL                             R7 2 1
       95 JUMPIFNOT                        R7 ; [+10]
       96 GETTABLEKS                       R7 R0 K9 ["Parent"]
       98 JUMPIFNOT                        R7 ; [+7]
       99 LOADK                            R10 K6 ["HumanoidRigDescription"]
      100 NAMECALL                         R8 R7 K7 ["IsA"]
      102 CALL                             R8 2 1
      103 JUMPIFNOT                        R8 ; [+2]
      104 MOVE                             R6 R7
      105 JUMP                             ; [+1]
      106 LOADNIL                          R6
      107 LOADK                            R10 K6 ["HumanoidRigDescription"]
      108 NAMECALL                         R8 R4 K7 ["IsA"]
      110 CALL                             R8 2 1
      111 JUMPIFNOT                        R8 ; [+2]
      112 MOVE                             R7 R4
      113 JUMP                             ; [+16]
      114 LOADK                            R10 K8 ["DigitsRigDescription"]
      115 NAMECALL                         R8 R4 K7 ["IsA"]
      117 CALL                             R8 2 1
      118 JUMPIFNOT                        R8 ; [+10]
      119 GETTABLEKS                       R8 R4 K9 ["Parent"]
      121 JUMPIFNOT                        R8 ; [+7]
      122 LOADK                            R11 K6 ["HumanoidRigDescription"]
      123 NAMECALL                         R9 R8 K7 ["IsA"]
      125 CALL                             R9 2 1
      126 JUMPIFNOT                        R9 ; [+2]
      127 MOVE                             R7 R8
      128 JUMP                             ; [+1]
      129 LOADNIL                          R7
      130 LOADB                            R3 0
      131 JUMPIFEQKNIL                     R6 ; [+5]
      133 JUMPIFEQ                         R6 R7 ; [+2]
      135 LOADB                            R3 0 +1
      136 LOADB                            R3 1
      137 JUMPIFNOT                        R3 ; [+10]
      138 GETUPVAL                         R3 11
      139 GETTABLEKS                       R3 R3 K10 ["get"]
      141 CALL                             R3 0 1
      142 JUMPIFEQKS                       R3 K11 ["tpose"] ; [+8]
      144 GETUPVAL                         R3 10
      145 LOADK                            R4 K12 ["mapping"]
      146 CALL                             R3 1 0
      147 JUMP                             ; [+3]
      148 GETUPVAL                         R3 10
      149 LOADK                            R4 K12 ["mapping"]
      150 CALL                             R3 1 0
      151 GETUPVAL                         R3 12
      152 NEWTABLE                         R4 0 0
      154 SETTABLEKS                       R4 R3 K0 ["current"]
      156 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["TPOSE_ADJUSTMENT_SUFFIX"]
        3 LENGTH                           R5 R1
        4 MINUS                            R4 R5
        5 NAMECALL                         R2 R0 K1 ["sub"]
        7 CALL                             R2 2 1
        8 JUMPIFNOTEQ                      R2 R1 ; [+24]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["current"]
       13 JUMPIFNOT                        R2 ; [+1]
       14 RETURN                           R0 0
       15 GETUPVAL                         R2 2
       16 GETUPVAL                         R3 3
       17 GETUPVAL                         R4 4
       18 CALL                             R2 2 0
       19 GETUPVAL                         R2 5
       20 JUMPIFNOT                        R2 ; [+5]
       21 GETUPVAL                         R2 5
       22 LOADN                            R4 0
       23 NAMECALL                         R2 R2 K3 ["StepAnimations"]
       25 CALL                             R2 2 0
       26 GETUPVAL                         R2 6
       27 GETUPVAL                         R4 7
       28 NAMECALL                         R4 R4 K5 ["getValue"]
       30 CALL                             R4 1 1
       31 ADDK                             R3 R4 K4 [1]
       32 CALL                             R2 1 0
       33 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 1
        6 JUMPIFNOT                        R0 ; [+20]
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["clearTransforms"]
       10 GETUPVAL                         R1 3
       11 GETUPVAL                         R2 4
       12 CALL                             R0 2 0
       13 GETUPVAL                         R0 5
       14 JUMPIFNOT                        R0 ; [+5]
       15 GETUPVAL                         R0 5
       16 LOADN                            R2 0
       17 NAMECALL                         R0 R0 K2 ["StepAnimations"]
       19 CALL                             R0 2 0
       20 GETUPVAL                         R0 6
       21 GETUPVAL                         R2 7
       22 NAMECALL                         R2 R2 K4 ["getValue"]
       24 CALL                             R2 1 1
       25 ADDK                             R1 R2 K3 [1]
       26 CALL                             R0 1 0
       27 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+2]
        3 GETUPVAL                         R0 1
        4 JUMP                             ; [+1]
        5 GETUPVAL                         R0 2
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R1 3
        8 JUMPIFNOT                        R1 ; [+2]
        9 GETUPVAL                         R1 4
       10 JUMPIF                           R1 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 0
       13 CALL                             R1 0 1
       14 JUMPIF                           R1 ; [+3]
       15 GETUPVAL                         R1 5
       16 JUMPIFNOT                        R1 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 6
       19 CALL                             R2 0 1
       20 JUMPIFNOT                        R2 ; [+3]
       21 GETUPVAL                         R2 7
       22 NOT                              R1 R2
       23 JUMP                             ; [+9]
       24 LOADB                            R1 0
       25 GETUPVAL                         R2 8
       26 JUMPIFEQKS                       R2 K0 ["tpose"] ; [+6]
       28 GETUPVAL                         R2 8
       29 JUMPIFNOTEQKS                    R2 K1 ["preview"] ; [+2]
       31 LOADB                            R1 0 +1
       32 LOADB                            R1 1
       33 JUMPIFNOT                        R1 ; [+19]
       34 GETUPVAL                         R2 9
       35 GETTABLEKS                       R2 R2 K2 ["clearTransforms"]
       37 MOVE                             R3 R0
       38 GETUPVAL                         R4 3
       39 CALL                             R2 2 0
       40 GETUPVAL                         R2 4
       41 LOADN                            R4 0
       42 NAMECALL                         R2 R2 K3 ["StepAnimations"]
       44 CALL                             R2 2 0
       45 GETUPVAL                         R2 10
       46 GETUPVAL                         R4 11
       47 NAMECALL                         R4 R4 K5 ["getValue"]
       49 CALL                             R4 1 1
       50 ADDK                             R3 R4 K4 [1]
       51 CALL                             R2 1 0
       52 RETURN                           R0 0
       53 GETTABLEKS                       R2 R0 K6 ["Changed"]
       55 NEWCLOSURE                       R4 P0
       56 CAPTURE                          UPVAL U12
       57 CAPTURE                          UPVAL U13
       58 CAPTURE                          UPVAL U14
       59 CAPTURE                          VAL R0
       60 CAPTURE                          UPVAL U3
       61 CAPTURE                          UPVAL U4
       62 CAPTURE                          UPVAL U10
       63 CAPTURE                          UPVAL U11
       64 NAMECALL                         R2 R2 K7 ["Connect"]
       66 CALL                             R2 2 1
       67 GETUPVAL                         R3 14
       68 MOVE                             R4 R0
       69 GETUPVAL                         R5 3
       70 CALL                             R3 2 0
       71 GETUPVAL                         R3 4
       72 JUMPIFNOT                        R3 ; [+5]
       73 GETUPVAL                         R3 4
       74 LOADN                            R5 0
       75 NAMECALL                         R3 R3 K3 ["StepAnimations"]
       77 CALL                             R3 2 0
       78 GETUPVAL                         R3 10
       79 GETUPVAL                         R5 11
       80 NAMECALL                         R5 R5 K5 ["getValue"]
       82 CALL                             R5 1 1
       83 ADDK                             R4 R5 K4 [1]
       84 CALL                             R3 1 0
       85 NEWCLOSURE                       R3 P1
       86 CAPTURE                          VAL R2
       87 CAPTURE                          UPVAL U0
       88 CAPTURE                          UPVAL U9
       89 CAPTURE                          VAL R0
       90 CAPTURE                          UPVAL U3
       91 CAPTURE                          UPVAL U4
       92 CAPTURE                          UPVAL U10
       93 CAPTURE                          UPVAL U11
       94 RETURN                           R3 1

PROTO_38:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["TPOSE_ADJUSTMENT_SUFFIX"]
        3 LENGTH                           R5 R1
        4 MINUS                            R4 R5
        5 NAMECALL                         R2 R0 K1 ["sub"]
        7 CALL                             R2 2 1
        8 JUMPIFNOTEQ                      R2 R1 ; [+25]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["current"]
       13 JUMPIFNOT                        R2 ; [+1]
       14 RETURN                           R0 0
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R2 R2 K3 ["applyTposeAdjustment"]
       18 GETUPVAL                         R3 3
       19 CALL                             R2 1 0
       20 GETUPVAL                         R2 4
       21 JUMPIFNOT                        R2 ; [+5]
       22 GETUPVAL                         R2 4
       23 LOADN                            R4 0
       24 NAMECALL                         R2 R2 K4 ["StepAnimations"]
       26 CALL                             R2 2 0
       27 GETUPVAL                         R2 5
       28 GETUPVAL                         R4 6
       29 NAMECALL                         R4 R4 K6 ["getValue"]
       31 CALL                             R4 1 1
       32 ADDK                             R3 R4 K5 [1]
       33 CALL                             R2 1 0
       34 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["TPOSE_ADJUSTMENT_SUFFIX"]
        3 LENGTH                           R5 R1
        4 MINUS                            R4 R5
        5 NAMECALL                         R2 R0 K1 ["sub"]
        7 CALL                             R2 2 1
        8 JUMPIFNOTEQ                      R2 R1 ; [+25]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["current"]
       13 JUMPIFNOT                        R2 ; [+1]
       14 RETURN                           R0 0
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R2 R2 K3 ["applyTposeAdjustment"]
       18 GETUPVAL                         R3 3
       19 CALL                             R2 1 0
       20 GETUPVAL                         R2 4
       21 JUMPIFNOT                        R2 ; [+5]
       22 GETUPVAL                         R2 4
       23 LOADN                            R4 0
       24 NAMECALL                         R2 R2 K4 ["StepAnimations"]
       26 CALL                             R2 2 0
       27 GETUPVAL                         R2 5
       28 GETUPVAL                         R4 6
       29 NAMECALL                         R4 R4 K6 ["getValue"]
       31 CALL                             R4 1 1
       32 ADDK                             R3 R4 K5 [1]
       33 CALL                             R2 1 0
       34 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["clearTransforms"]
        7 GETUPVAL                         R1 2
        8 GETUPVAL                         R2 3
        9 CALL                             R0 2 0
       10 GETUPVAL                         R0 4
       11 JUMPIFNOT                        R0 ; [+5]
       12 GETUPVAL                         R0 4
       13 LOADN                            R2 0
       14 NAMECALL                         R0 R0 K2 ["StepAnimations"]
       16 CALL                             R0 2 0
       17 GETUPVAL                         R0 5
       18 GETUPVAL                         R2 6
       19 NAMECALL                         R2 R2 K4 ["getValue"]
       21 CALL                             R2 1 1
       22 ADDK                             R1 R2 K3 [1]
       23 CALL                             R0 1 0
       24 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+83]
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+2]
        5 GETUPVAL                         R0 2
        6 JUMPIF                           R0 ; [+1]
        7 RETURN                           R0 0
        8 NEWTABLE                         R0 0 0
       10 GETUPVAL                         R1 1
       11 NAMECALL                         R1 R1 K0 ["GetChildren"]
       13 CALL                             R1 1 3
       14 FORGPREP                         R1
       15 LOADK                            R8 K1 ["DigitsRigDescription"]
       16 NAMECALL                         R6 R5 K2 ["IsA"]
       18 CALL                             R6 2 1
       19 JUMPIFNOT                        R6 ; [+7]
       20 FASTCALL2                        TABLE_INSERT R0 R5 ; [+5]
       22 MOVE                             R7 R0
       23 MOVE                             R8 R5
       24 GETIMPORT                        R6 K5 [table.insert]
       26 CALL                             R6 2 0
       27 FORGLOOP                         R1 2 ; [-13]
       29 LENGTH                           R1 R0
       30 JUMPIFNOTEQKN                    R1 K6 [0] ; [+2]
       32 RETURN                           R0 0
       33 GETUPVAL                         R1 3
       34 JUMPIF                           R1 ; [+1]
       35 RETURN                           R0 0
       36 NEWTABLE                         R1 0 0
       38 MOVE                             R2 R0
       39 LOADNIL                          R3
       40 LOADNIL                          R4
       41 FORGPREP                         R2
       42 GETUPVAL                         R7 4
       43 GETTABLEKS                       R7 R7 K7 ["applyTposeAdjustment"]
       45 MOVE                             R8 R6
       46 CALL                             R7 1 0
       47 GETTABLEKS                       R7 R6 K8 ["Changed"]
       49 NEWCLOSURE                       R9 P0
       50 CAPTURE                          UPVAL U5
       51 CAPTURE                          UPVAL U6
       52 CAPTURE                          UPVAL U4
       53 CAPTURE                          VAL R6
       54 CAPTURE                          UPVAL U7
       55 CAPTURE                          UPVAL U8
       56 CAPTURE                          UPVAL U9
       57 NAMECALL                         R7 R7 K9 ["Connect"]
       59 CALL                             R7 2 1
       60 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       62 MOVE                             R9 R1
       63 MOVE                             R10 R7
       64 GETIMPORT                        R8 K5 [table.insert]
       66 CALL                             R8 2 0
       67 FORGLOOP                         R2 2 ; [-26]
       69 GETUPVAL                         R2 7
       70 JUMPIFNOT                        R2 ; [+5]
       71 GETUPVAL                         R2 7
       72 LOADN                            R4 0
       73 NAMECALL                         R2 R2 K10 ["StepAnimations"]
       75 CALL                             R2 2 0
       76 GETUPVAL                         R2 8
       77 GETUPVAL                         R4 9
       78 NAMECALL                         R4 R4 K12 ["getValue"]
       80 CALL                             R4 1 1
       81 ADDK                             R3 R4 K11 [1]
       82 CALL                             R2 1 0
       83 NEWCLOSURE                       R2 P1
       84 CAPTURE                          VAL R1
       85 RETURN                           R2 1
       86 GETUPVAL                         R0 10
       87 JUMPIFNOT                        R0 ; [+2]
       88 GETUPVAL                         R0 2
       89 JUMPIF                           R0 ; [+1]
       90 RETURN                           R0 0
       91 GETUPVAL                         R0 11
       92 JUMPIF                           R0 ; [+1]
       93 RETURN                           R0 0
       94 GETUPVAL                         R0 12
       95 JUMPIFEQKS                       R0 K13 ["tpose"] ; [+22]
       97 GETUPVAL                         R0 13
       98 GETTABLEKS                       R0 R0 K14 ["clearTransforms"]
      100 GETUPVAL                         R1 10
      101 GETUPVAL                         R2 2
      102 CALL                             R0 2 0
      103 GETUPVAL                         R0 7
      104 JUMPIFNOT                        R0 ; [+5]
      105 GETUPVAL                         R0 7
      106 LOADN                            R2 0
      107 NAMECALL                         R0 R0 K10 ["StepAnimations"]
      109 CALL                             R0 2 0
      110 GETUPVAL                         R0 8
      111 GETUPVAL                         R2 9
      112 NAMECALL                         R2 R2 K12 ["getValue"]
      114 CALL                             R2 1 1
      115 ADDK                             R1 R2 K11 [1]
      116 CALL                             R0 1 0
      117 RETURN                           R0 0
      118 GETUPVAL                         R0 10
      119 GETTABLEKS                       R0 R0 K8 ["Changed"]
      121 NEWCLOSURE                       R2 P2
      122 CAPTURE                          UPVAL U5
      123 CAPTURE                          UPVAL U6
      124 CAPTURE                          UPVAL U4
      125 CAPTURE                          UPVAL U10
      126 CAPTURE                          UPVAL U7
      127 CAPTURE                          UPVAL U8
      128 CAPTURE                          UPVAL U9
      129 NAMECALL                         R0 R0 K9 ["Connect"]
      131 CALL                             R0 2 1
      132 GETUPVAL                         R1 4
      133 GETTABLEKS                       R1 R1 K7 ["applyTposeAdjustment"]
      135 GETUPVAL                         R2 10
      136 CALL                             R1 1 0
      137 GETUPVAL                         R1 7
      138 JUMPIFNOT                        R1 ; [+5]
      139 GETUPVAL                         R1 7
      140 LOADN                            R3 0
      141 NAMECALL                         R1 R1 K10 ["StepAnimations"]
      143 CALL                             R1 2 0
      144 GETUPVAL                         R1 8
      145 GETUPVAL                         R3 9
      146 NAMECALL                         R3 R3 K12 ["getValue"]
      148 CALL                             R3 1 1
      149 ADDK                             R2 R3 K11 [1]
      150 CALL                             R1 1 0
      151 NEWCLOSURE                       R1 P3
      152 CAPTURE                          VAL R0
      153 CAPTURE                          UPVAL U13
      154 CAPTURE                          UPVAL U10
      155 CAPTURE                          UPVAL U2
      156 CAPTURE                          UPVAL U7
      157 CAPTURE                          UPVAL U8
      158 CAPTURE                          UPVAL U9
      159 RETURN                           R1 1

PROTO_43:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K0 ["current"]
        5 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 GETUPVAL                         R6 2
        5 CALL                             R2 4 0
        6 GETUPVAL                         R2 3
        7 GETUPVAL                         R3 1
        8 MOVE                             R4 R0
        9 CALL                             R2 2 0
       10 GETUPVAL                         R2 1
       11 MOVE                             R4 R1
       12 MOVE                             R5 R0
       13 NAMECALL                         R2 R2 K0 ["SetJoint"]
       15 CALL                             R2 3 0
       16 GETUPVAL                         R2 4
       17 GETTABLEKS                       R2 R2 K1 ["addBoneMappingWaypoint"]
       19 GETTABLEKS                       R3 R0 K2 ["Name"]
       21 GETTABLEKS                       R4 R1 K2 ["Name"]
       23 CALL                             R2 2 0
       24 GETUPVAL                         R2 5
       25 LOADNIL                          R3
       26 CALL                             R2 1 0
       27 GETUPVAL                         R2 6
       28 LOADNIL                          R3
       29 CALL                             R2 1 0
       30 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADB                            R1 0
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 1
        6 JUMPIF                           R1 ; [+21]
        7 GETUPVAL                         R1 2
        8 GETUPVAL                         R2 3
        9 MOVE                             R3 R0
       10 CALL                             R1 2 1
       11 JUMPIFNOT                        R1 ; [+14]
       12 GETUPVAL                         R2 4
       13 SETTABLEKS                       R0 R2 K0 ["current"]
       15 GETUPVAL                         R2 5
       16 NEWTABLE                         R4 0 1
       18 MOVE                             R5 R1
       19 SETLIST                          R4 R5 1 [1]
       21 NAMECALL                         R2 R2 K1 ["Set"]
       23 CALL                             R2 2 0
       24 LOADB                            R2 1
       25 RETURN                           R2 1
       26 LOADB                            R2 0
       27 RETURN                           R2 1
       28 GETUPVAL                         R1 3
       29 JUMPIFNOT                        R1 ; [+3]
       30 GETUPVAL                         R1 3
       31 GETTABLEKS                       R1 R1 K2 ["Parent"]
       33 JUMPIFNOT                        R1 ; [+5]
       34 LOADK                            R4 K3 ["HumanoidRigDescription"]
       35 NAMECALL                         R2 R1 K4 ["IsA"]
       37 CALL                             R2 2 1
       38 JUMPIF                           R2 ; [+2]
       39 LOADB                            R2 0
       40 RETURN                           R2 1
       41 GETUPVAL                         R3 6
       42 GETTABLEKS                       R3 R3 K5 ["bodyRigLabels"]
       44 MOVE                             R4 R3
       45 LOADNIL                          R5
       46 LOADNIL                          R6
       47 FORGPREP                         R4
       48 MOVE                             R11 R8
       49 NAMECALL                         R9 R1 K6 ["GetJoint"]
       51 CALL                             R9 2 1
       52 JUMPIFNOTEQ                      R9 R0 ; [+3]
       54 MOVE                             R2 R8
       55 JUMP                             ; [+3]
       56 FORGLOOP                         R4 2 ; [-9]
       58 LOADNIL                          R2
       59 JUMPIFNOT                        R2 ; [+14]
       60 GETUPVAL                         R3 4
       61 SETTABLEKS                       R0 R3 K0 ["current"]
       63 GETUPVAL                         R3 5
       64 NEWTABLE                         R5 0 1
       66 MOVE                             R6 R1
       67 SETLIST                          R5 R6 1 [1]
       69 NAMECALL                         R3 R3 K1 ["Set"]
       71 CALL                             R3 2 0
       72 LOADB                            R3 1
       73 RETURN                           R3 1
       74 GETUPVAL                         R3 2
       75 MOVE                             R4 R1
       76 MOVE                             R5 R0
       77 CALL                             R3 2 1
       78 JUMPIFNOT                        R3 ; [+17]
       79 GETUPVAL                         R4 3
       80 JUMPIFEQ                         R3 R4 ; [+15]
       82 GETUPVAL                         R4 4
       83 SETTABLEKS                       R0 R4 K0 ["current"]
       85 GETUPVAL                         R4 5
       86 NEWTABLE                         R6 0 1
       88 MOVE                             R7 R3
       89 SETLIST                          R6 R7 1 [1]
       91 NAMECALL                         R4 R4 K1 ["Set"]
       93 CALL                             R4 2 0
       94 LOADB                            R4 1
       95 RETURN                           R4 1
       96 LOADB                            R4 0
       97 RETURN                           R4 1

PROTO_46:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 2
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+27]
       10 GETUPVAL                         R2 3
       11 GETUPVAL                         R3 4
       12 MOVE                             R4 R3
       13 LOADNIL                          R5
       14 LOADNIL                          R6
       15 FORGPREP                         R4
       16 MOVE                             R11 R8
       17 NAMECALL                         R9 R2 K0 ["GetJoint"]
       19 CALL                             R9 2 1
       20 JUMPIFNOTEQ                      R9 R0 ; [+3]
       22 MOVE                             R1 R8
       23 JUMP                             ; [+3]
       24 FORGLOOP                         R4 2 ; [-9]
       26 LOADNIL                          R1
       27 JUMPIFNOT                        R1 ; [+4]
       28 GETUPVAL                         R1 5
       29 MOVE                             R2 R0
       30 CALL                             R1 1 0
       31 RETURN                           R0 0
       32 GETUPVAL                         R1 6
       33 MOVE                             R2 R0
       34 CALL                             R1 1 1
       35 JUMPIFNOT                        R1 ; [+1]
       36 RETURN                           R0 0
       37 GETUPVAL                         R1 5
       38 MOVE                             R2 R0
       39 CALL                             R1 1 0
       40 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R3
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 MOVE                             R11 R8
        7 NAMECALL                         R9 R2 K0 ["GetJoint"]
        9 CALL                             R9 2 1
       10 JUMPIFNOTEQ                      R9 R0 ; [+3]
       12 MOVE                             R1 R8
       13 JUMP                             ; [+3]
       14 FORGLOOP                         R4 2 ; [-9]
       16 LOADNIL                          R1
       17 JUMPIFNOT                        R1 ; [+4]
       18 GETUPVAL                         R1 2
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0
       22 GETUPVAL                         R1 3
       23 MOVE                             R2 R0
       24 CALL                             R1 1 0
       25 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R3
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 MOVE                             R11 R8
        7 NAMECALL                         R9 R2 K0 ["GetJoint"]
        9 CALL                             R9 2 1
       10 JUMPIFNOTEQ                      R9 R0 ; [+3]
       12 MOVE                             R1 R8
       13 JUMP                             ; [+3]
       14 FORGLOOP                         R4 2 ; [-9]
       16 LOADNIL                          R1
       17 JUMPIFNOT                        R1 ; [+3]
       18 GETUPVAL                         R1 2
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["copyAdjustments"]
        6 MOVE                             R2 R0
        7 GETUPVAL                         R3 2
        8 GETUPVAL                         R4 3
        9 GETUPVAL                         R5 4
       10 CALL                             R1 4 0
       11 RETURN                           R0 0

PROTO_50:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_51:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_50]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_52:
        0 JUMPIFNOT                        R0 ; [+33]
        1 GETUPVAL                         R1 0
        2 JUMPIFNOT                        R1 ; [+31]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+29]
        5 GETUPVAL                         R1 2
        6 JUMPIF                           R1 ; [+27]
        7 GETUPVAL                         R1 3
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+6]
       10 GETIMPORT                        R1 K2 [task.defer]
       12 NEWCLOSURE                       R2 P0
       13 CAPTURE                          UPVAL U4
       14 CALL                             R1 1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R1 5
       17 GETTABLEKS                       R1 R1 K3 ["onPlaybackStopped"]
       19 GETUPVAL                         R2 0
       20 GETUPVAL                         R3 1
       21 GETUPVAL                         R4 6
       22 GETUPVAL                         R5 7
       23 CALL                             R1 4 0
       24 GETUPVAL                         R1 8
       25 CALL                             R1 0 1
       26 JUMPIFNOT                        R1 ; [+7]
       27 GETUPVAL                         R1 9
       28 GETUPVAL                         R3 10
       29 NAMECALL                         R3 R3 K5 ["getValue"]
       31 CALL                             R3 1 1
       32 ADDK                             R2 R3 K4 [1]
       33 CALL                             R1 1 0
       34 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_55:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_56:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R1 R0 ; [+5]
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 CALL                             R1 1 0
        6 JUMP                             ; [+3]
        7 GETUPVAL                         R1 1
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 2
       11 JUMPIFNOT                        R1 ; [+8]
       12 GETUPVAL                         R1 2
       13 MOVE                             R3 R0
       14 NAMECALL                         R1 R1 K0 ["GetJoint"]
       16 CALL                             R1 2 1
       17 GETUPVAL                         R2 3
       18 MOVE                             R3 R1
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_57:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R1 R0 ; [+5]
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 CALL                             R1 1 0
        6 JUMP                             ; [+3]
        7 GETUPVAL                         R1 1
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 2
       11 MOVE                             R3 R0
       12 NAMECALL                         R1 R1 K0 ["GetJoint"]
       14 CALL                             R1 2 1
       15 GETUPVAL                         R2 3
       16 MOVE                             R3 R1
       17 CALL                             R2 1 0
       18 RETURN                           R0 0

PROTO_58:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 JUMPIFNOTEQKS                    R0 K0 ["left"] ; [+4]
        5 GETIMPORT                        R1 K4 [Enum.DigitsRigDescriptionSide.Left]
        7 JUMP                             ; [+2]
        8 GETIMPORT                        R1 K6 [Enum.DigitsRigDescriptionSide.Right]
       10 GETUPVAL                         R2 1
       11 GETUPVAL                         R3 0
       12 MOVE                             R4 R1
       13 CALL                             R2 2 1
       14 JUMPIFNOT                        R2 ; [+14]
       15 GETIMPORT                        R3 K8 [game]
       17 LOADK                            R5 K9 ["Selection"]
       18 NAMECALL                         R3 R3 K10 ["GetService"]
       20 CALL                             R3 2 1
       21 NEWTABLE                         R5 0 1
       23 MOVE                             R6 R2
       24 SETLIST                          R5 R6 1 [1]
       26 NAMECALL                         R3 R3 K11 ["Set"]
       28 CALL                             R3 2 0
       29 RETURN                           R0 0

PROTO_59:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+28]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["Parent"]
        5 JUMPIFNOT                        R0 ; [+24]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["Parent"]
        9 LOADK                            R2 K1 ["HumanoidRigDescription"]
       10 NAMECALL                         R0 R0 K2 ["IsA"]
       12 CALL                             R0 2 1
       13 JUMPIFNOT                        R0 ; [+16]
       14 GETIMPORT                        R0 K4 [game]
       16 LOADK                            R2 K5 ["Selection"]
       17 NAMECALL                         R0 R0 K6 ["GetService"]
       19 CALL                             R0 2 1
       20 NEWTABLE                         R2 0 1
       22 GETUPVAL                         R3 0
       23 GETTABLEKS                       R3 R3 K0 ["Parent"]
       25 SETLIST                          R2 R3 1 [1]
       27 NAMECALL                         R0 R0 K7 ["Set"]
       29 CALL                             R0 2 0
       30 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+14]
        2 GETIMPORT                        R0 K1 [game]
        4 LOADK                            R2 K2 ["Selection"]
        5 NAMECALL                         R0 R0 K3 ["GetService"]
        7 CALL                             R0 2 1
        8 NEWTABLE                         R2 0 1
       10 GETUPVAL                         R3 0
       11 SETLIST                          R2 R3 1 [1]
       13 NAMECALL                         R0 R0 K4 ["Set"]
       15 CALL                             R0 2 0
       16 RETURN                           R0 0

PROTO_61:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+26]
        2 GETIMPORT                        R0 K2 [Instance.new]
        4 LOADK                            R1 K3 ["HumanoidRigDescription"]
        5 CALL                             R0 1 1
        6 GETUPVAL                         R1 0
        7 SETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K5 ["addWaypoint"]
       12 LOADK                            R2 K6 ["CreateHRD"]
       13 CALL                             R1 1 0
       14 GETIMPORT                        R1 K8 [game]
       16 LOADK                            R3 K9 ["Selection"]
       17 NAMECALL                         R1 R1 K10 ["GetService"]
       19 CALL                             R1 2 1
       20 NEWTABLE                         R3 0 1
       22 MOVE                             R4 R0
       23 SETLIST                          R3 R4 1 [1]
       25 NAMECALL                         R1 R1 K11 ["Set"]
       27 CALL                             R1 2 0
       28 RETURN                           R0 0

PROTO_62:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+11]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["autoMap"]
        5 GETUPVAL                         R1 2
        6 GETUPVAL                         R2 0
        7 CALL                             R0 2 0
        8 GETUPVAL                         R0 3
        9 GETTABLEKS                       R0 R0 K1 ["addWaypoint"]
       11 LOADK                            R1 K2 ["Automap"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+11]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["clearMapping"]
        5 GETUPVAL                         R1 2
        6 GETUPVAL                         R2 0
        7 CALL                             R0 2 0
        8 GETUPVAL                         R0 3
        9 GETTABLEKS                       R0 R0 K1 ["addWaypoint"]
       11 LOADK                            R1 K2 ["ClearMappings"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_64:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADK                            R1 K0 ["preview"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_65:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+19]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+17]
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["enforceTpose"]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 0
        9 CALL                             R0 2 0
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K1 ["sampleTposeAdjustment"]
       13 GETUPVAL                         R1 1
       14 GETUPVAL                         R2 0
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 3
       17 GETTABLEKS                       R0 R0 K2 ["addTPoseWaypoint"]
       19 LOADK                            R1 K3 ["Enforce"]
       20 CALL                             R0 1 0
       21 RETURN                           R0 0

PROTO_66:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+13]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+11]
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["clearTposeAdjustment"]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 0
        9 CALL                             R0 2 0
       10 GETUPVAL                         R0 3
       11 GETTABLEKS                       R0 R0 K1 ["addTPoseWaypoint"]
       13 LOADK                            R1 K2 ["Reset"]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_67:
        0 RETURN                           R0 0

PROTO_68:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_69:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_68]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_70:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["left"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_71:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["right"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_72:
        0 RETURN                           R0 0

PROTO_73:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADK                            R1 K0 ["preview"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_74:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["mapping"] ; [+12]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K1 ["current"]
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K1 ["current"]
       10 CALL                             R0 0 0
       11 GETUPVAL                         R0 2
       12 LOADK                            R1 K0 ["mapping"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_75:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["tpose"] ; [+12]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K1 ["current"]
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K1 ["current"]
       10 CALL                             R0 0 0
       11 GETUPVAL                         R0 2
       12 LOADK                            R1 K0 ["tpose"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_76:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["size"] ; [+12]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K1 ["current"]
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K1 ["current"]
       10 CALL                             R0 0 0
       11 GETUPVAL                         R0 2
       12 LOADK                            R1 K0 ["size"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_77:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+23]
        5 GETUPVAL                         R0 2
        6 JUMPIFNOT                        R0 ; [+3]
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K0 ["Parent"]
       10 JUMPIFNOT                        R0 ; [+70]
       11 LOADK                            R3 K1 ["HumanoidRigDescription"]
       12 NAMECALL                         R1 R0 K2 ["IsA"]
       14 CALL                             R1 2 1
       15 JUMPIFNOT                        R1 ; [+65]
       16 GETUPVAL                         R1 3
       17 GETTABLEKS                       R1 R1 K3 ["autoMapHand"]
       19 GETUPVAL                         R2 2
       20 MOVE                             R3 R0
       21 CALL                             R1 2 0
       22 GETUPVAL                         R1 4
       23 GETTABLEKS                       R1 R1 K4 ["addWaypoint"]
       25 LOADK                            R2 K5 ["Automap"]
       26 CALL                             R1 1 0
       27 RETURN                           R0 0
       28 GETUPVAL                         R0 3
       29 GETTABLEKS                       R0 R0 K6 ["autoMap"]
       31 GETUPVAL                         R1 2
       32 GETUPVAL                         R2 0
       33 CALL                             R0 2 0
       34 GETUPVAL                         R0 5
       35 CALL                             R0 0 1
       36 JUMPIFNOT                        R0 ; [+39]
       37 NEWTABLE                         R0 0 2
       39 GETIMPORT                        R3 K10 [Enum.DigitsRigDescriptionSide.Left]
       41 GETIMPORT                        R4 K12 [Enum.DigitsRigDescriptionSide.Right]
       43 SETLIST                          R0 R3 2 [1]
       45 LOADNIL                          R1
       46 LOADNIL                          R2
       47 FORGPREP                         R0
       48 GETIMPORT                        R6 K10 [Enum.DigitsRigDescriptionSide.Left]
       50 JUMPIFNOTEQ                      R4 R6 ; [+4]
       52 GETIMPORT                        R5 K15 [Enum.RigLabel.LeftWrist]
       54 JUMP                             ; [+2]
       55 GETIMPORT                        R5 K17 [Enum.RigLabel.RightWrist]
       57 GETUPVAL                         R6 2
       58 MOVE                             R8 R5
       59 NAMECALL                         R6 R6 K18 ["GetJoint"]
       61 CALL                             R6 2 1
       62 JUMPIFNOT                        R6 ; [+11]
       63 GETUPVAL                         R6 6
       64 GETUPVAL                         R7 2
       65 MOVE                             R8 R4
       66 CALL                             R6 2 1
       67 JUMPIFNOT                        R6 ; [+6]
       68 GETUPVAL                         R7 3
       69 GETTABLEKS                       R7 R7 K3 ["autoMapHand"]
       71 MOVE                             R8 R6
       72 GETUPVAL                         R9 2
       73 CALL                             R7 2 0
       74 FORGLOOP                         R0 2 ; [-27]
       76 GETUPVAL                         R0 4
       77 GETTABLEKS                       R0 R0 K4 ["addWaypoint"]
       79 LOADK                            R1 K5 ["Automap"]
       80 CALL                             R0 1 0
       81 RETURN                           R0 0

PROTO_78:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+20]
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K0 ["handRigLabels"]
        8 LOADNIL                          R1
        9 LOADNIL                          R2
       10 FORGPREP                         R0
       11 GETUPVAL                         R5 3
       12 MOVE                             R7 R4
       13 LOADNIL                          R8
       14 NAMECALL                         R5 R5 K1 ["SetJoint"]
       16 CALL                             R5 3 0
       17 FORGLOOP                         R0 2 ; [-7]
       19 GETUPVAL                         R0 4
       20 GETTABLEKS                       R0 R0 K2 ["addWaypoint"]
       22 LOADK                            R1 K3 ["ClearMappings"]
       23 CALL                             R0 1 0
       24 RETURN                           R0 0
       25 GETUPVAL                         R0 2
       26 GETTABLEKS                       R0 R0 K4 ["clearMapping"]
       28 GETUPVAL                         R1 3
       29 GETUPVAL                         R2 0
       30 CALL                             R0 2 0
       31 GETUPVAL                         R0 5
       32 CALL                             R0 0 1
       33 JUMPIFNOT                        R0 ; [+25]
       34 GETUPVAL                         R0 3
       35 NAMECALL                         R0 R0 K5 ["GetChildren"]
       37 CALL                             R0 1 3
       38 FORGPREP                         R0
       39 LOADK                            R7 K6 ["DigitsRigDescription"]
       40 NAMECALL                         R5 R4 K7 ["IsA"]
       42 CALL                             R5 2 1
       43 JUMPIFNOT                        R5 ; [+13]
       44 GETUPVAL                         R5 2
       45 GETTABLEKS                       R5 R5 K0 ["handRigLabels"]
       47 LOADNIL                          R6
       48 LOADNIL                          R7
       49 FORGPREP                         R5
       50 MOVE                             R12 R9
       51 LOADNIL                          R13
       52 NAMECALL                         R10 R4 K1 ["SetJoint"]
       54 CALL                             R10 3 0
       55 FORGLOOP                         R5 2 ; [-6]
       57 FORGLOOP                         R0 2 ; [-19]
       59 GETUPVAL                         R0 4
       60 GETTABLEKS                       R0 R0 K2 ["addWaypoint"]
       62 LOADK                            R1 K3 ["ClearMappings"]
       63 CALL                             R0 1 0
       64 RETURN                           R0 0

PROTO_79:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 JUMPIFNOT                        R0 ; [+30]
        7 GETUPVAL                         R0 3
        8 CALL                             R0 0 1
        9 JUMPIFNOT                        R0 ; [+44]
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R1 R0 K0 ["Parent"]
       13 JUMPIFNOT                        R1 ; [+40]
       14 LOADK                            R4 K1 ["HumanoidRigDescription"]
       15 NAMECALL                         R2 R1 K2 ["IsA"]
       17 CALL                             R2 2 1
       18 JUMPIFNOT                        R2 ; [+35]
       19 GETUPVAL                         R2 4
       20 GETTABLEKS                       R2 R2 K3 ["enforceTposeForHand"]
       22 MOVE                             R3 R0
       23 MOVE                             R4 R1
       24 GETUPVAL                         R5 0
       25 CALL                             R2 3 0
       26 GETUPVAL                         R2 4
       27 GETTABLEKS                       R2 R2 K4 ["sampleTposeAdjustmentForHand"]
       29 MOVE                             R3 R0
       30 CALL                             R2 1 0
       31 GETUPVAL                         R2 5
       32 GETTABLEKS                       R2 R2 K5 ["addTPoseWaypoint"]
       34 LOADK                            R3 K6 ["Enforce"]
       35 CALL                             R2 1 0
       36 RETURN                           R0 0
       37 GETUPVAL                         R0 4
       38 GETTABLEKS                       R0 R0 K7 ["enforceTpose"]
       40 GETUPVAL                         R1 1
       41 GETUPVAL                         R2 0
       42 CALL                             R0 2 0
       43 GETUPVAL                         R0 4
       44 GETTABLEKS                       R0 R0 K8 ["sampleTposeAdjustment"]
       46 GETUPVAL                         R1 1
       47 GETUPVAL                         R2 0
       48 CALL                             R0 2 0
       49 GETUPVAL                         R0 5
       50 GETTABLEKS                       R0 R0 K5 ["addTPoseWaypoint"]
       52 LOADK                            R1 K6 ["Enforce"]
       53 CALL                             R0 1 0
       54 RETURN                           R0 0

PROTO_80:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 JUMPIFNOT                        R0 ; [+14]
        7 GETUPVAL                         R0 3
        8 CALL                             R0 0 1
        9 JUMPIFNOT                        R0 ; [+22]
       10 GETUPVAL                         R0 4
       11 GETTABLEKS                       R0 R0 K0 ["clearTposeAdjustment"]
       13 GETUPVAL                         R1 1
       14 CALL                             R0 1 0
       15 GETUPVAL                         R0 5
       16 GETTABLEKS                       R0 R0 K1 ["addTPoseWaypoint"]
       18 LOADK                            R1 K2 ["Reset"]
       19 CALL                             R0 1 0
       20 RETURN                           R0 0
       21 GETUPVAL                         R0 6
       22 GETTABLEKS                       R0 R0 K0 ["clearTposeAdjustment"]
       24 GETUPVAL                         R1 1
       25 GETUPVAL                         R2 0
       26 CALL                             R0 2 0
       27 GETUPVAL                         R0 5
       28 GETTABLEKS                       R0 R0 K1 ["addTPoseWaypoint"]
       30 LOADK                            R1 K2 ["Reset"]
       31 CALL                             R0 1 0
       32 RETURN                           R0 0

PROTO_81:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_82:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_81]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_83:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["left"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_84:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["right"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_85:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+8]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["autoSize"]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 0
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_86:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["resetSize"]
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_87:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_88:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_87]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_89:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+265]
        3 GETUPVAL                         R0 1
        4 JUMPIFNOTEQKS                    R0 K0 ["mapping"] ; [+88]
        6 NEWTABLE                         R0 0 3
        8 DUPTABLE                         R1 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K8 ["localization"]
       12 LOADK                            R4 K9 ["Toolbar"]
       13 LOADK                            R5 K10 ["Automap"]
       14 NAMECALL                         R2 R2 K11 ["getText"]
       16 CALL                             R2 3 1
       17 SETTABLEKS                       R2 R1 K3 ["Tooltip"]
       19 GETUPVAL                         R2 2
       20 GETTABLEKS                       R2 R2 K8 ["localization"]
       22 LOADK                            R4 K9 ["Toolbar"]
       23 LOADK                            R5 K12 ["AutomapTooltip"]
       24 NAMECALL                         R2 R2 K11 ["getText"]
       26 CALL                             R2 3 1
       27 SETTABLEKS                       R2 R1 K4 ["TooltipDescription"]
       29 GETUPVAL                         R2 3
       30 GETTABLEKS                       R2 R2 K13 ["MAGIC"]
       32 SETTABLEKS                       R2 R1 K5 ["Icon"]
       34 NEWCLOSURE                       R2 P0
       35 CAPTURE                          UPVAL U4
       36 CAPTURE                          UPVAL U5
       37 CAPTURE                          UPVAL U6
       38 CAPTURE                          UPVAL U7
       39 SETTABLEKS                       R2 R1 K6 ["OnClick"]
       41 DUPTABLE                         R2 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
       42 GETUPVAL                         R3 2
       43 GETTABLEKS                       R3 R3 K8 ["localization"]
       45 LOADK                            R5 K9 ["Toolbar"]
       46 LOADK                            R6 K14 ["ClearMappings"]
       47 NAMECALL                         R3 R3 K11 ["getText"]
       49 CALL                             R3 3 1
       50 SETTABLEKS                       R3 R2 K3 ["Tooltip"]
       52 GETUPVAL                         R3 2
       53 GETTABLEKS                       R3 R3 K8 ["localization"]
       55 LOADK                            R5 K9 ["Toolbar"]
       56 LOADK                            R6 K15 ["ClearMappingsTooltip"]
       57 NAMECALL                         R3 R3 K11 ["getText"]
       59 CALL                             R3 3 1
       60 SETTABLEKS                       R3 R2 K4 ["TooltipDescription"]
       62 GETUPVAL                         R3 3
       63 GETTABLEKS                       R3 R3 K16 ["RESET"]
       65 SETTABLEKS                       R3 R2 K5 ["Icon"]
       67 NEWCLOSURE                       R3 P1
       68 CAPTURE                          UPVAL U4
       69 CAPTURE                          UPVAL U5
       70 CAPTURE                          UPVAL U6
       71 CAPTURE                          UPVAL U7
       72 SETTABLEKS                       R3 R2 K6 ["OnClick"]
       74 DUPTABLE                         R3 K20 [{["Type"] = "TextButton", ["Text"], ["Icon"] = "", ["OnClick"]}]
       75 GETUPVAL                         R4 2
       76 GETTABLEKS                       R4 R4 K8 ["localization"]
       78 LOADK                            R6 K21 ["Mode"]
       79 LOADK                            R7 K22 ["Done"]
       80 NAMECALL                         R4 R4 K11 ["getText"]
       82 CALL                             R4 3 1
       83 SETTABLEKS                       R4 R3 K18 ["Text"]
       85 NEWCLOSURE                       R4 P2
       86 CAPTURE                          UPVAL U8
       87 CAPTURE                          UPVAL U9
       88 SETTABLEKS                       R4 R3 K6 ["OnClick"]
       90 SETLIST                          R0 R1 3 [1]
       92 RETURN                           R0 1
       93 GETUPVAL                         R0 1
       94 JUMPIFNOTEQKS                    R0 K23 ["tpose"] ; [+170]
       96 NEWTABLE                         R0 0 8
       98 DUPTABLE                         R1 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
       99 GETUPVAL                         R2 2
      100 GETTABLEKS                       R2 R2 K8 ["localization"]
      102 LOADK                            R4 K9 ["Toolbar"]
      103 LOADK                            R5 K24 ["EnforceTpose"]
      104 NAMECALL                         R2 R2 K11 ["getText"]
      106 CALL                             R2 3 1
      107 SETTABLEKS                       R2 R1 K3 ["Tooltip"]
      109 GETUPVAL                         R2 2
      110 GETTABLEKS                       R2 R2 K8 ["localization"]
      112 LOADK                            R4 K9 ["Toolbar"]
      113 LOADK                            R5 K25 ["EnforceTposeTooltip"]
      114 NAMECALL                         R2 R2 K11 ["getText"]
      116 CALL                             R2 3 1
      117 SETTABLEKS                       R2 R1 K4 ["TooltipDescription"]
      119 GETUPVAL                         R2 3
      120 GETTABLEKS                       R2 R2 K13 ["MAGIC"]
      122 SETTABLEKS                       R2 R1 K5 ["Icon"]
      124 NEWCLOSURE                       R2 P3
      125 CAPTURE                          UPVAL U4
      126 CAPTURE                          UPVAL U6
      127 CAPTURE                          UPVAL U5
      128 CAPTURE                          UPVAL U7
      129 SETTABLEKS                       R2 R1 K6 ["OnClick"]
      131 DUPTABLE                         R2 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      132 GETUPVAL                         R3 2
      133 GETTABLEKS                       R3 R3 K8 ["localization"]
      135 LOADK                            R5 K9 ["Toolbar"]
      136 LOADK                            R6 K26 ["ResetTpose"]
      137 NAMECALL                         R3 R3 K11 ["getText"]
      139 CALL                             R3 3 1
      140 SETTABLEKS                       R3 R2 K3 ["Tooltip"]
      142 GETUPVAL                         R3 2
      143 GETTABLEKS                       R3 R3 K8 ["localization"]
      145 LOADK                            R5 K9 ["Toolbar"]
      146 LOADK                            R6 K27 ["ResetTPoseTooltip"]
      147 NAMECALL                         R3 R3 K11 ["getText"]
      149 CALL                             R3 3 1
      150 SETTABLEKS                       R3 R2 K4 ["TooltipDescription"]
      152 GETUPVAL                         R3 3
      153 GETTABLEKS                       R3 R3 K16 ["RESET"]
      155 SETTABLEKS                       R3 R2 K5 ["Icon"]
      157 NEWCLOSURE                       R3 P4
      158 CAPTURE                          UPVAL U4
      159 CAPTURE                          UPVAL U6
      160 CAPTURE                          UPVAL U5
      161 CAPTURE                          UPVAL U7
      162 SETTABLEKS                       R3 R2 K6 ["OnClick"]
      164 DUPTABLE                         R3 K29 [{["Type"] = "Separator", ["Icon"] = "", ["OnClick"]}]
      165 DUPCLOSURE                       R4 K30 [PROTO_67]
      166 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      168 DUPTABLE                         R4 K32 [{["Type"] = "Button", ["Tooltip"], ["Selected"], ["Icon"], ["OnClick"]}]
      169 GETUPVAL                         R6 10
      170 JUMPIFNOT                        R6 ; [+9]
      171 GETUPVAL                         R5 2
      172 GETTABLEKS                       R5 R5 K8 ["localization"]
      174 LOADK                            R7 K9 ["Toolbar"]
      175 LOADK                            R8 K33 ["SymmetryOn"]
      176 NAMECALL                         R5 R5 K11 ["getText"]
      178 CALL                             R5 3 1
      179 JUMPIF                           R5 ; [+8]
      180 GETUPVAL                         R5 2
      181 GETTABLEKS                       R5 R5 K8 ["localization"]
      183 LOADK                            R7 K9 ["Toolbar"]
      184 LOADK                            R8 K34 ["SymmetryOff"]
      185 NAMECALL                         R5 R5 K11 ["getText"]
      187 CALL                             R5 3 1
      188 SETTABLEKS                       R5 R4 K3 ["Tooltip"]
      190 GETUPVAL                         R5 10
      191 SETTABLEKS                       R5 R4 K31 ["Selected"]
      193 GETUPVAL                         R5 3
      194 GETTABLEKS                       R5 R5 K35 ["SYMMETRY"]
      196 SETTABLEKS                       R5 R4 K5 ["Icon"]
      198 NEWCLOSURE                       R5 P6
      199 CAPTURE                          UPVAL U11
      200 SETTABLEKS                       R5 R4 K6 ["OnClick"]
      202 DUPTABLE                         R5 K36 [{["Type"] = "Button", ["Tooltip"], ["Icon"], ["OnClick"]}]
      203 GETUPVAL                         R6 2
      204 GETTABLEKS                       R6 R6 K8 ["localization"]
      206 LOADK                            R8 K3 ["Tooltip"]
      207 LOADK                            R9 K37 ["MirrorLtoR"]
      208 NAMECALL                         R6 R6 K11 ["getText"]
      210 CALL                             R6 3 1
      211 SETTABLEKS                       R6 R5 K3 ["Tooltip"]
      213 GETUPVAL                         R6 3
      214 GETTABLEKS                       R6 R6 K38 ["MIRROR_TO_RIGHT"]
      216 SETTABLEKS                       R6 R5 K5 ["Icon"]
      218 NEWCLOSURE                       R6 P7
      219 CAPTURE                          UPVAL U12
      220 SETTABLEKS                       R6 R5 K6 ["OnClick"]
      222 DUPTABLE                         R6 K36 [{["Type"] = "Button", ["Tooltip"], ["Icon"], ["OnClick"]}]
      223 GETUPVAL                         R7 2
      224 GETTABLEKS                       R7 R7 K8 ["localization"]
      226 LOADK                            R9 K3 ["Tooltip"]
      227 LOADK                            R10 K39 ["MirrorRtoL"]
      228 NAMECALL                         R7 R7 K11 ["getText"]
      230 CALL                             R7 3 1
      231 SETTABLEKS                       R7 R6 K3 ["Tooltip"]
      233 GETUPVAL                         R7 3
      234 GETTABLEKS                       R7 R7 K40 ["MIRROR_TO_LEFT"]
      236 SETTABLEKS                       R7 R6 K5 ["Icon"]
      238 NEWCLOSURE                       R7 P8
      239 CAPTURE                          UPVAL U12
      240 SETTABLEKS                       R7 R6 K6 ["OnClick"]
      242 DUPTABLE                         R7 K41 [{["Type"] = "Separator", ["OnClick"], ["Icon"] = ""}]
      243 DUPCLOSURE                       R8 K42 [PROTO_72]
      244 SETTABLEKS                       R8 R7 K6 ["OnClick"]
      246 DUPTABLE                         R8 K20 [{["Type"] = "TextButton", ["Text"], ["Icon"] = "", ["OnClick"]}]
      247 GETUPVAL                         R9 2
      248 GETTABLEKS                       R9 R9 K8 ["localization"]
      250 LOADK                            R11 K21 ["Mode"]
      251 LOADK                            R12 K22 ["Done"]
      252 NAMECALL                         R9 R9 K11 ["getText"]
      254 CALL                             R9 3 1
      255 SETTABLEKS                       R9 R8 K18 ["Text"]
      257 NEWCLOSURE                       R9 P10
      258 CAPTURE                          UPVAL U8
      259 CAPTURE                          UPVAL U9
      260 SETTABLEKS                       R9 R8 K6 ["OnClick"]
      262 SETLIST                          R0 R1 8 [1]
      264 RETURN                           R0 1
      265 NEWTABLE                         R0 0 0
      267 RETURN                           R0 1
      268 NEWTABLE                         R0 0 0
      270 GETUPVAL                         R1 13
      271 LOADNIL                          R2
      272 LOADNIL                          R3
      273 FORGPREP                         R1
      274 FASTCALL2                        TABLE_INSERT R0 R5 ; [+5]
      276 MOVE                             R7 R0
      277 MOVE                             R8 R5
      278 GETIMPORT                        R6 K45 [table.insert]
      280 CALL                             R6 2 0
      281 FORGLOOP                         R1 2 ; [-8]
      283 DUPTABLE                         R3 K46 [{["Type"] = "Separator"}]
      284 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      286 MOVE                             R2 R0
      287 GETIMPORT                        R1 K45 [table.insert]
      289 CALL                             R1 2 0
      290 DUPTABLE                         R3 K47 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["Selected"], ["OnClick"]}]
      291 GETUPVAL                         R4 2
      292 GETTABLEKS                       R4 R4 K8 ["localization"]
      294 LOADK                            R6 K21 ["Mode"]
      295 LOADK                            R7 K48 ["Mapping"]
      296 NAMECALL                         R4 R4 K11 ["getText"]
      298 CALL                             R4 3 1
      299 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      301 GETUPVAL                         R4 2
      302 GETTABLEKS                       R4 R4 K8 ["localization"]
      304 LOADK                            R6 K21 ["Mode"]
      305 LOADK                            R7 K49 ["MappingTooltip"]
      306 NAMECALL                         R4 R4 K11 ["getText"]
      308 CALL                             R4 3 1
      309 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      311 GETUPVAL                         R4 3
      312 GETTABLEKS                       R4 R4 K50 ["MAPPING"]
      314 SETTABLEKS                       R4 R3 K5 ["Icon"]
      316 GETUPVAL                         R5 1
      317 JUMPIFEQKS                       R5 K0 ["mapping"] ; [+2]
      319 LOADB                            R4 0 +1
      320 LOADB                            R4 1
      321 SETTABLEKS                       R4 R3 K31 ["Selected"]
      323 NEWCLOSURE                       R4 P11
      324 CAPTURE                          UPVAL U1
      325 CAPTURE                          UPVAL U14
      326 CAPTURE                          UPVAL U9
      327 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      329 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      331 MOVE                             R2 R0
      332 GETIMPORT                        R1 K45 [table.insert]
      334 CALL                             R1 2 0
      335 DUPTABLE                         R3 K47 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["Selected"], ["OnClick"]}]
      336 GETUPVAL                         R4 2
      337 GETTABLEKS                       R4 R4 K8 ["localization"]
      339 LOADK                            R6 K21 ["Mode"]
      340 LOADK                            R7 K51 ["TPose"]
      341 NAMECALL                         R4 R4 K11 ["getText"]
      343 CALL                             R4 3 1
      344 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      346 GETUPVAL                         R4 2
      347 GETTABLEKS                       R4 R4 K8 ["localization"]
      349 LOADK                            R6 K21 ["Mode"]
      350 LOADK                            R7 K52 ["TPoseTooltip"]
      351 NAMECALL                         R4 R4 K11 ["getText"]
      353 CALL                             R4 3 1
      354 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      356 GETUPVAL                         R4 3
      357 GETTABLEKS                       R4 R4 K53 ["TPOSE"]
      359 SETTABLEKS                       R4 R3 K5 ["Icon"]
      361 GETUPVAL                         R5 1
      362 JUMPIFEQKS                       R5 K23 ["tpose"] ; [+2]
      364 LOADB                            R4 0 +1
      365 LOADB                            R4 1
      366 SETTABLEKS                       R4 R3 K31 ["Selected"]
      368 NEWCLOSURE                       R4 P12
      369 CAPTURE                          UPVAL U1
      370 CAPTURE                          UPVAL U14
      371 CAPTURE                          UPVAL U9
      372 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      374 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      376 MOVE                             R2 R0
      377 GETIMPORT                        R1 K45 [table.insert]
      379 CALL                             R1 2 0
      380 GETUPVAL                         R1 15
      381 CALL                             R1 0 1
      382 JUMPIFNOT                        R1 ; [+47]
      383 GETUPVAL                         R1 16
      384 JUMPIF                           R1 ; [+45]
      385 DUPTABLE                         R3 K47 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["Selected"], ["OnClick"]}]
      386 GETUPVAL                         R4 2
      387 GETTABLEKS                       R4 R4 K8 ["localization"]
      389 LOADK                            R6 K21 ["Mode"]
      390 LOADK                            R7 K54 ["Size"]
      391 NAMECALL                         R4 R4 K11 ["getText"]
      393 CALL                             R4 3 1
      394 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      396 GETUPVAL                         R4 2
      397 GETTABLEKS                       R4 R4 K8 ["localization"]
      399 LOADK                            R6 K21 ["Mode"]
      400 LOADK                            R7 K55 ["SizeTooltip"]
      401 NAMECALL                         R4 R4 K11 ["getText"]
      403 CALL                             R4 3 1
      404 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      406 GETUPVAL                         R4 3
      407 GETTABLEKS                       R4 R4 K56 ["SIZE"]
      409 SETTABLEKS                       R4 R3 K5 ["Icon"]
      411 GETUPVAL                         R5 1
      412 JUMPIFEQKS                       R5 K57 ["size"] ; [+2]
      414 LOADB                            R4 0 +1
      415 LOADB                            R4 1
      416 SETTABLEKS                       R4 R3 K31 ["Selected"]
      418 NEWCLOSURE                       R4 P13
      419 CAPTURE                          UPVAL U1
      420 CAPTURE                          UPVAL U14
      421 CAPTURE                          UPVAL U9
      422 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      424 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      426 MOVE                             R2 R0
      427 GETIMPORT                        R1 K45 [table.insert]
      429 CALL                             R1 2 0
      430 DUPTABLE                         R3 K46 [{["Type"] = "Separator"}]
      431 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      433 MOVE                             R2 R0
      434 GETIMPORT                        R1 K45 [table.insert]
      436 CALL                             R1 2 0
      437 GETUPVAL                         R1 1
      438 JUMPIFNOTEQKS                    R1 K0 ["mapping"] ; [+85]
      440 DUPTABLE                         R3 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      441 GETUPVAL                         R4 2
      442 GETTABLEKS                       R4 R4 K8 ["localization"]
      444 LOADK                            R6 K9 ["Toolbar"]
      445 LOADK                            R7 K10 ["Automap"]
      446 NAMECALL                         R4 R4 K11 ["getText"]
      448 CALL                             R4 3 1
      449 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      451 GETUPVAL                         R4 2
      452 GETTABLEKS                       R4 R4 K8 ["localization"]
      454 LOADK                            R6 K9 ["Toolbar"]
      455 LOADK                            R7 K12 ["AutomapTooltip"]
      456 NAMECALL                         R4 R4 K11 ["getText"]
      458 CALL                             R4 3 1
      459 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      461 GETUPVAL                         R4 3
      462 GETTABLEKS                       R4 R4 K13 ["MAGIC"]
      464 SETTABLEKS                       R4 R3 K5 ["Icon"]
      466 NEWCLOSURE                       R4 P14
      467 CAPTURE                          UPVAL U4
      468 CAPTURE                          UPVAL U16
      469 CAPTURE                          UPVAL U6
      470 CAPTURE                          UPVAL U5
      471 CAPTURE                          UPVAL U7
      472 CAPTURE                          UPVAL U17
      473 CAPTURE                          UPVAL U18
      474 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      476 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      478 MOVE                             R2 R0
      479 GETIMPORT                        R1 K45 [table.insert]
      481 CALL                             R1 2 0
      482 DUPTABLE                         R3 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      483 GETUPVAL                         R4 2
      484 GETTABLEKS                       R4 R4 K8 ["localization"]
      486 LOADK                            R6 K9 ["Toolbar"]
      487 LOADK                            R7 K14 ["ClearMappings"]
      488 NAMECALL                         R4 R4 K11 ["getText"]
      490 CALL                             R4 3 1
      491 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      493 GETUPVAL                         R4 2
      494 GETTABLEKS                       R4 R4 K8 ["localization"]
      496 LOADK                            R6 K9 ["Toolbar"]
      497 LOADK                            R7 K15 ["ClearMappingsTooltip"]
      498 NAMECALL                         R4 R4 K11 ["getText"]
      500 CALL                             R4 3 1
      501 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      503 GETUPVAL                         R4 3
      504 GETTABLEKS                       R4 R4 K16 ["RESET"]
      506 SETTABLEKS                       R4 R3 K5 ["Icon"]
      508 NEWCLOSURE                       R4 P15
      509 CAPTURE                          UPVAL U4
      510 CAPTURE                          UPVAL U16
      511 CAPTURE                          UPVAL U5
      512 CAPTURE                          UPVAL U6
      513 CAPTURE                          UPVAL U7
      514 CAPTURE                          UPVAL U17
      515 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      517 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      519 MOVE                             R2 R0
      520 GETIMPORT                        R1 K45 [table.insert]
      522 CALL                             R1 2 0
      523 RETURN                           R0 1
      524 GETUPVAL                         R1 1
      525 JUMPIFNOTEQKS                    R1 K23 ["tpose"] ; [+184]
      527 DUPTABLE                         R3 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      528 GETUPVAL                         R4 2
      529 GETTABLEKS                       R4 R4 K8 ["localization"]
      531 LOADK                            R6 K9 ["Toolbar"]
      532 LOADK                            R7 K24 ["EnforceTpose"]
      533 NAMECALL                         R4 R4 K11 ["getText"]
      535 CALL                             R4 3 1
      536 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      538 GETUPVAL                         R4 2
      539 GETTABLEKS                       R4 R4 K8 ["localization"]
      541 LOADK                            R6 K9 ["Toolbar"]
      542 LOADK                            R7 K25 ["EnforceTposeTooltip"]
      543 NAMECALL                         R4 R4 K11 ["getText"]
      545 CALL                             R4 3 1
      546 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      548 GETUPVAL                         R4 3
      549 GETTABLEKS                       R4 R4 K13 ["MAGIC"]
      551 SETTABLEKS                       R4 R3 K5 ["Icon"]
      553 NEWCLOSURE                       R4 P16
      554 CAPTURE                          UPVAL U4
      555 CAPTURE                          UPVAL U6
      556 CAPTURE                          UPVAL U16
      557 CAPTURE                          UPVAL U17
      558 CAPTURE                          UPVAL U5
      559 CAPTURE                          UPVAL U7
      560 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      562 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      564 MOVE                             R2 R0
      565 GETIMPORT                        R1 K45 [table.insert]
      567 CALL                             R1 2 0
      568 DUPTABLE                         R3 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      569 GETUPVAL                         R4 2
      570 GETTABLEKS                       R4 R4 K8 ["localization"]
      572 LOADK                            R6 K9 ["Toolbar"]
      573 LOADK                            R7 K26 ["ResetTpose"]
      574 NAMECALL                         R4 R4 K11 ["getText"]
      576 CALL                             R4 3 1
      577 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      579 GETUPVAL                         R4 2
      580 GETTABLEKS                       R4 R4 K8 ["localization"]
      582 LOADK                            R6 K9 ["Toolbar"]
      583 LOADK                            R7 K27 ["ResetTPoseTooltip"]
      584 NAMECALL                         R4 R4 K11 ["getText"]
      586 CALL                             R4 3 1
      587 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      589 GETUPVAL                         R4 3
      590 GETTABLEKS                       R4 R4 K16 ["RESET"]
      592 SETTABLEKS                       R4 R3 K5 ["Icon"]
      594 NEWCLOSURE                       R4 P17
      595 CAPTURE                          UPVAL U4
      596 CAPTURE                          UPVAL U6
      597 CAPTURE                          UPVAL U16
      598 CAPTURE                          UPVAL U17
      599 CAPTURE                          UPVAL U19
      600 CAPTURE                          UPVAL U7
      601 CAPTURE                          UPVAL U5
      602 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      604 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      606 MOVE                             R2 R0
      607 GETIMPORT                        R1 K45 [table.insert]
      609 CALL                             R1 2 0
      610 DUPTABLE                         R3 K46 [{["Type"] = "Separator"}]
      611 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      613 MOVE                             R2 R0
      614 GETIMPORT                        R1 K45 [table.insert]
      616 CALL                             R1 2 0
      617 DUPTABLE                         R3 K32 [{["Type"] = "Button", ["Tooltip"], ["Selected"], ["Icon"], ["OnClick"]}]
      618 GETUPVAL                         R5 10
      619 JUMPIFNOT                        R5 ; [+9]
      620 GETUPVAL                         R4 2
      621 GETTABLEKS                       R4 R4 K8 ["localization"]
      623 LOADK                            R6 K9 ["Toolbar"]
      624 LOADK                            R7 K33 ["SymmetryOn"]
      625 NAMECALL                         R4 R4 K11 ["getText"]
      627 CALL                             R4 3 1
      628 JUMPIF                           R4 ; [+8]
      629 GETUPVAL                         R4 2
      630 GETTABLEKS                       R4 R4 K8 ["localization"]
      632 LOADK                            R6 K9 ["Toolbar"]
      633 LOADK                            R7 K34 ["SymmetryOff"]
      634 NAMECALL                         R4 R4 K11 ["getText"]
      636 CALL                             R4 3 1
      637 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      639 GETUPVAL                         R4 10
      640 SETTABLEKS                       R4 R3 K31 ["Selected"]
      642 GETUPVAL                         R4 3
      643 GETTABLEKS                       R4 R4 K35 ["SYMMETRY"]
      645 SETTABLEKS                       R4 R3 K5 ["Icon"]
      647 NEWCLOSURE                       R4 P18
      648 CAPTURE                          UPVAL U11
      649 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      651 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      653 MOVE                             R2 R0
      654 GETIMPORT                        R1 K45 [table.insert]
      656 CALL                             R1 2 0
      657 DUPTABLE                         R3 K36 [{["Type"] = "Button", ["Tooltip"], ["Icon"], ["OnClick"]}]
      658 GETUPVAL                         R4 2
      659 GETTABLEKS                       R4 R4 K8 ["localization"]
      661 LOADK                            R6 K3 ["Tooltip"]
      662 LOADK                            R7 K37 ["MirrorLtoR"]
      663 NAMECALL                         R4 R4 K11 ["getText"]
      665 CALL                             R4 3 1
      666 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      668 GETUPVAL                         R4 3
      669 GETTABLEKS                       R4 R4 K38 ["MIRROR_TO_RIGHT"]
      671 SETTABLEKS                       R4 R3 K5 ["Icon"]
      673 NEWCLOSURE                       R4 P19
      674 CAPTURE                          UPVAL U12
      675 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      677 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      679 MOVE                             R2 R0
      680 GETIMPORT                        R1 K45 [table.insert]
      682 CALL                             R1 2 0
      683 DUPTABLE                         R3 K36 [{["Type"] = "Button", ["Tooltip"], ["Icon"], ["OnClick"]}]
      684 GETUPVAL                         R4 2
      685 GETTABLEKS                       R4 R4 K8 ["localization"]
      687 LOADK                            R6 K3 ["Tooltip"]
      688 LOADK                            R7 K39 ["MirrorRtoL"]
      689 NAMECALL                         R4 R4 K11 ["getText"]
      691 CALL                             R4 3 1
      692 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      694 GETUPVAL                         R4 3
      695 GETTABLEKS                       R4 R4 K40 ["MIRROR_TO_LEFT"]
      697 SETTABLEKS                       R4 R3 K5 ["Icon"]
      699 NEWCLOSURE                       R4 P20
      700 CAPTURE                          UPVAL U12
      701 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      703 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      705 MOVE                             R2 R0
      706 GETIMPORT                        R1 K45 [table.insert]
      708 CALL                             R1 2 0
      709 RETURN                           R0 1
      710 GETUPVAL                         R1 20
      711 JUMPIFNOT                        R1 ; [+122]
      712 DUPTABLE                         R3 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      713 GETUPVAL                         R4 2
      714 GETTABLEKS                       R4 R4 K8 ["localization"]
      716 LOADK                            R6 K9 ["Toolbar"]
      717 LOADK                            R7 K58 ["AutoSize"]
      718 NAMECALL                         R4 R4 K11 ["getText"]
      720 CALL                             R4 3 1
      721 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      723 GETUPVAL                         R4 2
      724 GETTABLEKS                       R4 R4 K8 ["localization"]
      726 LOADK                            R6 K9 ["Toolbar"]
      727 LOADK                            R7 K59 ["AutoSizeTooltip"]
      728 NAMECALL                         R4 R4 K11 ["getText"]
      730 CALL                             R4 3 1
      731 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      733 GETUPVAL                         R4 3
      734 GETTABLEKS                       R4 R4 K13 ["MAGIC"]
      736 SETTABLEKS                       R4 R3 K5 ["Icon"]
      738 NEWCLOSURE                       R4 P21
      739 CAPTURE                          UPVAL U4
      740 CAPTURE                          UPVAL U6
      741 CAPTURE                          UPVAL U21
      742 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      744 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      746 MOVE                             R2 R0
      747 GETIMPORT                        R1 K45 [table.insert]
      749 CALL                             R1 2 0
      750 DUPTABLE                         R3 K7 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      751 GETUPVAL                         R4 2
      752 GETTABLEKS                       R4 R4 K8 ["localization"]
      754 LOADK                            R6 K9 ["Toolbar"]
      755 LOADK                            R7 K60 ["ResetSize"]
      756 NAMECALL                         R4 R4 K11 ["getText"]
      758 CALL                             R4 3 1
      759 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      761 GETUPVAL                         R4 2
      762 GETTABLEKS                       R4 R4 K8 ["localization"]
      764 LOADK                            R6 K9 ["Toolbar"]
      765 LOADK                            R7 K61 ["ResetSizeTooltip"]
      766 NAMECALL                         R4 R4 K11 ["getText"]
      768 CALL                             R4 3 1
      769 SETTABLEKS                       R4 R3 K4 ["TooltipDescription"]
      771 GETUPVAL                         R4 3
      772 GETTABLEKS                       R4 R4 K16 ["RESET"]
      774 SETTABLEKS                       R4 R3 K5 ["Icon"]
      776 NEWCLOSURE                       R4 P22
      777 CAPTURE                          UPVAL U6
      778 CAPTURE                          UPVAL U21
      779 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      781 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      783 MOVE                             R2 R0
      784 GETIMPORT                        R1 K45 [table.insert]
      786 CALL                             R1 2 0
      787 DUPTABLE                         R3 K46 [{["Type"] = "Separator"}]
      788 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      790 MOVE                             R2 R0
      791 GETIMPORT                        R1 K45 [table.insert]
      793 CALL                             R1 2 0
      794 DUPTABLE                         R3 K32 [{["Type"] = "Button", ["Tooltip"], ["Selected"], ["Icon"], ["OnClick"]}]
      795 GETUPVAL                         R5 10
      796 JUMPIFNOT                        R5 ; [+9]
      797 GETUPVAL                         R4 2
      798 GETTABLEKS                       R4 R4 K8 ["localization"]
      800 LOADK                            R6 K9 ["Toolbar"]
      801 LOADK                            R7 K33 ["SymmetryOn"]
      802 NAMECALL                         R4 R4 K11 ["getText"]
      804 CALL                             R4 3 1
      805 JUMPIF                           R4 ; [+8]
      806 GETUPVAL                         R4 2
      807 GETTABLEKS                       R4 R4 K8 ["localization"]
      809 LOADK                            R6 K9 ["Toolbar"]
      810 LOADK                            R7 K34 ["SymmetryOff"]
      811 NAMECALL                         R4 R4 K11 ["getText"]
      813 CALL                             R4 3 1
      814 SETTABLEKS                       R4 R3 K3 ["Tooltip"]
      816 GETUPVAL                         R4 10
      817 SETTABLEKS                       R4 R3 K31 ["Selected"]
      819 GETUPVAL                         R4 3
      820 GETTABLEKS                       R4 R4 K35 ["SYMMETRY"]
      822 SETTABLEKS                       R4 R3 K5 ["Icon"]
      824 NEWCLOSURE                       R4 P23
      825 CAPTURE                          UPVAL U11
      826 SETTABLEKS                       R4 R3 K6 ["OnClick"]
      828 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      830 MOVE                             R2 R0
      831 GETIMPORT                        R1 K45 [table.insert]
      833 CALL                             R1 2 0
      834 RETURN                           R0 1

PROTO_90:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADK                            R1 K0 ["preview"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_91:
        0 RETURN                           R0 0

PROTO_92:
        0 RETURN                           R0 0

PROTO_93:
        0 RETURN                           R0 0

PROTO_94:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["autoAll"]
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 2
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_95:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["resetAll"]
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 2
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_96:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 1
        9 LOADB                            R1 0
       10 CALL                             R0 1 0
       11 GETUPVAL                         R0 2
       12 LOADK                            R1 K1 ["mapping"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_97:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 RETURN                           R0 0

PROTO_98:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 JUMPIF                           R0 ; [+13]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["clearTransforms"]
        7 GETUPVAL                         R2 2
        8 GETUPVAL                         R3 3
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 4
       11 JUMPIFNOT                        R1 ; [+5]
       12 GETUPVAL                         R1 4
       13 LOADN                            R3 0
       14 NAMECALL                         R1 R1 K1 ["StepAnimations"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_99:
        0 RETURN                           R0 0

PROTO_100:
        0 RETURN                           R0 0

PROTO_101:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 2
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["useState"]
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K1 ["get"]
        8 CALL                             R4 0 1
        9 CALL                             R3 1 2
       10 GETUPVAL                         R5 1
       11 GETTABLEKS                       R5 R5 K2 ["useEffect"]
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R4
       16 NEWTABLE                         R7 0 0
       18 CALL                             R5 2 0
       19 GETUPVAL                         R5 1
       20 GETTABLEKS                       R5 R5 K3 ["useCallback"]
       22 DUPCLOSURE                       R6 K4 [PROTO_14]
       23 CAPTURE                          UPVAL U2
       24 NEWTABLE                         R7 0 0
       26 CALL                             R5 2 1
       27 GETUPVAL                         R6 3
       28 CALL                             R6 0 1
       29 JUMPIFNOT                        R6 ; [+4]
       30 JUMPIFEQKS                       R3 K5 ["size"] ; [+2]
       32 LOADB                            R6 0 +1
       33 LOADB                            R6 1
       34 LOADB                            R7 1
       35 JUMPIFEQKS                       R3 K6 ["tpose"] ; [+2]
       37 MOVE                             R7 R6
       38 LOADB                            R8 1
       39 JUMPIFEQKS                       R2 K7 ["hand"] ; [+8]
       41 LOADB                            R8 1
       42 JUMPIFEQKS                       R2 K8 ["leftHand"] ; [+5]
       44 JUMPIFEQKS                       R2 K9 ["rightHand"] ; [+2]
       46 LOADB                            R8 0 +1
       47 LOADB                            R8 1
       48 JUMPIFNOT                        R8 ; [+4]
       49 GETUPVAL                         R9 4
       50 GETTABLEKS                       R9 R9 K10 ["handRigLabels"]
       52 JUMP                             ; [+1]
       53 LOADNIL                          R9
       54 MOVE                             R10 R9
       55 JUMPIF                           R10 ; [+3]
       56 GETUPVAL                         R10 4
       57 GETTABLEKS                       R10 R10 K11 ["bodyRigLabels"]
       59 GETUPVAL                         R11 5
       60 MOVE                             R12 R1
       61 CALL                             R11 1 1
       62 GETUPVAL                         R12 6
       63 MOVE                             R13 R11
       64 CALL                             R12 1 1
       65 GETUPVAL                         R13 1
       66 GETTABLEKS                       R13 R13 K0 ["useState"]
       68 LOADB                            R14 0
       69 CALL                             R13 1 2
       70 GETUPVAL                         R15 1
       71 GETTABLEKS                       R15 R15 K0 ["useState"]
       73 LOADN                            R16 0
       74 CALL                             R15 1 2
       75 LOADNIL                          R17
       76 JUMPIFNOT                        R8 ; [+17]
       77 GETUPVAL                         R18 7
       78 CALL                             R18 0 1
       79 JUMPIFNOT                        R18 ; [+14]
       80 MOVE                             R18 R1
       81 JUMPIFNOT                        R18 ; [+2]
       82 GETTABLEKS                       R18 R1 K12 ["Parent"]
       84 JUMPIFNOT                        R18 ; [+7]
       85 LOADK                            R21 K13 ["HumanoidRigDescription"]
       86 NAMECALL                         R19 R18 K14 ["IsA"]
       88 CALL                             R19 2 1
       89 JUMPIFNOT                        R19 ; [+2]
       90 MOVE                             R17 R18
       91 JUMP                             ; [+6]
       92 LOADNIL                          R17
       93 JUMP                             ; [+4]
       94 JUMPIF                           R8 ; [+2]
       95 MOVE                             R17 R1
       96 JUMP                             ; [+1]
       97 LOADNIL                          R17
       98 GETUPVAL                         R18 8
       99 MOVE                             R19 R17
      100 MOVE                             R20 R12
      101 CALL                             R18 2 0
      102 GETUPVAL                         R18 9
      103 MOVE                             R19 R3
      104 MOVE                             R20 R17
      105 MOVE                             R21 R11
      106 CALL                             R18 3 0
      107 GETUPVAL                         R18 10
      108 MOVE                             R19 R1
      109 GETTABLEKS                       R20 R0 K15 ["Plugin"]
      111 CALL                             R18 2 0
      112 GETUPVAL                         R18 11
      113 CALL                             R18 0 3
      114 GETUPVAL                         R21 1
      115 GETTABLEKS                       R21 R21 K0 ["useState"]
      117 LOADB                            R22 0
      118 CALL                             R21 1 2
      119 GETUPVAL                         R24 12
      120 CALL                             R24 0 1
      121 JUMPIFNOT                        R24 ; [+2]
      122 MOVE                             R23 R21
      123 JUMP                             ; [+1]
      124 LOADB                            R23 1
      125 GETUPVAL                         R24 13
      126 JUMPIFNOT                        R8 ; [+2]
      127 LOADNIL                          R25
      128 JUMP                             ; [+1]
      129 MOVE                             R25 R1
      130 AND                              R26 R6 R23
      131 CALL                             R24 2 0
      132 GETUPVAL                         R24 1
      133 GETTABLEKS                       R24 R24 K16 ["useRef"]
      135 MOVE                             R25 R21
      136 CALL                             R24 1 1
      137 SETTABLEKS                       R21 R24 K17 ["current"]
      139 GETUPVAL                         R25 1
      140 GETTABLEKS                       R25 R25 K16 ["useRef"]
      142 MOVE                             R26 R18
      143 CALL                             R25 1 1
      144 SETTABLEKS                       R18 R25 K17 ["current"]
      146 GETUPVAL                         R26 1
      147 GETTABLEKS                       R26 R26 K16 ["useRef"]
      149 MOVE                             R27 R1
      150 CALL                             R26 1 1
      151 SETTABLEKS                       R1 R26 K17 ["current"]
      153 GETUPVAL                         R27 1
      154 GETTABLEKS                       R27 R27 K2 ["useEffect"]
      156 NEWCLOSURE                       R28 P2
      157 CAPTURE                          UPVAL U12
      158 CAPTURE                          VAL R0
      159 CAPTURE                          VAL R23
      160 NEWTABLE                         R29 0 2
      162 MOVE                             R30 R23
      163 GETTABLEKS                       R31 R0 K18 ["pluginLoaderContext"]
      165 SETLIST                          R29 R30 2 [1]
      167 CALL                             R27 2 0
      168 GETUPVAL                         R27 1
      169 GETTABLEKS                       R27 R27 K2 ["useEffect"]
      171 NEWCLOSURE                       R28 P3
      172 CAPTURE                          UPVAL U12
      173 CAPTURE                          VAL R1
      174 CAPTURE                          VAL R24
      175 CAPTURE                          VAL R0
      176 CAPTURE                          VAL R22
      177 NEWTABLE                         R29 0 3
      179 MOVE                             R30 R1
      180 GETTABLEKS                       R31 R0 K18 ["pluginLoaderContext"]
      182 GETTABLEKS                       R32 R0 K15 ["Plugin"]
      184 SETLIST                          R29 R30 3 [1]
      186 CALL                             R27 2 0
      187 GETUPVAL                         R27 1
      188 GETTABLEKS                       R27 R27 K2 ["useEffect"]
      190 NEWCLOSURE                       R28 P4
      191 CAPTURE                          UPVAL U12
      192 CAPTURE                          UPVAL U7
      193 CAPTURE                          VAL R0
      194 CAPTURE                          VAL R25
      195 CAPTURE                          VAL R26
      196 CAPTURE                          UPVAL U14
      197 CAPTURE                          VAL R22
      198 NEWTABLE                         R29 0 1
      200 GETTABLEKS                       R30 R0 K18 ["pluginLoaderContext"]
      202 SETLIST                          R29 R30 1 [1]
      204 CALL                             R27 2 0
      205 GETUPVAL                         R27 1
      206 GETTABLEKS                       R27 R27 K3 ["useCallback"]
      208 NEWCLOSURE                       R28 P5
      209 CAPTURE                          VAL R1
      210 CAPTURE                          VAL R11
      211 CAPTURE                          UPVAL U4
      212 CAPTURE                          VAL R12
      213 NEWTABLE                         R29 0 3
      215 MOVE                             R30 R1
      216 MOVE                             R31 R11
      217 MOVE                             R32 R12
      218 SETLIST                          R29 R30 3 [1]
      220 CALL                             R27 2 1
      221 GETUPVAL                         R28 1
      222 GETTABLEKS                       R28 R28 K3 ["useCallback"]
      224 NEWCLOSURE                       R29 P6
      225 CAPTURE                          VAL R7
      226 CAPTURE                          VAL R27
      227 CAPTURE                          VAL R5
      228 CAPTURE                          VAL R1
      229 CAPTURE                          UPVAL U14
      230 CAPTURE                          UPVAL U7
      231 CAPTURE                          VAL R0
      232 CAPTURE                          VAL R22
      233 NEWTABLE                         R30 0 5
      235 MOVE                             R31 R27
      236 MOVE                             R32 R1
      237 MOVE                             R33 R7
      238 GETTABLEKS                       R34 R0 K18 ["pluginLoaderContext"]
      240 GETTABLEKS                       R35 R0 K15 ["Plugin"]
      242 SETLIST                          R30 R31 5 [1]
      244 CALL                             R28 2 1
      245 GETUPVAL                         R29 1
      246 GETTABLEKS                       R29 R29 K0 ["useState"]
      248 LOADNIL                          R30
      249 CALL                             R29 1 2
      250 GETUPVAL                         R31 1
      251 GETTABLEKS                       R31 R31 K0 ["useState"]
      253 LOADNIL                          R32
      254 CALL                             R31 1 2
      255 GETUPVAL                         R33 1
      256 GETTABLEKS                       R33 R33 K0 ["useState"]
      258 LOADB                            R34 1
      259 CALL                             R33 1 2
      260 GETUPVAL                         R35 1
      261 GETTABLEKS                       R35 R35 K0 ["useState"]
      263 LOADNIL                          R36
      264 CALL                             R35 1 2
      265 GETUPVAL                         R37 1
      266 GETTABLEKS                       R37 R37 K0 ["useState"]
      268 LOADNIL                          R38
      269 CALL                             R37 1 2
      270 GETUPVAL                         R39 1
      271 GETTABLEKS                       R39 R39 K3 ["useCallback"]
      273 NEWCLOSURE                       R40 P7
      274 CAPTURE                          VAL R38
      275 NEWTABLE                         R41 0 0
      277 CALL                             R39 2 1
      278 GETUPVAL                         R40 1
      279 GETTABLEKS                       R40 R40 K19 ["useBinding"]
      281 LOADN                            R41 0
      282 CALL                             R40 1 2
      283 GETUPVAL                         R42 1
      284 GETTABLEKS                       R42 R42 K16 ["useRef"]
      286 LOADB                            R43 0
      287 CALL                             R42 1 1
      288 GETUPVAL                         R43 1
      289 GETTABLEKS                       R43 R43 K16 ["useRef"]
      291 NEWTABLE                         R44 0 0
      293 CALL                             R43 1 1
      294 GETUPVAL                         R44 1
      295 GETTABLEKS                       R44 R44 K16 ["useRef"]
      297 LOADNIL                          R45
      298 CALL                             R44 1 1
      299 GETUPVAL                         R45 1
      300 GETTABLEKS                       R45 R45 K16 ["useRef"]
      302 LOADNIL                          R46
      303 CALL                             R45 1 1
      304 GETUPVAL                         R46 1
      305 GETTABLEKS                       R46 R46 K16 ["useRef"]
      307 LOADNIL                          R47
      308 CALL                             R46 1 1
      309 GETUPVAL                         R47 1
      310 GETTABLEKS                       R47 R47 K16 ["useRef"]
      312 LOADNIL                          R48
      313 CALL                             R47 1 1
      314 GETUPVAL                         R48 1
      315 GETTABLEKS                       R48 R48 K2 ["useEffect"]
      317 NEWCLOSURE                       R49 P8
      318 CAPTURE                          VAL R13
      319 CAPTURE                          VAL R41
      320 CAPTURE                          VAL R40
      321 NEWTABLE                         R50 0 1
      323 MOVE                             R51 R13
      324 SETLIST                          R50 R51 1 [1]
      326 CALL                             R48 2 0
      327 GETUPVAL                         R48 1
      328 GETTABLEKS                       R48 R48 K2 ["useEffect"]
      330 NEWCLOSURE                       R49 P9
      331 CAPTURE                          UPVAL U7
      332 CAPTURE                          VAL R29
      333 CAPTURE                          UPVAL U14
      334 CAPTURE                          UPVAL U4
      335 NEWTABLE                         R50 0 1
      337 MOVE                             R51 R29
      338 SETLIST                          R50 R51 1 [1]
      340 CALL                             R48 2 0
      341 GETUPVAL                         R48 15
      342 GETTABLEKS                       R48 R48 K20 ["isIdentityTransform"]
      344 GETUPVAL                         R49 1
      345 GETTABLEKS                       R49 R49 K3 ["useCallback"]
      347 NEWCLOSURE                       R50 P10
      348 CAPTURE                          VAL R42
      349 CAPTURE                          VAL R44
      350 CAPTURE                          VAL R43
      351 CAPTURE                          UPVAL U15
      352 CAPTURE                          VAL R8
      353 CAPTURE                          UPVAL U16
      354 CAPTURE                          VAL R1
      355 CAPTURE                          UPVAL U4
      356 CAPTURE                          VAL R33
      357 CAPTURE                          VAL R48
      358 CAPTURE                          UPVAL U17
      359 CAPTURE                          UPVAL U7
      360 CAPTURE                          UPVAL U18
      361 NEWTABLE                         R51 0 2
      363 MOVE                             R52 R1
      364 MOVE                             R53 R33
      365 SETLIST                          R51 R52 2 [1]
      367 CALL                             R49 2 1
      368 GETUPVAL                         R50 19
      369 MOVE                             R51 R29
      370 MOVE                             R52 R1
      371 MOVE                             R53 R33
      372 MOVE                             R54 R49
      373 GETUPVAL                         R56 7
      374 CALL                             R56 0 1
      375 JUMPIFNOT                        R56 ; [+4]
      376 NEWCLOSURE                       R55 P11
      377 CAPTURE                          VAL R30
      378 CAPTURE                          VAL R32
      379 JUMP                             ; [+1]
      380 LOADNIL                          R55
      381 GETUPVAL                         R57 7
      382 CALL                             R57 0 1
      383 JUMPIFNOT                        R57 ; [+2]
      384 MOVE                             R56 R11
      385 JUMP                             ; [+1]
      386 LOADNIL                          R56
      387 GETUPVAL                         R58 7
      388 CALL                             R58 0 1
      389 JUMPIFNOT                        R58 ; [+5]
      390 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+2]
      392 LOADB                            R57 0 +1
      393 LOADB                            R57 1
      394 JUMP                             ; [+1]
      395 LOADNIL                          R57
      396 MOVE                             R58 R6
      397 JUMPIFNOT                        R58 ; [+1]
      398 NOT                              R58 R8
      399 CALL                             R50 8 1
      400 GETUPVAL                         R51 1
      401 GETTABLEKS                       R51 R51 K2 ["useEffect"]
      403 NEWCLOSURE                       R52 P12
      404 CAPTURE                          VAL R46
      405 CAPTURE                          VAL R1
      406 CAPTURE                          VAL R47
      407 CAPTURE                          UPVAL U7
      408 CAPTURE                          VAL R8
      409 CAPTURE                          UPVAL U16
      410 CAPTURE                          UPVAL U4
      411 CAPTURE                          VAL R30
      412 CAPTURE                          VAL R32
      413 CAPTURE                          UPVAL U12
      414 CAPTURE                          VAL R5
      415 CAPTURE                          UPVAL U2
      416 CAPTURE                          VAL R43
      417 NEWTABLE                         R53 0 1
      419 MOVE                             R54 R1
      420 SETLIST                          R53 R54 1 [1]
      422 CALL                             R51 2 0
      423 GETUPVAL                         R51 1
      424 GETTABLEKS                       R51 R51 K2 ["useEffect"]
      426 NEWCLOSURE                       R52 P13
      427 CAPTURE                          UPVAL U7
      428 CAPTURE                          REF R17
      429 CAPTURE                          VAL R1
      430 CAPTURE                          VAL R11
      431 CAPTURE                          VAL R12
      432 CAPTURE                          VAL R8
      433 CAPTURE                          UPVAL U12
      434 CAPTURE                          VAL R7
      435 CAPTURE                          VAL R3
      436 CAPTURE                          UPVAL U4
      437 CAPTURE                          VAL R41
      438 CAPTURE                          VAL R40
      439 CAPTURE                          UPVAL U20
      440 CAPTURE                          VAL R42
      441 CAPTURE                          UPVAL U21
      442 NEWTABLE                         R53 0 8
      444 MOVE                             R54 R3
      445 MOVE                             R55 R17
      446 MOVE                             R56 R1
      447 MOVE                             R57 R11
      448 MOVE                             R58 R12
      449 MOVE                             R59 R15
      450 MOVE                             R60 R8
      451 MOVE                             R61 R7
      452 SETLIST                          R53 R54 8 [1]
      454 CALL                             R51 2 0
      455 GETUPVAL                         R51 1
      456 GETTABLEKS                       R51 R51 K2 ["useEffect"]
      458 NEWCLOSURE                       R52 P14
      459 CAPTURE                          UPVAL U7
      460 CAPTURE                          REF R17
      461 CAPTURE                          VAL R11
      462 CAPTURE                          VAL R7
      463 CAPTURE                          UPVAL U16
      464 CAPTURE                          UPVAL U20
      465 CAPTURE                          VAL R42
      466 CAPTURE                          VAL R12
      467 CAPTURE                          VAL R41
      468 CAPTURE                          VAL R40
      469 CAPTURE                          VAL R1
      470 CAPTURE                          VAL R8
      471 CAPTURE                          VAL R3
      472 CAPTURE                          UPVAL U4
      473 GETUPVAL                         R54 7
      474 CALL                             R54 0 1
      475 JUMPIFNOT                        R54 ; [+12]
      476 NEWTABLE                         R53 0 7
      478 MOVE                             R54 R3
      479 MOVE                             R55 R17
      480 MOVE                             R56 R1
      481 MOVE                             R57 R2
      482 MOVE                             R58 R11
      483 MOVE                             R59 R12
      484 MOVE                             R60 R15
      485 SETLIST                          R53 R54 7 [1]
      487 JUMP                             ; [+9]
      488 NEWTABLE                         R53 0 5
      490 MOVE                             R54 R3
      491 MOVE                             R55 R1
      492 MOVE                             R56 R2
      493 MOVE                             R57 R11
      494 MOVE                             R58 R12
      495 SETLIST                          R53 R54 5 [1]
      497 CALL                             R51 2 0
      498 GETUPVAL                         R51 1
      499 GETTABLEKS                       R51 R51 K2 ["useEffect"]
      501 NEWCLOSURE                       R52 P15
      502 CAPTURE                          VAL R43
      503 NEWTABLE                         R53 0 3
      505 MOVE                             R54 R29
      506 MOVE                             R55 R33
      507 MOVE                             R56 R3
      508 SETLIST                          R53 R54 3 [1]
      510 CALL                             R51 2 0
      511 GETUPVAL                         R51 1
      512 GETTABLEKS                       R51 R51 K3 ["useCallback"]
      514 NEWCLOSURE                       R52 P16
      515 CAPTURE                          UPVAL U22
      516 CAPTURE                          VAL R1
      517 CAPTURE                          VAL R10
      518 CAPTURE                          UPVAL U23
      519 CAPTURE                          UPVAL U24
      520 CAPTURE                          VAL R30
      521 CAPTURE                          VAL R32
      522 NEWTABLE                         R53 0 2
      524 MOVE                             R54 R1
      525 MOVE                             R55 R10
      526 SETLIST                          R53 R54 2 [1]
      528 CALL                             R51 2 1
      529 GETUPVAL                         R52 1
      530 GETTABLEKS                       R52 R52 K3 ["useCallback"]
      532 NEWCLOSURE                       R53 P17
      533 CAPTURE                          UPVAL U7
      534 CAPTURE                          VAL R8
      535 CAPTURE                          UPVAL U25
      536 CAPTURE                          VAL R1
      537 CAPTURE                          VAL R47
      538 CAPTURE                          UPVAL U14
      539 CAPTURE                          UPVAL U4
      540 NEWTABLE                         R54 0 2
      542 MOVE                             R55 R1
      543 MOVE                             R56 R8
      544 SETLIST                          R54 R55 2 [1]
      546 CALL                             R52 2 1
      547 GETUPVAL                         R53 1
      548 GETTABLEKS                       R53 R53 K3 ["useCallback"]
      550 NEWCLOSURE                       R54 P18
      551 CAPTURE                          VAL R31
      552 CAPTURE                          VAL R51
      553 CAPTURE                          UPVAL U26
      554 CAPTURE                          VAL R1
      555 CAPTURE                          VAL R10
      556 CAPTURE                          VAL R30
      557 CAPTURE                          VAL R52
      558 NEWTABLE                         R55 0 5
      560 MOVE                             R56 R31
      561 MOVE                             R57 R51
      562 MOVE                             R58 R1
      563 MOVE                             R59 R10
      564 MOVE                             R60 R52
      565 SETLIST                          R55 R56 5 [1]
      567 CALL                             R53 2 1
      568 GETUPVAL                         R54 1
      569 GETTABLEKS                       R54 R54 K3 ["useCallback"]
      571 NEWCLOSURE                       R55 P19
      572 CAPTURE                          VAL R1
      573 CAPTURE                          VAL R10
      574 CAPTURE                          VAL R30
      575 CAPTURE                          VAL R52
      576 NEWTABLE                         R56 0 3
      578 MOVE                             R57 R1
      579 MOVE                             R58 R10
      580 MOVE                             R59 R52
      581 SETLIST                          R56 R57 3 [1]
      583 CALL                             R54 2 1
      584 GETUPVAL                         R55 1
      585 GETTABLEKS                       R55 R55 K3 ["useCallback"]
      587 NEWCLOSURE                       R56 P20
      588 CAPTURE                          VAL R1
      589 CAPTURE                          VAL R10
      590 CAPTURE                          VAL R30
      591 NEWTABLE                         R57 0 2
      593 MOVE                             R58 R1
      594 MOVE                             R59 R10
      595 SETLIST                          R57 R58 2 [1]
      597 CALL                             R55 2 1
      598 GETUPVAL                         R56 1
      599 GETTABLEKS                       R56 R56 K3 ["useCallback"]
      601 NEWCLOSURE                       R57 P21
      602 CAPTURE                          VAL R8
      603 CAPTURE                          UPVAL U27
      604 CAPTURE                          VAL R1
      605 CAPTURE                          VAL R11
      606 CAPTURE                          VAL R12
      607 NEWTABLE                         R58 0 4
      609 MOVE                             R59 R8
      610 MOVE                             R60 R1
      611 MOVE                             R61 R11
      612 MOVE                             R62 R12
      613 SETLIST                          R58 R59 4 [1]
      615 CALL                             R56 2 1
      616 GETUPVAL                         R57 1
      617 GETTABLEKS                       R57 R57 K3 ["useCallback"]
      619 NEWCLOSURE                       R58 P22
      620 CAPTURE                          VAL R11
      621 CAPTURE                          VAL R1
      622 CAPTURE                          VAL R8
      623 CAPTURE                          UPVAL U7
      624 CAPTURE                          VAL R16
      625 CAPTURE                          UPVAL U28
      626 CAPTURE                          VAL R12
      627 CAPTURE                          VAL R3
      628 CAPTURE                          UPVAL U29
      629 CAPTURE                          VAL R41
      630 CAPTURE                          VAL R40
      631 NEWTABLE                         R59 0 5
      633 MOVE                             R60 R11
      634 MOVE                             R61 R1
      635 MOVE                             R62 R12
      636 MOVE                             R63 R3
      637 MOVE                             R64 R8
      638 SETLIST                          R59 R60 5 [1]
      640 CALL                             R57 2 1
      641 GETUPVAL                         R58 30
      642 MOVE                             R59 R57
      643 GETTABLEKS                       R60 R0 K22 ["localization"]
      645 MOVE                             R61 R11
      646 CALL                             R58 3 4
      647 GETUPVAL                         R62 1
      648 GETTABLEKS                       R62 R62 K2 ["useEffect"]
      650 NEWCLOSURE                       R63 P23
      651 CAPTURE                          VAL R45
      652 CAPTURE                          VAL R61
      653 NEWTABLE                         R64 0 1
      655 MOVE                             R65 R61
      656 SETLIST                          R64 R65 1 [1]
      658 CALL                             R62 2 0
      659 GETUPVAL                         R62 1
      660 GETTABLEKS                       R62 R62 K2 ["useEffect"]
      662 NEWCLOSURE                       R63 P24
      663 CAPTURE                          VAL R14
      664 CAPTURE                          VAL R60
      665 NEWTABLE                         R64 0 1
      667 MOVE                             R65 R60
      668 SETLIST                          R64 R65 1 [1]
      670 CALL                             R62 2 0
      671 GETUPVAL                         R62 1
      672 GETTABLEKS                       R62 R62 K3 ["useCallback"]
      674 NEWCLOSURE                       R63 P25
      675 CAPTURE                          VAL R30
      676 CAPTURE                          VAL R32
      677 NEWTABLE                         R64 0 0
      679 CALL                             R62 2 1
      680 GETUPVAL                         R63 1
      681 GETTABLEKS                       R63 R63 K3 ["useCallback"]
      683 NEWCLOSURE                       R64 P26
      684 CAPTURE                          VAL R31
      685 CAPTURE                          VAL R32
      686 CAPTURE                          VAL R1
      687 CAPTURE                          VAL R30
      688 NEWTABLE                         R65 0 2
      690 MOVE                             R66 R31
      691 MOVE                             R67 R1
      692 SETLIST                          R65 R66 2 [1]
      694 CALL                             R63 2 1
      695 GETUPVAL                         R64 1
      696 GETTABLEKS                       R64 R64 K3 ["useCallback"]
      698 NEWCLOSURE                       R65 P27
      699 CAPTURE                          VAL R31
      700 CAPTURE                          VAL R32
      701 CAPTURE                          VAL R1
      702 CAPTURE                          VAL R30
      703 NEWTABLE                         R66 0 2
      705 MOVE                             R67 R31
      706 MOVE                             R68 R1
      707 SETLIST                          R66 R67 2 [1]
      709 CALL                             R64 2 1
      710 GETUPVAL                         R65 1
      711 GETTABLEKS                       R65 R65 K3 ["useCallback"]
      713 NEWCLOSURE                       R66 P28
      714 CAPTURE                          VAL R1
      715 CAPTURE                          UPVAL U31
      716 NEWTABLE                         R67 0 1
      718 MOVE                             R68 R1
      719 SETLIST                          R67 R68 1 [1]
      721 CALL                             R65 2 1
      722 GETUPVAL                         R66 1
      723 GETTABLEKS                       R66 R66 K3 ["useCallback"]
      725 NEWCLOSURE                       R67 P29
      726 CAPTURE                          VAL R1
      727 NEWTABLE                         R68 0 1
      729 MOVE                             R69 R1
      730 SETLIST                          R68 R69 1 [1]
      732 CALL                             R66 2 1
      733 GETUPVAL                         R67 1
      734 GETTABLEKS                       R67 R67 K3 ["useCallback"]
      736 NEWCLOSURE                       R68 P30
      737 CAPTURE                          VAL R18
      738 NEWTABLE                         R69 0 1
      740 MOVE                             R70 R18
      741 SETLIST                          R69 R70 1 [1]
      743 CALL                             R67 2 1
      744 GETUPVAL                         R68 1
      745 GETTABLEKS                       R68 R68 K3 ["useCallback"]
      747 NEWCLOSURE                       R69 P31
      748 CAPTURE                          VAL R19
      749 CAPTURE                          UPVAL U24
      750 NEWTABLE                         R70 0 1
      752 MOVE                             R71 R19
      753 SETLIST                          R70 R71 1 [1]
      755 CALL                             R68 2 1
      756 GETUPVAL                         R69 1
      757 GETTABLEKS                       R69 R69 K23 ["useMemo"]
      759 NEWCLOSURE                       R70 P32
      760 CAPTURE                          UPVAL U12
      761 CAPTURE                          VAL R3
      762 CAPTURE                          VAL R0
      763 CAPTURE                          UPVAL U20
      764 CAPTURE                          VAL R11
      765 CAPTURE                          UPVAL U4
      766 CAPTURE                          VAL R1
      767 CAPTURE                          UPVAL U24
      768 CAPTURE                          VAL R30
      769 CAPTURE                          VAL R5
      770 CAPTURE                          VAL R33
      771 CAPTURE                          VAL R34
      772 CAPTURE                          VAL R56
      773 CAPTURE                          VAL R58
      774 CAPTURE                          VAL R45
      775 CAPTURE                          UPVAL U3
      776 CAPTURE                          VAL R8
      777 CAPTURE                          UPVAL U7
      778 CAPTURE                          UPVAL U31
      779 CAPTURE                          UPVAL U16
      780 CAPTURE                          VAL R6
      781 CAPTURE                          UPVAL U32
      782 NEWTABLE                         R71 0 5
      784 MOVE                             R72 R3
      785 JUMPIFNOT                        R33 ; [+2]
      786 LOADK                            R73 K24 ["y"]
      787 JUMP                             ; [+1]
      788 LOADK                            R73 K25 ["n"]
      789 MOVE                             R74 R1
      790 MOVE                             R75 R58
      791 MOVE                             R76 R11
      792 SETLIST                          R71 R72 5 [1]
      794 CALL                             R69 2 1
      795 GETUPVAL                         R70 12
      796 CALL                             R70 0 1
      797 JUMPIF                           R70 ; [+201]
      798 GETUPVAL                         R70 1
      799 GETTABLEKS                       R70 R70 K26 ["createElement"]
      801 GETUPVAL                         R71 1
      802 GETTABLEKS                       R71 R71 K27 ["Fragment"]
      804 LOADNIL                          R72
      805 DUPTABLE                         R73 K34 [{"Adornments", "Toolbar", "ModeSwitcher", "Mannequin", "PreviewToolbar", "Dragger"}]
      806 MOVE                             R74 R11
      807 JUMPIFNOT                        R74 ; [+38]
      808 MOVE                             R74 R1
      809 JUMPIFNOT                        R74 ; [+36]
      810 GETUPVAL                         R74 1
      811 GETTABLEKS                       R74 R74 K26 ["createElement"]
      813 GETUPVAL                         R75 33
      814 DUPTABLE                         R76 K42 [{"rigModel", "rigDescriptor", "selectedJointInstance", "onJointClicked", "applyTposeAdjustment", "updatePositions", "DEPRECATED_isPlayingAnimation"}]
      815 SETTABLEKS                       R11 R76 K35 ["rigModel"]
      817 SETTABLEKS                       R1 R76 K36 ["rigDescriptor"]
      819 SETTABLEKS                       R29 R76 K37 ["selectedJointInstance"]
      821 JUMPIFNOTEQKS                    R3 K21 ["mapping"] ; [+3]
      823 MOVE                             R77 R53
      824 JUMP                             ; [+5]
      825 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+3]
      827 MOVE                             R77 R54
      828 JUMP                             ; [+1]
      829 LOADNIL                          R77
      830 SETTABLEKS                       R77 R76 K38 ["onJointClicked"]
      832 LOADB                            R77 1
      833 JUMPIFEQKS                       R3 K43 ["preview"] ; [+5]
      835 JUMPIFEQKS                       R3 K6 ["tpose"] ; [+2]
      837 LOADB                            R77 0 +1
      838 LOADB                            R77 1
      839 SETTABLEKS                       R77 R76 K39 ["applyTposeAdjustment"]
      841 SETTABLEKS                       R40 R76 K40 ["updatePositions"]
      843 SETTABLEKS                       R13 R76 K41 ["DEPRECATED_isPlayingAnimation"]
      845 CALL                             R74 2 1
      846 SETTABLEKS                       R74 R73 K28 ["Adornments"]
      848 LOADB                            R74 0
      849 LENGTH                           R75 R69
      850 LOADN                            R76 0
      851 JUMPIFNOTLT                      R76 R75 ; [+11]
      853 GETUPVAL                         R74 1
      854 GETTABLEKS                       R74 R74 K26 ["createElement"]
      856 GETUPVAL                         R75 34
      857 GETTABLEKS                       R75 R75 K29 ["Toolbar"]
      859 DUPTABLE                         R76 K47 [{["InitialPosition"] = "Center", ["HorizontalItems"]}]
      860 SETTABLEKS                       R69 R76 K46 ["HorizontalItems"]
      862 CALL                             R74 2 1
      863 SETTABLEKS                       R74 R73 K29 ["Toolbar"]
      865 GETUPVAL                         R74 1
      866 GETTABLEKS                       R74 R74 K26 ["createElement"]
      868 GETUPVAL                         R75 35
      869 DUPTABLE                         R76 K51 [{"visible", "mode", "onSelect", "localization"}]
      870 JUMPIFNOTEQKS                    R3 K43 ["preview"] ; [+2]
      872 LOADB                            R77 0 +1
      873 LOADB                            R77 1
      874 SETTABLEKS                       R77 R76 K48 ["visible"]
      876 SETTABLEKS                       R3 R76 K49 ["mode"]
      878 SETTABLEKS                       R5 R76 K50 ["onSelect"]
      880 GETTABLEKS                       R77 R0 K22 ["localization"]
      882 SETTABLEKS                       R77 R76 K22 ["localization"]
      884 CALL                             R74 2 1
      885 SETTABLEKS                       R74 R73 K30 ["ModeSwitcher"]
      887 LOADB                            R74 0
      888 JUMPIFNOTEQKS                    R3 K21 ["mapping"] ; [+41]
      890 MOVE                             R74 R11
      891 JUMPIFNOT                        R74 ; [+38]
      892 MOVE                             R74 R1
      893 JUMPIFNOT                        R74 ; [+36]
      894 GETUPVAL                         R74 1
      895 GETTABLEKS                       R74 R74 K26 ["createElement"]
      897 GETUPVAL                         R75 36
      898 DUPTABLE                         R76 K67 [{["model"], ["rigDescriptor"], ["selectedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["onClear"], ["onClose"], ["showMannequinImage"] = True, ["localization"], ["detectedHrd"] = , ["hasModel"] = False, ["onSelectHrd"], ["onCreateHrd"]}]
      899 SETTABLEKS                       R11 R76 K52 ["model"]
      901 SETTABLEKS                       R1 R76 K36 ["rigDescriptor"]
      903 SETTABLEKS                       R29 R76 K53 ["selectedJoint"]
      905 SETTABLEKS                       R31 R76 K54 ["armedRigLabel"]
      907 SETTABLEKS                       R63 R76 K55 ["onArmJoint"]
      909 SETTABLEKS                       R51 R76 K56 ["onMapJoint"]
      911 NEWCLOSURE                       R77 P33
      912 CAPTURE                          VAL R30
      913 CAPTURE                          VAL R5
      914 SETTABLEKS                       R77 R76 K57 ["onClear"]
      916 DUPCLOSURE                       R77 K68 [PROTO_91]
      917 SETTABLEKS                       R77 R76 K58 ["onClose"]
      919 GETTABLEKS                       R77 R0 K22 ["localization"]
      921 SETTABLEKS                       R77 R76 K22 ["localization"]
      923 DUPCLOSURE                       R77 K69 [PROTO_92]
      924 SETTABLEKS                       R77 R76 K65 ["onSelectHrd"]
      926 DUPCLOSURE                       R77 K70 [PROTO_93]
      927 SETTABLEKS                       R77 R76 K66 ["onCreateHrd"]
      929 CALL                             R74 2 1
      930 SETTABLEKS                       R74 R73 K31 ["Mannequin"]
      932 LOADB                            R74 0
      933 JUMPIFNOTEQKS                    R3 K43 ["preview"] ; [+47]
      935 MOVE                             R74 R11
      936 JUMPIFNOT                        R74 ; [+44]
      937 MOVE                             R74 R1
      938 JUMPIFNOT                        R74 ; [+42]
      939 GETUPVAL                         R74 1
      940 GETTABLEKS                       R74 R74 K26 ["createElement"]
      942 GETUPVAL                         R75 37
      943 DUPTABLE                         R76 K76 [{["visible"] = True, ["model"], ["localization"], ["autoAll"], ["resetAll"], ["onEdit"], ["stopPlayback"], ["onPlaybackStateChanged"]}]
      944 SETTABLEKS                       R11 R76 K52 ["model"]
      946 GETTABLEKS                       R77 R0 K22 ["localization"]
      948 SETTABLEKS                       R77 R76 K22 ["localization"]
      950 NEWCLOSURE                       R77 P37
      951 CAPTURE                          VAL R11
      952 CAPTURE                          UPVAL U28
      953 CAPTURE                          VAL R1
      954 SETTABLEKS                       R77 R76 K71 ["autoAll"]
      956 NEWCLOSURE                       R77 P38
      957 CAPTURE                          VAL R11
      958 CAPTURE                          UPVAL U28
      959 CAPTURE                          VAL R1
      960 SETTABLEKS                       R77 R76 K72 ["resetAll"]
      962 NEWCLOSURE                       R77 P39
      963 CAPTURE                          VAL R45
      964 CAPTURE                          VAL R14
      965 CAPTURE                          VAL R5
      966 SETTABLEKS                       R77 R76 K73 ["onEdit"]
      968 NEWCLOSURE                       R77 P40
      969 CAPTURE                          VAL R45
      970 SETTABLEKS                       R77 R76 K74 ["stopPlayback"]
      972 NEWCLOSURE                       R77 P41
      973 CAPTURE                          VAL R14
      974 CAPTURE                          UPVAL U4
      975 CAPTURE                          VAL R1
      976 CAPTURE                          VAL R11
      977 CAPTURE                          VAL R12
      978 SETTABLEKS                       R77 R76 K75 ["onPlaybackStateChanged"]
      980 CALL                             R74 2 1
      981 SETTABLEKS                       R74 R73 K32 ["PreviewToolbar"]
      983 LOADB                            R74 0
      984 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+9]
      986 MOVE                             R74 R50
      987 JUMPIFNOT                        R74 ; [+6]
      988 GETUPVAL                         R74 1
      989 GETTABLEKS                       R74 R74 K26 ["createElement"]
      991 GETUPVAL                         R75 38
      992 MOVE                             R76 R50
      993 CALL                             R74 2 1
      994 SETTABLEKS                       R74 R73 K33 ["Dragger"]
      996 CALL                             R70 3 -1
      997 CLOSEUPVALS                      R17
      998 RETURN                           R70 -1
      999 GETUPVAL                         R70 1
     1000 GETTABLEKS                       R70 R70 K26 ["createElement"]
     1002 GETUPVAL                         R71 1
     1003 GETTABLEKS                       R71 R71 K27 ["Fragment"]
     1005 LOADNIL                          R72
     1006 DUPTABLE                         R73 K79 [{"Adornments", "Toolbar", "MannequinPortal", "PreviewPlayback", "Dragger"}]
     1007 MOVE                             R74 R23
     1008 JUMPIFNOT                        R74 ; [+48]
     1009 MOVE                             R74 R11
     1010 JUMPIFNOT                        R74 ; [+46]
     1011 MOVE                             R74 R1
     1012 JUMPIFNOT                        R74 ; [+44]
     1013 GETUPVAL                         R74 1
     1014 GETTABLEKS                       R74 R74 K26 ["createElement"]
     1016 GETUPVAL                         R75 33
     1017 DUPTABLE                         R76 K84 [{"rigModel", "rigDescriptor", "selectedJointInstance", "onJointClicked", "applyTposeAdjustment", "updatePositions", "DEPRECATED_isPlayingAnimation", "overrideLabels", "onHoveredJointChanged", "mannequinHoveredJointName", "isMappingMode"}]
     1018 SETTABLEKS                       R11 R76 K35 ["rigModel"]
     1020 SETTABLEKS                       R1 R76 K36 ["rigDescriptor"]
     1022 SETTABLEKS                       R29 R76 K37 ["selectedJointInstance"]
     1024 JUMPIFNOTEQKS                    R3 K21 ["mapping"] ; [+3]
     1026 MOVE                             R77 R53
     1027 JUMP                             ; [+8]
     1028 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+3]
     1030 MOVE                             R77 R54
     1031 JUMP                             ; [+4]
     1032 JUMPIFNOT                        R6 ; [+2]
     1033 MOVE                             R77 R55
     1034 JUMP                             ; [+1]
     1035 LOADNIL                          R77
     1036 SETTABLEKS                       R77 R76 K38 ["onJointClicked"]
     1038 SETTABLEKS                       R7 R76 K39 ["applyTposeAdjustment"]
     1040 SETTABLEKS                       R40 R76 K40 ["updatePositions"]
     1042 SETTABLEKS                       R13 R76 K41 ["DEPRECATED_isPlayingAnimation"]
     1044 SETTABLEKS                       R9 R76 K80 ["overrideLabels"]
     1046 SETTABLEKS                       R36 R76 K81 ["onHoveredJointChanged"]
     1048 SETTABLEKS                       R37 R76 K82 ["mannequinHoveredJointName"]
     1050 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+2]
     1052 LOADB                            R77 0 +1
     1053 LOADB                            R77 1
     1054 SETTABLEKS                       R77 R76 K83 ["isMappingMode"]
     1056 CALL                             R74 2 1
     1057 SETTABLEKS                       R74 R73 K28 ["Adornments"]
     1059 MOVE                             R74 R23
     1060 JUMPIFNOT                        R74 ; [+24]
     1061 MOVE                             R74 R11
     1062 JUMPIFNOT                        R74 ; [+22]
     1063 MOVE                             R74 R1
     1064 JUMPIFNOT                        R74 ; [+20]
     1065 LOADB                            R74 0
     1066 LENGTH                           R75 R69
     1067 LOADN                            R76 0
     1068 JUMPIFNOTLT                      R76 R75 ; [+16]
     1070 GETUPVAL                         R74 1
     1071 GETTABLEKS                       R74 R74 K26 ["createElement"]
     1073 GETUPVAL                         R75 34
     1074 GETTABLEKS                       R75 R75 K29 ["Toolbar"]
     1076 DUPTABLE                         R76 K86 [{["InitialPosition"] = "Center", ["HorizontalItems"], ["DisplayOrder"]}]
     1077 SETTABLEKS                       R69 R76 K46 ["HorizontalItems"]
     1079 GETUPVAL                         R77 20
     1080 GETTABLEKS                       R77 R77 K87 ["DISPLAY_ORDER_TOOLBAR"]
     1082 SETTABLEKS                       R77 R76 K85 ["DisplayOrder"]
     1084 CALL                             R74 2 1
     1085 SETTABLEKS                       R74 R73 K29 ["Toolbar"]
     1087 GETUPVAL                         R74 1
     1088 GETTABLEKS                       R74 R74 K26 ["createElement"]
     1090 GETUPVAL                         R75 39
     1091 DUPTABLE                         R76 K90 [{"mannequin", "handMannequin"}]
     1092 MOVE                             R77 R23
     1093 JUMPIFNOT                        R77 ; [+93]
     1094 NOT                              R77 R8
     1095 JUMPIFNOT                        R77 ; [+91]
     1096 GETUPVAL                         R77 1
     1097 GETTABLEKS                       R77 R77 K26 ["createElement"]
     1099 GETUPVAL                         R78 36
     1100 DUPTABLE                         R79 K96 [{"model", "rigDescriptor", "selectedJoint", "armedRigLabel", "counterpartHoveredJointName", "onDotHoverEnter", "onDotHoverLeave", "showMannequinImage", "localization", "detectedHrd", "DEPRECATED_hasHumanoid", "hasModel", "onSelectHrd", "onCreateHrd", "onArmJoint", "onMapJoint", "onClear", "onClose", "onNavigateToHand"}]
     1101 SETTABLEKS                       R11 R79 K52 ["model"]
     1103 SETTABLEKS                       R1 R79 K36 ["rigDescriptor"]
     1105 SETTABLEKS                       R29 R79 K53 ["selectedJoint"]
     1107 SETTABLEKS                       R31 R79 K54 ["armedRigLabel"]
     1109 SETTABLEKS                       R35 R79 K91 ["counterpartHoveredJointName"]
     1111 SETTABLEKS                       R38 R79 K92 ["onDotHoverEnter"]
     1113 SETTABLEKS                       R39 R79 K93 ["onDotHoverLeave"]
     1115 GETUPVAL                         R81 7
     1116 CALL                             R81 0 1
     1117 JUMPIFNOT                        R81 ; [+8]
     1118 LOADB                            R80 1
     1119 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+10]
     1121 LOADB                            R80 1
     1122 JUMPIFEQKS                       R3 K6 ["tpose"] ; [+7]
     1124 MOVE                             R80 R6
     1125 JUMP                             ; [+4]
     1126 LOADB                            R80 1
     1127 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+2]
     1129 MOVE                             R80 R6
     1130 SETTABLEKS                       R80 R79 K59 ["showMannequinImage"]
     1132 GETTABLEKS                       R80 R0 K22 ["localization"]
     1134 SETTABLEKS                       R80 R79 K22 ["localization"]
     1136 JUMPIF                           R1 ; [+2]
     1137 MOVE                             R80 R18
     1138 JUMP                             ; [+1]
     1139 LOADNIL                          R80
     1140 SETTABLEKS                       R80 R79 K61 ["detectedHrd"]
     1142 JUMPIF                           R1 ; [+2]
     1143 MOVE                             R80 R20
     1144 JUMP                             ; [+1]
     1145 LOADB                            R80 0
     1146 SETTABLEKS                       R80 R79 K94 ["DEPRECATED_hasHumanoid"]
     1148 JUMPIF                           R1 ; [+5]
     1149 JUMPIFNOTEQKNIL                  R19 ; [+2]
     1151 LOADB                            R80 0 +1
     1152 LOADB                            R80 1
     1153 JUMP                             ; [+1]
     1154 LOADB                            R80 0
     1155 SETTABLEKS                       R80 R79 K63 ["hasModel"]
     1157 SETTABLEKS                       R67 R79 K65 ["onSelectHrd"]
     1159 SETTABLEKS                       R68 R79 K66 ["onCreateHrd"]
     1161 SETTABLEKS                       R63 R79 K55 ["onArmJoint"]
     1163 JUMPIF                           R6 ; [+5]
     1164 GETUPVAL                         R81 7
     1165 CALL                             R81 0 1
     1166 JUMPIFNOT                        R81 ; [+4]
     1167 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+3]
     1169 DUPCLOSURE                       R80 K97 [PROTO_99]
     1170 JUMP                             ; [+1]
     1171 MOVE                             R80 R51
     1172 SETTABLEKS                       R80 R79 K56 ["onMapJoint"]
     1174 SETTABLEKS                       R62 R79 K57 ["onClear"]
     1176 SETTABLEKS                       R28 R79 K58 ["onClose"]
     1178 GETUPVAL                         R81 12
     1179 CALL                             R81 0 1
     1180 JUMPIFNOT                        R81 ; [+2]
     1181 MOVE                             R80 R65
     1182 JUMP                             ; [+1]
     1183 LOADNIL                          R80
     1184 SETTABLEKS                       R80 R79 K95 ["onNavigateToHand"]
     1186 CALL                             R77 2 1
     1187 SETTABLEKS                       R77 R76 K88 ["mannequin"]
     1189 MOVE                             R77 R23
     1190 JUMPIFNOT                        R77 ; [+58]
     1191 MOVE                             R77 R8
     1192 JUMPIFNOT                        R77 ; [+56]
     1193 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+7]
     1195 GETUPVAL                         R77 7
     1196 CALL                             R77 0 1
     1197 JUMPIFNOT                        R77 ; [+51]
     1198 LOADB                            R77 0
     1199 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+49]
     1201 MOVE                             R77 R11
     1202 JUMPIFNOT                        R77 ; [+46]
     1203 MOVE                             R77 R1
     1204 JUMPIFNOT                        R77 ; [+44]
     1205 GETUPVAL                         R77 1
     1206 GETTABLEKS                       R77 R77 K26 ["createElement"]
     1208 GETUPVAL                         R78 40
     1209 DUPTABLE                         R79 K100 [{"model", "rigDescriptor", "descriptorKind", "localization", "selectedJoint", "armedRigLabel", "counterpartHoveredJointName", "onDotHoverEnter", "onDotHoverLeave", "onNavigateToBody", "onArmJoint", "onMapJoint", "onClear", "onClose"}]
     1210 SETTABLEKS                       R11 R79 K52 ["model"]
     1212 SETTABLEKS                       R1 R79 K36 ["rigDescriptor"]
     1214 SETTABLEKS                       R2 R79 K98 ["descriptorKind"]
     1216 GETTABLEKS                       R80 R0 K22 ["localization"]
     1218 SETTABLEKS                       R80 R79 K22 ["localization"]
     1220 SETTABLEKS                       R29 R79 K53 ["selectedJoint"]
     1222 SETTABLEKS                       R31 R79 K54 ["armedRigLabel"]
     1224 SETTABLEKS                       R35 R79 K91 ["counterpartHoveredJointName"]
     1226 SETTABLEKS                       R38 R79 K92 ["onDotHoverEnter"]
     1228 SETTABLEKS                       R39 R79 K93 ["onDotHoverLeave"]
     1230 SETTABLEKS                       R66 R79 K99 ["onNavigateToBody"]
     1232 SETTABLEKS                       R64 R79 K55 ["onArmJoint"]
     1234 GETUPVAL                         R81 7
     1235 CALL                             R81 0 1
     1236 JUMPIFNOT                        R81 ; [+4]
     1237 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+3]
     1239 DUPCLOSURE                       R80 K101 [PROTO_100]
     1240 JUMP                             ; [+1]
     1241 MOVE                             R80 R51
     1242 SETTABLEKS                       R80 R79 K56 ["onMapJoint"]
     1244 SETTABLEKS                       R62 R79 K57 ["onClear"]
     1246 SETTABLEKS                       R28 R79 K58 ["onClose"]
     1248 CALL                             R77 2 1
     1249 SETTABLEKS                       R77 R76 K89 ["handMannequin"]
     1251 CALL                             R74 2 1
     1252 SETTABLEKS                       R74 R73 K77 ["MannequinPortal"]
     1254 MOVE                             R74 R23
     1255 JUMPIFNOT                        R74 ; [+16]
     1256 MOVE                             R74 R11
     1257 JUMPIFNOT                        R74 ; [+14]
     1258 MOVE                             R74 R60
     1259 JUMPIFNOT                        R74 ; [+12]
     1260 GETUPVAL                         R74 1
     1261 GETTABLEKS                       R74 R74 K26 ["createElement"]
     1263 GETUPVAL                         R75 41
     1264 DUPTABLE                         R76 K104 [{"model", "animationId", "isPlaying"}]
     1265 SETTABLEKS                       R11 R76 K52 ["model"]
     1267 SETTABLEKS                       R59 R76 K102 ["animationId"]
     1269 SETTABLEKS                       R60 R76 K103 ["isPlaying"]
     1271 CALL                             R74 2 1
     1272 SETTABLEKS                       R74 R73 K78 ["PreviewPlayback"]
     1274 MOVE                             R74 R23
     1275 JUMPIFNOT                        R74 ; [+19]
     1276 JUMPIFEQKS                       R3 K6 ["tpose"] ; [+8]
     1278 JUMPIF                           R6 ; [+6]
     1279 GETUPVAL                         R74 7
     1280 CALL                             R74 0 1
     1281 JUMPIFNOT                        R74 ; [+13]
     1282 LOADB                            R74 0
     1283 JUMPIFNOTEQKS                    R3 K21 ["mapping"] ; [+11]
     1285 MOVE                             R74 R50
     1286 JUMPIFNOT                        R74 ; [+8]
     1287 NOT                              R74 R13
     1288 JUMPIFNOT                        R74 ; [+6]
     1289 GETUPVAL                         R74 1
     1290 GETTABLEKS                       R74 R74 K26 ["createElement"]
     1292 GETUPVAL                         R75 38
     1293 MOVE                             R76 R50
     1294 CALL                             R74 2 1
     1295 SETTABLEKS                       R74 R73 K33 ["Dragger"]
     1297 CALL                             R70 3 -1
     1298 CLOSEUPVALS                      R17
     1299 RETURN                           R70 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["AdaptiveAnimationTools"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["SymmetryUtils"]
       23 GETTABLEKS                       R4 R2 K10 ["TransformUtils"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K11 ["Src"]
       29 GETTABLEKS                       R6 R6 K12 ["Components"]
       31 GETTABLEKS                       R6 R6 K13 ["Adornments"]
       33 GETTABLEKS                       R6 R6 K14 ["JointAdornments"]
       35 CALL                             R5 1 1
       36 GETTABLEKS                       R5 R5 K14 ["JointAdornments"]
       38 GETIMPORT                        R6 K5 [require]
       40 GETTABLEKS                       R7 R0 K11 ["Src"]
       42 GETTABLEKS                       R7 R7 K12 ["Components"]
       44 GETTABLEKS                       R7 R7 K15 ["PreviewToolbar"]
       46 GETTABLEKS                       R7 R7 K16 ["PreviewPlayback"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K11 ["Src"]
       53 GETTABLEKS                       R8 R8 K12 ["Components"]
       55 GETTABLEKS                       R8 R8 K15 ["PreviewToolbar"]
       57 GETTABLEKS                       R8 R8 K17 ["usePreviewPlaybackItems"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K11 ["Src"]
       64 GETTABLEKS                       R9 R9 K12 ["Components"]
       66 GETTABLEKS                       R9 R9 K15 ["PreviewToolbar"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K11 ["Src"]
       73 GETTABLEKS                       R10 R10 K18 ["PreviewActions"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K11 ["Src"]
       80 GETTABLEKS                       R11 R11 K12 ["Components"]
       82 GETTABLEKS                       R11 R11 K19 ["ModeSwitcher"]
       84 CALL                             R10 1 1
       85 GETIMPORT                        R11 K5 [require]
       87 GETTABLEKS                       R12 R0 K6 ["Packages"]
       89 GETTABLEKS                       R12 R12 K20 ["ViewportToolingFramework"]
       91 CALL                             R11 1 1
       92 GETIMPORT                        R12 K5 [require]
       94 GETTABLEKS                       R13 R0 K11 ["Src"]
       96 GETTABLEKS                       R13 R13 K12 ["Components"]
       98 GETTABLEKS                       R13 R13 K21 ["MannequinSelector"]
      100 CALL                             R12 1 1
      101 GETIMPORT                        R13 K5 [require]
      103 GETTABLEKS                       R14 R0 K11 ["Src"]
      105 GETTABLEKS                       R14 R14 K12 ["Components"]
      107 GETTABLEKS                       R14 R14 K22 ["HandMannequinSelector"]
      109 CALL                             R13 1 1
      110 GETIMPORT                        R14 K5 [require]
      112 GETTABLEKS                       R15 R0 K11 ["Src"]
      114 GETTABLEKS                       R15 R15 K23 ["Utils"]
      116 GETTABLEKS                       R15 R15 K24 ["UndoUtils"]
      118 CALL                             R14 1 1
      119 GETIMPORT                        R15 K5 [require]
      121 GETTABLEKS                       R16 R0 K11 ["Src"]
      123 GETTABLEKS                       R16 R16 K25 ["TposeActions"]
      125 CALL                             R15 1 1
      126 GETIMPORT                        R16 K5 [require]
      128 GETTABLEKS                       R17 R0 K11 ["Src"]
      130 GETTABLEKS                       R17 R17 K12 ["Components"]
      132 GETTABLEKS                       R17 R17 K26 ["Hooks"]
      134 GETTABLEKS                       R17 R17 K27 ["useHRDDraggerProps"]
      136 CALL                             R16 1 1
      137 GETIMPORT                        R17 K5 [require]
      139 GETTABLEKS                       R18 R0 K6 ["Packages"]
      141 GETTABLEKS                       R18 R18 K28 ["DraggerFramework"]
      143 CALL                             R17 1 1
      144 GETTABLEKS                       R18 R17 K29 ["DraggerTools"]
      146 GETTABLEKS                       R18 R18 K30 ["DraggerToolComponent"]
      148 GETIMPORT                        R19 K5 [require]
      150 GETTABLEKS                       R20 R0 K11 ["Src"]
      152 GETTABLEKS                       R20 R20 K31 ["Types"]
      154 CALL                             R19 1 1
      155 GETIMPORT                        R20 K5 [require]
      157 GETTABLEKS                       R21 R0 K11 ["Src"]
      159 GETTABLEKS                       R21 R21 K32 ["Resources"]
      161 GETTABLEKS                       R21 R21 K33 ["Constants"]
      163 CALL                             R20 1 1
      164 GETIMPORT                        R21 K35 [game]
      166 LOADK                            R23 K36 ["CoreGui"]
      167 NAMECALL                         R21 R21 K37 ["GetService"]
      169 CALL                             R21 2 1
      170 GETIMPORT                        R22 K35 [game]
      172 LOADK                            R24 K38 ["Selection"]
      173 NAMECALL                         R22 R22 K37 ["GetService"]
      175 CALL                             R22 2 1
      176 GETIMPORT                        R23 K5 [require]
      178 GETTABLEKS                       R24 R0 K6 ["Packages"]
      180 GETTABLEKS                       R24 R24 K39 ["ReactRoblox"]
      182 CALL                             R23 1 1
      183 GETIMPORT                        R24 K5 [require]
      185 GETTABLEKS                       R25 R0 K6 ["Packages"]
      187 GETTABLEKS                       R25 R25 K40 ["StudioFoundation"]
      189 CALL                             R24 1 1
      190 GETIMPORT                        R25 K5 [require]
      192 GETTABLEKS                       R26 R0 K11 ["Src"]
      194 GETTABLEKS                       R26 R26 K12 ["Components"]
      196 GETTABLEKS                       R26 R26 K26 ["Hooks"]
      198 GETTABLEKS                       R26 R26 K41 ["useSelectedRigDescriptor"]
      200 CALL                             R25 1 1
      201 GETIMPORT                        R26 K5 [require]
      203 GETTABLEKS                       R27 R0 K11 ["Src"]
      205 GETTABLEKS                       R27 R27 K12 ["Components"]
      207 GETTABLEKS                       R27 R27 K26 ["Hooks"]
      209 GETTABLEKS                       R27 R27 K42 ["useClearPrevDescriptorTransforms"]
      211 CALL                             R26 1 1
      212 GETIMPORT                        R27 K5 [require]
      214 GETTABLEKS                       R28 R0 K11 ["Src"]
      216 GETTABLEKS                       R28 R28 K12 ["Components"]
      218 GETTABLEKS                       R28 R28 K26 ["Hooks"]
      220 GETTABLEKS                       R28 R28 K43 ["usePreviewAutoInitializeRig"]
      222 CALL                             R27 1 1
      223 GETIMPORT                        R28 K5 [require]
      225 GETTABLEKS                       R29 R0 K11 ["Src"]
      227 GETTABLEKS                       R29 R29 K12 ["Components"]
      229 GETTABLEKS                       R29 R29 K26 ["Hooks"]
      231 GETTABLEKS                       R29 R29 K44 ["useEnsureAnimator"]
      233 CALL                             R28 1 1
      234 GETIMPORT                        R29 K5 [require]
      236 GETTABLEKS                       R30 R0 K11 ["Src"]
      238 GETTABLEKS                       R30 R30 K12 ["Components"]
      240 GETTABLEKS                       R30 R30 K26 ["Hooks"]
      242 GETTABLEKS                       R30 R30 K45 ["usePluginLifecycleOnRigDescriptor"]
      244 CALL                             R29 1 1
      245 GETIMPORT                        R30 K5 [require]
      247 GETTABLEKS                       R31 R0 K11 ["Src"]
      249 GETTABLEKS                       R31 R31 K12 ["Components"]
      251 GETTABLEKS                       R31 R31 K26 ["Hooks"]
      253 GETTABLEKS                       R31 R31 K46 ["useRigModel"]
      255 CALL                             R30 1 1
      256 GETIMPORT                        R31 K5 [require]
      258 GETTABLEKS                       R32 R0 K11 ["Src"]
      260 GETTABLEKS                       R32 R32 K12 ["Components"]
      262 GETTABLEKS                       R32 R32 K26 ["Hooks"]
      264 GETTABLEKS                       R32 R32 K47 ["useSelectionContext"]
      266 CALL                             R31 1 1
      267 GETIMPORT                        R32 K5 [require]
      269 GETTABLEKS                       R33 R0 K11 ["Src"]
      271 GETTABLEKS                       R33 R33 K48 ["Flags"]
      273 GETTABLEKS                       R33 R33 K49 ["getFFlagAdaptiveAnimationHandRig"]
      275 CALL                             R32 1 1
      276 GETIMPORT                        R33 K5 [require]
      278 GETTABLEKS                       R34 R0 K11 ["Src"]
      280 GETTABLEKS                       R34 R34 K48 ["Flags"]
      282 GETTABLEKS                       R34 R34 K50 ["getFFlagAdaptiveAnimationHandRigQoL"]
      284 CALL                             R33 1 1
      285 GETIMPORT                        R34 K5 [require]
      287 GETTABLEKS                       R35 R0 K11 ["Src"]
      289 GETTABLEKS                       R35 R35 K48 ["Flags"]
      291 GETTABLEKS                       R35 R35 K51 ["getFFlagAdaptiveAnimationJointSize"]
      293 CALL                             R34 1 1
      294 GETIMPORT                        R35 K5 [require]
      296 GETTABLEKS                       R36 R0 K11 ["Src"]
      298 GETTABLEKS                       R36 R36 K12 ["Components"]
      300 GETTABLEKS                       R36 R36 K26 ["Hooks"]
      302 GETTABLEKS                       R36 R36 K52 ["useShowJointVolumes"]
      304 CALL                             R35 1 1
      305 GETIMPORT                        R36 K5 [require]
      307 GETTABLEKS                       R37 R0 K11 ["Src"]
      309 GETTABLEKS                       R37 R37 K53 ["SizeActions"]
      311 CALL                             R36 1 1
      312 GETIMPORT                        R37 K5 [require]
      314 GETTABLEKS                       R38 R0 K11 ["Src"]
      316 GETTABLEKS                       R38 R38 K48 ["Flags"]
      318 GETTABLEKS                       R38 R38 K54 ["getFFlagAdaptiveAnimationPreviewResetFix"]
      320 CALL                             R37 1 1
      321 GETIMPORT                        R38 K5 [require]
      323 GETTABLEKS                       R39 R0 K11 ["Src"]
      325 GETTABLEKS                       R39 R39 K48 ["Flags"]
      327 GETTABLEKS                       R39 R39 K55 ["getFFlagAdaptiveAnimationCrossDescriptorMapping"]
      329 CALL                             R38 1 1
      330 GETIMPORT                        R39 K5 [require]
      332 GETTABLEKS                       R40 R0 K11 ["Src"]
      334 GETTABLEKS                       R40 R40 K23 ["Utils"]
      336 GETTABLEKS                       R40 R40 K56 ["DigitsRigUtils"]
      338 CALL                             R39 1 1
      339 GETIMPORT                        R40 K5 [require]
      341 GETTABLEKS                       R41 R0 K11 ["Src"]
      343 GETTABLEKS                       R41 R41 K57 ["PluginMode"]
      345 CALL                             R40 1 1
      346 DUPCLOSURE                       R41 K58 [PROTO_0]
      347 CAPTURE                          VAL R2
      348 CAPTURE                          VAL R33
      349 CAPTURE                          VAL R39
      350 DUPCLOSURE                       R42 K59 [PROTO_1]
      351 DUPCLOSURE                       R43 K60 [PROTO_2]
      352 DUPCLOSURE                       R44 K61 [PROTO_3]
      353 DUPCLOSURE                       R45 K62 [PROTO_4]
      354 CAPTURE                          VAL R2
      355 DUPCLOSURE                       R46 K63 [PROTO_5]
      356 DUPCLOSURE                       R47 K64 [PROTO_7]
      357 DUPCLOSURE                       R48 K65 [PROTO_8]
      358 CAPTURE                          VAL R2
      359 DUPCLOSURE                       R49 K66 [PROTO_9]
      360 CAPTURE                          VAL R46
      361 CAPTURE                          VAL R2
      362 DUPCLOSURE                       R50 K67 [PROTO_10]
      363 CAPTURE                          VAL R1
      364 CAPTURE                          VAL R23
      365 CAPTURE                          VAL R20
      366 CAPTURE                          VAL R24
      367 CAPTURE                          VAL R21
      368 DUPCLOSURE                       R51 K68 [PROTO_101]
      369 CAPTURE                          VAL R25
      370 CAPTURE                          VAL R1
      371 CAPTURE                          VAL R40
      372 CAPTURE                          VAL R34
      373 CAPTURE                          VAL R2
      374 CAPTURE                          VAL R30
      375 CAPTURE                          VAL R28
      376 CAPTURE                          VAL R33
      377 CAPTURE                          VAL R26
      378 CAPTURE                          VAL R27
      379 CAPTURE                          VAL R29
      380 CAPTURE                          VAL R31
      381 CAPTURE                          VAL R32
      382 CAPTURE                          VAL R35
      383 CAPTURE                          VAL R22
      384 CAPTURE                          VAL R4
      385 CAPTURE                          VAL R39
      386 CAPTURE                          VAL R3
      387 CAPTURE                          VAL R46
      388 CAPTURE                          VAL R16
      389 CAPTURE                          VAL R20
      390 CAPTURE                          VAL R41
      391 CAPTURE                          VAL R44
      392 CAPTURE                          VAL R45
      393 CAPTURE                          VAL R14
      394 CAPTURE                          VAL R48
      395 CAPTURE                          VAL R38
      396 CAPTURE                          VAL R15
      397 CAPTURE                          VAL R9
      398 CAPTURE                          VAL R37
      399 CAPTURE                          VAL R7
      400 CAPTURE                          VAL R49
      401 CAPTURE                          VAL R36
      402 CAPTURE                          VAL R5
      403 CAPTURE                          VAL R11
      404 CAPTURE                          VAL R10
      405 CAPTURE                          VAL R12
      406 CAPTURE                          VAL R8
      407 CAPTURE                          VAL R18
      408 CAPTURE                          VAL R50
      409 CAPTURE                          VAL R13
      410 CAPTURE                          VAL R6
      411 DUPTABLE                         R52 K71 [{"AdaptiveAnimationRoot", "_test"}]
      412 SETTABLEKS                       R51 R52 K69 ["AdaptiveAnimationRoot"]
      414 DUPTABLE                         R53 K78 [{"findLabelForJoint", "computeDeprecatedCounterpartName", "clearConflictingMappings", "clearJointFromOtherDescriptors", "findExistingHandDescription", "ensureHandDescription"}]
      415 SETTABLEKS                       R42 R53 K72 ["findLabelForJoint"]
      417 SETTABLEKS                       R43 R53 K73 ["computeDeprecatedCounterpartName"]
      419 SETTABLEKS                       R44 R53 K74 ["clearConflictingMappings"]
      421 SETTABLEKS                       R45 R53 K75 ["clearJointFromOtherDescriptors"]
      423 SETTABLEKS                       R46 R53 K76 ["findExistingHandDescription"]
      425 SETTABLEKS                       R49 R53 K77 ["ensureHandDescription"]
      427 SETTABLEKS                       R53 R52 K70 ["_test"]
      429 RETURN                           R52 1
