PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R2
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETUPVAL                         R9 0
        7 LOADB                            R10 0
        8 LOADN                            R11 0
        9 GETUPVAL                         R12 1
       10 MOVE                             R13 R0
       11 GETTABLEKS                       R14 R8 K0 ["invokeKeys"]
       13 CALL                             R12 2 -1
       14 CALL                             R9 -1 1
       15 DUPTABLE                         R12 K3 [{"assetIdSetting", "assetType"}]
       16 SETTABLEKS                       R9 R12 K1 ["assetIdSetting"]
       18 GETTABLEKS                       R13 R8 K2 ["assetType"]
       20 SETTABLEKS                       R13 R12 K2 ["assetType"]
       22 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       24 MOVE                             R11 R3
       25 GETIMPORT                        R10 K6 [table.insert]
       27 CALL                             R10 2 0
       28 FORGLOOP                         R4 2 ; [-23]
       30 GETUPVAL                         R4 0
       31 LOADB                            R5 0
       32 LOADN                            R6 0
       33 CALL                             R4 2 1
       34 GETUPVAL                         R5 2
       35 GETTABLEKS                       R5 R5 K7 ["generateCategoryAssetIdSetting"]
       37 MOVE                             R6 R4
       38 MOVE                             R7 R3
       39 CALL                             R5 2 2
       40 GETUPVAL                         R7 3
       41 DUPTABLE                         R8 K10 [{"enabled", "assetId"}]
       42 DUPTABLE                         R9 K13 [{"value", "set"}]
       43 GETTABLEKS                       R10 R4 K8 ["enabled"]
       45 GETTABLEKS                       R10 R10 K11 ["value"]
       47 SETTABLEKS                       R10 R9 K11 ["value"]
       49 SETTABLEKS                       R5 R9 K12 ["set"]
       51 SETTABLEKS                       R9 R8 K8 ["enabled"]
       53 DUPTABLE                         R9 K13 [{"value", "set"}]
       54 GETTABLEKS                       R10 R4 K9 ["assetId"]
       56 GETTABLEKS                       R10 R10 K11 ["value"]
       58 SETTABLEKS                       R10 R9 K11 ["value"]
       60 SETTABLEKS                       R6 R9 K12 ["set"]
       62 SETTABLEKS                       R9 R8 K9 ["assetId"]
       64 SETTABLE                         R8 R7 R1
       65 GETUPVAL                         R7 4
       66 CALL                             R7 0 1
       67 JUMPIFNOT                        R7 ; [+7]
       68 GETUPVAL                         R7 2
       69 GETTABLEKS                       R7 R7 K14 ["addSnapshotSetter"]
       71 GETUPVAL                         R9 3
       72 GETTABLE                         R8 R9 R1
       73 MOVE                             R9 R4
       74 CALL                             R7 2 0
       75 GETUPVAL                         R7 5
       76 GETTABLEKS                       R7 R7 K15 ["useRef"]
       78 LOADNIL                          R8
       79 CALL                             R7 1 1
       80 GETUPVAL                         R8 6
       81 CALL                             R8 0 1
       82 JUMPIFNOT                        R8 ; [+11]
       83 DUPTABLE                         R9 K19 [{"categorySetting", "rawCategorySetting", "childSettings"}]
       84 GETUPVAL                         R11 3
       85 GETTABLE                         R10 R11 R1
       86 SETTABLEKS                       R10 R9 K16 ["categorySetting"]
       88 SETTABLEKS                       R4 R9 K17 ["rawCategorySetting"]
       90 SETTABLEKS                       R3 R9 K18 ["childSettings"]
       92 SETTABLEKS                       R9 R7 K20 ["current"]
       94 MOVE                             R9 R2
       95 LOADNIL                          R10
       96 LOADNIL                          R11
       97 FORGPREP                         R9
       98 GETUPVAL                         R14 3
       99 GETTABLEKS                       R15 R13 K21 ["stateTableString"]
      101 GETUPVAL                         R16 2
      102 GETTABLEKS                       R16 R16 K22 ["generateCategoryChildAssetIdSetter"]
      104 GETTABLE                         R17 R3 R12
      105 GETTABLEKS                       R17 R17 K1 ["assetIdSetting"]
      107 GETUPVAL                         R19 3
      108 GETTABLE                         R18 R19 R1
      109 GETTABLEKS                       R19 R13 K2 ["assetType"]
      111 GETTABLEKS                       R19 R19 K23 ["Value"]
      113 MOVE                             R20 R5
      114 JUMPIFNOT                        R8 ; [+7]
      115 GETUPVAL                         R21 2
      116 GETTABLEKS                       R21 R21 K24 ["generateChildOwnSetters"]
      118 MOVE                             R22 R7
      119 MOVE                             R23 R12
      120 CALL                             R21 2 1
      121 JUMP                             ; [+1]
      122 LOADNIL                          R21
      123 CALL                             R16 5 1
      124 SETTABLE                         R16 R14 R15
      125 FORGLOOP                         R9 2 ; [-28]
      127 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["PlayerSettingPresetValues"]
        3 NEWTABLE                         R2 8 0
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          VAL R2
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 GETUPVAL                         R4 7
       14 GETTABLEKS                       R5 R1 K1 ["clothingScaleSetting"]
       16 GETUPVAL                         R6 8
       17 MOVE                             R7 R0
       18 GETUPVAL                         R8 9
       19 GETTABLEKS                       R8 R8 K1 ["clothingScaleSetting"]
       21 CALL                             R6 2 -1
       22 CALL                             R4 -1 1
       23 SETTABLEKS                       R4 R2 K1 ["clothingScaleSetting"]
       25 GETUPVAL                         R4 7
       26 LOADK                            R5 K2 [{100, 200, 100}]
       27 GETUPVAL                         R6 8
       28 MOVE                             R7 R0
       29 GETUPVAL                         R8 9
       30 GETTABLEKS                       R8 R8 K3 ["clothingScaleLimitBoundsSetting"]
       32 CALL                             R6 2 -1
       33 CALL                             R4 -1 1
       34 SETTABLEKS                       R4 R2 K3 ["clothingScaleLimitBoundsSetting"]
       36 GETUPVAL                         R4 7
       37 GETTABLEKS                       R5 R1 K4 ["customClothingSetting"]
       39 GETUPVAL                         R6 8
       40 MOVE                             R7 R0
       41 GETUPVAL                         R8 9
       42 GETTABLEKS                       R8 R8 K4 ["customClothingSetting"]
       44 CALL                             R6 2 -1
       45 CALL                             R4 -1 1
       46 SETTABLEKS                       R4 R2 K4 ["customClothingSetting"]
       48 GETUPVAL                         R4 10
       49 LOADNIL                          R5
       50 LOADNIL                          R6
       51 FORGPREP                         R4
       52 MOVE                             R9 R3
       53 MOVE                             R10 R0
       54 GETTABLEKS                       R11 R8 K5 ["stateTableString"]
       56 GETTABLEKS                       R12 R8 K6 ["children"]
       58 CALL                             R9 3 0
       59 FORGLOOP                         R4 2 ; [-8]
       61 GETUPVAL                         R4 1
       62 LOADB                            R5 0
       63 LOADN                            R6 0
       64 GETUPVAL                         R7 2
       65 MOVE                             R8 R0
       66 GETUPVAL                         R9 9
       67 GETTABLEKS                       R9 R9 K7 ["customClothingLeftShoesSetting"]
       69 CALL                             R7 2 -1
       70 CALL                             R4 -1 1
       71 SETTABLEKS                       R4 R2 K7 ["customClothingLeftShoesSetting"]
       73 GETUPVAL                         R4 1
       74 LOADB                            R5 0
       75 LOADN                            R6 0
       76 GETUPVAL                         R7 2
       77 MOVE                             R8 R0
       78 GETUPVAL                         R9 9
       79 GETTABLEKS                       R9 R9 K8 ["customClothingRightShoesSetting"]
       81 CALL                             R7 2 -1
       82 CALL                             R4 -1 1
       83 SETTABLEKS                       R4 R2 K8 ["customClothingRightShoesSetting"]
       85 GETUPVAL                         R4 1
       86 LOADB                            R5 0
       87 LOADN                            R6 0
       88 GETUPVAL                         R7 2
       89 MOVE                             R8 R0
       90 GETUPVAL                         R9 9
       91 GETTABLEKS                       R9 R9 K9 ["customClothingClassicShirtsSetting"]
       93 CALL                             R7 2 -1
       94 CALL                             R4 -1 1
       95 SETTABLEKS                       R4 R2 K9 ["customClothingClassicShirtsSetting"]
       97 GETUPVAL                         R4 1
       98 LOADB                            R5 0
       99 LOADN                            R6 0
      100 GETUPVAL                         R7 2
      101 MOVE                             R8 R0
      102 GETUPVAL                         R9 9
      103 GETTABLEKS                       R9 R9 K10 ["customClothingClassicTShirtsSetting"]
      105 CALL                             R7 2 -1
      106 CALL                             R4 -1 1
      107 SETTABLEKS                       R4 R2 K10 ["customClothingClassicTShirtsSetting"]
      109 GETUPVAL                         R4 1
      110 LOADB                            R5 0
      111 LOADN                            R6 0
      112 GETUPVAL                         R7 2
      113 MOVE                             R8 R0
      114 GETUPVAL                         R9 9
      115 GETTABLEKS                       R9 R9 K11 ["customClothingClassicPantsSetting"]
      117 CALL                             R7 2 -1
      118 CALL                             R4 -1 1
      119 SETTABLEKS                       R4 R2 K11 ["customClothingClassicPantsSetting"]
      121 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AvatarPresetValues"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Util"]
       22 GETTABLEKS                       R3 R3 K9 ["AvatarSettingsProviderTypes"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K7 ["Util"]
       31 GETTABLEKS                       R4 R4 K10 ["ClothingCategorySettings"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Packages"]
       38 GETTABLEKS                       R5 R5 K12 ["React"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Src"]
       45 GETTABLEKS                       R6 R6 K7 ["Util"]
       47 GETTABLEKS                       R6 R6 K13 ["assetIdSettingUtil"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Src"]
       54 GETTABLEKS                       R7 R7 K14 ["Flags"]
       56 GETTABLEKS                       R7 R7 K15 ["getFFlagAvatarSettingsClothingSyncKeepsSiblings"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Src"]
       63 GETTABLEKS                       R8 R8 K14 ["Flags"]
       65 GETTABLEKS                       R8 R8 K16 ["getFFlagAvatarSettingsSyncPublishedSnapshot"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K6 ["Src"]
       72 GETTABLEKS                       R9 R9 K7 ["Util"]
       74 GETTABLEKS                       R9 R9 K17 ["InvokeKeys"]
       76 CALL                             R8 1 1
       77 GETIMPORT                        R9 K5 [require]
       79 GETTABLEKS                       R10 R0 K6 ["Src"]
       81 GETTABLEKS                       R10 R10 K7 ["Util"]
       83 GETTABLEKS                       R10 R10 K18 ["settingUtil"]
       85 CALL                             R9 1 1
       86 GETTABLEKS                       R10 R9 K19 ["useSetting"]
       88 GETTABLEKS                       R11 R5 K20 ["useAssetIdSetting"]
       90 GETTABLEKS                       R12 R9 K21 ["createInvokeArgs"]
       92 GETTABLEKS                       R13 R5 K22 ["createAssetIdSettingInvokeArgs"]
       94 DUPCLOSURE                       R14 K23 [PROTO_1]
       95 CAPTURE                          VAL R1
       96 CAPTURE                          VAL R11
       97 CAPTURE                          VAL R13
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R4
      101 CAPTURE                          VAL R6
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R12
      104 CAPTURE                          VAL R8
      105 CAPTURE                          VAL R3
      106 RETURN                           R14 1
