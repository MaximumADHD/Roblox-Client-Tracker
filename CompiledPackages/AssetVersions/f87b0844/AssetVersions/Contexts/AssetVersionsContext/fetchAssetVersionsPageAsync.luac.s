PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETTABLEKS                       R1 R0 K3 ["path"]
       11 FASTCALL1                        TYPEOF R1 ; [+3]
       12 MOVE                             R3 R1
       13 GETIMPORT                        R2 K1 [typeof]
       15 CALL                             R2 1 1
       16 JUMPIFEQKS                       R2 K4 ["string"] ; [+3]
       18 LOADNIL                          R2
       19 RETURN                           R2 1
       20 GETIMPORT                        R3 K6 [string.match]
       22 MOVE                             R4 R1
       23 LOADK                            R5 K7 ["/versions/(%d+)$"]
       24 CALL                             R3 2 -1
       25 FASTCALL                         TONUMBER ; [+2]
       26 GETIMPORT                        R2 K9 [tonumber]
       28 CALL                             R2 -1 1
       29 JUMPIFNOTEQKNIL                  R2 ; [+3]
       31 LOADNIL                          R3
       32 RETURN                           R3 1
       33 GETTABLEKS                       R3 R0 K10 ["moderationResult"]
       35 FASTCALL1                        TYPEOF R3 ; [+3]
       36 MOVE                             R6 R3
       37 GETIMPORT                        R5 K1 [typeof]
       39 CALL                             R5 1 1
       40 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+4]
       42 GETTABLEKS                       R4 R3 K11 ["moderationState"]
       44 JUMP                             ; [+1]
       45 LOADNIL                          R4
       46 FASTCALL1                        TYPEOF R4 ; [+3]
       47 MOVE                             R7 R4
       48 GETIMPORT                        R6 K1 [typeof]
       50 CALL                             R6 1 1
       51 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+5]
       53 GETUPVAL                         R7 0
       54 GETTABLE                         R6 R7 R4
       55 ORK                              R5 R6 K12 ["Unspecified"]
       56 JUMP                             ; [+1]
       57 LOADK                            R5 K12 ["Unspecified"]
       58 DUPTABLE                         R6 K14 [{"number", "moderationState"}]
       59 SETTABLEKS                       R2 R6 K13 ["number"]
       61 SETTABLEKS                       R5 R6 K11 ["moderationState"]
       63 RETURN                           R6 1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETTABLEKS                       R1 R0 K3 ["assetVersions"]
       11 JUMPIFEQKNIL                     R1 ; [+10]
       13 FASTCALL1                        TYPEOF R1 ; [+3]
       14 MOVE                             R3 R1
       15 GETIMPORT                        R2 K1 [typeof]
       17 CALL                             R2 1 1
       18 JUMPIFEQKS                       R2 K2 ["table"] ; [+3]
       20 LOADNIL                          R2
       21 RETURN                           R2 1
       22 MOVE                             R2 R1
       23 JUMPIF                           R2 ; [+2]
       24 NEWTABLE                         R2 0 0
       26 NEWTABLE                         R3 0 0
       28 MOVE                             R4 R2
       29 LOADNIL                          R5
       30 LOADNIL                          R6
       31 FORGPREP                         R4
       32 GETUPVAL                         R9 0
       33 MOVE                             R10 R8
       34 CALL                             R9 1 1
       35 JUMPIFNOT                        R9 ; [+7]
       36 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       38 MOVE                             R11 R3
       39 MOVE                             R12 R9
       40 GETIMPORT                        R10 K5 [table.insert]
       42 CALL                             R10 2 0
       43 FORGLOOP                         R4 2 ; [-12]
       45 LENGTH                           R4 R2
       46 LOADN                            R5 0
       47 JUMPIFNOTLT                      R5 R4 ; [+6]
       49 LENGTH                           R4 R3
       50 JUMPIFNOTEQKN                    R4 K6 [0] ; [+3]
       52 LOADNIL                          R4
       53 RETURN                           R4 1
       54 GETTABLEKS                       R4 R0 K7 ["nextPageToken"]
       56 JUMPIFEQKNIL                     R4 ; [+10]
       58 FASTCALL1                        TYPEOF R4 ; [+3]
       59 MOVE                             R6 R4
       60 GETIMPORT                        R5 K1 [typeof]
       62 CALL                             R5 1 1
       63 JUMPIFEQKS                       R5 K8 ["string"] ; [+3]
       65 LOADNIL                          R5
       66 RETURN                           R5 1
       67 DUPTABLE                         R5 K10 [{"versions", "nextPageToken"}]
       68 SETTABLEKS                       R3 R5 K9 ["versions"]
       70 FASTCALL1                        TYPEOF R4 ; [+3]
       71 MOVE                             R8 R4
       72 GETIMPORT                        R7 K1 [typeof]
       74 CALL                             R7 1 1
       75 JUMPIFNOTEQKS                    R7 K8 ["string"] ; [+5]
       77 JUMPIFEQKS                       R4 K11 [""] ; [+3]
       79 MOVE                             R6 R4
       80 JUMP                             ; [+1]
       81 LOADNIL                          R6
       82 SETTABLEKS                       R6 R5 K7 ["nextPageToken"]
       84 RETURN                           R5 1

PROTO_2:
        0 LOADNIL                          R1
        1 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["buildRequest"]
        3 LOADK                            R3 K1 ["GET"]
        4 LOADK                            R4 K2 ["apis"]
        5 LOADK                            R5 K3 ["/v1/assets/{assetId}/versions"]
        6 LOADK                            R6 K4 ["assets/user-auth"]
        7 CALL                             R2 4 1
        8 LOADK                            R4 K5 ["{assetId}"]
        9 MOVE                             R5 R0
       10 NAMECALL                         R2 R2 K6 ["addPathParameter"]
       12 CALL                             R2 3 1
       13 LOADK                            R4 K7 ["maxPageSize"]
       14 LOADN                            R5 50
       15 NAMECALL                         R2 R2 K8 ["addQueryParameter"]
       17 CALL                             R2 3 1
       18 LOADK                            R4 K9 ["pageToken"]
       19 MOVE                             R5 R1
       20 NAMECALL                         R2 R2 K8 ["addQueryParameter"]
       22 CALL                             R2 3 1
       23 DUPCLOSURE                       R4 K10 [PROTO_2]
       24 NAMECALL                         R2 R2 K11 ["sendAsync"]
       26 CALL                             R2 2 -1
       27 RETURN                           R2 -1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 GETTABLEKS                       R3 R2 K0 ["success"]
        6 JUMPIFNOT                        R3 ; [+21]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R4 R2 K1 ["data"]
       10 CALL                             R3 1 1
       11 JUMPIFNOTEQKNIL                  R3 ; [+6]
       13 DUPTABLE                         R4 K4 [{[1] = False, ["error"]}]
       14 DUPTABLE                         R5 K9 [{["kind"] = "Validation", ["message"] = "Invalid ListAssetVersions response"}]
       15 SETTABLEKS                       R5 R4 K3 ["error"]
       17 RETURN                           R4 1
       18 DUPTABLE                         R4 K13 [{[1] = True, ["versions"], ["nextPageToken"]}]
       19 GETTABLEKS                       R5 R3 K11 ["versions"]
       21 SETTABLEKS                       R5 R4 K11 ["versions"]
       23 GETTABLEKS                       R5 R3 K12 ["nextPageToken"]
       25 SETTABLEKS                       R5 R4 K12 ["nextPageToken"]
       27 RETURN                           R4 1
       28 GETTABLEKS                       R3 R2 K14 ["errorDetails"]
       30 GETTABLEKS                       R4 R3 K5 ["kind"]
       32 JUMPIFNOTEQKS                    R4 K15 ["Network"] ; [+10]
       34 DUPTABLE                         R4 K4 [{[1] = False, ["error"]}]
       35 DUPTABLE                         R5 K16 [{["kind"] = "Network", ["message"]}]
       36 GETTABLEKS                       R6 R3 K17 ["networkError"]
       38 SETTABLEKS                       R6 R5 K7 ["message"]
       40 SETTABLEKS                       R5 R4 K3 ["error"]
       42 RETURN                           R4 1
       43 GETTABLEKS                       R4 R3 K5 ["kind"]
       45 JUMPIFNOTEQKS                    R4 K18 ["HttpStatusCode"] ; [+14]
       47 DUPTABLE                         R4 K4 [{[1] = False, ["error"]}]
       48 DUPTABLE                         R5 K20 [{["kind"] = "HttpStatusCode", ["statusCode"], ["message"]}]
       49 GETTABLEKS                       R6 R3 K19 ["statusCode"]
       51 SETTABLEKS                       R6 R5 K19 ["statusCode"]
       53 GETTABLEKS                       R6 R3 K21 ["statusMessage"]
       55 SETTABLEKS                       R6 R5 K7 ["message"]
       57 SETTABLEKS                       R5 R4 K3 ["error"]
       59 RETURN                           R4 1
       60 DUPTABLE                         R4 K4 [{[1] = False, ["error"]}]
       61 DUPTABLE                         R5 K22 [{["kind"] = "Validation", ["message"]}]
       62 GETTABLEKS                       R6 R3 K23 ["validationError"]
       64 SETTABLEKS                       R6 R5 K7 ["message"]
       66 SETTABLEKS                       R5 R4 K3 ["error"]
       68 RETURN                           R4 1

PROTO_5:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["HttpWrapper"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Types"]
       18 CALL                             R2 1 1
       19 DUPTABLE                         R3 K13 [{["Unspecified"] = "Unspecified", ["Reviewing"] = "Reviewing", ["Rejected"] = "Rejected", ["Approved"] = "Approved"}]
       20 DUPCLOSURE                       R4 K14 [PROTO_0]
       21 CAPTURE                          VAL R3
       22 DUPCLOSURE                       R5 K15 [PROTO_1]
       23 CAPTURE                          VAL R4
       24 DUPCLOSURE                       R6 K16 [PROTO_3]
       25 CAPTURE                          VAL R1
       26 DUPCLOSURE                       R7 K17 [PROTO_5]
       27 CAPTURE                          VAL R5
       28 DUPCLOSURE                       R8 K18 [PROTO_4]
       29 CAPTURE                          VAL R6
       30 CAPTURE                          VAL R5
       31 DUPTABLE                         R9 K22 [{"fetchAssetVersionsPageAsync", "createFetchPageAsync", "parseListAssetVersionsResponse"}]
       32 SETTABLEKS                       R8 R9 K19 ["fetchAssetVersionsPageAsync"]
       34 SETTABLEKS                       R7 R9 K20 ["createFetchPageAsync"]
       36 SETTABLEKS                       R5 R9 K21 ["parseListAssetVersionsResponse"]
       38 RETURN                           R9 1
