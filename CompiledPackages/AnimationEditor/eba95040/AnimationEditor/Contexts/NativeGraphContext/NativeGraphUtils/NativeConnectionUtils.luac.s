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
        0 OR                               R8 R6 R2
        1 MOVE                             R11 R3
        2 LOADNIL                          R12
        3 NAMECALL                         R9 R8 K0 ["SetAttribute"]
        5 CALL                             R9 3 0
        6 JUMPIFEQKNIL                     R5 ; [+13]
        8 MOVE                             R12 R1
        9 NAMECALL                         R10 R5 K1 ["IsDescendantOf"]
       11 CALL                             R10 2 1
       12 JUMPIFNOT                        R10 ; [+7]
       13 LOADK                            R12 K2 ["ObjectValue"]
       14 NAMECALL                         R10 R5 K3 ["IsA"]
       16 CALL                             R10 2 1
       17 JUMPIFNOT                        R10 ; [+2]
       18 MOVE                             R9 R5
       19 JUMP                             ; [+4]
       20 GETIMPORT                        R9 K6 [Instance.new]
       22 LOADK                            R10 K2 ["ObjectValue"]
       23 CALL                             R9 1 1
       24 GETTABLEKS                       R10 R9 K7 ["Value"]
       26 LOADNIL                          R11
       27 JUMPIFNOT                        R10 ; [+17]
       28 LOADK                            R14 K8 ["AnimationValueOutputDefinition"]
       29 NAMECALL                         R12 R10 K3 ["IsA"]
       31 CALL                             R12 2 1
       32 JUMPIFNOT                        R12 ; [+12]
       33 GETTABLEKS                       R12 R10 K9 ["Parent"]
       35 JUMPIFNOTEQ                      R12 R4 ; [+9]
       37 JUMPIFEQKNIL                     R7 ; [+5]
       39 GETTABLEKS                       R12 R10 K10 ["Name"]
       41 JUMPIFNOTEQ                      R12 R7 ; [+3]
       43 MOVE                             R11 R10
       44 JUMP                             ; [+21]
       45 JUMPIFNOT                        R10 ; [+9]
       46 GETUPVAL                         R12 0
       47 GETTABLEKS                       R12 R12 K11 ["isValueOutputEndpoint"]
       49 MOVE                             R13 R10
       50 CALL                             R12 1 1
       51 JUMPIFNOT                        R12 ; [+3]
       52 LOADNIL                          R12
       53 SETTABLEKS                       R12 R10 K9 ["Parent"]
       55 GETIMPORT                        R12 K6 [Instance.new]
       57 LOADK                            R13 K8 ["AnimationValueOutputDefinition"]
       58 CALL                             R12 1 1
       59 MOVE                             R11 R12
       60 JUMPIFEQKNIL                     R7 ; [+3]
       62 SETTABLEKS                       R7 R11 K10 ["Name"]
       64 SETTABLEKS                       R4 R11 K9 ["Parent"]
       66 SETTABLEKS                       R3 R9 K10 ["Name"]
       68 SETTABLEKS                       R11 R9 K7 ["Value"]
       70 SETTABLEKS                       R8 R9 K9 ["Parent"]
       72 MOVE                             R14 R9
       73 NAMECALL                         R12 R0 K12 ["instanceToId"]
       75 CALL                             R12 2 1
       76 MOVE                             R13 R3
       77 MOVE                             R14 R9
       78 RETURN                           R12 3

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
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R0 R1 ; [+3]
        3 LOADB                            R1 1
        4 RETURN                           R1 1
        5 GETUPVAL                         R2 1
        6 GETTABLE                         R1 R2 R0
        7 JUMPIFNOT                        R1 ; [+2]
        8 LOADB                            R1 0
        9 RETURN                           R1 1
       10 GETUPVAL                         R1 1
       11 LOADB                            R2 1
       12 SETTABLE                         R2 R1 R0
       13 NAMECALL                         R1 R0 K0 ["GetChildren"]
       15 CALL                             R1 1 3
       16 FORGPREP                         R1
       17 LOADK                            R9 K1 ["ObjectValue"]
       18 NAMECALL                         R7 R5 K2 ["IsA"]
       20 CALL                             R7 2 1
       21 JUMPIFNOT                        R7 ; [+3]
       22 GETTABLEKS                       R6 R5 K3 ["Value"]
       24 JUMP                             ; [+1]
       25 LOADNIL                          R6
       26 JUMPIFEQKNIL                     R6 ; [+17]
       28 LOADK                            R9 K4 ["AnimationValueOutputDefinition"]
       29 NAMECALL                         R7 R6 K2 ["IsA"]
       31 CALL                             R7 2 1
       32 JUMPIFNOT                        R7 ; [+11]
       33 GETTABLEKS                       R7 R6 K5 ["Parent"]
       35 JUMPIFEQKNIL                     R7 ; [+8]
       37 GETUPVAL                         R7 2
       38 GETTABLEKS                       R8 R6 K5 ["Parent"]
       40 CALL                             R7 1 1
       41 JUMPIFNOT                        R7 ; [+2]
       42 LOADB                            R7 1
       43 RETURN                           R7 1
       44 FORGLOOP                         R1 2 ; [-28]
       46 LOADB                            R1 0
       47 RETURN                           R1 1

PROTO_14:
        0 NEWTABLE                         R2 0 0
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          VAL R2
        5 CAPTURE                          VAL R3
        6 MOVE                             R4 R3
        7 MOVE                             R5 R0
        8 CALL                             R4 1 1
        9 RETURN                           R4 1

PROTO_15:
        0 LOADK                            R9 K0 ["AnimationGraphDefinition"]
        1 NAMECALL                         R7 R2 K1 ["FindFirstAncestorWhichIsA"]
        3 CALL                             R7 2 1
        4 JUMPIFNOT                        R7 ; [+1]
        5 JUMPIF                           R5 ; [+4]
        6 LOADNIL                          R8
        7 LOADNIL                          R9
        8 LOADNIL                          R10
        9 RETURN                           R8 3
       10 GETUPVAL                         R8 0
       11 GETTABLEKS                       R8 R8 K2 ["takesConnection"]
       13 MOVE                             R9 R4
       14 CALL                             R8 1 1
       15 JUMPIF                           R8 ; [+12]
       16 GETIMPORT                        R8 K4 [warn]
       18 LOADK                            R9 K5 ["%* is read when the graph compiles, so it cannot be wired"]
       19 MOVE                             R11 R4
       20 NAMECALL                         R9 R9 K6 ["format"]
       22 CALL                             R9 2 1
       23 CALL                             R8 1 0
       24 LOADNIL                          R8
       25 LOADNIL                          R9
       26 LOADNIL                          R10
       27 RETURN                           R8 3
       28 GETUPVAL                         R8 1
       29 GETTABLEKS                       R8 R8 K7 ["findNodeInputBinding"]
       31 MOVE                             R9 R1
       32 MOVE                             R10 R3
       33 MOVE                             R11 R4
       34 LOADNIL                          R12
       35 LOADNIL                          R13
       36 CALL                             R8 5 1
       37 JUMPIFNOT                        R8 ; [+6]
       38 GETTABLEKS                       R11 R8 K8 ["wireId"]
       40 NAMECALL                         R9 R0 K9 ["idToInstance"]
       42 CALL                             R9 2 1
       43 JUMP                             ; [+1]
       44 LOADNIL                          R9
       45 GETUPVAL                         R10 2
       46 GETTABLEKS                       R10 R10 K10 ["isValueNode"]
       48 MOVE                             R11 R5
       49 CALL                             R10 1 1
       50 JUMPIFNOT                        R10 ; [+43]
       51 GETUPVAL                         R10 3
       52 GETTABLEKS                       R10 R10 K11 ["_valueNodeDependsOn"]
       54 MOVE                             R11 R5
       55 MOVE                             R12 R2
       56 CALL                             R10 2 1
       57 JUMPIFNOT                        R10 ; [+15]
       58 GETIMPORT                        R10 K4 [warn]
       60 LOADK                            R11 K12 ["%* cannot feed %*: it already depends on it"]
       61 GETTABLEKS                       R13 R5 K13 ["Name"]
       63 GETTABLEKS                       R14 R2 K13 ["Name"]
       65 NAMECALL                         R11 R11 K6 ["format"]
       67 CALL                             R11 3 1
       68 CALL                             R10 1 0
       69 LOADNIL                          R10
       70 LOADNIL                          R11
       71 LOADNIL                          R12
       72 RETURN                           R10 3
       73 GETUPVAL                         R10 3
       74 GETTABLEKS                       R10 R10 K14 ["setValueNodeConnection"]
       76 MOVE                             R11 R0
       77 MOVE                             R12 R7
       78 MOVE                             R13 R2
       79 MOVE                             R14 R4
       80 MOVE                             R15 R5
       81 MOVE                             R16 R9
       82 LOADNIL                          R17
       83 GETUPVAL                         R19 0
       84 GETTABLEKS                       R19 R19 K15 ["isFeatureMatchNode"]
       86 MOVE                             R20 R5
       87 CALL                             R19 1 1
       88 JUMPIFNOT                        R19 ; [+2]
       89 MOVE                             R18 R6
       90 JUMP                             ; [+1]
       91 LOADNIL                          R18
       92 CALL                             R10 8 -1
       93 RETURN                           R10 -1
       94 LOADK                            R12 K16 ["Folder"]
       95 NAMECALL                         R10 R5 K17 ["IsA"]
       97 CALL                             R10 2 1
       98 JUMPIFNOT                        R10 ; [+13]
       99 GETUPVAL                         R10 3
      100 GETTABLEKS                       R10 R10 K18 ["setParameterConnection"]
      102 MOVE                             R11 R0
      103 MOVE                             R12 R7
      104 MOVE                             R13 R2
      105 MOVE                             R14 R3
      106 MOVE                             R15 R4
      107 MOVE                             R16 R5
      108 MOVE                             R17 R9
      109 LOADNIL                          R18
      110 CALL                             R10 8 -1
      111 RETURN                           R10 -1
      112 LOADNIL                          R10
      113 LOADNIL                          R11
      114 LOADNIL                          R12
      115 RETURN                           R10 3

PROTO_16:
        0 MOVE                             R10 R2
        1 NAMECALL                         R8 R0 K0 ["idToInstance"]
        3 CALL                             R8 2 1
        4 JUMPIFEQKNIL                     R4 ; [+6]
        6 MOVE                             R11 R4
        7 NAMECALL                         R9 R0 K0 ["idToInstance"]
        9 CALL                             R9 2 1
       10 JUMP                             ; [+1]
       11 LOADNIL                          R9
       12 GETUPVAL                         R10 0
       13 CALL                             R10 0 1
       14 JUMPIFNOT                        R10 ; [+18]
       15 JUMPIFEQKNIL                     R8 ; [+17]
       17 GETUPVAL                         R10 1
       18 GETTABLEKS                       R10 R10 K1 ["isFeatureMatchNode"]
       20 MOVE                             R11 R8
       21 CALL                             R10 1 1
       22 JUMPIFNOT                        R10 ; [+10]
       23 GETUPVAL                         R10 2
       24 MOVE                             R11 R0
       25 MOVE                             R12 R1
       26 MOVE                             R13 R8
       27 MOVE                             R14 R2
       28 MOVE                             R15 R3
       29 MOVE                             R16 R9
       30 MOVE                             R17 R5
       31 CALL                             R10 7 -1
       32 RETURN                           R10 -1
       33 JUMPIFEQKNIL                     R8 ; [+6]
       35 LOADK                            R12 K2 ["AnimationNodeDefinition"]
       36 NAMECALL                         R10 R8 K3 ["IsA"]
       38 CALL                             R10 2 1
       39 JUMPIF                           R10 ; [+1]
       40 RETURN                           R0 0
       41 LOADK                            R12 K4 ["AnimationGraphDefinition"]
       42 NAMECALL                         R10 R8 K5 ["FindFirstAncestorWhichIsA"]
       44 CALL                             R10 2 1
       45 JUMPIF                           R10 ; [+1]
       46 RETURN                           R0 0
       47 LOADNIL                          R11
       48 LOADNIL                          R12
       49 JUMPIFNOT                        R9 ; [+38]
       50 JUMPIFNOT                        R4 ; [+37]
       51 JUMPIFNOT                        R5 ; [+36]
       52 LOADK                            R15 K2 ["AnimationNodeDefinition"]
       53 NAMECALL                         R13 R9 K3 ["IsA"]
       55 CALL                             R13 2 1
       56 JUMPIF                           R13 ; [+14]
       57 LOADK                            R15 K6 ["Folder"]
       58 NAMECALL                         R13 R9 K3 ["IsA"]
       60 CALL                             R13 2 1
       61 JUMPIF                           R13 ; [+9]
       62 GETUPVAL                         R13 3
       63 CALL                             R13 0 1
       64 JUMPIFNOT                        R13 ; [+23]
       65 GETUPVAL                         R13 4
       66 GETTABLEKS                       R13 R13 K7 ["isValueNode"]
       68 MOVE                             R14 R9
       69 CALL                             R13 1 1
       70 JUMPIFNOT                        R13 ; [+17]
       71 GETUPVAL                         R13 5
       72 GETTABLEKS                       R13 R13 K8 ["findNodeOutputBinding"]
       74 MOVE                             R14 R1
       75 MOVE                             R15 R4
       76 MOVE                             R16 R5
       77 CALL                             R13 3 1
       78 MOVE                             R11 R13
       79 JUMPIFNOT                        R11 ; [+7]
       80 GETTABLEKS                       R15 R11 K9 ["wireId"]
       82 NAMECALL                         R13 R0 K0 ["idToInstance"]
       84 CALL                             R13 2 1
       85 MOVE                             R12 R13
       86 JUMP                             ; [+1]
       87 LOADNIL                          R12
       88 GETUPVAL                         R13 5
       89 GETTABLEKS                       R13 R13 K10 ["findNodeInputBinding"]
       91 MOVE                             R14 R1
       92 MOVE                             R15 R2
       93 MOVE                             R16 R3
       94 MOVE                             R17 R6
       95 MOVE                             R18 R7
       96 CALL                             R13 5 1
       97 JUMPIFNOT                        R13 ; [+6]
       98 GETTABLEKS                       R16 R13 K9 ["wireId"]
      100 NAMECALL                         R14 R0 K0 ["idToInstance"]
      102 CALL                             R14 2 1
      103 JUMP                             ; [+1]
      104 LOADNIL                          R14
      105 GETUPVAL                         R15 3
      106 CALL                             R15 0 1
      107 JUMPIFNOT                        R15 ; [+64]
      108 JUMPIFNOT                        R9 ; [+63]
      109 GETUPVAL                         R15 4
      110 GETTABLEKS                       R15 R15 K7 ["isValueNode"]
      112 MOVE                             R16 R9
      113 CALL                             R15 1 1
      114 JUMPIFNOT                        R15 ; [+57]
      115 GETUPVAL                         R15 6
      116 GETTABLEKS                       R15 R15 K11 ["getFFlagAnimGraphUI_ValueNodeInputProperties"]
      118 CALL                             R15 0 1
      119 JUMPIF                           R15 ; [+8]
      120 JUMPIFNOTEQKNIL                  R6 ; [+3]
      122 JUMPIFEQKNIL                     R7 ; [+5]
      124 LOADNIL                          R15
      125 LOADNIL                          R16
      126 LOADNIL                          R17
      127 RETURN                           R15 3
      128 LOADNIL                          R15
      129 JUMPIFEQKNIL                     R6 ; [+18]
      131 NAMECALL                         R16 R8 K12 ["GetOrderedInputPinNames"]
      133 CALL                             R16 1 1
      134 GETTABLE                         R17 R16 R6
      135 JUMPIFNOT                        R17 ; [+12]
      136 MOVE                             R20 R17
      137 NAMECALL                         R18 R8 K13 ["FindFirstChild"]
      139 CALL                             R18 2 1
      140 JUMPIFEQKNIL                     R18 ; [+7]
      142 LOADK                            R21 K14 ["ObjectValue"]
      143 NAMECALL                         R19 R18 K3 ["IsA"]
      145 CALL                             R19 2 1
      146 JUMPIFNOT                        R19 ; [+1]
      147 MOVE                             R15 R18
      148 GETUPVAL                         R16 7
      149 GETTABLEKS                       R16 R16 K15 ["setValueNodeConnection"]
      151 MOVE                             R17 R0
      152 MOVE                             R18 R10
      153 MOVE                             R19 R8
      154 MOVE                             R20 R3
      155 MOVE                             R21 R9
      156 MOVE                             R22 R14
      157 MOVE                             R23 R15
      158 GETUPVAL                         R25 0
      159 CALL                             R25 0 1
      160 JUMPIFNOT                        R25 ; [+8]
      161 GETUPVAL                         R25 1
      162 GETTABLEKS                       R25 R25 K1 ["isFeatureMatchNode"]
      164 MOVE                             R26 R9
      165 CALL                             R25 1 1
      166 JUMPIFNOT                        R25 ; [+2]
      167 MOVE                             R24 R5
      168 JUMP                             ; [+1]
      169 LOADNIL                          R24
      170 CALL                             R16 8 -1
      171 RETURN                           R16 -1
      172 JUMPIFNOT                        R9 ; [+56]
      173 LOADK                            R17 K6 ["Folder"]
      174 NAMECALL                         R15 R9 K3 ["IsA"]
      176 CALL                             R15 2 1
      177 JUMPIFNOT                        R15 ; [+51]
      178 LOADNIL                          R15
      179 GETUPVAL                         R16 8
      180 CALL                             R16 0 1
      181 JUMPIFNOT                        R16 ; [+15]
      182 JUMPIFEQKNIL                     R7 ; [+14]
      184 MOVE                             R18 R7
      185 NAMECALL                         R16 R0 K0 ["idToInstance"]
      187 CALL                             R16 2 1
      188 JUMPIFEQKNIL                     R16 ; [+27]
      190 LOADK                            R19 K14 ["ObjectValue"]
      191 NAMECALL                         R17 R16 K3 ["IsA"]
      193 CALL                             R17 2 1
      194 JUMPIFNOT                        R17 ; [+21]
      195 MOVE                             R15 R16
      196 JUMP                             ; [+19]
      197 JUMPIFEQKNIL                     R6 ; [+18]
      199 NAMECALL                         R16 R8 K12 ["GetOrderedInputPinNames"]
      201 CALL                             R16 1 1
      202 GETTABLE                         R17 R16 R6
      203 JUMPIFNOT                        R17 ; [+12]
      204 MOVE                             R20 R17
      205 NAMECALL                         R18 R8 K13 ["FindFirstChild"]
      207 CALL                             R18 2 1
      208 JUMPIFEQKNIL                     R18 ; [+7]
      210 LOADK                            R21 K14 ["ObjectValue"]
      211 NAMECALL                         R19 R18 K3 ["IsA"]
      213 CALL                             R19 2 1
      214 JUMPIFNOT                        R19 ; [+1]
      215 MOVE                             R15 R18
      216 GETUPVAL                         R16 7
      217 GETTABLEKS                       R16 R16 K16 ["setParameterConnection"]
      219 MOVE                             R17 R0
      220 MOVE                             R18 R10
      221 MOVE                             R19 R8
      222 MOVE                             R20 R2
      223 MOVE                             R21 R3
      224 MOVE                             R22 R9
      225 MOVE                             R23 R14
      226 MOVE                             R24 R15
      227 CALL                             R16 8 -1
      228 RETURN                           R16 -1
      229 GETUPVAL                         R15 8
      230 CALL                             R15 0 1
      231 JUMPIFNOT                        R15 ; [+164]
      232 JUMPIFEQKNIL                     R7 ; [+6]
      234 MOVE                             R17 R7
      235 NAMECALL                         R15 R0 K0 ["idToInstance"]
      237 CALL                             R15 2 1
      238 JUMP                             ; [+1]
      239 LOADNIL                          R15
      240 JUMPIFEQKNIL                     R4 ; [+17]
      242 JUMPIFEQKNIL                     R5 ; [+15]
      244 JUMPIFEQKNIL                     R12 ; [+13]
      246 JUMPIFEQ                         R12 R15 ; [+11]
      248 JUMPIFEQ                         R12 R14 ; [+9]
      250 GETUPVAL                         R16 7
      251 GETTABLEKS                       R16 R16 K17 ["removeNodeOutputConnection"]
      253 MOVE                             R17 R0
      254 MOVE                             R18 R1
      255 MOVE                             R19 R4
      256 MOVE                             R20 R5
      257 CALL                             R16 4 0
      258 GETUPVAL                         R16 5
      259 GETTABLEKS                       R16 R16 K18 ["hasDynamicInputPins"]
      261 MOVE                             R17 R1
      262 MOVE                             R18 R2
      263 CALL                             R16 2 1
      264 LOADNIL                          R17
      265 LOADNIL                          R18
      266 JUMPIFEQKNIL                     R15 ; [+15]
      268 LOADK                            R21 K14 ["ObjectValue"]
      269 NAMECALL                         R19 R15 K3 ["IsA"]
      271 CALL                             R19 2 1
      272 JUMPIFNOT                        R19 ; [+9]
      273 MOVE                             R21 R10
      274 NAMECALL                         R19 R15 K19 ["IsDescendantOf"]
      276 CALL                             R19 2 1
      277 JUMPIFNOT                        R19 ; [+4]
      278 MOVE                             R17 R15
      279 GETTABLEKS                       R18 R17 K20 ["Name"]
      281 JUMP                             ; [+98]
      282 NAMECALL                         R19 R8 K12 ["GetOrderedInputPinNames"]
      284 CALL                             R19 1 1
      285 JUMPIFNOT                        R16 ; [+54]
      286 MOVE                             R20 R3
      287 JUMPIFNOT                        R9 ; [+44]
      288 JUMPIFNOT                        R4 ; [+43]
      289 GETUPVAL                         R21 9
      290 GETTABLEKS                       R21 R21 K21 ["getOrCreateConfigInstance"]
      292 MOVE                             R22 R9
      293 GETUPVAL                         R23 10
      294 GETTABLEKS                       R23 R23 K22 ["NODE_CONFIGURATION_NAME"]
      296 CALL                             R21 2 1
      297 GETUPVAL                         R23 10
      298 GETTABLEKS                       R23 R23 K23 ["NODE_ATTRIBUTES"]
      300 GETTABLEKS                       R23 R23 K24 ["DisplayName"]
      302 NAMECALL                         R21 R21 K25 ["GetAttribute"]
      304 CALL                             R21 2 1
      305 GETTABLEKS                       R24 R1 K26 ["lookup"]
      307 GETTABLE                         R23 R24 R4
      308 JUMPIFNOT                        R23 ; [+6]
      309 GETTABLEKS                       R23 R1 K26 ["lookup"]
      311 GETTABLE                         R22 R23 R4
      312 GETTABLEKS                       R22 R22 K27 ["name"]
      314 JUMPIF                           R22 ; [+2]
      315 GETTABLEKS                       R22 R9 K20 ["Name"]
      317 LOADK                            R25 K28 ["Node%d*$"]
      318 LOADK                            R26 K29 [""]
      319 NAMECALL                         R23 R22 K30 ["gsub"]
      321 CALL                             R23 3 1
      322 MOVE                             R22 R23
      323 JUMPIFNOT                        R21 ; [+7]
      324 FASTCALL1                        TOSTRING R21 ; [+3]
      325 MOVE                             R24 R21
      326 GETIMPORT                        R23 K32 [tostring]
      328 CALL                             R23 1 1
      329 MOVE                             R20 R23
      330 JUMP                             ; [+1]
      331 MOVE                             R20 R22
      332 GETUPVAL                         R21 5
      333 GETTABLEKS                       R21 R21 K33 ["getDynamicInputPinNameFromInputPinIds"]
      335 MOVE                             R22 R19
      336 MOVE                             R23 R20
      337 CALL                             R21 2 1
      338 MOVE                             R18 R21
      339 JUMP                             ; [+1]
      340 MOVE                             R18 R3
      341 MOVE                             R22 R18
      342 NAMECALL                         R20 R8 K13 ["FindFirstChild"]
      344 CALL                             R20 2 1
      345 JUMPIFEQKNIL                     R20 ; [+8]
      347 LOADK                            R23 K14 ["ObjectValue"]
      348 NAMECALL                         R21 R20 K3 ["IsA"]
      350 CALL                             R21 2 1
      351 JUMPIFNOT                        R21 ; [+2]
      352 MOVE                             R17 R20
      353 JUMP                             ; [+9]
      354 GETIMPORT                        R21 K36 [Instance.new]
      356 LOADK                            R22 K14 ["ObjectValue"]
      357 CALL                             R21 1 1
      358 MOVE                             R17 R21
      359 SETTABLEKS                       R18 R17 K20 ["Name"]
      361 SETTABLEKS                       R8 R17 K37 ["Parent"]
      363 GETIMPORT                        R21 K40 [table.find]
      365 MOVE                             R22 R19
      366 MOVE                             R23 R18
      367 CALL                             R21 2 1
      368 JUMPIF                           R21 ; [+11]
      369 FASTCALL2                        TABLE_INSERT R19 R18 ; [+5]
      371 MOVE                             R22 R19
      372 MOVE                             R23 R18
      373 GETIMPORT                        R21 K42 [table.insert]
      375 CALL                             R21 2 0
      376 MOVE                             R23 R19
      377 NAMECALL                         R21 R8 K43 ["SetOrderedInputPinNames"]
      379 CALL                             R21 2 0
      380 SETTABLEKS                       R9 R17 K44 ["Value"]
      382 MOVE                             R21 R17
      383 NAMECALL                         R19 R0 K45 ["ensureInputId"]
      385 CALL                             R19 2 1
      386 GETUPVAL                         R20 7
      387 GETTABLEKS                       R20 R20 K46 ["_onStateMachineStateConnected"]
      389 MOVE                             R21 R8
      390 MOVE                             R22 R17
      391 CALL                             R20 2 0
      392 MOVE                             R20 R19
      393 MOVE                             R21 R18
      394 MOVE                             R22 R17
      395 RETURN                           R20 3
      396 LOADNIL                          R15
      397 GETUPVAL                         R16 5
      398 GETTABLEKS                       R16 R16 K18 ["hasDynamicInputPins"]
      400 MOVE                             R17 R1
      401 MOVE                             R18 R2
      402 CALL                             R16 2 1
      403 JUMPIFNOT                        R16 ; [+86]
      404 NAMECALL                         R16 R8 K12 ["GetOrderedInputPinNames"]
      406 CALL                             R16 1 1
      407 JUMPIFNOT                        R11 ; [+7]
      408 GETIMPORT                        R17 K40 [table.find]
      410 MOVE                             R18 R16
      411 GETTABLEKS                       R19 R11 K47 ["inputNodePinId"]
      413 CALL                             R17 2 1
      414 JUMP                             ; [+1]
      415 LOADNIL                          R17
      416 JUMPIFNOT                        R17 ; [+5]
      417 GETIMPORT                        R18 K49 [table.remove]
      419 MOVE                             R19 R16
      420 MOVE                             R20 R17
      421 CALL                             R18 2 0
      422 JUMPIFNOT                        R13 ; [+7]
      423 GETIMPORT                        R18 K40 [table.find]
      425 MOVE                             R19 R16
      426 GETTABLEKS                       R20 R13 K47 ["inputNodePinId"]
      428 CALL                             R18 2 1
      429 JUMP                             ; [+1]
      430 LOADNIL                          R18
      431 JUMPIFNOT                        R18 ; [+5]
      432 GETIMPORT                        R19 K49 [table.remove]
      434 MOVE                             R20 R16
      435 MOVE                             R21 R18
      436 CALL                             R19 2 0
      437 JUMPIFNOT                        R9 ; [+50]
      438 JUMPIFNOT                        R4 ; [+49]
      439 GETUPVAL                         R19 9
      440 GETTABLEKS                       R19 R19 K21 ["getOrCreateConfigInstance"]
      442 MOVE                             R20 R9
      443 GETUPVAL                         R21 10
      444 GETTABLEKS                       R21 R21 K22 ["NODE_CONFIGURATION_NAME"]
      446 CALL                             R19 2 1
      447 GETUPVAL                         R21 10
      448 GETTABLEKS                       R21 R21 K23 ["NODE_ATTRIBUTES"]
      450 GETTABLEKS                       R21 R21 K24 ["DisplayName"]
      452 NAMECALL                         R19 R19 K25 ["GetAttribute"]
      454 CALL                             R19 2 1
      455 GETTABLEKS                       R22 R1 K26 ["lookup"]
      457 GETTABLE                         R21 R22 R4
      458 JUMPIFNOT                        R21 ; [+6]
      459 GETTABLEKS                       R21 R1 K26 ["lookup"]
      461 GETTABLE                         R20 R21 R4
      462 GETTABLEKS                       R20 R20 K27 ["name"]
      464 JUMPIF                           R20 ; [+2]
      465 GETTABLEKS                       R20 R9 K20 ["Name"]
      467 LOADK                            R23 K28 ["Node%d*$"]
      468 LOADK                            R24 K29 [""]
      469 NAMECALL                         R21 R20 K30 ["gsub"]
      471 CALL                             R21 3 1
      472 MOVE                             R20 R21
      473 GETUPVAL                         R21 5
      474 GETTABLEKS                       R21 R21 K33 ["getDynamicInputPinNameFromInputPinIds"]
      476 MOVE                             R22 R16
      477 JUMPIFNOT                        R19 ; [+6]
      478 FASTCALL1                        TOSTRING R19 ; [+3]
      479 MOVE                             R24 R19
      480 GETIMPORT                        R23 K32 [tostring]
      482 CALL                             R23 1 1
      483 JUMP                             ; [+1]
      484 MOVE                             R23 R20
      485 CALL                             R21 2 1
      486 MOVE                             R15 R21
      487 JUMP                             ; [+3]
      488 MOVE                             R15 R3
      489 JUMP                             ; [+1]
      490 MOVE                             R15 R3
      491 JUMPIFEQ                         R15 R3 ; [+9]
      493 GETUPVAL                         R16 5
      494 GETTABLEKS                       R16 R16 K10 ["findNodeInputBinding"]
      496 MOVE                             R17 R1
      497 MOVE                             R18 R2
      498 MOVE                             R19 R15
      499 CALL                             R16 3 1
      500 JUMP                             ; [+1]
      501 LOADNIL                          R16
      502 JUMPIFNOT                        R16 ; [+6]
      503 GETTABLEKS                       R19 R16 K9 ["wireId"]
      505 NAMECALL                         R17 R0 K0 ["idToInstance"]
      507 CALL                             R17 2 1
      508 JUMP                             ; [+1]
      509 LOADNIL                          R17
      510 JUMPIFEQKNIL                     R14 ; [+13]
      512 MOVE                             R21 R10
      513 NAMECALL                         R19 R14 K19 ["IsDescendantOf"]
      515 CALL                             R19 2 1
      516 JUMPIFNOT                        R19 ; [+7]
      517 LOADK                            R21 K14 ["ObjectValue"]
      518 NAMECALL                         R19 R14 K3 ["IsA"]
      520 CALL                             R19 2 1
      521 JUMPIFNOT                        R19 ; [+2]
      522 MOVE                             R18 R14
      523 JUMP                             ; [+32]
      524 JUMPIFEQKNIL                     R17 ; [+13]
      526 MOVE                             R21 R10
      527 NAMECALL                         R19 R17 K19 ["IsDescendantOf"]
      529 CALL                             R19 2 1
      530 JUMPIFNOT                        R19 ; [+7]
      531 LOADK                            R21 K14 ["ObjectValue"]
      532 NAMECALL                         R19 R17 K3 ["IsA"]
      534 CALL                             R19 2 1
      535 JUMPIFNOT                        R19 ; [+2]
      536 MOVE                             R18 R17
      537 JUMP                             ; [+18]
      538 JUMPIFEQKNIL                     R12 ; [+13]
      540 MOVE                             R21 R10
      541 NAMECALL                         R19 R12 K19 ["IsDescendantOf"]
      543 CALL                             R19 2 1
      544 JUMPIFNOT                        R19 ; [+7]
      545 LOADK                            R21 K14 ["ObjectValue"]
      546 NAMECALL                         R19 R12 K3 ["IsA"]
      548 CALL                             R19 2 1
      549 JUMPIFNOT                        R19 ; [+2]
      550 MOVE                             R18 R12
      551 JUMP                             ; [+4]
      552 GETIMPORT                        R18 K36 [Instance.new]
      554 LOADK                            R19 K14 ["ObjectValue"]
      555 CALL                             R18 1 1
      556 JUMPIFNOT                        R17 ; [+5]
      557 JUMPIFEQ                         R17 R18 ; [+4]
      559 LOADNIL                          R19
      560 SETTABLEKS                       R19 R17 K37 ["Parent"]
      562 JUMPIFNOT                        R12 ; [+5]
      563 JUMPIFEQ                         R12 R18 ; [+4]
      565 LOADNIL                          R19
      566 SETTABLEKS                       R19 R12 K37 ["Parent"]
      568 JUMPIFNOT                        R14 ; [+5]
      569 JUMPIFEQ                         R14 R18 ; [+4]
      571 LOADNIL                          R19
      572 SETTABLEKS                       R19 R14 K37 ["Parent"]
      574 NAMECALL                         R19 R8 K50 ["GetChildren"]
      576 CALL                             R19 1 3
      577 FORGPREP                         R19
      578 LOADK                            R26 K14 ["ObjectValue"]
      579 NAMECALL                         R24 R23 K3 ["IsA"]
      581 CALL                             R24 2 1
      582 JUMPIFNOT                        R24 ; [+9]
      583 GETTABLEKS                       R24 R23 K20 ["Name"]
      585 JUMPIFNOTEQ                      R24 R15 ; [+6]
      587 JUMPIFEQ                         R23 R18 ; [+4]
      589 LOADNIL                          R24
      590 SETTABLEKS                       R24 R23 K37 ["Parent"]
      592 FORGLOOP                         R19 2 ; [-15]
      594 NAMECALL                         R19 R8 K12 ["GetOrderedInputPinNames"]
      596 CALL                             R19 1 1
      597 JUMPIFEQ                         R15 R3 ; [+19]
      599 GETIMPORT                        R20 K40 [table.find]
      601 MOVE                             R21 R19
      602 MOVE                             R22 R3
      603 CALL                             R20 2 1
      604 GETIMPORT                        R21 K40 [table.find]
      606 MOVE                             R22 R19
      607 MOVE                             R23 R15
      608 CALL                             R21 2 1
      609 JUMPIFNOT                        R20 ; [+1]
      610 SETTABLE                         R15 R19 R20
      611 JUMPIFNOT                        R21 ; [+5]
      612 GETIMPORT                        R22 K49 [table.remove]
      614 MOVE                             R23 R19
      615 MOVE                             R24 R21
      616 CALL                             R22 2 0
      617 GETIMPORT                        R20 K40 [table.find]
      619 MOVE                             R21 R19
      620 MOVE                             R22 R15
      621 CALL                             R20 2 1
      622 JUMPIF                           R20 ; [+7]
      623 FASTCALL2                        TABLE_INSERT R19 R15 ; [+5]
      625 MOVE                             R21 R19
      626 MOVE                             R22 R15
      627 GETIMPORT                        R20 K42 [table.insert]
      629 CALL                             R20 2 0
      630 MOVE                             R22 R19
      631 NAMECALL                         R20 R8 K43 ["SetOrderedInputPinNames"]
      633 CALL                             R20 2 0
      634 SETTABLEKS                       R15 R18 K20 ["Name"]
      636 SETTABLEKS                       R9 R18 K44 ["Value"]
      638 SETTABLEKS                       R8 R18 K37 ["Parent"]
      640 GETUPVAL                         R20 7
      641 GETTABLEKS                       R20 R20 K46 ["_onStateMachineStateConnected"]
      643 MOVE                             R21 R8
      644 MOVE                             R22 R18
      645 CALL                             R20 2 0
      646 MOVE                             R22 R18
      647 NAMECALL                         R20 R0 K51 ["instanceToId"]
      649 CALL                             R20 2 1
      650 MOVE                             R21 R15
      651 MOVE                             R22 R18
      652 RETURN                           R20 3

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
       34 GETIMPORT                        R5 K1 [script]
       36 GETTABLEKS                       R5 R5 K13 ["Parent"]
       38 GETTABLEKS                       R5 R5 K14 ["NativeInputPinUtils"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETIMPORT                        R6 K1 [script]
       45 GETTABLEKS                       R6 R6 K13 ["Parent"]
       47 GETTABLEKS                       R6 R6 K15 ["NativeNodeConfigUtils"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETIMPORT                        R7 K1 [script]
       54 GETTABLEKS                       R7 R7 K13 ["Parent"]
       56 GETTABLEKS                       R7 R7 K16 ["NativeParameterUtils"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETIMPORT                        R8 K1 [script]
       63 GETTABLEKS                       R8 R8 K13 ["Parent"]
       65 GETTABLEKS                       R8 R8 K17 ["NativeValueNodeUtils"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K13 ["Parent"]
       72 GETTABLEKS                       R9 R9 K18 ["NodeGraphing"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K19 ["Components"]
       79 GETTABLEKS                       R10 R10 K20 ["NodeView"]
       81 GETTABLEKS                       R10 R10 K21 ["StateMachine"]
       83 GETTABLEKS                       R10 R10 K22 ["StateMachineTransitionNaming"]
       85 CALL                             R9 1 1
       86 GETIMPORT                        R10 K5 [require]
       88 GETTABLEKS                       R11 R0 K23 ["Flags"]
       90 GETTABLEKS                       R11 R11 K24 ["getFFlagAnimGraphUIDisallowParameterNodeDeletionOnNodeDelete"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K5 [require]
       95 GETTABLEKS                       R12 R0 K23 ["Flags"]
       97 GETTABLEKS                       R12 R12 K25 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       99 CALL                             R11 1 1
      100 GETIMPORT                        R12 K5 [require]
      102 GETTABLEKS                       R13 R0 K23 ["Flags"]
      104 GETTABLEKS                       R13 R13 K26 ["getFFlagAnimGraphUIEnableValueNodes"]
      106 CALL                             R12 1 1
      107 GETIMPORT                        R13 K5 [require]
      109 GETTABLEKS                       R14 R0 K23 ["Flags"]
      111 GETTABLEKS                       R14 R14 K27 ["getFFlagAnimGraphUIInputIds"]
      113 CALL                             R13 1 1
      114 GETIMPORT                        R14 K5 [require]
      116 GETTABLEKS                       R15 R0 K23 ["Flags"]
      118 GETTABLEKS                       R15 R15 K28 ["getFFlagAnimGraphUIKeepParameterNoodlesOnDrag"]
      120 CALL                             R14 1 1
      121 GETIMPORT                        R15 K5 [require]
      123 GETTABLEKS                       R16 R0 K23 ["Flags"]
      125 GETTABLEKS                       R16 R16 K29 ["getFFlagAnimGraphUIRemoveOrphanedParameterWires"]
      127 CALL                             R15 1 1
      128 GETIMPORT                        R16 K5 [require]
      130 GETTABLEKS                       R17 R0 K23 ["Flags"]
      132 GETTABLEKS                       R17 R17 K30 ["getFFlagAnimGraphUI_FixUndoHistory"]
      134 CALL                             R16 1 1
      135 GETIMPORT                        R17 K5 [require]
      137 GETTABLEKS                       R18 R0 K23 ["Flags"]
      139 GETTABLEKS                       R18 R18 K31 ["getFFlagAnimGraphUI_KeepDynamicInputOnNodeDelete"]
      141 CALL                             R17 1 1
      142 GETIMPORT                        R18 K5 [require]
      144 GETTABLEKS                       R19 R0 K23 ["Flags"]
      146 GETTABLEKS                       R19 R19 K32 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
      148 CALL                             R18 1 1
      149 GETIMPORT                        R19 K5 [require]
      151 GETTABLEKS                       R20 R0 K19 ["Components"]
      153 GETTABLEKS                       R20 R20 K20 ["NodeView"]
      155 GETTABLEKS                       R20 R20 K21 ["StateMachine"]
      157 GETTABLEKS                       R20 R20 K33 ["supportsStateMachineNode"]
      159 CALL                             R19 1 1
      160 NEWTABLE                         R20 16 0
      162 DUPCLOSURE                       R21 K34 [PROTO_1]
      163 CAPTURE                          VAL R16
      164 CAPTURE                          VAL R17
      165 CAPTURE                          VAL R4
      166 CAPTURE                          VAL R7
      167 CAPTURE                          VAL R6
      168 SETTABLEKS                       R21 R20 K35 ["cleanUpWiresForDeletedNode"]
      170 DUPCLOSURE                       R21 K36 [PROTO_2]
      171 CAPTURE                          VAL R13
      172 CAPTURE                          VAL R20
      173 CAPTURE                          VAL R4
      174 CAPTURE                          VAL R14
      175 SETTABLEKS                       R21 R20 K37 ["deleteNodeInput"]
      177 DUPCLOSURE                       R21 K38 [PROTO_3]
      178 CAPTURE                          VAL R4
      179 CAPTURE                          VAL R14
      180 CAPTURE                          VAL R20
      181 SETTABLEKS                       R21 R20 K39 ["removeNodeInputConnection"]
      183 DUPCLOSURE                       R21 K40 [PROTO_4]
      184 CAPTURE                          VAL R4
      185 CAPTURE                          VAL R20
      186 SETTABLEKS                       R21 R20 K41 ["removeNodeOutputConnection"]
      188 DUPCLOSURE                       R21 K42 [PROTO_5]
      189 CAPTURE                          VAL R12
      190 CAPTURE                          VAL R7
      191 CAPTURE                          VAL R6
      192 CAPTURE                          VAL R14
      193 CAPTURE                          VAL R20
      194 CAPTURE                          VAL R15
      195 SETTABLEKS                       R21 R20 K43 ["_removeConnectionBinding"]
      197 DUPCLOSURE                       R21 K44 [PROTO_6]
      198 CAPTURE                          VAL R8
      199 CAPTURE                          VAL R20
      200 SETTABLEKS                       R21 R20 K45 ["breakNodeConnections"]
      202 DUPCLOSURE                       R21 K46 [PROTO_7]
      203 CAPTURE                          VAL R12
      204 CAPTURE                          VAL R7
      205 SETTABLEKS                       R21 R20 K47 ["_removeInputLabelParameterWires"]
      207 DUPCLOSURE                       R21 K48 [PROTO_8]
      208 CAPTURE                          VAL R12
      209 CAPTURE                          VAL R7
      210 CAPTURE                          VAL R6
      211 CAPTURE                          VAL R10
      212 CAPTURE                          VAL R1
      213 SETTABLEKS                       R21 R20 K49 ["setParameterConnection"]
      215 DUPCLOSURE                       R21 K50 [PROTO_9]
      216 CAPTURE                          VAL R7
      217 SETTABLEKS                       R21 R20 K51 ["setValueNodeConnection"]
      219 DUPCLOSURE                       R21 K52 [PROTO_10]
      220 CAPTURE                          VAL R1
      221 SETTABLEKS                       R21 R20 K53 ["_readStateMachineStatePosition"]
      223 DUPCLOSURE                       R21 K54 [PROTO_11]
      224 CAPTURE                          VAL R20
      225 SETTABLEKS                       R21 R20 K55 ["_findFreeStateMachineStatePosition"]
      227 DUPCLOSURE                       R21 K56 [PROTO_12]
      228 CAPTURE                          VAL R18
      229 CAPTURE                          VAL R19
      230 CAPTURE                          VAL R9
      231 CAPTURE                          VAL R20
      232 CAPTURE                          VAL R5
      233 SETTABLEKS                       R21 R20 K57 ["_onStateMachineStateConnected"]
      235 DUPCLOSURE                       R21 K58 [PROTO_14]
      236 SETTABLEKS                       R21 R20 K59 ["_valueNodeDependsOn"]
      238 DUPCLOSURE                       R21 K60 [PROTO_15]
      239 CAPTURE                          VAL R2
      240 CAPTURE                          VAL R4
      241 CAPTURE                          VAL R7
      242 CAPTURE                          VAL R20
      243 DUPCLOSURE                       R22 K61 [PROTO_16]
      244 CAPTURE                          VAL R11
      245 CAPTURE                          VAL R2
      246 CAPTURE                          VAL R21
      247 CAPTURE                          VAL R12
      248 CAPTURE                          VAL R7
      249 CAPTURE                          VAL R4
      250 CAPTURE                          VAL R8
      251 CAPTURE                          VAL R20
      252 CAPTURE                          VAL R13
      253 CAPTURE                          VAL R5
      254 CAPTURE                          VAL R1
      255 SETTABLEKS                       R22 R20 K62 ["setNodeConnection"]
      257 RETURN                           R20 1
