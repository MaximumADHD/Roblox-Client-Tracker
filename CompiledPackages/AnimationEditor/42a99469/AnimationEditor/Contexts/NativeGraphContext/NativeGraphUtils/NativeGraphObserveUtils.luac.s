PROTO_0:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+4]
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 RETURN                           R1 1
        8 LOADK                            R1 K0 ["Output"]
        9 RETURN                           R1 1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+9]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["isValueOutputEndpoint"]
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 JUMPIFNOT                        R2 ; [+3]
        7 GETTABLEKS                       R1 R0 K1 ["Parent"]
        9 JUMP                             ; [+1]
       10 LOADNIL                          R1
       11 JUMPIFEQKNIL                     R0 ; [+3]
       13 JUMPIFNOTEQKNIL                  R1 ; [+7]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K2 ["of"]
       18 LOADK                            R3 K3 ["Output"]
       19 CALL                             R2 1 -1
       20 RETURN                           R2 -1
       21 GETUPVAL                         R2 2
       22 GETTABLEKS                       R2 R2 K4 ["observeIsFeatureMatchNode"]
       24 MOVE                             R3 R1
       25 CALL                             R2 1 1
       26 GETUPVAL                         R3 3
       27 GETTABLEKS                       R3 R3 K5 ["properties"]
       29 GETTABLEKS                       R3 R3 K6 ["observeString"]
       31 MOVE                             R4 R0
       32 LOADK                            R5 K7 ["Name"]
       33 CALL                             R3 2 1
       34 GETUPVAL                         R4 4
       35 GETTABLEKS                       R4 R4 K8 ["createComputed"]
       37 NEWCLOSURE                       R5 P0
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R3
       40 CALL                             R4 1 -1
       41 RETURN                           R4 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["Folder"]
        2 NAMECALL                         R1 R1 K1 ["IsA"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 LOADB                            R6 0
       12 GETUPVAL                         R7 2
       13 CALL                             R7 0 1
       14 JUMPIFNOT                        R7 ; [+25]
       15 JUMPIFNOT                        R2 ; [+24]
       16 GETUPVAL                         R7 3
       17 GETTABLEKS                       R7 R7 K2 ["isValueOutputEndpoint"]
       19 MOVE                             R8 R2
       20 CALL                             R7 1 1
       21 JUMPIFNOT                        R7 ; [+18]
       22 LOADB                            R6 1
       23 GETTABLEKS                       R4 R2 K3 ["Parent"]
       25 GETUPVAL                         R7 0
       26 LOADK                            R9 K4 ["ObjectValue"]
       27 NAMECALL                         R7 R7 K1 ["IsA"]
       29 CALL                             R7 2 1
       30 JUMPIFNOT                        R7 ; [+7]
       31 GETUPVAL                         R7 0
       32 GETTABLEKS                       R3 R7 K3 ["Parent"]
       34 GETUPVAL                         R7 0
       35 GETTABLEKS                       R5 R7 K5 ["Name"]
       37 JUMP                             ; [+23]
       38 GETUPVAL                         R3 0
       39 JUMP                             ; [+21]
       40 JUMPIFNOT                        R1 ; [+12]
       41 JUMPIFNOT                        R2 ; [+11]
       42 LOADK                            R9 K4 ["ObjectValue"]
       43 NAMECALL                         R7 R2 K1 ["IsA"]
       45 CALL                             R7 2 1
       46 JUMPIFNOT                        R7 ; [+6]
       47 GETTABLEKS                       R3 R2 K3 ["Parent"]
       49 GETUPVAL                         R4 0
       50 GETTABLEKS                       R5 R2 K5 ["Name"]
       52 JUMP                             ; [+8]
       53 JUMPIFNOT                        R1 ; [+2]
       54 MOVE                             R3 R2
       55 JUMP                             ; [+1]
       56 GETUPVAL                         R3 0
       57 JUMPIFNOT                        R1 ; [+2]
       58 GETUPVAL                         R4 0
       59 JUMP                             ; [+1]
       60 MOVE                             R4 R2
       61 JUMPIFNOT                        R4 ; [+6]
       62 GETUPVAL                         R7 4
       63 MOVE                             R9 R4
       64 NAMECALL                         R7 R7 K6 ["instanceToId"]
       66 CALL                             R7 2 1
       67 JUMP                             ; [+1]
       68 LOADNIL                          R7
       69 JUMPIFNOT                        R3 ; [+6]
       70 GETUPVAL                         R8 4
       71 MOVE                             R10 R3
       72 NAMECALL                         R8 R8 K6 ["instanceToId"]
       74 CALL                             R8 2 1
       75 JUMP                             ; [+1]
       76 LOADNIL                          R8
       77 GETUPVAL                         R9 5
       78 MOVE                             R10 R0
       79 CALL                             R9 1 1
       80 GETUPVAL                         R10 6
       81 GETTABLEKS                       R10 R10 K7 ["getParameterWireInputPinId"]
       83 MOVE                             R11 R9
       84 CALL                             R10 1 1
       85 OR                               R11 R10 R9
       86 GETUPVAL                         R12 7
       87 MOVE                             R13 R0
       88 CALL                             R12 1 1
       89 GETUPVAL                         R13 8
       90 CALL                             R13 0 1
       91 JUMPIFNOT                        R13 ; [+12]
       92 GETTABLEKS                       R13 R12 K8 ["InputId"]
       94 JUMPIFEQKNIL                     R13 ; [+9]
       96 GETIMPORT                        R13 K11 [table.clone]
       98 MOVE                             R14 R12
       99 CALL                             R13 1 1
      100 MOVE                             R12 R13
      101 LOADNIL                          R13
      102 SETTABLEKS                       R13 R12 K8 ["InputId"]
      104 LOADK                            R13 K12 ["Output"]
      105 GETUPVAL                         R14 9
      106 JUMPIFNOT                        R14 ; [+5]
      107 JUMPIFNOT                        R6 ; [+4]
      108 GETUPVAL                         R14 9
      109 MOVE                             R15 R0
      110 CALL                             R14 1 1
      111 MOVE                             R13 R14
      112 DUPTABLE                         R14 K21 [{"wireId", "inputNodeId", "inputNodePinId", "outputNodeId", "outputNodePinId", "properties", "targetWireInputPinId", "isValueNodeConnection"}]
      113 GETUPVAL                         R15 10
      114 SETTABLEKS                       R15 R14 K13 ["wireId"]
      116 SETTABLEKS                       R8 R14 K14 ["inputNodeId"]
      118 SETTABLEKS                       R11 R14 K15 ["inputNodePinId"]
      120 SETTABLEKS                       R7 R14 K16 ["outputNodeId"]
      122 SETTABLEKS                       R13 R14 K17 ["outputNodePinId"]
      124 SETTABLEKS                       R12 R14 K18 ["properties"]
      126 SETTABLEKS                       R5 R14 K19 ["targetWireInputPinId"]
      128 SETTABLEKS                       R6 R14 K20 ["isValueNodeConnection"]
      130 RETURN                           R14 1

PROTO_3:
        0 MOVE                             R5 R2
        1 NAMECALL                         R3 R0 K0 ["instanceToId"]
        3 CALL                             R3 2 1
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K1 ["properties"]
        7 GETTABLEKS                       R4 R4 K2 ["observeInstance"]
        9 MOVE                             R5 R2
       10 LOADK                            R6 K3 ["Value"]
       11 CALL                             R4 2 1
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K1 ["properties"]
       15 GETTABLEKS                       R5 R5 K4 ["observeString"]
       17 MOVE                             R6 R2
       18 LOADK                            R7 K5 ["Name"]
       19 CALL                             R5 2 1
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K6 ["observeAttributes"]
       23 MOVE                             R7 R2
       24 CALL                             R6 1 1
       25 GETUPVAL                         R8 2
       26 CALL                             R8 0 1
       27 JUMPIFNOT                        R8 ; [+12]
       28 GETUPVAL                         R7 1
       29 GETTABLEKS                       R7 R7 K7 ["switchMap"]
       31 MOVE                             R8 R4
       32 DUPCLOSURE                       R9 K8 [PROTO_1]
       33 CAPTURE                          UPVAL U3
       34 CAPTURE                          UPVAL U1
       35 CAPTURE                          UPVAL U4
       36 CAPTURE                          UPVAL U0
       37 CAPTURE                          UPVAL U5
       38 CALL                             R7 2 1
       39 JUMP                             ; [+1]
       40 LOADNIL                          R7
       41 GETUPVAL                         R8 5
       42 GETTABLEKS                       R8 R8 K9 ["createComputed"]
       44 NEWCLOSURE                       R9 P1
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R4
       47 CAPTURE                          UPVAL U6
       48 CAPTURE                          UPVAL U3
       49 CAPTURE                          VAL R0
       50 CAPTURE                          VAL R5
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          VAL R6
       53 CAPTURE                          UPVAL U8
       54 CAPTURE                          VAL R7
       55 CAPTURE                          VAL R3
       56 CALL                             R8 1 -1
       57 RETURN                           R8 -1

PROTO_4:
        0 NEWTABLE                         R1 0 1
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 -1
        5 SETLIST                          R1 R2 -1 [1]
        7 RETURN                           R1 1

PROTO_5:
        0 LOADK                            R4 K0 ["ObjectValue"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 FASTCALL2K                       ASSERT R2 K2 ; [+4]
        6 LOADK                            R3 K2 ["Bad ObjectValue"]
        7 GETIMPORT                        R1 K4 [assert]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K5 ["observeWireInfo"]
       13 GETUPVAL                         R2 1
       14 GETUPVAL                         R3 2
       15 MOVE                             R4 R0
       16 CALL                             R1 3 -1
       17 RETURN                           R1 -1

PROTO_6:
        0 NEWTABLE                         R1 0 1
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 -1
        5 SETLIST                          R1 R2 -1 [1]
        7 GETUPVAL                         R2 1
        8 MOVE                             R3 R0
        9 CALL                             R2 1 3
       10 FORGPREP                         R2
       11 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       13 MOVE                             R8 R1
       14 MOVE                             R9 R6
       15 GETIMPORT                        R7 K2 [table.insert]
       17 CALL                             R7 2 0
       18 FORGLOOP                         R2 2 ; [-8]
       20 RETURN                           R1 1

PROTO_7:
        0 LOADK                            R4 K0 ["ObjectValue"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 FASTCALL2K                       ASSERT R2 K2 ; [+4]
        6 LOADK                            R3 K2 ["Bad ObjectValue"]
        7 GETIMPORT                        R1 K4 [assert]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K5 ["observeWireInfo"]
       13 GETUPVAL                         R2 1
       14 GETUPVAL                         R3 2
       15 MOVE                             R4 R0
       16 CALL                             R1 3 1
       17 GETUPVAL                         R2 3
       18 JUMPIF                           R2 ; [+7]
       19 GETUPVAL                         R2 4
       20 GETTABLEKS                       R2 R2 K6 ["createComputed"]
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          VAL R1
       24 CALL                             R2 1 -1
       25 RETURN                           R2 -1
       26 GETUPVAL                         R2 5
       27 GETTABLEKS                       R2 R2 K7 ["observeChildrenWhichIsA"]
       29 MOVE                             R3 R0
       30 LOADK                            R4 K0 ["ObjectValue"]
       31 CALL                             R2 2 1
       32 GETUPVAL                         R3 5
       33 GETTABLEKS                       R3 R3 K8 ["forEach"]
       35 MOVE                             R4 R2
       36 NEWCLOSURE                       R5 P1
       37 CAPTURE                          UPVAL U0
       38 CAPTURE                          UPVAL U1
       39 CAPTURE                          VAL R0
       40 CALL                             R3 2 1
       41 GETUPVAL                         R4 4
       42 GETTABLEKS                       R4 R4 K6 ["createComputed"]
       44 NEWCLOSURE                       R5 P2
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R3
       47 CALL                             R4 1 -1
       48 RETURN                           R4 -1

PROTO_8:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 MOVE                             R7 R6
        7 LOADNIL                          R8
        8 LOADNIL                          R9
        9 FORGPREP                         R7
       10 FASTCALL2                        TABLE_INSERT R1 R11 ; [+5]
       12 MOVE                             R13 R1
       13 MOVE                             R14 R11
       14 GETIMPORT                        R12 K2 [table.insert]
       16 CALL                             R12 2 0
       17 FORGLOOP                         R7 2 ; [-8]
       19 FORGLOOP                         R2 2 ; [-14]
       21 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+6]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["isFeatureMatchNode"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 JUMPIF                           R1 ; [+15]
        9 LOADK                            R4 K1 ["AnimationNodeDefinition"]
       10 NAMECALL                         R2 R0 K2 ["IsA"]
       12 CALL                             R2 2 1
       13 JUMPIF                           R2 ; [+4]
       14 LOADK                            R4 K3 ["Folder"]
       15 NAMECALL                         R2 R0 K2 ["IsA"]
       17 CALL                             R2 2 1
       18 FASTCALL2K                       ASSERT R2 K4 ; [+4]
       20 LOADK                            R3 K4 ["Bad Node Instance Type"]
       21 GETIMPORT                        R1 K6 [assert]
       23 CALL                             R1 2 0
       24 GETUPVAL                         R1 2
       25 CALL                             R1 0 1
       26 JUMPIFNOT                        R1 ; [+4]
       27 LOADK                            R3 K1 ["AnimationNodeDefinition"]
       28 NAMECALL                         R1 R0 K2 ["IsA"]
       30 CALL                             R1 2 1
       31 GETUPVAL                         R2 3
       32 GETTABLEKS                       R2 R2 K7 ["observeChildrenWhichIsA"]
       34 MOVE                             R3 R0
       35 LOADK                            R4 K8 ["ObjectValue"]
       36 CALL                             R2 2 1
       37 GETUPVAL                         R3 3
       38 GETTABLEKS                       R3 R3 K9 ["forEach"]
       40 MOVE                             R4 R2
       41 NEWCLOSURE                       R5 P0
       42 CAPTURE                          UPVAL U4
       43 CAPTURE                          UPVAL U5
       44 CAPTURE                          VAL R0
       45 CAPTURE                          VAL R1
       46 CAPTURE                          UPVAL U6
       47 CAPTURE                          UPVAL U3
       48 CALL                             R3 2 1
       49 GETUPVAL                         R4 6
       50 GETTABLEKS                       R4 R4 K10 ["createComputed"]
       52 NEWCLOSURE                       R5 P1
       53 CAPTURE                          VAL R3
       54 CALL                             R4 1 -1
       55 RETURN                           R4 -1

PROTO_10:
        0 JUMPIF                           R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 NEWTABLE                         R2 0 0
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 1
        9 GETUPVAL                         R2 2
       10 CALL                             R1 1 -1
       11 RETURN                           R1 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["switchMap"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["observeIsFeatureMatchNode"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R0
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETUPVAL                         R2 0
        4 GETTABLE                         R1 R2 R0
        5 RETURN                           R1 1
        6 DUPTABLE                         R1 K6 [{"nodeId", "inputNodesByPinName", "inputNodesByInputId", "outputNodesByPinName", "outgoingWires", "inputLabelNodesByPinName"}]
        7 SETTABLEKS                       R0 R1 K0 ["nodeId"]
        9 NEWTABLE                         R2 0 0
       11 SETTABLEKS                       R2 R1 K1 ["inputNodesByPinName"]
       13 GETUPVAL                         R3 1
       14 CALL                             R3 0 1
       15 JUMPIFNOT                        R3 ; [+3]
       16 NEWTABLE                         R2 0 0
       18 JUMP                             ; [+1]
       19 LOADNIL                          R2
       20 SETTABLEKS                       R2 R1 K2 ["inputNodesByInputId"]
       22 NEWTABLE                         R2 0 0
       24 SETTABLEKS                       R2 R1 K3 ["outputNodesByPinName"]
       26 NEWTABLE                         R2 0 0
       28 SETTABLEKS                       R2 R1 K4 ["outgoingWires"]
       30 NEWTABLE                         R2 0 0
       32 SETTABLEKS                       R2 R1 K5 ["inputLabelNodesByPinName"]
       34 GETUPVAL                         R2 0
       35 SETTABLE                         R1 R2 R0
       36 RETURN                           R1 1

PROTO_13:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 MOVE                             R6 R5
        5 LOADNIL                          R7
        6 LOADNIL                          R8
        7 FORGPREP                         R6
        8 GETTABLEKS                       R11 R10 K0 ["inputNodeId"]
       10 JUMPIFEQKNIL                     R11 ; [+93]
       12 GETUPVAL                         R11 0
       13 GETTABLEKS                       R12 R10 K0 ["inputNodeId"]
       15 CALL                             R11 1 1
       16 GETTABLEKS                       R13 R10 K1 ["outputNodeId"]
       18 JUMPIFNOT                        R13 ; [+5]
       19 GETUPVAL                         R12 0
       20 GETTABLEKS                       R13 R10 K1 ["outputNodeId"]
       22 CALL                             R12 1 1
       23 JUMP                             ; [+1]
       24 LOADNIL                          R12
       25 DUPTABLE                         R13 K7 [{"wireId", "inputNodeId", "inputNodePinId", "outputNodeId", "outputNodePinId", "properties", "isValueNodeConnection"}]
       26 GETTABLEKS                       R14 R10 K2 ["wireId"]
       28 SETTABLEKS                       R14 R13 K2 ["wireId"]
       30 GETTABLEKS                       R14 R10 K0 ["inputNodeId"]
       32 SETTABLEKS                       R14 R13 K0 ["inputNodeId"]
       34 GETTABLEKS                       R14 R10 K3 ["inputNodePinId"]
       36 SETTABLEKS                       R14 R13 K3 ["inputNodePinId"]
       38 GETTABLEKS                       R14 R10 K1 ["outputNodeId"]
       40 SETTABLEKS                       R14 R13 K1 ["outputNodeId"]
       42 GETTABLEKS                       R14 R10 K4 ["outputNodePinId"]
       44 SETTABLEKS                       R14 R13 K4 ["outputNodePinId"]
       46 GETTABLEKS                       R14 R10 K5 ["properties"]
       48 SETTABLEKS                       R14 R13 K5 ["properties"]
       50 GETTABLEKS                       R14 R10 K6 ["isValueNodeConnection"]
       52 SETTABLEKS                       R14 R13 K6 ["isValueNodeConnection"]
       54 GETTABLEKS                       R14 R10 K8 ["targetWireInputPinId"]
       56 JUMPIFEQKNIL                     R14 ; [+19]
       58 GETTABLEKS                       R14 R10 K3 ["inputNodePinId"]
       60 GETTABLEKS                       R16 R11 K9 ["inputLabelNodesByPinName"]
       62 GETTABLE                         R15 R16 R14
       63 JUMPIF                           R15 ; [+5]
       64 GETTABLEKS                       R15 R11 K9 ["inputLabelNodesByPinName"]
       66 NEWTABLE                         R16 0 0
       68 SETTABLE                         R16 R15 R14
       69 GETTABLEKS                       R16 R11 K9 ["inputLabelNodesByPinName"]
       71 GETTABLE                         R15 R16 R14
       72 GETTABLEKS                       R16 R10 K8 ["targetWireInputPinId"]
       74 SETTABLE                         R13 R15 R16
       75 JUMP                             ; [+11]
       76 GETTABLEKS                       R14 R11 K10 ["inputNodesByPinName"]
       78 GETTABLEKS                       R15 R10 K3 ["inputNodePinId"]
       80 SETTABLE                         R13 R14 R15
       81 GETTABLEKS                       R14 R11 K11 ["inputNodesByInputId"]
       83 JUMPIFNOT                        R14 ; [+3]
       84 GETTABLEKS                       R15 R10 K2 ["wireId"]
       86 SETTABLE                         R13 R14 R15
       87 JUMPIFNOT                        R12 ; [+16]
       88 GETTABLEKS                       R14 R12 K12 ["outputNodesByPinName"]
       90 GETTABLEKS                       R15 R10 K4 ["outputNodePinId"]
       92 SETTABLE                         R13 R14 R15
       93 GETUPVAL                         R14 1
       94 CALL                             R14 0 1
       95 JUMPIFNOT                        R14 ; [+8]
       96 GETTABLEKS                       R15 R12 K13 ["outgoingWires"]
       98 FASTCALL2                        TABLE_INSERT R15 R13 ; [+4]
      100 MOVE                             R16 R13
      101 GETIMPORT                        R14 K16 [table.insert]
      103 CALL                             R14 2 0
      104 FORGLOOP                         R6 2 ; [-97]
      106 FORGLOOP                         R1 2 ; [-103]
      108 RETURN                           R0 0

PROTO_14:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R0
        7 CALL                             R3 1 1
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R1
       10 CAPTURE                          UPVAL U2
       11 NEWCLOSURE                       R5 P1
       12 CAPTURE                          VAL R4
       13 CAPTURE                          UPVAL U3
       14 MOVE                             R6 R5
       15 MOVE                             R7 R2
       16 CALL                             R6 1 0
       17 MOVE                             R6 R5
       18 MOVE                             R7 R3
       19 CALL                             R6 1 0
       20 GETUPVAL                         R6 4
       21 JUMPIFNOT                        R6 ; [+5]
       22 MOVE                             R6 R5
       23 GETUPVAL                         R7 4
       24 MOVE                             R8 R0
       25 CALL                             R7 1 -1
       26 CALL                             R6 -1 0
       27 MOVE                             R6 R1
       28 LOADNIL                          R7
       29 LOADNIL                          R8
       30 FORGPREP                         R6
       31 GETIMPORT                        R11 K2 [table.freeze]
       33 MOVE                             R12 R10
       34 CALL                             R11 1 0
       35 FORGLOOP                         R6 2 ; [-5]
       37 GETIMPORT                        R6 K2 [table.freeze]
       39 MOVE                             R7 R1
       40 CALL                             R6 1 -1
       41 RETURN                           R6 -1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["observeChildrenWhichIsA"]
        3 MOVE                             R3 R1
        4 LOADK                            R4 K1 ["AnimationNodeDefinition"]
        5 CALL                             R2 2 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["observeParameterNodeInstances"]
        9 MOVE                             R4 R1
       10 CALL                             R3 1 1
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U6
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K3 ["forEach"]
       22 MOVE                             R6 R2
       23 MOVE                             R7 R4
       24 CALL                             R5 2 1
       25 GETUPVAL                         R6 0
       26 GETTABLEKS                       R6 R6 K3 ["forEach"]
       28 MOVE                             R7 R3
       29 MOVE                             R8 R4
       30 CALL                             R6 2 1
       31 GETUPVAL                         R8 2
       32 CALL                             R8 0 1
       33 JUMPIFNOT                        R8 ; [+15]
       34 GETUPVAL                         R7 0
       35 GETTABLEKS                       R7 R7 K3 ["forEach"]
       37 GETUPVAL                         R8 0
       38 GETTABLEKS                       R8 R8 K0 ["observeChildrenWhichIsA"]
       40 MOVE                             R9 R1
       41 LOADK                            R10 K4 ["AnimationValueNodeDefinition"]
       42 CALL                             R8 2 1
       43 NEWCLOSURE                       R9 P1
       44 CAPTURE                          UPVAL U0
       45 CAPTURE                          UPVAL U3
       46 CAPTURE                          VAL R4
       47 CALL                             R7 2 1
       48 JUMP                             ; [+1]
       49 LOADNIL                          R7
       50 GETUPVAL                         R8 6
       51 GETTABLEKS                       R8 R8 K5 ["createComputed"]
       53 NEWCLOSURE                       R9 P2
       54 CAPTURE                          VAL R5
       55 CAPTURE                          VAL R6
       56 CAPTURE                          UPVAL U7
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          VAL R7
       59 CALL                             R8 1 -1
       60 RETURN                           R8 -1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADNIL                          R2
        4 MOVE                             R3 R1
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETIMPORT                        R10 K1 [game]
       10 NAMECALL                         R8 R6 K2 ["IsDescendantOf"]
       12 CALL                             R8 2 1
       13 JUMPIFNOT                        R8 ; [+49]
       14 GETUPVAL                         R10 1
       15 NAMECALL                         R8 R6 K3 ["IsA"]
       17 CALL                             R8 2 1
       18 JUMPIF                           R8 ; [+12]
       19 GETIMPORT                        R8 K5 [error]
       21 LOADK                            R9 K6 ["Unexpected key in root animations map: \"%*\" (%*)"]
       22 NAMECALL                         R11 R6 K7 ["GetFullName"]
       24 CALL                             R11 1 1
       25 GETTABLEKS                       R12 R6 K8 ["ClassName"]
       27 NAMECALL                         R9 R9 K9 ["format"]
       29 CALL                             R9 3 1
       30 CALL                             R8 1 0
       31 GETUPVAL                         R10 1
       32 NAMECALL                         R8 R7 K3 ["IsA"]
       34 CALL                             R8 2 1
       35 JUMPIFNOT                        R8 ; [+5]
       36 DUPTABLE                         R8 K12 [{["from"] = "graph", ["graph"]}]
       37 SETTABLEKS                       R6 R8 K11 ["graph"]
       39 SETUPVAL                         R8 2
       40 RETURN                           R6 1
       41 GETUPVAL                         R8 2
       42 JUMPIFNOTEQKNIL                  R8 ; [+6]
       44 DUPTABLE                         R8 K14 [{["from"] = "rig", ["graph"]}]
       45 SETTABLEKS                       R6 R8 K11 ["graph"]
       47 MOVE                             R2 R8
       48 JUMP                             ; [+14]
       49 GETUPVAL                         R8 2
       50 GETTABLEKS                       R8 R8 K11 ["graph"]
       52 GETTABLEKS                       R8 R8 K15 ["Parent"]
       54 GETTABLEKS                       R9 R6 K15 ["Parent"]
       56 JUMPIFNOTEQ                      R8 R9 ; [+2]
       58 JUMP                             ; [+4]
       59 DUPTABLE                         R8 K14 [{["from"] = "rig", ["graph"]}]
       60 SETTABLEKS                       R6 R8 K11 ["graph"]
       62 MOVE                             R2 R8
       63 FORGLOOP                         R3 2 ; [-56]
       65 JUMPIFEQKNIL                     R2 ; [+2]
       67 SETUPVAL                         R2 2
       68 GETUPVAL                         R3 2
       69 JUMPIFNOT                        R3 ; [+3]
       70 GETUPVAL                         R3 2
       71 GETTABLEKS                       R3 R3 K11 ["graph"]
       73 RETURN                           R3 1

PROTO_17:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["observeFirstAncestor"]
        4 MOVE                             R2 R0
        5 LOADK                            R3 K1 ["DataModel"]
        6 CALL                             R1 2 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K2 ["of"]
       11 LOADNIL                          R2
       12 CALL                             R1 1 -1
       13 RETURN                           R1 -1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 JUMPIFEQKNIL                     R1 ; [+2]
        8 RETURN                           R2 1
        9 LOADNIL                          R3
       10 RETURN                           R3 1

PROTO_19:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+6]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["getClassName"]
        6 MOVE                             R3 R1
        7 CALL                             R2 1 1
        8 JUMP                             ; [+1]
        9 LOADK                            R2 K1 ["AnimationGraphDefinition"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K2 ["observeRootAnimationsMap"]
       13 MOVE                             R4 R0
       14 MOVE                             R5 R2
       15 CALL                             R3 2 1
       16 LOADNIL                          R4
       17 GETUPVAL                         R5 3
       18 GETTABLEKS                       R5 R5 K3 ["createComputed"]
       20 NEWCLOSURE                       R6 P0
       21 CAPTURE                          VAL R3
       22 CAPTURE                          VAL R2
       23 CAPTURE                          REF R4
       24 CALL                             R5 1 1
       25 GETUPVAL                         R6 4
       26 GETTABLEKS                       R6 R6 K4 ["switchMap"]
       28 MOVE                             R7 R5
       29 DUPCLOSURE                       R8 K5 [PROTO_17]
       30 CAPTURE                          UPVAL U4
       31 CALL                             R6 2 1
       32 GETUPVAL                         R7 3
       33 GETTABLEKS                       R7 R7 K3 ["createComputed"]
       35 NEWCLOSURE                       R8 P2
       36 CAPTURE                          VAL R6
       37 CAPTURE                          VAL R5
       38 CALL                             R7 1 1
       39 CLOSEUPVALS                      R4
       40 RETURN                           R7 1

PROTO_20:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["observeNodeConnectionMap"]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 CALL                             R1 2 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K1 ["of"]
       11 NEWTABLE                         R2 0 0
       13 CALL                             R1 1 -1
       14 RETURN                           R1 -1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 2
        7 MOVE                             R4 R0
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 3
       10 MOVE                             R5 R0
       11 CALL                             R4 1 1
       12 LOADNIL                          R5
       13 NEWTABLE                         R6 0 0
       15 MOVE                             R7 R2
       16 LOADNIL                          R8
       17 LOADNIL                          R9
       18 FORGPREP                         R7
       19 GETTABLEKS                       R13 R11 K0 ["nodeId"]
       21 GETTABLE                         R12 R4 R13
       22 NEWTABLE                         R13 0 0
       24 NEWTABLE                         R14 0 0
       26 NEWTABLE                         R15 0 0
       28 JUMPIFNOT                        R12 ; [+28]
       29 GETTABLEKS                       R16 R12 K1 ["inputNodesByPinName"]
       31 LOADNIL                          R17
       32 LOADNIL                          R18
       33 FORGPREP                         R16
       34 GETTABLEKS                       R21 R20 K2 ["inputNodePinId"]
       36 SETTABLE                         R20 R13 R21
       37 FORGLOOP                         R16 2 ; [-4]
       39 GETTABLEKS                       R16 R12 K3 ["outputNodesByPinName"]
       41 LOADNIL                          R17
       42 LOADNIL                          R18
       43 FORGPREP                         R16
       44 GETTABLEKS                       R21 R20 K4 ["outputNodePinId"]
       46 SETTABLE                         R20 R14 R21
       47 FORGLOOP                         R16 2 ; [-4]
       49 GETTABLEKS                       R16 R12 K5 ["inputLabelNodesByPinName"]
       51 LOADNIL                          R17
       52 LOADNIL                          R18
       53 FORGPREP                         R16
       54 SETTABLE                         R20 R15 R19
       55 FORGLOOP                         R16 2 ; [-2]
       57 LOADNIL                          R16
       58 LOADNIL                          R17
       59 GETUPVAL                         R18 4
       60 CALL                             R18 0 1
       61 JUMPIFNOT                        R18 ; [+98]
       62 JUMPIFNOT                        R12 ; [+3]
       63 GETTABLEKS                       R18 R12 K6 ["inputNodesByInputId"]
       65 JUMPIF                           R18 ; [+2]
       66 NEWTABLE                         R18 0 0
       68 MOVE                             R16 R18
       69 NEWTABLE                         R17 0 0
       71 GETUPVAL                         R18 5
       72 GETTABLEKS                       R20 R11 K0 ["nodeId"]
       74 NAMECALL                         R18 R18 K7 ["idToInstance"]
       76 CALL                             R18 2 1
       77 JUMPIFNOT                        R18 ; [+82]
       78 NEWTABLE                         R19 0 0
       80 NAMECALL                         R20 R18 K8 ["GetChildren"]
       82 CALL                             R20 1 3
       83 FORGPREP                         R20
       84 LOADK                            R27 K9 ["ObjectValue"]
       85 NAMECALL                         R25 R24 K10 ["IsA"]
       87 CALL                             R25 2 1
       88 JUMPIFNOT                        R25 ; [+16]
       89 GETTABLEKS                       R26 R24 K11 ["Name"]
       91 GETTABLE                         R25 R19 R26
       92 JUMPIF                           R25 ; [+5]
       93 NEWTABLE                         R25 0 0
       95 GETTABLEKS                       R26 R24 K11 ["Name"]
       97 SETTABLE                         R25 R19 R26
       98 FASTCALL2                        TABLE_INSERT R25 R24 ; [+5]
      100 MOVE                             R27 R25
      101 MOVE                             R28 R24
      102 GETIMPORT                        R26 K14 [table.insert]
      104 CALL                             R26 2 0
      105 FORGLOOP                         R20 2 ; [-22]
      107 NEWTABLE                         R20 0 0
      109 GETTABLEKS                       R21 R11 K15 ["inputPinIds"]
      111 LOADNIL                          R22
      112 LOADNIL                          R23
      113 FORGPREP                         R21
      114 GETTABLE                         R28 R20 R25
      115 ORK                              R27 R28 K17 [0]
      116 ADDK                             R26 R27 K16 [1]
      117 SETTABLE                         R26 R20 R25
      118 GETTABLE                         R27 R19 R25
      119 MOVE                             R28 R27
      120 JUMPIFNOT                        R28 ; [+1]
      121 GETTABLE                         R28 R27 R26
      122 JUMPIFNOT                        R28 ; [+30]
      123 LOADK                            R31 K9 ["ObjectValue"]
      124 NAMECALL                         R29 R28 K10 ["IsA"]
      126 CALL                             R29 2 1
      127 JUMPIFNOT                        R29 ; [+25]
      128 LOADK                            R31 K18 ["InputId"]
      129 NAMECALL                         R29 R28 K19 ["GetAttribute"]
      131 CALL                             R29 2 1
      132 FASTCALL1                        TYPE R29 ; [+3]
      133 MOVE                             R31 R29
      134 GETIMPORT                        R30 K21 [type]
      136 CALL                             R30 1 1
      137 JUMPIFEQKS                       R30 K22 ["string"] ; [+7]
      139 GETUPVAL                         R30 5
      140 MOVE                             R32 R28
      141 NAMECALL                         R30 R30 K23 ["ensureInputId"]
      143 CALL                             R30 2 1
      144 MOVE                             R29 R30
      145 SETTABLE                         R29 R17 R24
      146 MOVE                             R30 R16
      147 JUMPIFNOT                        R30 ; [+1]
      148 GETTABLE                         R30 R16 R29
      149 JUMPIFNOT                        R30 ; [+8]
      150 SETTABLEKS                       R29 R30 K24 ["inputPinInputId"]
      152 JUMP                             ; [+5]
      153 GETUPVAL                         R29 6
      154 CALL                             R29 0 1
      155 JUMPIFNOT                        R29 ; [+2]
      156 LOADB                            R29 0
      157 SETTABLE                         R29 R17 R24
      158 FORGLOOP                         R21 2 ; [-45]
      160 GETTABLEKS                       R18 R11 K25 ["nodeType"]
      162 GETIMPORT                        R19 K29 [Enum.AnimationNodeType.GraphOutput]
      164 JUMPIFNOTEQ                      R18 R19 ; [+3]
      166 GETTABLEKS                       R5 R11 K0 ["nodeId"]
      168 GETIMPORT                        R18 K31 [table.freeze]
      170 DUPTABLE                         R19 K46 [{["inputPinIds"], ["inputPinInputIds"], ["outputPinToConnectionMap"], ["outgoingWires"], ["inputPinToConnectionMap"], ["inputConnectionsByInputId"], ["inputLabelPinToConnectionMap"], ["className"], ["isValueNode"], ["id"], ["index"] = , ["name"], ["nodeType"], ["props"] = , ["state"] = }]
      171 GETTABLEKS                       R20 R11 K15 ["inputPinIds"]
      173 SETTABLEKS                       R20 R19 K15 ["inputPinIds"]
      175 SETTABLEKS                       R17 R19 K32 ["inputPinInputIds"]
      177 SETTABLEKS                       R14 R19 K33 ["outputPinToConnectionMap"]
      179 GETUPVAL                         R21 7
      180 CALL                             R21 0 1
      181 JUMPIFNOT                        R21 ; [+4]
      182 JUMPIFNOT                        R12 ; [+3]
      183 GETTABLEKS                       R20 R12 K34 ["outgoingWires"]
      185 JUMP                             ; [+1]
      186 LOADNIL                          R20
      187 SETTABLEKS                       R20 R19 K34 ["outgoingWires"]
      189 SETTABLEKS                       R13 R19 K35 ["inputPinToConnectionMap"]
      191 SETTABLEKS                       R16 R19 K36 ["inputConnectionsByInputId"]
      193 SETTABLEKS                       R15 R19 K37 ["inputLabelPinToConnectionMap"]
      195 GETTABLEKS                       R20 R11 K25 ["nodeType"]
      197 GETTABLEKS                       R20 R20 K11 ["Name"]
      199 SETTABLEKS                       R20 R19 K38 ["className"]
      201 GETTABLEKS                       R21 R11 K25 ["nodeType"]
      203 GETTABLEKS                       R21 R21 K47 ["EnumType"]
      205 GETIMPORT                        R22 K49 [Enum.AnimationValueNodeType]
      207 JUMPIFNOTEQ                      R21 R22 ; [+3]
      209 LOADB                            R20 1
      210 JUMP                             ; [+1]
      211 LOADNIL                          R20
      212 SETTABLEKS                       R20 R19 K39 ["isValueNode"]
      214 GETTABLEKS                       R20 R11 K0 ["nodeId"]
      216 SETTABLEKS                       R20 R19 K40 ["id"]
      218 GETTABLEKS                       R20 R11 K43 ["name"]
      220 SETTABLEKS                       R20 R19 K43 ["name"]
      222 GETTABLEKS                       R21 R11 K25 ["nodeType"]
      224 FASTCALL1                        TOSTRING R21 ; [+2]
      225 GETIMPORT                        R20 K51 [tostring]
      227 CALL                             R20 1 1
      228 SETTABLEKS                       R20 R19 K25 ["nodeType"]
      230 CALL                             R18 1 1
      231 GETTABLEKS                       R19 R11 K0 ["nodeId"]
      233 SETTABLE                         R18 R6 R19
      234 FORGLOOP                         R7 2 ; [-216]
      236 MOVE                             R7 R3
      237 LOADNIL                          R8
      238 LOADNIL                          R9
      239 FORGPREP                         R7
      240 GETTABLEKS                       R13 R11 K0 ["nodeId"]
      242 GETTABLE                         R12 R4 R13
      243 NEWTABLE                         R13 0 0
      245 JUMPIFNOT                        R12 ; [+10]
      246 GETTABLEKS                       R14 R12 K3 ["outputNodesByPinName"]
      248 LOADNIL                          R15
      249 LOADNIL                          R16
      250 FORGPREP                         R14
      251 GETTABLEKS                       R19 R18 K4 ["outputNodePinId"]
      253 SETTABLE                         R18 R13 R19
      254 FORGLOOP                         R14 2 ; [-4]
      256 GETIMPORT                        R14 K31 [table.freeze]
      258 DUPTABLE                         R15 K53 [{["inputPinIds"], ["inputPinToConnectionMap"], ["inputLabelPinToConnectionMap"], ["outputPinToConnectionMap"], ["outgoingWires"], ["className"], ["isValueNode"], ["id"], ["nodeType"], ["name"], ["parentId"] = }]
      259 NEWTABLE                         R16 0 0
      261 SETTABLEKS                       R16 R15 K15 ["inputPinIds"]
      263 NEWTABLE                         R16 0 0
      265 SETTABLEKS                       R16 R15 K35 ["inputPinToConnectionMap"]
      267 NEWTABLE                         R16 0 0
      269 SETTABLEKS                       R16 R15 K37 ["inputLabelPinToConnectionMap"]
      271 SETTABLEKS                       R13 R15 K33 ["outputPinToConnectionMap"]
      273 GETUPVAL                         R17 7
      274 CALL                             R17 0 1
      275 JUMPIFNOT                        R17 ; [+4]
      276 JUMPIFNOT                        R12 ; [+3]
      277 GETTABLEKS                       R16 R12 K34 ["outgoingWires"]
      279 JUMP                             ; [+1]
      280 LOADNIL                          R16
      281 SETTABLEKS                       R16 R15 K34 ["outgoingWires"]
      283 GETUPVAL                         R16 8
      284 GETTABLEKS                       R16 R16 K54 ["PARAMETER_NODE_CLASSNAME"]
      286 SETTABLEKS                       R16 R15 K38 ["className"]
      288 GETTABLEKS                       R17 R11 K55 ["parameterType"]
      290 GETUPVAL                         R18 8
      291 GETTABLEKS                       R18 R18 K56 ["EXPRESSION_NODE_CLASSNAME"]
      293 JUMPIFNOTEQ                      R17 R18 ; [+3]
      295 LOADB                            R16 1
      296 JUMP                             ; [+1]
      297 LOADNIL                          R16
      298 SETTABLEKS                       R16 R15 K39 ["isValueNode"]
      300 GETTABLEKS                       R16 R11 K0 ["nodeId"]
      302 SETTABLEKS                       R16 R15 K40 ["id"]
      304 GETTABLEKS                       R16 R11 K55 ["parameterType"]
      306 SETTABLEKS                       R16 R15 K25 ["nodeType"]
      308 GETTABLEKS                       R16 R11 K57 ["parameterData"]
      310 GETTABLEKS                       R16 R16 K58 ["parameterBindingName"]
      312 SETTABLEKS                       R16 R15 K43 ["name"]
      314 CALL                             R14 1 1
      315 GETUPVAL                         R15 9
      316 CALL                             R15 0 1
      317 JUMPIFNOT                        R15 ; [+25]
      318 GETTABLEKS                       R15 R11 K59 ["outputPins"]
      320 JUMPIFEQKNIL                     R15 ; [+22]
      322 GETTABLEKS                       R15 R11 K60 ["valueInputPins"]
      324 JUMPIFEQKNIL                     R15 ; [+18]
      326 GETUPVAL                         R15 10
      327 GETTABLEKS                       R15 R15 K61 ["withWires"]
      329 MOVE                             R16 R14
      330 GETTABLEKS                       R17 R11 K59 ["outputPins"]
      332 GETTABLEKS                       R18 R11 K60 ["valueInputPins"]
      334 MOVE                             R19 R12
      335 GETTABLEKS                       R21 R11 K62 ["tableLoaded"]
      337 JUMPIFEQKB                       R21 TRUE ; [+2]
      339 LOADB                            R20 0 +1
      340 LOADB                            R20 1
      341 CALL                             R15 5 1
      342 MOVE                             R14 R15
      343 GETTABLEKS                       R15 R11 K0 ["nodeId"]
      345 SETTABLE                         R14 R6 R15
      346 FORGLOOP                         R7 2 ; [-107]
      348 GETIMPORT                        R7 K31 [table.freeze]
      350 DUPTABLE                         R8 K66 [{"graphInstanceId", "lookup", "output"}]
      351 JUMPIFNOT                        R1 ; [+6]
      352 GETUPVAL                         R9 5
      353 MOVE                             R11 R1
      354 NAMECALL                         R9 R9 K67 ["instanceToId"]
      356 CALL                             R9 2 1
      357 JUMP                             ; [+1]
      358 LOADNIL                          R9
      359 SETTABLEKS                       R9 R8 K63 ["graphInstanceId"]
      361 GETIMPORT                        R9 K31 [table.freeze]
      363 MOVE                             R10 R6
      364 CALL                             R9 1 1
      365 SETTABLEKS                       R9 R8 K64 ["lookup"]
      367 SETTABLEKS                       R5 R8 K65 ["output"]
      369 CALL                             R7 1 -1
      370 RETURN                           R7 -1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 0 0
        5 GETTABLEKS                       R3 R1 K0 ["lookup"]
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETTABLEKS                       R10 R7 K1 ["id"]
       12 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       14 MOVE                             R9 R2
       15 GETIMPORT                        R8 K4 [table.insert]
       17 CALL                             R8 2 0
       18 FORGLOOP                         R3 2 ; [-9]
       20 GETIMPORT                        R3 K6 [table.freeze]
       22 MOVE                             R4 R2
       23 CALL                             R3 1 -1
       24 RETURN                           R3 -1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 DUPTABLE                         R2 K2 [{"nodeProps", "nodeId"}]
        4 SETTABLEKS                       R1 R2 K0 ["nodeProps"]
        6 GETUPVAL                         R3 1
        7 SETTABLEKS                       R3 R2 K1 ["nodeId"]
        9 RETURN                           R2 1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["idToInstance"]
        4 CALL                             R1 2 1
        5 JUMPIFNOT                        R1 ; [+10]
        6 LOADK                            R4 K1 ["AnimationNodeDefinition"]
        7 NAMECALL                         R2 R1 K2 ["IsA"]
        9 CALL                             R2 2 1
       10 JUMPIF                           R2 ; [+11]
       11 LOADK                            R4 K3 ["AnimationValueNodeDefinition"]
       12 NAMECALL                         R2 R1 K2 ["IsA"]
       14 CALL                             R2 2 1
       15 JUMPIF                           R2 ; [+6]
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K4 ["of"]
       19 LOADNIL                          R3
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K5 ["observeNodeProps"]
       25 MOVE                             R3 R1
       26 GETUPVAL                         R4 0
       27 CALL                             R2 2 1
       28 GETUPVAL                         R3 3
       29 GETTABLEKS                       R3 R3 K6 ["createComputed"]
       31 NEWCLOSURE                       R4 P0
       32 CAPTURE                          VAL R2
       33 CAPTURE                          VAL R0
       34 CALL                             R3 1 -1
       35 RETURN                           R3 -1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 0 0
        5 MOVE                             R3 R1
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 JUMPIFEQKNIL                     R7 ; [+10]
       11 GETTABLEKS                       R8 R7 K0 ["nodeProps"]
       13 JUMPIFEQKNIL                     R8 ; [+6]
       15 GETTABLEKS                       R8 R7 K1 ["nodeId"]
       17 GETTABLEKS                       R9 R7 K0 ["nodeProps"]
       19 SETTABLE                         R9 R2 R8
       20 FORGLOOP                         R3 2 ; [-12]
       22 RETURN                           R2 1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 2
        7 MOVE                             R4 R0
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 3
       10 MOVE                             R5 R0
       11 CALL                             R4 1 1
       12 GETIMPORT                        R5 K2 [table.freeze]
       14 DUPTABLE                         R6 K7 [{"graphPayloadMap", "renderInfoMap", "connectionMap", "graphNodeProps"}]
       15 SETTABLEKS                       R2 R6 K3 ["graphPayloadMap"]
       17 SETTABLEKS                       R3 R6 K4 ["renderInfoMap"]
       19 SETTABLEKS                       R1 R6 K5 ["connectionMap"]
       21 SETTABLEKS                       R4 R6 K6 ["graphNodeProps"]
       23 CALL                             R5 1 -1
       24 RETURN                           R5 -1

PROTO_27:
        0 JUMPIFNOT                        R3 ; [+3]
        1 GETTABLEKS                       R4 R3 K0 ["skipParameterLayoutConversion"]
        3 JUMPIF                           R4 ; [+6]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K1 ["observeGraphWithConvertedParameterLayout"]
        7 MOVE                             R5 R2
        8 CALL                             R4 1 1
        9 MOVE                             R2 R4
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K2 ["switchMap"]
       13 MOVE                             R5 R2
       14 NEWCLOSURE                       R6 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U1
       18 CALL                             R4 2 1
       19 GETUPVAL                         R5 3
       20 GETTABLEKS                       R5 R5 K3 ["observeNodeInfoLookupList"]
       22 MOVE                             R6 R0
       23 MOVE                             R7 R2
       24 CALL                             R5 2 1
       25 GETUPVAL                         R6 3
       26 GETTABLEKS                       R6 R6 K4 ["observeParameterNodeInfoLookupList"]
       28 MOVE                             R7 R0
       29 MOVE                             R8 R2
       30 GETUPVAL                         R10 4
       31 CALL                             R10 0 1
       32 JUMPIFNOT                        R10 ; [+4]
       33 JUMPIFNOT                        R3 ; [+3]
       34 GETTABLEKS                       R9 R3 K5 ["skipFeatureMatchNodes"]
       36 JUMP                             ; [+1]
       37 LOADNIL                          R9
       38 CALL                             R6 3 1
       39 GETUPVAL                         R7 5
       40 GETTABLEKS                       R7 R7 K6 ["createComputed"]
       42 NEWCLOSURE                       R8 P1
       43 CAPTURE                          REF R2
       44 CAPTURE                          VAL R5
       45 CAPTURE                          VAL R6
       46 CAPTURE                          VAL R4
       47 CAPTURE                          UPVAL U6
       48 CAPTURE                          VAL R0
       49 CAPTURE                          UPVAL U7
       50 CAPTURE                          UPVAL U8
       51 CAPTURE                          UPVAL U9
       52 CAPTURE                          UPVAL U4
       53 CAPTURE                          UPVAL U10
       54 CALL                             R7 1 1
       55 GETUPVAL                         R8 5
       56 GETTABLEKS                       R8 R8 K6 ["createComputed"]
       58 NEWCLOSURE                       R9 P2
       59 CAPTURE                          VAL R7
       60 CALL                             R8 1 1
       61 GETUPVAL                         R9 3
       62 GETTABLEKS                       R9 R9 K7 ["observeRenderInfoMap"]
       64 MOVE                             R10 R0
       65 MOVE                             R11 R1
       66 MOVE                             R12 R8
       67 CALL                             R9 3 1
       68 GETUPVAL                         R10 1
       69 GETTABLEKS                       R10 R10 K8 ["forEach"]
       71 MOVE                             R11 R8
       72 NEWCLOSURE                       R12 P3
       73 CAPTURE                          VAL R0
       74 CAPTURE                          UPVAL U1
       75 CAPTURE                          UPVAL U3
       76 CAPTURE                          UPVAL U5
       77 CALL                             R10 2 1
       78 GETUPVAL                         R11 5
       79 GETTABLEKS                       R11 R11 K6 ["createComputed"]
       81 NEWCLOSURE                       R12 P4
       82 CAPTURE                          VAL R10
       83 CALL                             R11 1 1
       84 GETUPVAL                         R12 5
       85 GETTABLEKS                       R12 R12 K6 ["createComputed"]
       87 NEWCLOSURE                       R13 P5
       88 CAPTURE                          VAL R4
       89 CAPTURE                          VAL R7
       90 CAPTURE                          VAL R9
       91 CAPTURE                          VAL R11
       92 CALL                             R12 1 -1
       93 CLOSEUPVALS                      R2
       94 RETURN                           R12 -1

PROTO_28:
        0 LOADK                            R2 K0 [Infinity]
        1 LOADK                            R3 K0 [Infinity]
        2 LOADK                            R4 K1 [-Infinity]
        3 LOADK                            R5 K1 [-Infinity]
        4 GETTABLEKS                       R6 R1 K2 ["lookup"]
        6 LOADNIL                          R7
        7 LOADNIL                          R8
        8 FORGPREP                         R6
        9 GETTABLEKS                       R12 R10 K3 ["id"]
       11 GETTABLE                         R11 R0 R12
       12 JUMPIFNOT                        R11 ; [+59]
       13 GETTABLEKS                       R12 R11 K4 ["position"]
       15 JUMPIFNOT                        R12 ; [+56]
       16 GETTABLEKS                       R12 R11 K5 ["size"]
       18 JUMPIFNOT                        R12 ; [+53]
       19 GETTABLEKS                       R12 R11 K4 ["position"]
       21 GETTABLEKS                       R14 R11 K4 ["position"]
       23 GETIMPORT                        R15 K8 [Vector2.new]
       25 GETTABLEKS                       R16 R11 K5 ["size"]
       27 GETTABLEKS                       R16 R16 K9 ["X"]
       29 GETTABLEKS                       R18 R11 K5 ["size"]
       31 GETTABLEKS                       R18 R18 K10 ["Y"]
       33 MINUS                            R17 R18
       34 CALL                             R15 2 1
       35 ADD                              R13 R14 R15
       36 GETTABLEKS                       R16 R12 K9 ["X"]
       38 FASTCALL2                        MATH_MIN R2 R16 ; [+4]
       40 MOVE                             R15 R2
       41 GETIMPORT                        R14 K13 [math.min]
       43 CALL                             R14 2 1
       44 MOVE                             R2 R14
       45 GETTABLEKS                       R16 R12 K10 ["Y"]
       47 FASTCALL2                        MATH_MIN R3 R16 ; [+4]
       49 MOVE                             R15 R3
       50 GETIMPORT                        R14 K13 [math.min]
       52 CALL                             R14 2 1
       53 MOVE                             R3 R14
       54 GETTABLEKS                       R16 R13 K9 ["X"]
       56 FASTCALL2                        MATH_MAX R4 R16 ; [+4]
       58 MOVE                             R15 R4
       59 GETIMPORT                        R14 K15 [math.max]
       61 CALL                             R14 2 1
       62 MOVE                             R4 R14
       63 GETTABLEKS                       R16 R13 K10 ["Y"]
       65 FASTCALL2                        MATH_MAX R5 R16 ; [+4]
       67 MOVE                             R15 R5
       68 GETIMPORT                        R14 K15 [math.max]
       70 CALL                             R14 2 1
       71 MOVE                             R5 R14
       72 FORGLOOP                         R6 2 ; [-64]
       74 JUMPIFLT                         R4 R2 ; [+3]
       76 JUMPIFNOTLT                      R5 R3 ; [+9]
       78 GETIMPORT                        R6 K17 [Rect.new]
       80 LOADN                            R7 0
       81 LOADN                            R8 0
       82 LOADN                            R9 0
       83 LOADN                            R10 0
       84 CALL                             R6 4 -1
       85 RETURN                           R6 -1
       86 GETIMPORT                        R6 K17 [Rect.new]
       88 MOVE                             R7 R2
       89 MOVE                             R8 R3
       90 MOVE                             R9 R4
       91 MOVE                             R10 R5
       92 CALL                             R6 4 1
       93 RETURN                           R6 1

PROTO_29:
        0 NEWTABLE                         R1 0 0
        2 NAMECALL                         R2 R0 K0 ["GetAttributes"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 LOADK                            R9 K1 ["%*=%*:%*"]
        7 MOVE                             R11 R5
        8 FASTCALL1                        TYPEOF R6 ; [+3]
        9 MOVE                             R13 R6
       10 GETIMPORT                        R12 K3 [typeof]
       12 CALL                             R12 1 1
       13 FASTCALL1                        TOSTRING R6 ; [+3]
       14 MOVE                             R14 R6
       15 GETIMPORT                        R13 K5 [tostring]
       17 CALL                             R13 1 1
       18 NAMECALL                         R9 R9 K6 ["format"]
       20 CALL                             R9 4 1
       21 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       23 MOVE                             R8 R1
       24 GETIMPORT                        R7 K9 [table.insert]
       26 CALL                             R7 2 0
       27 FORGLOOP                         R2 2 ; [-22]
       29 GETIMPORT                        R2 K11 [table.sort]
       31 MOVE                             R3 R1
       32 CALL                             R2 1 0
       33 GETIMPORT                        R2 K13 [table.concat]
       35 MOVE                             R3 R1
       36 LOADK                            R4 K14 [","]
       37 CALL                             R2 2 -1
       38 RETURN                           R2 -1

PROTO_30:
        0 NEWTABLE                         R4 0 0
        2 NEWTABLE                         R5 0 0
        4 NAMECALL                         R6 R1 K0 ["GetChildren"]
        6 CALL                             R6 1 3
        7 FORGPREP                         R6
        8 LOADK                            R13 K1 ["ObjectValue"]
        9 NAMECALL                         R11 R10 K2 ["IsA"]
       11 CALL                             R11 2 1
       12 JUMPIFNOT                        R11 ; [+15]
       13 FASTCALL2                        TABLE_INSERT R4 R10 ; [+5]
       15 MOVE                             R12 R4
       16 MOVE                             R13 R10
       17 GETIMPORT                        R11 K5 [table.insert]
       19 CALL                             R11 2 0
       20 GETTABLEKS                       R11 R10 K6 ["Name"]
       22 GETTABLEKS                       R15 R10 K6 ["Name"]
       24 GETTABLE                         R14 R5 R15
       25 ORK                              R13 R14 K8 [0]
       26 ADDK                             R12 R13 K7 [1]
       27 SETTABLE                         R12 R5 R11
       28 FORGLOOP                         R6 2 ; [-21]
       30 MOVE                             R6 R4
       31 LOADNIL                          R7
       32 LOADNIL                          R8
       33 FORGPREP                         R6
       34 LOADK                            R11 K9 ["%*/%*"]
       35 MOVE                             R13 R2
       36 GETTABLEKS                       R14 R10 K6 ["Name"]
       38 NAMECALL                         R11 R11 K10 ["format"]
       40 CALL                             R11 3 1
       41 GETTABLEKS                       R12 R10 K11 ["Value"]
       43 JUMPIFNOT                        R12 ; [+5]
       44 MOVE                             R15 R12
       45 NAMECALL                         R13 R3 K12 ["instanceToId"]
       47 CALL                             R13 2 1
       48 JUMP                             ; [+1]
       49 LOADK                            R13 K13 [""]
       50 GETTABLEKS                       R16 R10 K6 ["Name"]
       52 GETTABLE                         R15 R5 R16
       53 LOADN                            R16 1
       54 JUMPIFNOTLT                      R16 R15 ; [+7]
       56 GETUPVAL                         R14 0
       57 GETTABLEKS                       R14 R14 K14 ["_getAttributesStructure"]
       59 MOVE                             R15 R10
       60 CALL                             R14 1 1
       61 JUMP                             ; [+1]
       62 LOADK                            R14 K13 [""]
       63 LOADK                            R17 K15 ["%*>%*>%*"]
       64 MOVE                             R19 R11
       65 MOVE                             R20 R13
       66 MOVE                             R21 R14
       67 NAMECALL                         R17 R17 K10 ["format"]
       69 CALL                             R17 4 1
       70 FASTCALL2                        TABLE_INSERT R0 R17 ; [+4]
       72 MOVE                             R16 R0
       73 GETIMPORT                        R15 K5 [table.insert]
       75 CALL                             R15 2 0
       76 GETUPVAL                         R15 0
       77 GETTABLEKS                       R15 R15 K16 ["_appendWireStructure"]
       79 MOVE                             R16 R0
       80 MOVE                             R17 R10
       81 MOVE                             R18 R11
       82 MOVE                             R19 R3
       83 CALL                             R15 4 0
       84 FORGLOOP                         R6 2 ; [-51]
       86 RETURN                           R0 0

PROTO_31:
        0 NEWTABLE                         R2 0 0
        2 JUMPIFNOT                        R0 ; [+9]
        3 GETTABLEKS                       R4 R0 K0 ["graphInstanceId"]
        5 JUMPIFNOT                        R4 ; [+6]
        6 GETTABLEKS                       R5 R0 K0 ["graphInstanceId"]
        8 NAMECALL                         R3 R1 K1 ["idToInstance"]
       10 CALL                             R3 2 1
       11 JUMP                             ; [+1]
       12 LOADNIL                          R3
       13 JUMPIFNOT                        R3 ; [+79]
       14 NAMECALL                         R4 R3 K2 ["GetChildren"]
       16 CALL                             R4 1 3
       17 FORGPREP                         R4
       18 LOADK                            R11 K3 ["AnimationNodeDefinition"]
       19 NAMECALL                         R9 R8 K4 ["IsA"]
       21 CALL                             R9 2 1
       22 JUMPIFNOT                        R9 ; [+36]
       23 MOVE                             R11 R8
       24 NAMECALL                         R9 R1 K5 ["instanceToId"]
       26 CALL                             R9 2 1
       27 GETIMPORT                        R10 K8 [table.concat]
       29 NAMECALL                         R11 R8 K9 ["GetOrderedInputPinNames"]
       31 CALL                             R11 1 1
       32 LOADK                            R12 K10 [","]
       33 CALL                             R10 2 1
       34 LOADK                            R13 K11 ["%*:%*:%*"]
       35 MOVE                             R15 R9
       36 GETTABLEKS                       R16 R8 K12 ["NodeType"]
       38 GETTABLEKS                       R16 R16 K13 ["Name"]
       40 MOVE                             R17 R10
       41 NAMECALL                         R13 R13 K14 ["format"]
       43 CALL                             R13 4 1
       44 FASTCALL2                        TABLE_INSERT R2 R13 ; [+4]
       46 MOVE                             R12 R2
       47 GETIMPORT                        R11 K16 [table.insert]
       49 CALL                             R11 2 0
       50 GETUPVAL                         R11 0
       51 GETTABLEKS                       R11 R11 K17 ["_appendWireStructure"]
       53 MOVE                             R12 R2
       54 MOVE                             R13 R8
       55 MOVE                             R14 R9
       56 MOVE                             R15 R1
       57 CALL                             R11 4 0
       58 JUMP                             ; [+32]
       59 LOADK                            R11 K18 ["AnimationValueNodeDefinition"]
       60 NAMECALL                         R9 R8 K4 ["IsA"]
       62 CALL                             R9 2 1
       63 JUMPIFNOT                        R9 ; [+27]
       64 MOVE                             R11 R8
       65 NAMECALL                         R9 R1 K5 ["instanceToId"]
       67 CALL                             R9 2 1
       68 LOADK                            R12 K19 ["%*:%*"]
       69 MOVE                             R14 R9
       70 GETTABLEKS                       R15 R8 K12 ["NodeType"]
       72 GETTABLEKS                       R15 R15 K13 ["Name"]
       74 NAMECALL                         R12 R12 K14 ["format"]
       76 CALL                             R12 3 1
       77 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       79 MOVE                             R11 R2
       80 GETIMPORT                        R10 K16 [table.insert]
       82 CALL                             R10 2 0
       83 GETUPVAL                         R10 0
       84 GETTABLEKS                       R10 R10 K17 ["_appendWireStructure"]
       86 MOVE                             R11 R2
       87 MOVE                             R12 R8
       88 MOVE                             R13 R9
       89 MOVE                             R14 R1
       90 CALL                             R10 4 0
       91 FORGLOOP                         R4 2 ; [-74]
       93 JUMPIFNOT                        R0 ; [+30]
       94 GETTABLEKS                       R4 R0 K20 ["lookup"]
       96 LOADNIL                          R5
       97 LOADNIL                          R6
       98 FORGPREP                         R4
       99 GETTABLEKS                       R9 R8 K21 ["className"]
      101 GETUPVAL                         R10 1
      102 GETTABLEKS                       R10 R10 K22 ["PARAMETER_NODE_CLASSNAME"]
      104 JUMPIFNOTEQ                      R9 R10 ; [+17]
      106 LOADK                            R11 K11 ["%*:%*:%*"]
      107 MOVE                             R13 R7
      108 GETTABLEKS                       R14 R8 K23 ["nodeType"]
      110 GETTABLEKS                       R16 R8 K25 ["name"]
      112 ORK                              R15 R16 K24 [""]
      113 NAMECALL                         R11 R11 K14 ["format"]
      115 CALL                             R11 4 1
      116 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
      118 MOVE                             R10 R2
      119 GETIMPORT                        R9 K16 [table.insert]
      121 CALL                             R9 2 0
      122 FORGLOOP                         R4 2 ; [-24]
      124 GETIMPORT                        R4 K27 [table.sort]
      126 MOVE                             R5 R2
      127 CALL                             R4 1 0
      128 GETIMPORT                        R4 K8 [table.concat]
      130 MOVE                             R5 R2
      131 LOADK                            R6 K28 ["\n"]
      132 CALL                             R4 2 -1
      133 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["Constants"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Contexts"]
       18 GETTABLEKS                       R3 R3 K9 ["NativeGraphContext"]
       20 GETTABLEKS                       R3 R3 K10 ["FeatureMatchNodeUtils"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["Instances"]
       29 GETTABLEKS                       R4 R4 K12 ["InstanceRegistry"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Util"]
       36 GETTABLEKS                       R5 R5 K11 ["Instances"]
       38 GETTABLEKS                       R5 R5 K13 ["InstanceSelectionRegistry"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETIMPORT                        R6 K1 [script]
       45 GETTABLEKS                       R6 R6 K14 ["Parent"]
       47 GETTABLEKS                       R6 R6 K15 ["NativeNodeObserveUtils"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETIMPORT                        R7 K1 [script]
       54 GETTABLEKS                       R7 R7 K14 ["Parent"]
       56 GETTABLEKS                       R7 R7 K16 ["NativeParameterLayoutUtils"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETIMPORT                        R8 K1 [script]
       63 GETTABLEKS                       R8 R8 K14 ["Parent"]
       65 GETTABLEKS                       R8 R8 K17 ["NativeParameterUtils"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETIMPORT                        R9 K1 [script]
       72 GETTABLEKS                       R9 R9 K14 ["Parent"]
       74 GETTABLEKS                       R9 R9 K18 ["NativeValueNodeUtils"]
       76 CALL                             R8 1 1
       77 GETIMPORT                        R9 K5 [require]
       79 GETTABLEKS                       R10 R0 K14 ["Parent"]
       81 GETTABLEKS                       R10 R10 K19 ["NodeGraphing"]
       83 CALL                             R9 1 1
       84 GETIMPORT                        R10 K5 [require]
       86 GETTABLEKS                       R11 R0 K20 ["NodeViewTypes"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K8 ["Contexts"]
       93 GETTABLEKS                       R12 R12 K21 ["OpenableAssetTypeContext"]
       95 GETTABLEKS                       R12 R12 K22 ["OpenableAssetTypeUtils"]
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K5 [require]
      100 GETTABLEKS                       R13 R0 K6 ["Util"]
      102 GETTABLEKS                       R13 R13 K23 ["Signals"]
      104 GETTABLEKS                       R13 R13 K24 ["Experimental"]
      106 GETTABLEKS                       R13 R13 K25 ["SignalExperimentalUtils"]
      108 CALL                             R12 1 1
      109 GETIMPORT                        R13 K5 [require]
      111 GETTABLEKS                       R14 R0 K14 ["Parent"]
      113 GETTABLEKS                       R14 R14 K23 ["Signals"]
      115 CALL                             R13 1 1
      116 GETIMPORT                        R14 K5 [require]
      118 GETTABLEKS                       R15 R0 K6 ["Util"]
      120 GETTABLEKS                       R15 R15 K23 ["Signals"]
      122 GETTABLEKS                       R15 R15 K26 ["SignalsAnimationUtils"]
      124 CALL                             R14 1 1
      125 GETIMPORT                        R15 K5 [require]
      127 GETTABLEKS                       R16 R0 K6 ["Util"]
      129 GETTABLEKS                       R16 R16 K23 ["Signals"]
      131 GETTABLEKS                       R16 R16 K27 ["SignalsInstanceUtils"]
      133 CALL                             R15 1 1
      134 GETIMPORT                        R16 K5 [require]
      136 GETTABLEKS                       R17 R0 K6 ["Util"]
      138 GETTABLEKS                       R17 R17 K23 ["Signals"]
      140 GETTABLEKS                       R17 R17 K28 ["TypedInstanceSignals"]
      142 CALL                             R16 1 1
      143 GETIMPORT                        R17 K5 [require]
      145 GETTABLEKS                       R18 R0 K29 ["Types"]
      147 CALL                             R17 1 1
      148 GETIMPORT                        R18 K5 [require]
      150 GETTABLEKS                       R19 R0 K30 ["Flags"]
      152 GETTABLEKS                       R19 R19 K31 ["getEngineFeatureAnimGraphCompositeNode"]
      154 CALL                             R18 1 1
      155 GETIMPORT                        R19 K5 [require]
      157 GETTABLEKS                       R20 R0 K30 ["Flags"]
      159 GETTABLEKS                       R20 R20 K32 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
      161 CALL                             R19 1 1
      162 GETIMPORT                        R20 K5 [require]
      164 GETTABLEKS                       R21 R0 K30 ["Flags"]
      166 GETTABLEKS                       R21 R21 K33 ["getFFlagAnimGraphUIEnableValueNodes"]
      168 CALL                             R20 1 1
      169 GETIMPORT                        R21 K5 [require]
      171 GETTABLEKS                       R22 R0 K30 ["Flags"]
      173 GETTABLEKS                       R22 R22 K34 ["getFFlagAnimGraphUIInputIds"]
      175 CALL                             R21 1 1
      176 GETIMPORT                        R22 K5 [require]
      178 GETTABLEKS                       R23 R0 K30 ["Flags"]
      180 GETTABLEKS                       R23 R23 K35 ["getFFlagAnimationEditorAnimationTypes"]
      182 CALL                             R22 1 1
      183 NEWTABLE                         R23 8 0
      185 DUPCLOSURE                       R24 K36 [PROTO_3]
      186 CAPTURE                          VAL R16
      187 CAPTURE                          VAL R15
      188 CAPTURE                          VAL R19
      189 CAPTURE                          VAL R8
      190 CAPTURE                          VAL R2
      191 CAPTURE                          VAL R12
      192 CAPTURE                          VAL R20
      193 CAPTURE                          VAL R7
      194 CAPTURE                          VAL R21
      195 SETTABLEKS                       R24 R23 K37 ["observeWireInfo"]
      197 DUPCLOSURE                       R24 K38 [PROTO_15]
      198 CAPTURE                          VAL R15
      199 CAPTURE                          VAL R5
      200 CAPTURE                          VAL R19
      201 CAPTURE                          VAL R2
      202 CAPTURE                          VAL R20
      203 CAPTURE                          VAL R23
      204 CAPTURE                          VAL R12
      205 CAPTURE                          VAL R21
      206 SETTABLEKS                       R24 R23 K39 ["observeNodeConnectionMap"]
      208 DUPCLOSURE                       R24 K40 [PROTO_19]
      209 CAPTURE                          VAL R22
      210 CAPTURE                          VAL R11
      211 CAPTURE                          VAL R14
      212 CAPTURE                          VAL R12
      213 CAPTURE                          VAL R15
      214 SETTABLEKS                       R24 R23 K41 ["observeEditingAnimationGraphDefinition"]
      216 DUPCLOSURE                       R24 K42 [PROTO_27]
      217 CAPTURE                          VAL R6
      218 CAPTURE                          VAL R15
      219 CAPTURE                          VAL R23
      220 CAPTURE                          VAL R5
      221 CAPTURE                          VAL R19
      222 CAPTURE                          VAL R12
      223 CAPTURE                          VAL R21
      224 CAPTURE                          VAL R18
      225 CAPTURE                          VAL R20
      226 CAPTURE                          VAL R1
      227 CAPTURE                          VAL R2
      228 SETTABLEKS                       R24 R23 K43 ["observeGraphState"]
      230 DUPCLOSURE                       R24 K44 [PROTO_28]
      231 SETTABLEKS                       R24 R23 K45 ["fitGraphRect"]
      233 DUPCLOSURE                       R24 K46 [PROTO_29]
      234 SETTABLEKS                       R24 R23 K47 ["_getAttributesStructure"]
      236 DUPCLOSURE                       R24 K48 [PROTO_30]
      237 CAPTURE                          VAL R23
      238 SETTABLEKS                       R24 R23 K49 ["_appendWireStructure"]
      240 DUPCLOSURE                       R24 K50 [PROTO_31]
      241 CAPTURE                          VAL R23
      242 CAPTURE                          VAL R1
      243 SETTABLEKS                       R24 R23 K51 ["getGraphStructureKey"]
      245 RETURN                           R23 1
