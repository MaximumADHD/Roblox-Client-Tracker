PROTO_0:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+2]
        7 RETURN                           R0 1
        8 GETUPVAL                         R1 0
        9 CALL                             R1 0 1
       10 JUMPIFNOT                        R1 ; [+11]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K3 ["AssetIdUtils"]
       14 GETTABLEKS                       R1 R1 K4 ["getAssetIdAndVersion"]
       16 MOVE                             R2 R0
       17 CALL                             R1 1 1
       18 JUMPIFNOT                        R1 ; [+3]
       19 GETTABLEKS                       R2 R1 K5 ["assetId"]
       21 RETURN                           R2 1
       22 GETIMPORT                        R1 K8 [string.match]
       24 MOVE                             R2 R0
       25 LOADK                            R3 K9 ["^rbxassetid://([0-9]+)$"]
       26 CALL                             R1 2 1
       27 JUMPIF                           R1 ; [+5]
       28 GETIMPORT                        R1 K8 [string.match]
       30 MOVE                             R2 R0
       31 LOADK                            R3 K10 ["^([0-9]+)$"]
       32 CALL                             R1 2 1
       33 MOVE                             R2 R1
       34 JUMPIFNOT                        R2 ; [+5]
       35 FASTCALL1                        TONUMBER R1 ; [+3]
       36 MOVE                             R3 R1
       37 GETIMPORT                        R2 K12 [tonumber]
       39 CALL                             R2 1 1
       40 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getAssetNameFromIdAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["current"]
        8 GETUPVAL                         R2 1
        9 DUPTABLE                         R3 K5 [{["state"] = "ok", ["name"]}]
       10 SETTABLEKS                       R0 R3 K4 ["name"]
       12 SETTABLE                         R3 R1 R2
       13 GETUPVAL                         R1 3
       14 LOADNIL                          R2
       15 LOADNIL                          R3
       16 FORGPREP                         R1
       17 GETIMPORT                        R6 K8 [coroutine.status]
       19 MOVE                             R7 R5
       20 CALL                             R6 1 1
       21 JUMPIFNOTEQKS                    R6 K9 ["suspended"] ; [+6]
       23 GETIMPORT                        R6 K12 [task.spawn]
       25 MOVE                             R7 R5
       26 MOVE                             R8 R0
       27 CALL                             R6 2 0
       28 FORGLOOP                         R1 2 ; [-12]
       30 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOTEQKNIL                  R1 ; [+3]
        5 LOADNIL                          R2
        6 RETURN                           R2 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K0 ["current"]
       10 GETTABLE                         R2 R3 R1
       11 JUMPIFNOTEQKNIL                  R2 ; [+27]
       13 NEWTABLE                         R3 0 1
       15 GETIMPORT                        R4 K3 [coroutine.running]
       17 CALL                             R4 0 -1
       18 SETLIST                          R3 R4 -1 [1]
       20 DUPTABLE                         R4 K7 [{["state"] = "loading", ["threads"]}]
       21 SETTABLEKS                       R3 R4 K6 ["threads"]
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R5 K0 ["current"]
       26 SETTABLE                         R4 R5 R1
       27 GETIMPORT                        R5 K10 [task.defer]
       29 NEWCLOSURE                       R6 P0
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          VAL R1
       32 CAPTURE                          UPVAL U1
       33 CAPTURE                          VAL R3
       34 CALL                             R5 1 0
       35 GETIMPORT                        R5 K12 [coroutine.yield]
       37 CALL                             R5 0 -1
       38 RETURN                           R5 -1
       39 GETTABLEKS                       R3 R2 K4 ["state"]
       41 JUMPIFNOTEQKS                    R3 K5 ["loading"] ; [+14]
       43 GETTABLEKS                       R4 R2 K6 ["threads"]
       45 GETIMPORT                        R5 K3 [coroutine.running]
       47 CALL                             R5 0 -1
       48 FASTCALL                         TABLE_INSERT ; [+2]
       49 GETIMPORT                        R3 K15 [table.insert]
       51 CALL                             R3 -1 0
       52 GETIMPORT                        R3 K12 [coroutine.yield]
       54 CALL                             R3 0 -1
       55 RETURN                           R3 -1
       56 GETTABLEKS                       R3 R2 K4 ["state"]
       58 JUMPIFNOTEQKS                    R3 K16 ["ok"] ; [+4]
       60 GETTABLEKS                       R3 R2 K17 ["name"]
       62 RETURN                           R3 1
       63 GETTABLEKS                       R3 R2 K4 ["state"]
       65 GETIMPORT                        R4 K19 [error]
       67 LOADK                            R5 K20 ["Unreachable"]
       68 CALL                             R4 1 0
       69 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R0 K1 [{"getAssetNameAsync"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["getAssetNameAsync"]
        4 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 NEWTABLE                         R2 0 0
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["useEventCallback"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R1
       12 CAPTURE                          VAL R0
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K2 ["useMemo"]
       17 NEWCLOSURE                       R4 P1
       18 CAPTURE                          VAL R2
       19 NEWTABLE                         R5 0 1
       21 MOVE                             R6 R2
       22 SETLIST                          R5 R6 1 [1]
       24 CALL                             R3 2 1
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K3 ["createElement"]
       28 GETUPVAL                         R5 3
       29 GETTABLEKS                       R5 R5 K4 ["Provider"]
       31 DUPTABLE                         R6 K6 [{"value"}]
       32 SETTABLEKS                       R3 R6 K5 ["value"]
       34 GETTABLEKS                       R7 R0 K7 ["children"]
       36 CALL                             R4 3 -1
       37 RETURN                           R4 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetProductInfoAsync"]
        4 CALL                             R1 2 1
        5 GETTABLEKS                       R1 R1 K1 ["Name"]
        7 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useCallback"]
        3 DUPCLOSURE                       R2 K1 [PROTO_6]
        4 CAPTURE                          UPVAL U1
        5 NEWTABLE                         R3 0 0
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K2 ["createElement"]
       11 GETUPVAL                         R3 2
       12 DUPTABLE                         R4 K4 [{"getAssetNameFromIdAsync"}]
       13 SETTABLEKS                       R1 R4 K3 ["getAssetNameFromIdAsync"]
       15 GETTABLEKS                       R5 R0 K5 ["children"]
       17 CALL                             R2 3 -1
       18 RETURN                           R2 -1

PROTO_8:
        0 LOADK                            R1 K0 ["ASSET ID %*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useEventCallback"]
        3 DUPCLOSURE                       R2 K1 [PROTO_8]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["createElement"]
        8 GETUPVAL                         R3 2
        9 DUPTABLE                         R4 K4 [{"getAssetNameFromIdAsync"}]
       10 SETTABLEKS                       R1 R4 K3 ["getAssetNameFromIdAsync"]
       12 GETTABLEKS                       R5 R0 K5 ["children"]
       14 CALL                             R2 3 -1
       15 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["MarketplaceService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimationEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["AssetVersions"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Parent"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Parent"]
       31 GETTABLEKS                       R5 R5 K13 ["ReactUtils"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K14 ["Flags"]
       38 GETTABLEKS                       R6 R6 K15 ["getFFlagAnimGraphUI_ClipVersionSelection"]
       40 CALL                             R5 1 1
       41 DUPTABLE                         R6 K17 [{"getAssetNameAsync"}]
       42 DUPCLOSURE                       R7 K18 [PROTO_0]
       43 SETTABLEKS                       R7 R6 K16 ["getAssetNameAsync"]
       45 GETTABLEKS                       R7 R3 K19 ["createContext"]
       47 MOVE                             R8 R6
       48 CALL                             R7 1 1
       49 DUPCLOSURE                       R8 K20 [PROTO_1]
       50 CAPTURE                          VAL R5
       51 CAPTURE                          VAL R2
       52 DUPCLOSURE                       R9 K21 [PROTO_5]
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R8
       56 CAPTURE                          VAL R7
       57 DUPCLOSURE                       R10 K22 [PROTO_7]
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R0
       60 CAPTURE                          VAL R9
       61 DUPCLOSURE                       R11 K23 [PROTO_9]
       62 CAPTURE                          VAL R4
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R9
       65 DUPTABLE                         R12 K27 [{"Context", "Provider", "MockProvider"}]
       66 SETTABLEKS                       R7 R12 K24 ["Context"]
       68 SETTABLEKS                       R10 R12 K25 ["Provider"]
       70 SETTABLEKS                       R11 R12 K26 ["MockProvider"]
       72 RETURN                           R12 1
