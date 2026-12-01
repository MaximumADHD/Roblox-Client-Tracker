MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 GETTABLEKS                       R2 R2 K8 ["getEngineFeatureAvatarSettingsClothingEditorLayering"]
       15 CALL                             R1 1 1
       16 DUPTABLE                         R2 K39 [{["MIN_SEGMENTEDBUTTON_WIDTH"] = 423, ["MODESELECTOR_SIDE_MARGIN"] = 24, ["STANDARD_HEIGHT"] = 28, ["STANDARD_IMAGE_SIZE"] = 24, ["TITLED_FRAME_TEXT_MIN_WIDTH"] = 110, ["DEFAULT_HOVERTEXTBOX_MAX_WIDTH"] = 200, ["INVALID_ASSETID"] = 0, ["ANIMATIONID_PREFIX"] = "rbxassetid://", ["CATEGORYLIST_ITEM_HEIGHT"] = 36, ["SETTINGS_CONTENT_SIZE"], ["BODYSCALECUSTOMHEIGHT_MINVALUE"] = 2, ["BODYSCALECUSTOMHEIGHT_SLIDERMAXVALUE"] = 10, ["BODYSCALECUSTOMHEIGHT_MAXVALUE"] = 25, ["CUSTOM_BUILD_PERCENT_LIMITS"], ["MENU_BAR_HEIGHT"] = 44, ["TopsAssetSelectorExpectedAssetType"], ["OuterwearAssetSelectorExpectedAssetType"], ["BottomsAssetSelectorExpectedAssetType"]}]
       17 GETIMPORT                        R3 K42 [UDim2.fromScale]
       19 LOADN                            R4 1
       20 LOADN                            R5 1
       21 CALL                             R3 2 1
       22 SETTABLEKS                       R3 R2 K26 ["SETTINGS_CONTENT_SIZE"]
       24 DUPTABLE                         R3 K48 [{"bodyBuildCustomHeight", "bodyBuildCustomWidth", "bodyBuildCustomHead", "bodyBuildCustomBodyType", "bodyBuildCustomProportions"}]
       25 DUPTABLE                         R4 K53 [{["min"] = 90, ["max"] = 105}]
       26 SETTABLEKS                       R4 R3 K43 ["bodyBuildCustomHeight"]
       28 DUPTABLE                         R4 K56 [{["min"] = 70, ["max"] = 100}]
       29 SETTABLEKS                       R4 R3 K44 ["bodyBuildCustomWidth"]
       31 DUPTABLE                         R4 K58 [{["min"] = 95, ["max"] = 100}]
       32 SETTABLEKS                       R4 R3 K45 ["bodyBuildCustomHead"]
       34 DUPTABLE                         R4 K59 [{["min"] = 0, ["max"] = 100}]
       35 SETTABLEKS                       R4 R3 K46 ["bodyBuildCustomBodyType"]
       37 DUPTABLE                         R4 K59 [{["min"] = 0, ["max"] = 100}]
       38 SETTABLEKS                       R4 R3 K47 ["bodyBuildCustomProportions"]
       40 SETTABLEKS                       R3 R2 K33 ["CUSTOM_BUILD_PERCENT_LIMITS"]
       42 NEWTABLE                         R3 0 2
       44 GETIMPORT                        R4 K63 [Enum.AssetType.TShirtAccessory]
       46 GETIMPORT                        R5 K65 [Enum.AssetType.ShirtAccessory]
       48 SETLIST                          R3 R4 2 [1]
       50 SETTABLEKS                       R3 R2 K36 ["TopsAssetSelectorExpectedAssetType"]
       52 NEWTABLE                         R3 0 2
       54 GETIMPORT                        R4 K67 [Enum.AssetType.JacketAccessory]
       56 GETIMPORT                        R5 K69 [Enum.AssetType.SweaterAccessory]
       58 SETLIST                          R3 R4 2 [1]
       60 SETTABLEKS                       R3 R2 K37 ["OuterwearAssetSelectorExpectedAssetType"]
       62 NEWTABLE                         R3 0 3
       64 GETIMPORT                        R4 K71 [Enum.AssetType.PantsAccessory]
       66 GETIMPORT                        R5 K73 [Enum.AssetType.ShortsAccessory]
       68 GETIMPORT                        R6 K75 [Enum.AssetType.DressSkirtAccessory]
       70 SETLIST                          R3 R4 3 [1]
       72 SETTABLEKS                       R3 R2 K38 ["BottomsAssetSelectorExpectedAssetType"]
       74 MOVE                             R3 R1
       75 CALL                             R3 0 1
       76 JUMPIFNOT                        R3 ; [+20]
       77 NEWTABLE                         R3 0 3
       79 GETIMPORT                        R4 K63 [Enum.AssetType.TShirtAccessory]
       81 GETIMPORT                        R5 K65 [Enum.AssetType.ShirtAccessory]
       83 GETIMPORT                        R6 K69 [Enum.AssetType.SweaterAccessory]
       85 SETLIST                          R3 R4 3 [1]
       87 SETTABLEKS                       R3 R2 K36 ["TopsAssetSelectorExpectedAssetType"]
       89 NEWTABLE                         R3 0 1
       91 GETIMPORT                        R4 K67 [Enum.AssetType.JacketAccessory]
       93 SETLIST                          R3 R4 1 [1]
       95 SETTABLEKS                       R3 R2 K37 ["OuterwearAssetSelectorExpectedAssetType"]
       97 GETIMPORT                        R3 K77 [UDim2.fromOffset]
       99 LOADN                            R4 144
      100 GETTABLEKS                       R5 R2 K24 ["CATEGORYLIST_ITEM_HEIGHT"]
      102 CALL                             R3 2 1
      103 SETTABLEKS                       R3 R2 K78 ["EXPANDED_CATEGORYLIST_ITEM_SIZE"]
      105 GETIMPORT                        R3 K77 [UDim2.fromOffset]
      107 LOADN                            R4 40
      108 GETTABLEKS                       R5 R2 K24 ["CATEGORYLIST_ITEM_HEIGHT"]
      110 CALL                             R3 2 1
      111 SETTABLEKS                       R3 R2 K79 ["COLLAPSED_CATEGORYLIST_ITEM_SIZE"]
      113 RETURN                           R2 1
