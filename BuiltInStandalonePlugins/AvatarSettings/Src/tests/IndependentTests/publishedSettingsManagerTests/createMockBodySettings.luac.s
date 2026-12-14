PROTO_0:
        0 DUPTABLE                         R0 K19 [{"bodyScaleSetting", "bodyScaleCustomHeightSetMinMax", "bodyScaleCustomHeight", "bodyAppearanceSetting", "bodyAppearanceCustomPartsHead", "bodyAppearanceCustomPartsMood", "bodyAppearanceCustomPartsEyebrow", "bodyAppearanceCustomPartsEyelash", "bodyAppearanceCustomPartsTorso", "bodyAppearanceCustomPartsLeftArm", "bodyAppearanceCustomPartsRightArm", "bodyAppearanceCustomPartsLeftLeg", "bodyAppearanceCustomPartsRightLeg", "bodyBuildSetting", "bodyBuildCustomHeight", "bodyBuildCustomWidth", "bodyBuildCustomHead", "bodyBuildCustomBodyType", "bodyBuildCustomProportions"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
        4 GETIMPORT                        R2 K24 [Enum.AvatarSettingsScaleMode.PlayerChoice]
        6 CALL                             R1 1 1
        7 SETTABLEKS                       R1 R0 K0 ["bodyScaleSetting"]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
       12 LOADB                            R2 0
       13 CALL                             R1 1 1
       14 SETTABLEKS                       R1 R0 K1 ["bodyScaleCustomHeightSetMinMax"]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
       19 GETIMPORT                        R2 K27 [NumberRange.new]
       21 LOADN                            R3 6
       22 LOADN                            R4 6
       23 CALL                             R2 2 -1
       24 CALL                             R1 -1 1
       25 SETTABLEKS                       R1 R0 K2 ["bodyScaleCustomHeight"]
       27 GETUPVAL                         R1 0
       28 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
       30 GETIMPORT                        R2 K29 [Enum.AvatarSettingsAppearanceMode.PlayerChoice]
       32 CALL                             R1 1 1
       33 SETTABLEKS                       R1 R0 K3 ["bodyAppearanceSetting"]
       35 GETUPVAL                         R1 0
       36 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
       38 LOADB                            R2 0
       39 LOADN                            R3 0
       40 CALL                             R1 2 1
       41 SETTABLEKS                       R1 R0 K4 ["bodyAppearanceCustomPartsHead"]
       43 GETUPVAL                         R1 0
       44 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
       46 LOADB                            R2 0
       47 LOADN                            R3 0
       48 CALL                             R1 2 1
       49 SETTABLEKS                       R1 R0 K5 ["bodyAppearanceCustomPartsMood"]
       51 GETUPVAL                         R1 0
       52 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
       54 LOADB                            R2 0
       55 LOADN                            R3 0
       56 CALL                             R1 2 1
       57 SETTABLEKS                       R1 R0 K6 ["bodyAppearanceCustomPartsEyebrow"]
       59 GETUPVAL                         R1 0
       60 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
       62 LOADB                            R2 0
       63 LOADN                            R3 0
       64 CALL                             R1 2 1
       65 SETTABLEKS                       R1 R0 K7 ["bodyAppearanceCustomPartsEyelash"]
       67 GETUPVAL                         R1 0
       68 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
       70 LOADB                            R2 0
       71 LOADN                            R3 0
       72 CALL                             R1 2 1
       73 SETTABLEKS                       R1 R0 K8 ["bodyAppearanceCustomPartsTorso"]
       75 GETUPVAL                         R1 0
       76 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
       78 LOADB                            R2 0
       79 LOADN                            R3 0
       80 CALL                             R1 2 1
       81 SETTABLEKS                       R1 R0 K9 ["bodyAppearanceCustomPartsLeftArm"]
       83 GETUPVAL                         R1 0
       84 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
       86 LOADB                            R2 0
       87 LOADN                            R3 0
       88 CALL                             R1 2 1
       89 SETTABLEKS                       R1 R0 K10 ["bodyAppearanceCustomPartsRightArm"]
       91 GETUPVAL                         R1 0
       92 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
       94 LOADB                            R2 0
       95 LOADN                            R3 0
       96 CALL                             R1 2 1
       97 SETTABLEKS                       R1 R0 K11 ["bodyAppearanceCustomPartsLeftLeg"]
       99 GETUPVAL                         R1 0
      100 GETTABLEKS                       R1 R1 K30 ["mockUseAssetIdSetting"]
      102 LOADB                            R2 0
      103 LOADN                            R3 0
      104 CALL                             R1 2 1
      105 SETTABLEKS                       R1 R0 K12 ["bodyAppearanceCustomPartsRightLeg"]
      107 GETUPVAL                         R1 0
      108 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      110 GETIMPORT                        R2 K32 [Enum.AvatarSettingsBuildMode.PlayerChoice]
      112 CALL                             R1 1 1
      113 SETTABLEKS                       R1 R0 K13 ["bodyBuildSetting"]
      115 GETUPVAL                         R1 0
      116 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      118 GETIMPORT                        R2 K27 [NumberRange.new]
      120 LOADN                            R3 90
      121 LOADN                            R4 100
      122 CALL                             R2 2 -1
      123 CALL                             R1 -1 1
      124 SETTABLEKS                       R1 R0 K14 ["bodyBuildCustomHeight"]
      126 GETUPVAL                         R1 0
      127 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      129 GETIMPORT                        R2 K27 [NumberRange.new]
      131 LOADN                            R3 90
      132 LOADN                            R4 100
      133 CALL                             R2 2 -1
      134 CALL                             R1 -1 1
      135 SETTABLEKS                       R1 R0 K15 ["bodyBuildCustomWidth"]
      137 GETUPVAL                         R1 0
      138 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      140 GETIMPORT                        R2 K27 [NumberRange.new]
      142 LOADN                            R3 90
      143 LOADN                            R4 100
      144 CALL                             R2 2 -1
      145 CALL                             R1 -1 1
      146 SETTABLEKS                       R1 R0 K16 ["bodyBuildCustomHead"]
      148 GETUPVAL                         R1 0
      149 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      151 GETIMPORT                        R2 K27 [NumberRange.new]
      153 LOADN                            R3 90
      154 LOADN                            R4 100
      155 CALL                             R2 2 -1
      156 CALL                             R1 -1 1
      157 SETTABLEKS                       R1 R0 K17 ["bodyBuildCustomBodyType"]
      159 GETUPVAL                         R1 0
      160 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      162 GETIMPORT                        R2 K27 [NumberRange.new]
      164 LOADN                            R3 90
      165 LOADN                            R4 100
      166 CALL                             R2 2 -1
      167 CALL                             R1 -1 1
      168 SETTABLEKS                       R1 R0 K18 ["bodyBuildCustomProportions"]
      170 RETURN                           R0 1

PROTO_1:
        0 DUPTABLE                         R0 K19 [{"bodyScaleSetting", "bodyScaleCustomHeightSetMinMax", "bodyScaleCustomHeight", "bodyAppearanceSetting", "bodyAppearanceCustomPartsHead", "bodyAppearanceCustomPartsMood", "bodyAppearanceCustomPartsEyebrow", "bodyAppearanceCustomPartsEyelash", "bodyAppearanceCustomPartsTorso", "bodyAppearanceCustomPartsLeftArm", "bodyAppearanceCustomPartsRightArm", "bodyAppearanceCustomPartsLeftLeg", "bodyAppearanceCustomPartsRightLeg", "bodyBuildSetting", "bodyBuildCustomHeight", "bodyBuildCustomWidth", "bodyBuildCustomHead", "bodyBuildCustomBodyType", "bodyBuildCustomProportions"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
        4 GETIMPORT                        R2 K24 [Enum.AvatarSettingsScaleMode.CustomScale]
        6 CALL                             R1 1 1
        7 SETTABLEKS                       R1 R0 K0 ["bodyScaleSetting"]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
       12 LOADB                            R2 1
       13 CALL                             R1 1 1
       14 SETTABLEKS                       R1 R0 K1 ["bodyScaleCustomHeightSetMinMax"]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
       19 GETIMPORT                        R2 K27 [NumberRange.new]
       21 LOADN                            R3 2
       22 LOADN                            R4 5
       23 CALL                             R2 2 -1
       24 CALL                             R1 -1 1
       25 SETTABLEKS                       R1 R0 K2 ["bodyScaleCustomHeight"]
       27 GETUPVAL                         R1 0
       28 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
       30 GETIMPORT                        R2 K30 [Enum.AvatarSettingsAppearanceMode.CustomParts]
       32 CALL                             R1 1 1
       33 SETTABLEKS                       R1 R0 K3 ["bodyAppearanceSetting"]
       35 GETUPVAL                         R1 0
       36 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
       38 LOADB                            R2 1
       39 LOADN                            R3 12
       40 CALL                             R1 2 1
       41 SETTABLEKS                       R1 R0 K4 ["bodyAppearanceCustomPartsHead"]
       43 GETUPVAL                         R1 0
       44 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
       46 LOADB                            R2 1
       47 LOADN                            R3 12
       48 CALL                             R1 2 1
       49 SETTABLEKS                       R1 R0 K5 ["bodyAppearanceCustomPartsMood"]
       51 GETUPVAL                         R1 0
       52 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
       54 LOADB                            R2 1
       55 LOADN                            R3 12
       56 CALL                             R1 2 1
       57 SETTABLEKS                       R1 R0 K6 ["bodyAppearanceCustomPartsEyebrow"]
       59 GETUPVAL                         R1 0
       60 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
       62 LOADB                            R2 1
       63 LOADN                            R3 12
       64 CALL                             R1 2 1
       65 SETTABLEKS                       R1 R0 K7 ["bodyAppearanceCustomPartsEyelash"]
       67 GETUPVAL                         R1 0
       68 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
       70 LOADB                            R2 1
       71 LOADN                            R3 12
       72 CALL                             R1 2 1
       73 SETTABLEKS                       R1 R0 K8 ["bodyAppearanceCustomPartsTorso"]
       75 GETUPVAL                         R1 0
       76 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
       78 LOADB                            R2 1
       79 LOADN                            R3 12
       80 CALL                             R1 2 1
       81 SETTABLEKS                       R1 R0 K9 ["bodyAppearanceCustomPartsLeftArm"]
       83 GETUPVAL                         R1 0
       84 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
       86 LOADB                            R2 1
       87 LOADN                            R3 12
       88 CALL                             R1 2 1
       89 SETTABLEKS                       R1 R0 K10 ["bodyAppearanceCustomPartsRightArm"]
       91 GETUPVAL                         R1 0
       92 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
       94 LOADB                            R2 1
       95 LOADN                            R3 12
       96 CALL                             R1 2 1
       97 SETTABLEKS                       R1 R0 K11 ["bodyAppearanceCustomPartsLeftLeg"]
       99 GETUPVAL                         R1 0
      100 GETTABLEKS                       R1 R1 K31 ["mockUseAssetIdSetting"]
      102 LOADB                            R2 1
      103 LOADN                            R3 12
      104 CALL                             R1 2 1
      105 SETTABLEKS                       R1 R0 K12 ["bodyAppearanceCustomPartsRightLeg"]
      107 GETUPVAL                         R1 0
      108 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      110 GETIMPORT                        R2 K34 [Enum.AvatarSettingsBuildMode.CustomBuild]
      112 CALL                             R1 1 1
      113 SETTABLEKS                       R1 R0 K13 ["bodyBuildSetting"]
      115 GETUPVAL                         R1 0
      116 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      118 GETIMPORT                        R2 K27 [NumberRange.new]
      120 LOADN                            R3 20
      121 LOADN                            R4 70
      122 CALL                             R2 2 -1
      123 CALL                             R1 -1 1
      124 SETTABLEKS                       R1 R0 K14 ["bodyBuildCustomHeight"]
      126 GETUPVAL                         R1 0
      127 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      129 GETIMPORT                        R2 K27 [NumberRange.new]
      131 LOADN                            R3 20
      132 LOADN                            R4 70
      133 CALL                             R2 2 -1
      134 CALL                             R1 -1 1
      135 SETTABLEKS                       R1 R0 K15 ["bodyBuildCustomWidth"]
      137 GETUPVAL                         R1 0
      138 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      140 GETIMPORT                        R2 K27 [NumberRange.new]
      142 LOADN                            R3 20
      143 LOADN                            R4 70
      144 CALL                             R2 2 -1
      145 CALL                             R1 -1 1
      146 SETTABLEKS                       R1 R0 K16 ["bodyBuildCustomHead"]
      148 GETUPVAL                         R1 0
      149 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      151 GETIMPORT                        R2 K27 [NumberRange.new]
      153 LOADN                            R3 20
      154 LOADN                            R4 70
      155 CALL                             R2 2 -1
      156 CALL                             R1 -1 1
      157 SETTABLEKS                       R1 R0 K17 ["bodyBuildCustomBodyType"]
      159 GETUPVAL                         R1 0
      160 GETTABLEKS                       R1 R1 K20 ["mockUseSetting"]
      162 GETIMPORT                        R2 K27 [NumberRange.new]
      164 LOADN                            R3 20
      165 LOADN                            R4 70
      166 CALL                             R2 2 -1
      167 CALL                             R1 -1 1
      168 SETTABLEKS                       R1 R0 K18 ["bodyBuildCustomProportions"]
      170 RETURN                           R0 1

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
       20 GETTABLEKS                       R3 R3 K9 ["tests"]
       22 GETTABLEKS                       R3 R3 K7 ["Util"]
       24 GETTABLEKS                       R3 R3 K10 ["mockUseSetting"]
       26 CALL                             R2 1 1
       27 NEWTABLE                         R3 2 0
       29 DUPCLOSURE                       R4 K11 [PROTO_0]
       30 CAPTURE                          VAL R2
       31 SETTABLEKS                       R4 R3 K12 ["primaryPreset"]
       33 DUPCLOSURE                       R4 K13 [PROTO_1]
       34 CAPTURE                          VAL R2
       35 SETTABLEKS                       R4 R3 K14 ["secondaryPreset"]
       37 RETURN                           R3 1
