PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createRef"]
        3 CALL                             R2 0 1
        4 SETTABLEKS                       R2 R0 K1 ["baseFrameRef"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["createRef"]
        9 CALL                             R2 0 1
       10 SETTABLEKS                       R2 R0 K2 ["layouterRef"]
       12 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["ScreenFlowType"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["FLOW_TYPE"]
        7 GETTABLEKS                       R3 R3 K3 ["EDIT_FLOW"]
        9 JUMPIFNOTEQ                      R2 R3 ; [+19]
       11 GETTABLEKS                       R2 R1 K4 ["PreviewType"]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K5 ["PreviewTypes"]
       16 GETTABLEKS                       R3 R3 K6 ["ImagePicker"]
       18 JUMPIFNOTEQ                      R2 R3 ; [+10]
       20 GETTABLEKS                       R2 R1 K7 ["getThumbnailStatus"]
       22 GETTABLEKS                       R3 R1 K8 ["Network"]
       24 GETTABLEKS                       R3 R3 K9 ["networkInterface"]
       26 GETTABLEKS                       R4 R1 K10 ["AssetId"]
       28 CALL                             R2 2 0
       29 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 FASTCALL1                        TYPEOF R2 ; [+2]
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+7]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K3 ["constructCreatorStoreConfigurationUrl"]
       10 GETUPVAL                         R1 0
       11 CALL                             R0 1 1
       12 JUMP                             ; [+4]
       13 GETUPVAL                         R0 2
       14 GETTABLEKS                       R0 R0 K4 ["getCreatorDashboardBaseUrl"]
       16 CALL                             R0 0 1
       17 GETUPVAL                         R1 3
       18 MOVE                             R3 R0
       19 NAMECALL                         R1 R1 K5 ["OpenBrowserWindow"]
       21 CALL                             R1 2 0
       22 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["TabItems"]
        8 GETTABLEKS                       R5 R1 K4 ["CurrentTab"]
       10 GETTABLEKS                       R6 R1 K5 ["AssetStatus"]
       12 GETTABLEKS                       R7 R1 K6 ["AssetId"]
       14 GETTABLEKS                       R8 R1 K7 ["AssetTypeEnum"]
       16 GETTABLEKS                       R9 R1 K8 ["TotalWidth"]
       18 GETTABLEKS                       R10 R1 K9 ["LayoutOrder"]
       20 GETTABLEKS                       R11 R1 K10 ["OnTabSelect"]
       22 GETTABLEKS                       R12 R1 K11 ["ChooseThumbnail"]
       24 GETTABLEKS                       R13 R1 K12 ["IconFile"]
       26 GETTABLEKS                       R14 R1 K13 ["PreviewType"]
       28 GETTABLEKS                       R15 R1 K14 ["thumbnailStatus"]
       30 GETTABLEKS                       R16 R1 K15 ["AllowedBundleTypeSettings"]
       32 JUMPIFNOT                        R11 ; [+6]
       33 JUMPIFNOT                        R4 ; [+5]
       34 LOADB                            R17 1
       35 LENGTH                           R18 R4
       36 LOADN                            R19 1
       37 JUMPIFLT                         R19 R18 ; [+2]
       39 LOADB                            R17 0
       40 GETTABLEKS                       R18 R2 K16 ["previewArea"]
       42 LOADNIL                          R19
       43 JUMPIFNOT                        R7 ; [+15]
       44 GETUPVAL                         R20 0
       45 GETTABLEKS                       R20 R20 K17 ["PreviewTypes"]
       47 GETTABLEKS                       R20 R20 K18 ["Thumbnail"]
       49 JUMPIFNOTEQ                      R14 R20 ; [+9]
       51 GETUPVAL                         R20 1
       52 GETTABLEKS                       R20 R20 K19 ["constructAssetThumbnailUrl"]
       54 MOVE                             R21 R7
       55 GETUPVAL                         R22 2
       56 GETUPVAL                         R23 2
       57 CALL                             R20 3 1
       58 MOVE                             R19 R20
       59 LOADK                            R22 K20 ["AssetConfigPreview"]
       60 LOADK                            R23 K21 ["MaxSize"]
       61 DUPTABLE                         R24 K24 [{"maxDimensionsX", "maxDimensionsY"}]
       62 LOADN                            R26 512
       63 FASTCALL1                        TOSTRING R26 ; [+2]
       64 GETIMPORT                        R25 K26 [tostring]
       66 CALL                             R25 1 1
       67 SETTABLEKS                       R25 R24 K22 ["maxDimensionsX"]
       69 LOADN                            R26 512
       70 FASTCALL1                        TOSTRING R26 ; [+2]
       71 GETIMPORT                        R25 K26 [tostring]
       73 CALL                             R25 1 1
       74 SETTABLEKS                       R25 R24 K23 ["maxDimensionsY"]
       76 NAMECALL                         R20 R3 K27 ["getText"]
       78 CALL                             R20 4 1
       79 GETUPVAL                         R21 3
       80 GETTABLEKS                       R21 R21 K28 ["new"]
       82 CALL                             R21 0 1
       83 GETTABLEKS                       R22 R1 K29 ["animationTypeThumbnailUri"]
       85 JUMPIFEQKNIL                     R22 ; [+6]
       87 GETUPVAL                         R23 0
       88 GETTABLEKS                       R23 R23 K17 ["PreviewTypes"]
       90 GETTABLEKS                       R14 R23 K18 ["Thumbnail"]
       92 GETUPVAL                         R23 4
       93 JUMPIFNOT                        R23 ; [+8]
       94 LOADB                            R23 0
       95 GETIMPORT                        R24 K33 [Enum.AssetType.Animation]
       97 JUMPIFNOTEQ                      R8 R24 ; [+4]
       99 NOT                              R23 R19
      100 JUMPIFNOT                        R23 ; [+1]
      101 NOT                              R23 R22
      102 GETUPVAL                         R24 5
      103 GETTABLEKS                       R24 R24 K34 ["isCreatorStoreAssetNotIncludingAnimation"]
      105 MOVE                             R25 R8
      106 CALL                             R24 1 1
      107 GETUPVAL                         R25 6
      108 CALL                             R25 0 1
      109 JUMPIFNOT                        R25 ; [+5]
      110 GETUPVAL                         R25 5
      111 GETTABLEKS                       R25 R25 K35 ["isTextDocumentAsset"]
      113 MOVE                             R26 R8
      114 CALL                             R25 1 1
      115 GETUPVAL                         R27 7
      116 CALL                             R27 0 1
      117 JUMPIFNOT                        R27 ; [+15]
      118 GETUPVAL                         R27 8
      119 MOVE                             R29 R5
      120 NAMECALL                         R27 R27 K36 ["isOverride"]
      122 CALL                             R27 2 1
      123 JUMPIF                           R27 ; [+9]
      124 GETUPVAL                         R27 9
      125 GETTABLEKS                       R27 R27 K37 ["supportsAssetType"]
      127 MOVE                             R28 R8
      128 CALL                             R27 1 1
      129 JUMPIFNOT                        R27 ; [+3]
      130 GETTABLEKS                       R26 R1 K38 ["thumbnailCameraPreset"]
      132 JUMP                             ; [+1]
      133 LOADNIL                          R26
      134 GETUPVAL                         R28 10
      135 CALL                             R28 0 1
      136 JUMPIFNOT                        R28 ; [+15]
      137 GETUPVAL                         R28 8
      138 MOVE                             R30 R5
      139 NAMECALL                         R28 R28 K36 ["isOverride"]
      141 CALL                             R28 2 1
      142 JUMPIF                           R28 ; [+9]
      143 GETUPVAL                         R28 11
      144 GETTABLEKS                       R28 R28 K37 ["supportsAssetType"]
      146 MOVE                             R29 R8
      147 CALL                             R28 1 1
      148 JUMPIFNOT                        R28 ; [+3]
      149 GETTABLEKS                       R27 R1 K39 ["thumbnailSkinColor"]
      151 JUMP                             ; [+1]
      152 LOADNIL                          R27
      153 GETUPVAL                         R28 12
      154 GETTABLEKS                       R28 R28 K40 ["createElement"]
      156 LOADK                            R29 K41 ["Frame"]
      157 NEWTABLE                         R30 8 0
      159 GETIMPORT                        R31 K43 [UDim2.new]
      161 LOADN                            R32 0
      162 MOVE                             R33 R9
      163 LOADN                            R34 1
      164 LOADN                            R35 0
      165 CALL                             R31 4 1
      166 SETTABLEKS                       R31 R30 K44 ["Size"]
      168 LOADN                            R31 0
      169 SETTABLEKS                       R31 R30 K45 ["BackgroundTransparency"]
      171 GETTABLEKS                       R31 R18 K46 ["backgroundColor"]
      173 SETTABLEKS                       R31 R30 K47 ["BackgroundColor3"]
      175 LOADN                            R31 0
      176 SETTABLEKS                       R31 R30 K48 ["BorderSizePixel"]
      178 GETUPVAL                         R31 12
      179 GETTABLEKS                       R31 R31 K49 ["Ref"]
      181 GETTABLEKS                       R32 R0 K50 ["baseFrameRef"]
      183 SETTABLE                         R32 R30 R31
      184 SETTABLEKS                       R10 R30 K9 ["LayoutOrder"]
      186 DUPTABLE                         R31 K58 [{"Padding", "UIListLayout", "ImagePicker", "Thumbnail", "AssetThumbnailPreview", "AssetInfo", "Guide", "TabArea"}]
      187 GETUPVAL                         R32 12
      188 GETTABLEKS                       R32 R32 K40 ["createElement"]
      190 LOADK                            R33 K59 ["UIPadding"]
      191 DUPTABLE                         R34 K64 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      192 GETIMPORT                        R35 K66 [UDim.new]
      194 LOADN                            R36 0
      195 LOADN                            R37 24
      196 CALL                             R35 2 1
      197 SETTABLEKS                       R35 R34 K60 ["PaddingTop"]
      199 GETIMPORT                        R35 K66 [UDim.new]
      201 LOADN                            R36 0
      202 LOADN                            R37 24
      203 CALL                             R35 2 1
      204 SETTABLEKS                       R35 R34 K61 ["PaddingBottom"]
      206 GETIMPORT                        R35 K66 [UDim.new]
      208 LOADN                            R36 0
      209 LOADN                            R37 5
      210 CALL                             R35 2 1
      211 SETTABLEKS                       R35 R34 K62 ["PaddingLeft"]
      213 GETIMPORT                        R35 K66 [UDim.new]
      215 LOADN                            R36 0
      216 LOADN                            R37 5
      217 CALL                             R35 2 1
      218 SETTABLEKS                       R35 R34 K63 ["PaddingRight"]
      220 CALL                             R32 2 1
      221 SETTABLEKS                       R32 R31 K51 ["Padding"]
      223 GETUPVAL                         R32 12
      224 GETTABLEKS                       R32 R32 K40 ["createElement"]
      226 LOADK                            R33 K52 ["UIListLayout"]
      227 NEWTABLE                         R34 8 0
      229 GETIMPORT                        R35 K69 [Enum.FillDirection.Vertical]
      231 SETTABLEKS                       R35 R34 K67 ["FillDirection"]
      233 GETIMPORT                        R35 K72 [Enum.HorizontalAlignment.Center]
      235 SETTABLEKS                       R35 R34 K70 ["HorizontalAlignment"]
      237 GETIMPORT                        R35 K75 [Enum.VerticalAlignment.Top]
      239 SETTABLEKS                       R35 R34 K73 ["VerticalAlignment"]
      241 GETIMPORT                        R35 K77 [Enum.SortOrder.LayoutOrder]
      243 SETTABLEKS                       R35 R34 K76 ["SortOrder"]
      245 GETIMPORT                        R35 K66 [UDim.new]
      247 LOADN                            R36 0
      248 LOADN                            R37 20
      249 CALL                             R35 2 1
      250 SETTABLEKS                       R35 R34 K51 ["Padding"]
      252 GETUPVAL                         R35 12
      253 GETTABLEKS                       R35 R35 K49 ["Ref"]
      255 GETTABLEKS                       R36 R0 K78 ["layouterRef"]
      257 SETTABLE                         R36 R34 R35
      258 CALL                             R32 2 1
      259 SETTABLEKS                       R32 R31 K52 ["UIListLayout"]
      261 LOADB                            R32 0
      262 GETUPVAL                         R33 0
      263 GETTABLEKS                       R33 R33 K17 ["PreviewTypes"]
      265 GETTABLEKS                       R33 R33 K53 ["ImagePicker"]
      267 JUMPIFNOTEQ                      R14 R33 ; [+27]
      269 GETUPVAL                         R32 12
      270 GETTABLEKS                       R32 R32 K40 ["createElement"]
      272 GETUPVAL                         R33 13
      273 DUPTABLE                         R34 K80 [{"Size", "AssetId", "ThumbnailStatus", "ChooseThumbnail", "IconFile", "LayoutOrder"}]
      274 GETIMPORT                        R35 K82 [UDim2.fromOffset]
      276 LOADN                            R36 150
      277 LOADN                            R37 150
      278 CALL                             R35 2 1
      279 SETTABLEKS                       R35 R34 K44 ["Size"]
      281 SETTABLEKS                       R7 R34 K6 ["AssetId"]
      283 SETTABLEKS                       R15 R34 K79 ["ThumbnailStatus"]
      285 SETTABLEKS                       R12 R34 K11 ["ChooseThumbnail"]
      287 SETTABLEKS                       R13 R34 K12 ["IconFile"]
      289 NAMECALL                         R35 R21 K83 ["getNextOrder"]
      291 CALL                             R35 1 1
      292 SETTABLEKS                       R35 R34 K9 ["LayoutOrder"]
      294 CALL                             R32 2 1
      295 SETTABLEKS                       R32 R31 K53 ["ImagePicker"]
      297 LOADB                            R32 0
      298 GETUPVAL                         R33 0
      299 GETTABLEKS                       R33 R33 K17 ["PreviewTypes"]
      301 GETTABLEKS                       R33 R33 K18 ["Thumbnail"]
      303 JUMPIFNOTEQ                      R14 R33 ; [+90]
      305 JUMPIFNOT                        R25 ; [+35]
      306 GETUPVAL                         R32 12
      307 GETTABLEKS                       R32 R32 K40 ["createElement"]
      309 GETUPVAL                         R33 14
      310 GETTABLEKS                       R33 R33 K84 ["View"]
      312 DUPTABLE                         R34 K87 [{["tag"] = "stroke-default radius-medium", ["Size"], ["BackgroundColor3"], ["LayoutOrder"]}]
      313 GETIMPORT                        R35 K82 [UDim2.fromOffset]
      315 LOADN                            R36 150
      316 LOADN                            R37 150
      317 CALL                             R35 2 1
      318 SETTABLEKS                       R35 R34 K44 ["Size"]
      320 GETTABLEKS                       R35 R2 K88 ["thumbnailPreview"]
      322 GETTABLEKS                       R35 R35 K89 ["background"]
      324 SETTABLEKS                       R35 R34 K47 ["BackgroundColor3"]
      326 NAMECALL                         R35 R21 K83 ["getNextOrder"]
      328 CALL                             R35 1 1
      329 SETTABLEKS                       R35 R34 K9 ["LayoutOrder"]
      331 DUPTABLE                         R35 K91 [{"TextDocumentIcon"}]
      332 GETUPVAL                         R36 12
      333 GETTABLEKS                       R36 R36 K40 ["createElement"]
      335 GETUPVAL                         R37 15
      336 CALL                             R36 1 1
      337 SETTABLEKS                       R36 R35 K90 ["TextDocumentIcon"]
      339 CALL                             R32 3 1
      340 JUMP                             ; [+53]
      341 JUMPIFEQKNIL                     R22 ; [+28]
      343 GETUPVAL                         R32 12
      344 GETTABLEKS                       R32 R32 K40 ["createElement"]
      346 GETUPVAL                         R33 14
      347 GETTABLEKS                       R33 R33 K92 ["Image"]
      349 DUPTABLE                         R34 K94 [{"Size", "LayoutOrder", "Image", "ScaleType"}]
      350 GETIMPORT                        R35 K82 [UDim2.fromOffset]
      352 LOADN                            R36 150
      353 LOADN                            R37 150
      354 CALL                             R35 2 1
      355 SETTABLEKS                       R35 R34 K44 ["Size"]
      357 NAMECALL                         R35 R21 K83 ["getNextOrder"]
      359 CALL                             R35 1 1
      360 SETTABLEKS                       R35 R34 K9 ["LayoutOrder"]
      362 SETTABLEKS                       R22 R34 K92 ["Image"]
      364 GETIMPORT                        R35 K96 [Enum.ScaleType.Fit]
      366 SETTABLEKS                       R35 R34 K93 ["ScaleType"]
      368 CALL                             R32 2 1
      369 JUMP                             ; [+24]
      370 GETUPVAL                         R32 12
      371 GETTABLEKS                       R32 R32 K40 ["createElement"]
      373 GETUPVAL                         R33 16
      374 DUPTABLE                         R34 K100 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Image"], ["defaultImage"] = ""}]
      375 GETIMPORT                        R35 K82 [UDim2.fromOffset]
      377 LOADN                            R36 150
      378 LOADN                            R37 150
      379 CALL                             R35 2 1
      380 SETTABLEKS                       R35 R34 K44 ["Size"]
      382 NAMECALL                         R35 R21 K83 ["getNextOrder"]
      384 CALL                             R35 1 1
      385 SETTABLEKS                       R35 R34 K9 ["LayoutOrder"]
      387 JUMPIFNOT                        R23 ; [+2]
      388 LOADK                            R35 K101 ["rbxasset://textures/StudioToolbox/Animation.png"]
      389 JUMP                             ; [+1]
      390 MOVE                             R35 R19
      391 SETTABLEKS                       R35 R34 K92 ["Image"]
      393 CALL                             R32 2 1
      394 SETTABLEKS                       R32 R31 K18 ["Thumbnail"]
      396 LOADB                            R32 0
      397 GETUPVAL                         R33 0
      398 GETTABLEKS                       R33 R33 K17 ["PreviewTypes"]
      400 GETTABLEKS                       R33 R33 K102 ["ModelPreview"]
      402 JUMPIFNOTEQ                      R14 R33 ; [+31]
      404 GETUPVAL                         R32 12
      405 GETTABLEKS                       R32 R32 K40 ["createElement"]
      407 GETUPVAL                         R33 17
      408 DUPTABLE                         R34 K108 [{["Size"], ["ShowTitle"] = False, ["LayoutOrder"], ["AssetType"], ["AllowedBundleTypeSettings"], ["selectedColor"], ["CameraPreset"], ["SkinColor"]}]
      409 GETIMPORT                        R35 K82 [UDim2.fromOffset]
      411 LOADN                            R36 150
      412 LOADN                            R37 150
      413 CALL                             R35 2 1
      414 SETTABLEKS                       R35 R34 K44 ["Size"]
      416 NAMECALL                         R35 R21 K83 ["getNextOrder"]
      418 CALL                             R35 1 1
      419 SETTABLEKS                       R35 R34 K9 ["LayoutOrder"]
      421 SETTABLEKS                       R8 R34 K31 ["AssetType"]
      423 SETTABLEKS                       R16 R34 K15 ["AllowedBundleTypeSettings"]
      425 GETTABLEKS                       R35 R1 K105 ["selectedColor"]
      427 SETTABLEKS                       R35 R34 K105 ["selectedColor"]
      429 SETTABLEKS                       R26 R34 K106 ["CameraPreset"]
      431 SETTABLEKS                       R27 R34 K107 ["SkinColor"]
      433 CALL                             R32 2 1
      434 SETTABLEKS                       R32 R31 K54 ["AssetThumbnailPreview"]
      436 LOADB                            R32 0
      437 GETUPVAL                         R33 0
      438 GETTABLEKS                       R33 R33 K17 ["PreviewTypes"]
      440 GETTABLEKS                       R33 R33 K53 ["ImagePicker"]
      442 JUMPIFEQ                         R14 R33 ; [+238]
      444 GETUPVAL                         R32 12
      445 GETTABLEKS                       R32 R32 K40 ["createElement"]
      447 LOADK                            R33 K41 ["Frame"]
      448 DUPTABLE                         R34 K109 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      449 GETIMPORT                        R35 K43 [UDim2.new]
      451 LOADN                            R36 1
      452 LOADN                            R37 0
      453 LOADN                            R38 0
      454 LOADN                            R39 50
      455 CALL                             R35 4 1
      456 SETTABLEKS                       R35 R34 K44 ["Size"]
      458 NAMECALL                         R35 R21 K83 ["getNextOrder"]
      460 CALL                             R35 1 1
      461 SETTABLEKS                       R35 R34 K9 ["LayoutOrder"]
      463 DUPTABLE                         R35 K112 [{"AssetIdLabel", "AssetStatusLabel"}]
      464 JUMPIFNOT                        R24 ; [+79]
      465 LOADB                            R36 0
      466 JUMPIFEQKNIL                     R7 ; [+136]
      468 GETUPVAL                         R36 12
      469 GETTABLEKS                       R36 R36 K40 ["createElement"]
      471 GETUPVAL                         R37 18
      472 DUPTABLE                         R38 K123 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Text"], ["Font"], ["TextSize"], ["TextWrapped"] = False, ["TextXAlignment"], ["TextYAlignment"], ["OnClick"]}]
      473 GETIMPORT                        R39 K43 [UDim2.new]
      475 LOADN                            R40 1
      476 LOADN                            R41 0
      477 LOADN                            R42 0
      478 LOADN                            R43 25
      479 CALL                             R39 4 1
      480 SETTABLEKS                       R39 R38 K44 ["Size"]
      482 GETIMPORT                        R39 K125 [Vector2.new]
      484 LOADK                            R40 K126 [0.5]
      485 LOADN                            R41 0
      486 CALL                             R39 2 1
      487 SETTABLEKS                       R39 R38 K113 ["AnchorPoint"]
      489 GETIMPORT                        R39 K128 [UDim2.fromScale]
      491 LOADK                            R40 K126 [0.5]
      492 LOADN                            R41 0
      493 CALL                             R39 2 1
      494 SETTABLEKS                       R39 R38 K114 ["Position"]
      496 GETTABLEKS                       R39 R2 K129 ["uploadResult"]
      498 GETTABLEKS                       R39 R39 K130 ["link"]
      500 SETTABLEKS                       R39 R38 K115 ["TextColor3"]
      502 LOADK                            R41 K131 ["General"]
      503 LOADK                            R42 K132 ["PreviewAreaAssetID"]
      504 DUPTABLE                         R43 K134 [{"assetId"}]
      505 FASTCALL1                        TOSTRING R7 ; [+3]
      506 MOVE                             R45 R7
      507 GETIMPORT                        R44 K26 [tostring]
      509 CALL                             R44 1 1
      510 SETTABLEKS                       R44 R43 K133 ["assetId"]
      512 NAMECALL                         R39 R3 K27 ["getText"]
      514 CALL                             R39 4 1
      515 SETTABLEKS                       R39 R38 K116 ["Text"]
      517 GETUPVAL                         R39 19
      518 GETTABLEKS                       R39 R39 K135 ["FONT"]
      520 SETTABLEKS                       R39 R38 K117 ["Font"]
      522 GETUPVAL                         R39 19
      523 GETTABLEKS                       R39 R39 K136 ["FONT_SIZE_MEDIUM"]
      525 SETTABLEKS                       R39 R38 K118 ["TextSize"]
      527 GETIMPORT                        R39 K137 [Enum.TextXAlignment.Center]
      529 SETTABLEKS                       R39 R38 K120 ["TextXAlignment"]
      531 GETIMPORT                        R39 K138 [Enum.TextYAlignment.Center]
      533 SETTABLEKS                       R39 R38 K121 ["TextYAlignment"]
      535 NEWCLOSURE                       R39 P0
      536 CAPTURE                          VAL R7
      537 CAPTURE                          UPVAL U1
      538 CAPTURE                          UPVAL U20
      539 CAPTURE                          UPVAL U21
      540 SETTABLEKS                       R39 R38 K122 ["OnClick"]
      542 CALL                             R36 2 1
      543 JUMP                             ; [+59]
      544 LOADB                            R36 0
      545 JUMPIFEQKNIL                     R7 ; [+57]
      547 GETUPVAL                         R36 12
      548 GETTABLEKS                       R36 R36 K40 ["createElement"]
      550 LOADK                            R37 K139 ["TextLabel"]
      551 DUPTABLE                         R38 K141 [{["Size"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Text"], ["Font"], ["TextSize"], ["TextWrapped"] = False, ["TextTruncate"], ["TextXAlignment"], ["TextYAlignment"]}]
      552 GETIMPORT                        R39 K43 [UDim2.new]
      554 LOADN                            R40 1
      555 LOADN                            R41 0
      556 LOADN                            R42 0
      557 LOADN                            R43 25
      558 CALL                             R39 4 1
      559 SETTABLEKS                       R39 R38 K44 ["Size"]
      561 GETTABLEKS                       R39 R18 K105 ["selectedColor"]
      563 SETTABLEKS                       R39 R38 K115 ["TextColor3"]
      565 LOADK                            R41 K131 ["General"]
      566 LOADK                            R42 K132 ["PreviewAreaAssetID"]
      567 DUPTABLE                         R43 K134 [{"assetId"}]
      568 FASTCALL1                        TOSTRING R7 ; [+3]
      569 MOVE                             R45 R7
      570 GETIMPORT                        R44 K26 [tostring]
      572 CALL                             R44 1 1
      573 SETTABLEKS                       R44 R43 K133 ["assetId"]
      575 NAMECALL                         R39 R3 K27 ["getText"]
      577 CALL                             R39 4 1
      578 SETTABLEKS                       R39 R38 K116 ["Text"]
      580 GETUPVAL                         R39 19
      581 GETTABLEKS                       R39 R39 K135 ["FONT"]
      583 SETTABLEKS                       R39 R38 K117 ["Font"]
      585 GETUPVAL                         R39 19
      586 GETTABLEKS                       R39 R39 K136 ["FONT_SIZE_MEDIUM"]
      588 SETTABLEKS                       R39 R38 K118 ["TextSize"]
      590 GETIMPORT                        R39 K143 [Enum.TextTruncate.AtEnd]
      592 SETTABLEKS                       R39 R38 K140 ["TextTruncate"]
      594 GETIMPORT                        R39 K137 [Enum.TextXAlignment.Center]
      596 SETTABLEKS                       R39 R38 K120 ["TextXAlignment"]
      598 GETIMPORT                        R39 K138 [Enum.TextYAlignment.Center]
      600 SETTABLEKS                       R39 R38 K121 ["TextYAlignment"]
      602 CALL                             R36 2 1
      603 SETTABLEKS                       R36 R35 K110 ["AssetIdLabel"]
      605 LOADB                            R36 0
      606 JUMPIFEQKNIL                     R6 ; [+71]
      608 LOADB                            R36 0
      609 GETUPVAL                         R37 0
      610 GETTABLEKS                       R37 R37 K144 ["ASSET_STATUS"]
      612 GETTABLEKS                       R37 R37 K145 ["Unknown"]
      614 JUMPIFEQ                         R37 R6 ; [+63]
      616 GETUPVAL                         R36 12
      617 GETTABLEKS                       R36 R36 K40 ["createElement"]
      619 LOADK                            R37 K139 ["TextLabel"]
      620 DUPTABLE                         R38 K146 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Text"], ["Font"], ["TextSize"], ["TextWrapped"] = False, ["TextTruncate"], ["TextXAlignment"], ["TextYAlignment"]}]
      621 GETIMPORT                        R39 K43 [UDim2.new]
      623 LOADN                            R40 1
      624 LOADN                            R41 0
      625 LOADN                            R42 0
      626 LOADN                            R43 25
      627 CALL                             R39 4 1
      628 SETTABLEKS                       R39 R38 K44 ["Size"]
      630 GETIMPORT                        R39 K82 [UDim2.fromOffset]
      632 LOADN                            R40 0
      633 LOADN                            R41 25
      634 CALL                             R39 2 1
      635 SETTABLEKS                       R39 R38 K114 ["Position"]
      637 GETTABLEKS                       R39 R18 K147 ["textColor"]
      639 SETTABLEKS                       R39 R38 K115 ["TextColor3"]
      641 LOADK                            R41 K131 ["General"]
      642 LOADK                            R42 K148 ["PreviewAreaStatus"]
      643 DUPTABLE                         R43 K150 [{"assetStatus"}]
      644 GETUPVAL                         R45 22
      645 MOVE                             R46 R3
      646 CALL                             R45 1 1
      647 GETTABLE                         R44 R45 R6
      648 SETTABLEKS                       R44 R43 K149 ["assetStatus"]
      650 NAMECALL                         R39 R3 K27 ["getText"]
      652 CALL                             R39 4 1
      653 SETTABLEKS                       R39 R38 K116 ["Text"]
      655 GETUPVAL                         R39 19
      656 GETTABLEKS                       R39 R39 K135 ["FONT"]
      658 SETTABLEKS                       R39 R38 K117 ["Font"]
      660 GETUPVAL                         R39 19
      661 GETTABLEKS                       R39 R39 K136 ["FONT_SIZE_MEDIUM"]
      663 SETTABLEKS                       R39 R38 K118 ["TextSize"]
      665 GETIMPORT                        R39 K143 [Enum.TextTruncate.AtEnd]
      667 SETTABLEKS                       R39 R38 K140 ["TextTruncate"]
      669 GETIMPORT                        R39 K137 [Enum.TextXAlignment.Center]
      671 SETTABLEKS                       R39 R38 K120 ["TextXAlignment"]
      673 GETIMPORT                        R39 K151 [Enum.TextYAlignment.Top]
      675 SETTABLEKS                       R39 R38 K121 ["TextYAlignment"]
      677 CALL                             R36 2 1
      678 SETTABLEKS                       R36 R35 K111 ["AssetStatusLabel"]
      680 CALL                             R32 3 1
      681 SETTABLEKS                       R32 R31 K55 ["AssetInfo"]
      683 LOADB                            R32 0
      684 GETUPVAL                         R33 0
      685 GETTABLEKS                       R33 R33 K17 ["PreviewTypes"]
      687 GETTABLEKS                       R33 R33 K53 ["ImagePicker"]
      689 JUMPIFNOTEQ                      R14 R33 ; [+184]
      691 GETUPVAL                         R32 12
      692 GETTABLEKS                       R32 R32 K40 ["createElement"]
      694 LOADK                            R33 K41 ["Frame"]
      695 DUPTABLE                         R34 K109 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      696 GETIMPORT                        R35 K82 [UDim2.fromOffset]
      698 LOADN                            R36 192
      699 LOADN                            R37 120
      700 CALL                             R35 2 1
      701 SETTABLEKS                       R35 R34 K44 ["Size"]
      703 NAMECALL                         R35 R21 K83 ["getNextOrder"]
      705 CALL                             R35 1 1
      706 SETTABLEKS                       R35 R34 K9 ["LayoutOrder"]
      708 DUPTABLE                         R35 K154 [{"UIListLayout", "Container", "Container2"}]
      709 GETUPVAL                         R36 12
      710 GETTABLEKS                       R36 R36 K40 ["createElement"]
      712 LOADK                            R37 K52 ["UIListLayout"]
      713 DUPTABLE                         R38 K155 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      714 GETIMPORT                        R39 K69 [Enum.FillDirection.Vertical]
      716 SETTABLEKS                       R39 R38 K67 ["FillDirection"]
      718 GETIMPORT                        R39 K157 [Enum.HorizontalAlignment.Left]
      720 SETTABLEKS                       R39 R38 K70 ["HorizontalAlignment"]
      722 GETIMPORT                        R39 K75 [Enum.VerticalAlignment.Top]
      724 SETTABLEKS                       R39 R38 K73 ["VerticalAlignment"]
      726 GETIMPORT                        R39 K77 [Enum.SortOrder.LayoutOrder]
      728 SETTABLEKS                       R39 R38 K76 ["SortOrder"]
      730 GETIMPORT                        R39 K66 [UDim.new]
      732 LOADN                            R40 0
      733 LOADN                            R41 8
      734 CALL                             R39 2 1
      735 SETTABLEKS                       R39 R38 K51 ["Padding"]
      737 CALL                             R36 2 1
      738 SETTABLEKS                       R36 R35 K52 ["UIListLayout"]
      740 GETUPVAL                         R36 12
      741 GETTABLEKS                       R36 R36 K40 ["createElement"]
      743 LOADK                            R37 K41 ["Frame"]
      744 DUPTABLE                         R38 K158 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      745 GETIMPORT                        R39 K43 [UDim2.new]
      747 LOADN                            R40 1
      748 LOADN                            R41 0
      749 LOADN                            R42 0
      750 LOADN                            R43 54
      751 CALL                             R39 4 1
      752 SETTABLEKS                       R39 R38 K44 ["Size"]
      754 DUPTABLE                         R39 K160 [{"FormatLabel"}]
      755 GETUPVAL                         R40 12
      756 GETTABLEKS                       R40 R40 K40 ["createElement"]
      758 LOADK                            R41 K139 ["TextLabel"]
      759 DUPTABLE                         R42 K162 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["Text"], ["Font"], ["TextSize"], ["TextColor3"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"]}]
      760 GETIMPORT                        R43 K82 [UDim2.fromOffset]
      762 LOADN                            R44 176
      763 LOADN                            R45 54
      764 CALL                             R43 2 1
      765 SETTABLEKS                       R43 R42 K44 ["Size"]
      767 GETIMPORT                        R43 K82 [UDim2.fromOffset]
      769 LOADN                            R44 10
      770 LOADN                            R45 0
      771 CALL                             R43 2 1
      772 SETTABLEKS                       R43 R42 K114 ["Position"]
      774 SETTABLEKS                       R20 R42 K116 ["Text"]
      776 GETUPVAL                         R43 19
      777 GETTABLEKS                       R43 R43 K135 ["FONT"]
      779 SETTABLEKS                       R43 R42 K117 ["Font"]
      781 GETUPVAL                         R43 19
      782 GETTABLEKS                       R43 R43 K136 ["FONT_SIZE_MEDIUM"]
      784 SETTABLEKS                       R43 R42 K118 ["TextSize"]
      786 GETTABLEKS                       R43 R18 K147 ["textColor"]
      788 SETTABLEKS                       R43 R42 K115 ["TextColor3"]
      790 GETIMPORT                        R43 K137 [Enum.TextXAlignment.Center]
      792 SETTABLEKS                       R43 R42 K120 ["TextXAlignment"]
      794 GETIMPORT                        R43 K138 [Enum.TextYAlignment.Center]
      796 SETTABLEKS                       R43 R42 K121 ["TextYAlignment"]
      798 CALL                             R40 2 1
      799 SETTABLEKS                       R40 R39 K159 ["FormatLabel"]
      801 CALL                             R36 3 1
      802 SETTABLEKS                       R36 R35 K152 ["Container"]
      804 GETUPVAL                         R36 12
      805 GETTABLEKS                       R36 R36 K40 ["createElement"]
      807 LOADK                            R37 K41 ["Frame"]
      808 DUPTABLE                         R38 K164 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2}]
      809 GETIMPORT                        R39 K43 [UDim2.new]
      811 LOADN                            R40 1
      812 LOADN                            R41 0
      813 LOADN                            R42 0
      814 LOADN                            R43 54
      815 CALL                             R39 4 1
      816 SETTABLEKS                       R39 R38 K44 ["Size"]
      818 DUPTABLE                         R39 K166 [{"ProcessLabel"}]
      819 GETUPVAL                         R40 12
      820 GETTABLEKS                       R40 R40 K40 ["createElement"]
      822 LOADK                            R41 K139 ["TextLabel"]
      823 DUPTABLE                         R42 K167 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["Text"], ["Font"], ["TextSize"], ["TextColor3"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"], ["LayoutOrder"] = 2}]
      824 GETIMPORT                        R43 K82 [UDim2.fromOffset]
      826 LOADN                            R44 176
      827 LOADN                            R45 54
      828 CALL                             R43 2 1
      829 SETTABLEKS                       R43 R42 K44 ["Size"]
      831 GETIMPORT                        R43 K82 [UDim2.fromOffset]
      833 LOADN                            R44 10
      834 LOADN                            R45 0
      835 CALL                             R43 2 1
      836 SETTABLEKS                       R43 R42 K114 ["Position"]
      838 LOADK                            R45 K20 ["AssetConfigPreview"]
      839 LOADK                            R46 K168 ["Process"]
      840 NAMECALL                         R43 R3 K27 ["getText"]
      842 CALL                             R43 3 1
      843 SETTABLEKS                       R43 R42 K116 ["Text"]
      845 GETUPVAL                         R43 19
      846 GETTABLEKS                       R43 R43 K135 ["FONT"]
      848 SETTABLEKS                       R43 R42 K117 ["Font"]
      850 GETUPVAL                         R43 19
      851 GETTABLEKS                       R43 R43 K136 ["FONT_SIZE_MEDIUM"]
      853 SETTABLEKS                       R43 R42 K118 ["TextSize"]
      855 GETTABLEKS                       R43 R18 K147 ["textColor"]
      857 SETTABLEKS                       R43 R42 K115 ["TextColor3"]
      859 GETIMPORT                        R43 K137 [Enum.TextXAlignment.Center]
      861 SETTABLEKS                       R43 R42 K120 ["TextXAlignment"]
      863 GETIMPORT                        R43 K138 [Enum.TextYAlignment.Center]
      865 SETTABLEKS                       R43 R42 K121 ["TextYAlignment"]
      867 CALL                             R40 2 1
      868 SETTABLEKS                       R40 R39 K165 ["ProcessLabel"]
      870 CALL                             R36 3 1
      871 SETTABLEKS                       R36 R35 K153 ["Container2"]
      873 CALL                             R32 3 1
      874 SETTABLEKS                       R32 R31 K56 ["Guide"]
      876 MOVE                             R32 R17
      877 JUMPIFNOT                        R32 ; [+48]
      878 GETUPVAL                         R32 12
      879 GETTABLEKS                       R32 R32 K40 ["createElement"]
      881 LOADK                            R33 K41 ["Frame"]
      882 DUPTABLE                         R34 K109 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      883 GETIMPORT                        R35 K43 [UDim2.new]
      885 LOADN                            R36 1
      886 LOADN                            R37 10
      887 LOADN                            R38 1
      888 LOADN                            R39 -200
      889 CALL                             R35 4 1
      890 SETTABLEKS                       R35 R34 K44 ["Size"]
      892 NAMECALL                         R35 R21 K83 ["getNextOrder"]
      894 CALL                             R35 1 1
      895 SETTABLEKS                       R35 R34 K9 ["LayoutOrder"]
      897 DUPTABLE                         R35 K170 [{"SideTabs"}]
      898 MOVE                             R36 R17
      899 JUMPIFNOT                        R36 ; [+23]
      900 GETUPVAL                         R36 12
      901 GETTABLEKS                       R36 R36 K40 ["createElement"]
      903 GETUPVAL                         R37 23
      904 DUPTABLE                         R38 K176 [{["Size"], ["ItemHeight"] = 48, ["Items"], ["CurrentTab"], ["ItemClickCallBack"], ["SelectParentRef"]}]
      905 GETIMPORT                        R39 K128 [UDim2.fromScale]
      907 LOADN                            R40 1
      908 LOADN                            R41 1
      909 CALL                             R39 2 1
      910 SETTABLEKS                       R39 R38 K44 ["Size"]
      912 SETTABLEKS                       R4 R38 K173 ["Items"]
      914 SETTABLEKS                       R5 R38 K4 ["CurrentTab"]
      916 SETTABLEKS                       R11 R38 K174 ["ItemClickCallBack"]
      918 GETTABLEKS                       R39 R0 K50 ["baseFrameRef"]
      920 SETTABLEKS                       R39 R38 K175 ["SelectParentRef"]
      922 CALL                             R36 2 1
      923 SETTABLEKS                       R36 R35 K169 ["SideTabs"]
      925 CALL                             R32 3 1
      926 SETTABLEKS                       R32 R31 K57 ["TabArea"]
      928 CALL                             R28 3 -1
      929 RETURN                           R28 -1

PROTO_4:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K1 [{"thumbnailStatus"}]
        6 GETTABLEKS                       R3 R0 K0 ["thumbnailStatus"]
        8 SETTABLEKS                       R3 R2 K0 ["thumbnailStatus"]
       10 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_6:
        0 DUPTABLE                         R1 K1 [{"getThumbnailStatus"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["getThumbnailStatus"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["GuiService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETTABLEKS                       R1 R1 K6 ["Parent"]
       15 GETTABLEKS                       R1 R1 K6 ["Parent"]
       17 GETTABLEKS                       R2 R1 K7 ["Packages"]
       19 GETIMPORT                        R3 K9 [require]
       21 GETTABLEKS                       R4 R2 K10 ["Roact"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K9 [require]
       26 GETTABLEKS                       R5 R2 K11 ["RoactRodux"]
       28 CALL                             R4 1 1
       29 GETIMPORT                        R5 K9 [require]
       31 GETTABLEKS                       R6 R2 K12 ["Framework"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K9 [require]
       36 GETTABLEKS                       R7 R2 K13 ["Foundation"]
       38 CALL                             R6 1 1
       39 GETTABLEKS                       R7 R5 K14 ["UI"]
       41 GETTABLEKS                       R7 R7 K15 ["LinkText"]
       43 GETTABLEKS                       R8 R1 K16 ["Src"]
       45 GETTABLEKS                       R8 R8 K17 ["Components"]
       47 GETTABLEKS                       R8 R8 K18 ["AssetConfiguration"]
       49 GETIMPORT                        R9 K9 [require]
       51 GETTABLEKS                       R10 R8 K19 ["SideTabs"]
       53 CALL                             R9 1 1
       54 GETIMPORT                        R10 K9 [require]
       56 GETTABLEKS                       R11 R8 K20 ["AssetThumbnailPreview"]
       58 CALL                             R10 1 1
       59 GETIMPORT                        R11 K9 [require]
       61 GETTABLEKS                       R12 R8 K21 ["ImagePicker"]
       63 CALL                             R11 1 1
       64 GETIMPORT                        R12 K9 [require]
       66 GETTABLEKS                       R13 R8 K22 ["TextDocumentIcon"]
       68 CALL                             R12 1 1
       69 GETTABLEKS                       R13 R1 K16 ["Src"]
       71 GETTABLEKS                       R13 R13 K23 ["Util"]
       73 GETIMPORT                        R14 K9 [require]
       75 GETTABLEKS                       R15 R13 K24 ["LayoutOrderIterator"]
       77 CALL                             R14 1 1
       78 GETIMPORT                        R15 K9 [require]
       80 GETTABLEKS                       R16 R13 K25 ["Constants"]
       82 CALL                             R15 1 1
       83 GETIMPORT                        R16 K9 [require]
       85 GETTABLEKS                       R17 R13 K26 ["Urls"]
       87 CALL                             R16 1 1
       88 GETIMPORT                        R17 K9 [require]
       90 GETTABLEKS                       R18 R13 K27 ["AssetConfigConstants"]
       92 CALL                             R17 1 1
       93 GETIMPORT                        R18 K9 [require]
       95 GETTABLEKS                       R19 R13 K28 ["AssetConfigUtil"]
       97 CALL                             R18 1 1
       98 GETIMPORT                        R19 K9 [require]
      100 GETTABLEKS                       R20 R13 K29 ["ThumbnailCameraPresets"]
      102 CALL                             R19 1 1
      103 GETIMPORT                        R20 K9 [require]
      105 GETTABLEKS                       R21 R13 K30 ["ThumbnailSkinColor"]
      107 CALL                             R20 1 1
      108 GETIMPORT                        R21 K9 [require]
      110 GETTABLEKS                       R22 R13 K31 ["ToolboxUtilities"]
      112 CALL                             R21 1 1
      113 GETIMPORT                        R22 K9 [require]
      115 GETTABLEKS                       R23 R1 K16 ["Src"]
      117 GETTABLEKS                       R23 R23 K32 ["Flags"]
      119 GETTABLEKS                       R23 R23 K33 ["getFFlagToolboxThumbnailCameraPresets"]
      121 CALL                             R22 1 1
      122 GETIMPORT                        R23 K9 [require]
      124 GETTABLEKS                       R24 R1 K16 ["Src"]
      126 GETTABLEKS                       R24 R24 K32 ["Flags"]
      128 GETTABLEKS                       R24 R24 K34 ["getFFlagToolboxThumbnailSkinColor"]
      130 CALL                             R23 1 1
      131 GETIMPORT                        R24 K9 [require]
      133 GETTABLEKS                       R25 R1 K16 ["Src"]
      135 GETTABLEKS                       R25 R25 K35 ["Localization"]
      137 GETTABLEKS                       R25 R25 K36 ["getLocalizedAssetStatusMap"]
      139 CALL                             R24 1 1
      140 GETIMPORT                        R25 K9 [require]
      142 GETTABLEKS                       R26 R1 K16 ["Src"]
      144 GETTABLEKS                       R26 R26 K37 ["Types"]
      146 GETTABLEKS                       R26 R26 K38 ["ConfigTypes"]
      148 CALL                             R25 1 1
      149 GETIMPORT                        R26 K9 [require]
      151 GETTABLEKS                       R27 R1 K16 ["Src"]
      153 GETTABLEKS                       R27 R27 K17 ["Components"]
      155 GETTABLEKS                       R27 R27 K39 ["ImageWithDefault"]
      157 CALL                             R26 1 1
      158 GETIMPORT                        R27 K9 [require]
      160 GETTABLEKS                       R28 R1 K16 ["Src"]
      162 GETTABLEKS                       R28 R28 K32 ["Flags"]
      164 GETTABLEKS                       R28 R28 K40 ["getEngineFeatureStudioTextDocumentUploadAsset"]
      166 CALL                             R27 1 1
      167 GETIMPORT                        R28 K9 [require]
      169 GETTABLEKS                       R29 R1 K16 ["Src"]
      171 GETTABLEKS                       R29 R29 K41 ["Networking"]
      173 GETTABLEKS                       R29 R29 K42 ["Requests"]
      175 GETTABLEKS                       R29 R29 K43 ["GetAssetConfigThumbnailStatusRequest"]
      177 CALL                             R28 1 1
      178 GETTABLEKS                       R29 R5 K44 ["ContextServices"]
      180 GETTABLEKS                       R30 R29 K45 ["withContext"]
      182 GETIMPORT                        R31 K9 [require]
      184 GETTABLEKS                       R32 R1 K16 ["Src"]
      186 GETTABLEKS                       R32 R32 K44 ["ContextServices"]
      188 GETTABLEKS                       R32 R32 K46 ["NetworkContext"]
      190 CALL                             R31 1 1
      191 GETTABLEKS                       R32 R3 K47 ["PureComponent"]
      193 LOADK                            R34 K48 ["PreviewArea"]
      194 NAMECALL                         R32 R32 K49 ["extend"]
      196 CALL                             R32 2 1
      197 GETIMPORT                        R33 K1 [game]
      199 LOADK                            R35 K50 ["UseDefaultThumbnailForAnimation"]
      200 NAMECALL                         R33 R33 K51 ["GetFastFlag"]
      202 CALL                             R33 2 1
      203 GETTABLEKS                       R34 R15 K52 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
      205 DUPCLOSURE                       R35 K53 [PROTO_0]
      206 CAPTURE                          VAL R3
      207 SETTABLEKS                       R35 R32 K54 ["init"]
      209 DUPCLOSURE                       R35 K55 [PROTO_1]
      210 CAPTURE                          VAL R17
      211 SETTABLEKS                       R35 R32 K56 ["didMount"]
      213 DUPCLOSURE                       R35 K57 [PROTO_3]
      214 CAPTURE                          VAL R17
      215 CAPTURE                          VAL R16
      216 CAPTURE                          VAL R34
      217 CAPTURE                          VAL R14
      218 CAPTURE                          VAL R33
      219 CAPTURE                          VAL R18
      220 CAPTURE                          VAL R27
      221 CAPTURE                          VAL R22
      222 CAPTURE                          VAL R25
      223 CAPTURE                          VAL R19
      224 CAPTURE                          VAL R23
      225 CAPTURE                          VAL R20
      226 CAPTURE                          VAL R3
      227 CAPTURE                          VAL R11
      228 CAPTURE                          VAL R6
      229 CAPTURE                          VAL R12
      230 CAPTURE                          VAL R26
      231 CAPTURE                          VAL R10
      232 CAPTURE                          VAL R7
      233 CAPTURE                          VAL R15
      234 CAPTURE                          VAL R21
      235 CAPTURE                          VAL R0
      236 CAPTURE                          VAL R24
      237 CAPTURE                          VAL R9
      238 SETTABLEKS                       R35 R32 K58 ["render"]
      240 DUPCLOSURE                       R35 K59 [PROTO_4]
      241 DUPCLOSURE                       R36 K60 [PROTO_6]
      242 CAPTURE                          VAL R28
      243 MOVE                             R37 R30
      244 DUPTABLE                         R38 K63 [{"Stylizer", "Localization", "Network"}]
      245 GETTABLEKS                       R39 R29 K61 ["Stylizer"]
      247 SETTABLEKS                       R39 R38 K61 ["Stylizer"]
      249 GETTABLEKS                       R39 R29 K35 ["Localization"]
      251 SETTABLEKS                       R39 R38 K35 ["Localization"]
      253 SETTABLEKS                       R31 R38 K62 ["Network"]
      255 CALL                             R37 1 1
      256 MOVE                             R38 R32
      257 CALL                             R37 1 1
      258 MOVE                             R32 R37
      259 GETTABLEKS                       R37 R4 K64 ["connect"]
      261 MOVE                             R38 R35
      262 MOVE                             R39 R36
      263 CALL                             R37 2 1
      264 MOVE                             R38 R32
      265 CALL                             R37 1 -1
      266 RETURN                           R37 -1
