PROTO_0:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K3 ["getFixedInputNames"]
        7 MOVE                             R4 R1
        8 CALL                             R3 1 3
        9 FORGPREP                         R3
       10 GETIMPORT                        R8 K5 [table.find]
       12 MOVE                             R9 R2
       13 MOVE                             R10 R7
       14 CALL                             R8 2 1
       15 JUMPIF                           R8 ; [+7]
       16 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       18 MOVE                             R9 R2
       19 MOVE                             R10 R7
       20 GETIMPORT                        R8 K7 [table.insert]
       22 CALL                             R8 2 0
       23 FORGLOOP                         R3 2 ; [-14]
       25 RETURN                           R2 1

PROTO_1:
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

PROTO_2:
        0 GETTABLEKS                       R4 R0 K0 ["lookup"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIF                           R3 ; [+2]
        4 LOADNIL                          R4
        5 RETURN                           R4 1
        6 GETTABLEKS                       R5 R3 K1 ["outputPinToConnectionMap"]
        8 GETTABLE                         R4 R5 R2
        9 RETURN                           R4 1

PROTO_3:
        0 MOVE                             R6 R2
        1 NAMECALL                         R4 R0 K0 ["idToInstance"]
        3 CALL                             R4 2 1
        4 JUMPIFNOT                        R4 ; [+42]
        5 LOADK                            R7 K1 ["AnimationNodeDefinition"]
        6 NAMECALL                         R5 R4 K2 ["IsA"]
        8 CALL                             R5 2 1
        9 JUMPIFNOT                        R5 ; [+37]
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K3 ["hasDynamicInputPins"]
       13 MOVE                             R6 R1
       14 MOVE                             R7 R2
       15 CALL                             R5 2 1
       16 JUMPIFNOT                        R5 ; [+30]
       17 GETUPVAL                         R5 1
       18 CALL                             R5 0 1
       19 JUMPIFNOT                        R5 ; [+9]
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K4 ["isFixedInputPin"]
       23 GETTABLEKS                       R6 R4 K5 ["NodeType"]
       25 MOVE                             R7 R3
       26 CALL                             R5 2 1
       27 JUMPIFNOT                        R5 ; [+1]
       28 RETURN                           R0 0
       29 NAMECALL                         R5 R4 K6 ["GetOrderedInputPinNames"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K9 [table.find]
       34 MOVE                             R7 R5
       35 MOVE                             R8 R3
       36 CALL                             R6 2 1
       37 JUMPIFNOT                        R6 ; [+9]
       38 GETIMPORT                        R7 K11 [table.remove]
       40 MOVE                             R8 R5
       41 MOVE                             R9 R6
       42 CALL                             R7 2 0
       43 MOVE                             R9 R5
       44 NAMECALL                         R7 R4 K12 ["SetOrderedInputPinNames"]
       46 CALL                             R7 2 0
       47 RETURN                           R0 0

PROTO_4:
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

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["hasDynamicInputPins"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 JUMPIF                           R3 ; [+2]
        7 LOADB                            R3 0
        8 RETURN                           R3 1
        9 GETUPVAL                         R3 1
       10 CALL                             R3 0 1
       11 JUMPIF                           R3 ; [+2]
       12 LOADB                            R3 1
       13 RETURN                           R3 1
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R5 R0 K1 ["lookup"]
       17 GETTABLE                         R4 R5 R1
       18 GETTABLEKS                       R4 R4 K2 ["nodeType"]
       20 CALL                             R3 1 1
       21 LOADB                            R4 1
       22 JUMPIFEQKNIL                     R3 ; [+8]
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K3 ["isFixedInputPin"]
       27 MOVE                             R6 R3
       28 MOVE                             R7 R2
       29 CALL                             R5 2 1
       30 NOT                              R4 R5
       31 RETURN                           R4 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetAnimationNodeDefinition"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R0
        7 MOVE                             R4 R1
        8 CALL                             R2 2 -1
        9 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+28]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["_getResolvedNodeDefinition"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 JUMPIFNOT                        R1 ; [+3]
        9 GETTABLEKS                       R2 R1 K1 ["Inputs"]
       11 JUMPIF                           R2 ; [+2]
       12 LOADB                            R2 0
       13 RETURN                           R2 1
       14 GETTABLEKS                       R2 R1 K1 ["Inputs"]
       16 LOADNIL                          R3
       17 LOADNIL                          R4
       18 FORGPREP                         R2
       19 GETUPVAL                         R7 2
       20 GETTABLEKS                       R7 R7 K2 ["isFixedInput"]
       22 MOVE                             R8 R6
       23 CALL                             R7 1 1
       24 JUMPIF                           R7 ; [+2]
       25 LOADB                            R7 1
       26 RETURN                           R7 1
       27 FORGLOOP                         R2 2 ; [-9]
       29 LOADB                            R2 0
       30 RETURN                           R2 1
       31 GETUPVAL                         R1 3
       32 MOVE                             R3 R0
       33 NAMECALL                         R1 R1 K3 ["GetAnimationNodeDefinition"]
       35 CALL                             R1 2 1
       36 GETUPVAL                         R2 4
       37 MOVE                             R3 R0
       38 MOVE                             R4 R1
       39 CALL                             R2 2 1
       40 MOVE                             R1 R2
       41 JUMPIF                           R1 ; [+2]
       42 LOADB                            R2 0
       43 RETURN                           R2 1
       44 GETTABLEKS                       R3 R1 K1 ["Inputs"]
       46 GETTABLEN                        R2 R3 1
       47 JUMPIFNOT                        R2 ; [+12]
       48 GETTABLEKS                       R3 R1 K1 ["Inputs"]
       50 GETTABLEN                        R2 R3 1
       51 GETTABLEKS                       R2 R2 K4 ["InputFlags"]
       53 GETUPVAL                         R3 2
       54 GETTABLEKS                       R3 R3 K5 ["INPUT_FLAGS"]
       56 GETTABLEKS                       R3 R3 K6 ["Dynamic"]
       58 JUMPIFEQ                         R2 R3 ; [+3]
       60 LOADB                            R2 0
       61 RETURN                           R2 1
       62 LOADB                            R2 1
       63 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R1 1
        4 NEWTABLE                         R2 0 0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K0 ["_getResolvedNodeDefinition"]
        9 MOVE                             R4 R0
       10 CALL                             R3 1 1
       11 JUMPIFNOT                        R3 ; [+24]
       12 GETTABLEKS                       R4 R3 K1 ["Inputs"]
       14 JUMPIFNOT                        R4 ; [+21]
       15 GETTABLEKS                       R4 R3 K1 ["Inputs"]
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 FORGPREP                         R4
       20 GETUPVAL                         R9 2
       21 GETTABLEKS                       R9 R9 K2 ["isFixedInput"]
       23 MOVE                             R10 R8
       24 CALL                             R9 1 1
       25 JUMPIFNOT                        R9 ; [+8]
       26 GETTABLEKS                       R11 R8 K3 ["InputName"]
       28 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
       30 MOVE                             R10 R2
       31 GETIMPORT                        R9 K6 [table.insert]
       33 CALL                             R9 2 0
       34 FORGLOOP                         R4 2 ; [-15]
       36 GETIMPORT                        R4 K8 [table.freeze]
       38 MOVE                             R5 R2
       39 CALL                             R4 1 0
       40 GETUPVAL                         R4 0
       41 SETTABLE                         R2 R4 R0
       42 RETURN                           R2 1

PROTO_9:
        0 GETIMPORT                        R3 K2 [table.find]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K3 ["getFixedInputNames"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 MOVE                             R5 R1
        8 CALL                             R3 2 1
        9 JUMPIFNOTEQKNIL                  R3 ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 RETURN                           R2 1

PROTO_10:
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

PROTO_11:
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
       13 CALL                             R6 0 1
       14 JUMPIFNOT                        R6 ; [+9]
       15 GETUPVAL                         R6 1
       16 GETTABLEKS                       R6 R6 K3 ["isFixedInputPin"]
       18 GETTABLEKS                       R7 R5 K4 ["NodeType"]
       20 MOVE                             R8 R3
       21 CALL                             R6 2 1
       22 JUMPIFNOT                        R6 ; [+1]
       23 RETURN                           R0 0
       24 GETUPVAL                         R6 1
       25 GETTABLEKS                       R6 R6 K5 ["findNodeInputBinding"]
       27 MOVE                             R7 R1
       28 MOVE                             R8 R2
       29 MOVE                             R9 R3
       30 CALL                             R6 3 1
       31 JUMPIFNOT                        R6 ; [+6]
       32 GETTABLEKS                       R9 R6 K6 ["wireId"]
       34 NAMECALL                         R7 R0 K0 ["idToInstance"]
       36 CALL                             R7 2 1
       37 JUMP                             ; [+1]
       38 LOADNIL                          R7
       39 JUMPIF                           R7 ; [+1]
       40 RETURN                           R0 0
       41 NAMECALL                         R8 R5 K7 ["GetOrderedInputPinNames"]
       43 CALL                             R8 1 1
       44 GETIMPORT                        R9 K10 [table.find]
       46 MOVE                             R10 R8
       47 MOVE                             R11 R3
       48 CALL                             R9 2 1
       49 JUMPIF                           R9 ; [+1]
       50 RETURN                           R0 0
       51 GETUPVAL                         R10 1
       52 GETTABLEKS                       R10 R10 K11 ["getDynamicInputPinName"]
       54 MOVE                             R11 R0
       55 MOVE                             R12 R2
       56 MOVE                             R13 R4
       57 CALL                             R10 3 1
       58 SETTABLE                         R10 R8 R9
       59 MOVE                             R13 R8
       60 NAMECALL                         R11 R5 K12 ["SetOrderedInputPinNames"]
       62 CALL                             R11 2 0
       63 SETTABLEKS                       R10 R7 K13 ["Name"]
       65 GETUPVAL                         R11 2
       66 CALL                             R11 0 1
       67 JUMPIFNOT                        R11 ; [+14]
       68 GETUPVAL                         R11 3
       69 JUMPIFNOT                        R11 ; [+12]
       70 GETTABLEKS                       R11 R5 K4 ["NodeType"]
       72 GETIMPORT                        R12 K17 [Enum.AnimationNodeType.StateMachineNode]
       74 JUMPIFNOTEQ                      R11 R12 ; [+7]
       76 GETUPVAL                         R11 4
       77 GETTABLEKS                       R11 R11 K18 ["refreshTransitionNamesForState"]
       79 MOVE                             R12 R5
       80 MOVE                             R13 R7
       81 CALL                             R11 2 0
       82 RETURN                           R0 0

PROTO_12:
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
       39 CALL                             R8 0 1
       40 JUMPIFNOT                        R8 ; [+10]
       41 GETUPVAL                         R8 1
       42 GETTABLEKS                       R8 R8 K9 ["isFixedInputPin"]
       44 GETTABLEKS                       R9 R4 K10 ["NodeType"]
       46 MOVE                             R10 R7
       47 CALL                             R8 2 1
       48 JUMPIFNOT                        R8 ; [+2]
       49 LOADNIL                          R8
       50 RETURN                           R8 1
       51 GETUPVAL                         R8 1
       52 GETTABLEKS                       R8 R8 K11 ["getDynamicInputPinNameFromInputNode"]
       54 MOVE                             R9 R4
       55 MOVE                             R10 R6
       56 MOVE                             R11 R7
       57 LOADB                            R12 1
       58 CALL                             R8 4 1
       59 NAMECALL                         R9 R4 K12 ["GetOrderedInputPinNames"]
       61 CALL                             R9 1 1
       62 GETIMPORT                        R10 K15 [table.find]
       64 MOVE                             R11 R9
       65 MOVE                             R12 R7
       66 CALL                             R10 2 1
       67 JUMPIF                           R10 ; [+2]
       68 LOADNIL                          R11
       69 RETURN                           R11 1
       70 SETTABLE                         R8 R9 R10
       71 MOVE                             R13 R9
       72 NAMECALL                         R11 R4 K16 ["SetOrderedInputPinNames"]
       74 CALL                             R11 2 0
       75 SETTABLEKS                       R8 R5 K8 ["Name"]
       77 GETUPVAL                         R11 2
       78 CALL                             R11 0 1
       79 JUMPIFNOT                        R11 ; [+14]
       80 GETUPVAL                         R11 3
       81 JUMPIFNOT                        R11 ; [+12]
       82 GETTABLEKS                       R11 R4 K10 ["NodeType"]
       84 GETIMPORT                        R12 K20 [Enum.AnimationNodeType.StateMachineNode]
       86 JUMPIFNOTEQ                      R11 R12 ; [+7]
       88 GETUPVAL                         R11 4
       89 GETTABLEKS                       R11 R11 K21 ["refreshTransitionNamesForState"]
       91 MOVE                             R12 R4
       92 MOVE                             R13 R5
       93 CALL                             R11 2 0
       94 RETURN                           R8 1

PROTO_13:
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

PROTO_14:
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
       17 LOADNIL                          R6
       18 GETUPVAL                         R7 0
       19 CALL                             R7 0 1
       20 JUMPIFNOT                        R7 ; [+9]
       21 GETUPVAL                         R7 1
       22 GETTABLEKS                       R7 R7 K6 ["withFixedInputNames"]
       24 MOVE                             R8 R4
       25 GETTABLEKS                       R9 R0 K7 ["NodeType"]
       27 CALL                             R7 2 1
       28 MOVE                             R6 R7
       29 JUMP                             ; [+1]
       30 MOVE                             R6 R4
       31 GETUPVAL                         R7 1
       32 GETTABLEKS                       R7 R7 K8 ["getDynamicInputPinNameFromInputPinIds"]
       34 MOVE                             R8 R6
       35 MOVE                             R9 R1
       36 MOVE                             R10 R3
       37 CALL                             R7 3 -1
       38 RETURN                           R7 -1

PROTO_15:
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
       44 GETTABLEKS                       R6 R6 K20 ["getEngineFeatureAnimGraphCompositeNode"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K9 [require]
       49 GETTABLEKS                       R7 R1 K19 ["Flags"]
       51 GETTABLEKS                       R7 R7 K21 ["getFFlagAnimGraphUIInputIds"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K9 [require]
       56 GETTABLEKS                       R8 R1 K19 ["Flags"]
       58 GETTABLEKS                       R8 R8 K22 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K9 [require]
       63 GETTABLEKS                       R9 R1 K10 ["Util"]
       65 GETTABLEKS                       R9 R9 K23 ["parseAnimationNodeType"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K9 [require]
       70 GETTABLEKS                       R10 R1 K15 ["Components"]
       72 GETTABLEKS                       R10 R10 K16 ["NodeView"]
       74 GETTABLEKS                       R10 R10 K17 ["StateMachine"]
       76 GETTABLEKS                       R10 R10 K24 ["resolveStateMachineNodeDefinition"]
       78 CALL                             R9 1 1
       79 GETIMPORT                        R10 K9 [require]
       81 GETTABLEKS                       R11 R1 K15 ["Components"]
       83 GETTABLEKS                       R11 R11 K16 ["NodeView"]
       85 GETTABLEKS                       R11 R11 K17 ["StateMachine"]
       87 GETTABLEKS                       R11 R11 K25 ["supportsStateMachineNode"]
       89 CALL                             R10 1 1
       90 NEWTABLE                         R11 16 0
       92 DUPCLOSURE                       R12 K26 [PROTO_0]
       93 CAPTURE                          VAL R11
       94 SETTABLEKS                       R12 R11 K27 ["withFixedInputNames"]
       96 DUPCLOSURE                       R12 K28 [PROTO_1]
       97 CAPTURE                          VAL R6
       98 SETTABLEKS                       R12 R11 K29 ["findNodeInputBinding"]
      100 DUPCLOSURE                       R12 K30 [PROTO_2]
      101 SETTABLEKS                       R12 R11 K31 ["findNodeOutputBinding"]
      103 DUPCLOSURE                       R12 K32 [PROTO_3]
      104 CAPTURE                          VAL R11
      105 CAPTURE                          VAL R5
      106 SETTABLEKS                       R12 R11 K33 ["removeOrderedInputPin"]
      108 DUPCLOSURE                       R12 K34 [PROTO_4]
      109 CAPTURE                          VAL R8
      110 CAPTURE                          VAL R11
      111 SETTABLEKS                       R12 R11 K35 ["hasDynamicInputPins"]
      113 DUPCLOSURE                       R12 K36 [PROTO_5]
      114 CAPTURE                          VAL R11
      115 CAPTURE                          VAL R5
      116 CAPTURE                          VAL R8
      117 SETTABLEKS                       R12 R11 K37 ["isDynamicInputPin"]
      119 DUPCLOSURE                       R12 K38 [PROTO_6]
      120 CAPTURE                          VAL R0
      121 CAPTURE                          VAL R9
      122 SETTABLEKS                       R12 R11 K39 ["_getResolvedNodeDefinition"]
      124 DUPCLOSURE                       R12 K40 [PROTO_7]
      125 CAPTURE                          VAL R5
      126 CAPTURE                          VAL R11
      127 CAPTURE                          VAL R3
      128 CAPTURE                          VAL R0
      129 CAPTURE                          VAL R9
      130 SETTABLEKS                       R12 R11 K41 ["nodeTypeHasDynamicInputPins"]
      132 NEWTABLE                         R12 0 0
      134 DUPCLOSURE                       R13 K42 [PROTO_8]
      135 CAPTURE                          VAL R12
      136 CAPTURE                          VAL R11
      137 CAPTURE                          VAL R3
      138 SETTABLEKS                       R13 R11 K43 ["getFixedInputNames"]
      140 DUPCLOSURE                       R13 K44 [PROTO_9]
      141 CAPTURE                          VAL R11
      142 SETTABLEKS                       R13 R11 K45 ["isFixedInputPin"]
      144 DUPCLOSURE                       R13 K46 [PROTO_10]
      145 SETTABLEKS                       R13 R11 K47 ["reorderPins"]
      147 DUPCLOSURE                       R13 K48 [PROTO_11]
      148 CAPTURE                          VAL R5
      149 CAPTURE                          VAL R11
      150 CAPTURE                          VAL R7
      151 CAPTURE                          VAL R10
      152 CAPTURE                          VAL R4
      153 SETTABLEKS                       R13 R11 K49 ["renameDynamicInputPin"]
      155 DUPCLOSURE                       R13 K50 [PROTO_12]
      156 CAPTURE                          VAL R5
      157 CAPTURE                          VAL R11
      158 CAPTURE                          VAL R7
      159 CAPTURE                          VAL R10
      160 CAPTURE                          VAL R4
      161 SETTABLEKS                       R13 R11 K51 ["renameInputPin"]
      163 DUPCLOSURE                       R13 K52 [PROTO_13]
      164 CAPTURE                          VAL R11
      165 SETTABLEKS                       R13 R11 K53 ["getDynamicInputPinName"]
      167 DUPCLOSURE                       R13 K54 [PROTO_14]
      168 CAPTURE                          VAL R5
      169 CAPTURE                          VAL R11
      170 SETTABLEKS                       R13 R11 K55 ["getDynamicInputPinNameFromInputNode"]
      172 DUPCLOSURE                       R13 K56 [PROTO_15]
      173 SETTABLEKS                       R13 R11 K57 ["getDynamicInputPinNameFromInputPinIds"]
      175 RETURN                           R11 1
