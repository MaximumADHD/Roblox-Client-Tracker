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
        1 GETTABLEKS                       R0 R0 K0 ["pluginLoaderContext"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETTABLEKS                       R1 R0 K1 ["mainButton"]
        6 JUMPIF                           R1 ; [+1]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R1 R0 K1 ["mainButton"]
       10 GETUPVAL                         R3 1
       11 NAMECALL                         R1 R1 K2 ["SetActive"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K8 [{[1] = "Standalone", ["PluginId"] = "AdaptiveAnimationSupport", ["Category"] = "Actions", ["ItemId"] = "Toggle"}]
        2 NAMECALL                         R0 R0 K9 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+28]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 JUMPIF                           R0 ; [+23]
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["pluginLoaderContext"]
       10 JUMPIFNOT                        R0 ; [+16]
       11 GETTABLEKS                       R1 R0 K2 ["actionTriggeredSignals"]
       13 JUMPIFNOT                        R1 ; [+13]
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K3 ["Plugin"]
       17 LOADK                            R3 K4 ["Actions"]
       18 NAMECALL                         R1 R1 K5 ["GetPluginComponent"]
       20 CALL                             R1 2 1
       21 GETIMPORT                        R2 K8 [task.spawn]
       23 NEWCLOSURE                       R3 P0
       24 CAPTURE                          VAL R1
       25 CALL                             R2 1 0
       26 RETURN                           R0 0
       27 GETUPVAL                         R1 3
       28 LOADB                            R2 1
       29 CALL                             R1 1 0
       30 RETURN                           R0 0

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
        1 GETTABLEKS                       R0 R0 K0 ["pluginLoaderContext"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R2 R0 K1 ["actionTriggeredSignals"]
        7 JUMPIFNOT                        R2 ; [+8]
        8 GETTABLEKS                       R3 R0 K1 ["actionTriggeredSignals"]
       10 GETTABLEN                        R2 R3 1
       11 JUMPIFNOT                        R2 ; [+4]
       12 GETTABLEKS                       R2 R0 K1 ["actionTriggeredSignals"]
       14 GETTABLEN                        R1 R2 1
       15 JUMP                             ; [+2]
       16 GETTABLEKS                       R1 R0 K2 ["mainButtonClickedSignal"]
       18 JUMPIF                           R1 ; [+1]
       19 RETURN                           R0 0
       20 NEWCLOSURE                       R4 P0
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U5
       26 NAMECALL                         R2 R1 K3 ["Connect"]
       28 CALL                             R2 2 1
       29 NEWCLOSURE                       R3 P1
       30 CAPTURE                          VAL R2
       31 RETURN                           R3 1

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
       64 GETUPVAL                         R3 3
       65 CALL                             R3 0 1
       66 JUMPIFNOT                        R3 ; [+74]
       67 GETUPVAL                         R4 1
       68 JUMPIFNOT                        R0 ; [+1]
       69 JUMPIF                           R4 ; [+2]
       70 LOADB                            R3 0
       71 JUMP                             ; [+58]
       72 JUMPIFNOTEQ                      R0 R4 ; [+3]
       74 LOADB                            R3 1
       75 JUMP                             ; [+54]
       76 DUPCLOSURE                       R5 K4 [PROTO_6]
       77 LOADK                            R9 K5 ["HumanoidRigDescription"]
       78 NAMECALL                         R7 R0 K6 ["IsA"]
       80 CALL                             R7 2 1
       81 JUMPIFNOT                        R7 ; [+2]
       82 MOVE                             R6 R0
       83 JUMP                             ; [+16]
       84 LOADK                            R9 K7 ["DigitsRigDescription"]
       85 NAMECALL                         R7 R0 K6 ["IsA"]
       87 CALL                             R7 2 1
       88 JUMPIFNOT                        R7 ; [+10]
       89 GETTABLEKS                       R7 R0 K8 ["Parent"]
       91 JUMPIFNOT                        R7 ; [+7]
       92 LOADK                            R10 K5 ["HumanoidRigDescription"]
       93 NAMECALL                         R8 R7 K6 ["IsA"]
       95 CALL                             R8 2 1
       96 JUMPIFNOT                        R8 ; [+2]
       97 MOVE                             R6 R7
       98 JUMP                             ; [+1]
       99 LOADNIL                          R6
      100 LOADK                            R10 K5 ["HumanoidRigDescription"]
      101 NAMECALL                         R8 R4 K6 ["IsA"]
      103 CALL                             R8 2 1
      104 JUMPIFNOT                        R8 ; [+2]
      105 MOVE                             R7 R4
      106 JUMP                             ; [+16]
      107 LOADK                            R10 K7 ["DigitsRigDescription"]
      108 NAMECALL                         R8 R4 K6 ["IsA"]
      110 CALL                             R8 2 1
      111 JUMPIFNOT                        R8 ; [+10]
      112 GETTABLEKS                       R8 R4 K8 ["Parent"]
      114 JUMPIFNOT                        R8 ; [+7]
      115 LOADK                            R11 K5 ["HumanoidRigDescription"]
      116 NAMECALL                         R9 R8 K6 ["IsA"]
      118 CALL                             R9 2 1
      119 JUMPIFNOT                        R9 ; [+2]
      120 MOVE                             R7 R8
      121 JUMP                             ; [+1]
      122 LOADNIL                          R7
      123 LOADB                            R3 0
      124 JUMPIFEQKNIL                     R6 ; [+5]
      126 JUMPIFEQ                         R6 R7 ; [+2]
      128 LOADB                            R3 0 +1
      129 LOADB                            R3 1
      130 JUMPIFNOT                        R3 ; [+10]
      131 GETUPVAL                         R3 9
      132 GETTABLEKS                       R3 R3 K9 ["get"]
      134 CALL                             R3 0 1
      135 JUMPIFEQKS                       R3 K10 ["tpose"] ; [+8]
      137 GETUPVAL                         R3 10
      138 LOADK                            R4 K11 ["mapping"]
      139 CALL                             R3 1 0
      140 JUMP                             ; [+3]
      141 GETUPVAL                         R3 10
      142 LOADK                            R4 K11 ["mapping"]
      143 CALL                             R3 1 0
      144 GETUPVAL                         R3 11
      145 NEWTABLE                         R4 0 0
      147 SETTABLEKS                       R4 R3 K0 ["current"]
      149 RETURN                           R0 0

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
       19 NOT                              R1 R2
       20 JUMPIFNOT                        R1 ; [+19]
       21 GETUPVAL                         R2 7
       22 GETTABLEKS                       R2 R2 K0 ["clearTransforms"]
       24 MOVE                             R3 R0
       25 GETUPVAL                         R4 3
       26 CALL                             R2 2 0
       27 GETUPVAL                         R2 4
       28 LOADN                            R4 0
       29 NAMECALL                         R2 R2 K1 ["StepAnimations"]
       31 CALL                             R2 2 0
       32 GETUPVAL                         R2 8
       33 GETUPVAL                         R4 9
       34 NAMECALL                         R4 R4 K3 ["getValue"]
       36 CALL                             R4 1 1
       37 ADDK                             R3 R4 K2 [1]
       38 CALL                             R2 1 0
       39 RETURN                           R0 0
       40 GETTABLEKS                       R2 R0 K4 ["Changed"]
       42 NEWCLOSURE                       R4 P0
       43 CAPTURE                          UPVAL U10
       44 CAPTURE                          UPVAL U11
       45 CAPTURE                          UPVAL U12
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          UPVAL U4
       49 CAPTURE                          UPVAL U8
       50 CAPTURE                          UPVAL U9
       51 NAMECALL                         R2 R2 K5 ["Connect"]
       53 CALL                             R2 2 1
       54 GETUPVAL                         R3 12
       55 MOVE                             R4 R0
       56 GETUPVAL                         R5 3
       57 CALL                             R3 2 0
       58 GETUPVAL                         R3 4
       59 JUMPIFNOT                        R3 ; [+5]
       60 GETUPVAL                         R3 4
       61 LOADN                            R5 0
       62 NAMECALL                         R3 R3 K1 ["StepAnimations"]
       64 CALL                             R3 2 0
       65 GETUPVAL                         R3 8
       66 GETUPVAL                         R5 9
       67 NAMECALL                         R5 R5 K3 ["getValue"]
       69 CALL                             R5 1 1
       70 ADDK                             R4 R5 K2 [1]
       71 CALL                             R3 1 0
       72 NEWCLOSURE                       R3 P1
       73 CAPTURE                          VAL R2
       74 CAPTURE                          UPVAL U0
       75 CAPTURE                          UPVAL U7
       76 CAPTURE                          VAL R0
       77 CAPTURE                          UPVAL U3
       78 CAPTURE                          UPVAL U4
       79 CAPTURE                          UPVAL U8
       80 CAPTURE                          UPVAL U9
       81 RETURN                           R3 1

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
        7 GETUPVAL                         R2 2
        8 GETUPVAL                         R3 3
        9 MOVE                             R4 R3
       10 LOADNIL                          R5
       11 LOADNIL                          R6
       12 FORGPREP                         R4
       13 MOVE                             R11 R8
       14 NAMECALL                         R9 R2 K0 ["GetJoint"]
       16 CALL                             R9 2 1
       17 JUMPIFNOTEQ                      R9 R0 ; [+3]
       19 MOVE                             R1 R8
       20 JUMP                             ; [+3]
       21 FORGLOOP                         R4 2 ; [-9]
       23 LOADNIL                          R1
       24 JUMPIFNOT                        R1 ; [+4]
       25 GETUPVAL                         R1 4
       26 MOVE                             R2 R0
       27 CALL                             R1 1 0
       28 RETURN                           R0 0
       29 GETUPVAL                         R1 5
       30 MOVE                             R2 R0
       31 CALL                             R1 1 1
       32 JUMPIFNOT                        R1 ; [+1]
       33 RETURN                           R0 0
       34 GETUPVAL                         R1 4
       35 MOVE                             R2 R0
       36 CALL                             R1 1 0
       37 RETURN                           R0 0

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
        0 JUMPIFNOT                        R0 ; [+30]
        1 GETUPVAL                         R1 0
        2 JUMPIFNOT                        R1 ; [+28]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+26]
        5 GETUPVAL                         R1 2
        6 JUMPIF                           R1 ; [+24]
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
       25 GETUPVAL                         R3 9
       26 NAMECALL                         R3 R3 K5 ["getValue"]
       28 CALL                             R3 1 1
       29 ADDK                             R2 R3 K4 [1]
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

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

PROTO_63:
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

PROTO_64:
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

PROTO_65:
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

PROTO_66:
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

PROTO_67:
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

PROTO_68:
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

PROTO_69:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_70:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_69]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_71:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["left"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_72:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["right"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_73:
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

PROTO_74:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["resetSize"]
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_75:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_76:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_75]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_77:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 FASTCALL2                        TABLE_INSERT R0 R5 ; [+5]
        8 MOVE                             R7 R0
        9 MOVE                             R8 R5
       10 GETIMPORT                        R6 K2 [table.insert]
       12 CALL                             R6 2 0
       13 FORGLOOP                         R1 2 ; [-8]
       15 DUPTABLE                         R3 K5 [{["Type"] = "Separator"}]
       16 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       18 MOVE                             R2 R0
       19 GETIMPORT                        R1 K2 [table.insert]
       21 CALL                             R1 2 0
       22 DUPTABLE                         R3 K12 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["Selected"], ["OnClick"]}]
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K13 ["localization"]
       26 LOADK                            R6 K14 ["Mode"]
       27 LOADK                            R7 K15 ["Mapping"]
       28 NAMECALL                         R4 R4 K16 ["getText"]
       30 CALL                             R4 3 1
       31 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
       33 GETUPVAL                         R4 1
       34 GETTABLEKS                       R4 R4 K13 ["localization"]
       36 LOADK                            R6 K14 ["Mode"]
       37 LOADK                            R7 K17 ["MappingTooltip"]
       38 NAMECALL                         R4 R4 K16 ["getText"]
       40 CALL                             R4 3 1
       41 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
       43 GETUPVAL                         R4 2
       44 GETTABLEKS                       R4 R4 K18 ["MAPPING"]
       46 SETTABLEKS                       R4 R3 K9 ["Icon"]
       48 GETUPVAL                         R5 3
       49 JUMPIFEQKS                       R5 K19 ["mapping"] ; [+2]
       51 LOADB                            R4 0 +1
       52 LOADB                            R4 1
       53 SETTABLEKS                       R4 R3 K10 ["Selected"]
       55 NEWCLOSURE                       R4 P0
       56 CAPTURE                          UPVAL U3
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          UPVAL U5
       59 SETTABLEKS                       R4 R3 K11 ["OnClick"]
       61 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       63 MOVE                             R2 R0
       64 GETIMPORT                        R1 K2 [table.insert]
       66 CALL                             R1 2 0
       67 DUPTABLE                         R3 K12 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["Selected"], ["OnClick"]}]
       68 GETUPVAL                         R4 1
       69 GETTABLEKS                       R4 R4 K13 ["localization"]
       71 LOADK                            R6 K14 ["Mode"]
       72 LOADK                            R7 K20 ["TPose"]
       73 NAMECALL                         R4 R4 K16 ["getText"]
       75 CALL                             R4 3 1
       76 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
       78 GETUPVAL                         R4 1
       79 GETTABLEKS                       R4 R4 K13 ["localization"]
       81 LOADK                            R6 K14 ["Mode"]
       82 LOADK                            R7 K21 ["TPoseTooltip"]
       83 NAMECALL                         R4 R4 K16 ["getText"]
       85 CALL                             R4 3 1
       86 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
       88 GETUPVAL                         R4 2
       89 GETTABLEKS                       R4 R4 K22 ["TPOSE"]
       91 SETTABLEKS                       R4 R3 K9 ["Icon"]
       93 GETUPVAL                         R5 3
       94 JUMPIFEQKS                       R5 K23 ["tpose"] ; [+2]
       96 LOADB                            R4 0 +1
       97 LOADB                            R4 1
       98 SETTABLEKS                       R4 R3 K10 ["Selected"]
      100 NEWCLOSURE                       R4 P1
      101 CAPTURE                          UPVAL U3
      102 CAPTURE                          UPVAL U4
      103 CAPTURE                          UPVAL U5
      104 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      106 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      108 MOVE                             R2 R0
      109 GETIMPORT                        R1 K2 [table.insert]
      111 CALL                             R1 2 0
      112 GETUPVAL                         R1 6
      113 CALL                             R1 0 1
      114 JUMPIFNOT                        R1 ; [+47]
      115 GETUPVAL                         R1 7
      116 JUMPIF                           R1 ; [+45]
      117 DUPTABLE                         R3 K12 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["Selected"], ["OnClick"]}]
      118 GETUPVAL                         R4 1
      119 GETTABLEKS                       R4 R4 K13 ["localization"]
      121 LOADK                            R6 K14 ["Mode"]
      122 LOADK                            R7 K24 ["Size"]
      123 NAMECALL                         R4 R4 K16 ["getText"]
      125 CALL                             R4 3 1
      126 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      128 GETUPVAL                         R4 1
      129 GETTABLEKS                       R4 R4 K13 ["localization"]
      131 LOADK                            R6 K14 ["Mode"]
      132 LOADK                            R7 K25 ["SizeTooltip"]
      133 NAMECALL                         R4 R4 K16 ["getText"]
      135 CALL                             R4 3 1
      136 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
      138 GETUPVAL                         R4 2
      139 GETTABLEKS                       R4 R4 K26 ["SIZE"]
      141 SETTABLEKS                       R4 R3 K9 ["Icon"]
      143 GETUPVAL                         R5 3
      144 JUMPIFEQKS                       R5 K27 ["size"] ; [+2]
      146 LOADB                            R4 0 +1
      147 LOADB                            R4 1
      148 SETTABLEKS                       R4 R3 K10 ["Selected"]
      150 NEWCLOSURE                       R4 P2
      151 CAPTURE                          UPVAL U3
      152 CAPTURE                          UPVAL U4
      153 CAPTURE                          UPVAL U5
      154 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      156 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      158 MOVE                             R2 R0
      159 GETIMPORT                        R1 K2 [table.insert]
      161 CALL                             R1 2 0
      162 DUPTABLE                         R3 K5 [{["Type"] = "Separator"}]
      163 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      165 MOVE                             R2 R0
      166 GETIMPORT                        R1 K2 [table.insert]
      168 CALL                             R1 2 0
      169 GETUPVAL                         R1 3
      170 JUMPIFNOTEQKS                    R1 K19 ["mapping"] ; [+85]
      172 DUPTABLE                         R3 K28 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      173 GETUPVAL                         R4 1
      174 GETTABLEKS                       R4 R4 K13 ["localization"]
      176 LOADK                            R6 K29 ["Toolbar"]
      177 LOADK                            R7 K30 ["Automap"]
      178 NAMECALL                         R4 R4 K16 ["getText"]
      180 CALL                             R4 3 1
      181 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      183 GETUPVAL                         R4 1
      184 GETTABLEKS                       R4 R4 K13 ["localization"]
      186 LOADK                            R6 K29 ["Toolbar"]
      187 LOADK                            R7 K31 ["AutomapTooltip"]
      188 NAMECALL                         R4 R4 K16 ["getText"]
      190 CALL                             R4 3 1
      191 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
      193 GETUPVAL                         R4 2
      194 GETTABLEKS                       R4 R4 K32 ["MAGIC"]
      196 SETTABLEKS                       R4 R3 K9 ["Icon"]
      198 NEWCLOSURE                       R4 P3
      199 CAPTURE                          UPVAL U8
      200 CAPTURE                          UPVAL U7
      201 CAPTURE                          UPVAL U9
      202 CAPTURE                          UPVAL U10
      203 CAPTURE                          UPVAL U11
      204 CAPTURE                          UPVAL U12
      205 CAPTURE                          UPVAL U13
      206 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      208 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      210 MOVE                             R2 R0
      211 GETIMPORT                        R1 K2 [table.insert]
      213 CALL                             R1 2 0
      214 DUPTABLE                         R3 K28 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      215 GETUPVAL                         R4 1
      216 GETTABLEKS                       R4 R4 K13 ["localization"]
      218 LOADK                            R6 K29 ["Toolbar"]
      219 LOADK                            R7 K33 ["ClearMappings"]
      220 NAMECALL                         R4 R4 K16 ["getText"]
      222 CALL                             R4 3 1
      223 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      225 GETUPVAL                         R4 1
      226 GETTABLEKS                       R4 R4 K13 ["localization"]
      228 LOADK                            R6 K29 ["Toolbar"]
      229 LOADK                            R7 K34 ["ClearMappingsTooltip"]
      230 NAMECALL                         R4 R4 K16 ["getText"]
      232 CALL                             R4 3 1
      233 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
      235 GETUPVAL                         R4 2
      236 GETTABLEKS                       R4 R4 K35 ["RESET"]
      238 SETTABLEKS                       R4 R3 K9 ["Icon"]
      240 NEWCLOSURE                       R4 P4
      241 CAPTURE                          UPVAL U8
      242 CAPTURE                          UPVAL U7
      243 CAPTURE                          UPVAL U10
      244 CAPTURE                          UPVAL U9
      245 CAPTURE                          UPVAL U11
      246 CAPTURE                          UPVAL U12
      247 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      249 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      251 MOVE                             R2 R0
      252 GETIMPORT                        R1 K2 [table.insert]
      254 CALL                             R1 2 0
      255 RETURN                           R0 1
      256 GETUPVAL                         R1 3
      257 JUMPIFNOTEQKS                    R1 K23 ["tpose"] ; [+184]
      259 DUPTABLE                         R3 K28 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      260 GETUPVAL                         R4 1
      261 GETTABLEKS                       R4 R4 K13 ["localization"]
      263 LOADK                            R6 K29 ["Toolbar"]
      264 LOADK                            R7 K36 ["EnforceTpose"]
      265 NAMECALL                         R4 R4 K16 ["getText"]
      267 CALL                             R4 3 1
      268 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      270 GETUPVAL                         R4 1
      271 GETTABLEKS                       R4 R4 K13 ["localization"]
      273 LOADK                            R6 K29 ["Toolbar"]
      274 LOADK                            R7 K37 ["EnforceTposeTooltip"]
      275 NAMECALL                         R4 R4 K16 ["getText"]
      277 CALL                             R4 3 1
      278 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
      280 GETUPVAL                         R4 2
      281 GETTABLEKS                       R4 R4 K32 ["MAGIC"]
      283 SETTABLEKS                       R4 R3 K9 ["Icon"]
      285 NEWCLOSURE                       R4 P5
      286 CAPTURE                          UPVAL U8
      287 CAPTURE                          UPVAL U9
      288 CAPTURE                          UPVAL U7
      289 CAPTURE                          UPVAL U12
      290 CAPTURE                          UPVAL U10
      291 CAPTURE                          UPVAL U11
      292 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      294 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      296 MOVE                             R2 R0
      297 GETIMPORT                        R1 K2 [table.insert]
      299 CALL                             R1 2 0
      300 DUPTABLE                         R3 K28 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      301 GETUPVAL                         R4 1
      302 GETTABLEKS                       R4 R4 K13 ["localization"]
      304 LOADK                            R6 K29 ["Toolbar"]
      305 LOADK                            R7 K38 ["ResetTpose"]
      306 NAMECALL                         R4 R4 K16 ["getText"]
      308 CALL                             R4 3 1
      309 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      311 GETUPVAL                         R4 1
      312 GETTABLEKS                       R4 R4 K13 ["localization"]
      314 LOADK                            R6 K29 ["Toolbar"]
      315 LOADK                            R7 K39 ["ResetTPoseTooltip"]
      316 NAMECALL                         R4 R4 K16 ["getText"]
      318 CALL                             R4 3 1
      319 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
      321 GETUPVAL                         R4 2
      322 GETTABLEKS                       R4 R4 K35 ["RESET"]
      324 SETTABLEKS                       R4 R3 K9 ["Icon"]
      326 NEWCLOSURE                       R4 P6
      327 CAPTURE                          UPVAL U8
      328 CAPTURE                          UPVAL U9
      329 CAPTURE                          UPVAL U7
      330 CAPTURE                          UPVAL U12
      331 CAPTURE                          UPVAL U14
      332 CAPTURE                          UPVAL U11
      333 CAPTURE                          UPVAL U10
      334 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      336 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      338 MOVE                             R2 R0
      339 GETIMPORT                        R1 K2 [table.insert]
      341 CALL                             R1 2 0
      342 DUPTABLE                         R3 K5 [{["Type"] = "Separator"}]
      343 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      345 MOVE                             R2 R0
      346 GETIMPORT                        R1 K2 [table.insert]
      348 CALL                             R1 2 0
      349 DUPTABLE                         R3 K40 [{["Type"] = "Button", ["Tooltip"], ["Selected"], ["Icon"], ["OnClick"]}]
      350 GETUPVAL                         R5 15
      351 JUMPIFNOT                        R5 ; [+9]
      352 GETUPVAL                         R4 1
      353 GETTABLEKS                       R4 R4 K13 ["localization"]
      355 LOADK                            R6 K29 ["Toolbar"]
      356 LOADK                            R7 K41 ["SymmetryOn"]
      357 NAMECALL                         R4 R4 K16 ["getText"]
      359 CALL                             R4 3 1
      360 JUMPIF                           R4 ; [+8]
      361 GETUPVAL                         R4 1
      362 GETTABLEKS                       R4 R4 K13 ["localization"]
      364 LOADK                            R6 K29 ["Toolbar"]
      365 LOADK                            R7 K42 ["SymmetryOff"]
      366 NAMECALL                         R4 R4 K16 ["getText"]
      368 CALL                             R4 3 1
      369 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      371 GETUPVAL                         R4 15
      372 SETTABLEKS                       R4 R3 K10 ["Selected"]
      374 GETUPVAL                         R4 2
      375 GETTABLEKS                       R4 R4 K43 ["SYMMETRY"]
      377 SETTABLEKS                       R4 R3 K9 ["Icon"]
      379 NEWCLOSURE                       R4 P7
      380 CAPTURE                          UPVAL U16
      381 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      383 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      385 MOVE                             R2 R0
      386 GETIMPORT                        R1 K2 [table.insert]
      388 CALL                             R1 2 0
      389 DUPTABLE                         R3 K44 [{["Type"] = "Button", ["Tooltip"], ["Icon"], ["OnClick"]}]
      390 GETUPVAL                         R4 1
      391 GETTABLEKS                       R4 R4 K13 ["localization"]
      393 LOADK                            R6 K7 ["Tooltip"]
      394 LOADK                            R7 K45 ["MirrorLtoR"]
      395 NAMECALL                         R4 R4 K16 ["getText"]
      397 CALL                             R4 3 1
      398 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      400 GETUPVAL                         R4 2
      401 GETTABLEKS                       R4 R4 K46 ["MIRROR_TO_RIGHT"]
      403 SETTABLEKS                       R4 R3 K9 ["Icon"]
      405 NEWCLOSURE                       R4 P8
      406 CAPTURE                          UPVAL U17
      407 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      409 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      411 MOVE                             R2 R0
      412 GETIMPORT                        R1 K2 [table.insert]
      414 CALL                             R1 2 0
      415 DUPTABLE                         R3 K44 [{["Type"] = "Button", ["Tooltip"], ["Icon"], ["OnClick"]}]
      416 GETUPVAL                         R4 1
      417 GETTABLEKS                       R4 R4 K13 ["localization"]
      419 LOADK                            R6 K7 ["Tooltip"]
      420 LOADK                            R7 K47 ["MirrorRtoL"]
      421 NAMECALL                         R4 R4 K16 ["getText"]
      423 CALL                             R4 3 1
      424 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      426 GETUPVAL                         R4 2
      427 GETTABLEKS                       R4 R4 K48 ["MIRROR_TO_LEFT"]
      429 SETTABLEKS                       R4 R3 K9 ["Icon"]
      431 NEWCLOSURE                       R4 P9
      432 CAPTURE                          UPVAL U17
      433 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      435 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      437 MOVE                             R2 R0
      438 GETIMPORT                        R1 K2 [table.insert]
      440 CALL                             R1 2 0
      441 RETURN                           R0 1
      442 GETUPVAL                         R1 18
      443 JUMPIFNOT                        R1 ; [+122]
      444 DUPTABLE                         R3 K28 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      445 GETUPVAL                         R4 1
      446 GETTABLEKS                       R4 R4 K13 ["localization"]
      448 LOADK                            R6 K29 ["Toolbar"]
      449 LOADK                            R7 K49 ["AutoSize"]
      450 NAMECALL                         R4 R4 K16 ["getText"]
      452 CALL                             R4 3 1
      453 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      455 GETUPVAL                         R4 1
      456 GETTABLEKS                       R4 R4 K13 ["localization"]
      458 LOADK                            R6 K29 ["Toolbar"]
      459 LOADK                            R7 K50 ["AutoSizeTooltip"]
      460 NAMECALL                         R4 R4 K16 ["getText"]
      462 CALL                             R4 3 1
      463 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
      465 GETUPVAL                         R4 2
      466 GETTABLEKS                       R4 R4 K32 ["MAGIC"]
      468 SETTABLEKS                       R4 R3 K9 ["Icon"]
      470 NEWCLOSURE                       R4 P10
      471 CAPTURE                          UPVAL U8
      472 CAPTURE                          UPVAL U9
      473 CAPTURE                          UPVAL U19
      474 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      476 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      478 MOVE                             R2 R0
      479 GETIMPORT                        R1 K2 [table.insert]
      481 CALL                             R1 2 0
      482 DUPTABLE                         R3 K28 [{["Type"] = "Button", ["Tooltip"], ["TooltipDescription"], ["Icon"], ["OnClick"]}]
      483 GETUPVAL                         R4 1
      484 GETTABLEKS                       R4 R4 K13 ["localization"]
      486 LOADK                            R6 K29 ["Toolbar"]
      487 LOADK                            R7 K51 ["ResetSize"]
      488 NAMECALL                         R4 R4 K16 ["getText"]
      490 CALL                             R4 3 1
      491 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      493 GETUPVAL                         R4 1
      494 GETTABLEKS                       R4 R4 K13 ["localization"]
      496 LOADK                            R6 K29 ["Toolbar"]
      497 LOADK                            R7 K52 ["ResetSizeTooltip"]
      498 NAMECALL                         R4 R4 K16 ["getText"]
      500 CALL                             R4 3 1
      501 SETTABLEKS                       R4 R3 K8 ["TooltipDescription"]
      503 GETUPVAL                         R4 2
      504 GETTABLEKS                       R4 R4 K35 ["RESET"]
      506 SETTABLEKS                       R4 R3 K9 ["Icon"]
      508 NEWCLOSURE                       R4 P11
      509 CAPTURE                          UPVAL U9
      510 CAPTURE                          UPVAL U19
      511 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      513 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      515 MOVE                             R2 R0
      516 GETIMPORT                        R1 K2 [table.insert]
      518 CALL                             R1 2 0
      519 DUPTABLE                         R3 K5 [{["Type"] = "Separator"}]
      520 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      522 MOVE                             R2 R0
      523 GETIMPORT                        R1 K2 [table.insert]
      525 CALL                             R1 2 0
      526 DUPTABLE                         R3 K40 [{["Type"] = "Button", ["Tooltip"], ["Selected"], ["Icon"], ["OnClick"]}]
      527 GETUPVAL                         R5 15
      528 JUMPIFNOT                        R5 ; [+9]
      529 GETUPVAL                         R4 1
      530 GETTABLEKS                       R4 R4 K13 ["localization"]
      532 LOADK                            R6 K29 ["Toolbar"]
      533 LOADK                            R7 K41 ["SymmetryOn"]
      534 NAMECALL                         R4 R4 K16 ["getText"]
      536 CALL                             R4 3 1
      537 JUMPIF                           R4 ; [+8]
      538 GETUPVAL                         R4 1
      539 GETTABLEKS                       R4 R4 K13 ["localization"]
      541 LOADK                            R6 K29 ["Toolbar"]
      542 LOADK                            R7 K42 ["SymmetryOff"]
      543 NAMECALL                         R4 R4 K16 ["getText"]
      545 CALL                             R4 3 1
      546 SETTABLEKS                       R4 R3 K7 ["Tooltip"]
      548 GETUPVAL                         R4 15
      549 SETTABLEKS                       R4 R3 K10 ["Selected"]
      551 GETUPVAL                         R4 2
      552 GETTABLEKS                       R4 R4 K43 ["SYMMETRY"]
      554 SETTABLEKS                       R4 R3 K9 ["Icon"]
      556 NEWCLOSURE                       R4 P12
      557 CAPTURE                          UPVAL U16
      558 SETTABLEKS                       R4 R3 K11 ["OnClick"]
      560 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      562 MOVE                             R2 R0
      563 GETIMPORT                        R1 K2 [table.insert]
      565 CALL                             R1 2 0
      566 RETURN                           R0 1

PROTO_78:
        0 RETURN                           R0 0

PROTO_79:
        0 RETURN                           R0 0

PROTO_80:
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
      113 CALL                             R18 0 2
      114 GETUPVAL                         R20 1
      115 GETTABLEKS                       R20 R20 K0 ["useState"]
      117 LOADB                            R21 0
      118 CALL                             R20 1 2
      119 GETUPVAL                         R22 12
      120 JUMPIFNOT                        R8 ; [+2]
      121 LOADNIL                          R23
      122 JUMP                             ; [+1]
      123 MOVE                             R23 R1
      124 AND                              R24 R6 R20
      125 CALL                             R22 2 0
      126 GETUPVAL                         R22 1
      127 GETTABLEKS                       R22 R22 K16 ["useRef"]
      129 MOVE                             R23 R20
      130 CALL                             R22 1 1
      131 SETTABLEKS                       R20 R22 K17 ["current"]
      133 GETUPVAL                         R23 1
      134 GETTABLEKS                       R23 R23 K16 ["useRef"]
      136 MOVE                             R24 R18
      137 CALL                             R23 1 1
      138 SETTABLEKS                       R18 R23 K17 ["current"]
      140 GETUPVAL                         R24 1
      141 GETTABLEKS                       R24 R24 K16 ["useRef"]
      143 MOVE                             R25 R1
      144 CALL                             R24 1 1
      145 SETTABLEKS                       R1 R24 K17 ["current"]
      147 GETUPVAL                         R25 1
      148 GETTABLEKS                       R25 R25 K2 ["useEffect"]
      150 NEWCLOSURE                       R26 P2
      151 CAPTURE                          VAL R0
      152 CAPTURE                          VAL R20
      153 NEWTABLE                         R27 0 2
      155 MOVE                             R28 R20
      156 GETTABLEKS                       R29 R0 K18 ["pluginLoaderContext"]
      158 SETLIST                          R27 R28 2 [1]
      160 CALL                             R25 2 0
      161 GETUPVAL                         R25 1
      162 GETTABLEKS                       R25 R25 K2 ["useEffect"]
      164 NEWCLOSURE                       R26 P3
      165 CAPTURE                          VAL R1
      166 CAPTURE                          VAL R22
      167 CAPTURE                          VAL R0
      168 CAPTURE                          VAL R21
      169 NEWTABLE                         R27 0 3
      171 MOVE                             R28 R1
      172 GETTABLEKS                       R29 R0 K18 ["pluginLoaderContext"]
      174 GETTABLEKS                       R30 R0 K15 ["Plugin"]
      176 SETLIST                          R27 R28 3 [1]
      178 CALL                             R25 2 0
      179 GETUPVAL                         R25 1
      180 GETTABLEKS                       R25 R25 K2 ["useEffect"]
      182 NEWCLOSURE                       R26 P4
      183 CAPTURE                          VAL R0
      184 CAPTURE                          UPVAL U7
      185 CAPTURE                          VAL R23
      186 CAPTURE                          VAL R24
      187 CAPTURE                          UPVAL U13
      188 CAPTURE                          VAL R21
      189 NEWTABLE                         R27 0 1
      191 GETTABLEKS                       R28 R0 K18 ["pluginLoaderContext"]
      193 SETLIST                          R27 R28 1 [1]
      195 CALL                             R25 2 0
      196 GETUPVAL                         R25 1
      197 GETTABLEKS                       R25 R25 K3 ["useCallback"]
      199 NEWCLOSURE                       R26 P5
      200 CAPTURE                          VAL R1
      201 CAPTURE                          VAL R11
      202 CAPTURE                          UPVAL U4
      203 CAPTURE                          VAL R12
      204 NEWTABLE                         R27 0 3
      206 MOVE                             R28 R1
      207 MOVE                             R29 R11
      208 MOVE                             R30 R12
      209 SETLIST                          R27 R28 3 [1]
      211 CALL                             R25 2 1
      212 GETUPVAL                         R26 1
      213 GETTABLEKS                       R26 R26 K3 ["useCallback"]
      215 NEWCLOSURE                       R27 P6
      216 CAPTURE                          VAL R7
      217 CAPTURE                          VAL R25
      218 CAPTURE                          VAL R5
      219 CAPTURE                          VAL R1
      220 CAPTURE                          UPVAL U13
      221 CAPTURE                          UPVAL U7
      222 CAPTURE                          VAL R0
      223 CAPTURE                          VAL R21
      224 NEWTABLE                         R28 0 5
      226 MOVE                             R29 R25
      227 MOVE                             R30 R1
      228 MOVE                             R31 R7
      229 GETTABLEKS                       R32 R0 K18 ["pluginLoaderContext"]
      231 GETTABLEKS                       R33 R0 K15 ["Plugin"]
      233 SETLIST                          R28 R29 5 [1]
      235 CALL                             R26 2 1
      236 GETUPVAL                         R27 1
      237 GETTABLEKS                       R27 R27 K0 ["useState"]
      239 LOADNIL                          R28
      240 CALL                             R27 1 2
      241 GETUPVAL                         R29 1
      242 GETTABLEKS                       R29 R29 K0 ["useState"]
      244 LOADNIL                          R30
      245 CALL                             R29 1 2
      246 GETUPVAL                         R31 1
      247 GETTABLEKS                       R31 R31 K0 ["useState"]
      249 LOADB                            R32 1
      250 CALL                             R31 1 2
      251 GETUPVAL                         R33 1
      252 GETTABLEKS                       R33 R33 K0 ["useState"]
      254 LOADNIL                          R34
      255 CALL                             R33 1 2
      256 GETUPVAL                         R35 1
      257 GETTABLEKS                       R35 R35 K0 ["useState"]
      259 LOADNIL                          R36
      260 CALL                             R35 1 2
      261 GETUPVAL                         R37 1
      262 GETTABLEKS                       R37 R37 K3 ["useCallback"]
      264 NEWCLOSURE                       R38 P7
      265 CAPTURE                          VAL R36
      266 NEWTABLE                         R39 0 0
      268 CALL                             R37 2 1
      269 GETUPVAL                         R38 1
      270 GETTABLEKS                       R38 R38 K19 ["useBinding"]
      272 LOADN                            R39 0
      273 CALL                             R38 1 2
      274 GETUPVAL                         R40 1
      275 GETTABLEKS                       R40 R40 K16 ["useRef"]
      277 LOADB                            R41 0
      278 CALL                             R40 1 1
      279 GETUPVAL                         R41 1
      280 GETTABLEKS                       R41 R41 K16 ["useRef"]
      282 NEWTABLE                         R42 0 0
      284 CALL                             R41 1 1
      285 GETUPVAL                         R42 1
      286 GETTABLEKS                       R42 R42 K16 ["useRef"]
      288 LOADNIL                          R43
      289 CALL                             R42 1 1
      290 GETUPVAL                         R43 1
      291 GETTABLEKS                       R43 R43 K16 ["useRef"]
      293 LOADNIL                          R44
      294 CALL                             R43 1 1
      295 GETUPVAL                         R44 1
      296 GETTABLEKS                       R44 R44 K16 ["useRef"]
      298 LOADNIL                          R45
      299 CALL                             R44 1 1
      300 GETUPVAL                         R45 1
      301 GETTABLEKS                       R45 R45 K16 ["useRef"]
      303 LOADNIL                          R46
      304 CALL                             R45 1 1
      305 GETUPVAL                         R46 1
      306 GETTABLEKS                       R46 R46 K2 ["useEffect"]
      308 NEWCLOSURE                       R47 P8
      309 CAPTURE                          VAL R13
      310 CAPTURE                          VAL R39
      311 CAPTURE                          VAL R38
      312 NEWTABLE                         R48 0 1
      314 MOVE                             R49 R13
      315 SETLIST                          R48 R49 1 [1]
      317 CALL                             R46 2 0
      318 GETUPVAL                         R46 1
      319 GETTABLEKS                       R46 R46 K2 ["useEffect"]
      321 NEWCLOSURE                       R47 P9
      322 CAPTURE                          UPVAL U7
      323 CAPTURE                          VAL R27
      324 CAPTURE                          UPVAL U13
      325 CAPTURE                          UPVAL U4
      326 NEWTABLE                         R48 0 1
      328 MOVE                             R49 R27
      329 SETLIST                          R48 R49 1 [1]
      331 CALL                             R46 2 0
      332 GETUPVAL                         R46 14
      333 GETTABLEKS                       R46 R46 K20 ["isIdentityTransform"]
      335 GETUPVAL                         R47 1
      336 GETTABLEKS                       R47 R47 K3 ["useCallback"]
      338 NEWCLOSURE                       R48 P10
      339 CAPTURE                          VAL R40
      340 CAPTURE                          VAL R42
      341 CAPTURE                          VAL R41
      342 CAPTURE                          UPVAL U14
      343 CAPTURE                          VAL R8
      344 CAPTURE                          UPVAL U15
      345 CAPTURE                          VAL R1
      346 CAPTURE                          UPVAL U4
      347 CAPTURE                          VAL R31
      348 CAPTURE                          VAL R46
      349 CAPTURE                          UPVAL U16
      350 CAPTURE                          UPVAL U7
      351 CAPTURE                          UPVAL U17
      352 NEWTABLE                         R49 0 2
      354 MOVE                             R50 R1
      355 MOVE                             R51 R31
      356 SETLIST                          R49 R50 2 [1]
      358 CALL                             R47 2 1
      359 GETUPVAL                         R48 18
      360 MOVE                             R49 R27
      361 MOVE                             R50 R1
      362 MOVE                             R51 R31
      363 MOVE                             R52 R47
      364 GETUPVAL                         R54 7
      365 CALL                             R54 0 1
      366 JUMPIFNOT                        R54 ; [+4]
      367 NEWCLOSURE                       R53 P11
      368 CAPTURE                          VAL R28
      369 CAPTURE                          VAL R30
      370 JUMP                             ; [+1]
      371 LOADNIL                          R53
      372 GETUPVAL                         R55 7
      373 CALL                             R55 0 1
      374 JUMPIFNOT                        R55 ; [+2]
      375 MOVE                             R54 R11
      376 JUMP                             ; [+1]
      377 LOADNIL                          R54
      378 GETUPVAL                         R56 7
      379 CALL                             R56 0 1
      380 JUMPIFNOT                        R56 ; [+5]
      381 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+2]
      383 LOADB                            R55 0 +1
      384 LOADB                            R55 1
      385 JUMP                             ; [+1]
      386 LOADNIL                          R55
      387 MOVE                             R56 R6
      388 JUMPIFNOT                        R56 ; [+1]
      389 NOT                              R56 R8
      390 CALL                             R48 8 1
      391 GETUPVAL                         R49 1
      392 GETTABLEKS                       R49 R49 K2 ["useEffect"]
      394 NEWCLOSURE                       R50 P12
      395 CAPTURE                          VAL R44
      396 CAPTURE                          VAL R1
      397 CAPTURE                          VAL R45
      398 CAPTURE                          UPVAL U7
      399 CAPTURE                          VAL R8
      400 CAPTURE                          UPVAL U15
      401 CAPTURE                          UPVAL U4
      402 CAPTURE                          VAL R28
      403 CAPTURE                          VAL R30
      404 CAPTURE                          UPVAL U2
      405 CAPTURE                          VAL R5
      406 CAPTURE                          VAL R41
      407 NEWTABLE                         R51 0 1
      409 MOVE                             R52 R1
      410 SETLIST                          R51 R52 1 [1]
      412 CALL                             R49 2 0
      413 GETUPVAL                         R49 1
      414 GETTABLEKS                       R49 R49 K2 ["useEffect"]
      416 NEWCLOSURE                       R50 P13
      417 CAPTURE                          UPVAL U7
      418 CAPTURE                          REF R17
      419 CAPTURE                          VAL R1
      420 CAPTURE                          VAL R11
      421 CAPTURE                          VAL R12
      422 CAPTURE                          VAL R8
      423 CAPTURE                          VAL R7
      424 CAPTURE                          UPVAL U4
      425 CAPTURE                          VAL R39
      426 CAPTURE                          VAL R38
      427 CAPTURE                          UPVAL U19
      428 CAPTURE                          VAL R40
      429 CAPTURE                          UPVAL U20
      430 NEWTABLE                         R51 0 8
      432 MOVE                             R52 R3
      433 MOVE                             R53 R17
      434 MOVE                             R54 R1
      435 MOVE                             R55 R11
      436 MOVE                             R56 R12
      437 MOVE                             R57 R15
      438 MOVE                             R58 R8
      439 MOVE                             R59 R7
      440 SETLIST                          R51 R52 8 [1]
      442 CALL                             R49 2 0
      443 GETUPVAL                         R49 1
      444 GETTABLEKS                       R49 R49 K2 ["useEffect"]
      446 NEWCLOSURE                       R50 P14
      447 CAPTURE                          UPVAL U7
      448 CAPTURE                          REF R17
      449 CAPTURE                          VAL R11
      450 CAPTURE                          VAL R7
      451 CAPTURE                          UPVAL U15
      452 CAPTURE                          UPVAL U19
      453 CAPTURE                          VAL R40
      454 CAPTURE                          VAL R12
      455 CAPTURE                          VAL R39
      456 CAPTURE                          VAL R38
      457 CAPTURE                          VAL R1
      458 CAPTURE                          VAL R8
      459 CAPTURE                          VAL R3
      460 CAPTURE                          UPVAL U4
      461 GETUPVAL                         R52 7
      462 CALL                             R52 0 1
      463 JUMPIFNOT                        R52 ; [+12]
      464 NEWTABLE                         R51 0 7
      466 MOVE                             R52 R3
      467 MOVE                             R53 R17
      468 MOVE                             R54 R1
      469 MOVE                             R55 R2
      470 MOVE                             R56 R11
      471 MOVE                             R57 R12
      472 MOVE                             R58 R15
      473 SETLIST                          R51 R52 7 [1]
      475 JUMP                             ; [+9]
      476 NEWTABLE                         R51 0 5
      478 MOVE                             R52 R3
      479 MOVE                             R53 R1
      480 MOVE                             R54 R2
      481 MOVE                             R55 R11
      482 MOVE                             R56 R12
      483 SETLIST                          R51 R52 5 [1]
      485 CALL                             R49 2 0
      486 GETUPVAL                         R49 1
      487 GETTABLEKS                       R49 R49 K2 ["useEffect"]
      489 NEWCLOSURE                       R50 P15
      490 CAPTURE                          VAL R41
      491 NEWTABLE                         R51 0 3
      493 MOVE                             R52 R27
      494 MOVE                             R53 R31
      495 MOVE                             R54 R3
      496 SETLIST                          R51 R52 3 [1]
      498 CALL                             R49 2 0
      499 GETUPVAL                         R49 1
      500 GETTABLEKS                       R49 R49 K3 ["useCallback"]
      502 NEWCLOSURE                       R50 P16
      503 CAPTURE                          UPVAL U21
      504 CAPTURE                          VAL R1
      505 CAPTURE                          VAL R10
      506 CAPTURE                          UPVAL U22
      507 CAPTURE                          UPVAL U23
      508 CAPTURE                          VAL R28
      509 CAPTURE                          VAL R30
      510 NEWTABLE                         R51 0 2
      512 MOVE                             R52 R1
      513 MOVE                             R53 R10
      514 SETLIST                          R51 R52 2 [1]
      516 CALL                             R49 2 1
      517 GETUPVAL                         R50 1
      518 GETTABLEKS                       R50 R50 K3 ["useCallback"]
      520 NEWCLOSURE                       R51 P17
      521 CAPTURE                          UPVAL U7
      522 CAPTURE                          VAL R8
      523 CAPTURE                          UPVAL U24
      524 CAPTURE                          VAL R1
      525 CAPTURE                          VAL R45
      526 CAPTURE                          UPVAL U13
      527 CAPTURE                          UPVAL U4
      528 NEWTABLE                         R52 0 2
      530 MOVE                             R53 R1
      531 MOVE                             R54 R8
      532 SETLIST                          R52 R53 2 [1]
      534 CALL                             R50 2 1
      535 GETUPVAL                         R51 1
      536 GETTABLEKS                       R51 R51 K3 ["useCallback"]
      538 NEWCLOSURE                       R52 P18
      539 CAPTURE                          VAL R29
      540 CAPTURE                          VAL R49
      541 CAPTURE                          VAL R1
      542 CAPTURE                          VAL R10
      543 CAPTURE                          VAL R28
      544 CAPTURE                          VAL R50
      545 NEWTABLE                         R53 0 5
      547 MOVE                             R54 R29
      548 MOVE                             R55 R49
      549 MOVE                             R56 R1
      550 MOVE                             R57 R10
      551 MOVE                             R58 R50
      552 SETLIST                          R53 R54 5 [1]
      554 CALL                             R51 2 1
      555 GETUPVAL                         R52 1
      556 GETTABLEKS                       R52 R52 K3 ["useCallback"]
      558 NEWCLOSURE                       R53 P19
      559 CAPTURE                          VAL R1
      560 CAPTURE                          VAL R10
      561 CAPTURE                          VAL R28
      562 CAPTURE                          VAL R50
      563 NEWTABLE                         R54 0 3
      565 MOVE                             R55 R1
      566 MOVE                             R56 R10
      567 MOVE                             R57 R50
      568 SETLIST                          R54 R55 3 [1]
      570 CALL                             R52 2 1
      571 GETUPVAL                         R53 1
      572 GETTABLEKS                       R53 R53 K3 ["useCallback"]
      574 NEWCLOSURE                       R54 P20
      575 CAPTURE                          VAL R1
      576 CAPTURE                          VAL R10
      577 CAPTURE                          VAL R28
      578 NEWTABLE                         R55 0 2
      580 MOVE                             R56 R1
      581 MOVE                             R57 R10
      582 SETLIST                          R55 R56 2 [1]
      584 CALL                             R53 2 1
      585 GETUPVAL                         R54 1
      586 GETTABLEKS                       R54 R54 K3 ["useCallback"]
      588 NEWCLOSURE                       R55 P21
      589 CAPTURE                          VAL R8
      590 CAPTURE                          UPVAL U25
      591 CAPTURE                          VAL R1
      592 CAPTURE                          VAL R11
      593 CAPTURE                          VAL R12
      594 NEWTABLE                         R56 0 4
      596 MOVE                             R57 R8
      597 MOVE                             R58 R1
      598 MOVE                             R59 R11
      599 MOVE                             R60 R12
      600 SETLIST                          R56 R57 4 [1]
      602 CALL                             R54 2 1
      603 GETUPVAL                         R55 1
      604 GETTABLEKS                       R55 R55 K3 ["useCallback"]
      606 NEWCLOSURE                       R56 P22
      607 CAPTURE                          VAL R11
      608 CAPTURE                          VAL R1
      609 CAPTURE                          VAL R8
      610 CAPTURE                          UPVAL U7
      611 CAPTURE                          VAL R16
      612 CAPTURE                          UPVAL U26
      613 CAPTURE                          VAL R12
      614 CAPTURE                          VAL R3
      615 CAPTURE                          VAL R39
      616 CAPTURE                          VAL R38
      617 NEWTABLE                         R57 0 5
      619 MOVE                             R58 R11
      620 MOVE                             R59 R1
      621 MOVE                             R60 R12
      622 MOVE                             R61 R3
      623 MOVE                             R62 R8
      624 SETLIST                          R57 R58 5 [1]
      626 CALL                             R55 2 1
      627 GETUPVAL                         R56 27
      628 MOVE                             R57 R55
      629 GETTABLEKS                       R58 R0 K22 ["localization"]
      631 MOVE                             R59 R11
      632 CALL                             R56 3 4
      633 GETUPVAL                         R60 1
      634 GETTABLEKS                       R60 R60 K2 ["useEffect"]
      636 NEWCLOSURE                       R61 P23
      637 CAPTURE                          VAL R43
      638 CAPTURE                          VAL R59
      639 NEWTABLE                         R62 0 1
      641 MOVE                             R63 R59
      642 SETLIST                          R62 R63 1 [1]
      644 CALL                             R60 2 0
      645 GETUPVAL                         R60 1
      646 GETTABLEKS                       R60 R60 K2 ["useEffect"]
      648 NEWCLOSURE                       R61 P24
      649 CAPTURE                          VAL R14
      650 CAPTURE                          VAL R58
      651 NEWTABLE                         R62 0 1
      653 MOVE                             R63 R58
      654 SETLIST                          R62 R63 1 [1]
      656 CALL                             R60 2 0
      657 GETUPVAL                         R60 1
      658 GETTABLEKS                       R60 R60 K3 ["useCallback"]
      660 NEWCLOSURE                       R61 P25
      661 CAPTURE                          VAL R28
      662 CAPTURE                          VAL R30
      663 NEWTABLE                         R62 0 0
      665 CALL                             R60 2 1
      666 GETUPVAL                         R61 1
      667 GETTABLEKS                       R61 R61 K3 ["useCallback"]
      669 NEWCLOSURE                       R62 P26
      670 CAPTURE                          VAL R29
      671 CAPTURE                          VAL R30
      672 CAPTURE                          VAL R1
      673 CAPTURE                          VAL R28
      674 NEWTABLE                         R63 0 2
      676 MOVE                             R64 R29
      677 MOVE                             R65 R1
      678 SETLIST                          R63 R64 2 [1]
      680 CALL                             R61 2 1
      681 GETUPVAL                         R62 1
      682 GETTABLEKS                       R62 R62 K3 ["useCallback"]
      684 NEWCLOSURE                       R63 P27
      685 CAPTURE                          VAL R29
      686 CAPTURE                          VAL R30
      687 CAPTURE                          VAL R1
      688 CAPTURE                          VAL R28
      689 NEWTABLE                         R64 0 2
      691 MOVE                             R65 R29
      692 MOVE                             R66 R1
      693 SETLIST                          R64 R65 2 [1]
      695 CALL                             R62 2 1
      696 GETUPVAL                         R63 1
      697 GETTABLEKS                       R63 R63 K3 ["useCallback"]
      699 NEWCLOSURE                       R64 P28
      700 CAPTURE                          VAL R1
      701 CAPTURE                          UPVAL U28
      702 NEWTABLE                         R65 0 1
      704 MOVE                             R66 R1
      705 SETLIST                          R65 R66 1 [1]
      707 CALL                             R63 2 1
      708 GETUPVAL                         R64 1
      709 GETTABLEKS                       R64 R64 K3 ["useCallback"]
      711 NEWCLOSURE                       R65 P29
      712 CAPTURE                          VAL R1
      713 NEWTABLE                         R66 0 1
      715 MOVE                             R67 R1
      716 SETLIST                          R66 R67 1 [1]
      718 CALL                             R64 2 1
      719 GETUPVAL                         R65 1
      720 GETTABLEKS                       R65 R65 K3 ["useCallback"]
      722 NEWCLOSURE                       R66 P30
      723 CAPTURE                          VAL R18
      724 NEWTABLE                         R67 0 1
      726 MOVE                             R68 R18
      727 SETLIST                          R67 R68 1 [1]
      729 CALL                             R65 2 1
      730 GETUPVAL                         R66 1
      731 GETTABLEKS                       R66 R66 K3 ["useCallback"]
      733 NEWCLOSURE                       R67 P31
      734 CAPTURE                          VAL R19
      735 CAPTURE                          UPVAL U23
      736 NEWTABLE                         R68 0 1
      738 MOVE                             R69 R19
      739 SETLIST                          R68 R69 1 [1]
      741 CALL                             R66 2 1
      742 GETUPVAL                         R67 1
      743 GETTABLEKS                       R67 R67 K23 ["useMemo"]
      745 NEWCLOSURE                       R68 P32
      746 CAPTURE                          VAL R56
      747 CAPTURE                          VAL R0
      748 CAPTURE                          UPVAL U19
      749 CAPTURE                          VAL R3
      750 CAPTURE                          VAL R43
      751 CAPTURE                          VAL R5
      752 CAPTURE                          UPVAL U3
      753 CAPTURE                          VAL R8
      754 CAPTURE                          VAL R11
      755 CAPTURE                          VAL R1
      756 CAPTURE                          UPVAL U4
      757 CAPTURE                          UPVAL U23
      758 CAPTURE                          UPVAL U7
      759 CAPTURE                          UPVAL U28
      760 CAPTURE                          UPVAL U15
      761 CAPTURE                          VAL R31
      762 CAPTURE                          VAL R32
      763 CAPTURE                          VAL R54
      764 CAPTURE                          VAL R6
      765 CAPTURE                          UPVAL U29
      766 NEWTABLE                         R69 0 5
      768 MOVE                             R70 R3
      769 JUMPIFNOT                        R31 ; [+2]
      770 LOADK                            R71 K24 ["y"]
      771 JUMP                             ; [+1]
      772 LOADK                            R71 K25 ["n"]
      773 MOVE                             R72 R1
      774 MOVE                             R73 R56
      775 MOVE                             R74 R11
      776 SETLIST                          R69 R70 5 [1]
      778 CALL                             R67 2 1
      779 GETUPVAL                         R68 1
      780 GETTABLEKS                       R68 R68 K26 ["createElement"]
      782 GETUPVAL                         R69 1
      783 GETTABLEKS                       R69 R69 K27 ["Fragment"]
      785 LOADNIL                          R70
      786 DUPTABLE                         R71 K33 [{"Adornments", "Toolbar", "MannequinPortal", "PreviewPlayback", "Dragger"}]
      787 MOVE                             R72 R20
      788 JUMPIFNOT                        R72 ; [+46]
      789 MOVE                             R72 R11
      790 JUMPIFNOT                        R72 ; [+44]
      791 MOVE                             R72 R1
      792 JUMPIFNOT                        R72 ; [+42]
      793 GETUPVAL                         R72 1
      794 GETTABLEKS                       R72 R72 K26 ["createElement"]
      796 GETUPVAL                         R73 30
      797 DUPTABLE                         R74 K44 [{"rigModel", "rigDescriptor", "selectedJointInstance", "onJointClicked", "applyTposeAdjustment", "updatePositions", "overrideLabels", "onHoveredJointChanged", "mannequinHoveredJointName", "isMappingMode"}]
      798 SETTABLEKS                       R11 R74 K34 ["rigModel"]
      800 SETTABLEKS                       R1 R74 K35 ["rigDescriptor"]
      802 SETTABLEKS                       R27 R74 K36 ["selectedJointInstance"]
      804 JUMPIFNOTEQKS                    R3 K21 ["mapping"] ; [+3]
      806 MOVE                             R75 R51
      807 JUMP                             ; [+8]
      808 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+3]
      810 MOVE                             R75 R52
      811 JUMP                             ; [+4]
      812 JUMPIFNOT                        R6 ; [+2]
      813 MOVE                             R75 R53
      814 JUMP                             ; [+1]
      815 LOADNIL                          R75
      816 SETTABLEKS                       R75 R74 K37 ["onJointClicked"]
      818 SETTABLEKS                       R7 R74 K38 ["applyTposeAdjustment"]
      820 SETTABLEKS                       R38 R74 K39 ["updatePositions"]
      822 SETTABLEKS                       R9 R74 K40 ["overrideLabels"]
      824 SETTABLEKS                       R34 R74 K41 ["onHoveredJointChanged"]
      826 SETTABLEKS                       R35 R74 K42 ["mannequinHoveredJointName"]
      828 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+2]
      830 LOADB                            R75 0 +1
      831 LOADB                            R75 1
      832 SETTABLEKS                       R75 R74 K43 ["isMappingMode"]
      834 CALL                             R72 2 1
      835 SETTABLEKS                       R72 R71 K28 ["Adornments"]
      837 MOVE                             R72 R20
      838 JUMPIFNOT                        R72 ; [+24]
      839 MOVE                             R72 R11
      840 JUMPIFNOT                        R72 ; [+22]
      841 MOVE                             R72 R1
      842 JUMPIFNOT                        R72 ; [+20]
      843 LOADB                            R72 0
      844 LENGTH                           R73 R67
      845 LOADN                            R74 0
      846 JUMPIFNOTLT                      R74 R73 ; [+16]
      848 GETUPVAL                         R72 1
      849 GETTABLEKS                       R72 R72 K26 ["createElement"]
      851 GETUPVAL                         R73 31
      852 GETTABLEKS                       R73 R73 K29 ["Toolbar"]
      854 DUPTABLE                         R74 K49 [{["InitialPosition"] = "Center", ["HorizontalItems"], ["DisplayOrder"]}]
      855 SETTABLEKS                       R67 R74 K47 ["HorizontalItems"]
      857 GETUPVAL                         R75 19
      858 GETTABLEKS                       R75 R75 K50 ["DISPLAY_ORDER_TOOLBAR"]
      860 SETTABLEKS                       R75 R74 K48 ["DisplayOrder"]
      862 CALL                             R72 2 1
      863 SETTABLEKS                       R72 R71 K29 ["Toolbar"]
      865 GETUPVAL                         R72 1
      866 GETTABLEKS                       R72 R72 K26 ["createElement"]
      868 GETUPVAL                         R73 32
      869 DUPTABLE                         R74 K53 [{"mannequin", "handMannequin"}]
      870 MOVE                             R75 R20
      871 JUMPIFNOT                        R75 ; [+81]
      872 NOT                              R75 R8
      873 JUMPIFNOT                        R75 ; [+79]
      874 GETUPVAL                         R75 1
      875 GETTABLEKS                       R75 R75 K26 ["createElement"]
      877 GETUPVAL                         R76 33
      878 DUPTABLE                         R77 K70 [{"model", "rigDescriptor", "selectedJoint", "armedRigLabel", "counterpartHoveredJointName", "onDotHoverEnter", "onDotHoverLeave", "showMannequinImage", "localization", "detectedHrd", "hasModel", "onSelectHrd", "onCreateHrd", "onArmJoint", "onMapJoint", "onClear", "onClose", "onNavigateToHand"}]
      879 SETTABLEKS                       R11 R77 K54 ["model"]
      881 SETTABLEKS                       R1 R77 K35 ["rigDescriptor"]
      883 SETTABLEKS                       R27 R77 K55 ["selectedJoint"]
      885 SETTABLEKS                       R29 R77 K56 ["armedRigLabel"]
      887 SETTABLEKS                       R33 R77 K57 ["counterpartHoveredJointName"]
      889 SETTABLEKS                       R36 R77 K58 ["onDotHoverEnter"]
      891 SETTABLEKS                       R37 R77 K59 ["onDotHoverLeave"]
      893 GETUPVAL                         R79 7
      894 CALL                             R79 0 1
      895 JUMPIFNOT                        R79 ; [+8]
      896 LOADB                            R78 1
      897 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+10]
      899 LOADB                            R78 1
      900 JUMPIFEQKS                       R3 K6 ["tpose"] ; [+7]
      902 MOVE                             R78 R6
      903 JUMP                             ; [+4]
      904 LOADB                            R78 1
      905 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+2]
      907 MOVE                             R78 R6
      908 SETTABLEKS                       R78 R77 K60 ["showMannequinImage"]
      910 GETTABLEKS                       R78 R0 K22 ["localization"]
      912 SETTABLEKS                       R78 R77 K22 ["localization"]
      914 JUMPIF                           R1 ; [+2]
      915 MOVE                             R78 R18
      916 JUMP                             ; [+1]
      917 LOADNIL                          R78
      918 SETTABLEKS                       R78 R77 K61 ["detectedHrd"]
      920 JUMPIF                           R1 ; [+5]
      921 JUMPIFNOTEQKNIL                  R19 ; [+2]
      923 LOADB                            R78 0 +1
      924 LOADB                            R78 1
      925 JUMP                             ; [+1]
      926 LOADB                            R78 0
      927 SETTABLEKS                       R78 R77 K62 ["hasModel"]
      929 SETTABLEKS                       R65 R77 K63 ["onSelectHrd"]
      931 SETTABLEKS                       R66 R77 K64 ["onCreateHrd"]
      933 SETTABLEKS                       R61 R77 K65 ["onArmJoint"]
      935 JUMPIF                           R6 ; [+5]
      936 GETUPVAL                         R79 7
      937 CALL                             R79 0 1
      938 JUMPIFNOT                        R79 ; [+4]
      939 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+3]
      941 DUPCLOSURE                       R78 K71 [PROTO_78]
      942 JUMP                             ; [+1]
      943 MOVE                             R78 R49
      944 SETTABLEKS                       R78 R77 K66 ["onMapJoint"]
      946 SETTABLEKS                       R60 R77 K67 ["onClear"]
      948 SETTABLEKS                       R26 R77 K68 ["onClose"]
      950 SETTABLEKS                       R63 R77 K69 ["onNavigateToHand"]
      952 CALL                             R75 2 1
      953 SETTABLEKS                       R75 R74 K51 ["mannequin"]
      955 MOVE                             R75 R20
      956 JUMPIFNOT                        R75 ; [+58]
      957 MOVE                             R75 R8
      958 JUMPIFNOT                        R75 ; [+56]
      959 JUMPIFEQKS                       R3 K21 ["mapping"] ; [+7]
      961 GETUPVAL                         R75 7
      962 CALL                             R75 0 1
      963 JUMPIFNOT                        R75 ; [+51]
      964 LOADB                            R75 0
      965 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+49]
      967 MOVE                             R75 R11
      968 JUMPIFNOT                        R75 ; [+46]
      969 MOVE                             R75 R1
      970 JUMPIFNOT                        R75 ; [+44]
      971 GETUPVAL                         R75 1
      972 GETTABLEKS                       R75 R75 K26 ["createElement"]
      974 GETUPVAL                         R76 34
      975 DUPTABLE                         R77 K74 [{"model", "rigDescriptor", "descriptorKind", "localization", "selectedJoint", "armedRigLabel", "counterpartHoveredJointName", "onDotHoverEnter", "onDotHoverLeave", "onNavigateToBody", "onArmJoint", "onMapJoint", "onClear", "onClose"}]
      976 SETTABLEKS                       R11 R77 K54 ["model"]
      978 SETTABLEKS                       R1 R77 K35 ["rigDescriptor"]
      980 SETTABLEKS                       R2 R77 K72 ["descriptorKind"]
      982 GETTABLEKS                       R78 R0 K22 ["localization"]
      984 SETTABLEKS                       R78 R77 K22 ["localization"]
      986 SETTABLEKS                       R27 R77 K55 ["selectedJoint"]
      988 SETTABLEKS                       R29 R77 K56 ["armedRigLabel"]
      990 SETTABLEKS                       R33 R77 K57 ["counterpartHoveredJointName"]
      992 SETTABLEKS                       R36 R77 K58 ["onDotHoverEnter"]
      994 SETTABLEKS                       R37 R77 K59 ["onDotHoverLeave"]
      996 SETTABLEKS                       R64 R77 K73 ["onNavigateToBody"]
      998 SETTABLEKS                       R62 R77 K65 ["onArmJoint"]
     1000 GETUPVAL                         R79 7
     1001 CALL                             R79 0 1
     1002 JUMPIFNOT                        R79 ; [+4]
     1003 JUMPIFNOTEQKS                    R3 K6 ["tpose"] ; [+3]
     1005 DUPCLOSURE                       R78 K75 [PROTO_79]
     1006 JUMP                             ; [+1]
     1007 MOVE                             R78 R49
     1008 SETTABLEKS                       R78 R77 K66 ["onMapJoint"]
     1010 SETTABLEKS                       R60 R77 K67 ["onClear"]
     1012 SETTABLEKS                       R26 R77 K68 ["onClose"]
     1014 CALL                             R75 2 1
     1015 SETTABLEKS                       R75 R74 K52 ["handMannequin"]
     1017 CALL                             R72 2 1
     1018 SETTABLEKS                       R72 R71 K30 ["MannequinPortal"]
     1020 MOVE                             R72 R20
     1021 JUMPIFNOT                        R72 ; [+16]
     1022 MOVE                             R72 R11
     1023 JUMPIFNOT                        R72 ; [+14]
     1024 MOVE                             R72 R58
     1025 JUMPIFNOT                        R72 ; [+12]
     1026 GETUPVAL                         R72 1
     1027 GETTABLEKS                       R72 R72 K26 ["createElement"]
     1029 GETUPVAL                         R73 35
     1030 DUPTABLE                         R74 K78 [{"model", "animationId", "isPlaying"}]
     1031 SETTABLEKS                       R11 R74 K54 ["model"]
     1033 SETTABLEKS                       R57 R74 K76 ["animationId"]
     1035 SETTABLEKS                       R58 R74 K77 ["isPlaying"]
     1037 CALL                             R72 2 1
     1038 SETTABLEKS                       R72 R71 K31 ["PreviewPlayback"]
     1040 MOVE                             R72 R20
     1041 JUMPIFNOT                        R72 ; [+19]
     1042 JUMPIFEQKS                       R3 K6 ["tpose"] ; [+8]
     1044 JUMPIF                           R6 ; [+6]
     1045 GETUPVAL                         R72 7
     1046 CALL                             R72 0 1
     1047 JUMPIFNOT                        R72 ; [+13]
     1048 LOADB                            R72 0
     1049 JUMPIFNOTEQKS                    R3 K21 ["mapping"] ; [+11]
     1051 MOVE                             R72 R48
     1052 JUMPIFNOT                        R72 ; [+8]
     1053 NOT                              R72 R13
     1054 JUMPIFNOT                        R72 ; [+6]
     1055 GETUPVAL                         R72 1
     1056 GETTABLEKS                       R72 R72 K26 ["createElement"]
     1058 GETUPVAL                         R73 36
     1059 MOVE                             R74 R48
     1060 CALL                             R72 2 1
     1061 SETTABLEKS                       R72 R71 K32 ["Dragger"]
     1063 CALL                             R68 3 -1
     1064 CLOSEUPVALS                      R17
     1065 RETURN                           R68 -1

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
       64 GETTABLEKS                       R9 R9 K18 ["PreviewActions"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K6 ["Packages"]
       71 GETTABLEKS                       R10 R10 K19 ["ViewportToolingFramework"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K5 [require]
       76 GETTABLEKS                       R11 R0 K11 ["Src"]
       78 GETTABLEKS                       R11 R11 K12 ["Components"]
       80 GETTABLEKS                       R11 R11 K20 ["MannequinSelector"]
       82 CALL                             R10 1 1
       83 GETIMPORT                        R11 K5 [require]
       85 GETTABLEKS                       R12 R0 K11 ["Src"]
       87 GETTABLEKS                       R12 R12 K12 ["Components"]
       89 GETTABLEKS                       R12 R12 K21 ["HandMannequinSelector"]
       91 CALL                             R11 1 1
       92 GETIMPORT                        R12 K5 [require]
       94 GETTABLEKS                       R13 R0 K11 ["Src"]
       96 GETTABLEKS                       R13 R13 K22 ["Utils"]
       98 GETTABLEKS                       R13 R13 K23 ["UndoUtils"]
      100 CALL                             R12 1 1
      101 GETIMPORT                        R13 K5 [require]
      103 GETTABLEKS                       R14 R0 K11 ["Src"]
      105 GETTABLEKS                       R14 R14 K24 ["TposeActions"]
      107 CALL                             R13 1 1
      108 GETIMPORT                        R14 K5 [require]
      110 GETTABLEKS                       R15 R0 K11 ["Src"]
      112 GETTABLEKS                       R15 R15 K12 ["Components"]
      114 GETTABLEKS                       R15 R15 K25 ["Hooks"]
      116 GETTABLEKS                       R15 R15 K26 ["useHRDDraggerProps"]
      118 CALL                             R14 1 1
      119 GETIMPORT                        R15 K5 [require]
      121 GETTABLEKS                       R16 R0 K6 ["Packages"]
      123 GETTABLEKS                       R16 R16 K27 ["DraggerFramework"]
      125 CALL                             R15 1 1
      126 GETTABLEKS                       R16 R15 K28 ["DraggerTools"]
      128 GETTABLEKS                       R16 R16 K29 ["DraggerToolComponent"]
      130 GETIMPORT                        R17 K5 [require]
      132 GETTABLEKS                       R18 R0 K11 ["Src"]
      134 GETTABLEKS                       R18 R18 K30 ["Types"]
      136 CALL                             R17 1 1
      137 GETIMPORT                        R18 K5 [require]
      139 GETTABLEKS                       R19 R0 K11 ["Src"]
      141 GETTABLEKS                       R19 R19 K31 ["Resources"]
      143 GETTABLEKS                       R19 R19 K32 ["Constants"]
      145 CALL                             R18 1 1
      146 GETIMPORT                        R19 K34 [game]
      148 LOADK                            R21 K35 ["CoreGui"]
      149 NAMECALL                         R19 R19 K36 ["GetService"]
      151 CALL                             R19 2 1
      152 GETIMPORT                        R20 K34 [game]
      154 LOADK                            R22 K37 ["Selection"]
      155 NAMECALL                         R20 R20 K36 ["GetService"]
      157 CALL                             R20 2 1
      158 GETIMPORT                        R21 K5 [require]
      160 GETTABLEKS                       R22 R0 K6 ["Packages"]
      162 GETTABLEKS                       R22 R22 K38 ["ReactRoblox"]
      164 CALL                             R21 1 1
      165 GETIMPORT                        R22 K5 [require]
      167 GETTABLEKS                       R23 R0 K6 ["Packages"]
      169 GETTABLEKS                       R23 R23 K39 ["StudioFoundation"]
      171 CALL                             R22 1 1
      172 GETIMPORT                        R23 K5 [require]
      174 GETTABLEKS                       R24 R0 K11 ["Src"]
      176 GETTABLEKS                       R24 R24 K12 ["Components"]
      178 GETTABLEKS                       R24 R24 K25 ["Hooks"]
      180 GETTABLEKS                       R24 R24 K40 ["useSelectedRigDescriptor"]
      182 CALL                             R23 1 1
      183 GETIMPORT                        R24 K5 [require]
      185 GETTABLEKS                       R25 R0 K11 ["Src"]
      187 GETTABLEKS                       R25 R25 K12 ["Components"]
      189 GETTABLEKS                       R25 R25 K25 ["Hooks"]
      191 GETTABLEKS                       R25 R25 K41 ["useClearPrevDescriptorTransforms"]
      193 CALL                             R24 1 1
      194 GETIMPORT                        R25 K5 [require]
      196 GETTABLEKS                       R26 R0 K11 ["Src"]
      198 GETTABLEKS                       R26 R26 K12 ["Components"]
      200 GETTABLEKS                       R26 R26 K25 ["Hooks"]
      202 GETTABLEKS                       R26 R26 K42 ["usePreviewAutoInitializeRig"]
      204 CALL                             R25 1 1
      205 GETIMPORT                        R26 K5 [require]
      207 GETTABLEKS                       R27 R0 K11 ["Src"]
      209 GETTABLEKS                       R27 R27 K12 ["Components"]
      211 GETTABLEKS                       R27 R27 K25 ["Hooks"]
      213 GETTABLEKS                       R27 R27 K43 ["useEnsureAnimator"]
      215 CALL                             R26 1 1
      216 GETIMPORT                        R27 K5 [require]
      218 GETTABLEKS                       R28 R0 K11 ["Src"]
      220 GETTABLEKS                       R28 R28 K12 ["Components"]
      222 GETTABLEKS                       R28 R28 K25 ["Hooks"]
      224 GETTABLEKS                       R28 R28 K44 ["usePluginLifecycleOnRigDescriptor"]
      226 CALL                             R27 1 1
      227 GETIMPORT                        R28 K5 [require]
      229 GETTABLEKS                       R29 R0 K11 ["Src"]
      231 GETTABLEKS                       R29 R29 K12 ["Components"]
      233 GETTABLEKS                       R29 R29 K25 ["Hooks"]
      235 GETTABLEKS                       R29 R29 K45 ["useRigModel"]
      237 CALL                             R28 1 1
      238 GETIMPORT                        R29 K5 [require]
      240 GETTABLEKS                       R30 R0 K11 ["Src"]
      242 GETTABLEKS                       R30 R30 K12 ["Components"]
      244 GETTABLEKS                       R30 R30 K25 ["Hooks"]
      246 GETTABLEKS                       R30 R30 K46 ["useSelectionContext"]
      248 CALL                             R29 1 1
      249 GETIMPORT                        R30 K5 [require]
      251 GETTABLEKS                       R31 R0 K11 ["Src"]
      253 GETTABLEKS                       R31 R31 K47 ["Flags"]
      255 GETTABLEKS                       R31 R31 K48 ["getFFlagAdaptiveAnimationHandRigQoL"]
      257 CALL                             R30 1 1
      258 GETIMPORT                        R31 K5 [require]
      260 GETTABLEKS                       R32 R0 K11 ["Src"]
      262 GETTABLEKS                       R32 R32 K47 ["Flags"]
      264 GETTABLEKS                       R32 R32 K49 ["getFFlagAdaptiveAnimationJointSize"]
      266 CALL                             R31 1 1
      267 GETIMPORT                        R32 K5 [require]
      269 GETTABLEKS                       R33 R0 K11 ["Src"]
      271 GETTABLEKS                       R33 R33 K12 ["Components"]
      273 GETTABLEKS                       R33 R33 K25 ["Hooks"]
      275 GETTABLEKS                       R33 R33 K50 ["useShowJointVolumes"]
      277 CALL                             R32 1 1
      278 GETIMPORT                        R33 K5 [require]
      280 GETTABLEKS                       R34 R0 K11 ["Src"]
      282 GETTABLEKS                       R34 R34 K51 ["SizeActions"]
      284 CALL                             R33 1 1
      285 GETIMPORT                        R34 K5 [require]
      287 GETTABLEKS                       R35 R0 K11 ["Src"]
      289 GETTABLEKS                       R35 R35 K22 ["Utils"]
      291 GETTABLEKS                       R35 R35 K52 ["DigitsRigUtils"]
      293 CALL                             R34 1 1
      294 GETIMPORT                        R35 K5 [require]
      296 GETTABLEKS                       R36 R0 K11 ["Src"]
      298 GETTABLEKS                       R36 R36 K53 ["PluginMode"]
      300 CALL                             R35 1 1
      301 DUPCLOSURE                       R36 K54 [PROTO_0]
      302 CAPTURE                          VAL R2
      303 CAPTURE                          VAL R30
      304 CAPTURE                          VAL R34
      305 DUPCLOSURE                       R37 K55 [PROTO_1]
      306 DUPCLOSURE                       R38 K56 [PROTO_2]
      307 DUPCLOSURE                       R39 K57 [PROTO_3]
      308 DUPCLOSURE                       R40 K58 [PROTO_4]
      309 CAPTURE                          VAL R2
      310 DUPCLOSURE                       R41 K59 [PROTO_5]
      311 DUPCLOSURE                       R42 K60 [PROTO_7]
      312 DUPCLOSURE                       R43 K61 [PROTO_8]
      313 CAPTURE                          VAL R2
      314 DUPCLOSURE                       R44 K62 [PROTO_9]
      315 CAPTURE                          VAL R41
      316 CAPTURE                          VAL R2
      317 DUPCLOSURE                       R45 K63 [PROTO_10]
      318 CAPTURE                          VAL R1
      319 CAPTURE                          VAL R21
      320 CAPTURE                          VAL R18
      321 CAPTURE                          VAL R22
      322 CAPTURE                          VAL R19
      323 DUPCLOSURE                       R46 K64 [PROTO_80]
      324 CAPTURE                          VAL R23
      325 CAPTURE                          VAL R1
      326 CAPTURE                          VAL R35
      327 CAPTURE                          VAL R31
      328 CAPTURE                          VAL R2
      329 CAPTURE                          VAL R28
      330 CAPTURE                          VAL R26
      331 CAPTURE                          VAL R30
      332 CAPTURE                          VAL R24
      333 CAPTURE                          VAL R25
      334 CAPTURE                          VAL R27
      335 CAPTURE                          VAL R29
      336 CAPTURE                          VAL R32
      337 CAPTURE                          VAL R20
      338 CAPTURE                          VAL R4
      339 CAPTURE                          VAL R34
      340 CAPTURE                          VAL R3
      341 CAPTURE                          VAL R41
      342 CAPTURE                          VAL R14
      343 CAPTURE                          VAL R18
      344 CAPTURE                          VAL R36
      345 CAPTURE                          VAL R39
      346 CAPTURE                          VAL R40
      347 CAPTURE                          VAL R12
      348 CAPTURE                          VAL R43
      349 CAPTURE                          VAL R13
      350 CAPTURE                          VAL R8
      351 CAPTURE                          VAL R7
      352 CAPTURE                          VAL R44
      353 CAPTURE                          VAL R33
      354 CAPTURE                          VAL R5
      355 CAPTURE                          VAL R9
      356 CAPTURE                          VAL R45
      357 CAPTURE                          VAL R10
      358 CAPTURE                          VAL R11
      359 CAPTURE                          VAL R6
      360 CAPTURE                          VAL R16
      361 DUPTABLE                         R47 K67 [{"AdaptiveAnimationRoot", "_test"}]
      362 SETTABLEKS                       R46 R47 K65 ["AdaptiveAnimationRoot"]
      364 DUPTABLE                         R48 K74 [{"findLabelForJoint", "computeDeprecatedCounterpartName", "clearConflictingMappings", "clearJointFromOtherDescriptors", "findExistingHandDescription", "ensureHandDescription"}]
      365 SETTABLEKS                       R37 R48 K68 ["findLabelForJoint"]
      367 SETTABLEKS                       R38 R48 K69 ["computeDeprecatedCounterpartName"]
      369 SETTABLEKS                       R39 R48 K70 ["clearConflictingMappings"]
      371 SETTABLEKS                       R40 R48 K71 ["clearJointFromOtherDescriptors"]
      373 SETTABLEKS                       R41 R48 K72 ["findExistingHandDescription"]
      375 SETTABLEKS                       R44 R48 K73 ["ensureHandDescription"]
      377 SETTABLEKS                       R48 R47 K66 ["_test"]
      379 RETURN                           R47 1
