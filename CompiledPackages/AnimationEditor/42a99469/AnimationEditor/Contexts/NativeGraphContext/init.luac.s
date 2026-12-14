PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R3 R0
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 LOADK                            R10 K0 ["AnimationNodeDefinition"]
        9 NAMECALL                         R8 R7 K1 ["IsA"]
       11 CALL                             R8 2 1
       12 JUMPIFNOT                        R8 ; [+14]
       13 GETTABLEKS                       R8 R7 K2 ["NodeType"]
       15 GETIMPORT                        R9 K6 [Enum.AnimationNodeType.GraphOutput]
       17 JUMPIFNOTEQ                      R8 R9 ; [+9]
       19 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       21 MOVE                             R9 R2
       22 MOVE                             R10 R7
       23 GETIMPORT                        R8 K9 [table.insert]
       25 CALL                             R8 2 0
       26 JUMP                             ; [+7]
       27 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       29 MOVE                             R9 R1
       30 MOVE                             R10 R7
       31 GETIMPORT                        R8 K9 [table.insert]
       33 CALL                             R8 2 0
       34 FORGLOOP                         R3 2 ; [-27]
       36 RETURN                           R1 2

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getMap"]
        3 CALL                             R0 0 1
        4 JUMPIFNOTEQKNIL                  R0 ; [+3]
        6 LOADB                            R1 0
        7 RETURN                           R1 1
        8 MOVE                             R1 R0
        9 LOADNIL                          R2
       10 LOADNIL                          R3
       11 FORGPREP                         R1
       12 GETTABLEKS                       R6 R5 K1 ["nodeType"]
       14 GETIMPORT                        R8 K5 [Enum.AnimationNodeType.GraphOutput]
       16 FASTCALL1                        TOSTRING R8 ; [+2]
       17 GETIMPORT                        R7 K7 [tostring]
       19 CALL                             R7 1 1
       20 JUMPIFNOTEQ                      R6 R7 ; [+3]
       22 LOADB                            R6 1
       23 RETURN                           R6 1
       24 FORGLOOP                         R1 2 ; [-13]
       26 LOADB                            R1 0
       27 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useCallback"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R1
        5 NEWTABLE                         R4 0 1
        7 GETTABLEKS                       R5 R1 K1 ["getMap"]
        9 SETLIST                          R4 R5 1 [1]
       11 CALL                             R2 2 1
       12 DUPTABLE                         R3 K3 [{"hasGraphOutput"}]
       13 SETTABLEKS                       R2 R3 K2 ["hasGraphOutput"]
       15 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 JUMPIF                           R1 ; [+3]
        5 LOADB                            R1 1
        6 SETUPVAL                         R1 1
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 2
        9 NEWTABLE                         R3 0 0
       11 NAMECALL                         R1 R1 K0 ["Set"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R1 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createEffect"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          REF R1
       10 CAPTURE                          UPVAL U2
       11 CALL                             R2 1 -1
       12 CLOSEUPVALS                      R1
       13 RETURN                           R2 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeGraphState"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 GETTABLEKS                       R3 R3 K1 ["observeSelectedGraphInstance"]
        8 CALL                             R0 3 -1
        9 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeExpressionNodes"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETTABLEKS                       R2 R2 K1 ["observeSelectedGraphInstance"]
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["testOverrideGraphPayloadMap"]
        6 JUMPIFNOT                        R3 ; [+4]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K0 ["testOverrideGraphPayloadMap"]
       10 JUMP                             ; [+2]
       11 GETTABLEKS                       R2 R1 K1 ["graphPayloadMap"]
       13 JUMPIFEQKNIL                     R2 ; [+10]
       15 GETUPVAL                         R3 2
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K2 ["fitGraphRect"]
       19 GETTABLEKS                       R5 R1 K3 ["renderInfoMap"]
       21 MOVE                             R6 R2
       22 CALL                             R4 2 -1
       23 CALL                             R3 -1 0
       24 GETUPVAL                         R3 4
       25 MOVE                             R4 R2
       26 CALL                             R3 1 0
       27 GETUPVAL                         R3 5
       28 GETTABLEKS                       R4 R1 K3 ["renderInfoMap"]
       30 CALL                             R3 1 0
       31 GETUPVAL                         R3 6
       32 GETTABLEKS                       R4 R1 K4 ["graphNodeProps"]
       34 CALL                             R3 1 0
       35 GETUPVAL                         R3 7
       36 GETUPVAL                         R4 8
       37 MOVE                             R5 R0
       38 CALL                             R4 1 -1
       39 CALL                             R3 -1 0
       40 GETUPVAL                         R3 9
       41 GETTABLEKS                       R3 R3 K5 ["setMap"]
       43 JUMPIFNOT                        R2 ; [+3]
       44 GETTABLEKS                       R4 R2 K6 ["lookup"]
       46 JUMP                             ; [+2]
       47 NEWTABLE                         R4 0 0
       49 CALL                             R3 1 0
       50 GETUPVAL                         R3 10
       51 GETTABLEKS                       R3 R3 K5 ["setMap"]
       53 GETTABLEKS                       R4 R1 K3 ["renderInfoMap"]
       55 CALL                             R3 1 0
       56 GETUPVAL                         R3 11
       57 GETTABLEKS                       R3 R3 K5 ["setMap"]
       59 GETTABLEKS                       R4 R1 K4 ["graphNodeProps"]
       61 CALL                             R3 1 0
       62 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          UPVAL U10
       14 CAPTURE                          UPVAL U11
       15 CAPTURE                          UPVAL U12
       16 CALL                             R0 1 1
       17 RETURN                           R0 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 NAMECALL                         R2 R2 K0 ["idToInstance"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+34]
        6 GETUPVAL                         R4 1
        7 CALL                             R4 0 1
        8 JUMPIFNOT                        R4 ; [+7]
        9 GETUPVAL                         R3 2
       10 LOADK                            R5 K1 ["NativeGraphContext"]
       11 LOADK                            R6 K2 ["setCollapsedAsync"]
       12 NAMECALL                         R3 R3 K3 ["TryBeginRecording"]
       14 CALL                             R3 3 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R3
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K4 ["setNodeIsCollapsed"]
       20 MOVE                             R5 R2
       21 MOVE                             R6 R1
       22 CALL                             R4 2 0
       23 GETUPVAL                         R4 1
       24 CALL                             R4 0 1
       25 JUMPIFNOT                        R4 ; [+5]
       26 GETUPVAL                         R4 4
       27 GETTABLEKS                       R4 R4 K5 ["markDirtyFromChild"]
       29 MOVE                             R5 R2
       30 CALL                             R4 1 0
       31 JUMPIFNOT                        R3 ; [+12]
       32 GETUPVAL                         R4 2
       33 MOVE                             R6 R3
       34 GETIMPORT                        R7 K9 [Enum.FinishRecordingOperation.Commit]
       36 NAMECALL                         R4 R4 K10 ["FinishRecording"]
       38 CALL                             R4 3 0
       39 RETURN                           R0 0
       40 GETIMPORT                        R3 K12 [warn]
       42 LOADK                            R4 K13 ["Failed to find instance for setNodeIsCollapsed"]
       43 CALL                             R3 1 0
       44 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 NAMECALL                         R2 R2 K0 ["idToInstance"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+7]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["setZIndex"]
        9 MOVE                             R4 R2
       10 MOVE                             R5 R1
       11 CALL                             R3 2 0
       12 RETURN                           R0 0
       13 GETIMPORT                        R3 K3 [warn]
       15 LOADK                            R4 K4 ["Failed to find instance for setNodeIsCollapsed"]
       16 CALL                             R3 1 0
       17 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 NAMECALL                         R2 R2 K0 ["idToInstance"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+27]
        6 GETUPVAL                         R4 1
        7 CALL                             R4 0 1
        8 JUMPIFNOT                        R4 ; [+7]
        9 GETUPVAL                         R3 2
       10 LOADK                            R5 K1 ["NativeGraphContext"]
       11 LOADK                            R6 K2 ["setViewState"]
       12 NAMECALL                         R3 R3 K3 ["TryBeginRecording"]
       14 CALL                             R3 3 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R3
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K2 ["setViewState"]
       20 MOVE                             R5 R2
       21 MOVE                             R6 R1
       22 CALL                             R4 2 0
       23 JUMPIFNOT                        R3 ; [+7]
       24 GETUPVAL                         R4 2
       25 MOVE                             R6 R3
       26 GETIMPORT                        R7 K7 [Enum.FinishRecordingOperation.Commit]
       28 NAMECALL                         R4 R4 K8 ["FinishRecording"]
       30 CALL                             R4 3 0
       31 LOADB                            R4 1
       32 RETURN                           R4 1
       33 GETIMPORT                        R3 K10 [warn]
       35 LOADK                            R4 K11 ["Failed to find instance for setViewState"]
       36 CALL                             R3 1 0
       37 LOADB                            R3 0
       38 RETURN                           R3 1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["NativeGraphContext"]
        2 LOADK                            R4 K1 ["setNodePositionsAsync"]
        3 NAMECALL                         R1 R1 K2 ["TryBeginRecording"]
        5 CALL                             R1 3 1
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETUPVAL                         R7 1
       11 MOVE                             R9 R5
       12 NAMECALL                         R7 R7 K3 ["idToInstance"]
       14 CALL                             R7 2 1
       15 JUMPIFNOT                        R7 ; [+14]
       16 GETUPVAL                         R8 2
       17 GETTABLEKS                       R8 R8 K4 ["setNodePosition"]
       19 MOVE                             R9 R7
       20 MOVE                             R10 R6
       21 CALL                             R8 2 0
       22 GETUPVAL                         R8 3
       23 CALL                             R8 0 1
       24 JUMPIFNOT                        R8 ; [+5]
       25 GETUPVAL                         R8 4
       26 GETTABLEKS                       R8 R8 K5 ["markDirtyFromChild"]
       28 MOVE                             R9 R7
       29 CALL                             R8 1 0
       30 FORGLOOP                         R2 2 ; [-21]
       32 JUMPIFNOT                        R1 ; [+7]
       33 GETUPVAL                         R2 0
       34 MOVE                             R4 R1
       35 GETIMPORT                        R5 K9 [Enum.FinishRecordingOperation.Commit]
       37 NAMECALL                         R2 R2 K10 ["FinishRecording"]
       39 CALL                             R2 3 0
       40 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 NAMECALL                         R2 R2 K0 ["idToInstance"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+7]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["setNodeSize"]
        9 MOVE                             R4 R2
       10 MOVE                             R5 R1
       11 CALL                             R3 2 0
       12 RETURN                           R0 0
       13 GETIMPORT                        R3 K3 [warn]
       15 LOADK                            R4 K4 ["Failed to find instance for setNodeSizeAsync"]
       16 CALL                             R3 1 0
       17 RETURN                           R0 0

PROTO_17:
        0 JUMPIFNOT                        R1 ; [+8]
        1 GETIMPORT                        R2 K2 [table.clone]
        3 GETUPVAL                         R3 0
        4 NAMECALL                         R3 R3 K3 ["Get"]
        6 CALL                             R3 1 -1
        7 CALL                             R2 -1 1
        8 JUMP                             ; [+2]
        9 NEWTABLE                         R2 0 0
       11 MOVE                             R3 R0
       12 LOADNIL                          R4
       13 LOADNIL                          R5
       14 FORGPREP                         R3
       15 GETUPVAL                         R8 1
       16 MOVE                             R10 R6
       17 NAMECALL                         R8 R8 K4 ["idToInstance"]
       19 CALL                             R8 2 1
       20 JUMPIFNOT                        R8 ; [+7]
       21 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       23 MOVE                             R10 R2
       24 MOVE                             R11 R8
       25 GETIMPORT                        R9 K6 [table.insert]
       27 CALL                             R9 2 0
       28 FORGLOOP                         R3 2 ; [-14]
       30 GETUPVAL                         R3 0
       31 MOVE                             R5 R2
       32 NAMECALL                         R3 R3 K7 ["Set"]
       34 CALL                             R3 2 0
       35 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["Get"]
        3 CALL                             R2 1 1
        4 GETUPVAL                         R3 1
        5 JUMPIFNOTEQKNIL                  R3 ; [+2]
        7 RETURN                           R0 0
        8 JUMPIFNOT                        R1 ; [+5]
        9 GETIMPORT                        R3 K3 [table.clone]
       11 MOVE                             R4 R2
       12 CALL                             R3 1 1
       13 JUMP                             ; [+2]
       14 NEWTABLE                         R3 0 0
       16 NEWTABLE                         R4 0 0
       18 GETUPVAL                         R5 1
       19 GETTABLEKS                       R5 R5 K4 ["lookup"]
       21 LOADNIL                          R6
       22 LOADNIL                          R7
       23 FORGPREP                         R5
       24 GETUPVAL                         R10 2
       25 GETTABLEKS                       R10 R10 K5 ["get"]
       27 GETTABLEKS                       R11 R9 K6 ["id"]
       29 CALL                             R10 1 1
       30 JUMPIFEQKNIL                     R10 ; [+45]
       32 GETTABLEKS                       R11 R10 K7 ["position"]
       34 GETTABLEKS                       R12 R10 K8 ["size"]
       36 GETTABLEKS                       R13 R11 K9 ["X"]
       38 GETTABLEKS                       R14 R0 K10 ["Max"]
       40 GETTABLEKS                       R14 R14 K9 ["X"]
       42 JUMPIFLT                         R14 R13 ; [+33]
       44 GETTABLEKS                       R14 R11 K9 ["X"]
       46 GETTABLEKS                       R15 R12 K9 ["X"]
       48 ADD                              R13 R14 R15
       49 GETTABLEKS                       R14 R0 K11 ["Min"]
       51 GETTABLEKS                       R14 R14 K9 ["X"]
       53 JUMPIFLT                         R13 R14 ; [+22]
       55 GETTABLEKS                       R13 R11 K12 ["Y"]
       57 GETTABLEKS                       R14 R0 K11 ["Min"]
       59 GETTABLEKS                       R14 R14 K12 ["Y"]
       61 JUMPIFLT                         R13 R14 ; [+14]
       63 GETTABLEKS                       R14 R11 K12 ["Y"]
       65 GETTABLEKS                       R15 R12 K12 ["Y"]
       67 SUB                              R13 R14 R15
       68 GETTABLEKS                       R14 R0 K10 ["Max"]
       70 GETTABLEKS                       R14 R14 K12 ["Y"]
       72 JUMPIFLT                         R14 R13 ; [+3]
       74 LOADB                            R13 1
       75 SETTABLE                         R13 R4 R8
       76 FORGLOOP                         R5 2 ; [-53]
       78 MOVE                             R5 R4
       79 LOADNIL                          R6
       80 LOADNIL                          R7
       81 FORGPREP                         R5
       82 GETUPVAL                         R10 3
       83 MOVE                             R12 R8
       84 NAMECALL                         R10 R10 K13 ["idToInstance"]
       86 CALL                             R10 2 1
       87 JUMPIFNOT                        R10 ; [+13]
       88 GETIMPORT                        R11 K15 [table.find]
       90 MOVE                             R12 R3
       91 MOVE                             R13 R10
       92 CALL                             R11 2 1
       93 JUMPIF                           R11 ; [+7]
       94 FASTCALL2                        TABLE_INSERT R3 R10 ; [+5]
       96 MOVE                             R12 R3
       97 MOVE                             R13 R10
       98 GETIMPORT                        R11 K17 [table.insert]
      100 CALL                             R11 2 0
      101 FORGLOOP                         R5 2 ; [-20]
      103 GETUPVAL                         R5 0
      104 MOVE                             R7 R3
      105 NAMECALL                         R5 R5 K18 ["Set"]
      107 CALL                             R5 2 0
      108 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+14]
        2 GETUPVAL                         R0 0
        3 LOADK                            R2 K0 ["ObjectValue"]
        4 NAMECALL                         R0 R0 K1 ["FindFirstAncestorWhichIsA"]
        6 CALL                             R0 2 1
        7 JUMPIFNOT                        R0 ; [+8]
        8 GETTABLEKS                       R2 R0 K2 ["Name"]
       10 LOADK                            R3 K3 ["_"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K2 ["Name"]
       14 CONCAT                           R1 R2 R4
       15 RETURN                           R1 1
       16 LOADNIL                          R0
       17 RETURN                           R0 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["RBX_SourceAssetId"]
        2 NAMECALL                         R0 R0 K1 ["GetAttribute"]
        4 CALL                             R0 2 1
        5 JUMPIFNOT                        R0 ; [+23]
        6 JUMPIFEQKS                       R0 K2 [""] ; [+22]
        8 GETUPVAL                         R1 1
        9 FASTCALL1                        TYPEOF R0 ; [+3]
       10 MOVE                             R4 R0
       11 GETIMPORT                        R3 K4 [typeof]
       13 CALL                             R3 1 1
       14 JUMPIFNOTEQKS                    R3 K5 ["number"] ; [+7]
       16 LOADK                            R2 K6 ["rbxassetid://%*"]
       17 MOVE                             R4 R0
       18 NAMECALL                         R2 R2 K7 ["format"]
       20 CALL                             R2 2 1
       21 JUMP                             ; [+5]
       22 FASTCALL1                        TOSTRING R0 ; [+3]
       23 MOVE                             R3 R0
       24 GETIMPORT                        R2 K9 [tostring]
       26 CALL                             R2 1 1
       27 CALL                             R1 1 0
       28 RETURN                           R0 0
       29 GETUPVAL                         R1 1
       30 LOADNIL                          R2
       31 CALL                             R1 1 0
       32 RETURN                           R0 0

PROTO_21:
        0 JUMPIFNOTEQKS                    R0 K0 ["RBX_SourceAssetId"] ; [+33]
        2 GETUPVAL                         R1 0
        3 LOADK                            R3 K0 ["RBX_SourceAssetId"]
        4 NAMECALL                         R1 R1 K1 ["GetAttribute"]
        6 CALL                             R1 2 1
        7 JUMPIFNOT                        R1 ; [+23]
        8 JUMPIFEQKS                       R1 K2 [""] ; [+22]
       10 GETUPVAL                         R2 1
       11 FASTCALL1                        TYPEOF R1 ; [+3]
       12 MOVE                             R5 R1
       13 GETIMPORT                        R4 K4 [typeof]
       15 CALL                             R4 1 1
       16 JUMPIFNOTEQKS                    R4 K5 ["number"] ; [+7]
       18 LOADK                            R3 K6 ["rbxassetid://%*"]
       19 MOVE                             R5 R1
       20 NAMECALL                         R3 R3 K7 ["format"]
       22 CALL                             R3 2 1
       23 JUMP                             ; [+5]
       24 FASTCALL1                        TOSTRING R1 ; [+3]
       25 MOVE                             R4 R1
       26 GETIMPORT                        R3 K9 [tostring]
       28 CALL                             R3 1 1
       29 CALL                             R2 1 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R2 1
       32 LOADNIL                          R3
       33 CALL                             R2 1 0
       34 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+6]
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 RETURN                           R0 1
        8 NEWCLOSURE                       R0 P0
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U1
       11 GETUPVAL                         R1 0
       12 LOADK                            R3 K0 ["RBX_SourceAssetId"]
       13 NAMECALL                         R1 R1 K1 ["GetAttribute"]
       15 CALL                             R1 2 1
       16 JUMPIFNOT                        R1 ; [+23]
       17 JUMPIFEQKS                       R1 K2 [""] ; [+22]
       19 GETUPVAL                         R2 1
       20 FASTCALL1                        TYPEOF R1 ; [+3]
       21 MOVE                             R5 R1
       22 GETIMPORT                        R4 K4 [typeof]
       24 CALL                             R4 1 1
       25 JUMPIFNOTEQKS                    R4 K5 ["number"] ; [+7]
       27 LOADK                            R3 K6 ["rbxassetid://%*"]
       28 MOVE                             R5 R1
       29 NAMECALL                         R3 R3 K7 ["format"]
       31 CALL                             R3 2 1
       32 JUMP                             ; [+5]
       33 FASTCALL1                        TOSTRING R1 ; [+3]
       34 MOVE                             R4 R1
       35 GETIMPORT                        R3 K9 [tostring]
       37 CALL                             R3 1 1
       38 CALL                             R2 1 0
       39 JUMP                             ; [+3]
       40 GETUPVAL                         R2 1
       41 LOADNIL                          R3
       42 CALL                             R2 1 0
       43 GETUPVAL                         R1 0
       44 GETTABLEKS                       R1 R1 K10 ["AttributeChanged"]
       46 NEWCLOSURE                       R3 P1
       47 CAPTURE                          UPVAL U0
       48 CAPTURE                          UPVAL U1
       49 NAMECALL                         R1 R1 K11 ["Connect"]
       51 CALL                             R1 2 1
       52 NEWCLOSURE                       R2 P2
       53 CAPTURE                          VAL R1
       54 RETURN                           R2 1

PROTO_24:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R4 0
        4 CALL                             R3 1 1
        5 LOADB                            R4 0
        6 JUMPIFNOTEQKNIL                  R3 ; [+30]
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K1 ["canCreateGraph"]
       11 JUMPIFNOT                        R5 ; [+25]
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K2 ["createNewGraphAsync"]
       15 CALL                             R5 0 1
       16 JUMPIFNOT                        R5 ; [+6]
       17 GETUPVAL                         R6 2
       18 MOVE                             R8 R5
       19 NAMECALL                         R6 R6 K3 ["idToInstance"]
       21 CALL                             R6 2 1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R6
       24 JUMPIFNOT                        R6 ; [+7]
       25 LOADK                            R9 K4 ["AnimationGraphDefinition"]
       26 NAMECALL                         R7 R6 K5 ["IsA"]
       28 CALL                             R7 2 1
       29 JUMPIFNOT                        R7 ; [+2]
       30 MOVE                             R3 R6
       31 JUMP                             ; [+1]
       32 LOADNIL                          R3
       33 JUMPIFNOTEQKNIL                  R3 ; [+2]
       35 LOADB                            R4 0 +1
       36 LOADB                            R4 1
       37 JUMPIFNOTEQKNIL                  R3 ; [+3]
       39 LOADNIL                          R5
       40 RETURN                           R5 1
       41 JUMPIF                           R4 ; [+5]
       42 GETUPVAL                         R5 3
       43 JUMPIFNOTEQKNIL                  R5 ; [+3]
       45 LOADNIL                          R5
       46 RETURN                           R5 1
       47 GETUPVAL                         R5 4
       48 MOVE                             R6 R0
       49 CALL                             R5 1 1
       50 JUMPIFNOTEQKNIL                  R5 ; [+8]
       52 GETIMPORT                        R6 K7 [warn]
       54 LOADK                            R7 K8 ["Failed to parse animation node type:"]
       55 MOVE                             R8 R0
       56 CALL                             R6 2 0
       57 LOADNIL                          R6
       58 RETURN                           R6 1
       59 GETUPVAL                         R6 5
       60 LOADK                            R8 K9 ["NativeGraphContext"]
       61 LOADK                            R9 K10 ["createNodeAsync"]
       62 NAMECALL                         R6 R6 K11 ["TryBeginRecording"]
       64 CALL                             R6 3 1
       65 GETUPVAL                         R8 6
       66 CALL                             R8 0 1
       67 JUMPIFNOT                        R8 ; [+11]
       68 JUMPIFNOT                        R4 ; [+10]
       69 GETIMPORT                        R8 K15 [Enum.AnimationNodeType.GraphOutput]
       71 JUMPIFNOTEQ                      R5 R8 ; [+7]
       73 GETUPVAL                         R7 7
       74 GETTABLEKS                       R7 R7 K16 ["findGraphOutput"]
       76 MOVE                             R8 R3
       77 CALL                             R7 1 1
       78 JUMP                             ; [+1]
       79 LOADNIL                          R7
       80 LOADNIL                          R8
       81 JUMPIFNOT                        R7 ; [+12]
       82 MOVE                             R8 R7
       83 GETUPVAL                         R9 7
       84 GETTABLEKS                       R9 R9 K17 ["setNodePosition"]
       86 MOVE                             R10 R8
       87 GETUPVAL                         R11 7
       88 GETTABLEKS                       R11 R11 K18 ["predictOutputPosition"]
       90 MOVE                             R12 R1
       91 CALL                             R11 1 -1
       92 CALL                             R9 -1 0
       93 JUMP                             ; [+8]
       94 GETUPVAL                         R9 7
       95 GETTABLEKS                       R9 R9 K19 ["createNodeOfType"]
       97 MOVE                             R10 R5
       98 MOVE                             R11 R1
       99 MOVE                             R12 R3
      100 CALL                             R9 3 1
      101 MOVE                             R8 R9
      102 GETUPVAL                         R9 7
      103 GETTABLEKS                       R9 R9 K20 ["setZIndex"]
      105 MOVE                             R10 R8
      106 GETUPVAL                         R11 8
      107 GETTABLEKS                       R11 R11 K21 ["getNextNodeZIndex"]
      109 GETUPVAL                         R12 9
      110 CALL                             R11 1 -1
      111 CALL                             R9 -1 0
      112 JUMPIFNOT                        R8 ; [+6]
      113 GETUPVAL                         R9 2
      114 MOVE                             R11 R8
      115 NAMECALL                         R9 R9 K22 ["instanceToId"]
      117 CALL                             R9 2 1
      118 JUMP                             ; [+1]
      119 LOADNIL                          R9
      120 FASTCALL2K                       ASSERT R9 K23 ; [+5]
      122 MOVE                             R11 R9
      123 LOADK                            R12 K23 ["Failed to get new node ID after creation"]
      124 GETIMPORT                        R10 K25 [assert]
      126 CALL                             R10 2 0
      127 JUMPIFNOT                        R4 ; [+16]
      128 GETUPVAL                         R10 7
      129 GETTABLEKS                       R10 R10 K26 ["observeGraphState"]
      131 GETUPVAL                         R11 2
      132 GETUPVAL                         R12 10
      133 GETUPVAL                         R13 11
      134 GETTABLEKS                       R13 R13 K27 ["of"]
      136 MOVE                             R14 R3
      137 CALL                             R13 1 -1
      138 CALL                             R10 -1 1
      139 LOADB                            R11 0
      140 CALL                             R10 1 1
      141 GETTABLEKS                       R10 R10 K28 ["graphPayloadMap"]
      143 JUMP                             ; [+1]
      144 GETUPVAL                         R10 3
      145 FASTCALL2K                       ASSERT R10 K29 ; [+5]
      147 MOVE                             R12 R10
      148 LOADK                            R13 K29 ["Failed to resolve graph payload map after node creation"]
      149 GETIMPORT                        R11 K25 [assert]
      151 CALL                             R11 2 0
      152 GETIMPORT                        R11 K31 [Enum.AnimationNodeType.Blend1DNode]
      154 JUMPIFNOTEQ                      R5 R11 ; [+9]
      156 GETUPVAL                         R11 7
      157 GETTABLEKS                       R11 R11 K32 ["seedBlend1dInputs"]
      159 GETUPVAL                         R12 2
      160 MOVE                             R13 R10
      161 MOVE                             R14 R8
      162 CALL                             R11 3 0
      163 JUMP                             ; [+14]
      164 GETUPVAL                         R11 12
      165 CALL                             R11 0 1
      166 JUMPIFNOT                        R11 ; [+11]
      167 GETUPVAL                         R11 13
      168 JUMPIFNOT                        R11 ; [+9]
      169 GETIMPORT                        R11 K34 [Enum.AnimationNodeType.StateMachineNode]
      171 JUMPIFNOTEQ                      R5 R11 ; [+6]
      173 GETUPVAL                         R11 14
      174 GETTABLEKS                       R11 R11 K35 ["seedPoseDefaults"]
      176 MOVE                             R12 R8
      177 CALL                             R11 1 0
      178 JUMPIFNOT                        R2 ; [+94]
      179 GETTABLEKS                       R11 R2 K36 ["sourcePinSide"]
      181 JUMPIFNOTEQKS                    R11 K37 ["Input"] ; [+24]
      183 JUMPIFEQKNIL                     R9 ; [+89]
      185 GETUPVAL                         R11 7
      186 GETTABLEKS                       R11 R11 K38 ["setNodeConnection"]
      188 GETUPVAL                         R12 2
      189 MOVE                             R13 R10
      190 GETTABLEKS                       R14 R2 K39 ["sourcePinNodeId"]
      192 GETTABLEKS                       R15 R2 K40 ["sourcePinName"]
      194 MOVE                             R16 R9
      195 LOADK                            R17 K41 ["Output"]
      196 LOADNIL                          R18
      197 GETUPVAL                         R20 15
      198 CALL                             R20 0 1
      199 JUMPIFNOT                        R20 ; [+3]
      200 GETTABLEKS                       R19 R2 K42 ["sourcePinInputId"]
      202 JUMP                             ; [+1]
      203 LOADNIL                          R19
      204 CALL                             R11 8 0
      205 JUMP                             ; [+67]
      206 GETTABLEKS                       R11 R2 K36 ["sourcePinSide"]
      208 JUMPIFNOTEQKS                    R11 K41 ["Output"] ; [+60]
      210 GETUPVAL                         R11 16
      211 MOVE                             R13 R5
      212 NAMECALL                         R11 R11 K43 ["GetAnimationNodeDefinition"]
      214 CALL                             R11 2 1
      215 LOADNIL                          R12
      216 GETUPVAL                         R13 7
      217 GETTABLEKS                       R13 R13 K44 ["hasDynamicInputPins"]
      219 MOVE                             R14 R10
      220 GETTABLEKS                       R15 R2 K39 ["sourcePinNodeId"]
      222 CALL                             R13 2 1
      223 JUMPIFNOT                        R13 ; [+9]
      224 GETUPVAL                         R13 7
      225 GETTABLEKS                       R13 R13 K45 ["getDynamicInputPinNameFromInputNode"]
      227 MOVE                             R14 R8
      228 GETTABLEKS                       R15 R2 K40 ["sourcePinName"]
      230 CALL                             R13 2 1
      231 MOVE                             R12 R13
      232 JUMP                             ; [+13]
      233 JUMPIFNOT                        R11 ; [+12]
      234 GETTABLEKS                       R13 R11 K46 ["Inputs"]
      236 JUMPIFNOT                        R13 ; [+9]
      237 GETTABLEKS                       R14 R11 K46 ["Inputs"]
      239 GETTABLEN                        R13 R14 1
      240 JUMPIFNOT                        R13 ; [+5]
      241 GETTABLEKS                       R14 R11 K46 ["Inputs"]
      243 GETTABLEN                        R13 R14 1
      244 GETTABLEKS                       R12 R13 K47 ["InputName"]
      246 JUMPIFEQKNIL                     R12 ; [+16]
      248 JUMPIFEQKNIL                     R9 ; [+24]
      250 GETUPVAL                         R13 7
      251 GETTABLEKS                       R13 R13 K38 ["setNodeConnection"]
      253 GETUPVAL                         R14 2
      254 MOVE                             R15 R10
      255 MOVE                             R16 R9
      256 MOVE                             R17 R12
      257 GETTABLEKS                       R18 R2 K39 ["sourcePinNodeId"]
      259 GETTABLEKS                       R19 R2 K40 ["sourcePinName"]
      261 CALL                             R13 6 0
      262 JUMP                             ; [+10]
      263 GETIMPORT                        R13 K7 [warn]
      265 LOADK                            R14 K48 ["Failed to find input pin name for node type:"]
      266 MOVE                             R15 R0
      267 CALL                             R13 2 0
      268 JUMP                             ; [+4]
      269 GETIMPORT                        R11 K50 [error]
      271 LOADK                            R12 K51 ["Bad sourcePinSide state"]
      272 CALL                             R11 1 0
      273 GETUPVAL                         R11 17
      274 NEWTABLE                         R13 0 1
      276 MOVE                             R14 R8
      277 SETLIST                          R13 R14 1 [1]
      279 NAMECALL                         R11 R11 K52 ["Set"]
      281 CALL                             R11 2 0
      282 GETUPVAL                         R11 18
      283 CALL                             R11 0 1
      284 JUMPIFNOT                        R11 ; [+5]
      285 GETUPVAL                         R11 19
      286 GETTABLEKS                       R11 R11 K53 ["markDirty"]
      288 MOVE                             R12 R3
      289 CALL                             R11 1 0
      290 JUMPIFNOT                        R6 ; [+7]
      291 GETUPVAL                         R11 5
      292 MOVE                             R13 R6
      293 GETIMPORT                        R14 K56 [Enum.FinishRecordingOperation.Commit]
      295 NAMECALL                         R11 R11 K57 ["FinishRecording"]
      297 CALL                             R11 3 0
      298 RETURN                           R9 1

PROTO_25:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 CALL                             R3 3 0
        5 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 2
        7 GETUPVAL                         R3 2
        8 LOADK                            R5 K1 ["Remove nodes"]
        9 NAMECALL                         R3 R3 K2 ["TryBeginRecording"]
       11 CALL                             R3 2 1
       12 MOVE                             R4 R1
       13 LOADNIL                          R5
       14 LOADNIL                          R6
       15 FORGPREP                         R4
       16 GETUPVAL                         R9 3
       17 CALL                             R9 0 1
       18 JUMPIFNOT                        R9 ; [+5]
       19 GETUPVAL                         R9 4
       20 GETTABLEKS                       R9 R9 K3 ["markDirtyFromChild"]
       22 MOVE                             R10 R8
       23 CALL                             R9 1 0
       24 LOADNIL                          R9
       25 SETTABLEKS                       R9 R8 K4 ["Parent"]
       27 FORGLOOP                         R4 2 ; [-12]
       29 JUMPIFEQKNIL                     R3 ; [+8]
       31 GETUPVAL                         R4 2
       32 MOVE                             R6 R3
       33 GETIMPORT                        R7 K8 [Enum.FinishRecordingOperation.Commit]
       35 NAMECALL                         R4 R4 K9 ["FinishRecording"]
       37 CALL                             R4 3 0
       38 GETUPVAL                         R4 0
       39 MOVE                             R6 R2
       40 NAMECALL                         R4 R4 K10 ["Set"]
       42 CALL                             R4 2 0
       43 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 1
        5 JUMPIFNOTEQKNIL                  R0 ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 1
        9 NAMECALL                         R1 R1 K1 ["Get"]
       11 CALL                             R1 1 1
       12 LENGTH                           R2 R1
       13 JUMPIFNOTEQKN                    R2 K2 [0] ; [+2]
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 2
       17 LOADK                            R4 K3 ["NativeGraphContext"]
       18 LOADK                            R5 K4 ["duplicateSelectedNodesAsync"]
       19 NAMECALL                         R2 R2 K5 ["TryBeginRecording"]
       21 CALL                             R2 3 1
       22 GETUPVAL                         R3 3
       23 GETTABLEKS                       R3 R3 K6 ["duplicateNodes"]
       25 MOVE                             R4 R0
       26 MOVE                             R5 R1
       27 CALL                             R3 2 1
       28 GETUPVAL                         R4 4
       29 CALL                             R4 0 1
       30 JUMPIFNOT                        R4 ; [+5]
       31 GETUPVAL                         R4 5
       32 GETTABLEKS                       R4 R4 K7 ["markDirty"]
       34 MOVE                             R5 R0
       35 CALL                             R4 1 0
       36 JUMPIFNOT                        R2 ; [+7]
       37 GETUPVAL                         R4 2
       38 MOVE                             R6 R2
       39 GETIMPORT                        R7 K11 [Enum.FinishRecordingOperation.Commit]
       41 NAMECALL                         R4 R4 K12 ["FinishRecording"]
       43 CALL                             R4 3 0
       44 LENGTH                           R4 R3
       45 LOADN                            R5 0
       46 JUMPIFNOTLT                      R5 R4 ; [+6]
       48 GETUPVAL                         R4 1
       49 MOVE                             R6 R3
       50 NAMECALL                         R4 R4 K13 ["Set"]
       52 CALL                             R4 2 0
       53 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 0
        3 NAMECALL                         R0 R0 K0 ["Set"]
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 1
        5 JUMPIFNOTEQKNIL                  R0 ; [+2]
        7 RETURN                           R0 0
        8 NEWTABLE                         R1 0 0
       10 NAMECALL                         R2 R0 K1 ["GetChildren"]
       12 CALL                             R2 1 3
       13 FORGPREP                         R2
       14 LOADK                            R9 K2 ["AnimationNodeDefinition"]
       15 NAMECALL                         R7 R6 K3 ["IsA"]
       17 CALL                             R7 2 1
       18 JUMPIFNOT                        R7 ; [+7]
       19 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       21 MOVE                             R8 R1
       22 MOVE                             R9 R6
       23 GETIMPORT                        R7 K6 [table.insert]
       25 CALL                             R7 2 0
       26 FORGLOOP                         R2 2 ; [-13]
       28 GETUPVAL                         R2 1
       29 MOVE                             R4 R1
       30 NAMECALL                         R2 R2 K7 ["Set"]
       32 CALL                             R2 2 0
       33 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 LENGTH                           R1 R0
        5 JUMPIFNOTEQKN                    R1 K1 [0] ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K2 ["copyInstancesToClipboardAsync"]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 2
        7 LENGTH                           R3 R1
        8 JUMPIFNOTEQKN                    R3 K1 [0] ; [+2]
       10 RETURN                           R0 0
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K2 ["copyInstancesToClipboardAsync"]
       14 MOVE                             R4 R1
       15 CALL                             R3 1 0
       16 GETUPVAL                         R3 3
       17 LOADK                            R5 K3 ["Cut nodes"]
       18 NAMECALL                         R3 R3 K4 ["TryBeginRecording"]
       20 CALL                             R3 2 1
       21 MOVE                             R4 R1
       22 LOADNIL                          R5
       23 LOADNIL                          R6
       24 FORGPREP                         R4
       25 GETUPVAL                         R9 4
       26 CALL                             R9 0 1
       27 JUMPIFNOT                        R9 ; [+5]
       28 GETUPVAL                         R9 5
       29 GETTABLEKS                       R9 R9 K5 ["markDirtyFromChild"]
       31 MOVE                             R10 R8
       32 CALL                             R9 1 0
       33 LOADNIL                          R9
       34 SETTABLEKS                       R9 R8 K6 ["Parent"]
       36 FORGLOOP                         R4 2 ; [-12]
       38 JUMPIFEQKNIL                     R3 ; [+8]
       40 GETUPVAL                         R4 3
       41 MOVE                             R6 R3
       42 GETIMPORT                        R7 K10 [Enum.FinishRecordingOperation.Commit]
       44 NAMECALL                         R4 R4 K11 ["FinishRecording"]
       46 CALL                             R4 3 0
       47 GETUPVAL                         R4 0
       48 MOVE                             R6 R2
       49 NAMECALL                         R4 R4 K12 ["Set"]
       51 CALL                             R4 2 0
       52 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 1
        5 JUMPIFNOTEQKNIL                  R0 ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["getInstancesOnClipboardAsync"]
       11 CALL                             R1 0 1
       12 LENGTH                           R2 R1
       13 JUMPIFNOTEQKN                    R2 K2 [0] ; [+2]
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 2
       17 LOADK                            R4 K3 ["NativeGraphContext"]
       18 LOADK                            R5 K4 ["pasteNodesAsync"]
       19 NAMECALL                         R2 R2 K5 ["TryBeginRecording"]
       21 CALL                             R2 3 1
       22 GETUPVAL                         R3 3
       23 GETTABLEKS                       R3 R3 K6 ["pasteInstancesIntoGraph"]
       25 MOVE                             R4 R0
       26 MOVE                             R5 R1
       27 CALL                             R3 2 1
       28 GETUPVAL                         R4 4
       29 CALL                             R4 0 1
       30 JUMPIFNOT                        R4 ; [+5]
       31 GETUPVAL                         R4 5
       32 GETTABLEKS                       R4 R4 K7 ["markDirty"]
       34 MOVE                             R5 R0
       35 CALL                             R4 1 0
       36 JUMPIFNOT                        R2 ; [+7]
       37 GETUPVAL                         R4 2
       38 MOVE                             R6 R2
       39 GETIMPORT                        R7 K11 [Enum.FinishRecordingOperation.Commit]
       41 NAMECALL                         R4 R4 K12 ["FinishRecording"]
       43 CALL                             R4 3 0
       44 LENGTH                           R4 R3
       45 LOADN                            R5 0
       46 JUMPIFNOTLT                      R5 R4 ; [+6]
       48 GETUPVAL                         R4 6
       49 MOVE                             R6 R3
       50 NAMECALL                         R4 R4 K13 ["Set"]
       52 CALL                             R4 2 0
       53 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R2 0
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K1 ["getParameterInstanceName"]
       10 MOVE                             R3 R0
       11 CALL                             R2 1 1
       12 NEWTABLE                         R3 0 0
       14 GETUPVAL                         R4 2
       15 CALL                             R4 0 1
       16 JUMPIFNOT                        R4 ; [+8]
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K2 ["getAllParameterInstancesFromName"]
       20 MOVE                             R5 R1
       21 MOVE                             R6 R0
       22 CALL                             R4 2 1
       23 MOVE                             R3 R4
       24 JUMP                             ; [+17]
       25 NAMECALL                         R4 R1 K3 ["GetChildren"]
       27 CALL                             R4 1 3
       28 FORGPREP                         R4
       29 GETTABLEKS                       R9 R8 K4 ["Name"]
       31 JUMPIFNOTEQ                      R9 R2 ; [+8]
       33 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       35 MOVE                             R10 R3
       36 MOVE                             R11 R8
       37 GETIMPORT                        R9 K7 [table.insert]
       39 CALL                             R9 2 0
       40 FORGLOOP                         R4 2 ; [-12]
       42 LENGTH                           R4 R3
       43 LOADN                            R5 0
       44 JUMPIFNOTLT                      R5 R4 ; [+6]
       46 GETUPVAL                         R4 3
       47 MOVE                             R6 R3
       48 NAMECALL                         R4 R4 K8 ["Set"]
       50 CALL                             R4 2 0
       51 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R2 0
        4 CALL                             R1 1 1
        5 JUMPIFEQKNIL                     R1 ; [+4]
        7 GETUPVAL                         R2 1
        8 JUMPIFNOTEQKNIL                  R2 ; [+3]
       10 LOADNIL                          R2
       11 RETURN                           R2 1
       12 GETUPVAL                         R2 2
       13 LOADK                            R4 K1 ["NativeGraphContext"]
       14 LOADK                            R5 K2 ["createParameterAsync"]
       15 NAMECALL                         R2 R2 K3 ["TryBeginRecording"]
       17 CALL                             R2 3 1
       18 LOADK                            R5 K4 ["AnimationGraphDefinition"]
       19 NAMECALL                         R3 R1 K5 ["IsA"]
       21 CALL                             R3 2 1
       22 JUMPIF                           R3 ; [+17]
       23 GETIMPORT                        R3 K7 [warn]
       25 LOADK                            R4 K8 ["Selected graph instance is not an AnimationGraphDefinition"]
       26 CALL                             R3 1 0
       27 GETUPVAL                         R3 3
       28 CALL                             R3 0 1
       29 JUMPIFNOT                        R3 ; [+8]
       30 JUMPIFNOT                        R2 ; [+7]
       31 GETUPVAL                         R3 2
       32 MOVE                             R5 R2
       33 GETIMPORT                        R6 K12 [Enum.FinishRecordingOperation.Cancel]
       35 NAMECALL                         R3 R3 K13 ["FinishRecording"]
       37 CALL                             R3 3 0
       38 LOADNIL                          R3
       39 RETURN                           R3 1
       40 GETUPVAL                         R3 3
       41 CALL                             R3 0 1
       42 JUMPIFNOT                        R3 ; [+68]
       43 GETTABLEKS                       R3 R0 K14 ["parameterClass"]
       45 GETUPVAL                         R4 4
       46 GETTABLEKS                       R4 R4 K15 ["FEATURE_MATCH_NODE_CLASSNAME"]
       48 JUMPIFNOTEQ                      R3 R4 ; [+62]
       50 GETUPVAL                         R3 5
       51 GETTABLEKS                       R3 R3 K16 ["createFeatureMatchNodeInstance"]
       53 GETUPVAL                         R4 6
       54 MOVE                             R5 R1
       55 CALL                             R3 2 1
       56 GETUPVAL                         R4 5
       57 GETTABLEKS                       R4 R4 K17 ["setZIndex"]
       59 MOVE                             R5 R3
       60 GETUPVAL                         R6 7
       61 GETTABLEKS                       R6 R6 K18 ["getNextNodeZIndex"]
       63 GETUPVAL                         R7 8
       64 CALL                             R6 1 -1
       65 CALL                             R4 -1 0
       66 GETUPVAL                         R4 9
       67 NEWTABLE                         R6 0 1
       69 MOVE                             R7 R3
       70 SETLIST                          R6 R7 1 [1]
       72 NAMECALL                         R4 R4 K19 ["Set"]
       74 CALL                             R4 2 0
       75 GETTABLEKS                       R4 R0 K20 ["pinPosition"]
       77 JUMPIFNOT                        R4 ; [+11]
       78 GETUPVAL                         R4 5
       79 GETTABLEKS                       R4 R4 K21 ["setNodePosition"]
       81 MOVE                             R5 R3
       82 GETUPVAL                         R6 5
       83 GETTABLEKS                       R6 R6 K22 ["predictOutputPosition"]
       85 GETTABLEKS                       R7 R0 K20 ["pinPosition"]
       87 CALL                             R6 1 -1
       88 CALL                             R4 -1 0
       89 GETUPVAL                         R4 10
       90 CALL                             R4 0 1
       91 JUMPIFNOT                        R4 ; [+5]
       92 GETUPVAL                         R4 11
       93 GETTABLEKS                       R4 R4 K23 ["markDirty"]
       95 MOVE                             R5 R1
       96 CALL                             R4 1 0
       97 JUMPIFNOT                        R2 ; [+7]
       98 GETUPVAL                         R4 2
       99 MOVE                             R6 R2
      100 GETIMPORT                        R7 K25 [Enum.FinishRecordingOperation.Commit]
      102 NAMECALL                         R4 R4 K13 ["FinishRecording"]
      104 CALL                             R4 3 0
      105 GETUPVAL                         R4 6
      106 MOVE                             R6 R3
      107 NAMECALL                         R4 R4 K26 ["instanceToId"]
      109 CALL                             R4 2 -1
      110 RETURN                           R4 -1
      111 LOADNIL                          R3
      112 GETUPVAL                         R4 12
      113 CALL                             R4 0 1
      114 JUMPIFNOT                        R4 ; [+26]
      115 GETTABLEKS                       R4 R0 K14 ["parameterClass"]
      117 GETUPVAL                         R5 4
      118 GETTABLEKS                       R5 R5 K27 ["EXPRESSION_NODE_CLASSNAME"]
      120 JUMPIFNOTEQ                      R4 R5 ; [+10]
      122 GETUPVAL                         R4 5
      123 GETTABLEKS                       R4 R4 K28 ["getOrCreateExpressionInstance"]
      125 GETUPVAL                         R5 6
      126 MOVE                             R6 R1
      127 MOVE                             R7 R0
      128 CALL                             R4 3 1
      129 MOVE                             R3 R4
      130 JUMP                             ; [+19]
      131 GETUPVAL                         R4 5
      132 GETTABLEKS                       R4 R4 K29 ["getOrCreateParameterInstance"]
      134 GETUPVAL                         R5 6
      135 MOVE                             R6 R1
      136 MOVE                             R7 R0
      137 LOADB                            R8 0
      138 CALL                             R4 4 1
      139 MOVE                             R3 R4
      140 JUMP                             ; [+9]
      141 GETUPVAL                         R4 5
      142 GETTABLEKS                       R4 R4 K29 ["getOrCreateParameterInstance"]
      144 GETUPVAL                         R5 6
      145 MOVE                             R6 R1
      146 MOVE                             R7 R0
      147 LOADB                            R8 0
      148 CALL                             R4 4 1
      149 MOVE                             R3 R4
      150 GETUPVAL                         R4 5
      151 GETTABLEKS                       R4 R4 K17 ["setZIndex"]
      153 MOVE                             R5 R3
      154 GETUPVAL                         R6 7
      155 GETTABLEKS                       R6 R6 K18 ["getNextNodeZIndex"]
      157 GETUPVAL                         R7 8
      158 CALL                             R6 1 -1
      159 CALL                             R4 -1 0
      160 GETUPVAL                         R6 4
      161 GETTABLEKS                       R6 R6 K30 ["NODE_ATTRIBUTES"]
      163 GETTABLEKS                       R6 R6 K31 ["BindingName"]
      165 NAMECALL                         R4 R3 K32 ["GetAttribute"]
      167 CALL                             R4 2 1
      168 GETUPVAL                         R5 12
      169 CALL                             R5 0 1
      170 JUMPIFNOT                        R5 ; [+9]
      171 GETTABLEKS                       R6 R0 K14 ["parameterClass"]
      173 GETUPVAL                         R7 4
      174 GETTABLEKS                       R7 R7 K27 ["EXPRESSION_NODE_CLASSNAME"]
      176 JUMPIFEQ                         R6 R7 ; [+2]
      178 LOADB                            R5 0 +1
      179 LOADB                            R5 1
      180 GETUPVAL                         R6 13
      181 CALL                             R6 0 1
      182 JUMPIFNOT                        R6 ; [+43]
      183 JUMPIF                           R5 ; [+111]
      184 GETUPVAL                         R6 5
      185 GETTABLEKS                       R6 R6 K33 ["getParameterBindingName"]
      187 MOVE                             R7 R3
      188 CALL                             R6 1 1
      189 FASTCALL2K                       ASSERT R6 K34 ; [+5]
      191 MOVE                             R8 R6
      192 LOADK                            R9 K34 ["New parameter node has no binding name"]
      193 GETIMPORT                        R7 K36 [assert]
      195 CALL                             R7 2 0
      196 MOVE                             R9 R6
      197 NAMECALL                         R7 R1 K32 ["GetAttribute"]
      199 CALL                             R7 2 1
      200 JUMPIFNOTEQKNIL                  R7 ; [+94]
      202 GETTABLEKS                       R7 R0 K37 ["initializeWithValue"]
      204 JUMPIFEQKNIL                     R7 ; [+90]
      206 GETTABLEKS                       R8 R0 K37 ["initializeWithValue"]
      208 FASTCALL1                        TYPE R8 ; [+2]
      209 GETIMPORT                        R7 K39 [type]
      211 CALL                             R7 1 1
      212 JUMPIFNOTEQKS                    R7 K40 ["table"] ; [+6]
      214 GETIMPORT                        R7 K7 [warn]
      216 LOADK                            R8 K41 ["TODO: JSONEncode initial value to support safely"]
      217 CALL                             R7 1 0
      218 JUMP                             ; [+76]
      219 MOVE                             R9 R6
      220 GETTABLEKS                       R10 R0 K37 ["initializeWithValue"]
      222 NAMECALL                         R7 R1 K42 ["SetAttribute"]
      224 CALL                             R7 3 0
      225 JUMP                             ; [+69]
      226 GETUPVAL                         R6 12
      227 CALL                             R6 0 1
      228 JUMPIFNOT                        R6 ; [+37]
      229 GETTABLEKS                       R6 R0 K14 ["parameterClass"]
      231 GETUPVAL                         R7 4
      232 GETTABLEKS                       R7 R7 K27 ["EXPRESSION_NODE_CLASSNAME"]
      234 JUMPIFEQ                         R6 R7 ; [+60]
      236 MOVE                             R8 R4
      237 NAMECALL                         R6 R1 K32 ["GetAttribute"]
      239 CALL                             R6 2 1
      240 JUMPIFNOTEQKNIL                  R6 ; [+54]
      242 GETTABLEKS                       R6 R0 K37 ["initializeWithValue"]
      244 JUMPIFEQKNIL                     R6 ; [+50]
      246 GETTABLEKS                       R7 R0 K37 ["initializeWithValue"]
      248 FASTCALL1                        TYPE R7 ; [+2]
      249 GETIMPORT                        R6 K39 [type]
      251 CALL                             R6 1 1
      252 JUMPIFNOTEQKS                    R6 K40 ["table"] ; [+6]
      254 GETIMPORT                        R6 K7 [warn]
      256 LOADK                            R7 K41 ["TODO: JSONEncode initial value to support safely"]
      257 CALL                             R6 1 0
      258 JUMP                             ; [+36]
      259 MOVE                             R8 R4
      260 GETTABLEKS                       R9 R0 K37 ["initializeWithValue"]
      262 NAMECALL                         R6 R1 K42 ["SetAttribute"]
      264 CALL                             R6 3 0
      265 JUMP                             ; [+29]
      266 MOVE                             R8 R4
      267 NAMECALL                         R6 R1 K32 ["GetAttribute"]
      269 CALL                             R6 2 1
      270 JUMPIFNOTEQKNIL                  R6 ; [+24]
      272 GETTABLEKS                       R6 R0 K37 ["initializeWithValue"]
      274 JUMPIFEQKNIL                     R6 ; [+20]
      276 GETTABLEKS                       R7 R0 K37 ["initializeWithValue"]
      278 FASTCALL1                        TYPE R7 ; [+2]
      279 GETIMPORT                        R6 K39 [type]
      281 CALL                             R6 1 1
      282 JUMPIFNOTEQKS                    R6 K40 ["table"] ; [+6]
      284 GETIMPORT                        R6 K7 [warn]
      286 LOADK                            R7 K41 ["TODO: JSONEncode initial value to support safely"]
      287 CALL                             R6 1 0
      288 JUMP                             ; [+6]
      289 MOVE                             R8 R4
      290 GETTABLEKS                       R9 R0 K37 ["initializeWithValue"]
      292 NAMECALL                         R6 R1 K42 ["SetAttribute"]
      294 CALL                             R6 3 0
      295 GETUPVAL                         R6 9
      296 NEWTABLE                         R8 0 1
      298 MOVE                             R9 R3
      299 SETLIST                          R8 R9 1 [1]
      301 NAMECALL                         R6 R6 K19 ["Set"]
      303 CALL                             R6 2 0
      304 GETTABLEKS                       R6 R0 K20 ["pinPosition"]
      306 JUMPIFNOT                        R6 ; [+11]
      307 GETUPVAL                         R6 5
      308 GETTABLEKS                       R6 R6 K21 ["setNodePosition"]
      310 MOVE                             R7 R3
      311 GETUPVAL                         R8 5
      312 GETTABLEKS                       R8 R8 K22 ["predictOutputPosition"]
      314 GETTABLEKS                       R9 R0 K20 ["pinPosition"]
      316 CALL                             R8 1 -1
      317 CALL                             R6 -1 0
      318 GETUPVAL                         R6 6
      319 MOVE                             R8 R3
      320 NAMECALL                         R6 R6 K26 ["instanceToId"]
      322 CALL                             R6 2 1
      323 GETUPVAL                         R7 10
      324 CALL                             R7 0 1
      325 JUMPIFNOT                        R7 ; [+5]
      326 GETUPVAL                         R7 11
      327 GETTABLEKS                       R7 R7 K23 ["markDirty"]
      329 MOVE                             R8 R1
      330 CALL                             R7 1 0
      331 JUMPIFNOT                        R2 ; [+7]
      332 GETUPVAL                         R7 2
      333 MOVE                             R9 R2
      334 GETIMPORT                        R10 K25 [Enum.FinishRecordingOperation.Commit]
      336 NAMECALL                         R7 R7 K13 ["FinishRecording"]
      338 CALL                             R7 3 0
      339 RETURN                           R6 1

PROTO_35:
        0 GETTABLEKS                       R1 R0 K0 ["parameterType"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["observeSelectedGraphInstance"]
        5 LOADB                            R3 0
        6 CALL                             R2 1 1
        7 JUMPIFEQKNIL                     R2 ; [+4]
        9 GETUPVAL                         R3 1
       10 JUMPIFNOTEQKNIL                  R3 ; [+3]
       12 LOADNIL                          R3
       13 RETURN                           R3 1
       14 LOADK                            R5 K2 ["AnimationGraphDefinition"]
       15 NAMECALL                         R3 R2 K3 ["IsA"]
       17 CALL                             R3 2 1
       18 JUMPIF                           R3 ; [+6]
       19 GETIMPORT                        R3 K5 [warn]
       21 LOADK                            R4 K6 ["Selected graph instance is not an AnimationGraphDefinition"]
       22 CALL                             R3 1 0
       23 LOADNIL                          R3
       24 RETURN                           R3 1
       25 JUMPIF                           R1 ; [+33]
       26 GETUPVAL                         R3 2
       27 GETTABLEKS                       R3 R3 K7 ["getParameterInstanceName"]
       29 GETTABLEKS                       R4 R0 K8 ["parameterName"]
       31 CALL                             R3 1 1
       32 GETUPVAL                         R5 3
       33 CALL                             R5 0 1
       34 JUMPIFNOT                        R5 ; [+8]
       35 GETUPVAL                         R4 2
       36 GETTABLEKS                       R4 R4 K9 ["getParameterDefinitionInstance"]
       38 MOVE                             R5 R2
       39 GETTABLEKS                       R6 R0 K8 ["parameterName"]
       41 CALL                             R4 2 1
       42 JUMP                             ; [+4]
       43 MOVE                             R6 R3
       44 NAMECALL                         R4 R2 K10 ["FindFirstChild"]
       46 CALL                             R4 2 1
       47 JUMPIF                           R4 ; [+2]
       48 LOADNIL                          R5
       49 RETURN                           R5 1
       50 GETUPVAL                         R7 4
       51 GETTABLEKS                       R7 R7 K11 ["NODE_ATTRIBUTES"]
       53 GETTABLEKS                       R7 R7 K12 ["ParameterType"]
       55 NAMECALL                         R5 R4 K13 ["GetAttribute"]
       57 CALL                             R5 2 1
       58 MOVE                             R1 R5
       59 FASTCALL2K                       ASSERT R1 K14 ; [+5]
       61 MOVE                             R4 R1
       62 LOADK                            R5 K14 ["Parameter type must be provided or inferable for createExistingParameterAsync"]
       63 GETIMPORT                        R3 K16 [assert]
       65 CALL                             R3 2 0
       66 GETUPVAL                         R3 5
       67 LOADK                            R5 K17 ["NativeGraphContext"]
       68 LOADK                            R6 K18 ["createParameterAsync"]
       69 NAMECALL                         R3 R3 K19 ["TryBeginRecording"]
       71 CALL                             R3 3 1
       72 GETUPVAL                         R4 2
       73 GETTABLEKS                       R4 R4 K20 ["createExistingParameterInstance"]
       75 GETUPVAL                         R5 6
       76 MOVE                             R6 R2
       77 DUPTABLE                         R7 K21 [{"parameterType", "parameterName"}]
       78 SETTABLEKS                       R1 R7 K0 ["parameterType"]
       80 GETTABLEKS                       R8 R0 K8 ["parameterName"]
       82 SETTABLEKS                       R8 R7 K8 ["parameterName"]
       84 CALL                             R4 3 1
       85 LOADNIL                          R5
       86 JUMPIF                           R4 ; [+19]
       87 GETUPVAL                         R6 7
       88 DUPTABLE                         R7 K24 [{"parameterType", "pinPosition", "initializeWithValue", "parameterName"}]
       89 SETTABLEKS                       R1 R7 K0 ["parameterType"]
       91 GETTABLEKS                       R8 R0 K22 ["pinPosition"]
       93 SETTABLEKS                       R8 R7 K22 ["pinPosition"]
       95 GETTABLEKS                       R8 R0 K23 ["initializeWithValue"]
       97 SETTABLEKS                       R8 R7 K23 ["initializeWithValue"]
       99 GETTABLEKS                       R8 R0 K8 ["parameterName"]
      101 SETTABLEKS                       R8 R7 K8 ["parameterName"]
      103 CALL                             R6 1 1
      104 MOVE                             R5 R6
      105 JUMP                             ; [+29]
      106 GETUPVAL                         R6 6
      107 MOVE                             R8 R4
      108 NAMECALL                         R6 R6 K25 ["instanceToId"]
      110 CALL                             R6 2 1
      111 MOVE                             R5 R6
      112 GETUPVAL                         R6 8
      113 NEWTABLE                         R8 0 1
      115 MOVE                             R9 R4
      116 SETLIST                          R8 R9 1 [1]
      118 NAMECALL                         R6 R6 K26 ["Set"]
      120 CALL                             R6 2 0
      121 GETTABLEKS                       R6 R0 K22 ["pinPosition"]
      123 JUMPIFNOT                        R6 ; [+11]
      124 GETUPVAL                         R6 2
      125 GETTABLEKS                       R6 R6 K27 ["setNodePosition"]
      127 MOVE                             R7 R4
      128 GETUPVAL                         R8 2
      129 GETTABLEKS                       R8 R8 K28 ["predictOutputPosition"]
      131 GETTABLEKS                       R9 R0 K22 ["pinPosition"]
      133 CALL                             R8 1 -1
      134 CALL                             R6 -1 0
      135 GETUPVAL                         R6 9
      136 CALL                             R6 0 1
      137 JUMPIFNOT                        R6 ; [+5]
      138 GETUPVAL                         R6 10
      139 GETTABLEKS                       R6 R6 K29 ["markDirty"]
      141 MOVE                             R7 R2
      142 CALL                             R6 1 0
      143 JUMPIFNOT                        R3 ; [+7]
      144 GETUPVAL                         R6 5
      145 MOVE                             R8 R3
      146 GETIMPORT                        R9 K33 [Enum.FinishRecordingOperation.Commit]
      148 NAMECALL                         R6 R6 K34 ["FinishRecording"]
      150 CALL                             R6 3 0
      151 RETURN                           R5 1

PROTO_36:
        0 GETUPVAL                         R4 0
        1 JUMPIFNOTEQKNIL                  R4 ; [+7]
        3 GETIMPORT                        R4 K1 [warn]
        5 LOADK                            R5 K2 ["No graph payload map available for deleteNodeInput"]
        6 CALL                             R4 1 0
        7 LOADB                            R4 0
        8 RETURN                           R4 1
        9 GETUPVAL                         R4 1
       10 LOADK                            R6 K3 ["NativeGraphContext"]
       11 LOADK                            R7 K4 ["deleteNodeInput"]
       12 NAMECALL                         R4 R4 K5 ["TryBeginRecording"]
       14 CALL                             R4 3 1
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K4 ["deleteNodeInput"]
       18 GETUPVAL                         R6 3
       19 GETUPVAL                         R7 0
       20 MOVE                             R8 R0
       21 MOVE                             R9 R1
       22 MOVE                             R10 R2
       23 MOVE                             R11 R3
       24 CALL                             R5 6 1
       25 GETUPVAL                         R6 4
       26 CALL                             R6 0 1
       27 JUMPIFNOT                        R6 ; [+10]
       28 JUMPIFNOT                        R5 ; [+9]
       29 GETUPVAL                         R6 5
       30 GETTABLEKS                       R6 R6 K6 ["markDirtyFromChild"]
       32 GETUPVAL                         R7 3
       33 MOVE                             R9 R0
       34 NAMECALL                         R7 R7 K7 ["idToInstance"]
       36 CALL                             R7 2 -1
       37 CALL                             R6 -1 0
       38 JUMPIFNOT                        R4 ; [+7]
       39 GETUPVAL                         R6 1
       40 MOVE                             R8 R4
       41 GETIMPORT                        R9 K11 [Enum.FinishRecordingOperation.Commit]
       43 NAMECALL                         R6 R6 K12 ["FinishRecording"]
       45 CALL                             R6 3 0
       46 RETURN                           R5 1

PROTO_37:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOTEQKNIL                  R3 ; [+6]
        3 GETIMPORT                        R3 K1 [warn]
        5 LOADK                            R4 K2 ["No graph payload map available for renameNodeInputAsync"]
        6 CALL                             R3 1 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R3 1
        9 LOADK                            R5 K3 ["NativeGraphContext"]
       10 LOADK                            R6 K4 ["renameNodeInput"]
       11 NAMECALL                         R3 R3 K5 ["TryBeginRecording"]
       13 CALL                             R3 3 1
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K6 ["renameInputPin"]
       17 GETUPVAL                         R5 3
       18 MOVE                             R6 R0
       19 MOVE                             R7 R1
       20 MOVE                             R8 R2
       21 CALL                             R4 4 0
       22 GETUPVAL                         R4 4
       23 CALL                             R4 0 1
       24 JUMPIFNOT                        R4 ; [+9]
       25 GETUPVAL                         R4 5
       26 GETTABLEKS                       R4 R4 K7 ["markDirtyFromChild"]
       28 GETUPVAL                         R5 3
       29 MOVE                             R7 R0
       30 NAMECALL                         R5 R5 K8 ["idToInstance"]
       32 CALL                             R5 2 -1
       33 CALL                             R4 -1 0
       34 JUMPIFNOT                        R3 ; [+7]
       35 GETUPVAL                         R4 1
       36 MOVE                             R6 R3
       37 GETIMPORT                        R7 K12 [Enum.FinishRecordingOperation.Commit]
       39 NAMECALL                         R4 R4 K13 ["FinishRecording"]
       41 CALL                             R4 3 0
       42 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R4 0
        1 JUMPIFNOTEQKNIL                  R4 ; [+7]
        3 GETIMPORT                        R4 K1 [warn]
        5 LOADK                            R5 K2 ["No graph payload map available for removeNodeInputConnectionAsync"]
        6 CALL                             R4 1 0
        7 LOADB                            R4 0
        8 RETURN                           R4 1
        9 GETUPVAL                         R4 1
       10 LOADK                            R6 K3 ["NativeGraphContext"]
       11 LOADK                            R7 K4 ["removeNodeInputConnectionAsync"]
       12 NAMECALL                         R4 R4 K5 ["TryBeginRecording"]
       14 CALL                             R4 3 1
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K6 ["removeNodeInputConnection"]
       18 GETUPVAL                         R6 3
       19 GETUPVAL                         R7 0
       20 MOVE                             R8 R0
       21 MOVE                             R9 R1
       22 MOVE                             R10 R2
       23 MOVE                             R11 R3
       24 CALL                             R5 6 1
       25 GETUPVAL                         R6 4
       26 CALL                             R6 0 1
       27 JUMPIFNOT                        R6 ; [+10]
       28 JUMPIFNOT                        R5 ; [+9]
       29 GETUPVAL                         R6 5
       30 GETTABLEKS                       R6 R6 K7 ["markDirtyFromChild"]
       32 GETUPVAL                         R7 3
       33 MOVE                             R9 R0
       34 NAMECALL                         R7 R7 K8 ["idToInstance"]
       36 CALL                             R7 2 -1
       37 CALL                             R6 -1 0
       38 JUMPIFNOT                        R4 ; [+7]
       39 GETUPVAL                         R6 1
       40 MOVE                             R8 R4
       41 GETIMPORT                        R9 K12 [Enum.FinishRecordingOperation.Commit]
       43 NAMECALL                         R6 R6 K13 ["FinishRecording"]
       45 CALL                             R6 3 0
       46 RETURN                           R5 1

PROTO_39:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQKNIL                  R2 ; [+7]
        3 GETIMPORT                        R2 K1 [warn]
        5 LOADK                            R3 K2 ["No graph payload map available for removeNodeOutputConnectionAsync"]
        6 CALL                             R2 1 0
        7 LOADB                            R2 0
        8 RETURN                           R2 1
        9 GETUPVAL                         R2 1
       10 LOADK                            R4 K3 ["NativeGraphContext"]
       11 LOADK                            R5 K4 ["removeNodeOutputConnectionAsync"]
       12 NAMECALL                         R2 R2 K5 ["TryBeginRecording"]
       14 CALL                             R2 3 1
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K6 ["removeNodeOutputConnection"]
       18 GETUPVAL                         R4 3
       19 GETUPVAL                         R5 0
       20 MOVE                             R6 R0
       21 MOVE                             R7 R1
       22 CALL                             R3 4 1
       23 GETUPVAL                         R4 4
       24 CALL                             R4 0 1
       25 JUMPIFNOT                        R4 ; [+10]
       26 JUMPIFNOT                        R3 ; [+9]
       27 GETUPVAL                         R4 5
       28 GETTABLEKS                       R4 R4 K7 ["markDirtyFromChild"]
       30 GETUPVAL                         R5 3
       31 MOVE                             R7 R0
       32 NAMECALL                         R5 R5 K8 ["idToInstance"]
       34 CALL                             R5 2 -1
       35 CALL                             R4 -1 0
       36 JUMPIFNOT                        R2 ; [+7]
       37 GETUPVAL                         R4 1
       38 MOVE                             R6 R2
       39 GETIMPORT                        R7 K12 [Enum.FinishRecordingOperation.Commit]
       41 NAMECALL                         R4 R4 K13 ["FinishRecording"]
       43 CALL                             R4 3 0
       44 RETURN                           R3 1

PROTO_40:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKNIL                  R1 ; [+6]
        3 GETIMPORT                        R1 K1 [warn]
        5 LOADK                            R2 K2 ["No graph payload map available for breakNodeConnectionsAsync"]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 1
        9 LOADK                            R3 K3 ["NativeGraphContext"]
       10 LOADK                            R4 K4 ["breakNodeConnectionsAsync"]
       11 NAMECALL                         R1 R1 K5 ["TryBeginRecording"]
       13 CALL                             R1 3 1
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K6 ["breakNodeConnections"]
       17 GETUPVAL                         R3 3
       18 GETUPVAL                         R4 0
       19 MOVE                             R5 R0
       20 CALL                             R2 3 0
       21 JUMPIFNOT                        R1 ; [+7]
       22 GETUPVAL                         R2 1
       23 MOVE                             R4 R1
       24 GETIMPORT                        R5 K10 [Enum.FinishRecordingOperation.Commit]
       26 NAMECALL                         R2 R2 K11 ["FinishRecording"]
       28 CALL                             R2 3 0
       29 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R6 0
        1 JUMPIFNOTEQKNIL                  R6 ; [+6]
        3 GETIMPORT                        R6 K1 [warn]
        5 LOADK                            R7 K2 ["No graph payload map available for setNodeConnectionAsync"]
        6 CALL                             R6 1 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R6 1
        9 LOADK                            R8 K3 ["NativeGraphContext"]
       10 LOADK                            R9 K4 ["addNodeConnection"]
       11 NAMECALL                         R6 R6 K5 ["TryBeginRecording"]
       13 CALL                             R6 3 1
       14 GETUPVAL                         R8 2
       15 CALL                             R8 0 1
       16 JUMPIFNOT                        R8 ; [+6]
       17 GETUPVAL                         R7 3
       18 MOVE                             R9 R0
       19 NAMECALL                         R7 R7 K6 ["idToInstance"]
       21 CALL                             R7 2 1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R7
       24 JUMPIFEQKNIL                     R7 ; [+43]
       26 GETUPVAL                         R8 4
       27 GETTABLEKS                       R8 R8 K7 ["isFeatureMatchNode"]
       29 MOVE                             R9 R7
       30 CALL                             R8 1 1
       31 JUMPIFNOT                        R8 ; [+36]
       32 GETUPVAL                         R8 5
       33 GETTABLEKS                       R8 R8 K8 ["setNodeConnection"]
       35 GETUPVAL                         R9 3
       36 GETUPVAL                         R10 0
       37 MOVE                             R11 R0
       38 MOVE                             R12 R1
       39 MOVE                             R13 R2
       40 MOVE                             R14 R3
       41 MOVE                             R15 R4
       42 MOVE                             R16 R5
       43 CALL                             R8 8 1
       44 JUMPIFEQKNIL                     R8 ; [+9]
       46 GETUPVAL                         R9 6
       47 CALL                             R9 0 1
       48 JUMPIFNOT                        R9 ; [+5]
       49 GETUPVAL                         R9 7
       50 GETTABLEKS                       R9 R9 K9 ["markDirtyFromChild"]
       52 MOVE                             R10 R7
       53 CALL                             R9 1 0
       54 JUMPIFNOT                        R6 ; [+12]
       55 GETUPVAL                         R9 1
       56 MOVE                             R11 R6
       57 JUMPIFEQKNIL                     R8 ; [+4]
       59 GETIMPORT                        R12 K13 [Enum.FinishRecordingOperation.Commit]
       61 JUMP                             ; [+2]
       62 GETIMPORT                        R12 K15 [Enum.FinishRecordingOperation.Cancel]
       64 NAMECALL                         R9 R9 K16 ["FinishRecording"]
       66 CALL                             R9 3 0
       67 RETURN                           R0 0
       68 GETUPVAL                         R8 5
       69 GETTABLEKS                       R8 R8 K8 ["setNodeConnection"]
       71 GETUPVAL                         R9 3
       72 GETUPVAL                         R10 0
       73 MOVE                             R11 R0
       74 MOVE                             R12 R1
       75 MOVE                             R13 R2
       76 MOVE                             R14 R3
       77 MOVE                             R15 R4
       78 MOVE                             R16 R5
       79 CALL                             R8 8 2
       80 GETUPVAL                         R10 8
       81 CALL                             R10 0 1
       82 JUMPIF                           R10 ; [+33]
       83 GETUPVAL                         R11 0
       84 GETTABLEKS                       R11 R11 K17 ["lookup"]
       86 GETTABLE                         R10 R11 R2
       87 JUMPIFNOT                        R10 ; [+28]
       88 GETTABLEKS                       R11 R10 K18 ["className"]
       90 JUMPIFEQKS                       R11 K19 ["Parameter"] ; [+25]
       92 JUMPIFNOT                        R8 ; [+23]
       93 JUMPIFNOT                        R9 ; [+22]
       94 GETUPVAL                         R11 9
       95 GETTABLEKS                       R11 R11 K20 ["setNodeOutputInfoInDestroyMapRef"]
       97 GETTABLEKS                       R11 R11 K21 ["current"]
       99 MOVE                             R12 R2
      100 DUPTABLE                         R13 K28 [{"inputNodeId", "inputNodePinId", "outputNodePinId", "wireId", "outputNodeId", "properties"}]
      101 SETTABLEKS                       R0 R13 K22 ["inputNodeId"]
      103 SETTABLEKS                       R9 R13 K23 ["inputNodePinId"]
      105 SETTABLEKS                       R3 R13 K24 ["outputNodePinId"]
      107 SETTABLEKS                       R8 R13 K25 ["wireId"]
      109 SETTABLEKS                       R2 R13 K26 ["outputNodeId"]
      111 NEWTABLE                         R14 0 0
      113 SETTABLEKS                       R14 R13 K27 ["properties"]
      115 CALL                             R11 2 0
      116 GETUPVAL                         R10 6
      117 CALL                             R10 0 1
      118 JUMPIFNOT                        R10 ; [+9]
      119 GETUPVAL                         R10 7
      120 GETTABLEKS                       R10 R10 K9 ["markDirtyFromChild"]
      122 GETUPVAL                         R11 3
      123 MOVE                             R13 R0
      124 NAMECALL                         R11 R11 K6 ["idToInstance"]
      126 CALL                             R11 2 -1
      127 CALL                             R10 -1 0
      128 JUMPIFNOT                        R6 ; [+7]
      129 GETUPVAL                         R10 1
      130 MOVE                             R12 R6
      131 GETIMPORT                        R13 K13 [Enum.FinishRecordingOperation.Commit]
      133 NAMECALL                         R10 R10 K16 ["FinishRecording"]
      135 CALL                             R10 3 0
      136 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFFlagAnimGraphUI_ValueNodeInputProperties"]
        3 CALL                             R1 0 1
        4 JUMPIF                           R1 ; [+20]
        5 GETTABLEKS                       R1 R0 K1 ["parameterClass"]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["EXPRESSION_NODE_CLASSNAME"]
       10 JUMPIFNOTEQ                      R1 R2 ; [+14]
       12 GETTABLEKS                       R1 R0 K3 ["sourcePinInfo"]
       14 GETTABLEKS                       R1 R1 K4 ["sourcePinDynamicIndex"]
       16 JUMPIFNOTEQKNIL                  R1 ; [+7]
       18 GETTABLEKS                       R1 R0 K3 ["sourcePinInfo"]
       20 GETTABLEKS                       R1 R1 K5 ["sourcePinInputId"]
       22 JUMPIFEQKNIL                     R1 ; [+2]
       24 RETURN                           R0 0
       25 GETUPVAL                         R1 2
       26 GETTABLEKS                       R1 R1 K6 ["observeSelectedGraphInstance"]
       28 LOADB                            R2 0
       29 CALL                             R1 1 1
       30 JUMPIFNOTEQKNIL                  R1 ; [+2]
       32 RETURN                           R0 0
       33 GETUPVAL                         R2 3
       34 LOADK                            R4 K7 ["NativeGraphContext"]
       35 LOADK                            R5 K8 ["createParameterAsync"]
       36 NAMECALL                         R2 R2 K9 ["TryBeginRecording"]
       38 CALL                             R2 3 1
       39 GETUPVAL                         R3 4
       40 GETTABLEKS                       R5 R0 K3 ["sourcePinInfo"]
       42 GETTABLEKS                       R5 R5 K10 ["sourcePinNodeId"]
       44 NAMECALL                         R3 R3 K11 ["idToInstance"]
       46 CALL                             R3 2 1
       47 GETUPVAL                         R4 5
       48 CALL                             R4 0 1
       49 JUMPIFNOT                        R4 ; [+7]
       50 LOADB                            R4 0
       51 JUMPIFEQKNIL                     R3 ; [+5]
       53 LOADK                            R6 K12 ["AnimationValueNodeDefinition"]
       54 NAMECALL                         R4 R3 K13 ["IsA"]
       56 CALL                             R4 2 1
       57 JUMPIFEQKNIL                     R3 ; [+7]
       59 JUMPIF                           R4 ; [+21]
       60 LOADK                            R7 K14 ["AnimationNodeDefinition"]
       61 NAMECALL                         R5 R3 K13 ["IsA"]
       63 CALL                             R5 2 1
       64 JUMPIF                           R5 ; [+16]
       65 GETIMPORT                        R5 K16 [warn]
       67 LOADK                            R6 K17 ["Failed to find node definition instance for createParameterAsync"]
       68 CALL                             R5 1 0
       69 GETUPVAL                         R5 5
       70 CALL                             R5 0 1
       71 JUMPIFNOT                        R5 ; [+8]
       72 JUMPIFNOT                        R2 ; [+7]
       73 GETUPVAL                         R5 3
       74 MOVE                             R7 R2
       75 GETIMPORT                        R8 K21 [Enum.FinishRecordingOperation.Cancel]
       77 NAMECALL                         R5 R5 K22 ["FinishRecording"]
       79 CALL                             R5 3 0
       80 RETURN                           R0 0
       81 JUMPIF                           R4 ; [+10]
       82 LOADK                            R7 K14 ["AnimationNodeDefinition"]
       83 NAMECALL                         R5 R3 K13 ["IsA"]
       85 CALL                             R5 2 1
       86 JUMPIF                           R5 ; [+5]
       87 GETIMPORT                        R5 K16 [warn]
       89 LOADK                            R6 K23 ["Instance is not an AnimationNodeDefinition"]
       90 CALL                             R5 1 0
       91 RETURN                           R0 0
       92 JUMPIFNOT                        R4 ; [+35]
       93 GETUPVAL                         R5 6
       94 GETTABLEKS                       R5 R5 K24 ["isFeatureMatchNode"]
       96 MOVE                             R6 R3
       97 CALL                             R5 1 1
       98 JUMPIFNOT                        R5 ; [+29]
       99 GETUPVAL                         R5 6
      100 GETTABLEKS                       R5 R5 K25 ["takesConnection"]
      102 GETTABLEKS                       R6 R0 K3 ["sourcePinInfo"]
      104 GETTABLEKS                       R6 R6 K26 ["sourcePinName"]
      106 CALL                             R5 1 1
      107 JUMPIF                           R5 ; [+20]
      108 GETIMPORT                        R5 K16 [warn]
      110 LOADK                            R6 K27 ["%* is read when the graph compiles, so it takes no parameter"]
      111 GETTABLEKS                       R8 R0 K3 ["sourcePinInfo"]
      113 GETTABLEKS                       R8 R8 K26 ["sourcePinName"]
      115 NAMECALL                         R6 R6 K28 ["format"]
      117 CALL                             R6 2 1
      118 CALL                             R5 1 0
      119 JUMPIFNOT                        R2 ; [+7]
      120 GETUPVAL                         R5 3
      121 MOVE                             R7 R2
      122 GETIMPORT                        R8 K21 [Enum.FinishRecordingOperation.Cancel]
      124 NAMECALL                         R5 R5 K22 ["FinishRecording"]
      126 CALL                             R5 3 0
      127 RETURN                           R0 0
      128 LOADK                            R7 K29 ["AnimationGraphDefinition"]
      129 NAMECALL                         R5 R1 K13 ["IsA"]
      131 CALL                             R5 2 1
      132 JUMPIF                           R5 ; [+16]
      133 GETIMPORT                        R5 K16 [warn]
      135 LOADK                            R6 K30 ["Selected graph instance is not an AnimationGraphDefinition"]
      136 CALL                             R5 1 0
      137 GETUPVAL                         R5 5
      138 CALL                             R5 0 1
      139 JUMPIFNOT                        R5 ; [+8]
      140 JUMPIFNOT                        R2 ; [+7]
      141 GETUPVAL                         R5 3
      142 MOVE                             R7 R2
      143 GETIMPORT                        R8 K21 [Enum.FinishRecordingOperation.Cancel]
      145 NAMECALL                         R5 R5 K22 ["FinishRecording"]
      147 CALL                             R5 3 0
      148 RETURN                           R0 0
      149 JUMPIFNOT                        R4 ; [+18]
      150 GETUPVAL                         R6 7
      151 JUMPIFEQKNIL                     R6 ; [+16]
      153 GETUPVAL                         R5 6
      154 GETTABLEKS                       R5 R5 K31 ["inputPinType"]
      156 GETUPVAL                         R6 7
      157 MOVE                             R7 R3
      158 GETTABLEKS                       R8 R0 K3 ["sourcePinInfo"]
      160 GETTABLEKS                       R8 R8 K10 ["sourcePinNodeId"]
      162 GETTABLEKS                       R9 R0 K3 ["sourcePinInfo"]
      164 GETTABLEKS                       R9 R9 K26 ["sourcePinName"]
      166 CALL                             R5 4 1
      167 JUMP                             ; [+1]
      168 LOADNIL                          R5
      169 JUMPIF                           R5 ; [+12]
      170 GETUPVAL                         R5 8
      171 GETTABLEKS                       R5 R5 K32 ["getParameterType"]
      173 GETTABLEKS                       R6 R3 K33 ["NodeType"]
      175 GETTABLEKS                       R7 R0 K3 ["sourcePinInfo"]
      177 GETTABLEKS                       R7 R7 K26 ["sourcePinName"]
      179 CALL                             R5 2 1
      180 JUMPIF                           R5 ; [+1]
      181 LOADK                            R5 K34 ["unknown"]
      182 LOADNIL                          R6
      183 GETTABLEKS                       R7 R0 K35 ["parameterName"]
      185 GETUPVAL                         R8 9
      186 CALL                             R8 0 1
      187 JUMPIFNOT                        R8 ; [+9]
      188 GETTABLEKS                       R9 R0 K1 ["parameterClass"]
      190 GETUPVAL                         R10 1
      191 GETTABLEKS                       R10 R10 K2 ["EXPRESSION_NODE_CLASSNAME"]
      193 JUMPIFEQ                         R9 R10 ; [+2]
      195 LOADB                            R8 0 +1
      196 LOADB                            R8 1
      197 JUMPIFNOT                        R7 ; [+1]
      198 JUMPIFNOT                        R8 ; [+24]
      199 GETUPVAL                         R9 10
      200 DUPTABLE                         R10 K40 [{["parameterType"], ["pinPosition"], ["initializeWithValue"], ["parameterName"] = "", ["parameterClass"]}]
      201 SETTABLEKS                       R5 R10 K36 ["parameterType"]
      203 GETTABLEKS                       R11 R0 K37 ["pinPosition"]
      205 SETTABLEKS                       R11 R10 K37 ["pinPosition"]
      207 GETTABLEKS                       R11 R0 K41 ["existingValue"]
      209 SETTABLEKS                       R11 R10 K38 ["initializeWithValue"]
      211 GETUPVAL                         R12 9
      212 CALL                             R12 0 1
      213 JUMPIFNOT                        R12 ; [+3]
      214 GETTABLEKS                       R11 R0 K1 ["parameterClass"]
      216 JUMP                             ; [+1]
      217 LOADNIL                          R11
      218 SETTABLEKS                       R11 R10 K1 ["parameterClass"]
      220 CALL                             R9 1 1
      221 MOVE                             R6 R9
      222 JUMP                             ; [+57]
      223 GETUPVAL                         R9 11
      224 DUPTABLE                         R10 K42 [{"parameterType", "parameterName", "pinPosition", "initializeWithValue"}]
      225 SETTABLEKS                       R5 R10 K36 ["parameterType"]
      227 SETTABLEKS                       R7 R10 K35 ["parameterName"]
      229 GETTABLEKS                       R11 R0 K37 ["pinPosition"]
      231 SETTABLEKS                       R11 R10 K37 ["pinPosition"]
      233 GETTABLEKS                       R11 R0 K41 ["existingValue"]
      235 SETTABLEKS                       R11 R10 K38 ["initializeWithValue"]
      237 CALL                             R9 1 1
      238 MOVE                             R6 R9
      239 GETUPVAL                         R9 9
      240 CALL                             R9 0 1
      241 JUMPIFNOT                        R9 ; [+23]
      242 GETTABLEKS                       R9 R0 K1 ["parameterClass"]
      244 GETUPVAL                         R10 1
      245 GETTABLEKS                       R10 R10 K2 ["EXPRESSION_NODE_CLASSNAME"]
      247 JUMPIFEQ                         R9 R10 ; [+32]
      249 GETTABLEKS                       R9 R0 K41 ["existingValue"]
      251 JUMPIFNOT                        R9 ; [+28]
      252 MOVE                             R11 R7
      253 NAMECALL                         R9 R1 K43 ["GetAttribute"]
      255 CALL                             R9 2 1
      256 JUMPIFNOTEQKNIL                  R9 ; [+23]
      258 MOVE                             R11 R7
      259 GETTABLEKS                       R12 R0 K41 ["existingValue"]
      261 NAMECALL                         R9 R1 K44 ["SetAttribute"]
      263 CALL                             R9 3 0
      264 JUMP                             ; [+15]
      265 GETTABLEKS                       R9 R0 K41 ["existingValue"]
      267 JUMPIFNOT                        R9 ; [+12]
      268 MOVE                             R11 R7
      269 NAMECALL                         R9 R1 K43 ["GetAttribute"]
      271 CALL                             R9 2 1
      272 JUMPIFNOTEQKNIL                  R9 ; [+7]
      274 MOVE                             R11 R7
      275 GETTABLEKS                       R12 R0 K41 ["existingValue"]
      277 NAMECALL                         R9 R1 K44 ["SetAttribute"]
      279 CALL                             R9 3 0
      280 JUMPIFNOT                        R6 ; [+35]
      281 GETTABLEKS                       R9 R0 K3 ["sourcePinInfo"]
      283 GETTABLEKS                       R9 R9 K10 ["sourcePinNodeId"]
      285 GETTABLEKS                       R10 R0 K3 ["sourcePinInfo"]
      287 GETTABLEKS                       R10 R10 K26 ["sourcePinName"]
      289 GETUPVAL                         R11 4
      290 MOVE                             R13 R6
      291 NAMECALL                         R11 R11 K11 ["idToInstance"]
      293 CALL                             R11 2 1
      294 JUMPIFNOT                        R11 ; [+21]
      295 GETUPVAL                         R12 8
      296 GETTABLEKS                       R12 R12 K45 ["setNodePosition"]
      298 MOVE                             R13 R11
      299 GETUPVAL                         R14 8
      300 GETTABLEKS                       R14 R14 K46 ["predictOutputPosition"]
      302 GETTABLEKS                       R15 R0 K37 ["pinPosition"]
      304 CALL                             R14 1 -1
      305 CALL                             R12 -1 0
      306 GETUPVAL                         R12 12
      307 MOVE                             R13 R9
      308 MOVE                             R14 R10
      309 MOVE                             R15 R6
      310 LOADK                            R16 K47 ["Output"]
      311 GETTABLEKS                       R17 R0 K3 ["sourcePinInfo"]
      313 GETTABLEKS                       R17 R17 K4 ["sourcePinDynamicIndex"]
      315 CALL                             R12 5 0
      316 GETUPVAL                         R9 13
      317 CALL                             R9 0 1
      318 JUMPIFNOT                        R9 ; [+5]
      319 GETUPVAL                         R9 14
      320 GETTABLEKS                       R9 R9 K48 ["markDirty"]
      322 MOVE                             R10 R1
      323 CALL                             R9 1 0
      324 JUMPIFNOT                        R2 ; [+7]
      325 GETUPVAL                         R9 3
      326 MOVE                             R11 R2
      327 GETIMPORT                        R12 K50 [Enum.FinishRecordingOperation.Commit]
      329 NAMECALL                         R9 R9 K22 ["FinishRecording"]
      331 CALL                             R9 3 0
      332 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADK                            R4 K0 ["NativeGraphContext"]
        3 MOVE                             R5 R0
        4 NAMECALL                         R2 R2 K1 ["TryBeginRecording"]
        6 CALL                             R2 3 1
        7 SETTABLEKS                       R2 R1 K2 ["current"]
        9 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+9]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["current"]
        8 GETIMPORT                        R3 K4 [Enum.FinishRecordingOperation.Commit]
       10 NAMECALL                         R0 R0 K5 ["FinishRecording"]
       12 CALL                             R0 3 0
       13 GETUPVAL                         R0 0
       14 LOADNIL                          R1
       15 SETTABLEKS                       R1 R0 K0 ["current"]
       17 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+9]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["current"]
        8 GETIMPORT                        R3 K4 [Enum.FinishRecordingOperation.Cancel]
       10 NAMECALL                         R0 R0 K5 ["FinishRecording"]
       12 CALL                             R0 3 0
       13 RETURN                           R0 0

PROTO_46:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 RETURN                           R0 1

PROTO_47:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["SetAttribute"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R4 0
        1 LOADK                            R6 K0 ["NativeGraphContext"]
        2 LOADK                            R7 K1 ["setNodePropertyAsync"]
        3 NAMECALL                         R4 R4 K2 ["TryBeginRecording"]
        5 CALL                             R4 3 1
        6 GETUPVAL                         R5 1
        7 MOVE                             R7 R0
        8 NAMECALL                         R5 R5 K3 ["idToInstance"]
       10 CALL                             R5 2 1
       11 GETUPVAL                         R6 2
       12 CALL                             R6 0 1
       13 JUMPIFNOT                        R6 ; [+54]
       14 JUMPIFNOT                        R5 ; [+53]
       15 GETUPVAL                         R6 3
       16 GETTABLEKS                       R6 R6 K4 ["isFeatureMatchNode"]
       18 MOVE                             R7 R5
       19 CALL                             R6 1 1
       20 JUMPIFNOT                        R6 ; [+47]
       21 NEWCLOSURE                       R7 P0
       22 CAPTURE                          VAL R5
       23 CAPTURE                          VAL R1
       24 CAPTURE                          VAL R2
       25 FASTPCALL                        pcall 1 ; [+2]
       26 GETIMPORT                        R6 K6 [pcall]
       28 CALL                             R6 1 2
       29 JUMPIF                           R6 ; [+12]
       30 GETIMPORT                        R8 K8 [warn]
       32 LOADK                            R9 K9 ["Cannot set %* on %*: %*"]
       33 MOVE                             R11 R1
       34 GETTABLEKS                       R12 R5 K10 ["Name"]
       36 MOVE                             R13 R7
       37 NAMECALL                         R9 R9 K11 ["format"]
       39 CALL                             R9 4 1
       40 CALL                             R8 1 0
       41 JUMP                             ; [+8]
       42 GETUPVAL                         R8 4
       43 CALL                             R8 0 1
       44 JUMPIFNOT                        R8 ; [+5]
       45 GETUPVAL                         R8 5
       46 GETTABLEKS                       R8 R8 K12 ["markDirtyFromChild"]
       48 MOVE                             R9 R5
       49 CALL                             R8 1 0
       50 JUMPIFNOT                        R4 ; [+16]
       51 GETUPVAL                         R8 0
       52 MOVE                             R10 R4
       53 JUMPIF                           R6 ; [+3]
       54 GETIMPORT                        R11 K16 [Enum.FinishRecordingOperation.Cancel]
       56 JUMP                             ; [+7]
       57 JUMPIFNOTEQKS                    R3 K17 ["Drag"] ; [+4]
       59 GETIMPORT                        R11 K19 [Enum.FinishRecordingOperation.Append]
       61 JUMP                             ; [+2]
       62 GETIMPORT                        R11 K21 [Enum.FinishRecordingOperation.Commit]
       64 NAMECALL                         R8 R8 K22 ["FinishRecording"]
       66 CALL                             R8 3 0
       67 RETURN                           R0 0
       68 JUMPIFNOT                        R5 ; [+71]
       69 LOADK                            R8 K23 ["AnimationNodeDefinition"]
       70 NAMECALL                         R6 R5 K24 ["IsA"]
       72 CALL                             R6 2 1
       73 JUMPIFNOT                        R6 ; [+66]
       74 GETUPVAL                         R6 6
       75 GETTABLEKS                       R8 R5 K25 ["NodeType"]
       77 NAMECALL                         R6 R6 K26 ["GetAnimationNodeDefinition"]
       79 CALL                             R6 2 1
       80 LOADB                            R7 0
       81 GETTABLEKS                       R8 R6 K27 ["Properties"]
       83 LOADNIL                          R9
       84 LOADNIL                          R10
       85 FORGPREP                         R8
       86 GETTABLEKS                       R13 R12 K10 ["Name"]
       88 JUMPIFNOTEQ                      R13 R1 ; [+42]
       90 GETTABLEKS                       R13 R12 K28 ["Type"]
       92 JUMPIFNOTEQKS                    R13 K29 ["Mask"] ; [+40]
       94 LOADK                            R15 K29 ["Mask"]
       95 NAMECALL                         R13 R5 K30 ["FindFirstChild"]
       97 CALL                             R13 2 1
       98 JUMPIFEQKNIL                     R13 ; [+14]
      100 LOADK                            R16 K31 ["ObjectValue"]
      101 NAMECALL                         R14 R13 K24 ["IsA"]
      103 CALL                             R14 2 1
      104 JUMPIFNOT                        R14 ; [+8]
      105 GETUPVAL                         R14 1
      106 MOVE                             R16 R2
      107 NAMECALL                         R14 R14 K3 ["idToInstance"]
      109 CALL                             R14 2 1
      110 SETTABLEKS                       R14 R13 K32 ["Value"]
      112 JUMP                             ; [+16]
      113 GETIMPORT                        R14 K35 [Instance.new]
      115 LOADK                            R15 K31 ["ObjectValue"]
      116 CALL                             R14 1 1
      117 LOADK                            R15 K29 ["Mask"]
      118 SETTABLEKS                       R15 R14 K10 ["Name"]
      120 GETUPVAL                         R15 1
      121 MOVE                             R17 R2
      122 NAMECALL                         R15 R15 K3 ["idToInstance"]
      124 CALL                             R15 2 1
      125 SETTABLEKS                       R15 R14 K32 ["Value"]
      127 SETTABLEKS                       R5 R14 K36 ["Parent"]
      129 LOADB                            R7 1
      130 JUMP                             ; [+2]
      131 FORGLOOP                         R8 2 ; [-46]
      133 JUMPIF                           R7 ; [+11]
      134 MOVE                             R10 R1
      135 MOVE                             R11 R2
      136 NAMECALL                         R8 R5 K37 ["SetAttribute"]
      138 CALL                             R8 3 0
      139 JUMP                             ; [+5]
      140 GETIMPORT                        R6 K8 [warn]
      142 LOADK                            R7 K38 ["Node instance not found for nodeId:"]
      143 MOVE                             R8 R0
      144 CALL                             R6 2 0
      145 GETUPVAL                         R6 4
      146 CALL                             R6 0 1
      147 JUMPIFNOT                        R6 ; [+5]
      148 GETUPVAL                         R6 5
      149 GETTABLEKS                       R6 R6 K12 ["markDirtyFromChild"]
      151 MOVE                             R7 R5
      152 CALL                             R6 1 0
      153 JUMPIFNOT                        R4 ; [+12]
      154 GETUPVAL                         R6 0
      155 MOVE                             R8 R4
      156 JUMPIFNOTEQKS                    R3 K17 ["Drag"] ; [+4]
      158 GETIMPORT                        R9 K19 [Enum.FinishRecordingOperation.Append]
      160 JUMP                             ; [+2]
      161 GETIMPORT                        R9 K21 [Enum.FinishRecordingOperation.Commit]
      163 NAMECALL                         R6 R6 K22 ["FinishRecording"]
      165 CALL                             R6 3 0
      166 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R3 0
        1 LOADK                            R5 K0 ["NativeGraphContext"]
        2 MOVE                             R6 R2
        3 NAMECALL                         R3 R3 K1 ["TryBeginRecording"]
        5 CALL                             R3 3 1
        6 MOVE                             R4 R1
        7 LOADNIL                          R5
        8 LOADNIL                          R6
        9 FORGPREP                         R4
       10 GETUPVAL                         R9 1
       11 MOVE                             R10 R0
       12 MOVE                             R11 R7
       13 MOVE                             R12 R8
       14 CALL                             R9 3 0
       15 FORGLOOP                         R4 2 ; [-6]
       17 JUMPIFNOT                        R3 ; [+7]
       18 GETUPVAL                         R4 0
       19 MOVE                             R6 R3
       20 GETIMPORT                        R7 K5 [Enum.FinishRecordingOperation.Commit]
       22 NAMECALL                         R4 R4 K6 ["FinishRecording"]
       24 CALL                             R4 3 0
       25 RETURN                           R0 0

PROTO_50:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["idToInstance"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["byNodeId"]
        8 GETTABLE                         R2 R3 R0
        9 JUMPIFEQKNIL                     R1 ; [+3]
       11 JUMPIFNOTEQKNIL                  R2 ; [+3]
       13 LOADB                            R3 0
       14 RETURN                           R3 1
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K2 ["names"]
       18 LOADNIL                          R4
       19 LOADNIL                          R5
       20 FORGPREP                         R3
       21 MOVE                             R10 R7
       22 NAMECALL                         R8 R1 K3 ["GetAttribute"]
       24 CALL                             R8 2 1
       25 GETTABLE                         R9 R2 R7
       26 JUMPIFEQ                         R8 R9 ; [+3]
       28 LOADB                            R8 0
       29 RETURN                           R8 1
       30 FORGLOOP                         R3 2 ; [-10]
       32 LOADB                            R3 1
       33 RETURN                           R3 1

PROTO_51:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R2
        3 NEWTABLE                         R4 0 0
        5 MOVE                             R5 R0
        6 LOADNIL                          R6
        7 LOADNIL                          R7
        8 FORGPREP                         R5
        9 MOVE                             R10 R3
       10 MOVE                             R11 R8
       11 CALL                             R10 1 1
       12 JUMPIFNOT                        R10 ; [+1]
       13 SETTABLE                         R9 R4 R8
       14 FORGLOOP                         R5 2 ; [-6]
       16 GETIMPORT                        R5 K1 [next]
       18 MOVE                             R6 R4
       19 CALL                             R5 1 1
       20 JUMPIFNOTEQKNIL                  R5 ; [+2]
       22 RETURN                           R0 0
       23 GETUPVAL                         R5 1
       24 LOADK                            R7 K2 ["NativeGraphContext"]
       25 MOVE                             R8 R1
       26 NAMECALL                         R5 R5 K3 ["TryBeginRecording"]
       28 CALL                             R5 3 1
       29 JUMPIFNOTEQKNIL                  R5 ; [+7]
       31 GETUPVAL                         R6 1
       32 NAMECALL                         R6 R6 K4 ["IsRecordingInProgress"]
       34 CALL                             R6 1 1
       35 JUMPIFNOT                        R6 ; [+1]
       36 RETURN                           R0 0
       37 MOVE                             R6 R4
       38 LOADNIL                          R7
       39 LOADNIL                          R8
       40 FORGPREP                         R6
       41 MOVE                             R11 R10
       42 LOADNIL                          R12
       43 LOADNIL                          R13
       44 FORGPREP                         R11
       45 GETUPVAL                         R16 2
       46 MOVE                             R17 R9
       47 MOVE                             R18 R14
       48 MOVE                             R19 R15
       49 CALL                             R16 3 0
       50 FORGLOOP                         R11 2 ; [-6]
       52 FORGLOOP                         R6 2 ; [-12]
       54 JUMPIFNOT                        R5 ; [+7]
       55 GETUPVAL                         R6 1
       56 MOVE                             R8 R5
       57 GETIMPORT                        R9 K8 [Enum.FinishRecordingOperation.Commit]
       59 NAMECALL                         R6 R6 K9 ["FinishRecording"]
       61 CALL                             R6 3 0
       62 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 1
        5 JUMPIFNOTEQKNIL                  R0 ; [+4]
        7 NEWTABLE                         R1 0 0
        9 RETURN                           R1 1
       10 NEWTABLE                         R1 0 0
       12 NAMECALL                         R2 R0 K1 ["GetDescendants"]
       14 CALL                             R2 1 3
       15 FORGPREP                         R2
       16 LOADK                            R9 K2 ["AnimationNodeDefinition"]
       17 NAMECALL                         R7 R6 K3 ["IsA"]
       19 CALL                             R7 2 1
       20 JUMPIFNOT                        R7 ; [+25]
       21 GETTABLEKS                       R7 R6 K4 ["NodeType"]
       23 GETIMPORT                        R8 K8 [Enum.AnimationNodeType.ClipNode]
       25 JUMPIFNOTEQ                      R7 R8 ; [+20]
       27 DUPTABLE                         R9 K11 [{"nodeId", "attributes"}]
       28 GETUPVAL                         R10 1
       29 MOVE                             R12 R6
       30 NAMECALL                         R10 R10 K12 ["instanceToId"]
       32 CALL                             R10 2 1
       33 SETTABLEKS                       R10 R9 K9 ["nodeId"]
       35 NAMECALL                         R10 R6 K13 ["GetAttributes"]
       37 CALL                             R10 1 1
       38 SETTABLEKS                       R10 R9 K10 ["attributes"]
       40 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       42 MOVE                             R8 R1
       43 GETIMPORT                        R7 K16 [table.insert]
       45 CALL                             R7 2 0
       46 FORGLOOP                         R2 2 ; [-31]
       48 RETURN                           R1 1

PROTO_53:
        0 GETUPVAL                         R3 0
        1 LOADK                            R5 K0 ["NativeGraphContext"]
        2 LOADK                            R6 K1 ["setInputPinNodePropertyAsync"]
        3 NAMECALL                         R3 R3 K2 ["TryBeginRecording"]
        5 CALL                             R3 3 1
        6 LOADB                            R4 0
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R7 R0 K3 ["inputNodeId"]
       10 NAMECALL                         R5 R5 K4 ["idToInstance"]
       12 CALL                             R5 2 1
       13 JUMPIFNOT                        R5 ; [+30]
       14 LOADK                            R8 K5 ["AnimationNodeDefinition"]
       15 NAMECALL                         R6 R5 K6 ["IsA"]
       17 CALL                             R6 2 1
       18 JUMPIFNOT                        R6 ; [+25]
       19 GETTABLEKS                       R8 R0 K7 ["inputNodePinId"]
       21 NAMECALL                         R6 R5 K8 ["FindFirstChild"]
       23 CALL                             R6 2 1
       24 JUMPIFNOT                        R6 ; [+12]
       25 LOADK                            R9 K9 ["ObjectValue"]
       26 NAMECALL                         R7 R6 K6 ["IsA"]
       28 CALL                             R7 2 1
       29 JUMPIFNOT                        R7 ; [+7]
       30 MOVE                             R9 R1
       31 MOVE                             R10 R2
       32 NAMECALL                         R7 R6 K10 ["SetAttribute"]
       34 CALL                             R7 3 0
       35 LOADB                            R4 1
       36 JUMP                             ; [+13]
       37 GETIMPORT                        R7 K12 [warn]
       39 LOADK                            R8 K13 ["Output pin not found or not an ObjectValue:"]
       40 GETTABLEKS                       R9 R0 K7 ["inputNodePinId"]
       42 CALL                             R7 2 0
       43 JUMP                             ; [+6]
       44 GETIMPORT                        R6 K12 [warn]
       46 LOADK                            R7 K14 ["Node instance not found for nodeId:"]
       47 GETTABLEKS                       R8 R0 K15 ["outputNodeId"]
       49 CALL                             R6 2 0
       50 GETUPVAL                         R6 2
       51 CALL                             R6 0 1
       52 JUMPIFNOT                        R6 ; [+5]
       53 GETUPVAL                         R6 3
       54 GETTABLEKS                       R6 R6 K16 ["markDirtyFromChild"]
       56 MOVE                             R7 R5
       57 CALL                             R6 1 0
       58 JUMPIFNOT                        R3 ; [+7]
       59 GETUPVAL                         R6 0
       60 MOVE                             R8 R3
       61 GETIMPORT                        R9 K20 [Enum.FinishRecordingOperation.Commit]
       63 NAMECALL                         R6 R6 K21 ["FinishRecording"]
       65 CALL                             R6 3 0
       66 GETUPVAL                         R7 4
       67 CALL                             R7 0 1
       68 JUMPIFNOT                        R7 ; [+2]
       69 MOVE                             R6 R4
       70 RETURN                           R6 1
       71 LOADNIL                          R6
       72 RETURN                           R6 1

PROTO_54:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["NativeGraphContext"]
        2 LOADK                            R5 K1 ["setInputPinNodePropertiesAsync"]
        3 NAMECALL                         R2 R2 K2 ["TryBeginRecording"]
        5 CALL                             R2 3 1
        6 LOADB                            R3 0
        7 MOVE                             R4 R1
        8 LOADNIL                          R5
        9 LOADNIL                          R6
       10 FORGPREP                         R4
       11 GETUPVAL                         R9 1
       12 MOVE                             R10 R0
       13 GETTABLEKS                       R11 R8 K3 ["propertyName"]
       15 GETTABLEKS                       R12 R8 K4 ["value"]
       17 CALL                             R9 3 1
       18 JUMPIFNOT                        R9 ; [+1]
       19 LOADB                            R3 1
       20 FORGLOOP                         R4 2 ; [-10]
       22 JUMPIFNOT                        R2 ; [+11]
       23 GETUPVAL                         R4 0
       24 MOVE                             R6 R2
       25 JUMPIFNOT                        R3 ; [+3]
       26 GETIMPORT                        R7 K8 [Enum.FinishRecordingOperation.Commit]
       28 JUMP                             ; [+2]
       29 GETIMPORT                        R7 K10 [Enum.FinishRecordingOperation.Cancel]
       31 NAMECALL                         R4 R4 K11 ["FinishRecording"]
       33 CALL                             R4 3 0
       34 RETURN                           R0 0

PROTO_55:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["Name"]
        4 RETURN                           R0 0

PROTO_56:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+20]
        3 GETIMPORT                        R1 K1 [warn]
        5 GETUPVAL                         R2 1
        6 LOADK                            R4 K2 ["Common"]
        7 LOADK                            R5 K3 ["AnimationEditor"]
        8 LOADK                            R6 K4 ["Output"]
        9 LOADK                            R7 K5 ["RenameFailed"]
       10 DUPTABLE                         R8 K7 [{"problem"}]
       11 FASTCALL1                        TOSTRING R0 ; [+3]
       12 MOVE                             R10 R0
       13 GETIMPORT                        R9 K9 [tostring]
       15 CALL                             R9 1 1
       16 SETTABLEKS                       R9 R8 K6 ["problem"]
       18 NAMECALL                         R2 R2 K10 ["getExternalText"]
       20 CALL                             R2 6 -1
       21 CALL                             R1 -1 0
       22 RETURN                           R0 0
       23 GETIMPORT                        R1 K1 [warn]
       25 LOADK                            R2 K11 ["Couldn't rename instance: %*"]
       26 MOVE                             R4 R0
       27 NAMECALL                         R2 R2 K12 ["format"]
       29 CALL                             R2 2 1
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_57:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["NativeGraphContext"]
        2 LOADK                            R5 K1 ["renameNodeAsync"]
        3 NAMECALL                         R2 R2 K2 ["TryBeginRecording"]
        5 CALL                             R2 3 1
        6 GETUPVAL                         R3 1
        7 MOVE                             R5 R0
        8 NAMECALL                         R3 R3 K3 ["idToInstance"]
       10 CALL                             R3 2 1
       11 JUMPIFNOT                        R3 ; [+63]
       12 LOADK                            R8 K4 ["%s"]
       13 LOADK                            R9 K5 [""]
       14 NAMECALL                         R6 R1 K6 ["gsub"]
       16 CALL                             R6 3 1
       17 LENGTH                           R5 R6
       18 JUMPIFEQKN                       R5 K7 [0] ; [+2]
       20 LOADB                            R4 0 +1
       21 LOADB                            R4 1
       22 GETUPVAL                         R5 2
       23 CALL                             R5 0 1
       24 JUMPIFNOT                        R5 ; [+6]
       25 GETUPVAL                         R5 3
       26 GETTABLEKS                       R5 R5 K8 ["isValueNode"]
       28 MOVE                             R6 R3
       29 CALL                             R5 1 1
       30 JUMPIF                           R5 ; [+10]
       31 GETUPVAL                         R5 3
       32 GETTABLEKS                       R5 R5 K9 ["setDisplayName"]
       34 MOVE                             R6 R3
       35 JUMPIFNOT                        R4 ; [+2]
       36 LOADNIL                          R7
       37 JUMP                             ; [+1]
       38 MOVE                             R7 R1
       39 CALL                             R5 2 0
       40 JUMP                             ; [+23]
       41 JUMPIF                           R4 ; [+22]
       42 GETTABLEKS                       R5 R3 K10 ["Parent"]
       44 JUMPIFNOT                        R5 ; [+6]
       45 GETTABLEKS                       R5 R3 K10 ["Parent"]
       47 MOVE                             R7 R1
       48 NAMECALL                         R5 R5 K11 ["FindFirstChild"]
       50 CALL                             R5 2 1
       51 JUMPIFEQKNIL                     R5 ; [+12]
       53 JUMPIFEQ                         R5 R3 ; [+10]
       55 JUMPIFNOT                        R2 ; [+7]
       56 GETUPVAL                         R6 0
       57 MOVE                             R8 R2
       58 GETIMPORT                        R9 K15 [Enum.FinishRecordingOperation.Cancel]
       60 NAMECALL                         R6 R6 K16 ["FinishRecording"]
       62 CALL                             R6 3 0
       63 RETURN                           R0 0
       64 JUMPIF                           R4 ; [+10]
       65 NEWCLOSURE                       R6 P0
       66 CAPTURE                          VAL R3
       67 CAPTURE                          VAL R1
       68 NEWCLOSURE                       R7 P1
       69 CAPTURE                          UPVAL U4
       70 CAPTURE                          UPVAL U5
       71 FASTPCALL                        xpcall 2 ; [+2]
       72 GETIMPORT                        R5 K18 [xpcall]
       74 CALL                             R5 2 0
       75 GETUPVAL                         R4 6
       76 CALL                             R4 0 1
       77 JUMPIF                           R4 ; [+38]
       78 GETUPVAL                         R4 7
       79 GETTABLEKS                       R4 R4 K19 ["observe"]
       81 MOVE                             R5 R0
       82 CALL                             R4 1 1
       83 LOADB                            R5 0
       84 CALL                             R4 1 1
       85 JUMPIFNOT                        R4 ; [+30]
       86 GETUPVAL                         R5 8
       87 JUMPIFNOT                        R5 ; [+28]
       88 GETTABLEKS                       R5 R4 K20 ["outputPinToConnectionMap"]
       90 LOADNIL                          R6
       91 LOADNIL                          R7
       92 FORGPREP                         R5
       93 JUMPIFEQKNIL                     R9 ; [+20]
       95 GETUPVAL                         R10 3
       96 GETTABLEKS                       R10 R10 K21 ["hasDynamicInputPins"]
       98 GETUPVAL                         R11 8
       99 GETTABLEKS                       R12 R9 K22 ["inputNodeId"]
      101 CALL                             R10 2 1
      102 JUMPIFNOT                        R10 ; [+11]
      103 GETUPVAL                         R10 3
      104 GETTABLEKS                       R10 R10 K23 ["renameDynamicInputPin"]
      106 GETUPVAL                         R11 1
      107 GETUPVAL                         R12 8
      108 GETTABLEKS                       R13 R9 K22 ["inputNodeId"]
      110 GETTABLEKS                       R14 R9 K24 ["inputNodePinId"]
      112 MOVE                             R15 R1
      113 CALL                             R10 5 0
      114 FORGLOOP                         R5 2 ; [-22]
      116 GETUPVAL                         R4 9
      117 CALL                             R4 0 1
      118 JUMPIFNOT                        R4 ; [+5]
      119 GETUPVAL                         R4 10
      120 GETTABLEKS                       R4 R4 K25 ["markDirtyFromChild"]
      122 MOVE                             R5 R3
      123 CALL                             R4 1 0
      124 JUMPIFNOT                        R2 ; [+7]
      125 GETUPVAL                         R4 0
      126 MOVE                             R6 R2
      127 GETIMPORT                        R7 K27 [Enum.FinishRecordingOperation.Commit]
      129 NAMECALL                         R4 R4 K16 ["FinishRecording"]
      131 CALL                             R4 3 0
      132 RETURN                           R0 0

PROTO_58:
        0 GETUPVAL                         R3 0
        1 LOADK                            R5 K0 ["NativeGraphContext"]
        2 LOADK                            R6 K1 ["reorderPinsAsync"]
        3 NAMECALL                         R3 R3 K2 ["TryBeginRecording"]
        5 CALL                             R3 3 1
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K3 ["reorderPins"]
        9 GETUPVAL                         R5 2
       10 MOVE                             R6 R0
       11 MOVE                             R7 R1
       12 MOVE                             R8 R2
       13 CALL                             R4 4 0
       14 GETUPVAL                         R4 3
       15 CALL                             R4 0 1
       16 JUMPIFNOT                        R4 ; [+9]
       17 GETUPVAL                         R4 4
       18 GETTABLEKS                       R4 R4 K4 ["markDirtyFromChild"]
       20 GETUPVAL                         R5 2
       21 MOVE                             R7 R0
       22 NAMECALL                         R5 R5 K5 ["idToInstance"]
       24 CALL                             R5 2 -1
       25 CALL                             R4 -1 0
       26 JUMPIFNOT                        R3 ; [+7]
       27 GETUPVAL                         R4 0
       28 MOVE                             R6 R3
       29 GETIMPORT                        R7 K9 [Enum.FinishRecordingOperation.Commit]
       31 NAMECALL                         R4 R4 K10 ["FinishRecording"]
       33 CALL                             R4 3 0
       34 RETURN                           R0 0

PROTO_59:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R3 0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+2]
        6 GETUPVAL                         R3 1
        7 JUMPIF                           R3 ; [+1]
        8 RETURN                           R0 0
        9 JUMPIFNOT                        R1 ; [+6]
       10 GETUPVAL                         R3 2
       11 MOVE                             R5 R1
       12 NAMECALL                         R3 R3 K1 ["idToInstance"]
       14 CALL                             R3 2 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R3
       17 JUMPIFEQKNIL                     R1 ; [+3]
       19 JUMPIF                           R3 ; [+1]
       20 RETURN                           R0 0
       21 GETUPVAL                         R4 3
       22 CALL                             R4 0 1
       23 JUMPIFNOT                        R4 ; [+80]
       24 JUMPIFNOT                        R3 ; [+6]
       25 NEWTABLE                         R4 0 1
       27 MOVE                             R5 R3
       28 SETLIST                          R4 R5 1 [1]
       30 JUMP                             ; [+6]
       31 GETUPVAL                         R4 4
       32 GETTABLEKS                       R4 R4 K2 ["getAllParameterInstancesFromName"]
       34 MOVE                             R5 R2
       35 MOVE                             R6 R0
       36 CALL                             R4 2 1
       37 GETUPVAL                         R5 5
       38 LOADK                            R7 K3 ["NativeGraphContext"]
       39 LOADK                            R8 K4 ["removeParameterAsync"]
       40 NAMECALL                         R5 R5 K5 ["TryBeginRecording"]
       42 CALL                             R5 3 1
       43 MOVE                             R6 R4
       44 LOADNIL                          R7
       45 LOADNIL                          R8
       46 FORGPREP                         R6
       47 GETUPVAL                         R11 4
       48 GETTABLEKS                       R11 R11 K6 ["clearParameterNodeBindings"]
       50 MOVE                             R12 R10
       51 CALL                             R11 1 0
       52 MOVE                             R13 R2
       53 NAMECALL                         R11 R10 K7 ["IsDescendantOf"]
       55 CALL                             R11 2 1
       56 JUMPIFNOT                        R11 ; [+3]
       57 LOADNIL                          R11
       58 SETTABLEKS                       R11 R10 K8 ["Parent"]
       60 FORGLOOP                         R6 2 ; [-14]
       62 GETUPVAL                         R6 4
       63 GETTABLEKS                       R6 R6 K9 ["getParameterDefinitionInstance"]
       65 MOVE                             R7 R2
       66 MOVE                             R8 R0
       67 CALL                             R6 2 1
       68 JUMPIFNOTEQKNIL                  R1 ; [+6]
       70 JUMPIFNOT                        R6 ; [+4]
       71 LOADNIL                          R7
       72 SETTABLEKS                       R7 R6 K8 ["Parent"]
       74 LOADNIL                          R6
       75 JUMPIF                           R6 ; [+11]
       76 MOVE                             R9 R0
       77 NAMECALL                         R7 R2 K10 ["GetAttribute"]
       79 CALL                             R7 2 1
       80 JUMPIFEQKNIL                     R7 ; [+6]
       82 MOVE                             R9 R0
       83 LOADNIL                          R10
       84 NAMECALL                         R7 R2 K11 ["SetAttribute"]
       86 CALL                             R7 3 0
       87 GETUPVAL                         R7 6
       88 CALL                             R7 0 1
       89 JUMPIFNOT                        R7 ; [+5]
       90 GETUPVAL                         R7 7
       91 GETTABLEKS                       R7 R7 K12 ["markDirty"]
       93 MOVE                             R8 R2
       94 CALL                             R7 1 0
       95 JUMPIFNOT                        R5 ; [+7]
       96 GETUPVAL                         R7 5
       97 MOVE                             R9 R5
       98 GETIMPORT                        R10 K16 [Enum.FinishRecordingOperation.Commit]
      100 NAMECALL                         R7 R7 K17 ["FinishRecording"]
      102 CALL                             R7 3 0
      103 RETURN                           R0 0
      104 JUMPIFNOT                        R3 ; [+10]
      105 LOADK                            R7 K18 ["Folder"]
      106 NAMECALL                         R5 R3 K19 ["IsA"]
      108 CALL                             R5 2 1
      109 FASTCALL2K                       ASSERT R5 K20 ; [+4]
      111 LOADK                            R6 K20 ["Expected parameter instance to be a Folder"]
      112 GETIMPORT                        R4 K22 [assert]
      114 CALL                             R4 2 0
      115 LOADNIL                          R4
      116 JUMPIFNOT                        R3 ; [+17]
      117 LOADK                            R8 K18 ["Folder"]
      118 NAMECALL                         R6 R3 K19 ["IsA"]
      120 CALL                             R6 2 1
      121 FASTCALL2K                       ASSERT R6 K20 ; [+4]
      123 LOADK                            R7 K20 ["Expected parameter instance to be a Folder"]
      124 GETIMPORT                        R5 K22 [assert]
      126 CALL                             R5 2 0
      127 NEWTABLE                         R5 0 1
      129 MOVE                             R6 R3
      130 SETLIST                          R5 R6 1 [1]
      132 MOVE                             R4 R5
      133 JUMP                             ; [+7]
      134 GETUPVAL                         R5 4
      135 GETTABLEKS                       R5 R5 K2 ["getAllParameterInstancesFromName"]
      137 MOVE                             R6 R2
      138 MOVE                             R7 R0
      139 CALL                             R5 2 1
      140 MOVE                             R4 R5
      141 GETUPVAL                         R5 5
      142 LOADK                            R7 K3 ["NativeGraphContext"]
      143 LOADK                            R8 K4 ["removeParameterAsync"]
      144 NAMECALL                         R5 R5 K5 ["TryBeginRecording"]
      146 CALL                             R5 3 1
      147 MOVE                             R6 R4
      148 LOADNIL                          R7
      149 LOADNIL                          R8
      150 FORGPREP                         R6
      151 NAMECALL                         R11 R10 K23 ["GetChildren"]
      153 CALL                             R11 1 3
      154 FORGPREP                         R11
      155 LOADK                            R18 K24 ["ObjectValue"]
      156 NAMECALL                         R16 R15 K19 ["IsA"]
      158 CALL                             R16 2 1
      159 JUMPIFNOT                        R16 ; [+15]
      160 GETTABLEKS                       R16 R15 K25 ["Value"]
      162 JUMPIFNOT                        R16 ; [+12]
      163 GETUPVAL                         R17 4
      164 GETTABLEKS                       R17 R17 K26 ["getParameterWireInputPinId"]
      166 GETTABLEKS                       R18 R15 K27 ["Name"]
      168 CALL                             R17 1 1
      169 JUMPIFNOT                        R17 ; [+5]
      170 MOVE                             R20 R17
      171 LOADNIL                          R21
      172 NAMECALL                         R18 R16 K11 ["SetAttribute"]
      174 CALL                             R18 3 0
      175 FORGLOOP                         R11 2 ; [-21]
      177 LOADNIL                          R11
      178 SETTABLEKS                       R11 R10 K8 ["Parent"]
      180 FORGLOOP                         R6 2 ; [-30]
      182 GETUPVAL                         R8 4
      183 GETTABLEKS                       R8 R8 K28 ["getParameterInstanceName"]
      185 MOVE                             R9 R0
      186 CALL                             R8 1 -1
      187 NAMECALL                         R6 R2 K29 ["FindFirstChild"]
      189 CALL                             R6 -1 1
      190 JUMPIF                           R6 ; [+11]
      191 MOVE                             R8 R0
      192 NAMECALL                         R6 R2 K10 ["GetAttribute"]
      194 CALL                             R6 2 1
      195 JUMPIFEQKNIL                     R6 ; [+6]
      197 MOVE                             R8 R0
      198 LOADNIL                          R9
      199 NAMECALL                         R6 R2 K11 ["SetAttribute"]
      201 CALL                             R6 3 0
      202 GETUPVAL                         R6 6
      203 CALL                             R6 0 1
      204 JUMPIFNOT                        R6 ; [+5]
      205 GETUPVAL                         R6 7
      206 GETTABLEKS                       R6 R6 K12 ["markDirty"]
      208 MOVE                             R7 R2
      209 CALL                             R6 1 0
      210 JUMPIFNOT                        R5 ; [+7]
      211 GETUPVAL                         R6 5
      212 MOVE                             R8 R5
      213 GETIMPORT                        R9 K16 [Enum.FinishRecordingOperation.Commit]
      215 NAMECALL                         R6 R6 K17 ["FinishRecording"]
      217 CALL                             R6 3 0
      218 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R1
        2 CALL                             R3 1 1
        3 JUMPIF                           R3 ; [+1]
        4 RETURN                           R0 0
        5 MOVE                             R1 R3
        6 GETUPVAL                         R4 1
        7 CALL                             R4 0 1
        8 JUMPIFNOT                        R4 ; [+3]
        9 JUMPIFNOTEQ                      R0 R1 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K0 ["observeSelectedGraphInstance"]
       15 LOADB                            R5 0
       16 CALL                             R4 1 1
       17 JUMPIF                           R4 ; [+1]
       18 RETURN                           R0 0
       19 JUMPIFNOT                        R2 ; [+6]
       20 GETUPVAL                         R5 3
       21 MOVE                             R7 R2
       22 NAMECALL                         R5 R5 K1 ["idToInstance"]
       24 CALL                             R5 2 1
       25 JUMP                             ; [+1]
       26 LOADNIL                          R5
       27 JUMPIFEQKNIL                     R2 ; [+3]
       29 JUMPIF                           R5 ; [+1]
       30 RETURN                           R0 0
       31 GETUPVAL                         R6 1
       32 CALL                             R6 0 1
       33 JUMPIFNOT                        R6 ; [+161]
       34 GETUPVAL                         R6 4
       35 GETTABLEKS                       R6 R6 K2 ["getParameterDefinitionInstance"]
       37 MOVE                             R7 R4
       38 MOVE                             R8 R0
       39 CALL                             R6 2 1
       40 JUMPIF                           R6 ; [+1]
       41 RETURN                           R0 0
       42 JUMPIFNOT                        R5 ; [+6]
       43 NEWTABLE                         R7 0 1
       45 MOVE                             R8 R5
       46 SETLIST                          R7 R8 1 [1]
       48 JUMP                             ; [+6]
       49 GETUPVAL                         R7 4
       50 GETTABLEKS                       R7 R7 K3 ["getAllParameterInstancesFromName"]
       52 MOVE                             R8 R4
       53 MOVE                             R9 R0
       54 CALL                             R7 2 1
       55 GETUPVAL                         R8 5
       56 LOADK                            R10 K4 ["NativeGraphContext"]
       57 LOADK                            R11 K5 ["renameParameterAsync"]
       58 NAMECALL                         R8 R8 K6 ["TryBeginRecording"]
       60 CALL                             R8 3 1
       61 MOVE                             R11 R1
       62 NAMECALL                         R9 R4 K7 ["GetAttribute"]
       64 CALL                             R9 2 1
       65 JUMPIFNOTEQKNIL                  R9 ; [+9]
       67 MOVE                             R11 R1
       68 MOVE                             R14 R0
       69 NAMECALL                         R12 R4 K7 ["GetAttribute"]
       71 CALL                             R12 2 -1
       72 NAMECALL                         R9 R4 K8 ["SetAttribute"]
       74 CALL                             R9 -1 0
       75 LOADNIL                          R9
       76 JUMPIF                           R5 ; [+25]
       77 GETUPVAL                         R10 4
       78 GETTABLEKS                       R10 R10 K2 ["getParameterDefinitionInstance"]
       80 MOVE                             R11 R4
       81 MOVE                             R12 R1
       82 CALL                             R10 2 1
       83 JUMPIF                           R10 ; [+18]
       84 GETUPVAL                         R10 4
       85 GETTABLEKS                       R10 R10 K9 ["getParameterInstanceName"]
       87 MOVE                             R11 R1
       88 CALL                             R10 1 1
       89 SETTABLEKS                       R10 R6 K10 ["Name"]
       91 GETUPVAL                         R12 6
       92 GETTABLEKS                       R12 R12 K11 ["NODE_ATTRIBUTES"]
       94 GETTABLEKS                       R12 R12 K12 ["BindingName"]
       96 MOVE                             R13 R1
       97 NAMECALL                         R10 R6 K8 ["SetAttribute"]
       99 CALL                             R10 3 0
      100 MOVE                             R9 R6
      101 JUMP                             ; [+15]
      102 GETUPVAL                         R10 4
      103 GETTABLEKS                       R10 R10 K13 ["getOrCreateParameterDefinition"]
      105 MOVE                             R11 R4
      106 MOVE                             R12 R1
      107 GETUPVAL                         R15 6
      108 GETTABLEKS                       R15 R15 K11 ["NODE_ATTRIBUTES"]
      110 GETTABLEKS                       R15 R15 K14 ["ParameterType"]
      112 NAMECALL                         R13 R6 K7 ["GetAttribute"]
      114 CALL                             R13 2 -1
      115 CALL                             R10 -1 1
      116 MOVE                             R9 R10
      117 JUMPIFNOTEQ                      R9 R6 ; [+2]
      119 LOADB                            R10 0 +1
      120 LOADB                            R10 1
      121 GETUPVAL                         R11 7
      122 GETTABLEKS                       R11 R11 K15 ["parameterDestroyConnectionMapRef"]
      124 GETTABLEKS                       R11 R11 K16 ["current"]
      126 GETIMPORT                        R12 K19 [table.clone]
      128 MOVE                             R13 R11
      129 CALL                             R12 1 1
      130 MOVE                             R13 R7
      131 LOADNIL                          R14
      132 LOADNIL                          R15
      133 FORGPREP                         R13
      134 GETUPVAL                         R18 4
      135 GETTABLEKS                       R18 R18 K20 ["setParameterNodeBindingNames"]
      137 MOVE                             R19 R17
      138 MOVE                             R20 R1
      139 CALL                             R18 2 0
      140 JUMPIFNOT                        R10 ; [+2]
      141 SETTABLEKS                       R9 R17 K21 ["Parent"]
      143 GETUPVAL                         R18 3
      144 MOVE                             R20 R17
      145 NAMECALL                         R18 R18 K22 ["instanceToId"]
      147 CALL                             R18 2 1
      148 GETTABLE                         R19 R11 R18
      149 JUMPIFNOT                        R19 ; [+11]
      150 DUPTABLE                         R19 K26 [{"connection", "nodeId", "parameterName"}]
      151 GETTABLE                         R20 R11 R18
      152 GETTABLEKS                       R20 R20 K23 ["connection"]
      154 SETTABLEKS                       R20 R19 K23 ["connection"]
      156 SETTABLEKS                       R18 R19 K24 ["nodeId"]
      158 SETTABLEKS                       R1 R19 K25 ["parameterName"]
      160 SETTABLE                         R19 R12 R18
      161 FORGLOOP                         R13 2 ; [-28]
      163 GETUPVAL                         R13 7
      164 GETTABLEKS                       R13 R13 K27 ["setParameterDestroyConnectionMap"]
      166 MOVE                             R14 R12
      167 CALL                             R13 1 0
      168 JUMPIF                           R5 ; [+9]
      169 JUMPIFNOT                        R10 ; [+3]
      170 LOADNIL                          R13
      171 SETTABLEKS                       R13 R6 K21 ["Parent"]
      173 MOVE                             R15 R0
      174 LOADNIL                          R16
      175 NAMECALL                         R13 R4 K8 ["SetAttribute"]
      177 CALL                             R13 3 0
      178 GETUPVAL                         R13 8
      179 CALL                             R13 0 1
      180 JUMPIFNOT                        R13 ; [+5]
      181 GETUPVAL                         R13 9
      182 GETTABLEKS                       R13 R13 K28 ["markDirty"]
      184 MOVE                             R14 R4
      185 CALL                             R13 1 0
      186 JUMPIFNOT                        R8 ; [+7]
      187 GETUPVAL                         R13 5
      188 MOVE                             R15 R8
      189 GETIMPORT                        R16 K32 [Enum.FinishRecordingOperation.Commit]
      191 NAMECALL                         R13 R13 K33 ["FinishRecording"]
      193 CALL                             R13 3 0
      194 RETURN                           R0 0
      195 NEWTABLE                         R6 0 0
      197 JUMPIFNOT                        R5 ; [+18]
      198 LOADK                            R10 K34 ["Folder"]
      199 NAMECALL                         R8 R5 K35 ["IsA"]
      201 CALL                             R8 2 1
      202 FASTCALL2K                       ASSERT R8 K36 ; [+4]
      204 LOADK                            R9 K36 ["Expected specified parameterNodeInstance to be a Folder"]
      205 GETIMPORT                        R7 K38 [assert]
      207 CALL                             R7 2 0
      208 FASTCALL2                        TABLE_INSERT R6 R5 ; [+5]
      210 MOVE                             R8 R6
      211 MOVE                             R9 R5
      212 GETIMPORT                        R7 K40 [table.insert]
      214 CALL                             R7 2 0
      215 JUMP                             ; [+7]
      216 GETUPVAL                         R7 4
      217 GETTABLEKS                       R7 R7 K3 ["getAllParameterInstancesFromName"]
      219 MOVE                             R8 R4
      220 MOVE                             R9 R0
      221 CALL                             R7 2 1
      222 MOVE                             R6 R7
      223 LENGTH                           R7 R6
      224 JUMPIFNOTEQKN                    R7 K41 [0] ; [+2]
      226 RETURN                           R0 0
      227 GETUPVAL                         R7 5
      228 LOADK                            R9 K4 ["NativeGraphContext"]
      229 LOADK                            R10 K5 ["renameParameterAsync"]
      230 NAMECALL                         R7 R7 K6 ["TryBeginRecording"]
      232 CALL                             R7 3 1
      233 MOVE                             R10 R1
      234 NAMECALL                         R8 R4 K7 ["GetAttribute"]
      236 CALL                             R8 2 1
      237 JUMPIF                           R8 ; [+8]
      238 MOVE                             R10 R1
      239 MOVE                             R13 R0
      240 NAMECALL                         R11 R4 K7 ["GetAttribute"]
      242 CALL                             R11 2 -1
      243 NAMECALL                         R8 R4 K8 ["SetAttribute"]
      245 CALL                             R8 -1 0
      246 GETUPVAL                         R8 7
      247 GETTABLEKS                       R8 R8 K15 ["parameterDestroyConnectionMapRef"]
      249 GETTABLEKS                       R8 R8 K16 ["current"]
      251 GETIMPORT                        R9 K19 [table.clone]
      253 MOVE                             R10 R8
      254 CALL                             R9 1 1
      255 MOVE                             R10 R6
      256 LOADNIL                          R11
      257 LOADNIL                          R12
      258 FORGPREP                         R10
      259 NAMECALL                         R15 R14 K42 ["GetChildren"]
      261 CALL                             R15 1 3
      262 FORGPREP                         R15
      263 LOADK                            R22 K43 ["ObjectValue"]
      264 NAMECALL                         R20 R19 K35 ["IsA"]
      266 CALL                             R20 2 1
      267 JUMPIFNOT                        R20 ; [+17]
      268 GETTABLEKS                       R20 R19 K44 ["Value"]
      270 JUMPIFNOT                        R20 ; [+14]
      271 GETUPVAL                         R21 4
      272 GETTABLEKS                       R21 R21 K45 ["getParameterWireInputPinId"]
      274 GETTABLEKS                       R22 R19 K10 ["Name"]
      276 CALL                             R21 1 1
      277 JUMPIFNOT                        R21 ; [+7]
      278 GETUPVAL                         R22 4
      279 GETTABLEKS                       R22 R22 K46 ["setParameterBindingName"]
      281 MOVE                             R23 R20
      282 MOVE                             R24 R21
      283 MOVE                             R25 R1
      284 CALL                             R22 3 0
      285 FORGLOOP                         R15 2 ; [-23]
      287 GETUPVAL                         R15 4
      288 GETTABLEKS                       R15 R15 K9 ["getParameterInstanceName"]
      290 MOVE                             R16 R1
      291 CALL                             R15 1 1
      292 SETTABLEKS                       R15 R14 K10 ["Name"]
      294 GETUPVAL                         R17 6
      295 GETTABLEKS                       R17 R17 K11 ["NODE_ATTRIBUTES"]
      297 GETTABLEKS                       R17 R17 K12 ["BindingName"]
      299 MOVE                             R18 R1
      300 NAMECALL                         R15 R14 K8 ["SetAttribute"]
      302 CALL                             R15 3 0
      303 GETUPVAL                         R15 3
      304 MOVE                             R17 R14
      305 NAMECALL                         R15 R15 K22 ["instanceToId"]
      307 CALL                             R15 2 1
      308 GETTABLE                         R16 R8 R15
      309 JUMPIFNOT                        R16 ; [+11]
      310 DUPTABLE                         R16 K26 [{"connection", "nodeId", "parameterName"}]
      311 GETTABLE                         R17 R8 R15
      312 GETTABLEKS                       R17 R17 K23 ["connection"]
      314 SETTABLEKS                       R17 R16 K23 ["connection"]
      316 SETTABLEKS                       R15 R16 K24 ["nodeId"]
      318 SETTABLEKS                       R1 R16 K25 ["parameterName"]
      320 SETTABLE                         R16 R9 R15
      321 FORGLOOP                         R10 2 ; [-63]
      323 GETUPVAL                         R10 7
      324 GETTABLEKS                       R10 R10 K27 ["setParameterDestroyConnectionMap"]
      326 MOVE                             R11 R9
      327 CALL                             R10 1 0
      328 LOADB                            R10 0
      329 JUMPIFEQKNIL                     R2 ; [+9]
      331 GETUPVAL                         R12 4
      332 GETTABLEKS                       R12 R12 K9 ["getParameterInstanceName"]
      334 MOVE                             R13 R0
      335 CALL                             R12 1 -1
      336 NAMECALL                         R10 R4 K47 ["FindFirstChild"]
      338 CALL                             R10 -1 1
      339 JUMPIF                           R10 ; [+5]
      340 MOVE                             R13 R0
      341 LOADNIL                          R14
      342 NAMECALL                         R11 R4 K8 ["SetAttribute"]
      344 CALL                             R11 3 0
      345 GETUPVAL                         R11 8
      346 CALL                             R11 0 1
      347 JUMPIFNOT                        R11 ; [+5]
      348 GETUPVAL                         R11 9
      349 GETTABLEKS                       R11 R11 K28 ["markDirty"]
      351 MOVE                             R12 R4
      352 CALL                             R11 1 0
      353 JUMPIFNOT                        R7 ; [+7]
      354 GETUPVAL                         R11 5
      355 MOVE                             R13 R7
      356 GETIMPORT                        R14 K32 [Enum.FinishRecordingOperation.Commit]
      358 NAMECALL                         R11 R11 K33 ["FinishRecording"]
      360 CALL                             R11 3 0
      361 RETURN                           R0 0

PROTO_61:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["observeSelectedGraphInstance"]
        3 LOADB                            R4 0
        4 CALL                             R3 1 1
        5 JUMPIF                           R3 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K1 ["getAllParameterInstancesFromName"]
       10 MOVE                             R5 R3
       11 MOVE                             R6 R0
       12 CALL                             R4 2 1
       13 GETUPVAL                         R5 2
       14 LOADK                            R7 K2 ["NativeGraphContext"]
       15 LOADK                            R8 K3 ["setParameterNodeTypeAsync"]
       16 NAMECALL                         R5 R5 K4 ["TryBeginRecording"]
       18 CALL                             R5 3 1
       19 MOVE                             R8 R0
       20 MOVE                             R9 R2
       21 NAMECALL                         R6 R3 K5 ["SetAttribute"]
       23 CALL                             R6 3 0
       24 GETUPVAL                         R6 3
       25 CALL                             R6 0 1
       26 JUMPIFNOT                        R6 ; [+17]
       27 GETUPVAL                         R6 1
       28 GETTABLEKS                       R6 R6 K6 ["getParameterDefinitionInstance"]
       30 MOVE                             R7 R3
       31 MOVE                             R8 R0
       32 CALL                             R6 2 1
       33 JUMPIFNOT                        R6 ; [+25]
       34 GETUPVAL                         R9 4
       35 GETTABLEKS                       R9 R9 K7 ["NODE_ATTRIBUTES"]
       37 GETTABLEKS                       R9 R9 K8 ["ParameterType"]
       39 MOVE                             R10 R1
       40 NAMECALL                         R7 R6 K5 ["SetAttribute"]
       42 CALL                             R7 3 0
       43 JUMP                             ; [+15]
       44 MOVE                             R6 R4
       45 LOADNIL                          R7
       46 LOADNIL                          R8
       47 FORGPREP                         R6
       48 GETUPVAL                         R13 4
       49 GETTABLEKS                       R13 R13 K7 ["NODE_ATTRIBUTES"]
       51 GETTABLEKS                       R13 R13 K8 ["ParameterType"]
       53 MOVE                             R14 R1
       54 NAMECALL                         R11 R10 K5 ["SetAttribute"]
       56 CALL                             R11 3 0
       57 FORGLOOP                         R6 2 ; [-10]
       59 GETUPVAL                         R6 5
       60 CALL                             R6 0 1
       61 JUMPIFNOT                        R6 ; [+5]
       62 GETUPVAL                         R6 6
       63 GETTABLEKS                       R6 R6 K9 ["markDirty"]
       65 MOVE                             R7 R3
       66 CALL                             R6 1 0
       67 JUMPIFNOT                        R5 ; [+7]
       68 GETUPVAL                         R6 2
       69 MOVE                             R8 R5
       70 GETIMPORT                        R9 K13 [Enum.FinishRecordingOperation.Commit]
       72 NAMECALL                         R6 R6 K14 ["FinishRecording"]
       74 CALL                             R6 3 0
       75 RETURN                           R0 0

PROTO_62:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["idToInstance"]
        4 CALL                             R1 2 1
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 1
        8 LOADK                            R4 K1 ["NativeGraphContext"]
        9 LOADK                            R5 K2 ["deleteNodeInstanceAsync"]
       10 NAMECALL                         R2 R2 K3 ["TryBeginRecording"]
       12 CALL                             R2 3 1
       13 GETUPVAL                         R3 2
       14 CALL                             R3 0 1
       15 JUMPIFNOT                        R3 ; [+5]
       16 GETUPVAL                         R3 3
       17 GETTABLEKS                       R3 R3 K4 ["markDirtyFromChild"]
       19 MOVE                             R4 R1
       20 CALL                             R3 1 0
       21 LOADNIL                          R3
       22 SETTABLEKS                       R3 R1 K5 ["Parent"]
       24 JUMPIFNOT                        R2 ; [+7]
       25 GETUPVAL                         R3 1
       26 MOVE                             R5 R2
       27 GETIMPORT                        R6 K9 [Enum.FinishRecordingOperation.Commit]
       29 NAMECALL                         R3 R3 K10 ["FinishRecording"]
       31 CALL                             R3 3 0
       32 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["idToInstance"]
        4 CALL                             R1 2 1
        5 JUMPIFNOT                        R1 ; [+11]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["selectionService"]
        9 NEWTABLE                         R4 0 1
       11 MOVE                             R5 R1
       12 SETLIST                          R4 R5 1 [1]
       14 NAMECALL                         R2 R2 K2 ["Set"]
       16 CALL                             R2 2 0
       17 RETURN                           R0 0

PROTO_64:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["observeSelectedGraphInstance"]
        7 LOADB                            R3 0
        8 CALL                             R2 1 1
        9 JUMPIF                           R2 ; [+5]
       10 GETIMPORT                        R3 K2 [warn]
       12 LOADK                            R4 K3 ["[NativeGraphContext] No graph selected, cannot set expression"]
       13 CALL                             R3 1 0
       14 RETURN                           R0 0
       15 GETUPVAL                         R3 2
       16 MOVE                             R5 R1
       17 NAMECALL                         R3 R3 K4 ["idToInstance"]
       19 CALL                             R3 2 1
       20 JUMPIFEQKNIL                     R3 ; [+7]
       22 GETUPVAL                         R4 3
       23 GETTABLEKS                       R4 R4 K5 ["isValueNode"]
       25 MOVE                             R5 R3
       26 CALL                             R4 1 1
       27 JUMPIF                           R4 ; [+6]
       28 GETIMPORT                        R4 K2 [warn]
       30 LOADK                            R5 K6 ["[NativeGraphContext] No expression value node found for nodeId:"]
       31 MOVE                             R6 R1
       32 CALL                             R4 2 0
       33 RETURN                           R0 0
       34 GETUPVAL                         R6 4
       35 GETTABLEKS                       R6 R6 K7 ["NODE_ATTRIBUTES"]
       37 GETTABLEKS                       R6 R6 K8 ["Expression"]
       39 NAMECALL                         R4 R3 K9 ["GetAttribute"]
       41 CALL                             R4 2 1
       42 JUMPIFNOTEQ                      R4 R0 ; [+2]
       44 RETURN                           R0 0
       45 GETUPVAL                         R5 5
       46 LOADK                            R7 K10 ["NativeGraphContext"]
       47 LOADK                            R8 K11 ["setExpressionNodeValueAsync"]
       48 NAMECALL                         R5 R5 K12 ["TryBeginRecording"]
       50 CALL                             R5 3 1
       51 GETUPVAL                         R6 3
       52 GETTABLEKS                       R6 R6 K13 ["setExpressionNodeValue"]
       54 MOVE                             R7 R3
       55 MOVE                             R8 R0
       56 CALL                             R6 2 0
       57 GETUPVAL                         R6 6
       58 CALL                             R6 0 1
       59 JUMPIFNOT                        R6 ; [+5]
       60 GETUPVAL                         R6 7
       61 GETTABLEKS                       R6 R6 K14 ["markDirtyFromChild"]
       63 MOVE                             R7 R3
       64 CALL                             R6 1 0
       65 JUMPIFNOT                        R5 ; [+7]
       66 GETUPVAL                         R6 5
       67 MOVE                             R8 R5
       68 GETIMPORT                        R9 K18 [Enum.FinishRecordingOperation.Commit]
       70 NAMECALL                         R6 R6 K19 ["FinishRecording"]
       72 CALL                             R6 3 0
       73 RETURN                           R0 0

PROTO_65:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [game]
        3 NAMECALL                         R0 R0 K2 ["IsDescendantOf"]
        5 CALL                             R0 2 1
        6 JUMPIF                           R0 ; [+111]
        7 GETUPVAL                         R0 1
        8 GETUPVAL                         R2 0
        9 NAMECALL                         R0 R0 K3 ["instanceToId"]
       11 CALL                             R0 2 1
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K4 ["nodeDestroyConnectionMapRef"]
       15 GETTABLEKS                       R1 R1 K5 ["current"]
       17 GETTABLE                         R2 R1 R0
       18 JUMPIF                           R2 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R3 3
       21 GETTABLEKS                       R3 R3 K5 ["current"]
       23 MOVE                             R4 R2
       24 JUMPIFNOT                        R4 ; [+2]
       25 GETTABLEKS                       R4 R2 K6 ["nodeOutputInfo"]
       27 JUMPIFNOT                        R4 ; [+40]
       28 GETUPVAL                         R5 4
       29 CALL                             R5 0 1
       30 JUMPIFNOT                        R5 ; [+37]
       31 JUMPIFNOT                        R3 ; [+36]
       32 GETUPVAL                         R5 5
       33 GETTABLEKS                       R5 R5 K7 ["isDynamicInputPin"]
       35 MOVE                             R6 R3
       36 GETTABLEKS                       R7 R4 K8 ["inputNodeId"]
       38 GETTABLEKS                       R8 R4 K9 ["inputNodePinId"]
       40 CALL                             R5 3 1
       41 JUMPIFNOT                        R5 ; [+26]
       42 GETTABLEKS                       R6 R4 K10 ["wireId"]
       44 JUMPIFNOT                        R6 ; [+7]
       45 GETUPVAL                         R5 1
       46 GETTABLEKS                       R7 R4 K10 ["wireId"]
       48 NAMECALL                         R5 R5 K11 ["idToInstance"]
       50 CALL                             R5 2 1
       51 JUMP                             ; [+1]
       52 LOADNIL                          R5
       53 JUMPIFNOT                        R5 ; [+53]
       54 LOADK                            R8 K12 ["ObjectValue"]
       55 NAMECALL                         R6 R5 K13 ["IsA"]
       57 CALL                             R6 2 1
       58 JUMPIFNOT                        R6 ; [+48]
       59 GETTABLEKS                       R6 R5 K14 ["Value"]
       61 GETUPVAL                         R7 0
       62 JUMPIFNOTEQ                      R6 R7 ; [+44]
       64 LOADNIL                          R6
       65 SETTABLEKS                       R6 R5 K14 ["Value"]
       67 JUMP                             ; [+39]
       68 JUMPIFNOT                        R4 ; [+38]
       69 JUMPIFNOT                        R3 ; [+10]
       70 GETUPVAL                         R5 5
       71 GETTABLEKS                       R5 R5 K15 ["removeOrderedInputPin"]
       73 GETUPVAL                         R6 1
       74 MOVE                             R7 R3
       75 GETTABLEKS                       R8 R4 K8 ["inputNodeId"]
       77 GETTABLEKS                       R9 R4 K9 ["inputNodePinId"]
       79 CALL                             R5 4 0
       80 GETTABLEKS                       R5 R4 K10 ["wireId"]
       82 JUMPIFNOT                        R5 ; [+24]
       83 GETUPVAL                         R5 1
       84 GETTABLEKS                       R7 R4 K10 ["wireId"]
       86 NAMECALL                         R5 R5 K11 ["idToInstance"]
       88 CALL                             R5 2 1
       89 JUMPIFNOT                        R5 ; [+17]
       90 LOADK                            R8 K12 ["ObjectValue"]
       91 NAMECALL                         R6 R5 K13 ["IsA"]
       93 CALL                             R6 2 1
       94 JUMPIFNOT                        R6 ; [+12]
       95 GETTABLEKS                       R6 R5 K14 ["Value"]
       97 JUMPIFEQKNIL                     R6 ; [+6]
       99 GETTABLEKS                       R6 R5 K14 ["Value"]
      101 GETUPVAL                         R7 0
      102 JUMPIFNOTEQ                      R6 R7 ; [+4]
      104 LOADNIL                          R6
      105 SETTABLEKS                       R6 R5 K16 ["Parent"]
      107 GETIMPORT                        R5 K19 [table.clone]
      109 MOVE                             R6 R1
      110 CALL                             R5 1 1
      111 LOADNIL                          R6
      112 SETTABLE                         R6 R5 R0
      113 GETUPVAL                         R6 2
      114 GETTABLEKS                       R6 R6 K20 ["setNodeDestroyConnectionMap"]
      116 MOVE                             R7 R5
      117 CALL                             R6 1 0
      118 RETURN                           R0 0

PROTO_66:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeNodeInfoLookupListRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["nodeDestroyConnectionMapRef"]
       10 GETTABLEKS                       R2 R2 K1 ["current"]
       12 GETIMPORT                        R3 K5 [table.clone]
       14 MOVE                             R4 R2
       15 CALL                             R3 1 1
       16 LOADB                            R4 0
       17 MOVE                             R5 R1
       18 LOADNIL                          R6
       19 LOADNIL                          R7
       20 FORGPREP                         R5
       21 GETTABLEKS                       R11 R9 K6 ["nodeId"]
       23 GETTABLE                         R10 R2 R11
       24 JUMPIF                           R10 ; [+30]
       25 GETUPVAL                         R10 1
       26 GETTABLEKS                       R12 R9 K6 ["nodeId"]
       28 NAMECALL                         R10 R10 K7 ["idToInstance"]
       30 CALL                             R10 2 1
       31 JUMPIFNOT                        R10 ; [+23]
       32 GETTABLEKS                       R11 R10 K8 ["AncestryChanged"]
       34 NEWCLOSURE                       R13 P0
       35 CAPTURE                          VAL R10
       36 CAPTURE                          UPVAL U1
       37 CAPTURE                          UPVAL U0
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          UPVAL U3
       40 CAPTURE                          UPVAL U4
       41 NAMECALL                         R11 R11 K9 ["Connect"]
       43 CALL                             R11 2 1
       44 LOADB                            R4 1
       45 GETTABLEKS                       R12 R9 K6 ["nodeId"]
       47 DUPTABLE                         R13 K11 [{"connection", "nodeId"}]
       48 SETTABLEKS                       R11 R13 K10 ["connection"]
       50 GETTABLEKS                       R14 R9 K6 ["nodeId"]
       52 SETTABLEKS                       R14 R13 K6 ["nodeId"]
       54 SETTABLE                         R13 R3 R12
       55 FORGLOOP                         R5 2 ; [-35]
       57 JUMPIFNOT                        R4 ; [+5]
       58 GETUPVAL                         R5 0
       59 GETTABLEKS                       R5 R5 K12 ["setNodeDestroyConnectionMap"]
       61 MOVE                             R6 R3
       62 CALL                             R5 1 0
       63 RETURN                           R0 0

PROTO_67:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          UPVAL U6
       14 CALL                             R0 1 1
       15 RETURN                           R0 1

PROTO_68:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [game]
        3 NAMECALL                         R0 R0 K2 ["IsDescendantOf"]
        5 CALL                             R0 2 1
        6 JUMPIF                           R0 ; [+78]
        7 GETUPVAL                         R0 1
        8 GETUPVAL                         R2 0
        9 NAMECALL                         R0 R0 K3 ["instanceToId"]
       11 CALL                             R0 2 1
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K4 ["parameterDestroyConnectionMapRef"]
       15 GETTABLEKS                       R1 R1 K5 ["current"]
       17 GETTABLE                         R2 R1 R0
       18 JUMPIF                           R2 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R4 3
       21 CALL                             R4 0 1
       22 JUMPIFNOT                        R4 ; [+3]
       23 GETTABLEKS                       R3 R2 K6 ["parameterName"]
       25 JUMP                             ; [+18]
       26 GETUPVAL                         R4 4
       27 CALL                             R4 0 1
       28 JUMPIFNOT                        R4 ; [+13]
       29 GETUPVAL                         R3 0
       30 GETUPVAL                         R5 5
       31 GETTABLEKS                       R5 R5 K7 ["NODE_ATTRIBUTES"]
       33 GETTABLEKS                       R5 R5 K8 ["BindingName"]
       35 NAMECALL                         R3 R3 K9 ["GetAttribute"]
       37 CALL                             R3 2 1
       38 JUMPIF                           R3 ; [+5]
       39 GETTABLEKS                       R3 R2 K6 ["parameterName"]
       41 JUMP                             ; [+2]
       42 GETTABLEKS                       R3 R2 K6 ["parameterName"]
       44 GETUPVAL                         R4 4
       45 CALL                             R4 0 1
       46 JUMPIFNOT                        R4 ; [+7]
       47 FASTCALL1                        TYPE R3 ; [+3]
       48 MOVE                             R5 R3
       49 GETIMPORT                        R4 K11 [type]
       51 CALL                             R4 1 1
       52 JUMPIFNOTEQKS                    R4 K12 ["string"] ; [+7]
       54 GETUPVAL                         R4 6
       55 MOVE                             R5 R3
       56 GETTABLEKS                       R6 R2 K13 ["nodeId"]
       58 CALL                             R4 2 0
       59 JUMP                             ; [+7]
       60 GETIMPORT                        R4 K15 [warn]
       62 LOADK                            R5 K16 ["Failed to remove parameter for nodeId "]
       63 GETTABLEKS                       R6 R2 K13 ["nodeId"]
       65 LOADK                            R7 K17 [" because parameter name is not a string"]
       66 CALL                             R4 3 0
       67 GETTABLEKS                       R4 R2 K18 ["connection"]
       69 NAMECALL                         R4 R4 K19 ["Disconnect"]
       71 CALL                             R4 1 0
       72 GETIMPORT                        R4 K22 [table.clone]
       74 MOVE                             R5 R1
       75 CALL                             R4 1 1
       76 GETTABLEKS                       R5 R2 K13 ["nodeId"]
       78 LOADNIL                          R6
       79 SETTABLE                         R6 R4 R5
       80 GETUPVAL                         R5 2
       81 GETTABLEKS                       R5 R5 K23 ["setParameterDestroyConnectionMap"]
       83 MOVE                             R6 R4
       84 CALL                             R5 1 0
       85 RETURN                           R0 0

PROTO_69:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeParameterNodeInfoLookupListRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["parameterDestroyConnectionMapRef"]
       10 GETTABLEKS                       R2 R2 K1 ["current"]
       12 GETIMPORT                        R3 K5 [table.clone]
       14 MOVE                             R4 R2
       15 CALL                             R3 1 1
       16 LOADB                            R4 0
       17 MOVE                             R5 R1
       18 LOADNIL                          R6
       19 LOADNIL                          R7
       20 FORGPREP                         R5
       21 GETTABLEKS                       R11 R9 K6 ["nodeId"]
       23 GETTABLE                         R10 R2 R11
       24 JUMPIF                           R10 ; [+59]
       25 GETUPVAL                         R10 1
       26 GETTABLEKS                       R12 R9 K6 ["nodeId"]
       28 NAMECALL                         R10 R10 K7 ["idToInstance"]
       30 CALL                             R10 2 1
       31 JUMPIFNOT                        R10 ; [+52]
       32 GETUPVAL                         R11 2
       33 CALL                             R11 0 1
       34 JUMPIFNOT                        R11 ; [+6]
       35 GETUPVAL                         R11 3
       36 GETTABLEKS                       R11 R11 K8 ["isValueNode"]
       38 MOVE                             R12 R10
       39 CALL                             R11 1 1
       40 JUMPIF                           R11 ; [+43]
       41 GETTABLEKS                       R11 R10 K9 ["AncestryChanged"]
       43 NEWCLOSURE                       R13 P0
       44 CAPTURE                          VAL R10
       45 CAPTURE                          UPVAL U1
       46 CAPTURE                          UPVAL U0
       47 CAPTURE                          UPVAL U4
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          UPVAL U5
       50 CAPTURE                          UPVAL U6
       51 NAMECALL                         R11 R11 K10 ["Connect"]
       53 CALL                             R11 2 1
       54 LOADB                            R4 1
       55 GETTABLEKS                       R12 R9 K6 ["nodeId"]
       57 DUPTABLE                         R13 K13 [{"connection", "nodeId", "parameterName"}]
       58 SETTABLEKS                       R11 R13 K11 ["connection"]
       60 GETTABLEKS                       R14 R9 K6 ["nodeId"]
       62 SETTABLEKS                       R14 R13 K6 ["nodeId"]
       64 GETUPVAL                         R15 4
       65 CALL                             R15 0 1
       66 JUMPIFNOT                        R15 ; [+6]
       67 GETUPVAL                         R14 3
       68 GETTABLEKS                       R14 R14 K14 ["getParameterBindingName"]
       70 MOVE                             R15 R10
       71 CALL                             R14 1 1
       72 JUMP                             ; [+8]
       73 GETUPVAL                         R16 5
       74 GETTABLEKS                       R16 R16 K15 ["NODE_ATTRIBUTES"]
       76 GETTABLEKS                       R16 R16 K16 ["BindingName"]
       78 NAMECALL                         R14 R10 K17 ["GetAttribute"]
       80 CALL                             R14 2 1
       81 SETTABLEKS                       R14 R13 K12 ["parameterName"]
       83 SETTABLE                         R13 R3 R12
       84 FORGLOOP                         R5 2 ; [-64]
       86 JUMPIFNOT                        R4 ; [+5]
       87 GETUPVAL                         R5 0
       88 GETTABLEKS                       R5 R5 K18 ["setParameterDestroyConnectionMap"]
       90 MOVE                             R6 R3
       91 CALL                             R5 1 0
       92 RETURN                           R0 0

PROTO_70:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CALL                             R0 1 1
       12 RETURN                           R0 1

PROTO_71:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [game]
        3 NAMECALL                         R0 R0 K2 ["IsDescendantOf"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+1]
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 1
        9 CALL                             R0 0 1
       10 JUMPIF                           R0 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K3 ["current"]
       15 JUMPIFNOT                        R0 ; [+7]
       16 GETUPVAL                         R1 3
       17 GETTABLEKS                       R1 R1 K4 ["cleanUpWiresForDeletedNode"]
       19 GETUPVAL                         R2 4
       20 MOVE                             R3 R0
       21 GETUPVAL                         R4 5
       22 CALL                             R1 3 0
       23 GETUPVAL                         R1 6
       24 NAMECALL                         R1 R1 K5 ["Disconnect"]
       26 CALL                             R1 1 0
       27 GETUPVAL                         R1 7
       28 CALL                             R1 0 0
       29 RETURN                           R0 0

PROTO_72:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 NAMECALL                         R3 R3 K0 ["idToInstance"]
        4 CALL                             R3 2 1
        5 JUMPIF                           R3 ; [+2]
        6 LOADNIL                          R4
        7 RETURN                           R4 1
        8 LOADNIL                          R4
        9 GETTABLEKS                       R5 R3 K1 ["AncestryChanged"]
       11 NEWCLOSURE                       R7 P0
       12 CAPTURE                          VAL R3
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          VAL R0
       18 CAPTURE                          REF R4
       19 CAPTURE                          VAL R2
       20 NAMECALL                         R5 R5 K2 ["Connect"]
       22 CALL                             R5 2 1
       23 MOVE                             R4 R5
       24 CLOSEUPVALS                      R4
       25 RETURN                           R4 1

PROTO_73:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["nodeDestroyConnectionMapRef"]
        3 GETTABLEKS                       R2 R2 K1 ["current"]
        5 GETUPVAL                         R3 1
        6 GETTABLE                         R1 R2 R3
        7 JUMPIFNOTEQKNIL                  R1 ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 RETURN                           R0 1

PROTO_74:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K3 ["nodeDestroyConnectionMapRef"]
        5 GETTABLEKS                       R1 R1 K4 ["current"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R1 1
        9 LOADNIL                          R2
       10 SETTABLE                         R2 R0 R1
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K5 ["setNodeDestroyConnectionMap"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_75:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeNodeInfoLookupListRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["nodeDestroyConnectionMapRef"]
       10 GETTABLEKS                       R2 R2 K1 ["current"]
       12 GETIMPORT                        R3 K5 [table.clone]
       14 MOVE                             R4 R2
       15 CALL                             R3 1 1
       16 LOADB                            R4 0
       17 MOVE                             R5 R1
       18 LOADNIL                          R6
       19 LOADNIL                          R7
       20 FORGPREP                         R5
       21 GETTABLEKS                       R10 R9 K6 ["nodeId"]
       23 GETTABLE                         R11 R2 R10
       24 JUMPIF                           R11 ; [+40]
       25 NEWCLOSURE                       R12 P0
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R10
       28 NEWCLOSURE                       R13 P1
       29 CAPTURE                          UPVAL U0
       30 CAPTURE                          VAL R10
       31 GETUPVAL                         R14 1
       32 MOVE                             R16 R10
       33 NAMECALL                         R14 R14 K7 ["idToInstance"]
       35 CALL                             R14 2 1
       36 JUMPIF                           R14 ; [+2]
       37 LOADNIL                          R11
       38 JUMP                             ; [+18]
       39 LOADNIL                          R15
       40 GETTABLEKS                       R16 R14 K8 ["AncestryChanged"]
       42 NEWCLOSURE                       R18 P2
       43 CAPTURE                          VAL R14
       44 CAPTURE                          VAL R12
       45 CAPTURE                          UPVAL U2
       46 CAPTURE                          UPVAL U3
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          VAL R10
       49 CAPTURE                          REF R15
       50 CAPTURE                          VAL R13
       51 NAMECALL                         R16 R16 K9 ["Connect"]
       53 CALL                             R16 2 1
       54 MOVE                             R15 R16
       55 MOVE                             R11 R15
       56 CLOSEUPVALS                      R15
       57 JUMPIFNOT                        R11 ; [+7]
       58 LOADB                            R4 1
       59 DUPTABLE                         R12 K11 [{"connection", "nodeId"}]
       60 SETTABLEKS                       R11 R12 K10 ["connection"]
       62 SETTABLEKS                       R10 R12 K6 ["nodeId"]
       64 SETTABLE                         R12 R3 R10
       65 FORGLOOP                         R5 2 ; [-45]
       67 JUMPIFNOT                        R4 ; [+5]
       68 GETUPVAL                         R5 0
       69 GETTABLEKS                       R5 R5 K12 ["setNodeDestroyConnectionMap"]
       71 MOVE                             R6 R3
       72 CALL                             R5 1 0
       73 RETURN                           R0 0

PROTO_76:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CALL                             R0 1 1
       14 RETURN                           R0 1

PROTO_77:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["destroyConnectionMapRef"]
        3 GETTABLEKS                       R2 R2 K1 ["current"]
        5 GETUPVAL                         R3 1
        6 GETTABLE                         R1 R2 R3
        7 JUMPIFNOTEQKNIL                  R1 ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 RETURN                           R0 1

PROTO_78:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K3 ["destroyConnectionMapRef"]
        5 GETTABLEKS                       R1 R1 K4 ["current"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R1 1
        9 LOADNIL                          R2
       10 SETTABLE                         R2 R0 R1
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K5 ["setDestroyConnectionMap"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_79:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeValueNodeInfoLookupListRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["destroyConnectionMapRef"]
       10 GETTABLEKS                       R2 R2 K1 ["current"]
       12 GETIMPORT                        R3 K5 [table.clone]
       14 MOVE                             R4 R2
       15 CALL                             R3 1 1
       16 LOADB                            R4 0
       17 MOVE                             R5 R1
       18 LOADNIL                          R6
       19 LOADNIL                          R7
       20 FORGPREP                         R5
       21 GETTABLEKS                       R10 R9 K6 ["nodeId"]
       23 GETTABLE                         R11 R2 R10
       24 JUMPIF                           R11 ; [+40]
       25 NEWCLOSURE                       R12 P0
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R10
       28 NEWCLOSURE                       R13 P1
       29 CAPTURE                          UPVAL U0
       30 CAPTURE                          VAL R10
       31 GETUPVAL                         R14 1
       32 MOVE                             R16 R10
       33 NAMECALL                         R14 R14 K7 ["idToInstance"]
       35 CALL                             R14 2 1
       36 JUMPIF                           R14 ; [+2]
       37 LOADNIL                          R11
       38 JUMP                             ; [+18]
       39 LOADNIL                          R15
       40 GETTABLEKS                       R16 R14 K8 ["AncestryChanged"]
       42 NEWCLOSURE                       R18 P2
       43 CAPTURE                          VAL R14
       44 CAPTURE                          VAL R12
       45 CAPTURE                          UPVAL U2
       46 CAPTURE                          UPVAL U3
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          VAL R10
       49 CAPTURE                          REF R15
       50 CAPTURE                          VAL R13
       51 NAMECALL                         R16 R16 K9 ["Connect"]
       53 CALL                             R16 2 1
       54 MOVE                             R15 R16
       55 MOVE                             R11 R15
       56 CLOSEUPVALS                      R15
       57 JUMPIFNOT                        R11 ; [+7]
       58 LOADB                            R4 1
       59 DUPTABLE                         R12 K11 [{"connection", "nodeId"}]
       60 SETTABLEKS                       R11 R12 K10 ["connection"]
       62 SETTABLEKS                       R10 R12 K6 ["nodeId"]
       64 SETTABLE                         R12 R3 R10
       65 FORGLOOP                         R5 2 ; [-45]
       67 JUMPIFNOT                        R4 ; [+5]
       68 GETUPVAL                         R5 0
       69 GETTABLEKS                       R5 R5 K12 ["setDestroyConnectionMap"]
       71 MOVE                             R6 R3
       72 CALL                             R5 1 0
       73 RETURN                           R0 0

PROTO_80:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["createEffect"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CALL                             R0 1 1
       14 RETURN                           R0 1

PROTO_81:
        0 GETIMPORT                        R0 K2 [NumberRange.new]
        2 LOADN                            R1 0
        3 LOADN                            R2 10
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_82:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["getGraphStructureKey"]
        8 GETUPVAL                         R1 2
        9 GETUPVAL                         R2 3
       10 CALL                             R0 2 -1
       11 RETURN                           R0 -1

PROTO_83:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeSelectedGraphInstance"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+4]
        7 NEWTABLE                         R2 0 0
        9 RETURN                           R2 1
       10 NEWTABLE                         R2 0 1
       12 MOVE                             R3 R1
       13 SETLIST                          R2 R3 1 [1]
       15 RETURN                           R2 1

PROTO_84:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_85:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Localization"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 1
        9 CALL                             R2 0 1
       10 GETUPVAL                         R3 1
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 1
       13 CALL                             R4 0 1
       14 GETUPVAL                         R5 2
       15 GETTABLEKS                       R5 R5 K3 ["useContext"]
       17 GETUPVAL                         R6 3
       18 GETTABLEKS                       R6 R6 K4 ["Context"]
       20 CALL                             R5 1 1
       21 GETUPVAL                         R6 2
       22 GETTABLEKS                       R6 R6 K3 ["useContext"]
       24 GETUPVAL                         R7 4
       25 GETTABLEKS                       R7 R7 K4 ["Context"]
       27 CALL                             R6 1 1
       28 GETUPVAL                         R7 2
       29 GETTABLEKS                       R7 R7 K3 ["useContext"]
       31 GETUPVAL                         R8 5
       32 GETTABLEKS                       R8 R8 K4 ["Context"]
       34 CALL                             R7 1 1
       35 GETTABLEKS                       R8 R5 K5 ["nodeSelection"]
       37 GETUPVAL                         R9 2
       38 GETTABLEKS                       R9 R9 K3 ["useContext"]
       40 GETUPVAL                         R10 6
       41 GETTABLEKS                       R10 R10 K4 ["Context"]
       43 CALL                             R9 1 1
       44 GETUPVAL                         R10 2
       45 GETTABLEKS                       R10 R10 K3 ["useContext"]
       47 GETUPVAL                         R11 7
       48 GETTABLEKS                       R11 R11 K4 ["Context"]
       50 CALL                             R10 1 1
       51 GETUPVAL                         R11 2
       52 GETTABLEKS                       R11 R11 K6 ["useState"]
       54 GETIMPORT                        R12 K9 [Rect.new]
       56 LOADN                            R13 0
       57 LOADN                            R14 0
       58 LOADN                            R15 0
       59 LOADN                            R16 0
       60 CALL                             R12 4 -1
       61 CALL                             R11 -1 2
       62 GETUPVAL                         R13 2
       63 GETTABLEKS                       R13 R13 K10 ["useRef"]
       65 LOADNIL                          R14
       66 CALL                             R13 1 1
       67 GETUPVAL                         R14 8
       68 CALL                             R14 0 1
       69 GETUPVAL                         R15 2
       70 GETTABLEKS                       R15 R15 K11 ["useMemo"]
       72 NEWCLOSURE                       R16 P0
       73 CAPTURE                          UPVAL U9
       74 CAPTURE                          VAL R14
       75 NEWTABLE                         R17 0 1
       77 MOVE                             R18 R14
       78 SETLIST                          R17 R18 1 [1]
       80 CALL                             R15 2 1
       81 GETUPVAL                         R16 10
       82 CALL                             R16 0 0
       83 GETUPVAL                         R16 2
       84 GETTABLEKS                       R16 R16 K12 ["useEffect"]
       86 NEWCLOSURE                       R17 P1
       87 CAPTURE                          VAL R15
       88 NEWTABLE                         R18 0 1
       90 MOVE                             R19 R15
       91 SETLIST                          R18 R19 1 [1]
       93 CALL                             R16 2 0
       94 GETUPVAL                         R16 2
       95 GETTABLEKS                       R16 R16 K3 ["useContext"]
       97 GETUPVAL                         R17 11
       98 GETTABLEKS                       R17 R17 K4 ["Context"]
      100 CALL                             R16 1 1
      101 GETTABLEKS                       R16 R16 K13 ["instanceRegistry"]
      103 GETUPVAL                         R17 2
      104 GETTABLEKS                       R17 R17 K12 ["useEffect"]
      106 NEWCLOSURE                       R18 P2
      107 CAPTURE                          VAL R9
      108 CAPTURE                          UPVAL U12
      109 CAPTURE                          VAL R8
      110 NEWTABLE                         R19 0 2
      112 MOVE                             R20 R8
      113 GETTABLEKS                       R21 R9 K14 ["observeSelectedGraphInstance"]
      115 SETLIST                          R19 R20 2 [1]
      117 CALL                             R17 2 0
      118 GETUPVAL                         R17 2
      119 GETTABLEKS                       R17 R17 K11 ["useMemo"]
      121 NEWCLOSURE                       R18 P3
      122 CAPTURE                          UPVAL U13
      123 CAPTURE                          VAL R16
      124 CAPTURE                          VAL R15
      125 CAPTURE                          VAL R9
      126 NEWTABLE                         R19 0 3
      128 MOVE                             R20 R16
      129 MOVE                             R21 R15
      130 GETTABLEKS                       R22 R9 K14 ["observeSelectedGraphInstance"]
      132 SETLIST                          R19 R20 3 [1]
      134 CALL                             R17 2 1
      135 GETUPVAL                         R18 2
      136 GETTABLEKS                       R18 R18 K11 ["useMemo"]
      138 NEWCLOSURE                       R19 P4
      139 CAPTURE                          UPVAL U13
      140 CAPTURE                          VAL R16
      141 CAPTURE                          VAL R9
      142 NEWTABLE                         R20 0 2
      144 GETTABLEKS                       R21 R9 K14 ["observeSelectedGraphInstance"]
      146 MOVE                             R22 R16
      147 SETLIST                          R20 R21 2 [1]
      149 CALL                             R18 2 1
      150 GETUPVAL                         R19 2
      151 GETTABLEKS                       R19 R19 K6 ["useState"]
      153 LOADNIL                          R20
      154 CALL                             R19 1 2
      155 GETUPVAL                         R21 2
      156 GETTABLEKS                       R21 R21 K6 ["useState"]
      158 NEWTABLE                         R22 0 0
      160 CALL                             R21 1 2
      161 GETUPVAL                         R23 2
      162 GETTABLEKS                       R23 R23 K6 ["useState"]
      164 NEWTABLE                         R24 0 0
      166 CALL                             R23 1 2
      167 GETUPVAL                         R25 2
      168 GETTABLEKS                       R25 R25 K6 ["useState"]
      170 NEWTABLE                         R26 0 0
      172 CALL                             R25 1 2
      173 GETUPVAL                         R27 14
      174 GETTABLEKS                       R27 R27 K15 ["useRefToState"]
      176 MOVE                             R28 R19
      177 CALL                             R27 1 1
      178 GETUPVAL                         R28 2
      179 GETTABLEKS                       R28 R28 K12 ["useEffect"]
      181 NEWCLOSURE                       R29 P5
      182 CAPTURE                          UPVAL U12
      183 CAPTURE                          VAL R17
      184 CAPTURE                          VAL R0
      185 CAPTURE                          VAL R12
      186 CAPTURE                          UPVAL U13
      187 CAPTURE                          VAL R20
      188 CAPTURE                          VAL R22
      189 CAPTURE                          VAL R24
      190 CAPTURE                          VAL R26
      191 CAPTURE                          VAL R18
      192 CAPTURE                          VAL R2
      193 CAPTURE                          VAL R3
      194 CAPTURE                          VAL R4
      195 NEWTABLE                         R30 0 7
      197 MOVE                             R31 R17
      198 MOVE                             R32 R18
      199 GETTABLEKS                       R33 R0 K16 ["testOverrideGraphPayloadMap"]
      201 MOVE                             R34 R20
      202 MOVE                             R35 R12
      203 GETTABLEKS                       R36 R2 K17 ["setMap"]
      205 GETTABLEKS                       R37 R3 K17 ["setMap"]
      207 SETLIST                          R30 R31 7 [1]
      209 CALL                             R28 2 0
      210 GETUPVAL                         R28 2
      211 GETTABLEKS                       R28 R28 K18 ["useCallback"]
      213 NEWCLOSURE                       R29 P6
      214 CAPTURE                          VAL R16
      215 CAPTURE                          UPVAL U15
      216 CAPTURE                          UPVAL U16
      217 CAPTURE                          UPVAL U13
      218 CAPTURE                          UPVAL U17
      219 NEWTABLE                         R30 0 1
      221 MOVE                             R31 R16
      222 SETLIST                          R30 R31 1 [1]
      224 CALL                             R28 2 1
      225 GETUPVAL                         R29 2
      226 GETTABLEKS                       R29 R29 K18 ["useCallback"]
      228 NEWCLOSURE                       R30 P7
      229 CAPTURE                          VAL R16
      230 CAPTURE                          UPVAL U13
      231 NEWTABLE                         R31 0 1
      233 MOVE                             R32 R16
      234 SETLIST                          R31 R32 1 [1]
      236 CALL                             R29 2 1
      237 GETUPVAL                         R31 18
      238 CALL                             R31 0 1
      239 JUMPIFNOT                        R31 ; [+15]
      240 GETUPVAL                         R30 2
      241 GETTABLEKS                       R30 R30 K18 ["useCallback"]
      243 NEWCLOSURE                       R31 P8
      244 CAPTURE                          VAL R16
      245 CAPTURE                          UPVAL U15
      246 CAPTURE                          UPVAL U16
      247 CAPTURE                          UPVAL U13
      248 NEWTABLE                         R32 0 1
      250 MOVE                             R33 R16
      251 SETLIST                          R32 R33 1 [1]
      253 CALL                             R30 2 1
      254 JUMP                             ; [+1]
      255 LOADNIL                          R30
      256 GETUPVAL                         R31 2
      257 GETTABLEKS                       R31 R31 K18 ["useCallback"]
      259 NEWCLOSURE                       R32 P9
      260 CAPTURE                          UPVAL U16
      261 CAPTURE                          VAL R16
      262 CAPTURE                          UPVAL U13
      263 CAPTURE                          UPVAL U15
      264 CAPTURE                          UPVAL U17
      265 NEWTABLE                         R33 0 1
      267 MOVE                             R34 R16
      268 SETLIST                          R33 R34 1 [1]
      270 CALL                             R31 2 1
      271 GETUPVAL                         R32 2
      272 GETTABLEKS                       R32 R32 K18 ["useCallback"]
      274 NEWCLOSURE                       R33 P10
      275 CAPTURE                          VAL R16
      276 CAPTURE                          UPVAL U13
      277 NEWTABLE                         R34 0 1
      279 MOVE                             R35 R16
      280 SETLIST                          R34 R35 1 [1]
      282 CALL                             R32 2 1
      283 GETUPVAL                         R33 2
      284 GETTABLEKS                       R33 R33 K18 ["useCallback"]
      286 NEWCLOSURE                       R34 P11
      287 CAPTURE                          VAL R8
      288 CAPTURE                          VAL R16
      289 NEWTABLE                         R35 0 3
      291 MOVE                             R36 R16
      292 MOVE                             R37 R8
      293 MOVE                             R38 R15
      294 SETLIST                          R35 R36 3 [1]
      296 CALL                             R33 2 1
      297 GETUPVAL                         R34 2
      298 GETTABLEKS                       R34 R34 K18 ["useCallback"]
      300 NEWCLOSURE                       R35 P12
      301 CAPTURE                          VAL R8
      302 CAPTURE                          VAL R19
      303 CAPTURE                          VAL R3
      304 CAPTURE                          VAL R16
      305 NEWTABLE                         R36 0 4
      307 GETTABLEKS                       R37 R3 K19 ["get"]
      309 MOVE                             R38 R8
      310 MOVE                             R39 R16
      311 MOVE                             R40 R19
      312 SETLIST                          R36 R37 4 [1]
      314 CALL                             R34 2 1
      315 GETUPVAL                         R35 2
      316 GETTABLEKS                       R35 R35 K6 ["useState"]
      318 LOADNIL                          R36
      319 CALL                             R35 1 2
      320 GETUPVAL                         R37 19
      321 GETTABLEKS                       R37 R37 K20 ["useSignalState"]
      323 GETTABLEKS                       R38 R9 K14 ["observeSelectedGraphInstance"]
      325 CALL                             R37 1 1
      326 GETUPVAL                         R38 2
      327 GETTABLEKS                       R38 R38 K11 ["useMemo"]
      329 NEWCLOSURE                       R39 P13
      330 CAPTURE                          VAL R37
      331 NEWTABLE                         R40 0 1
      333 MOVE                             R41 R37
      334 SETLIST                          R40 R41 1 [1]
      336 CALL                             R38 2 1
      337 GETUPVAL                         R39 19
      338 GETTABLEKS                       R39 R39 K20 ["useSignalState"]
      340 GETTABLEKS                       R40 R9 K14 ["observeSelectedGraphInstance"]
      342 CALL                             R39 1 1
      343 GETUPVAL                         R40 2
      344 GETTABLEKS                       R40 R40 K12 ["useEffect"]
      346 NEWCLOSURE                       R41 P14
      347 CAPTURE                          VAL R39
      348 CAPTURE                          VAL R36
      349 NEWTABLE                         R42 0 1
      351 MOVE                             R43 R39
      352 SETLIST                          R42 R43 1 [1]
      354 CALL                             R40 2 0
      355 GETUPVAL                         R40 2
      356 GETTABLEKS                       R40 R40 K18 ["useCallback"]
      358 NEWCLOSURE                       R41 P15
      359 CAPTURE                          VAL R9
      360 CAPTURE                          VAL R10
      361 CAPTURE                          VAL R16
      362 CAPTURE                          VAL R19
      363 CAPTURE                          UPVAL U20
      364 CAPTURE                          UPVAL U16
      365 CAPTURE                          UPVAL U21
      366 CAPTURE                          UPVAL U13
      367 CAPTURE                          UPVAL U22
      368 CAPTURE                          VAL R3
      369 CAPTURE                          VAL R15
      370 CAPTURE                          UPVAL U23
      371 CAPTURE                          UPVAL U24
      372 CAPTURE                          UPVAL U25
      373 CAPTURE                          UPVAL U26
      374 CAPTURE                          UPVAL U27
      375 CAPTURE                          UPVAL U28
      376 CAPTURE                          VAL R8
      377 CAPTURE                          UPVAL U15
      378 CAPTURE                          UPVAL U17
      379 NEWTABLE                         R42 0 8
      381 MOVE                             R43 R8
      382 GETTABLEKS                       R44 R9 K14 ["observeSelectedGraphInstance"]
      384 MOVE                             R45 R19
      385 MOVE                             R46 R16
      386 MOVE                             R47 R3
      387 MOVE                             R48 R15
      388 GETTABLEKS                       R49 R10 K21 ["canCreateGraph"]
      390 GETTABLEKS                       R50 R10 K22 ["createNewGraphAsync"]
      392 SETLIST                          R42 R43 8 [1]
      394 CALL                             R40 2 1
      395 GETUPVAL                         R41 29
      396 GETTABLEKS                       R41 R41 K23 ["useProducer"]
      398 GETUPVAL                         R42 2
      399 GETTABLEKS                       R42 R42 K18 ["useCallback"]
      401 NEWCLOSURE                       R43 P16
      402 CAPTURE                          VAL R40
      403 NEWTABLE                         R44 0 1
      405 MOVE                             R45 R40
      406 SETLIST                          R44 R45 1 [1]
      408 CALL                             R42 2 -1
      409 CALL                             R41 -1 0
      410 GETUPVAL                         R41 2
      411 GETTABLEKS                       R41 R41 K18 ["useCallback"]
      413 NEWCLOSURE                       R42 P17
      414 CAPTURE                          VAL R8
      415 CAPTURE                          UPVAL U30
      416 CAPTURE                          UPVAL U16
      417 CAPTURE                          UPVAL U15
      418 CAPTURE                          UPVAL U17
      419 NEWTABLE                         R43 0 1
      421 MOVE                             R44 R8
      422 SETLIST                          R43 R44 1 [1]
      424 CALL                             R41 2 1
      425 GETUPVAL                         R42 31
      426 GETTABLEKS                       R42 R42 K23 ["useProducer"]
      428 MOVE                             R43 R41
      429 CALL                             R42 1 0
      430 GETUPVAL                         R42 2
      431 GETTABLEKS                       R42 R42 K18 ["useCallback"]
      433 NEWCLOSURE                       R43 P18
      434 CAPTURE                          VAL R9
      435 CAPTURE                          VAL R8
      436 CAPTURE                          UPVAL U16
      437 CAPTURE                          UPVAL U13
      438 CAPTURE                          UPVAL U15
      439 CAPTURE                          UPVAL U17
      440 NEWTABLE                         R44 0 2
      442 MOVE                             R45 R8
      443 GETTABLEKS                       R46 R9 K14 ["observeSelectedGraphInstance"]
      445 SETLIST                          R44 R45 2 [1]
      447 CALL                             R42 2 1
      448 GETUPVAL                         R43 32
      449 GETTABLEKS                       R43 R43 K24 ["useBoundAction"]
      451 GETUPVAL                         R44 33
      452 GETTABLEKS                       R44 R44 K25 ["DUPLICATE_SELECTED_NODES"]
      454 MOVE                             R45 R42
      455 CALL                             R43 2 0
      456 GETUPVAL                         R43 2
      457 GETTABLEKS                       R43 R43 K18 ["useCallback"]
      459 NEWCLOSURE                       R44 P19
      460 CAPTURE                          VAL R8
      461 NEWTABLE                         R45 0 1
      463 MOVE                             R46 R8
      464 SETLIST                          R45 R46 1 [1]
      466 CALL                             R43 2 1
      467 GETUPVAL                         R44 32
      468 GETTABLEKS                       R44 R44 K24 ["useBoundAction"]
      470 GETUPVAL                         R45 33
      471 GETTABLEKS                       R45 R45 K26 ["CLEAR_NODE_SELECTION"]
      473 MOVE                             R46 R43
      474 CALL                             R44 2 0
      475 GETUPVAL                         R44 2
      476 GETTABLEKS                       R44 R44 K18 ["useCallback"]
      478 NEWCLOSURE                       R45 P20
      479 CAPTURE                          VAL R9
      480 CAPTURE                          VAL R8
      481 NEWTABLE                         R46 0 2
      483 MOVE                             R47 R8
      484 GETTABLEKS                       R48 R9 K14 ["observeSelectedGraphInstance"]
      486 SETLIST                          R46 R47 2 [1]
      488 CALL                             R44 2 1
      489 GETUPVAL                         R45 32
      490 GETTABLEKS                       R45 R45 K24 ["useBoundAction"]
      492 GETUPVAL                         R46 33
      493 GETTABLEKS                       R46 R46 K27 ["SELECT_ALL_NODES"]
      495 MOVE                             R47 R44
      496 CALL                             R45 2 0
      497 GETUPVAL                         R45 2
      498 GETTABLEKS                       R45 R45 K18 ["useCallback"]
      500 NEWCLOSURE                       R46 P21
      501 CAPTURE                          VAL R8
      502 CAPTURE                          VAL R7
      503 NEWTABLE                         R47 0 2
      505 MOVE                             R48 R8
      506 MOVE                             R49 R7
      507 SETLIST                          R47 R48 2 [1]
      509 CALL                             R45 2 1
      510 GETUPVAL                         R46 32
      511 GETTABLEKS                       R46 R46 K24 ["useBoundAction"]
      513 GETUPVAL                         R47 33
      514 GETTABLEKS                       R47 R47 K28 ["COPY_SELECTED_NODES"]
      516 MOVE                             R48 R45
      517 CALL                             R46 2 0
      518 GETUPVAL                         R46 2
      519 GETTABLEKS                       R46 R46 K18 ["useCallback"]
      521 NEWCLOSURE                       R47 P22
      522 CAPTURE                          VAL R8
      523 CAPTURE                          UPVAL U30
      524 CAPTURE                          VAL R7
      525 CAPTURE                          UPVAL U16
      526 CAPTURE                          UPVAL U15
      527 CAPTURE                          UPVAL U17
      528 NEWTABLE                         R48 0 2
      530 MOVE                             R49 R8
      531 MOVE                             R50 R7
      532 SETLIST                          R48 R49 2 [1]
      534 CALL                             R46 2 1
      535 GETUPVAL                         R47 32
      536 GETTABLEKS                       R47 R47 K24 ["useBoundAction"]
      538 GETUPVAL                         R48 33
      539 GETTABLEKS                       R48 R48 K29 ["CUT_SELECTED_NODES"]
      541 MOVE                             R49 R46
      542 CALL                             R47 2 0
      543 GETUPVAL                         R47 2
      544 GETTABLEKS                       R47 R47 K18 ["useCallback"]
      546 NEWCLOSURE                       R48 P23
      547 CAPTURE                          VAL R9
      548 CAPTURE                          VAL R7
      549 CAPTURE                          UPVAL U16
      550 CAPTURE                          UPVAL U13
      551 CAPTURE                          UPVAL U15
      552 CAPTURE                          UPVAL U17
      553 CAPTURE                          VAL R8
      554 NEWTABLE                         R49 0 3
      556 MOVE                             R50 R8
      557 MOVE                             R51 R7
      558 GETTABLEKS                       R52 R9 K14 ["observeSelectedGraphInstance"]
      560 SETLIST                          R49 R50 3 [1]
      562 CALL                             R47 2 1
      563 GETUPVAL                         R48 32
      564 GETTABLEKS                       R48 R48 K24 ["useBoundAction"]
      566 GETUPVAL                         R49 33
      567 GETTABLEKS                       R49 R49 K30 ["PASTE_NODES"]
      569 MOVE                             R50 R47
      570 CALL                             R48 2 0
      571 GETUPVAL                         R48 2
      572 GETTABLEKS                       R48 R48 K18 ["useCallback"]
      574 NEWCLOSURE                       R49 P24
      575 CAPTURE                          VAL R9
      576 CAPTURE                          UPVAL U13
      577 CAPTURE                          UPVAL U34
      578 CAPTURE                          VAL R8
      579 NEWTABLE                         R50 0 2
      581 GETTABLEKS                       R51 R9 K14 ["observeSelectedGraphInstance"]
      583 MOVE                             R52 R8
      584 SETLIST                          R50 R51 2 [1]
      586 CALL                             R48 2 1
      587 GETUPVAL                         R49 2
      588 GETTABLEKS                       R49 R49 K18 ["useCallback"]
      590 NEWCLOSURE                       R50 P25
      591 CAPTURE                          VAL R9
      592 CAPTURE                          VAL R19
      593 CAPTURE                          UPVAL U16
      594 CAPTURE                          UPVAL U18
      595 CAPTURE                          UPVAL U35
      596 CAPTURE                          UPVAL U13
      597 CAPTURE                          VAL R16
      598 CAPTURE                          UPVAL U22
      599 CAPTURE                          VAL R3
      600 CAPTURE                          VAL R8
      601 CAPTURE                          UPVAL U15
      602 CAPTURE                          UPVAL U17
      603 CAPTURE                          UPVAL U36
      604 CAPTURE                          UPVAL U34
      605 NEWTABLE                         R51 0 5
      607 MOVE                             R52 R8
      608 GETTABLEKS                       R53 R9 K14 ["observeSelectedGraphInstance"]
      610 MOVE                             R54 R16
      611 MOVE                             R55 R3
      612 MOVE                             R56 R19
      613 SETLIST                          R51 R52 5 [1]
      615 CALL                             R49 2 1
      616 GETUPVAL                         R50 2
      617 GETTABLEKS                       R50 R50 K18 ["useCallback"]
      619 NEWCLOSURE                       R51 P26
      620 CAPTURE                          VAL R9
      621 CAPTURE                          VAL R19
      622 CAPTURE                          UPVAL U13
      623 CAPTURE                          UPVAL U34
      624 CAPTURE                          UPVAL U35
      625 CAPTURE                          UPVAL U16
      626 CAPTURE                          VAL R16
      627 CAPTURE                          VAL R49
      628 CAPTURE                          VAL R8
      629 CAPTURE                          UPVAL U15
      630 CAPTURE                          UPVAL U17
      631 NEWTABLE                         R52 0 5
      633 MOVE                             R53 R8
      634 GETTABLEKS                       R54 R9 K14 ["observeSelectedGraphInstance"]
      636 MOVE                             R55 R16
      637 MOVE                             R56 R19
      638 MOVE                             R57 R49
      639 SETLIST                          R52 R53 5 [1]
      641 CALL                             R50 2 1
      642 GETUPVAL                         R51 2
      643 GETTABLEKS                       R51 R51 K18 ["useCallback"]
      645 NEWCLOSURE                       R52 P27
      646 CAPTURE                          VAL R19
      647 CAPTURE                          UPVAL U16
      648 CAPTURE                          UPVAL U13
      649 CAPTURE                          VAL R16
      650 CAPTURE                          UPVAL U15
      651 CAPTURE                          UPVAL U17
      652 NEWTABLE                         R53 0 2
      654 MOVE                             R54 R16
      655 MOVE                             R55 R19
      656 SETLIST                          R53 R54 2 [1]
      658 CALL                             R51 2 1
      659 GETUPVAL                         R52 2
      660 GETTABLEKS                       R52 R52 K18 ["useCallback"]
      662 NEWCLOSURE                       R53 P28
      663 CAPTURE                          VAL R19
      664 CAPTURE                          UPVAL U16
      665 CAPTURE                          UPVAL U13
      666 CAPTURE                          VAL R16
      667 CAPTURE                          UPVAL U15
      668 CAPTURE                          UPVAL U17
      669 NEWTABLE                         R54 0 2
      671 MOVE                             R55 R16
      672 MOVE                             R56 R19
      673 SETLIST                          R54 R55 2 [1]
      675 CALL                             R52 2 1
      676 GETUPVAL                         R53 2
      677 GETTABLEKS                       R53 R53 K18 ["useCallback"]
      679 NEWCLOSURE                       R54 P29
      680 CAPTURE                          VAL R19
      681 CAPTURE                          UPVAL U16
      682 CAPTURE                          UPVAL U13
      683 CAPTURE                          VAL R16
      684 CAPTURE                          UPVAL U15
      685 CAPTURE                          UPVAL U17
      686 NEWTABLE                         R55 0 2
      688 MOVE                             R56 R16
      689 MOVE                             R57 R19
      690 SETLIST                          R55 R56 2 [1]
      692 CALL                             R53 2 1
      693 GETUPVAL                         R54 37
      694 MOVE                             R55 R16
      695 GETTABLEKS                       R56 R9 K14 ["observeSelectedGraphInstance"]
      697 CALL                             R54 2 1
      698 GETUPVAL                         R55 38
      699 MOVE                             R56 R16
      700 GETTABLEKS                       R57 R9 K14 ["observeSelectedGraphInstance"]
      702 CALL                             R55 2 1
      703 GETUPVAL                         R56 39
      704 MOVE                             R57 R16
      705 GETTABLEKS                       R58 R9 K14 ["observeSelectedGraphInstance"]
      707 CALL                             R56 2 1
      708 GETUPVAL                         R57 2
      709 GETTABLEKS                       R57 R57 K18 ["useCallback"]
      711 NEWCLOSURE                       R58 P30
      712 CAPTURE                          VAL R19
      713 CAPTURE                          UPVAL U16
      714 CAPTURE                          UPVAL U13
      715 CAPTURE                          VAL R16
      716 CAPTURE                          UPVAL U15
      717 CAPTURE                          UPVAL U17
      718 NEWTABLE                         R59 0 2
      720 MOVE                             R60 R16
      721 MOVE                             R61 R19
      722 SETLIST                          R59 R60 2 [1]
      724 CALL                             R57 2 1
      725 GETUPVAL                         R58 2
      726 GETTABLEKS                       R58 R58 K18 ["useCallback"]
      728 NEWCLOSURE                       R59 P31
      729 CAPTURE                          VAL R19
      730 CAPTURE                          UPVAL U16
      731 CAPTURE                          UPVAL U13
      732 CAPTURE                          VAL R16
      733 NEWTABLE                         R60 0 2
      735 MOVE                             R61 R16
      736 MOVE                             R62 R19
      737 SETLIST                          R60 R61 2 [1]
      739 CALL                             R58 2 1
      740 GETUPVAL                         R59 40
      741 GETTABLEKS                       R59 R59 K23 ["useProducer"]
      743 MOVE                             R60 R58
      744 CALL                             R59 1 0
      745 GETUPVAL                         R59 2
      746 GETTABLEKS                       R59 R59 K18 ["useCallback"]
      748 NEWCLOSURE                       R60 P32
      749 CAPTURE                          VAL R19
      750 CAPTURE                          UPVAL U16
      751 CAPTURE                          UPVAL U18
      752 CAPTURE                          VAL R16
      753 CAPTURE                          UPVAL U41
      754 CAPTURE                          UPVAL U13
      755 CAPTURE                          UPVAL U15
      756 CAPTURE                          UPVAL U17
      757 CAPTURE                          UPVAL U42
      758 CAPTURE                          VAL R54
      759 NEWTABLE                         R61 0 3
      761 MOVE                             R62 R16
      762 MOVE                             R63 R19
      763 GETTABLEKS                       R64 R54 K31 ["setNodeOutputInfoInDestroyMapRef"]
      765 SETLIST                          R61 R62 3 [1]
      767 CALL                             R59 2 1
      768 GETUPVAL                         R60 2
      769 GETTABLEKS                       R60 R60 K18 ["useCallback"]
      771 NEWCLOSURE                       R61 P33
      772 CAPTURE                          UPVAL U22
      773 CAPTURE                          UPVAL U35
      774 CAPTURE                          VAL R9
      775 CAPTURE                          UPVAL U16
      776 CAPTURE                          VAL R16
      777 CAPTURE                          UPVAL U18
      778 CAPTURE                          UPVAL U41
      779 CAPTURE                          VAL R19
      780 CAPTURE                          UPVAL U13
      781 CAPTURE                          UPVAL U36
      782 CAPTURE                          VAL R49
      783 CAPTURE                          VAL R50
      784 CAPTURE                          VAL R59
      785 CAPTURE                          UPVAL U15
      786 CAPTURE                          UPVAL U17
      787 NEWTABLE                         R62 0 6
      789 GETTABLEKS                       R63 R9 K14 ["observeSelectedGraphInstance"]
      791 MOVE                             R64 R19
      792 MOVE                             R65 R16
      793 MOVE                             R66 R49
      794 MOVE                             R67 R50
      795 MOVE                             R68 R59
      796 SETLIST                          R62 R63 6 [1]
      798 CALL                             R60 2 1
      799 GETUPVAL                         R61 2
      800 GETTABLEKS                       R61 R61 K18 ["useCallback"]
      802 NEWCLOSURE                       R62 P34
      803 CAPTURE                          VAL R13
      804 CAPTURE                          UPVAL U16
      805 NEWTABLE                         R63 0 0
      807 CALL                             R61 2 1
      808 GETUPVAL                         R62 2
      809 GETTABLEKS                       R62 R62 K18 ["useCallback"]
      811 NEWCLOSURE                       R63 P35
      812 CAPTURE                          VAL R13
      813 CAPTURE                          UPVAL U16
      814 NEWTABLE                         R64 0 0
      816 CALL                             R62 2 1
      817 GETUPVAL                         R63 2
      818 GETTABLEKS                       R63 R63 K12 ["useEffect"]
      820 NEWCLOSURE                       R64 P36
      821 CAPTURE                          VAL R13
      822 CAPTURE                          UPVAL U16
      823 NEWTABLE                         R65 0 0
      825 CALL                             R63 2 0
      826 GETUPVAL                         R63 2
      827 GETTABLEKS                       R63 R63 K18 ["useCallback"]
      829 NEWCLOSURE                       R64 P37
      830 CAPTURE                          UPVAL U16
      831 CAPTURE                          VAL R16
      832 CAPTURE                          UPVAL U18
      833 CAPTURE                          UPVAL U41
      834 CAPTURE                          UPVAL U15
      835 CAPTURE                          UPVAL U17
      836 CAPTURE                          UPVAL U28
      837 NEWTABLE                         R65 0 1
      839 MOVE                             R66 R16
      840 SETLIST                          R65 R66 1 [1]
      842 CALL                             R63 2 1
      843 GETUPVAL                         R64 2
      844 GETTABLEKS                       R64 R64 K18 ["useCallback"]
      846 NEWCLOSURE                       R65 P38
      847 CAPTURE                          UPVAL U16
      848 CAPTURE                          VAL R63
      849 NEWTABLE                         R66 0 1
      851 MOVE                             R67 R63
      852 SETLIST                          R66 R67 1 [1]
      854 CALL                             R64 2 1
      855 GETUPVAL                         R66 43
      856 CALL                             R66 0 1
      857 JUMPIFNOT                        R66 ; [+15]
      858 GETUPVAL                         R65 2
      859 GETTABLEKS                       R65 R65 K18 ["useCallback"]
      861 NEWCLOSURE                       R66 P39
      862 CAPTURE                          VAL R16
      863 CAPTURE                          UPVAL U16
      864 CAPTURE                          VAL R63
      865 NEWTABLE                         R67 0 2
      867 MOVE                             R68 R16
      868 MOVE                             R69 R63
      869 SETLIST                          R67 R68 2 [1]
      871 CALL                             R65 2 1
      872 JUMP                             ; [+1]
      873 LOADNIL                          R65
      874 GETUPVAL                         R67 43
      875 CALL                             R67 0 1
      876 JUMPIFNOT                        R67 ; [+15]
      877 GETUPVAL                         R66 2
      878 GETTABLEKS                       R66 R66 K18 ["useCallback"]
      880 NEWCLOSURE                       R67 P40
      881 CAPTURE                          VAL R9
      882 CAPTURE                          VAL R16
      883 NEWTABLE                         R68 0 2
      885 GETTABLEKS                       R69 R9 K14 ["observeSelectedGraphInstance"]
      887 MOVE                             R70 R16
      888 SETLIST                          R68 R69 2 [1]
      890 CALL                             R66 2 1
      891 JUMP                             ; [+1]
      892 LOADNIL                          R66
      893 GETUPVAL                         R67 2
      894 GETTABLEKS                       R67 R67 K18 ["useCallback"]
      896 NEWCLOSURE                       R68 P41
      897 CAPTURE                          UPVAL U16
      898 CAPTURE                          VAL R16
      899 CAPTURE                          UPVAL U15
      900 CAPTURE                          UPVAL U17
      901 CAPTURE                          UPVAL U44
      902 NEWTABLE                         R69 0 1
      904 MOVE                             R70 R16
      905 SETLIST                          R69 R70 1 [1]
      907 CALL                             R67 2 1
      908 LOADNIL                          R68
      909 GETUPVAL                         R69 44
      910 CALL                             R69 0 1
      911 JUMPIFNOT                        R69 ; [+13]
      912 GETUPVAL                         R69 2
      913 GETTABLEKS                       R69 R69 K18 ["useCallback"]
      915 NEWCLOSURE                       R70 P42
      916 CAPTURE                          UPVAL U16
      917 CAPTURE                          VAL R67
      918 NEWTABLE                         R71 0 1
      920 MOVE                             R72 R67
      921 SETLIST                          R71 R72 1 [1]
      923 CALL                             R69 2 1
      924 MOVE                             R68 R69
      925 GETUPVAL                         R69 2
      926 GETTABLEKS                       R69 R69 K18 ["useCallback"]
      928 NEWCLOSURE                       R70 P43
      929 CAPTURE                          UPVAL U16
      930 CAPTURE                          VAL R16
      931 CAPTURE                          UPVAL U42
      932 CAPTURE                          UPVAL U13
      933 CAPTURE                          UPVAL U45
      934 CAPTURE                          VAL R1
      935 CAPTURE                          UPVAL U27
      936 CAPTURE                          VAL R2
      937 CAPTURE                          VAL R19
      938 CAPTURE                          UPVAL U15
      939 CAPTURE                          UPVAL U17
      940 NEWTABLE                         R71 0 4
      942 MOVE                             R72 R16
      943 MOVE                             R73 R19
      944 GETTABLEKS                       R74 R2 K32 ["observe"]
      946 MOVE                             R75 R1
      947 SETLIST                          R71 R72 4 [1]
      949 CALL                             R69 2 1
      950 GETUPVAL                         R70 2
      951 GETTABLEKS                       R70 R70 K18 ["useCallback"]
      953 NEWCLOSURE                       R71 P44
      954 CAPTURE                          UPVAL U16
      955 CAPTURE                          UPVAL U13
      956 CAPTURE                          VAL R16
      957 CAPTURE                          UPVAL U15
      958 CAPTURE                          UPVAL U17
      959 NEWTABLE                         R72 0 1
      961 MOVE                             R73 R16
      962 SETLIST                          R72 R73 1 [1]
      964 CALL                             R70 2 1
      965 GETUPVAL                         R71 2
      966 GETTABLEKS                       R71 R71 K18 ["useCallback"]
      968 NEWCLOSURE                       R72 P45
      969 CAPTURE                          VAL R9
      970 CAPTURE                          VAL R19
      971 CAPTURE                          VAL R16
      972 CAPTURE                          UPVAL U34
      973 CAPTURE                          UPVAL U13
      974 CAPTURE                          UPVAL U16
      975 CAPTURE                          UPVAL U15
      976 CAPTURE                          UPVAL U17
      977 NEWTABLE                         R73 0 3
      979 GETTABLEKS                       R74 R9 K14 ["observeSelectedGraphInstance"]
      981 MOVE                             R75 R16
      982 MOVE                             R76 R19
      983 SETLIST                          R73 R74 3 [1]
      985 CALL                             R71 2 1
      986 GETUPVAL                         R72 2
      987 GETTABLEKS                       R72 R72 K18 ["useCallback"]
      989 NEWCLOSURE                       R73 P46
      990 CAPTURE                          UPVAL U46
      991 CAPTURE                          UPVAL U34
      992 CAPTURE                          VAL R9
      993 CAPTURE                          VAL R16
      994 CAPTURE                          UPVAL U13
      995 CAPTURE                          UPVAL U16
      996 CAPTURE                          UPVAL U35
      997 CAPTURE                          VAL R55
      998 CAPTURE                          UPVAL U15
      999 CAPTURE                          UPVAL U17
     1000 NEWTABLE                         R74 0 5
     1002 MOVE                             R75 R16
     1003 GETTABLEKS                       R76 R9 K14 ["observeSelectedGraphInstance"]
     1005 MOVE                             R77 R19
     1006 GETTABLEKS                       R78 R55 K33 ["parameterDestroyConnectionMapRef"]
     1008 GETTABLEKS                       R79 R55 K34 ["setParameterDestroyConnectionMap"]
     1010 SETLIST                          R74 R75 5 [1]
     1012 CALL                             R72 2 1
     1013 GETUPVAL                         R73 2
     1014 GETTABLEKS                       R73 R73 K18 ["useCallback"]
     1016 NEWCLOSURE                       R74 P47
     1017 CAPTURE                          VAL R9
     1018 CAPTURE                          UPVAL U13
     1019 CAPTURE                          UPVAL U16
     1020 CAPTURE                          UPVAL U34
     1021 CAPTURE                          UPVAL U35
     1022 CAPTURE                          UPVAL U15
     1023 CAPTURE                          UPVAL U17
     1024 NEWTABLE                         R75 0 1
     1026 GETTABLEKS                       R76 R9 K14 ["observeSelectedGraphInstance"]
     1028 SETLIST                          R75 R76 1 [1]
     1030 CALL                             R73 2 1
     1031 GETUPVAL                         R74 2
     1032 GETTABLEKS                       R74 R74 K18 ["useCallback"]
     1034 NEWCLOSURE                       R75 P48
     1035 CAPTURE                          VAL R16
     1036 CAPTURE                          UPVAL U16
     1037 CAPTURE                          UPVAL U15
     1038 CAPTURE                          UPVAL U17
     1039 NEWTABLE                         R76 0 1
     1041 MOVE                             R77 R16
     1042 SETLIST                          R76 R77 1 [1]
     1044 CALL                             R74 2 1
     1045 GETUPVAL                         R75 2
     1046 GETTABLEKS                       R75 R75 K18 ["useCallback"]
     1048 NEWCLOSURE                       R76 P49
     1049 CAPTURE                          VAL R16
     1050 CAPTURE                          VAL R6
     1051 NEWTABLE                         R77 0 2
     1053 MOVE                             R78 R16
     1054 GETTABLEKS                       R79 R6 K35 ["selectionService"]
     1056 SETLIST                          R77 R78 2 [1]
     1058 CALL                             R75 2 1
     1059 GETUPVAL                         R76 2
     1060 GETTABLEKS                       R76 R76 K18 ["useCallback"]
     1062 NEWCLOSURE                       R77 P50
     1063 CAPTURE                          UPVAL U36
     1064 CAPTURE                          VAL R9
     1065 CAPTURE                          VAL R16
     1066 CAPTURE                          UPVAL U13
     1067 CAPTURE                          UPVAL U35
     1068 CAPTURE                          UPVAL U16
     1069 CAPTURE                          UPVAL U15
     1070 CAPTURE                          UPVAL U17
     1071 NEWTABLE                         R78 0 2
     1073 GETTABLEKS                       R79 R9 K14 ["observeSelectedGraphInstance"]
     1075 MOVE                             R80 R16
     1076 SETLIST                          R78 R79 2 [1]
     1078 CALL                             R76 2 1
     1079 GETUPVAL                         R77 2
     1080 GETTABLEKS                       R77 R77 K12 ["useEffect"]
     1082 NEWCLOSURE                       R78 P51
     1083 CAPTURE                          UPVAL U42
     1084 CAPTURE                          UPVAL U12
     1085 CAPTURE                          VAL R54
     1086 CAPTURE                          VAL R16
     1087 CAPTURE                          VAL R27
     1088 CAPTURE                          UPVAL U47
     1089 CAPTURE                          UPVAL U13
     1090 NEWTABLE                         R79 0 2
     1092 MOVE                             R80 R16
     1093 GETTABLEKS                       R81 R54 K36 ["nodeDestroyConnectionMapRef"]
     1095 SETLIST                          R79 R80 2 [1]
     1097 CALL                             R77 2 0
     1098 GETUPVAL                         R77 2
     1099 GETTABLEKS                       R77 R77 K12 ["useEffect"]
     1101 NEWCLOSURE                       R78 P52
     1102 CAPTURE                          UPVAL U12
     1103 CAPTURE                          VAL R55
     1104 CAPTURE                          VAL R16
     1105 CAPTURE                          UPVAL U42
     1106 CAPTURE                          UPVAL U13
     1107 CAPTURE                          UPVAL U34
     1108 CAPTURE                          UPVAL U35
     1109 CAPTURE                          VAL R71
     1110 NEWTABLE                         R79 0 3
     1112 MOVE                             R80 R16
     1113 GETTABLEKS                       R81 R55 K33 ["parameterDestroyConnectionMapRef"]
     1115 MOVE                             R82 R71
     1116 SETLIST                          R79 R80 3 [1]
     1118 CALL                             R77 2 0
     1119 NEWCLOSURE                       R77 P53
     1120 CAPTURE                          VAL R16
     1121 CAPTURE                          VAL R27
     1122 CAPTURE                          UPVAL U13
     1123 GETUPVAL                         R78 2
     1124 GETTABLEKS                       R78 R78 K12 ["useEffect"]
     1126 NEWCLOSURE                       R79 P54
     1127 CAPTURE                          UPVAL U42
     1128 CAPTURE                          UPVAL U12
     1129 CAPTURE                          VAL R54
     1130 CAPTURE                          VAL R16
     1131 CAPTURE                          VAL R27
     1132 CAPTURE                          UPVAL U13
     1133 NEWTABLE                         R80 0 3
     1135 MOVE                             R81 R16
     1136 GETTABLEKS                       R82 R54 K36 ["nodeDestroyConnectionMapRef"]
     1138 GETTABLEKS                       R83 R54 K37 ["observeNodeInfoLookupListRef"]
     1140 SETLIST                          R80 R81 3 [1]
     1142 CALL                             R78 2 0
     1143 GETUPVAL                         R78 2
     1144 GETTABLEKS                       R78 R78 K12 ["useEffect"]
     1146 NEWCLOSURE                       R79 P55
     1147 CAPTURE                          UPVAL U42
     1148 CAPTURE                          UPVAL U12
     1149 CAPTURE                          VAL R56
     1150 CAPTURE                          VAL R16
     1151 CAPTURE                          VAL R27
     1152 CAPTURE                          UPVAL U13
     1153 NEWTABLE                         R80 0 3
     1155 MOVE                             R81 R16
     1156 GETTABLEKS                       R82 R56 K38 ["destroyConnectionMapRef"]
     1158 GETTABLEKS                       R83 R56 K39 ["observeValueNodeInfoLookupListRef"]
     1160 SETLIST                          R80 R81 3 [1]
     1162 CALL                             R78 2 0
     1163 GETUPVAL                         R78 48
     1164 MOVE                             R79 R3
     1165 MOVE                             R80 R2
     1166 CALL                             R78 2 1
     1167 GETUPVAL                         R79 19
     1168 GETTABLEKS                       R79 R79 K20 ["useSignalState"]
     1170 GETTABLEKS                       R80 R9 K40 ["observeSelectedGraphIsEphemeral"]
     1172 CALL                             R79 1 1
     1173 NEWTABLE                         R80 64 0
     1175 SETTABLEKS                       R79 R80 K41 ["isReadonly"]
     1177 SETTABLEKS                       R70 R80 K42 ["reorderPinsAsync"]
     1179 SETTABLEKS                       R40 R80 K43 ["createNodeAsync"]
     1181 SETTABLEKS                       R49 R80 K44 ["createParameterAsync"]
     1183 SETTABLEKS                       R50 R80 K45 ["createExistingParameterAsync"]
     1185 SETTABLEKS                       R60 R80 K46 ["createConnectedParameterAsync"]
     1187 SETTABLEKS                       R11 R80 K47 ["graphRect"]
     1189 SETTABLEKS                       R48 R80 K48 ["selectAllParameterNodesWithNameAsync"]
     1191 SETTABLEKS                       R33 R80 K49 ["selectNodesAsync"]
     1193 SETTABLEKS                       R34 R80 K50 ["selectNodesFromRectAsync"]
     1195 SETTABLEKS                       R41 R80 K51 ["removeSelectedNodesAsync"]
     1197 SETTABLEKS                       R42 R80 K52 ["duplicateSelectedNodesAsync"]
     1199 SETTABLEKS                       R44 R80 K53 ["selectAllNodesAsync"]
     1201 SETTABLEKS                       R43 R80 K54 ["clearNodeSelectionAsync"]
     1203 SETTABLEKS                       R45 R80 K55 ["copySelectedNodesAsync"]
     1205 SETTABLEKS                       R46 R80 K56 ["cutSelectedNodesAsync"]
     1207 SETTABLEKS                       R47 R80 K57 ["pasteNodesAsync"]
     1209 SETTABLEKS                       R31 R80 K58 ["setNodePositionsAsync"]
     1211 SETTABLEKS                       R32 R80 K59 ["setNodeSizeAsync"]
     1213 SETTABLEKS                       R59 R80 K60 ["setNodeConnectionAsync"]
     1215 SETTABLEKS                       R51 R80 K61 ["deleteNodeInput"]
     1217 SETTABLEKS                       R52 R80 K62 ["renameNodeInputAsync"]
     1219 SETTABLEKS                       R57 R80 K63 ["removeNodeOutputConnectionAsync"]
     1221 SETTABLEKS                       R53 R80 K64 ["removeNodeInputConnectionAsync"]
     1223 SETTABLEKS                       R58 R80 K65 ["breakNodeConnectionsAsync"]
     1225 SETTABLEKS                       R71 R80 K66 ["removeParameterAsync"]
     1227 SETTABLEKS                       R69 R80 K67 ["renameNodeAsync"]
     1229 SETTABLEKS                       R72 R80 K68 ["renameParameterAsync"]
     1231 SETTABLEKS                       R74 R80 K69 ["deleteNodeInstanceAsync"]
     1233 SETTABLEKS                       R75 R80 K70 ["showNodeInExplorerAsync"]
     1235 SETTABLEKS                       R28 R80 K71 ["setCollapsedAsync"]
     1237 SETTABLEKS                       R63 R80 K72 ["setNodePropertyAsync"]
     1239 SETTABLEKS                       R64 R80 K73 ["setNodePropertiesAsync"]
     1241 MOVE                             R81 R65
     1242 JUMPIF                           R81 ; [+3]
     1243 GETUPVAL                         R81 49
     1244 GETTABLEKS                       R81 R81 K74 ["setPropertiesOfNodesAsync"]
     1246 SETTABLEKS                       R81 R80 K74 ["setPropertiesOfNodesAsync"]
     1248 SETTABLEKS                       R67 R80 K75 ["setInputPinNodePropertyAsync"]
     1250 SETTABLEKS                       R68 R80 K76 ["setInputPinNodePropertiesAsync"]
     1252 SETTABLEKS                       R73 R80 K77 ["setParameterNodeTypeAsync"]
     1254 SETTABLEKS                       R35 R80 K78 ["sourceAssetId"]
     1256 SETTABLEKS                       R38 R80 K79 ["selectedGraphKey"]
     1258 GETTABLEKS                       R81 R2 K32 ["observe"]
     1260 SETTABLEKS                       R81 R80 K80 ["observeGraphNodeById"]
     1262 GETTABLEKS                       R81 R3 K32 ["observe"]
     1264 SETTABLEKS                       R81 R80 K81 ["observeNodeRenderInfoById"]
     1266 SETTABLEKS                       R61 R80 K82 ["beginUndoTransaction"]
     1268 SETTABLEKS                       R62 R80 K83 ["finishUndoTransaction"]
     1270 GETTABLEKS                       R81 R2 K84 ["observeMap"]
     1272 SETTABLEKS                       R81 R80 K85 ["observeGraphNodeMap"]
     1274 GETTABLEKS                       R81 R3 K84 ["observeMap"]
     1276 SETTABLEKS                       R81 R80 K86 ["observeRenderInfoMap"]
     1278 GETTABLEKS                       R81 R78 K87 ["hasGraphOutput"]
     1280 SETTABLEKS                       R81 R80 K87 ["hasGraphOutput"]
     1282 GETTABLEKS                       R81 R4 K32 ["observe"]
     1284 SETTABLEKS                       R81 R80 K88 ["observeNodePropsById"]
     1286 SETTABLEKS                       R76 R80 K89 ["setExpressionNodeValueAsync"]
     1288 SETTABLEKS                       R18 R80 K90 ["observeExpressionNodes"]
     1290 MOVE                             R81 R66
     1291 JUMPIF                           R81 ; [+3]
     1292 GETUPVAL                         R81 49
     1293 GETTABLEKS                       R81 R81 K91 ["getAllClipNodesAsync"]
     1295 SETTABLEKS                       R81 R80 K91 ["getAllClipNodesAsync"]
     1297 GETUPVAL                         R81 2
     1298 GETTABLEKS                       R81 R81 K11 ["useMemo"]
     1300 DUPCLOSURE                       R82 K92 [PROTO_81]
     1301 NEWTABLE                         R83 0 0
     1303 CALL                             R81 2 1
     1304 GETUPVAL                         R82 2
     1305 GETTABLEKS                       R82 R82 K11 ["useMemo"]
     1307 NEWCLOSURE                       R83 P57
     1308 CAPTURE                          UPVAL U50
     1309 CAPTURE                          UPVAL U13
     1310 CAPTURE                          VAL R19
     1311 CAPTURE                          VAL R16
     1312 NEWTABLE                         R84 0 2
     1314 MOVE                             R85 R19
     1315 MOVE                             R86 R16
     1316 SETLIST                          R84 R85 2 [1]
     1318 CALL                             R82 2 1
     1319 GETUPVAL                         R83 2
     1320 GETTABLEKS                       R83 R83 K11 ["useMemo"]
     1322 NEWCLOSURE                       R84 P58
     1323 CAPTURE                          UPVAL U51
     1324 CAPTURE                          VAL R9
     1325 NEWTABLE                         R85 0 2
     1327 GETTABLEKS                       R86 R9 K14 ["observeSelectedGraphInstance"]
     1329 GETUPVAL                         R88 50
     1330 CALL                             R88 0 1
     1331 JUMPIFNOT                        R88 ; [+2]
     1332 MOVE                             R87 R82
     1333 JUMP                             ; [+1]
     1334 MOVE                             R87 R19
     1335 SETLIST                          R85 R86 2 [1]
     1337 CALL                             R83 2 1
     1338 GETUPVAL                         R84 5
     1339 GETTABLEKS                       R84 R84 K93 ["usePasteHooks"]
     1341 GETTABLEKS                       R85 R9 K14 ["observeSelectedGraphInstance"]
     1343 CALL                             R84 1 0
     1344 GETUPVAL                         R84 19
     1345 GETTABLEKS                       R84 R84 K20 ["useSignalState"]
     1347 MOVE                             R85 R83
     1348 CALL                             R84 1 1
     1349 GETUPVAL                         R85 32
     1350 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1352 LOADK                            R86 K95 ["NativeGraphContext_GraphPayloadMap"]
     1353 MOVE                             R87 R19
     1354 CALL                             R85 2 0
     1355 GETUPVAL                         R85 32
     1356 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1358 LOADK                            R86 K96 ["NativeGraphContext_GraphRenderInfo"]
     1359 MOVE                             R87 R21
     1360 CALL                             R85 2 0
     1361 GETUPVAL                         R85 32
     1362 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1364 LOADK                            R86 K97 ["NativeGraphContext_GraphNodeProps"]
     1365 MOVE                             R87 R23
     1366 CALL                             R85 2 0
     1367 GETUPVAL                         R85 32
     1368 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1370 LOADK                            R86 K98 ["NativeGraphContext_ExpressionNodes"]
     1371 MOVE                             R87 R25
     1372 CALL                             R85 2 0
     1373 GETUPVAL                         R85 32
     1374 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1376 LOADK                            R86 K99 ["NativeGraphContext_TimeRange"]
     1377 MOVE                             R87 R81
     1378 CALL                             R85 2 0
     1379 GETUPVAL                         R85 32
     1380 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1382 LOADK                            R86 K100 ["NativeGraphContext_GraphPayloadGraphRect"]
     1383 MOVE                             R87 R11
     1384 CALL                             R85 2 0
     1385 GETUPVAL                         R85 32
     1386 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1388 LOADK                            R86 K101 ["NativeGraphContext_SourceAssetId"]
     1389 MOVE                             R87 R35
     1390 CALL                             R85 2 0
     1391 GETUPVAL                         R85 32
     1392 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1394 LOADK                            R86 K102 ["NativeGraphContext_SelectedGraphKey"]
     1395 MOVE                             R87 R38
     1396 CALL                             R85 2 0
     1397 GETUPVAL                         R85 32
     1398 GETTABLEKS                       R85 R85 K94 ["useReplicatedState"]
     1400 LOADK                            R86 K103 ["NativeGraphContext_UndoTransaction"]
     1401 MOVE                             R87 R13
     1402 CALL                             R85 2 0
     1403 GETUPVAL                         R85 32
     1404 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1406 GETUPVAL                         R86 33
     1407 GETTABLEKS                       R86 R86 K104 ["CREATE_NODE"]
     1409 MOVE                             R87 R40
     1410 CALL                             R85 2 0
     1411 GETUPVAL                         R85 32
     1412 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1414 GETUPVAL                         R86 33
     1415 GETTABLEKS                       R86 R86 K105 ["CREATE_PARAMETER"]
     1417 MOVE                             R87 R49
     1418 CALL                             R85 2 0
     1419 GETUPVAL                         R85 32
     1420 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1422 GETUPVAL                         R86 33
     1423 GETTABLEKS                       R86 R86 K106 ["CREATE_CONNECTED_PARAMETER"]
     1425 MOVE                             R87 R60
     1426 CALL                             R85 2 0
     1427 GETUPVAL                         R85 32
     1428 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1430 GETUPVAL                         R86 33
     1431 GETTABLEKS                       R86 R86 K107 ["CREATE_EXISTING_PARAMETER"]
     1433 MOVE                             R87 R50
     1434 CALL                             R85 2 0
     1435 GETUPVAL                         R85 32
     1436 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1438 GETUPVAL                         R86 33
     1439 GETTABLEKS                       R86 R86 K108 ["SELECT_ALL_PARAMETER_NODES_WITH_NAME"]
     1441 MOVE                             R87 R48
     1442 CALL                             R85 2 0
     1443 GETUPVAL                         R85 32
     1444 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1446 GETUPVAL                         R86 33
     1447 GETTABLEKS                       R86 R86 K109 ["SELECT_NODES"]
     1449 MOVE                             R87 R33
     1450 CALL                             R85 2 0
     1451 GETUPVAL                         R85 32
     1452 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1454 GETUPVAL                         R86 33
     1455 GETTABLEKS                       R86 R86 K110 ["SELECT_NODES_FROM_RECT"]
     1457 MOVE                             R87 R34
     1458 CALL                             R85 2 0
     1459 GETUPVAL                         R85 32
     1460 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1462 GETUPVAL                         R86 33
     1463 GETTABLEKS                       R86 R86 K111 ["SET_NODE_POSITIONS"]
     1465 MOVE                             R87 R31
     1466 CALL                             R85 2 0
     1467 GETUPVAL                         R85 32
     1468 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1470 GETUPVAL                         R86 33
     1471 GETTABLEKS                       R86 R86 K112 ["SET_NODE_SIZE"]
     1473 MOVE                             R87 R32
     1474 CALL                             R85 2 0
     1475 GETUPVAL                         R85 32
     1476 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1478 GETUPVAL                         R86 33
     1479 GETTABLEKS                       R86 R86 K113 ["SET_NODE_CONNECTION"]
     1481 MOVE                             R87 R59
     1482 CALL                             R85 2 0
     1483 GETUPVAL                         R85 32
     1484 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1486 GETUPVAL                         R86 33
     1487 GETTABLEKS                       R86 R86 K114 ["DELETE_NODE_INPUT"]
     1489 MOVE                             R87 R51
     1490 CALL                             R85 2 0
     1491 GETUPVAL                         R85 32
     1492 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1494 GETUPVAL                         R86 33
     1495 GETTABLEKS                       R86 R86 K115 ["RENAME_NODE_INPUT"]
     1497 MOVE                             R87 R52
     1498 CALL                             R85 2 0
     1499 GETUPVAL                         R85 32
     1500 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1502 GETUPVAL                         R86 33
     1503 GETTABLEKS                       R86 R86 K116 ["REMOVE_NODE_OUTPUT_CONNECTION"]
     1505 MOVE                             R87 R57
     1506 CALL                             R85 2 0
     1507 GETUPVAL                         R85 32
     1508 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1510 GETUPVAL                         R86 33
     1511 GETTABLEKS                       R86 R86 K117 ["REMOVE_NODE_INPUT_CONNECTION"]
     1513 MOVE                             R87 R53
     1514 CALL                             R85 2 0
     1515 GETUPVAL                         R85 32
     1516 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1518 GETUPVAL                         R86 33
     1519 GETTABLEKS                       R86 R86 K118 ["REMOVE_PARAMETER"]
     1521 MOVE                             R87 R71
     1522 CALL                             R85 2 0
     1523 GETUPVAL                         R85 32
     1524 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1526 GETUPVAL                         R86 33
     1527 GETTABLEKS                       R86 R86 K119 ["RENAME_NODE"]
     1529 MOVE                             R87 R69
     1530 CALL                             R85 2 0
     1531 GETUPVAL                         R85 32
     1532 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1534 GETUPVAL                         R86 33
     1535 GETTABLEKS                       R86 R86 K120 ["RENAME_PARAMETER"]
     1537 MOVE                             R87 R72
     1538 CALL                             R85 2 0
     1539 GETUPVAL                         R85 32
     1540 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1542 GETUPVAL                         R86 33
     1543 GETTABLEKS                       R86 R86 K121 ["DELETE_NODE_INSTANCE"]
     1545 MOVE                             R87 R74
     1546 CALL                             R85 2 0
     1547 GETUPVAL                         R85 32
     1548 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1550 GETUPVAL                         R86 33
     1551 GETTABLEKS                       R86 R86 K122 ["SHOW_NODE_IN_EXPLORER"]
     1553 MOVE                             R87 R75
     1554 CALL                             R85 2 0
     1555 GETUPVAL                         R85 32
     1556 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1558 GETUPVAL                         R86 33
     1559 GETTABLEKS                       R86 R86 K123 ["SET_COLLAPSED"]
     1561 MOVE                             R87 R28
     1562 CALL                             R85 2 0
     1563 GETUPVAL                         R85 32
     1564 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1566 GETUPVAL                         R86 33
     1567 GETTABLEKS                       R86 R86 K124 ["SET_NODE_PROPERTY"]
     1569 MOVE                             R87 R63
     1570 CALL                             R85 2 0
     1571 GETUPVAL                         R85 32
     1572 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1574 GETUPVAL                         R86 33
     1575 GETTABLEKS                       R86 R86 K125 ["SET_NODE_PROPERTIES"]
     1577 MOVE                             R87 R64
     1578 CALL                             R85 2 0
     1579 JUMPIFNOT                        R65 ; [+17]
     1580 JUMPIFNOT                        R66 ; [+16]
     1581 GETUPVAL                         R85 32
     1582 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1584 GETUPVAL                         R86 33
     1585 GETTABLEKS                       R86 R86 K126 ["SET_PROPERTIES_OF_NODES"]
     1587 MOVE                             R87 R65
     1588 CALL                             R85 2 0
     1589 GETUPVAL                         R85 32
     1590 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1592 GETUPVAL                         R86 33
     1593 GETTABLEKS                       R86 R86 K127 ["GET_ALL_CLIP_NODES"]
     1595 MOVE                             R87 R66
     1596 CALL                             R85 2 0
     1597 GETUPVAL                         R85 32
     1598 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1600 GETUPVAL                         R86 33
     1601 GETTABLEKS                       R86 R86 K128 ["SET_INPUT_PIN_NODE_PROPERTY"]
     1603 MOVE                             R87 R67
     1604 CALL                             R85 2 0
     1605 GETUPVAL                         R85 44
     1606 CALL                             R85 0 1
     1607 JUMPIFNOT                        R85 ; [+12]
     1608 GETUPVAL                         R85 33
     1609 GETTABLEKS                       R85 R85 K129 ["SET_INPUT_PIN_NODE_PROPERTIES"]
     1611 JUMPIFNOT                        R85 ; [+8]
     1612 GETUPVAL                         R85 32
     1613 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1615 GETUPVAL                         R86 33
     1616 GETTABLEKS                       R86 R86 K129 ["SET_INPUT_PIN_NODE_PROPERTIES"]
     1618 MOVE                             R87 R68
     1619 CALL                             R85 2 0
     1620 GETUPVAL                         R85 32
     1621 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1623 GETUPVAL                         R86 33
     1624 GETTABLEKS                       R86 R86 K130 ["SET_PARAMETER_NODE_TYPE"]
     1626 MOVE                             R87 R73
     1627 CALL                             R85 2 0
     1628 GETUPVAL                         R85 32
     1629 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1631 GETUPVAL                         R86 33
     1632 GETTABLEKS                       R86 R86 K131 ["REORDER_PINS"]
     1634 MOVE                             R87 R70
     1635 CALL                             R85 2 0
     1636 GETUPVAL                         R85 32
     1637 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1639 GETUPVAL                         R86 33
     1640 GETTABLEKS                       R86 R86 K132 ["BEGIN_UNDO_TRANSACTION"]
     1642 MOVE                             R87 R61
     1643 CALL                             R85 2 0
     1644 GETUPVAL                         R85 32
     1645 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1647 GETUPVAL                         R86 33
     1648 GETTABLEKS                       R86 R86 K133 ["FINISH_UNDO_TRANSACTION"]
     1650 MOVE                             R87 R62
     1651 CALL                             R85 2 0
     1652 GETUPVAL                         R85 32
     1653 GETTABLEKS                       R85 R85 K24 ["useBoundAction"]
     1655 GETUPVAL                         R86 33
     1656 GETTABLEKS                       R86 R86 K134 ["SET_EXPRESSION_NODE_VALUE"]
     1658 MOVE                             R87 R76
     1659 CALL                             R85 2 0
     1660 GETUPVAL                         R85 52
     1661 GETTABLEKS                       R85 R85 K23 ["useProducer"]
     1663 MOVE                             R86 R29
     1664 CALL                             R85 1 0
     1665 JUMPIFNOT                        R30 ; [+5]
     1666 GETUPVAL                         R85 53
     1667 GETTABLEKS                       R85 R85 K23 ["useProducer"]
     1669 MOVE                             R86 R30
     1670 CALL                             R85 1 0
     1671 GETUPVAL                         R85 2
     1672 GETTABLEKS                       R85 R85 K135 ["createElement"]
     1674 GETUPVAL                         R86 54
     1675 GETTABLEKS                       R86 R86 K136 ["Provider"]
     1677 DUPTABLE                         R87 K138 [{"value"}]
     1678 SETTABLEKS                       R80 R87 K137 ["value"]
     1680 DUPTABLE                         R88 K140 [{"ContextStack"}]
     1681 GETUPVAL                         R89 2
     1682 GETTABLEKS                       R89 R89 K135 ["createElement"]
     1684 GETUPVAL                         R90 14
     1685 GETTABLEKS                       R90 R90 K139 ["ContextStack"]
     1687 DUPTABLE                         R91 K142 [{"providers"}]
     1688 NEWTABLE                         R92 0 2
     1690 GETUPVAL                         R93 2
     1691 GETTABLEKS                       R93 R93 K135 ["createElement"]
     1693 GETUPVAL                         R94 55
     1694 GETTABLEKS                       R94 R94 K136 ["Provider"]
     1696 DUPTABLE                         R95 K144 [{"timeRange"}]
     1697 SETTABLEKS                       R81 R95 K143 ["timeRange"]
     1699 CALL                             R93 2 1
     1700 GETUPVAL                         R94 2
     1701 GETTABLEKS                       R94 R94 K135 ["createElement"]
     1703 GETUPVAL                         R95 56
     1704 GETTABLEKS                       R95 R95 K136 ["Provider"]
     1706 DUPTABLE                         R96 K146 [{"animationClipsList"}]
     1707 SETTABLEKS                       R84 R96 K145 ["animationClipsList"]
     1709 CALL                             R94 2 -1
     1710 SETLIST                          R92 R93 -1 [1]
     1712 SETTABLEKS                       R92 R91 K141 ["providers"]
     1714 GETTABLEKS                       R92 R0 K147 ["children"]
     1716 CALL                             R89 3 1
     1717 SETTABLEKS                       R89 R88 K139 ["ContextStack"]
     1719 CALL                             R85 3 -1
     1720 RETURN                           R85 -1

PROTO_86:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["setMap"]
        4 GETTABLEKS                       R2 R0 K1 ["lookup"]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K0 ["setMap"]
       11 NEWTABLE                         R2 0 0
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_87:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["testOverrideGraphPayloadMap"]
        3 JUMPIFNOT                        R0 ; [+9]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["setMap"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["testOverrideGraphPayloadMap"]
       10 GETTABLEKS                       R1 R1 K2 ["lookup"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_88:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_89:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K2 [task.spawn]
        3 GETUPVAL                         R1 0
        4 GETVARARGS                       R2 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_90:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 RETURN                           R1 1

PROTO_91:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 LOADNIL                          R2
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["observeDebugData"]
       10 MOVE                             R2 R0
       11 GETUPVAL                         R3 2
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

PROTO_92:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["state"]
        6 RETURN                           R2 1
        7 LOADNIL                          R2
        8 RETURN                           R2 1

PROTO_93:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["switchMap"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["observeActiveDebugTargetIdentifier"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R0
       10 CALL                             R1 2 1
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K2 ["createComputed"]
       14 NEWCLOSURE                       R3 P1
       15 CAPTURE                          VAL R1
       16 CALL                             R2 1 -1
       17 RETURN                           R2 -1

PROTO_94:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 DUPTABLE                         R2 K2 [{"data", "activeDebugTargetIdentifier"}]
        4 SETTABLEKS                       R1 R2 K0 ["data"]
        6 GETUPVAL                         R3 1
        7 SETTABLEKS                       R3 R2 K1 ["activeDebugTargetIdentifier"]
        9 RETURN                           R2 1

PROTO_95:
        0 JUMPIFNOTEQKNIL                  R0 ; [+7]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["of"]
        5 LOADNIL                          R2
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["observeDebugData"]
       11 MOVE                             R2 R0
       12 GETUPVAL                         R3 2
       13 CALL                             R1 2 1
       14 GETUPVAL                         R2 3
       15 GETTABLEKS                       R2 R2 K2 ["createComputed"]
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R0
       20 CALL                             R2 1 -1
       21 RETURN                           R2 -1

PROTO_96:
        0 JUMPIFNOT                        R0 ; [+8]
        1 GETTABLEKS                       R1 R0 K0 ["data"]
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETTABLEKS                       R1 R0 K0 ["data"]
        6 GETTABLEKS                       R1 R1 K1 ["parent"]
        8 JUMPIF                           R1 ; [+6]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K2 ["of"]
       12 LOADNIL                          R2
       13 CALL                             R1 1 -1
       14 RETURN                           R1 -1
       15 GETUPVAL                         R1 1
       16 GETTABLEKS                       R1 R1 K3 ["observeDebugData"]
       18 GETTABLEKS                       R2 R0 K4 ["activeDebugTargetIdentifier"]
       20 GETTABLEKS                       R3 R0 K0 ["data"]
       22 GETTABLEKS                       R3 R3 K1 ["parent"]
       24 CALL                             R1 2 -1
       25 RETURN                           R1 -1

PROTO_97:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["switchMap"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["observeActiveDebugTargetIdentifier"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U2
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["switchMap"]
       15 MOVE                             R3 R1
       16 NEWCLOSURE                       R4 P1
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          UPVAL U1
       19 CALL                             R2 2 -1
       20 RETURN                           R2 -1

PROTO_98:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["children"]
        6 JUMPIF                           R2 ; [+2]
        7 LOADN                            R2 1
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R1 K0 ["children"]
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLEKS                       R7 R6 K1 ["id"]
       16 GETUPVAL                         R8 1
       17 JUMPIFNOTEQ                      R7 R8 ; [+5]
       19 GETTABLEKS                       R8 R6 K3 ["weight"]
       21 ORK                              R7 R8 K2 [1]
       22 RETURN                           R7 1
       23 FORGLOOP                         R2 2 ; [-10]
       25 LOADN                            R2 1
       26 RETURN                           R2 1

PROTO_99:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["createComputed"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          VAL R1
        8 CAPTURE                          VAL R0
        9 CALL                             R2 1 -1
       10 RETURN                           R2 -1

PROTO_100:
        0 JUMPIFNOTEQKNIL                  R0 ; [+7]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["of"]
        5 LOADNIL                          R2
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["observeDebugData"]
       11 MOVE                             R2 R0
       12 GETUPVAL                         R3 2
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

PROTO_101:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["switchMap"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["observeActiveDebugTargetIdentifier"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R0
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1

PROTO_102:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K0 ["DEFAULT_PIN_DATA_TYPE"]
        7 JUMPIFEQ                         R2 R3 ; [+7]
        9 JUMPIFEQKNIL                     R1 ; [+3]
       11 LOADN                            R2 1
       12 RETURN                           R2 1
       13 LOADN                            R2 0
       14 RETURN                           R2 1
       15 JUMPIFNOTEQKNIL                  R1 ; [+14]
       17 GETUPVAL                         R2 3
       18 MOVE                             R3 R0
       19 CALL                             R2 1 1
       20 JUMPIFEQKNIL                     R2 ; [+7]
       22 GETTABLEKS                       R4 R2 K1 ["parent"]
       24 JUMPIFNOTEQKNIL                  R4 ; [+3]
       26 LOADN                            R3 1
       27 RETURN                           R3 1
       28 LOADN                            R3 0
       29 RETURN                           R3 1
       30 GETTABLEKS                       R2 R1 K2 ["children"]
       32 JUMPIFNOTEQKNIL                  R2 ; [+3]
       34 LOADN                            R3 0
       35 RETURN                           R3 1
       36 LOADN                            R3 0
       37 MOVE                             R4 R2
       38 LOADNIL                          R5
       39 LOADNIL                          R6
       40 FORGPREP                         R4
       41 GETTABLEKS                       R9 R8 K3 ["id"]
       43 GETUPVAL                         R10 4
       44 JUMPIFNOTEQ                      R9 R10 ; [+13]
       46 GETTABLEKS                       R9 R8 K4 ["pin"]
       48 GETUPVAL                         R10 5
       49 JUMPIFNOTEQ                      R9 R10 ; [+5]
       51 GETTABLEKS                       R10 R8 K6 ["weight"]
       53 ORK                              R9 R10 K5 [0]
       54 RETURN                           R9 1
       55 GETTABLEKS                       R9 R8 K6 ["weight"]
       57 ORK                              R3 R9 K5 [0]
       58 FORGLOOP                         R4 2 ; [-18]
       60 RETURN                           R3 1

PROTO_103:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 GETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R5 K0 ["switchMap"]
        6 GETUPVAL                         R6 1
        7 GETTABLEKS                       R6 R6 K1 ["observeActiveDebugTargetIdentifier"]
        9 NEWCLOSURE                       R7 P1
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R1
       13 CALL                             R5 2 1
       14 GETUPVAL                         R6 0
       15 GETTABLEKS                       R6 R6 K0 ["switchMap"]
       17 GETUPVAL                         R7 1
       18 GETTABLEKS                       R7 R7 K1 ["observeActiveDebugTargetIdentifier"]
       20 NEWCLOSURE                       R8 P1
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          VAL R0
       24 CALL                             R6 2 1
       25 GETUPVAL                         R7 2
       26 GETTABLEKS                       R7 R7 K2 ["createComputed"]
       28 NEWCLOSURE                       R8 P2
       29 CAPTURE                          VAL R5
       30 CAPTURE                          VAL R3
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          VAL R6
       33 CAPTURE                          VAL R0
       34 CAPTURE                          VAL R2
       35 CALL                             R7 1 -1
       36 RETURN                           R7 -1

PROTO_104:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeMap"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 NEWTABLE                         R2 0 0
        7 MOVE                             R3 R1
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 GETTABLEKS                       R8 R7 K1 ["inputPinToConnectionMap"]
       13 LOADNIL                          R9
       14 LOADNIL                          R10
       15 FORGPREP                         R8
       16 JUMPIFNOT                        R12 ; [+7]
       17 FASTCALL2                        TABLE_INSERT R2 R12 ; [+5]
       19 MOVE                             R14 R2
       20 MOVE                             R15 R12
       21 GETIMPORT                        R13 K4 [table.insert]
       23 CALL                             R13 2 0
       24 FORGLOOP                         R8 2 ; [-9]
       26 FORGLOOP                         R3 2 ; [-16]
       28 RETURN                           R2 1

PROTO_105:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_106:
        0 NEWTABLE                         R0 64 0
        2 GETUPVAL                         R1 0
        3 SETTABLEKS                       R1 R0 K0 ["nodePayloadDispatcher"]
        5 GETUPVAL                         R1 1
        6 SETTABLEKS                       R1 R0 K1 ["nodeRenderInfoDispatcher"]
        8 GETUPVAL                         R1 2
        9 SETTABLEKS                       R1 R0 K2 ["isReadonly"]
       11 GETUPVAL                         R2 3
       12 NEWCLOSURE                       R1 P0
       13 CAPTURE                          VAL R2
       14 SETTABLEKS                       R1 R0 K3 ["createNode"]
       16 GETUPVAL                         R2 4
       17 NEWCLOSURE                       R1 P0
       18 CAPTURE                          VAL R2
       19 SETTABLEKS                       R1 R0 K4 ["reorderPins"]
       21 GETUPVAL                         R2 5
       22 NEWCLOSURE                       R1 P0
       23 CAPTURE                          VAL R2
       24 SETTABLEKS                       R1 R0 K5 ["createParameter"]
       26 GETUPVAL                         R1 6
       27 SETTABLEKS                       R1 R0 K6 ["createExistingParameterAsync"]
       29 GETUPVAL                         R1 7
       30 SETTABLEKS                       R1 R0 K7 ["createConnectedParameterAsync"]
       32 GETUPVAL                         R2 8
       33 NEWCLOSURE                       R1 P0
       34 CAPTURE                          VAL R2
       35 SETTABLEKS                       R1 R0 K8 ["selectAllParameterNodesWithName"]
       37 GETUPVAL                         R2 9
       38 NEWCLOSURE                       R1 P0
       39 CAPTURE                          VAL R2
       40 SETTABLEKS                       R1 R0 K9 ["selectNodes"]
       42 GETUPVAL                         R2 10
       43 NEWCLOSURE                       R1 P0
       44 CAPTURE                          VAL R2
       45 SETTABLEKS                       R1 R0 K10 ["setCollapsed"]
       47 GETUPVAL                         R2 11
       48 NEWCLOSURE                       R1 P0
       49 CAPTURE                          VAL R2
       50 SETTABLEKS                       R1 R0 K11 ["setZIndex"]
       52 GETUPVAL                         R1 12
       53 SETTABLEKS                       R1 R0 K12 ["setViewState"]
       55 GETUPVAL                         R1 13
       56 SETTABLEKS                       R1 R0 K13 ["deleteNodeInput"]
       58 GETUPVAL                         R1 14
       59 SETTABLEKS                       R1 R0 K14 ["removeNodeInputConnectionAsync"]
       61 GETUPVAL                         R1 15
       62 SETTABLEKS                       R1 R0 K15 ["removeNodeOutputConnectionAsync"]
       64 GETUPVAL                         R2 16
       65 NEWCLOSURE                       R1 P0
       66 CAPTURE                          VAL R2
       67 SETTABLEKS                       R1 R0 K16 ["removeParameter"]
       69 GETUPVAL                         R2 17
       70 NEWCLOSURE                       R1 P0
       71 CAPTURE                          VAL R2
       72 SETTABLEKS                       R1 R0 K17 ["renameNode"]
       74 GETUPVAL                         R2 18
       75 NEWCLOSURE                       R1 P0
       76 CAPTURE                          VAL R2
       77 SETTABLEKS                       R1 R0 K18 ["renameParameter"]
       79 GETUPVAL                         R2 19
       80 NEWCLOSURE                       R1 P0
       81 CAPTURE                          VAL R2
       82 SETTABLEKS                       R1 R0 K19 ["deleteNodeInstance"]
       84 GETUPVAL                         R2 20
       85 NEWCLOSURE                       R1 P0
       86 CAPTURE                          VAL R2
       87 SETTABLEKS                       R1 R0 K20 ["removeNodes"]
       89 GETUPVAL                         R2 21
       90 NEWCLOSURE                       R1 P0
       91 CAPTURE                          VAL R2
       92 SETTABLEKS                       R1 R0 K21 ["setNodeConnection"]
       94 GETUPVAL                         R2 22
       95 NEWCLOSURE                       R1 P0
       96 CAPTURE                          VAL R2
       97 SETTABLEKS                       R1 R0 K22 ["setNodePositions"]
       99 GETUPVAL                         R2 23
      100 NEWCLOSURE                       R1 P0
      101 CAPTURE                          VAL R2
      102 SETTABLEKS                       R1 R0 K23 ["setNodeProperty"]
      104 GETUPVAL                         R2 24
      105 NEWCLOSURE                       R1 P0
      106 CAPTURE                          VAL R2
      107 SETTABLEKS                       R1 R0 K24 ["setInputPinNodeProperty"]
      109 GETUPVAL                         R2 25
      110 CALL                             R2 0 1
      111 JUMPIFNOT                        R2 ; [+4]
      112 GETUPVAL                         R2 26
      113 NEWCLOSURE                       R1 P0
      114 CAPTURE                          VAL R2
      115 JUMP                             ; [+1]
      116 LOADNIL                          R1
      117 SETTABLEKS                       R1 R0 K25 ["setInputPinNodeProperties"]
      119 GETUPVAL                         R2 27
      120 NEWCLOSURE                       R1 P0
      121 CAPTURE                          VAL R2
      122 SETTABLEKS                       R1 R0 K26 ["setNodeSize"]
      124 GETUPVAL                         R2 28
      125 NEWCLOSURE                       R1 P0
      126 CAPTURE                          VAL R2
      127 SETTABLEKS                       R1 R0 K27 ["setParameterNodeType"]
      129 GETUPVAL                         R1 29
      130 GETTABLEKS                       R1 R1 K28 ["observe"]
      132 SETTABLEKS                       R1 R0 K29 ["observeNodePropsById"]
      134 GETUPVAL                         R1 30
      135 SETTABLEKS                       R1 R0 K30 ["observeNodeStateById"]
      137 GETUPVAL                         R1 31
      138 SETTABLEKS                       R1 R0 K31 ["observeFadeByNodeId"]
      140 GETUPVAL                         R2 32
      141 GETTABLEKS                       R2 R2 K32 ["getFFlagAnimGraphUI_NoodleFlow"]
      143 CALL                             R2 0 1
      144 JUMPIFNOT                        R2 ; [+2]
      145 GETUPVAL                         R1 33
      146 JUMP                             ; [+1]
      147 LOADNIL                          R1
      148 SETTABLEKS                       R1 R0 K33 ["observeConnectionFlowWeight"]
      150 GETUPVAL                         R1 34
      151 SETTABLEKS                       R1 R0 K34 ["observeNodeInputBindings"]
      153 RETURN                           R0 1

PROTO_107:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 0
        5 CALL                             R3 0 1
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K0 ["useContext"]
        9 GETUPVAL                         R5 2
       10 GETTABLEKS                       R5 R5 K1 ["Context"]
       12 CALL                             R4 1 1
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K2 ["useCallback"]
       16 NEWCLOSURE                       R6 P0
       17 CAPTURE                          VAL R1
       18 NEWTABLE                         R7 0 1
       20 GETTABLEKS                       R8 R1 K3 ["setMap"]
       22 SETLIST                          R7 R8 1 [1]
       24 CALL                             R5 2 1
       25 GETUPVAL                         R6 3
       26 GETTABLEKS                       R6 R6 K4 ["useReplicatedStateListenerCallback"]
       28 LOADK                            R7 K5 ["NativeGraphContext_GraphPayloadMap"]
       29 MOVE                             R8 R5
       30 CALL                             R6 2 0
       31 GETUPVAL                         R6 3
       32 GETTABLEKS                       R6 R6 K4 ["useReplicatedStateListenerCallback"]
       34 LOADK                            R7 K6 ["NativeGraphContext_GraphRenderInfo"]
       35 GETTABLEKS                       R8 R2 K3 ["setMap"]
       37 CALL                             R6 2 0
       38 GETUPVAL                         R6 3
       39 GETTABLEKS                       R6 R6 K4 ["useReplicatedStateListenerCallback"]
       41 LOADK                            R7 K7 ["NativeGraphContext_GraphNodeProps"]
       42 GETTABLEKS                       R8 R3 K3 ["setMap"]
       44 CALL                             R6 2 0
       45 GETUPVAL                         R6 3
       46 GETTABLEKS                       R6 R6 K8 ["useObserveStateListener"]
       48 LOADK                            R7 K9 ["NativeGraphContext_ExpressionNodes"]
       49 NEWTABLE                         R8 0 0
       51 CALL                             R6 2 1
       52 GETUPVAL                         R7 1
       53 GETTABLEKS                       R7 R7 K10 ["useEffect"]
       55 NEWCLOSURE                       R8 P1
       56 CAPTURE                          VAL R0
       57 CAPTURE                          VAL R1
       58 NEWTABLE                         R9 0 1
       60 GETTABLEKS                       R10 R0 K11 ["testOverrideGraphPayloadMap"]
       62 SETLIST                          R9 R10 1 [1]
       64 CALL                             R7 2 0
       65 GETUPVAL                         R7 3
       66 GETTABLEKS                       R7 R7 K12 ["useReplicatedStateListener"]
       68 LOADK                            R8 K13 ["NativeGraphContext_TimeRange"]
       69 GETIMPORT                        R9 K16 [NumberRange.new]
       71 LOADN                            R10 0
       72 LOADN                            R11 10
       73 CALL                             R9 2 -1
       74 CALL                             R7 -1 1
       75 GETUPVAL                         R8 3
       76 GETTABLEKS                       R8 R8 K12 ["useReplicatedStateListener"]
       78 LOADK                            R9 K17 ["NativeGraphContext_GraphPayloadGraphRect"]
       79 GETIMPORT                        R10 K19 [Rect.new]
       81 LOADN                            R11 0
       82 LOADN                            R12 0
       83 LOADN                            R13 0
       84 LOADN                            R14 0
       85 CALL                             R10 4 -1
       86 CALL                             R8 -1 1
       87 GETUPVAL                         R9 3
       88 GETTABLEKS                       R9 R9 K12 ["useReplicatedStateListener"]
       90 LOADK                            R10 K20 ["NativeGraphContext_SourceAssetId"]
       91 LOADNIL                          R11
       92 CALL                             R9 2 1
       93 GETUPVAL                         R10 3
       94 GETTABLEKS                       R10 R10 K12 ["useReplicatedStateListener"]
       96 LOADK                            R11 K21 ["NativeGraphContext_SelectedGraphKey"]
       97 LOADNIL                          R12
       98 CALL                             R10 2 1
       99 GETUPVAL                         R11 4
      100 MOVE                             R12 R2
      101 MOVE                             R13 R1
      102 CALL                             R11 2 1
      103 GETUPVAL                         R12 3
      104 GETTABLEKS                       R12 R12 K22 ["useBoundAction"]
      106 GETUPVAL                         R13 5
      107 GETTABLEKS                       R13 R13 K23 ["REORDER_PINS"]
      109 CALL                             R12 1 1
      110 GETUPVAL                         R13 3
      111 GETTABLEKS                       R13 R13 K22 ["useBoundAction"]
      113 GETUPVAL                         R14 5
      114 GETTABLEKS                       R14 R14 K24 ["CREATE_NODE"]
      116 CALL                             R13 1 1
      117 GETUPVAL                         R14 3
      118 GETTABLEKS                       R14 R14 K22 ["useBoundAction"]
      120 GETUPVAL                         R15 5
      121 GETTABLEKS                       R15 R15 K25 ["CREATE_PARAMETER"]
      123 CALL                             R14 1 1
      124 GETUPVAL                         R15 3
      125 GETTABLEKS                       R15 R15 K22 ["useBoundAction"]
      127 GETUPVAL                         R16 5
      128 GETTABLEKS                       R16 R16 K26 ["CREATE_CONNECTED_PARAMETER"]
      130 CALL                             R15 1 1
      131 GETUPVAL                         R16 3
      132 GETTABLEKS                       R16 R16 K22 ["useBoundAction"]
      134 GETUPVAL                         R17 5
      135 GETTABLEKS                       R17 R17 K27 ["CREATE_EXISTING_PARAMETER"]
      137 CALL                             R16 1 1
      138 GETUPVAL                         R17 3
      139 GETTABLEKS                       R17 R17 K22 ["useBoundAction"]
      141 GETUPVAL                         R18 5
      142 GETTABLEKS                       R18 R18 K28 ["SELECT_ALL_PARAMETER_NODES_WITH_NAME"]
      144 CALL                             R17 1 1
      145 GETUPVAL                         R18 3
      146 GETTABLEKS                       R18 R18 K22 ["useBoundAction"]
      148 GETUPVAL                         R19 5
      149 GETTABLEKS                       R19 R19 K29 ["SELECT_NODES"]
      151 CALL                             R18 1 1
      152 GETUPVAL                         R19 3
      153 GETTABLEKS                       R19 R19 K22 ["useBoundAction"]
      155 GETUPVAL                         R20 5
      156 GETTABLEKS                       R20 R20 K30 ["SET_NODE_POSITIONS"]
      158 CALL                             R19 1 1
      159 GETUPVAL                         R20 3
      160 GETTABLEKS                       R20 R20 K22 ["useBoundAction"]
      162 GETUPVAL                         R21 5
      163 GETTABLEKS                       R21 R21 K31 ["SET_NODE_SIZE"]
      165 CALL                             R20 1 1
      166 GETUPVAL                         R21 3
      167 GETTABLEKS                       R21 R21 K22 ["useBoundAction"]
      169 GETUPVAL                         R22 5
      170 GETTABLEKS                       R22 R22 K32 ["SET_NODE_CONNECTION"]
      172 CALL                             R21 1 1
      173 GETUPVAL                         R22 3
      174 GETTABLEKS                       R22 R22 K22 ["useBoundAction"]
      176 GETUPVAL                         R23 5
      177 GETTABLEKS                       R23 R23 K33 ["DELETE_NODE_INPUT"]
      179 CALL                             R22 1 1
      180 GETUPVAL                         R23 3
      181 GETTABLEKS                       R23 R23 K22 ["useBoundAction"]
      183 GETUPVAL                         R24 5
      184 GETTABLEKS                       R24 R24 K34 ["RENAME_NODE_INPUT"]
      186 CALL                             R23 1 1
      187 GETUPVAL                         R24 3
      188 GETTABLEKS                       R24 R24 K22 ["useBoundAction"]
      190 GETUPVAL                         R25 5
      191 GETTABLEKS                       R25 R25 K35 ["REMOVE_NODE_OUTPUT_CONNECTION"]
      193 CALL                             R24 1 1
      194 GETUPVAL                         R25 3
      195 GETTABLEKS                       R25 R25 K22 ["useBoundAction"]
      197 GETUPVAL                         R26 5
      198 GETTABLEKS                       R26 R26 K36 ["REMOVE_NODE_INPUT_CONNECTION"]
      200 CALL                             R25 1 1
      201 GETUPVAL                         R26 6
      202 GETTABLEKS                       R26 R26 K37 ["useConsumer"]
      204 CALL                             R26 0 1
      205 GETUPVAL                         R27 3
      206 GETTABLEKS                       R27 R27 K22 ["useBoundAction"]
      208 GETUPVAL                         R28 5
      209 GETTABLEKS                       R28 R28 K38 ["REMOVE_PARAMETER"]
      211 CALL                             R27 1 1
      212 GETUPVAL                         R28 3
      213 GETTABLEKS                       R28 R28 K22 ["useBoundAction"]
      215 GETUPVAL                         R29 5
      216 GETTABLEKS                       R29 R29 K39 ["RENAME_NODE"]
      218 CALL                             R28 1 1
      219 GETUPVAL                         R29 3
      220 GETTABLEKS                       R29 R29 K22 ["useBoundAction"]
      222 GETUPVAL                         R30 5
      223 GETTABLEKS                       R30 R30 K40 ["RENAME_PARAMETER"]
      225 CALL                             R29 1 1
      226 GETUPVAL                         R30 3
      227 GETTABLEKS                       R30 R30 K22 ["useBoundAction"]
      229 GETUPVAL                         R31 5
      230 GETTABLEKS                       R31 R31 K41 ["DELETE_NODE_INSTANCE"]
      232 CALL                             R30 1 1
      233 GETUPVAL                         R31 3
      234 GETTABLEKS                       R31 R31 K22 ["useBoundAction"]
      236 GETUPVAL                         R32 5
      237 GETTABLEKS                       R32 R32 K42 ["SHOW_NODE_IN_EXPLORER"]
      239 CALL                             R31 1 1
      240 GETUPVAL                         R32 3
      241 GETTABLEKS                       R32 R32 K22 ["useBoundAction"]
      243 GETUPVAL                         R33 5
      244 GETTABLEKS                       R33 R33 K43 ["SET_COLLAPSED"]
      246 CALL                             R32 1 1
      247 GETUPVAL                         R33 7
      248 GETTABLEKS                       R33 R33 K37 ["useConsumer"]
      250 CALL                             R33 0 1
      251 GETUPVAL                         R35 8
      252 CALL                             R35 0 1
      253 JUMPIFNOT                        R35 ; [+5]
      254 GETUPVAL                         R34 9
      255 GETTABLEKS                       R34 R34 K37 ["useConsumer"]
      257 CALL                             R34 0 1
      258 JUMP                             ; [+1]
      259 LOADNIL                          R34
      260 GETUPVAL                         R35 3
      261 GETTABLEKS                       R35 R35 K22 ["useBoundAction"]
      263 GETUPVAL                         R36 5
      264 GETTABLEKS                       R36 R36 K44 ["SET_NODE_PROPERTY"]
      266 CALL                             R35 1 1
      267 GETUPVAL                         R36 3
      268 GETTABLEKS                       R36 R36 K22 ["useBoundAction"]
      270 GETUPVAL                         R37 5
      271 GETTABLEKS                       R37 R37 K45 ["SET_NODE_PROPERTIES"]
      273 CALL                             R36 1 1
      274 GETUPVAL                         R38 10
      275 CALL                             R38 0 1
      276 JUMPIFNOT                        R38 ; [+8]
      277 GETUPVAL                         R37 3
      278 GETTABLEKS                       R37 R37 K22 ["useBoundAction"]
      280 GETUPVAL                         R38 5
      281 GETTABLEKS                       R38 R38 K46 ["SET_PROPERTIES_OF_NODES"]
      283 CALL                             R37 1 1
      284 JUMP                             ; [+1]
      285 LOADNIL                          R37
      286 GETUPVAL                         R39 10
      287 CALL                             R39 0 1
      288 JUMPIFNOT                        R39 ; [+8]
      289 GETUPVAL                         R38 3
      290 GETTABLEKS                       R38 R38 K22 ["useBoundAction"]
      292 GETUPVAL                         R39 5
      293 GETTABLEKS                       R39 R39 K47 ["GET_ALL_CLIP_NODES"]
      295 CALL                             R38 1 1
      296 JUMP                             ; [+1]
      297 LOADNIL                          R38
      298 GETUPVAL                         R39 3
      299 GETTABLEKS                       R39 R39 K22 ["useBoundAction"]
      301 GETUPVAL                         R40 5
      302 GETTABLEKS                       R40 R40 K48 ["SET_INPUT_PIN_NODE_PROPERTY"]
      304 CALL                             R39 1 1
      305 LOADNIL                          R40
      306 GETUPVAL                         R41 11
      307 CALL                             R41 0 1
      308 JUMPIFNOT                        R41 ; [+12]
      309 GETUPVAL                         R41 5
      310 GETTABLEKS                       R41 R41 K49 ["SET_INPUT_PIN_NODE_PROPERTIES"]
      312 JUMPIFNOT                        R41 ; [+8]
      313 GETUPVAL                         R41 3
      314 GETTABLEKS                       R41 R41 K22 ["useBoundAction"]
      316 GETUPVAL                         R42 5
      317 GETTABLEKS                       R42 R42 K49 ["SET_INPUT_PIN_NODE_PROPERTIES"]
      319 CALL                             R41 1 1
      320 MOVE                             R40 R41
      321 GETUPVAL                         R41 3
      322 GETTABLEKS                       R41 R41 K22 ["useBoundAction"]
      324 GETUPVAL                         R42 5
      325 GETTABLEKS                       R42 R42 K50 ["SET_PARAMETER_NODE_TYPE"]
      327 CALL                             R41 1 1
      328 GETUPVAL                         R42 3
      329 GETTABLEKS                       R42 R42 K22 ["useBoundAction"]
      331 GETUPVAL                         R43 5
      332 GETTABLEKS                       R43 R43 K51 ["SELECT_NODES_FROM_RECT"]
      334 CALL                             R42 1 1
      335 GETUPVAL                         R43 3
      336 GETTABLEKS                       R43 R43 K22 ["useBoundAction"]
      338 GETUPVAL                         R44 5
      339 GETTABLEKS                       R44 R44 K52 ["DUPLICATE_SELECTED_NODES"]
      341 CALL                             R43 1 1
      342 GETUPVAL                         R44 3
      343 GETTABLEKS                       R44 R44 K22 ["useBoundAction"]
      345 GETUPVAL                         R45 5
      346 GETTABLEKS                       R45 R45 K53 ["SELECT_ALL_NODES"]
      348 CALL                             R44 1 1
      349 GETUPVAL                         R45 3
      350 GETTABLEKS                       R45 R45 K22 ["useBoundAction"]
      352 GETUPVAL                         R46 5
      353 GETTABLEKS                       R46 R46 K54 ["CLEAR_NODE_SELECTION"]
      355 CALL                             R45 1 1
      356 GETUPVAL                         R46 3
      357 GETTABLEKS                       R46 R46 K22 ["useBoundAction"]
      359 GETUPVAL                         R47 5
      360 GETTABLEKS                       R47 R47 K55 ["COPY_SELECTED_NODES"]
      362 CALL                             R46 1 1
      363 GETUPVAL                         R47 3
      364 GETTABLEKS                       R47 R47 K22 ["useBoundAction"]
      366 GETUPVAL                         R48 5
      367 GETTABLEKS                       R48 R48 K56 ["CUT_SELECTED_NODES"]
      369 CALL                             R47 1 1
      370 GETUPVAL                         R48 3
      371 GETTABLEKS                       R48 R48 K22 ["useBoundAction"]
      373 GETUPVAL                         R49 5
      374 GETTABLEKS                       R49 R49 K57 ["PASTE_NODES"]
      376 CALL                             R48 1 1
      377 GETUPVAL                         R49 12
      378 GETTABLEKS                       R49 R49 K37 ["useConsumer"]
      380 CALL                             R49 0 1
      381 GETUPVAL                         R50 3
      382 GETTABLEKS                       R50 R50 K22 ["useBoundAction"]
      384 GETUPVAL                         R51 5
      385 GETTABLEKS                       R51 R51 K58 ["BEGIN_UNDO_TRANSACTION"]
      387 CALL                             R50 1 1
      388 GETUPVAL                         R51 3
      389 GETTABLEKS                       R51 R51 K22 ["useBoundAction"]
      391 GETUPVAL                         R52 5
      392 GETTABLEKS                       R52 R52 K59 ["FINISH_UNDO_TRANSACTION"]
      394 CALL                             R51 1 1
      395 GETUPVAL                         R52 3
      396 GETTABLEKS                       R52 R52 K22 ["useBoundAction"]
      398 GETUPVAL                         R53 5
      399 GETTABLEKS                       R53 R53 K60 ["SET_EXPRESSION_NODE_VALUE"]
      401 CALL                             R52 1 1
      402 NEWTABLE                         R53 64 0
      404 SETTABLEKS                       R12 R53 K61 ["reorderPinsAsync"]
      406 SETTABLEKS                       R13 R53 K62 ["createNodeAsync"]
      408 SETTABLEKS                       R14 R53 K63 ["createParameterAsync"]
      410 SETTABLEKS                       R15 R53 K64 ["createConnectedParameterAsync"]
      412 SETTABLEKS                       R16 R53 K65 ["createExistingParameterAsync"]
      414 SETTABLEKS                       R8 R53 K66 ["graphRect"]
      416 SETTABLEKS                       R17 R53 K67 ["selectAllParameterNodesWithNameAsync"]
      418 SETTABLEKS                       R18 R53 K68 ["selectNodesAsync"]
      420 SETTABLEKS                       R42 R53 K69 ["selectNodesFromRectAsync"]
      422 NEWCLOSURE                       R54 P2
      423 CAPTURE                          VAL R49
      424 SETTABLEKS                       R54 R53 K70 ["removeSelectedNodesAsync"]
      426 SETTABLEKS                       R43 R53 K71 ["duplicateSelectedNodesAsync"]
      428 SETTABLEKS                       R44 R53 K72 ["selectAllNodesAsync"]
      430 SETTABLEKS                       R45 R53 K73 ["clearNodeSelectionAsync"]
      432 SETTABLEKS                       R46 R53 K74 ["copySelectedNodesAsync"]
      434 SETTABLEKS                       R47 R53 K75 ["cutSelectedNodesAsync"]
      436 SETTABLEKS                       R48 R53 K76 ["pasteNodesAsync"]
      438 SETTABLEKS                       R19 R53 K77 ["setNodePositionsAsync"]
      440 SETTABLEKS                       R20 R53 K78 ["setNodeSizeAsync"]
      442 SETTABLEKS                       R21 R53 K79 ["setNodeConnectionAsync"]
      444 SETTABLEKS                       R22 R53 K80 ["deleteNodeInput"]
      446 SETTABLEKS                       R23 R53 K81 ["renameNodeInputAsync"]
      448 SETTABLEKS                       R24 R53 K82 ["removeNodeOutputConnectionAsync"]
      450 SETTABLEKS                       R25 R53 K83 ["removeNodeInputConnectionAsync"]
      452 SETTABLEKS                       R26 R53 K84 ["breakNodeConnectionsAsync"]
      454 SETTABLEKS                       R27 R53 K85 ["removeParameterAsync"]
      456 SETTABLEKS                       R28 R53 K86 ["renameNodeAsync"]
      458 SETTABLEKS                       R29 R53 K87 ["renameParameterAsync"]
      460 SETTABLEKS                       R30 R53 K88 ["deleteNodeInstanceAsync"]
      462 SETTABLEKS                       R31 R53 K89 ["showNodeInExplorerAsync"]
      464 SETTABLEKS                       R32 R53 K90 ["setCollapsedAsync"]
      466 SETTABLEKS                       R35 R53 K91 ["setNodePropertyAsync"]
      468 SETTABLEKS                       R36 R53 K92 ["setNodePropertiesAsync"]
      470 SETTABLEKS                       R39 R53 K93 ["setInputPinNodePropertyAsync"]
      472 SETTABLEKS                       R40 R53 K94 ["setInputPinNodePropertiesAsync"]
      474 SETTABLEKS                       R52 R53 K95 ["setExpressionNodeValueAsync"]
      476 SETTABLEKS                       R41 R53 K96 ["setParameterNodeTypeAsync"]
      478 SETTABLEKS                       R9 R53 K97 ["sourceAssetId"]
      480 SETTABLEKS                       R10 R53 K98 ["selectedGraphKey"]
      482 GETTABLEKS                       R54 R1 K99 ["observe"]
      484 SETTABLEKS                       R54 R53 K100 ["observeGraphNodeById"]
      486 GETTABLEKS                       R54 R2 K99 ["observe"]
      488 SETTABLEKS                       R54 R53 K101 ["observeNodeRenderInfoById"]
      490 SETTABLEKS                       R50 R53 K102 ["beginUndoTransaction"]
      492 SETTABLEKS                       R51 R53 K103 ["finishUndoTransaction"]
      494 GETTABLEKS                       R54 R1 K104 ["observeMap"]
      496 SETTABLEKS                       R54 R53 K105 ["observeGraphNodeMap"]
      498 GETTABLEKS                       R54 R2 K104 ["observeMap"]
      500 SETTABLEKS                       R54 R53 K106 ["observeRenderInfoMap"]
      502 GETTABLEKS                       R54 R11 K107 ["hasGraphOutput"]
      504 SETTABLEKS                       R54 R53 K107 ["hasGraphOutput"]
      506 GETTABLEKS                       R54 R3 K99 ["observe"]
      508 SETTABLEKS                       R54 R53 K108 ["observeNodePropsById"]
      510 SETTABLEKS                       R6 R53 K109 ["observeExpressionNodes"]
      512 MOVE                             R54 R37
      513 JUMPIF                           R54 ; [+3]
      514 GETUPVAL                         R54 13
      515 GETTABLEKS                       R54 R54 K110 ["setPropertiesOfNodesAsync"]
      517 SETTABLEKS                       R54 R53 K110 ["setPropertiesOfNodesAsync"]
      519 MOVE                             R54 R38
      520 JUMPIF                           R54 ; [+3]
      521 GETUPVAL                         R54 13
      522 GETTABLEKS                       R54 R54 K111 ["getAllClipNodesAsync"]
      524 SETTABLEKS                       R54 R53 K111 ["getAllClipNodesAsync"]
      526 DUPCLOSURE                       R54 K112 [PROTO_90]
      527 GETUPVAL                         R55 1
      528 GETTABLEKS                       R55 R55 K0 ["useContext"]
      530 GETUPVAL                         R56 14
      531 GETTABLEKS                       R56 R56 K1 ["Context"]
      533 CALL                             R55 1 1
      534 GETUPVAL                         R56 1
      535 GETTABLEKS                       R56 R56 K2 ["useCallback"]
      537 NEWCLOSURE                       R57 P4
      538 CAPTURE                          UPVAL U15
      539 CAPTURE                          VAL R55
      540 CAPTURE                          UPVAL U16
      541 NEWTABLE                         R58 0 2
      543 GETTABLEKS                       R59 R55 K113 ["observeDebugData"]
      545 GETTABLEKS                       R60 R55 K114 ["observeActiveDebugTargetIdentifier"]
      547 SETLIST                          R58 R59 2 [1]
      549 CALL                             R56 2 1
      550 GETUPVAL                         R57 1
      551 GETTABLEKS                       R57 R57 K2 ["useCallback"]
      553 NEWCLOSURE                       R58 P5
      554 CAPTURE                          UPVAL U15
      555 CAPTURE                          VAL R55
      556 CAPTURE                          UPVAL U16
      557 NEWTABLE                         R59 0 2
      559 GETTABLEKS                       R60 R55 K113 ["observeDebugData"]
      561 GETTABLEKS                       R61 R55 K114 ["observeActiveDebugTargetIdentifier"]
      563 SETLIST                          R59 R60 2 [1]
      565 CALL                             R57 2 1
      566 GETUPVAL                         R58 1
      567 GETTABLEKS                       R58 R58 K2 ["useCallback"]
      569 NEWCLOSURE                       R59 P6
      570 CAPTURE                          VAL R57
      571 CAPTURE                          UPVAL U17
      572 NEWTABLE                         R60 0 1
      574 MOVE                             R61 R57
      575 SETLIST                          R60 R61 1 [1]
      577 CALL                             R58 2 1
      578 GETUPVAL                         R59 1
      579 GETTABLEKS                       R59 R59 K2 ["useCallback"]
      581 NEWCLOSURE                       R60 P7
      582 CAPTURE                          UPVAL U15
      583 CAPTURE                          VAL R55
      584 CAPTURE                          UPVAL U17
      585 CAPTURE                          UPVAL U18
      586 NEWTABLE                         R61 0 2
      588 GETTABLEKS                       R62 R55 K113 ["observeDebugData"]
      590 GETTABLEKS                       R63 R55 K114 ["observeActiveDebugTargetIdentifier"]
      592 SETLIST                          R61 R62 2 [1]
      594 CALL                             R59 2 1
      595 GETUPVAL                         R60 1
      596 GETTABLEKS                       R60 R60 K2 ["useCallback"]
      598 NEWCLOSURE                       R61 P8
      599 CAPTURE                          UPVAL U17
      600 CAPTURE                          VAL R1
      601 NEWTABLE                         R62 0 1
      603 GETTABLEKS                       R63 R1 K104 ["observeMap"]
      605 SETLIST                          R62 R63 1 [1]
      607 CALL                             R60 2 1
      608 GETUPVAL                         R61 19
      609 GETTABLEKS                       R61 R61 K37 ["useConsumer"]
      611 CALL                             R61 0 1
      612 GETUPVAL                         R62 20
      613 GETTABLEKS                       R62 R62 K115 ["useSignalState"]
      615 GETTABLEKS                       R63 R4 K116 ["observeSelectedGraphIsEphemeral"]
      617 CALL                             R62 1 1
      618 GETUPVAL                         R63 1
      619 GETTABLEKS                       R63 R63 K117 ["useMemo"]
      621 NEWCLOSURE                       R64 P9
      622 CAPTURE                          VAL R1
      623 CAPTURE                          VAL R2
      624 CAPTURE                          VAL R62
      625 CAPTURE                          VAL R61
      626 CAPTURE                          VAL R12
      627 CAPTURE                          VAL R14
      628 CAPTURE                          VAL R16
      629 CAPTURE                          VAL R15
      630 CAPTURE                          VAL R17
      631 CAPTURE                          VAL R18
      632 CAPTURE                          VAL R32
      633 CAPTURE                          VAL R33
      634 CAPTURE                          VAL R34
      635 CAPTURE                          VAL R22
      636 CAPTURE                          VAL R25
      637 CAPTURE                          VAL R24
      638 CAPTURE                          VAL R27
      639 CAPTURE                          VAL R28
      640 CAPTURE                          VAL R29
      641 CAPTURE                          VAL R30
      642 CAPTURE                          VAL R49
      643 CAPTURE                          VAL R21
      644 CAPTURE                          VAL R19
      645 CAPTURE                          VAL R35
      646 CAPTURE                          VAL R39
      647 CAPTURE                          UPVAL U11
      648 CAPTURE                          REF R40
      649 CAPTURE                          VAL R20
      650 CAPTURE                          VAL R41
      651 CAPTURE                          VAL R3
      652 CAPTURE                          VAL R56
      653 CAPTURE                          VAL R58
      654 CAPTURE                          UPVAL U18
      655 CAPTURE                          VAL R59
      656 CAPTURE                          VAL R60
      657 NEWTABLE                         R65 0 33
      659 MOVE                             R66 R1
      660 MOVE                             R67 R2
      661 MOVE                             R68 R61
      662 MOVE                             R69 R12
      663 MOVE                             R70 R14
      664 MOVE                             R71 R16
      665 MOVE                             R72 R15
      666 MOVE                             R73 R17
      667 MOVE                             R74 R18
      668 MOVE                             R75 R32
      669 MOVE                             R76 R33
      670 MOVE                             R77 R22
      671 MOVE                             R78 R25
      672 MOVE                             R79 R24
      673 MOVE                             R80 R27
      674 MOVE                             R81 R28
      675 SETLIST                          R65 R66 16 [1]
      677 MOVE                             R66 R29
      678 MOVE                             R67 R30
      679 MOVE                             R68 R49
      680 MOVE                             R69 R21
      681 MOVE                             R70 R19
      682 MOVE                             R71 R35
      683 MOVE                             R72 R39
      684 MOVE                             R73 R20
      685 MOVE                             R74 R41
      686 GETTABLEKS                       R75 R3 K99 ["observe"]
      688 MOVE                             R76 R56
      689 MOVE                             R77 R58
      690 MOVE                             R78 R59
      691 MOVE                             R79 R62
      692 MOVE                             R80 R60
      693 MOVE                             R81 R40
      694 SETLIST                          R65 R66 16 [17]
      696 MOVE                             R66 R34
      697 SETLIST                          R65 R66 1 [33]
      699 CALL                             R63 2 1
      700 GETUPVAL                         R64 1
      701 GETTABLEKS                       R64 R64 K118 ["createElement"]
      703 GETUPVAL                         R65 21
      704 GETTABLEKS                       R65 R65 K119 ["Provider"]
      706 DUPTABLE                         R66 K121 [{"value"}]
      707 SETTABLEKS                       R53 R66 K120 ["value"]
      709 DUPTABLE                         R67 K123 [{"ContextStack"}]
      710 GETUPVAL                         R68 1
      711 GETTABLEKS                       R68 R68 K118 ["createElement"]
      713 GETUPVAL                         R69 22
      714 GETTABLEKS                       R69 R69 K122 ["ContextStack"]
      716 DUPTABLE                         R70 K125 [{"providers"}]
      717 NEWTABLE                         R71 0 3
      719 GETUPVAL                         R72 1
      720 GETTABLEKS                       R72 R72 K118 ["createElement"]
      722 GETUPVAL                         R73 18
      723 GETTABLEKS                       R73 R73 K126 ["GraphContext"]
      725 GETTABLEKS                       R73 R73 K119 ["Provider"]
      727 DUPTABLE                         R74 K121 [{"value"}]
      728 SETTABLEKS                       R63 R74 K120 ["value"]
      730 CALL                             R72 2 1
      731 GETUPVAL                         R73 1
      732 GETTABLEKS                       R73 R73 K118 ["createElement"]
      734 GETUPVAL                         R74 23
      735 GETTABLEKS                       R74 R74 K127 ["UIDataModelProvider"]
      737 CALL                             R73 1 1
      738 GETUPVAL                         R74 1
      739 GETTABLEKS                       R74 R74 K118 ["createElement"]
      741 GETUPVAL                         R75 24
      742 GETTABLEKS                       R75 R75 K119 ["Provider"]
      744 DUPTABLE                         R76 K129 [{"timeRange"}]
      745 SETTABLEKS                       R7 R76 K128 ["timeRange"]
      747 CALL                             R74 2 -1
      748 SETLIST                          R71 R72 -1 [1]
      750 SETTABLEKS                       R71 R70 K124 ["providers"]
      752 GETTABLEKS                       R71 R0 K130 ["children"]
      754 CALL                             R68 3 1
      755 SETTABLEKS                       R68 R67 K122 ["ContextStack"]
      757 CALL                             R64 3 -1
      758 CLOSEUPVALS                      R40
      759 RETURN                           R64 -1

PROTO_108:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_109:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["CollectionService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 GETIMPORT                        R1 K1 [game]
        8 LOADK                            R3 K4 ["ReplicatedStorage"]
        9 NAMECALL                         R1 R1 K3 ["GetService"]
       11 CALL                             R1 2 1
       12 GETIMPORT                        R2 K1 [game]
       14 LOADK                            R4 K5 ["ServerStorage"]
       15 NAMECALL                         R2 R2 K3 ["GetService"]
       17 CALL                             R2 2 1
       18 LOADK                            R5 K6 ["RBX_ANIMSAVES"]
       19 NAMECALL                         R3 R2 K7 ["FindFirstChild"]
       21 CALL                             R3 2 1
       22 JUMPIF                           R3 ; [+2]
       23 LOADNIL                          R4
       24 RETURN                           R4 1
       25 GETIMPORT                        R4 K10 [Instance.new]
       27 LOADK                            R5 K11 ["Folder"]
       28 CALL                             R4 1 1
       29 LOADK                            R5 K12 ["AnimationGraphEditor"]
       30 SETTABLEKS                       R5 R4 K13 ["Name"]
       32 SETTABLEKS                       R1 R4 K14 ["Parent"]
       34 NEWTABLE                         R5 0 0
       36 LOADK                            R8 K15 ["AnimationEditor_AnimateScript"]
       37 NAMECALL                         R6 R0 K16 ["GetTagged"]
       39 CALL                             R6 2 3
       40 FORGPREP                         R6
       41 LOADNIL                          R11
       42 LOADNIL                          R12
       43 LOADK                            R15 K17 ["GraphName"]
       44 NAMECALL                         R13 R10 K18 ["GetAttribute"]
       46 CALL                             R13 2 1
       47 MOVE                             R11 R13
       48 LOADK                            R15 K19 ["CharacterName"]
       49 NAMECALL                         R13 R10 K18 ["GetAttribute"]
       51 CALL                             R13 2 1
       52 MOVE                             R12 R13
       53 JUMPIFNOT                        R11 ; [+30]
       54 JUMPIFEQKS                       R11 K20 [""] ; [+29]
       56 JUMPIFNOT                        R12 ; [+27]
       57 JUMPIFEQKS                       R12 K20 [""] ; [+26]
       59 MOVE                             R14 R12
       60 LOADK                            R15 K21 ["_"]
       61 MOVE                             R16 R11
       62 CONCAT                           R13 R14 R16
       63 GETTABLE                         R14 R5 R13
       64 JUMPIF                           R14 ; [+19]
       65 MOVE                             R16 R12
       66 NAMECALL                         R14 R3 K7 ["FindFirstChild"]
       68 CALL                             R14 2 1
       69 JUMPIFNOT                        R14 ; [+14]
       70 MOVE                             R17 R11
       71 NAMECALL                         R15 R14 K7 ["FindFirstChild"]
       73 CALL                             R15 2 1
       74 JUMPIFNOT                        R15 ; [+9]
       75 NAMECALL                         R16 R15 K22 ["Clone"]
       77 CALL                             R16 1 1
       78 SETTABLEKS                       R13 R16 K13 ["Name"]
       80 SETTABLEKS                       R4 R16 K14 ["Parent"]
       82 LOADB                            R17 1
       83 SETTABLE                         R17 R5 R13
       84 FORGLOOP                         R6 2 ; [-44]
       86 NEWCLOSURE                       R6 P0
       87 CAPTURE                          VAL R4
       88 RETURN                           R6 1

PROTO_110:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["IsServer"]
        3 CALL                             R0 1 1
        4 JUMPIF                           R0 ; [+2]
        5 LOADNIL                          R0
        6 RETURN                           R0 1
        7 GETUPVAL                         R0 1
        8 CALL                             R0 0 1
        9 RETURN                           R0 1

PROTO_111:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useEffect"]
        3 DUPCLOSURE                       R2 K1 [PROTO_110]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 0
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K2 ["createElement"]
       12 GETUPVAL                         R2 3
       13 MOVE                             R3 R0
       14 GETTABLEKS                       R4 R0 K3 ["children"]
       16 CALL                             R1 3 -1
       17 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["AnimationClipProvider"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["ChangeHistoryService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K9 ["RunService"]
       22 NAMECALL                         R3 R3 K7 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R0 K12 ["Contexts"]
       29 GETTABLEKS                       R5 R5 K13 ["AnimationPreviewClipsContext"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R0 K14 ["Util"]
       36 GETTABLEKS                       R6 R6 K15 ["Constants"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K11 [require]
       41 GETTABLEKS                       R7 R0 K12 ["Contexts"]
       43 GETTABLEKS                       R7 R7 K16 ["CreateGraphContext"]
       45 GETTABLEKS                       R7 R7 K17 ["ContextDefinition"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K11 [require]
       50 GETTABLEKS                       R8 R0 K12 ["Contexts"]
       52 GETTABLEKS                       R8 R8 K18 ["NativeGraphContext"]
       54 GETTABLEKS                       R8 R8 K19 ["FeatureMatchNodeUtils"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K11 [require]
       59 GETTABLEKS                       R9 R0 K20 ["Parent"]
       61 GETTABLEKS                       R9 R9 K21 ["Framework"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K11 [require]
       66 GETTABLEKS                       R10 R0 K12 ["Contexts"]
       68 GETTABLEKS                       R10 R10 K22 ["GraphDebugDataContext"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K11 [require]
       73 GETTABLEKS                       R11 R0 K12 ["Contexts"]
       75 GETTABLEKS                       R11 R11 K22 ["GraphDebugDataContext"]
       77 GETTABLEKS                       R11 R11 K23 ["GraphDebugDataUtils"]
       79 CALL                             R10 1 1
       80 GETIMPORT                        R11 K11 [require]
       82 GETTABLEKS                       R12 R0 K12 ["Contexts"]
       84 GETTABLEKS                       R12 R12 K24 ["GraphDirtyStateContext"]
       86 GETTABLEKS                       R12 R12 K25 ["GraphDirtyUtils"]
       88 CALL                             R11 1 1
       89 GETIMPORT                        R12 K11 [require]
       91 GETTABLEKS                       R13 R0 K12 ["Contexts"]
       93 GETTABLEKS                       R13 R13 K26 ["InstanceRegistryContext"]
       95 CALL                             R12 1 1
       96 GETIMPORT                        R13 K11 [require]
       98 GETTABLEKS                       R14 R0 K14 ["Util"]
      100 GETTABLEKS                       R14 R14 K27 ["Instances"]
      102 GETTABLEKS                       R14 R14 K28 ["InstanceSelectionRegistry"]
      104 CALL                             R13 1 1
      105 GETIMPORT                        R14 K11 [require]
      107 GETTABLEKS                       R15 R0 K12 ["Contexts"]
      109 GETTABLEKS                       R15 R15 K18 ["NativeGraphContext"]
      111 GETTABLEKS                       R15 R15 K29 ["NativeGraphUtils"]
      113 CALL                             R14 1 1
      114 GETIMPORT                        R15 K11 [require]
      116 GETTABLEKS                       R16 R0 K14 ["Util"]
      118 GETTABLEKS                       R16 R16 K30 ["Networking"]
      120 GETTABLEKS                       R16 R16 K31 ["NetworkUtils"]
      122 CALL                             R15 1 1
      123 GETIMPORT                        R16 K11 [require]
      125 GETTABLEKS                       R17 R0 K20 ["Parent"]
      127 GETTABLEKS                       R17 R17 K32 ["NodeGraphing"]
      129 CALL                             R16 1 1
      130 GETIMPORT                        R17 K11 [require]
      132 GETTABLEKS                       R18 R0 K12 ["Contexts"]
      134 GETTABLEKS                       R18 R18 K33 ["NodeSelectionContext"]
      136 CALL                             R17 1 1
      137 GETIMPORT                        R18 K11 [require]
      139 GETTABLEKS                       R19 R0 K34 ["NodeViewTypes"]
      141 CALL                             R18 1 1
      142 GETIMPORT                        R19 K11 [require]
      144 GETTABLEKS                       R20 R0 K12 ["Contexts"]
      146 GETTABLEKS                       R20 R20 K35 ["PasteHookContext"]
      148 CALL                             R19 1 1
      149 GETIMPORT                        R20 K11 [require]
      151 GETTABLEKS                       R21 R0 K20 ["Parent"]
      153 GETTABLEKS                       R21 R21 K36 ["React"]
      155 CALL                             R20 1 1
      156 GETIMPORT                        R21 K11 [require]
      158 GETTABLEKS                       R22 R0 K20 ["Parent"]
      160 GETTABLEKS                       R22 R22 K37 ["ReactUtils"]
      162 CALL                             R21 1 1
      163 GETIMPORT                        R22 K11 [require]
      165 GETTABLEKS                       R23 R0 K12 ["Contexts"]
      167 GETTABLEKS                       R23 R23 K38 ["SelectedGraphContext"]
      169 CALL                             R22 1 1
      170 GETIMPORT                        R23 K11 [require]
      172 GETTABLEKS                       R24 R0 K12 ["Contexts"]
      174 GETTABLEKS                       R24 R24 K39 ["SelectionServiceContext"]
      176 CALL                             R23 1 1
      177 GETIMPORT                        R24 K11 [require]
      179 GETTABLEKS                       R25 R0 K14 ["Util"]
      181 GETTABLEKS                       R25 R25 K40 ["Signals"]
      183 GETTABLEKS                       R25 R25 K41 ["Experimental"]
      185 GETTABLEKS                       R25 R25 K42 ["SignalExperimentalUtils"]
      187 CALL                             R24 1 1
      188 GETIMPORT                        R25 K11 [require]
      190 GETTABLEKS                       R26 R0 K20 ["Parent"]
      192 GETTABLEKS                       R26 R26 K40 ["Signals"]
      194 CALL                             R25 1 1
      195 GETIMPORT                        R26 K11 [require]
      197 GETTABLEKS                       R27 R0 K14 ["Util"]
      199 GETTABLEKS                       R27 R27 K40 ["Signals"]
      201 GETTABLEKS                       R27 R27 K41 ["Experimental"]
      203 GETTABLEKS                       R27 R27 K42 ["SignalExperimentalUtils"]
      205 CALL                             R26 1 1
      206 GETIMPORT                        R27 K11 [require]
      208 GETTABLEKS                       R28 R0 K14 ["Util"]
      210 GETTABLEKS                       R28 R28 K40 ["Signals"]
      212 GETTABLEKS                       R28 R28 K43 ["SignalsInstanceUtils"]
      214 CALL                             R27 1 1
      215 GETIMPORT                        R28 K11 [require]
      217 GETTABLEKS                       R29 R0 K20 ["Parent"]
      219 GETTABLEKS                       R29 R29 K44 ["SignalsReact"]
      221 CALL                             R28 1 1
      222 GETIMPORT                        R29 K11 [require]
      224 GETTABLEKS                       R30 R0 K12 ["Contexts"]
      226 GETTABLEKS                       R30 R30 K45 ["SpotlightedNodeContext"]
      228 CALL                             R29 1 1
      229 GETIMPORT                        R30 K11 [require]
      231 GETTABLEKS                       R31 R0 K46 ["Components"]
      233 GETTABLEKS                       R31 R31 K47 ["NodeView"]
      235 GETTABLEKS                       R31 R31 K48 ["StateMachine"]
      237 GETTABLEKS                       R31 R31 K49 ["StateMachineMaterializer"]
      239 CALL                             R30 1 1
      240 GETIMPORT                        R31 K11 [require]
      242 GETTABLEKS                       R32 R0 K12 ["Contexts"]
      244 GETTABLEKS                       R32 R32 K50 ["TimeRangeContext"]
      246 CALL                             R31 1 1
      247 GETIMPORT                        R32 K11 [require]
      249 GETTABLEKS                       R33 R0 K51 ["Flags"]
      251 GETTABLEKS                       R33 R33 K52 ["getFFlagAnimGraphUIDisallowParameterNodeDeletionOnNodeDelete"]
      253 CALL                             R32 1 1
      254 GETIMPORT                        R33 K11 [require]
      256 GETTABLEKS                       R34 R0 K51 ["Flags"]
      258 GETTABLEKS                       R34 R34 K53 ["getFFlagAnimGraphUIEnableExpressionNodes"]
      260 CALL                             R33 1 1
      261 GETIMPORT                        R34 K11 [require]
      263 GETTABLEKS                       R35 R0 K51 ["Flags"]
      265 GETTABLEKS                       R35 R35 K54 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
      267 CALL                             R34 1 1
      268 GETIMPORT                        R35 K11 [require]
      270 GETTABLEKS                       R36 R0 K51 ["Flags"]
      272 GETTABLEKS                       R36 R36 K55 ["getFFlagAnimGraphUIEnableValueNodes"]
      274 CALL                             R35 1 1
      275 GETIMPORT                        R36 K11 [require]
      277 GETTABLEKS                       R37 R0 K51 ["Flags"]
      279 GETTABLEKS                       R37 R37 K56 ["getFFlagAnimGraphUIInputIds"]
      281 CALL                             R36 1 1
      282 GETIMPORT                        R37 K11 [require]
      284 GETTABLEKS                       R38 R0 K51 ["Flags"]
      286 GETTABLEKS                       R38 R38 K57 ["getFFlagAnimGraphUI_BatchInputPinPropertyWrites"]
      288 CALL                             R37 1 1
      289 GETIMPORT                        R38 K11 [require]
      291 GETTABLEKS                       R39 R0 K51 ["Flags"]
      293 GETTABLEKS                       R39 R39 K58 ["getFFlagAnimGraphUI_ClipVersionSelection"]
      295 CALL                             R38 1 1
      296 GETIMPORT                        R39 K11 [require]
      298 GETTABLEKS                       R40 R0 K51 ["Flags"]
      300 GETTABLEKS                       R40 R40 K59 ["getFFlagAnimGraphUI_FixUndoHistory"]
      302 CALL                             R39 1 1
      303 GETIMPORT                        R40 K11 [require]
      305 GETTABLEKS                       R41 R0 K51 ["Flags"]
      307 GETTABLEKS                       R41 R41 K60 ["getFFlagAnimGraphUI_InPlacePreviewEdits"]
      309 CALL                             R40 1 1
      310 GETIMPORT                        R41 K11 [require]
      312 GETTABLEKS                       R42 R0 K51 ["Flags"]
      314 GETTABLEKS                       R42 R42 K61 ["getFFlagAnimGraphUI_KeepDynamicInputOnNodeDelete"]
      316 CALL                             R41 1 1
      317 GETIMPORT                        R42 K11 [require]
      319 GETTABLEKS                       R43 R0 K51 ["Flags"]
      321 GETTABLEKS                       R43 R43 K62 ["getFFlagAnimGraphUI_Localization2"]
      323 CALL                             R42 1 1
      324 GETIMPORT                        R43 K11 [require]
      326 GETTABLEKS                       R44 R0 K51 ["Flags"]
      328 GETTABLEKS                       R44 R44 K63 ["getFFlagAnimGraphUI_NoDuplicateGraphOutputOnInsert"]
      330 CALL                             R43 1 1
      331 GETIMPORT                        R44 K11 [require]
      333 GETTABLEKS                       R45 R0 K51 ["Flags"]
      335 GETTABLEKS                       R45 R45 K64 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
      337 CALL                             R44 1 1
      338 GETIMPORT                        R45 K11 [require]
      340 GETTABLEKS                       R46 R0 K14 ["Util"]
      342 GETTABLEKS                       R46 R46 K65 ["parseAnimationNodeType"]
      344 CALL                             R45 1 1
      345 GETIMPORT                        R46 K11 [require]
      347 GETTABLEKS                       R47 R0 K14 ["Util"]
      349 GETTABLEKS                       R47 R47 K66 ["sanitizeParameterNames"]
      351 CALL                             R46 1 1
      352 GETIMPORT                        R47 K11 [require]
      354 GETTABLEKS                       R48 R0 K46 ["Components"]
      356 GETTABLEKS                       R48 R48 K47 ["NodeView"]
      358 GETTABLEKS                       R48 R48 K48 ["StateMachine"]
      360 GETTABLEKS                       R48 R48 K67 ["supportsStateMachineNode"]
      362 CALL                             R47 1 1
      363 GETIMPORT                        R48 K11 [require]
      365 GETIMPORT                        R49 K1 [script]
      367 GETTABLEKS                       R49 R49 K68 ["useGraphAnalytics"]
      369 CALL                             R48 1 1
      370 GETIMPORT                        R49 K11 [require]
      372 GETTABLEKS                       R50 R0 K69 ["Hooks"]
      374 GETTABLEKS                       R50 R50 K70 ["useNodeDefinitionDestroyHelper"]
      376 CALL                             R49 1 1
      377 GETIMPORT                        R50 K11 [require]
      379 GETTABLEKS                       R51 R0 K69 ["Hooks"]
      381 GETTABLEKS                       R51 R51 K71 ["useObserveNodeSelection"]
      383 CALL                             R50 1 1
      384 GETIMPORT                        R51 K11 [require]
      386 GETTABLEKS                       R52 R0 K69 ["Hooks"]
      388 GETTABLEKS                       R52 R52 K72 ["useParameterDestroyHelper"]
      390 CALL                             R51 1 1
      391 GETIMPORT                        R52 K11 [require]
      393 GETTABLEKS                       R53 R0 K69 ["Hooks"]
      395 GETTABLEKS                       R53 R53 K73 ["useSignalDispatcher"]
      397 CALL                             R52 1 1
      398 GETIMPORT                        R53 K11 [require]
      400 GETTABLEKS                       R54 R0 K69 ["Hooks"]
      402 GETTABLEKS                       R54 R54 K74 ["useValueNodeDestroyHelper"]
      404 CALL                             R53 1 1
      405 NEWTABLE                         R54 64 0
      407 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      409 LOADK                            R56 K76 ["observeGraphNodeMap"]
      410 CALL                             R55 1 1
      411 SETTABLEKS                       R55 R54 K76 ["observeGraphNodeMap"]
      413 GETIMPORT                        R55 K79 [Rect.new]
      415 LOADN                            R56 0
      416 LOADN                            R57 0
      417 LOADN                            R58 0
      418 LOADN                            R59 0
      419 CALL                             R55 4 1
      420 SETTABLEKS                       R55 R54 K80 ["graphRect"]
      422 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      424 LOADK                            R56 K81 ["reorderPinsAsync"]
      425 CALL                             R55 1 1
      426 SETTABLEKS                       R55 R54 K81 ["reorderPinsAsync"]
      428 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      430 LOADK                            R56 K82 ["createNodeAsync"]
      431 CALL                             R55 1 1
      432 SETTABLEKS                       R55 R54 K82 ["createNodeAsync"]
      434 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      436 LOADK                            R56 K83 ["createParameterAsync"]
      437 CALL                             R55 1 1
      438 SETTABLEKS                       R55 R54 K83 ["createParameterAsync"]
      440 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      442 LOADK                            R56 K84 ["createConnectedParameterAsync"]
      443 CALL                             R55 1 1
      444 SETTABLEKS                       R55 R54 K84 ["createConnectedParameterAsync"]
      446 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      448 LOADK                            R56 K85 ["createExistingParameterAsync"]
      449 CALL                             R55 1 1
      450 SETTABLEKS                       R55 R54 K85 ["createExistingParameterAsync"]
      452 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      454 LOADK                            R56 K86 ["selectAllParameterNodesWithNameAsync"]
      455 CALL                             R55 1 1
      456 SETTABLEKS                       R55 R54 K86 ["selectAllParameterNodesWithNameAsync"]
      458 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      460 LOADK                            R56 K87 ["selectNodesAsync"]
      461 CALL                             R55 1 1
      462 SETTABLEKS                       R55 R54 K87 ["selectNodesAsync"]
      464 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      466 LOADK                            R56 K88 ["selectNodesFromRectAsync"]
      467 CALL                             R55 1 1
      468 SETTABLEKS                       R55 R54 K88 ["selectNodesFromRectAsync"]
      470 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      472 LOADK                            R56 K89 ["removeSelectedNodesAsync"]
      473 CALL                             R55 1 1
      474 SETTABLEKS                       R55 R54 K89 ["removeSelectedNodesAsync"]
      476 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      478 LOADK                            R56 K90 ["duplicateSelectedNodesAsync"]
      479 CALL                             R55 1 1
      480 SETTABLEKS                       R55 R54 K90 ["duplicateSelectedNodesAsync"]
      482 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      484 LOADK                            R56 K91 ["selectAllNodesAsync"]
      485 CALL                             R55 1 1
      486 SETTABLEKS                       R55 R54 K91 ["selectAllNodesAsync"]
      488 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      490 LOADK                            R56 K92 ["clearNodeSelectionAsync"]
      491 CALL                             R55 1 1
      492 SETTABLEKS                       R55 R54 K92 ["clearNodeSelectionAsync"]
      494 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      496 LOADK                            R56 K93 ["copySelectedNodesAsync"]
      497 CALL                             R55 1 1
      498 SETTABLEKS                       R55 R54 K93 ["copySelectedNodesAsync"]
      500 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      502 LOADK                            R56 K94 ["cutSelectedNodesAsync"]
      503 CALL                             R55 1 1
      504 SETTABLEKS                       R55 R54 K94 ["cutSelectedNodesAsync"]
      506 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      508 LOADK                            R56 K95 ["pasteNodesAsync"]
      509 CALL                             R55 1 1
      510 SETTABLEKS                       R55 R54 K95 ["pasteNodesAsync"]
      512 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      514 LOADK                            R56 K96 ["setNodePositionsAsync"]
      515 CALL                             R55 1 1
      516 SETTABLEKS                       R55 R54 K96 ["setNodePositionsAsync"]
      518 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      520 LOADK                            R56 K97 ["setNodeSizeAsync"]
      521 CALL                             R55 1 1
      522 SETTABLEKS                       R55 R54 K97 ["setNodeSizeAsync"]
      524 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      526 LOADK                            R56 K98 ["deleteNodeInput"]
      527 CALL                             R55 1 1
      528 SETTABLEKS                       R55 R54 K98 ["deleteNodeInput"]
      530 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      532 LOADK                            R56 K99 ["renameNodeInputAsync"]
      533 CALL                             R55 1 1
      534 SETTABLEKS                       R55 R54 K99 ["renameNodeInputAsync"]
      536 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      538 LOADK                            R56 K100 ["removeNodeInputConnectionAsync"]
      539 CALL                             R55 1 1
      540 SETTABLEKS                       R55 R54 K100 ["removeNodeInputConnectionAsync"]
      542 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      544 LOADK                            R56 K101 ["removeNodeOutputConnectionAsync"]
      545 CALL                             R55 1 1
      546 SETTABLEKS                       R55 R54 K101 ["removeNodeOutputConnectionAsync"]
      548 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      550 LOADK                            R56 K102 ["breakNodeConnectionsAsync"]
      551 CALL                             R55 1 1
      552 SETTABLEKS                       R55 R54 K102 ["breakNodeConnectionsAsync"]
      554 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      556 LOADK                            R56 K103 ["removeParameterAsync"]
      557 CALL                             R55 1 1
      558 SETTABLEKS                       R55 R54 K103 ["removeParameterAsync"]
      560 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      562 LOADK                            R56 K104 ["renameNodeAsync"]
      563 CALL                             R55 1 1
      564 SETTABLEKS                       R55 R54 K104 ["renameNodeAsync"]
      566 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      568 LOADK                            R56 K105 ["renameParameterAsync"]
      569 CALL                             R55 1 1
      570 SETTABLEKS                       R55 R54 K105 ["renameParameterAsync"]
      572 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      574 LOADK                            R56 K106 ["deleteNodeInstanceAsync"]
      575 CALL                             R55 1 1
      576 SETTABLEKS                       R55 R54 K106 ["deleteNodeInstanceAsync"]
      578 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      580 LOADK                            R56 K107 ["showNodeInExplorerAsync"]
      581 CALL                             R55 1 1
      582 SETTABLEKS                       R55 R54 K107 ["showNodeInExplorerAsync"]
      584 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      586 LOADK                            R56 K108 ["setNewConnection"]
      587 CALL                             R55 1 1
      588 SETTABLEKS                       R55 R54 K109 ["setNodeConnectionAsync"]
      590 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      592 LOADK                            R56 K110 ["setCollapsedAsync"]
      593 CALL                             R55 1 1
      594 SETTABLEKS                       R55 R54 K110 ["setCollapsedAsync"]
      596 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      598 LOADK                            R56 K111 ["setNodePropertyAsync"]
      599 CALL                             R55 1 1
      600 SETTABLEKS                       R55 R54 K111 ["setNodePropertyAsync"]
      602 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      604 LOADK                            R56 K112 ["setNodePropertiesAsync"]
      605 CALL                             R55 1 1
      606 SETTABLEKS                       R55 R54 K112 ["setNodePropertiesAsync"]
      608 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      610 LOADK                            R56 K113 ["setPropertiesOfNodesAsync"]
      611 CALL                             R55 1 1
      612 SETTABLEKS                       R55 R54 K113 ["setPropertiesOfNodesAsync"]
      614 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      616 LOADK                            R56 K114 ["setInputPinNodePropertyAsync"]
      617 CALL                             R55 1 1
      618 SETTABLEKS                       R55 R54 K114 ["setInputPinNodePropertyAsync"]
      620 MOVE                             R56 R37
      621 CALL                             R56 0 1
      622 JUMPIFNOT                        R56 ; [+5]
      623 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      625 LOADK                            R56 K115 ["setInputPinNodePropertiesAsync"]
      626 CALL                             R55 1 1
      627 JUMP                             ; [+1]
      628 LOADNIL                          R55
      629 SETTABLEKS                       R55 R54 K115 ["setInputPinNodePropertiesAsync"]
      631 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      633 LOADK                            R56 K116 ["setParameterNodeTypeAsync"]
      634 CALL                             R55 1 1
      635 SETTABLEKS                       R55 R54 K116 ["setParameterNodeTypeAsync"]
      637 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      639 LOADK                            R56 K117 ["setExpressionNodeValueAsync"]
      640 CALL                             R55 1 1
      641 SETTABLEKS                       R55 R54 K117 ["setExpressionNodeValueAsync"]
      643 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      645 LOADK                            R56 K118 ["hasGraphOutput"]
      646 CALL                             R55 1 1
      647 SETTABLEKS                       R55 R54 K118 ["hasGraphOutput"]
      649 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      651 LOADK                            R56 K119 ["observeGraphNodeById"]
      652 CALL                             R55 1 1
      653 SETTABLEKS                       R55 R54 K119 ["observeGraphNodeById"]
      655 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      657 LOADK                            R56 K120 ["observeNodeRenderInfoById"]
      658 CALL                             R55 1 1
      659 SETTABLEKS                       R55 R54 K120 ["observeNodeRenderInfoById"]
      661 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      663 LOADK                            R56 K121 ["observeRenderInfoMap"]
      664 CALL                             R55 1 1
      665 SETTABLEKS                       R55 R54 K121 ["observeRenderInfoMap"]
      667 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      669 LOADK                            R56 K122 ["observeNodePropsById"]
      670 CALL                             R55 1 1
      671 SETTABLEKS                       R55 R54 K122 ["observeNodePropsById"]
      673 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      675 LOADK                            R56 K123 ["observeExpressionNodes"]
      676 CALL                             R55 1 1
      677 SETTABLEKS                       R55 R54 K123 ["observeExpressionNodes"]
      679 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      681 LOADK                            R56 K124 ["getAllClipNodesAsync"]
      682 CALL                             R55 1 1
      683 SETTABLEKS                       R55 R54 K124 ["getAllClipNodesAsync"]
      685 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      687 LOADK                            R56 K125 ["beginUndoTransaction"]
      688 CALL                             R55 1 1
      689 SETTABLEKS                       R55 R54 K125 ["beginUndoTransaction"]
      691 GETTABLEKS                       R55 R21 K75 ["createUnimplemented"]
      693 LOADK                            R56 K126 ["finishUndoTransaction"]
      694 CALL                             R55 1 1
      695 SETTABLEKS                       R55 R54 K126 ["finishUndoTransaction"]
      697 LOADNIL                          R55
      698 SETTABLEKS                       R55 R54 K127 ["sourceAssetId"]
      700 LOADNIL                          R55
      701 SETTABLEKS                       R55 R54 K128 ["selectedGraphKey"]
      703 GETTABLEKS                       R55 R20 K129 ["createContext"]
      705 MOVE                             R56 R54
      706 CALL                             R55 1 1
      707 DUPTABLE                         R56 K148 [{["GRAPH_PAYLOAD_MAP"] = "NativeGraphContext_GraphPayloadMap", ["GRAPH_RENDER_INFO"] = "NativeGraphContext_GraphRenderInfo", ["GRAPH_NODE_PROPS"] = "NativeGraphContext_GraphNodeProps", ["TIME_RANGE"] = "NativeGraphContext_TimeRange", ["GRAPH_PAYLOAD_GRAPH_RECT"] = "NativeGraphContext_GraphPayloadGraphRect", ["SOURCE_ASSET_ID"] = "NativeGraphContext_SourceAssetId", ["SELECTED_GRAPH_KEY"] = "NativeGraphContext_SelectedGraphKey", ["UNDO_TRANSACTION"] = "NativeGraphContext_UndoTransaction", ["EXPRESSION_NODES"] = "NativeGraphContext_ExpressionNodes"}]
      708 NEWTABLE                         R57 64 0
      710 LOADK                            R58 K149 ["NativeGraphContext_CreateNode"]
      711 SETTABLEKS                       R58 R57 K150 ["CREATE_NODE"]
      713 LOADK                            R58 K151 ["NativeGraphContext_CreateParameterAsync"]
      714 SETTABLEKS                       R58 R57 K152 ["CREATE_PARAMETER"]
      716 LOADK                            R58 K153 ["NativeGraphContext_CreateConnectedParameterAsync"]
      717 SETTABLEKS                       R58 R57 K154 ["CREATE_CONNECTED_PARAMETER"]
      719 LOADK                            R58 K155 ["NativeGraphContext_CreateExistingParameterAsync"]
      720 SETTABLEKS                       R58 R57 K156 ["CREATE_EXISTING_PARAMETER"]
      722 LOADK                            R58 K157 ["NativeGraphContext_getAllClipNodesAsync"]
      723 SETTABLEKS                       R58 R57 K158 ["GET_ALL_CLIP_NODES"]
      725 LOADK                            R58 K159 ["NativeGraphContext_GetSelectedGraphInstance"]
      726 SETTABLEKS                       R58 R57 K160 ["GET_SELECTED_GRAPH_INSTANCE"]
      728 LOADK                            R58 K161 ["NativeGraphContext_SetNodeConnectionAsync"]
      729 SETTABLEKS                       R58 R57 K162 ["SET_NODE_CONNECTION"]
      731 LOADK                            R58 K163 ["NativeGraphContext_setNodePropertyAsync"]
      732 SETTABLEKS                       R58 R57 K164 ["SET_NODE_PROPERTY"]
      734 LOADK                            R58 K165 ["NativeGraphContext_setNodePropertiesAsync"]
      735 SETTABLEKS                       R58 R57 K166 ["SET_NODE_PROPERTIES"]
      737 LOADK                            R58 K167 ["NativeGraphContext_setPropertiesOfNodesAsync"]
      738 SETTABLEKS                       R58 R57 K168 ["SET_PROPERTIES_OF_NODES"]
      740 LOADK                            R58 K169 ["NativeGraphContext_SetInputPinNodePropertyAsync"]
      741 SETTABLEKS                       R58 R57 K170 ["SET_INPUT_PIN_NODE_PROPERTY"]
      743 MOVE                             R59 R37
      744 CALL                             R59 0 1
      745 JUMPIFNOT                        R59 ; [+2]
      746 LOADK                            R58 K171 ["NativeGraphContext_SetInputPinNodePropertiesAsync"]
      747 JUMP                             ; [+1]
      748 LOADNIL                          R58
      749 SETTABLEKS                       R58 R57 K172 ["SET_INPUT_PIN_NODE_PROPERTIES"]
      751 LOADK                            R58 K173 ["NativeGraphContext_ReorderPinsAsync"]
      752 SETTABLEKS                       R58 R57 K174 ["REORDER_PINS"]
      754 LOADK                            R58 K175 ["NativeGraphContext_DeleteNodeInput"]
      755 SETTABLEKS                       R58 R57 K176 ["DELETE_NODE_INPUT"]
      757 LOADK                            R58 K177 ["NativeGraphContext_RenameNodeInput"]
      758 SETTABLEKS                       R58 R57 K178 ["RENAME_NODE_INPUT"]
      760 LOADK                            R58 K179 ["NativeGraphContext_RemoveNodeInputConnection"]
      761 SETTABLEKS                       R58 R57 K180 ["REMOVE_NODE_INPUT_CONNECTION"]
      763 LOADK                            R58 K181 ["NativeGraphContext_RemoveNodeOutputConnectionAsync"]
      764 SETTABLEKS                       R58 R57 K182 ["REMOVE_NODE_OUTPUT_CONNECTION"]
      766 LOADK                            R58 K183 ["NativeGraphContext_RemoveParameterAsync"]
      767 SETTABLEKS                       R58 R57 K184 ["REMOVE_PARAMETER"]
      769 LOADK                            R58 K185 ["NativeGraphContext_RenameNodeAsync"]
      770 SETTABLEKS                       R58 R57 K186 ["RENAME_NODE"]
      772 LOADK                            R58 K187 ["NativeGraphContext_RenameParameterAsync"]
      773 SETTABLEKS                       R58 R57 K188 ["RENAME_PARAMETER"]
      775 LOADK                            R58 K189 ["NativeGraphContext_DeleteNodeInstanceAsync"]
      776 SETTABLEKS                       R58 R57 K190 ["DELETE_NODE_INSTANCE"]
      778 LOADK                            R58 K191 ["NativeGraphContext_ShowNodeInExplorer"]
      779 SETTABLEKS                       R58 R57 K192 ["SHOW_NODE_IN_EXPLORER"]
      781 LOADK                            R58 K193 ["NativeGraphContext_SetNodeSizeAsync"]
      782 SETTABLEKS                       R58 R57 K194 ["SET_NODE_SIZE"]
      784 LOADK                            R58 K195 ["NativeGraphContext_SetCollapsedAsync"]
      785 SETTABLEKS                       R58 R57 K196 ["SET_COLLAPSED"]
      787 LOADK                            R58 K197 ["NativeGraphContext_SetNodePositionsAsync"]
      788 SETTABLEKS                       R58 R57 K198 ["SET_NODE_POSITIONS"]
      790 LOADK                            R58 K199 ["NativeGraphContext_SetParameterNodeTypeAsync"]
      791 SETTABLEKS                       R58 R57 K200 ["SET_PARAMETER_NODE_TYPE"]
      793 LOADK                            R58 K201 ["NativeGraphContext_SelectAllParameterNodesWithNameAsync"]
      794 SETTABLEKS                       R58 R57 K202 ["SELECT_ALL_PARAMETER_NODES_WITH_NAME"]
      796 LOADK                            R58 K203 ["NativeGraphContext_SelectNodes"]
      797 SETTABLEKS                       R58 R57 K204 ["SELECT_NODES"]
      799 LOADK                            R58 K205 ["NativeGraphContext_SelectNodesFromRect"]
      800 SETTABLEKS                       R58 R57 K206 ["SELECT_NODES_FROM_RECT"]
      802 LOADK                            R58 K207 ["NativeGraphContext_DuplicateSelectedNodes"]
      803 SETTABLEKS                       R58 R57 K208 ["DUPLICATE_SELECTED_NODES"]
      805 LOADK                            R58 K209 ["NativeGraphContext_SelectAllNodes"]
      806 SETTABLEKS                       R58 R57 K210 ["SELECT_ALL_NODES"]
      808 LOADK                            R58 K211 ["NativeGraphContext_ClearNodeSelection"]
      809 SETTABLEKS                       R58 R57 K212 ["CLEAR_NODE_SELECTION"]
      811 LOADK                            R58 K213 ["NativeGraphContext_CopySelectedNodes"]
      812 SETTABLEKS                       R58 R57 K214 ["COPY_SELECTED_NODES"]
      814 LOADK                            R58 K215 ["NativeGraphContext_CutSelectedNodes"]
      815 SETTABLEKS                       R58 R57 K216 ["CUT_SELECTED_NODES"]
      817 LOADK                            R58 K217 ["NativeGraphContext_PasteNodes"]
      818 SETTABLEKS                       R58 R57 K218 ["PASTE_NODES"]
      820 LOADK                            R58 K219 ["NativeGraphContext_beginUndoTransaction"]
      821 SETTABLEKS                       R58 R57 K220 ["BEGIN_UNDO_TRANSACTION"]
      823 LOADK                            R58 K221 ["NativeGraphContext_finishUndoTransaction"]
      824 SETTABLEKS                       R58 R57 K222 ["FINISH_UNDO_TRANSACTION"]
      826 LOADK                            R58 K223 ["NativeGraphContext_SetExpressionNodeValueAsync"]
      827 SETTABLEKS                       R58 R57 K224 ["SET_EXPRESSION_NODE_VALUE"]
      829 GETTABLEKS                       R58 R15 K225 ["createBoundAction"]
      831 LOADK                            R59 K226 ["NativeGraphContext_createNode"]
      832 CALL                             R58 1 1
      833 GETTABLEKS                       R59 R15 K225 ["createBoundAction"]
      835 LOADK                            R60 K227 ["NativeGraphContext_setZIndex"]
      836 CALL                             R59 1 1
      837 GETTABLEKS                       R60 R15 K225 ["createBoundAction"]
      839 LOADK                            R61 K228 ["NativeGraphContext_setViewState"]
      840 CALL                             R60 1 1
      841 GETTABLEKS                       R61 R15 K225 ["createBoundAction"]
      843 LOADK                            R62 K229 ["NativeGraphContext_removeNodes"]
      844 CALL                             R61 1 1
      845 GETTABLEKS                       R62 R15 K225 ["createBoundAction"]
      847 LOADK                            R63 K230 ["NativeGraphContext_breakNodeConnections"]
      848 CALL                             R62 1 1
      849 DUPCLOSURE                       R63 K231 [PROTO_0]
      850 DUPCLOSURE                       R64 K232 [PROTO_2]
      851 CAPTURE                          VAL R20
      852 DUPCLOSURE                       R65 K233 [PROTO_85]
      853 CAPTURE                          VAL R8
      854 CAPTURE                          VAL R52
      855 CAPTURE                          VAL R20
      856 CAPTURE                          VAL R17
      857 CAPTURE                          VAL R23
      858 CAPTURE                          VAL R19
      859 CAPTURE                          VAL R22
      860 CAPTURE                          VAL R6
      861 CAPTURE                          VAL R50
      862 CAPTURE                          VAL R13
      863 CAPTURE                          VAL R48
      864 CAPTURE                          VAL R12
      865 CAPTURE                          VAL R25
      866 CAPTURE                          VAL R14
      867 CAPTURE                          VAL R21
      868 CAPTURE                          VAL R39
      869 CAPTURE                          VAL R2
      870 CAPTURE                          VAL R11
      871 CAPTURE                          VAL R34
      872 CAPTURE                          VAL R28
      873 CAPTURE                          VAL R45
      874 CAPTURE                          VAL R43
      875 CAPTURE                          VAL R16
      876 CAPTURE                          VAL R27
      877 CAPTURE                          VAL R44
      878 CAPTURE                          VAL R47
      879 CAPTURE                          VAL R30
      880 CAPTURE                          VAL R36
      881 CAPTURE                          VAL R1
      882 CAPTURE                          VAL R58
      883 CAPTURE                          VAL R63
      884 CAPTURE                          VAL R61
      885 CAPTURE                          VAL R15
      886 CAPTURE                          VAL R57
      887 CAPTURE                          VAL R32
      888 CAPTURE                          VAL R5
      889 CAPTURE                          VAL R33
      890 CAPTURE                          VAL R49
      891 CAPTURE                          VAL R51
      892 CAPTURE                          VAL R53
      893 CAPTURE                          VAL R62
      894 CAPTURE                          VAL R7
      895 CAPTURE                          VAL R35
      896 CAPTURE                          VAL R38
      897 CAPTURE                          VAL R37
      898 CAPTURE                          VAL R42
      899 CAPTURE                          VAL R46
      900 CAPTURE                          VAL R41
      901 CAPTURE                          VAL R64
      902 CAPTURE                          VAL R54
      903 CAPTURE                          VAL R40
      904 CAPTURE                          VAL R24
      905 CAPTURE                          VAL R59
      906 CAPTURE                          VAL R60
      907 CAPTURE                          VAL R55
      908 CAPTURE                          VAL R31
      909 CAPTURE                          VAL R4
      910 DUPCLOSURE                       R66 K234 [PROTO_107]
      911 CAPTURE                          VAL R52
      912 CAPTURE                          VAL R20
      913 CAPTURE                          VAL R22
      914 CAPTURE                          VAL R15
      915 CAPTURE                          VAL R64
      916 CAPTURE                          VAL R57
      917 CAPTURE                          VAL R62
      918 CAPTURE                          VAL R59
      919 CAPTURE                          VAL R34
      920 CAPTURE                          VAL R60
      921 CAPTURE                          VAL R38
      922 CAPTURE                          VAL R37
      923 CAPTURE                          VAL R61
      924 CAPTURE                          VAL R54
      925 CAPTURE                          VAL R9
      926 CAPTURE                          VAL R27
      927 CAPTURE                          VAL R26
      928 CAPTURE                          VAL R24
      929 CAPTURE                          VAL R16
      930 CAPTURE                          VAL R58
      931 CAPTURE                          VAL R28
      932 CAPTURE                          VAL R55
      933 CAPTURE                          VAL R21
      934 CAPTURE                          VAL R29
      935 CAPTURE                          VAL R31
      936 DUPCLOSURE                       R67 K235 [PROTO_109]
      937 DUPCLOSURE                       R68 K236 [PROTO_111]
      938 CAPTURE                          VAL R20
      939 CAPTURE                          VAL R3
      940 CAPTURE                          VAL R67
      941 CAPTURE                          VAL R65
      942 DUPTABLE                         R69 K242 [{"Context", "EditableDataModelProvider", "PreviewDataModelProvider", "UIDataModelProvider", "_setupEditorFolderForPreview"}]
      943 SETTABLEKS                       R55 R69 K237 ["Context"]
      945 SETTABLEKS                       R65 R69 K238 ["EditableDataModelProvider"]
      947 SETTABLEKS                       R68 R69 K239 ["PreviewDataModelProvider"]
      949 SETTABLEKS                       R66 R69 K240 ["UIDataModelProvider"]
      951 SETTABLEKS                       R67 R69 K241 ["_setupEditorFolderForPreview"]
      953 RETURN                           R69 1
