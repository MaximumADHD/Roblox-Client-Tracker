PROTO_0:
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

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AssetQualityService"]
        3 NEWTABLE                         R3 0 1
        5 MOVE                             R4 R0
        6 SETLIST                          R3 R4 1 [1]
        8 NEWTABLE                         R4 0 0
       10 GETIMPORT                        R5 K4 [Enum.BundleType.BodyParts]
       12 GETTABLEKS                       R5 R5 K5 ["Value"]
       14 LOADK                            R6 K6 ["AutoSetup"]
       15 NAMECALL                         R1 R1 K7 ["ValidateForUploadAsync"]
       17 CALL                             R1 5 1
       18 GETTABLEKS                       R2 R1 K8 ["error"]
       20 JUMPIFEQKNIL                     R2 ; [+19]
       22 GETIMPORT                        R2 K9 [error]
       24 GETTABLEKS                       R4 R1 K10 ["taskId"]
       26 JUMPIFNOT                        R4 ; [+9]
       27 LOADK                            R3 K11 ["%* (taskId: %*)"]
       28 GETTABLEKS                       R5 R1 K8 ["error"]
       30 GETTABLEKS                       R6 R1 K10 ["taskId"]
       32 NAMECALL                         R3 R3 K12 ["format"]
       34 CALL                             R3 3 1
       35 JUMP                             ; [+2]
       36 GETTABLEKS                       R3 R1 K8 ["error"]
       38 LOADN                            R4 0
       39 CALL                             R2 2 0
       40 NEWTABLE                         R2 0 0
       42 GETTABLEKS                       R3 R1 K13 ["assetResults"]
       44 LOADNIL                          R4
       45 LOADNIL                          R5
       46 FORGPREP                         R3
       47 DUPTABLE                         R10 K16 [{"validationData", "assetType"}]
       48 GETTABLEKS                       R11 R7 K14 ["validationData"]
       50 SETTABLEKS                       R11 R10 K14 ["validationData"]
       52 GETTABLEKS                       R12 R7 K17 ["assetTypeId"]
       54 JUMPIFNOT                        R12 ; [+8]
       55 GETIMPORT                        R11 K19 [Enum.AssetType]
       57 GETTABLEKS                       R13 R7 K17 ["assetTypeId"]
       59 NAMECALL                         R11 R11 K20 ["FromValue"]
       61 CALL                             R11 2 1
       62 JUMP                             ; [+1]
       63 LOADNIL                          R11
       64 SETTABLEKS                       R11 R10 K15 ["assetType"]
       66 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       68 MOVE                             R9 R2
       69 GETIMPORT                        R8 K23 [table.insert]
       71 CALL                             R8 2 0
       72 FORGLOOP                         R3 2 ; [-26]
       74 RETURN                           R2 1

PROTO_2:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R10 R7 K0 ["validationData"]
        8 GETUPVAL                         R11 0
        9 CALL                             R11 0 1
       10 JUMPIFNOT                        R11 ; [+8]
       11 GETTABLEKS                       R8 R10 K1 ["pass"]
       13 GETUPVAL                         R11 1
       14 MOVE                             R12 R10
       15 MOVE                             R13 R1
       16 CALL                             R11 2 1
       17 MOVE                             R9 R11
       18 JUMP                             ; [+10]
       19 GETUPVAL                         R11 2
       20 GETTABLEKS                       R11 R11 K2 ["combineResultsIntoLegacy"]
       22 LOADB                            R12 1
       23 LOADNIL                          R13
       24 MOVE                             R14 R10
       25 MOVE                             R15 R1
       26 CALL                             R11 4 2
       27 MOVE                             R8 R11
       28 MOVE                             R9 R12
       29 JUMPIF                           R8 ; [+23]
       30 JUMPIFNOT                        R9 ; [+22]
       31 MOVE                             R10 R9
       32 LOADNIL                          R11
       33 LOADNIL                          R12
       34 FORGPREP                         R10
       35 DUPTABLE                         R17 K5 [{"assetType", "error"}]
       36 GETTABLEKS                       R18 R7 K3 ["assetType"]
       38 SETTABLEKS                       R18 R17 K3 ["assetType"]
       40 DUPTABLE                         R18 K8 [{["type"] = "message", ["message"]}]
       41 SETTABLEKS                       R14 R18 K7 ["message"]
       43 SETTABLEKS                       R18 R17 K4 ["error"]
       45 FASTCALL2                        TABLE_INSERT R2 R17 ; [+4]
       47 MOVE                             R16 R2
       48 GETIMPORT                        R15 K11 [table.insert]
       50 CALL                             R15 2 0
       51 FORGLOOP                         R10 2 ; [-17]
       53 FORGLOOP                         R3 2 ; [-48]
       55 DUPTABLE                         R3 K14 [{"errors", "pieces"}]
       56 SETTABLEKS                       R2 R3 K12 ["errors"]
       58 NEWTABLE                         R4 0 0
       60 SETTABLEKS                       R4 R3 K13 ["pieces"]
       62 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+7]
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R1 2
        5 GETUPVAL                         R2 3
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 4
        8 CALL                             R0 2 1
        9 RETURN                           R0 1
       10 GETUPVAL                         R0 5
       11 GETTABLEKS                       R0 R0 K0 ["AssetQualityValidationClient"]
       13 GETTABLEKS                       R0 R0 K1 ["createBodyInputs"]
       15 GETUPVAL                         R1 3
       16 GETUPVAL                         R2 6
       17 LOADK                            R3 K2 ["Body"]
       18 CALL                             R0 3 1
       19 LENGTH                           R1 R0
       20 JUMPIFNOTEQKN                    R1 K3 [0] ; [+20]
       22 NEWTABLE                         R1 0 1
       24 DUPTABLE                         R2 K5 [{"error"}]
       25 DUPTABLE                         R3 K8 [{["type"] = "message", ["message"]}]
       26 GETUPVAL                         R4 7
       27 SETTABLEKS                       R4 R3 K7 ["message"]
       29 SETTABLEKS                       R3 R2 K4 ["error"]
       31 SETLIST                          R1 R2 1 [1]
       33 DUPTABLE                         R2 K11 [{"errors", "pieces"}]
       34 SETTABLEKS                       R1 R2 K9 ["errors"]
       36 NEWTABLE                         R3 0 0
       38 SETTABLEKS                       R3 R2 K10 ["pieces"]
       40 RETURN                           R2 1
       41 GETUPVAL                         R1 5
       42 GETTABLEKS                       R1 R1 K0 ["AssetQualityValidationClient"]
       44 GETTABLEKS                       R1 R1 K12 ["fetch"]
       46 MOVE                             R2 R0
       47 DUPTABLE                         R3 K21 [{["source"] = "AutoSetup", ["mode"] = "shadow", ["intendedBundleType"], ["validateSingleAssetsInBundle"] = True, ["backendConfigs"]}]
       48 GETIMPORT                        R4 K25 [Enum.BundleType.BodyParts]
       50 SETTABLEKS                       R4 R3 K17 ["intendedBundleType"]
       52 DUPTABLE                         R4 K27 [{"restrictedUserIds"}]
       53 NEWTABLE                         R5 0 0
       55 SETTABLEKS                       R5 R4 K26 ["restrictedUserIds"]
       57 SETTABLEKS                       R4 R3 K20 ["backendConfigs"]
       59 CALL                             R1 2 1
       60 GETUPVAL                         R2 1
       61 MOVE                             R3 R1
       62 GETUPVAL                         R4 4
       63 CALL                             R2 2 1
       64 RETURN                           R2 1

PROTO_4:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R0 K1 [pcall]
       12 CALL                             R0 1 2
       13 JUMPIFNOT                        R0 ; [+4]
       14 GETUPVAL                         R2 8
       15 MOVE                             R3 R1
       16 CALL                             R2 1 0
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 9
       19 MOVE                             R3 R1
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_5:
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
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R1
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["new"]
        3 NEWCLOSURE                       R5 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          VAL R0
        8 CAPTURE                          VAL R2
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          VAL R1
       11 CAPTURE                          VAL R3
       12 CALL                             R4 1 -1
       13 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Promise"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["UGCValidation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Flags"]
       27 GETTABLEKS                       R4 R4 K11 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Util"]
       36 GETTABLEKS                       R5 R5 K13 ["localizeValidationFailures"]
       38 CALL                             R4 1 1
       39 NEWTABLE                         R5 4 0
       41 GETTABLEKS                       R6 R2 K14 ["AssetQualityValidationClient"]
       43 SETTABLEKS                       R6 R5 K14 ["AssetQualityValidationClient"]
       45 GETTABLEKS                       R6 R2 K15 ["combineResultsIntoLegacy"]
       47 SETTABLEKS                       R6 R5 K15 ["combineResultsIntoLegacy"]
       49 GETIMPORT                        R6 K17 [game]
       51 LOADK                            R8 K18 ["AssetQualityService"]
       52 NAMECALL                         R6 R6 K19 ["GetService"]
       54 CALL                             R6 2 1
       55 SETTABLEKS                       R6 R5 K18 ["AssetQualityService"]
       57 DUPCLOSURE                       R6 K20 [PROTO_0]
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R4
       60 CAPTURE                          VAL R5
       61 DUPCLOSURE                       R7 K21 [PROTO_1]
       62 CAPTURE                          VAL R5
       63 DUPCLOSURE                       R8 K22 [PROTO_2]
       64 CAPTURE                          VAL R3
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R5
       67 DUPCLOSURE                       R9 K23 [PROTO_6]
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R7
       72 CAPTURE                          VAL R5
       73 SETTABLEKS                       R9 R5 K24 ["validateBundle"]
       75 RETURN                           R5 1
