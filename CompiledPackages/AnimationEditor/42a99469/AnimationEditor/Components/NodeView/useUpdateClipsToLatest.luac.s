PROTO_0:
        0 MOVE                             R2 R1
        1 JUMPIFNOT                        R2 ; [+2]
        2 GETTABLEKS                       R2 R1 K0 ["includePinned"]
        4 MOVE                             R3 R1
        5 JUMPIFNOT                        R3 ; [+2]
        6 GETTABLEKS                       R3 R1 K1 ["isCancelled"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K2 ["createClipLengthLoader"]
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R5 R5 K3 ["getAnimationClipAsync"]
       14 CALL                             R4 1 1
       15 NEWTABLE                         R5 0 0
       17 DUPTABLE                         R6 K6 [{"names", "byNodeId"}]
       18 GETUPVAL                         R7 0
       19 GETTABLEKS                       R7 R7 K7 ["VERSION_CHANGE_ATTRIBUTES"]
       21 SETTABLEKS                       R7 R6 K4 ["names"]
       23 NEWTABLE                         R7 0 0
       25 SETTABLEKS                       R7 R6 K5 ["byNodeId"]
       27 GETUPVAL                         R7 2
       28 GETTABLEKS                       R7 R7 K8 ["getAllClipNodesAsync"]
       30 CALL                             R7 0 3
       31 FORGPREP                         R7
       32 GETUPVAL                         R12 0
       33 GETTABLEKS                       R12 R12 K9 ["getAssetId"]
       35 GETTABLEKS                       R13 R11 K10 ["attributes"]
       37 GETTABLEKS                       R13 R13 K11 ["AnimationId"]
       39 CALL                             R12 1 1
       40 JUMPIFEQKNIL                     R12 ; [+43]
       42 JUMPIFNOT                        R0 ; [+2]
       43 GETTABLE                         R13 R0 R12
       44 JUMPIFNOT                        R13 ; [+39]
       45 GETUPVAL                         R13 0
       46 GETTABLEKS                       R13 R13 K12 ["getLatestAnimationId"]
       48 GETTABLEKS                       R14 R11 K10 ["attributes"]
       50 GETUPVAL                         R15 3
       51 GETTABLEKS                       R15 R15 K13 ["getAssetVersions"]
       53 MOVE                             R16 R12
       54 CALL                             R15 1 1
       55 MOVE                             R16 R2
       56 CALL                             R13 3 1
       57 JUMPIFEQKNIL                     R13 ; [+26]
       59 GETUPVAL                         R14 0
       60 GETTABLEKS                       R14 R14 K14 ["getVersionChangePropertiesAsync"]
       62 MOVE                             R15 R4
       63 GETTABLEKS                       R16 R11 K10 ["attributes"]
       65 MOVE                             R17 R13
       66 LOADB                            R18 1
       67 CALL                             R14 4 1
       68 JUMPIFNOT                        R3 ; [+4]
       69 MOVE                             R15 R3
       70 CALL                             R15 0 1
       71 JUMPIFNOT                        R15 ; [+1]
       72 RETURN                           R0 0
       73 JUMPIFNOT                        R14 ; [+10]
       74 GETTABLEKS                       R15 R11 K15 ["nodeId"]
       76 SETTABLE                         R14 R5 R15
       77 GETTABLEKS                       R15 R6 K5 ["byNodeId"]
       79 GETTABLEKS                       R16 R11 K15 ["nodeId"]
       81 GETTABLEKS                       R17 R11 K10 ["attributes"]
       83 SETTABLE                         R17 R15 R16
       84 FORGLOOP                         R7 2 ; [-53]
       86 GETIMPORT                        R7 K17 [next]
       88 MOVE                             R8 R5
       89 CALL                             R7 1 1
       90 JUMPIFEQKNIL                     R7 ; [+8]
       92 GETUPVAL                         R7 2
       93 GETTABLEKS                       R7 R7 K18 ["setPropertiesOfNodesAsync"]
       95 MOVE                             R8 R5
       96 LOADK                            R9 K19 ["Update clips to latest"]
       97 MOVE                             R10 R6
       98 CALL                             R7 3 0
       99 RETURN                           R0 0

PROTO_1:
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
       18 GETTABLEKS                       R3 R3 K2 ["AssetVersionsContext"]
       20 GETTABLEKS                       R3 R3 K1 ["Context"]
       22 CALL                             R2 1 1
       23 GETUPVAL                         R3 0
       24 GETTABLEKS                       R3 R3 K3 ["useCallback"]
       26 NEWCLOSURE                       R4 P0
       27 CAPTURE                          UPVAL U4
       28 CAPTURE                          VAL R0
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R2
       31 NEWTABLE                         R5 0 4
       33 MOVE                             R6 R2
       34 GETTABLEKS                       R7 R0 K4 ["getAnimationClipAsync"]
       36 GETTABLEKS                       R8 R1 K5 ["getAllClipNodesAsync"]
       38 GETTABLEKS                       R9 R1 K6 ["setPropertiesOfNodesAsync"]
       40 SETLIST                          R5 R6 4 [1]
       42 CALL                             R3 2 -1
       43 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["AnimationClipProviderContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["AssetVersions"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Util"]
       25 GETTABLEKS                       R4 R4 K11 ["Nodes"]
       27 GETTABLEKS                       R4 R4 K12 ["ClipVersionUtils"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Contexts"]
       34 GETTABLEKS                       R5 R5 K13 ["NativeGraphContext"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K8 ["Parent"]
       41 GETTABLEKS                       R6 R6 K14 ["NodeGraphing"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K8 ["Parent"]
       48 GETTABLEKS                       R7 R7 K15 ["React"]
       50 CALL                             R6 1 1
       51 DUPCLOSURE                       R7 K16 [PROTO_1]
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R3
       57 RETURN                           R7 1
