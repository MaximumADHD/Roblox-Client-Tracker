PROTO_0:
        0 NEWTABLE                         R0 0 1
        2 DUPTABLE                         R1 K3 [{[1] = "User", ["id"]}]
        3 GETUPVAL                         R2 0
        4 NAMECALL                         R2 R2 K4 ["GetUserId"]
        6 CALL                             R2 1 1
        7 SETTABLEKS                       R2 R1 K2 ["id"]
        9 SETLIST                          R0 R1 1 [1]
       11 GETUPVAL                         R1 1
       12 CALL                             R1 0 3
       13 FORGPREP                         R1
       14 GETTABLEKS                       R6 R5 K2 ["id"]
       16 JUMPIFEQKNIL                     R6 ; [+12]
       18 DUPTABLE                         R8 K6 [{[1] = "Group", ["id"]}]
       19 GETTABLEKS                       R9 R5 K2 ["id"]
       21 SETTABLEKS                       R9 R8 K2 ["id"]
       23 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       25 MOVE                             R7 R0
       26 GETIMPORT                        R6 K9 [table.insert]
       28 CALL                             R6 2 0
       29 FORGLOOP                         R1 2 ; [-16]
       31 RETURN                           R0 1

PROTO_1:
        0 DUPTABLE                         R0 K3 [{"restrictedUserIds", "isUserInTrustedCreatorProgram", "emissiveByAssetType"}]
        1 GETUPVAL                         R1 0
        2 CALL                             R1 0 1
        3 SETTABLEKS                       R1 R0 K0 ["restrictedUserIds"]
        5 GETUPVAL                         R2 1
        6 JUMPIFNOT                        R2 ; [+3]
        7 GETUPVAL                         R1 2
        8 CALL                             R1 0 1
        9 JUMP                             ; [+1]
       10 LOADNIL                          R1
       11 SETTABLEKS                       R1 R0 K1 ["isUserInTrustedCreatorProgram"]
       13 NEWTABLE                         R1 0 0
       15 SETTABLEKS                       R1 R0 K2 ["emissiveByAssetType"]
       17 RETURN                           R0 1

PROTO_2:
        0 LOADB                            R2 1
        1 GETUPVAL                         R3 0
        2 JUMPIFNOT                        R3 ; [+16]
        3 GETTABLEKS                       R3 R0 K0 ["emissiveByAssetType"]
        5 GETTABLEKS                       R4 R1 K1 ["Value"]
        7 GETTABLE                         R2 R3 R4
        8 JUMPIFNOTEQKNIL                  R2 ; [+10]
       10 GETUPVAL                         R3 1
       11 MOVE                             R4 R1
       12 CALL                             R3 1 1
       13 MOVE                             R2 R3
       14 GETTABLEKS                       R3 R0 K0 ["emissiveByAssetType"]
       16 GETTABLEKS                       R4 R1 K1 ["Value"]
       18 SETTABLE                         R2 R3 R4
       19 DUPTABLE                         R3 K5 [{"restrictedUserIds", "isUserInTrustedCreatorProgram", "isEmissiveAllowed"}]
       20 GETTABLEKS                       R4 R0 K2 ["restrictedUserIds"]
       22 SETTABLEKS                       R4 R3 K2 ["restrictedUserIds"]
       24 GETTABLEKS                       R4 R0 K3 ["isUserInTrustedCreatorProgram"]
       26 SETTABLEKS                       R4 R3 K3 ["isUserInTrustedCreatorProgram"]
       28 SETTABLEKS                       R2 R3 K4 ["isEmissiveAllowed"]
       30 RETURN                           R3 1

PROTO_3:
        0 DUPTABLE                         R3 K7 [{[1] = "Toolbox", ["mode"] = "shadow", ["intendedBundleType"], ["validateSingleAssetsInBundle"], ["backendConfigs"]}]
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R5 0
        3 GETTABLE                         R4 R5 R0
        4 JUMP                             ; [+1]
        5 LOADNIL                          R4
        6 SETTABLEKS                       R4 R3 K4 ["intendedBundleType"]
        8 JUMPIFEQKS                       R0 K8 ["Body"] ; [+2]
       10 LOADB                            R4 0 +1
       11 LOADB                            R4 1
       12 SETTABLEKS                       R4 R3 K5 ["validateSingleAssetsInBundle"]
       14 GETUPVAL                         R4 1
       15 MOVE                             R5 R1
       16 MOVE                             R6 R2
       17 CALL                             R4 2 1
       18 SETTABLEKS                       R4 R3 K6 ["backendConfigs"]
       20 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+7]
        3 GETTABLEKS                       R2 R0 K0 ["pass"]
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R0
        7 MOVE                             R5 R1
        8 CALL                             R3 2 -1
        9 RETURN                           R2 -1
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K1 ["combineResultsIntoLegacy"]
       13 LOADB                            R3 1
       14 LOADNIL                          R4
       15 MOVE                             R5 R0
       16 MOVE                             R6 R1
       17 CALL                             R2 4 -1
       18 RETURN                           R2 -1

PROTO_5:
        0 MOVE                             R3 R1
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 GETTABLEKS                       R10 R7 K0 ["validationData"]
        6 GETUPVAL                         R11 0
        7 CALL                             R11 0 1
        8 JUMPIFNOT                        R11 ; [+8]
        9 GETTABLEKS                       R8 R10 K1 ["pass"]
       11 GETUPVAL                         R11 1
       12 MOVE                             R12 R10
       13 MOVE                             R13 R2
       14 CALL                             R11 2 1
       15 MOVE                             R9 R11
       16 JUMP                             ; [+10]
       17 GETUPVAL                         R11 2
       18 GETTABLEKS                       R11 R11 K2 ["combineResultsIntoLegacy"]
       20 LOADB                            R12 1
       21 LOADNIL                          R13
       22 MOVE                             R14 R10
       23 MOVE                             R15 R2
       24 CALL                             R11 4 2
       25 MOVE                             R8 R11
       26 MOVE                             R9 R12
       27 JUMPIF                           R8 ; [+23]
       28 JUMPIFNOT                        R9 ; [+22]
       29 MOVE                             R10 R9
       30 LOADNIL                          R11
       31 LOADNIL                          R12
       32 FORGPREP                         R10
       33 DUPTABLE                         R17 K5 [{"assetType", "error"}]
       34 GETTABLEKS                       R18 R7 K3 ["assetType"]
       36 SETTABLEKS                       R18 R17 K3 ["assetType"]
       38 DUPTABLE                         R18 K8 [{["type"] = "message", ["message"]}]
       39 SETTABLEKS                       R14 R18 K7 ["message"]
       41 SETTABLEKS                       R18 R17 K4 ["error"]
       43 FASTCALL2                        TABLE_INSERT R0 R17 ; [+4]
       45 MOVE                             R16 R0
       46 GETIMPORT                        R15 K11 [table.insert]
       48 CALL                             R15 2 0
       49 FORGLOOP                         R10 2 ; [-17]
       51 FORGLOOP                         R3 2 ; [-48]
       53 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["AssetQualityService"]
        3 MOVE                             R5 R0
        4 MOVE                             R6 R1
        5 JUMPIFNOT                        R2 ; [+3]
        6 GETTABLEKS                       R7 R2 K1 ["Value"]
        8 JUMP                             ; [+1]
        9 LOADN                            R7 0
       10 LOADK                            R8 K2 ["Toolbox"]
       11 NAMECALL                         R3 R3 K3 ["ValidateForUploadAsync"]
       13 CALL                             R3 5 1
       14 GETTABLEKS                       R4 R3 K4 ["error"]
       16 JUMPIFEQKNIL                     R4 ; [+19]
       18 GETIMPORT                        R4 K5 [error]
       20 GETTABLEKS                       R6 R3 K6 ["taskId"]
       22 JUMPIFNOT                        R6 ; [+9]
       23 LOADK                            R5 K7 ["%* (taskId: %*)"]
       24 GETTABLEKS                       R7 R3 K4 ["error"]
       26 GETTABLEKS                       R8 R3 K6 ["taskId"]
       28 NAMECALL                         R5 R5 K8 ["format"]
       30 CALL                             R5 3 1
       31 JUMP                             ; [+2]
       32 GETTABLEKS                       R5 R3 K4 ["error"]
       34 LOADN                            R6 0
       35 CALL                             R4 2 0
       36 NEWTABLE                         R4 0 0
       38 GETTABLEKS                       R5 R3 K9 ["assetResults"]
       40 LOADNIL                          R6
       41 LOADNIL                          R7
       42 FORGPREP                         R5
       43 DUPTABLE                         R12 K12 [{"validationData", "assetType"}]
       44 GETTABLEKS                       R13 R9 K10 ["validationData"]
       46 SETTABLEKS                       R13 R12 K10 ["validationData"]
       48 GETTABLEKS                       R14 R9 K13 ["assetTypeId"]
       50 JUMPIFNOT                        R14 ; [+8]
       51 GETIMPORT                        R13 K16 [Enum.AssetType]
       53 GETTABLEKS                       R15 R9 K13 ["assetTypeId"]
       55 NAMECALL                         R13 R13 K17 ["FromValue"]
       57 CALL                             R13 2 1
       58 JUMP                             ; [+1]
       59 LOADNIL                          R13
       60 SETTABLEKS                       R13 R12 K11 ["assetType"]
       62 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       64 MOVE                             R11 R4
       65 GETIMPORT                        R10 K20 [table.insert]
       67 CALL                             R10 2 0
       68 FORGLOOP                         R5 2 ; [-26]
       70 RETURN                           R4 1

PROTO_7:
        0 NEWTABLE                         R1 0 0
        2 LOADK                            R4 K0 ["Model"]
        3 NAMECALL                         R2 R0 K1 ["IsA"]
        5 CALL                             R2 2 1
        6 JUMPIF                           R2 ; [+1]
        7 RETURN                           R1 1
        8 NAMECALL                         R2 R0 K2 ["Clone"]
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 0
       12 MOVE                             R4 R2
       13 CALL                             R3 1 0
       14 NEWTABLE                         R3 0 0
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K3 ["UGC_BODY_PARTS"]
       19 LOADNIL                          R5
       20 LOADNIL                          R6
       21 FORGPREP                         R4
       22 MOVE                             R11 R8
       23 NAMECALL                         R9 R2 K4 ["FindFirstChild"]
       25 CALL                             R9 2 1
       26 GETUPVAL                         R11 1
       27 GETTABLEKS                       R11 R11 K5 ["UGC_BODY_PART_NAMES_TO_ASSET_TYPE"]
       29 GETTABLE                         R10 R11 R8
       30 JUMPIFEQKNIL                     R9 ; [+16]
       32 JUMPIFEQKNIL                     R10 ; [+14]
       34 GETTABLE                         R11 R3 R10
       35 JUMPIFNOTEQKNIL                  R11 ; [+4]
       37 NEWTABLE                         R11 0 0
       39 SETTABLE                         R11 R3 R10
       40 FASTCALL2                        TABLE_INSERT R11 R9 ; [+5]
       42 MOVE                             R13 R11
       43 MOVE                             R14 R9
       44 GETIMPORT                        R12 K8 [table.insert]
       46 CALL                             R12 2 0
       47 FORGLOOP                         R4 2 ; [-26]
       49 MOVE                             R4 R3
       50 LOADNIL                          R5
       51 LOADNIL                          R6
       52 FORGPREP                         R4
       53 GETUPVAL                         R9 2
       54 GETTABLEKS                       R9 R9 K9 ["AssetTypeRequiresFolderForUpload"]
       56 MOVE                             R10 R7
       57 CALL                             R9 1 1
       58 JUMPIFNOT                        R9 ; [+17]
       59 GETIMPORT                        R9 K12 [Instance.new]
       61 LOADK                            R10 K13 ["Folder"]
       62 CALL                             R9 1 1
       63 LOADK                            R10 K14 ["R15ArtistIntent"]
       64 SETTABLEKS                       R10 R9 K15 ["Name"]
       66 MOVE                             R10 R8
       67 LOADNIL                          R11
       68 LOADNIL                          R12
       69 FORGPREP                         R10
       70 SETTABLEKS                       R9 R14 K16 ["Parent"]
       72 FORGLOOP                         R10 2 ; [-3]
       74 SETTABLE                         R9 R1 R7
       75 JUMP                             ; [+2]
       76 GETTABLEN                        R9 R8 1
       77 SETTABLE                         R9 R1 R7
       78 FORGLOOP                         R4 2 ; [-26]
       80 RETURN                           R1 1

PROTO_8:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["UGC_BUNDLE_PARTS"]
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 MOVE                             R9 R6
        9 NAMECALL                         R7 R0 K1 ["FindFirstChild"]
       11 CALL                             R7 2 1
       12 GETIMPORT                        R9 K4 [Enum.AssetType]
       14 GETTABLE                         R8 R9 R6
       15 JUMPIFEQKNIL                     R7 ; [+26]
       17 JUMPIFEQKNIL                     R8 ; [+24]
       19 NAMECALL                         R9 R7 K5 ["Clone"]
       21 CALL                             R9 1 1
       22 JUMPIFEQKNIL                     R9 ; [+19]
       24 NAMECALL                         R11 R9 K6 ["GetChildren"]
       26 CALL                             R11 1 1
       27 LENGTH                           R10 R11
       28 LOADN                            R11 0
       29 JUMPIFNOTLT                      R11 R10 ; [+12]
       31 GETUPVAL                         R10 1
       32 MOVE                             R11 R9
       33 CALL                             R10 1 0
       34 NAMECALL                         R11 R9 K6 ["GetChildren"]
       36 CALL                             R11 1 1
       37 LENGTH                           R10 R11
       38 LOADN                            R11 0
       39 JUMPIFNOTLT                      R11 R10 ; [+2]
       41 SETTABLE                         R9 R1 R8
       42 FORGLOOP                         R2 2 ; [-35]
       44 RETURN                           R1 1

PROTO_9:
        0 JUMPIFNOTEQKS                    R1 K0 ["Shoes"] ; [+5]
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 RETURN                           R2 1
        6 JUMPIFEQKS                       R1 K1 ["Body"] ; [+3]
        8 JUMPIFNOTEQKS                    R1 K2 ["DynamicHead"] ; [+5]
       10 GETUPVAL                         R2 1
       11 MOVE                             R3 R0
       12 CALL                             R2 1 1
       13 RETURN                           R2 1
       14 NEWTABLE                         R2 0 0
       16 RETURN                           R2 1

PROTO_10:
        0 JUMPIFNOTEQKS                    R2 K0 ["Shoes"] ; [+5]
        2 GETUPVAL                         R3 0
        3 MOVE                             R4 R1
        4 CALL                             R3 1 1
        5 JUMP                             ; [+10]
        6 JUMPIFEQKS                       R2 K1 ["Body"] ; [+3]
        8 JUMPIFNOTEQKS                    R2 K2 ["DynamicHead"] ; [+5]
       10 GETUPVAL                         R3 1
       11 MOVE                             R4 R1
       12 CALL                             R3 1 1
       13 JUMP                             ; [+2]
       14 NEWTABLE                         R3 0 0
       16 GETTABLEKS                       R4 R0 K3 ["pieces"]
       18 LOADNIL                          R5
       19 LOADNIL                          R6
       20 FORGPREP                         R4
       21 GETTABLEKS                       R9 R8 K4 ["assetType"]
       23 JUMPIFEQKNIL                     R9 ; [+6]
       25 GETTABLEKS                       R10 R8 K4 ["assetType"]
       27 GETTABLE                         R9 R3 R10
       28 SETTABLEKS                       R9 R8 K5 ["instance"]
       30 FORGLOOP                         R4 2 ; [-10]
       32 RETURN                           R0 1

PROTO_11:
        0 JUMPIFNOT                        R1 ; [+4]
        1 GETTABLEKS                       R3 R0 K0 ["Name"]
        3 GETTABLE                         R2 R1 R3
        4 JUMP                             ; [+1]
        5 LOADNIL                          R2
        6 DUPTABLE                         R3 K7 [{["assetType"], ["instance"] = , ["settings"], ["status"] = "finished"}]
        7 SETTABLEKS                       R0 R3 K1 ["assetType"]
        9 MOVE                             R4 R2
       10 JUMPIF                           R4 ; [+1]
       11 GETUPVAL                         R4 0
       12 SETTABLEKS                       R4 R3 K4 ["settings"]
       14 RETURN                           R3 1

PROTO_12:
        0 GETUPVAL                         R4 0
        1 NEWTABLE                         R5 0 1
        3 MOVE                             R6 R0
        4 SETLIST                          R5 R6 1 [1]
        6 NEWTABLE                         R6 0 0
        8 MOVE                             R7 R1
        9 CALL                             R4 3 1
       10 NEWTABLE                         R5 0 0
       12 GETUPVAL                         R6 1
       13 MOVE                             R7 R5
       14 MOVE                             R8 R4
       15 MOVE                             R9 R3
       16 CALL                             R6 3 0
       17 NEWTABLE                         R6 0 0
       19 MOVE                             R7 R4
       20 LOADNIL                          R8
       21 LOADNIL                          R9
       22 FORGPREP                         R7
       23 GETTABLEKS                       R12 R11 K0 ["assetType"]
       25 JUMPIFNOT                        R12 ; [+22]
       26 GETTABLEKS                       R15 R11 K0 ["assetType"]
       28 JUMPIFNOT                        R2 ; [+4]
       29 GETTABLEKS                       R17 R15 K1 ["Name"]
       31 GETTABLE                         R16 R2 R17
       32 JUMP                             ; [+1]
       33 LOADNIL                          R16
       34 DUPTABLE                         R14 K7 [{[1], ["instance"] = , ["settings"], ["status"] = "finished"}]
       35 SETTABLEKS                       R15 R14 K0 ["assetType"]
       37 MOVE                             R17 R16
       38 JUMPIF                           R17 ; [+1]
       39 GETUPVAL                         R17 2
       40 SETTABLEKS                       R17 R14 K4 ["settings"]
       42 FASTCALL2                        TABLE_INSERT R6 R14 ; [+4]
       44 MOVE                             R13 R6
       45 GETIMPORT                        R12 K10 [table.insert]
       47 CALL                             R12 2 0
       48 FORGLOOP                         R7 2 ; [-26]
       50 DUPTABLE                         R7 K13 [{"errors", "pieces"}]
       51 SETTABLEKS                       R5 R7 K11 ["errors"]
       53 SETTABLEKS                       R6 R7 K12 ["pieces"]
       55 RETURN                           R7 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R2 1
        5 JUMPIFNOT                        R2 ; [+5]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R3 R0 K0 ["Name"]
        9 GETTABLE                         R1 R2 R3
       10 JUMP                             ; [+1]
       11 LOADNIL                          R1
       12 JUMPIFNOT                        R1 ; [+5]
       13 GETTABLEKS                       R2 R1 K1 ["isEligibleForUpload"]
       15 JUMPIFNOTEQKB                    R2 FALSE ; [+2]
       17 RETURN                           R0 0
       18 GETUPVAL                         R4 2
       19 GETTABLE                         R3 R4 R0
       20 JUMPIFEQKB                       R3 TRUE ; [+2]
       22 LOADB                            R2 0 +1
       23 LOADB                            R2 1
       24 LOADB                            R3 0
       25 JUMPIFEQKNIL                     R1 ; [+7]
       27 GETTABLEKS                       R4 R1 K2 ["minimumQuantity"]
       29 JUMPIFEQKN                       R4 K3 [1] ; [+2]
       31 LOADB                            R3 0 +1
       32 LOADB                            R3 1
       33 JUMPIF                           R2 ; [+2]
       34 JUMPIF                           R3 ; [+1]
       35 RETURN                           R0 0
       36 GETUPVAL                         R4 0
       37 LOADB                            R5 1
       38 SETTABLE                         R5 R4 R0
       39 GETUPVAL                         R5 3
       40 GETUPVAL                         R7 1
       41 JUMPIFNOT                        R7 ; [+4]
       42 GETTABLEKS                       R9 R0 K0 ["Name"]
       44 GETTABLE                         R8 R7 R9
       45 JUMP                             ; [+1]
       46 LOADNIL                          R8
       47 DUPTABLE                         R6 K10 [{["assetType"], ["instance"] = , ["settings"], ["status"] = "finished"}]
       48 SETTABLEKS                       R0 R6 K4 ["assetType"]
       50 MOVE                             R9 R8
       51 JUMPIF                           R9 ; [+1]
       52 GETUPVAL                         R9 4
       53 SETTABLEKS                       R9 R6 K7 ["settings"]
       55 FASTCALL2                        TABLE_INSERT R5 R6 ; [+3]
       57 GETIMPORT                        R4 K13 [table.insert]
       59 CALL                             R4 2 0
       60 JUMPIF                           R2 ; [+13]
       61 JUMPIFNOT                        R3 ; [+12]
       62 GETUPVAL                         R5 5
       63 DUPTABLE                         R6 K15 [{"assetType", "error"}]
       64 SETTABLEKS                       R0 R6 K4 ["assetType"]
       66 DUPTABLE                         R7 K18 [{["type"] = "notFound"}]
       67 SETTABLEKS                       R7 R6 K14 ["error"]
       69 FASTCALL2                        TABLE_INSERT R5 R6 ; [+3]
       71 GETIMPORT                        R4 K13 [table.insert]
       73 CALL                             R4 2 0
       74 RETURN                           R0 0

PROTO_14:
        0 NEWTABLE                         R4 0 0
        2 GETUPVAL                         R5 0
        3 MOVE                             R6 R4
        4 MOVE                             R7 R0
        5 MOVE                             R8 R3
        6 CALL                             R5 3 0
        7 NEWTABLE                         R5 0 0
        9 MOVE                             R6 R1
       10 LOADNIL                          R7
       11 LOADNIL                          R8
       12 FORGPREP                         R6
       13 GETTABLEKS                       R11 R10 K0 ["assetType"]
       15 LOADB                            R12 1
       16 SETTABLE                         R12 R5 R11
       17 FORGLOOP                         R6 2 ; [-5]
       19 NEWTABLE                         R6 0 0
       21 NEWTABLE                         R7 0 0
       23 NEWCLOSURE                       R8 P0
       24 CAPTURE                          VAL R7
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R5
       27 CAPTURE                          VAL R6
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          VAL R4
       30 GETUPVAL                         R9 2
       31 LOADNIL                          R10
       32 LOADNIL                          R11
       33 FORGPREP                         R9
       34 MOVE                             R14 R8
       35 MOVE                             R15 R13
       36 CALL                             R14 1 0
       37 FORGLOOP                         R9 2 ; [-4]
       39 JUMPIFNOT                        R2 ; [+13]
       40 MOVE                             R9 R2
       41 LOADNIL                          R10
       42 LOADNIL                          R11
       43 FORGPREP                         R9
       44 GETIMPORT                        R15 K3 [Enum.AssetType]
       46 GETTABLE                         R14 R15 R12
       47 JUMPIFNOT                        R14 ; [+3]
       48 MOVE                             R15 R8
       49 MOVE                             R16 R14
       50 CALL                             R15 1 0
       51 FORGLOOP                         R9 1 ; [-8]
       53 DUPTABLE                         R9 K6 [{"errors", "pieces"}]
       54 SETTABLEKS                       R4 R9 K4 ["errors"]
       56 SETTABLEKS                       R6 R9 K5 ["pieces"]
       58 RETURN                           R9 1

PROTO_15:
        0 LOADK                            R3 K0 ["LeftShoeAccessory"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        3 CALL                             R1 2 1
        4 LOADK                            R4 K2 ["RightShoeAccessory"]
        5 NAMECALL                         R2 R0 K1 ["FindFirstChild"]
        7 CALL                             R2 2 1
        8 JUMPIFNOT                        R1 ; [+1]
        9 JUMPIF                           R2 ; [+5]
       10 GETIMPORT                        R3 K4 [error]
       12 LOADK                            R4 K5 ["Expected LeftShoeAccessory and RightShoeAccessory for shoe validation"]
       13 LOADN                            R5 0
       14 CALL                             R3 2 0
       15 NEWTABLE                         R3 0 2
       17 DUPTABLE                         R4 K8 [{"instance", "assetType"}]
       18 SETTABLEKS                       R1 R4 K6 ["instance"]
       20 GETIMPORT                        R5 K11 [Enum.AssetType.LeftShoeAccessory]
       22 SETTABLEKS                       R5 R4 K7 ["assetType"]
       24 DUPTABLE                         R5 K8 [{"instance", "assetType"}]
       25 SETTABLEKS                       R2 R5 K6 ["instance"]
       27 GETIMPORT                        R6 K12 [Enum.AssetType.RightShoeAccessory]
       29 SETTABLEKS                       R6 R5 K7 ["assetType"]
       31 SETLIST                          R3 R4 2 [1]
       33 RETURN                           R3 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R6 1
        5 GETUPVAL                         R7 2
        6 GETTABLEKS                       R7 R7 K0 ["AssetQualityValidationClient"]
        8 GETTABLEKS                       R7 R7 K1 ["createSingleAssetInput"]
       10 GETTABLEKS                       R8 R4 K2 ["instance"]
       12 GETTABLEKS                       R9 R4 K3 ["assetType"]
       14 CALL                             R7 2 -1
       15 FASTCALL                         TABLE_INSERT ; [+2]
       16 GETIMPORT                        R5 K6 [table.insert]
       18 CALL                             R5 -1 0
       19 FORGLOOP                         R0 2 ; [-16]
       21 RETURN                           R0 0

PROTO_17:
        0 NEWTABLE                         R1 0 0
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          UPVAL U0
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R2 K1 [pcall]
        9 CALL                             R2 1 2
       10 JUMPIF                           R2 ; [+16]
       11 MOVE                             R4 R1
       12 LOADNIL                          R5
       13 LOADNIL                          R6
       14 FORGPREP                         R4
       15 GETTABLEKS                       R9 R8 K2 ["model"]
       17 NAMECALL                         R9 R9 K3 ["Destroy"]
       19 CALL                             R9 1 0
       20 FORGLOOP                         R4 2 ; [-6]
       22 GETIMPORT                        R4 K5 [error]
       24 MOVE                             R5 R3
       25 LOADN                            R6 0
       26 CALL                             R4 2 0
       27 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AssetQualityValidationClient"]
        3 GETTABLEKS                       R1 R1 K1 ["fetch"]
        5 NEWTABLE                         R2 0 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K2 ["input"]
       10 SETLIST                          R2 R3 1 [1]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K3 ["config"]
       15 FASTPCALL                        pcall 3 ; [+2]
       16 GETIMPORT                        R0 K5 [pcall]
       18 CALL                             R0 3 2
       19 JUMPIFNOT                        R0 ; [+11]
       20 NEWTABLE                         R2 0 0
       22 GETUPVAL                         R3 2
       23 MOVE                             R4 R2
       24 MOVE                             R5 R1
       25 GETUPVAL                         R6 3
       26 CALL                             R3 3 0
       27 GETUPVAL                         R3 4
       28 GETUPVAL                         R4 5
       29 SETTABLE                         R2 R3 R4
       30 JUMP                             ; [+4]
       31 GETUPVAL                         R2 6
       32 JUMPIFNOTEQKNIL                  R2 ; [+2]
       34 SETUPVAL                         R1 6
       35 GETUPVAL                         R2 7
       36 SUBK                             R2 R2 K6 [1]
       37 SETUPVAL                         R2 7
       38 GETUPVAL                         R2 8
       39 NAMECALL                         R2 R2 K7 ["Fire"]
       41 CALL                             R2 1 0
       42 RETURN                           R0 0

PROTO_19:
        0 NEWTABLE                         R4 0 0
        2 NEWTABLE                         R5 0 0
        4 GETUPVAL                         R6 0
        5 MOVE                             R7 R0
        6 CALL                             R6 1 1
        7 MOVE                             R7 R0
        8 LOADNIL                          R8
        9 LOADNIL                          R9
       10 FORGPREP                         R7
       11 DUPTABLE                         R12 K2 [{"input", "config"}]
       12 GETTABLE                         R13 R6 R10
       13 SETTABLEKS                       R13 R12 K0 ["input"]
       15 GETTABLEKS                       R14 R11 K3 ["assetType"]
       17 DUPTABLE                         R13 K13 [{["source"] = "Toolbox", ["mode"] = "shadow", ["intendedBundleType"] = , ["validateSingleAssetsInBundle"] = False, ["backendConfigs"]}]
       18 GETUPVAL                         R15 1
       19 MOVE                             R16 R3
       20 MOVE                             R17 R14
       21 CALL                             R15 2 1
       22 SETTABLEKS                       R15 R13 K12 ["backendConfigs"]
       24 SETTABLEKS                       R13 R12 K1 ["config"]
       26 SETTABLE                         R12 R4 R10
       27 GETTABLEKS                       R13 R11 K3 ["assetType"]
       29 JUMPIFNOT                        R1 ; [+4]
       30 GETTABLEKS                       R15 R13 K14 ["Name"]
       32 GETTABLE                         R14 R1 R15
       33 JUMP                             ; [+1]
       34 LOADNIL                          R14
       35 DUPTABLE                         R12 K19 [{["assetType"], ["instance"] = , ["settings"], ["status"] = "finished"}]
       36 SETTABLEKS                       R13 R12 K3 ["assetType"]
       38 MOVE                             R15 R14
       39 JUMPIF                           R15 ; [+1]
       40 GETUPVAL                         R15 2
       41 SETTABLEKS                       R15 R12 K16 ["settings"]
       43 SETTABLE                         R12 R5 R10
       44 FORGLOOP                         R7 2 ; [-34]
       46 NEWTABLE                         R7 0 0
       48 LOADNIL                          R8
       49 LENGTH                           R9 R4
       50 GETIMPORT                        R10 K22 [Instance.new]
       52 LOADK                            R11 K23 ["BindableEvent"]
       53 CALL                             R10 1 1
       54 MOVE                             R11 R4
       55 LOADNIL                          R12
       56 LOADNIL                          R13
       57 FORGPREP                         R11
       58 GETIMPORT                        R16 K26 [task.spawn]
       60 NEWCLOSURE                       R17 P0
       61 CAPTURE                          UPVAL U3
       62 CAPTURE                          VAL R15
       63 CAPTURE                          UPVAL U4
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R14
       67 CAPTURE                          REF R8
       68 CAPTURE                          REF R9
       69 CAPTURE                          VAL R10
       70 CALL                             R16 1 0
       71 FORGLOOP                         R11 2 ; [-14]
       73 LOADN                            R11 0
       74 JUMPIFNOTLT                      R11 R9 ; [+7]
       76 GETTABLEKS                       R11 R10 K27 ["Event"]
       78 NAMECALL                         R11 R11 K28 ["Wait"]
       80 CALL                             R11 1 0
       81 JUMPBACK                         ; [-9]
       82 NAMECALL                         R11 R10 K29 ["Destroy"]
       84 CALL                             R11 1 0
       85 JUMPIFEQKNIL                     R8 ; [+6]
       87 GETIMPORT                        R11 K31 [error]
       89 MOVE                             R12 R8
       90 LOADN                            R13 0
       91 CALL                             R11 2 0
       92 NEWTABLE                         R11 0 0
       94 LOADN                            R14 1
       95 LENGTH                           R12 R4
       96 LOADN                            R13 1
       97 FORNPREP                         R12
       98 GETTABLE                         R15 R7 R14
       99 JUMPIFNOT                        R15 ; [+13]
      100 MOVE                             R16 R15
      101 LOADNIL                          R17
      102 LOADNIL                          R18
      103 FORGPREP                         R16
      104 FASTCALL2                        TABLE_INSERT R11 R20 ; [+5]
      106 MOVE                             R22 R11
      107 MOVE                             R23 R20
      108 GETIMPORT                        R21 K34 [table.insert]
      110 CALL                             R21 2 0
      111 FORGLOOP                         R16 2 ; [-8]
      113 FORNLOOP                         R12
      114 MOVE                             R12 R11
      115 MOVE                             R13 R5
      116 CLOSEUPVALS                      R8
      117 RETURN                           R12 2

PROTO_20:
        0 JUMPIFEQKNIL                     R1 ; [+10]
        2 GETTABLEKS                       R3 R1 K0 ["Value"]
        4 LOADN                            R4 0
        5 JUMPIFLE                         R3 R4 ; [+5]
        7 GETIMPORT                        R3 K4 [Enum.AssetType.Model]
        9 JUMPIFNOTEQ                      R1 R3 ; [+14]
       11 GETIMPORT                        R3 K6 [error]
       13 LOADK                            R4 K7 ["Unsupported asset type for validation: %*"]
       14 FASTCALL1                        TOSTRING R1 ; [+3]
       15 MOVE                             R7 R1
       16 GETIMPORT                        R6 K9 [tostring]
       18 CALL                             R6 1 1
       19 NAMECALL                         R4 R4 K10 ["format"]
       21 CALL                             R4 2 1
       22 LOADN                            R5 0
       23 CALL                             R3 2 0
       24 GETUPVAL                         R3 0
       25 CALL                             R3 0 1
       26 JUMPIFNOT                        R3 ; [+58]
       27 MOVE                             R3 R0
       28 JUMPIF                           R3 ; [+2]
       29 NEWTABLE                         R3 0 0
       31 LOADB                            R4 1
       32 NEWTABLE                         R5 0 0
       34 GETUPVAL                         R6 1
       35 MOVE                             R7 R3
       36 GETIMPORT                        R8 K13 [table.create]
       38 LENGTH                           R9 R3
       39 GETTABLEKS                       R10 R1 K0 ["Value"]
       41 CALL                             R8 2 -1
       42 CALL                             R6 -1 3
       43 FORGPREP                         R6
       44 GETTABLEKS                       R13 R10 K14 ["validationData"]
       46 GETUPVAL                         R14 0
       47 CALL                             R14 0 1
       48 JUMPIFNOT                        R14 ; [+8]
       49 GETTABLEKS                       R11 R13 K15 ["pass"]
       51 GETUPVAL                         R14 2
       52 MOVE                             R15 R13
       53 MOVE                             R16 R2
       54 CALL                             R14 2 1
       55 MOVE                             R12 R14
       56 JUMP                             ; [+10]
       57 GETUPVAL                         R14 3
       58 GETTABLEKS                       R14 R14 K16 ["combineResultsIntoLegacy"]
       60 LOADB                            R15 1
       61 LOADNIL                          R16
       62 MOVE                             R17 R13
       63 MOVE                             R18 R2
       64 CALL                             R14 4 2
       65 MOVE                             R11 R14
       66 MOVE                             R12 R15
       67 AND                              R4 R4 R11
       68 JUMPIFNOT                        R12 ; [+13]
       69 MOVE                             R13 R12
       70 LOADNIL                          R14
       71 LOADNIL                          R15
       72 FORGPREP                         R13
       73 FASTCALL2                        TABLE_INSERT R5 R17 ; [+5]
       75 MOVE                             R19 R5
       76 MOVE                             R20 R17
       77 GETIMPORT                        R18 K18 [table.insert]
       79 CALL                             R18 2 0
       80 FORGLOOP                         R13 2 ; [-8]
       82 FORGLOOP                         R6 2 ; [-39]
       84 RETURN                           R4 2
       85 NEWTABLE                         R3 0 0
       87 JUMPIFNOT                        R0 ; [+23]
       88 NEWTABLE                         R4 0 0
       90 MOVE                             R5 R0
       91 LOADNIL                          R6
       92 LOADNIL                          R7
       93 FORGPREP                         R5
       94 DUPTABLE                         R12 K21 [{"instance", "assetType"}]
       95 SETTABLEKS                       R9 R12 K19 ["instance"]
       97 SETTABLEKS                       R1 R12 K20 ["assetType"]
       99 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
      101 MOVE                             R11 R4
      102 GETIMPORT                        R10 K18 [table.insert]
      104 CALL                             R10 2 0
      105 FORGLOOP                         R5 2 ; [-12]
      107 GETUPVAL                         R5 4
      108 MOVE                             R6 R4
      109 CALL                             R5 1 1
      110 MOVE                             R3 R5
      111 GETUPVAL                         R4 5
      112 CALL                             R4 0 1
      113 GETUPVAL                         R5 3
      114 GETTABLEKS                       R5 R5 K22 ["AssetQualityValidationClient"]
      116 GETTABLEKS                       R5 R5 K23 ["fetch"]
      118 MOVE                             R6 R3
      119 DUPTABLE                         R7 K33 [{["source"] = "Toolbox", ["mode"] = "shadow", ["intendedBundleType"] = , ["validateSingleAssetsInBundle"] = False, ["backendConfigs"]}]
      120 GETUPVAL                         R8 6
      121 MOVE                             R9 R4
      122 MOVE                             R10 R1
      123 CALL                             R8 2 1
      124 SETTABLEKS                       R8 R7 K32 ["backendConfigs"]
      126 CALL                             R5 2 1
      127 LOADB                            R6 1
      128 NEWTABLE                         R7 0 0
      130 MOVE                             R8 R5
      131 LOADNIL                          R9
      132 LOADNIL                          R10
      133 FORGPREP                         R8
      134 GETUPVAL                         R13 3
      135 GETTABLEKS                       R13 R13 K16 ["combineResultsIntoLegacy"]
      137 MOVE                             R14 R6
      138 MOVE                             R15 R7
      139 GETTABLEKS                       R16 R12 K14 ["validationData"]
      141 MOVE                             R17 R2
      142 CALL                             R13 4 2
      143 MOVE                             R6 R13
      144 MOVE                             R7 R14
      145 FORGLOOP                         R8 2 ; [-12]
      147 MOVE                             R8 R6
      148 MOVE                             R9 R7
      149 JUMPIF                           R9 ; [+2]
      150 NEWTABLE                         R9 0 0
      152 RETURN                           R8 2

PROTO_21:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+28]
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+5]
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K0 ["UGC_BUNDLE_TYPE_TO_BUNDLE_TYPE"]
        8 GETUPVAL                         R2 1
        9 GETTABLE                         R0 R1 R2
       10 JUMPIF                           R0 ; [+13]
       11 GETIMPORT                        R1 K2 [error]
       13 LOADK                            R2 K3 ["Unsupported bundle type for validation: %*"]
       14 GETUPVAL                         R5 1
       15 FASTCALL1                        TOSTRING R5 ; [+2]
       16 GETIMPORT                        R4 K5 [tostring]
       18 CALL                             R4 1 1
       19 NAMECALL                         R2 R2 K6 ["format"]
       21 CALL                             R2 2 1
       22 LOADN                            R3 0
       23 CALL                             R1 2 0
       24 GETUPVAL                         R1 3
       25 GETUPVAL                         R2 4
       26 MOVE                             R3 R0
       27 GETUPVAL                         R4 5
       28 GETUPVAL                         R5 6
       29 CALL                             R1 4 1
       30 RETURN                           R1 1
       31 GETUPVAL                         R0 7
       32 CALL                             R0 0 1
       33 GETUPVAL                         R1 1
       34 JUMPIFNOTEQKS                    R1 K7 ["Shoes"] ; [+16]
       36 GETUPVAL                         R1 8
       37 GETUPVAL                         R2 4
       38 CALL                             R1 1 1
       39 GETUPVAL                         R2 9
       40 MOVE                             R3 R1
       41 GETUPVAL                         R4 5
       42 GETUPVAL                         R5 6
       43 MOVE                             R6 R0
       44 CALL                             R2 4 2
       45 DUPTABLE                         R4 K10 [{"errors", "pieces"}]
       46 SETTABLEKS                       R2 R4 K8 ["errors"]
       48 SETTABLEKS                       R3 R4 K9 ["pieces"]
       50 RETURN                           R4 1
       51 GETUPVAL                         R1 1
       52 JUMPIFEQKS                       R1 K11 ["Body"] ; [+4]
       54 GETUPVAL                         R1 1
       55 JUMPIFNOTEQKS                    R1 K12 ["DynamicHead"] ; [+59]
       57 GETUPVAL                         R1 10
       58 GETTABLEKS                       R1 R1 K13 ["AssetQualityValidationClient"]
       60 GETTABLEKS                       R1 R1 K14 ["createBodyInputs"]
       62 GETUPVAL                         R2 4
       63 GETUPVAL                         R3 11
       64 GETUPVAL                         R4 1
       65 CALL                             R1 3 1
       66 LENGTH                           R2 R1
       67 JUMPIFNOTEQKN                    R2 K15 [0] ; [+10]
       69 GETIMPORT                        R2 K2 [error]
       71 LOADK                            R3 K16 ["No %* bundle parts resolved for validation"]
       72 GETUPVAL                         R5 1
       73 NAMECALL                         R3 R3 K6 ["format"]
       75 CALL                             R3 2 1
       76 LOADN                            R4 0
       77 CALL                             R2 2 0
       78 GETUPVAL                         R2 10
       79 GETTABLEKS                       R2 R2 K13 ["AssetQualityValidationClient"]
       81 GETTABLEKS                       R2 R2 K17 ["fetch"]
       83 MOVE                             R3 R1
       84 GETUPVAL                         R5 1
       85 GETIMPORT                        R6 K20 [Enum.AssetType.DynamicHead]
       87 DUPTABLE                         R4 K28 [{["source"] = "Toolbox", ["mode"] = "shadow", ["intendedBundleType"], ["validateSingleAssetsInBundle"], ["backendConfigs"]}]
       88 JUMPIFNOT                        R5 ; [+3]
       89 GETUPVAL                         R8 12
       90 GETTABLE                         R7 R8 R5
       91 JUMP                             ; [+1]
       92 LOADNIL                          R7
       93 SETTABLEKS                       R7 R4 K25 ["intendedBundleType"]
       95 JUMPIFEQKS                       R5 K11 ["Body"] ; [+2]
       97 LOADB                            R7 0 +1
       98 LOADB                            R7 1
       99 SETTABLEKS                       R7 R4 K26 ["validateSingleAssetsInBundle"]
      101 GETUPVAL                         R7 13
      102 MOVE                             R8 R0
      103 MOVE                             R9 R6
      104 CALL                             R7 2 1
      105 SETTABLEKS                       R7 R4 K27 ["backendConfigs"]
      107 CALL                             R2 2 1
      108 GETUPVAL                         R3 14
      109 MOVE                             R4 R2
      110 MOVE                             R5 R1
      111 GETUPVAL                         R6 5
      112 GETUPVAL                         R7 6
      113 CALL                             R3 4 1
      114 RETURN                           R3 1
      115 GETIMPORT                        R1 K2 [error]
      117 LOADK                            R2 K3 ["Unsupported bundle type for validation: %*"]
      118 GETUPVAL                         R5 1
      119 FASTCALL1                        TOSTRING R5 ; [+2]
      120 GETIMPORT                        R4 K5 [tostring]
      122 CALL                             R4 1 1
      123 NAMECALL                         R2 R2 K6 ["format"]
      125 CALL                             R2 2 1
      126 LOADN                            R3 0
      127 CALL                             R1 2 0
      128 RETURN                           R0 0

PROTO_22:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 CAPTURE                          UPVAL U8
       10 CAPTURE                          UPVAL U9
       11 CAPTURE                          UPVAL U10
       12 CAPTURE                          UPVAL U11
       13 CAPTURE                          UPVAL U12
       14 CAPTURE                          UPVAL U13
       15 CAPTURE                          UPVAL U14
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R0 K1 [pcall]
       19 CALL                             R0 1 2
       20 GETUPVAL                         R2 15
       21 JUMPIFNOT                        R2 ; [+1]
       22 RETURN                           R0 0
       23 JUMPIFNOT                        R0 ; [+28]
       24 GETUPVAL                         R2 16
       25 JUMPIFNOT                        R2 ; [+22]
       26 GETUPVAL                         R2 17
       27 JUMPIFEQKNIL                     R2 ; [+20]
       29 MOVE                             R4 R2
       30 MOVE                             R5 R1
       31 GETUPVAL                         R6 4
       32 GETUPVAL                         R7 1
       33 FASTPCALL                        pcall 4 ; [+2]
       34 GETIMPORT                        R3 K1 [pcall]
       36 CALL                             R3 4 2
       37 JUMPIF                           R3 ; [+10]
       38 GETIMPORT                        R5 K3 [warn]
       40 LOADK                            R7 K4 ["[Toolbox] Failed to build bundle validation thumbnails: "]
       41 FASTCALL1                        TOSTRING R4 ; [+3]
       42 MOVE                             R9 R4
       43 GETIMPORT                        R8 K6 [tostring]
       45 CALL                             R8 1 1
       46 CONCAT                           R6 R7 R8
       47 CALL                             R5 1 0
       48 GETUPVAL                         R2 18
       49 MOVE                             R3 R1
       50 CALL                             R2 1 0
       51 RETURN                           R0 0
       52 GETUPVAL                         R2 19
       53 MOVE                             R3 R1
       54 CALL                             R2 1 0
       55 RETURN                           R0 0

PROTO_23:
        0 GETIMPORT                        R2 K2 [task.spawn]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          UPVAL U10
       14 CAPTURE                          UPVAL U11
       15 CAPTURE                          UPVAL U12
       16 CAPTURE                          UPVAL U13
       17 CAPTURE                          UPVAL U14
       18 CAPTURE                          UPVAL U15
       19 CAPTURE                          UPVAL U16
       20 CAPTURE                          UPVAL U17
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R1
       23 CALL                             R2 1 0
       24 RETURN                           R0 0

PROTO_24:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_25:
        0 MOVE                             R4 R2
        1 JUMPIFNOT                        R4 ; [+1]
        2 GETTABLE                         R4 R1 R2
        3 MOVE                             R5 R4
        4 JUMPIFNOT                        R5 ; [+2]
        5 GETTABLEKS                       R5 R4 K0 ["allowedAssetTypeSettings"]
        7 LOADB                            R6 0
        8 GETUPVAL                         R7 0
        9 GETTABLEKS                       R7 R7 K1 ["new"]
       11 NEWCLOSURE                       R8 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          VAL R2
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R5
       18 CAPTURE                          VAL R3
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          UPVAL U6
       22 CAPTURE                          UPVAL U7
       23 CAPTURE                          VAL R1
       24 CAPTURE                          UPVAL U8
       25 CAPTURE                          UPVAL U9
       26 CAPTURE                          UPVAL U10
       27 CAPTURE                          REF R6
       28 CAPTURE                          UPVAL U11
       29 CAPTURE                          UPVAL U12
       30 CALL                             R7 1 1
       31 NEWCLOSURE                       R8 P1
       32 CAPTURE                          REF R6
       33 SETTABLEKS                       R8 R7 K2 ["cancel"]
       35 CLOSEUPVALS                      R6
       36 RETURN                           R7 1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 LENGTH                           R0 R1
        2 JUMPIFNOTEQKN                    R0 K0 [0] ; [+6]
        4 GETIMPORT                        R0 K2 [error]
        6 LOADK                            R1 K3 ["No animation bundle parts resolved for validation"]
        7 LOADN                            R2 0
        8 CALL                             R0 2 0
        9 GETUPVAL                         R0 1
       10 CALL                             R0 0 1
       11 GETUPVAL                         R1 2
       12 GETUPVAL                         R2 0
       13 GETUPVAL                         R3 3
       14 GETUPVAL                         R4 4
       15 MOVE                             R5 R0
       16 CALL                             R1 4 2
       17 GETUPVAL                         R4 0
       18 LENGTH                           R3 R4
       19 LOADN                            R4 1
       20 JUMPIFNOTLT                      R4 R3 ; [+54]
       22 GETUPVAL                         R3 5
       23 GETUPVAL                         R4 0
       24 CALL                             R3 1 1
       25 GETUPVAL                         R5 6
       26 GETTABLEKS                       R5 R5 K4 ["AssetQualityValidationClient"]
       28 GETTABLEKS                       R5 R5 K5 ["fetch"]
       30 MOVE                             R6 R3
       31 GETUPVAL                         R9 0
       32 GETTABLEN                        R8 R9 1
       33 GETTABLEKS                       R8 R8 K6 ["assetType"]
       35 DUPTABLE                         R7 K15 [{["source"] = "Toolbox", ["mode"] = "shadow", ["intendedBundleType"], ["validateSingleAssetsInBundle"] = False, ["backendConfigs"]}]
       36 GETUPVAL                         R10 7
       37 GETTABLEKS                       R9 R10 K16 ["AvatarAnimations"]
       39 SETTABLEKS                       R9 R7 K11 ["intendedBundleType"]
       41 GETUPVAL                         R9 8
       42 MOVE                             R10 R0
       43 MOVE                             R11 R8
       44 CALL                             R9 2 1
       45 SETTABLEKS                       R9 R7 K14 ["backendConfigs"]
       47 FASTPCALL                        pcall 3 ; [+2]
       48 GETIMPORT                        R4 K18 [pcall]
       50 CALL                             R4 3 2
       51 JUMPIFNOT                        R4 ; [+6]
       52 GETUPVAL                         R6 9
       53 MOVE                             R7 R1
       54 MOVE                             R8 R5
       55 GETUPVAL                         R9 4
       56 CALL                             R6 3 0
       57 JUMP                             ; [+17]
       58 DUPTABLE                         R8 K20 [{["assetType"] = , ["error"]}]
       59 DUPTABLE                         R9 K23 [{["type"] = "message", ["message"]}]
       60 FASTCALL1                        TOSTRING R5 ; [+3]
       61 MOVE                             R11 R5
       62 GETIMPORT                        R10 K25 [tostring]
       64 CALL                             R10 1 1
       65 SETTABLEKS                       R10 R9 K22 ["message"]
       67 SETTABLEKS                       R9 R8 K1 ["error"]
       69 FASTCALL2                        TABLE_INSERT R1 R8 ; [+4]
       71 MOVE                             R7 R1
       72 GETIMPORT                        R6 K28 [table.insert]
       74 CALL                             R6 2 0
       75 DUPTABLE                         R3 K31 [{"errors", "pieces"}]
       76 SETTABLEKS                       R1 R3 K29 ["errors"]
       78 SETTABLEKS                       R2 R3 K30 ["pieces"]
       80 RETURN                           R3 1

PROTO_27:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 CAPTURE                          UPVAL U8
       10 CAPTURE                          UPVAL U9
       11 FASTPCALL                        pcall 1 ; [+2]
       12 GETIMPORT                        R0 K1 [pcall]
       14 CALL                             R0 1 2
       15 GETUPVAL                         R2 10
       16 JUMPIFNOT                        R2 ; [+1]
       17 RETURN                           R0 0
       18 JUMPIFNOT                        R0 ; [+4]
       19 GETUPVAL                         R2 11
       20 MOVE                             R3 R1
       21 CALL                             R2 1 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R2 12
       24 MOVE                             R3 R1
       25 CALL                             R2 1 0
       26 RETURN                           R0 0

PROTO_28:
        0 GETIMPORT                        R2 K2 [task.spawn]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          UPVAL U10
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R1
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_29:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+9]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["validateBundle"]
        6 MOVE                             R4 R0
        7 MOVE                             R5 R1
        8 LOADK                            R6 K1 ["AvatarAnimations"]
        9 MOVE                             R7 R2
       10 CALL                             R3 4 -1
       11 RETURN                           R3 -1
       12 GETTABLEKS                       R3 R1 K1 ["AvatarAnimations"]
       14 MOVE                             R4 R3
       15 JUMPIFNOT                        R4 ; [+2]
       16 GETTABLEKS                       R4 R3 K2 ["allowedAssetTypeSettings"]
       18 GETUPVAL                         R5 2
       19 GETTABLEKS                       R5 R5 K3 ["createAvatarAnimationsPartFolders"]
       21 MOVE                             R6 R0
       22 MOVE                             R7 R1
       23 GETUPVAL                         R8 3
       24 GETTABLEKS                       R8 R8 K4 ["UGCBundleTypes"]
       26 GETTABLEKS                       R8 R8 K1 ["AvatarAnimations"]
       28 CALL                             R5 3 1
       29 NEWTABLE                         R6 0 0
       31 JUMPIFNOT                        R5 ; [+26]
       32 GETUPVAL                         R7 4
       33 LOADNIL                          R8
       34 LOADNIL                          R9
       35 FORGPREP                         R7
       36 GETTABLE                         R12 R5 R11
       37 JUMPIF                           R12 ; [+2]
       38 NEWTABLE                         R12 0 0
       40 LOADNIL                          R13
       41 LOADNIL                          R14
       42 FORGPREP                         R12
       43 DUPTABLE                         R19 K7 [{"instance", "assetType"}]
       44 SETTABLEKS                       R16 R19 K5 ["instance"]
       46 SETTABLEKS                       R11 R19 K6 ["assetType"]
       48 FASTCALL2                        TABLE_INSERT R6 R19 ; [+4]
       50 MOVE                             R18 R6
       51 GETIMPORT                        R17 K10 [table.insert]
       53 CALL                             R17 2 0
       54 FORGLOOP                         R12 2 ; [-12]
       56 FORGLOOP                         R7 2 ; [-21]
       58 LOADB                            R7 0
       59 GETUPVAL                         R8 5
       60 GETTABLEKS                       R8 R8 K11 ["new"]
       62 NEWCLOSURE                       R9 P0
       63 CAPTURE                          VAL R6
       64 CAPTURE                          UPVAL U6
       65 CAPTURE                          UPVAL U7
       66 CAPTURE                          VAL R4
       67 CAPTURE                          VAL R2
       68 CAPTURE                          UPVAL U8
       69 CAPTURE                          UPVAL U1
       70 CAPTURE                          UPVAL U9
       71 CAPTURE                          UPVAL U10
       72 CAPTURE                          UPVAL U11
       73 CAPTURE                          REF R7
       74 CALL                             R8 1 1
       75 NEWCLOSURE                       R9 P1
       76 CAPTURE                          REF R7
       77 SETTABLEKS                       R9 R8 K12 ["cancel"]
       79 CLOSEUPVALS                      R7
       80 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETTABLEKS                       R2 R2 K8 ["Util"]
       16 GETTABLEKS                       R2 R2 K9 ["Promise"]
       18 GETIMPORT                        R3 K6 [require]
       20 GETTABLEKS                       R4 R1 K10 ["UGCValidation"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R0 K11 ["Src"]
       25 GETTABLEKS                       R4 R4 K8 ["Util"]
       27 GETIMPORT                        R5 K6 [require]
       29 GETTABLEKS                       R6 R4 K12 ["Services"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K6 [require]
       34 GETTABLEKS                       R7 R4 K13 ["AnimationConfigUtil"]
       36 CALL                             R6 1 1
       37 GETIMPORT                        R7 K6 [require]
       39 GETTABLEKS                       R8 R4 K14 ["AssetConfigConstants"]
       41 CALL                             R7 1 1
       42 GETIMPORT                        R8 K6 [require]
       44 GETTABLEKS                       R9 R4 K15 ["localizeValidationFailures"]
       46 CALL                             R8 1 1
       47 GETIMPORT                        R9 K6 [require]
       49 GETTABLEKS                       R10 R0 K11 ["Src"]
       51 GETTABLEKS                       R10 R10 K16 ["Networking"]
       53 GETTABLEKS                       R10 R10 K17 ["Requests"]
       55 GETTABLEKS                       R10 R10 K18 ["GetAllowedGroupsForUpload"]
       57 CALL                             R9 1 1
       58 GETIMPORT                        R10 K6 [require]
       60 GETTABLEKS                       R11 R0 K11 ["Src"]
       62 GETTABLEKS                       R11 R11 K16 ["Networking"]
       64 GETTABLEKS                       R11 R11 K17 ["Requests"]
       66 GETTABLEKS                       R11 R11 K19 ["GetIsUserInTrustedCreatorProgram"]
       68 CALL                             R10 1 1
       69 GETIMPORT                        R11 K6 [require]
       71 GETTABLEKS                       R12 R0 K11 ["Src"]
       73 GETTABLEKS                       R12 R12 K16 ["Networking"]
       75 GETTABLEKS                       R12 R12 K17 ["Requests"]
       77 GETTABLEKS                       R12 R12 K20 ["GetIsEmissiveAllowed"]
       79 CALL                             R11 1 1
       80 GETIMPORT                        R12 K6 [require]
       82 GETTABLEKS                       R13 R0 K11 ["Src"]
       84 GETTABLEKS                       R13 R13 K21 ["Flags"]
       86 GETTABLEKS                       R13 R13 K22 ["getFFlagUGCValidateEmissiveMapAllowed"]
       88 CALL                             R12 1 1
       89 GETIMPORT                        R13 K6 [require]
       91 GETTABLEKS                       R14 R0 K11 ["Src"]
       93 GETTABLEKS                       R14 R14 K21 ["Flags"]
       95 GETTABLEKS                       R14 R14 K23 ["getFFlagUGCValidateEmotesBoneUserVerification"]
       97 CALL                             R13 1 1
       98 GETIMPORT                        R14 K6 [require]
      100 GETTABLEKS                       R15 R0 K11 ["Src"]
      102 GETTABLEKS                       R15 R15 K21 ["Flags"]
      104 GETTABLEKS                       R15 R15 K24 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
      106 CALL                             R14 1 1
      107 GETIMPORT                        R15 K6 [require]
      109 GETTABLEKS                       R16 R0 K11 ["Src"]
      111 GETTABLEKS                       R16 R16 K21 ["Flags"]
      113 GETTABLEKS                       R16 R16 K25 ["getFFlagToolboxBundleValidationThumbnails"]
      115 CALL                             R15 1 1
      116 MOVE                             R16 R12
      117 CALL                             R16 0 1
      118 MOVE                             R17 R13
      119 CALL                             R17 0 1
      120 MOVE                             R18 R15
      121 CALL                             R18 0 1
      122 GETTABLEKS                       R19 R5 K26 ["GetService"]
      124 LOADK                            R20 K27 ["StudioService"]
      125 CALL                             R19 1 1
      126 DUPTABLE                         R20 K34 [{["minimumQuantity"] = 0, ["maximumQuantity"] = 1, ["isEligibleForUpload"] = True}]
      127 GETTABLEKS                       R21 R7 K35 ["VAAS_SORTED_ASSET_TYPES"]
      129 GETTABLEKS                       R22 R7 K36 ["ANIMATION_ASSET_TYPES_IN_DISPLAY_ORDER"]
      131 DUPTABLE                         R23 K40 [{"Body", "Shoes", "AvatarAnimations"}]
      132 GETIMPORT                        R24 K44 [Enum.BundleType.BodyParts]
      134 SETTABLEKS                       R24 R23 K37 ["Body"]
      136 GETIMPORT                        R24 K45 [Enum.BundleType.Shoes]
      138 SETTABLEKS                       R24 R23 K38 ["Shoes"]
      140 GETIMPORT                        R24 K47 [Enum.BundleType.Animations]
      142 SETTABLEKS                       R24 R23 K39 ["AvatarAnimations"]
      144 NEWTABLE                         R24 8 0
      146 GETTABLEKS                       R25 R3 K48 ["AssetQualityValidationClient"]
      148 SETTABLEKS                       R25 R24 K48 ["AssetQualityValidationClient"]
      150 GETTABLEKS                       R25 R3 K49 ["combineResultsIntoLegacy"]
      152 SETTABLEKS                       R25 R24 K49 ["combineResultsIntoLegacy"]
      154 GETTABLEKS                       R25 R5 K26 ["GetService"]
      156 LOADK                            R26 K50 ["AssetQualityService"]
      157 CALL                             R25 1 1
      158 SETTABLEKS                       R25 R24 K50 ["AssetQualityService"]
      160 DUPCLOSURE                       R25 K51 [PROTO_0]
      161 CAPTURE                          VAL R19
      162 CAPTURE                          VAL R9
      163 DUPCLOSURE                       R26 K52 [PROTO_1]
      164 CAPTURE                          VAL R25
      165 CAPTURE                          VAL R17
      166 CAPTURE                          VAL R10
      167 DUPCLOSURE                       R27 K53 [PROTO_2]
      168 CAPTURE                          VAL R16
      169 CAPTURE                          VAL R11
      170 DUPCLOSURE                       R28 K54 [PROTO_3]
      171 CAPTURE                          VAL R23
      172 CAPTURE                          VAL R27
      173 DUPCLOSURE                       R29 K55 [PROTO_4]
      174 CAPTURE                          VAL R14
      175 CAPTURE                          VAL R8
      176 CAPTURE                          VAL R24
      177 DUPCLOSURE                       R30 K56 [PROTO_5]
      178 CAPTURE                          VAL R14
      179 CAPTURE                          VAL R8
      180 CAPTURE                          VAL R24
      181 DUPCLOSURE                       R31 K57 [PROTO_6]
      182 CAPTURE                          VAL R24
      183 LOADNIL                          R32
      184 JUMPIFNOT                        R18 ; [+23]
      185 GETIMPORT                        R33 K6 [require]
      187 GETTABLEKS                       R34 R4 K58 ["AssetConfigUtil"]
      189 CALL                             R33 1 1
      190 GETIMPORT                        R34 K6 [require]
      192 GETTABLEKS                       R35 R4 K59 ["fixUpPreValidation"]
      194 CALL                             R34 1 1
      195 DUPCLOSURE                       R35 K60 [PROTO_7]
      196 CAPTURE                          VAL R34
      197 CAPTURE                          VAL R7
      198 CAPTURE                          VAL R33
      199 DUPCLOSURE                       R36 K61 [PROTO_8]
      200 CAPTURE                          VAL R7
      201 CAPTURE                          VAL R34
      202 DUPCLOSURE                       R37 K62 [PROTO_9]
      203 CAPTURE                          VAL R36
      204 CAPTURE                          VAL R35
      205 DUPCLOSURE                       R32 K63 [PROTO_10]
      206 CAPTURE                          VAL R36
      207 CAPTURE                          VAL R35
      208 DUPCLOSURE                       R33 K64 [PROTO_11]
      209 CAPTURE                          VAL R20
      210 DUPCLOSURE                       R34 K65 [PROTO_12]
      211 CAPTURE                          VAL R31
      212 CAPTURE                          VAL R30
      213 CAPTURE                          VAL R20
      214 DUPCLOSURE                       R35 K66 [PROTO_14]
      215 CAPTURE                          VAL R30
      216 CAPTURE                          VAL R20
      217 CAPTURE                          VAL R21
      218 DUPCLOSURE                       R36 K67 [PROTO_15]
      219 DUPCLOSURE                       R37 K68 [PROTO_17]
      220 CAPTURE                          VAL R24
      221 DUPCLOSURE                       R38 K69 [PROTO_19]
      222 CAPTURE                          VAL R37
      223 CAPTURE                          VAL R27
      224 CAPTURE                          VAL R20
      225 CAPTURE                          VAL R24
      226 CAPTURE                          VAL R30
      227 DUPCLOSURE                       R39 K70 [PROTO_20]
      228 CAPTURE                          VAL R14
      229 CAPTURE                          VAL R31
      230 CAPTURE                          VAL R8
      231 CAPTURE                          VAL R24
      232 CAPTURE                          VAL R37
      233 CAPTURE                          VAL R26
      234 CAPTURE                          VAL R27
      235 SETTABLEKS                       R39 R24 K71 ["validateSingleAsset"]
      237 NEWCLOSURE                       R39 P18
      238 CAPTURE                          VAL R2
      239 CAPTURE                          VAL R14
      240 CAPTURE                          VAL R7
      241 CAPTURE                          VAL R34
      242 CAPTURE                          VAL R26
      243 CAPTURE                          VAL R36
      244 CAPTURE                          VAL R38
      245 CAPTURE                          VAL R24
      246 CAPTURE                          VAL R23
      247 CAPTURE                          VAL R27
      248 CAPTURE                          VAL R35
      249 CAPTURE                          VAL R18
      250 CAPTURE                          REF R32
      251 SETTABLEKS                       R39 R24 K72 ["validateBundle"]
      253 DUPCLOSURE                       R39 K73 [PROTO_30]
      254 CAPTURE                          VAL R14
      255 CAPTURE                          VAL R24
      256 CAPTURE                          VAL R6
      257 CAPTURE                          VAL R7
      258 CAPTURE                          VAL R22
      259 CAPTURE                          VAL R2
      260 CAPTURE                          VAL R26
      261 CAPTURE                          VAL R38
      262 CAPTURE                          VAL R37
      263 CAPTURE                          VAL R23
      264 CAPTURE                          VAL R27
      265 CAPTURE                          VAL R30
      266 SETTABLEKS                       R39 R24 K74 ["validateAnimationBundle"]
      268 CLOSEUPVALS                      R32
      269 RETURN                           R24 1
