PROTO_0:
        0 GETTABLEKS                       R6 R0 K0 ["lookup"]
        2 GETTABLE                         R5 R6 R1
        3 JUMPIF                           R5 ; [+2]
        4 LOADNIL                          R6
        5 RETURN                           R6 1
        6 GETUPVAL                         R6 0
        7 CALL                             R6 0 1
        8 JUMPIFNOT                        R6 ; [+11]
        9 JUMPIFEQKNIL                     R4 ; [+10]
       11 GETTABLEKS                       R7 R5 K1 ["inputConnectionsByInputId"]
       13 JUMPIFNOT                        R7 ; [+4]
       14 GETTABLEKS                       R7 R5 K1 ["inputConnectionsByInputId"]
       16 GETTABLE                         R6 R7 R4
       17 RETURN                           R6 1
       18 LOADNIL                          R6
       19 RETURN                           R6 1
       20 JUMPIFEQKNIL                     R3 ; [+12]
       22 GETTABLEKS                       R7 R5 K2 ["inputPinIds"]
       24 GETTABLE                         R6 R7 R3
       25 GETTABLEKS                       R8 R5 K3 ["inputLabelPinToConnectionMap"]
       27 GETTABLE                         R7 R8 R2
       28 JUMPIFNOT                        R7 ; [+2]
       29 GETTABLE                         R8 R7 R6
       30 RETURN                           R8 1
       31 LOADNIL                          R8
       32 RETURN                           R8 1
       33 GETTABLEKS                       R7 R5 K4 ["inputPinToConnectionMap"]
       35 GETTABLE                         R6 R7 R2
       36 RETURN                           R6 1

PROTO_1:
        0 GETTABLEKS                       R4 R0 K0 ["lookup"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIF                           R3 ; [+2]
        4 LOADNIL                          R4
        5 RETURN                           R4 1
        6 GETTABLEKS                       R5 R3 K1 ["outputPinToConnectionMap"]
        8 GETTABLE                         R4 R5 R2
        9 RETURN                           R4 1

PROTO_2:
        0 MOVE                             R6 R2
        1 NAMECALL                         R4 R0 K0 ["idToInstance"]
        3 CALL                             R4 2 1
        4 JUMPIFNOT                        R4 ; [+30]
        5 LOADK                            R7 K1 ["AnimationNodeDefinition"]
        6 NAMECALL                         R5 R4 K2 ["IsA"]
        8 CALL                             R5 2 1
        9 JUMPIFNOT                        R5 ; [+25]
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K3 ["hasDynamicInputPins"]
       13 MOVE                             R6 R1
       14 MOVE                             R7 R2
       15 CALL                             R5 2 1
       16 JUMPIFNOT                        R5 ; [+18]
       17 NAMECALL                         R5 R4 K4 ["GetOrderedInputPinNames"]
       19 CALL                             R5 1 1
       20 GETIMPORT                        R6 K7 [table.find]
       22 MOVE                             R7 R5
       23 MOVE                             R8 R3
       24 CALL                             R6 2 1
       25 JUMPIFNOT                        R6 ; [+9]
       26 GETIMPORT                        R7 K9 [table.remove]
       28 MOVE                             R8 R5
       29 MOVE                             R9 R6
       30 CALL                             R7 2 0
       31 MOVE                             R9 R5
       32 NAMECALL                         R7 R4 K10 ["SetOrderedInputPinNames"]
       34 CALL                             R7 2 0
       35 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R3 R0 K0 ["lookup"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIFNOT                        R2 ; [+3]
        4 GETTABLEKS                       R3 R2 K1 ["nodeType"]
        6 JUMPIF                           R3 ; [+2]
        7 LOADB                            R3 0
        8 RETURN                           R3 1
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R4 R2 K1 ["nodeType"]
       12 CALL                             R3 1 1
       13 JUMPIFNOTEQKNIL                  R3 ; [+3]
       15 LOADB                            R4 0
       16 RETURN                           R4 1
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K2 ["nodeTypeHasDynamicInputPins"]
       20 MOVE                             R5 R3
       21 CALL                             R4 1 -1
       22 RETURN                           R4 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetAnimationNodeDefinition"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R0
        7 MOVE                             R4 R1
        8 CALL                             R2 2 1
        9 MOVE                             R1 R2
       10 JUMPIF                           R1 ; [+2]
       11 LOADB                            R2 0
       12 RETURN                           R2 1
       13 GETTABLEKS                       R3 R1 K1 ["Inputs"]
       15 GETTABLEN                        R2 R3 1
       16 JUMPIFNOT                        R2 ; [+7]
       17 GETTABLEKS                       R3 R1 K1 ["Inputs"]
       19 GETTABLEN                        R2 R3 1
       20 GETTABLEKS                       R2 R2 K2 ["InputFlags"]
       22 JUMPIFEQKN                       R2 K3 [1] ; [+3]
       24 LOADB                            R2 0
       25 RETURN                           R2 1
       26 LOADB                            R2 1
       27 RETURN                           R2 1

PROTO_5:
        0 MOVE                             R6 R1
        1 NAMECALL                         R4 R0 K0 ["idToInstance"]
        3 CALL                             R4 2 1
        4 JUMPIFNOT                        R4 ; [+5]
        5 LOADK                            R7 K1 ["AnimationNodeDefinition"]
        6 NAMECALL                         R5 R4 K2 ["IsA"]
        8 CALL                             R5 2 1
        9 JUMPIF                           R5 ; [+1]
       10 RETURN                           R0 0
       11 NAMECALL                         R5 R4 K3 ["GetOrderedInputPinNames"]
       13 CALL                             R5 1 1
       14 GETIMPORT                        R6 K6 [table.sort]
       16 MOVE                             R7 R2
       17 CALL                             R6 1 0
       18 NEWTABLE                         R6 0 0
       20 LOADN                            R9 1
       21 LENGTH                           R10 R5
       22 ADDK                             R7 R10 K7 [1]
       23 LOADN                            R8 1
       24 FORNPREP                         R7
       25 GETTABLE                         R10 R5 R9
       26 JUMPIFNOTEQ                      R9 R3 ; [+14]
       28 MOVE                             R11 R2
       29 LOADNIL                          R12
       30 LOADNIL                          R13
       31 FORGPREP                         R11
       32 GETTABLE                         R18 R5 R15
       33 FASTCALL2                        TABLE_INSERT R6 R18 ; [+4]
       35 MOVE                             R17 R6
       36 GETIMPORT                        R16 K9 [table.insert]
       38 CALL                             R16 2 0
       39 FORGLOOP                         R11 2 ; [-8]
       41 GETIMPORT                        R11 K11 [table.find]
       43 MOVE                             R12 R2
       44 MOVE                             R13 R9
       45 CALL                             R11 2 1
       46 JUMPIF                           R11 ; [+7]
       47 FASTCALL2                        TABLE_INSERT R6 R10 ; [+5]
       49 MOVE                             R12 R6
       50 MOVE                             R13 R10
       51 GETIMPORT                        R11 K9 [table.insert]
       53 CALL                             R11 2 0
       54 FORNLOOP                         R7
       55 MOVE                             R9 R6
       56 NAMECALL                         R7 R4 K12 ["SetOrderedInputPinNames"]
       58 CALL                             R7 2 0
       59 RETURN                           R0 0

PROTO_6:
        0 MOVE                             R7 R2
        1 NAMECALL                         R5 R0 K0 ["idToInstance"]
        3 CALL                             R5 2 1
        4 JUMPIFEQKNIL                     R5 ; [+6]
        6 LOADK                            R8 K1 ["AnimationNodeDefinition"]
        7 NAMECALL                         R6 R5 K2 ["IsA"]
        9 CALL                             R6 2 1
       10 JUMPIF                           R6 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R6 0
       13 GETTABLEKS                       R6 R6 K3 ["findNodeInputBinding"]
       15 MOVE                             R7 R1
       16 MOVE                             R8 R2
       17 MOVE                             R9 R3
       18 CALL                             R6 3 1
       19 JUMPIFNOT                        R6 ; [+6]
       20 GETTABLEKS                       R9 R6 K4 ["wireId"]
       22 NAMECALL                         R7 R0 K0 ["idToInstance"]
       24 CALL                             R7 2 1
       25 JUMP                             ; [+1]
       26 LOADNIL                          R7
       27 JUMPIF                           R7 ; [+1]
       28 RETURN                           R0 0
       29 NAMECALL                         R8 R5 K5 ["GetOrderedInputPinNames"]
       31 CALL                             R8 1 1
       32 GETIMPORT                        R9 K8 [table.find]
       34 MOVE                             R10 R8
       35 MOVE                             R11 R3
       36 CALL                             R9 2 1
       37 JUMPIF                           R9 ; [+1]
       38 RETURN                           R0 0
       39 GETUPVAL                         R10 0
       40 GETTABLEKS                       R10 R10 K9 ["getDynamicInputPinName"]
       42 MOVE                             R11 R0
       43 MOVE                             R12 R2
       44 MOVE                             R13 R4
       45 CALL                             R10 3 1
       46 SETTABLE                         R10 R8 R9
       47 MOVE                             R13 R8
       48 NAMECALL                         R11 R5 K10 ["SetOrderedInputPinNames"]
       50 CALL                             R11 2 0
       51 SETTABLEKS                       R10 R7 K11 ["Name"]
       53 GETUPVAL                         R11 1
       54 CALL                             R11 0 1
       55 JUMPIFNOT                        R11 ; [+14]
       56 GETUPVAL                         R11 2
       57 JUMPIFNOT                        R11 ; [+12]
       58 GETTABLEKS                       R11 R5 K12 ["NodeType"]
       60 GETIMPORT                        R12 K16 [Enum.AnimationNodeType.StateMachineNode]
       62 JUMPIFNOTEQ                      R11 R12 ; [+7]
       64 GETUPVAL                         R11 3
       65 GETTABLEKS                       R11 R11 K17 ["refreshTransitionNamesForState"]
       67 MOVE                             R12 R5
       68 MOVE                             R13 R7
       69 CALL                             R11 2 0
       70 RETURN                           R0 0

PROTO_7:
        0 MOVE                             R6 R1
        1 NAMECALL                         R4 R0 K0 ["idToInstance"]
        3 CALL                             R4 2 1
        4 JUMPIFEQKNIL                     R4 ; [+6]
        6 LOADK                            R7 K1 ["AnimationNodeDefinition"]
        7 NAMECALL                         R5 R4 K2 ["IsA"]
        9 CALL                             R5 2 1
       10 JUMPIF                           R5 ; [+2]
       11 LOADNIL                          R5
       12 RETURN                           R5 1
       13 MOVE                             R7 R2
       14 NAMECALL                         R5 R0 K0 ["idToInstance"]
       16 CALL                             R5 2 1
       17 JUMPIFEQKNIL                     R5 ; [+6]
       19 LOADK                            R8 K3 ["ObjectValue"]
       20 NAMECALL                         R6 R5 K2 ["IsA"]
       22 CALL                             R6 2 1
       23 JUMPIF                           R6 ; [+2]
       24 LOADNIL                          R6
       25 RETURN                           R6 1
       26 LOADK                            R8 K4 ["^%s*(.-)%s*$"]
       27 LOADK                            R9 K5 ["%1"]
       28 NAMECALL                         R6 R3 K6 ["gsub"]
       30 CALL                             R6 3 1
       31 LENGTH                           R7 R6
       32 JUMPIFNOTEQKN                    R7 K7 [0] ; [+3]
       34 LOADNIL                          R7
       35 RETURN                           R7 1
       36 GETTABLEKS                       R7 R5 K8 ["Name"]
       38 GETUPVAL                         R8 0
       39 GETTABLEKS                       R8 R8 K9 ["getDynamicInputPinNameFromInputNode"]
       41 MOVE                             R9 R4
       42 MOVE                             R10 R6
       43 MOVE                             R11 R7
       44 LOADB                            R12 1
       45 CALL                             R8 4 1
       46 NAMECALL                         R9 R4 K10 ["GetOrderedInputPinNames"]
       48 CALL                             R9 1 1
       49 GETIMPORT                        R10 K13 [table.find]
       51 MOVE                             R11 R9
       52 MOVE                             R12 R7
       53 CALL                             R10 2 1
       54 JUMPIF                           R10 ; [+2]
       55 LOADNIL                          R11
       56 RETURN                           R11 1
       57 SETTABLE                         R8 R9 R10
       58 MOVE                             R13 R9
       59 NAMECALL                         R11 R4 K14 ["SetOrderedInputPinNames"]
       61 CALL                             R11 2 0
       62 SETTABLEKS                       R8 R5 K8 ["Name"]
       64 GETUPVAL                         R11 1
       65 CALL                             R11 0 1
       66 JUMPIFNOT                        R11 ; [+14]
       67 GETUPVAL                         R11 2
       68 JUMPIFNOT                        R11 ; [+12]
       69 GETTABLEKS                       R11 R4 K15 ["NodeType"]
       71 GETIMPORT                        R12 K19 [Enum.AnimationNodeType.StateMachineNode]
       73 JUMPIFNOTEQ                      R11 R12 ; [+7]
       75 GETUPVAL                         R11 3
       76 GETTABLEKS                       R11 R11 K20 ["refreshTransitionNamesForState"]
       78 MOVE                             R12 R4
       79 MOVE                             R13 R5
       80 CALL                             R11 2 0
       81 RETURN                           R8 1

PROTO_8:
        0 MOVE                             R6 R1
        1 NAMECALL                         R4 R0 K0 ["idToInstance"]
        3 CALL                             R4 2 1
        4 JUMPIFEQKNIL                     R4 ; [+6]
        6 LOADK                            R7 K1 ["AnimationNodeDefinition"]
        7 NAMECALL                         R5 R4 K2 ["IsA"]
        9 CALL                             R5 2 1
       10 JUMPIF                           R5 ; [+1]
       11 RETURN                           R2 1
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K3 ["getDynamicInputPinNameFromInputNode"]
       15 MOVE                             R6 R4
       16 MOVE                             R7 R2
       17 MOVE                             R8 R3
       18 CALL                             R5 3 -1
       19 RETURN                           R5 -1

PROTO_9:
        0 NAMECALL                         R4 R0 K0 ["GetOrderedInputPinNames"]
        2 CALL                             R4 1 1
        3 JUMPIFNOT                        R2 ; [+6]
        4 GETIMPORT                        R5 K3 [table.find]
        6 MOVE                             R6 R4
        7 MOVE                             R7 R2
        8 CALL                             R5 2 1
        9 JUMP                             ; [+1]
       10 LOADNIL                          R5
       11 JUMPIFNOT                        R5 ; [+5]
       12 GETIMPORT                        R6 K5 [table.remove]
       14 MOVE                             R7 R4
       15 MOVE                             R8 R5
       16 CALL                             R6 2 0
       17 GETUPVAL                         R6 0
       18 GETTABLEKS                       R6 R6 K6 ["getDynamicInputPinNameFromInputPinIds"]
       20 MOVE                             R7 R4
       21 MOVE                             R8 R1
       22 MOVE                             R9 R3
       23 CALL                             R6 3 -1
       24 RETURN                           R6 -1

PROTO_10:
        0 GETIMPORT                        R3 K2 [table.find]
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 1
        5 JUMPIF                           R3 ; [+1]
        6 RETURN                           R1 1
        7 MOVE                             R3 R1
        8 JUMPIFNOT                        R2 ; [+10]
        9 LOADK                            R6 K3 ["%s*%d+$"]
       10 LOADK                            R7 K4 [""]
       11 NAMECALL                         R4 R1 K5 ["gsub"]
       13 CALL                             R4 3 1
       14 LENGTH                           R5 R4
       15 LOADN                            R6 0
       16 JUMPIFNOTLT                      R6 R5 ; [+2]
       18 MOVE                             R3 R4
       19 LOADN                            R4 1
       20 MOVE                             R5 R3
       21 GETIMPORT                        R6 K2 [table.find]
       23 MOVE                             R7 R0
       24 MOVE                             R8 R5
       25 CALL                             R6 2 1
       26 JUMPIFNOT                        R6 ; [+9]
       27 LOADK                            R6 K6 ["%*%*"]
       28 MOVE                             R8 R3
       29 MOVE                             R9 R4
       30 NAMECALL                         R6 R6 K7 ["format"]
       32 CALL                             R6 3 1
       33 MOVE                             R5 R6
       34 ADDK                             R4 R4 K8 [1]
       35 JUMPBACK                         ; [-15]
       36 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AnimationClipProvider"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimationEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Util"]
       17 GETTABLEKS                       R3 R3 K11 ["Instances"]
       19 GETTABLEKS                       R3 R3 K12 ["InstanceRegistry"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K13 ["Parent"]
       26 GETTABLEKS                       R4 R4 K14 ["NodeGraphing"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K15 ["Components"]
       33 GETTABLEKS                       R5 R5 K16 ["NodeView"]
       35 GETTABLEKS                       R5 R5 K17 ["StateMachine"]
       37 GETTABLEKS                       R5 R5 K18 ["StateMachineTransitionNaming"]
       39 CALL                             R4 1 1
       40 GETIMPORT                        R5 K9 [require]
       42 GETTABLEKS                       R6 R1 K19 ["Flags"]
       44 GETTABLEKS                       R6 R6 K20 ["getFFlagAnimGraphUIInputIds"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K9 [require]
       49 GETTABLEKS                       R7 R1 K19 ["Flags"]
       51 GETTABLEKS                       R7 R7 K21 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K9 [require]
       56 GETTABLEKS                       R8 R1 K10 ["Util"]
       58 GETTABLEKS                       R8 R8 K22 ["parseAnimationNodeType"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K9 [require]
       63 GETTABLEKS                       R9 R1 K15 ["Components"]
       65 GETTABLEKS                       R9 R9 K16 ["NodeView"]
       67 GETTABLEKS                       R9 R9 K17 ["StateMachine"]
       69 GETTABLEKS                       R9 R9 K23 ["resolveStateMachineNodeDefinition"]
       71 CALL                             R8 1 1
       72 GETIMPORT                        R9 K9 [require]
       74 GETTABLEKS                       R10 R1 K15 ["Components"]
       76 GETTABLEKS                       R10 R10 K16 ["NodeView"]
       78 GETTABLEKS                       R10 R10 K17 ["StateMachine"]
       80 GETTABLEKS                       R10 R10 K24 ["supportsStateMachineNode"]
       82 CALL                             R9 1 1
       83 NEWTABLE                         R10 16 0
       85 DUPCLOSURE                       R11 K25 [PROTO_0]
       86 CAPTURE                          VAL R5
       87 SETTABLEKS                       R11 R10 K26 ["findNodeInputBinding"]
       89 DUPCLOSURE                       R11 K27 [PROTO_1]
       90 SETTABLEKS                       R11 R10 K28 ["findNodeOutputBinding"]
       92 DUPCLOSURE                       R11 K29 [PROTO_2]
       93 CAPTURE                          VAL R10
       94 SETTABLEKS                       R11 R10 K30 ["removeOrderedInputPin"]
       96 DUPCLOSURE                       R11 K31 [PROTO_3]
       97 CAPTURE                          VAL R7
       98 CAPTURE                          VAL R10
       99 SETTABLEKS                       R11 R10 K32 ["hasDynamicInputPins"]
      101 DUPCLOSURE                       R11 K33 [PROTO_4]
      102 CAPTURE                          VAL R0
      103 CAPTURE                          VAL R8
      104 SETTABLEKS                       R11 R10 K34 ["nodeTypeHasDynamicInputPins"]
      106 DUPCLOSURE                       R11 K35 [PROTO_5]
      107 SETTABLEKS                       R11 R10 K36 ["reorderPins"]
      109 DUPCLOSURE                       R11 K37 [PROTO_6]
      110 CAPTURE                          VAL R10
      111 CAPTURE                          VAL R6
      112 CAPTURE                          VAL R9
      113 CAPTURE                          VAL R4
      114 SETTABLEKS                       R11 R10 K38 ["renameDynamicInputPin"]
      116 DUPCLOSURE                       R11 K39 [PROTO_7]
      117 CAPTURE                          VAL R10
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R4
      121 SETTABLEKS                       R11 R10 K40 ["renameInputPin"]
      123 DUPCLOSURE                       R11 K41 [PROTO_8]
      124 CAPTURE                          VAL R10
      125 SETTABLEKS                       R11 R10 K42 ["getDynamicInputPinName"]
      127 DUPCLOSURE                       R11 K43 [PROTO_9]
      128 CAPTURE                          VAL R10
      129 SETTABLEKS                       R11 R10 K44 ["getDynamicInputPinNameFromInputNode"]
      131 DUPCLOSURE                       R11 K45 [PROTO_10]
      132 SETTABLEKS                       R11 R10 K46 ["getDynamicInputPinNameFromInputPinIds"]
      134 RETURN                           R10 1
