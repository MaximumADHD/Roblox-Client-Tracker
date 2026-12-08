PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 LOADNIL                          R2
        3 NAMECALL                         R3 R0 K0 ["GetChildren"]
        5 CALL                             R3 1 3
        6 FORGPREP                         R3
        7 LOADK                            R10 K1 ["Animator"]
        8 NAMECALL                         R8 R7 K2 ["IsA"]
       10 CALL                             R8 2 1
       11 JUMPIFNOT                        R8 ; [+24]
       12 GETIMPORT                        R8 K5 [Instance.fromExisting]
       14 MOVE                             R9 R7
       15 CALL                             R8 1 1
       16 MOVE                             R2 R8
       17 NAMECALL                         R8 R7 K0 ["GetChildren"]
       19 CALL                             R8 1 3
       20 FORGPREP                         R8
       21 LOADNIL                          R13
       22 SETTABLEKS                       R13 R12 K6 ["Parent"]
       24 FASTCALL2                        TABLE_INSERT R1 R12 ; [+5]
       26 MOVE                             R14 R1
       27 MOVE                             R15 R12
       28 GETIMPORT                        R13 K9 [table.insert]
       30 CALL                             R13 2 0
       31 FORGLOOP                         R8 2 ; [-11]
       33 LOADNIL                          R8
       34 SETTABLEKS                       R8 R7 K6 ["Parent"]
       36 FORGLOOP                         R3 2 ; [-30]
       38 JUMPIF                           R2 ; [+11]
       39 GETIMPORT                        R3 K11 [Instance.new]
       41 LOADK                            R4 K1 ["Animator"]
       42 CALL                             R3 1 1
       43 LOADB                            R4 0
       44 SETTABLEKS                       R4 R3 K12 ["Archivable"]
       46 LOADK                            R4 K1 ["Animator"]
       47 SETTABLEKS                       R4 R3 K13 ["Name"]
       49 MOVE                             R2 R3
       50 MOVE                             R3 R1
       51 LOADNIL                          R4
       52 LOADNIL                          R5
       53 FORGPREP                         R3
       54 SETTABLEKS                       R2 R7 K6 ["Parent"]
       56 FORGLOOP                         R3 2 ; [-3]
       58 SETTABLEKS                       R0 R2 K6 ["Parent"]
       60 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["animationTrack"]
        2 LOADN                            R3 0
        3 NAMECALL                         R1 R1 K1 ["Stop"]
        5 CALL                             R1 2 0
        6 GETTABLEKS                       R1 R0 K2 ["animator"]
        8 LOADK                            R3 K3 ["Model"]
        9 NAMECALL                         R1 R1 K4 ["FindFirstAncestorWhichIsA"]
       11 CALL                             R1 2 1
       12 JUMPIFEQKNIL                     R1 ; [+36]
       14 LOADK                            R4 K5 ["Workspace"]
       15 NAMECALL                         R2 R1 K6 ["IsA"]
       17 CALL                             R2 2 1
       18 JUMPIF                           R2 ; [+30]
       19 NAMECALL                         R2 R1 K7 ["GetDescendants"]
       21 CALL                             R2 1 3
       22 FORGPREP                         R2
       23 LOADK                            R9 K8 ["Motor6D"]
       24 NAMECALL                         R7 R6 K6 ["IsA"]
       26 CALL                             R7 2 1
       27 JUMPIFNOT                        R7 ; [+9]
       28 LOADN                            R7 0
       29 SETTABLEKS                       R7 R6 K9 ["CurrentAngle"]
       31 GETIMPORT                        R7 K12 [CFrame.new]
       33 CALL                             R7 0 1
       34 SETTABLEKS                       R7 R6 K13 ["Transform"]
       36 JUMP                             ; [+10]
       37 LOADK                            R9 K14 ["AnimationConstraint"]
       38 NAMECALL                         R7 R6 K6 ["IsA"]
       40 CALL                             R7 2 1
       41 JUMPIFNOT                        R7 ; [+5]
       42 GETIMPORT                        R7 K12 [CFrame.new]
       44 CALL                             R7 0 1
       45 SETTABLEKS                       R7 R6 K13 ["Transform"]
       47 FORGLOOP                         R2 2 ; [-25]
       49 GETUPVAL                         R2 0
       50 NAMECALL                         R2 R2 K15 ["IsRunning"]
       52 CALL                             R2 1 1
       53 JUMPIF                           R2 ; [+6]
       54 GETTABLEKS                       R2 R0 K2 ["animator"]
       56 LOADN                            R4 0
       57 NAMECALL                         R2 R2 K16 ["StepAnimations"]
       59 CALL                             R2 2 0
       60 RETURN                           R0 0

PROTO_2:
        0 LOADK                            R3 K0 ["AnimationGraphDefinition"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+3]
        5 NEWTABLE                         R1 0 0
        7 RETURN                           R1 1
        8 NEWTABLE                         R1 0 0
       10 NAMECALL                         R2 R0 K2 ["GetDescendants"]
       12 CALL                             R2 1 3
       13 FORGPREP                         R2
       14 LOADK                            R9 K3 ["AnimationNodeDefinition"]
       15 NAMECALL                         R7 R6 K1 ["IsA"]
       17 CALL                             R7 2 1
       18 JUMPIFNOT                        R7 ; [+24]
       19 GETTABLEKS                       R7 R6 K4 ["NodeType"]
       21 GETIMPORT                        R8 K8 [Enum.AnimationNodeType.ClipNode]
       23 JUMPIFNOTEQ                      R7 R8 ; [+19]
       25 LOADK                            R9 K9 ["AnimationId"]
       26 NAMECALL                         R7 R6 K10 ["GetAttribute"]
       28 CALL                             R7 2 1
       29 FASTCALL1                        TYPEOF R7 ; [+3]
       30 MOVE                             R9 R7
       31 GETIMPORT                        R8 K12 [typeof]
       33 CALL                             R8 1 1
       34 JUMPIFNOTEQKS                    R8 K13 ["string"] ; [+8]
       36 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       38 MOVE                             R9 R1
       39 MOVE                             R10 R7
       40 GETIMPORT                        R8 K16 [table.insert]
       42 CALL                             R8 2 0
       43 FORGLOOP                         R2 2 ; [-30]
       45 RETURN                           R1 1

PROTO_3:
        0 NAMECALL                         R2 R0 K0 ["GetDebugData"]
        2 CALL                             R2 1 1
        3 LOADB                            R3 0
        4 JUMPIFEQKNIL                     R2 ; [+13]
        6 LOADB                            R3 0
        7 GETIMPORT                        R4 K2 [next]
        9 MOVE                             R5 R2
       10 CALL                             R4 1 1
       11 JUMPIFEQKNIL                     R4 ; [+6]
       13 GETTABLE                         R4 R2 R1
       14 JUMPIFEQKNIL                     R4 ; [+2]
       16 LOADB                            R3 0 +1
       17 LOADB                            R3 1
       18 RETURN                           R3 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["sourceAnimationGraph"]
        2 NAMECALL                         R1 R1 K1 ["Clone"]
        4 CALL                             R1 1 1
        5 LOADNIL                          R2
        6 NAMECALL                         R3 R1 K2 ["GetChildren"]
        8 CALL                             R3 1 3
        9 FORGPREP                         R3
       10 LOADK                            R10 K3 ["AnimationNodeDefinition"]
       11 NAMECALL                         R8 R7 K4 ["IsA"]
       13 CALL                             R8 2 1
       14 JUMPIFNOT                        R8 ; [+8]
       15 GETTABLEKS                       R8 R7 K5 ["NodeType"]
       17 GETIMPORT                        R9 K9 [Enum.AnimationNodeType.GraphOutput]
       19 JUMPIFNOTEQ                      R8 R9 ; [+3]
       21 MOVE                             R2 R7
       22 JUMP                             ; [+2]
       23 FORGLOOP                         R3 2 ; [-14]
       25 JUMPIFNOTEQKNIL                  R2 ; [+12]
       27 GETIMPORT                        R3 K12 [Instance.new]
       29 LOADK                            R4 K3 ["AnimationNodeDefinition"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K9 [Enum.AnimationNodeType.GraphOutput]
       33 SETTABLEKS                       R4 R3 K5 ["NodeType"]
       35 SETTABLEKS                       R1 R3 K13 ["Parent"]
       37 MOVE                             R2 R3
       38 JUMPIFNOTEQKNIL                  R2 ; [+2]
       40 LOADB                            R4 0 +1
       41 LOADB                            R4 1
       42 FASTCALL2K                       ASSERT R4 K14 ; [+4]
       44 LOADK                            R5 K14 ["graphOutput somehow nil"]
       45 GETIMPORT                        R3 K16 [assert]
       47 CALL                             R3 2 0
       48 LOADK                            R5 K17 ["Pose"]
       49 NAMECALL                         R3 R2 K18 ["FindFirstChild"]
       51 CALL                             R3 2 1
       52 JUMPIFNOTEQKNIL                  R3 ; [+10]
       54 GETIMPORT                        R3 K12 [Instance.new]
       56 LOADK                            R4 K19 ["ObjectValue"]
       57 CALL                             R3 1 1
       58 LOADK                            R4 K17 ["Pose"]
       59 SETTABLEKS                       R4 R3 K20 ["Name"]
       61 SETTABLEKS                       R2 R3 K13 ["Parent"]
       63 GETTABLEKS                       R5 R0 K21 ["spotlightedNode"]
       65 GETTABLEKS                       R5 R5 K20 ["Name"]
       67 NAMECALL                         R3 R1 K18 ["FindFirstChild"]
       69 CALL                             R3 2 1
       70 JUMPIFEQKNIL                     R3 ; [+19]
       72 NAMECALL                         R4 R1 K22 ["GetDescendants"]
       74 CALL                             R4 1 3
       75 FORGPREP                         R4
       76 LOADK                            R11 K19 ["ObjectValue"]
       77 NAMECALL                         R9 R8 K4 ["IsA"]
       79 CALL                             R9 2 1
       80 JUMPIFNOT                        R9 ; [+7]
       81 GETTABLEKS                       R9 R8 K23 ["Value"]
       83 JUMPIFNOTEQ                      R9 R3 ; [+4]
       85 LOADNIL                          R9
       86 SETTABLEKS                       R9 R8 K23 ["Value"]
       88 FORGLOOP                         R4 2 ; [-13]
       90 LOADK                            R6 K17 ["Pose"]
       91 NAMECALL                         R4 R2 K18 ["FindFirstChild"]
       93 CALL                             R4 2 1
       94 SETTABLEKS                       R3 R4 K23 ["Value"]
       96 RETURN                           R1 1

PROTO_5:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_5]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_7]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R3 R0 K0 ["key"]
        2 GETTABLEKS                       R4 R1 K0 ["key"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_10:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+17]
        6 MOVE                             R3 R2
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 DUPTABLE                         R10 K2 [{"key", "value"}]
       11 SETTABLEKS                       R6 R10 K0 ["key"]
       13 SETTABLEKS                       R7 R10 K1 ["value"]
       15 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       17 MOVE                             R9 R1
       18 GETIMPORT                        R8 K5 [table.insert]
       20 CALL                             R8 2 0
       21 FORGLOOP                         R3 2 ; [-12]
       23 GETUPVAL                         R4 1
       24 JUMPIFNOT                        R4 ; [+4]
       25 GETUPVAL                         R3 1
       26 MOVE                             R4 R0
       27 CALL                             R3 1 1
       28 JUMP                             ; [+1]
       29 LOADNIL                          R3
       30 JUMPIFNOT                        R3 ; [+55]
       31 GETTABLEKS                       R4 R3 K6 ["inputPinToConnectionMap"]
       33 LOADNIL                          R5
       34 LOADNIL                          R6
       35 FORGPREP                         R4
       36 JUMPIFNOT                        R8 ; [+9]
       37 GETUPVAL                         R9 2
       38 GETTABLEKS                       R9 R9 K7 ["instanceRegistry"]
       40 GETTABLEKS                       R11 R8 K8 ["wireId"]
       42 NAMECALL                         R9 R9 K9 ["idToInstance"]
       44 CALL                             R9 2 1
       45 JUMP                             ; [+1]
       46 LOADNIL                          R9
       47 JUMPIFEQKNIL                     R8 ; [+36]
       49 JUMPIFEQKNIL                     R9 ; [+34]
       51 GETTABLEKS                       R10 R9 K10 ["Parent"]
       53 GETUPVAL                         R11 3
       54 JUMPIFNOTEQ                      R10 R11 ; [+29]
       56 GETTABLEKS                       R10 R8 K11 ["properties"]
       58 LOADNIL                          R11
       59 LOADNIL                          R12
       60 FORGPREP                         R10
       61 DUPTABLE                         R17 K14 [{"key", "value", "propertyName", "inputPinName"}]
       62 LOADK                            R18 K15 ["%*\0%*"]
       63 MOVE                             R20 R7
       64 MOVE                             R21 R13
       65 NAMECALL                         R18 R18 K16 ["format"]
       67 CALL                             R18 3 1
       68 SETTABLEKS                       R18 R17 K0 ["key"]
       70 SETTABLEKS                       R14 R17 K1 ["value"]
       72 SETTABLEKS                       R13 R17 K12 ["propertyName"]
       74 SETTABLEKS                       R7 R17 K13 ["inputPinName"]
       76 FASTCALL2                        TABLE_INSERT R1 R17 ; [+4]
       78 MOVE                             R16 R1
       79 GETIMPORT                        R15 K5 [table.insert]
       81 CALL                             R15 2 0
       82 FORGLOOP                         R10 2 ; [-22]
       84 FORGLOOP                         R4 2 ; [-49]
       86 GETIMPORT                        R4 K18 [table.sort]
       88 MOVE                             R5 R1
       89 DUPCLOSURE                       R6 K19 [PROTO_9]
       90 CALL                             R4 2 0
       91 RETURN                           R1 1

PROTO_11:
        0 DUPTABLE                         R1 K1 [{"datum"}]
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R2 R1 K0 ["datum"]
        6 GETIMPORT                        R2 K4 [table.freeze]
        8 DUPTABLE                         R3 K8 [{"key", "value", "compareValue"}]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K5 ["key"]
       12 SETTABLEKS                       R4 R3 K5 ["key"]
       14 SETTABLEKS                       R1 R3 K6 ["value"]
       16 GETUPVAL                         R4 2
       17 MOVE                             R6 R1
       18 NAMECALL                         R4 R4 K9 ["JSONEncode"]
       20 CALL                             R4 2 1
       21 SETTABLEKS                       R4 R3 K7 ["compareValue"]
       23 CALL                             R2 1 -1
       24 RETURN                           R2 -1

PROTO_12:
        0 DUPTABLE                         R1 K2 [{"datum", "attributes"}]
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R2 R1 K0 ["datum"]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 CALL                             R2 1 1
        9 SETTABLEKS                       R2 R1 K1 ["attributes"]
       11 GETIMPORT                        R2 K5 [table.freeze]
       13 DUPTABLE                         R3 K9 [{"key", "value", "compareValue"}]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K6 ["key"]
       17 SETTABLEKS                       R4 R3 K6 ["key"]
       19 SETTABLEKS                       R1 R3 K7 ["value"]
       21 GETUPVAL                         R4 3
       22 MOVE                             R6 R1
       23 NAMECALL                         R4 R4 K10 ["JSONEncode"]
       25 CALL                             R4 2 1
       26 SETTABLEKS                       R4 R3 K8 ["compareValue"]
       28 CALL                             R2 1 -1
       29 RETURN                           R2 -1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["key"]
        3 GETTABLE                         R1 R2 R3
        4 JUMPIFNOT                        R1 ; [+64]
        5 GETTABLEKS                       R2 R1 K1 ["Type"]
        7 JUMPIFNOTEQKS                    R2 K2 ["Mask"] ; [+61]
        9 GETTABLEKS                       R3 R0 K3 ["value"]
       11 FASTCALL1                        TYPE R3 ; [+2]
       12 GETIMPORT                        R2 K5 [type]
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKS                    R2 K6 ["string"] ; [+53]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K7 ["instanceRegistry"]
       20 GETTABLEKS                       R4 R0 K3 ["value"]
       22 NAMECALL                         R2 R2 K8 ["idToInstance"]
       24 CALL                             R2 2 1
       25 JUMPIF                           R2 ; [+6]
       26 GETUPVAL                         R3 2
       27 GETTABLEKS                       R3 R3 K9 ["of"]
       29 LOADNIL                          R4
       30 CALL                             R3 1 -1
       31 RETURN                           R3 -1
       32 GETUPVAL                         R3 3
       33 MOVE                             R4 R2
       34 GETUPVAL                         R5 1
       35 GETTABLEKS                       R5 R5 K7 ["instanceRegistry"]
       37 CALL                             R3 2 1
       38 GETIMPORT                        R4 K11 [game]
       40 LOADK                            R6 K12 ["AnimGraphMaskFixEnabled"]
       41 NAMECALL                         R4 R4 K13 ["GetEngineFeature"]
       43 CALL                             R4 2 1
       44 JUMPIFNOT                        R4 ; [+9]
       45 GETUPVAL                         R4 4
       46 GETTABLEKS                       R4 R4 K14 ["createComputed"]
       48 NEWCLOSURE                       R5 P0
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R0
       51 CAPTURE                          UPVAL U5
       52 CALL                             R4 1 -1
       53 RETURN                           R4 -1
       54 GETUPVAL                         R4 2
       55 GETTABLEKS                       R4 R4 K15 ["observeAttributes"]
       57 MOVE                             R5 R2
       58 CALL                             R4 1 1
       59 GETUPVAL                         R5 4
       60 GETTABLEKS                       R5 R5 K14 ["createComputed"]
       62 NEWCLOSURE                       R6 P1
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R4
       65 CAPTURE                          VAL R0
       66 CAPTURE                          UPVAL U5
       67 CALL                             R5 1 -1
       68 RETURN                           R5 -1
       69 GETUPVAL                         R2 2
       70 GETTABLEKS                       R2 R2 K9 ["of"]
       72 DUPTABLE                         R3 K19 [{"key", "value", "compareValue", "propertyName", "inputPinName"}]
       73 GETTABLEKS                       R4 R0 K0 ["key"]
       75 SETTABLEKS                       R4 R3 K0 ["key"]
       77 GETTABLEKS                       R4 R0 K3 ["value"]
       79 SETTABLEKS                       R4 R3 K3 ["value"]
       81 GETTABLEKS                       R4 R0 K3 ["value"]
       83 SETTABLEKS                       R4 R3 K16 ["compareValue"]
       85 GETTABLEKS                       R4 R0 K17 ["propertyName"]
       87 SETTABLEKS                       R4 R3 K17 ["propertyName"]
       89 GETTABLEKS                       R4 R0 K18 ["inputPinName"]
       91 SETTABLEKS                       R4 R3 K18 ["inputPinName"]
       93 CALL                             R2 1 -1
       94 RETURN                           R2 -1

PROTO_14:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+10]
        6 MOVE                             R3 R2
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 JUMPIFNOT                        R7 ; [+3]
       11 GETTABLEKS                       R8 R7 K0 ["key"]
       13 SETTABLE                         R7 R1 R8
       14 FORGLOOP                         R3 2 ; [-5]
       16 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R1 1
        1 JUMPIFNOT                        R1 ; [+13]
        2 GETUPVAL                         R0 2
        3 GETUPVAL                         R2 3
        4 GETUPVAL                         R3 4
        5 GETTABLEKS                       R3 R3 K0 ["propertyName"]
        7 GETUPVAL                         R4 4
        8 GETTABLEKS                       R4 R4 K1 ["value"]
       10 GETUPVAL                         R5 1
       11 NAMECALL                         R0 R0 K2 ["UpdateGraphNodeProperty"]
       13 CALL                             R0 5 1
       14 JUMP                             ; [+11]
       15 GETUPVAL                         R0 2
       16 GETUPVAL                         R2 3
       17 GETUPVAL                         R3 4
       18 GETTABLEKS                       R3 R3 K3 ["key"]
       20 GETUPVAL                         R4 4
       21 GETTABLEKS                       R4 R4 K1 ["value"]
       23 NAMECALL                         R0 R0 K2 ["UpdateGraphNodeProperty"]
       25 CALL                             R0 4 1
       26 SETUPVAL                         R0 0
       27 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 SETUPVAL                         R1 1
        5 LOADB                            R3 0
        6 MOVE                             R4 R1
        7 LOADNIL                          R5
        8 LOADNIL                          R6
        9 FORGPREP                         R4
       10 JUMPIFNOT                        R2 ; [+18]
       11 GETTABLEKS                       R10 R8 K0 ["key"]
       13 GETTABLE                         R9 R2 R10
       14 JUMPIFNOT                        R9 ; [+14]
       15 GETTABLEKS                       R10 R8 K0 ["key"]
       17 GETTABLE                         R9 R2 R10
       18 JUMPIFEQ                         R9 R8 ; [+71]
       20 GETTABLEKS                       R10 R8 K0 ["key"]
       22 GETTABLE                         R9 R2 R10
       23 GETTABLEKS                       R9 R9 K1 ["compareValue"]
       25 GETTABLEKS                       R10 R8 K1 ["compareValue"]
       27 JUMPIFEQ                         R9 R10 ; [+62]
       29 GETTABLEKS                       R9 R8 K2 ["inputPinName"]
       31 LOADNIL                          R10
       32 NEWCLOSURE                       R12 P0
       33 CAPTURE                          REF R10
       34 CAPTURE                          VAL R9
       35 CAPTURE                          UPVAL U2
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          VAL R8
       38 FASTPCALL                        pcall 1 ; [+2]
       39 GETIMPORT                        R11 K4 [pcall]
       41 CALL                             R11 1 2
       42 JUMPIF                           R11 ; [+15]
       43 GETIMPORT                        R13 K6 [warn]
       45 LOADK                            R14 K7 ["Failed to update graph node property %*: %*"]
       46 GETTABLEKS                       R16 R8 K8 ["propertyName"]
       48 JUMPIF                           R16 ; [+2]
       49 GETTABLEKS                       R16 R8 K0 ["key"]
       51 ORK                              R17 R12 K9 ["<no error message>"]
       52 NAMECALL                         R14 R14 K10 ["format"]
       54 CALL                             R14 3 1
       55 CALL                             R13 1 0
       56 CLOSEUPVALS                      R10
       57 JUMP                             ; [+32]
       58 JUMPIF                           R10 ; [+28]
       59 JUMPIFNOT                        R2 ; [+27]
       60 GETUPVAL                         R13 4
       61 CALL                             R13 0 1
       62 JUMPIFNOT                        R13 ; [+21]
       63 GETUPVAL                         R14 2
       64 GETUPVAL                         R15 3
       65 NAMECALL                         R16 R14 K11 ["GetDebugData"]
       67 CALL                             R16 1 1
       68 LOADB                            R13 0
       69 JUMPIFEQKNIL                     R16 ; [+13]
       71 LOADB                            R13 0
       72 GETIMPORT                        R17 K13 [next]
       74 MOVE                             R18 R16
       75 CALL                             R17 1 1
       76 JUMPIFEQKNIL                     R17 ; [+6]
       78 GETTABLE                         R17 R16 R15
       79 JUMPIFEQKNIL                     R17 ; [+2]
       81 LOADB                            R13 0 +1
       82 LOADB                            R13 1
       83 JUMPIF                           R13 ; [+3]
       84 GETUPVAL                         R13 5
       85 CALL                             R13 0 0
       86 JUMP                             ; [+2]
       87 JUMPIFNOT                        R10 ; [+1]
       88 LOADB                            R3 1
       89 CLOSEUPVALS                      R10
       90 FORGLOOP                         R4 2 ; [-81]
       92 GETUPVAL                         R4 4
       93 CALL                             R4 0 1
       94 JUMPIFNOT                        R4 ; [+37]
       95 JUMPIFNOT                        R2 ; [+36]
       96 MOVE                             R4 R2
       97 LOADNIL                          R5
       98 LOADNIL                          R6
       99 FORGPREP                         R4
      100 GETTABLEKS                       R9 R8 K2 ["inputPinName"]
      102 JUMPIFNOT                        R9 ; [+27]
      103 GETTABLE                         R9 R1 R7
      104 JUMPIFNOTEQKNIL                  R9 ; [+25]
      106 GETUPVAL                         R10 2
      107 GETUPVAL                         R11 3
      108 NAMECALL                         R12 R10 K11 ["GetDebugData"]
      110 CALL                             R12 1 1
      111 LOADB                            R9 0
      112 JUMPIFEQKNIL                     R12 ; [+13]
      114 LOADB                            R9 0
      115 GETIMPORT                        R13 K13 [next]
      117 MOVE                             R14 R12
      118 CALL                             R13 1 1
      119 JUMPIFEQKNIL                     R13 ; [+6]
      121 GETTABLE                         R13 R12 R11
      122 JUMPIFEQKNIL                     R13 ; [+2]
      124 LOADB                            R9 0 +1
      125 LOADB                            R9 1
      126 JUMPIF                           R9 ; [+3]
      127 GETUPVAL                         R9 5
      128 CALL                             R9 0 0
      129 JUMP                             ; [+2]
      130 FORGLOOP                         R4 2 ; [-31]
      132 GETUPVAL                         R4 6
      133 CALL                             R4 0 1
      134 JUMPIFNOT                        R4 ; [+40]
      135 JUMPIFNOT                        R2 ; [+39]
      136 MOVE                             R4 R2
      137 LOADNIL                          R5
      138 LOADNIL                          R6
      139 FORGPREP                         R4
      140 GETTABLEKS                       R9 R8 K2 ["inputPinName"]
      142 JUMPIF                           R9 ; [+30]
      143 GETTABLE                         R9 R1 R7
      144 JUMPIFNOTEQKNIL                  R9 ; [+28]
      146 GETUPVAL                         R9 4
      147 CALL                             R9 0 1
      148 JUMPIFNOT                        R9 ; [+21]
      149 GETUPVAL                         R10 2
      150 GETUPVAL                         R11 3
      151 NAMECALL                         R12 R10 K11 ["GetDebugData"]
      153 CALL                             R12 1 1
      154 LOADB                            R9 0
      155 JUMPIFEQKNIL                     R12 ; [+13]
      157 LOADB                            R9 0
      158 GETIMPORT                        R13 K13 [next]
      160 MOVE                             R14 R12
      161 CALL                             R13 1 1
      162 JUMPIFEQKNIL                     R13 ; [+6]
      164 GETTABLE                         R13 R12 R11
      165 JUMPIFEQKNIL                     R13 ; [+2]
      167 LOADB                            R9 0 +1
      168 LOADB                            R9 1
      169 JUMPIF                           R9 ; [+3]
      170 GETUPVAL                         R9 5
      171 CALL                             R9 0 0
      172 JUMP                             ; [+2]
      173 FORGLOOP                         R4 2 ; [-34]
      175 JUMPIFNOT                        R3 ; [+16]
      176 GETUPVAL                         R4 7
      177 NAMECALL                         R4 R4 K14 ["IsRunning"]
      179 CALL                             R4 1 1
      180 JUMPIF                           R4 ; [+5]
      181 GETUPVAL                         R4 8
      182 LOADN                            R6 0
      183 NAMECALL                         R4 R4 K15 ["StepAnimations"]
      185 CALL                             R4 2 0
      186 GETUPVAL                         R4 4
      187 CALL                             R4 0 1
      188 JUMPIFNOT                        R4 ; [+3]
      189 JUMPIFNOT                        R2 ; [+2]
      190 GETUPVAL                         R4 9
      191 CALL                             R4 0 0
      192 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_18:
        0 NEWTABLE                         R3 0 0
        2 NAMECALL                         R4 R1 K0 ["GetChildren"]
        4 CALL                             R4 1 3
        5 FORGPREP                         R4
        6 LOADNIL                          R9
        7 GETUPVAL                         R10 0
        8 CALL                             R10 0 1
        9 JUMPIFNOT                        R10 ; [+13]
       10 LOADK                            R12 K1 ["AnimationValueNodeDefinition"]
       11 NAMECALL                         R10 R8 K2 ["IsA"]
       13 CALL                             R10 2 1
       14 JUMPIFNOT                        R10 ; [+8]
       15 GETUPVAL                         R10 1
       16 GETTABLEKS                       R12 R8 K3 ["NodeType"]
       18 NAMECALL                         R10 R10 K4 ["GetAnimationValueNodeDefinition"]
       20 CALL                             R10 2 1
       21 MOVE                             R9 R10
       22 JUMP                             ; [+14]
       23 LOADK                            R12 K5 ["AnimationNodeDefinition"]
       24 NAMECALL                         R10 R8 K2 ["IsA"]
       26 CALL                             R10 2 1
       27 JUMPIFNOT                        R10 ; [+133]
       28 GETUPVAL                         R10 1
       29 GETTABLEKS                       R12 R8 K3 ["NodeType"]
       31 NAMECALL                         R10 R10 K6 ["GetAnimationNodeDefinition"]
       33 CALL                             R10 2 1
       34 MOVE                             R9 R10
       35 JUMP                             ; [+1]
       36 JUMP                             ; [+124]
       37 GETUPVAL                         R10 2
       38 GETTABLEKS                       R10 R10 K7 ["instanceRegistry"]
       40 MOVE                             R12 R8
       41 NAMECALL                         R10 R10 K8 ["instanceToId"]
       43 CALL                             R10 2 1
       44 GETIMPORT                        R11 K10 [game]
       46 LOADK                            R13 K11 ["AnimGraphUpdateGraphNodeDefinitionAPI"]
       47 NAMECALL                         R11 R11 K12 ["GetEngineFeature"]
       49 CALL                             R11 2 1
       50 JUMPIFNOT                        R11 ; [+21]
       51 LOADK                            R13 K5 ["AnimationNodeDefinition"]
       52 NAMECALL                         R11 R8 K2 ["IsA"]
       54 CALL                             R11 2 1
       55 JUMPIFNOT                        R11 ; [+16]
       56 GETUPVAL                         R11 3
       57 MOVE                             R12 R0
       58 MOVE                             R13 R2
       59 MOVE                             R14 R8
       60 MOVE                             R15 R10
       61 GETUPVAL                         R16 4
       62 GETUPVAL                         R17 5
       63 CALL                             R11 6 1
       64 JUMPIFNOT                        R11 ; [+7]
       65 FASTCALL2                        TABLE_INSERT R3 R11 ; [+5]
       67 MOVE                             R13 R3
       68 MOVE                             R14 R11
       69 GETIMPORT                        R12 K15 [table.insert]
       71 CALL                             R12 2 0
       72 GETUPVAL                         R11 6
       73 GETTABLEKS                       R11 R11 K16 ["observeNodePropsById"]
       75 MOVE                             R12 R10
       76 CALL                             R11 1 1
       77 GETUPVAL                         R13 7
       78 CALL                             R13 0 1
       79 JUMPIFNOT                        R13 ; [+11]
       80 LOADK                            R15 K5 ["AnimationNodeDefinition"]
       81 NAMECALL                         R13 R8 K2 ["IsA"]
       83 CALL                             R13 2 1
       84 JUMPIFNOT                        R13 ; [+6]
       85 GETUPVAL                         R12 6
       86 GETTABLEKS                       R12 R12 K17 ["observeGraphNodeById"]
       88 MOVE                             R13 R10
       89 CALL                             R12 1 1
       90 JUMP                             ; [+1]
       91 LOADNIL                          R12
       92 NEWTABLE                         R13 0 0
       94 JUMPIFEQKNIL                     R9 ; [+15]
       96 GETTABLEKS                       R14 R9 K18 ["Properties"]
       98 JUMPIFEQKNIL                     R14 ; [+11]
      100 GETTABLEKS                       R14 R9 K18 ["Properties"]
      102 LOADNIL                          R15
      103 LOADNIL                          R16
      104 FORGPREP                         R14
      105 GETTABLEKS                       R19 R18 K19 ["Name"]
      107 SETTABLE                         R18 R13 R19
      108 FORGLOOP                         R14 2 ; [-4]
      110 GETUPVAL                         R14 8
      111 GETTABLEKS                       R14 R14 K20 ["createComputed"]
      113 NEWCLOSURE                       R15 P0
      114 CAPTURE                          VAL R11
      115 CAPTURE                          VAL R12
      116 CAPTURE                          UPVAL U2
      117 CAPTURE                          VAL R8
      118 CALL                             R14 1 1
      119 GETUPVAL                         R15 9
      120 GETTABLEKS                       R15 R15 K21 ["forEach"]
      122 MOVE                             R16 R14
      123 NEWCLOSURE                       R17 P1
      124 CAPTURE                          VAL R13
      125 CAPTURE                          UPVAL U2
      126 CAPTURE                          UPVAL U9
      127 CAPTURE                          UPVAL U10
      128 CAPTURE                          UPVAL U8
      129 CAPTURE                          UPVAL U11
      130 CALL                             R15 2 1
      131 GETUPVAL                         R16 8
      132 GETTABLEKS                       R16 R16 K20 ["createComputed"]
      134 NEWCLOSURE                       R17 P2
      135 CAPTURE                          VAL R15
      136 CALL                             R16 1 1
      137 LOADNIL                          R17
      138 GETUPVAL                         R18 12
      139 GETTABLEKS                       R18 R18 K22 ["createEffect"]
      141 NEWCLOSURE                       R19 P3
      142 CAPTURE                          VAL R16
      143 CAPTURE                          REF R17
      144 CAPTURE                          VAL R2
      145 CAPTURE                          VAL R10
      146 CAPTURE                          UPVAL U7
      147 CAPTURE                          UPVAL U4
      148 CAPTURE                          UPVAL U13
      149 CAPTURE                          UPVAL U14
      150 CAPTURE                          VAL R0
      151 CAPTURE                          UPVAL U5
      152 CALL                             R18 1 1
      153 FASTCALL2                        TABLE_INSERT R3 R18 ; [+5]
      155 MOVE                             R20 R3
      156 MOVE                             R21 R18
      157 GETIMPORT                        R19 K15 [table.insert]
      159 CALL                             R19 2 0
      160 CLOSEUPVALS                      R17
      161 FORGLOOP                         R4 2 ; [-156]
      163 NEWCLOSURE                       R4 P4
      164 CAPTURE                          VAL R3
      165 RETURN                           R4 1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LoadAnimation"]
        4 CALL                             R0 2 1
        5 NAMECALL                         R1 R0 K1 ["Destroy"]
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 LOADN                            R2 0
        2 NAMECALL                         R0 R0 K0 ["StepAnimations"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 0
        5 GETUPVAL                         R1 2
        6 NAMECALL                         R1 R1 K0 ["Destroy"]
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 3
       10 LOADN                            R3 0
       11 NAMECALL                         R1 R1 K1 ["Stop"]
       13 CALL                             R1 2 0
       14 GETUPVAL                         R1 4
       15 NAMECALL                         R1 R1 K2 ["IsRunning"]
       17 CALL                             R1 1 1
       18 JUMPIF                           R1 ; [+5]
       19 GETUPVAL                         R1 5
       20 LOADN                            R3 0
       21 NAMECALL                         R1 R1 K3 ["StepAnimations"]
       23 CALL                             R1 2 0
       24 GETUPVAL                         R1 3
       25 NAMECALL                         R1 R1 K0 ["Destroy"]
       27 CALL                             R1 1 0
       28 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isPreviewEnabled"]
        3 JUMPIFNOTEQKB                    R0 FALSE ; [+4]
        5 NEWTABLE                         R0 0 0
        7 RETURN                           R0 1
        8 NEWTABLE                         R0 0 0
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K1 ["animationClipsList"]
       13 LOADNIL                          R2
       14 LOADNIL                          R3
       15 FORGPREP                         R1
       16 FASTCALL1                        TYPEOF R5 ; [+3]
       17 MOVE                             R8 R5
       18 GETIMPORT                        R7 K3 [typeof]
       20 CALL                             R7 1 1
       21 JUMPIFNOTEQKS                    R7 K4 ["Instance"] ; [+3]
       23 MOVE                             R6 R5
       24 JUMP                             ; [+2]
       25 GETTABLEKS                       R6 R5 K5 ["clip"]
       27 LOADNIL                          R7
       28 GETUPVAL                         R8 2
       29 MOVE                             R9 R6
       30 CALL                             R8 1 1
       31 GETUPVAL                         R9 0
       32 GETTABLEKS                       R9 R9 K6 ["overrideRig"]
       34 JUMPIF                           R9 ; [+11]
       35 FASTCALL1                        TYPEOF R5 ; [+3]
       36 MOVE                             R10 R5
       37 GETIMPORT                        R9 K3 [typeof]
       39 CALL                             R9 1 1
       40 JUMPIFEQKS                       R9 K4 ["Instance"] ; [+5]
       42 GETTABLEKS                       R9 R5 K7 ["animator"]
       44 JUMPIFNOTEQKNIL                  R9 ; [+34]
       46 GETUPVAL                         R9 3
       47 GETTABLEKS                       R9 R9 K8 ["findAnimatorParent"]
       49 GETUPVAL                         R11 0
       50 GETTABLEKS                       R11 R11 K6 ["overrideRig"]
       52 OR                               R10 R11 R6
       53 CALL                             R9 1 1
       54 JUMPIF                           R9 ; [+2]
       55 CLOSEUPVALS                      R7
       56 JUMP                             ; [+172]
       57 GETUPVAL                         R10 3
       58 GETTABLEKS                       R10 R10 K9 ["findAnimatorParentInParent"]
       60 MOVE                             R11 R9
       61 CALL                             R10 1 1
       62 JUMPIFNOT                        R10 ; [+11]
       63 GETUPVAL                         R11 3
       64 GETTABLEKS                       R11 R11 K10 ["ensureAnimationRigDataInAnimationClip"]
       66 MOVE                             R12 R6
       67 MOVE                             R13 R10
       68 CALL                             R11 2 0
       69 GETUPVAL                         R11 3
       70 GETTABLEKS                       R11 R11 K11 ["ensureAnimationRigDataInHumanoid"]
       72 MOVE                             R12 R10
       73 CALL                             R11 1 0
       74 GETUPVAL                         R11 4
       75 MOVE                             R12 R9
       76 CALL                             R11 1 1
       77 MOVE                             R7 R11
       78 JUMP                             ; [+2]
       79 GETTABLEKS                       R7 R5 K7 ["animator"]
       81 JUMPIFNOTEQKNIL                  R7 ; [+2]
       83 LOADB                            R10 0 +1
       84 LOADB                            R10 1
       85 FASTCALL2K                       ASSERT R10 K12 ; [+4]
       87 LOADK                            R11 K12 ["Luau"]
       88 GETIMPORT                        R9 K14 [assert]
       90 CALL                             R9 2 0
       91 MOVE                             R9 R8
       92 LOADNIL                          R10
       93 LOADNIL                          R11
       94 FORGPREP                         R9
       95 GETIMPORT                        R14 K16 [Instance.new]
       97 LOADK                            R15 K17 ["Animation"]
       98 CALL                             R14 1 1
       99 SETTABLEKS                       R13 R14 K18 ["AnimationId"]
      101 NEWCLOSURE                       R16 P0
      102 CAPTURE                          REF R7
      103 CAPTURE                          VAL R14
      104 FASTPCALL                        pcall 1 ; [+2]
      105 GETIMPORT                        R15 K20 [pcall]
      107 CALL                             R15 1 0
      108 NAMECALL                         R15 R14 K21 ["Destroy"]
      110 CALL                             R15 1 0
      111 FORGLOOP                         R9 2 ; [-17]
      113 MOVE                             R9 R6
      114 GETUPVAL                         R10 5
      115 GETTABLEKS                       R10 R10 K22 ["spotlightedNodeId"]
      117 JUMPIFEQKNIL                     R10 ; [+20]
      119 GETUPVAL                         R10 6
      120 GETTABLEKS                       R10 R10 K23 ["instanceRegistry"]
      122 GETUPVAL                         R12 5
      123 GETTABLEKS                       R12 R12 K22 ["spotlightedNodeId"]
      125 NAMECALL                         R10 R10 K24 ["idToInstance"]
      127 CALL                             R10 2 1
      128 JUMPIFEQKNIL                     R10 ; [+9]
      130 GETUPVAL                         R11 7
      131 DUPTABLE                         R12 K27 [{"sourceAnimationGraph", "spotlightedNode"}]
      132 SETTABLEKS                       R6 R12 K25 ["sourceAnimationGraph"]
      134 SETTABLEKS                       R10 R12 K26 ["spotlightedNode"]
      136 CALL                             R11 1 1
      137 MOVE                             R9 R11
      138 GETUPVAL                         R10 8
      139 MOVE                             R12 R9
      140 NAMECALL                         R10 R10 K28 ["RegisterAnimationClip"]
      142 CALL                             R10 2 1
      143 GETIMPORT                        R11 K16 [Instance.new]
      145 LOADK                            R12 K17 ["Animation"]
      146 CALL                             R11 1 1
      147 LOADK                            R13 K29 ["Animation_"]
      148 GETTABLEKS                       R14 R6 K30 ["Name"]
      150 CONCAT                           R12 R13 R14
      151 SETTABLEKS                       R12 R11 K30 ["Name"]
      153 SETTABLEKS                       R10 R11 K18 ["AnimationId"]
      155 MOVE                             R14 R11
      156 NAMECALL                         R12 R7 K31 ["LoadAnimation"]
      158 CALL                             R12 2 1
      159 GETIMPORT                        R13 K35 [Enum.AnimationPriority.Action4]
      161 SETTABLEKS                       R13 R12 K36 ["Priority"]
      163 LOADB                            R13 1
      164 SETTABLEKS                       R13 R12 K37 ["Looped"]
      166 GETUPVAL                         R13 9
      167 MOVE                             R14 R7
      168 MOVE                             R15 R6
      169 MOVE                             R16 R12
      170 CALL                             R13 3 1
      171 LOADN                            R16 0
      172 LOADN                            R17 1
      173 LOADN                            R18 0
      174 NAMECALL                         R14 R12 K38 ["Play"]
      176 CALL                             R14 4 0
      177 GETUPVAL                         R14 10
      178 GETTABLEKS                       R14 R14 K39 ["current"]
      180 SETTABLEKS                       R14 R12 K40 ["TimePosition"]
      182 GETUPVAL                         R14 11
      183 NAMECALL                         R14 R14 K41 ["IsRunning"]
      185 CALL                             R14 1 1
      186 JUMPIF                           R14 ; [+17]
      187 NEWCLOSURE                       R15 P1
      188 CAPTURE                          REF R7
      189 FASTPCALL                        pcall 1 ; [+2]
      190 GETIMPORT                        R14 K20 [pcall]
      192 CALL                             R14 1 2
      193 JUMPIF                           R14 ; [+10]
      194 GETIMPORT                        R16 K43 [warn]
      196 LOADK                            R18 K44 ["Failed to step animations for preview: "]
      197 FASTCALL1                        TOSTRING R15 ; [+3]
      198 MOVE                             R20 R15
      199 GETIMPORT                        R19 K46 [tostring]
      201 CALL                             R19 1 1
      202 CONCAT                           R17 R18 R19
      203 CALL                             R16 1 0
      204 DUPTABLE                         R16 K51 [{"animationClip", "animationTrack", "animationId", "animator", "destroy"}]
      205 SETTABLEKS                       R6 R16 K47 ["animationClip"]
      207 SETTABLEKS                       R12 R16 K48 ["animationTrack"]
      209 SETTABLEKS                       R10 R16 K49 ["animationId"]
      211 SETTABLEKS                       R7 R16 K7 ["animator"]
      213 NEWCLOSURE                       R17 P2
      214 CAPTURE                          UPVAL U12
      215 CAPTURE                          VAL R13
      216 CAPTURE                          VAL R11
      217 CAPTURE                          VAL R12
      218 CAPTURE                          UPVAL U11
      219 CAPTURE                          REF R7
      220 SETTABLEKS                       R17 R16 K50 ["destroy"]
      222 FASTCALL2                        TABLE_INSERT R0 R16 ; [+4]
      224 MOVE                             R15 R0
      225 GETIMPORT                        R14 K54 [table.insert]
      227 CALL                             R14 2 0
      228 CLOSEUPVALS                      R7
      229 FORGLOOP                         R1 2 ; [-214]
      231 GETIMPORT                        R1 K56 [table.freeze]
      233 MOVE                             R2 R0
      234 CALL                             R1 1 -1
      235 RETURN                           R1 -1

PROTO_23:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["destroy"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_24:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["instanceRegistry"]
        3 GETTABLEKS                       R3 R0 K1 ["animationClip"]
        5 NAMECALL                         R1 R1 K2 ["instanceToId"]
        7 CALL                             R1 2 1
        8 DUPTABLE                         R2 K9 [{["type"] = "edit", ["graphId"], ["rigId"] = "", ["retrievalData"]}]
        9 SETTABLEKS                       R1 R2 K5 ["graphId"]
       11 DUPTABLE                         R3 K14 [{["animationId"], ["graphInstanceId"], ["loadAsEphemeral"] = False}]
       12 GETTABLEKS                       R4 R0 K10 ["animationId"]
       14 SETTABLEKS                       R4 R3 K10 ["animationId"]
       16 SETTABLEKS                       R1 R3 K11 ["graphInstanceId"]
       18 SETTABLEKS                       R3 R2 K8 ["retrievalData"]
       20 RETURN                           R2 1

PROTO_26:
        0 GETIMPORT                        R0 K2 [table.find]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K3 ["current"]
        5 GETUPVAL                         R2 1
        6 CALL                             R0 2 1
        7 JUMPIFNOT                        R0 ; [+4]
        8 GETUPVAL                         R0 2
        9 GETUPVAL                         R1 1
       10 LOADB                            R2 0
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 1
        4 CALL                             R3 0 1
        5 JUMPIFNOT                        R3 ; [+4]
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K0 ["current"]
        9 SETTABLE                         R2 R3 R0
       10 GETTABLEKS                       R3 R0 K1 ["animationTrack"]
       12 NAMECALL                         R3 R3 K2 ["GetDebugData"]
       14 CALL                             R3 1 1
       15 GETUPVAL                         R4 3
       16 CALL                             R4 0 1
       17 JUMPIFNOT                        R4 ; [+20]
       18 JUMPIFNOT                        R1 ; [+19]
       19 JUMPIFEQKNIL                     R3 ; [+7]
       21 GETIMPORT                        R4 K4 [next]
       23 MOVE                             R5 R3
       24 CALL                             R4 1 1
       25 JUMPIFNOTEQKNIL                  R4 ; [+12]
       27 GETUPVAL                         R4 4
       28 GETTABLEKS                       R4 R4 K5 ["RenderStepped"]
       30 NEWCLOSURE                       R6 P0
       31 CAPTURE                          UPVAL U5
       32 CAPTURE                          VAL R0
       33 CAPTURE                          UPVAL U6
       34 NAMECALL                         R4 R4 K6 ["Once"]
       36 CALL                             R4 2 0
       37 RETURN                           R0 0
       38 GETUPVAL                         R4 7
       39 GETTABLEKS                       R4 R4 K7 ["setDebugDataAsync"]
       41 MOVE                             R5 R2
       42 MOVE                             R6 R3
       43 CALL                             R4 2 0
       44 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADB                            R3 1
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_29:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U6
        9 NEWCLOSURE                       R1 P1
       10 CAPTURE                          VAL R0
       11 RETURN                           R1 1

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 MOVE                             R1 R0
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 LOADNIL                          R6
        8 SETTABLE                         R6 R0 R4
        9 GETIMPORT                        R6 K3 [task.spawn]
       11 GETUPVAL                         R7 1
       12 GETTABLEKS                       R7 R7 K4 ["setDebugDataAsync"]
       14 MOVE                             R8 R5
       15 LOADNIL                          R9
       16 CALL                             R6 3 0
       17 FORGLOOP                         R1 2 ; [-11]
       19 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R6 1
        5 GETTABLEKS                       R6 R6 K0 ["current"]
        7 GETTABLE                         R5 R6 R4
        8 JUMPIFNOT                        R5 ; [+26]
        9 GETUPVAL                         R6 1
       10 GETTABLEKS                       R6 R6 K0 ["current"]
       12 LOADNIL                          R7
       13 SETTABLE                         R7 R6 R4
       14 GETUPVAL                         R6 2
       15 CALL                             R6 0 1
       16 JUMPIFNOT                        R6 ; [+10]
       17 GETUPVAL                         R6 3
       18 GETTABLEKS                       R6 R6 K1 ["debugTargetIdentifierToId"]
       20 MOVE                             R7 R5
       21 CALL                             R6 1 1
       22 GETUPVAL                         R7 4
       23 GETTABLEKS                       R7 R7 K0 ["current"]
       25 SETTABLE                         R5 R7 R6
       26 JUMP                             ; [+8]
       27 GETIMPORT                        R6 K4 [task.spawn]
       29 GETUPVAL                         R7 5
       30 GETTABLEKS                       R7 R7 K5 ["setDebugDataAsync"]
       32 MOVE                             R8 R5
       33 LOADNIL                          R9
       34 CALL                             R6 3 0
       35 FORGLOOP                         R0 2 ; [-32]
       37 GETUPVAL                         R0 2
       38 CALL                             R0 0 1
       39 JUMPIFNOT                        R0 ; [+6]
       40 GETIMPORT                        R0 K7 [task.defer]
       42 NEWCLOSURE                       R1 P0
       43 CAPTURE                          UPVAL U4
       44 CAPTURE                          UPVAL U5
       45 CALL                             R0 1 0
       46 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 CALL                             R0 0 1
        7 JUMPIFNOT                        R0 ; [+36]
        8 GETUPVAL                         R0 2
        9 LOADNIL                          R1
       10 LOADNIL                          R2
       11 FORGPREP                         R0
       12 GETTABLEKS                       R5 R4 K0 ["animationClip"]
       14 LOADK                            R7 K1 ["AnimationGraphDefinition"]
       15 NAMECALL                         R5 R5 K2 ["IsA"]
       17 CALL                             R5 2 1
       18 JUMPIFNOT                        R5 ; [+23]
       19 GETUPVAL                         R5 3
       20 GETTABLEKS                       R5 R5 K3 ["debugTargetIdentifierToId"]
       22 GETUPVAL                         R6 4
       23 MOVE                             R7 R4
       24 CALL                             R6 1 -1
       25 CALL                             R5 -1 1
       26 GETUPVAL                         R7 5
       27 GETTABLEKS                       R7 R7 K4 ["current"]
       29 GETTABLE                         R6 R7 R5
       30 JUMPIFEQKNIL                     R6 ; [+11]
       32 GETUPVAL                         R6 5
       33 GETTABLEKS                       R6 R6 K4 ["current"]
       35 LOADNIL                          R7
       36 SETTABLE                         R7 R6 R5
       37 GETIMPORT                        R6 K7 [task.spawn]
       39 GETUPVAL                         R7 6
       40 MOVE                             R8 R4
       41 CALL                             R6 2 0
       42 FORGLOOP                         R0 2 ; [-31]
       44 NEWCLOSURE                       R0 P0
       45 CAPTURE                          UPVAL U2
       46 CAPTURE                          UPVAL U7
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          UPVAL U3
       49 CAPTURE                          UPVAL U5
       50 CAPTURE                          UPVAL U8
       51 RETURN                           R0 1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["animationTrack"]
        3 NAMECALL                         R0 R0 K1 ["ResetGraph"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_34:
        0 JUMPIFNOT                        R1 ; [+11]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R3 R0 K0 ["animationTrack"]
        4 GETTABLEKS                       R4 R0 K1 ["animationClip"]
        6 MOVE                             R5 R1
        7 GETUPVAL                         R6 1
        8 GETTABLEKS                       R6 R6 K2 ["instanceRegistry"]
       10 CALL                             R2 4 1
       11 JUMP                             ; [+1]
       12 LOADNIL                          R2
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          VAL R0
       15 FASTPCALL                        pcall 1 ; [+2]
       16 GETIMPORT                        R3 K4 [pcall]
       18 CALL                             R3 1 2
       19 JUMPIFNOT                        R2 ; [+3]
       20 MOVE                             R5 R2
       21 CALL                             R5 0 1
       22 JUMP                             ; [+1]
       23 LOADB                            R5 1
       24 JUMPIF                           R5 ; [+2]
       25 GETUPVAL                         R6 2
       26 CALL                             R6 0 0
       27 JUMPIFEQKNIL                     R1 ; [+8]
       29 JUMPIFEQKNIL                     R2 ; [+2]
       31 JUMPIF                           R5 ; [+4]
       32 GETIMPORT                        R6 K6 [warn]
       34 LOADK                            R7 K7 ["Switch to State couldn't start the preview in the selected state, so it restarted from the entry state"]
       35 CALL                             R6 1 0
       36 JUMPIFNOT                        R3 ; [+10]
       37 JUMPIFEQKNIL                     R1 ; [+9]
       39 JUMPIFEQKNIL                     R2 ; [+7]
       41 JUMPIFNOT                        R5 ; [+5]
       42 GETUPVAL                         R6 3
       43 GETTABLEKS                       R6 R6 K8 ["current"]
       45 SETTABLE                         R1 R6 R0
       46 JUMP                             ; [+5]
       47 GETUPVAL                         R6 3
       48 GETTABLEKS                       R6 R6 K8 ["current"]
       50 LOADNIL                          R7
       51 SETTABLE                         R7 R6 R0
       52 JUMPIF                           R3 ; [+11]
       53 GETIMPORT                        R6 K6 [warn]
       55 LOADK                            R8 K9 ["Failed to reset animation graph for preview: "]
       56 FASTCALL1                        TOSTRING R4 ; [+3]
       57 MOVE                             R10 R4
       58 GETIMPORT                        R9 K11 [tostring]
       60 CALL                             R9 1 1
       61 CONCAT                           R7 R8 R9
       62 CALL                             R6 1 0
       63 RETURN                           R0 0
       64 GETTABLEKS                       R6 R0 K0 ["animationTrack"]
       66 GETTABLEKS                       R6 R6 K12 ["IsPlaying"]
       68 JUMPIF                           R6 ; [+8]
       69 GETTABLEKS                       R6 R0 K0 ["animationTrack"]
       71 LOADN                            R8 0
       72 LOADN                            R9 1
       73 LOADN                            R10 0
       74 NAMECALL                         R6 R6 K13 ["Play"]
       76 CALL                             R6 4 0
       77 GETUPVAL                         R6 4
       78 NAMECALL                         R6 R6 K14 ["IsRunning"]
       80 CALL                             R6 1 1
       81 JUMPIF                           R6 ; [+6]
       82 GETTABLEKS                       R6 R0 K15 ["animator"]
       84 LOADN                            R8 0
       85 NAMECALL                         R6 R6 K16 ["StepAnimations"]
       87 CALL                             R6 2 0
       88 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["animationClip"]
        6 LOADK                            R8 K1 ["AnimationGraphDefinition"]
        7 NAMECALL                         R6 R6 K2 ["IsA"]
        9 CALL                             R6 2 1
       10 JUMPIFNOT                        R6 ; [+9]
       11 GETUPVAL                         R6 1
       12 MOVE                             R7 R5
       13 MOVE                             R8 R0
       14 CALL                             R6 2 0
       15 GETIMPORT                        R6 K5 [task.spawn]
       17 GETUPVAL                         R7 2
       18 MOVE                             R8 R5
       19 CALL                             R6 2 0
       20 FORGLOOP                         R1 2 ; [-17]
       22 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K0 ["current"]
        7 SETTABLEKS                       R3 R2 K0 ["current"]
        9 GETUPVAL                         R2 3
       10 DUPTABLE                         R3 K3 [{"nodeId", "stateId"}]
       11 SETTABLEKS                       R0 R3 K1 ["nodeId"]
       13 SETTABLEKS                       R1 R3 K2 ["stateId"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["animator"]
        3 GETUPVAL                         R2 1
        4 NAMECALL                         R0 R0 K1 ["StepAnimations"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["animator"]
        3 LOADN                            R2 0
        4 NAMECALL                         R0 R0 K1 ["StepAnimations"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R0 R0 K1 ["trackList"]
        5 GETUPVAL                         R1 1
        6 JUMPIFEQ                         R0 R1 ; [+17]
        8 GETUPVAL                         R0 0
        9 DUPTABLE                         R1 K3 [{"trackList", "byTrack"}]
       10 GETUPVAL                         R2 1
       11 SETTABLEKS                       R2 R1 K1 ["trackList"]
       13 NEWTABLE                         R2 0 0
       15 SETTABLEKS                       R2 R1 K2 ["byTrack"]
       17 SETTABLEKS                       R1 R0 K0 ["current"]
       19 GETUPVAL                         R0 2
       20 NEWTABLE                         R1 0 0
       22 SETTABLEKS                       R1 R0 K0 ["current"]
       24 GETUPVAL                         R0 3
       25 GETTABLEKS                       R0 R0 K4 ["animationParameters"]
       27 GETUPVAL                         R1 3
       28 GETTABLEKS                       R1 R1 K5 ["previewAnimationParameters"]
       30 JUMPIFEQKNIL                     R1 ; [+4]
       32 GETUPVAL                         R1 3
       33 GETTABLEKS                       R0 R1 K5 ["previewAnimationParameters"]
       35 GETUPVAL                         R1 4
       36 GETTABLEKS                       R1 R1 K0 ["current"]
       38 GETUPVAL                         R2 4
       39 SETTABLEKS                       R0 R2 K0 ["current"]
       41 GETUPVAL                         R2 1
       42 LOADNIL                          R3
       43 LOADNIL                          R4
       44 FORGPREP                         R2
       45 GETUPVAL                         R8 0
       46 GETTABLEKS                       R8 R8 K0 ["current"]
       48 GETTABLEKS                       R8 R8 K2 ["byTrack"]
       50 GETTABLE                         R7 R8 R6
       51 JUMPIF                           R7 ; [+8]
       52 NEWTABLE                         R7 0 0
       54 GETUPVAL                         R8 0
       55 GETTABLEKS                       R8 R8 K0 ["current"]
       57 GETTABLEKS                       R8 R8 K2 ["byTrack"]
       59 SETTABLE                         R7 R8 R6
       60 GETTABLEKS                       R8 R6 K6 ["animationTrack"]
       62 NAMECALL                         R8 R8 K7 ["GetParameterDefaults"]
       64 CALL                             R8 1 1
       65 GETUPVAL                         R9 5
       66 GETTABLEKS                       R9 R9 K8 ["getParametersToApply"]
       68 MOVE                             R10 R0
       69 MOVE                             R11 R7
       70 MOVE                             R12 R8
       71 CALL                             R9 3 1
       72 MOVE                             R10 R9
       73 LOADNIL                          R11
       74 LOADNIL                          R12
       75 FORGPREP                         R10
       76 GETTABLEKS                       R15 R6 K6 ["animationTrack"]
       78 MOVE                             R17 R13
       79 MOVE                             R18 R14
       80 NAMECALL                         R15 R15 K9 ["SetParameter"]
       82 CALL                             R15 3 0
       83 SETTABLE                         R14 R7 R13
       84 FORGLOOP                         R10 2 ; [-9]
       86 GETTABLEKS                       R10 R6 K10 ["animationClip"]
       88 LOADK                            R12 K11 ["AnimationGraphDefinition"]
       89 NAMECALL                         R10 R10 K12 ["IsA"]
       91 CALL                             R10 2 1
       92 GETUPVAL                         R11 6
       93 GETTABLEKS                       R11 R11 K13 ["currentTime"]
       95 JUMPIFNOTEQKN                    R11 K14 [0] ; [+53]
       97 GETUPVAL                         R11 7
       98 JUMPIFNOT                        R11 ; [+39]
       99 JUMPIFNOT                        R10 ; [+38]
      100 GETUPVAL                         R12 8
      101 CALL                             R12 0 1
      102 JUMPIFNOT                        R12 ; [+5]
      103 GETUPVAL                         R12 2
      104 GETTABLEKS                       R12 R12 K0 ["current"]
      106 GETTABLE                         R11 R12 R6
      107 JUMP                             ; [+1]
      108 LOADNIL                          R11
      109 JUMPIFNOTEQKNIL                  R11 ; [+5]
      111 GETUPVAL                         R12 9
      112 MOVE                             R13 R6
      113 CALL                             R12 1 0
      114 JUMP                             ; [+11]
      115 GETUPVAL                         R12 5
      116 GETTABLEKS                       R12 R12 K15 ["areParametersEqual"]
      118 MOVE                             R13 R0
      119 MOVE                             R14 R1
      120 CALL                             R12 2 1
      121 JUMPIF                           R12 ; [+4]
      122 GETUPVAL                         R12 9
      123 MOVE                             R13 R6
      124 MOVE                             R14 R11
      125 CALL                             R12 2 0
      126 GETUPVAL                         R12 8
      127 CALL                             R12 0 1
      128 JUMPIFNOT                        R12 ; [+12]
      129 GETUPVAL                         R12 10
      130 LOADN                            R13 0
      131 SETTABLEKS                       R13 R12 K0 ["current"]
      133 GETUPVAL                         R12 11
      134 LOADNIL                          R13
      135 SETTABLEKS                       R13 R12 K0 ["current"]
      137 JUMP                             ; [+3]
      138 GETUPVAL                         R11 12
      139 MOVE                             R12 R6
      140 CALL                             R11 1 0
      141 GETUPVAL                         R11 0
      142 GETTABLEKS                       R11 R11 K0 ["current"]
      144 GETTABLEKS                       R11 R11 K2 ["byTrack"]
      146 LOADNIL                          R12
      147 SETTABLE                         R12 R11 R6
      148 JUMP                             ; [+111]
      149 GETTABLEKS                       R11 R6 K6 ["animationTrack"]
      151 GETTABLEKS                       R11 R11 K16 ["IsPlaying"]
      153 JUMPIF                           R11 ; [+8]
      154 GETTABLEKS                       R11 R6 K6 ["animationTrack"]
      156 LOADN                            R13 0
      157 LOADN                            R14 1
      158 LOADN                            R15 0
      159 NAMECALL                         R11 R11 K17 ["Play"]
      161 CALL                             R11 4 0
      162 JUMPIFNOT                        R10 ; [+68]
      163 GETUPVAL                         R11 10
      164 GETTABLEKS                       R11 R11 K0 ["current"]
      166 GETUPVAL                         R12 11
      167 GETTABLEKS                       R12 R12 K0 ["current"]
      169 JUMPIFEQKNIL                     R12 ; [+11]
      171 GETUPVAL                         R13 6
      172 GETTABLEKS                       R13 R13 K13 ["currentTime"]
      174 JUMPIFNOTLT                      R13 R12 ; [+6]
      176 LOADN                            R11 0
      177 GETUPVAL                         R13 11
      178 LOADNIL                          R14
      179 SETTABLEKS                       R14 R13 K0 ["current"]
      181 GETUPVAL                         R14 6
      182 GETTABLEKS                       R14 R14 K13 ["currentTime"]
      184 SUB                              R13 R14 R11
      185 GETUPVAL                         R14 10
      186 GETUPVAL                         R15 6
      187 GETTABLEKS                       R15 R15 K13 ["currentTime"]
      189 SETTABLEKS                       R15 R14 K0 ["current"]
      191 LOADN                            R14 0
      192 JUMPIFNOTLT                      R14 R13 ; [+6]
      194 GETUPVAL                         R14 2
      195 GETTABLEKS                       R14 R14 K0 ["current"]
      197 LOADNIL                          R15
      198 SETTABLE                         R15 R14 R6
      199 GETUPVAL                         R14 13
      200 NAMECALL                         R14 R14 K18 ["IsRunning"]
      202 CALL                             R14 1 1
      203 JUMPIF                           R14 ; [+21]
      204 LOADN                            R14 0
      205 JUMPIFNOTLT                      R14 R13 ; [+19]
      207 NEWCLOSURE                       R15 P0
      208 CAPTURE                          VAL R6
      209 CAPTURE                          VAL R13
      210 FASTPCALL                        pcall 1 ; [+2]
      211 GETIMPORT                        R14 K20 [pcall]
      213 CALL                             R14 1 2
      214 JUMPIF                           R14 ; [+10]
      215 GETIMPORT                        R16 K22 [warn]
      217 LOADK                            R18 K23 ["Failed to step animations for preview: "]
      218 FASTCALL1                        TOSTRING R15 ; [+3]
      219 MOVE                             R20 R15
      220 GETIMPORT                        R19 K25 [tostring]
      222 CALL                             R19 1 1
      223 CONCAT                           R17 R18 R19
      224 CALL                             R16 1 0
      225 GETIMPORT                        R14 K28 [task.spawn]
      227 GETUPVAL                         R15 14
      228 MOVE                             R16 R6
      229 CALL                             R14 2 0
      230 JUMP                             ; [+29]
      231 GETTABLEKS                       R11 R6 K6 ["animationTrack"]
      233 GETUPVAL                         R12 6
      234 GETTABLEKS                       R12 R12 K13 ["currentTime"]
      236 SETTABLEKS                       R12 R11 K29 ["TimePosition"]
      238 GETUPVAL                         R11 13
      239 NAMECALL                         R11 R11 K18 ["IsRunning"]
      241 CALL                             R11 1 1
      242 JUMPIF                           R11 ; [+17]
      243 NEWCLOSURE                       R12 P1
      244 CAPTURE                          VAL R6
      245 FASTPCALL                        pcall 1 ; [+2]
      246 GETIMPORT                        R11 K20 [pcall]
      248 CALL                             R11 1 2
      249 JUMPIF                           R11 ; [+10]
      250 GETIMPORT                        R13 K22 [warn]
      252 LOADK                            R15 K23 ["Failed to step animations for preview: "]
      253 FASTCALL1                        TOSTRING R12 ; [+3]
      254 MOVE                             R17 R12
      255 GETIMPORT                        R16 K25 [tostring]
      257 CALL                             R16 1 1
      258 CONCAT                           R14 R15 R16
      259 CALL                             R13 1 0
      260 FORGLOOP                         R2 2 ; [-216]
      262 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["nodeId"]
        3 NAMECALL                         R1 R1 K1 ["idToInstance"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+2]
        7 LOADNIL                          R2
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R0 K2 ["inputPinName"]
       11 JUMPIFNOTEQKS                    R2 K3 [""] ; [+7]
       13 GETTABLEKS                       R4 R0 K4 ["propertyName"]
       15 NAMECALL                         R2 R1 K5 ["GetAttribute"]
       17 CALL                             R2 2 -1
       18 RETURN                           R2 -1
       19 GETTABLEKS                       R4 R0 K2 ["inputPinName"]
       21 NAMECALL                         R2 R1 K6 ["FindFirstChild"]
       23 CALL                             R2 2 1
       24 JUMPIFNOT                        R2 ; [+6]
       25 GETTABLEKS                       R5 R0 K4 ["propertyName"]
       27 NAMECALL                         R3 R2 K5 ["GetAttribute"]
       29 CALL                             R3 2 -1
       30 RETURN                           R3 -1
       31 LOADNIL                          R3
       32 RETURN                           R3 1

PROTO_42:
        0 GETUPVAL                         R0 1
        1 GETUPVAL                         R2 2
        2 GETTABLEKS                       R2 R2 K0 ["nodeId"]
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["propertyName"]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K2 ["value"]
       10 GETUPVAL                         R5 2
       11 GETTABLEKS                       R5 R5 K3 ["inputPinName"]
       13 NAMECALL                         R0 R0 K4 ["UpdateGraphNodeProperty"]
       15 CALL                             R0 5 1
       16 SETUPVAL                         R0 0
       17 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R0 1
        1 GETUPVAL                         R2 2
        2 GETTABLEKS                       R2 R2 K0 ["nodeId"]
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["propertyName"]
        7 GETUPVAL                         R4 3
        8 GETUPVAL                         R5 2
        9 GETTABLEKS                       R5 R5 K2 ["inputPinName"]
       11 NAMECALL                         R0 R0 K3 ["UpdateGraphNodeProperty"]
       13 CALL                             R0 5 1
       14 SETUPVAL                         R0 0
       15 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["animator"]
        3 LOADN                            R2 0
        4 NAMECALL                         R0 R0 K1 ["StepAnimations"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["nodeOverrides"]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["instanceRegistry"]
       10 NEWCLOSURE                       R2 P0
       11 CAPTURE                          VAL R1
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K2 ["current"]
       15 GETTABLEKS                       R3 R3 K3 ["trackList"]
       17 GETUPVAL                         R4 4
       18 JUMPIFEQ                         R3 R4 ; [+12]
       20 GETUPVAL                         R3 3
       21 DUPTABLE                         R4 K5 [{"trackList", "byTrack"}]
       22 GETUPVAL                         R5 4
       23 SETTABLEKS                       R5 R4 K3 ["trackList"]
       25 NEWTABLE                         R5 0 0
       27 SETTABLEKS                       R5 R4 K4 ["byTrack"]
       29 SETTABLEKS                       R4 R3 K2 ["current"]
       31 GETUPVAL                         R3 4
       32 LOADNIL                          R4
       33 LOADNIL                          R5
       34 FORGPREP                         R3
       35 GETTABLEKS                       R8 R7 K6 ["animationTrack"]
       37 GETUPVAL                         R10 3
       38 GETTABLEKS                       R10 R10 K2 ["current"]
       40 GETTABLEKS                       R10 R10 K4 ["byTrack"]
       42 GETTABLE                         R9 R10 R7
       43 JUMPIF                           R9 ; [+2]
       44 NEWTABLE                         R9 0 0
       46 GETUPVAL                         R10 3
       47 GETTABLEKS                       R10 R10 K2 ["current"]
       49 GETTABLEKS                       R10 R10 K4 ["byTrack"]
       51 SETTABLE                         R9 R10 R7
       52 LOADB                            R10 0
       53 MOVE                             R11 R0
       54 LOADNIL                          R12
       55 LOADNIL                          R13
       56 FORGPREP                         R11
       57 GETTABLE                         R16 R9 R14
       58 JUMPIFEQ                         R16 R15 ; [+26]
       60 LOADNIL                          R16
       61 NEWCLOSURE                       R18 P1
       62 CAPTURE                          REF R16
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R15
       65 FASTPCALL                        pcall 1 ; [+2]
       66 GETIMPORT                        R17 K8 [pcall]
       68 CALL                             R17 1 2
       69 JUMPIF                           R17 ; [+11]
       70 GETIMPORT                        R19 K10 [warn]
       72 LOADK                            R20 K11 ["Failed to apply node property override %*: %*"]
       73 GETTABLEKS                       R22 R15 K12 ["propertyName"]
       75 ORK                              R23 R18 K13 ["<no error message>"]
       76 NAMECALL                         R20 R20 K14 ["format"]
       78 CALL                             R20 3 1
       79 CALL                             R19 1 0
       80 JUMP                             ; [+2]
       81 JUMPIFNOT                        R16 ; [+1]
       82 LOADB                            R10 1
       83 SETTABLE                         R15 R9 R14
       84 CLOSEUPVALS                      R16
       85 FORGLOOP                         R11 2 ; [-29]
       87 MOVE                             R11 R9
       88 LOADNIL                          R12
       89 LOADNIL                          R13
       90 FORGPREP                         R11
       91 GETTABLE                         R16 R0 R14
       92 JUMPIFNOTEQKNIL                  R16 ; [+61]
       94 GETTABLEKS                       R19 R15 K15 ["nodeId"]
       96 NAMECALL                         R17 R1 K16 ["idToInstance"]
       98 CALL                             R17 2 1
       99 JUMPIF                           R17 ; [+2]
      100 LOADNIL                          R16
      101 JUMP                             ; [+25]
      102 GETTABLEKS                       R18 R15 K17 ["inputPinName"]
      104 JUMPIFNOTEQKS                    R18 K18 [""] ; [+8]
      106 GETTABLEKS                       R20 R15 K12 ["propertyName"]
      108 NAMECALL                         R18 R17 K19 ["GetAttribute"]
      110 CALL                             R18 2 1
      111 MOVE                             R16 R18
      112 JUMP                             ; [+14]
      113 GETTABLEKS                       R20 R15 K17 ["inputPinName"]
      115 NAMECALL                         R18 R17 K20 ["FindFirstChild"]
      117 CALL                             R18 2 1
      118 JUMPIFNOT                        R18 ; [+7]
      119 GETTABLEKS                       R21 R15 K12 ["propertyName"]
      121 NAMECALL                         R19 R18 K19 ["GetAttribute"]
      123 CALL                             R19 2 1
      124 MOVE                             R16 R19
      125 JUMP                             ; [+1]
      126 LOADNIL                          R16
      127 LOADNIL                          R17
      128 NEWCLOSURE                       R19 P2
      129 CAPTURE                          REF R17
      130 CAPTURE                          VAL R8
      131 CAPTURE                          VAL R15
      132 CAPTURE                          VAL R16
      133 FASTPCALL                        pcall 1 ; [+2]
      134 GETIMPORT                        R18 K8 [pcall]
      136 CALL                             R18 1 2
      137 JUMPIF                           R18 ; [+11]
      138 GETIMPORT                        R20 K10 [warn]
      140 LOADK                            R21 K21 ["Failed to revert node property override %*: %*"]
      141 GETTABLEKS                       R23 R15 K12 ["propertyName"]
      143 ORK                              R24 R19 K13 ["<no error message>"]
      144 NAMECALL                         R21 R21 K14 ["format"]
      146 CALL                             R21 3 1
      147 CALL                             R20 1 0
      148 JUMP                             ; [+2]
      149 JUMPIFNOT                        R17 ; [+1]
      150 LOADB                            R10 1
      151 LOADNIL                          R20
      152 SETTABLE                         R20 R9 R14
      153 CLOSEUPVALS                      R17
      154 FORGLOOP                         R11 2 ; [-64]
      156 JUMPIFNOT                        R10 ; [+27]
      157 GETUPVAL                         R11 5
      158 NAMECALL                         R11 R11 K22 ["IsRunning"]
      160 CALL                             R11 1 1
      161 JUMPIF                           R11 ; [+17]
      162 NEWCLOSURE                       R12 P3
      163 CAPTURE                          VAL R7
      164 FASTPCALL                        pcall 1 ; [+2]
      165 GETIMPORT                        R11 K8 [pcall]
      167 CALL                             R11 1 2
      168 JUMPIF                           R11 ; [+10]
      169 GETIMPORT                        R13 K10 [warn]
      171 LOADK                            R15 K23 ["Failed to step animations for preview: "]
      172 FASTCALL1                        TOSTRING R12 ; [+3]
      173 MOVE                             R17 R12
      174 GETIMPORT                        R16 K25 [tostring]
      176 CALL                             R16 1 1
      177 CONCAT                           R14 R15 R16
      178 CALL                             R13 1 0
      179 GETIMPORT                        R11 K28 [task.spawn]
      181 GETUPVAL                         R12 6
      182 MOVE                             R13 R7
      183 CALL                             R11 2 0
      184 FORGLOOP                         R3 2 ; [-150]
      186 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKN                    R0 K0 [0] ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 LOADNIL                          R2
        7 FORGPREP                         R0
        8 GETIMPORT                        R5 K3 [task.spawn]
       10 GETUPVAL                         R6 2
       11 MOVE                             R7 R4
       12 CALL                             R5 2 0
       13 FORGLOOP                         R0 2 ; [-6]
       15 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K0 ["useContext"]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K1 ["Context"]
       20 CALL                             R3 1 1
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K0 ["useContext"]
       24 GETUPVAL                         R5 4
       25 GETTABLEKS                       R5 R5 K1 ["Context"]
       27 CALL                             R4 1 1
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K0 ["useContext"]
       31 GETUPVAL                         R6 5
       32 GETTABLEKS                       R6 R6 K1 ["Context"]
       34 CALL                             R5 1 1
       35 GETUPVAL                         R6 0
       36 GETTABLEKS                       R6 R6 K0 ["useContext"]
       38 GETUPVAL                         R7 6
       39 GETTABLEKS                       R7 R7 K2 ["NodePropertyOverrideContext"]
       41 GETTABLEKS                       R7 R7 K1 ["Context"]
       43 CALL                             R6 1 1
       44 GETUPVAL                         R7 0
       45 GETTABLEKS                       R7 R7 K0 ["useContext"]
       47 GETUPVAL                         R8 6
       48 GETTABLEKS                       R8 R8 K3 ["SpotlightedNodeContext"]
       50 GETTABLEKS                       R8 R8 K1 ["Context"]
       52 CALL                             R7 1 1
       53 GETUPVAL                         R8 0
       54 GETTABLEKS                       R8 R8 K0 ["useContext"]
       56 GETUPVAL                         R9 7
       57 GETTABLEKS                       R9 R9 K1 ["Context"]
       59 CALL                             R8 1 1
       60 GETUPVAL                         R9 0
       61 GETTABLEKS                       R9 R9 K4 ["useState"]
       63 LOADN                            R10 0
       64 CALL                             R9 1 2
       65 GETUPVAL                         R11 0
       66 GETTABLEKS                       R11 R11 K4 ["useState"]
       68 LOADN                            R12 0
       69 CALL                             R11 1 2
       70 GETUPVAL                         R13 0
       71 GETTABLEKS                       R13 R13 K5 ["useCallback"]
       73 NEWCLOSURE                       R14 P0
       74 CAPTURE                          VAL R10
       75 NEWTABLE                         R15 0 0
       77 CALL                             R13 2 1
       78 GETUPVAL                         R14 0
       79 GETTABLEKS                       R14 R14 K5 ["useCallback"]
       81 NEWCLOSURE                       R15 P1
       82 CAPTURE                          VAL R12
       83 NEWTABLE                         R16 0 0
       85 CALL                             R14 2 1
       86 GETUPVAL                         R15 0
       87 GETTABLEKS                       R15 R15 K5 ["useCallback"]
       89 NEWCLOSURE                       R16 P2
       90 CAPTURE                          UPVAL U8
       91 CAPTURE                          UPVAL U9
       92 CAPTURE                          VAL R5
       93 CAPTURE                          UPVAL U10
       94 CAPTURE                          VAL R13
       95 CAPTURE                          VAL R14
       96 CAPTURE                          VAL R4
       97 CAPTURE                          UPVAL U11
       98 CAPTURE                          UPVAL U12
       99 CAPTURE                          UPVAL U13
      100 CAPTURE                          UPVAL U14
      101 CAPTURE                          UPVAL U15
      102 CAPTURE                          UPVAL U16
      103 CAPTURE                          UPVAL U17
      104 CAPTURE                          UPVAL U18
      105 NEWTABLE                         R17 0 5
      107 GETTABLEKS                       R18 R5 K6 ["instanceRegistry"]
      109 GETTABLEKS                       R19 R4 K7 ["observeNodePropsById"]
      111 GETTABLEKS                       R20 R4 K8 ["observeGraphNodeById"]
      113 MOVE                             R21 R13
      114 MOVE                             R22 R14
      115 SETLIST                          R17 R18 5 [1]
      117 CALL                             R15 2 1
      118 GETUPVAL                         R16 19
      119 GETTABLEKS                       R16 R16 K9 ["useRefToState"]
      121 GETTABLEKS                       R17 R0 K10 ["currentTime"]
      123 CALL                             R16 1 1
      124 GETUPVAL                         R17 0
      125 GETTABLEKS                       R17 R17 K11 ["useMemo"]
      127 NEWCLOSURE                       R18 P3
      128 CAPTURE                          VAL R0
      129 CAPTURE                          VAL R1
      130 CAPTURE                          UPVAL U20
      131 CAPTURE                          UPVAL U21
      132 CAPTURE                          UPVAL U22
      133 CAPTURE                          VAL R7
      134 CAPTURE                          VAL R5
      135 CAPTURE                          UPVAL U23
      136 CAPTURE                          UPVAL U9
      137 CAPTURE                          VAL R15
      138 CAPTURE                          VAL R16
      139 CAPTURE                          UPVAL U18
      140 CAPTURE                          UPVAL U24
      141 NEWTABLE                         R19 0 9
      143 GETTABLEKS                       R20 R1 K12 ["animationClipsList"]
      145 GETTABLEKS                       R21 R5 K6 ["instanceRegistry"]
      147 MOVE                             R22 R16
      148 GETTABLEKS                       R23 R0 K13 ["isPreviewEnabled"]
      150 GETTABLEKS                       R24 R0 K14 ["overrideRig"]
      152 MOVE                             R25 R15
      153 MOVE                             R26 R9
      154 GETTABLEKS                       R27 R7 K15 ["spotlightedNodeId"]
      156 GETUPVAL                         R29 25
      157 CALL                             R29 0 1
      158 JUMPIFNOT                        R29 ; [+3]
      159 GETTABLEKS                       R28 R8 K16 ["clipReloadVersions"]
      161 JUMP                             ; [+1]
      162 LOADNIL                          R28
      163 SETLIST                          R19 R20 9 [1]
      165 CALL                             R17 2 1
      166 GETUPVAL                         R18 0
      167 GETTABLEKS                       R18 R18 K17 ["useEffect"]
      169 NEWCLOSURE                       R19 P4
      170 CAPTURE                          VAL R17
      171 NEWTABLE                         R20 0 1
      173 MOVE                             R21 R17
      174 SETLIST                          R20 R21 1 [1]
      176 CALL                             R18 2 0
      177 GETUPVAL                         R18 0
      178 GETTABLEKS                       R18 R18 K5 ["useCallback"]
      180 NEWCLOSURE                       R19 P5
      181 CAPTURE                          VAL R5
      182 NEWTABLE                         R20 0 1
      184 GETTABLEKS                       R21 R5 K6 ["instanceRegistry"]
      186 SETLIST                          R20 R21 1 [1]
      188 CALL                             R18 2 1
      189 GETUPVAL                         R19 0
      190 GETTABLEKS                       R19 R19 K18 ["useRef"]
      192 NEWTABLE                         R20 0 0
      194 CALL                             R19 1 1
      195 GETUPVAL                         R20 0
      196 GETTABLEKS                       R20 R20 K18 ["useRef"]
      198 NEWTABLE                         R21 0 0
      200 CALL                             R20 1 1
      201 GETUPVAL                         R21 19
      202 GETTABLEKS                       R21 R21 K9 ["useRefToState"]
      204 MOVE                             R22 R17
      205 CALL                             R21 1 1
      206 GETUPVAL                         R22 0
      207 GETTABLEKS                       R22 R22 K11 ["useMemo"]
      209 NEWCLOSURE                       R23 P6
      210 CAPTURE                          VAL R18
      211 CAPTURE                          UPVAL U26
      212 CAPTURE                          VAL R19
      213 CAPTURE                          UPVAL U11
      214 CAPTURE                          UPVAL U18
      215 CAPTURE                          VAL R21
      216 CAPTURE                          VAL R3
      217 NEWTABLE                         R24 0 3
      219 GETTABLEKS                       R25 R3 K19 ["setDebugDataAsync"]
      221 MOVE                             R26 R18
      222 MOVE                             R27 R21
      223 SETLIST                          R24 R25 3 [1]
      225 CALL                             R22 2 1
      226 GETUPVAL                         R23 0
      227 GETTABLEKS                       R23 R23 K17 ["useEffect"]
      229 NEWCLOSURE                       R24 P7
      230 CAPTURE                          UPVAL U26
      231 CAPTURE                          UPVAL U11
      232 CAPTURE                          VAL R17
      233 CAPTURE                          UPVAL U27
      234 CAPTURE                          VAL R18
      235 CAPTURE                          VAL R20
      236 CAPTURE                          VAL R22
      237 CAPTURE                          VAL R19
      238 CAPTURE                          VAL R3
      239 NEWTABLE                         R25 0 4
      241 MOVE                             R26 R17
      242 GETTABLEKS                       R27 R3 K19 ["setDebugDataAsync"]
      244 MOVE                             R28 R18
      245 MOVE                             R29 R22
      246 SETLIST                          R25 R26 4 [1]
      248 CALL                             R23 2 0
      249 GETUPVAL                         R23 0
      250 GETTABLEKS                       R23 R23 K18 ["useRef"]
      252 GETTABLEKS                       R24 R0 K10 ["currentTime"]
      254 CALL                             R23 1 1
      255 GETUPVAL                         R24 0
      256 GETTABLEKS                       R24 R24 K18 ["useRef"]
      258 LOADNIL                          R25
      259 CALL                             R24 1 1
      260 GETUPVAL                         R25 0
      261 GETTABLEKS                       R25 R25 K18 ["useRef"]
      263 NEWTABLE                         R26 0 0
      265 CALL                             R25 1 1
      266 GETUPVAL                         R26 0
      267 GETTABLEKS                       R26 R26 K5 ["useCallback"]
      269 NEWCLOSURE                       R27 P8
      270 CAPTURE                          UPVAL U28
      271 CAPTURE                          VAL R5
      272 CAPTURE                          VAL R13
      273 CAPTURE                          VAL R25
      274 CAPTURE                          UPVAL U18
      275 NEWTABLE                         R28 0 2
      277 GETTABLEKS                       R29 R5 K6 ["instanceRegistry"]
      279 MOVE                             R30 R13
      280 SETLIST                          R28 R29 2 [1]
      282 CALL                             R26 2 1
      283 GETUPVAL                         R27 0
      284 GETTABLEKS                       R27 R27 K5 ["useCallback"]
      286 NEWCLOSURE                       R28 P9
      287 CAPTURE                          VAL R17
      288 CAPTURE                          VAL R26
      289 CAPTURE                          VAL R22
      290 NEWTABLE                         R29 0 3
      292 MOVE                             R30 R17
      293 MOVE                             R31 R26
      294 MOVE                             R32 R22
      295 SETLIST                          R29 R30 3 [1]
      297 CALL                             R27 2 1
      298 GETUPVAL                         R28 0
      299 GETTABLEKS                       R28 R28 K5 ["useCallback"]
      301 NEWCLOSURE                       R29 P10
      302 CAPTURE                          UPVAL U29
      303 CAPTURE                          VAL R27
      304 NEWTABLE                         R30 0 1
      306 MOVE                             R31 R27
      307 SETLIST                          R30 R31 1 [1]
      309 CALL                             R28 2 1
      310 GETUPVAL                         R29 0
      311 GETTABLEKS                       R29 R29 K5 ["useCallback"]
      313 NEWCLOSURE                       R30 P11
      314 CAPTURE                          UPVAL U29
      315 CAPTURE                          VAL R24
      316 CAPTURE                          VAL R23
      317 CAPTURE                          VAL R27
      318 NEWTABLE                         R31 0 3
      320 MOVE                             R32 R27
      321 MOVE                             R33 R24
      322 MOVE                             R34 R23
      323 SETLIST                          R31 R32 3 [1]
      325 CALL                             R29 2 1
      326 GETUPVAL                         R30 0
      327 GETTABLEKS                       R30 R30 K18 ["useRef"]
      329 DUPTABLE                         R31 K23 [{["trackList"] = , ["byTrack"]}]
      330 NEWTABLE                         R32 0 0
      332 SETTABLEKS                       R32 R31 K22 ["byTrack"]
      334 CALL                             R30 1 1
      335 GETUPVAL                         R31 0
      336 GETTABLEKS                       R31 R31 K18 ["useRef"]
      338 LOADNIL                          R32
      339 CALL                             R31 1 1
      340 GETUPVAL                         R32 0
      341 GETTABLEKS                       R32 R32 K17 ["useEffect"]
      343 NEWCLOSURE                       R33 P12
      344 CAPTURE                          VAL R30
      345 CAPTURE                          VAL R17
      346 CAPTURE                          VAL R25
      347 CAPTURE                          VAL R2
      348 CAPTURE                          VAL R31
      349 CAPTURE                          UPVAL U30
      350 CAPTURE                          VAL R0
      351 CAPTURE                          UPVAL U29
      352 CAPTURE                          UPVAL U31
      353 CAPTURE                          VAL R26
      354 CAPTURE                          VAL R23
      355 CAPTURE                          VAL R24
      356 CAPTURE                          UPVAL U24
      357 CAPTURE                          UPVAL U18
      358 CAPTURE                          VAL R22
      359 NEWTABLE                         R34 0 6
      361 GETTABLEKS                       R35 R0 K24 ["isPlaying"]
      363 GETTABLEKS                       R36 R0 K10 ["currentTime"]
      365 MOVE                             R37 R17
      366 GETTABLEKS                       R38 R2 K25 ["animationParameters"]
      368 MOVE                             R39 R26
      369 MOVE                             R40 R22
      370 SETLIST                          R34 R35 6 [1]
      372 CALL                             R32 2 0
      373 GETUPVAL                         R32 0
      374 GETTABLEKS                       R32 R32 K18 ["useRef"]
      376 DUPTABLE                         R33 K23 [{["trackList"] = , ["byTrack"]}]
      377 NEWTABLE                         R34 0 0
      379 SETTABLEKS                       R34 R33 K22 ["byTrack"]
      381 CALL                             R32 1 1
      382 GETUPVAL                         R33 0
      383 GETTABLEKS                       R33 R33 K17 ["useEffect"]
      385 NEWCLOSURE                       R34 P13
      386 CAPTURE                          UPVAL U32
      387 CAPTURE                          VAL R6
      388 CAPTURE                          VAL R5
      389 CAPTURE                          VAL R32
      390 CAPTURE                          VAL R17
      391 CAPTURE                          UPVAL U18
      392 CAPTURE                          VAL R22
      393 NEWTABLE                         R35 0 4
      395 MOVE                             R36 R17
      396 GETTABLEKS                       R37 R6 K26 ["nodeOverrides"]
      398 GETTABLEKS                       R38 R5 K6 ["instanceRegistry"]
      400 MOVE                             R39 R22
      401 SETLIST                          R35 R36 4 [1]
      403 CALL                             R33 2 0
      404 GETUPVAL                         R33 0
      405 GETTABLEKS                       R33 R33 K17 ["useEffect"]
      407 NEWCLOSURE                       R34 P14
      408 CAPTURE                          VAL R11
      409 CAPTURE                          VAL R17
      410 CAPTURE                          VAL R22
      411 NEWTABLE                         R35 0 3
      413 MOVE                             R36 R11
      414 MOVE                             R37 R17
      415 MOVE                             R38 R22
      416 SETLIST                          R35 R36 3 [1]
      418 CALL                             R33 2 0
      419 RETURN                           R28 2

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
       15 LOADK                            R4 K8 ["HttpService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K9 ["RunService"]
       22 NAMECALL                         R3 R3 K7 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R0 K12 ["Contexts"]
       29 GETTABLEKS                       R5 R5 K13 ["AnimationParameterContext"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Contexts"]
       36 GETTABLEKS                       R6 R6 K14 ["AnimationPreviewClipsContext"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K11 [require]
       41 GETTABLEKS                       R7 R0 K15 ["Util"]
       43 GETTABLEKS                       R7 R7 K16 ["Rig"]
       45 GETTABLEKS                       R7 R7 K17 ["AnimationRigDataUtils"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K11 [require]
       50 GETTABLEKS                       R8 R0 K12 ["Contexts"]
       52 GETTABLEKS                       R8 R8 K18 ["GraphDebugDataContext"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K11 [require]
       57 GETTABLEKS                       R9 R0 K12 ["Contexts"]
       59 GETTABLEKS                       R9 R9 K18 ["GraphDebugDataContext"]
       61 GETTABLEKS                       R9 R9 K19 ["GraphDebugDataUtils"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K11 [require]
       66 GETTABLEKS                       R10 R0 K12 ["Contexts"]
       68 GETTABLEKS                       R10 R10 K20 ["InstanceRegistryContext"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K11 [require]
       73 GETTABLEKS                       R11 R0 K12 ["Contexts"]
       75 GETTABLEKS                       R11 R11 K21 ["NativeGraphContext"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K11 [require]
       80 GETTABLEKS                       R12 R0 K22 ["Parent"]
       82 GETTABLEKS                       R12 R12 K23 ["NodeGraphing"]
       84 CALL                             R11 1 1
       85 GETIMPORT                        R12 K11 [require]
       87 GETTABLEKS                       R13 R0 K12 ["Contexts"]
       89 GETTABLEKS                       R13 R13 K24 ["PlayStateContext"]
       91 GETTABLEKS                       R13 R13 K25 ["PreviewParameterUtils"]
       93 CALL                             R12 1 1
       94 GETIMPORT                        R13 K11 [require]
       96 GETTABLEKS                       R14 R0 K12 ["Contexts"]
       98 GETTABLEKS                       R14 R14 K26 ["PublishedClipContext"]
      100 CALL                             R13 1 1
      101 GETIMPORT                        R14 K11 [require]
      103 GETTABLEKS                       R15 R0 K22 ["Parent"]
      105 GETTABLEKS                       R15 R15 K27 ["React"]
      107 CALL                             R14 1 1
      108 GETIMPORT                        R15 K11 [require]
      110 GETTABLEKS                       R16 R0 K22 ["Parent"]
      112 GETTABLEKS                       R16 R16 K28 ["ReactUtils"]
      114 CALL                             R15 1 1
      115 GETIMPORT                        R16 K11 [require]
      117 GETTABLEKS                       R17 R0 K15 ["Util"]
      119 GETTABLEKS                       R17 R17 K29 ["Signals"]
      121 GETTABLEKS                       R17 R17 K30 ["Experimental"]
      123 GETTABLEKS                       R17 R17 K31 ["SignalExperimentalUtils"]
      125 CALL                             R16 1 1
      126 GETIMPORT                        R17 K11 [require]
      128 GETTABLEKS                       R18 R0 K22 ["Parent"]
      130 GETTABLEKS                       R18 R18 K29 ["Signals"]
      132 CALL                             R17 1 1
      133 GETIMPORT                        R18 K11 [require]
      135 GETTABLEKS                       R19 R0 K15 ["Util"]
      137 GETTABLEKS                       R19 R19 K29 ["Signals"]
      139 GETTABLEKS                       R19 R19 K32 ["SignalsInstanceUtils"]
      141 CALL                             R18 1 1
      142 GETIMPORT                        R19 K11 [require]
      144 GETIMPORT                        R20 K1 [script]
      146 GETTABLEKS                       R20 R20 K22 ["Parent"]
      148 GETTABLEKS                       R20 R20 K33 ["bindAnimationNodeDefinition"]
      150 CALL                             R19 1 1
      151 GETIMPORT                        R20 K11 [require]
      153 GETTABLEKS                       R21 R0 K34 ["Flags"]
      155 GETTABLEKS                       R21 R21 K35 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
      157 CALL                             R20 1 1
      158 GETIMPORT                        R21 K11 [require]
      160 GETTABLEKS                       R22 R0 K34 ["Flags"]
      162 GETTABLEKS                       R22 R22 K36 ["getFFlagAnimGraphUIEnableValueNodes"]
      164 CALL                             R21 1 1
      165 GETIMPORT                        R22 K11 [require]
      167 GETTABLEKS                       R23 R0 K34 ["Flags"]
      169 GETTABLEKS                       R23 R23 K37 ["getFFlagAnimGraphUIPerNodeParameterOverride"]
      171 CALL                             R22 1 1
      172 GETIMPORT                        R23 K11 [require]
      174 GETTABLEKS                       R24 R0 K34 ["Flags"]
      176 GETTABLEKS                       R24 R24 K38 ["getFFlagAnimGraphUI_ClearStalePreviewDebugData"]
      178 CALL                             R23 1 1
      179 GETIMPORT                        R24 K11 [require]
      181 GETTABLEKS                       R25 R0 K34 ["Flags"]
      183 GETTABLEKS                       R25 R25 K39 ["getFFlagAnimGraphUI_InPlacePreviewEdits"]
      185 CALL                             R24 1 1
      186 GETIMPORT                        R25 K11 [require]
      188 GETTABLEKS                       R26 R0 K34 ["Flags"]
      190 GETTABLEKS                       R26 R26 K40 ["getFFlagAnimGraphUI_ReloadPublishedClips"]
      192 CALL                             R25 1 1
      193 GETIMPORT                        R26 K11 [require]
      195 GETTABLEKS                       R27 R0 K34 ["Flags"]
      197 GETTABLEKS                       R27 R27 K41 ["getFFlagAnimGraphUI_SwitchToState"]
      199 CALL                             R26 1 1
      200 GETIMPORT                        R27 K11 [require]
      202 GETTABLEKS                       R28 R0 K12 ["Contexts"]
      204 GETTABLEKS                       R28 R28 K42 ["MaskEditorContext"]
      206 GETTABLEKS                       R28 R28 K43 ["observeMaskDatum"]
      208 CALL                             R27 1 1
      209 GETIMPORT                        R28 K11 [require]
      211 GETTABLEKS                       R29 R0 K12 ["Contexts"]
      213 GETTABLEKS                       R29 R29 K24 ["PlayStateContext"]
      215 GETTABLEKS                       R29 R29 K44 ["overrideEntryState"]
      217 CALL                             R28 1 1
      218 GETIMPORT                        R29 K5 [game]
      220 LOADK                            R31 K45 ["AnimGraphResetAPI"]
      221 NAMECALL                         R29 R29 K46 ["GetEngineFeature"]
      223 CALL                             R29 2 1
      224 DUPCLOSURE                       R30 K47 [PROTO_0]
      225 DUPCLOSURE                       R31 K48 [PROTO_1]
      226 CAPTURE                          VAL R3
      227 DUPCLOSURE                       R32 K49 [PROTO_2]
      228 DUPCLOSURE                       R33 K50 [PROTO_3]
      229 DUPCLOSURE                       R34 K51 [PROTO_4]
      230 DUPCLOSURE                       R35 K52 [PROTO_47]
      231 CAPTURE                          VAL R14
      232 CAPTURE                          VAL R5
      233 CAPTURE                          VAL R4
      234 CAPTURE                          VAL R7
      235 CAPTURE                          VAL R10
      236 CAPTURE                          VAL R9
      237 CAPTURE                          VAL R11
      238 CAPTURE                          VAL R13
      239 CAPTURE                          VAL R21
      240 CAPTURE                          VAL R1
      241 CAPTURE                          VAL R19
      242 CAPTURE                          VAL R24
      243 CAPTURE                          VAL R16
      244 CAPTURE                          VAL R18
      245 CAPTURE                          VAL R27
      246 CAPTURE                          VAL R2
      247 CAPTURE                          VAL R17
      248 CAPTURE                          VAL R20
      249 CAPTURE                          VAL R3
      250 CAPTURE                          VAL R15
      251 CAPTURE                          VAL R32
      252 CAPTURE                          VAL R6
      253 CAPTURE                          VAL R30
      254 CAPTURE                          VAL R34
      255 CAPTURE                          VAL R31
      256 CAPTURE                          VAL R25
      257 CAPTURE                          VAL R23
      258 CAPTURE                          VAL R8
      259 CAPTURE                          VAL R28
      260 CAPTURE                          VAL R29
      261 CAPTURE                          VAL R12
      262 CAPTURE                          VAL R26
      263 CAPTURE                          VAL R22
      264 RETURN                           R35 1
