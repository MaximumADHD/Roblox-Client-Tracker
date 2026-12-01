PROTO_0:
        0 LOADNIL                          R1
        1 LOADK                            R4 K0 ["Model"]
        2 NAMECALL                         R2 R0 K1 ["IsA"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+2]
        6 MOVE                             R1 R0
        7 JUMP                             ; [+5]
        8 LOADK                            R4 K0 ["Model"]
        9 NAMECALL                         R2 R0 K2 ["FindFirstAncestorOfClass"]
       11 CALL                             R2 2 1
       12 MOVE                             R1 R2
       13 JUMPIFNOTEQKNIL                  R1 ; [+3]
       15 LOADNIL                          R2
       16 RETURN                           R2 1
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K3 ["getOrCreateAnimSavesFolder"]
       20 MOVE                             R3 R1
       21 CALL                             R2 1 -1
       22 RETURN                           R2 -1

PROTO_1:
        0 JUMPIFEQKNIL                     R0 ; [+8]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["getAnimSavesFolderForTarget"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 JUMPIFNOT                        R1 ; [+1]
        8 RETURN                           R1 1
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["getOrCreateAnimSavesFolderWithNoRig"]
       12 CALL                             R1 0 -1
       13 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getOrCreateParentForNewGraph"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIF                           R2 ; [+6]
        6 GETIMPORT                        R3 K2 [warn]
        8 LOADK                            R4 K3 ["No valid parent found to create AnimationGraph in"]
        9 CALL                             R3 1 0
       10 LOADNIL                          R3
       11 RETURN                           R3 1
       12 GETIMPORT                        R3 K6 [Instance.new]
       14 LOADK                            R4 K7 ["AnimationGraphDefinition"]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 1
       17 MOVE                             R5 R2
       18 MOVE                             R6 R1
       19 CALL                             R4 2 1
       20 SETTABLEKS                       R4 R3 K8 ["Name"]
       22 GETIMPORT                        R4 K6 [Instance.new]
       24 LOADK                            R5 K9 ["AnimationNodeDefinition"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K13 [Enum.AnimationNodeType.GraphOutput]
       28 SETTABLEKS                       R5 R4 K14 ["NodeType"]
       30 LOADK                            R5 K12 ["GraphOutput"]
       31 SETTABLEKS                       R5 R4 K8 ["Name"]
       33 SETTABLEKS                       R3 R4 K15 ["Parent"]
       35 GETUPVAL                         R5 2
       36 GETTABLEKS                       R5 R5 K16 ["setNodePosition"]
       38 MOVE                             R6 R4
       39 GETIMPORT                        R7 K19 [Vector2.zero]
       41 CALL                             R5 2 0
       42 SETTABLEKS                       R2 R3 K15 ["Parent"]
       44 RETURN                           R3 1

PROTO_3:
        0 NAMECALL                         R1 R0 K0 ["GetChildren"]
        2 CALL                             R1 1 3
        3 FORGPREP                         R1
        4 LOADK                            R8 K1 ["AnimationNodeDefinition"]
        5 NAMECALL                         R6 R5 K2 ["IsA"]
        7 CALL                             R6 2 1
        8 JUMPIFNOT                        R6 ; [+7]
        9 GETTABLEKS                       R6 R5 K3 ["NodeType"]
       11 GETIMPORT                        R7 K7 [Enum.AnimationNodeType.GraphOutput]
       13 JUMPIFNOTEQ                      R6 R7 ; [+2]
       15 RETURN                           R5 1
       16 FORGLOOP                         R1 2 ; [-13]
       18 LOADNIL                          R1
       19 RETURN                           R1 1

PROTO_4:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["AnimationNodeDefinition"]
        3 CALL                             R3 1 1
        4 GETUPVAL                         R4 0
        5 MOVE                             R6 R0
        6 NAMECALL                         R4 R4 K4 ["GetAnimationNodeDefinition"]
        8 CALL                             R4 2 1
        9 GETUPVAL                         R5 1
       10 MOVE                             R6 R0
       11 MOVE                             R7 R4
       12 CALL                             R5 2 1
       13 MOVE                             R4 R5
       14 JUMPIF                           R4 ; [+6]
       15 GETIMPORT                        R5 K6 [warn]
       17 LOADK                            R6 K7 ["No definition found for node id:"]
       18 MOVE                             R7 R0
       19 CALL                             R5 2 0
       20 RETURN                           R3 1
       21 LOADN                            R5 0
       22 GETTABLEKS                       R6 R4 K8 ["Type"]
       24 GETTABLEKS                       R6 R6 K9 ["Name"]
       26 MOVE                             R9 R6
       27 NAMECALL                         R7 R2 K10 ["FindFirstChild"]
       29 CALL                             R7 2 1
       30 JUMPIFNOT                        R7 ; [+12]
       31 ADDK                             R5 R5 K11 [1]
       32 GETIMPORT                        R7 K14 [string.format]
       34 LOADK                            R8 K15 ["%s%d"]
       35 GETTABLEKS                       R9 R4 K8 ["Type"]
       37 GETTABLEKS                       R9 R9 K9 ["Name"]
       39 MOVE                             R10 R5
       40 CALL                             R7 3 1
       41 MOVE                             R6 R7
       42 JUMPBACK                         ; [-17]
       43 SETTABLEKS                       R6 R3 K9 ["Name"]
       45 SETTABLEKS                       R0 R3 K16 ["NodeType"]
       47 SETTABLEKS                       R2 R3 K17 ["Parent"]
       49 GETTABLEKS                       R7 R4 K18 ["Properties"]
       51 JUMPIFNOT                        R7 ; [+14]
       52 GETTABLEKS                       R7 R4 K18 ["Properties"]
       54 LOADNIL                          R8
       55 LOADNIL                          R9
       56 FORGPREP                         R7
       57 GETTABLEKS                       R14 R11 K9 ["Name"]
       59 GETTABLEKS                       R15 R11 K19 ["Default"]
       61 NAMECALL                         R12 R3 K20 ["SetAttribute"]
       63 CALL                             R12 3 0
       64 FORGLOOP                         R7 2 ; [-8]
       66 GETUPVAL                         R7 2
       67 GETTABLEKS                       R7 R7 K21 ["setNodePosition"]
       69 MOVE                             R8 R3
       70 GETUPVAL                         R9 2
       71 GETTABLEKS                       R9 R9 K22 ["predictOutputPosition"]
       73 MOVE                             R10 R1
       74 CALL                             R9 1 -1
       75 CALL                             R7 -1 0
       76 RETURN                           R3 1

PROTO_5:
        0 MOVE                             R5 R2
        1 NAMECALL                         R3 R0 K0 ["instanceToId"]
        3 CALL                             R3 2 1
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K1 ["setNodeConnection"]
        7 MOVE                             R5 R0
        8 MOVE                             R6 R1
        9 MOVE                             R7 R3
       10 LOADK                            R8 K2 ["A"]
       11 LOADNIL                          R9
       12 LOADNIL                          R10
       13 LOADN                            R11 1
       14 CALL                             R4 7 3
       15 JUMPIFNOT                        R6 ; [+5]
       16 LOADK                            R9 K3 ["Position"]
       17 LOADN                            R10 0
       18 NAMECALL                         R7 R6 K4 ["SetAttribute"]
       20 CALL                             R7 3 0
       21 GETUPVAL                         R7 0
       22 GETTABLEKS                       R7 R7 K1 ["setNodeConnection"]
       24 MOVE                             R8 R0
       25 MOVE                             R9 R1
       26 MOVE                             R10 R3
       27 LOADK                            R11 K5 ["B"]
       28 LOADNIL                          R12
       29 LOADNIL                          R13
       30 LOADN                            R14 2
       31 CALL                             R7 7 3
       32 MOVE                             R5 R7
       33 MOVE                             R5 R8
       34 MOVE                             R6 R9
       35 JUMPIFNOT                        R6 ; [+5]
       36 LOADK                            R9 K3 ["Position"]
       37 LOADN                            R10 1
       38 NAMECALL                         R7 R6 K4 ["SetAttribute"]
       40 CALL                             R7 3 0
       41 RETURN                           R0 0

PROTO_6:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 LOADK                            R10 K0 ["AnimationNodeDefinition"]
        7 NAMECALL                         R8 R7 K1 ["IsA"]
        9 CALL                             R8 2 1
       10 JUMPIFNOT                        R8 ; [+13]
       11 GETTABLEKS                       R8 R7 K2 ["NodeType"]
       13 GETIMPORT                        R9 K6 [Enum.AnimationNodeType.GraphOutput]
       15 JUMPIFEQ                         R8 R9 ; [+8]
       17 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       19 MOVE                             R9 R2
       20 MOVE                             R10 R7
       21 GETIMPORT                        R8 K9 [table.insert]
       23 CALL                             R8 2 0
       24 FORGLOOP                         R3 2 ; [-19]
       26 NEWTABLE                         R3 0 0
       28 NEWTABLE                         R4 0 0
       30 MOVE                             R5 R2
       31 LOADNIL                          R6
       32 LOADNIL                          R7
       33 FORGPREP                         R5
       34 NAMECALL                         R10 R9 K10 ["Clone"]
       36 CALL                             R10 1 1
       37 SETTABLE                         R10 R3 R9
       38 FASTCALL2                        TABLE_INSERT R4 R10 ; [+5]
       40 MOVE                             R12 R4
       41 MOVE                             R13 R10
       42 GETIMPORT                        R11 K9 [table.insert]
       44 CALL                             R11 2 0
       45 FORGLOOP                         R5 2 ; [-12]
       47 MOVE                             R5 R4
       48 LOADNIL                          R6
       49 LOADNIL                          R7
       50 FORGPREP                         R5
       51 NAMECALL                         R10 R9 K11 ["GetDescendants"]
       53 CALL                             R10 1 3
       54 FORGPREP                         R10
       55 LOADK                            R17 K12 ["ObjectValue"]
       56 NAMECALL                         R15 R14 K1 ["IsA"]
       58 CALL                             R15 2 1
       59 JUMPIFNOT                        R15 ; [+27]
       60 GETTABLEKS                       R15 R14 K13 ["Value"]
       62 JUMPIFNOT                        R15 ; [+24]
       63 GETTABLE                         R16 R3 R15
       64 JUMPIFNOT                        R16 ; [+3]
       65 SETTABLEKS                       R16 R14 K13 ["Value"]
       67 JUMP                             ; [+19]
       68 GETUPVAL                         R17 0
       69 CALL                             R17 0 1
       70 JUMPIFNOT                        R17 ; [+16]
       71 GETUPVAL                         R17 1
       72 GETTABLEKS                       R17 R17 K14 ["isValueOutputEndpoint"]
       74 MOVE                             R18 R15
       75 CALL                             R17 1 1
       76 JUMPIFNOT                        R17 ; [+10]
       77 GETTABLEKS                       R17 R15 K15 ["Parent"]
       79 JUMPIFNOT                        R17 ; [+7]
       80 NAMECALL                         R18 R15 K10 ["Clone"]
       82 CALL                             R18 1 1
       83 SETTABLEKS                       R17 R18 K15 ["Parent"]
       85 SETTABLEKS                       R18 R14 K13 ["Value"]
       87 FORGLOOP                         R10 2 ; [-33]
       89 GETUPVAL                         R10 2
       90 GETTABLEKS                       R10 R10 K16 ["setNodePosition"]
       92 MOVE                             R11 R9
       93 GETUPVAL                         R13 2
       94 GETTABLEKS                       R13 R13 K17 ["getNodePosition"]
       96 MOVE                             R14 R9
       97 CALL                             R13 1 1
       98 JUMPIF                           R13 ; [+2]
       99 GETIMPORT                        R13 K20 [Vector2.zero]
      101 GETIMPORT                        R14 K22 [Vector2.new]
      103 LOADN                            R15 10
      104 LOADN                            R16 10
      105 CALL                             R14 2 1
      106 ADD                              R12 R13 R14
      107 CALL                             R10 2 0
      108 SETTABLEKS                       R0 R9 K15 ["Parent"]
      110 FORGLOOP                         R5 2 ; [-60]
      112 RETURN                           R4 1

PROTO_7:
        0 NAMECALL                         R1 R0 K0 ["GetChildren"]
        2 CALL                             R1 1 3
        3 FORGPREP                         R1
        4 LOADK                            R8 K1 ["AnimationNodeDefinition"]
        5 NAMECALL                         R6 R5 K2 ["IsA"]
        7 CALL                             R6 2 1
        8 JUMPIFNOT                        R6 ; [+8]
        9 GETTABLEKS                       R6 R5 K3 ["NodeType"]
       11 GETIMPORT                        R7 K7 [Enum.AnimationNodeType.GraphOutput]
       13 JUMPIFNOTEQ                      R6 R7 ; [+3]
       15 LOADB                            R6 1
       16 RETURN                           R6 1
       17 FORGLOOP                         R1 2 ; [-14]
       19 LOADB                            R1 0
       20 RETURN                           R1 1

PROTO_8:
        0 NAMECALL                         R1 R0 K0 ["GetChildren"]
        2 CALL                             R1 1 3
        3 FORGPREP                         R1
        4 LOADK                            R8 K1 ["ObjectValue"]
        5 NAMECALL                         R6 R5 K2 ["IsA"]
        7 CALL                             R6 2 1
        8 JUMPIFNOT                        R6 ; [+3]
        9 LOADNIL                          R6
       10 SETTABLEKS                       R6 R5 K3 ["Parent"]
       12 FORGLOOP                         R1 2 ; [-9]
       14 NAMECALL                         R1 R0 K4 ["GetAttributes"]
       16 CALL                             R1 1 3
       17 FORGPREP                         R1
       18 FASTCALL1                        TYPEOF R5 ; [+3]
       19 MOVE                             R7 R5
       20 GETIMPORT                        R6 K6 [typeof]
       22 CALL                             R6 1 1
       23 JUMPIFNOTEQKS                    R6 K7 ["string"] ; [+13]
       25 GETUPVAL                         R6 0
       26 GETTABLEKS                       R6 R6 K8 ["matchParameterBinding"]
       28 MOVE                             R7 R5
       29 CALL                             R6 1 1
       30 JUMPIFEQKNIL                     R6 ; [+6]
       32 MOVE                             R8 R4
       33 LOADNIL                          R9
       34 NAMECALL                         R6 R0 K9 ["SetAttribute"]
       36 CALL                             R6 3 0
       37 FORGLOOP                         R1 2 ; [-20]
       39 RETURN                           R0 0

PROTO_9:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 LOADK                            R10 K0 ["AnimationNodeDefinition"]
        7 NAMECALL                         R8 R7 K1 ["IsA"]
        9 CALL                             R8 2 1
       10 JUMPIFNOT                        R8 ; [+48]
       11 GETTABLEKS                       R8 R7 K2 ["NodeType"]
       13 GETIMPORT                        R9 K6 [Enum.AnimationNodeType.GraphOutput]
       15 JUMPIFNOTEQ                      R8 R9 ; [+7]
       17 GETUPVAL                         R8 0
       18 GETTABLEKS                       R8 R8 K7 ["_graphHasGraphOutput"]
       20 MOVE                             R9 R0
       21 CALL                             R8 1 1
       22 JUMPIF                           R8 ; [+36]
       23 GETUPVAL                         R8 1
       24 CALL                             R8 0 1
       25 JUMPIFNOT                        R8 ; [+5]
       26 GETUPVAL                         R8 0
       27 GETTABLEKS                       R8 R8 K8 ["_stripConnections"]
       29 MOVE                             R9 R7
       30 CALL                             R8 1 0
       31 GETUPVAL                         R8 2
       32 GETTABLEKS                       R8 R8 K9 ["setNodePosition"]
       34 MOVE                             R9 R7
       35 GETUPVAL                         R11 2
       36 GETTABLEKS                       R11 R11 K10 ["getNodePosition"]
       38 MOVE                             R12 R7
       39 CALL                             R11 1 1
       40 JUMPIF                           R11 ; [+2]
       41 GETIMPORT                        R11 K13 [Vector2.zero]
       43 GETIMPORT                        R12 K15 [Vector2.new]
       45 LOADN                            R13 10
       46 LOADN                            R14 10
       47 CALL                             R12 2 1
       48 ADD                              R10 R11 R12
       49 CALL                             R8 2 0
       50 SETTABLEKS                       R0 R7 K16 ["Parent"]
       52 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       54 MOVE                             R9 R2
       55 MOVE                             R10 R7
       56 GETIMPORT                        R8 K19 [table.insert]
       58 CALL                             R8 2 0
       59 FORGLOOP                         R3 2 ; [-54]
       61 RETURN                           R2 1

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
       17 GETTABLEKS                       R3 R3 K11 ["Rig"]
       19 GETTABLEKS                       R3 R3 K12 ["AnimationRigDataUtils"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K10 ["Util"]
       26 GETTABLEKS                       R4 R4 K13 ["Instances"]
       28 GETTABLEKS                       R4 R4 K14 ["InstanceRegistry"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K9 [require]
       33 GETIMPORT                        R5 K5 [script]
       35 GETTABLEKS                       R5 R5 K15 ["Parent"]
       37 GETTABLEKS                       R5 R5 K16 ["NativeConnectionUtils"]
       39 CALL                             R4 1 1
       40 GETIMPORT                        R5 K9 [require]
       42 GETIMPORT                        R6 K5 [script]
       44 GETTABLEKS                       R6 R6 K15 ["Parent"]
       46 GETTABLEKS                       R6 R6 K17 ["NativeNodeConfigUtils"]
       48 CALL                             R5 1 1
       49 GETIMPORT                        R6 K9 [require]
       51 GETIMPORT                        R7 K5 [script]
       53 GETTABLEKS                       R7 R7 K15 ["Parent"]
       55 GETTABLEKS                       R7 R7 K18 ["NativeParameterUtils"]
       57 CALL                             R6 1 1
       58 GETIMPORT                        R7 K9 [require]
       60 GETIMPORT                        R8 K5 [script]
       62 GETTABLEKS                       R8 R8 K15 ["Parent"]
       64 GETTABLEKS                       R8 R8 K19 ["NativeValueNodeUtils"]
       66 CALL                             R7 1 1
       67 GETIMPORT                        R8 K9 [require]
       69 GETTABLEKS                       R9 R1 K15 ["Parent"]
       71 GETTABLEKS                       R9 R9 K20 ["NodeGraphing"]
       73 CALL                             R8 1 1
       74 GETIMPORT                        R9 K9 [require]
       76 GETTABLEKS                       R10 R1 K10 ["Util"]
       78 GETTABLEKS                       R10 R10 K21 ["getDeduplicatedName"]
       80 CALL                             R9 1 1
       81 GETIMPORT                        R10 K9 [require]
       83 GETTABLEKS                       R11 R1 K22 ["Flags"]
       85 GETTABLEKS                       R11 R11 K23 ["getFFlagAnimGraphUIEnableValueNodes"]
       87 CALL                             R10 1 1
       88 GETIMPORT                        R11 K9 [require]
       90 GETTABLEKS                       R12 R1 K22 ["Flags"]
       92 GETTABLEKS                       R12 R12 K24 ["getFFlagAnimGraphUIPasteWithoutConnections"]
       94 CALL                             R11 1 1
       95 GETIMPORT                        R12 K9 [require]
       97 GETTABLEKS                       R13 R1 K25 ["Components"]
       99 GETTABLEKS                       R13 R13 K26 ["NodeView"]
      101 GETTABLEKS                       R13 R13 K27 ["StateMachine"]
      103 GETTABLEKS                       R13 R13 K28 ["resolveStateMachineNodeDefinition"]
      105 CALL                             R12 1 1
      106 NEWTABLE                         R13 16 0
      108 DUPCLOSURE                       R14 K29 [PROTO_0]
      109 CAPTURE                          VAL R2
      110 SETTABLEKS                       R14 R13 K30 ["getAnimSavesFolderForTarget"]
      112 DUPCLOSURE                       R14 K31 [PROTO_1]
      113 CAPTURE                          VAL R13
      114 CAPTURE                          VAL R2
      115 SETTABLEKS                       R14 R13 K32 ["getOrCreateParentForNewGraph"]
      117 DUPCLOSURE                       R14 K33 [PROTO_2]
      118 CAPTURE                          VAL R13
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R5
      121 SETTABLEKS                       R14 R13 K34 ["createNewAnimationGraph"]
      123 DUPCLOSURE                       R14 K35 [PROTO_3]
      124 SETTABLEKS                       R14 R13 K36 ["findGraphOutput"]
      126 DUPCLOSURE                       R14 K37 [PROTO_4]
      127 CAPTURE                          VAL R0
      128 CAPTURE                          VAL R12
      129 CAPTURE                          VAL R5
      130 SETTABLEKS                       R14 R13 K38 ["createNodeOfType"]
      132 DUPCLOSURE                       R14 K39 [PROTO_5]
      133 CAPTURE                          VAL R4
      134 SETTABLEKS                       R14 R13 K40 ["seedBlend1dInputs"]
      136 DUPCLOSURE                       R14 K41 [PROTO_6]
      137 CAPTURE                          VAL R10
      138 CAPTURE                          VAL R7
      139 CAPTURE                          VAL R5
      140 SETTABLEKS                       R14 R13 K42 ["duplicateNodes"]
      142 DUPCLOSURE                       R14 K43 [PROTO_7]
      143 SETTABLEKS                       R14 R13 K44 ["_graphHasGraphOutput"]
      145 DUPCLOSURE                       R14 K45 [PROTO_8]
      146 CAPTURE                          VAL R6
      147 SETTABLEKS                       R14 R13 K46 ["_stripConnections"]
      149 DUPCLOSURE                       R14 K47 [PROTO_9]
      150 CAPTURE                          VAL R13
      151 CAPTURE                          VAL R11
      152 CAPTURE                          VAL R5
      153 SETTABLEKS                       R14 R13 K48 ["pasteInstancesIntoGraph"]
      155 RETURN                           R13 1
