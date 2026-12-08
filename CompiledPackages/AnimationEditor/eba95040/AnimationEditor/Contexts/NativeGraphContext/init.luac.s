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
        0 GETUPVAL                         R3 0
        1 LOADK                            R5 K0 ["NativeGraphContext"]
        2 LOADK                            R6 K1 ["setInputPinNodePropertyAsync"]
        3 NAMECALL                         R3 R3 K2 ["TryBeginRecording"]
        5 CALL                             R3 3 1
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R6 R0 K3 ["inputNodeId"]
        9 NAMECALL                         R4 R4 K4 ["idToInstance"]
       11 CALL                             R4 2 1
       12 JUMPIFNOT                        R4 ; [+29]
       13 LOADK                            R7 K5 ["AnimationNodeDefinition"]
       14 NAMECALL                         R5 R4 K6 ["IsA"]
       16 CALL                             R5 2 1
       17 JUMPIFNOT                        R5 ; [+24]
       18 GETTABLEKS                       R7 R0 K7 ["inputNodePinId"]
       20 NAMECALL                         R5 R4 K8 ["FindFirstChild"]
       22 CALL                             R5 2 1
       23 JUMPIFNOT                        R5 ; [+11]
       24 LOADK                            R8 K9 ["ObjectValue"]
       25 NAMECALL                         R6 R5 K6 ["IsA"]
       27 CALL                             R6 2 1
       28 JUMPIFNOT                        R6 ; [+6]
       29 MOVE                             R8 R1
       30 MOVE                             R9 R2
       31 NAMECALL                         R6 R5 K10 ["SetAttribute"]
       33 CALL                             R6 3 0
       34 JUMP                             ; [+13]
       35 GETIMPORT                        R6 K12 [warn]
       37 LOADK                            R7 K13 ["Output pin not found or not an ObjectValue:"]
       38 GETTABLEKS                       R8 R0 K7 ["inputNodePinId"]
       40 CALL                             R6 2 0
       41 JUMP                             ; [+6]
       42 GETIMPORT                        R5 K12 [warn]
       44 LOADK                            R6 K14 ["Node instance not found for nodeId:"]
       45 GETTABLEKS                       R7 R0 K15 ["outputNodeId"]
       47 CALL                             R5 2 0
       48 GETUPVAL                         R5 2
       49 CALL                             R5 0 1
       50 JUMPIFNOT                        R5 ; [+5]
       51 GETUPVAL                         R5 3
       52 GETTABLEKS                       R5 R5 K16 ["markDirtyFromChild"]
       54 MOVE                             R6 R4
       55 CALL                             R5 1 0
       56 JUMPIFNOT                        R3 ; [+7]
       57 GETUPVAL                         R5 0
       58 MOVE                             R7 R3
       59 GETIMPORT                        R8 K20 [Enum.FinishRecordingOperation.Commit]
       61 NAMECALL                         R5 R5 K21 ["FinishRecording"]
       63 CALL                             R5 3 0
       64 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["Name"]
        4 RETURN                           R0 0

PROTO_52:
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

PROTO_53:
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

PROTO_54:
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

PROTO_55:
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

PROTO_56:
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

PROTO_57:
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

PROTO_58:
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

PROTO_59:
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

PROTO_60:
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

PROTO_61:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [game]
        3 NAMECALL                         R0 R0 K2 ["IsDescendantOf"]
        5 CALL                             R0 2 1
        6 JUMPIF                           R0 ; [+109]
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
       27 JUMPIFNOT                        R4 ; [+38]
       28 GETUPVAL                         R5 4
       29 CALL                             R5 0 1
       30 JUMPIFNOT                        R5 ; [+35]
       31 JUMPIFNOT                        R3 ; [+34]
       32 GETUPVAL                         R5 5
       33 GETTABLEKS                       R5 R5 K7 ["hasDynamicInputPins"]
       35 MOVE                             R6 R3
       36 GETTABLEKS                       R7 R4 K8 ["inputNodeId"]
       38 CALL                             R5 2 1
       39 JUMPIFNOT                        R5 ; [+26]
       40 GETTABLEKS                       R6 R4 K9 ["wireId"]
       42 JUMPIFNOT                        R6 ; [+7]
       43 GETUPVAL                         R5 1
       44 GETTABLEKS                       R7 R4 K9 ["wireId"]
       46 NAMECALL                         R5 R5 K10 ["idToInstance"]
       48 CALL                             R5 2 1
       49 JUMP                             ; [+1]
       50 LOADNIL                          R5
       51 JUMPIFNOT                        R5 ; [+53]
       52 LOADK                            R8 K11 ["ObjectValue"]
       53 NAMECALL                         R6 R5 K12 ["IsA"]
       55 CALL                             R6 2 1
       56 JUMPIFNOT                        R6 ; [+48]
       57 GETTABLEKS                       R6 R5 K13 ["Value"]
       59 GETUPVAL                         R7 0
       60 JUMPIFNOTEQ                      R6 R7 ; [+44]
       62 LOADNIL                          R6
       63 SETTABLEKS                       R6 R5 K13 ["Value"]
       65 JUMP                             ; [+39]
       66 JUMPIFNOT                        R4 ; [+38]
       67 JUMPIFNOT                        R3 ; [+10]
       68 GETUPVAL                         R5 5
       69 GETTABLEKS                       R5 R5 K14 ["removeOrderedInputPin"]
       71 GETUPVAL                         R6 1
       72 MOVE                             R7 R3
       73 GETTABLEKS                       R8 R4 K8 ["inputNodeId"]
       75 GETTABLEKS                       R9 R4 K15 ["inputNodePinId"]
       77 CALL                             R5 4 0
       78 GETTABLEKS                       R5 R4 K9 ["wireId"]
       80 JUMPIFNOT                        R5 ; [+24]
       81 GETUPVAL                         R5 1
       82 GETTABLEKS                       R7 R4 K9 ["wireId"]
       84 NAMECALL                         R5 R5 K10 ["idToInstance"]
       86 CALL                             R5 2 1
       87 JUMPIFNOT                        R5 ; [+17]
       88 LOADK                            R8 K11 ["ObjectValue"]
       89 NAMECALL                         R6 R5 K12 ["IsA"]
       91 CALL                             R6 2 1
       92 JUMPIFNOT                        R6 ; [+12]
       93 GETTABLEKS                       R6 R5 K13 ["Value"]
       95 JUMPIFEQKNIL                     R6 ; [+6]
       97 GETTABLEKS                       R6 R5 K13 ["Value"]
       99 GETUPVAL                         R7 0
      100 JUMPIFNOTEQ                      R6 R7 ; [+4]
      102 LOADNIL                          R6
      103 SETTABLEKS                       R6 R5 K16 ["Parent"]
      105 GETIMPORT                        R5 K19 [table.clone]
      107 MOVE                             R6 R1
      108 CALL                             R5 1 1
      109 LOADNIL                          R6
      110 SETTABLE                         R6 R5 R0
      111 GETUPVAL                         R6 2
      112 GETTABLEKS                       R6 R6 K20 ["setNodeDestroyConnectionMap"]
      114 MOVE                             R7 R5
      115 CALL                             R6 1 0
      116 RETURN                           R0 0

PROTO_62:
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

PROTO_63:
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

PROTO_64:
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

PROTO_65:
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

PROTO_66:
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

PROTO_67:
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

PROTO_68:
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

PROTO_69:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["nodeDestroyConnectionMapRef"]
        3 GETTABLEKS                       R2 R2 K1 ["current"]
        5 GETUPVAL                         R3 1
        6 GETTABLE                         R1 R2 R3
        7 JUMPIFNOTEQKNIL                  R1 ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 RETURN                           R0 1

PROTO_70:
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

PROTO_71:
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

PROTO_72:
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

PROTO_73:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["destroyConnectionMapRef"]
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

PROTO_75:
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
        0 GETIMPORT                        R0 K2 [NumberRange.new]
        2 LOADN                            R1 0
        3 LOADN                            R2 10
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_78:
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

PROTO_79:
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

PROTO_80:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_81:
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
      451 LOADK                            R44 K25 ["NativeGraphContext_DuplicateSelectedNodes"]
      452 MOVE                             R45 R42
      453 CALL                             R43 2 0
      454 GETUPVAL                         R43 2
      455 GETTABLEKS                       R43 R43 K18 ["useCallback"]
      457 NEWCLOSURE                       R44 P19
      458 CAPTURE                          VAL R8
      459 NEWTABLE                         R45 0 1
      461 MOVE                             R46 R8
      462 SETLIST                          R45 R46 1 [1]
      464 CALL                             R43 2 1
      465 GETUPVAL                         R44 32
      466 GETTABLEKS                       R44 R44 K24 ["useBoundAction"]
      468 LOADK                            R45 K26 ["NativeGraphContext_ClearNodeSelection"]
      469 MOVE                             R46 R43
      470 CALL                             R44 2 0
      471 GETUPVAL                         R44 2
      472 GETTABLEKS                       R44 R44 K18 ["useCallback"]
      474 NEWCLOSURE                       R45 P20
      475 CAPTURE                          VAL R9
      476 CAPTURE                          VAL R8
      477 NEWTABLE                         R46 0 2
      479 MOVE                             R47 R8
      480 GETTABLEKS                       R48 R9 K14 ["observeSelectedGraphInstance"]
      482 SETLIST                          R46 R47 2 [1]
      484 CALL                             R44 2 1
      485 GETUPVAL                         R45 32
      486 GETTABLEKS                       R45 R45 K24 ["useBoundAction"]
      488 LOADK                            R46 K27 ["NativeGraphContext_SelectAllNodes"]
      489 MOVE                             R47 R44
      490 CALL                             R45 2 0
      491 GETUPVAL                         R45 2
      492 GETTABLEKS                       R45 R45 K18 ["useCallback"]
      494 NEWCLOSURE                       R46 P21
      495 CAPTURE                          VAL R8
      496 CAPTURE                          VAL R7
      497 NEWTABLE                         R47 0 2
      499 MOVE                             R48 R8
      500 MOVE                             R49 R7
      501 SETLIST                          R47 R48 2 [1]
      503 CALL                             R45 2 1
      504 GETUPVAL                         R46 32
      505 GETTABLEKS                       R46 R46 K24 ["useBoundAction"]
      507 LOADK                            R47 K28 ["NativeGraphContext_CopySelectedNodes"]
      508 MOVE                             R48 R45
      509 CALL                             R46 2 0
      510 GETUPVAL                         R46 2
      511 GETTABLEKS                       R46 R46 K18 ["useCallback"]
      513 NEWCLOSURE                       R47 P22
      514 CAPTURE                          VAL R8
      515 CAPTURE                          UPVAL U30
      516 CAPTURE                          VAL R7
      517 CAPTURE                          UPVAL U16
      518 CAPTURE                          UPVAL U15
      519 CAPTURE                          UPVAL U17
      520 NEWTABLE                         R48 0 2
      522 MOVE                             R49 R8
      523 MOVE                             R50 R7
      524 SETLIST                          R48 R49 2 [1]
      526 CALL                             R46 2 1
      527 GETUPVAL                         R47 32
      528 GETTABLEKS                       R47 R47 K24 ["useBoundAction"]
      530 LOADK                            R48 K29 ["NativeGraphContext_CutSelectedNodes"]
      531 MOVE                             R49 R46
      532 CALL                             R47 2 0
      533 GETUPVAL                         R47 2
      534 GETTABLEKS                       R47 R47 K18 ["useCallback"]
      536 NEWCLOSURE                       R48 P23
      537 CAPTURE                          VAL R9
      538 CAPTURE                          VAL R7
      539 CAPTURE                          UPVAL U16
      540 CAPTURE                          UPVAL U13
      541 CAPTURE                          UPVAL U15
      542 CAPTURE                          UPVAL U17
      543 CAPTURE                          VAL R8
      544 NEWTABLE                         R49 0 3
      546 MOVE                             R50 R8
      547 MOVE                             R51 R7
      548 GETTABLEKS                       R52 R9 K14 ["observeSelectedGraphInstance"]
      550 SETLIST                          R49 R50 3 [1]
      552 CALL                             R47 2 1
      553 GETUPVAL                         R48 32
      554 GETTABLEKS                       R48 R48 K24 ["useBoundAction"]
      556 LOADK                            R49 K30 ["NativeGraphContext_PasteNodes"]
      557 MOVE                             R50 R47
      558 CALL                             R48 2 0
      559 GETUPVAL                         R48 2
      560 GETTABLEKS                       R48 R48 K18 ["useCallback"]
      562 NEWCLOSURE                       R49 P24
      563 CAPTURE                          VAL R9
      564 CAPTURE                          UPVAL U13
      565 CAPTURE                          UPVAL U33
      566 CAPTURE                          VAL R8
      567 NEWTABLE                         R50 0 2
      569 GETTABLEKS                       R51 R9 K14 ["observeSelectedGraphInstance"]
      571 MOVE                             R52 R8
      572 SETLIST                          R50 R51 2 [1]
      574 CALL                             R48 2 1
      575 GETUPVAL                         R49 2
      576 GETTABLEKS                       R49 R49 K18 ["useCallback"]
      578 NEWCLOSURE                       R50 P25
      579 CAPTURE                          VAL R9
      580 CAPTURE                          VAL R19
      581 CAPTURE                          UPVAL U16
      582 CAPTURE                          UPVAL U18
      583 CAPTURE                          UPVAL U34
      584 CAPTURE                          UPVAL U13
      585 CAPTURE                          VAL R16
      586 CAPTURE                          UPVAL U22
      587 CAPTURE                          VAL R3
      588 CAPTURE                          VAL R8
      589 CAPTURE                          UPVAL U15
      590 CAPTURE                          UPVAL U17
      591 CAPTURE                          UPVAL U35
      592 CAPTURE                          UPVAL U33
      593 NEWTABLE                         R51 0 5
      595 MOVE                             R52 R8
      596 GETTABLEKS                       R53 R9 K14 ["observeSelectedGraphInstance"]
      598 MOVE                             R54 R16
      599 MOVE                             R55 R3
      600 MOVE                             R56 R19
      601 SETLIST                          R51 R52 5 [1]
      603 CALL                             R49 2 1
      604 GETUPVAL                         R50 2
      605 GETTABLEKS                       R50 R50 K18 ["useCallback"]
      607 NEWCLOSURE                       R51 P26
      608 CAPTURE                          VAL R9
      609 CAPTURE                          VAL R19
      610 CAPTURE                          UPVAL U13
      611 CAPTURE                          UPVAL U33
      612 CAPTURE                          UPVAL U34
      613 CAPTURE                          UPVAL U16
      614 CAPTURE                          VAL R16
      615 CAPTURE                          VAL R49
      616 CAPTURE                          VAL R8
      617 CAPTURE                          UPVAL U15
      618 CAPTURE                          UPVAL U17
      619 NEWTABLE                         R52 0 5
      621 MOVE                             R53 R8
      622 GETTABLEKS                       R54 R9 K14 ["observeSelectedGraphInstance"]
      624 MOVE                             R55 R16
      625 MOVE                             R56 R19
      626 MOVE                             R57 R49
      627 SETLIST                          R52 R53 5 [1]
      629 CALL                             R50 2 1
      630 GETUPVAL                         R51 2
      631 GETTABLEKS                       R51 R51 K18 ["useCallback"]
      633 NEWCLOSURE                       R52 P27
      634 CAPTURE                          VAL R19
      635 CAPTURE                          UPVAL U16
      636 CAPTURE                          UPVAL U13
      637 CAPTURE                          VAL R16
      638 CAPTURE                          UPVAL U15
      639 CAPTURE                          UPVAL U17
      640 NEWTABLE                         R53 0 2
      642 MOVE                             R54 R16
      643 MOVE                             R55 R19
      644 SETLIST                          R53 R54 2 [1]
      646 CALL                             R51 2 1
      647 GETUPVAL                         R52 2
      648 GETTABLEKS                       R52 R52 K18 ["useCallback"]
      650 NEWCLOSURE                       R53 P28
      651 CAPTURE                          VAL R19
      652 CAPTURE                          UPVAL U16
      653 CAPTURE                          UPVAL U13
      654 CAPTURE                          VAL R16
      655 CAPTURE                          UPVAL U15
      656 CAPTURE                          UPVAL U17
      657 NEWTABLE                         R54 0 2
      659 MOVE                             R55 R16
      660 MOVE                             R56 R19
      661 SETLIST                          R54 R55 2 [1]
      663 CALL                             R52 2 1
      664 GETUPVAL                         R53 2
      665 GETTABLEKS                       R53 R53 K18 ["useCallback"]
      667 NEWCLOSURE                       R54 P29
      668 CAPTURE                          VAL R19
      669 CAPTURE                          UPVAL U16
      670 CAPTURE                          UPVAL U13
      671 CAPTURE                          VAL R16
      672 CAPTURE                          UPVAL U15
      673 CAPTURE                          UPVAL U17
      674 NEWTABLE                         R55 0 2
      676 MOVE                             R56 R16
      677 MOVE                             R57 R19
      678 SETLIST                          R55 R56 2 [1]
      680 CALL                             R53 2 1
      681 GETUPVAL                         R54 36
      682 MOVE                             R55 R16
      683 GETTABLEKS                       R56 R9 K14 ["observeSelectedGraphInstance"]
      685 CALL                             R54 2 1
      686 GETUPVAL                         R55 37
      687 MOVE                             R56 R16
      688 GETTABLEKS                       R57 R9 K14 ["observeSelectedGraphInstance"]
      690 CALL                             R55 2 1
      691 GETUPVAL                         R56 38
      692 MOVE                             R57 R16
      693 GETTABLEKS                       R58 R9 K14 ["observeSelectedGraphInstance"]
      695 CALL                             R56 2 1
      696 GETUPVAL                         R57 2
      697 GETTABLEKS                       R57 R57 K18 ["useCallback"]
      699 NEWCLOSURE                       R58 P30
      700 CAPTURE                          VAL R19
      701 CAPTURE                          UPVAL U16
      702 CAPTURE                          UPVAL U13
      703 CAPTURE                          VAL R16
      704 CAPTURE                          UPVAL U15
      705 CAPTURE                          UPVAL U17
      706 NEWTABLE                         R59 0 2
      708 MOVE                             R60 R16
      709 MOVE                             R61 R19
      710 SETLIST                          R59 R60 2 [1]
      712 CALL                             R57 2 1
      713 GETUPVAL                         R58 2
      714 GETTABLEKS                       R58 R58 K18 ["useCallback"]
      716 NEWCLOSURE                       R59 P31
      717 CAPTURE                          VAL R19
      718 CAPTURE                          UPVAL U16
      719 CAPTURE                          UPVAL U13
      720 CAPTURE                          VAL R16
      721 NEWTABLE                         R60 0 2
      723 MOVE                             R61 R16
      724 MOVE                             R62 R19
      725 SETLIST                          R60 R61 2 [1]
      727 CALL                             R58 2 1
      728 GETUPVAL                         R59 39
      729 GETTABLEKS                       R59 R59 K23 ["useProducer"]
      731 MOVE                             R60 R58
      732 CALL                             R59 1 0
      733 GETUPVAL                         R59 2
      734 GETTABLEKS                       R59 R59 K18 ["useCallback"]
      736 NEWCLOSURE                       R60 P32
      737 CAPTURE                          VAL R19
      738 CAPTURE                          UPVAL U16
      739 CAPTURE                          UPVAL U18
      740 CAPTURE                          VAL R16
      741 CAPTURE                          UPVAL U40
      742 CAPTURE                          UPVAL U13
      743 CAPTURE                          UPVAL U15
      744 CAPTURE                          UPVAL U17
      745 CAPTURE                          UPVAL U41
      746 CAPTURE                          VAL R54
      747 NEWTABLE                         R61 0 3
      749 MOVE                             R62 R16
      750 MOVE                             R63 R19
      751 GETTABLEKS                       R64 R54 K31 ["setNodeOutputInfoInDestroyMapRef"]
      753 SETLIST                          R61 R62 3 [1]
      755 CALL                             R59 2 1
      756 GETUPVAL                         R60 2
      757 GETTABLEKS                       R60 R60 K18 ["useCallback"]
      759 NEWCLOSURE                       R61 P33
      760 CAPTURE                          UPVAL U22
      761 CAPTURE                          UPVAL U34
      762 CAPTURE                          VAL R9
      763 CAPTURE                          UPVAL U16
      764 CAPTURE                          VAL R16
      765 CAPTURE                          UPVAL U18
      766 CAPTURE                          UPVAL U40
      767 CAPTURE                          VAL R19
      768 CAPTURE                          UPVAL U13
      769 CAPTURE                          UPVAL U35
      770 CAPTURE                          VAL R49
      771 CAPTURE                          VAL R50
      772 CAPTURE                          VAL R59
      773 CAPTURE                          UPVAL U15
      774 CAPTURE                          UPVAL U17
      775 NEWTABLE                         R62 0 6
      777 GETTABLEKS                       R63 R9 K14 ["observeSelectedGraphInstance"]
      779 MOVE                             R64 R19
      780 MOVE                             R65 R16
      781 MOVE                             R66 R49
      782 MOVE                             R67 R50
      783 MOVE                             R68 R59
      784 SETLIST                          R62 R63 6 [1]
      786 CALL                             R60 2 1
      787 GETUPVAL                         R61 2
      788 GETTABLEKS                       R61 R61 K18 ["useCallback"]
      790 NEWCLOSURE                       R62 P34
      791 CAPTURE                          VAL R13
      792 CAPTURE                          UPVAL U16
      793 NEWTABLE                         R63 0 0
      795 CALL                             R61 2 1
      796 GETUPVAL                         R62 2
      797 GETTABLEKS                       R62 R62 K18 ["useCallback"]
      799 NEWCLOSURE                       R63 P35
      800 CAPTURE                          VAL R13
      801 CAPTURE                          UPVAL U16
      802 NEWTABLE                         R64 0 0
      804 CALL                             R62 2 1
      805 GETUPVAL                         R63 2
      806 GETTABLEKS                       R63 R63 K12 ["useEffect"]
      808 NEWCLOSURE                       R64 P36
      809 CAPTURE                          VAL R13
      810 CAPTURE                          UPVAL U16
      811 NEWTABLE                         R65 0 0
      813 CALL                             R63 2 0
      814 GETUPVAL                         R63 2
      815 GETTABLEKS                       R63 R63 K18 ["useCallback"]
      817 NEWCLOSURE                       R64 P37
      818 CAPTURE                          UPVAL U16
      819 CAPTURE                          VAL R16
      820 CAPTURE                          UPVAL U18
      821 CAPTURE                          UPVAL U40
      822 CAPTURE                          UPVAL U15
      823 CAPTURE                          UPVAL U17
      824 CAPTURE                          UPVAL U28
      825 NEWTABLE                         R65 0 1
      827 MOVE                             R66 R16
      828 SETLIST                          R65 R66 1 [1]
      830 CALL                             R63 2 1
      831 GETUPVAL                         R64 2
      832 GETTABLEKS                       R64 R64 K18 ["useCallback"]
      834 NEWCLOSURE                       R65 P38
      835 CAPTURE                          UPVAL U16
      836 CAPTURE                          VAL R63
      837 NEWTABLE                         R66 0 1
      839 MOVE                             R67 R63
      840 SETLIST                          R66 R67 1 [1]
      842 CALL                             R64 2 1
      843 GETUPVAL                         R65 2
      844 GETTABLEKS                       R65 R65 K18 ["useCallback"]
      846 NEWCLOSURE                       R66 P39
      847 CAPTURE                          UPVAL U16
      848 CAPTURE                          VAL R16
      849 CAPTURE                          UPVAL U15
      850 CAPTURE                          UPVAL U17
      851 NEWTABLE                         R67 0 1
      853 MOVE                             R68 R16
      854 SETLIST                          R67 R68 1 [1]
      856 CALL                             R65 2 1
      857 GETUPVAL                         R66 2
      858 GETTABLEKS                       R66 R66 K18 ["useCallback"]
      860 NEWCLOSURE                       R67 P40
      861 CAPTURE                          UPVAL U16
      862 CAPTURE                          VAL R16
      863 CAPTURE                          UPVAL U41
      864 CAPTURE                          UPVAL U13
      865 CAPTURE                          UPVAL U42
      866 CAPTURE                          VAL R1
      867 CAPTURE                          UPVAL U27
      868 CAPTURE                          VAL R2
      869 CAPTURE                          VAL R19
      870 CAPTURE                          UPVAL U15
      871 CAPTURE                          UPVAL U17
      872 NEWTABLE                         R68 0 4
      874 MOVE                             R69 R16
      875 MOVE                             R70 R19
      876 GETTABLEKS                       R71 R2 K32 ["observe"]
      878 MOVE                             R72 R1
      879 SETLIST                          R68 R69 4 [1]
      881 CALL                             R66 2 1
      882 GETUPVAL                         R67 2
      883 GETTABLEKS                       R67 R67 K18 ["useCallback"]
      885 NEWCLOSURE                       R68 P41
      886 CAPTURE                          UPVAL U16
      887 CAPTURE                          UPVAL U13
      888 CAPTURE                          VAL R16
      889 CAPTURE                          UPVAL U15
      890 CAPTURE                          UPVAL U17
      891 NEWTABLE                         R69 0 1
      893 MOVE                             R70 R16
      894 SETLIST                          R69 R70 1 [1]
      896 CALL                             R67 2 1
      897 GETUPVAL                         R68 2
      898 GETTABLEKS                       R68 R68 K18 ["useCallback"]
      900 NEWCLOSURE                       R69 P42
      901 CAPTURE                          VAL R9
      902 CAPTURE                          VAL R19
      903 CAPTURE                          VAL R16
      904 CAPTURE                          UPVAL U33
      905 CAPTURE                          UPVAL U13
      906 CAPTURE                          UPVAL U16
      907 CAPTURE                          UPVAL U15
      908 CAPTURE                          UPVAL U17
      909 NEWTABLE                         R70 0 3
      911 GETTABLEKS                       R71 R9 K14 ["observeSelectedGraphInstance"]
      913 MOVE                             R72 R16
      914 MOVE                             R73 R19
      915 SETLIST                          R70 R71 3 [1]
      917 CALL                             R68 2 1
      918 GETUPVAL                         R69 2
      919 GETTABLEKS                       R69 R69 K18 ["useCallback"]
      921 NEWCLOSURE                       R70 P43
      922 CAPTURE                          UPVAL U43
      923 CAPTURE                          UPVAL U33
      924 CAPTURE                          VAL R9
      925 CAPTURE                          VAL R16
      926 CAPTURE                          UPVAL U13
      927 CAPTURE                          UPVAL U16
      928 CAPTURE                          UPVAL U34
      929 CAPTURE                          VAL R55
      930 CAPTURE                          UPVAL U15
      931 CAPTURE                          UPVAL U17
      932 NEWTABLE                         R71 0 5
      934 MOVE                             R72 R16
      935 GETTABLEKS                       R73 R9 K14 ["observeSelectedGraphInstance"]
      937 MOVE                             R74 R19
      938 GETTABLEKS                       R75 R55 K33 ["parameterDestroyConnectionMapRef"]
      940 GETTABLEKS                       R76 R55 K34 ["setParameterDestroyConnectionMap"]
      942 SETLIST                          R71 R72 5 [1]
      944 CALL                             R69 2 1
      945 GETUPVAL                         R70 2
      946 GETTABLEKS                       R70 R70 K18 ["useCallback"]
      948 NEWCLOSURE                       R71 P44
      949 CAPTURE                          VAL R9
      950 CAPTURE                          UPVAL U13
      951 CAPTURE                          UPVAL U16
      952 CAPTURE                          UPVAL U33
      953 CAPTURE                          UPVAL U34
      954 CAPTURE                          UPVAL U15
      955 CAPTURE                          UPVAL U17
      956 NEWTABLE                         R72 0 1
      958 GETTABLEKS                       R73 R9 K14 ["observeSelectedGraphInstance"]
      960 SETLIST                          R72 R73 1 [1]
      962 CALL                             R70 2 1
      963 GETUPVAL                         R71 2
      964 GETTABLEKS                       R71 R71 K18 ["useCallback"]
      966 NEWCLOSURE                       R72 P45
      967 CAPTURE                          VAL R16
      968 CAPTURE                          UPVAL U16
      969 CAPTURE                          UPVAL U15
      970 CAPTURE                          UPVAL U17
      971 NEWTABLE                         R73 0 1
      973 MOVE                             R74 R16
      974 SETLIST                          R73 R74 1 [1]
      976 CALL                             R71 2 1
      977 GETUPVAL                         R72 2
      978 GETTABLEKS                       R72 R72 K18 ["useCallback"]
      980 NEWCLOSURE                       R73 P46
      981 CAPTURE                          VAL R16
      982 CAPTURE                          VAL R6
      983 NEWTABLE                         R74 0 2
      985 MOVE                             R75 R16
      986 GETTABLEKS                       R76 R6 K35 ["selectionService"]
      988 SETLIST                          R74 R75 2 [1]
      990 CALL                             R72 2 1
      991 GETUPVAL                         R73 2
      992 GETTABLEKS                       R73 R73 K18 ["useCallback"]
      994 NEWCLOSURE                       R74 P47
      995 CAPTURE                          UPVAL U35
      996 CAPTURE                          VAL R9
      997 CAPTURE                          VAL R16
      998 CAPTURE                          UPVAL U13
      999 CAPTURE                          UPVAL U34
     1000 CAPTURE                          UPVAL U16
     1001 CAPTURE                          UPVAL U15
     1002 CAPTURE                          UPVAL U17
     1003 NEWTABLE                         R75 0 2
     1005 GETTABLEKS                       R76 R9 K14 ["observeSelectedGraphInstance"]
     1007 MOVE                             R77 R16
     1008 SETLIST                          R75 R76 2 [1]
     1010 CALL                             R73 2 1
     1011 GETUPVAL                         R74 2
     1012 GETTABLEKS                       R74 R74 K12 ["useEffect"]
     1014 NEWCLOSURE                       R75 P48
     1015 CAPTURE                          UPVAL U41
     1016 CAPTURE                          UPVAL U12
     1017 CAPTURE                          VAL R54
     1018 CAPTURE                          VAL R16
     1019 CAPTURE                          VAL R27
     1020 CAPTURE                          UPVAL U44
     1021 CAPTURE                          UPVAL U13
     1022 NEWTABLE                         R76 0 2
     1024 MOVE                             R77 R16
     1025 GETTABLEKS                       R78 R54 K36 ["nodeDestroyConnectionMapRef"]
     1027 SETLIST                          R76 R77 2 [1]
     1029 CALL                             R74 2 0
     1030 GETUPVAL                         R74 2
     1031 GETTABLEKS                       R74 R74 K12 ["useEffect"]
     1033 NEWCLOSURE                       R75 P49
     1034 CAPTURE                          UPVAL U12
     1035 CAPTURE                          VAL R55
     1036 CAPTURE                          VAL R16
     1037 CAPTURE                          UPVAL U41
     1038 CAPTURE                          UPVAL U13
     1039 CAPTURE                          UPVAL U33
     1040 CAPTURE                          UPVAL U34
     1041 CAPTURE                          VAL R68
     1042 NEWTABLE                         R76 0 3
     1044 MOVE                             R77 R16
     1045 GETTABLEKS                       R78 R55 K33 ["parameterDestroyConnectionMapRef"]
     1047 MOVE                             R79 R68
     1048 SETLIST                          R76 R77 3 [1]
     1050 CALL                             R74 2 0
     1051 NEWCLOSURE                       R74 P50
     1052 CAPTURE                          VAL R16
     1053 CAPTURE                          VAL R27
     1054 CAPTURE                          UPVAL U13
     1055 GETUPVAL                         R75 2
     1056 GETTABLEKS                       R75 R75 K12 ["useEffect"]
     1058 NEWCLOSURE                       R76 P51
     1059 CAPTURE                          UPVAL U41
     1060 CAPTURE                          UPVAL U12
     1061 CAPTURE                          VAL R54
     1062 CAPTURE                          VAL R16
     1063 CAPTURE                          VAL R27
     1064 CAPTURE                          UPVAL U13
     1065 NEWTABLE                         R77 0 3
     1067 MOVE                             R78 R16
     1068 GETTABLEKS                       R79 R54 K36 ["nodeDestroyConnectionMapRef"]
     1070 GETTABLEKS                       R80 R54 K37 ["observeNodeInfoLookupListRef"]
     1072 SETLIST                          R77 R78 3 [1]
     1074 CALL                             R75 2 0
     1075 GETUPVAL                         R75 2
     1076 GETTABLEKS                       R75 R75 K12 ["useEffect"]
     1078 NEWCLOSURE                       R76 P52
     1079 CAPTURE                          UPVAL U41
     1080 CAPTURE                          UPVAL U12
     1081 CAPTURE                          VAL R56
     1082 CAPTURE                          VAL R16
     1083 CAPTURE                          VAL R27
     1084 CAPTURE                          UPVAL U13
     1085 NEWTABLE                         R77 0 3
     1087 MOVE                             R78 R16
     1088 GETTABLEKS                       R79 R56 K38 ["destroyConnectionMapRef"]
     1090 GETTABLEKS                       R80 R56 K39 ["observeValueNodeInfoLookupListRef"]
     1092 SETLIST                          R77 R78 3 [1]
     1094 CALL                             R75 2 0
     1095 GETUPVAL                         R75 45
     1096 MOVE                             R76 R3
     1097 MOVE                             R77 R2
     1098 CALL                             R75 2 1
     1099 GETUPVAL                         R76 19
     1100 GETTABLEKS                       R76 R76 K20 ["useSignalState"]
     1102 GETTABLEKS                       R77 R9 K40 ["observeSelectedGraphIsEphemeral"]
     1104 CALL                             R76 1 1
     1105 NEWTABLE                         R77 64 0
     1107 SETTABLEKS                       R76 R77 K41 ["isReadonly"]
     1109 SETTABLEKS                       R67 R77 K42 ["reorderPinsAsync"]
     1111 SETTABLEKS                       R40 R77 K43 ["createNodeAsync"]
     1113 SETTABLEKS                       R49 R77 K44 ["createParameterAsync"]
     1115 SETTABLEKS                       R50 R77 K45 ["createExistingParameterAsync"]
     1117 SETTABLEKS                       R60 R77 K46 ["createConnectedParameterAsync"]
     1119 SETTABLEKS                       R11 R77 K47 ["graphRect"]
     1121 SETTABLEKS                       R48 R77 K48 ["selectAllParameterNodesWithNameAsync"]
     1123 SETTABLEKS                       R33 R77 K49 ["selectNodesAsync"]
     1125 SETTABLEKS                       R34 R77 K50 ["selectNodesFromRectAsync"]
     1127 SETTABLEKS                       R41 R77 K51 ["removeSelectedNodesAsync"]
     1129 SETTABLEKS                       R42 R77 K52 ["duplicateSelectedNodesAsync"]
     1131 SETTABLEKS                       R44 R77 K53 ["selectAllNodesAsync"]
     1133 SETTABLEKS                       R43 R77 K54 ["clearNodeSelectionAsync"]
     1135 SETTABLEKS                       R45 R77 K55 ["copySelectedNodesAsync"]
     1137 SETTABLEKS                       R46 R77 K56 ["cutSelectedNodesAsync"]
     1139 SETTABLEKS                       R47 R77 K57 ["pasteNodesAsync"]
     1141 SETTABLEKS                       R31 R77 K58 ["setNodePositionsAsync"]
     1143 SETTABLEKS                       R32 R77 K59 ["setNodeSizeAsync"]
     1145 SETTABLEKS                       R59 R77 K60 ["setNodeConnectionAsync"]
     1147 SETTABLEKS                       R51 R77 K61 ["deleteNodeInput"]
     1149 SETTABLEKS                       R52 R77 K62 ["renameNodeInputAsync"]
     1151 SETTABLEKS                       R57 R77 K63 ["removeNodeOutputConnectionAsync"]
     1153 SETTABLEKS                       R53 R77 K64 ["removeNodeInputConnectionAsync"]
     1155 SETTABLEKS                       R58 R77 K65 ["breakNodeConnectionsAsync"]
     1157 SETTABLEKS                       R68 R77 K66 ["removeParameterAsync"]
     1159 SETTABLEKS                       R66 R77 K67 ["renameNodeAsync"]
     1161 SETTABLEKS                       R69 R77 K68 ["renameParameterAsync"]
     1163 SETTABLEKS                       R71 R77 K69 ["deleteNodeInstanceAsync"]
     1165 SETTABLEKS                       R72 R77 K70 ["showNodeInExplorerAsync"]
     1167 SETTABLEKS                       R28 R77 K71 ["setCollapsedAsync"]
     1169 SETTABLEKS                       R63 R77 K72 ["setNodePropertyAsync"]
     1171 SETTABLEKS                       R64 R77 K73 ["setNodePropertiesAsync"]
     1173 SETTABLEKS                       R65 R77 K74 ["setInputPinNodePropertyAsync"]
     1175 SETTABLEKS                       R70 R77 K75 ["setParameterNodeTypeAsync"]
     1177 SETTABLEKS                       R35 R77 K76 ["sourceAssetId"]
     1179 SETTABLEKS                       R38 R77 K77 ["selectedGraphKey"]
     1181 GETTABLEKS                       R78 R2 K32 ["observe"]
     1183 SETTABLEKS                       R78 R77 K78 ["observeGraphNodeById"]
     1185 GETTABLEKS                       R78 R3 K32 ["observe"]
     1187 SETTABLEKS                       R78 R77 K79 ["observeNodeRenderInfoById"]
     1189 SETTABLEKS                       R61 R77 K80 ["beginUndoTransaction"]
     1191 SETTABLEKS                       R62 R77 K81 ["finishUndoTransaction"]
     1193 GETTABLEKS                       R78 R2 K82 ["observeMap"]
     1195 SETTABLEKS                       R78 R77 K83 ["observeGraphNodeMap"]
     1197 GETTABLEKS                       R78 R3 K82 ["observeMap"]
     1199 SETTABLEKS                       R78 R77 K84 ["observeRenderInfoMap"]
     1201 GETTABLEKS                       R78 R75 K85 ["hasGraphOutput"]
     1203 SETTABLEKS                       R78 R77 K85 ["hasGraphOutput"]
     1205 GETTABLEKS                       R78 R4 K32 ["observe"]
     1207 SETTABLEKS                       R78 R77 K86 ["observeNodePropsById"]
     1209 SETTABLEKS                       R73 R77 K87 ["setExpressionNodeValueAsync"]
     1211 SETTABLEKS                       R18 R77 K88 ["observeExpressionNodes"]
     1213 GETUPVAL                         R78 2
     1214 GETTABLEKS                       R78 R78 K11 ["useMemo"]
     1216 DUPCLOSURE                       R79 K89 [PROTO_77]
     1217 NEWTABLE                         R80 0 0
     1219 CALL                             R78 2 1
     1220 GETUPVAL                         R79 2
     1221 GETTABLEKS                       R79 R79 K11 ["useMemo"]
     1223 NEWCLOSURE                       R80 P54
     1224 CAPTURE                          UPVAL U46
     1225 CAPTURE                          UPVAL U13
     1226 CAPTURE                          VAL R19
     1227 CAPTURE                          VAL R16
     1228 NEWTABLE                         R81 0 2
     1230 MOVE                             R82 R19
     1231 MOVE                             R83 R16
     1232 SETLIST                          R81 R82 2 [1]
     1234 CALL                             R79 2 1
     1235 GETUPVAL                         R80 2
     1236 GETTABLEKS                       R80 R80 K11 ["useMemo"]
     1238 NEWCLOSURE                       R81 P55
     1239 CAPTURE                          UPVAL U47
     1240 CAPTURE                          VAL R9
     1241 NEWTABLE                         R82 0 2
     1243 GETTABLEKS                       R83 R9 K14 ["observeSelectedGraphInstance"]
     1245 GETUPVAL                         R85 46
     1246 CALL                             R85 0 1
     1247 JUMPIFNOT                        R85 ; [+2]
     1248 MOVE                             R84 R79
     1249 JUMP                             ; [+1]
     1250 MOVE                             R84 R19
     1251 SETLIST                          R82 R83 2 [1]
     1253 CALL                             R80 2 1
     1254 GETUPVAL                         R81 5
     1255 GETTABLEKS                       R81 R81 K90 ["usePasteHooks"]
     1257 GETTABLEKS                       R82 R9 K14 ["observeSelectedGraphInstance"]
     1259 CALL                             R81 1 0
     1260 GETUPVAL                         R81 19
     1261 GETTABLEKS                       R81 R81 K20 ["useSignalState"]
     1263 MOVE                             R82 R80
     1264 CALL                             R81 1 1
     1265 GETUPVAL                         R82 32
     1266 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1268 LOADK                            R83 K92 ["NativeGraphContext_GraphPayloadMap"]
     1269 MOVE                             R84 R19
     1270 CALL                             R82 2 0
     1271 GETUPVAL                         R82 32
     1272 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1274 LOADK                            R83 K93 ["NativeGraphContext_GraphRenderInfo"]
     1275 MOVE                             R84 R21
     1276 CALL                             R82 2 0
     1277 GETUPVAL                         R82 32
     1278 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1280 LOADK                            R83 K94 ["NativeGraphContext_GraphNodeProps"]
     1281 MOVE                             R84 R23
     1282 CALL                             R82 2 0
     1283 GETUPVAL                         R82 32
     1284 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1286 LOADK                            R83 K95 ["NativeGraphContext_ExpressionNodes"]
     1287 MOVE                             R84 R25
     1288 CALL                             R82 2 0
     1289 GETUPVAL                         R82 32
     1290 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1292 LOADK                            R83 K96 ["NativeGraphContext_TimeRange"]
     1293 MOVE                             R84 R78
     1294 CALL                             R82 2 0
     1295 GETUPVAL                         R82 32
     1296 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1298 LOADK                            R83 K97 ["NativeGraphContext_GraphPayloadGraphRect"]
     1299 MOVE                             R84 R11
     1300 CALL                             R82 2 0
     1301 GETUPVAL                         R82 32
     1302 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1304 LOADK                            R83 K98 ["NativeGraphContext_SourceAssetId"]
     1305 MOVE                             R84 R35
     1306 CALL                             R82 2 0
     1307 GETUPVAL                         R82 32
     1308 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1310 LOADK                            R83 K99 ["NativeGraphContext_SelectedGraphKey"]
     1311 MOVE                             R84 R38
     1312 CALL                             R82 2 0
     1313 GETUPVAL                         R82 32
     1314 GETTABLEKS                       R82 R82 K91 ["useReplicatedState"]
     1316 LOADK                            R83 K100 ["NativeGraphContext_UndoTransaction"]
     1317 MOVE                             R84 R13
     1318 CALL                             R82 2 0
     1319 GETUPVAL                         R82 32
     1320 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1322 LOADK                            R83 K101 ["NativeGraphContext_CreateNode"]
     1323 MOVE                             R84 R40
     1324 CALL                             R82 2 0
     1325 GETUPVAL                         R82 32
     1326 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1328 LOADK                            R83 K102 ["NativeGraphContext_CreateParameterAsync"]
     1329 MOVE                             R84 R49
     1330 CALL                             R82 2 0
     1331 GETUPVAL                         R82 32
     1332 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1334 LOADK                            R83 K103 ["NativeGraphContext_CreateConnectedParameterAsync"]
     1335 MOVE                             R84 R60
     1336 CALL                             R82 2 0
     1337 GETUPVAL                         R82 32
     1338 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1340 LOADK                            R83 K104 ["NativeGraphContext_CreateExistingParameterAsync"]
     1341 MOVE                             R84 R50
     1342 CALL                             R82 2 0
     1343 GETUPVAL                         R82 32
     1344 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1346 LOADK                            R83 K105 ["NativeGraphContext_SelectAllParameterNodesWithNameAsync"]
     1347 MOVE                             R84 R48
     1348 CALL                             R82 2 0
     1349 GETUPVAL                         R82 32
     1350 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1352 LOADK                            R83 K106 ["NativeGraphContext_SelectNodes"]
     1353 MOVE                             R84 R33
     1354 CALL                             R82 2 0
     1355 GETUPVAL                         R82 32
     1356 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1358 LOADK                            R83 K107 ["NativeGraphContext_SelectNodesFromRect"]
     1359 MOVE                             R84 R34
     1360 CALL                             R82 2 0
     1361 GETUPVAL                         R82 32
     1362 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1364 LOADK                            R83 K108 ["NativeGraphContext_SetNodePositionsAsync"]
     1365 MOVE                             R84 R31
     1366 CALL                             R82 2 0
     1367 GETUPVAL                         R82 32
     1368 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1370 LOADK                            R83 K109 ["NativeGraphContext_SetNodeSizeAsync"]
     1371 MOVE                             R84 R32
     1372 CALL                             R82 2 0
     1373 GETUPVAL                         R82 32
     1374 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1376 LOADK                            R83 K110 ["NativeGraphContext_SetNodeConnectionAsync"]
     1377 MOVE                             R84 R59
     1378 CALL                             R82 2 0
     1379 GETUPVAL                         R82 32
     1380 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1382 LOADK                            R83 K111 ["NativeGraphContext_DeleteNodeInput"]
     1383 MOVE                             R84 R51
     1384 CALL                             R82 2 0
     1385 GETUPVAL                         R82 32
     1386 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1388 LOADK                            R83 K112 ["NativeGraphContext_RenameNodeInput"]
     1389 MOVE                             R84 R52
     1390 CALL                             R82 2 0
     1391 GETUPVAL                         R82 32
     1392 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1394 LOADK                            R83 K113 ["NativeGraphContext_RemoveNodeOutputConnectionAsync"]
     1395 MOVE                             R84 R57
     1396 CALL                             R82 2 0
     1397 GETUPVAL                         R82 32
     1398 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1400 LOADK                            R83 K114 ["NativeGraphContext_RemoveNodeInputConnection"]
     1401 MOVE                             R84 R53
     1402 CALL                             R82 2 0
     1403 GETUPVAL                         R82 32
     1404 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1406 LOADK                            R83 K115 ["NativeGraphContext_RemoveParameterAsync"]
     1407 MOVE                             R84 R68
     1408 CALL                             R82 2 0
     1409 GETUPVAL                         R82 32
     1410 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1412 LOADK                            R83 K116 ["NativeGraphContext_RenameNodeAsync"]
     1413 MOVE                             R84 R66
     1414 CALL                             R82 2 0
     1415 GETUPVAL                         R82 32
     1416 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1418 LOADK                            R83 K117 ["NativeGraphContext_RenameParameterAsync"]
     1419 MOVE                             R84 R69
     1420 CALL                             R82 2 0
     1421 GETUPVAL                         R82 32
     1422 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1424 LOADK                            R83 K118 ["NativeGraphContext_DeleteNodeInstanceAsync"]
     1425 MOVE                             R84 R71
     1426 CALL                             R82 2 0
     1427 GETUPVAL                         R82 32
     1428 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1430 LOADK                            R83 K119 ["NativeGraphContext_ShowNodeInExplorer"]
     1431 MOVE                             R84 R72
     1432 CALL                             R82 2 0
     1433 GETUPVAL                         R82 32
     1434 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1436 LOADK                            R83 K120 ["NativeGraphContext_SetCollapsedAsync"]
     1437 MOVE                             R84 R28
     1438 CALL                             R82 2 0
     1439 GETUPVAL                         R82 32
     1440 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1442 LOADK                            R83 K121 ["NativeGraphContext_setNodePropertyAsync"]
     1443 MOVE                             R84 R63
     1444 CALL                             R82 2 0
     1445 GETUPVAL                         R82 32
     1446 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1448 LOADK                            R83 K122 ["NativeGraphContext_setNodePropertiesAsync"]
     1449 MOVE                             R84 R64
     1450 CALL                             R82 2 0
     1451 GETUPVAL                         R82 32
     1452 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1454 LOADK                            R83 K123 ["NativeGraphContext_SetInputPinNodePropertyAsync"]
     1455 MOVE                             R84 R65
     1456 CALL                             R82 2 0
     1457 GETUPVAL                         R82 32
     1458 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1460 LOADK                            R83 K124 ["NativeGraphContext_SetParameterNodeTypeAsync"]
     1461 MOVE                             R84 R70
     1462 CALL                             R82 2 0
     1463 GETUPVAL                         R82 32
     1464 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1466 LOADK                            R83 K125 ["NativeGraphContext_ReorderPinsAsync"]
     1467 MOVE                             R84 R67
     1468 CALL                             R82 2 0
     1469 GETUPVAL                         R82 32
     1470 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1472 LOADK                            R83 K126 ["NativeGraphContext_beginUndoTransaction"]
     1473 MOVE                             R84 R61
     1474 CALL                             R82 2 0
     1475 GETUPVAL                         R82 32
     1476 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1478 LOADK                            R83 K127 ["NativeGraphContext_finishUndoTransaction"]
     1479 MOVE                             R84 R62
     1480 CALL                             R82 2 0
     1481 GETUPVAL                         R82 32
     1482 GETTABLEKS                       R82 R82 K24 ["useBoundAction"]
     1484 LOADK                            R83 K128 ["NativeGraphContext_SetExpressionNodeValueAsync"]
     1485 MOVE                             R84 R73
     1486 CALL                             R82 2 0
     1487 GETUPVAL                         R82 48
     1488 GETTABLEKS                       R82 R82 K23 ["useProducer"]
     1490 MOVE                             R83 R29
     1491 CALL                             R82 1 0
     1492 JUMPIFNOT                        R30 ; [+5]
     1493 GETUPVAL                         R82 49
     1494 GETTABLEKS                       R82 R82 K23 ["useProducer"]
     1496 MOVE                             R83 R30
     1497 CALL                             R82 1 0
     1498 GETUPVAL                         R82 2
     1499 GETTABLEKS                       R82 R82 K129 ["createElement"]
     1501 GETUPVAL                         R83 50
     1502 GETTABLEKS                       R83 R83 K130 ["Provider"]
     1504 DUPTABLE                         R84 K132 [{"value"}]
     1505 SETTABLEKS                       R77 R84 K131 ["value"]
     1507 DUPTABLE                         R85 K134 [{"ContextStack"}]
     1508 GETUPVAL                         R86 2
     1509 GETTABLEKS                       R86 R86 K129 ["createElement"]
     1511 GETUPVAL                         R87 14
     1512 GETTABLEKS                       R87 R87 K133 ["ContextStack"]
     1514 DUPTABLE                         R88 K136 [{"providers"}]
     1515 NEWTABLE                         R89 0 2
     1517 GETUPVAL                         R90 2
     1518 GETTABLEKS                       R90 R90 K129 ["createElement"]
     1520 GETUPVAL                         R91 51
     1521 GETTABLEKS                       R91 R91 K130 ["Provider"]
     1523 DUPTABLE                         R92 K138 [{"timeRange"}]
     1524 SETTABLEKS                       R78 R92 K137 ["timeRange"]
     1526 CALL                             R90 2 1
     1527 GETUPVAL                         R91 2
     1528 GETTABLEKS                       R91 R91 K129 ["createElement"]
     1530 GETUPVAL                         R92 52
     1531 GETTABLEKS                       R92 R92 K130 ["Provider"]
     1533 DUPTABLE                         R93 K140 [{"animationClipsList"}]
     1534 SETTABLEKS                       R81 R93 K139 ["animationClipsList"]
     1536 CALL                             R91 2 -1
     1537 SETLIST                          R89 R90 -1 [1]
     1539 SETTABLEKS                       R89 R88 K135 ["providers"]
     1541 GETTABLEKS                       R89 R0 K141 ["children"]
     1543 CALL                             R86 3 1
     1544 SETTABLEKS                       R86 R85 K133 ["ContextStack"]
     1546 CALL                             R82 3 -1
     1547 RETURN                           R82 -1

PROTO_82:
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

PROTO_83:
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

PROTO_84:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_85:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K2 [task.spawn]
        3 GETUPVAL                         R1 0
        4 GETVARARGS                       R2 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_86:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 RETURN                           R1 1

PROTO_87:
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

PROTO_88:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["state"]
        6 RETURN                           R2 1
        7 LOADNIL                          R2
        8 RETURN                           R2 1

PROTO_89:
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

PROTO_90:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 DUPTABLE                         R2 K2 [{"data", "activeDebugTargetIdentifier"}]
        4 SETTABLEKS                       R1 R2 K0 ["data"]
        6 GETUPVAL                         R3 1
        7 SETTABLEKS                       R3 R2 K1 ["activeDebugTargetIdentifier"]
        9 RETURN                           R2 1

PROTO_91:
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

PROTO_92:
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

PROTO_93:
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

PROTO_94:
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

PROTO_95:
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

PROTO_96:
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

PROTO_97:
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

PROTO_98:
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

PROTO_99:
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

PROTO_100:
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

PROTO_101:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_102:
        0 DUPTABLE                         R0 K32 [{"nodePayloadDispatcher", "nodeRenderInfoDispatcher", "isReadonly", "createNode", "reorderPins", "createParameter", "createExistingParameterAsync", "createConnectedParameterAsync", "selectAllParameterNodesWithName", "selectNodes", "setCollapsed", "setZIndex", "setViewState", "deleteNodeInput", "removeNodeInputConnectionAsync", "removeNodeOutputConnectionAsync", "removeParameter", "renameNode", "renameParameter", "deleteNodeInstance", "removeNodes", "setNodeConnection", "setNodePositions", "setNodeProperty", "setInputPinNodeProperty", "setNodeSize", "setParameterNodeType", "observeNodePropsById", "observeNodeStateById", "observeFadeByNodeId", "observeConnectionFlowWeight", "observeNodeInputBindings"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["nodePayloadDispatcher"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["nodeRenderInfoDispatcher"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["isReadonly"]
       10 GETUPVAL                         R2 3
       11 NEWCLOSURE                       R1 P0
       12 CAPTURE                          VAL R2
       13 SETTABLEKS                       R1 R0 K3 ["createNode"]
       15 GETUPVAL                         R2 4
       16 NEWCLOSURE                       R1 P0
       17 CAPTURE                          VAL R2
       18 SETTABLEKS                       R1 R0 K4 ["reorderPins"]
       20 GETUPVAL                         R2 5
       21 NEWCLOSURE                       R1 P0
       22 CAPTURE                          VAL R2
       23 SETTABLEKS                       R1 R0 K5 ["createParameter"]
       25 GETUPVAL                         R1 6
       26 SETTABLEKS                       R1 R0 K6 ["createExistingParameterAsync"]
       28 GETUPVAL                         R1 7
       29 SETTABLEKS                       R1 R0 K7 ["createConnectedParameterAsync"]
       31 GETUPVAL                         R2 8
       32 NEWCLOSURE                       R1 P0
       33 CAPTURE                          VAL R2
       34 SETTABLEKS                       R1 R0 K8 ["selectAllParameterNodesWithName"]
       36 GETUPVAL                         R2 9
       37 NEWCLOSURE                       R1 P0
       38 CAPTURE                          VAL R2
       39 SETTABLEKS                       R1 R0 K9 ["selectNodes"]
       41 GETUPVAL                         R2 10
       42 NEWCLOSURE                       R1 P0
       43 CAPTURE                          VAL R2
       44 SETTABLEKS                       R1 R0 K10 ["setCollapsed"]
       46 GETUPVAL                         R2 11
       47 NEWCLOSURE                       R1 P0
       48 CAPTURE                          VAL R2
       49 SETTABLEKS                       R1 R0 K11 ["setZIndex"]
       51 GETUPVAL                         R1 12
       52 SETTABLEKS                       R1 R0 K12 ["setViewState"]
       54 GETUPVAL                         R1 13
       55 SETTABLEKS                       R1 R0 K13 ["deleteNodeInput"]
       57 GETUPVAL                         R1 14
       58 SETTABLEKS                       R1 R0 K14 ["removeNodeInputConnectionAsync"]
       60 GETUPVAL                         R1 15
       61 SETTABLEKS                       R1 R0 K15 ["removeNodeOutputConnectionAsync"]
       63 GETUPVAL                         R2 16
       64 NEWCLOSURE                       R1 P0
       65 CAPTURE                          VAL R2
       66 SETTABLEKS                       R1 R0 K16 ["removeParameter"]
       68 GETUPVAL                         R2 17
       69 NEWCLOSURE                       R1 P0
       70 CAPTURE                          VAL R2
       71 SETTABLEKS                       R1 R0 K17 ["renameNode"]
       73 GETUPVAL                         R2 18
       74 NEWCLOSURE                       R1 P0
       75 CAPTURE                          VAL R2
       76 SETTABLEKS                       R1 R0 K18 ["renameParameter"]
       78 GETUPVAL                         R2 19
       79 NEWCLOSURE                       R1 P0
       80 CAPTURE                          VAL R2
       81 SETTABLEKS                       R1 R0 K19 ["deleteNodeInstance"]
       83 GETUPVAL                         R2 20
       84 NEWCLOSURE                       R1 P0
       85 CAPTURE                          VAL R2
       86 SETTABLEKS                       R1 R0 K20 ["removeNodes"]
       88 GETUPVAL                         R2 21
       89 NEWCLOSURE                       R1 P0
       90 CAPTURE                          VAL R2
       91 SETTABLEKS                       R1 R0 K21 ["setNodeConnection"]
       93 GETUPVAL                         R2 22
       94 NEWCLOSURE                       R1 P0
       95 CAPTURE                          VAL R2
       96 SETTABLEKS                       R1 R0 K22 ["setNodePositions"]
       98 GETUPVAL                         R2 23
       99 NEWCLOSURE                       R1 P0
      100 CAPTURE                          VAL R2
      101 SETTABLEKS                       R1 R0 K23 ["setNodeProperty"]
      103 GETUPVAL                         R2 24
      104 NEWCLOSURE                       R1 P0
      105 CAPTURE                          VAL R2
      106 SETTABLEKS                       R1 R0 K24 ["setInputPinNodeProperty"]
      108 GETUPVAL                         R2 25
      109 NEWCLOSURE                       R1 P0
      110 CAPTURE                          VAL R2
      111 SETTABLEKS                       R1 R0 K25 ["setNodeSize"]
      113 GETUPVAL                         R2 26
      114 NEWCLOSURE                       R1 P0
      115 CAPTURE                          VAL R2
      116 SETTABLEKS                       R1 R0 K26 ["setParameterNodeType"]
      118 GETUPVAL                         R1 27
      119 GETTABLEKS                       R1 R1 K33 ["observe"]
      121 SETTABLEKS                       R1 R0 K27 ["observeNodePropsById"]
      123 GETUPVAL                         R1 28
      124 SETTABLEKS                       R1 R0 K28 ["observeNodeStateById"]
      126 GETUPVAL                         R1 29
      127 SETTABLEKS                       R1 R0 K29 ["observeFadeByNodeId"]
      129 GETUPVAL                         R2 30
      130 GETTABLEKS                       R2 R2 K34 ["getFFlagAnimGraphUI_NoodleFlow"]
      132 CALL                             R2 0 1
      133 JUMPIFNOT                        R2 ; [+2]
      134 GETUPVAL                         R1 31
      135 JUMP                             ; [+1]
      136 LOADNIL                          R1
      137 SETTABLEKS                       R1 R0 K30 ["observeConnectionFlowWeight"]
      139 GETUPVAL                         R1 32
      140 SETTABLEKS                       R1 R0 K31 ["observeNodeInputBindings"]
      142 RETURN                           R0 1

PROTO_103:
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
      106 LOADK                            R13 K23 ["NativeGraphContext_ReorderPinsAsync"]
      107 CALL                             R12 1 1
      108 GETUPVAL                         R13 3
      109 GETTABLEKS                       R13 R13 K22 ["useBoundAction"]
      111 LOADK                            R14 K24 ["NativeGraphContext_CreateNode"]
      112 CALL                             R13 1 1
      113 GETUPVAL                         R14 3
      114 GETTABLEKS                       R14 R14 K22 ["useBoundAction"]
      116 LOADK                            R15 K25 ["NativeGraphContext_CreateParameterAsync"]
      117 CALL                             R14 1 1
      118 GETUPVAL                         R15 3
      119 GETTABLEKS                       R15 R15 K22 ["useBoundAction"]
      121 LOADK                            R16 K26 ["NativeGraphContext_CreateConnectedParameterAsync"]
      122 CALL                             R15 1 1
      123 GETUPVAL                         R16 3
      124 GETTABLEKS                       R16 R16 K22 ["useBoundAction"]
      126 LOADK                            R17 K27 ["NativeGraphContext_CreateExistingParameterAsync"]
      127 CALL                             R16 1 1
      128 GETUPVAL                         R17 3
      129 GETTABLEKS                       R17 R17 K22 ["useBoundAction"]
      131 LOADK                            R18 K28 ["NativeGraphContext_SelectAllParameterNodesWithNameAsync"]
      132 CALL                             R17 1 1
      133 GETUPVAL                         R18 3
      134 GETTABLEKS                       R18 R18 K22 ["useBoundAction"]
      136 LOADK                            R19 K29 ["NativeGraphContext_SelectNodes"]
      137 CALL                             R18 1 1
      138 GETUPVAL                         R19 3
      139 GETTABLEKS                       R19 R19 K22 ["useBoundAction"]
      141 LOADK                            R20 K30 ["NativeGraphContext_SetNodePositionsAsync"]
      142 CALL                             R19 1 1
      143 GETUPVAL                         R20 3
      144 GETTABLEKS                       R20 R20 K22 ["useBoundAction"]
      146 LOADK                            R21 K31 ["NativeGraphContext_SetNodeSizeAsync"]
      147 CALL                             R20 1 1
      148 GETUPVAL                         R21 3
      149 GETTABLEKS                       R21 R21 K22 ["useBoundAction"]
      151 LOADK                            R22 K32 ["NativeGraphContext_SetNodeConnectionAsync"]
      152 CALL                             R21 1 1
      153 GETUPVAL                         R22 3
      154 GETTABLEKS                       R22 R22 K22 ["useBoundAction"]
      156 LOADK                            R23 K33 ["NativeGraphContext_DeleteNodeInput"]
      157 CALL                             R22 1 1
      158 GETUPVAL                         R23 3
      159 GETTABLEKS                       R23 R23 K22 ["useBoundAction"]
      161 LOADK                            R24 K34 ["NativeGraphContext_RenameNodeInput"]
      162 CALL                             R23 1 1
      163 GETUPVAL                         R24 3
      164 GETTABLEKS                       R24 R24 K22 ["useBoundAction"]
      166 LOADK                            R25 K35 ["NativeGraphContext_RemoveNodeOutputConnectionAsync"]
      167 CALL                             R24 1 1
      168 GETUPVAL                         R25 3
      169 GETTABLEKS                       R25 R25 K22 ["useBoundAction"]
      171 LOADK                            R26 K36 ["NativeGraphContext_RemoveNodeInputConnection"]
      172 CALL                             R25 1 1
      173 GETUPVAL                         R26 5
      174 GETTABLEKS                       R26 R26 K37 ["useConsumer"]
      176 CALL                             R26 0 1
      177 GETUPVAL                         R27 3
      178 GETTABLEKS                       R27 R27 K22 ["useBoundAction"]
      180 LOADK                            R28 K38 ["NativeGraphContext_RemoveParameterAsync"]
      181 CALL                             R27 1 1
      182 GETUPVAL                         R28 3
      183 GETTABLEKS                       R28 R28 K22 ["useBoundAction"]
      185 LOADK                            R29 K39 ["NativeGraphContext_RenameNodeAsync"]
      186 CALL                             R28 1 1
      187 GETUPVAL                         R29 3
      188 GETTABLEKS                       R29 R29 K22 ["useBoundAction"]
      190 LOADK                            R30 K40 ["NativeGraphContext_RenameParameterAsync"]
      191 CALL                             R29 1 1
      192 GETUPVAL                         R30 3
      193 GETTABLEKS                       R30 R30 K22 ["useBoundAction"]
      195 LOADK                            R31 K41 ["NativeGraphContext_DeleteNodeInstanceAsync"]
      196 CALL                             R30 1 1
      197 GETUPVAL                         R31 3
      198 GETTABLEKS                       R31 R31 K22 ["useBoundAction"]
      200 LOADK                            R32 K42 ["NativeGraphContext_ShowNodeInExplorer"]
      201 CALL                             R31 1 1
      202 GETUPVAL                         R32 3
      203 GETTABLEKS                       R32 R32 K22 ["useBoundAction"]
      205 LOADK                            R33 K43 ["NativeGraphContext_SetCollapsedAsync"]
      206 CALL                             R32 1 1
      207 GETUPVAL                         R33 6
      208 GETTABLEKS                       R33 R33 K37 ["useConsumer"]
      210 CALL                             R33 0 1
      211 GETUPVAL                         R35 7
      212 CALL                             R35 0 1
      213 JUMPIFNOT                        R35 ; [+5]
      214 GETUPVAL                         R34 8
      215 GETTABLEKS                       R34 R34 K37 ["useConsumer"]
      217 CALL                             R34 0 1
      218 JUMP                             ; [+1]
      219 LOADNIL                          R34
      220 GETUPVAL                         R35 3
      221 GETTABLEKS                       R35 R35 K22 ["useBoundAction"]
      223 LOADK                            R36 K44 ["NativeGraphContext_setNodePropertyAsync"]
      224 CALL                             R35 1 1
      225 GETUPVAL                         R36 3
      226 GETTABLEKS                       R36 R36 K22 ["useBoundAction"]
      228 LOADK                            R37 K45 ["NativeGraphContext_setNodePropertiesAsync"]
      229 CALL                             R36 1 1
      230 GETUPVAL                         R37 3
      231 GETTABLEKS                       R37 R37 K22 ["useBoundAction"]
      233 LOADK                            R38 K46 ["NativeGraphContext_SetInputPinNodePropertyAsync"]
      234 CALL                             R37 1 1
      235 GETUPVAL                         R38 3
      236 GETTABLEKS                       R38 R38 K22 ["useBoundAction"]
      238 LOADK                            R39 K47 ["NativeGraphContext_SetParameterNodeTypeAsync"]
      239 CALL                             R38 1 1
      240 GETUPVAL                         R39 3
      241 GETTABLEKS                       R39 R39 K22 ["useBoundAction"]
      243 LOADK                            R40 K48 ["NativeGraphContext_SelectNodesFromRect"]
      244 CALL                             R39 1 1
      245 GETUPVAL                         R40 3
      246 GETTABLEKS                       R40 R40 K22 ["useBoundAction"]
      248 LOADK                            R41 K49 ["NativeGraphContext_DuplicateSelectedNodes"]
      249 CALL                             R40 1 1
      250 GETUPVAL                         R41 3
      251 GETTABLEKS                       R41 R41 K22 ["useBoundAction"]
      253 LOADK                            R42 K50 ["NativeGraphContext_SelectAllNodes"]
      254 CALL                             R41 1 1
      255 GETUPVAL                         R42 3
      256 GETTABLEKS                       R42 R42 K22 ["useBoundAction"]
      258 LOADK                            R43 K51 ["NativeGraphContext_ClearNodeSelection"]
      259 CALL                             R42 1 1
      260 GETUPVAL                         R43 3
      261 GETTABLEKS                       R43 R43 K22 ["useBoundAction"]
      263 LOADK                            R44 K52 ["NativeGraphContext_CopySelectedNodes"]
      264 CALL                             R43 1 1
      265 GETUPVAL                         R44 3
      266 GETTABLEKS                       R44 R44 K22 ["useBoundAction"]
      268 LOADK                            R45 K53 ["NativeGraphContext_CutSelectedNodes"]
      269 CALL                             R44 1 1
      270 GETUPVAL                         R45 3
      271 GETTABLEKS                       R45 R45 K22 ["useBoundAction"]
      273 LOADK                            R46 K54 ["NativeGraphContext_PasteNodes"]
      274 CALL                             R45 1 1
      275 GETUPVAL                         R46 9
      276 GETTABLEKS                       R46 R46 K37 ["useConsumer"]
      278 CALL                             R46 0 1
      279 GETUPVAL                         R47 3
      280 GETTABLEKS                       R47 R47 K22 ["useBoundAction"]
      282 LOADK                            R48 K55 ["NativeGraphContext_beginUndoTransaction"]
      283 CALL                             R47 1 1
      284 GETUPVAL                         R48 3
      285 GETTABLEKS                       R48 R48 K22 ["useBoundAction"]
      287 LOADK                            R49 K56 ["NativeGraphContext_finishUndoTransaction"]
      288 CALL                             R48 1 1
      289 GETUPVAL                         R49 3
      290 GETTABLEKS                       R49 R49 K22 ["useBoundAction"]
      292 LOADK                            R50 K57 ["NativeGraphContext_SetExpressionNodeValueAsync"]
      293 CALL                             R49 1 1
      294 NEWTABLE                         R50 64 0
      296 SETTABLEKS                       R12 R50 K58 ["reorderPinsAsync"]
      298 SETTABLEKS                       R13 R50 K59 ["createNodeAsync"]
      300 SETTABLEKS                       R14 R50 K60 ["createParameterAsync"]
      302 SETTABLEKS                       R15 R50 K61 ["createConnectedParameterAsync"]
      304 SETTABLEKS                       R16 R50 K62 ["createExistingParameterAsync"]
      306 SETTABLEKS                       R8 R50 K63 ["graphRect"]
      308 SETTABLEKS                       R17 R50 K64 ["selectAllParameterNodesWithNameAsync"]
      310 SETTABLEKS                       R18 R50 K65 ["selectNodesAsync"]
      312 SETTABLEKS                       R39 R50 K66 ["selectNodesFromRectAsync"]
      314 NEWCLOSURE                       R51 P2
      315 CAPTURE                          VAL R46
      316 SETTABLEKS                       R51 R50 K67 ["removeSelectedNodesAsync"]
      318 SETTABLEKS                       R40 R50 K68 ["duplicateSelectedNodesAsync"]
      320 SETTABLEKS                       R41 R50 K69 ["selectAllNodesAsync"]
      322 SETTABLEKS                       R42 R50 K70 ["clearNodeSelectionAsync"]
      324 SETTABLEKS                       R43 R50 K71 ["copySelectedNodesAsync"]
      326 SETTABLEKS                       R44 R50 K72 ["cutSelectedNodesAsync"]
      328 SETTABLEKS                       R45 R50 K73 ["pasteNodesAsync"]
      330 SETTABLEKS                       R19 R50 K74 ["setNodePositionsAsync"]
      332 SETTABLEKS                       R20 R50 K75 ["setNodeSizeAsync"]
      334 SETTABLEKS                       R21 R50 K76 ["setNodeConnectionAsync"]
      336 SETTABLEKS                       R22 R50 K77 ["deleteNodeInput"]
      338 SETTABLEKS                       R23 R50 K78 ["renameNodeInputAsync"]
      340 SETTABLEKS                       R24 R50 K79 ["removeNodeOutputConnectionAsync"]
      342 SETTABLEKS                       R25 R50 K80 ["removeNodeInputConnectionAsync"]
      344 SETTABLEKS                       R26 R50 K81 ["breakNodeConnectionsAsync"]
      346 SETTABLEKS                       R27 R50 K82 ["removeParameterAsync"]
      348 SETTABLEKS                       R28 R50 K83 ["renameNodeAsync"]
      350 SETTABLEKS                       R29 R50 K84 ["renameParameterAsync"]
      352 SETTABLEKS                       R30 R50 K85 ["deleteNodeInstanceAsync"]
      354 SETTABLEKS                       R31 R50 K86 ["showNodeInExplorerAsync"]
      356 SETTABLEKS                       R32 R50 K87 ["setCollapsedAsync"]
      358 SETTABLEKS                       R35 R50 K88 ["setNodePropertyAsync"]
      360 SETTABLEKS                       R36 R50 K89 ["setNodePropertiesAsync"]
      362 SETTABLEKS                       R37 R50 K90 ["setInputPinNodePropertyAsync"]
      364 SETTABLEKS                       R49 R50 K91 ["setExpressionNodeValueAsync"]
      366 SETTABLEKS                       R38 R50 K92 ["setParameterNodeTypeAsync"]
      368 SETTABLEKS                       R9 R50 K93 ["sourceAssetId"]
      370 SETTABLEKS                       R10 R50 K94 ["selectedGraphKey"]
      372 GETTABLEKS                       R51 R1 K95 ["observe"]
      374 SETTABLEKS                       R51 R50 K96 ["observeGraphNodeById"]
      376 GETTABLEKS                       R51 R2 K95 ["observe"]
      378 SETTABLEKS                       R51 R50 K97 ["observeNodeRenderInfoById"]
      380 SETTABLEKS                       R47 R50 K98 ["beginUndoTransaction"]
      382 SETTABLEKS                       R48 R50 K99 ["finishUndoTransaction"]
      384 GETTABLEKS                       R51 R1 K100 ["observeMap"]
      386 SETTABLEKS                       R51 R50 K101 ["observeGraphNodeMap"]
      388 GETTABLEKS                       R51 R2 K100 ["observeMap"]
      390 SETTABLEKS                       R51 R50 K102 ["observeRenderInfoMap"]
      392 GETTABLEKS                       R51 R11 K103 ["hasGraphOutput"]
      394 SETTABLEKS                       R51 R50 K103 ["hasGraphOutput"]
      396 GETTABLEKS                       R51 R3 K95 ["observe"]
      398 SETTABLEKS                       R51 R50 K104 ["observeNodePropsById"]
      400 SETTABLEKS                       R6 R50 K105 ["observeExpressionNodes"]
      402 DUPCLOSURE                       R51 K106 [PROTO_86]
      403 GETUPVAL                         R52 1
      404 GETTABLEKS                       R52 R52 K0 ["useContext"]
      406 GETUPVAL                         R53 10
      407 GETTABLEKS                       R53 R53 K1 ["Context"]
      409 CALL                             R52 1 1
      410 GETUPVAL                         R53 1
      411 GETTABLEKS                       R53 R53 K2 ["useCallback"]
      413 NEWCLOSURE                       R54 P4
      414 CAPTURE                          UPVAL U11
      415 CAPTURE                          VAL R52
      416 CAPTURE                          UPVAL U12
      417 NEWTABLE                         R55 0 2
      419 GETTABLEKS                       R56 R52 K107 ["observeDebugData"]
      421 GETTABLEKS                       R57 R52 K108 ["observeActiveDebugTargetIdentifier"]
      423 SETLIST                          R55 R56 2 [1]
      425 CALL                             R53 2 1
      426 GETUPVAL                         R54 1
      427 GETTABLEKS                       R54 R54 K2 ["useCallback"]
      429 NEWCLOSURE                       R55 P5
      430 CAPTURE                          UPVAL U11
      431 CAPTURE                          VAL R52
      432 CAPTURE                          UPVAL U12
      433 NEWTABLE                         R56 0 2
      435 GETTABLEKS                       R57 R52 K107 ["observeDebugData"]
      437 GETTABLEKS                       R58 R52 K108 ["observeActiveDebugTargetIdentifier"]
      439 SETLIST                          R56 R57 2 [1]
      441 CALL                             R54 2 1
      442 GETUPVAL                         R55 1
      443 GETTABLEKS                       R55 R55 K2 ["useCallback"]
      445 NEWCLOSURE                       R56 P6
      446 CAPTURE                          VAL R54
      447 CAPTURE                          UPVAL U13
      448 NEWTABLE                         R57 0 1
      450 MOVE                             R58 R54
      451 SETLIST                          R57 R58 1 [1]
      453 CALL                             R55 2 1
      454 GETUPVAL                         R56 1
      455 GETTABLEKS                       R56 R56 K2 ["useCallback"]
      457 NEWCLOSURE                       R57 P7
      458 CAPTURE                          UPVAL U11
      459 CAPTURE                          VAL R52
      460 CAPTURE                          UPVAL U13
      461 CAPTURE                          UPVAL U14
      462 NEWTABLE                         R58 0 2
      464 GETTABLEKS                       R59 R52 K107 ["observeDebugData"]
      466 GETTABLEKS                       R60 R52 K108 ["observeActiveDebugTargetIdentifier"]
      468 SETLIST                          R58 R59 2 [1]
      470 CALL                             R56 2 1
      471 GETUPVAL                         R57 1
      472 GETTABLEKS                       R57 R57 K2 ["useCallback"]
      474 NEWCLOSURE                       R58 P8
      475 CAPTURE                          UPVAL U13
      476 CAPTURE                          VAL R1
      477 NEWTABLE                         R59 0 1
      479 GETTABLEKS                       R60 R1 K100 ["observeMap"]
      481 SETLIST                          R59 R60 1 [1]
      483 CALL                             R57 2 1
      484 GETUPVAL                         R58 15
      485 GETTABLEKS                       R58 R58 K37 ["useConsumer"]
      487 CALL                             R58 0 1
      488 GETUPVAL                         R59 16
      489 GETTABLEKS                       R59 R59 K109 ["useSignalState"]
      491 GETTABLEKS                       R60 R4 K110 ["observeSelectedGraphIsEphemeral"]
      493 CALL                             R59 1 1
      494 GETUPVAL                         R60 1
      495 GETTABLEKS                       R60 R60 K111 ["useMemo"]
      497 NEWCLOSURE                       R61 P9
      498 CAPTURE                          VAL R1
      499 CAPTURE                          VAL R2
      500 CAPTURE                          VAL R59
      501 CAPTURE                          VAL R58
      502 CAPTURE                          VAL R12
      503 CAPTURE                          VAL R14
      504 CAPTURE                          VAL R16
      505 CAPTURE                          VAL R15
      506 CAPTURE                          VAL R17
      507 CAPTURE                          VAL R18
      508 CAPTURE                          VAL R32
      509 CAPTURE                          VAL R33
      510 CAPTURE                          VAL R34
      511 CAPTURE                          VAL R22
      512 CAPTURE                          VAL R25
      513 CAPTURE                          VAL R24
      514 CAPTURE                          VAL R27
      515 CAPTURE                          VAL R28
      516 CAPTURE                          VAL R29
      517 CAPTURE                          VAL R30
      518 CAPTURE                          VAL R46
      519 CAPTURE                          VAL R21
      520 CAPTURE                          VAL R19
      521 CAPTURE                          VAL R35
      522 CAPTURE                          VAL R37
      523 CAPTURE                          VAL R20
      524 CAPTURE                          VAL R38
      525 CAPTURE                          VAL R3
      526 CAPTURE                          VAL R53
      527 CAPTURE                          VAL R55
      528 CAPTURE                          UPVAL U14
      529 CAPTURE                          VAL R56
      530 CAPTURE                          VAL R57
      531 NEWTABLE                         R62 0 32
      533 MOVE                             R63 R1
      534 MOVE                             R64 R2
      535 MOVE                             R65 R58
      536 MOVE                             R66 R12
      537 MOVE                             R67 R14
      538 MOVE                             R68 R16
      539 MOVE                             R69 R15
      540 MOVE                             R70 R17
      541 MOVE                             R71 R18
      542 MOVE                             R72 R32
      543 MOVE                             R73 R33
      544 MOVE                             R74 R22
      545 MOVE                             R75 R25
      546 MOVE                             R76 R24
      547 MOVE                             R77 R27
      548 MOVE                             R78 R28
      549 SETLIST                          R62 R63 16 [1]
      551 MOVE                             R63 R29
      552 MOVE                             R64 R30
      553 MOVE                             R65 R46
      554 MOVE                             R66 R21
      555 MOVE                             R67 R19
      556 MOVE                             R68 R35
      557 MOVE                             R69 R37
      558 MOVE                             R70 R20
      559 MOVE                             R71 R38
      560 GETTABLEKS                       R72 R3 K95 ["observe"]
      562 MOVE                             R73 R53
      563 MOVE                             R74 R55
      564 MOVE                             R75 R56
      565 MOVE                             R76 R59
      566 MOVE                             R77 R57
      567 MOVE                             R78 R34
      568 SETLIST                          R62 R63 16 [17]
      570 CALL                             R60 2 1
      571 GETUPVAL                         R61 1
      572 GETTABLEKS                       R61 R61 K112 ["createElement"]
      574 GETUPVAL                         R62 17
      575 GETTABLEKS                       R62 R62 K113 ["Provider"]
      577 DUPTABLE                         R63 K115 [{"value"}]
      578 SETTABLEKS                       R50 R63 K114 ["value"]
      580 DUPTABLE                         R64 K117 [{"ContextStack"}]
      581 GETUPVAL                         R65 1
      582 GETTABLEKS                       R65 R65 K112 ["createElement"]
      584 GETUPVAL                         R66 18
      585 GETTABLEKS                       R66 R66 K116 ["ContextStack"]
      587 DUPTABLE                         R67 K119 [{"providers"}]
      588 NEWTABLE                         R68 0 3
      590 GETUPVAL                         R69 1
      591 GETTABLEKS                       R69 R69 K112 ["createElement"]
      593 GETUPVAL                         R70 14
      594 GETTABLEKS                       R70 R70 K120 ["GraphContext"]
      596 GETTABLEKS                       R70 R70 K113 ["Provider"]
      598 DUPTABLE                         R71 K115 [{"value"}]
      599 SETTABLEKS                       R60 R71 K114 ["value"]
      601 CALL                             R69 2 1
      602 GETUPVAL                         R70 1
      603 GETTABLEKS                       R70 R70 K112 ["createElement"]
      605 GETUPVAL                         R71 19
      606 GETTABLEKS                       R71 R71 K121 ["UIDataModelProvider"]
      608 CALL                             R70 1 1
      609 GETUPVAL                         R71 1
      610 GETTABLEKS                       R71 R71 K112 ["createElement"]
      612 GETUPVAL                         R72 20
      613 GETTABLEKS                       R72 R72 K113 ["Provider"]
      615 DUPTABLE                         R73 K123 [{"timeRange"}]
      616 SETTABLEKS                       R7 R73 K122 ["timeRange"]
      618 CALL                             R71 2 -1
      619 SETLIST                          R68 R69 -1 [1]
      621 SETTABLEKS                       R68 R67 K118 ["providers"]
      623 GETTABLEKS                       R68 R0 K124 ["children"]
      625 CALL                             R65 3 1
      626 SETTABLEKS                       R65 R64 K116 ["ContextStack"]
      628 CALL                             R61 3 -1
      629 RETURN                           R61 -1

PROTO_104:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_105:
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

PROTO_106:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["IsServer"]
        3 CALL                             R0 1 1
        4 JUMPIF                           R0 ; [+2]
        5 LOADNIL                          R0
        6 RETURN                           R0 1
        7 GETUPVAL                         R0 1
        8 CALL                             R0 0 1
        9 RETURN                           R0 1

PROTO_107:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useEffect"]
        3 DUPCLOSURE                       R2 K1 [PROTO_106]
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
      286 GETTABLEKS                       R38 R38 K57 ["getFFlagAnimGraphUI_FixUndoHistory"]
      288 CALL                             R37 1 1
      289 GETIMPORT                        R38 K11 [require]
      291 GETTABLEKS                       R39 R0 K51 ["Flags"]
      293 GETTABLEKS                       R39 R39 K58 ["getFFlagAnimGraphUI_InPlacePreviewEdits"]
      295 CALL                             R38 1 1
      296 GETIMPORT                        R39 K11 [require]
      298 GETTABLEKS                       R40 R0 K51 ["Flags"]
      300 GETTABLEKS                       R40 R40 K59 ["getFFlagAnimGraphUI_KeepDynamicInputOnNodeDelete"]
      302 CALL                             R39 1 1
      303 GETIMPORT                        R40 K11 [require]
      305 GETTABLEKS                       R41 R0 K51 ["Flags"]
      307 GETTABLEKS                       R41 R41 K60 ["getFFlagAnimGraphUI_Localization2"]
      309 CALL                             R40 1 1
      310 GETIMPORT                        R41 K11 [require]
      312 GETTABLEKS                       R42 R0 K51 ["Flags"]
      314 GETTABLEKS                       R42 R42 K61 ["getFFlagAnimGraphUI_NoDuplicateGraphOutputOnInsert"]
      316 CALL                             R41 1 1
      317 GETIMPORT                        R42 K11 [require]
      319 GETTABLEKS                       R43 R0 K51 ["Flags"]
      321 GETTABLEKS                       R43 R43 K62 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
      323 CALL                             R42 1 1
      324 GETIMPORT                        R43 K11 [require]
      326 GETTABLEKS                       R44 R0 K14 ["Util"]
      328 GETTABLEKS                       R44 R44 K63 ["parseAnimationNodeType"]
      330 CALL                             R43 1 1
      331 GETIMPORT                        R44 K11 [require]
      333 GETTABLEKS                       R45 R0 K14 ["Util"]
      335 GETTABLEKS                       R45 R45 K64 ["sanitizeParameterNames"]
      337 CALL                             R44 1 1
      338 GETIMPORT                        R45 K11 [require]
      340 GETTABLEKS                       R46 R0 K46 ["Components"]
      342 GETTABLEKS                       R46 R46 K47 ["NodeView"]
      344 GETTABLEKS                       R46 R46 K48 ["StateMachine"]
      346 GETTABLEKS                       R46 R46 K65 ["supportsStateMachineNode"]
      348 CALL                             R45 1 1
      349 GETIMPORT                        R46 K11 [require]
      351 GETIMPORT                        R47 K1 [script]
      353 GETTABLEKS                       R47 R47 K66 ["useGraphAnalytics"]
      355 CALL                             R46 1 1
      356 GETIMPORT                        R47 K11 [require]
      358 GETTABLEKS                       R48 R0 K67 ["Hooks"]
      360 GETTABLEKS                       R48 R48 K68 ["useNodeDefinitionDestroyHelper"]
      362 CALL                             R47 1 1
      363 GETIMPORT                        R48 K11 [require]
      365 GETTABLEKS                       R49 R0 K67 ["Hooks"]
      367 GETTABLEKS                       R49 R49 K69 ["useObserveNodeSelection"]
      369 CALL                             R48 1 1
      370 GETIMPORT                        R49 K11 [require]
      372 GETTABLEKS                       R50 R0 K67 ["Hooks"]
      374 GETTABLEKS                       R50 R50 K70 ["useParameterDestroyHelper"]
      376 CALL                             R49 1 1
      377 GETIMPORT                        R50 K11 [require]
      379 GETTABLEKS                       R51 R0 K67 ["Hooks"]
      381 GETTABLEKS                       R51 R51 K71 ["useSignalDispatcher"]
      383 CALL                             R50 1 1
      384 GETIMPORT                        R51 K11 [require]
      386 GETTABLEKS                       R52 R0 K67 ["Hooks"]
      388 GETTABLEKS                       R52 R52 K72 ["useValueNodeDestroyHelper"]
      390 CALL                             R51 1 1
      391 NEWTABLE                         R52 64 0
      393 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      395 LOADK                            R54 K74 ["observeGraphNodeMap"]
      396 CALL                             R53 1 1
      397 SETTABLEKS                       R53 R52 K74 ["observeGraphNodeMap"]
      399 GETIMPORT                        R53 K77 [Rect.new]
      401 LOADN                            R54 0
      402 LOADN                            R55 0
      403 LOADN                            R56 0
      404 LOADN                            R57 0
      405 CALL                             R53 4 1
      406 SETTABLEKS                       R53 R52 K78 ["graphRect"]
      408 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      410 LOADK                            R54 K79 ["reorderPinsAsync"]
      411 CALL                             R53 1 1
      412 SETTABLEKS                       R53 R52 K79 ["reorderPinsAsync"]
      414 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      416 LOADK                            R54 K80 ["createNodeAsync"]
      417 CALL                             R53 1 1
      418 SETTABLEKS                       R53 R52 K80 ["createNodeAsync"]
      420 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      422 LOADK                            R54 K81 ["createParameterAsync"]
      423 CALL                             R53 1 1
      424 SETTABLEKS                       R53 R52 K81 ["createParameterAsync"]
      426 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      428 LOADK                            R54 K82 ["createConnectedParameterAsync"]
      429 CALL                             R53 1 1
      430 SETTABLEKS                       R53 R52 K82 ["createConnectedParameterAsync"]
      432 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      434 LOADK                            R54 K83 ["createExistingParameterAsync"]
      435 CALL                             R53 1 1
      436 SETTABLEKS                       R53 R52 K83 ["createExistingParameterAsync"]
      438 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      440 LOADK                            R54 K84 ["selectAllParameterNodesWithNameAsync"]
      441 CALL                             R53 1 1
      442 SETTABLEKS                       R53 R52 K84 ["selectAllParameterNodesWithNameAsync"]
      444 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      446 LOADK                            R54 K85 ["selectNodesAsync"]
      447 CALL                             R53 1 1
      448 SETTABLEKS                       R53 R52 K85 ["selectNodesAsync"]
      450 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      452 LOADK                            R54 K86 ["selectNodesFromRectAsync"]
      453 CALL                             R53 1 1
      454 SETTABLEKS                       R53 R52 K86 ["selectNodesFromRectAsync"]
      456 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      458 LOADK                            R54 K87 ["removeSelectedNodesAsync"]
      459 CALL                             R53 1 1
      460 SETTABLEKS                       R53 R52 K87 ["removeSelectedNodesAsync"]
      462 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      464 LOADK                            R54 K88 ["duplicateSelectedNodesAsync"]
      465 CALL                             R53 1 1
      466 SETTABLEKS                       R53 R52 K88 ["duplicateSelectedNodesAsync"]
      468 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      470 LOADK                            R54 K89 ["selectAllNodesAsync"]
      471 CALL                             R53 1 1
      472 SETTABLEKS                       R53 R52 K89 ["selectAllNodesAsync"]
      474 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      476 LOADK                            R54 K90 ["clearNodeSelectionAsync"]
      477 CALL                             R53 1 1
      478 SETTABLEKS                       R53 R52 K90 ["clearNodeSelectionAsync"]
      480 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      482 LOADK                            R54 K91 ["copySelectedNodesAsync"]
      483 CALL                             R53 1 1
      484 SETTABLEKS                       R53 R52 K91 ["copySelectedNodesAsync"]
      486 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      488 LOADK                            R54 K92 ["cutSelectedNodesAsync"]
      489 CALL                             R53 1 1
      490 SETTABLEKS                       R53 R52 K92 ["cutSelectedNodesAsync"]
      492 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      494 LOADK                            R54 K93 ["pasteNodesAsync"]
      495 CALL                             R53 1 1
      496 SETTABLEKS                       R53 R52 K93 ["pasteNodesAsync"]
      498 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      500 LOADK                            R54 K94 ["setNodePositionsAsync"]
      501 CALL                             R53 1 1
      502 SETTABLEKS                       R53 R52 K94 ["setNodePositionsAsync"]
      504 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      506 LOADK                            R54 K95 ["setNodeSizeAsync"]
      507 CALL                             R53 1 1
      508 SETTABLEKS                       R53 R52 K95 ["setNodeSizeAsync"]
      510 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      512 LOADK                            R54 K96 ["deleteNodeInput"]
      513 CALL                             R53 1 1
      514 SETTABLEKS                       R53 R52 K96 ["deleteNodeInput"]
      516 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      518 LOADK                            R54 K97 ["renameNodeInputAsync"]
      519 CALL                             R53 1 1
      520 SETTABLEKS                       R53 R52 K97 ["renameNodeInputAsync"]
      522 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      524 LOADK                            R54 K98 ["removeNodeInputConnectionAsync"]
      525 CALL                             R53 1 1
      526 SETTABLEKS                       R53 R52 K98 ["removeNodeInputConnectionAsync"]
      528 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      530 LOADK                            R54 K99 ["removeNodeOutputConnectionAsync"]
      531 CALL                             R53 1 1
      532 SETTABLEKS                       R53 R52 K99 ["removeNodeOutputConnectionAsync"]
      534 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      536 LOADK                            R54 K100 ["breakNodeConnectionsAsync"]
      537 CALL                             R53 1 1
      538 SETTABLEKS                       R53 R52 K100 ["breakNodeConnectionsAsync"]
      540 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      542 LOADK                            R54 K101 ["removeParameterAsync"]
      543 CALL                             R53 1 1
      544 SETTABLEKS                       R53 R52 K101 ["removeParameterAsync"]
      546 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      548 LOADK                            R54 K102 ["renameNodeAsync"]
      549 CALL                             R53 1 1
      550 SETTABLEKS                       R53 R52 K102 ["renameNodeAsync"]
      552 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      554 LOADK                            R54 K103 ["renameParameterAsync"]
      555 CALL                             R53 1 1
      556 SETTABLEKS                       R53 R52 K103 ["renameParameterAsync"]
      558 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      560 LOADK                            R54 K104 ["deleteNodeInstanceAsync"]
      561 CALL                             R53 1 1
      562 SETTABLEKS                       R53 R52 K104 ["deleteNodeInstanceAsync"]
      564 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      566 LOADK                            R54 K105 ["showNodeInExplorerAsync"]
      567 CALL                             R53 1 1
      568 SETTABLEKS                       R53 R52 K105 ["showNodeInExplorerAsync"]
      570 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      572 LOADK                            R54 K106 ["setNewConnection"]
      573 CALL                             R53 1 1
      574 SETTABLEKS                       R53 R52 K107 ["setNodeConnectionAsync"]
      576 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      578 LOADK                            R54 K108 ["setCollapsedAsync"]
      579 CALL                             R53 1 1
      580 SETTABLEKS                       R53 R52 K108 ["setCollapsedAsync"]
      582 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      584 LOADK                            R54 K109 ["setNodePropertyAsync"]
      585 CALL                             R53 1 1
      586 SETTABLEKS                       R53 R52 K109 ["setNodePropertyAsync"]
      588 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      590 LOADK                            R54 K110 ["setNodePropertiesAsync"]
      591 CALL                             R53 1 1
      592 SETTABLEKS                       R53 R52 K110 ["setNodePropertiesAsync"]
      594 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      596 LOADK                            R54 K111 ["setInputPinNodePropertyAsync"]
      597 CALL                             R53 1 1
      598 SETTABLEKS                       R53 R52 K111 ["setInputPinNodePropertyAsync"]
      600 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      602 LOADK                            R54 K112 ["setParameterNodeTypeAsync"]
      603 CALL                             R53 1 1
      604 SETTABLEKS                       R53 R52 K112 ["setParameterNodeTypeAsync"]
      606 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      608 LOADK                            R54 K113 ["setExpressionNodeValueAsync"]
      609 CALL                             R53 1 1
      610 SETTABLEKS                       R53 R52 K113 ["setExpressionNodeValueAsync"]
      612 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      614 LOADK                            R54 K114 ["hasGraphOutput"]
      615 CALL                             R53 1 1
      616 SETTABLEKS                       R53 R52 K114 ["hasGraphOutput"]
      618 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      620 LOADK                            R54 K115 ["observeGraphNodeById"]
      621 CALL                             R53 1 1
      622 SETTABLEKS                       R53 R52 K115 ["observeGraphNodeById"]
      624 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      626 LOADK                            R54 K116 ["observeNodeRenderInfoById"]
      627 CALL                             R53 1 1
      628 SETTABLEKS                       R53 R52 K116 ["observeNodeRenderInfoById"]
      630 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      632 LOADK                            R54 K117 ["observeRenderInfoMap"]
      633 CALL                             R53 1 1
      634 SETTABLEKS                       R53 R52 K117 ["observeRenderInfoMap"]
      636 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      638 LOADK                            R54 K118 ["observeNodePropsById"]
      639 CALL                             R53 1 1
      640 SETTABLEKS                       R53 R52 K118 ["observeNodePropsById"]
      642 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      644 LOADK                            R54 K119 ["observeExpressionNodes"]
      645 CALL                             R53 1 1
      646 SETTABLEKS                       R53 R52 K119 ["observeExpressionNodes"]
      648 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      650 LOADK                            R54 K120 ["beginUndoTransaction"]
      651 CALL                             R53 1 1
      652 SETTABLEKS                       R53 R52 K120 ["beginUndoTransaction"]
      654 GETTABLEKS                       R53 R21 K73 ["createUnimplemented"]
      656 LOADK                            R54 K121 ["finishUndoTransaction"]
      657 CALL                             R53 1 1
      658 SETTABLEKS                       R53 R52 K121 ["finishUndoTransaction"]
      660 LOADNIL                          R53
      661 SETTABLEKS                       R53 R52 K122 ["sourceAssetId"]
      663 LOADNIL                          R53
      664 SETTABLEKS                       R53 R52 K123 ["selectedGraphKey"]
      666 GETTABLEKS                       R53 R20 K124 ["createContext"]
      668 MOVE                             R54 R52
      669 CALL                             R53 1 1
      670 DUPTABLE                         R54 K143 [{["GRAPH_PAYLOAD_MAP"] = "NativeGraphContext_GraphPayloadMap", ["GRAPH_RENDER_INFO"] = "NativeGraphContext_GraphRenderInfo", ["GRAPH_NODE_PROPS"] = "NativeGraphContext_GraphNodeProps", ["TIME_RANGE"] = "NativeGraphContext_TimeRange", ["GRAPH_PAYLOAD_GRAPH_RECT"] = "NativeGraphContext_GraphPayloadGraphRect", ["SOURCE_ASSET_ID"] = "NativeGraphContext_SourceAssetId", ["SELECTED_GRAPH_KEY"] = "NativeGraphContext_SelectedGraphKey", ["UNDO_TRANSACTION"] = "NativeGraphContext_UndoTransaction", ["EXPRESSION_NODES"] = "NativeGraphContext_ExpressionNodes"}]
      671 NEWTABLE                         R55 64 0
      673 LOADK                            R56 K144 ["NativeGraphContext_CreateNode"]
      674 SETTABLEKS                       R56 R55 K145 ["CREATE_NODE"]
      676 LOADK                            R56 K146 ["NativeGraphContext_CreateParameterAsync"]
      677 SETTABLEKS                       R56 R55 K147 ["CREATE_PARAMETER"]
      679 LOADK                            R56 K148 ["NativeGraphContext_CreateConnectedParameterAsync"]
      680 SETTABLEKS                       R56 R55 K149 ["CREATE_CONNECTED_PARAMETER"]
      682 LOADK                            R56 K150 ["NativeGraphContext_CreateExistingParameterAsync"]
      683 SETTABLEKS                       R56 R55 K151 ["CREATE_EXISTING_PARAMETER"]
      685 LOADK                            R56 K152 ["NativeGraphContext_GetSelectedGraphInstance"]
      686 SETTABLEKS                       R56 R55 K153 ["GET_SELECTED_GRAPH_INSTANCE"]
      688 LOADK                            R56 K154 ["NativeGraphContext_SetNodeConnectionAsync"]
      689 SETTABLEKS                       R56 R55 K155 ["SET_NODE_CONNECTION"]
      691 LOADK                            R56 K156 ["NativeGraphContext_setNodePropertyAsync"]
      692 SETTABLEKS                       R56 R55 K157 ["SET_NODE_PROPERTY"]
      694 LOADK                            R56 K158 ["NativeGraphContext_setNodePropertiesAsync"]
      695 SETTABLEKS                       R56 R55 K159 ["SET_NODE_PROPERTIES"]
      697 LOADK                            R56 K160 ["NativeGraphContext_SetInputPinNodePropertyAsync"]
      698 SETTABLEKS                       R56 R55 K161 ["SET_INPUT_PIN_NODE_PROPERTY"]
      700 LOADK                            R56 K162 ["NativeGraphContext_ReorderPinsAsync"]
      701 SETTABLEKS                       R56 R55 K163 ["REORDER_PINS"]
      703 LOADK                            R56 K164 ["NativeGraphContext_DeleteNodeInput"]
      704 SETTABLEKS                       R56 R55 K165 ["DELETE_NODE_INPUT"]
      706 LOADK                            R56 K166 ["NativeGraphContext_RenameNodeInput"]
      707 SETTABLEKS                       R56 R55 K167 ["RENAME_NODE_INPUT"]
      709 LOADK                            R56 K168 ["NativeGraphContext_RemoveNodeInputConnection"]
      710 SETTABLEKS                       R56 R55 K169 ["REMOVE_NODE_INPUT_CONNECTION"]
      712 LOADK                            R56 K170 ["NativeGraphContext_RemoveNodeOutputConnectionAsync"]
      713 SETTABLEKS                       R56 R55 K171 ["REMOVE_NODE_OUTPUT_CONNECTION"]
      715 LOADK                            R56 K172 ["NativeGraphContext_RemoveParameterAsync"]
      716 SETTABLEKS                       R56 R55 K173 ["REMOVE_PARAMETER"]
      718 LOADK                            R56 K174 ["NativeGraphContext_RenameNodeAsync"]
      719 SETTABLEKS                       R56 R55 K175 ["RENAME_NODE"]
      721 LOADK                            R56 K176 ["NativeGraphContext_RenameParameterAsync"]
      722 SETTABLEKS                       R56 R55 K177 ["RENAME_PARAMETER"]
      724 LOADK                            R56 K178 ["NativeGraphContext_DeleteNodeInstanceAsync"]
      725 SETTABLEKS                       R56 R55 K179 ["DELETE_NODE_INSTANCE"]
      727 LOADK                            R56 K180 ["NativeGraphContext_ShowNodeInExplorer"]
      728 SETTABLEKS                       R56 R55 K181 ["SHOW_NODE_IN_EXPLORER"]
      730 LOADK                            R56 K182 ["NativeGraphContext_SetNodeSizeAsync"]
      731 SETTABLEKS                       R56 R55 K183 ["SET_NODE_SIZE"]
      733 LOADK                            R56 K184 ["NativeGraphContext_SetCollapsedAsync"]
      734 SETTABLEKS                       R56 R55 K185 ["SET_COLLAPSED"]
      736 LOADK                            R56 K186 ["NativeGraphContext_SetNodePositionsAsync"]
      737 SETTABLEKS                       R56 R55 K187 ["SET_NODE_POSITIONS"]
      739 LOADK                            R56 K188 ["NativeGraphContext_SetParameterNodeTypeAsync"]
      740 SETTABLEKS                       R56 R55 K189 ["SET_PARAMETER_NODE_TYPE"]
      742 LOADK                            R56 K190 ["NativeGraphContext_SelectAllParameterNodesWithNameAsync"]
      743 SETTABLEKS                       R56 R55 K191 ["SELECT_ALL_PARAMETER_NODES_WITH_NAME"]
      745 LOADK                            R56 K192 ["NativeGraphContext_SelectNodes"]
      746 SETTABLEKS                       R56 R55 K193 ["SELECT_NODES"]
      748 LOADK                            R56 K194 ["NativeGraphContext_SelectNodesFromRect"]
      749 SETTABLEKS                       R56 R55 K195 ["SELECT_NODES_FROM_RECT"]
      751 LOADK                            R56 K196 ["NativeGraphContext_DuplicateSelectedNodes"]
      752 SETTABLEKS                       R56 R55 K197 ["DUPLICATE_SELECTED_NODES"]
      754 LOADK                            R56 K198 ["NativeGraphContext_SelectAllNodes"]
      755 SETTABLEKS                       R56 R55 K199 ["SELECT_ALL_NODES"]
      757 LOADK                            R56 K200 ["NativeGraphContext_ClearNodeSelection"]
      758 SETTABLEKS                       R56 R55 K201 ["CLEAR_NODE_SELECTION"]
      760 LOADK                            R56 K202 ["NativeGraphContext_CopySelectedNodes"]
      761 SETTABLEKS                       R56 R55 K203 ["COPY_SELECTED_NODES"]
      763 LOADK                            R56 K204 ["NativeGraphContext_CutSelectedNodes"]
      764 SETTABLEKS                       R56 R55 K205 ["CUT_SELECTED_NODES"]
      766 LOADK                            R56 K206 ["NativeGraphContext_PasteNodes"]
      767 SETTABLEKS                       R56 R55 K207 ["PASTE_NODES"]
      769 LOADK                            R56 K208 ["NativeGraphContext_beginUndoTransaction"]
      770 SETTABLEKS                       R56 R55 K209 ["BEGIN_UNDO_TRANSACTION"]
      772 LOADK                            R56 K210 ["NativeGraphContext_finishUndoTransaction"]
      773 SETTABLEKS                       R56 R55 K211 ["FINISH_UNDO_TRANSACTION"]
      775 LOADK                            R56 K212 ["NativeGraphContext_SetExpressionNodeValueAsync"]
      776 SETTABLEKS                       R56 R55 K213 ["SET_EXPRESSION_NODE_VALUE"]
      778 GETTABLEKS                       R56 R15 K214 ["createBoundAction"]
      780 LOADK                            R57 K215 ["NativeGraphContext_createNode"]
      781 CALL                             R56 1 1
      782 GETTABLEKS                       R57 R15 K214 ["createBoundAction"]
      784 LOADK                            R58 K216 ["NativeGraphContext_setZIndex"]
      785 CALL                             R57 1 1
      786 GETTABLEKS                       R58 R15 K214 ["createBoundAction"]
      788 LOADK                            R59 K217 ["NativeGraphContext_setViewState"]
      789 CALL                             R58 1 1
      790 GETTABLEKS                       R59 R15 K214 ["createBoundAction"]
      792 LOADK                            R60 K218 ["NativeGraphContext_removeNodes"]
      793 CALL                             R59 1 1
      794 GETTABLEKS                       R60 R15 K214 ["createBoundAction"]
      796 LOADK                            R61 K219 ["NativeGraphContext_breakNodeConnections"]
      797 CALL                             R60 1 1
      798 DUPCLOSURE                       R61 K220 [PROTO_0]
      799 DUPCLOSURE                       R62 K221 [PROTO_2]
      800 CAPTURE                          VAL R20
      801 DUPCLOSURE                       R63 K222 [PROTO_81]
      802 CAPTURE                          VAL R8
      803 CAPTURE                          VAL R50
      804 CAPTURE                          VAL R20
      805 CAPTURE                          VAL R17
      806 CAPTURE                          VAL R23
      807 CAPTURE                          VAL R19
      808 CAPTURE                          VAL R22
      809 CAPTURE                          VAL R6
      810 CAPTURE                          VAL R48
      811 CAPTURE                          VAL R13
      812 CAPTURE                          VAL R46
      813 CAPTURE                          VAL R12
      814 CAPTURE                          VAL R25
      815 CAPTURE                          VAL R14
      816 CAPTURE                          VAL R21
      817 CAPTURE                          VAL R37
      818 CAPTURE                          VAL R2
      819 CAPTURE                          VAL R11
      820 CAPTURE                          VAL R34
      821 CAPTURE                          VAL R28
      822 CAPTURE                          VAL R43
      823 CAPTURE                          VAL R41
      824 CAPTURE                          VAL R16
      825 CAPTURE                          VAL R27
      826 CAPTURE                          VAL R42
      827 CAPTURE                          VAL R45
      828 CAPTURE                          VAL R30
      829 CAPTURE                          VAL R36
      830 CAPTURE                          VAL R1
      831 CAPTURE                          VAL R56
      832 CAPTURE                          VAL R61
      833 CAPTURE                          VAL R59
      834 CAPTURE                          VAL R15
      835 CAPTURE                          VAL R32
      836 CAPTURE                          VAL R5
      837 CAPTURE                          VAL R33
      838 CAPTURE                          VAL R47
      839 CAPTURE                          VAL R49
      840 CAPTURE                          VAL R51
      841 CAPTURE                          VAL R60
      842 CAPTURE                          VAL R7
      843 CAPTURE                          VAL R35
      844 CAPTURE                          VAL R40
      845 CAPTURE                          VAL R44
      846 CAPTURE                          VAL R39
      847 CAPTURE                          VAL R62
      848 CAPTURE                          VAL R38
      849 CAPTURE                          VAL R24
      850 CAPTURE                          VAL R57
      851 CAPTURE                          VAL R58
      852 CAPTURE                          VAL R53
      853 CAPTURE                          VAL R31
      854 CAPTURE                          VAL R4
      855 DUPCLOSURE                       R64 K223 [PROTO_103]
      856 CAPTURE                          VAL R50
      857 CAPTURE                          VAL R20
      858 CAPTURE                          VAL R22
      859 CAPTURE                          VAL R15
      860 CAPTURE                          VAL R62
      861 CAPTURE                          VAL R60
      862 CAPTURE                          VAL R57
      863 CAPTURE                          VAL R34
      864 CAPTURE                          VAL R58
      865 CAPTURE                          VAL R59
      866 CAPTURE                          VAL R9
      867 CAPTURE                          VAL R27
      868 CAPTURE                          VAL R26
      869 CAPTURE                          VAL R24
      870 CAPTURE                          VAL R16
      871 CAPTURE                          VAL R56
      872 CAPTURE                          VAL R28
      873 CAPTURE                          VAL R53
      874 CAPTURE                          VAL R21
      875 CAPTURE                          VAL R29
      876 CAPTURE                          VAL R31
      877 DUPCLOSURE                       R65 K224 [PROTO_105]
      878 DUPCLOSURE                       R66 K225 [PROTO_107]
      879 CAPTURE                          VAL R20
      880 CAPTURE                          VAL R3
      881 CAPTURE                          VAL R65
      882 CAPTURE                          VAL R63
      883 DUPTABLE                         R67 K231 [{"Context", "EditableDataModelProvider", "PreviewDataModelProvider", "UIDataModelProvider", "_setupEditorFolderForPreview"}]
      884 SETTABLEKS                       R53 R67 K226 ["Context"]
      886 SETTABLEKS                       R63 R67 K227 ["EditableDataModelProvider"]
      888 SETTABLEKS                       R66 R67 K228 ["PreviewDataModelProvider"]
      890 SETTABLEKS                       R64 R67 K229 ["UIDataModelProvider"]
      892 SETTABLEKS                       R65 R67 K230 ["_setupEditorFolderForPreview"]
      894 RETURN                           R67 1
