PROTO_0:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 NEWTABLE                         R3 0 0
        4 DUPTABLE                         R4 K5 [{"path", "moderationResult", "createTime", "published", "creationContext"}]
        5 LOADK                            R5 K6 ["assets/%*/versions/%*"]
        6 MOVE                             R7 R0
        7 MOVE                             R8 R1
        8 NAMECALL                         R5 R5 K7 ["format"]
       10 CALL                             R5 3 1
       11 SETTABLEKS                       R5 R4 K0 ["path"]
       13 GETTABLEKS                       R5 R3 K1 ["moderationResult"]
       15 SETTABLEKS                       R5 R4 K1 ["moderationResult"]
       17 GETTABLEKS                       R5 R3 K2 ["createTime"]
       19 SETTABLEKS                       R5 R4 K2 ["createTime"]
       21 GETTABLEKS                       R5 R3 K3 ["published"]
       23 SETTABLEKS                       R5 R4 K3 ["published"]
       25 GETTABLEKS                       R5 R3 K4 ["creationContext"]
       27 SETTABLEKS                       R5 R4 K4 ["creationContext"]
       29 RETURN                           R4 1

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 DUPTABLE                         R8 K1 [{"moderationState"}]
        7 GETTABLEKS                       R9 R7 K0 ["moderationState"]
        9 SETTABLEKS                       R9 R8 K0 ["moderationState"]
       11 MOVE                             R10 R2
       12 GETUPVAL                         R11 0
       13 GETTABLEKS                       R11 R11 K2 ["apiAssetVersion"]
       15 MOVE                             R12 R0
       16 GETTABLEKS                       R13 R7 K3 ["number"]
       18 DUPTABLE                         R14 K5 [{"moderationResult"}]
       19 SETTABLEKS                       R8 R14 K4 ["moderationResult"]
       21 CALL                             R11 3 -1
       22 FASTCALL                         TABLE_INSERT ; [+2]
       23 GETIMPORT                        R9 K8 [table.insert]
       25 CALL                             R9 -1 0
       26 FORGLOOP                         R3 2 ; [-21]
       28 RETURN                           R2 1

PROTO_2:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R1
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 MOVE                             R10 R3
        7 GETUPVAL                         R11 0
        8 GETTABLEKS                       R11 R11 K0 ["apiAssetVersion"]
       10 MOVE                             R12 R0
       11 MOVE                             R13 R8
       12 CALL                             R11 2 -1
       13 FASTCALL                         TABLE_INSERT ; [+2]
       14 GETIMPORT                        R9 K3 [table.insert]
       16 CALL                             R9 -1 0
       17 FORGLOOP                         R4 2 ; [-12]
       19 DUPTABLE                         R4 K6 [{"assetVersions", "nextPageToken"}]
       20 SETTABLEKS                       R3 R4 K4 ["assetVersions"]
       22 SETTABLEKS                       R2 R4 K5 ["nextPageToken"]
       24 RETURN                           R4 1

PROTO_3:
        0 DUPTABLE                         R1 K4 [{[1] = True, ["data"], ["httpDetails"]}]
        1 SETTABLEKS                       R0 R1 K2 ["data"]
        3 DUPTABLE                         R2 K10 [{["statusCode"] = 200, ["statusMessage"] = "OK", ["headers"]}]
        4 NEWTABLE                         R3 0 0
        6 SETTABLEKS                       R3 R2 K9 ["headers"]
        8 SETTABLEKS                       R2 R1 K3 ["httpDetails"]
       10 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["okResponse"]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K1 ["apiPage"]
        6 MOVE                             R5 R0
        7 MOVE                             R6 R1
        8 MOVE                             R7 R2
        9 CALL                             R4 3 -1
       10 CALL                             R3 -1 -1
       11 RETURN                           R3 -1

PROTO_5:
        0 DUPTABLE                         R0 K3 [{[1] = False, ["errorDetails"]}]
        1 DUPTABLE                         R1 K8 [{["kind"] = "Network", ["networkError"] = "timeout"}]
        2 SETTABLEKS                       R1 R0 K2 ["errorDetails"]
        4 RETURN                           R0 1

PROTO_6:
        0 DUPTABLE                         R2 K3 [{[1] = False, ["errorDetails"]}]
        1 DUPTABLE                         R3 K10 [{["kind"] = "HttpStatusCode", ["statusCode"], ["statusMessage"], ["body"] = ""}]
        2 SETTABLEKS                       R0 R3 K6 ["statusCode"]
        4 MOVE                             R4 R1
        5 JUMPIF                           R4 ; [+5]
        6 LOADK                            R4 K11 ["HTTP %*"]
        7 MOVE                             R6 R0
        8 NAMECALL                         R4 R4 K12 ["format"]
       10 CALL                             R4 2 1
       11 SETTABLEKS                       R4 R3 K7 ["statusMessage"]
       13 SETTABLEKS                       R3 R2 K2 ["errorDetails"]
       15 RETURN                           R2 1

PROTO_7:
        0 LOADK                            R2 K0 ["https://apis.roblox.com/assets/user-auth/v1/assets/%*/versions?maxPageSize=50"]
        1 MOVE                             R4 R0
        2 NAMECALL                         R2 R2 K1 ["format"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R1 ; [+7]
        6 LOADK                            R3 K2 ["%*&pageToken=%*"]
        7 MOVE                             R5 R2
        8 MOVE                             R6 R1
        9 NAMECALL                         R3 R3 K1 ["format"]
       11 CALL                             R3 3 1
       12 RETURN                           R3 1
       13 MOVE                             R3 R2
       14 RETURN                           R3 1

PROTO_8:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 DUPTABLE                         R9 K3 [{[1], ["moderationState"] = "Approved"}]
        7 SETTABLEKS                       R6 R9 K0 ["number"]
        9 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       11 MOVE                             R8 R1
       12 GETIMPORT                        R7 K6 [table.insert]
       14 CALL                             R7 2 0
       15 FORGLOOP                         R2 2 ; [-10]
       17 RETURN                           R1 1

PROTO_9:
        0 NEWTABLE                         R1 0 0
        2 LOADN                            R4 1
        3 MOVE                             R2 R0
        4 LOADN                            R3 1
        5 FORNPREP                         R2
        6 FASTCALL2                        TABLE_INSERT R1 R4 ; [+5]
        8 MOVE                             R6 R1
        9 MOVE                             R7 R4
       10 GETIMPORT                        R5 K2 [table.insert]
       12 CALL                             R5 2 0
       13 FORNLOOP                         R2
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K3 ["approvedVersions"]
       17 MOVE                             R3 R1
       18 CALL                             R2 1 -1
       19 RETURN                           R2 -1

PROTO_10:
        0 DUPTABLE                         R2 K4 [{[1] = True, ["versions"], ["nextPageToken"]}]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K5 ["approvedVersions"]
        4 MOVE                             R4 R0
        5 CALL                             R3 1 1
        6 SETTABLEKS                       R3 R2 K2 ["versions"]
        8 SETTABLEKS                       R1 R2 K3 ["nextPageToken"]
       10 RETURN                           R2 1

PROTO_11:
        0 DUPTABLE                         R1 K3 [{[1] = False, ["error"]}]
        1 SETTABLEKS                       R0 R1 K2 ["error"]
        3 RETURN                           R1 1

PROTO_12:
        0 DUPTABLE                         R0 K4 [{[1] = "Network", ["message"] = "timeout"}]
        1 RETURN                           R0 1

PROTO_13:
        0 DUPTABLE                         R1 K4 [{[1] = "HttpStatusCode", ["statusCode"], ["message"]}]
        1 SETTABLEKS                       R0 R1 K2 ["statusCode"]
        3 LOADK                            R2 K5 ["HTTP %*"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R2 R2 K6 ["format"]
        7 CALL                             R2 2 1
        8 SETTABLEKS                       R2 R1 K3 ["message"]
       10 RETURN                           R1 1

PROTO_14:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETTABLEKS                       R1 R0 K0 ["status"]
        3 RETURN                           R1 1
        4 LOADNIL                          R1
        5 RETURN                           R1 1

PROTO_15:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETTABLEKS                       R1 R0 K0 ["status"]
        3 JUMPIFNOTEQKS                    R1 K1 ["ok"] ; [+4]
        5 GETTABLEKS                       R1 R0 K2 ["versions"]
        7 RETURN                           R1 1
        8 GETIMPORT                        R1 K4 [error]
       10 LOADK                            R2 K5 ["Expected an ok entry, got %*"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K6 ["statusOf"]
       14 MOVE                             R5 R0
       15 CALL                             R4 1 1
       16 NAMECALL                         R2 R2 K7 ["format"]
       18 CALL                             R2 2 1
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_16:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETTABLEKS                       R1 R0 K0 ["status"]
        3 JUMPIFNOTEQKS                    R1 K1 ["error"] ; [+4]
        5 GETTABLEKS                       R1 R0 K1 ["error"]
        7 RETURN                           R1 1
        8 GETIMPORT                        R1 K2 [error]
       10 LOADK                            R2 K3 ["Expected an error entry, got %*"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K4 ["statusOf"]
       14 MOVE                             R5 R0
       15 CALL                             R4 1 1
       16 NAMECALL                         R2 R2 K5 ["format"]
       18 CALL                             R2 2 1
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Types"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Contexts"]
       16 GETTABLEKS                       R3 R3 K8 ["AssetVersionsContext"]
       18 GETTABLEKS                       R3 R3 K9 ["fetchAssetVersionsPageAsync"]
       20 CALL                             R2 1 1
       21 NEWTABLE                         R3 32 0
       23 DUPCLOSURE                       R4 K10 [PROTO_0]
       24 SETTABLEKS                       R4 R3 K11 ["apiAssetVersion"]
       26 DUPCLOSURE                       R4 K12 [PROTO_1]
       27 CAPTURE                          VAL R3
       28 SETTABLEKS                       R4 R3 K13 ["apiAssetVersionsOf"]
       30 DUPCLOSURE                       R4 K14 [PROTO_2]
       31 CAPTURE                          VAL R3
       32 SETTABLEKS                       R4 R3 K15 ["apiPage"]
       34 DUPCLOSURE                       R4 K16 [PROTO_3]
       35 SETTABLEKS                       R4 R3 K17 ["okResponse"]
       37 DUPCLOSURE                       R4 K18 [PROTO_4]
       38 CAPTURE                          VAL R3
       39 SETTABLEKS                       R4 R3 K19 ["okPageResponse"]
       41 DUPCLOSURE                       R4 K20 [PROTO_5]
       42 SETTABLEKS                       R4 R3 K21 ["networkFailure"]
       44 DUPCLOSURE                       R4 K22 [PROTO_6]
       45 SETTABLEKS                       R4 R3 K23 ["httpFailure"]
       47 DUPCLOSURE                       R4 K24 [PROTO_7]
       48 SETTABLEKS                       R4 R3 K25 ["listVersionsUrl"]
       50 DUPCLOSURE                       R4 K26 [PROTO_8]
       51 SETTABLEKS                       R4 R3 K27 ["approvedVersions"]
       53 DUPCLOSURE                       R4 K28 [PROTO_9]
       54 CAPTURE                          VAL R3
       55 SETTABLEKS                       R4 R3 K29 ["approvedVersionsUpTo"]
       57 DUPCLOSURE                       R4 K30 [PROTO_10]
       58 CAPTURE                          VAL R3
       59 SETTABLEKS                       R4 R3 K31 ["pageOf"]
       61 DUPCLOSURE                       R4 K32 [PROTO_11]
       62 SETTABLEKS                       R4 R3 K33 ["failure"]
       64 DUPCLOSURE                       R4 K34 [PROTO_12]
       65 SETTABLEKS                       R4 R3 K35 ["networkError"]
       67 DUPCLOSURE                       R4 K36 [PROTO_13]
       68 SETTABLEKS                       R4 R3 K37 ["httpError"]
       70 DUPCLOSURE                       R4 K38 [PROTO_14]
       71 SETTABLEKS                       R4 R3 K39 ["statusOf"]
       73 DUPCLOSURE                       R4 K40 [PROTO_15]
       74 CAPTURE                          VAL R3
       75 SETTABLEKS                       R4 R3 K41 ["versionsOf"]
       77 DUPCLOSURE                       R4 K42 [PROTO_16]
       78 CAPTURE                          VAL R3
       79 SETTABLEKS                       R4 R3 K43 ["errorOf"]
       81 RETURN                           R3 1
