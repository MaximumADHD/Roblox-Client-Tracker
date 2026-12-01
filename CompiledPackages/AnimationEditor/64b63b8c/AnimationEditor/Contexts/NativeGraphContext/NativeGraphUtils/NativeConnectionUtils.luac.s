PROTO_0:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETTABLEKS                       R2 R0 K0 ["wireId"]
        4 JUMPIFNOT                        R2 ; [+7]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R3 R0 K0 ["wireId"]
        8 NAMECALL                         R1 R1 K1 ["idToInstance"]
       10 CALL                             R1 2 1
       11 JUMP                             ; [+1]
       12 LOADNIL                          R1
       13 JUMPIFNOT                        R1 ; [+5]
       14 LOADK                            R4 K2 ["ObjectValue"]
       15 NAMECALL                         R2 R1 K3 ["IsA"]
       17 CALL                             R2 2 1
       18 JUMPIF                           R2 ; [+1]
       19 RETURN                           R0 0
       20 GETTABLEKS                       R2 R1 K4 ["Value"]
       22 JUMPIFEQKNIL                     R2 ; [+11]
       24 GETUPVAL                         R3 1
       25 GETTABLEKS                       R3 R3 K5 ["isValueOutputEndpoint"]
       27 MOVE                             R4 R2
       28 CALL                             R3 1 1
       29 JUMPIFNOT                        R3 ; [+4]
       30 LOADNIL                          R3
       31 SETTABLEKS                       R3 R2 K6 ["Parent"]
       33 RETURN                           R0 0
       34 GETTABLEKS                       R3 R0 K7 ["outputNodeId"]
       36 JUMPIFEQKNIL                     R3 ; [+13]
       38 GETUPVAL                         R3 2
       39 GETTABLEKS                       R3 R3 K8 ["isAParameterWire"]
       41 GETUPVAL                         R4 0
       42 GETTABLEKS                       R5 R0 K7 ["outputNodeId"]
       44 MOVE                             R6 R1
       45 CALL                             R3 3 1
       46 JUMPIFNOT                        R3 ; [+3]
       47 LOADNIL                          R3
       48 SETTABLEKS                       R3 R1 K6 ["Parent"]
       50 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R4 R1 K0 ["lookup"]
        2 GETTABLE                         R3 R4 R2
        3 JUMPIF                           R3 ; [+1]
        4 RETURN                           R0 0
        5 MOVE                             R6 R2
        6 NAMECALL                         R4 R0 K1 ["idToInstance"]
        8 CALL                             R4 2 1
        9 GETTABLEKS                       R5 R3 K2 ["outgoingWires"]
       11 JUMPIFNOT                        R5 ; [+99]
       12 MOVE                             R6 R5
       13 LOADNIL                          R7
       14 LOADNIL                          R8
       15 FORGPREP                         R6
       16 GETTABLEKS                       R12 R10 K3 ["wireId"]
       18 JUMPIFNOT                        R12 ; [+6]
       19 GETTABLEKS                       R13 R10 K3 ["wireId"]
       21 NAMECALL                         R11 R0 K1 ["idToInstance"]
       23 CALL                             R11 2 1
       24 JUMP                             ; [+1]
       25 LOADNIL                          R11
       26 GETUPVAL                         R12 0
       27 CALL                             R12 0 1
       28 JUMPIFNOT                        R12 ; [+24]
       29 LOADB                            R12 0
       30 JUMPIFEQKNIL                     R11 ; [+22]
       32 LOADK                            R14 K4 ["ObjectValue"]
       33 NAMECALL                         R12 R11 K5 ["IsA"]
       35 CALL                             R12 2 1
       36 JUMPIFNOT                        R12 ; [+16]
       37 LOADB                            R12 0
       38 GETTABLEKS                       R13 R11 K6 ["Value"]
       40 JUMPIFEQKNIL                     R13 ; [+12]
       42 LOADB                            R12 0
       43 GETTABLEKS                       R13 R11 K6 ["Value"]
       45 JUMPIFEQ                         R13 R4 ; [+7]
       47 GETTABLEKS                       R12 R11 K6 ["Value"]
       49 LOADK                            R14 K7 ["AnimationNodeDefinition"]
       50 NAMECALL                         R12 R12 K5 ["IsA"]
       52 CALL                             R12 2 1
       53 JUMPIFNOT                        R11 ; [+55]
       54 LOADK                            R15 K4 ["ObjectValue"]
       55 NAMECALL                         R13 R11 K5 ["IsA"]
       57 CALL                             R13 2 1
       58 JUMPIFNOT                        R13 ; [+50]
       59 JUMPIF                           R12 ; [+49]
       60 GETUPVAL                         R13 1
       61 CALL                             R13 0 1
       62 JUMPIFNOT                        R13 ; [+15]
       63 GETTABLEKS                       R13 R10 K8 ["isValueNodeConnection"]
       65 JUMPIF                           R13 ; [+12]
       66 GETUPVAL                         R13 2
       67 GETTABLEKS                       R13 R13 K9 ["hasDynamicInputPins"]
       69 MOVE                             R14 R1
       70 GETTABLEKS                       R15 R10 K10 ["inputNodeId"]
       72 CALL                             R13 2 1
       73 JUMPIFNOT                        R13 ; [+4]
       74 LOADNIL                          R13
       75 SETTABLEKS                       R13 R11 K6 ["Value"]
       77 JUMP                             ; [+31]
       78 GETUPVAL                         R13 2
       79 GETTABLEKS                       R13 R13 K11 ["removeOrderedInputPin"]
       81 MOVE                             R14 R0
       82 MOVE                             R15 R1
       83 GETTABLEKS                       R16 R10 K10 ["inputNodeId"]
       85 GETTABLEKS                       R17 R10 K12 ["inputNodePinId"]
       87 CALL                             R13 4 0
       88 NAMECALL                         R13 R11 K13 ["GetChildren"]
       90 CALL                             R13 1 3
       91 FORGPREP                         R13
       92 GETUPVAL                         R18 3
       93 GETTABLEKS                       R18 R18 K14 ["isAValueNodeWire"]
       95 MOVE                             R19 R17
       96 CALL                             R18 1 1
       97 JUMPIFNOT                        R18 ; [+6]
       98 GETTABLEKS                       R18 R17 K6 ["Value"]
      100 JUMPIFNOT                        R18 ; [+3]
      101 LOADNIL                          R19
      102 SETTABLEKS                       R19 R18 K15 ["Parent"]
      104 FORGLOOP                         R13 2 ; [-13]
      106 LOADNIL                          R13
      107 SETTABLEKS                       R13 R11 K15 ["Parent"]
      109 FORGLOOP                         R6 2 ; [-94]
      111 NEWCLOSURE                       R6 P0
      112 CAPTURE                          VAL R0
      113 CAPTURE                          UPVAL U3
      114 CAPTURE                          UPVAL U4
      115 GETTABLEKS                       R7 R3 K16 ["inputPinToConnectionMap"]
      117 LOADNIL                          R8
      118 LOADNIL                          R9
      119 FORGPREP                         R7
      120 MOVE                             R12 R6
      121 MOVE                             R13 R11
      122 CALL                             R12 1 0
      123 FORGLOOP                         R7 2 ; [-4]
      125 GETTABLEKS                       R7 R3 K17 ["inputLabelPinToConnectionMap"]
      127 LOADNIL                          R8
      128 LOADNIL                          R9
      129 FORGPREP                         R7
      130 MOVE                             R12 R11
      131 LOADNIL                          R13
      132 LOADNIL                          R14
      133 FORGPREP                         R12
      134 MOVE                             R17 R6
      135 MOVE                             R18 R16
      136 CALL                             R17 1 0
      137 FORGLOOP                         R12 2 ; [-4]
      139 FORGLOOP                         R7 2 ; [-10]
      141 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R6 0
        1 CALL                             R6 0 1
        2 JUMPIFNOT                        R6 ; [+51]
        3 JUMPIFEQKNIL                     R5 ; [+50]
        5 MOVE                             R8 R5
        6 NAMECALL                         R6 R0 K0 ["idToInstance"]
        8 CALL                             R6 2 1
        9 JUMPIFNOT                        R6 ; [+5]
       10 LOADK                            R9 K1 ["ObjectValue"]
       11 NAMECALL                         R7 R6 K2 ["IsA"]
       13 CALL                             R7 2 1
       14 JUMPIF                           R7 ; [+2]
       15 LOADB                            R7 0
       16 RETURN                           R7 1
       17 GETTABLEKS                       R7 R6 K3 ["Name"]
       19 GETUPVAL                         R8 1
       20 GETTABLEKS                       R8 R8 K4 ["removeNodeInputConnection"]
       22 MOVE                             R9 R0
       23 MOVE                             R10 R1
       24 MOVE                             R11 R2
       25 MOVE                             R12 R7
       26 LOADNIL                          R13
       27 MOVE                             R14 R5
       28 CALL                             R8 6 0
       29 GETUPVAL                         R8 2
       30 GETTABLEKS                       R8 R8 K5 ["removeOrderedInputPin"]
       32 MOVE                             R9 R0
       33 MOVE                             R10 R1
       34 MOVE                             R11 R2
       35 MOVE                             R12 R7
       36 CALL                             R8 4 0
       37 GETUPVAL                         R8 3
       38 CALL                             R8 0 1
       39 JUMPIFNOT                        R8 ; [+9]
       40 GETUPVAL                         R8 1
       41 GETTABLEKS                       R8 R8 K6 ["_removeInputLabelParameterWires"]
       43 MOVE                             R9 R0
       44 MOVE                             R10 R1
       45 MOVE                             R11 R2
       46 MOVE                             R12 R7
       47 MOVE                             R13 R6
       48 CALL                             R8 5 0
       49 LOADNIL                          R8
       50 SETTABLEKS                       R8 R6 K7 ["Parent"]
       52 LOADB                            R8 1
       53 RETURN                           R8 1
       54 GETUPVAL                         R6 2
       55 GETTABLEKS                       R6 R6 K8 ["findNodeInputBinding"]
       57 MOVE                             R7 R1
       58 MOVE                             R8 R2
       59 MOVE                             R9 R3
       60 MOVE                             R10 R4
       61 CALL                             R6 4 1
       62 JUMPIF                           R6 ; [+2]
       63 LOADB                            R7 0
       64 RETURN                           R7 1
       65 GETTABLEKS                       R9 R6 K9 ["wireId"]
       67 NAMECALL                         R7 R0 K0 ["idToInstance"]
       69 CALL                             R7 2 1
       70 JUMPIF                           R7 ; [+2]
       71 LOADB                            R8 0
       72 RETURN                           R8 1
       73 GETUPVAL                         R8 1
       74 GETTABLEKS                       R8 R8 K4 ["removeNodeInputConnection"]
       76 MOVE                             R9 R0
       77 MOVE                             R10 R1
       78 MOVE                             R11 R2
       79 MOVE                             R12 R3
       80 MOVE                             R13 R4
       81 CALL                             R8 5 0
       82 GETUPVAL                         R8 2
       83 GETTABLEKS                       R8 R8 K5 ["removeOrderedInputPin"]
       85 MOVE                             R9 R0
       86 MOVE                             R10 R1
       87 MOVE                             R11 R2
       88 MOVE                             R12 R3
       89 CALL                             R8 4 0
       90 GETUPVAL                         R8 3
       91 CALL                             R8 0 1
       92 JUMPIFNOT                        R8 ; [+9]
       93 GETUPVAL                         R8 1
       94 GETTABLEKS                       R8 R8 K6 ["_removeInputLabelParameterWires"]
       96 MOVE                             R9 R0
       97 MOVE                             R10 R1
       98 MOVE                             R11 R2
       99 MOVE                             R12 R3
      100 MOVE                             R13 R7
      101 CALL                             R8 5 0
      102 LOADNIL                          R8
      103 SETTABLEKS                       R8 R7 K7 ["Parent"]
      105 LOADB                            R8 1
      106 RETURN                           R8 1

PROTO_3:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["findNodeInputBinding"]
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 MOVE                             R10 R4
        7 MOVE                             R11 R5
        8 CALL                             R6 5 1
        9 JUMPIFNOT                        R6 ; [+28]
       10 GETTABLEKS                       R7 R6 K1 ["outputNodeId"]
       12 JUMPIFEQKNIL                     R7 ; [+25]
       14 GETUPVAL                         R7 1
       15 CALL                             R7 0 1
       16 JUMPIFNOT                        R7 ; [+10]
       17 GETUPVAL                         R7 2
       18 GETTABLEKS                       R7 R7 K2 ["_removeConnectionBinding"]
       20 MOVE                             R8 R0
       21 MOVE                             R9 R1
       22 GETTABLEKS                       R10 R6 K1 ["outputNodeId"]
       24 MOVE                             R11 R6
       25 CALL                             R7 4 -1
       26 RETURN                           R7 -1
       27 GETUPVAL                         R7 2
       28 GETTABLEKS                       R7 R7 K3 ["removeNodeOutputConnection"]
       30 MOVE                             R8 R0
       31 MOVE                             R9 R1
       32 GETTABLEKS                       R10 R6 K1 ["outputNodeId"]
       34 GETTABLEKS                       R11 R6 K4 ["outputNodePinId"]
       36 CALL                             R7 4 -1
       37 RETURN                           R7 -1
       38 LOADB                            R7 0
       39 RETURN                           R7 1

PROTO_4:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["findNodeOutputBinding"]
        3 MOVE                             R5 R1
        4 MOVE                             R6 R2
        5 MOVE                             R7 R3
        6 CALL                             R4 3 1
        7 JUMPIF                           R4 ; [+2]
        8 LOADB                            R5 0
        9 RETURN                           R5 1
       10 GETUPVAL                         R5 1
       11 GETTABLEKS                       R5 R5 K1 ["_removeConnectionBinding"]
       13 MOVE                             R6 R0
       14 MOVE                             R7 R1
       15 MOVE                             R8 R2
       16 MOVE                             R9 R4
       17 CALL                             R5 4 -1
       18 RETURN                           R5 -1

PROTO_5:
        0 GETTABLEKS                       R6 R3 K0 ["wireId"]
        2 NAMECALL                         R4 R0 K1 ["idToInstance"]
        4 CALL                             R4 2 1
        5 JUMPIF                           R4 ; [+2]
        6 LOADB                            R5 0
        7 RETURN                           R5 1
        8 GETTABLEKS                       R7 R3 K2 ["inputNodeId"]
       10 NAMECALL                         R5 R0 K1 ["idToInstance"]
       12 CALL                             R5 2 1
       13 JUMPIFNOT                        R4 ; [+103]
       14 GETTABLEKS                       R6 R4 K3 ["Parent"]
       16 JUMPIFNOT                        R6 ; [+100]
       17 GETUPVAL                         R6 0
       18 CALL                             R6 0 1
       19 JUMPIFNOT                        R6 ; [+27]
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K4 ["isAValueNodeWire"]
       23 MOVE                             R7 R4
       24 CALL                             R6 1 1
       25 JUMPIFNOT                        R6 ; [+21]
       26 LOADK                            R9 K5 ["ObjectValue"]
       27 NAMECALL                         R7 R4 K6 ["IsA"]
       29 CALL                             R7 2 1
       30 FASTCALL2K                       ASSERT R7 K7 ; [+4]
       32 LOADK                            R8 K7 ["Expected wire to be an ObjectValue for value node connection"]
       33 GETIMPORT                        R6 K9 [assert]
       35 CALL                             R6 2 0
       36 GETTABLEKS                       R6 R4 K10 ["Value"]
       38 JUMPIFNOT                        R6 ; [+3]
       39 LOADNIL                          R7
       40 SETTABLEKS                       R7 R6 K3 ["Parent"]
       42 LOADNIL                          R7
       43 SETTABLEKS                       R7 R4 K3 ["Parent"]
       45 LOADB                            R7 1
       46 RETURN                           R7 1
       47 GETUPVAL                         R6 2
       48 GETTABLEKS                       R6 R6 K11 ["isAParameterWire"]
       50 MOVE                             R7 R0
       51 MOVE                             R8 R2
       52 MOVE                             R9 R4
       53 CALL                             R6 3 1
       54 LOADK                            R9 K5 ["ObjectValue"]
       55 NAMECALL                         R7 R4 K6 ["IsA"]
       57 CALL                             R7 2 1
       58 JUMPIFNOT                        R7 ; [+23]
       59 JUMPIFNOT                        R6 ; [+22]
       60 GETTABLEKS                       R8 R4 K10 ["Value"]
       62 JUMPIFNOT                        R8 ; [+10]
       63 GETTABLEKS                       R8 R4 K10 ["Value"]
       65 LOADK                            R10 K5 ["ObjectValue"]
       66 NAMECALL                         R8 R8 K6 ["IsA"]
       68 CALL                             R8 2 1
       69 JUMPIFNOT                        R8 ; [+3]
       70 GETTABLEKS                       R7 R4 K10 ["Value"]
       72 JUMP                             ; [+1]
       73 MOVE                             R7 R5
       74 JUMPIFNOT                        R7 ; [+26]
       75 GETTABLEKS                       R10 R3 K12 ["inputNodePinId"]
       77 LOADNIL                          R11
       78 NAMECALL                         R8 R7 K13 ["SetAttribute"]
       80 CALL                             R8 3 0
       81 JUMP                             ; [+19]
       82 GETUPVAL                         R7 3
       83 CALL                             R7 0 1
       84 JUMPIFNOT                        R7 ; [+5]
       85 LOADK                            R9 K5 ["ObjectValue"]
       86 NAMECALL                         R7 R4 K6 ["IsA"]
       88 CALL                             R7 2 1
       89 JUMPIF                           R7 ; [+11]
       90 GETUPVAL                         R7 4
       91 GETTABLEKS                       R7 R7 K14 ["_removeInputLabelParameterWires"]
       93 MOVE                             R8 R0
       94 MOVE                             R9 R1
       95 GETTABLEKS                       R10 R3 K2 ["inputNodeId"]
       97 GETTABLEKS                       R11 R3 K12 ["inputNodePinId"]
       99 MOVE                             R12 R4
      100 CALL                             R7 5 0
      101 LOADK                            R9 K5 ["ObjectValue"]
      102 NAMECALL                         R7 R4 K6 ["IsA"]
      104 CALL                             R7 2 1
      105 JUMPIFNOT                        R7 ; [+8]
      106 GETUPVAL                         R7 5
      107 CALL                             R7 0 1
      108 JUMPIFNOT                        R7 ; [+1]
      109 JUMPIF                           R6 ; [+4]
      110 LOADNIL                          R7
      111 SETTABLEKS                       R7 R4 K10 ["Value"]
      113 JUMP                             ; [+3]
      114 LOADNIL                          R7
      115 SETTABLEKS                       R7 R4 K3 ["Parent"]
      117 LOADB                            R6 1
      118 RETURN                           R6 1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["getNodeConnectionBindings"]
        3 GETTABLEKS                       R4 R1 K1 ["lookup"]
        5 MOVE                             R5 R2
        6 CALL                             R3 2 3
        7 FORGPREP                         R3
        8 GETTABLEKS                       R8 R7 K2 ["outputNodeId"]
       10 JUMPIFNOT                        R8 ; [+8]
       11 GETUPVAL                         R9 1
       12 GETTABLEKS                       R9 R9 K3 ["_removeConnectionBinding"]
       14 MOVE                             R10 R0
       15 MOVE                             R11 R1
       16 MOVE                             R12 R8
       17 MOVE                             R13 R7
       18 CALL                             R9 4 0
       19 FORGLOOP                         R3 2 ; [-12]
       21 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R6 R1 K0 ["lookup"]
        2 GETTABLE                         R5 R6 R2
        3 JUMPIF                           R5 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R6 R5 K1 ["inputLabelPinToConnectionMap"]
        7 LOADNIL                          R7
        8 LOADNIL                          R8
        9 FORGPREP                         R6
       10 GETTABLE                         R11 R10 R3
       11 JUMPIFNOT                        R11 ; [+30]
       12 GETTABLEKS                       R14 R11 K2 ["wireId"]
       14 NAMECALL                         R12 R0 K3 ["idToInstance"]
       16 CALL                             R12 2 1
       17 JUMPIFNOT                        R12 ; [+24]
       18 GETTABLEKS                       R15 R11 K4 ["inputNodePinId"]
       20 LOADNIL                          R16
       21 NAMECALL                         R13 R4 K5 ["SetAttribute"]
       23 CALL                             R13 3 0
       24 GETUPVAL                         R13 0
       25 CALL                             R13 0 1
       26 JUMPIFNOT                        R13 ; [+12]
       27 GETUPVAL                         R13 1
       28 GETTABLEKS                       R13 R13 K6 ["isAValueNodeWire"]
       30 MOVE                             R14 R12
       31 CALL                             R13 1 1
       32 JUMPIFNOT                        R13 ; [+6]
       33 GETTABLEKS                       R13 R12 K7 ["Value"]
       35 JUMPIFNOT                        R13 ; [+3]
       36 LOADNIL                          R14
       37 SETTABLEKS                       R14 R13 K8 ["Parent"]
       39 LOADNIL                          R13
       40 SETTABLEKS                       R13 R12 K8 ["Parent"]
       42 FORGLOOP                         R6 2 ; [-33]
       44 RETURN                           R0 0

PROTO_8:
        0 JUMPIFEQKNIL                     R6 ; [+13]
        2 MOVE                             R11 R1
        3 NAMECALL                         R9 R6 K0 ["IsDescendantOf"]
        5 CALL                             R9 2 1
        6 JUMPIFNOT                        R9 ; [+7]
        7 LOADK                            R11 K1 ["ObjectValue"]
        8 NAMECALL                         R9 R6 K2 ["IsA"]
       10 CALL                             R9 2 1
       11 JUMPIFNOT                        R9 ; [+2]
       12 MOVE                             R8 R6
       13 JUMP                             ; [+4]
       14 GETIMPORT                        R8 K5 [Instance.new]
       16 LOADK                            R9 K1 ["ObjectValue"]
       17 CALL                             R8 1 1
       18 GETTABLEKS                       R9 R8 K6 ["Value"]
       20 GETUPVAL                         R10 0
       21 CALL                             R10 0 1
       22 JUMPIFNOT                        R10 ; [+11]
       23 JUMPIFEQKNIL                     R9 ; [+10]
       25 GETUPVAL                         R10 1
       26 GETTABLEKS                       R10 R10 K7 ["isValueOutputEndpoint"]
       28 MOVE                             R11 R9
       29 CALL                             R10 1 1
       30 JUMPIFNOT                        R10 ; [+3]
       31 LOADNIL                          R10
       32 SETTABLEKS                       R10 R9 K8 ["Parent"]
       34 GETUPVAL                         R10 2
       35 GETTABLEKS                       R10 R10 K9 ["getParameterWireName"]
       37 MOVE                             R11 R4
       38 CALL                             R10 1 1
       39 SETTABLEKS                       R10 R8 K10 ["Name"]
       41 OR                               R10 R7 R2
       42 SETTABLEKS                       R10 R8 K6 ["Value"]
       44 SETTABLEKS                       R5 R8 K8 ["Parent"]
       46 GETUPVAL                         R11 3
       47 CALL                             R11 0 1
       48 JUMPIFNOT                        R11 ; [+6]
       49 GETUPVAL                         R10 2
       50 GETTABLEKS                       R10 R10 K11 ["getParameterBindingName"]
       52 MOVE                             R11 R5
       53 CALL                             R10 1 1
       54 JUMP                             ; [+8]
       55 GETUPVAL                         R12 4
       56 GETTABLEKS                       R12 R12 K12 ["NODE_ATTRIBUTES"]
       58 GETTABLEKS                       R12 R12 K13 ["BindingName"]
       60 NAMECALL                         R10 R5 K14 ["GetAttribute"]
       62 CALL                             R10 2 1
       63 GETUPVAL                         R11 2
       64 GETTABLEKS                       R11 R11 K15 ["setParameterBindingName"]
       66 OR                               R12 R7 R2
       67 MOVE                             R13 R4
       68 MOVE                             R14 R10
       69 CALL                             R11 3 0
       70 MOVE                             R13 R8
       71 NAMECALL                         R11 R0 K16 ["instanceToId"]
       73 CALL                             R11 2 1
       74 MOVE                             R12 R4
       75 RETURN                           R11 2

PROTO_9:
        0 OR                               R7 R6 R2
        1 MOVE                             R10 R3
        2 LOADNIL                          R11
        3 NAMECALL                         R8 R7 K0 ["SetAttribute"]
        5 CALL                             R8 3 0
        6 JUMPIFEQKNIL                     R5 ; [+13]
        8 MOVE                             R11 R1
        9 NAMECALL                         R9 R5 K1 ["IsDescendantOf"]
       11 CALL                             R9 2 1
       12 JUMPIFNOT                        R9 ; [+7]
       13 LOADK                            R11 K2 ["ObjectValue"]
       14 NAMECALL                         R9 R5 K3 ["IsA"]
       16 CALL                             R9 2 1
       17 JUMPIFNOT                        R9 ; [+2]
       18 MOVE                             R8 R5
       19 JUMP                             ; [+4]
       20 GETIMPORT                        R8 K6 [Instance.new]
       22 LOADK                            R9 K2 ["ObjectValue"]
       23 CALL                             R8 1 1
       24 GETTABLEKS                       R9 R8 K7 ["Value"]
       26 LOADNIL                          R10
       27 JUMPIFNOT                        R9 ; [+11]
       28 LOADK                            R13 K8 ["AnimationValueOutputDefinition"]
       29 NAMECALL                         R11 R9 K3 ["IsA"]
       31 CALL                             R11 2 1
       32 JUMPIFNOT                        R11 ; [+6]
       33 GETTABLEKS                       R11 R9 K9 ["Parent"]
       35 JUMPIFNOTEQ                      R11 R4 ; [+3]
       37 MOVE                             R10 R9
       38 JUMP                             ; [+17]
       39 JUMPIFNOT                        R9 ; [+9]
       40 GETUPVAL                         R11 0
       41 GETTABLEKS                       R11 R11 K10 ["isValueOutputEndpoint"]
       43 MOVE                             R12 R9
       44 CALL                             R11 1 1
       45 JUMPIFNOT                        R11 ; [+3]
       46 LOADNIL                          R11
       47 SETTABLEKS                       R11 R9 K9 ["Parent"]
       49 GETIMPORT                        R11 K6 [Instance.new]
       51 LOADK                            R12 K8 ["AnimationValueOutputDefinition"]
       52 CALL                             R11 1 1
       53 MOVE                             R10 R11
       54 SETTABLEKS                       R4 R10 K9 ["Parent"]
       56 SETTABLEKS                       R3 R8 K11 ["Name"]
       58 SETTABLEKS                       R10 R8 K7 ["Value"]
       60 SETTABLEKS                       R7 R8 K9 ["Parent"]
       62 MOVE                             R13 R8
       63 NAMECALL                         R11 R0 K12 ["instanceToId"]
       65 CALL                             R11 2 1
       66 MOVE                             R12 R3
       67 MOVE                             R13 R8
       68 RETURN                           R11 3

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["NODE_CONFIGURATION_NAME"]
        3 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        5 CALL                             R1 2 1
        6 JUMPIFNOTEQKNIL                  R1 ; [+3]
        8 LOADNIL                          R2
        9 RETURN                           R2 1
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K2 ["NODE_ATTRIBUTES"]
       13 GETTABLEKS                       R4 R4 K3 ["Position"]
       15 NAMECALL                         R2 R1 K4 ["GetAttribute"]
       17 CALL                             R2 2 1
       18 FASTCALL1                        TYPEOF R2 ; [+3]
       19 MOVE                             R5 R2
       20 GETIMPORT                        R4 K6 [typeof]
       22 CALL                             R4 1 1
       23 JUMPIFNOTEQKS                    R4 K7 ["Vector2"] ; [+3]
       25 MOVE                             R3 R2
       26 RETURN                           R3 1
       27 LOADNIL                          R3
       28 RETURN                           R3 1

PROTO_11:
        0 LOADN                            R2 0
        1 LOADN                            R3 0
        2 LOADB                            R4 1
        3 JUMPIFNOT                        R4 ; [+34]
        4 LOADB                            R4 0
        5 NAMECALL                         R5 R0 K0 ["GetChildren"]
        7 CALL                             R5 1 3
        8 FORGPREP                         R5
        9 LOADK                            R12 K1 ["ObjectValue"]
       10 NAMECALL                         R10 R9 K2 ["IsA"]
       12 CALL                             R10 2 1
       13 JUMPIFNOT                        R10 ; [+21]
       14 JUMPIFEQ                         R9 R1 ; [+20]
       16 GETUPVAL                         R10 0
       17 GETTABLEKS                       R10 R10 K3 ["_readStateMachineStatePosition"]
       19 MOVE                             R11 R9
       20 CALL                             R10 1 1
       21 JUMPIFEQKNIL                     R10 ; [+13]
       23 GETTABLEKS                       R11 R10 K4 ["X"]
       25 JUMPIFNOTEQ                      R11 R2 ; [+9]
       27 GETTABLEKS                       R11 R10 K5 ["Y"]
       29 JUMPIFNOTEQ                      R11 R3 ; [+5]
       31 ADDK                             R2 R2 K6 [20]
       32 SUBK                             R3 R3 K6 [20]
       33 LOADB                            R4 1
       34 JUMP                             ; [+2]
       35 FORGLOOP                         R5 2 ; [-27]
       37 JUMPBACK                         ; [-35]
       38 GETIMPORT                        R5 K9 [Vector2.new]
       40 MOVE                             R6 R2
       41 MOVE                             R7 R3
       42 CALL                             R5 2 -1
       43 RETURN                           R5 -1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+8]
        3 GETUPVAL                         R2 1
        4 JUMPIFNOT                        R2 ; [+6]
        5 GETTABLEKS                       R2 R0 K0 ["NodeType"]
        7 GETIMPORT                        R3 K4 [Enum.AnimationNodeType.StateMachineNode]
        9 JUMPIFEQ                         R2 R3 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K5 ["refreshTransitionNamesForState"]
       15 MOVE                             R3 R0
       16 MOVE                             R4 R1
       17 CALL                             R2 2 0
       18 GETUPVAL                         R2 3
       19 GETTABLEKS                       R2 R2 K6 ["_readStateMachineStatePosition"]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 1
       23 JUMPIFNOTEQKNIL                  R2 ; [+12]
       25 GETUPVAL                         R2 4
       26 GETTABLEKS                       R2 R2 K7 ["setNodePosition"]
       28 MOVE                             R3 R1
       29 GETUPVAL                         R4 3
       30 GETTABLEKS                       R4 R4 K8 ["_findFreeStateMachineStatePosition"]
       32 MOVE                             R5 R0
       33 MOVE                             R6 R1
       34 CALL                             R4 2 -1
       35 CALL                             R2 -1 0
       36 RETURN                           R0 0

PROTO_13:
        0 MOVE                             R10 R2
        1 NAMECALL                         R8 R0 K0 ["idToInstance"]
        3 CALL                             R8 2 1
        4 JUMPIFEQKNIL                     R4 ; [+6]
        6 MOVE                             R11 R4
        7 NAMECALL                         R9 R0 K0 ["idToInstance"]
        9 CALL                             R9 2 1
       10 JUMP                             ; [+1]
       11 LOADNIL                          R9
       12 JUMPIFEQKNIL                     R8 ; [+6]
       14 LOADK                            R12 K1 ["AnimationNodeDefinition"]
       15 NAMECALL                         R10 R8 K2 ["IsA"]
       17 CALL                             R10 2 1
       18 JUMPIF                           R10 ; [+1]
       19 RETURN                           R0 0
       20 LOADK                            R12 K3 ["AnimationGraphDefinition"]
       21 NAMECALL                         R10 R8 K4 ["FindFirstAncestorWhichIsA"]
       23 CALL                             R10 2 1
       24 JUMPIF                           R10 ; [+1]
       25 RETURN                           R0 0
       26 LOADNIL                          R11
       27 LOADNIL                          R12
       28 JUMPIFNOT                        R9 ; [+38]
       29 JUMPIFNOT                        R4 ; [+37]
       30 JUMPIFNOT                        R5 ; [+36]
       31 LOADK                            R15 K1 ["AnimationNodeDefinition"]
       32 NAMECALL                         R13 R9 K2 ["IsA"]
       34 CALL                             R13 2 1
       35 JUMPIF                           R13 ; [+14]
       36 LOADK                            R15 K5 ["Folder"]
       37 NAMECALL                         R13 R9 K2 ["IsA"]
       39 CALL                             R13 2 1
       40 JUMPIF                           R13 ; [+9]
       41 GETUPVAL                         R13 0
       42 CALL                             R13 0 1
       43 JUMPIFNOT                        R13 ; [+23]
       44 GETUPVAL                         R13 1
       45 GETTABLEKS                       R13 R13 K6 ["isValueNode"]
       47 MOVE                             R14 R9
       48 CALL                             R13 1 1
       49 JUMPIFNOT                        R13 ; [+17]
       50 GETUPVAL                         R13 2
       51 GETTABLEKS                       R13 R13 K7 ["findNodeOutputBinding"]
       53 MOVE                             R14 R1
       54 MOVE                             R15 R4
       55 MOVE                             R16 R5
       56 CALL                             R13 3 1
       57 MOVE                             R11 R13
       58 JUMPIFNOT                        R11 ; [+7]
       59 GETTABLEKS                       R15 R11 K8 ["wireId"]
       61 NAMECALL                         R13 R0 K0 ["idToInstance"]
       63 CALL                             R13 2 1
       64 MOVE                             R12 R13
       65 JUMP                             ; [+1]
       66 LOADNIL                          R12
       67 GETUPVAL                         R13 2
       68 GETTABLEKS                       R13 R13 K9 ["findNodeInputBinding"]
       70 MOVE                             R14 R1
       71 MOVE                             R15 R2
       72 MOVE                             R16 R3
       73 MOVE                             R17 R6
       74 MOVE                             R18 R7
       75 CALL                             R13 5 1
       76 JUMPIFNOT                        R13 ; [+6]
       77 GETTABLEKS                       R16 R13 K8 ["wireId"]
       79 NAMECALL                         R14 R0 K0 ["idToInstance"]
       81 CALL                             R14 2 1
       82 JUMP                             ; [+1]
       83 LOADNIL                          R14
       84 GETUPVAL                         R15 0
       85 CALL                             R15 0 1
       86 JUMPIFNOT                        R15 ; [+52]
       87 JUMPIFNOT                        R9 ; [+51]
       88 GETUPVAL                         R15 1
       89 GETTABLEKS                       R15 R15 K6 ["isValueNode"]
       91 MOVE                             R16 R9
       92 CALL                             R15 1 1
       93 JUMPIFNOT                        R15 ; [+45]
       94 GETUPVAL                         R15 3
       95 GETTABLEKS                       R15 R15 K10 ["getFFlagAnimGraphUI_ValueNodeInputProperties"]
       97 CALL                             R15 0 1
       98 JUMPIF                           R15 ; [+8]
       99 JUMPIFNOTEQKNIL                  R6 ; [+3]
      101 JUMPIFEQKNIL                     R7 ; [+5]
      103 LOADNIL                          R15
      104 LOADNIL                          R16
      105 LOADNIL                          R17
      106 RETURN                           R15 3
      107 LOADNIL                          R15
      108 JUMPIFEQKNIL                     R6 ; [+18]
      110 NAMECALL                         R16 R8 K11 ["GetOrderedInputPinNames"]
      112 CALL                             R16 1 1
      113 GETTABLE                         R17 R16 R6
      114 JUMPIFNOT                        R17 ; [+12]
      115 MOVE                             R20 R17
      116 NAMECALL                         R18 R8 K12 ["FindFirstChild"]
      118 CALL                             R18 2 1
      119 JUMPIFEQKNIL                     R18 ; [+7]
      121 LOADK                            R21 K13 ["ObjectValue"]
      122 NAMECALL                         R19 R18 K2 ["IsA"]
      124 CALL                             R19 2 1
      125 JUMPIFNOT                        R19 ; [+1]
      126 MOVE                             R15 R18
      127 GETUPVAL                         R16 4
      128 GETTABLEKS                       R16 R16 K14 ["setValueNodeConnection"]
      130 MOVE                             R17 R0
      131 MOVE                             R18 R10
      132 MOVE                             R19 R8
      133 MOVE                             R20 R3
      134 MOVE                             R21 R9
      135 MOVE                             R22 R14
      136 MOVE                             R23 R15
      137 CALL                             R16 7 -1
      138 RETURN                           R16 -1
      139 JUMPIFNOT                        R9 ; [+56]
      140 LOADK                            R17 K5 ["Folder"]
      141 NAMECALL                         R15 R9 K2 ["IsA"]
      143 CALL                             R15 2 1
      144 JUMPIFNOT                        R15 ; [+51]
      145 LOADNIL                          R15
      146 GETUPVAL                         R16 5
      147 CALL                             R16 0 1
      148 JUMPIFNOT                        R16 ; [+15]
      149 JUMPIFEQKNIL                     R7 ; [+14]
      151 MOVE                             R18 R7
      152 NAMECALL                         R16 R0 K0 ["idToInstance"]
      154 CALL                             R16 2 1
      155 JUMPIFEQKNIL                     R16 ; [+27]
      157 LOADK                            R19 K13 ["ObjectValue"]
      158 NAMECALL                         R17 R16 K2 ["IsA"]
      160 CALL                             R17 2 1
      161 JUMPIFNOT                        R17 ; [+21]
      162 MOVE                             R15 R16
      163 JUMP                             ; [+19]
      164 JUMPIFEQKNIL                     R6 ; [+18]
      166 NAMECALL                         R16 R8 K11 ["GetOrderedInputPinNames"]
      168 CALL                             R16 1 1
      169 GETTABLE                         R17 R16 R6
      170 JUMPIFNOT                        R17 ; [+12]
      171 MOVE                             R20 R17
      172 NAMECALL                         R18 R8 K12 ["FindFirstChild"]
      174 CALL                             R18 2 1
      175 JUMPIFEQKNIL                     R18 ; [+7]
      177 LOADK                            R21 K13 ["ObjectValue"]
      178 NAMECALL                         R19 R18 K2 ["IsA"]
      180 CALL                             R19 2 1
      181 JUMPIFNOT                        R19 ; [+1]
      182 MOVE                             R15 R18
      183 GETUPVAL                         R16 4
      184 GETTABLEKS                       R16 R16 K15 ["setParameterConnection"]
      186 MOVE                             R17 R0
      187 MOVE                             R18 R10
      188 MOVE                             R19 R8
      189 MOVE                             R20 R2
      190 MOVE                             R21 R3
      191 MOVE                             R22 R9
      192 MOVE                             R23 R14
      193 MOVE                             R24 R15
      194 CALL                             R16 8 -1
      195 RETURN                           R16 -1
      196 GETUPVAL                         R15 5
      197 CALL                             R15 0 1
      198 JUMPIFNOT                        R15 ; [+164]
      199 JUMPIFEQKNIL                     R7 ; [+6]
      201 MOVE                             R17 R7
      202 NAMECALL                         R15 R0 K0 ["idToInstance"]
      204 CALL                             R15 2 1
      205 JUMP                             ; [+1]
      206 LOADNIL                          R15
      207 JUMPIFEQKNIL                     R4 ; [+17]
      209 JUMPIFEQKNIL                     R5 ; [+15]
      211 JUMPIFEQKNIL                     R12 ; [+13]
      213 JUMPIFEQ                         R12 R15 ; [+11]
      215 JUMPIFEQ                         R12 R14 ; [+9]
      217 GETUPVAL                         R16 4
      218 GETTABLEKS                       R16 R16 K16 ["removeNodeOutputConnection"]
      220 MOVE                             R17 R0
      221 MOVE                             R18 R1
      222 MOVE                             R19 R4
      223 MOVE                             R20 R5
      224 CALL                             R16 4 0
      225 GETUPVAL                         R16 2
      226 GETTABLEKS                       R16 R16 K17 ["hasDynamicInputPins"]
      228 MOVE                             R17 R1
      229 MOVE                             R18 R2
      230 CALL                             R16 2 1
      231 LOADNIL                          R17
      232 LOADNIL                          R18
      233 JUMPIFEQKNIL                     R15 ; [+15]
      235 LOADK                            R21 K13 ["ObjectValue"]
      236 NAMECALL                         R19 R15 K2 ["IsA"]
      238 CALL                             R19 2 1
      239 JUMPIFNOT                        R19 ; [+9]
      240 MOVE                             R21 R10
      241 NAMECALL                         R19 R15 K18 ["IsDescendantOf"]
      243 CALL                             R19 2 1
      244 JUMPIFNOT                        R19 ; [+4]
      245 MOVE                             R17 R15
      246 GETTABLEKS                       R18 R17 K19 ["Name"]
      248 JUMP                             ; [+98]
      249 NAMECALL                         R19 R8 K11 ["GetOrderedInputPinNames"]
      251 CALL                             R19 1 1
      252 JUMPIFNOT                        R16 ; [+54]
      253 MOVE                             R20 R3
      254 JUMPIFNOT                        R9 ; [+44]
      255 JUMPIFNOT                        R4 ; [+43]
      256 GETUPVAL                         R21 6
      257 GETTABLEKS                       R21 R21 K20 ["getOrCreateConfigInstance"]
      259 MOVE                             R22 R9
      260 GETUPVAL                         R23 7
      261 GETTABLEKS                       R23 R23 K21 ["NODE_CONFIGURATION_NAME"]
      263 CALL                             R21 2 1
      264 GETUPVAL                         R23 7
      265 GETTABLEKS                       R23 R23 K22 ["NODE_ATTRIBUTES"]
      267 GETTABLEKS                       R23 R23 K23 ["DisplayName"]
      269 NAMECALL                         R21 R21 K24 ["GetAttribute"]
      271 CALL                             R21 2 1
      272 GETTABLEKS                       R24 R1 K25 ["lookup"]
      274 GETTABLE                         R23 R24 R4
      275 JUMPIFNOT                        R23 ; [+6]
      276 GETTABLEKS                       R23 R1 K25 ["lookup"]
      278 GETTABLE                         R22 R23 R4
      279 GETTABLEKS                       R22 R22 K26 ["name"]
      281 JUMPIF                           R22 ; [+2]
      282 GETTABLEKS                       R22 R9 K19 ["Name"]
      284 LOADK                            R25 K27 ["Node%d*$"]
      285 LOADK                            R26 K28 [""]
      286 NAMECALL                         R23 R22 K29 ["gsub"]
      288 CALL                             R23 3 1
      289 MOVE                             R22 R23
      290 JUMPIFNOT                        R21 ; [+7]
      291 FASTCALL1                        TOSTRING R21 ; [+3]
      292 MOVE                             R24 R21
      293 GETIMPORT                        R23 K31 [tostring]
      295 CALL                             R23 1 1
      296 MOVE                             R20 R23
      297 JUMP                             ; [+1]
      298 MOVE                             R20 R22
      299 GETUPVAL                         R21 2
      300 GETTABLEKS                       R21 R21 K32 ["getDynamicInputPinNameFromInputPinIds"]
      302 MOVE                             R22 R19
      303 MOVE                             R23 R20
      304 CALL                             R21 2 1
      305 MOVE                             R18 R21
      306 JUMP                             ; [+1]
      307 MOVE                             R18 R3
      308 MOVE                             R22 R18
      309 NAMECALL                         R20 R8 K12 ["FindFirstChild"]
      311 CALL                             R20 2 1
      312 JUMPIFEQKNIL                     R20 ; [+8]
      314 LOADK                            R23 K13 ["ObjectValue"]
      315 NAMECALL                         R21 R20 K2 ["IsA"]
      317 CALL                             R21 2 1
      318 JUMPIFNOT                        R21 ; [+2]
      319 MOVE                             R17 R20
      320 JUMP                             ; [+9]
      321 GETIMPORT                        R21 K35 [Instance.new]
      323 LOADK                            R22 K13 ["ObjectValue"]
      324 CALL                             R21 1 1
      325 MOVE                             R17 R21
      326 SETTABLEKS                       R18 R17 K19 ["Name"]
      328 SETTABLEKS                       R8 R17 K36 ["Parent"]
      330 GETIMPORT                        R21 K39 [table.find]
      332 MOVE                             R22 R19
      333 MOVE                             R23 R18
      334 CALL                             R21 2 1
      335 JUMPIF                           R21 ; [+11]
      336 FASTCALL2                        TABLE_INSERT R19 R18 ; [+5]
      338 MOVE                             R22 R19
      339 MOVE                             R23 R18
      340 GETIMPORT                        R21 K41 [table.insert]
      342 CALL                             R21 2 0
      343 MOVE                             R23 R19
      344 NAMECALL                         R21 R8 K42 ["SetOrderedInputPinNames"]
      346 CALL                             R21 2 0
      347 SETTABLEKS                       R9 R17 K43 ["Value"]
      349 MOVE                             R21 R17
      350 NAMECALL                         R19 R0 K44 ["ensureInputId"]
      352 CALL                             R19 2 1
      353 GETUPVAL                         R20 4
      354 GETTABLEKS                       R20 R20 K45 ["_onStateMachineStateConnected"]
      356 MOVE                             R21 R8
      357 MOVE                             R22 R17
      358 CALL                             R20 2 0
      359 MOVE                             R20 R19
      360 MOVE                             R21 R18
      361 MOVE                             R22 R17
      362 RETURN                           R20 3
      363 LOADNIL                          R15
      364 GETUPVAL                         R16 2
      365 GETTABLEKS                       R16 R16 K17 ["hasDynamicInputPins"]
      367 MOVE                             R17 R1
      368 MOVE                             R18 R2
      369 CALL                             R16 2 1
      370 JUMPIFNOT                        R16 ; [+86]
      371 NAMECALL                         R16 R8 K11 ["GetOrderedInputPinNames"]
      373 CALL                             R16 1 1
      374 JUMPIFNOT                        R11 ; [+7]
      375 GETIMPORT                        R17 K39 [table.find]
      377 MOVE                             R18 R16
      378 GETTABLEKS                       R19 R11 K46 ["inputNodePinId"]
      380 CALL                             R17 2 1
      381 JUMP                             ; [+1]
      382 LOADNIL                          R17
      383 JUMPIFNOT                        R17 ; [+5]
      384 GETIMPORT                        R18 K48 [table.remove]
      386 MOVE                             R19 R16
      387 MOVE                             R20 R17
      388 CALL                             R18 2 0
      389 JUMPIFNOT                        R13 ; [+7]
      390 GETIMPORT                        R18 K39 [table.find]
      392 MOVE                             R19 R16
      393 GETTABLEKS                       R20 R13 K46 ["inputNodePinId"]
      395 CALL                             R18 2 1
      396 JUMP                             ; [+1]
      397 LOADNIL                          R18
      398 JUMPIFNOT                        R18 ; [+5]
      399 GETIMPORT                        R19 K48 [table.remove]
      401 MOVE                             R20 R16
      402 MOVE                             R21 R18
      403 CALL                             R19 2 0
      404 JUMPIFNOT                        R9 ; [+50]
      405 JUMPIFNOT                        R4 ; [+49]
      406 GETUPVAL                         R19 6
      407 GETTABLEKS                       R19 R19 K20 ["getOrCreateConfigInstance"]
      409 MOVE                             R20 R9
      410 GETUPVAL                         R21 7
      411 GETTABLEKS                       R21 R21 K21 ["NODE_CONFIGURATION_NAME"]
      413 CALL                             R19 2 1
      414 GETUPVAL                         R21 7
      415 GETTABLEKS                       R21 R21 K22 ["NODE_ATTRIBUTES"]
      417 GETTABLEKS                       R21 R21 K23 ["DisplayName"]
      419 NAMECALL                         R19 R19 K24 ["GetAttribute"]
      421 CALL                             R19 2 1
      422 GETTABLEKS                       R22 R1 K25 ["lookup"]
      424 GETTABLE                         R21 R22 R4
      425 JUMPIFNOT                        R21 ; [+6]
      426 GETTABLEKS                       R21 R1 K25 ["lookup"]
      428 GETTABLE                         R20 R21 R4
      429 GETTABLEKS                       R20 R20 K26 ["name"]
      431 JUMPIF                           R20 ; [+2]
      432 GETTABLEKS                       R20 R9 K19 ["Name"]
      434 LOADK                            R23 K27 ["Node%d*$"]
      435 LOADK                            R24 K28 [""]
      436 NAMECALL                         R21 R20 K29 ["gsub"]
      438 CALL                             R21 3 1
      439 MOVE                             R20 R21
      440 GETUPVAL                         R21 2
      441 GETTABLEKS                       R21 R21 K32 ["getDynamicInputPinNameFromInputPinIds"]
      443 MOVE                             R22 R16
      444 JUMPIFNOT                        R19 ; [+6]
      445 FASTCALL1                        TOSTRING R19 ; [+3]
      446 MOVE                             R24 R19
      447 GETIMPORT                        R23 K31 [tostring]
      449 CALL                             R23 1 1
      450 JUMP                             ; [+1]
      451 MOVE                             R23 R20
      452 CALL                             R21 2 1
      453 MOVE                             R15 R21
      454 JUMP                             ; [+3]
      455 MOVE                             R15 R3
      456 JUMP                             ; [+1]
      457 MOVE                             R15 R3
      458 JUMPIFEQ                         R15 R3 ; [+9]
      460 GETUPVAL                         R16 2
      461 GETTABLEKS                       R16 R16 K9 ["findNodeInputBinding"]
      463 MOVE                             R17 R1
      464 MOVE                             R18 R2
      465 MOVE                             R19 R15
      466 CALL                             R16 3 1
      467 JUMP                             ; [+1]
      468 LOADNIL                          R16
      469 JUMPIFNOT                        R16 ; [+6]
      470 GETTABLEKS                       R19 R16 K8 ["wireId"]
      472 NAMECALL                         R17 R0 K0 ["idToInstance"]
      474 CALL                             R17 2 1
      475 JUMP                             ; [+1]
      476 LOADNIL                          R17
      477 JUMPIFEQKNIL                     R14 ; [+13]
      479 MOVE                             R21 R10
      480 NAMECALL                         R19 R14 K18 ["IsDescendantOf"]
      482 CALL                             R19 2 1
      483 JUMPIFNOT                        R19 ; [+7]
      484 LOADK                            R21 K13 ["ObjectValue"]
      485 NAMECALL                         R19 R14 K2 ["IsA"]
      487 CALL                             R19 2 1
      488 JUMPIFNOT                        R19 ; [+2]
      489 MOVE                             R18 R14
      490 JUMP                             ; [+32]
      491 JUMPIFEQKNIL                     R17 ; [+13]
      493 MOVE                             R21 R10
      494 NAMECALL                         R19 R17 K18 ["IsDescendantOf"]
      496 CALL                             R19 2 1
      497 JUMPIFNOT                        R19 ; [+7]
      498 LOADK                            R21 K13 ["ObjectValue"]
      499 NAMECALL                         R19 R17 K2 ["IsA"]
      501 CALL                             R19 2 1
      502 JUMPIFNOT                        R19 ; [+2]
      503 MOVE                             R18 R17
      504 JUMP                             ; [+18]
      505 JUMPIFEQKNIL                     R12 ; [+13]
      507 MOVE                             R21 R10
      508 NAMECALL                         R19 R12 K18 ["IsDescendantOf"]
      510 CALL                             R19 2 1
      511 JUMPIFNOT                        R19 ; [+7]
      512 LOADK                            R21 K13 ["ObjectValue"]
      513 NAMECALL                         R19 R12 K2 ["IsA"]
      515 CALL                             R19 2 1
      516 JUMPIFNOT                        R19 ; [+2]
      517 MOVE                             R18 R12
      518 JUMP                             ; [+4]
      519 GETIMPORT                        R18 K35 [Instance.new]
      521 LOADK                            R19 K13 ["ObjectValue"]
      522 CALL                             R18 1 1
      523 JUMPIFNOT                        R17 ; [+5]
      524 JUMPIFEQ                         R17 R18 ; [+4]
      526 LOADNIL                          R19
      527 SETTABLEKS                       R19 R17 K36 ["Parent"]
      529 JUMPIFNOT                        R12 ; [+5]
      530 JUMPIFEQ                         R12 R18 ; [+4]
      532 LOADNIL                          R19
      533 SETTABLEKS                       R19 R12 K36 ["Parent"]
      535 JUMPIFNOT                        R14 ; [+5]
      536 JUMPIFEQ                         R14 R18 ; [+4]
      538 LOADNIL                          R19
      539 SETTABLEKS                       R19 R14 K36 ["Parent"]
      541 NAMECALL                         R19 R8 K49 ["GetChildren"]
      543 CALL                             R19 1 3
      544 FORGPREP                         R19
      545 LOADK                            R26 K13 ["ObjectValue"]
      546 NAMECALL                         R24 R23 K2 ["IsA"]
      548 CALL                             R24 2 1
      549 JUMPIFNOT                        R24 ; [+9]
      550 GETTABLEKS                       R24 R23 K19 ["Name"]
      552 JUMPIFNOTEQ                      R24 R15 ; [+6]
      554 JUMPIFEQ                         R23 R18 ; [+4]
      556 LOADNIL                          R24
      557 SETTABLEKS                       R24 R23 K36 ["Parent"]
      559 FORGLOOP                         R19 2 ; [-15]
      561 NAMECALL                         R19 R8 K11 ["GetOrderedInputPinNames"]
      563 CALL                             R19 1 1
      564 JUMPIFEQ                         R15 R3 ; [+19]
      566 GETIMPORT                        R20 K39 [table.find]
      568 MOVE                             R21 R19
      569 MOVE                             R22 R3
      570 CALL                             R20 2 1
      571 GETIMPORT                        R21 K39 [table.find]
      573 MOVE                             R22 R19
      574 MOVE                             R23 R15
      575 CALL                             R21 2 1
      576 JUMPIFNOT                        R20 ; [+1]
      577 SETTABLE                         R15 R19 R20
      578 JUMPIFNOT                        R21 ; [+5]
      579 GETIMPORT                        R22 K48 [table.remove]
      581 MOVE                             R23 R19
      582 MOVE                             R24 R21
      583 CALL                             R22 2 0
      584 GETIMPORT                        R20 K39 [table.find]
      586 MOVE                             R21 R19
      587 MOVE                             R22 R15
      588 CALL                             R20 2 1
      589 JUMPIF                           R20 ; [+7]
      590 FASTCALL2                        TABLE_INSERT R19 R15 ; [+5]
      592 MOVE                             R21 R19
      593 MOVE                             R22 R15
      594 GETIMPORT                        R20 K41 [table.insert]
      596 CALL                             R20 2 0
      597 MOVE                             R22 R19
      598 NAMECALL                         R20 R8 K42 ["SetOrderedInputPinNames"]
      600 CALL                             R20 2 0
      601 SETTABLEKS                       R15 R18 K19 ["Name"]
      603 SETTABLEKS                       R9 R18 K43 ["Value"]
      605 SETTABLEKS                       R8 R18 K36 ["Parent"]
      607 GETUPVAL                         R20 4
      608 GETTABLEKS                       R20 R20 K45 ["_onStateMachineStateConnected"]
      610 MOVE                             R21 R8
      611 MOVE                             R22 R18
      612 CALL                             R20 2 0
      613 MOVE                             R22 R18
      614 NAMECALL                         R20 R0 K50 ["instanceToId"]
      616 CALL                             R20 2 1
      617 MOVE                             R21 R15
      618 MOVE                             R22 R18
      619 RETURN                           R20 3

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
       16 GETTABLEKS                       R3 R0 K6 ["Util"]
       18 GETTABLEKS                       R3 R3 K8 ["Instances"]
       20 GETTABLEKS                       R3 R3 K9 ["InstanceRegistry"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K10 ["Parent"]
       29 GETTABLEKS                       R4 R4 K11 ["NativeInputPinUtils"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETIMPORT                        R5 K1 [script]
       36 GETTABLEKS                       R5 R5 K10 ["Parent"]
       38 GETTABLEKS                       R5 R5 K12 ["NativeNodeConfigUtils"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETIMPORT                        R6 K1 [script]
       45 GETTABLEKS                       R6 R6 K10 ["Parent"]
       47 GETTABLEKS                       R6 R6 K13 ["NativeParameterUtils"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETIMPORT                        R7 K1 [script]
       54 GETTABLEKS                       R7 R7 K10 ["Parent"]
       56 GETTABLEKS                       R7 R7 K14 ["NativeValueNodeUtils"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K10 ["Parent"]
       63 GETTABLEKS                       R8 R8 K15 ["NodeGraphing"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K16 ["Components"]
       70 GETTABLEKS                       R9 R9 K17 ["NodeView"]
       72 GETTABLEKS                       R9 R9 K18 ["StateMachine"]
       74 GETTABLEKS                       R9 R9 K19 ["StateMachineTransitionNaming"]
       76 CALL                             R8 1 1
       77 GETIMPORT                        R9 K5 [require]
       79 GETTABLEKS                       R10 R0 K20 ["Flags"]
       81 GETTABLEKS                       R10 R10 K21 ["getFFlagAnimGraphUIDisallowParameterNodeDeletionOnNodeDelete"]
       83 CALL                             R9 1 1
       84 GETIMPORT                        R10 K5 [require]
       86 GETTABLEKS                       R11 R0 K20 ["Flags"]
       88 GETTABLEKS                       R11 R11 K22 ["getFFlagAnimGraphUIEnableValueNodes"]
       90 CALL                             R10 1 1
       91 GETIMPORT                        R11 K5 [require]
       93 GETTABLEKS                       R12 R0 K20 ["Flags"]
       95 GETTABLEKS                       R12 R12 K23 ["getFFlagAnimGraphUIInputIds"]
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K5 [require]
      100 GETTABLEKS                       R13 R0 K20 ["Flags"]
      102 GETTABLEKS                       R13 R13 K24 ["getFFlagAnimGraphUIKeepParameterNoodlesOnDrag"]
      104 CALL                             R12 1 1
      105 GETIMPORT                        R13 K5 [require]
      107 GETTABLEKS                       R14 R0 K20 ["Flags"]
      109 GETTABLEKS                       R14 R14 K25 ["getFFlagAnimGraphUIRemoveOrphanedParameterWires"]
      111 CALL                             R13 1 1
      112 GETIMPORT                        R14 K5 [require]
      114 GETTABLEKS                       R15 R0 K20 ["Flags"]
      116 GETTABLEKS                       R15 R15 K26 ["getFFlagAnimGraphUI_FixUndoHistory"]
      118 CALL                             R14 1 1
      119 GETIMPORT                        R15 K5 [require]
      121 GETTABLEKS                       R16 R0 K20 ["Flags"]
      123 GETTABLEKS                       R16 R16 K27 ["getFFlagAnimGraphUI_KeepDynamicInputOnNodeDelete"]
      125 CALL                             R15 1 1
      126 GETIMPORT                        R16 K5 [require]
      128 GETTABLEKS                       R17 R0 K20 ["Flags"]
      130 GETTABLEKS                       R17 R17 K28 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
      132 CALL                             R16 1 1
      133 GETIMPORT                        R17 K5 [require]
      135 GETTABLEKS                       R18 R0 K16 ["Components"]
      137 GETTABLEKS                       R18 R18 K17 ["NodeView"]
      139 GETTABLEKS                       R18 R18 K18 ["StateMachine"]
      141 GETTABLEKS                       R18 R18 K29 ["supportsStateMachineNode"]
      143 CALL                             R17 1 1
      144 NEWTABLE                         R18 16 0
      146 DUPCLOSURE                       R19 K30 [PROTO_1]
      147 CAPTURE                          VAL R14
      148 CAPTURE                          VAL R15
      149 CAPTURE                          VAL R3
      150 CAPTURE                          VAL R6
      151 CAPTURE                          VAL R5
      152 SETTABLEKS                       R19 R18 K31 ["cleanUpWiresForDeletedNode"]
      154 DUPCLOSURE                       R19 K32 [PROTO_2]
      155 CAPTURE                          VAL R11
      156 CAPTURE                          VAL R18
      157 CAPTURE                          VAL R3
      158 CAPTURE                          VAL R12
      159 SETTABLEKS                       R19 R18 K33 ["deleteNodeInput"]
      161 DUPCLOSURE                       R19 K34 [PROTO_3]
      162 CAPTURE                          VAL R3
      163 CAPTURE                          VAL R12
      164 CAPTURE                          VAL R18
      165 SETTABLEKS                       R19 R18 K35 ["removeNodeInputConnection"]
      167 DUPCLOSURE                       R19 K36 [PROTO_4]
      168 CAPTURE                          VAL R3
      169 CAPTURE                          VAL R18
      170 SETTABLEKS                       R19 R18 K37 ["removeNodeOutputConnection"]
      172 DUPCLOSURE                       R19 K38 [PROTO_5]
      173 CAPTURE                          VAL R10
      174 CAPTURE                          VAL R6
      175 CAPTURE                          VAL R5
      176 CAPTURE                          VAL R12
      177 CAPTURE                          VAL R18
      178 CAPTURE                          VAL R13
      179 SETTABLEKS                       R19 R18 K39 ["_removeConnectionBinding"]
      181 DUPCLOSURE                       R19 K40 [PROTO_6]
      182 CAPTURE                          VAL R7
      183 CAPTURE                          VAL R18
      184 SETTABLEKS                       R19 R18 K41 ["breakNodeConnections"]
      186 DUPCLOSURE                       R19 K42 [PROTO_7]
      187 CAPTURE                          VAL R10
      188 CAPTURE                          VAL R6
      189 SETTABLEKS                       R19 R18 K43 ["_removeInputLabelParameterWires"]
      191 DUPCLOSURE                       R19 K44 [PROTO_8]
      192 CAPTURE                          VAL R10
      193 CAPTURE                          VAL R6
      194 CAPTURE                          VAL R5
      195 CAPTURE                          VAL R9
      196 CAPTURE                          VAL R1
      197 SETTABLEKS                       R19 R18 K45 ["setParameterConnection"]
      199 DUPCLOSURE                       R19 K46 [PROTO_9]
      200 CAPTURE                          VAL R6
      201 SETTABLEKS                       R19 R18 K47 ["setValueNodeConnection"]
      203 DUPCLOSURE                       R19 K48 [PROTO_10]
      204 CAPTURE                          VAL R1
      205 SETTABLEKS                       R19 R18 K49 ["_readStateMachineStatePosition"]
      207 DUPCLOSURE                       R19 K50 [PROTO_11]
      208 CAPTURE                          VAL R18
      209 SETTABLEKS                       R19 R18 K51 ["_findFreeStateMachineStatePosition"]
      211 DUPCLOSURE                       R19 K52 [PROTO_12]
      212 CAPTURE                          VAL R16
      213 CAPTURE                          VAL R17
      214 CAPTURE                          VAL R8
      215 CAPTURE                          VAL R18
      216 CAPTURE                          VAL R4
      217 SETTABLEKS                       R19 R18 K53 ["_onStateMachineStateConnected"]
      219 DUPCLOSURE                       R19 K54 [PROTO_13]
      220 CAPTURE                          VAL R10
      221 CAPTURE                          VAL R6
      222 CAPTURE                          VAL R3
      223 CAPTURE                          VAL R7
      224 CAPTURE                          VAL R18
      225 CAPTURE                          VAL R11
      226 CAPTURE                          VAL R4
      227 CAPTURE                          VAL R1
      228 SETTABLEKS                       R19 R18 K55 ["setNodeConnection"]
      230 RETURN                           R18 1
