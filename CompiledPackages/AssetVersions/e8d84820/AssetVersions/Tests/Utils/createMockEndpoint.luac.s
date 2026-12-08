PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["isNewestFirst"]
        3 JUMPIFNOT                        R3 ; [+9]
        4 GETTABLEKS                       R3 R0 K1 ["number"]
        6 GETTABLEKS                       R4 R1 K1 ["number"]
        8 JUMPIFLT                         R4 R3 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 RETURN                           R2 1
       13 GETTABLEKS                       R3 R0 K1 ["number"]
       15 GETTABLEKS                       R4 R1 K1 ["number"]
       17 JUMPIFLT                         R3 R4 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R4 R0 K0 ["failuresByAssetId"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIFNOT                        R3 ; [+10]
        4 LENGTH                           R4 R3
        5 LOADN                            R5 0
        6 JUMPIFNOTLT                      R5 R4 ; [+7]
        8 GETIMPORT                        R4 K3 [table.remove]
       10 MOVE                             R5 R3
       11 LOADN                            R6 1
       12 CALL                             R4 2 1
       13 RETURN                           R4 1
       14 GETTABLEKS                       R5 R0 K4 ["versionsByAssetId"]
       16 GETTABLE                         R4 R5 R1
       17 JUMPIFNOTEQKNIL                  R4 ; [+8]
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K5 ["httpErrorResponse"]
       22 LOADN                            R6 404
       23 LOADK                            R7 K6 ["Not Found"]
       24 CALL                             R5 2 -1
       25 RETURN                           R5 -1
       26 GETIMPORT                        R5 K8 [table.clone]
       28 MOVE                             R6 R4
       29 CALL                             R5 1 1
       30 GETIMPORT                        R6 K10 [table.sort]
       32 MOVE                             R7 R5
       33 NEWCLOSURE                       R8 P0
       34 CAPTURE                          VAL R0
       35 CALL                             R6 2 0
       36 FASTCALL1                        TONUMBER R2 ; [+3]
       37 MOVE                             R8 R2
       38 GETIMPORT                        R7 K13 [tonumber]
       40 CALL                             R7 1 1
       41 ORK                              R6 R7 K11 [1]
       42 GETIMPORT                        R7 K15 [table.move]
       44 MOVE                             R8 R5
       45 MOVE                             R9 R6
       46 GETTABLEKS                       R12 R0 K16 ["pageSize"]
       48 ADD                              R11 R6 R12
       49 SUBK                             R10 R11 K11 [1]
       50 LOADN                            R11 1
       51 NEWTABLE                         R12 0 0
       53 CALL                             R7 5 1
       54 GETTABLEKS                       R9 R0 K16 ["pageSize"]
       56 ADD                              R8 R6 R9
       57 GETUPVAL                         R9 0
       58 GETTABLEKS                       R9 R9 K17 ["jsonResponse"]
       60 DUPTABLE                         R10 K20 [{"assetVersions", "nextPageToken"}]
       61 GETUPVAL                         R11 0
       62 GETTABLEKS                       R11 R11 K21 ["apiAssetVersionsOf"]
       64 MOVE                             R12 R1
       65 MOVE                             R13 R7
       66 CALL                             R11 2 1
       67 SETTABLEKS                       R11 R10 K18 ["assetVersions"]
       69 LENGTH                           R12 R5
       70 JUMPIFNOTLE                      R8 R12 ; [+7]
       72 FASTCALL1                        TOSTRING R8 ; [+3]
       73 MOVE                             R12 R8
       74 GETIMPORT                        R11 K23 [tostring]
       76 CALL                             R11 1 1
       77 JUMP                             ; [+1]
       78 LOADNIL                          R11
       79 SETTABLEKS                       R11 R10 K19 ["nextPageToken"]
       81 CALL                             R9 1 -1
       82 RETURN                           R9 -1

PROTO_2:
        0 GETIMPORT                        R1 K2 [table.remove]
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R1 2 1
        5 GETIMPORT                        R2 K5 [task.spawn]
        7 GETTABLEKS                       R3 R1 K6 ["thread"]
        9 CALL                             R2 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["requests"]
        3 DUPTABLE                         R4 K3 [{"assetId", "pageToken"}]
        4 SETTABLEKS                       R0 R4 K1 ["assetId"]
        6 SETTABLEKS                       R1 R4 K2 ["pageToken"]
        8 FASTCALL2                        TABLE_INSERT R3 R4 ; [+3]
       10 GETIMPORT                        R2 K6 [table.insert]
       12 CALL                             R2 2 0
       13 GETUPVAL                         R2 1
       14 GETUPVAL                         R3 0
       15 MOVE                             R4 R0
       16 MOVE                             R5 R1
       17 CALL                             R2 3 1
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K7 ["isHoldingRequests"]
       21 JUMPIFNOT                        R3 ; [+17]
       22 GETUPVAL                         R4 2
       23 DUPTABLE                         R5 K9 [{"assetId", "thread"}]
       24 SETTABLEKS                       R0 R5 K1 ["assetId"]
       26 GETIMPORT                        R6 K12 [coroutine.running]
       28 CALL                             R6 0 1
       29 SETTABLEKS                       R6 R5 K8 ["thread"]
       31 FASTCALL2                        TABLE_INSERT R4 R5 ; [+3]
       33 GETIMPORT                        R3 K6 [table.insert]
       35 CALL                             R3 2 0
       36 GETIMPORT                        R3 K14 [coroutine.yield]
       38 CALL                             R3 0 0
       39 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createFetchPageAsync"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["sendListVersionsRequestAsync"]
        6 CALL                             R2 1 1
        7 MOVE                             R3 R0
        8 MOVE                             R4 R1
        9 CALL                             R2 2 -1
       10 RETURN                           R2 -1

PROTO_5:
        0 LOADN                            R1 0
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["requests"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R7 R6 K1 ["assetId"]
        9 JUMPIFNOTEQ                      R7 R0 ; [+2]
       11 ADDK                             R1 R1 K2 [1]
       12 FORGLOOP                         R2 2 ; [-6]
       14 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["assetId"]
        6 JUMPIFNOTEQ                      R6 R0 ; [+12]
        8 GETIMPORT                        R6 K3 [table.remove]
       10 GETUPVAL                         R7 0
       11 MOVE                             R8 R4
       12 CALL                             R6 2 1
       13 GETIMPORT                        R7 K6 [task.spawn]
       15 GETTABLEKS                       R8 R6 K7 ["thread"]
       17 CALL                             R7 1 0
       18 RETURN                           R0 0
       19 FORGLOOP                         R1 2 ; [-16]
       21 GETIMPORT                        R1 K9 [error]
       23 LOADK                            R2 K10 ["No held request for asset %*"]
       24 MOVE                             R4 R0
       25 NAMECALL                         R2 R2 K11 ["format"]
       27 CALL                             R2 2 1
       28 CALL                             R1 1 0
       29 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R3 0
        1 LENGTH                           R2 R3
        2 LOADN                            R3 0
        3 JUMPIFLT                         R3 R2 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 FASTCALL2K                       ASSERT R1 K0 ; [+4]
        9 LOADK                            R2 K0 ["No held request"]
       10 GETIMPORT                        R0 K2 [assert]
       12 CALL                             R0 2 0
       13 GETIMPORT                        R0 K5 [table.remove]
       15 GETUPVAL                         R1 0
       16 LOADN                            R2 1
       17 CALL                             R0 2 1
       18 GETIMPORT                        R1 K8 [task.spawn]
       20 GETTABLEKS                       R2 R0 K9 ["thread"]
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LENGTH                           R0 R1
        2 LOADN                            R1 0
        3 JUMPIFNOTLT                      R1 R0 ; [+12]
        5 GETIMPORT                        R0 K2 [table.remove]
        7 GETUPVAL                         R1 0
        8 LOADN                            R2 1
        9 CALL                             R0 2 1
       10 GETIMPORT                        R1 K5 [task.spawn]
       12 GETTABLEKS                       R2 R0 K6 ["thread"]
       14 CALL                             R1 1 0
       15 JUMPBACK                         ; [-16]
       16 RETURN                           R0 0

PROTO_9:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 NEWTABLE                         R2 0 0
        6 DUPCLOSURE                       R3 K0 [PROTO_1]
        7 CAPTURE                          UPVAL U0
        8 NEWCLOSURE                       R4 P1
        9 CAPTURE                          VAL R2
       10 LOADNIL                          R5
       11 DUPTABLE                         R6 K13 [{"versionsByAssetId", "failuresByAssetId", "isNewestFirst", "pageSize", "isHoldingRequests", "requests", "sendListVersionsRequestAsync", "fetchPageAsync", "requestCountFor", "release", "releaseNext", "releaseAll"}]
       12 GETTABLEKS                       R7 R1 K1 ["versionsByAssetId"]
       14 JUMPIF                           R7 ; [+2]
       15 NEWTABLE                         R7 0 0
       17 SETTABLEKS                       R7 R6 K1 ["versionsByAssetId"]
       19 GETTABLEKS                       R7 R1 K2 ["failuresByAssetId"]
       21 JUMPIF                           R7 ; [+2]
       22 NEWTABLE                         R7 0 0
       24 SETTABLEKS                       R7 R6 K2 ["failuresByAssetId"]
       26 GETTABLEKS                       R8 R1 K3 ["isNewestFirst"]
       28 JUMPIFNOTEQKNIL                  R8 ; [+3]
       30 LOADB                            R7 1
       31 JUMP                             ; [+2]
       32 GETTABLEKS                       R7 R1 K3 ["isNewestFirst"]
       34 SETTABLEKS                       R7 R6 K3 ["isNewestFirst"]
       36 GETTABLEKS                       R8 R1 K4 ["pageSize"]
       38 ORK                              R7 R8 K14 [2]
       39 SETTABLEKS                       R7 R6 K4 ["pageSize"]
       41 GETTABLEKS                       R8 R1 K5 ["isHoldingRequests"]
       43 ORK                              R7 R8 K15 [False]
       44 SETTABLEKS                       R7 R6 K5 ["isHoldingRequests"]
       46 NEWTABLE                         R7 0 0
       48 SETTABLEKS                       R7 R6 K6 ["requests"]
       50 NEWCLOSURE                       R7 P2
       51 CAPTURE                          REF R5
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R2
       54 SETTABLEKS                       R7 R6 K7 ["sendListVersionsRequestAsync"]
       56 NEWCLOSURE                       R7 P3
       57 CAPTURE                          UPVAL U1
       58 CAPTURE                          REF R5
       59 SETTABLEKS                       R7 R6 K8 ["fetchPageAsync"]
       61 NEWCLOSURE                       R7 P4
       62 CAPTURE                          REF R5
       63 SETTABLEKS                       R7 R6 K9 ["requestCountFor"]
       65 NEWCLOSURE                       R7 P5
       66 CAPTURE                          VAL R2
       67 SETTABLEKS                       R7 R6 K10 ["release"]
       69 NEWCLOSURE                       R7 P6
       70 CAPTURE                          VAL R2
       71 SETTABLEKS                       R7 R6 K11 ["releaseNext"]
       73 NEWCLOSURE                       R7 P7
       74 CAPTURE                          VAL R2
       75 SETTABLEKS                       R7 R6 K12 ["releaseAll"]
       77 MOVE                             R5 R6
       78 CLOSEUPVALS                      R5
       79 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Tests"]
       11 GETTABLEKS                       R2 R2 K7 ["Utils"]
       13 GETTABLEKS                       R2 R2 K8 ["TestUtils"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Contexts"]
       25 GETTABLEKS                       R4 R4 K11 ["AssetVersionsContext"]
       27 GETTABLEKS                       R4 R4 K12 ["fetchAssetVersionsPageAsync"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K13 [PROTO_9]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 RETURN                           R4 1
