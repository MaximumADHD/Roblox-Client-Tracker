PROTO_0:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K1 [{"isCancelled"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K0 ["isCancelled"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["getAllClipNodesAsync"]
        5 CALL                             R1 0 3
        6 FORGPREP                         R1
        7 GETUPVAL                         R6 1
        8 GETTABLEKS                       R6 R6 K1 ["getAssetId"]
       10 GETTABLEKS                       R7 R5 K2 ["attributes"]
       12 GETTABLEKS                       R7 R7 K3 ["AnimationId"]
       14 CALL                             R6 1 1
       15 JUMPIFNOT                        R6 ; [+2]
       16 LOADB                            R7 1
       17 SETTABLE                         R7 R0 R6
       18 FORGLOOP                         R1 2 ; [-12]
       20 GETUPVAL                         R1 2
       21 JUMPIF                           R1 ; [+6]
       22 GETIMPORT                        R1 K5 [next]
       24 MOVE                             R2 R0
       25 CALL                             R1 1 1
       26 JUMPIFNOTEQKNIL                  R1 ; [+2]
       28 RETURN                           R0 0
       29 MOVE                             R1 R0
       30 LOADNIL                          R2
       31 LOADNIL                          R3
       32 FORGPREP                         R1
       33 GETUPVAL                         R6 3
       34 GETTABLEKS                       R6 R6 K6 ["getAssetVersions"]
       36 MOVE                             R7 R4
       37 CALL                             R6 1 1
       38 JUMPIFNOTEQKNIL                  R6 ; [+8]
       40 GETUPVAL                         R7 3
       41 GETTABLEKS                       R7 R7 K7 ["requestLoad"]
       43 MOVE                             R8 R4
       44 LOADK                            R9 K8 ["Bulk"]
       45 CALL                             R7 2 0
       46 JUMP                             ; [+9]
       47 GETTABLEKS                       R7 R6 K9 ["status"]
       49 JUMPIFEQKS                       R7 K10 ["loading"] ; [+6]
       51 GETUPVAL                         R7 3
       52 GETTABLEKS                       R7 R7 K11 ["retryLoad"]
       54 MOVE                             R8 R4
       55 CALL                             R7 1 0
       56 FORGLOOP                         R1 1 ; [-24]
       58 GETUPVAL                         R1 3
       59 GETTABLEKS                       R1 R1 K12 ["onFetched"]
       61 MOVE                             R2 R0
       62 NEWCLOSURE                       R3 P0
       63 CAPTURE                          UPVAL U5
       64 CAPTURE                          VAL R0
       65 CAPTURE                          UPVAL U6
       66 CALL                             R1 2 1
       67 SETUPVAL                         R1 4
       68 RETURN                           R0 0

PROTO_3:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+2]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+7]
        3 GETUPVAL                         R0 1
        4 JUMPIF                           R0 ; [+4]
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K0 ["isPreviewRunning"]
        8 JUMPIFNOT                        R0 ; [+1]
        9 RETURN                           R0 0
       10 LOADB                            R0 0
       11 LOADNIL                          R1
       12 NEWCLOSURE                       R2 P0
       13 CAPTURE                          REF R0
       14 GETIMPORT                        R3 K3 [task.spawn]
       16 NEWCLOSURE                       R4 P1
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          REF R0
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          REF R1
       22 CAPTURE                          UPVAL U6
       23 CAPTURE                          VAL R2
       24 CALL                             R3 1 0
       25 NEWCLOSURE                       R3 P2
       26 CAPTURE                          REF R0
       27 CAPTURE                          REF R1
       28 CLOSEUPVALS                      R0
       29 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useContext"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Context"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["useContext"]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K1 ["Context"]
       13 CALL                             R1 1 1
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K0 ["useContext"]
       17 GETUPVAL                         R3 3
       18 GETTABLEKS                       R3 R3 K1 ["Context"]
       20 CALL                             R2 1 1
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K0 ["useContext"]
       24 GETUPVAL                         R4 4
       25 GETTABLEKS                       R4 R4 K2 ["AssetVersionsContext"]
       27 GETTABLEKS                       R4 R4 K1 ["Context"]
       29 CALL                             R3 1 1
       30 GETUPVAL                         R4 5
       31 CALL                             R4 0 1
       32 GETUPVAL                         R5 6
       33 GETTABLEKS                       R5 R5 K3 ["useSignalState"]
       35 GETTABLEKS                       R6 R2 K4 ["observeSelectedGraphInstanceId"]
       37 CALL                             R5 1 1
       38 GETUPVAL                         R6 6
       39 GETTABLEKS                       R6 R6 K3 ["useSignalState"]
       41 GETTABLEKS                       R7 R2 K5 ["observeSelectedGraphIsEphemeral"]
       43 CALL                             R6 1 1
       44 GETUPVAL                         R7 0
       45 GETTABLEKS                       R7 R7 K6 ["useEffect"]
       47 NEWCLOSURE                       R8 P0
       48 CAPTURE                          VAL R5
       49 CAPTURE                          VAL R6
       50 CAPTURE                          VAL R0
       51 CAPTURE                          VAL R1
       52 CAPTURE                          UPVAL U7
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R4
       55 NEWTABLE                         R9 0 6
       57 MOVE                             R10 R5
       58 MOVE                             R11 R6
       59 GETTABLEKS                       R12 R0 K7 ["isPreviewRunning"]
       61 MOVE                             R13 R3
       62 MOVE                             R14 R4
       63 GETTABLEKS                       R15 R1 K8 ["getAllClipNodesAsync"]
       65 SETLIST                          R9 R10 6 [1]
       67 CALL                             R7 2 0
       68 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetVersions"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["Nodes"]
       20 GETTABLEKS                       R3 R3 K10 ["ClipVersionUtils"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Contexts"]
       27 GETTABLEKS                       R4 R4 K12 ["GraphPlayedContext"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K11 ["Contexts"]
       34 GETTABLEKS                       R5 R5 K13 ["NativeGraphContext"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Parent"]
       41 GETTABLEKS                       R6 R6 K14 ["React"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K11 ["Contexts"]
       48 GETTABLEKS                       R7 R7 K15 ["SelectedGraphContext"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K6 ["Parent"]
       55 GETTABLEKS                       R8 R8 K16 ["SignalsReact"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K17 ["Components"]
       62 GETTABLEKS                       R9 R9 K18 ["NodeView"]
       64 GETTABLEKS                       R9 R9 K19 ["useUpdateClipsToLatest"]
       66 CALL                             R8 1 1
       67 DUPCLOSURE                       R9 K20 [PROTO_5]
       68 CAPTURE                          VAL R5
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R4
       71 CAPTURE                          VAL R6
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R8
       74 CAPTURE                          VAL R7
       75 CAPTURE                          VAL R2
       76 RETURN                           R9 1
