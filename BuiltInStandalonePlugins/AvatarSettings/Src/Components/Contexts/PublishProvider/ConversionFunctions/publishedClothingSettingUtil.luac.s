PROTO_0:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["runFunctionForSettingKeys"]
        3 GETUPVAL                         R5 1
        4 MOVE                             R6 R0
        5 MOVE                             R7 R1
        6 LOADK                            R8 K1 ["clothing setting"]
        7 MOVE                             R9 R2
        8 MOVE                             R10 R3
        9 CALL                             R4 6 0
       10 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isEqual"]
        3 GETUPVAL                         R3 1
        4 MOVE                             R4 R0
        5 MOVE                             R5 R1
        6 LOADK                            R6 K1 ["clothing setting"]
        7 CALL                             R2 4 -1
        8 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getSetPublishedSettingNonAssetIdValuesFunction"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 LOADK                            R5 K1 ["clothing setting"]
        6 CALL                             R2 3 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["getSetPublishedSettingAssetIdValuesFunction"]
       10 MOVE                             R4 R0
       11 MOVE                             R5 R1
       12 LOADK                            R6 K1 ["clothing setting"]
       13 CALL                             R3 3 1
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K3 ["runFunctionForSettingKeys"]
       17 GETUPVAL                         R5 1
       18 MOVE                             R6 R0
       19 MOVE                             R7 R1
       20 LOADK                            R8 K1 ["clothing setting"]
       21 MOVE                             R9 R2
       22 MOVE                             R10 R3
       23 CALL                             R4 6 0
       24 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETUPVAL                         R3 1
        4 GETTABLEN                        R4 R1 1
        5 GETTABLE                         R2 R3 R4
        6 GETTABLEKS                       R2 R2 K0 ["writeOwnValues"]
        8 JUMPIFNOT                        R2 ; [+2]
        9 LOADNIL                          R2
       10 RETURN                           R2 1
       11 GETUPVAL                         R3 1
       12 GETTABLE                         R2 R3 R0
       13 GETTABLEKS                       R2 R2 K0 ["writeOwnValues"]
       15 JUMPIF                           R2 ; [+4]
       16 GETUPVAL                         R3 2
       17 MOVE                             R4 R0
       18 CALL                             R3 1 -1
       19 RETURN                           R3 -1
       20 GETUPVAL                         R4 3
       21 GETTABLE                         R3 R4 R0
       22 MOVE                             R4 R2
       23 GETTABLEKS                       R5 R3 K1 ["assetId"]
       25 GETTABLEKS                       R6 R3 K2 ["enabled"]
       27 CALL                             R4 2 0
       28 LOADNIL                          R4
       29 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getSetSettingNonAssetIdValuesFunction"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 LOADK                            R5 K1 ["clothing setting"]
        6 CALL                             R2 3 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["getSetSettingAssetIdValuesFunction"]
       10 MOVE                             R4 R0
       11 MOVE                             R5 R1
       12 LOADK                            R6 K1 ["clothing setting"]
       13 CALL                             R3 3 1
       14 GETUPVAL                         R4 1
       15 CALL                             R4 0 1
       16 JUMPIFNOT                        R4 ; [+6]
       17 MOVE                             R4 R3
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R4
       22 CAPTURE                          VAL R1
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K3 ["runFunctionForSettingKeys"]
       26 GETUPVAL                         R6 3
       27 MOVE                             R7 R0
       28 MOVE                             R8 R1
       29 LOADK                            R9 K1 ["clothing setting"]
       30 MOVE                             R10 R2
       31 MOVE                             R11 R3
       32 CALL                             R5 6 0
       33 RETURN                           R0 0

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
       22 GETTABLEKS                       R3 R3 K9 ["ClothingCategorySettings"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K10 ["Components"]
       31 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       33 GETTABLEKS                       R4 R4 K12 ["PublishProvider"]
       35 GETTABLEKS                       R4 R4 K13 ["PublishedSettingsTypes"]
       37 CALL                             R3 1 1
       38 GETIMPORT                        R4 K5 [require]
       40 GETTABLEKS                       R5 R0 K6 ["Src"]
       42 GETTABLEKS                       R5 R5 K10 ["Components"]
       44 GETTABLEKS                       R5 R5 K11 ["Contexts"]
       46 GETTABLEKS                       R5 R5 K12 ["PublishProvider"]
       48 GETTABLEKS                       R5 R5 K14 ["ConversionFunctions"]
       50 GETTABLEKS                       R5 R5 K15 ["TableKeys"]
       52 CALL                             R4 1 1
       53 GETIMPORT                        R5 K5 [require]
       55 GETTABLEKS                       R6 R0 K6 ["Src"]
       57 GETTABLEKS                       R6 R6 K16 ["Flags"]
       59 GETTABLEKS                       R6 R6 K17 ["getFFlagAvatarSettingsClothingSyncKeepsSiblings"]
       61 CALL                             R5 1 1
       62 GETIMPORT                        R6 K5 [require]
       64 GETTABLEKS                       R7 R0 K6 ["Src"]
       66 GETTABLEKS                       R7 R7 K10 ["Components"]
       68 GETTABLEKS                       R7 R7 K11 ["Contexts"]
       70 GETTABLEKS                       R7 R7 K12 ["PublishProvider"]
       72 GETTABLEKS                       R7 R7 K14 ["ConversionFunctions"]
       74 GETTABLEKS                       R7 R7 K18 ["conversionUtil"]
       76 CALL                             R6 1 1
       77 NEWTABLE                         R7 4 0
       79 NEWTABLE                         R8 0 0
       81 MOVE                             R9 R2
       82 LOADNIL                          R10
       83 LOADNIL                          R11
       84 FORGPREP                         R9
       85 NEWTABLE                         R14 0 0
       87 GETTABLEKS                       R15 R13 K19 ["children"]
       89 LOADNIL                          R16
       90 LOADNIL                          R17
       91 FORGPREP                         R15
       92 GETTABLEKS                       R22 R19 K20 ["stateTableString"]
       94 FASTCALL2                        TABLE_INSERT R14 R22 ; [+4]
       96 MOVE                             R21 R14
       97 GETIMPORT                        R20 K23 [table.insert]
       99 CALL                             R20 2 0
      100 FORGLOOP                         R15 2 ; [-9]
      102 GETTABLEKS                       R15 R13 K20 ["stateTableString"]
      104 SETTABLE                         R14 R8 R15
      105 FORGLOOP                         R9 2 ; [-21]
      107 DUPTABLE                         R9 K26 [{"nonAssetIdSettingKeys", "assetIdSettingKeys"}]
      108 GETTABLEKS                       R10 R4 K27 ["clothingSettingKeys"]
      110 SETTABLEKS                       R10 R9 K24 ["nonAssetIdSettingKeys"]
      112 GETTABLEKS                       R10 R4 K28 ["clothingSettingAssetIdKeys"]
      114 SETTABLEKS                       R10 R9 K25 ["assetIdSettingKeys"]
      116 DUPCLOSURE                       R10 K29 [PROTO_0]
      117 CAPTURE                          VAL R6
      118 CAPTURE                          VAL R9
      119 DUPCLOSURE                       R11 K30 [PROTO_1]
      120 CAPTURE                          VAL R6
      121 CAPTURE                          VAL R9
      122 SETTABLEKS                       R11 R7 K31 ["isEqual"]
      124 DUPCLOSURE                       R11 K32 [PROTO_2]
      125 CAPTURE                          VAL R6
      126 CAPTURE                          VAL R9
      127 SETTABLEKS                       R11 R7 K33 ["setPublishedClothingSetting"]
      129 DUPCLOSURE                       R11 K34 [PROTO_4]
      130 CAPTURE                          VAL R6
      131 CAPTURE                          VAL R5
      132 CAPTURE                          VAL R8
      133 CAPTURE                          VAL R9
      134 SETTABLEKS                       R11 R7 K35 ["setUnpublishedClothingSetting"]
      136 RETURN                           R7 1
