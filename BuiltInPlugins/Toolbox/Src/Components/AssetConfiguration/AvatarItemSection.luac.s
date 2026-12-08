PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"validationState"}]
        2 SETTABLEKS                       R0 R3 K0 ["validationState"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"validationFailureReasons"}]
        2 SETTABLEKS                       R0 R3 K0 ["validationFailureReasons"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"ugcBundleValidationResults"}]
        2 SETTABLEKS                       R0 R3 K0 ["ugcBundleValidationResults"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"currentAssetType"}]
        2 SETTABLEKS                       R0 R3 K0 ["currentAssetType"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R2 K4 [{"validationState", "validationFailureReasons", "ugcBundleValidationResults", "currentAssetType"}]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K5 ["VALIDATION_STATE"]
        4 GETTABLEKS                       R3 R3 K6 ["NONE"]
        6 SETTABLEKS                       R3 R2 K0 ["validationState"]
        8 NEWTABLE                         R3 0 0
       10 SETTABLEKS                       R3 R2 K1 ["validationFailureReasons"]
       12 NEWTABLE                         R3 0 0
       14 SETTABLEKS                       R3 R2 K2 ["ugcBundleValidationResults"]
       16 GETTABLEKS                       R3 R1 K7 ["assetTypeEnum"]
       18 SETTABLEKS                       R3 R2 K3 ["currentAssetType"]
       20 SETTABLEKS                       R2 R0 K8 ["state"]
       22 NEWCLOSURE                       R2 P0
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R2 R0 K9 ["setValidationState"]
       26 NEWCLOSURE                       R2 P1
       27 CAPTURE                          VAL R0
       28 SETTABLEKS                       R2 R0 K10 ["setValidationFailureReasons"]
       30 NEWCLOSURE                       R2 P2
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R2 R0 K11 ["setUGCBundleValidationResults"]
       34 NEWCLOSURE                       R2 P3
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R2 R0 K12 ["setCurrentAssetType"]
       38 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R5 R0 K0 ["props"]
        2 GETUPVAL                         R6 0
        3 GETTABLEKS                       R6 R6 K1 ["isUGCBundleType"]
        5 MOVE                             R7 R3
        6 CALL                             R6 1 1
        7 JUMPIF                           R6 ; [+2]
        8 LOADNIL                          R6
        9 RETURN                           R6 1
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K2 ["getOptionalBodyPartsNotFound"]
       13 MOVE                             R7 R1
       14 MOVE                             R8 R2
       15 MOVE                             R9 R3
       16 CALL                             R6 3 1
       17 JUMPIFNOT                        R6 ; [+4]
       18 LENGTH                           R7 R6
       19 LOADN                            R8 0
       20 JUMPIFNOTLE                      R7 R8 ; [+3]
       22 LOADNIL                          R7
       23 RETURN                           R7 1
       24 NEWTABLE                         R7 1 0
       26 GETUPVAL                         R8 1
       27 GETTABLEKS                       R8 R8 K3 ["new"]
       29 CALL                             R8 0 1
       30 GETUPVAL                         R9 2
       31 GETTABLEKS                       R9 R9 K4 ["createElement"]
       33 GETUPVAL                         R10 3
       34 GETTABLEKS                       R10 R10 K5 ["Text"]
       36 DUPTABLE                         R11 K9 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-align-y-center content-inverse-muted", ["LayoutOrder"], ["Text"]}]
       37 NAMECALL                         R12 R8 K10 ["getNextOrder"]
       39 CALL                             R12 1 1
       40 SETTABLEKS                       R12 R11 K8 ["LayoutOrder"]
       42 GETTABLEKS                       R12 R5 K11 ["Localization"]
       44 LOADK                            R14 K12 ["AssetConfig"]
       45 LOADK                            R15 K13 ["UGCMissingOptionalPartsMessage"]
       46 NAMECALL                         R12 R12 K14 ["getText"]
       48 CALL                             R12 3 1
       49 SETTABLEKS                       R12 R11 K5 ["Text"]
       51 CALL                             R9 2 1
       52 SETTABLEKS                       R9 R7 K15 ["OptionalPartsMessage"]
       54 MOVE                             R9 R6
       55 LOADNIL                          R10
       56 LOADNIL                          R11
       57 FORGPREP                         R9
       58 GETUPVAL                         R15 4
       59 GETTABLEKS                       R16 R5 K11 ["Localization"]
       61 CALL                             R15 1 1
       62 GETTABLE                         R14 R15 R13
       63 JUMPIFEQKNIL                     R14 ; [+19]
       65 GETTABLEKS                       R15 R13 K16 ["Name"]
       67 GETUPVAL                         R16 2
       68 GETTABLEKS                       R16 R16 K4 ["createElement"]
       70 GETUPVAL                         R17 3
       71 GETTABLEKS                       R17 R17 K5 ["Text"]
       73 DUPTABLE                         R18 K9 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-align-y-center content-inverse-muted", ["LayoutOrder"], ["Text"]}]
       74 NAMECALL                         R19 R8 K10 ["getNextOrder"]
       76 CALL                             R19 1 1
       77 SETTABLEKS                       R19 R18 K8 ["LayoutOrder"]
       79 SETTABLEKS                       R14 R18 K5 ["Text"]
       81 CALL                             R16 2 1
       82 SETTABLE                         R16 R7 R15
       83 FORGLOOP                         R9 2 ; [-26]
       85 RETURN                           R7 1

PROTO_6:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["isUGCBundleType"]
        5 MOVE                             R6 R2
        6 CALL                             R5 1 1
        7 JUMPIF                           R5 ; [+2]
        8 LOADNIL                          R5
        9 RETURN                           R5 1
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K2 ["getUnknownMeshPartNames"]
       13 MOVE                             R6 R1
       14 CALL                             R5 1 1
       15 JUMPIFNOT                        R5 ; [+4]
       16 LENGTH                           R6 R5
       17 LOADN                            R7 0
       18 JUMPIFNOTLE                      R6 R7 ; [+3]
       20 LOADNIL                          R6
       21 RETURN                           R6 1
       22 NEWTABLE                         R6 1 0
       24 GETUPVAL                         R7 1
       25 GETTABLEKS                       R7 R7 K3 ["new"]
       27 CALL                             R7 0 1
       28 GETUPVAL                         R8 2
       29 GETTABLEKS                       R8 R8 K4 ["createElement"]
       31 GETUPVAL                         R9 3
       32 GETTABLEKS                       R9 R9 K5 ["Text"]
       34 DUPTABLE                         R10 K9 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-align-y-center content-inverse-muted", ["LayoutOrder"], ["Text"]}]
       35 NAMECALL                         R11 R7 K10 ["getNextOrder"]
       37 CALL                             R11 1 1
       38 SETTABLEKS                       R11 R10 K8 ["LayoutOrder"]
       40 GETTABLEKS                       R11 R4 K11 ["Localization"]
       42 LOADK                            R13 K12 ["AssetConfig"]
       43 LOADK                            R14 K13 ["UGCUnknownMeshPartsMessage"]
       44 NAMECALL                         R11 R11 K14 ["getText"]
       46 CALL                             R11 3 1
       47 SETTABLEKS                       R11 R10 K5 ["Text"]
       49 CALL                             R8 2 1
       50 SETTABLEKS                       R8 R6 K15 ["OptionalPartsMessage"]
       52 MOVE                             R8 R5
       53 LOADNIL                          R9
       54 LOADNIL                          R10
       55 FORGPREP                         R8
       56 GETUPVAL                         R13 2
       57 GETTABLEKS                       R13 R13 K4 ["createElement"]
       59 GETUPVAL                         R14 3
       60 GETTABLEKS                       R14 R14 K5 ["Text"]
       62 DUPTABLE                         R15 K9 [{["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-align-y-center content-inverse-muted", ["LayoutOrder"], ["Text"]}]
       63 NAMECALL                         R16 R7 K10 ["getNextOrder"]
       65 CALL                             R16 1 1
       66 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
       68 SETTABLEKS                       R12 R15 K5 ["Text"]
       70 CALL                             R13 2 1
       71 SETTABLE                         R13 R6 R12
       72 FORGLOOP                         R8 2 ; [-17]
       74 RETURN                           R6 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["assetTypeEnum"]
        8 GETTABLEKS                       R5 R1 K4 ["displayAssetTypeSelection"]
       10 GETTABLEKS                       R6 R1 K5 ["displayOwnership"]
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K6 ["new"]
       15 CALL                             R7 0 1
       16 GETUPVAL                         R8 1
       17 GETTABLEKS                       R8 R8 K7 ["isUGCBundleType"]
       19 MOVE                             R9 R4
       20 CALL                             R8 1 1
       21 LOADNIL                          R9
       22 GETUPVAL                         R10 1
       23 GETTABLEKS                       R10 R10 K8 ["isUGCBodyBundleType"]
       25 MOVE                             R11 R4
       26 CALL                             R10 1 1
       27 JUMPIFNOT                        R10 ; [+7]
       28 LOADK                            R12 K9 ["General"]
       29 LOADK                            R13 K10 ["BodyValidation"]
       30 NAMECALL                         R10 R3 K11 ["getText"]
       32 CALL                             R10 3 1
       33 MOVE                             R9 R10
       34 JUMP                             ; [+19]
       35 GETUPVAL                         R10 1
       36 GETTABLEKS                       R10 R10 K12 ["isAnimationBundleType"]
       38 MOVE                             R11 R4
       39 CALL                             R10 1 1
       40 JUMPIFNOT                        R10 ; [+7]
       41 LOADK                            R12 K9 ["General"]
       42 LOADK                            R13 K13 ["AvatarAnimationsValidation"]
       43 NAMECALL                         R10 R3 K11 ["getText"]
       45 CALL                             R10 3 1
       46 MOVE                             R9 R10
       47 JUMP                             ; [+6]
       48 LOADK                            R12 K9 ["General"]
       49 LOADK                            R13 K14 ["ShoeValidation"]
       50 NAMECALL                         R10 R3 K11 ["getText"]
       52 CALL                             R10 3 1
       53 MOVE                             R9 R10
       54 LOADNIL                          R10
       55 LOADNIL                          R11
       56 GETTABLEKS                       R12 R1 K15 ["instances"]
       58 JUMPIFNOT                        R12 ; [+20]
       59 GETTABLEKS                       R15 R1 K15 ["instances"]
       61 GETTABLEN                        R14 R15 1
       62 GETTABLEKS                       R15 R1 K16 ["allowedBundleTypeSettings"]
       64 MOVE                             R16 R4
       65 MOVE                             R17 R2
       66 NAMECALL                         R12 R0 K17 ["getMissingOptionalPartsMessage"]
       68 CALL                             R12 5 1
       69 MOVE                             R10 R12
       70 GETTABLEKS                       R15 R1 K15 ["instances"]
       72 GETTABLEN                        R14 R15 1
       73 MOVE                             R15 R4
       74 MOVE                             R16 R2
       75 NAMECALL                         R12 R0 K18 ["getUnknownMeshPartMessage"]
       77 CALL                             R12 4 1
       78 MOVE                             R11 R12
       79 GETUPVAL                         R12 2
       80 GETTABLEKS                       R12 R12 K19 ["createElement"]
       82 GETUPVAL                         R13 3
       83 GETTABLEKS                       R13 R13 K20 ["View"]
       85 DUPTABLE                         R14 K24 [{["tag"] = "col size-full-0 auto-y align-x-left align-y-top", ["LayoutOrder"]}]
       86 GETTABLEKS                       R15 R1 K23 ["LayoutOrder"]
       88 SETTABLEKS                       R15 R14 K23 ["LayoutOrder"]
       90 DUPTABLE                         R15 K33 [{"AssetTypeSelection", "Creator", "ColorPickerRow", "ThumbnailSkinColor", "ContentTypeBodyValidation", "PublishToMarketplace", "DataSharingConsent", "SpecialAttribute"}]
       91 JUMPIFNOT                        R5 ; [+66]
       92 GETUPVAL                         R16 2
       93 GETTABLEKS                       R16 R16 K19 ["createElement"]
       95 GETUPVAL                         R17 4
       96 DUPTABLE                         R18 K45 [{"LayoutOrder", "dataSharingEnabled", "dataSharingToggled", "onDataConsentToggleClick", "onAvatarItemCategorySelected", "validationState", "validationFailureReasons", "setValidationState", "setValidationFailureReasons", "ugcBundleValidationResults", "setUGCBundleValidationResults", "setCurrentAssetType", "instances"}]
       97 NAMECALL                         R19 R7 K46 ["getNextOrder"]
       99 CALL                             R19 1 1
      100 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      102 GETTABLEKS                       R19 R1 K34 ["dataSharingEnabled"]
      104 SETTABLEKS                       R19 R18 K34 ["dataSharingEnabled"]
      106 GETTABLEKS                       R19 R1 K35 ["dataSharingToggled"]
      108 SETTABLEKS                       R19 R18 K35 ["dataSharingToggled"]
      110 GETTABLEKS                       R19 R1 K36 ["onDataConsentToggleClick"]
      112 SETTABLEKS                       R19 R18 K36 ["onDataConsentToggleClick"]
      114 GETTABLEKS                       R19 R1 K37 ["onAvatarItemCategorySelected"]
      116 SETTABLEKS                       R19 R18 K37 ["onAvatarItemCategorySelected"]
      118 GETTABLEKS                       R19 R0 K47 ["state"]
      120 GETTABLEKS                       R19 R19 K38 ["validationState"]
      122 SETTABLEKS                       R19 R18 K38 ["validationState"]
      124 GETTABLEKS                       R19 R0 K47 ["state"]
      126 GETTABLEKS                       R19 R19 K39 ["validationFailureReasons"]
      128 SETTABLEKS                       R19 R18 K39 ["validationFailureReasons"]
      130 GETTABLEKS                       R19 R0 K40 ["setValidationState"]
      132 SETTABLEKS                       R19 R18 K40 ["setValidationState"]
      134 GETTABLEKS                       R19 R0 K41 ["setValidationFailureReasons"]
      136 SETTABLEKS                       R19 R18 K41 ["setValidationFailureReasons"]
      138 GETTABLEKS                       R19 R0 K47 ["state"]
      140 GETTABLEKS                       R19 R19 K42 ["ugcBundleValidationResults"]
      142 SETTABLEKS                       R19 R18 K42 ["ugcBundleValidationResults"]
      144 GETTABLEKS                       R19 R0 K43 ["setUGCBundleValidationResults"]
      146 SETTABLEKS                       R19 R18 K43 ["setUGCBundleValidationResults"]
      148 GETTABLEKS                       R19 R0 K44 ["setCurrentAssetType"]
      150 SETTABLEKS                       R19 R18 K44 ["setCurrentAssetType"]
      152 GETTABLEKS                       R19 R1 K15 ["instances"]
      154 SETTABLEKS                       R19 R18 K15 ["instances"]
      156 CALL                             R16 2 1
      157 JUMP                             ; [+1]
      158 LOADNIL                          R16
      159 SETTABLEKS                       R16 R15 K25 ["AssetTypeSelection"]
      161 JUMPIFNOT                        R5 ; [+37]
      162 JUMPIFNOT                        R6 ; [+36]
      163 GETUPVAL                         R16 2
      164 GETTABLEKS                       R16 R16 K19 ["createElement"]
      166 GETUPVAL                         R17 5
      167 DUPTABLE                         R18 K54 [{["LayoutOrder"], ["onDropDownSelect"], ["owner"], ["preselectedGroupId"], ["Title"], ["TotalHeight"] = 70}]
      168 NAMECALL                         R19 R7 K46 ["getNextOrder"]
      170 CALL                             R19 1 1
      171 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      173 GETTABLEKS                       R19 R1 K55 ["onOwnerSelected"]
      175 SETTABLEKS                       R19 R18 K48 ["onDropDownSelect"]
      177 GETTABLEKS                       R19 R1 K49 ["owner"]
      179 SETTABLEKS                       R19 R18 K49 ["owner"]
      181 GETUPVAL                         R20 6
      182 CALL                             R20 0 1
      183 JUMPIFNOT                        R20 ; [+3]
      184 GETTABLEKS                       R19 R1 K50 ["preselectedGroupId"]
      186 JUMP                             ; [+1]
      187 LOADNIL                          R19
      188 SETTABLEKS                       R19 R18 K50 ["preselectedGroupId"]
      190 LOADK                            R21 K9 ["General"]
      191 LOADK                            R22 K56 ["Ownership"]
      192 NAMECALL                         R19 R3 K11 ["getText"]
      194 CALL                             R19 3 1
      195 SETTABLEKS                       R19 R18 K51 ["Title"]
      197 CALL                             R16 2 1
      198 JUMP                             ; [+1]
      199 LOADNIL                          R16
      200 SETTABLEKS                       R16 R15 K26 ["Creator"]
      202 JUMPIFNOT                        R5 ; [+94]
      203 JUMPIFNOT                        R6 ; [+93]
      204 GETTABLEKS                       R17 R1 K57 ["showColorPicker"]
      206 JUMPIFNOT                        R17 ; [+90]
      207 GETUPVAL                         R16 2
      208 GETTABLEKS                       R16 R16 K19 ["createElement"]
      210 GETUPVAL                         R17 3
      211 GETTABLEKS                       R17 R17 K20 ["View"]
      213 DUPTABLE                         R18 K60 [{["tag"] = "row align-x-left align-y-top", ["Size"], ["LayoutOrder"]}]
      214 GETIMPORT                        R19 K62 [UDim2.new]
      216 LOADN                            R20 1
      217 LOADN                            R21 0
      218 LOADN                            R22 0
      219 LOADN                            R23 70
      220 CALL                             R19 4 1
      221 SETTABLEKS                       R19 R18 K59 ["Size"]
      223 NAMECALL                         R19 R7 K46 ["getNextOrder"]
      225 CALL                             R19 1 1
      226 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      228 DUPTABLE                         R19 K64 [{"Title", "ColorPickerButton"}]
      229 GETUPVAL                         R20 7
      230 GETTABLEKS                       R20 R20 K19 ["createElement"]
      232 GETUPVAL                         R21 3
      233 GETTABLEKS                       R21 R21 K65 ["Text"]
      235 DUPTABLE                         R22 K67 [{["tag"], ["Text"], ["Size"], ["LayoutOrder"] = 1}]
      236 NEWTABLE                         R23 2 0
      238 LOADB                            R24 1
      239 SETTABLEKS                       R24 R23 K68 ["text-align-x-left text-align-y-top"]
      241 LOADB                            R24 1
      242 SETTABLEKS                       R24 R23 K69 ["text-title-small content-emphasis"]
      244 SETTABLEKS                       R23 R22 K21 ["tag"]
      246 LOADK                            R25 K9 ["General"]
      247 LOADK                            R26 K70 ["ThumbnailSkinTone"]
      248 NAMECALL                         R23 R3 K11 ["getText"]
      250 CALL                             R23 3 1
      251 SETTABLEKS                       R23 R22 K65 ["Text"]
      253 GETIMPORT                        R23 K62 [UDim2.new]
      255 LOADN                            R24 0
      256 GETUPVAL                         R25 8
      257 GETTABLEKS                       R25 R25 K71 ["TITLE_GUTTER_WIDTH"]
      259 LOADN                            R26 1
      260 LOADN                            R27 0
      261 CALL                             R23 4 1
      262 SETTABLEKS                       R23 R22 K59 ["Size"]
      264 CALL                             R20 2 1
      265 SETTABLEKS                       R20 R19 K51 ["Title"]
      267 GETUPVAL                         R20 2
      268 GETTABLEKS                       R20 R20 K19 ["createElement"]
      270 GETUPVAL                         R21 9
      271 DUPTABLE                         R22 K77 [{["selectedColor"], ["setSelectedColor"], ["Localization"], ["showRequiredError"], ["LayoutOrder"] = 2, ["textColor"]}]
      272 GETTABLEKS                       R23 R1 K72 ["selectedColor"]
      274 SETTABLEKS                       R23 R22 K72 ["selectedColor"]
      276 GETTABLEKS                       R23 R1 K73 ["setSelectedColor"]
      278 SETTABLEKS                       R23 R22 K73 ["setSelectedColor"]
      280 SETTABLEKS                       R3 R22 K2 ["Localization"]
      282 GETTABLEKS                       R23 R1 K78 ["showColorPickerRequiredError"]
      284 SETTABLEKS                       R23 R22 K74 ["showRequiredError"]
      286 GETTABLEKS                       R23 R2 K79 ["publishAsset"]
      288 GETTABLEKS                       R23 R23 K80 ["titleTextColor"]
      290 SETTABLEKS                       R23 R22 K76 ["textColor"]
      292 CALL                             R20 2 1
      293 SETTABLEKS                       R20 R19 K63 ["ColorPickerButton"]
      295 CALL                             R16 3 1
      296 JUMP                             ; [+1]
      297 LOADNIL                          R16
      298 SETTABLEKS                       R16 R15 K27 ["ColorPickerRow"]
      300 GETUPVAL                         R17 10
      301 CALL                             R17 0 1
      302 JUMPIFNOT                        R17 ; [+40]
      303 JUMPIFNOT                        R5 ; [+39]
      304 GETTABLEKS                       R17 R1 K81 ["onThumbnailSkinColorChanged"]
      306 JUMPIFNOT                        R17 ; [+36]
      307 GETUPVAL                         R17 11
      308 GETTABLEKS                       R17 R17 K82 ["canApply"]
      310 MOVE                             R18 R4
      311 GETTABLEKS                       R19 R1 K15 ["instances"]
      313 CALL                             R17 2 1
      314 JUMPIFNOT                        R17 ; [+28]
      315 GETUPVAL                         R16 7
      316 GETTABLEKS                       R16 R16 K19 ["createElement"]
      318 GETUPVAL                         R17 12
      319 DUPTABLE                         R18 K86 [{"instances", "skinColor", "onSkinColorChanged", "onSkinColorReset", "LayoutOrder"}]
      320 GETTABLEKS                       R19 R1 K15 ["instances"]
      322 SETTABLEKS                       R19 R18 K15 ["instances"]
      324 GETTABLEKS                       R19 R1 K87 ["thumbnailSkinColor"]
      326 SETTABLEKS                       R19 R18 K83 ["skinColor"]
      328 GETTABLEKS                       R19 R1 K81 ["onThumbnailSkinColorChanged"]
      330 SETTABLEKS                       R19 R18 K84 ["onSkinColorChanged"]
      332 GETTABLEKS                       R19 R1 K88 ["onThumbnailSkinColorReset"]
      334 SETTABLEKS                       R19 R18 K85 ["onSkinColorReset"]
      336 NAMECALL                         R19 R7 K46 ["getNextOrder"]
      338 CALL                             R19 1 1
      339 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      341 CALL                             R16 2 1
      342 JUMP                             ; [+1]
      343 LOADNIL                          R16
      344 SETTABLEKS                       R16 R15 K28 ["ThumbnailSkinColor"]
      346 JUMPIFNOT                        R8 ; [+170]
      347 GETUPVAL                         R16 2
      348 GETTABLEKS                       R16 R16 K19 ["createElement"]
      350 GETUPVAL                         R17 13
      351 DUPTABLE                         R18 K90 [{"AutomaticSize", "LayoutOrder", "Title"}]
      352 GETIMPORT                        R19 K93 [Enum.AutomaticSize.XY]
      354 SETTABLEKS                       R19 R18 K89 ["AutomaticSize"]
      356 NAMECALL                         R19 R7 K46 ["getNextOrder"]
      358 CALL                             R19 1 1
      359 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      361 SETTABLEKS                       R9 R18 K51 ["Title"]
      363 DUPTABLE                         R19 K95 [{"ValidationPane"}]
      364 GETUPVAL                         R20 2
      365 GETTABLEKS                       R20 R20 K19 ["createElement"]
      367 GETUPVAL                         R21 14
      368 DUPTABLE                         R22 K100 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 1, ["Size"], ["Spacing"] = 18, ["Padding"]}]
      369 GETIMPORT                        R23 K102 [Enum.AutomaticSize.Y]
      371 SETTABLEKS                       R23 R22 K89 ["AutomaticSize"]
      373 GETIMPORT                        R23 K105 [Enum.FillDirection.Vertical]
      375 SETTABLEKS                       R23 R22 K96 ["Layout"]
      377 GETIMPORT                        R23 K107 [UDim2.fromScale]
      379 LOADN                            R24 1
      380 LOADN                            R25 0
      381 CALL                             R23 2 1
      382 SETTABLEKS                       R23 R22 K59 ["Size"]
      384 DUPTABLE                         R23 K110 [{["Bottom"] = 24}]
      385 SETTABLEKS                       R23 R22 K99 ["Padding"]
      387 DUPTABLE                         R23 K114 [{"UGCBundleValidation", "MissingOptionalAccessoriesMsg", "UnknownMeshPartsMsgChildren"}]
      388 GETUPVAL                         R24 2
      389 GETTABLEKS                       R24 R24 K19 ["createElement"]
      391 GETUPVAL                         R25 15
      392 DUPTABLE                         R26 K117 [{["LayoutOrder"] = 1, ["isUGCBodyBundleType"], ["isAnimationBundleType"], ["validationState"], ["setValidationState"], ["validationFailureReasons"], ["setValidationFailureReasons"], ["validationResults"], ["setUGCBundleValidationResults"], ["assetTypeEnum"], ["instances"], ["allowedBundleTypeSettings"], ["onAssetValidationResultChanged"]}]
      393 GETUPVAL                         R27 1
      394 GETTABLEKS                       R27 R27 K8 ["isUGCBodyBundleType"]
      396 MOVE                             R28 R4
      397 CALL                             R27 1 1
      398 SETTABLEKS                       R27 R26 K8 ["isUGCBodyBundleType"]
      400 GETUPVAL                         R27 1
      401 GETTABLEKS                       R27 R27 K12 ["isAnimationBundleType"]
      403 MOVE                             R28 R4
      404 CALL                             R27 1 1
      405 SETTABLEKS                       R27 R26 K12 ["isAnimationBundleType"]
      407 GETTABLEKS                       R27 R0 K47 ["state"]
      409 GETTABLEKS                       R27 R27 K38 ["validationState"]
      411 SETTABLEKS                       R27 R26 K38 ["validationState"]
      413 GETTABLEKS                       R27 R0 K40 ["setValidationState"]
      415 SETTABLEKS                       R27 R26 K40 ["setValidationState"]
      417 GETTABLEKS                       R27 R0 K47 ["state"]
      419 GETTABLEKS                       R27 R27 K39 ["validationFailureReasons"]
      421 SETTABLEKS                       R27 R26 K39 ["validationFailureReasons"]
      423 GETTABLEKS                       R27 R0 K41 ["setValidationFailureReasons"]
      425 SETTABLEKS                       R27 R26 K41 ["setValidationFailureReasons"]
      427 GETTABLEKS                       R27 R0 K47 ["state"]
      429 GETTABLEKS                       R27 R27 K42 ["ugcBundleValidationResults"]
      431 SETTABLEKS                       R27 R26 K115 ["validationResults"]
      433 GETTABLEKS                       R27 R0 K43 ["setUGCBundleValidationResults"]
      435 SETTABLEKS                       R27 R26 K43 ["setUGCBundleValidationResults"]
      437 GETTABLEKS                       R27 R0 K47 ["state"]
      439 GETTABLEKS                       R27 R27 K118 ["currentAssetType"]
      441 SETTABLEKS                       R27 R26 K3 ["assetTypeEnum"]
      443 GETTABLEKS                       R27 R1 K15 ["instances"]
      445 SETTABLEKS                       R27 R26 K15 ["instances"]
      447 GETTABLEKS                       R27 R1 K16 ["allowedBundleTypeSettings"]
      449 SETTABLEKS                       R27 R26 K16 ["allowedBundleTypeSettings"]
      451 GETTABLEKS                       R27 R1 K116 ["onAssetValidationResultChanged"]
      453 SETTABLEKS                       R27 R26 K116 ["onAssetValidationResultChanged"]
      455 CALL                             R24 2 1
      456 SETTABLEKS                       R24 R23 K111 ["UGCBundleValidation"]
      458 JUMPIFNOT                        R10 ; [+23]
      459 GETUPVAL                         R24 2
      460 GETTABLEKS                       R24 R24 K19 ["createElement"]
      462 GETUPVAL                         R25 14
      463 DUPTABLE                         R26 K119 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 2, ["Size"]}]
      464 GETIMPORT                        R27 K102 [Enum.AutomaticSize.Y]
      466 SETTABLEKS                       R27 R26 K89 ["AutomaticSize"]
      468 GETIMPORT                        R27 K105 [Enum.FillDirection.Vertical]
      470 SETTABLEKS                       R27 R26 K96 ["Layout"]
      472 GETIMPORT                        R27 K107 [UDim2.fromScale]
      474 LOADN                            R28 1
      475 LOADN                            R29 0
      476 CALL                             R27 2 1
      477 SETTABLEKS                       R27 R26 K59 ["Size"]
      479 MOVE                             R27 R10
      480 CALL                             R24 3 1
      481 JUMP                             ; [+1]
      482 LOADNIL                          R24
      483 SETTABLEKS                       R24 R23 K112 ["MissingOptionalAccessoriesMsg"]
      485 JUMPIFNOT                        R11 ; [+23]
      486 GETUPVAL                         R24 2
      487 GETTABLEKS                       R24 R24 K19 ["createElement"]
      489 GETUPVAL                         R25 14
      490 DUPTABLE                         R26 K121 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"] = 3, ["Size"]}]
      491 GETIMPORT                        R27 K102 [Enum.AutomaticSize.Y]
      493 SETTABLEKS                       R27 R26 K89 ["AutomaticSize"]
      495 GETIMPORT                        R27 K105 [Enum.FillDirection.Vertical]
      497 SETTABLEKS                       R27 R26 K96 ["Layout"]
      499 GETIMPORT                        R27 K107 [UDim2.fromScale]
      501 LOADN                            R28 1
      502 LOADN                            R29 0
      503 CALL                             R27 2 1
      504 SETTABLEKS                       R27 R26 K59 ["Size"]
      506 MOVE                             R27 R11
      507 CALL                             R24 3 1
      508 JUMP                             ; [+1]
      509 LOADNIL                          R24
      510 SETTABLEKS                       R24 R23 K113 ["UnknownMeshPartsMsgChildren"]
      512 CALL                             R20 3 1
      513 SETTABLEKS                       R20 R19 K94 ["ValidationPane"]
      515 CALL                             R16 3 1
      516 JUMP                             ; [+1]
      517 LOADNIL                          R16
      518 SETTABLEKS                       R16 R15 K29 ["ContentTypeBodyValidation"]
      520 GETUPVAL                         R17 16
      521 CALL                             R17 0 1
      522 JUMPIFNOT                        R17 ; [+67]
      523 GETTABLEKS                       R17 R1 K122 ["publishOnApprovalEnabled"]
      525 JUMPIFNOT                        R17 ; [+64]
      526 GETUPVAL                         R17 1
      527 GETTABLEKS                       R17 R17 K123 ["canAutoPublishAvatarAssetType"]
      529 MOVE                             R18 R4
      530 CALL                             R17 1 1
      531 JUMPIFNOT                        R17 ; [+58]
      532 GETUPVAL                         R16 2
      533 GETTABLEKS                       R16 R16 K19 ["createElement"]
      535 GETUPVAL                         R17 17
      536 DUPTABLE                         R18 K129 [{"LayoutOrder", "canOptIn", "publishingFee", "publishOnApprovalToggled", "onPublishOnApprovalToggleClick", "groupId"}]
      537 NAMECALL                         R19 R7 K46 ["getNextOrder"]
      539 CALL                             R19 1 1
      540 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      542 LOADB                            R19 0
      543 GETTABLEKS                       R20 R1 K130 ["hasPublishingPreferences"]
      545 JUMPIFNOTEQKB                    R20 TRUE ; [+7]
      547 GETTABLEKS                       R20 R1 K131 ["hasPublishingFeePreview"]
      549 JUMPIFEQKB                       R20 TRUE ; [+2]
      551 LOADB                            R19 0 +1
      552 LOADB                            R19 1
      553 SETTABLEKS                       R19 R18 K124 ["canOptIn"]
      555 GETTABLEKS                       R20 R1 K131 ["hasPublishingFeePreview"]
      557 JUMPIFNOT                        R20 ; [+3]
      558 GETTABLEKS                       R19 R1 K132 ["publishingFeePreview"]
      560 JUMP                             ; [+1]
      561 LOADNIL                          R19
      562 SETTABLEKS                       R19 R18 K125 ["publishingFee"]
      564 GETTABLEKS                       R19 R1 K126 ["publishOnApprovalToggled"]
      566 SETTABLEKS                       R19 R18 K126 ["publishOnApprovalToggled"]
      568 GETTABLEKS                       R19 R1 K133 ["onPublishToMarketplaceToggleClick"]
      570 SETTABLEKS                       R19 R18 K127 ["onPublishOnApprovalToggleClick"]
      572 GETTABLEKS                       R20 R1 K50 ["preselectedGroupId"]
      574 JUMPIFNOT                        R20 ; [+10]
      575 GETTABLEKS                       R20 R1 K50 ["preselectedGroupId"]
      577 GETUPVAL                         R21 18
      578 GETTABLEKS                       R21 R21 K134 ["None"]
      580 JUMPIFEQ                         R20 R21 ; [+4]
      582 GETTABLEKS                       R19 R1 K50 ["preselectedGroupId"]
      584 JUMP                             ; [+1]
      585 LOADNIL                          R19
      586 SETTABLEKS                       R19 R18 K128 ["groupId"]
      588 CALL                             R16 2 1
      589 JUMP                             ; [+1]
      590 LOADNIL                          R16
      591 SETTABLEKS                       R16 R15 K30 ["PublishToMarketplace"]
      593 GETTABLEKS                       R17 R1 K34 ["dataSharingEnabled"]
      595 JUMPIFNOT                        R17 ; [+32]
      596 GETUPVAL                         R17 1
      597 GETTABLEKS                       R17 R17 K7 ["isUGCBundleType"]
      599 MOVE                             R18 R4
      600 CALL                             R17 1 1
      601 JUMPIF                           R17 ; [+6]
      602 GETUPVAL                         R17 1
      603 GETTABLEKS                       R17 R17 K135 ["isCatalogAsset"]
      605 MOVE                             R18 R4
      606 CALL                             R17 1 1
      607 JUMPIFNOT                        R17 ; [+20]
      608 GETUPVAL                         R16 2
      609 GETTABLEKS                       R16 R16 K19 ["createElement"]
      611 GETUPVAL                         R17 19
      612 DUPTABLE                         R18 K136 [{"LayoutOrder", "dataSharingToggled", "onDataConsentToggleClick"}]
      613 NAMECALL                         R19 R7 K46 ["getNextOrder"]
      615 CALL                             R19 1 1
      616 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      618 GETTABLEKS                       R19 R1 K35 ["dataSharingToggled"]
      620 SETTABLEKS                       R19 R18 K35 ["dataSharingToggled"]
      622 GETTABLEKS                       R19 R1 K36 ["onDataConsentToggleClick"]
      624 SETTABLEKS                       R19 R18 K36 ["onDataConsentToggleClick"]
      626 CALL                             R16 2 1
      627 JUMP                             ; [+1]
      628 LOADNIL                          R16
      629 SETTABLEKS                       R16 R15 K31 ["DataSharingConsent"]
      631 GETTABLEKS                       R17 R1 K137 ["specialAttributes"]
      633 JUMPIFNOT                        R17 ; [+63]
      634 GETTABLEKS                       R18 R1 K137 ["specialAttributes"]
      636 LENGTH                           R17 R18
      637 LOADN                            R18 0
      638 JUMPIFNOTLT                      R18 R17 ; [+58]
      640 GETTABLEKS                       R17 R1 K138 ["hasMetadataPermission"]
      642 JUMPIFNOT                        R17 ; [+54]
      643 GETUPVAL                         R17 20
      644 CALL                             R17 0 1
      645 JUMPIFNOT                        R17 ; [+12]
      646 GETUPVAL                         R17 1
      647 GETTABLEKS                       R17 R17 K135 ["isCatalogAsset"]
      649 MOVE                             R18 R4
      650 CALL                             R17 1 1
      651 JUMPIF                           R17 ; [+6]
      652 GETUPVAL                         R17 1
      653 GETTABLEKS                       R17 R17 K7 ["isUGCBundleType"]
      655 MOVE                             R18 R4
      656 CALL                             R17 1 1
      657 JUMPIFNOT                        R17 ; [+39]
      658 GETUPVAL                         R16 7
      659 GETTABLEKS                       R16 R16 K19 ["createElement"]
      661 GETUPVAL                         R17 14
      662 DUPTABLE                         R18 K139 [{"AutomaticSize", "LayoutOrder", "Size", "Padding"}]
      663 GETIMPORT                        R19 K102 [Enum.AutomaticSize.Y]
      665 SETTABLEKS                       R19 R18 K89 ["AutomaticSize"]
      667 NAMECALL                         R19 R7 K46 ["getNextOrder"]
      669 CALL                             R19 1 1
      670 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      672 GETIMPORT                        R19 K107 [UDim2.fromScale]
      674 LOADN                            R20 1
      675 LOADN                            R21 0
      676 CALL                             R19 2 1
      677 SETTABLEKS                       R19 R18 K59 ["Size"]
      679 DUPTABLE                         R19 K141 [{["Top"] = 24}]
      680 SETTABLEKS                       R19 R18 K99 ["Padding"]
      682 DUPTABLE                         R19 K143 [{"Content"}]
      683 GETUPVAL                         R20 7
      684 GETTABLEKS                       R20 R20 K19 ["createElement"]
      686 GETUPVAL                         R21 21
      687 DUPTABLE                         R22 K144 [{"specialAttributes"}]
      688 GETTABLEKS                       R23 R1 K137 ["specialAttributes"]
      690 SETTABLEKS                       R23 R22 K137 ["specialAttributes"]
      692 CALL                             R20 2 1
      693 SETTABLEKS                       R20 R19 K142 ["Content"]
      695 CALL                             R16 3 1
      696 JUMP                             ; [+1]
      697 LOADNIL                          R16
      698 SETTABLEKS                       R16 R15 K32 ["SpecialAttribute"]
      700 CALL                             R12 3 -1
      701 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Cryo"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Framework"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R1 K10 ["React"]
       28 CALL                             R5 1 1
       29 GETIMPORT                        R6 K6 [require]
       31 GETTABLEKS                       R7 R1 K11 ["Roact"]
       33 CALL                             R6 1 1
       34 GETTABLEKS                       R7 R4 K12 ["ContextServices"]
       36 GETTABLEKS                       R8 R7 K13 ["withContext"]
       38 GETTABLEKS                       R9 R4 K14 ["UI"]
       40 GETTABLEKS                       R10 R9 K15 ["Pane"]
       42 GETTABLEKS                       R11 R0 K16 ["Src"]
       44 GETTABLEKS                       R11 R11 K17 ["Util"]
       46 GETIMPORT                        R12 K6 [require]
       48 GETTABLEKS                       R13 R11 K18 ["LayoutOrderIterator"]
       50 CALL                             R12 1 1
       51 GETIMPORT                        R13 K6 [require]
       53 GETTABLEKS                       R14 R11 K19 ["AssetConfigConstants"]
       55 CALL                             R13 1 1
       56 GETIMPORT                        R14 K6 [require]
       58 GETTABLEKS                       R15 R11 K20 ["AssetConfigUtil"]
       60 CALL                             R14 1 1
       61 GETIMPORT                        R15 K6 [require]
       63 GETTABLEKS                       R16 R11 K21 ["ThumbnailSkinColor"]
       65 CALL                             R15 1 1
       66 GETTABLEKS                       R16 R0 K16 ["Src"]
       68 GETTABLEKS                       R16 R16 K22 ["Components"]
       70 GETTABLEKS                       R16 R16 K23 ["AssetConfiguration"]
       72 GETIMPORT                        R17 K6 [require]
       74 GETTABLEKS                       R18 R0 K16 ["Src"]
       76 GETTABLEKS                       R18 R18 K17 ["Util"]
       78 GETTABLEKS                       R18 R18 K24 ["ColorPicker"]
       80 CALL                             R17 1 1
       81 GETIMPORT                        R18 K6 [require]
       83 GETTABLEKS                       R19 R16 K25 ["ConfigAccess"]
       85 CALL                             R18 1 1
       86 GETIMPORT                        R19 K6 [require]
       88 GETTABLEKS                       R20 R16 K26 ["ConfigAssetType"]
       90 CALL                             R19 1 1
       91 GETIMPORT                        R20 K6 [require]
       93 GETTABLEKS                       R21 R16 K27 ["ConfigSectionWrapper"]
       95 CALL                             R20 1 1
       96 GETIMPORT                        R21 K6 [require]
       98 GETTABLEKS                       R22 R16 K28 ["DataConsentToggle"]
      100 CALL                             R21 1 1
      101 GETIMPORT                        R22 K6 [require]
      103 GETTABLEKS                       R23 R16 K29 ["PublishToMarketplaceToggle"]
      105 CALL                             R22 1 1
      106 GETIMPORT                        R23 K6 [require]
      108 GETTABLEKS                       R24 R16 K30 ["SpecialAttributeSection"]
      110 CALL                             R23 1 1
      111 GETIMPORT                        R24 K6 [require]
      113 GETTABLEKS                       R25 R16 K31 ["ThumbnailSkinColorSelector"]
      115 CALL                             R24 1 1
      116 GETIMPORT                        R25 K6 [require]
      118 GETTABLEKS                       R26 R16 K32 ["UGCBundleValidation"]
      120 CALL                             R25 1 1
      121 GETIMPORT                        R26 K6 [require]
      123 GETTABLEKS                       R27 R0 K16 ["Src"]
      125 GETTABLEKS                       R27 R27 K33 ["Localization"]
      127 GETTABLEKS                       R27 R27 K34 ["getLocalizedAssetTextMap"]
      129 CALL                             R26 1 1
      130 GETIMPORT                        R27 K6 [require]
      132 GETTABLEKS                       R28 R0 K16 ["Src"]
      134 GETTABLEKS                       R28 R28 K35 ["Flags"]
      136 GETTABLEKS                       R28 R28 K36 ["getFFlagToolboxAssetConfigGroupOwnership"]
      138 CALL                             R27 1 1
      139 GETIMPORT                        R28 K6 [require]
      141 GETTABLEKS                       R29 R0 K16 ["Src"]
      143 GETTABLEKS                       R29 R29 K35 ["Flags"]
      145 GETTABLEKS                       R29 R29 K37 ["getFFlagToolboxHideSpecialAttributeForNonAvatarItems"]
      147 CALL                             R28 1 1
      148 GETIMPORT                        R29 K6 [require]
      150 GETTABLEKS                       R30 R0 K16 ["Src"]
      152 GETTABLEKS                       R30 R30 K35 ["Flags"]
      154 GETTABLEKS                       R30 R30 K38 ["getFFlagToolboxPublishOnApproval"]
      156 CALL                             R29 1 1
      157 GETIMPORT                        R30 K6 [require]
      159 GETTABLEKS                       R31 R0 K16 ["Src"]
      161 GETTABLEKS                       R31 R31 K35 ["Flags"]
      163 GETTABLEKS                       R31 R31 K39 ["getFFlagToolboxThumbnailSkinColor"]
      165 CALL                             R30 1 1
      166 GETTABLEKS                       R31 R6 K40 ["PureComponent"]
      168 LOADK                            R33 K41 ["AvatarItemSection"]
      169 NAMECALL                         R31 R31 K42 ["extend"]
      171 CALL                             R31 2 1
      172 DUPCLOSURE                       R32 K43 [PROTO_4]
      173 CAPTURE                          VAL R13
      174 SETTABLEKS                       R32 R31 K44 ["init"]
      176 DUPCLOSURE                       R32 K45 [PROTO_5]
      177 CAPTURE                          VAL R14
      178 CAPTURE                          VAL R12
      179 CAPTURE                          VAL R5
      180 CAPTURE                          VAL R3
      181 CAPTURE                          VAL R26
      182 SETTABLEKS                       R32 R31 K46 ["getMissingOptionalPartsMessage"]
      184 DUPCLOSURE                       R32 K47 [PROTO_6]
      185 CAPTURE                          VAL R14
      186 CAPTURE                          VAL R12
      187 CAPTURE                          VAL R5
      188 CAPTURE                          VAL R3
      189 SETTABLEKS                       R32 R31 K48 ["getUnknownMeshPartMessage"]
      191 DUPCLOSURE                       R32 K49 [PROTO_7]
      192 CAPTURE                          VAL R12
      193 CAPTURE                          VAL R14
      194 CAPTURE                          VAL R6
      195 CAPTURE                          VAL R3
      196 CAPTURE                          VAL R19
      197 CAPTURE                          VAL R18
      198 CAPTURE                          VAL R27
      199 CAPTURE                          VAL R5
      200 CAPTURE                          VAL R13
      201 CAPTURE                          VAL R17
      202 CAPTURE                          VAL R30
      203 CAPTURE                          VAL R15
      204 CAPTURE                          VAL R24
      205 CAPTURE                          VAL R20
      206 CAPTURE                          VAL R10
      207 CAPTURE                          VAL R25
      208 CAPTURE                          VAL R29
      209 CAPTURE                          VAL R22
      210 CAPTURE                          VAL R2
      211 CAPTURE                          VAL R21
      212 CAPTURE                          VAL R28
      213 CAPTURE                          VAL R23
      214 SETTABLEKS                       R32 R31 K50 ["render"]
      216 MOVE                             R32 R8
      217 DUPTABLE                         R33 K52 [{"Localization", "Stylizer"}]
      218 GETTABLEKS                       R34 R7 K33 ["Localization"]
      220 SETTABLEKS                       R34 R33 K33 ["Localization"]
      222 GETTABLEKS                       R34 R7 K51 ["Stylizer"]
      224 SETTABLEKS                       R34 R33 K51 ["Stylizer"]
      226 CALL                             R32 1 1
      227 MOVE                             R33 R31
      228 CALL                             R32 1 1
      229 MOVE                             R31 R32
      230 RETURN                           R31 1
