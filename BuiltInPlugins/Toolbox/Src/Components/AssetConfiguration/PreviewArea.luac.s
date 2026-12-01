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
      134 GETUPVAL                         R27 10
      135 GETTABLEKS                       R27 R27 K39 ["createElement"]
      137 LOADK                            R28 K40 ["Frame"]
      138 NEWTABLE                         R29 8 0
      140 GETIMPORT                        R30 K42 [UDim2.new]
      142 LOADN                            R31 0
      143 MOVE                             R32 R9
      144 LOADN                            R33 1
      145 LOADN                            R34 0
      146 CALL                             R30 4 1
      147 SETTABLEKS                       R30 R29 K43 ["Size"]
      149 LOADN                            R30 0
      150 SETTABLEKS                       R30 R29 K44 ["BackgroundTransparency"]
      152 GETTABLEKS                       R30 R18 K45 ["backgroundColor"]
      154 SETTABLEKS                       R30 R29 K46 ["BackgroundColor3"]
      156 LOADN                            R30 0
      157 SETTABLEKS                       R30 R29 K47 ["BorderSizePixel"]
      159 GETUPVAL                         R30 10
      160 GETTABLEKS                       R30 R30 K48 ["Ref"]
      162 GETTABLEKS                       R31 R0 K49 ["baseFrameRef"]
      164 SETTABLE                         R31 R29 R30
      165 SETTABLEKS                       R10 R29 K9 ["LayoutOrder"]
      167 DUPTABLE                         R30 K57 [{"Padding", "UIListLayout", "ImagePicker", "Thumbnail", "AssetThumbnailPreview", "AssetInfo", "Guide", "TabArea"}]
      168 GETUPVAL                         R31 10
      169 GETTABLEKS                       R31 R31 K39 ["createElement"]
      171 LOADK                            R32 K58 ["UIPadding"]
      172 DUPTABLE                         R33 K63 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      173 GETIMPORT                        R34 K65 [UDim.new]
      175 LOADN                            R35 0
      176 LOADN                            R36 24
      177 CALL                             R34 2 1
      178 SETTABLEKS                       R34 R33 K59 ["PaddingTop"]
      180 GETIMPORT                        R34 K65 [UDim.new]
      182 LOADN                            R35 0
      183 LOADN                            R36 24
      184 CALL                             R34 2 1
      185 SETTABLEKS                       R34 R33 K60 ["PaddingBottom"]
      187 GETIMPORT                        R34 K65 [UDim.new]
      189 LOADN                            R35 0
      190 LOADN                            R36 5
      191 CALL                             R34 2 1
      192 SETTABLEKS                       R34 R33 K61 ["PaddingLeft"]
      194 GETIMPORT                        R34 K65 [UDim.new]
      196 LOADN                            R35 0
      197 LOADN                            R36 5
      198 CALL                             R34 2 1
      199 SETTABLEKS                       R34 R33 K62 ["PaddingRight"]
      201 CALL                             R31 2 1
      202 SETTABLEKS                       R31 R30 K50 ["Padding"]
      204 GETUPVAL                         R31 10
      205 GETTABLEKS                       R31 R31 K39 ["createElement"]
      207 LOADK                            R32 K51 ["UIListLayout"]
      208 NEWTABLE                         R33 8 0
      210 GETIMPORT                        R34 K68 [Enum.FillDirection.Vertical]
      212 SETTABLEKS                       R34 R33 K66 ["FillDirection"]
      214 GETIMPORT                        R34 K71 [Enum.HorizontalAlignment.Center]
      216 SETTABLEKS                       R34 R33 K69 ["HorizontalAlignment"]
      218 GETIMPORT                        R34 K74 [Enum.VerticalAlignment.Top]
      220 SETTABLEKS                       R34 R33 K72 ["VerticalAlignment"]
      222 GETIMPORT                        R34 K76 [Enum.SortOrder.LayoutOrder]
      224 SETTABLEKS                       R34 R33 K75 ["SortOrder"]
      226 GETIMPORT                        R34 K65 [UDim.new]
      228 LOADN                            R35 0
      229 LOADN                            R36 20
      230 CALL                             R34 2 1
      231 SETTABLEKS                       R34 R33 K50 ["Padding"]
      233 GETUPVAL                         R34 10
      234 GETTABLEKS                       R34 R34 K48 ["Ref"]
      236 GETTABLEKS                       R35 R0 K77 ["layouterRef"]
      238 SETTABLE                         R35 R33 R34
      239 CALL                             R31 2 1
      240 SETTABLEKS                       R31 R30 K51 ["UIListLayout"]
      242 LOADB                            R31 0
      243 GETUPVAL                         R32 0
      244 GETTABLEKS                       R32 R32 K17 ["PreviewTypes"]
      246 GETTABLEKS                       R32 R32 K52 ["ImagePicker"]
      248 JUMPIFNOTEQ                      R14 R32 ; [+29]
      250 GETUPVAL                         R31 10
      251 GETTABLEKS                       R31 R31 K39 ["createElement"]
      253 GETUPVAL                         R32 11
      254 DUPTABLE                         R33 K79 [{"Size", "AssetId", "ThumbnailStatus", "ChooseThumbnail", "IconFile", "LayoutOrder"}]
      255 GETIMPORT                        R34 K42 [UDim2.new]
      257 LOADN                            R35 0
      258 LOADN                            R36 150
      259 LOADN                            R37 0
      260 LOADN                            R38 150
      261 CALL                             R34 4 1
      262 SETTABLEKS                       R34 R33 K43 ["Size"]
      264 SETTABLEKS                       R7 R33 K6 ["AssetId"]
      266 SETTABLEKS                       R15 R33 K78 ["ThumbnailStatus"]
      268 SETTABLEKS                       R12 R33 K11 ["ChooseThumbnail"]
      270 SETTABLEKS                       R13 R33 K12 ["IconFile"]
      272 NAMECALL                         R34 R21 K80 ["getNextOrder"]
      274 CALL                             R34 1 1
      275 SETTABLEKS                       R34 R33 K9 ["LayoutOrder"]
      277 CALL                             R31 2 1
      278 SETTABLEKS                       R31 R30 K52 ["ImagePicker"]
      280 LOADB                            R31 0
      281 GETUPVAL                         R32 0
      282 GETTABLEKS                       R32 R32 K17 ["PreviewTypes"]
      284 GETTABLEKS                       R32 R32 K18 ["Thumbnail"]
      286 JUMPIFNOTEQ                      R14 R32 ; [+94]
      288 JUMPIFNOT                        R25 ; [+35]
      289 GETUPVAL                         R31 10
      290 GETTABLEKS                       R31 R31 K39 ["createElement"]
      292 GETUPVAL                         R32 12
      293 GETTABLEKS                       R32 R32 K81 ["View"]
      295 DUPTABLE                         R33 K84 [{["tag"] = "stroke-default radius-medium", ["Size"], ["BackgroundColor3"], ["LayoutOrder"]}]
      296 GETIMPORT                        R34 K86 [UDim2.fromOffset]
      298 LOADN                            R35 150
      299 LOADN                            R36 150
      300 CALL                             R34 2 1
      301 SETTABLEKS                       R34 R33 K43 ["Size"]
      303 GETTABLEKS                       R34 R2 K87 ["thumbnailPreview"]
      305 GETTABLEKS                       R34 R34 K88 ["background"]
      307 SETTABLEKS                       R34 R33 K46 ["BackgroundColor3"]
      309 NAMECALL                         R34 R21 K80 ["getNextOrder"]
      311 CALL                             R34 1 1
      312 SETTABLEKS                       R34 R33 K9 ["LayoutOrder"]
      314 DUPTABLE                         R34 K90 [{"TextDocumentIcon"}]
      315 GETUPVAL                         R35 10
      316 GETTABLEKS                       R35 R35 K39 ["createElement"]
      318 GETUPVAL                         R36 13
      319 CALL                             R35 1 1
      320 SETTABLEKS                       R35 R34 K89 ["TextDocumentIcon"]
      322 CALL                             R31 3 1
      323 JUMP                             ; [+57]
      324 JUMPIFEQKNIL                     R22 ; [+30]
      326 GETUPVAL                         R31 10
      327 GETTABLEKS                       R31 R31 K39 ["createElement"]
      329 GETUPVAL                         R32 12
      330 GETTABLEKS                       R32 R32 K91 ["Image"]
      332 DUPTABLE                         R33 K93 [{"Size", "LayoutOrder", "Image", "ScaleType"}]
      333 GETIMPORT                        R34 K42 [UDim2.new]
      335 LOADN                            R35 0
      336 LOADN                            R36 150
      337 LOADN                            R37 0
      338 LOADN                            R38 150
      339 CALL                             R34 4 1
      340 SETTABLEKS                       R34 R33 K43 ["Size"]
      342 NAMECALL                         R34 R21 K80 ["getNextOrder"]
      344 CALL                             R34 1 1
      345 SETTABLEKS                       R34 R33 K9 ["LayoutOrder"]
      347 SETTABLEKS                       R22 R33 K91 ["Image"]
      349 GETIMPORT                        R34 K95 [Enum.ScaleType.Fit]
      351 SETTABLEKS                       R34 R33 K92 ["ScaleType"]
      353 CALL                             R31 2 1
      354 JUMP                             ; [+26]
      355 GETUPVAL                         R31 10
      356 GETTABLEKS                       R31 R31 K39 ["createElement"]
      358 GETUPVAL                         R32 14
      359 DUPTABLE                         R33 K99 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Image"], ["defaultImage"] = ""}]
      360 GETIMPORT                        R34 K42 [UDim2.new]
      362 LOADN                            R35 0
      363 LOADN                            R36 150
      364 LOADN                            R37 0
      365 LOADN                            R38 150
      366 CALL                             R34 4 1
      367 SETTABLEKS                       R34 R33 K43 ["Size"]
      369 NAMECALL                         R34 R21 K80 ["getNextOrder"]
      371 CALL                             R34 1 1
      372 SETTABLEKS                       R34 R33 K9 ["LayoutOrder"]
      374 JUMPIFNOT                        R23 ; [+2]
      375 LOADK                            R34 K100 ["rbxasset://textures/StudioToolbox/Animation.png"]
      376 JUMP                             ; [+1]
      377 MOVE                             R34 R19
      378 SETTABLEKS                       R34 R33 K91 ["Image"]
      380 CALL                             R31 2 1
      381 SETTABLEKS                       R31 R30 K18 ["Thumbnail"]
      383 LOADB                            R31 0
      384 GETUPVAL                         R32 0
      385 GETTABLEKS                       R32 R32 K17 ["PreviewTypes"]
      387 GETTABLEKS                       R32 R32 K101 ["ModelPreview"]
      389 JUMPIFNOTEQ                      R14 R32 ; [+31]
      391 GETUPVAL                         R31 10
      392 GETTABLEKS                       R31 R31 K39 ["createElement"]
      394 GETUPVAL                         R32 15
      395 DUPTABLE                         R33 K106 [{["Size"], ["ShowTitle"] = False, ["LayoutOrder"], ["AssetType"], ["AllowedBundleTypeSettings"], ["selectedColor"], ["CameraPreset"]}]
      396 GETIMPORT                        R34 K42 [UDim2.new]
      398 LOADN                            R35 0
      399 LOADN                            R36 150
      400 LOADN                            R37 0
      401 LOADN                            R38 150
      402 CALL                             R34 4 1
      403 SETTABLEKS                       R34 R33 K43 ["Size"]
      405 NAMECALL                         R34 R21 K80 ["getNextOrder"]
      407 CALL                             R34 1 1
      408 SETTABLEKS                       R34 R33 K9 ["LayoutOrder"]
      410 SETTABLEKS                       R8 R33 K31 ["AssetType"]
      412 SETTABLEKS                       R16 R33 K15 ["AllowedBundleTypeSettings"]
      414 GETTABLEKS                       R34 R1 K104 ["selectedColor"]
      416 SETTABLEKS                       R34 R33 K104 ["selectedColor"]
      418 SETTABLEKS                       R26 R33 K105 ["CameraPreset"]
      420 CALL                             R31 2 1
      421 SETTABLEKS                       R31 R30 K53 ["AssetThumbnailPreview"]
      423 LOADB                            R31 0
      424 GETUPVAL                         R32 0
      425 GETTABLEKS                       R32 R32 K17 ["PreviewTypes"]
      427 GETTABLEKS                       R32 R32 K52 ["ImagePicker"]
      429 JUMPIFEQ                         R14 R32 ; [+242]
      431 GETUPVAL                         R31 10
      432 GETTABLEKS                       R31 R31 K39 ["createElement"]
      434 LOADK                            R32 K40 ["Frame"]
      435 DUPTABLE                         R33 K107 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      436 GETIMPORT                        R34 K42 [UDim2.new]
      438 LOADN                            R35 1
      439 LOADN                            R36 0
      440 LOADN                            R37 0
      441 LOADN                            R38 50
      442 CALL                             R34 4 1
      443 SETTABLEKS                       R34 R33 K43 ["Size"]
      445 NAMECALL                         R34 R21 K80 ["getNextOrder"]
      447 CALL                             R34 1 1
      448 SETTABLEKS                       R34 R33 K9 ["LayoutOrder"]
      450 DUPTABLE                         R34 K110 [{"AssetIdLabel", "AssetStatusLabel"}]
      451 JUMPIFNOT                        R24 ; [+81]
      452 LOADB                            R35 0
      453 JUMPIFEQKNIL                     R7 ; [+138]
      455 GETUPVAL                         R35 10
      456 GETTABLEKS                       R35 R35 K39 ["createElement"]
      458 GETUPVAL                         R36 16
      459 DUPTABLE                         R37 K121 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Text"], ["Font"], ["TextSize"], ["TextWrapped"] = False, ["TextXAlignment"], ["TextYAlignment"], ["OnClick"]}]
      460 GETIMPORT                        R38 K42 [UDim2.new]
      462 LOADN                            R39 1
      463 LOADN                            R40 0
      464 LOADN                            R41 0
      465 LOADN                            R42 25
      466 CALL                             R38 4 1
      467 SETTABLEKS                       R38 R37 K43 ["Size"]
      469 GETIMPORT                        R38 K123 [Vector2.new]
      471 LOADK                            R39 K124 [0.5]
      472 LOADN                            R40 0
      473 CALL                             R38 2 1
      474 SETTABLEKS                       R38 R37 K111 ["AnchorPoint"]
      476 GETIMPORT                        R38 K42 [UDim2.new]
      478 LOADK                            R39 K124 [0.5]
      479 LOADN                            R40 0
      480 LOADN                            R41 0
      481 LOADN                            R42 0
      482 CALL                             R38 4 1
      483 SETTABLEKS                       R38 R37 K112 ["Position"]
      485 GETTABLEKS                       R38 R2 K125 ["uploadResult"]
      487 GETTABLEKS                       R38 R38 K126 ["link"]
      489 SETTABLEKS                       R38 R37 K113 ["TextColor3"]
      491 LOADK                            R40 K127 ["General"]
      492 LOADK                            R41 K128 ["PreviewAreaAssetID"]
      493 DUPTABLE                         R42 K130 [{"assetId"}]
      494 FASTCALL1                        TOSTRING R7 ; [+3]
      495 MOVE                             R44 R7
      496 GETIMPORT                        R43 K26 [tostring]
      498 CALL                             R43 1 1
      499 SETTABLEKS                       R43 R42 K129 ["assetId"]
      501 NAMECALL                         R38 R3 K27 ["getText"]
      503 CALL                             R38 4 1
      504 SETTABLEKS                       R38 R37 K114 ["Text"]
      506 GETUPVAL                         R38 17
      507 GETTABLEKS                       R38 R38 K131 ["FONT"]
      509 SETTABLEKS                       R38 R37 K115 ["Font"]
      511 GETUPVAL                         R38 17
      512 GETTABLEKS                       R38 R38 K132 ["FONT_SIZE_MEDIUM"]
      514 SETTABLEKS                       R38 R37 K116 ["TextSize"]
      516 GETIMPORT                        R38 K133 [Enum.TextXAlignment.Center]
      518 SETTABLEKS                       R38 R37 K118 ["TextXAlignment"]
      520 GETIMPORT                        R38 K134 [Enum.TextYAlignment.Center]
      522 SETTABLEKS                       R38 R37 K119 ["TextYAlignment"]
      524 NEWCLOSURE                       R38 P0
      525 CAPTURE                          VAL R7
      526 CAPTURE                          UPVAL U1
      527 CAPTURE                          UPVAL U18
      528 CAPTURE                          UPVAL U19
      529 SETTABLEKS                       R38 R37 K120 ["OnClick"]
      531 CALL                             R35 2 1
      532 JUMP                             ; [+59]
      533 LOADB                            R35 0
      534 JUMPIFEQKNIL                     R7 ; [+57]
      536 GETUPVAL                         R35 10
      537 GETTABLEKS                       R35 R35 K39 ["createElement"]
      539 LOADK                            R36 K135 ["TextLabel"]
      540 DUPTABLE                         R37 K137 [{["Size"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Text"], ["Font"], ["TextSize"], ["TextWrapped"] = False, ["TextTruncate"], ["TextXAlignment"], ["TextYAlignment"]}]
      541 GETIMPORT                        R38 K42 [UDim2.new]
      543 LOADN                            R39 1
      544 LOADN                            R40 0
      545 LOADN                            R41 0
      546 LOADN                            R42 25
      547 CALL                             R38 4 1
      548 SETTABLEKS                       R38 R37 K43 ["Size"]
      550 GETTABLEKS                       R38 R18 K104 ["selectedColor"]
      552 SETTABLEKS                       R38 R37 K113 ["TextColor3"]
      554 LOADK                            R40 K127 ["General"]
      555 LOADK                            R41 K128 ["PreviewAreaAssetID"]
      556 DUPTABLE                         R42 K130 [{"assetId"}]
      557 FASTCALL1                        TOSTRING R7 ; [+3]
      558 MOVE                             R44 R7
      559 GETIMPORT                        R43 K26 [tostring]
      561 CALL                             R43 1 1
      562 SETTABLEKS                       R43 R42 K129 ["assetId"]
      564 NAMECALL                         R38 R3 K27 ["getText"]
      566 CALL                             R38 4 1
      567 SETTABLEKS                       R38 R37 K114 ["Text"]
      569 GETUPVAL                         R38 17
      570 GETTABLEKS                       R38 R38 K131 ["FONT"]
      572 SETTABLEKS                       R38 R37 K115 ["Font"]
      574 GETUPVAL                         R38 17
      575 GETTABLEKS                       R38 R38 K132 ["FONT_SIZE_MEDIUM"]
      577 SETTABLEKS                       R38 R37 K116 ["TextSize"]
      579 GETIMPORT                        R38 K139 [Enum.TextTruncate.AtEnd]
      581 SETTABLEKS                       R38 R37 K136 ["TextTruncate"]
      583 GETIMPORT                        R38 K133 [Enum.TextXAlignment.Center]
      585 SETTABLEKS                       R38 R37 K118 ["TextXAlignment"]
      587 GETIMPORT                        R38 K134 [Enum.TextYAlignment.Center]
      589 SETTABLEKS                       R38 R37 K119 ["TextYAlignment"]
      591 CALL                             R35 2 1
      592 SETTABLEKS                       R35 R34 K108 ["AssetIdLabel"]
      594 LOADB                            R35 0
      595 JUMPIFEQKNIL                     R6 ; [+73]
      597 LOADB                            R35 0
      598 GETUPVAL                         R36 0
      599 GETTABLEKS                       R36 R36 K140 ["ASSET_STATUS"]
      601 GETTABLEKS                       R36 R36 K141 ["Unknown"]
      603 JUMPIFEQ                         R36 R6 ; [+65]
      605 GETUPVAL                         R35 10
      606 GETTABLEKS                       R35 R35 K39 ["createElement"]
      608 LOADK                            R36 K135 ["TextLabel"]
      609 DUPTABLE                         R37 K142 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["Text"], ["Font"], ["TextSize"], ["TextWrapped"] = False, ["TextTruncate"], ["TextXAlignment"], ["TextYAlignment"]}]
      610 GETIMPORT                        R38 K42 [UDim2.new]
      612 LOADN                            R39 1
      613 LOADN                            R40 0
      614 LOADN                            R41 0
      615 LOADN                            R42 25
      616 CALL                             R38 4 1
      617 SETTABLEKS                       R38 R37 K43 ["Size"]
      619 GETIMPORT                        R38 K42 [UDim2.new]
      621 LOADN                            R39 0
      622 LOADN                            R40 0
      623 LOADN                            R41 0
      624 LOADN                            R42 25
      625 CALL                             R38 4 1
      626 SETTABLEKS                       R38 R37 K112 ["Position"]
      628 GETTABLEKS                       R38 R18 K143 ["textColor"]
      630 SETTABLEKS                       R38 R37 K113 ["TextColor3"]
      632 LOADK                            R40 K127 ["General"]
      633 LOADK                            R41 K144 ["PreviewAreaStatus"]
      634 DUPTABLE                         R42 K146 [{"assetStatus"}]
      635 GETUPVAL                         R44 20
      636 MOVE                             R45 R3
      637 CALL                             R44 1 1
      638 GETTABLE                         R43 R44 R6
      639 SETTABLEKS                       R43 R42 K145 ["assetStatus"]
      641 NAMECALL                         R38 R3 K27 ["getText"]
      643 CALL                             R38 4 1
      644 SETTABLEKS                       R38 R37 K114 ["Text"]
      646 GETUPVAL                         R38 17
      647 GETTABLEKS                       R38 R38 K131 ["FONT"]
      649 SETTABLEKS                       R38 R37 K115 ["Font"]
      651 GETUPVAL                         R38 17
      652 GETTABLEKS                       R38 R38 K132 ["FONT_SIZE_MEDIUM"]
      654 SETTABLEKS                       R38 R37 K116 ["TextSize"]
      656 GETIMPORT                        R38 K139 [Enum.TextTruncate.AtEnd]
      658 SETTABLEKS                       R38 R37 K136 ["TextTruncate"]
      660 GETIMPORT                        R38 K133 [Enum.TextXAlignment.Center]
      662 SETTABLEKS                       R38 R37 K118 ["TextXAlignment"]
      664 GETIMPORT                        R38 K147 [Enum.TextYAlignment.Top]
      666 SETTABLEKS                       R38 R37 K119 ["TextYAlignment"]
      668 CALL                             R35 2 1
      669 SETTABLEKS                       R35 R34 K109 ["AssetStatusLabel"]
      671 CALL                             R31 3 1
      672 SETTABLEKS                       R31 R30 K54 ["AssetInfo"]
      674 LOADB                            R31 0
      675 GETUPVAL                         R32 0
      676 GETTABLEKS                       R32 R32 K17 ["PreviewTypes"]
      678 GETTABLEKS                       R32 R32 K52 ["ImagePicker"]
      680 JUMPIFNOTEQ                      R14 R32 ; [+194]
      682 GETUPVAL                         R31 10
      683 GETTABLEKS                       R31 R31 K39 ["createElement"]
      685 LOADK                            R32 K40 ["Frame"]
      686 DUPTABLE                         R33 K107 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      687 GETIMPORT                        R34 K42 [UDim2.new]
      689 LOADN                            R35 0
      690 LOADN                            R36 192
      691 LOADN                            R37 0
      692 LOADN                            R38 120
      693 CALL                             R34 4 1
      694 SETTABLEKS                       R34 R33 K43 ["Size"]
      696 NAMECALL                         R34 R21 K80 ["getNextOrder"]
      698 CALL                             R34 1 1
      699 SETTABLEKS                       R34 R33 K9 ["LayoutOrder"]
      701 DUPTABLE                         R34 K150 [{"UIListLayout", "Container", "Container2"}]
      702 GETUPVAL                         R35 10
      703 GETTABLEKS                       R35 R35 K39 ["createElement"]
      705 LOADK                            R36 K51 ["UIListLayout"]
      706 DUPTABLE                         R37 K151 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      707 GETIMPORT                        R38 K68 [Enum.FillDirection.Vertical]
      709 SETTABLEKS                       R38 R37 K66 ["FillDirection"]
      711 GETIMPORT                        R38 K153 [Enum.HorizontalAlignment.Left]
      713 SETTABLEKS                       R38 R37 K69 ["HorizontalAlignment"]
      715 GETIMPORT                        R38 K74 [Enum.VerticalAlignment.Top]
      717 SETTABLEKS                       R38 R37 K72 ["VerticalAlignment"]
      719 GETIMPORT                        R38 K76 [Enum.SortOrder.LayoutOrder]
      721 SETTABLEKS                       R38 R37 K75 ["SortOrder"]
      723 GETIMPORT                        R38 K65 [UDim.new]
      725 LOADN                            R39 0
      726 LOADN                            R40 8
      727 CALL                             R38 2 1
      728 SETTABLEKS                       R38 R37 K50 ["Padding"]
      730 CALL                             R35 2 1
      731 SETTABLEKS                       R35 R34 K51 ["UIListLayout"]
      733 GETUPVAL                         R35 10
      734 GETTABLEKS                       R35 R35 K39 ["createElement"]
      736 LOADK                            R36 K40 ["Frame"]
      737 DUPTABLE                         R37 K154 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      738 GETIMPORT                        R38 K42 [UDim2.new]
      740 LOADN                            R39 1
      741 LOADN                            R40 0
      742 LOADN                            R41 0
      743 LOADN                            R42 54
      744 CALL                             R38 4 1
      745 SETTABLEKS                       R38 R37 K43 ["Size"]
      747 DUPTABLE                         R38 K156 [{"FormatLabel"}]
      748 GETUPVAL                         R39 10
      749 GETTABLEKS                       R39 R39 K39 ["createElement"]
      751 LOADK                            R40 K135 ["TextLabel"]
      752 DUPTABLE                         R41 K158 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["Text"], ["Font"], ["TextSize"], ["TextColor3"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"]}]
      753 GETIMPORT                        R42 K42 [UDim2.new]
      755 LOADN                            R43 0
      756 LOADN                            R44 176
      757 LOADN                            R45 0
      758 LOADN                            R46 54
      759 CALL                             R42 4 1
      760 SETTABLEKS                       R42 R41 K43 ["Size"]
      762 GETIMPORT                        R42 K42 [UDim2.new]
      764 LOADN                            R43 0
      765 LOADN                            R44 10
      766 LOADN                            R45 0
      767 LOADN                            R46 0
      768 CALL                             R42 4 1
      769 SETTABLEKS                       R42 R41 K112 ["Position"]
      771 SETTABLEKS                       R20 R41 K114 ["Text"]
      773 GETUPVAL                         R42 17
      774 GETTABLEKS                       R42 R42 K131 ["FONT"]
      776 SETTABLEKS                       R42 R41 K115 ["Font"]
      778 GETUPVAL                         R42 17
      779 GETTABLEKS                       R42 R42 K132 ["FONT_SIZE_MEDIUM"]
      781 SETTABLEKS                       R42 R41 K116 ["TextSize"]
      783 GETTABLEKS                       R42 R18 K143 ["textColor"]
      785 SETTABLEKS                       R42 R41 K113 ["TextColor3"]
      787 GETIMPORT                        R42 K133 [Enum.TextXAlignment.Center]
      789 SETTABLEKS                       R42 R41 K118 ["TextXAlignment"]
      791 GETIMPORT                        R42 K134 [Enum.TextYAlignment.Center]
      793 SETTABLEKS                       R42 R41 K119 ["TextYAlignment"]
      795 CALL                             R39 2 1
      796 SETTABLEKS                       R39 R38 K155 ["FormatLabel"]
      798 CALL                             R35 3 1
      799 SETTABLEKS                       R35 R34 K148 ["Container"]
      801 GETUPVAL                         R35 10
      802 GETTABLEKS                       R35 R35 K39 ["createElement"]
      804 LOADK                            R36 K40 ["Frame"]
      805 DUPTABLE                         R37 K160 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2}]
      806 GETIMPORT                        R38 K42 [UDim2.new]
      808 LOADN                            R39 1
      809 LOADN                            R40 0
      810 LOADN                            R41 0
      811 LOADN                            R42 54
      812 CALL                             R38 4 1
      813 SETTABLEKS                       R38 R37 K43 ["Size"]
      815 DUPTABLE                         R38 K162 [{"ProcessLabel"}]
      816 GETUPVAL                         R39 10
      817 GETTABLEKS                       R39 R39 K39 ["createElement"]
      819 LOADK                            R40 K135 ["TextLabel"]
      820 DUPTABLE                         R41 K163 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["Text"], ["Font"], ["TextSize"], ["TextColor3"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"], ["LayoutOrder"] = 2}]
      821 GETIMPORT                        R42 K42 [UDim2.new]
      823 LOADN                            R43 0
      824 LOADN                            R44 176
      825 LOADN                            R45 0
      826 LOADN                            R46 54
      827 CALL                             R42 4 1
      828 SETTABLEKS                       R42 R41 K43 ["Size"]
      830 GETIMPORT                        R42 K42 [UDim2.new]
      832 LOADN                            R43 0
      833 LOADN                            R44 10
      834 LOADN                            R45 0
      835 LOADN                            R46 0
      836 CALL                             R42 4 1
      837 SETTABLEKS                       R42 R41 K112 ["Position"]
      839 LOADK                            R44 K20 ["AssetConfigPreview"]
      840 LOADK                            R45 K164 ["Process"]
      841 NAMECALL                         R42 R3 K27 ["getText"]
      843 CALL                             R42 3 1
      844 SETTABLEKS                       R42 R41 K114 ["Text"]
      846 GETUPVAL                         R42 17
      847 GETTABLEKS                       R42 R42 K131 ["FONT"]
      849 SETTABLEKS                       R42 R41 K115 ["Font"]
      851 GETUPVAL                         R42 17
      852 GETTABLEKS                       R42 R42 K132 ["FONT_SIZE_MEDIUM"]
      854 SETTABLEKS                       R42 R41 K116 ["TextSize"]
      856 GETTABLEKS                       R42 R18 K143 ["textColor"]
      858 SETTABLEKS                       R42 R41 K113 ["TextColor3"]
      860 GETIMPORT                        R42 K133 [Enum.TextXAlignment.Center]
      862 SETTABLEKS                       R42 R41 K118 ["TextXAlignment"]
      864 GETIMPORT                        R42 K134 [Enum.TextYAlignment.Center]
      866 SETTABLEKS                       R42 R41 K119 ["TextYAlignment"]
      868 CALL                             R39 2 1
      869 SETTABLEKS                       R39 R38 K161 ["ProcessLabel"]
      871 CALL                             R35 3 1
      872 SETTABLEKS                       R35 R34 K149 ["Container2"]
      874 CALL                             R31 3 1
      875 SETTABLEKS                       R31 R30 K55 ["Guide"]
      877 MOVE                             R31 R17
      878 JUMPIFNOT                        R31 ; [+50]
      879 GETUPVAL                         R31 10
      880 GETTABLEKS                       R31 R31 K39 ["createElement"]
      882 LOADK                            R32 K40 ["Frame"]
      883 DUPTABLE                         R33 K107 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      884 GETIMPORT                        R34 K42 [UDim2.new]
      886 LOADN                            R35 1
      887 LOADN                            R36 10
      888 LOADN                            R37 1
      889 LOADN                            R38 -200
      890 CALL                             R34 4 1
      891 SETTABLEKS                       R34 R33 K43 ["Size"]
      893 NAMECALL                         R34 R21 K80 ["getNextOrder"]
      895 CALL                             R34 1 1
      896 SETTABLEKS                       R34 R33 K9 ["LayoutOrder"]
      898 DUPTABLE                         R34 K166 [{"SideTabs"}]
      899 MOVE                             R35 R17
      900 JUMPIFNOT                        R35 ; [+25]
      901 GETUPVAL                         R35 10
      902 GETTABLEKS                       R35 R35 K39 ["createElement"]
      904 GETUPVAL                         R36 21
      905 DUPTABLE                         R37 K172 [{["Size"], ["ItemHeight"] = 48, ["Items"], ["CurrentTab"], ["ItemClickCallBack"], ["SelectParentRef"]}]
      906 GETIMPORT                        R38 K42 [UDim2.new]
      908 LOADN                            R39 1
      909 LOADN                            R40 0
      910 LOADN                            R41 1
      911 LOADN                            R42 0
      912 CALL                             R38 4 1
      913 SETTABLEKS                       R38 R37 K43 ["Size"]
      915 SETTABLEKS                       R4 R37 K169 ["Items"]
      917 SETTABLEKS                       R5 R37 K4 ["CurrentTab"]
      919 SETTABLEKS                       R11 R37 K170 ["ItemClickCallBack"]
      921 GETTABLEKS                       R38 R0 K49 ["baseFrameRef"]
      923 SETTABLEKS                       R38 R37 K171 ["SelectParentRef"]
      925 CALL                             R35 2 1
      926 SETTABLEKS                       R35 R34 K165 ["SideTabs"]
      928 CALL                             R31 3 1
      929 SETTABLEKS                       R31 R30 K56 ["TabArea"]
      931 CALL                             R27 3 -1
      932 RETURN                           R27 -1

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
      105 GETTABLEKS                       R21 R13 K30 ["ToolboxUtilities"]
      107 CALL                             R20 1 1
      108 GETIMPORT                        R21 K9 [require]
      110 GETTABLEKS                       R22 R1 K16 ["Src"]
      112 GETTABLEKS                       R22 R22 K31 ["Flags"]
      114 GETTABLEKS                       R22 R22 K32 ["getFFlagToolboxThumbnailCameraPresets"]
      116 CALL                             R21 1 1
      117 GETIMPORT                        R22 K9 [require]
      119 GETTABLEKS                       R23 R1 K16 ["Src"]
      121 GETTABLEKS                       R23 R23 K33 ["Localization"]
      123 GETTABLEKS                       R23 R23 K34 ["getLocalizedAssetStatusMap"]
      125 CALL                             R22 1 1
      126 GETIMPORT                        R23 K9 [require]
      128 GETTABLEKS                       R24 R1 K16 ["Src"]
      130 GETTABLEKS                       R24 R24 K35 ["Types"]
      132 GETTABLEKS                       R24 R24 K36 ["ConfigTypes"]
      134 CALL                             R23 1 1
      135 GETIMPORT                        R24 K9 [require]
      137 GETTABLEKS                       R25 R1 K16 ["Src"]
      139 GETTABLEKS                       R25 R25 K17 ["Components"]
      141 GETTABLEKS                       R25 R25 K37 ["ImageWithDefault"]
      143 CALL                             R24 1 1
      144 GETIMPORT                        R25 K9 [require]
      146 GETTABLEKS                       R26 R1 K16 ["Src"]
      148 GETTABLEKS                       R26 R26 K31 ["Flags"]
      150 GETTABLEKS                       R26 R26 K38 ["getEngineFeatureStudioTextDocumentUploadAsset"]
      152 CALL                             R25 1 1
      153 GETIMPORT                        R26 K9 [require]
      155 GETTABLEKS                       R27 R1 K16 ["Src"]
      157 GETTABLEKS                       R27 R27 K39 ["Networking"]
      159 GETTABLEKS                       R27 R27 K40 ["Requests"]
      161 GETTABLEKS                       R27 R27 K41 ["GetAssetConfigThumbnailStatusRequest"]
      163 CALL                             R26 1 1
      164 GETTABLEKS                       R27 R5 K42 ["ContextServices"]
      166 GETTABLEKS                       R28 R27 K43 ["withContext"]
      168 GETIMPORT                        R29 K9 [require]
      170 GETTABLEKS                       R30 R1 K16 ["Src"]
      172 GETTABLEKS                       R30 R30 K42 ["ContextServices"]
      174 GETTABLEKS                       R30 R30 K44 ["NetworkContext"]
      176 CALL                             R29 1 1
      177 GETTABLEKS                       R30 R3 K45 ["PureComponent"]
      179 LOADK                            R32 K46 ["PreviewArea"]
      180 NAMECALL                         R30 R30 K47 ["extend"]
      182 CALL                             R30 2 1
      183 GETIMPORT                        R31 K1 [game]
      185 LOADK                            R33 K48 ["UseDefaultThumbnailForAnimation"]
      186 NAMECALL                         R31 R31 K49 ["GetFastFlag"]
      188 CALL                             R31 2 1
      189 GETTABLEKS                       R32 R15 K50 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
      191 DUPCLOSURE                       R33 K51 [PROTO_0]
      192 CAPTURE                          VAL R3
      193 SETTABLEKS                       R33 R30 K52 ["init"]
      195 DUPCLOSURE                       R33 K53 [PROTO_1]
      196 CAPTURE                          VAL R17
      197 SETTABLEKS                       R33 R30 K54 ["didMount"]
      199 DUPCLOSURE                       R33 K55 [PROTO_3]
      200 CAPTURE                          VAL R17
      201 CAPTURE                          VAL R16
      202 CAPTURE                          VAL R32
      203 CAPTURE                          VAL R14
      204 CAPTURE                          VAL R31
      205 CAPTURE                          VAL R18
      206 CAPTURE                          VAL R25
      207 CAPTURE                          VAL R21
      208 CAPTURE                          VAL R23
      209 CAPTURE                          VAL R19
      210 CAPTURE                          VAL R3
      211 CAPTURE                          VAL R11
      212 CAPTURE                          VAL R6
      213 CAPTURE                          VAL R12
      214 CAPTURE                          VAL R24
      215 CAPTURE                          VAL R10
      216 CAPTURE                          VAL R7
      217 CAPTURE                          VAL R15
      218 CAPTURE                          VAL R20
      219 CAPTURE                          VAL R0
      220 CAPTURE                          VAL R22
      221 CAPTURE                          VAL R9
      222 SETTABLEKS                       R33 R30 K56 ["render"]
      224 DUPCLOSURE                       R33 K57 [PROTO_4]
      225 DUPCLOSURE                       R34 K58 [PROTO_6]
      226 CAPTURE                          VAL R26
      227 MOVE                             R35 R28
      228 DUPTABLE                         R36 K61 [{"Stylizer", "Localization", "Network"}]
      229 GETTABLEKS                       R37 R27 K59 ["Stylizer"]
      231 SETTABLEKS                       R37 R36 K59 ["Stylizer"]
      233 GETTABLEKS                       R37 R27 K33 ["Localization"]
      235 SETTABLEKS                       R37 R36 K33 ["Localization"]
      237 SETTABLEKS                       R29 R36 K60 ["Network"]
      239 CALL                             R35 1 1
      240 MOVE                             R36 R30
      241 CALL                             R35 1 1
      242 MOVE                             R30 R35
      243 GETTABLEKS                       R35 R4 K62 ["connect"]
      245 MOVE                             R36 R33
      246 MOVE                             R37 R34
      247 CALL                             R35 2 1
      248 MOVE                             R36 R30
      249 CALL                             R35 1 -1
      250 RETURN                           R35 -1
