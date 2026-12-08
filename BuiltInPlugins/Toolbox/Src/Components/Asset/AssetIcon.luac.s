PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+8]
        2 GETUPVAL                         R2 1
        3 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R1 K2 [table.insert]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K3 ["constructAssetThumbnailUrl"]
       13 MOVE                             R2 R0
       14 GETUPVAL                         R3 3
       15 GETTABLEKS                       R3 R3 K4 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K4 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       20 CALL                             R1 3 1
       21 GETUPVAL                         R3 1
       22 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       24 MOVE                             R4 R1
       25 GETIMPORT                        R2 K2 [table.insert]
       27 CALL                             R2 2 0
       28 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 OR                               R3 R4 R2
        3 LOADNIL                          R4
        4 GETTABLEKS                       R5 R3 K1 ["assetMediaIds"]
        6 FASTCALL1                        TYPE R5 ; [+3]
        7 MOVE                             R7 R5
        8 GETIMPORT                        R6 K3 [type]
       10 CALL                             R6 1 1
       11 JUMPIFNOTEQKS                    R6 K4 ["table"] ; [+31]
       13 LENGTH                           R6 R5
       14 LOADN                            R7 0
       15 JUMPIFNOTLT                      R7 R6 ; [+27]
       17 JUMPIFNOT                        R1 ; [+8]
       18 NEWTABLE                         R6 0 1
       20 GETTABLEKS                       R7 R3 K5 ["assetId"]
       22 SETLIST                          R6 R7 1 [1]
       24 MOVE                             R4 R6
       25 JUMP                             ; [+7]
       26 NEWTABLE                         R6 0 1
       28 GETTABLEKS                       R7 R0 K6 ["thumbnailUrl"]
       30 SETLIST                          R6 R7 1 [1]
       32 MOVE                             R4 R6
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K7 ["forEach"]
       36 MOVE                             R7 R5
       37 NEWCLOSURE                       R8 P0
       38 CAPTURE                          VAL R1
       39 CAPTURE                          REF R4
       40 CAPTURE                          UPVAL U1
       41 CAPTURE                          UPVAL U2
       42 CALL                             R6 2 0
       43 CLOSEUPVALS                      R4
       44 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K4 ["Modal"]
        8 GETTABLEKS                       R1 R0 K5 ["onTooltipTriggered"]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K6 ["assetId"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K7 ["TOOLTIP_TYPE"]
       16 GETTABLEKS                       R3 R3 K8 ["ASSET_ICON"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["onAssetPreviewButtonClicked"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["assetTileLocation"]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K1 ["ASSET_TILE_LOCATION"]
        6 GETTABLEKS                       R4 R4 K2 ["MORE_FROM"]
        8 JUMPIFEQ                         R2 R4 ; [+2]
       10 LOADB                            R3 0 +1
       11 LOADB                            R3 1
       12 GETUPVAL                         R5 2
       13 GETTABLEKS                       R5 R5 K3 ["assetMediaLogged"]
       15 GETTABLE                         R4 R5 R0
       16 JUMPIFNOT                        R4 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K3 ["assetMediaLogged"]
       21 LOADB                            R5 1
       22 SETTABLE                         R5 R4 R0
       23 JUMPIFNOT                        R3 ; [+6]
       24 GETUPVAL                         R4 1
       25 GETTABLEKS                       R4 R4 K4 ["ASSET_MEDIA_IMPRESSION_SOURCE"]
       27 GETTABLEKS                       R4 R4 K5 ["ON_HOVER_MORE_FROM"]
       29 JUMP                             ; [+14]
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K1 ["ASSET_TILE_LOCATION"]
       33 GETTABLEKS                       R5 R5 K6 ["BROWSE"]
       35 JUMPIFNOTEQ                      R2 R5 ; [+7]
       37 GETUPVAL                         R4 1
       38 GETTABLEKS                       R4 R4 K4 ["ASSET_MEDIA_IMPRESSION_SOURCE"]
       40 GETTABLEKS                       R4 R4 K7 ["ON_HOVER_BROWSE"]
       42 JUMP                             ; [+1]
       43 LOADK                            R4 K8 [""]
       44 GETUPVAL                         R5 2
       45 GETTABLEKS                       R5 R5 K9 ["props"]
       47 GETTABLEKS                       R5 R5 K10 ["AssetAnalytics"]
       49 NAMECALL                         R5 R5 K11 ["get"]
       51 CALL                             R5 1 1
       52 GETUPVAL                         R7 2
       53 GETTABLEKS                       R7 R7 K9 ["props"]
       55 GETTABLEKS                       R7 R7 K12 ["assetData"]
       57 GETUPVAL                         R9 2
       58 GETTABLEKS                       R9 R9 K13 ["state"]
       60 GETTABLEKS                       R9 R9 K14 ["imageIdsForCarousel"]
       62 GETTABLE                         R8 R9 R0
       63 MOVE                             R9 R0
       64 GETUPVAL                         R10 2
       65 GETTABLEKS                       R10 R10 K9 ["props"]
       67 GETTABLEKS                       R10 R10 K15 ["searchId"]
       69 MOVE                             R11 R4
       70 JUMPIFNOT                        R3 ; [+6]
       71 GETUPVAL                         R12 2
       72 GETTABLEKS                       R12 R12 K9 ["props"]
       74 GETTABLEKS                       R12 R12 K16 ["originalAssetId"]
       76 JUMP                             ; [+1]
       77 LOADNIL                          R12
       78 NAMECALL                         R5 R5 K17 ["logAssetMediaImpression"]
       80 CALL                             R5 7 0
       81 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["LogAssetMediaImpression"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["LogAssetMediaImpression"]
        3 MOVE                             R2 R0
        4 LOADB                            R3 1
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["constructAssetThumbnailUrl"]
        3 GETTABLEKS                       R3 R1 K1 ["assetId"]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K2 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K2 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       11 CALL                             R2 3 1
       12 SETTABLEKS                       R2 R0 K3 ["thumbnailUrl"]
       14 DUPTABLE                         R3 K8 [{["isHovered"] = False, ["imageUrlsForCarousel"], ["imageIdsForCarousel"]}]
       15 LOADB                            R6 0
       16 MOVE                             R7 R1
       17 NAMECALL                         R4 R0 K9 ["_createImageDataForCarousel"]
       19 CALL                             R4 3 1
       20 SETTABLEKS                       R4 R3 K6 ["imageUrlsForCarousel"]
       22 LOADB                            R6 1
       23 MOVE                             R7 R1
       24 NAMECALL                         R4 R0 K9 ["_createImageDataForCarousel"]
       26 CALL                             R4 3 1
       27 SETTABLEKS                       R4 R3 K7 ["imageIdsForCarousel"]
       29 SETTABLEKS                       R3 R0 K10 ["state"]
       31 NEWCLOSURE                       R3 P0
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R1
       34 CAPTURE                          UPVAL U1
       35 SETTABLEKS                       R3 R0 K11 ["onMouseEnter"]
       37 NEWCLOSURE                       R3 P1
       38 CAPTURE                          VAL R0
       39 SETTABLEKS                       R3 R0 K12 ["onMouseLeave"]
       41 NEWCLOSURE                       R3 P2
       42 CAPTURE                          VAL R0
       43 SETTABLEKS                       R3 R0 K13 ["onAssetPreviewButtonClicked"]
       45 NEWTABLE                         R3 0 0
       47 SETTABLEKS                       R3 R0 K14 ["assetMediaLogged"]
       49 NEWCLOSURE                       R3 P3
       50 CAPTURE                          VAL R1
       51 CAPTURE                          UPVAL U1
       52 CAPTURE                          VAL R0
       53 SETTABLEKS                       R3 R0 K15 ["LogAssetMediaImpression"]
       55 NEWCLOSURE                       R3 P4
       56 CAPTURE                          VAL R0
       57 SETTABLEKS                       R3 R0 K16 ["OnImageCarouselChange"]
       59 NEWCLOSURE                       R3 P5
       60 CAPTURE                          VAL R0
       61 SETTABLEKS                       R3 R0 K17 ["OnSetImageCarouselImages"]
       63 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R1 K1 ["assetId"]
        4 GETTABLEKS                       R4 R2 K1 ["assetId"]
        6 JUMPIFEQ                         R3 R4 ; [+15]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K2 ["constructAssetThumbnailUrl"]
       11 GETTABLEKS                       R4 R2 K1 ["assetId"]
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K3 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K3 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       19 CALL                             R3 3 1
       20 SETTABLEKS                       R3 R0 K4 ["thumbnailUrl"]
       22 GETTABLEKS                       R3 R1 K5 ["assetMediaIds"]
       24 GETTABLEKS                       R4 R2 K5 ["assetMediaIds"]
       26 JUMPIFEQ                         R3 R4 ; [+19]
       28 DUPTABLE                         R5 K8 [{"imageUrlsForCarousel", "imageIdsForCarousel"}]
       29 LOADB                            R8 0
       30 LOADNIL                          R9
       31 NAMECALL                         R6 R0 K9 ["_createImageDataForCarousel"]
       33 CALL                             R6 3 1
       34 SETTABLEKS                       R6 R5 K6 ["imageUrlsForCarousel"]
       36 LOADB                            R8 1
       37 LOADNIL                          R9
       38 NAMECALL                         R6 R0 K9 ["_createImageDataForCarousel"]
       40 CALL                             R6 3 1
       41 SETTABLEKS                       R6 R5 K7 ["imageIdsForCarousel"]
       43 NAMECALL                         R3 R0 K10 ["setState"]
       45 CALL                             R3 2 0
       46 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["assetId"]
        4 GETTABLEKS                       R3 R1 K2 ["assetName"]
        6 GETTABLEKS                       R5 R1 K4 ["LayoutOrder"]
        8 ORK                              R4 R5 K3 [0]
        9 GETTABLEKS                       R5 R1 K5 ["backgroundIndex"]
       11 GETTABLEKS                       R6 R1 K6 ["isEndorsed"]
       13 GETTABLEKS                       R7 R1 K7 ["typeId"]
       15 GETTABLEKS                       R8 R1 K8 ["isPackage"]
       17 GETTABLEKS                       R9 R1 K9 ["currentSoundId"]
       19 GETTABLEKS                       R10 R1 K10 ["isLoading"]
       21 GETTABLEKS                       R11 R0 K11 ["onMouseEnter"]
       23 GETTABLEKS                       R12 R0 K12 ["onMouseLeave"]
       25 GETTABLEKS                       R13 R0 K13 ["state"]
       27 GETTABLEKS                       R13 R13 K14 ["isHovered"]
       29 GETTABLEKS                       R14 R1 K14 ["isHovered"]
       31 GETTABLEKS                       R15 R1 K15 ["status"]
       33 GETTABLEKS                       R16 R0 K16 ["thumbnailUrl"]
       35 GETTABLEKS                       R17 R1 K17 ["Modal"]
       37 GETTABLEKS                       R17 R17 K18 ["modalStatus"]
       39 MOVE                             R20 R2
       40 GETUPVAL                         R21 0
       41 GETTABLEKS                       R21 R21 K19 ["TOOLTIP_TYPE"]
       43 GETTABLEKS                       R21 R21 K20 ["ASSET_ICON"]
       45 NAMECALL                         R18 R17 K21 ["canShowCurrentTooltip"]
       47 CALL                             R18 3 1
       48 GETIMPORT                        R20 K25 [Enum.AssetType.Audio]
       50 GETTABLEKS                       R20 R20 K26 ["Value"]
       52 JUMPIFEQ                         R7 R20 ; [+2]
       54 LOADB                            R19 0 +1
       55 LOADB                            R19 1
       56 MOVE                             R20 R15
       57 JUMPIFNOT                        R20 ; [+4]
       58 GETUPVAL                         R21 1
       59 GETTABLEKS                       R21 R21 K27 ["AssetStatus"]
       61 GETTABLE                         R20 R21 R15
       62 GETUPVAL                         R22 2
       63 GETTABLEKS                       R22 R22 K28 ["getTabForCategoryName"]
       65 GETTABLEKS                       R23 R1 K29 ["categoryName"]
       67 CALL                             R22 1 1
       68 GETUPVAL                         R23 2
       69 GETTABLEKS                       R23 R23 K30 ["CREATIONS"]
       71 JUMPIFEQ                         R22 R23 ; [+2]
       73 LOADB                            R21 0 +1
       74 LOADB                            R21 1
       75 DUPTABLE                         R22 K38 [{"UICorner", "AssetImage", "Badge", "PreviewAudioButton", "AudioProgressBar", "AssetPreviewTriggerButton", "AssetStatus", "TooltipWrapper"}]
       76 GETUPVAL                         R23 3
       77 GETTABLEKS                       R23 R23 K39 ["createElement"]
       79 LOADK                            R24 K31 ["UICorner"]
       80 DUPTABLE                         R25 K41 [{"CornerRadius"}]
       81 GETIMPORT                        R26 K44 [UDim.new]
       83 LOADN                            R27 0
       84 GETUPVAL                         R28 0
       85 GETTABLEKS                       R28 R28 K45 ["ASSET_CORNER_RADIUS"]
       87 CALL                             R26 2 1
       88 SETTABLEKS                       R26 R25 K40 ["CornerRadius"]
       90 CALL                             R23 2 1
       91 SETTABLEKS                       R23 R22 K31 ["UICorner"]
       93 GETTABLEKS                       R24 R0 K13 ["state"]
       95 GETTABLEKS                       R24 R24 K46 ["imageUrlsForCarousel"]
       97 JUMPIFEQKNIL                     R24 ; [+55]
       99 GETUPVAL                         R23 3
      100 GETTABLEKS                       R23 R23 K39 ["createElement"]
      102 GETUPVAL                         R24 4
      103 DUPTABLE                         R25 K58 [{["AutoAdvanceTimer"], ["ImageScaleType"], ["ImageCornerRadius"], ["ImageStrings"], ["OnImageChange"], ["OnImageChangeTransparencyThreshold"], ["OnSetImages"], ["ResetWhenHoveredOff"] = True, ["Size"], ["DisableAnimations"]}]
      104 GETUPVAL                         R26 0
      105 GETTABLEKS                       R26 R26 K59 ["ASSET_TILE_IMAGE_CAROUSEL_AUTO_ADVANCE_TIMER"]
      107 SETTABLEKS                       R26 R25 K47 ["AutoAdvanceTimer"]
      109 GETIMPORT                        R26 K62 [Enum.ScaleType.Crop]
      111 SETTABLEKS                       R26 R25 K48 ["ImageScaleType"]
      113 GETUPVAL                         R26 0
      114 GETTABLEKS                       R26 R26 K45 ["ASSET_CORNER_RADIUS"]
      116 SETTABLEKS                       R26 R25 K49 ["ImageCornerRadius"]
      118 GETTABLEKS                       R26 R0 K13 ["state"]
      120 GETTABLEKS                       R26 R26 K46 ["imageUrlsForCarousel"]
      122 SETTABLEKS                       R26 R25 K50 ["ImageStrings"]
      124 GETTABLEKS                       R26 R0 K63 ["OnImageCarouselChange"]
      126 SETTABLEKS                       R26 R25 K51 ["OnImageChange"]
      128 GETUPVAL                         R26 0
      129 GETTABLEKS                       R26 R26 K64 ["IMAGE_CAROUSEL_ON_IMAGE_CHANGE_TRANSPARENCY_THRESHOLD"]
      131 SETTABLEKS                       R26 R25 K52 ["OnImageChangeTransparencyThreshold"]
      133 GETTABLEKS                       R26 R0 K65 ["OnSetImageCarouselImages"]
      135 SETTABLEKS                       R26 R25 K53 ["OnSetImages"]
      137 GETIMPORT                        R26 K68 [UDim2.fromScale]
      139 LOADN                            R27 1
      140 LOADN                            R28 1
      141 CALL                             R26 2 1
      142 SETTABLEKS                       R26 R25 K56 ["Size"]
      144 GETUPVAL                         R27 5
      145 JUMPIFNOT                        R27 ; [+2]
      146 LOADB                            R26 1
      147 JUMP                             ; [+1]
      148 LOADNIL                          R26
      149 SETTABLEKS                       R26 R25 K57 ["DisableAnimations"]
      151 CALL                             R23 2 1
      152 JUMP                             ; [+33]
      153 GETUPVAL                         R23 3
      154 GETTABLEKS                       R23 R23 K39 ["createElement"]
      156 GETUPVAL                         R24 6
      157 DUPTABLE                         R25 K74 [{["BackgroundTransparency"] = 1, ["Size"], ["Image"], ["defaultImage"] = ""}]
      158 GETIMPORT                        R26 K68 [UDim2.fromScale]
      160 LOADN                            R27 1
      161 LOADN                            R28 1
      162 CALL                             R26 2 1
      163 SETTABLEKS                       R26 R25 K56 ["Size"]
      165 SETTABLEKS                       R16 R25 K71 ["Image"]
      167 DUPTABLE                         R26 K75 [{"UICorner"}]
      168 GETUPVAL                         R27 3
      169 GETTABLEKS                       R27 R27 K39 ["createElement"]
      171 LOADK                            R28 K31 ["UICorner"]
      172 DUPTABLE                         R29 K41 [{"CornerRadius"}]
      173 GETIMPORT                        R30 K44 [UDim.new]
      175 LOADN                            R31 0
      176 GETUPVAL                         R32 0
      177 GETTABLEKS                       R32 R32 K45 ["ASSET_CORNER_RADIUS"]
      179 CALL                             R30 2 1
      180 SETTABLEKS                       R30 R29 K40 ["CornerRadius"]
      182 CALL                             R27 2 1
      183 SETTABLEKS                       R27 R26 K31 ["UICorner"]
      185 CALL                             R23 3 1
      186 SETTABLEKS                       R23 R22 K32 ["AssetImage"]
      188 JUMPIF                           R6 ; [+1]
      189 JUMPIFNOT                        R8 ; [+13]
      190 GETUPVAL                         R23 3
      191 GETTABLEKS                       R23 R23 K39 ["createElement"]
      193 GETUPVAL                         R24 7
      194 DUPTABLE                         R25 K77 [{"assetId", "isPackage", "floatLeft"}]
      195 SETTABLEKS                       R2 R25 K1 ["assetId"]
      197 SETTABLEKS                       R8 R25 K8 ["isPackage"]
      199 SETTABLEKS                       R19 R25 K76 ["floatLeft"]
      201 CALL                             R23 2 1
      202 JUMP                             ; [+1]
      203 LOADNIL                          R23
      204 SETTABLEKS                       R23 R22 K33 ["Badge"]
      206 MOVE                             R23 R19
      207 JUMPIFNOT                        R23 ; [+12]
      208 GETUPVAL                         R23 3
      209 GETTABLEKS                       R23 R23 K39 ["createElement"]
      211 GETUPVAL                         R24 8
      212 DUPTABLE                         R25 K80 [{["ZIndex"] = 3, ["assetId"], ["currentSoundId"], ["isLoading"]}]
      213 SETTABLEKS                       R2 R25 K1 ["assetId"]
      215 SETTABLEKS                       R9 R25 K9 ["currentSoundId"]
      217 SETTABLEKS                       R10 R25 K10 ["isLoading"]
      219 CALL                             R23 2 1
      220 SETTABLEKS                       R23 R22 K34 ["PreviewAudioButton"]
      222 MOVE                             R23 R19
      223 JUMPIFNOT                        R23 ; [+33]
      224 GETUPVAL                         R23 3
      225 GETTABLEKS                       R23 R23 K39 ["createElement"]
      227 GETUPVAL                         R24 9
      228 DUPTABLE                         R25 K83 [{["AnchorPoint"], ["assetId"], ["currentSoundId"], ["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      229 GETIMPORT                        R26 K85 [Vector2.new]
      231 LOADN                            R27 0
      232 LOADN                            R28 1
      233 CALL                             R26 2 1
      234 SETTABLEKS                       R26 R25 K81 ["AnchorPoint"]
      236 SETTABLEKS                       R2 R25 K1 ["assetId"]
      238 SETTABLEKS                       R9 R25 K9 ["currentSoundId"]
      240 GETIMPORT                        R26 K68 [UDim2.fromScale]
      242 LOADN                            R27 0
      243 LOADN                            R28 1
      244 CALL                             R26 2 1
      245 SETTABLEKS                       R26 R25 K82 ["Position"]
      247 GETIMPORT                        R26 K86 [UDim2.new]
      249 LOADN                            R27 1
      250 LOADN                            R28 0
      251 LOADN                            R29 0
      252 LOADN                            R30 2
      253 CALL                             R26 4 1
      254 SETTABLEKS                       R26 R25 K56 ["Size"]
      256 CALL                             R23 2 1
      257 SETTABLEKS                       R23 R22 K35 ["AudioProgressBar"]
      259 NOT                              R23 R21
      260 JUMPIFNOT                        R23 ; [+15]
      261 GETUPVAL                         R23 3
      262 GETTABLEKS                       R23 R23 K39 ["createElement"]
      264 GETUPVAL                         R24 10
      265 DUPTABLE                         R25 K91 [{["position"], ["ShowIcon"], ["onClick"], ["ZIndex"] = 2}]
      266 GETUPVAL                         R26 11
      267 SETTABLEKS                       R26 R25 K87 ["position"]
      269 SETTABLEKS                       R14 R25 K88 ["ShowIcon"]
      271 GETTABLEKS                       R26 R0 K92 ["onAssetPreviewButtonClicked"]
      273 SETTABLEKS                       R26 R25 K89 ["onClick"]
      275 CALL                             R23 2 1
      276 SETTABLEKS                       R23 R22 K36 ["AssetPreviewTriggerButton"]
      278 MOVE                             R23 R14
      279 JUMPIFNOT                        R23 ; [+23]
      280 MOVE                             R23 R20
      281 JUMPIFNOT                        R23 ; [+21]
      282 GETUPVAL                         R23 3
      283 GETTABLEKS                       R23 R23 K39 ["createElement"]
      285 LOADK                            R24 K93 ["ImageLabel"]
      286 DUPTABLE                         R25 K94 [{["Position"], ["AnchorPoint"], ["Size"], ["Image"], ["BackgroundTransparency"] = 1}]
      287 GETUPVAL                         R26 12
      288 SETTABLEKS                       R26 R25 K82 ["Position"]
      290 GETIMPORT                        R26 K85 [Vector2.new]
      292 LOADK                            R27 K95 [0.5]
      293 LOADK                            R28 K95 [0.5]
      294 CALL                             R26 2 1
      295 SETTABLEKS                       R26 R25 K81 ["AnchorPoint"]
      297 GETUPVAL                         R26 13
      298 SETTABLEKS                       R26 R25 K56 ["Size"]
      300 SETTABLEKS                       R20 R25 K71 ["Image"]
      302 CALL                             R23 2 1
      303 SETTABLEKS                       R23 R22 K27 ["AssetStatus"]
      305 MOVE                             R23 R13
      306 JUMPIFNOT                        R23 ; [+12]
      307 GETUPVAL                         R23 3
      308 GETTABLEKS                       R23 R23 K39 ["createElement"]
      310 GETUPVAL                         R24 14
      311 DUPTABLE                         R25 K97 [{"Text", "canShowCurrentTooltip", "isHovered"}]
      312 SETTABLEKS                       R3 R25 K96 ["Text"]
      314 SETTABLEKS                       R18 R25 K21 ["canShowCurrentTooltip"]
      316 SETTABLEKS                       R13 R25 K14 ["isHovered"]
      318 CALL                             R23 2 1
      319 SETTABLEKS                       R23 R22 K37 ["TooltipWrapper"]
      321 GETUPVAL                         R23 3
      322 GETTABLEKS                       R23 R23 K39 ["createElement"]
      324 GETUPVAL                         R24 15
      325 NEWTABLE                         R25 8 0
      327 SETTABLEKS                       R5 R25 K5 ["backgroundIndex"]
      329 GETIMPORT                        R26 K68 [UDim2.fromScale]
      331 LOADN                            R27 1
      332 LOADN                            R28 1
      333 CALL                             R26 2 1
      334 SETTABLEKS                       R26 R25 K56 ["Size"]
      336 GETIMPORT                        R26 K100 [Enum.SizeConstraint.RelativeXX]
      338 SETTABLEKS                       R26 R25 K98 ["SizeConstraint"]
      340 LOADN                            R26 1
      341 SETTABLEKS                       R26 R25 K78 ["ZIndex"]
      343 SETTABLEKS                       R4 R25 K4 ["LayoutOrder"]
      345 GETUPVAL                         R26 3
      346 GETTABLEKS                       R26 R26 K101 ["Event"]
      348 GETTABLEKS                       R26 R26 K102 ["MouseEnter"]
      350 SETTABLE                         R11 R25 R26
      351 GETUPVAL                         R26 3
      352 GETTABLEKS                       R26 R26 K101 ["Event"]
      354 GETTABLEKS                       R26 R26 K103 ["MouseLeave"]
      356 SETTABLE                         R12 R25 R26
      357 MOVE                             R26 R22
      358 CALL                             R23 3 -1
      359 RETURN                           R23 -1

PROTO_11:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 GETTABLEKS                       R3 R0 K0 ["assets"]
        7 GETTABLEKS                       R3 R3 K1 ["idToAssetMap"]
        9 JUMPIFEQKNIL                     R3 ; [+9]
       11 GETTABLEKS                       R3 R0 K0 ["assets"]
       13 GETTABLEKS                       R3 R3 K1 ["idToAssetMap"]
       15 GETTABLEKS                       R4 R1 K2 ["assetId"]
       17 GETTABLE                         R2 R3 R4
       18 JUMP                             ; [+1]
       19 LOADNIL                          R2
       20 GETTABLEKS                       R3 R0 K3 ["sound"]
       22 JUMPIF                           R3 ; [+2]
       23 NEWTABLE                         R3 0 0
       25 GETTABLEKS                       R4 R0 K4 ["pageInfo"]
       27 JUMPIF                           R4 ; [+2]
       28 NEWTABLE                         R4 0 0
       30 GETTABLEKS                       R6 R4 K6 ["selectedBackgroundIndex"]
       32 ORK                              R5 R6 K5 [1]
       33 GETTABLEKS                       R7 R4 K8 ["hoveredBackgroundIndex"]
       35 ORK                              R6 R7 K7 [0]
       36 GETTABLEKS                       R7 R4 K9 ["categoryName"]
       38 JUMPIF                           R7 ; [+5]
       39 GETUPVAL                         R7 0
       40 GETTABLEKS                       R7 R7 K10 ["DEFAULT"]
       42 GETTABLEKS                       R7 R7 K11 ["name"]
       44 DUPTABLE                         R8 K18 [{"assetData", "assetMediaIds", "backgroundIndex", "categoryName", "elapsedTime", "searchId", "totalTime"}]
       45 SETTABLEKS                       R2 R8 K12 ["assetData"]
       47 JUMPIFNOT                        R2 ; [+8]
       48 GETTABLEKS                       R10 R2 K19 ["Asset"]
       50 JUMPIFNOT                        R10 ; [+5]
       51 GETTABLEKS                       R9 R2 K19 ["Asset"]
       53 GETTABLEKS                       R9 R9 K20 ["AssetMediaIds"]
       55 JUMP                             ; [+1]
       56 LOADNIL                          R9
       57 SETTABLEKS                       R9 R8 K13 ["assetMediaIds"]
       59 JUMPIFEQKN                       R6 K7 [0] ; [+3]
       61 MOVE                             R9 R6
       62 JUMPIF                           R9 ; [+1]
       63 MOVE                             R9 R5
       64 SETTABLEKS                       R9 R8 K14 ["backgroundIndex"]
       66 SETTABLEKS                       R7 R8 K9 ["categoryName"]
       68 GETTABLEKS                       R10 R3 K15 ["elapsedTime"]
       70 ORK                              R9 R10 K7 [0]
       71 SETTABLEKS                       R9 R8 K15 ["elapsedTime"]
       73 GETTABLEKS                       R9 R4 K16 ["searchId"]
       75 SETTABLEKS                       R9 R8 K16 ["searchId"]
       77 GETTABLEKS                       R10 R3 K17 ["totalTime"]
       79 ORK                              R9 R10 K7 [0]
       80 SETTABLEKS                       R9 R8 K17 ["totalTime"]
       82 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Roact"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["RoactRodux"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["Framework"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R1 K9 ["Dash"]
       32 CALL                             R5 1 1
       33 GETTABLEKS                       R6 R0 K10 ["Src"]
       35 GETTABLEKS                       R6 R6 K11 ["Util"]
       37 GETIMPORT                        R7 K5 [require]
       39 GETTABLEKS                       R8 R6 K12 ["Analytics"]
       41 GETTABLEKS                       R8 R8 K13 ["AssetAnalyticsContextItem"]
       43 CALL                             R7 1 1
       44 GETIMPORT                        R8 K5 [require]
       46 GETTABLEKS                       R9 R6 K14 ["Constants"]
       48 CALL                             R8 1 1
       49 GETIMPORT                        R9 K5 [require]
       51 GETTABLEKS                       R10 R6 K15 ["Images"]
       53 CALL                             R9 1 1
       54 GETIMPORT                        R10 K5 [require]
       56 GETTABLEKS                       R11 R6 K16 ["Urls"]
       58 CALL                             R10 1 1
       59 GETTABLEKS                       R11 R0 K10 ["Src"]
       61 GETTABLEKS                       R11 R11 K17 ["Types"]
       63 GETIMPORT                        R12 K5 [require]
       65 GETTABLEKS                       R13 R11 K18 ["Category"]
       67 CALL                             R12 1 1
       68 GETIMPORT                        R13 K5 [require]
       70 GETTABLEKS                       R14 R0 K10 ["Src"]
       72 GETTABLEKS                       R14 R14 K19 ["Components"]
       74 GETTABLEKS                       R14 R14 K20 ["Asset"]
       76 GETTABLEKS                       R14 R14 K21 ["AssetIconBadge"]
       78 CALL                             R13 1 1
       79 GETIMPORT                        R14 K5 [require]
       81 GETTABLEKS                       R15 R0 K10 ["Src"]
       83 GETTABLEKS                       R15 R15 K19 ["Components"]
       85 GETTABLEKS                       R15 R15 K20 ["Asset"]
       87 GETTABLEKS                       R15 R15 K22 ["AssetBackground"]
       89 CALL                             R14 1 1
       90 GETIMPORT                        R15 K5 [require]
       92 GETTABLEKS                       R16 R0 K10 ["Src"]
       94 GETTABLEKS                       R16 R16 K19 ["Components"]
       96 GETTABLEKS                       R16 R16 K23 ["Audio"]
       98 GETTABLEKS                       R16 R16 K24 ["AudioPreviewButton"]
      100 CALL                             R15 1 1
      101 GETIMPORT                        R16 K5 [require]
      103 GETTABLEKS                       R17 R0 K10 ["Src"]
      105 GETTABLEKS                       R17 R17 K19 ["Components"]
      107 GETTABLEKS                       R17 R17 K23 ["Audio"]
      109 GETTABLEKS                       R17 R17 K25 ["AudioProgressBar"]
      111 CALL                             R16 1 1
      112 GETIMPORT                        R17 K5 [require]
      114 GETTABLEKS                       R18 R0 K10 ["Src"]
      116 GETTABLEKS                       R18 R18 K19 ["Components"]
      118 GETTABLEKS                       R18 R18 K26 ["ImageWithDefault"]
      120 CALL                             R17 1 1
      121 GETIMPORT                        R18 K5 [require]
      123 GETTABLEKS                       R19 R0 K10 ["Src"]
      125 GETTABLEKS                       R19 R19 K19 ["Components"]
      127 GETTABLEKS                       R19 R19 K27 ["TooltipWrapper"]
      129 CALL                             R18 1 1
      130 GETIMPORT                        R19 K5 [require]
      132 GETTABLEKS                       R20 R0 K10 ["Src"]
      134 GETTABLEKS                       R20 R20 K19 ["Components"]
      136 GETTABLEKS                       R20 R20 K20 ["Asset"]
      138 GETTABLEKS                       R20 R20 K28 ["Preview"]
      140 GETTABLEKS                       R20 R20 K29 ["PopUpWrapperButton"]
      142 CALL                             R19 1 1
      143 GETIMPORT                        R20 K5 [require]
      145 GETTABLEKS                       R21 R0 K10 ["Src"]
      147 GETTABLEKS                       R21 R21 K30 ["ContextServices"]
      149 GETTABLEKS                       R21 R21 K31 ["ModalContext"]
      151 CALL                             R20 1 1
      152 GETTABLEKS                       R21 R4 K32 ["UI"]
      154 GETTABLEKS                       R21 R21 K33 ["ImageCarousel"]
      156 GETTABLEKS                       R22 R4 K30 ["ContextServices"]
      158 GETTABLEKS                       R23 R22 K34 ["withContext"]
      160 GETTABLEKS                       R24 R2 K35 ["PureComponent"]
      162 LOADK                            R26 K36 ["AssetIcon"]
      163 NAMECALL                         R24 R24 K37 ["extend"]
      165 CALL                             R24 2 1
      166 GETIMPORT                        R25 K40 [UDim2.new]
      168 LOADN                            R26 1
      169 LOADN                            R27 -14
      170 LOADN                            R28 0
      171 LOADN                            R29 14
      172 CALL                             R25 4 1
      173 GETIMPORT                        R26 K42 [UDim2.fromOffset]
      175 LOADN                            R27 14
      176 LOADN                            R28 14
      177 CALL                             R26 2 1
      178 GETIMPORT                        R27 K42 [UDim2.fromOffset]
      180 LOADN                            R28 16
      181 LOADN                            R29 16
      182 CALL                             R27 2 1
      183 GETIMPORT                        R28 K44 [game]
      185 LOADK                            R30 K45 ["ToolboxDisableImageCarouselAnimation"]
      186 NAMECALL                         R28 R28 K46 ["GetFastFlag"]
      188 CALL                             R28 2 1
      189 DUPCLOSURE                       R29 K47 [PROTO_1]
      190 CAPTURE                          VAL R5
      191 CAPTURE                          VAL R10
      192 CAPTURE                          VAL R8
      193 SETTABLEKS                       R29 R24 K48 ["_createImageDataForCarousel"]
      195 DUPCLOSURE                       R29 K49 [PROTO_8]
      196 CAPTURE                          VAL R10
      197 CAPTURE                          VAL R8
      198 SETTABLEKS                       R29 R24 K50 ["init"]
      200 DUPCLOSURE                       R29 K51 [PROTO_9]
      201 CAPTURE                          VAL R10
      202 CAPTURE                          VAL R8
      203 SETTABLEKS                       R29 R24 K52 ["didUpdate"]
      205 DUPCLOSURE                       R29 K53 [PROTO_10]
      206 CAPTURE                          VAL R8
      207 CAPTURE                          VAL R9
      208 CAPTURE                          VAL R12
      209 CAPTURE                          VAL R2
      210 CAPTURE                          VAL R21
      211 CAPTURE                          VAL R28
      212 CAPTURE                          VAL R17
      213 CAPTURE                          VAL R13
      214 CAPTURE                          VAL R15
      215 CAPTURE                          VAL R16
      216 CAPTURE                          VAL R19
      217 CAPTURE                          VAL R25
      218 CAPTURE                          VAL R26
      219 CAPTURE                          VAL R27
      220 CAPTURE                          VAL R18
      221 CAPTURE                          VAL R14
      222 SETTABLEKS                       R29 R24 K54 ["render"]
      224 MOVE                             R29 R23
      225 DUPTABLE                         R30 K58 [{"AssetAnalytics", "Stylizer", "Modal"}]
      226 SETTABLEKS                       R7 R30 K55 ["AssetAnalytics"]
      228 GETTABLEKS                       R31 R22 K56 ["Stylizer"]
      230 SETTABLEKS                       R31 R30 K56 ["Stylizer"]
      232 SETTABLEKS                       R20 R30 K57 ["Modal"]
      234 CALL                             R29 1 1
      235 MOVE                             R30 R24
      236 CALL                             R29 1 1
      237 MOVE                             R24 R29
      238 DUPCLOSURE                       R29 K59 [PROTO_11]
      239 CAPTURE                          VAL R12
      240 GETTABLEKS                       R30 R3 K60 ["connect"]
      242 MOVE                             R31 R29
      243 LOADNIL                          R32
      244 CALL                             R30 2 1
      245 MOVE                             R31 R24
      246 CALL                             R30 1 -1
      247 RETURN                           R30 -1
