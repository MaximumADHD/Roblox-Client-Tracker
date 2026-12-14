PROTO_0:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R2 K2 [task.spawn]
        2 MOVE                             R3 R1
        3 CALL                             R2 1 0
        4 DUPCLOSURE                       R2 K3 [PROTO_1]
        5 RETURN                           R2 1

PROTO_3:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_4:
        0 RETURN                           R0 0

PROTO_5:
        0 RETURN                           R0 0

PROTO_6:
        0 RETURN                           R0 0

PROTO_7:
        0 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K1 [{"fetchPageAsync"}]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K2 ["fetchAssetVersionsPageAsync"]
        5 SETTABLEKS                       R2 R1 K0 ["fetchPageAsync"]
        7 CALL                             R0 1 -1
        8 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["destroy"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_10:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 DUPCLOSURE                       R2 K1 [PROTO_8]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useEffect"]
       10 NEWCLOSURE                       R3 P1
       11 CAPTURE                          VAL R1
       12 NEWTABLE                         R4 0 1
       14 MOVE                             R5 R1
       15 SETLIST                          R4 R5 1 [1]
       17 CALL                             R2 2 0
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K3 ["createElement"]
       21 GETUPVAL                         R3 3
       22 GETTABLEKS                       R3 R3 K4 ["Provider"]
       24 DUPTABLE                         R4 K6 [{"value"}]
       25 SETTABLEKS                       R1 R4 K5 ["value"]
       27 GETTABLEKS                       R5 R0 K7 ["children"]
       29 CALL                             R2 3 -1
       30 RETURN                           R2 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+11]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["createElement"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["Fragment"]
        9 LOADNIL                          R3
       10 GETTABLEKS                       R4 R0 K2 ["children"]
       12 CALL                             R1 3 -1
       13 RETURN                           R1 -1
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K0 ["createElement"]
       17 GETUPVAL                         R2 2
       18 MOVE                             R3 R0
       19 CALL                             R1 2 -1
       20 RETURN                           R1 -1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQKNIL                     R1 ; [+7]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["observeAssetVersions"]
        6 GETUPVAL                         R1 0
        7 CALL                             R0 1 1
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 2
       10 RETURN                           R0 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+7]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["requestLoad"]
        6 GETUPVAL                         R1 0
        7 GETUPVAL                         R2 2
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useContext"]
        3 GETUPVAL                         R3 1
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["useMemo"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R2
       11 CAPTURE                          UPVAL U2
       12 NEWTABLE                         R5 0 2
       14 MOVE                             R6 R2
       15 MOVE                             R7 R0
       16 SETLIST                          R5 R6 2 [1]
       18 CALL                             R3 2 1
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K2 ["useEffect"]
       22 NEWCLOSURE                       R5 P1
       23 CAPTURE                          VAL R0
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R1
       26 NEWTABLE                         R6 0 3
       28 MOVE                             R7 R2
       29 MOVE                             R8 R0
       30 MOVE                             R9 R1
       31 SETLIST                          R6 R7 3 [1]
       33 CALL                             R4 2 0
       34 GETUPVAL                         R4 3
       35 GETTABLEKS                       R4 R4 K3 ["useSignalState"]
       37 MOVE                             R5 R3
       38 CALL                             R4 1 0
       39 JUMPIFEQKNIL                     R0 ; [+6]
       41 GETTABLEKS                       R4 R2 K4 ["getAssetVersions"]
       43 MOVE                             R5 R0
       44 CALL                             R4 1 1
       45 RETURN                           R4 1
       46 LOADNIL                          R4
       47 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Signals"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["SignalsReact"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Types"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K11 ["Contexts"]
       37 GETTABLEKS                       R6 R6 K12 ["AssetVersionsContext"]
       39 GETTABLEKS                       R6 R6 K13 ["createAssetVersionsStore"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K11 ["Contexts"]
       46 GETTABLEKS                       R7 R7 K12 ["AssetVersionsContext"]
       48 GETTABLEKS                       R7 R7 K14 ["fetchAssetVersionsPageAsync"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K15 ["Flags"]
       55 GETTABLEKS                       R8 R8 K16 ["getFFlagEnableAssetVersionsInternalLibrary"]
       57 CALL                             R7 1 1
       58 GETTABLEKS                       R8 R2 K17 ["createSignal"]
       60 LOADNIL                          R9
       61 CALL                             R8 1 1
       62 DUPTABLE                         R9 K25 [{"observeAssetVersions", "onFetched", "getAssetVersions", "requestLoad", "refreshVersions", "retryLoad", "destroy"}]
       63 DUPCLOSURE                       R10 K26 [PROTO_0]
       64 CAPTURE                          VAL R8
       65 SETTABLEKS                       R10 R9 K18 ["observeAssetVersions"]
       67 DUPCLOSURE                       R10 K27 [PROTO_2]
       68 SETTABLEKS                       R10 R9 K19 ["onFetched"]
       70 DUPCLOSURE                       R10 K28 [PROTO_3]
       71 SETTABLEKS                       R10 R9 K20 ["getAssetVersions"]
       73 DUPCLOSURE                       R10 K29 [PROTO_4]
       74 SETTABLEKS                       R10 R9 K21 ["requestLoad"]
       76 DUPCLOSURE                       R10 K30 [PROTO_5]
       77 SETTABLEKS                       R10 R9 K22 ["refreshVersions"]
       79 DUPCLOSURE                       R10 K31 [PROTO_6]
       80 SETTABLEKS                       R10 R9 K23 ["retryLoad"]
       82 DUPCLOSURE                       R10 K32 [PROTO_7]
       83 SETTABLEKS                       R10 R9 K24 ["destroy"]
       85 GETTABLEKS                       R10 R1 K33 ["createContext"]
       87 MOVE                             R11 R9
       88 CALL                             R10 1 1
       89 LOADK                            R11 K12 ["AssetVersionsContext"]
       90 SETTABLEKS                       R11 R10 K34 ["displayName"]
       92 DUPCLOSURE                       R11 K35 [PROTO_11]
       93 CAPTURE                          VAL R1
       94 CAPTURE                          VAL R5
       95 CAPTURE                          VAL R6
       96 CAPTURE                          VAL R10
       97 DUPCLOSURE                       R12 K36 [PROTO_12]
       98 CAPTURE                          VAL R7
       99 CAPTURE                          VAL R1
      100 CAPTURE                          VAL R11
      101 DUPCLOSURE                       R13 K37 [PROTO_15]
      102 CAPTURE                          VAL R1
      103 CAPTURE                          VAL R10
      104 CAPTURE                          VAL R8
      105 CAPTURE                          VAL R3
      106 DUPTABLE                         R14 K41 [{"Context", "Provider", "useAssetVersions"}]
      107 SETTABLEKS                       R10 R14 K38 ["Context"]
      109 SETTABLEKS                       R12 R14 K39 ["Provider"]
      111 SETTABLEKS                       R13 R14 K40 ["useAssetVersions"]
      113 RETURN                           R14 1
