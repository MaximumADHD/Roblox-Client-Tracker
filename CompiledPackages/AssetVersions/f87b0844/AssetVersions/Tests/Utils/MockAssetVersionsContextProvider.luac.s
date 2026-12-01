PROTO_0:
        0 MOVE                             R2 R1
        1 CALL                             R2 0 0
        2 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K1 [{"versionsByAssetId"}]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["versionsByAssetId"]
        5 SETTABLEKS                       R2 R1 K0 ["versionsByAssetId"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K2 ["fetchPageAsync"]
       11 JUMPIF                           R1 ; [+2]
       12 GETTABLEKS                       R1 R0 K2 ["fetchPageAsync"]
       14 GETUPVAL                         R2 2
       15 DUPTABLE                         R3 K6 [{["fetchPageAsync"], ["refreshThrottleSeconds"] = 0, ["delay"]}]
       16 SETTABLEKS                       R1 R3 K2 ["fetchPageAsync"]
       18 DUPCLOSURE                       R4 K7 [PROTO_0]
       19 SETTABLEKS                       R4 R3 K5 ["delay"]
       21 CALL                             R2 1 -1
       22 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["destroy"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K1 ["useEffect"]
       11 NEWCLOSURE                       R3 P1
       12 CAPTURE                          VAL R1
       13 NEWTABLE                         R4 0 1
       15 MOVE                             R5 R1
       16 SETLIST                          R4 R5 1 [1]
       18 CALL                             R2 2 0
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K2 ["createElement"]
       22 GETUPVAL                         R3 3
       23 GETTABLEKS                       R3 R3 K3 ["Context"]
       25 GETTABLEKS                       R3 R3 K4 ["Provider"]
       27 DUPTABLE                         R4 K6 [{"value"}]
       28 SETTABLEKS                       R1 R4 K5 ["value"]
       30 GETTABLEKS                       R5 R0 K7 ["children"]
       32 CALL                             R2 3 -1
       33 RETURN                           R2 -1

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
       16 GETTABLEKS                       R3 R0 K8 ["Contexts"]
       18 GETTABLEKS                       R3 R3 K9 ["AssetVersionsContext"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Types"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K8 ["Contexts"]
       30 GETTABLEKS                       R5 R5 K9 ["AssetVersionsContext"]
       32 GETTABLEKS                       R5 R5 K11 ["createAssetVersionsStore"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K12 ["Tests"]
       39 GETTABLEKS                       R6 R6 K13 ["Utils"]
       41 GETTABLEKS                       R6 R6 K14 ["createMockEndpoint"]
       43 CALL                             R5 1 1
       44 DUPCLOSURE                       R6 K15 [PROTO_4]
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R2
       49 RETURN                           R6 1
