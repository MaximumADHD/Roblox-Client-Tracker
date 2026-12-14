PROTO_0:
        0 DUPTABLE                         R0 K5 [{[1] = 0, ["entry"] = , ["commits"]}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K4 ["commits"]
        5 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["record"]
        3 GETTABLEKS                       R1 R1 K1 ["commits"]
        5 DUPTABLE                         R2 K5 [{"assetId", "entry", "store"}]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["assetId"]
        9 SETTABLEKS                       R3 R2 K2 ["assetId"]
       11 GETUPVAL                         R3 1
       12 SETTABLEKS                       R3 R2 K3 ["entry"]
       14 GETUPVAL                         R3 2
       15 SETTABLEKS                       R3 R2 K4 ["store"]
       17 FASTCALL2                        TABLE_INSERT R1 R2 ; [+3]
       19 GETIMPORT                        R0 K8 [table.insert]
       21 CALL                             R0 2 0
       22 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["useAssetVersions"]
       10 GETTABLEKS                       R3 R0 K3 ["assetId"]
       12 GETTABLEKS                       R4 R0 K4 ["priority"]
       14 CALL                             R2 2 1
       15 GETTABLEKS                       R3 R0 K5 ["record"]
       17 GETTABLEKS                       R4 R3 K6 ["renders"]
       19 ADDK                             R4 R4 K7 [1]
       20 SETTABLEKS                       R4 R3 K6 ["renders"]
       22 GETTABLEKS                       R3 R0 K5 ["record"]
       24 SETTABLEKS                       R2 R3 K8 ["entry"]
       26 GETUPVAL                         R3 0
       27 GETTABLEKS                       R3 R3 K9 ["useEffect"]
       29 NEWCLOSURE                       R4 P0
       30 CAPTURE                          VAL R0
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 NEWTABLE                         R5 0 3
       35 GETTABLEKS                       R6 R0 K3 ["assetId"]
       37 MOVE                             R7 R2
       38 MOVE                             R8 R1
       39 SETLIST                          R5 R6 3 [1]
       41 CALL                             R3 2 0
       42 LOADNIL                          R3
       43 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R3 1
        2 JUMPIFNOT                        R3 ; [+8]
        3 GETUPVAL                         R2 2
        4 GETTABLEKS                       R2 R2 K0 ["cloneElement"]
        6 GETUPVAL                         R3 1
        7 LOADNIL                          R4
        8 GETUPVAL                         R5 3
        9 CALL                             R2 3 1
       10 JUMP                             ; [+9]
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K1 ["createElement"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K2 ["Fragment"]
       17 LOADNIL                          R4
       18 GETUPVAL                         R5 3
       19 CALL                             R2 3 1
       20 NAMECALL                         R0 R0 K3 ["render"]
       22 CALL                             R0 2 0
       23 RETURN                           R0 0

PROTO_4:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R2
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 LOADK                            R9 K0 ["Consumer%*"]
        7 MOVE                             R11 R7
        8 NAMECALL                         R9 R9 K1 ["format"]
       10 CALL                             R9 2 1
       11 GETUPVAL                         R10 0
       12 GETTABLEKS                       R10 R10 K2 ["createElement"]
       14 GETUPVAL                         R11 1
       15 GETTABLEKS                       R11 R11 K3 ["Consumer"]
       17 MOVE                             R12 R8
       18 CALL                             R10 2 1
       19 SETTABLE                         R10 R3 R9
       20 FORGLOOP                         R4 2 ; [-15]
       22 GETUPVAL                         R4 2
       23 GETTABLEKS                       R4 R4 K4 ["act"]
       25 NEWCLOSURE                       R5 P0
       26 CAPTURE                          VAL R0
       27 CAPTURE                          VAL R1
       28 CAPTURE                          UPVAL U0
       29 CAPTURE                          VAL R3
       30 CALL                             R4 1 0
       31 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 LOADK                            R3 K4 ["Packages"]
        8 NAMECALL                         R1 R0 K3 ["FindFirstAncestor"]
       10 CALL                             R1 2 1
       11 GETIMPORT                        R2 K6 [require]
       13 GETTABLEKS                       R3 R1 K7 ["React"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K6 [require]
       18 GETTABLEKS                       R4 R1 K8 ["Dev"]
       20 GETTABLEKS                       R4 R4 K9 ["ReactRoblox"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R0 K10 ["Contexts"]
       27 GETTABLEKS                       R5 R5 K11 ["AssetVersionsContext"]
       29 CALL                             R4 1 1
       30 GETIMPORT                        R5 K6 [require]
       32 GETTABLEKS                       R6 R0 K12 ["Types"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETTABLEKS                       R7 R0 K10 ["Contexts"]
       39 GETTABLEKS                       R7 R7 K11 ["AssetVersionsContext"]
       41 GETTABLEKS                       R7 R7 K13 ["createAssetVersionsStore"]
       43 CALL                             R6 1 1
       44 NEWTABLE                         R7 4 0
       46 DUPCLOSURE                       R8 K14 [PROTO_0]
       47 SETTABLEKS                       R8 R7 K15 ["createConsumerRecord"]
       49 DUPCLOSURE                       R8 K16 [PROTO_2]
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R4
       52 SETTABLEKS                       R8 R7 K17 ["Consumer"]
       54 DUPCLOSURE                       R8 K18 [PROTO_4]
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R3
       58 SETTABLEKS                       R8 R7 K19 ["renderConsumers"]
       60 RETURN                           R7 1
