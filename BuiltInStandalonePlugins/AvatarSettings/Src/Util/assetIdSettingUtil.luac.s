PROTO_0:
        0 DUPTABLE                         R2 K2 [{"plugin", "assetIdSettingInvokeKeys"}]
        1 SETTABLEKS                       R0 R2 K0 ["plugin"]
        3 SETTABLEKS                       R1 R2 K1 ["assetIdSettingInvokeKeys"]
        5 RETURN                           R2 1

PROTO_1:
        0 JUMPIF                           R2 ; [+2]
        1 LOADNIL                          R3
        2 JUMP                             ; [+10]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K0 ["createInvokeArgs"]
        6 GETTABLEKS                       R4 R2 K1 ["plugin"]
        8 GETTABLEKS                       R5 R2 K2 ["assetIdSettingInvokeKeys"]
       10 GETTABLEKS                       R5 R5 K3 ["enabled"]
       12 CALL                             R3 2 1
       13 JUMPIF                           R2 ; [+2]
       14 LOADNIL                          R4
       15 JUMP                             ; [+10]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K0 ["createInvokeArgs"]
       19 GETTABLEKS                       R5 R2 K1 ["plugin"]
       21 GETTABLEKS                       R6 R2 K2 ["assetIdSettingInvokeKeys"]
       23 GETTABLEKS                       R6 R6 K4 ["assetId"]
       25 CALL                             R4 2 1
       26 DUPTABLE                         R5 K5 [{"enabled", "assetId"}]
       27 GETUPVAL                         R6 1
       28 MOVE                             R7 R0
       29 MOVE                             R8 R3
       30 CALL                             R6 2 1
       31 SETTABLEKS                       R6 R5 K3 ["enabled"]
       33 GETUPVAL                         R6 1
       34 MOVE                             R7 R1
       35 MOVE                             R8 R4
       36 CALL                             R6 2 1
       37 SETTABLEKS                       R6 R5 K4 ["assetId"]
       39 RETURN                           R5 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["assetIdSetting"]
        6 GETTABLEKS                       R7 R7 K1 ["enabled"]
        8 GETTABLEKS                       R7 R7 K2 ["set"]
       10 MOVE                             R8 R0
       11 CALL                             R7 1 0
       12 FORGLOOP                         R2 2 ; [-9]
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K1 ["enabled"]
       17 GETTABLEKS                       R2 R2 K2 ["set"]
       19 MOVE                             R3 R0
       20 MOVE                             R4 R1
       21 CALL                             R2 2 0
       22 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["assetId"]
        3 GETTABLEKS                       R3 R3 K1 ["value"]
        5 JUMPIFEQ                         R3 R0 ; [+9]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K0 ["assetId"]
       10 GETTABLEKS                       R3 R3 K2 ["set"]
       12 MOVE                             R4 R0
       13 MOVE                             R5 R1
       14 CALL                             R3 2 0
       15 GETUPVAL                         R3 1
       16 LOADNIL                          R4
       17 LOADNIL                          R5
       18 FORGPREP                         R3
       19 GETUPVAL                         R8 2
       20 GETTABLEKS                       R8 R8 K3 ["INVALID_ASSETID"]
       22 JUMPIFEQ                         R0 R8 ; [+16]
       24 GETTABLEKS                       R8 R7 K4 ["assetType"]
       26 GETTABLEKS                       R8 R8 K5 ["Value"]
       28 JUMPIFNOTEQ                      R8 R2 ; [+10]
       30 GETTABLEKS                       R8 R7 K6 ["assetIdSetting"]
       32 GETTABLEKS                       R8 R8 K0 ["assetId"]
       34 GETTABLEKS                       R8 R8 K2 ["set"]
       36 MOVE                             R9 R0
       37 CALL                             R8 1 0
       38 JUMP                             ; [+10]
       39 GETTABLEKS                       R8 R7 K6 ["assetIdSetting"]
       41 GETTABLEKS                       R8 R8 K0 ["assetId"]
       43 GETTABLEKS                       R8 R8 K2 ["set"]
       45 GETUPVAL                         R9 2
       46 GETTABLEKS                       R9 R9 K3 ["INVALID_ASSETID"]
       48 CALL                             R8 1 0
       49 FORGLOOP                         R3 2 ; [-31]
       51 RETURN                           R0 0

PROTO_4:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R1
        2 CAPTURE                          VAL R0
        3 NEWCLOSURE                       R3 P1
        4 CAPTURE                          VAL R0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U0
        7 RETURN                           R2 2

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["current"]
        2 FASTCALL2K                       ASSERT R2 K1 ; [+4]
        4 LOADK                            R3 K1 ["Expected the clothing category to have rendered"]
        5 GETIMPORT                        R1 K3 [assert]
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K4 ["INVALID_ASSETID"]
       11 LOADB                            R3 0
       12 GETTABLEKS                       R4 R1 K5 ["childSettings"]
       14 LOADNIL                          R5
       15 LOADNIL                          R6
       16 FORGPREP                         R4
       17 MOVE                             R9 R3
       18 JUMPIF                           R9 ; [+6]
       19 GETTABLEKS                       R9 R8 K6 ["assetIdSetting"]
       21 GETTABLEKS                       R9 R9 K7 ["enabled"]
       23 GETTABLEKS                       R9 R9 K8 ["value"]
       25 MOVE                             R3 R9
       26 GETTABLEKS                       R9 R8 K6 ["assetIdSetting"]
       28 GETTABLEKS                       R9 R9 K9 ["assetId"]
       30 GETTABLEKS                       R9 R9 K8 ["value"]
       32 GETUPVAL                         R10 0
       33 GETTABLEKS                       R10 R10 K4 ["INVALID_ASSETID"]
       35 JUMPIFEQ                         R9 R10 ; [+7]
       37 GETTABLEKS                       R9 R8 K6 ["assetIdSetting"]
       39 GETTABLEKS                       R9 R9 K9 ["assetId"]
       41 GETTABLEKS                       R2 R9 K8 ["value"]
       43 FORGLOOP                         R4 2 ; [-27]
       45 GETTABLEKS                       R4 R1 K10 ["rawCategorySetting"]
       47 GETTABLEKS                       R4 R4 K9 ["assetId"]
       49 GETTABLEKS                       R4 R4 K11 ["set"]
       51 MOVE                             R5 R2
       52 LOADB                            R6 1
       53 CALL                             R4 2 0
       54 GETTABLEKS                       R4 R1 K10 ["rawCategorySetting"]
       56 GETTABLEKS                       R4 R4 K7 ["enabled"]
       58 GETTABLEKS                       R4 R4 K11 ["set"]
       60 MOVE                             R5 R3
       61 LOADB                            R6 1
       62 CALL                             R4 2 0
       63 GETTABLEKS                       R4 R1 K12 ["categorySetting"]
       65 GETTABLEKS                       R4 R4 K9 ["assetId"]
       67 SETTABLEKS                       R2 R4 K8 ["value"]
       69 GETTABLEKS                       R4 R1 K12 ["categorySetting"]
       71 GETTABLEKS                       R4 R4 K7 ["enabled"]
       73 SETTABLEKS                       R3 R4 K8 ["value"]
       75 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 FASTCALL2K                       ASSERT R1 K1 ; [+4]
        5 LOADK                            R2 K1 ["Expected the clothing category to have rendered"]
        6 GETIMPORT                        R0 K3 [assert]
        8 CALL                             R0 2 1
        9 GETTABLEKS                       R2 R0 K4 ["childSettings"]
       11 GETUPVAL                         R3 1
       12 GETTABLE                         R1 R2 R3
       13 GETTABLEKS                       R1 R1 K5 ["assetIdSetting"]
       15 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["current"]
        3 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        5 LOADK                            R4 K1 ["Expected the clothing category to have rendered"]
        6 GETIMPORT                        R2 K3 [assert]
        8 CALL                             R2 2 1
        9 GETTABLEKS                       R3 R2 K4 ["childSettings"]
       11 GETUPVAL                         R4 1
       12 GETTABLE                         R1 R3 R4
       13 GETTABLEKS                       R1 R1 K5 ["assetIdSetting"]
       15 GETTABLEKS                       R1 R1 K6 ["assetId"]
       17 GETTABLEKS                       R1 R1 K7 ["set"]
       19 MOVE                             R2 R0
       20 LOADB                            R3 1
       21 CALL                             R1 2 0
       22 GETUPVAL                         R1 2
       23 GETUPVAL                         R2 0
       24 CALL                             R1 1 0
       25 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["current"]
        3 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        5 LOADK                            R4 K1 ["Expected the clothing category to have rendered"]
        6 GETIMPORT                        R2 K3 [assert]
        8 CALL                             R2 2 1
        9 GETTABLEKS                       R3 R2 K4 ["childSettings"]
       11 GETUPVAL                         R4 1
       12 GETTABLE                         R1 R3 R4
       13 GETTABLEKS                       R1 R1 K5 ["assetIdSetting"]
       15 GETTABLEKS                       R1 R1 K6 ["enabled"]
       17 GETTABLEKS                       R1 R1 K7 ["set"]
       19 MOVE                             R2 R0
       20 LOADB                            R3 1
       21 CALL                             R1 2 0
       22 GETUPVAL                         R1 2
       23 GETUPVAL                         R2 0
       24 CALL                             R1 1 0
       25 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["current"]
        3 FASTCALL2K                       ASSERT R4 K1 ; [+4]
        5 LOADK                            R5 K1 ["Expected the clothing category to have rendered"]
        6 GETIMPORT                        R3 K3 [assert]
        8 CALL                             R3 2 1
        9 GETTABLEKS                       R4 R3 K4 ["childSettings"]
       11 GETUPVAL                         R5 1
       12 GETTABLE                         R2 R4 R5
       13 GETTABLEKS                       R2 R2 K5 ["assetIdSetting"]
       15 GETTABLEKS                       R3 R2 K6 ["enabled"]
       17 GETTABLEKS                       R3 R3 K7 ["set"]
       19 MOVE                             R4 R1
       20 CALL                             R3 1 0
       21 GETTABLEKS                       R3 R2 K8 ["assetId"]
       23 GETTABLEKS                       R3 R3 K7 ["set"]
       25 MOVE                             R4 R0
       26 CALL                             R3 1 0
       27 GETUPVAL                         R3 2
       28 GETUPVAL                         R4 0
       29 CALL                             R3 1 0
       30 RETURN                           R0 0

PROTO_10:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 DUPTABLE                         R3 K3 [{"setAssetId", "setEnabled", "writeOwnValues"}]
        4 NEWCLOSURE                       R4 P1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 CAPTURE                          UPVAL U0
        8 SETTABLEKS                       R4 R3 K0 ["setAssetId"]
       10 NEWCLOSURE                       R4 P2
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U0
       14 SETTABLEKS                       R4 R3 K1 ["setEnabled"]
       16 NEWCLOSURE                       R4 P3
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R1
       19 CAPTURE                          UPVAL U0
       20 SETTABLEKS                       R4 R3 K2 ["writeOwnValues"]
       22 RETURN                           R3 1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["assetId"]
        3 GETTABLEKS                       R2 R2 K1 ["set"]
        5 MOVE                             R3 R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K0 ["assetId"]
       11 GETTABLEKS                       R2 R2 K1 ["set"]
       13 MOVE                             R3 R0
       14 MOVE                             R4 R1
       15 GETUPVAL                         R5 2
       16 CALL                             R2 3 0
       17 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["assetId"]
        3 GETTABLEKS                       R3 R3 K1 ["set"]
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 CALL                             R3 2 0
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K0 ["assetId"]
       11 GETTABLEKS                       R3 R3 K1 ["set"]
       13 MOVE                             R4 R0
       14 MOVE                             R5 R1
       15 GETUPVAL                         R6 2
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

PROTO_13:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["setEnabled"]
        4 MOVE                             R3 R0
        5 CALL                             R2 1 0
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 1
        8 MOVE                             R3 R0
        9 MOVE                             R4 R1
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_14:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["setAssetId"]
        4 MOVE                             R3 R0
        5 CALL                             R2 1 0
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K1 ["assetId"]
       10 GETTABLEKS                       R2 R2 K2 ["set"]
       12 MOVE                             R3 R0
       13 MOVE                             R4 R1
       14 CALL                             R2 2 0
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R2 R2 K1 ["assetId"]
       18 GETTABLEKS                       R2 R2 K2 ["set"]
       20 MOVE                             R3 R0
       21 MOVE                             R4 R1
       22 GETUPVAL                         R5 3
       23 CALL                             R2 3 0
       24 RETURN                           R0 0

PROTO_15:
        0 NEWCLOSURE                       R5 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R2
        4 DUPTABLE                         R6 K2 [{"enabled", "assetId"}]
        5 DUPTABLE                         R7 K5 [{"value", "set"}]
        6 GETTABLEKS                       R8 R0 K0 ["enabled"]
        8 GETTABLEKS                       R8 R8 K3 ["value"]
       10 SETTABLEKS                       R8 R7 K3 ["value"]
       12 SETTABLEKS                       R3 R7 K4 ["set"]
       14 SETTABLEKS                       R7 R6 K0 ["enabled"]
       16 DUPTABLE                         R7 K5 [{"value", "set"}]
       17 GETTABLEKS                       R8 R0 K1 ["assetId"]
       19 GETTABLEKS                       R8 R8 K3 ["value"]
       21 SETTABLEKS                       R8 R7 K3 ["value"]
       23 NEWCLOSURE                       R8 P1
       24 CAPTURE                          VAL R0
       25 CAPTURE                          VAL R1
       26 CAPTURE                          VAL R2
       27 SETTABLEKS                       R8 R7 K4 ["set"]
       29 SETTABLEKS                       R7 R6 K1 ["assetId"]
       31 JUMPIFNOT                        R4 ; [+20]
       32 GETTABLEKS                       R7 R6 K0 ["enabled"]
       34 NEWCLOSURE                       R8 P2
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R3
       37 SETTABLEKS                       R8 R7 K4 ["set"]
       39 GETTABLEKS                       R7 R6 K1 ["assetId"]
       41 NEWCLOSURE                       R8 P3
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R0
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R2
       46 SETTABLEKS                       R8 R7 K4 ["set"]
       48 GETTABLEKS                       R7 R4 K6 ["writeOwnValues"]
       50 SETTABLEKS                       R7 R6 K6 ["writeOwnValues"]
       52 GETUPVAL                         R7 0
       53 CALL                             R7 0 1
       54 JUMPIFNOT                        R7 ; [+6]
       55 GETUPVAL                         R7 1
       56 GETTABLEKS                       R7 R7 K7 ["addSnapshotSetter"]
       58 MOVE                             R8 R6
       59 MOVE                             R9 R0
       60 CALL                             R7 2 0
       61 RETURN                           R6 1

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["assetId"]
        3 GETTABLEKS                       R2 R2 K1 ["set"]
        5 MOVE                             R3 R0
        6 LOADB                            R4 1
        7 CALL                             R2 2 0
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K2 ["enabled"]
       11 GETTABLEKS                       R2 R2 K1 ["set"]
       13 MOVE                             R3 R1
       14 LOADB                            R4 1
       15 CALL                             R2 2 0
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K0 ["assetId"]
       19 SETTABLEKS                       R0 R2 K3 ["value"]
       21 GETUPVAL                         R2 1
       22 GETTABLEKS                       R2 R2 K2 ["enabled"]
       24 SETTABLEKS                       R1 R2 K3 ["value"]
       26 RETURN                           R0 0

PROTO_17:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R1
        2 CAPTURE                          VAL R0
        3 SETTABLEKS                       R2 R0 K0 ["syncFromAssetDm"]
        5 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AvatarSettingsProviderTypes"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Util"]
       22 GETTABLEKS                       R3 R3 K9 ["Constants"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K10 ["Flags"]
       31 GETTABLEKS                       R4 R4 K11 ["getFFlagAvatarSettingsSyncPublishedSnapshot"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K7 ["Util"]
       40 GETTABLEKS                       R5 R5 K12 ["InvokeKeys"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K6 ["Src"]
       47 GETTABLEKS                       R6 R6 K7 ["Util"]
       49 GETTABLEKS                       R6 R6 K13 ["settingUtil"]
       51 CALL                             R5 1 1
       52 GETTABLEKS                       R6 R5 K14 ["useSetting"]
       54 NEWTABLE                         R7 8 0
       56 DUPCLOSURE                       R8 K15 [PROTO_0]
       57 SETTABLEKS                       R8 R7 K16 ["createAssetIdSettingInvokeArgs"]
       59 DUPCLOSURE                       R8 K17 [PROTO_1]
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R6
       62 SETTABLEKS                       R8 R7 K18 ["useAssetIdSetting"]
       64 DUPCLOSURE                       R8 K19 [PROTO_4]
       65 CAPTURE                          VAL R2
       66 SETTABLEKS                       R8 R7 K20 ["generateCategoryAssetIdSetting"]
       68 DUPCLOSURE                       R8 K21 [PROTO_5]
       69 CAPTURE                          VAL R2
       70 DUPCLOSURE                       R9 K22 [PROTO_10]
       71 CAPTURE                          VAL R8
       72 SETTABLEKS                       R9 R7 K23 ["generateChildOwnSetters"]
       74 DUPCLOSURE                       R9 K24 [PROTO_15]
       75 CAPTURE                          VAL R3
       76 CAPTURE                          VAL R7
       77 SETTABLEKS                       R9 R7 K25 ["generateCategoryChildAssetIdSetter"]
       79 DUPCLOSURE                       R9 K26 [PROTO_17]
       80 SETTABLEKS                       R9 R7 K27 ["addSnapshotSetter"]
       82 RETURN                           R7 1
