MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["BridgingFiles"]
       15 GETTABLEKS                       R2 R2 K9 ["AssetDmFiles"]
       17 GETTABLEKS                       R2 R2 K10 ["assetDmTypes"]
       19 CALL                             R1 1 1
       20 GETIMPORT                        R2 K5 [require]
       22 GETTABLEKS                       R3 R0 K6 ["Src"]
       24 GETTABLEKS                       R3 R3 K11 ["Flags"]
       26 GETTABLEKS                       R3 R3 K12 ["getEngineFeatureAvatarSettingsClothingEditorLayering"]
       28 CALL                             R2 1 1
       29 GETIMPORT                        R3 K5 [require]
       31 GETTABLEKS                       R4 R0 K6 ["Src"]
       33 GETTABLEKS                       R4 R4 K7 ["Util"]
       35 GETTABLEKS                       R4 R4 K13 ["InvokeKeys"]
       37 CALL                             R3 1 1
       38 NEWTABLE                         R4 0 2
       40 DUPTABLE                         R5 K20 [{["stateTableString"] = "customClothingTShirtSetting", ["assetType"], ["invokeKeys"], ["ruleProperty"] = "CustomTShirtAccessory"}]
       41 GETIMPORT                        R6 K24 [Enum.AssetType.TShirtAccessory]
       43 SETTABLEKS                       R6 R5 K16 ["assetType"]
       45 GETTABLEKS                       R6 R3 K25 ["customClothingTopsSetting"]
       47 GETTABLEKS                       R6 R6 K26 ["tshirt"]
       49 SETTABLEKS                       R6 R5 K17 ["invokeKeys"]
       51 DUPTABLE                         R6 K29 [{["stateTableString"] = "customClothingShirtSetting", ["assetType"], ["invokeKeys"], ["ruleProperty"] = "CustomShirtAccessory"}]
       52 GETIMPORT                        R7 K31 [Enum.AssetType.ShirtAccessory]
       54 SETTABLEKS                       R7 R6 K16 ["assetType"]
       56 GETTABLEKS                       R7 R3 K25 ["customClothingTopsSetting"]
       58 GETTABLEKS                       R7 R7 K32 ["shirt"]
       60 SETTABLEKS                       R7 R6 K17 ["invokeKeys"]
       62 SETLIST                          R4 R5 2 [1]
       64 NEWTABLE                         R5 0 1
       66 DUPTABLE                         R6 K35 [{["stateTableString"] = "customClothingJacketSetting", ["assetType"], ["invokeKeys"], ["ruleProperty"] = "CustomJacketAccessory"}]
       67 GETIMPORT                        R7 K37 [Enum.AssetType.JacketAccessory]
       69 SETTABLEKS                       R7 R6 K16 ["assetType"]
       71 GETTABLEKS                       R7 R3 K38 ["customClothingOuterwearSetting"]
       73 GETTABLEKS                       R7 R7 K39 ["jacket"]
       75 SETTABLEKS                       R7 R6 K17 ["invokeKeys"]
       77 SETLIST                          R5 R6 1 [1]
       79 DUPTABLE                         R6 K42 [{["stateTableString"] = "customClothingSweaterSetting", ["assetType"], ["invokeKeys"], ["ruleProperty"] = "CustomSweaterAccessory"}]
       80 GETIMPORT                        R7 K44 [Enum.AssetType.SweaterAccessory]
       82 SETTABLEKS                       R7 R6 K16 ["assetType"]
       84 GETTABLEKS                       R7 R3 K38 ["customClothingOuterwearSetting"]
       86 GETTABLEKS                       R7 R7 K45 ["sweater"]
       88 SETTABLEKS                       R7 R6 K17 ["invokeKeys"]
       90 MOVE                             R7 R2
       91 CALL                             R7 0 1
       92 JUMPIFNOT                        R7 ; [+8]
       93 FASTCALL2                        TABLE_INSERT R4 R6 ; [+5]
       95 MOVE                             R8 R4
       96 MOVE                             R9 R6
       97 GETIMPORT                        R7 K48 [table.insert]
       99 CALL                             R7 2 0
      100 JUMP                             ; [+7]
      101 FASTCALL2                        TABLE_INSERT R5 R6 ; [+5]
      103 MOVE                             R8 R5
      104 MOVE                             R9 R6
      105 GETIMPORT                        R7 K48 [table.insert]
      107 CALL                             R7 2 0
      108 NEWTABLE                         R7 0 3
      110 DUPTABLE                         R8 K50 [{["stateTableString"] = "customClothingTopsSetting", ["children"]}]
      111 SETTABLEKS                       R4 R8 K49 ["children"]
      113 DUPTABLE                         R9 K51 [{["stateTableString"] = "customClothingOuterwearSetting", ["children"]}]
      114 SETTABLEKS                       R5 R9 K49 ["children"]
      116 DUPTABLE                         R10 K53 [{["stateTableString"] = "customClothingBottomsSetting", ["children"]}]
      117 NEWTABLE                         R11 0 3
      119 DUPTABLE                         R12 K56 [{["stateTableString"] = "customClothingPantsSetting", ["assetType"], ["invokeKeys"], ["ruleProperty"] = "CustomPantsAccessory"}]
      120 GETIMPORT                        R13 K58 [Enum.AssetType.PantsAccessory]
      122 SETTABLEKS                       R13 R12 K16 ["assetType"]
      124 GETTABLEKS                       R13 R3 K52 ["customClothingBottomsSetting"]
      126 GETTABLEKS                       R13 R13 K59 ["pants"]
      128 SETTABLEKS                       R13 R12 K17 ["invokeKeys"]
      130 DUPTABLE                         R13 K62 [{["stateTableString"] = "customClothingShortsSetting", ["assetType"], ["invokeKeys"], ["ruleProperty"] = "CustomShortsAccessory"}]
      131 GETIMPORT                        R14 K64 [Enum.AssetType.ShortsAccessory]
      133 SETTABLEKS                       R14 R13 K16 ["assetType"]
      135 GETTABLEKS                       R14 R3 K52 ["customClothingBottomsSetting"]
      137 GETTABLEKS                       R14 R14 K65 ["shorts"]
      139 SETTABLEKS                       R14 R13 K17 ["invokeKeys"]
      141 DUPTABLE                         R14 K68 [{["stateTableString"] = "customClothingDressSkirtSetting", ["assetType"], ["invokeKeys"], ["ruleProperty"] = "CustomDressSkirtAccessory"}]
      142 GETIMPORT                        R15 K70 [Enum.AssetType.DressSkirtAccessory]
      144 SETTABLEKS                       R15 R14 K16 ["assetType"]
      146 GETTABLEKS                       R15 R3 K52 ["customClothingBottomsSetting"]
      148 GETTABLEKS                       R15 R15 K71 ["dressSkirt"]
      150 SETTABLEKS                       R15 R14 K17 ["invokeKeys"]
      152 SETLIST                          R11 R12 3 [1]
      154 SETTABLEKS                       R11 R10 K49 ["children"]
      156 SETLIST                          R7 R8 3 [1]
      158 RETURN                           R7 1
