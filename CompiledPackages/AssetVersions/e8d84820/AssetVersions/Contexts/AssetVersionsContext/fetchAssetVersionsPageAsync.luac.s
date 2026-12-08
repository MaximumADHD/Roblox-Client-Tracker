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
        0 LOADK                            R2 K0 ["%*%*/versions?maxPageSize=%*"]
        1 GETUPVAL                         R4 0
        2 MOVE                             R5 R0
        3 LOADN                            R6 50
        4 NAMECALL                         R2 R2 K1 ["format"]
        6 CALL                             R2 4 1
        7 JUMPIFNOT                        R1 ; [+11]
        8 LOADK                            R3 K2 ["%*&pageToken=%*"]
        9 MOVE                             R5 R2
       10 GETUPVAL                         R6 1
       11 MOVE                             R8 R1
       12 NAMECALL                         R6 R6 K3 ["UrlEncode"]
       14 CALL                             R6 2 1
       15 NAMECALL                         R3 R3 K1 ["format"]
       17 CALL                             R3 3 1
       18 RETURN                           R3 1
       19 MOVE                             R3 R2
       20 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 LOADK                            R5 K0 ["%*%*/versions?maxPageSize=%*"]
        2 GETUPVAL                         R7 1
        3 MOVE                             R8 R0
        4 LOADN                            R9 50
        5 NAMECALL                         R5 R5 K1 ["format"]
        7 CALL                             R5 4 1
        8 JUMPIFNOT                        R1 ; [+12]
        9 LOADK                            R6 K2 ["%*&pageToken=%*"]
       10 MOVE                             R8 R5
       11 GETUPVAL                         R9 2
       12 MOVE                             R11 R1
       13 NAMECALL                         R9 R9 K3 ["UrlEncode"]
       15 CALL                             R9 2 1
       16 NAMECALL                         R6 R6 K1 ["format"]
       18 CALL                             R6 3 1
       19 MOVE                             R4 R6
       20 JUMP                             ; [+1]
       21 MOVE                             R4 R5
       22 FASTPCALL                        pcall 2 ; [+2]
       23 GETIMPORT                        R2 K5 [pcall]
       25 CALL                             R2 2 2
       26 JUMPIFNOT                        R2 ; [+4]
       27 DUPTABLE                         R4 K9 [{["success"] = True, ["body"]}]
       28 SETTABLEKS                       R3 R4 K8 ["body"]
       30 RETURN                           R4 1
       31 DUPTABLE                         R4 K12 [{["success"] = False, ["errorMessage"]}]
       32 FASTCALL1                        TOSTRING R3 ; [+3]
       33 MOVE                             R6 R3
       34 GETIMPORT                        R5 K14 [tostring]
       36 CALL                             R5 1 1
       37 SETTABLEKS                       R5 R4 K11 ["errorMessage"]
       39 RETURN                           R4 1

PROTO_4:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 RETURN                           R1 1

PROTO_5:
        0 GETIMPORT                        R2 K2 [string.match]
        2 MOVE                             R3 R0
        3 LOADK                            R4 K3 ["%f[%w]HTTP ([1-5]%d%d)%f[%D]"]
        4 CALL                             R2 2 -1
        5 FASTCALL                         TONUMBER ; [+2]
        6 GETIMPORT                        R1 K5 [tonumber]
        8 CALL                             R1 -1 1
        9 JUMPIFNOT                        R1 ; [+6]
       10 DUPTABLE                         R2 K10 [{["kind"] = "HttpStatusCode", ["statusCode"], ["message"]}]
       11 SETTABLEKS                       R1 R2 K8 ["statusCode"]
       13 SETTABLEKS                       R0 R2 K9 ["message"]
       15 RETURN                           R2 1
       16 DUPTABLE                         R2 K12 [{["kind"] = "Network", ["message"]}]
       17 SETTABLEKS                       R0 R2 K9 ["message"]
       19 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["body"]
        4 NAMECALL                         R0 R0 K1 ["JSONDecode"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 GETTABLEKS                       R3 R2 K0 ["success"]
        6 JUMPIF                           R3 ; [+8]
        7 DUPTABLE                         R3 K3 [{[1] = False, ["error"]}]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R5 R2 K4 ["errorMessage"]
       11 CALL                             R4 1 1
       12 SETTABLEKS                       R4 R3 K2 ["error"]
       14 RETURN                           R3 1
       15 NEWCLOSURE                       R4 P0
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          VAL R2
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R3 K6 [pcall]
       21 CALL                             R3 1 2
       22 JUMPIFNOT                        R3 ; [+4]
       23 GETUPVAL                         R5 3
       24 MOVE                             R6 R4
       25 CALL                             R5 1 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R5
       28 JUMPIFNOTEQKNIL                  R5 ; [+6]
       30 DUPTABLE                         R6 K3 [{[1] = False, ["error"]}]
       31 DUPTABLE                         R7 K11 [{["kind"] = "Validation", ["message"] = "Invalid ListAssetVersions response"}]
       32 SETTABLEKS                       R7 R6 K2 ["error"]
       34 RETURN                           R6 1
       35 DUPTABLE                         R6 K15 [{[1] = True, ["versions"], ["nextPageToken"]}]
       36 GETTABLEKS                       R7 R5 K13 ["versions"]
       38 SETTABLEKS                       R7 R6 K13 ["versions"]
       40 GETTABLEKS                       R7 R5 K14 ["nextPageToken"]
       42 SETTABLEKS                       R7 R6 K14 ["nextPageToken"]
       44 RETURN                           R6 1

PROTO_8:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetAsyncFullUrl"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ContentProvider"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["HttpRbxApiService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["HttpService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 LOADK                            R5 K8 ["AssetVersions"]
       22 NAMECALL                         R3 R3 K9 ["FindFirstAncestor"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R3 K12 ["Types"]
       29 CALL                             R4 1 1
       30 LOADK                            R5 K13 ["%*assets/user-auth/v1/assets/"]
       31 GETIMPORT                        R7 K16 [string.gsub]
       33 GETTABLEKS                       R8 R0 K17 ["BaseUrl"]
       35 LOADK                            R9 K18 ["^https?://www%."]
       36 LOADK                            R10 K19 ["https://apis."]
       37 CALL                             R7 3 1
       38 NAMECALL                         R5 R5 K20 ["format"]
       40 CALL                             R5 2 1
       41 DUPTABLE                         R6 K25 [{["Unspecified"] = "Unspecified", ["Reviewing"] = "Reviewing", ["Rejected"] = "Rejected", ["Approved"] = "Approved"}]
       42 DUPCLOSURE                       R7 K26 [PROTO_0]
       43 CAPTURE                          VAL R6
       44 DUPCLOSURE                       R8 K27 [PROTO_1]
       45 CAPTURE                          VAL R7
       46 DUPCLOSURE                       R9 K28 [PROTO_2]
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R2
       49 DUPCLOSURE                       R10 K29 [PROTO_4]
       50 CAPTURE                          VAL R5
       51 CAPTURE                          VAL R2
       52 DUPCLOSURE                       R11 K30 [PROTO_5]
       53 DUPCLOSURE                       R12 K31 [PROTO_8]
       54 CAPTURE                          VAL R11
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R8
       57 DUPCLOSURE                       R15 K32 [PROTO_9]
       58 CAPTURE                          VAL R1
       59 DUPCLOSURE                       R14 K33 [PROTO_3]
       60 CAPTURE                          VAL R15
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R2
       63 NEWCLOSURE                       R13 P8
       64 CAPTURE                          VAL R14
       65 CAPTURE                          VAL R11
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R8
       68 DUPTABLE                         R14 K39 [{"ASSETS_URL", "fetchAssetVersionsPageAsync", "createFetchPageAsync", "createSendListVersionsRequestAsync", "parseListAssetVersionsResponse"}]
       69 SETTABLEKS                       R5 R14 K34 ["ASSETS_URL"]
       71 SETTABLEKS                       R13 R14 K35 ["fetchAssetVersionsPageAsync"]
       73 SETTABLEKS                       R12 R14 K36 ["createFetchPageAsync"]
       75 SETTABLEKS                       R10 R14 K37 ["createSendListVersionsRequestAsync"]
       77 SETTABLEKS                       R8 R14 K38 ["parseListAssetVersionsResponse"]
       79 RETURN                           R14 1
