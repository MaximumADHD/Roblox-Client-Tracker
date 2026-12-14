PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["text"]
        2 GETTABLEKS                       R4 R1 K0 ["text"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R3 R0 K0 ["text"]
        2 GETTABLEKS                       R4 R1 K0 ["text"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_2:
        0 JUMPIFEQKS                       R1 K0 ["Model"] ; [+2]
        2 LOADB                            R2 0 +1
        3 LOADB                            R2 1
        4 JUMPIFNOT                        R2 ; [+40]
        5 JUMPIFNOT                        R0 ; [+37]
        6 LENGTH                           R3 R0
        7 LOADN                            R4 0
        8 JUMPIFNOTLT                      R4 R3 ; [+34]
       10 NEWTABLE                         R3 0 0
       12 MOVE                             R4 R0
       13 LOADNIL                          R5
       14 LOADNIL                          R6
       15 FORGPREP                         R4
       16 GETTABLEKS                       R9 R8 K1 ["text"]
       18 JUMPIFEQKS                       R9 K2 ["Body"] ; [+5]
       20 GETTABLEKS                       R9 R8 K1 ["text"]
       22 JUMPIFNOTEQKS                    R9 K3 ["DynamicHead"] ; [+8]
       24 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       26 MOVE                             R10 R3
       27 MOVE                             R11 R8
       28 GETIMPORT                        R9 K6 [table.insert]
       30 CALL                             R9 2 0
       31 FORGLOOP                         R4 2 ; [-16]
       33 LENGTH                           R4 R3
       34 LOADN                            R5 0
       35 JUMPIFNOTLT                      R5 R4 ; [+7]
       37 GETIMPORT                        R4 K8 [table.sort]
       39 MOVE                             R5 R3
       40 DUPCLOSURE                       R6 K9 [PROTO_1]
       41 CALL                             R4 2 0
       42 RETURN                           R3 1
       43 GETUPVAL                         R3 0
       44 RETURN                           R3 1
       45 GETUPVAL                         R3 1
       46 RETURN                           R3 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["ClassName"]
        2 JUMPIFNOTEQKS                    R1 K1 ["Accessory"] ; [+8]
        4 GETTABLEKS                       R2 R0 K2 ["IsLayered"]
        6 JUMPIFNOT                        R2 ; [+2]
        7 LOADK                            R1 K3 ["AssetQualityValidation_LastCategory_Accessory_Layered"]
        8 RETURN                           R1 1
        9 LOADK                            R1 K4 ["AssetQualityValidation_LastCategory_Accessory_Rigid"]
       10 RETURN                           R1 1
       11 LOADK                            R1 K5 ["AssetQualityValidation_LastCategory_%*"]
       12 GETTABLEKS                       R3 R0 K0 ["ClassName"]
       14 NAMECALL                         R1 R1 K6 ["format"]
       16 CALL                             R1 2 1
       17 RETURN                           R1 1

PROTO_4:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 LENGTH                           R3 R2
        5 LENGTH                           R4 R1
        6 JUMPIFEQ                         R3 R4 ; [+3]
        8 LOADB                            R3 0
        9 RETURN                           R3 1
       10 MOVE                             R3 R1
       11 LOADNIL                          R4
       12 LOADNIL                          R5
       13 FORGPREP                         R3
       14 GETTABLE                         R8 R2 R6
       15 JUMPIFNOT                        R8 ; [+12]
       16 GETTABLEKS                       R9 R8 K0 ["Name"]
       18 GETTABLEKS                       R10 R7 K0 ["Name"]
       20 JUMPIFNOTEQ                      R9 R10 ; [+7]
       22 GETTABLEKS                       R9 R8 K1 ["ClassName"]
       24 GETTABLEKS                       R10 R7 K1 ["ClassName"]
       26 JUMPIFEQ                         R9 R10 ; [+3]
       28 LOADB                            R9 0
       29 RETURN                           R9 1
       30 FORGLOOP                         R3 2 ; [-17]
       32 LOADB                            R3 1
       33 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["SortDirection"]
        5 JUMPIFNOTEQKS                    R1 K2 ["descending"] ; [+3]
        7 LOADK                            R0 K3 ["ascending"]
        8 JUMP                             ; [+1]
        9 LOADK                            R0 K2 ["descending"]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K4 ["props"]
       13 GETTABLEKS                       R1 R1 K5 ["assetDMData"]
       15 JUMPIFNOT                        R1 ; [+7]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K4 ["props"]
       19 GETTABLEKS                       R1 R1 K5 ["assetDMData"]
       21 GETTABLEKS                       R1 R1 K6 ["validationEntries"]
       23 GETUPVAL                         R2 0
       24 DUPTABLE                         R4 K8 [{"SortDirection", "Items"}]
       25 SETTABLEKS                       R0 R4 K1 ["SortDirection"]
       27 GETUPVAL                         R5 1
       28 MOVE                             R6 R1
       29 MOVE                             R7 R0
       30 CALL                             R5 2 1
       31 SETTABLEKS                       R5 R4 K7 ["Items"]
       33 NAMECALL                         R2 R2 K9 ["setState"]
       35 CALL                             R2 2 0
       36 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["id"]
        2 GETUPVAL                         R3 0
        3 JUMPIFEQ                         R2 R3 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["assetDMData"]
        5 JUMPIF                           R0 ; [+2]
        6 NEWTABLE                         R0 0 0
        8 GETTABLEKS                       R1 R0 K2 ["selectedModels"]
       10 JUMPIF                           R1 ; [+2]
       11 NEWTABLE                         R1 0 0
       13 LENGTH                           R2 R1
       14 JUMPIFEQKN                       R2 K3 [1] ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K0 ["props"]
       20 GETTABLEKS                       R2 R2 K4 ["Plugin"]
       22 NAMECALL                         R2 R2 K5 ["get"]
       24 CALL                             R2 1 1
       25 MOVE                             R3 R1
       26 LOADNIL                          R4
       27 LOADNIL                          R5
       28 FORGPREP                         R3
       29 GETTABLEKS                       R8 R7 K6 ["ClassName"]
       31 JUMPIFEQKS                       R8 K7 ["Model"] ; [+26]
       33 JUMPIFEQKS                       R8 K8 ["Accessory"] ; [+24]
       35 LOADK                            R11 K9 ["SetStateAndRefresh"]
       36 NEWTABLE                         R12 1 0
       38 NEWTABLE                         R13 0 1
       40 DUPTABLE                         R14 K15 [{["entryIndex"] = 1, ["groupKey"] = "Error", ["validationEnum"], ["severity"] = "Error"}]
       41 LOADK                            R15 K16 ["No asset types available for instance \"%*\" (%*)."]
       42 GETTABLEKS                       R17 R7 K17 ["Name"]
       44 MOVE                             R18 R8
       45 NAMECALL                         R15 R15 K18 ["format"]
       47 CALL                             R15 3 1
       48 SETTABLEKS                       R15 R14 K13 ["validationEnum"]
       50 SETLIST                          R13 R14 1 [1]
       52 SETTABLEKS                       R13 R12 K19 ["validationEntries"]
       54 NAMECALL                         R9 R2 K20 ["Invoke"]
       56 CALL                             R9 3 0
       57 RETURN                           R0 0
       58 FORGLOOP                         R3 2 ; [-30]
       60 NEWTABLE                         R3 0 0
       62 NEWTABLE                         R4 0 0
       64 GETUPVAL                         R5 1
       65 GETTABLEKS                       R5 R5 K21 ["getFFlagAQVFollowup"]
       67 CALL                             R5 0 1
       68 GETUPVAL                         R6 1
       69 GETTABLEKS                       R6 R6 K22 ["getFFlagAQVRememberCategory"]
       71 CALL                             R6 0 1
       72 MOVE                             R7 R1
       73 LOADNIL                          R8
       74 LOADNIL                          R9
       75 FORGPREP                         R7
       76 DUPTABLE                         R12 K24 [{"Name", "ClassName", "IsLayered"}]
       77 GETTABLEKS                       R13 R11 K17 ["Name"]
       79 SETTABLEKS                       R13 R12 K17 ["Name"]
       81 GETTABLEKS                       R13 R11 K6 ["ClassName"]
       83 SETTABLEKS                       R13 R12 K6 ["ClassName"]
       85 GETTABLEKS                       R13 R11 K23 ["IsLayered"]
       87 SETTABLEKS                       R13 R12 K23 ["IsLayered"]
       89 SETTABLE                         R12 R3 R10
       90 GETUPVAL                         R12 2
       91 GETUPVAL                         R13 0
       92 GETTABLEKS                       R13 R13 K0 ["props"]
       94 GETTABLEKS                       R13 R13 K25 ["bundleTypeItems"]
       96 GETTABLEKS                       R14 R11 K6 ["ClassName"]
       98 CALL                             R12 2 1
       99 JUMPIFNOT                        R6 ; [+23]
      100 GETTABLE                         R16 R3 R10
      101 GETTABLEKS                       R17 R16 K6 ["ClassName"]
      103 JUMPIFNOTEQKS                    R17 K8 ["Accessory"] ; [+8]
      105 GETTABLEKS                       R17 R16 K23 ["IsLayered"]
      107 JUMPIFNOT                        R17 ; [+2]
      108 LOADK                            R15 K26 ["AssetQualityValidation_LastCategory_Accessory_Layered"]
      109 JUMP                             ; [+9]
      110 LOADK                            R15 K27 ["AssetQualityValidation_LastCategory_Accessory_Rigid"]
      111 JUMP                             ; [+7]
      112 LOADK                            R17 K28 ["AssetQualityValidation_LastCategory_%*"]
      113 GETTABLEKS                       R19 R16 K6 ["ClassName"]
      115 NAMECALL                         R17 R17 K18 ["format"]
      117 CALL                             R17 2 1
      118 MOVE                             R15 R17
      119 NAMECALL                         R13 R2 K29 ["GetSetting"]
      121 CALL                             R13 2 1
      122 JUMP                             ; [+1]
      123 LOADNIL                          R13
      124 LOADB                            R14 0
      125 JUMPIFEQKNIL                     R13 ; [+8]
      127 GETUPVAL                         R14 3
      128 GETTABLEKS                       R14 R14 K30 ["some"]
      130 MOVE                             R15 R12
      131 NEWCLOSURE                       R16 P0
      132 CAPTURE                          VAL R13
      133 CALL                             R14 2 1
      134 JUMPIFNOT                        R14 ; [+2]
      135 SETTABLE                         R13 R4 R10
      136 JUMP                             ; [+5]
      137 JUMPIF                           R5 ; [+4]
      138 GETTABLEN                        R15 R12 1
      139 GETTABLEKS                       R15 R15 K31 ["id"]
      141 SETTABLE                         R15 R4 R10
      142 FORGLOOP                         R7 2 ; [-67]
      144 GETUPVAL                         R7 0
      145 DUPTABLE                         R9 K37 [{["IsDialogOpen"] = True, ["DialogModels"], ["PendingAssetTypes"], ["PickedRows"]}]
      146 SETTABLEKS                       R3 R9 K34 ["DialogModels"]
      148 SETTABLEKS                       R4 R9 K35 ["PendingAssetTypes"]
      150 NEWTABLE                         R10 0 0
      152 SETTABLEKS                       R10 R9 K36 ["PickedRows"]
      154 NAMECALL                         R7 R7 K38 ["setState"]
      156 CALL                             R7 2 0
      157 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Plugin"]
        5 NAMECALL                         R0 R0 K2 ["get"]
        7 CALL                             R0 1 1
        8 LOADK                            R3 K3 ["CancelValidation"]
        9 NEWTABLE                         R4 0 0
       11 NAMECALL                         R1 R0 K4 ["Invoke"]
       13 CALL                             R1 3 0
       14 RETURN                           R0 0

PROTO_10:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["PendingAssetTypes"]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETUPVAL                         R3 1
        7 SETTABLE                         R3 R1 R2
        8 GETIMPORT                        R2 K2 [table.clone]
       10 GETTABLEKS                       R3 R0 K4 ["PickedRows"]
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 0
       14 LOADB                            R4 1
       15 SETTABLE                         R4 R2 R3
       16 DUPTABLE                         R3 K5 [{"PendingAssetTypes", "PickedRows"}]
       17 SETTABLEKS                       R1 R3 K3 ["PendingAssetTypes"]
       19 SETTABLEKS                       R2 R3 K4 ["PickedRows"]
       21 RETURN                           R3 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 NAMECALL                         R1 R1 K0 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIF                           R1 ; [+5]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 GETUPVAL                         R2 0
        7 SETTABLE                         R1 R2 R0
        8 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Plugin"]
        5 NAMECALL                         R0 R0 K2 ["get"]
        7 CALL                             R0 1 1
        8 NEWTABLE                         R1 0 0
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K3 ["state"]
       13 GETTABLEKS                       R2 R2 K4 ["DialogModels"]
       15 LOADNIL                          R3
       16 LOADNIL                          R4
       17 FORGPREP                         R2
       18 GETUPVAL                         R8 0
       19 GETTABLEKS                       R8 R8 K3 ["state"]
       21 GETTABLEKS                       R8 R8 K5 ["PendingAssetTypes"]
       23 GETTABLE                         R7 R8 R5
       24 GETUPVAL                         R8 1
       25 GETTABLEKS                       R8 R8 K6 ["getFFlagAQVFollowup"]
       27 CALL                             R8 0 1
       28 JUMPIF                           R8 ; [+1]
       29 ORK                              R7 R7 K7 ["bundle:Body"]
       30 JUMPIFNOTEQKNIL                  R7 ; [+2]
       32 RETURN                           R0 0
       33 DUPTABLE                         R8 K11 [{"Name", "ClassName", "assetTypeId"}]
       34 GETTABLEKS                       R9 R6 K8 ["Name"]
       36 SETTABLEKS                       R9 R8 K8 ["Name"]
       38 GETTABLEKS                       R9 R6 K9 ["ClassName"]
       40 SETTABLEKS                       R9 R8 K9 ["ClassName"]
       42 SETTABLEKS                       R7 R8 K10 ["assetTypeId"]
       44 SETTABLE                         R8 R1 R5
       45 FORGLOOP                         R2 2 ; [-28]
       47 GETUPVAL                         R2 1
       48 GETTABLEKS                       R2 R2 K12 ["getFFlagAQVRememberCategory"]
       50 CALL                             R2 0 1
       51 JUMPIFNOT                        R2 ; [+40]
       52 GETUPVAL                         R2 0
       53 GETTABLEKS                       R2 R2 K3 ["state"]
       55 GETTABLEKS                       R2 R2 K13 ["PickedRows"]
       57 LOADNIL                          R3
       58 LOADNIL                          R4
       59 FORGPREP                         R2
       60 GETUPVAL                         R11 0
       61 GETTABLEKS                       R11 R11 K3 ["state"]
       63 GETTABLEKS                       R11 R11 K4 ["DialogModels"]
       65 GETTABLE                         R10 R11 R5
       66 GETTABLEKS                       R11 R10 K9 ["ClassName"]
       68 JUMPIFNOTEQKS                    R11 K14 ["Accessory"] ; [+8]
       70 GETTABLEKS                       R11 R10 K15 ["IsLayered"]
       72 JUMPIFNOT                        R11 ; [+2]
       73 LOADK                            R9 K16 ["AssetQualityValidation_LastCategory_Accessory_Layered"]
       74 JUMP                             ; [+9]
       75 LOADK                            R9 K17 ["AssetQualityValidation_LastCategory_Accessory_Rigid"]
       76 JUMP                             ; [+7]
       77 LOADK                            R11 K18 ["AssetQualityValidation_LastCategory_%*"]
       78 GETTABLEKS                       R13 R10 K9 ["ClassName"]
       80 NAMECALL                         R11 R11 K19 ["format"]
       82 CALL                             R11 2 1
       83 MOVE                             R9 R11
       84 GETTABLE                         R10 R1 R5
       85 GETTABLEKS                       R10 R10 K10 ["assetTypeId"]
       87 NAMECALL                         R7 R0 K20 ["SetSetting"]
       89 CALL                             R7 3 0
       90 FORGLOOP                         R2 1 ; [-31]
       92 LOADK                            R4 K21 ["RunValidation"]
       93 DUPTABLE                         R5 K24 [{"models", "allowedBundleTypeSettings"}]
       94 SETTABLEKS                       R1 R5 K22 ["models"]
       96 GETUPVAL                         R6 0
       97 GETTABLEKS                       R6 R6 K0 ["props"]
       99 GETTABLEKS                       R6 R6 K23 ["allowedBundleTypeSettings"]
      101 SETTABLEKS                       R6 R5 K23 ["allowedBundleTypeSettings"]
      103 NAMECALL                         R2 R0 K25 ["Invoke"]
      105 CALL                             R2 3 0
      106 GETUPVAL                         R2 0
      107 DUPTABLE                         R4 K28 [{["IsDialogOpen"] = False}]
      108 NAMECALL                         R2 R2 K29 ["setState"]
      110 CALL                             R2 2 0
      111 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["assetDMData"]
        4 JUMPIFNOT                        R1 ; [+6]
        5 GETTABLEKS                       R1 R0 K0 ["props"]
        7 GETTABLEKS                       R1 R1 K1 ["assetDMData"]
        9 GETTABLEKS                       R1 R1 K2 ["validationEntries"]
       11 DUPTABLE                         R2 K13 [{["Selection"], ["Expansion"], ["SortDirection"] = "descending", ["Items"], ["IsDialogOpen"] = False, ["DialogModels"], ["PendingAssetTypes"], ["PickedRows"]}]
       12 NEWTABLE                         R3 0 0
       14 SETTABLEKS                       R3 R2 K3 ["Selection"]
       16 NEWTABLE                         R3 0 0
       18 SETTABLEKS                       R3 R2 K4 ["Expansion"]
       20 GETUPVAL                         R3 0
       21 MOVE                             R4 R1
       22 LOADK                            R5 K6 ["descending"]
       23 CALL                             R3 2 1
       24 SETTABLEKS                       R3 R2 K7 ["Items"]
       26 NEWTABLE                         R3 0 0
       28 SETTABLEKS                       R3 R2 K10 ["DialogModels"]
       30 NEWTABLE                         R3 0 0
       32 SETTABLEKS                       R3 R2 K11 ["PendingAssetTypes"]
       34 NEWTABLE                         R3 0 0
       36 SETTABLEKS                       R3 R2 K12 ["PickedRows"]
       38 SETTABLEKS                       R2 R0 K14 ["state"]
       40 NEWCLOSURE                       R2 P0
       41 CAPTURE                          VAL R0
       42 CAPTURE                          UPVAL U0
       43 SETTABLEKS                       R2 R0 K15 ["toggleSortDirection"]
       45 NEWCLOSURE                       R2 P1
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          UPVAL U3
       50 SETTABLEKS                       R2 R0 K16 ["openDialog"]
       52 NEWCLOSURE                       R2 P2
       53 CAPTURE                          VAL R0
       54 SETTABLEKS                       R2 R0 K17 ["closeDialog"]
       56 NEWCLOSURE                       R2 P3
       57 CAPTURE                          VAL R0
       58 SETTABLEKS                       R2 R0 K18 ["cancelValidation"]
       60 NEWTABLE                         R2 0 0
       62 NEWCLOSURE                       R3 P4
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R0
       65 SETTABLEKS                       R3 R0 K19 ["makeAssetTypeChangedHandler"]
       67 NEWCLOSURE                       R3 P5
       68 CAPTURE                          VAL R0
       69 CAPTURE                          UPVAL U1
       70 SETTABLEKS                       R3 R0 K20 ["submitValidation"]
       72 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R2 R1 K0 ["assetDMData"]
        2 JUMPIFNOT                        R2 ; [+4]
        3 GETTABLEKS                       R2 R1 K0 ["assetDMData"]
        5 GETTABLEKS                       R2 R2 K1 ["validationEntries"]
        7 GETTABLEKS                       R3 R0 K2 ["props"]
        9 GETTABLEKS                       R3 R3 K0 ["assetDMData"]
       11 JUMPIFNOT                        R3 ; [+6]
       12 GETTABLEKS                       R3 R0 K2 ["props"]
       14 GETTABLEKS                       R3 R3 K0 ["assetDMData"]
       16 GETTABLEKS                       R3 R3 K1 ["validationEntries"]
       18 JUMPIFEQ                         R3 R2 ; [+22]
       20 DUPTABLE                         R6 K6 [{"Items", "Selection", "Expansion"}]
       21 GETUPVAL                         R7 0
       22 MOVE                             R8 R3
       23 GETTABLEKS                       R9 R0 K7 ["state"]
       25 GETTABLEKS                       R9 R9 K8 ["SortDirection"]
       27 CALL                             R7 2 1
       28 SETTABLEKS                       R7 R6 K3 ["Items"]
       30 NEWTABLE                         R7 0 0
       32 SETTABLEKS                       R7 R6 K4 ["Selection"]
       34 NEWTABLE                         R7 0 0
       36 SETTABLEKS                       R7 R6 K5 ["Expansion"]
       38 NAMECALL                         R4 R0 K9 ["setState"]
       40 CALL                             R4 2 0
       41 GETTABLEKS                       R4 R0 K7 ["state"]
       43 GETTABLEKS                       R4 R4 K10 ["IsDialogOpen"]
       45 JUMPIFNOT                        R4 ; [+23]
       46 GETTABLEKS                       R4 R0 K2 ["props"]
       48 GETTABLEKS                       R4 R4 K0 ["assetDMData"]
       50 JUMPIFNOT                        R4 ; [+6]
       51 GETTABLEKS                       R4 R0 K2 ["props"]
       53 GETTABLEKS                       R4 R4 K0 ["assetDMData"]
       55 GETTABLEKS                       R4 R4 K11 ["selectedModels"]
       57 GETUPVAL                         R5 1
       58 MOVE                             R6 R4
       59 GETTABLEKS                       R7 R0 K7 ["state"]
       61 GETTABLEKS                       R7 R7 K12 ["DialogModels"]
       63 CALL                             R5 2 1
       64 JUMPIF                           R5 ; [+4]
       65 DUPTABLE                         R7 K14 [{["IsDialogOpen"] = False}]
       66 NAMECALL                         R5 R0 K9 ["setState"]
       68 CALL                             R5 2 0
       69 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R2 R0 K0 ["text"]
        2 JUMPIFNOTEQKS                    R2 K1 ["Error"] ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Expansion"]
        3 NEWTABLE                         R3 1 0
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R7 R0 K0 ["Expansion"]
        8 GETUPVAL                         R8 1
        9 GETTABLE                         R6 R7 R8
       10 NOT                              R5 R6
       11 SETTABLE                         R5 R3 R4
       12 CALL                             R1 2 1
       13 DUPTABLE                         R2 K1 [{"Expansion"}]
       14 SETTABLEKS                       R1 R2 K0 ["Expansion"]
       16 RETURN                           R2 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 NAMECALL                         R0 R0 K0 ["setState"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Plugin"]
        5 NAMECALL                         R0 R0 K2 ["get"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K3 ["state"]
       11 GETTABLEKS                       R2 R2 K4 ["Selection"]
       13 GETUPVAL                         R3 1
       14 GETTABLE                         R1 R2 R3
       15 JUMPIFNOT                        R1 ; [+16]
       16 GETUPVAL                         R1 0
       17 DUPTABLE                         R3 K5 [{"Selection"}]
       18 NEWTABLE                         R4 0 0
       20 SETTABLEKS                       R4 R3 K4 ["Selection"]
       22 NAMECALL                         R1 R1 K6 ["setState"]
       24 CALL                             R1 2 0
       25 LOADK                            R3 K7 ["HideMesh"]
       26 NEWTABLE                         R4 0 0
       28 NAMECALL                         R1 R0 K8 ["Invoke"]
       30 CALL                             R1 3 0
       31 RETURN                           R0 0
       32 GETUPVAL                         R1 0
       33 DUPTABLE                         R3 K5 [{"Selection"}]
       34 NEWTABLE                         R4 1 0
       36 GETUPVAL                         R5 1
       37 LOADB                            R6 1
       38 SETTABLE                         R6 R4 R5
       39 SETTABLEKS                       R4 R3 K4 ["Selection"]
       41 NAMECALL                         R1 R1 K6 ["setState"]
       43 CALL                             R1 2 0
       44 LOADK                            R3 K9 ["ExplorerSelect"]
       45 DUPTABLE                         R4 K11 [{"groupKey"}]
       46 GETUPVAL                         R5 1
       47 GETTABLEKS                       R5 R5 K12 ["text"]
       49 SETTABLEKS                       R5 R4 K10 ["groupKey"]
       51 NAMECALL                         R1 R0 K8 ["Invoke"]
       53 CALL                             R1 3 0
       54 RETURN                           R0 0

PROTO_20:
        0 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Plugin"]
        5 NAMECALL                         R0 R0 K2 ["get"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K3 ["state"]
       11 GETTABLEKS                       R2 R2 K4 ["Selection"]
       13 GETUPVAL                         R3 1
       14 GETTABLE                         R1 R2 R3
       15 JUMPIFNOT                        R1 ; [+16]
       16 GETUPVAL                         R1 0
       17 DUPTABLE                         R3 K5 [{"Selection"}]
       18 NEWTABLE                         R4 0 0
       20 SETTABLEKS                       R4 R3 K4 ["Selection"]
       22 NAMECALL                         R1 R1 K6 ["setState"]
       24 CALL                             R1 2 0
       25 LOADK                            R3 K7 ["HideMesh"]
       26 NEWTABLE                         R4 0 0
       28 NAMECALL                         R1 R0 K8 ["Invoke"]
       30 CALL                             R1 3 0
       31 RETURN                           R0 0
       32 GETUPVAL                         R1 0
       33 DUPTABLE                         R3 K5 [{"Selection"}]
       34 NEWTABLE                         R4 1 0
       36 GETUPVAL                         R5 1
       37 LOADB                            R6 1
       38 SETTABLE                         R6 R4 R5
       39 SETTABLEKS                       R4 R3 K4 ["Selection"]
       41 NAMECALL                         R1 R1 K6 ["setState"]
       43 CALL                             R1 2 0
       44 GETUPVAL                         R1 1
       45 GETTABLEKS                       R1 R1 K9 ["entryIndex"]
       47 JUMPIFNOT                        R1 ; [+10]
       48 LOADK                            R3 K10 ["ShowMesh"]
       49 DUPTABLE                         R4 K11 [{"entryIndex"}]
       50 GETUPVAL                         R5 1
       51 GETTABLEKS                       R5 R5 K9 ["entryIndex"]
       53 SETTABLEKS                       R5 R4 K9 ["entryIndex"]
       55 NAMECALL                         R1 R0 K8 ["Invoke"]
       57 CALL                             R1 3 0
       58 RETURN                           R0 0

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["assetDMData"]
        4 JUMPIF                           R1 ; [+2]
        5 NEWTABLE                         R1 0 0
        7 GETTABLEKS                       R3 R1 K2 ["isValidationRunning"]
        9 JUMPIFEQKB                       R3 TRUE ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 GETTABLEKS                       R4 R1 K3 ["validationEntries"]
       15 JUMPIFNOTEQKNIL                  R4 ; [+2]
       17 LOADB                            R3 0 +1
       18 LOADB                            R3 1
       19 GETTABLEKS                       R5 R1 K4 ["validationCompleted"]
       21 JUMPIFEQKB                       R5 TRUE ; [+2]
       23 LOADB                            R4 0 +1
       24 LOADB                            R4 1
       25 MOVE                             R5 R4
       26 JUMPIFNOT                        R5 ; [+11]
       27 MOVE                             R5 R3
       28 JUMPIFNOT                        R5 ; [+9]
       29 LOADB                            R5 0
       30 GETTABLEKS                       R7 R0 K5 ["state"]
       32 GETTABLEKS                       R7 R7 K6 ["Items"]
       34 LENGTH                           R6 R7
       35 JUMPIFNOTEQKN                    R6 K7 [0] ; [+2]
       37 NOT                              R5 R2
       38 GETUPVAL                         R6 0
       39 GETTABLEKS                       R6 R6 K8 ["getFFlagAQVFollowup"]
       41 CALL                             R6 0 1
       42 JUMPIFNOT                        R6 ; [+4]
       43 GETUPVAL                         R7 1
       44 GETTABLEKS                       R7 R7 K9 ["XSmall"]
       46 JUMP                             ; [+3]
       47 GETUPVAL                         R7 1
       48 GETTABLEKS                       R7 R7 K10 ["Small"]
       50 JUMPIFNOT                        R6 ; [+2]
       51 LOADNIL                          R8
       52 JUMP                             ; [+5]
       53 GETIMPORT                        R8 K13 [UDim.new]
       55 LOADN                            R9 0
       56 LOADN                            R10 20
       57 CALL                             R8 2 1
       58 GETUPVAL                         R9 0
       59 GETTABLEKS                       R9 R9 K14 ["getFFlagAQVLegend"]
       61 CALL                             R9 0 1
       62 JUMPIFNOT                        R9 ; [+11]
       63 NOT                              R9 R2
       64 JUMPIFNOT                        R9 ; [+9]
       65 GETUPVAL                         R9 2
       66 GETTABLEKS                       R9 R9 K15 ["some"]
       68 GETTABLEKS                       R10 R0 K5 ["state"]
       70 GETTABLEKS                       R10 R10 K6 ["Items"]
       72 DUPCLOSURE                       R11 K16 [PROTO_16]
       73 CALL                             R9 2 1
       74 LOADNIL                          R10
       75 JUMPIFNOT                        R2 ; [+25]
       76 DUPTABLE                         R11 K18 [{"LoadingSpinner"}]
       77 GETUPVAL                         R12 3
       78 GETTABLEKS                       R12 R12 K19 ["createElement"]
       80 GETUPVAL                         R13 4
       81 DUPTABLE                         R14 K22 [{["tag"] = "col align-x-center align-y-center size-full-full"}]
       82 DUPTABLE                         R15 K24 [{"Spinner"}]
       83 GETUPVAL                         R16 3
       84 GETTABLEKS                       R16 R16 K19 ["createElement"]
       86 GETUPVAL                         R17 5
       87 DUPTABLE                         R18 K26 [{"size"}]
       88 GETUPVAL                         R19 6
       89 GETTABLEKS                       R19 R19 K27 ["Large"]
       91 SETTABLEKS                       R19 R18 K25 ["size"]
       93 CALL                             R16 2 1
       94 SETTABLEKS                       R16 R15 K23 ["Spinner"]
       96 CALL                             R12 3 1
       97 SETTABLEKS                       R12 R11 K17 ["LoadingSpinner"]
       99 MOVE                             R10 R11
      100 JUMP                             ; [+195]
      101 JUMPIFNOT                        R5 ; [+44]
      102 DUPTABLE                         R11 K29 [{"SuccessState"}]
      103 GETUPVAL                         R12 3
      104 GETTABLEKS                       R12 R12 K19 ["createElement"]
      106 GETUPVAL                         R13 4
      107 DUPTABLE                         R14 K31 [{["tag"] = "col align-x-center align-y-center gap-small size-full-full"}]
      108 DUPTABLE                         R15 K34 [{"SuccessIcon", "SuccessText"}]
      109 GETUPVAL                         R16 3
      110 GETTABLEKS                       R16 R16 K19 ["createElement"]
      112 GETUPVAL                         R17 7
      113 DUPTABLE                         R18 K38 [{["name"] = "circle-check", ["size"], ["LayoutOrder"] = 0}]
      114 GETUPVAL                         R19 6
      115 GETTABLEKS                       R19 R19 K27 ["Large"]
      117 SETTABLEKS                       R19 R18 K25 ["size"]
      119 CALL                             R16 2 1
      120 SETTABLEKS                       R16 R15 K32 ["SuccessIcon"]
      122 GETUPVAL                         R16 3
      123 GETTABLEKS                       R16 R16 K19 ["createElement"]
      125 GETUPVAL                         R17 8
      126 DUPTABLE                         R18 K42 [{["tag"] = "text-body-small content-default", ["Text"], ["LayoutOrder"] = 1}]
      127 GETTABLEKS                       R19 R0 K0 ["props"]
      129 GETTABLEKS                       R19 R19 K43 ["Localization"]
      131 LOADK                            R21 K40 ["Text"]
      132 LOADK                            R22 K44 ["NoIssuesFound"]
      133 NAMECALL                         R19 R19 K45 ["getText"]
      135 CALL                             R19 3 1
      136 SETTABLEKS                       R19 R18 K40 ["Text"]
      138 CALL                             R16 2 1
      139 SETTABLEKS                       R16 R15 K33 ["SuccessText"]
      141 CALL                             R12 3 1
      142 SETTABLEKS                       R12 R11 K28 ["SuccessState"]
      144 MOVE                             R10 R11
      145 JUMP                             ; [+150]
      146 NEWTABLE                         R11 0 0
      148 LOADN                            R12 0
      149 GETTABLEKS                       R13 R0 K5 ["state"]
      151 GETTABLEKS                       R13 R13 K6 ["Items"]
      153 LOADNIL                          R14
      154 LOADNIL                          R15
      155 FORGPREP                         R13
      156 ADDK                             R12 R12 K41 [1]
      157 GETTABLEKS                       R20 R0 K5 ["state"]
      159 GETTABLEKS                       R20 R20 K46 ["Expansion"]
      161 GETTABLE                         R19 R20 R17
      162 JUMPIFEQKB                       R19 TRUE ; [+2]
      164 LOADB                            R18 0 +1
      165 LOADB                            R18 1
      166 GETTABLEKS                       R21 R0 K5 ["state"]
      168 GETTABLEKS                       R21 R21 K47 ["Selection"]
      170 GETTABLE                         R20 R21 R17
      171 JUMPIFEQKB                       R20 TRUE ; [+2]
      173 LOADB                            R19 0 +1
      174 LOADB                            R19 1
      175 LOADK                            R20 K48 ["root_%*"]
      176 MOVE                             R22 R12
      177 NAMECALL                         R20 R20 K49 ["format"]
      179 CALL                             R20 2 1
      180 GETUPVAL                         R21 3
      181 GETTABLEKS                       R21 R21 K19 ["createElement"]
      183 GETUPVAL                         R22 9
      184 DUPTABLE                         R23 K61 [{["Item"], ["Depth"] = 0, ["Index"], ["Children"], ["Expanded"], ["Selected"], ["Position"], ["Size"], ["localization"], ["OnToggle"], ["OnPress"]}]
      185 SETTABLEKS                       R17 R23 K50 ["Item"]
      187 SETTABLEKS                       R12 R23 K52 ["Index"]
      189 GETTABLEKS                       R24 R17 K62 ["children"]
      191 SETTABLEKS                       R24 R23 K53 ["Children"]
      193 SETTABLEKS                       R18 R23 K54 ["Expanded"]
      195 SETTABLEKS                       R19 R23 K55 ["Selected"]
      197 GETIMPORT                        R24 K64 [UDim2.new]
      199 CALL                             R24 0 1
      200 SETTABLEKS                       R24 R23 K56 ["Position"]
      202 GETIMPORT                        R24 K66 [UDim2.fromScale]
      204 LOADN                            R25 1
      205 LOADN                            R26 0
      206 CALL                             R24 2 1
      207 SETTABLEKS                       R24 R23 K57 ["Size"]
      209 GETTABLEKS                       R24 R0 K0 ["props"]
      211 GETTABLEKS                       R24 R24 K43 ["Localization"]
      213 SETTABLEKS                       R24 R23 K58 ["localization"]
      215 NEWCLOSURE                       R24 P1
      216 CAPTURE                          VAL R0
      217 CAPTURE                          UPVAL U10
      218 CAPTURE                          VAL R17
      219 SETTABLEKS                       R24 R23 K59 ["OnToggle"]
      221 NEWCLOSURE                       R24 P2
      222 CAPTURE                          VAL R0
      223 CAPTURE                          VAL R17
      224 SETTABLEKS                       R24 R23 K60 ["OnPress"]
      226 CALL                             R21 2 1
      227 SETTABLE                         R21 R11 R20
      228 JUMPIFNOT                        R18 ; [+64]
      229 GETTABLEKS                       R20 R17 K62 ["children"]
      231 JUMPIFNOT                        R20 ; [+61]
      232 GETTABLEKS                       R20 R17 K62 ["children"]
      234 LOADNIL                          R21
      235 LOADNIL                          R22
      236 FORGPREP                         R20
      237 ADDK                             R12 R12 K41 [1]
      238 GETTABLEKS                       R27 R0 K5 ["state"]
      240 GETTABLEKS                       R27 R27 K47 ["Selection"]
      242 GETTABLE                         R26 R27 R24
      243 JUMPIFEQKB                       R26 TRUE ; [+2]
      245 LOADB                            R25 0 +1
      246 LOADB                            R25 1
      247 LOADK                            R26 K67 ["child_%*"]
      248 MOVE                             R28 R12
      249 NAMECALL                         R26 R26 K49 ["format"]
      251 CALL                             R26 2 1
      252 GETUPVAL                         R27 3
      253 GETTABLEKS                       R27 R27 K19 ["createElement"]
      255 GETUPVAL                         R28 9
      256 DUPTABLE                         R29 K70 [{["Item"], ["Depth"] = 1, ["Index"], ["Children"] = , ["Expanded"] = False, ["Selected"], ["Position"], ["Size"], ["localization"], ["OnToggle"], ["OnPress"]}]
      257 SETTABLEKS                       R24 R29 K50 ["Item"]
      259 SETTABLEKS                       R12 R29 K52 ["Index"]
      261 SETTABLEKS                       R25 R29 K55 ["Selected"]
      263 GETIMPORT                        R30 K64 [UDim2.new]
      265 CALL                             R30 0 1
      266 SETTABLEKS                       R30 R29 K56 ["Position"]
      268 GETIMPORT                        R30 K66 [UDim2.fromScale]
      270 LOADN                            R31 1
      271 LOADN                            R32 0
      272 CALL                             R30 2 1
      273 SETTABLEKS                       R30 R29 K57 ["Size"]
      275 GETTABLEKS                       R30 R0 K0 ["props"]
      277 GETTABLEKS                       R30 R30 K43 ["Localization"]
      279 SETTABLEKS                       R30 R29 K58 ["localization"]
      281 DUPCLOSURE                       R30 K71 [PROTO_20]
      282 SETTABLEKS                       R30 R29 K59 ["OnToggle"]
      284 NEWCLOSURE                       R30 P4
      285 CAPTURE                          VAL R0
      286 CAPTURE                          VAL R24
      287 SETTABLEKS                       R30 R29 K60 ["OnPress"]
      289 CALL                             R27 2 1
      290 SETTABLE                         R27 R11 R26
      291 FORGLOOP                         R20 2 ; [-55]
      293 FORGLOOP                         R13 2 ; [-138]
      295 MOVE                             R10 R11
      296 GETUPVAL                         R11 3
      297 GETTABLEKS                       R11 R11 K19 ["createElement"]
      299 GETUPVAL                         R12 4
      300 DUPTABLE                         R13 K73 [{["tag"] = "col align-x-center align-y-top size-full-full bg-surface-200"}]
      301 DUPTABLE                         R14 K82 [{"MainHeaderRow", "HeaderDivider", "MainScrollView", "FooterDivider", "Legend", "FooterButtons", "AssetTypeDialog", "AssetTypeDialogWidget"}]
      302 GETUPVAL                         R15 3
      303 GETTABLEKS                       R15 R15 K19 ["createElement"]
      305 GETUPVAL                         R16 11
      306 DUPTABLE                         R17 K87 [{["instanceName"], ["instanceClassName"], ["sortDirection"], ["onToggleSort"], ["LayoutOrder"] = 0}]
      307 JUMPIFNOT                        R1 ; [+3]
      308 GETTABLEKS                       R18 R1 K88 ["Name"]
      310 JUMPIF                           R18 ; [+1]
      311 LOADNIL                          R18
      312 SETTABLEKS                       R18 R17 K83 ["instanceName"]
      314 JUMPIFNOT                        R1 ; [+3]
      315 GETTABLEKS                       R18 R1 K89 ["ClassName"]
      317 JUMPIF                           R18 ; [+1]
      318 LOADNIL                          R18
      319 SETTABLEKS                       R18 R17 K84 ["instanceClassName"]
      321 GETTABLEKS                       R18 R0 K5 ["state"]
      323 GETTABLEKS                       R18 R18 K90 ["SortDirection"]
      325 SETTABLEKS                       R18 R17 K85 ["sortDirection"]
      327 GETTABLEKS                       R18 R0 K91 ["toggleSortDirection"]
      329 SETTABLEKS                       R18 R17 K86 ["onToggleSort"]
      331 CALL                             R15 2 1
      332 SETTABLEKS                       R15 R14 K74 ["MainHeaderRow"]
      334 GETUPVAL                         R15 3
      335 GETTABLEKS                       R15 R15 K19 ["createElement"]
      337 GETUPVAL                         R16 12
      338 DUPTABLE                         R17 K94 [{["variant"], ["orientation"], ["LayoutOrder"] = 1}]
      339 GETUPVAL                         R18 13
      340 GETTABLEKS                       R18 R18 K95 ["Default"]
      342 SETTABLEKS                       R18 R17 K92 ["variant"]
      344 GETUPVAL                         R18 14
      345 GETTABLEKS                       R18 R18 K96 ["Horizontal"]
      347 SETTABLEKS                       R18 R17 K93 ["orientation"]
      349 CALL                             R15 2 1
      350 SETTABLEKS                       R15 R14 K75 ["HeaderDivider"]
      352 GETUPVAL                         R15 3
      353 GETTABLEKS                       R15 R15 K19 ["createElement"]
      355 GETUPVAL                         R16 15
      356 DUPTABLE                         R17 K103 [{["Size"], ["tag"] = "grow", ["fillBehavior"], ["layout"], ["selection"], ["scroll"], ["LayoutOrder"] = 2}]
      357 GETIMPORT                        R18 K66 [UDim2.fromScale]
      359 LOADN                            R19 1
      360 LOADN                            R20 0
      361 CALL                             R18 2 1
      362 SETTABLEKS                       R18 R17 K57 ["Size"]
      364 GETUPVAL                         R18 16
      365 GETTABLEKS                       R18 R18 K104 ["Fill"]
      367 SETTABLEKS                       R18 R17 K98 ["fillBehavior"]
      369 DUPTABLE                         R18 K106 [{"FillDirection"}]
      370 GETIMPORT                        R19 K109 [Enum.FillDirection.Vertical]
      372 SETTABLEKS                       R19 R18 K105 ["FillDirection"]
      374 SETTABLEKS                       R18 R17 K99 ["layout"]
      376 DUPTABLE                         R18 K112 [{["Selectable"] = True}]
      377 SETTABLEKS                       R18 R17 K100 ["selection"]
      379 DUPTABLE                         R18 K117 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection", "scrollBarVisibility"}]
      380 GETIMPORT                        R19 K120 [Enum.AutomaticSize.Y]
      382 SETTABLEKS                       R19 R18 K113 ["AutomaticCanvasSize"]
      384 GETIMPORT                        R19 K122 [UDim2.fromOffset]
      386 LOADN                            R20 0
      387 LOADN                            R21 0
      388 CALL                             R19 2 1
      389 SETTABLEKS                       R19 R18 K114 ["CanvasSize"]
      391 GETIMPORT                        R19 K123 [Enum.ScrollingDirection.Y]
      393 SETTABLEKS                       R19 R18 K115 ["ScrollingDirection"]
      395 GETUPVAL                         R19 17
      396 GETTABLEKS                       R19 R19 K124 ["Auto"]
      398 SETTABLEKS                       R19 R18 K116 ["scrollBarVisibility"]
      400 SETTABLEKS                       R18 R17 K101 ["scroll"]
      402 MOVE                             R18 R10
      403 CALL                             R15 3 1
      404 SETTABLEKS                       R15 R14 K76 ["MainScrollView"]
      406 GETUPVAL                         R15 3
      407 GETTABLEKS                       R15 R15 K19 ["createElement"]
      409 GETUPVAL                         R16 12
      410 DUPTABLE                         R17 K126 [{["variant"], ["orientation"], ["LayoutOrder"] = 3}]
      411 GETUPVAL                         R18 13
      412 GETTABLEKS                       R18 R18 K95 ["Default"]
      414 SETTABLEKS                       R18 R17 K92 ["variant"]
      416 GETUPVAL                         R18 14
      417 GETTABLEKS                       R18 R18 K96 ["Horizontal"]
      419 SETTABLEKS                       R18 R17 K93 ["orientation"]
      421 CALL                             R15 2 1
      422 SETTABLEKS                       R15 R14 K77 ["FooterDivider"]
      424 JUMPIFNOT                        R9 ; [+27]
      425 GETUPVAL                         R15 3
      426 GETTABLEKS                       R15 R15 K19 ["createElement"]
      428 GETUPVAL                         R16 4
      429 DUPTABLE                         R17 K131 [{["tag"] = "col size-full-0 auto-y padding-x-medium padding-top-small", ["testId"] = "aqv-legend", ["LayoutOrder"] = 4}]
      430 DUPTABLE                         R18 K133 [{"SeverityLegend"}]
      431 GETUPVAL                         R19 3
      432 GETTABLEKS                       R19 R19 K19 ["createElement"]
      434 GETUPVAL                         R20 8
      435 DUPTABLE                         R21 K135 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["Text"]}]
      436 GETTABLEKS                       R22 R0 K0 ["props"]
      438 GETTABLEKS                       R22 R22 K43 ["Localization"]
      440 LOADK                            R24 K40 ["Text"]
      441 LOADK                            R25 K132 ["SeverityLegend"]
      442 NAMECALL                         R22 R22 K45 ["getText"]
      444 CALL                             R22 3 1
      445 SETTABLEKS                       R22 R21 K40 ["Text"]
      447 CALL                             R19 2 1
      448 SETTABLEKS                       R19 R18 K132 ["SeverityLegend"]
      450 CALL                             R15 3 1
      451 JUMP                             ; [+1]
      452 LOADNIL                          R15
      453 SETTABLEKS                       R15 R14 K78 ["Legend"]
      455 GETUPVAL                         R15 3
      456 GETTABLEKS                       R15 R15 K19 ["createElement"]
      458 GETUPVAL                         R16 4
      459 DUPTABLE                         R17 K138 [{["tag"] = "row gap-small size-full-0 auto-y padding-x-medium padding-y-small", ["LayoutOrder"] = 5}]
      460 DUPTABLE                         R18 K141 [{"RunValidationButton", "CancelButton"}]
      461 GETUPVAL                         R19 3
      462 GETTABLEKS                       R19 R19 K19 ["createElement"]
      464 GETUPVAL                         R20 18
      465 DUPTABLE                         R21 K148 [{["text"], ["variant"], ["testId"] = "aqv-run-validation", ["onActivated"], ["isDisabled"], ["size"], ["height"], ["width"], ["fillBehavior"], ["LayoutOrder"] = 0}]
      466 GETTABLEKS                       R22 R0 K0 ["props"]
      468 GETTABLEKS                       R22 R22 K43 ["Localization"]
      470 LOADK                            R24 K40 ["Text"]
      471 LOADK                            R25 K149 ["RunValidation"]
      472 NAMECALL                         R22 R22 K45 ["getText"]
      474 CALL                             R22 3 1
      475 SETTABLEKS                       R22 R21 K142 ["text"]
      477 GETUPVAL                         R22 19
      478 GETTABLEKS                       R22 R22 K150 ["Emphasis"]
      480 SETTABLEKS                       R22 R21 K92 ["variant"]
      482 JUMPIFNOT                        R2 ; [+2]
      483 LOADNIL                          R22
      484 JUMP                             ; [+2]
      485 GETTABLEKS                       R22 R0 K151 ["openDialog"]
      487 SETTABLEKS                       R22 R21 K144 ["onActivated"]
      489 SETTABLEKS                       R2 R21 K145 ["isDisabled"]
      491 SETTABLEKS                       R7 R21 K25 ["size"]
      493 SETTABLEKS                       R8 R21 K146 ["height"]
      495 GETIMPORT                        R22 K13 [UDim.new]
      497 LOADN                            R23 1
      498 LOADN                            R24 0
      499 CALL                             R22 2 1
      500 SETTABLEKS                       R22 R21 K147 ["width"]
      502 GETUPVAL                         R22 16
      503 GETTABLEKS                       R22 R22 K152 ["Fit"]
      505 SETTABLEKS                       R22 R21 K98 ["fillBehavior"]
      507 CALL                             R19 2 1
      508 SETTABLEKS                       R19 R18 K139 ["RunValidationButton"]
      510 JUMPIFNOT                        R2 ; [+55]
      511 GETUPVAL                         R19 3
      512 GETTABLEKS                       R19 R19 K19 ["createElement"]
      514 GETUPVAL                         R20 18
      515 DUPTABLE                         R21 K154 [{["text"], ["variant"], ["testId"] = "aqv-cancel-validation", ["onActivated"], ["size"], ["height"], ["width"], ["fillBehavior"], ["LayoutOrder"] = 1}]
      516 JUMPIFNOT                        R6 ; [+11]
      517 GETTABLEKS                       R22 R0 K0 ["props"]
      519 GETTABLEKS                       R22 R22 K43 ["Localization"]
      521 LOADK                            R24 K155 ["Common"]
      522 LOADK                            R25 K156 ["Action"]
      523 LOADK                            R26 K157 ["Cancel"]
      524 NAMECALL                         R22 R22 K158 ["getProjectText"]
      526 CALL                             R22 4 1
      527 JUMP                             ; [+9]
      528 GETTABLEKS                       R22 R0 K0 ["props"]
      530 GETTABLEKS                       R22 R22 K43 ["Localization"]
      532 LOADK                            R24 K40 ["Text"]
      533 LOADK                            R25 K157 ["Cancel"]
      534 NAMECALL                         R22 R22 K45 ["getText"]
      536 CALL                             R22 3 1
      537 SETTABLEKS                       R22 R21 K142 ["text"]
      539 GETUPVAL                         R22 19
      540 GETTABLEKS                       R22 R22 K159 ["Standard"]
      542 SETTABLEKS                       R22 R21 K92 ["variant"]
      544 GETTABLEKS                       R22 R0 K160 ["cancelValidation"]
      546 SETTABLEKS                       R22 R21 K144 ["onActivated"]
      548 SETTABLEKS                       R7 R21 K25 ["size"]
      550 SETTABLEKS                       R8 R21 K146 ["height"]
      552 GETIMPORT                        R22 K13 [UDim.new]
      554 LOADN                            R23 0
      555 LOADN                            R24 80
      556 CALL                             R22 2 1
      557 SETTABLEKS                       R22 R21 K147 ["width"]
      559 GETUPVAL                         R22 16
      560 GETTABLEKS                       R22 R22 K152 ["Fit"]
      562 SETTABLEKS                       R22 R21 K98 ["fillBehavior"]
      564 CALL                             R19 2 1
      565 JUMP                             ; [+1]
      566 LOADNIL                          R19
      567 SETTABLEKS                       R19 R18 K140 ["CancelButton"]
      569 CALL                             R15 3 1
      570 SETTABLEKS                       R15 R14 K79 ["FooterButtons"]
      572 JUMPIFNOT                        R6 ; [+45]
      573 GETTABLEKS                       R16 R0 K5 ["state"]
      575 GETTABLEKS                       R16 R16 K161 ["IsDialogOpen"]
      577 JUMPIFNOT                        R16 ; [+40]
      578 GETUPVAL                         R15 3
      579 GETTABLEKS                       R15 R15 K19 ["createElement"]
      581 GETUPVAL                         R16 20
      582 DUPTABLE                         R17 K169 [{"models", "pendingAssetTypes", "bundleTypeItems", "buildDropdownItems", "onAssetTypeChanged", "onSubmit", "onCancel"}]
      583 GETTABLEKS                       R18 R0 K5 ["state"]
      585 GETTABLEKS                       R18 R18 K170 ["DialogModels"]
      587 SETTABLEKS                       R18 R17 K162 ["models"]
      589 GETTABLEKS                       R18 R0 K5 ["state"]
      591 GETTABLEKS                       R18 R18 K171 ["PendingAssetTypes"]
      593 SETTABLEKS                       R18 R17 K163 ["pendingAssetTypes"]
      595 GETTABLEKS                       R18 R0 K0 ["props"]
      597 GETTABLEKS                       R18 R18 K164 ["bundleTypeItems"]
      599 SETTABLEKS                       R18 R17 K164 ["bundleTypeItems"]
      601 GETUPVAL                         R18 21
      602 SETTABLEKS                       R18 R17 K165 ["buildDropdownItems"]
      604 GETTABLEKS                       R18 R0 K172 ["makeAssetTypeChangedHandler"]
      606 SETTABLEKS                       R18 R17 K166 ["onAssetTypeChanged"]
      608 GETTABLEKS                       R18 R0 K173 ["submitValidation"]
      610 SETTABLEKS                       R18 R17 K167 ["onSubmit"]
      612 GETTABLEKS                       R18 R0 K174 ["closeDialog"]
      614 SETTABLEKS                       R18 R17 K168 ["onCancel"]
      616 CALL                             R15 2 1
      617 JUMP                             ; [+1]
      618 LOADNIL                          R15
      619 SETTABLEKS                       R15 R14 K80 ["AssetTypeDialog"]
      621 JUMPIFNOT                        R6 ; [+2]
      622 LOADNIL                          R15
      623 JUMP                             ; [+51]
      624 GETUPVAL                         R15 3
      625 GETTABLEKS                       R15 R15 K19 ["createElement"]
      627 GETUPVAL                         R16 22
      628 DUPTABLE                         R17 K178 [{["visible"], ["models"], ["pendingAssetTypes"], ["bundleTypeItems"], ["buildDropdownItems"], ["onAssetTypeChanged"], ["onSubmit"], ["onCancel"], ["inline"], ["LayoutOrder"] = 6}]
      629 GETTABLEKS                       R18 R0 K5 ["state"]
      631 GETTABLEKS                       R18 R18 K161 ["IsDialogOpen"]
      633 SETTABLEKS                       R18 R17 K175 ["visible"]
      635 GETTABLEKS                       R18 R0 K5 ["state"]
      637 GETTABLEKS                       R18 R18 K170 ["DialogModels"]
      639 SETTABLEKS                       R18 R17 K162 ["models"]
      641 GETTABLEKS                       R18 R0 K5 ["state"]
      643 GETTABLEKS                       R18 R18 K171 ["PendingAssetTypes"]
      645 SETTABLEKS                       R18 R17 K163 ["pendingAssetTypes"]
      647 GETTABLEKS                       R18 R0 K0 ["props"]
      649 GETTABLEKS                       R18 R18 K164 ["bundleTypeItems"]
      651 SETTABLEKS                       R18 R17 K164 ["bundleTypeItems"]
      653 GETUPVAL                         R18 21
      654 SETTABLEKS                       R18 R17 K165 ["buildDropdownItems"]
      656 GETTABLEKS                       R18 R0 K172 ["makeAssetTypeChangedHandler"]
      658 SETTABLEKS                       R18 R17 K166 ["onAssetTypeChanged"]
      660 GETTABLEKS                       R18 R0 K173 ["submitValidation"]
      662 SETTABLEKS                       R18 R17 K167 ["onSubmit"]
      664 GETTABLEKS                       R18 R0 K174 ["closeDialog"]
      666 SETTABLEKS                       R18 R17 K168 ["onCancel"]
      668 GETTABLEKS                       R18 R0 K0 ["props"]
      670 GETTABLEKS                       R18 R18 K179 ["dialogInline"]
      672 SETTABLEKS                       R18 R17 K176 ["inline"]
      674 CALL                             R15 2 1
      675 SETTABLEKS                       R15 R14 K81 ["AssetTypeDialogWidget"]
      677 CALL                             R11 3 -1
      678 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetQualityValidation"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Bin"]
       11 GETTABLEKS                       R2 R2 K7 ["Common"]
       13 GETTABLEKS                       R2 R2 K8 ["defineLuaFlags"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R3 R1 K9 ["getFFlagEnableAssetQualityValidation"]
       18 CALL                             R3 0 1
       19 FASTCALL2K                       ASSERT R3 K10 ; [+4]
       21 LOADK                            R4 K10 ["ValidationPanel requires FFlagEnableAssetQualityValidation"]
       22 GETIMPORT                        R2 K12 [assert]
       24 CALL                             R2 2 0
       25 GETIMPORT                        R2 K5 [require]
       27 GETTABLEKS                       R3 R0 K13 ["Packages"]
       29 GETTABLEKS                       R3 R3 K14 ["React"]
       31 CALL                             R2 1 1
       32 GETIMPORT                        R3 K5 [require]
       34 GETTABLEKS                       R4 R0 K13 ["Packages"]
       36 GETTABLEKS                       R4 R4 K15 ["Framework"]
       38 CALL                             R3 1 1
       39 GETIMPORT                        R4 K5 [require]
       41 GETTABLEKS                       R5 R0 K13 ["Packages"]
       43 GETTABLEKS                       R5 R5 K16 ["Foundation"]
       45 CALL                             R4 1 1
       46 GETIMPORT                        R5 K5 [require]
       48 GETTABLEKS                       R6 R0 K13 ["Packages"]
       50 GETTABLEKS                       R6 R6 K17 ["Dash"]
       52 CALL                             R5 1 1
       53 GETTABLEKS                       R6 R5 K18 ["join"]
       55 GETTABLEKS                       R7 R3 K19 ["ContextServices"]
       57 GETTABLEKS                       R8 R7 K20 ["withContext"]
       59 GETTABLEKS                       R9 R4 K21 ["View"]
       61 GETTABLEKS                       R10 R4 K22 ["Text"]
       63 GETTABLEKS                       R11 R4 K23 ["Icon"]
       65 GETTABLEKS                       R12 R4 K24 ["Button"]
       67 GETTABLEKS                       R13 R4 K25 ["Loading"]
       69 GETTABLEKS                       R14 R4 K26 ["ScrollView"]
       71 GETTABLEKS                       R15 R4 K27 ["Enums"]
       73 GETTABLEKS                       R15 R15 K28 ["ButtonVariant"]
       75 GETTABLEKS                       R16 R4 K27 ["Enums"]
       77 GETTABLEKS                       R16 R16 K29 ["InputSize"]
       79 GETTABLEKS                       R17 R4 K27 ["Enums"]
       81 GETTABLEKS                       R17 R17 K30 ["IconSize"]
       83 GETTABLEKS                       R18 R4 K27 ["Enums"]
       85 GETTABLEKS                       R18 R18 K31 ["FillBehavior"]
       87 GETTABLEKS                       R19 R4 K27 ["Enums"]
       89 GETTABLEKS                       R19 R19 K32 ["ScrollBarVisibility"]
       91 GETTABLEKS                       R20 R4 K33 ["Divider"]
       93 GETTABLEKS                       R21 R4 K27 ["Enums"]
       95 GETTABLEKS                       R21 R21 K34 ["DividerVariant"]
       97 GETTABLEKS                       R22 R4 K27 ["Enums"]
       99 GETTABLEKS                       R22 R22 K35 ["Orientation"]
      101 GETIMPORT                        R23 K5 [require]
      103 GETTABLEKS                       R24 R0 K36 ["Src"]
      105 GETTABLEKS                       R24 R24 K37 ["Components"]
      107 GETTABLEKS                       R24 R24 K38 ["HeaderRow"]
      109 CALL                             R23 1 1
      110 GETIMPORT                        R24 K5 [require]
      112 GETTABLEKS                       R25 R0 K36 ["Src"]
      114 GETTABLEKS                       R25 R25 K37 ["Components"]
      116 GETTABLEKS                       R25 R25 K39 ["AssetTypeDialog"]
      118 CALL                             R24 1 1
      119 GETIMPORT                        R25 K5 [require]
      121 GETTABLEKS                       R26 R0 K36 ["Src"]
      123 GETTABLEKS                       R26 R26 K37 ["Components"]
      125 GETTABLEKS                       R26 R26 K40 ["DEPRECATED_AssetTypeDialog"]
      127 CALL                             R25 1 1
      128 GETIMPORT                        R26 K5 [require]
      130 GETTABLEKS                       R27 R0 K36 ["Src"]
      132 GETTABLEKS                       R27 R27 K41 ["Util"]
      134 GETTABLEKS                       R27 R27 K42 ["buildTreeItems"]
      136 CALL                             R26 1 1
      137 GETIMPORT                        R27 K5 [require]
      139 GETIMPORT                        R28 K1 [script]
      141 GETTABLEKS                       R28 R28 K43 ["ValidationRow"]
      143 CALL                             R27 1 1
      144 NEWTABLE                         R28 0 0
      146 NEWTABLE                         R29 0 0
      148 GETIMPORT                        R30 K46 [Enum.AssetType]
      150 NAMECALL                         R30 R30 K47 ["GetEnumItems"]
      152 CALL                             R30 1 3
      153 FORGPREP                         R30
      154 GETTABLEKS                       R35 R34 K48 ["Name"]
      156 JUMPIFEQKS                       R35 K49 ["Hat"] ; [+7]
      158 LOADN                            R38 -9
      159 NAMECALL                         R36 R35 K50 ["sub"]
      161 CALL                             R36 2 1
      162 JUMPIFNOTEQKS                    R36 K51 ["Accessory"] ; [+14]
      164 DUPTABLE                         R38 K54 [{"id", "text"}]
      165 GETTABLEKS                       R39 R34 K55 ["Value"]
      167 SETTABLEKS                       R39 R38 K52 ["id"]
      169 SETTABLEKS                       R35 R38 K53 ["text"]
      171 FASTCALL2                        TABLE_INSERT R29 R38 ; [+4]
      173 MOVE                             R37 R29
      174 GETIMPORT                        R36 K58 [table.insert]
      176 CALL                             R36 2 0
      177 FORGLOOP                         R30 2 ; [-24]
      179 GETIMPORT                        R30 K60 [table.sort]
      181 MOVE                             R31 R29
      182 DUPCLOSURE                       R32 K61 [PROTO_0]
      183 CALL                             R30 2 0
      184 MOVE                             R28 R29
      185 NEWTABLE                         R29 0 2
      187 DUPTABLE                         R30 K64 [{["id"] = "bundle:Body", ["text"] = "Body"}]
      188 DUPTABLE                         R31 K67 [{["id"] = "bundle:DynamicHead", ["text"] = "DynamicHead"}]
      189 SETLIST                          R29 R30 2 [1]
      191 NEWCLOSURE                       R30 P1
      192 CAPTURE                          VAL R29
      193 CAPTURE                          REF R28
      194 DUPCLOSURE                       R31 K68 [PROTO_3]
      195 DUPCLOSURE                       R32 K69 [PROTO_4]
      196 GETTABLEKS                       R33 R2 K70 ["PureComponent"]
      198 LOADK                            R35 K71 ["ValidationPanel"]
      199 NAMECALL                         R33 R33 K72 ["extend"]
      201 CALL                             R33 2 1
      202 DUPCLOSURE                       R34 K73 [PROTO_14]
      203 CAPTURE                          VAL R26
      204 CAPTURE                          VAL R1
      205 CAPTURE                          VAL R30
      206 CAPTURE                          VAL R5
      207 SETTABLEKS                       R34 R33 K74 ["init"]
      209 DUPCLOSURE                       R34 K75 [PROTO_15]
      210 CAPTURE                          VAL R26
      211 CAPTURE                          VAL R32
      212 SETTABLEKS                       R34 R33 K76 ["didUpdate"]
      214 DUPCLOSURE                       R34 K77 [PROTO_22]
      215 CAPTURE                          VAL R1
      216 CAPTURE                          VAL R16
      217 CAPTURE                          VAL R5
      218 CAPTURE                          VAL R2
      219 CAPTURE                          VAL R9
      220 CAPTURE                          VAL R13
      221 CAPTURE                          VAL R17
      222 CAPTURE                          VAL R11
      223 CAPTURE                          VAL R10
      224 CAPTURE                          VAL R27
      225 CAPTURE                          VAL R6
      226 CAPTURE                          VAL R23
      227 CAPTURE                          VAL R20
      228 CAPTURE                          VAL R21
      229 CAPTURE                          VAL R22
      230 CAPTURE                          VAL R14
      231 CAPTURE                          VAL R18
      232 CAPTURE                          VAL R19
      233 CAPTURE                          VAL R12
      234 CAPTURE                          VAL R15
      235 CAPTURE                          VAL R24
      236 CAPTURE                          VAL R30
      237 CAPTURE                          VAL R25
      238 SETTABLEKS                       R34 R33 K78 ["render"]
      240 MOVE                             R34 R8
      241 DUPTABLE                         R35 K83 [{"Localization", "Stylizer", "Mouse", "Plugin"}]
      242 GETTABLEKS                       R36 R7 K79 ["Localization"]
      244 SETTABLEKS                       R36 R35 K79 ["Localization"]
      246 GETTABLEKS                       R36 R7 K80 ["Stylizer"]
      248 SETTABLEKS                       R36 R35 K80 ["Stylizer"]
      250 GETTABLEKS                       R36 R7 K81 ["Mouse"]
      252 SETTABLEKS                       R36 R35 K81 ["Mouse"]
      254 GETTABLEKS                       R36 R7 K82 ["Plugin"]
      256 SETTABLEKS                       R36 R35 K82 ["Plugin"]
      258 CALL                             R34 1 1
      259 MOVE                             R35 R33
      260 CALL                             R34 1 1
      261 MOVE                             R33 R34
      262 CLOSEUPVALS                      R28
      263 RETURN                           R33 1
