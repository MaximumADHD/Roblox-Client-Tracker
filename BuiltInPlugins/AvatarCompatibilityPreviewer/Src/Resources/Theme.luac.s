MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Cryo"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["Utility"]
       30 GETTABLEKS                       R4 R4 K11 ["getTokens"]
       32 GETTABLEKS                       R5 R2 K12 ["Enums"]
       34 GETTABLEKS                       R5 R5 K13 ["Theme"]
       36 GETTABLEKS                       R5 R5 K14 ["Dark"]
       38 GETTABLEKS                       R6 R2 K12 ["Enums"]
       40 GETTABLEKS                       R6 R6 K15 ["Device"]
       42 GETTABLEKS                       R6 R6 K16 ["Desktop"]
       44 CALL                             R4 2 1
       45 GETTABLEKS                       R5 R3 K17 ["Style"]
       47 GETTABLEKS                       R6 R5 K18 ["StyleKey"]
       49 GETTABLEKS                       R7 R3 K19 ["Util"]
       51 GETTABLEKS                       R7 R7 K20 ["StyleModifier"]
       53 GETTABLEKS                       R8 R5 K21 ["ComponentSymbols"]
       55 GETTABLEKS                       R9 R3 K22 ["UIData"]
       57 GETIMPORT                        R10 K5 [require]
       59 GETTABLEKS                       R11 R9 K23 ["Alert"]
       61 GETTABLEKS                       R11 R11 K24 ["style"]
       63 CALL                             R10 1 1
       64 GETIMPORT                        R11 K5 [require]
       66 GETTABLEKS                       R12 R9 K25 ["Button"]
       68 GETTABLEKS                       R12 R12 K24 ["style"]
       70 CALL                             R11 1 1
       71 GETIMPORT                        R12 K5 [require]
       73 GETTABLEKS                       R13 R9 K26 ["DropdownMenu"]
       75 GETTABLEKS                       R13 R13 K24 ["style"]
       77 CALL                             R12 1 1
       78 GETIMPORT                        R13 K5 [require]
       80 GETTABLEKS                       R14 R9 K27 ["IconButton"]
       82 GETTABLEKS                       R14 R14 K24 ["style"]
       84 CALL                             R13 1 1
       85 GETIMPORT                        R14 K5 [require]
       87 GETTABLEKS                       R15 R9 K28 ["Image"]
       89 GETTABLEKS                       R15 R15 K24 ["style"]
       91 CALL                             R14 1 1
       92 GETIMPORT                        R15 K5 [require]
       94 GETTABLEKS                       R16 R9 K29 ["Pane"]
       96 GETTABLEKS                       R16 R16 K24 ["style"]
       98 CALL                             R15 1 1
       99 GETIMPORT                        R16 K5 [require]
      101 GETTABLEKS                       R17 R9 K30 ["ScrollingFrame"]
      103 GETTABLEKS                       R17 R17 K24 ["style"]
      105 CALL                             R16 1 1
      106 GETIMPORT                        R17 K5 [require]
      108 GETTABLEKS                       R18 R9 K31 ["SelectInput"]
      110 GETTABLEKS                       R18 R18 K24 ["style"]
      112 CALL                             R17 1 1
      113 GETIMPORT                        R18 K5 [require]
      115 GETTABLEKS                       R19 R9 K32 ["Separator"]
      117 GETTABLEKS                       R19 R19 K24 ["style"]
      119 CALL                             R18 1 1
      120 GETIMPORT                        R19 K5 [require]
      122 GETTABLEKS                       R20 R9 K33 ["SimpleTab"]
      124 GETTABLEKS                       R20 R20 K24 ["style"]
      126 CALL                             R19 1 1
      127 GETIMPORT                        R20 K5 [require]
      129 GETTABLEKS                       R21 R9 K34 ["Tooltip"]
      131 GETTABLEKS                       R21 R21 K24 ["style"]
      133 CALL                             R20 1 1
      134 GETIMPORT                        R21 K36 [game]
      136 LOADK                            R23 K37 ["DebugAvatarPreviewerDropdownMenuInfiniteMaxHeight"]
      137 LOADB                            R24 0
      138 NAMECALL                         R21 R21 K38 ["DefineFastFlag"]
      140 CALL                             R21 3 1
      141 NEWTABLE                         R22 0 0
      143 LOADK                            R25 K39 ["AddItemButton"]
      144 NAMECALL                         R23 R8 K40 ["add"]
      146 CALL                             R23 2 0
      147 GETTABLEKS                       R23 R8 K39 ["AddItemButton"]
      149 DUPTABLE                         R24 K55 [{["Height"] = 50, ["Image"] = "rbxasset://textures/AvatarCompatibilityPreviewer/add.png", ["ImageColor"], ["ImageColorDisabled"], ["ImageSize"] = 20, ["PaddingTop"] = 5, ["PaddingLeft"] = 5, ["PaddingRight"] = 9, ["PaddingBottom"] = 5, ["FailureDialogSpacing"]}]
      150 GETTABLEKS                       R25 R6 K56 ["TextSecondary"]
      152 SETTABLEKS                       R25 R24 K44 ["ImageColor"]
      154 GETTABLEKS                       R25 R6 K57 ["TextDisabled"]
      156 SETTABLEKS                       R25 R24 K45 ["ImageColorDisabled"]
      158 GETIMPORT                        R25 K60 [UDim.new]
      160 LOADN                            R26 0
      161 LOADN                            R27 4
      162 CALL                             R25 2 1
      163 SETTABLEKS                       R25 R24 K54 ["FailureDialogSpacing"]
      165 SETTABLE                         R24 R22 R23
      166 LOADK                            R25 K61 ["AnimationControllerDisplay"]
      167 NAMECALL                         R23 R8 K40 ["add"]
      169 CALL                             R23 2 0
      170 GETTABLEKS                       R23 R8 K61 ["AnimationControllerDisplay"]
      172 DUPTABLE                         R24 K66 [{["Padding"] = 30, ["Position"], ["Size"]}]
      173 GETIMPORT                        R25 K68 [UDim2.new]
      175 LOADN                            R26 0
      176 LOADN                            R27 0
      177 LOADN                            R28 1
      178 LOADN                            R29 -12
      179 CALL                             R25 4 1
      180 SETTABLEKS                       R25 R24 K64 ["Position"]
      182 GETIMPORT                        R25 K68 [UDim2.new]
      184 LOADN                            R26 1
      185 LOADN                            R27 0
      186 LOADN                            R28 0
      187 LOADN                            R29 32
      188 CALL                             R25 4 1
      189 SETTABLEKS                       R25 R24 K65 ["Size"]
      191 SETTABLE                         R24 R22 R23
      192 LOADK                            R25 K69 ["AnimationPlaybackSlider"]
      193 NAMECALL                         R23 R8 K40 ["add"]
      195 CALL                             R23 2 0
      196 GETTABLEKS                       R23 R8 K69 ["AnimationPlaybackSlider"]
      198 DUPTABLE                         R24 K77 [{["PlayImage"], ["PauseImage"] = "rbxasset://textures/LayeredClothingEditor/Icon_Pause.png", ["PlayButtonWidth"] = 20, ["PlayTimeLabelWidth"] = 60, ["Padding"] = 12}]
      199 GETTABLEKS                       R25 R6 K70 ["PlayImage"]
      201 SETTABLEKS                       R25 R24 K70 ["PlayImage"]
      203 SETTABLE                         R24 R22 R23
      204 LOADK                            R25 K78 ["AnimationPreview"]
      205 NAMECALL                         R23 R8 K40 ["add"]
      207 CALL                             R23 2 0
      208 GETTABLEKS                       R23 R8 K78 ["AnimationPreview"]
      210 NEWTABLE                         R24 4 0
      212 LOADK                            R25 K79 [0.5]
      213 SETTABLEKS                       R25 R24 K80 ["PausedAnimationAlpha"]
      215 DUPTABLE                         R25 K83 [{["FrontRightAngleLerp"] = 0.4}]
      216 SETTABLEKS                       R25 R24 K84 ["&BodyPreview"]
      218 DUPTABLE                         R25 K89 [{["FieldOfView"] = 30, ["FrontRightAngleLerp"] = 0.08, ["InitialDistance"] = 2.8}]
      219 SETTABLEKS                       R25 R24 K90 ["&FacePreview"]
      221 SETTABLE                         R24 R22 R23
      222 LOADK                            R25 K91 ["AssetPalettes"]
      223 NAMECALL                         R23 R8 K40 ["add"]
      225 CALL                             R23 2 0
      226 GETTABLEKS                       R23 R8 K91 ["AssetPalettes"]
      228 DUPTABLE                         R24 K94 [{"BackgroundColor", "BackgroundColorHover", "ScrollingFrame", "Size"}]
      229 GETTABLEKS                       R25 R6 K95 ["SubBackground2"]
      231 SETTABLEKS                       R25 R24 K92 ["BackgroundColor"]
      233 GETTABLEKS                       R25 R6 K96 ["ActionHover"]
      235 SETTABLEKS                       R25 R24 K93 ["BackgroundColorHover"]
      237 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
      239 GETTABLEKS                       R25 R25 K98 ["join"]
      241 MOVE                             R26 R16
      242 DUPTABLE                         R27 K104 [{["BackgroundColor3"], ["BackgroundTransparency"] = 0, ["Padding"] = 0, ["ScrollBarThickness"] = 0, ["Spacing"]}]
      243 GETTABLEKS                       R28 R6 K95 ["SubBackground2"]
      245 SETTABLEKS                       R28 R27 K99 ["BackgroundColor3"]
      247 GETIMPORT                        R28 K60 [UDim.new]
      249 LOADN                            R29 0
      250 LOADN                            R30 5
      251 CALL                             R28 2 1
      252 SETTABLEKS                       R28 R27 K103 ["Spacing"]
      254 CALL                             R25 2 1
      255 SETTABLEKS                       R25 R24 K30 ["ScrollingFrame"]
      257 GETIMPORT                        R25 K68 [UDim2.new]
      259 LOADN                            R26 1
      260 LOADN                            R27 0
      261 LOADN                            R28 0
      262 LOADN                            R29 24
      263 CALL                             R25 4 1
      264 SETTABLEKS                       R25 R24 K65 ["Size"]
      266 SETTABLE                         R24 R22 R23
      267 LOADK                            R25 K105 ["AutoSetupScreen"]
      268 NAMECALL                         R23 R8 K40 ["add"]
      270 CALL                             R23 2 0
      271 GETTABLEKS                       R23 R8 K105 ["AutoSetupScreen"]
      273 DUPTABLE                         R24 K116 [{["AlertPaddingHorizontal"], ["AlertPaddingVertical"], ["Controls"], ["SpinRate"] = -0.25, ["SplitPane"], ["TablePadding"] = 8, ["ToggleBarHeight"] = 22}]
      274 GETIMPORT                        R25 K60 [UDim.new]
      276 LOADN                            R26 0
      277 LOADN                            R27 20
      278 CALL                             R25 2 1
      279 SETTABLEKS                       R25 R24 K106 ["AlertPaddingHorizontal"]
      281 GETIMPORT                        R25 K60 [UDim.new]
      283 LOADN                            R26 0
      284 LOADN                            R27 8
      285 CALL                             R25 2 1
      286 SETTABLEKS                       R25 R24 K107 ["AlertPaddingVertical"]
      288 DUPTABLE                         R25 K127 [{["AnchorPoint"], ["ButtonAnchorPoint"], ["ButtonColor"], ["ButtonHeight"] = 28, ["ButtonPaddingHorizontal"] = 24, ["Position"], ["TablePosition"], ["PaneHeight"] = 42}]
      289 GETIMPORT                        R26 K129 [Vector2.new]
      291 LOADK                            R27 K79 [0.5]
      292 LOADN                            R28 1
      293 CALL                             R26 2 1
      294 SETTABLEKS                       R26 R25 K117 ["AnchorPoint"]
      296 GETIMPORT                        R26 K129 [Vector2.new]
      298 LOADN                            R27 1
      299 LOADK                            R28 K79 [0.5]
      300 CALL                             R26 2 1
      301 SETTABLEKS                       R26 R25 K118 ["ButtonAnchorPoint"]
      303 GETTABLEKS                       R26 R6 K130 ["SecondaryContrast"]
      305 SETTABLEKS                       R26 R25 K119 ["ButtonColor"]
      307 GETIMPORT                        R26 K132 [UDim2.fromScale]
      309 LOADK                            R27 K79 [0.5]
      310 LOADN                            R28 1
      311 CALL                             R26 2 1
      312 SETTABLEKS                       R26 R25 K64 ["Position"]
      314 GETIMPORT                        R26 K68 [UDim2.new]
      316 LOADK                            R27 K79 [0.5]
      317 LOADN                            R28 0
      318 LOADN                            R29 1
      319 LOADN                            R30 -16
      320 CALL                             R26 4 1
      321 SETTABLEKS                       R26 R25 K124 ["TablePosition"]
      323 SETTABLEKS                       R25 R24 K108 ["Controls"]
      325 DUPTABLE                         R25 K139 [{["DefaultSizes"], ["CollapsedSizes"], ["CollapsedTolerance"] = 0.01, ["MinimumSizes"], ["HiddenSizes"]}]
      326 NEWTABLE                         R26 0 2
      328 GETIMPORT                        R27 K60 [UDim.new]
      330 LOADK                            R28 K140 [0.65]
      331 LOADN                            R29 0
      332 CALL                             R27 2 1
      333 GETIMPORT                        R28 K60 [UDim.new]
      335 LOADK                            R29 K141 [0.35]
      336 LOADN                            R30 0
      337 CALL                             R28 2 -1
      338 SETLIST                          R26 R27 -1 [1]
      340 SETTABLEKS                       R26 R25 K133 ["DefaultSizes"]
      342 NEWTABLE                         R26 0 2
      344 GETIMPORT                        R27 K60 [UDim.new]
      346 LOADN                            R28 1
      347 LOADN                            R29 0
      348 CALL                             R27 2 1
      349 GETIMPORT                        R28 K60 [UDim.new]
      351 LOADN                            R29 0
      352 LOADN                            R30 0
      353 CALL                             R28 2 -1
      354 SETLIST                          R26 R27 -1 [1]
      356 SETTABLEKS                       R26 R25 K134 ["CollapsedSizes"]
      358 NEWTABLE                         R26 0 2
      360 GETIMPORT                        R27 K60 [UDim.new]
      362 LOADK                            R28 K142 [0.3]
      363 LOADN                            R29 0
      364 CALL                             R27 2 1
      365 GETIMPORT                        R28 K60 [UDim.new]
      367 LOADN                            R29 0
      368 LOADN                            R30 0
      369 CALL                             R28 2 -1
      370 SETLIST                          R26 R27 -1 [1]
      372 SETTABLEKS                       R26 R25 K137 ["MinimumSizes"]
      374 NEWTABLE                         R26 0 2
      376 GETIMPORT                        R27 K60 [UDim.new]
      378 LOADK                            R28 K143 [1.01]
      379 LOADN                            R29 0
      380 CALL                             R27 2 1
      381 GETIMPORT                        R28 K60 [UDim.new]
      383 LOADN                            R29 0
      384 LOADN                            R30 0
      385 CALL                             R28 2 -1
      386 SETLIST                          R26 R27 -1 [1]
      388 SETTABLEKS                       R26 R25 K138 ["HiddenSizes"]
      390 SETTABLEKS                       R25 R24 K111 ["SplitPane"]
      392 SETTABLE                         R24 R22 R23
      393 LOADK                            R25 K144 ["AvatarScreen"]
      394 NAMECALL                         R23 R8 K40 ["add"]
      396 CALL                             R23 2 0
      397 GETTABLEKS                       R23 R8 K144 ["AvatarScreen"]
      399 DUPTABLE                         R24 K146 [{"AssetPalettes", "Tabs"}]
      400 DUPTABLE                         R25 K151 [{["BackgroundColor"], ["SeparatorColor"], ["SeparatorWidth"] = 0, ["Width"] = 104}]
      401 GETTABLEKS                       R26 R6 K95 ["SubBackground2"]
      403 SETTABLEKS                       R26 R25 K92 ["BackgroundColor"]
      405 GETTABLEKS                       R26 R6 K152 ["SubBackground"]
      407 SETTABLEKS                       R26 R25 K147 ["SeparatorColor"]
      409 SETTABLEKS                       R25 R24 K91 ["AssetPalettes"]
      411 DUPTABLE                         R25 K156 [{["Height"] = 64, ["VerticalOffset"] = -4}]
      412 SETTABLEKS                       R25 R24 K145 ["Tabs"]
      414 SETTABLE                         R24 R22 R23
      415 LOADK                            R25 K157 ["Background"]
      416 NAMECALL                         R23 R8 K40 ["add"]
      418 CALL                             R23 2 0
      419 GETTABLEKS                       R23 R8 K157 ["Background"]
      421 DUPTABLE                         R24 K158 [{"Image"}]
      422 GETTABLEKS                       R25 R6 K159 ["PreviewerBackgroundImage"]
      424 SETTABLEKS                       R25 R24 K28 ["Image"]
      426 SETTABLE                         R24 R22 R23
      427 LOADK                            R25 K160 ["BodyPointsTool"]
      428 NAMECALL                         R23 R8 K40 ["add"]
      430 CALL                             R23 2 0
      431 GETTABLEKS                       R23 R8 K160 ["BodyPointsTool"]
      433 DUPTABLE                         R24 K163 [{"ProjectionImage", "SymmetricalImage"}]
      434 GETTABLEKS                       R25 R6 K164 ["Projection"]
      436 SETTABLEKS                       R25 R24 K161 ["ProjectionImage"]
      438 GETTABLEKS                       R25 R6 K165 ["Symmetry"]
      440 SETTABLEKS                       R25 R24 K162 ["SymmetricalImage"]
      442 SETTABLE                         R24 R22 R23
      443 LOADK                            R25 K166 ["CageEditingTool"]
      444 NAMECALL                         R23 R8 K40 ["add"]
      446 CALL                             R23 2 0
      447 GETTABLEKS                       R23 R8 K166 ["CageEditingTool"]
      449 DUPTABLE                         R24 K173 [{"FalloffImage", "MirrorToLeftImage", "MirrorToRightImage", "RadiusImage", "ResetChangesImage", "SymmetryImage"}]
      450 GETTABLEKS                       R25 R6 K174 ["Falloff"]
      452 SETTABLEKS                       R25 R24 K167 ["FalloffImage"]
      454 GETTABLEKS                       R25 R6 K175 ["MirrorToLeft"]
      456 SETTABLEKS                       R25 R24 K168 ["MirrorToLeftImage"]
      458 GETTABLEKS                       R25 R6 K176 ["MirrorToRight"]
      460 SETTABLEKS                       R25 R24 K169 ["MirrorToRightImage"]
      462 GETTABLEKS                       R25 R6 K177 ["Radius"]
      464 SETTABLEKS                       R25 R24 K170 ["RadiusImage"]
      466 GETTABLEKS                       R25 R6 K178 ["ResetChanges"]
      468 SETTABLEKS                       R25 R24 K171 ["ResetChangesImage"]
      470 GETTABLEKS                       R25 R6 K165 ["Symmetry"]
      472 SETTABLEKS                       R25 R24 K172 ["SymmetryImage"]
      474 SETTABLE                         R24 R22 R23
      475 LOADK                            R25 K179 ["Catalog"]
      476 NAMECALL                         R23 R8 K40 ["add"]
      478 CALL                             R23 2 0
      479 GETTABLEKS                       R23 R8 K179 ["Catalog"]
      481 DUPTABLE                         R24 K182 [{"ScrollingFrame", "ScrollingFrameHeight", "CellSize"}]
      482 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
      484 GETTABLEKS                       R25 R25 K98 ["join"]
      486 MOVE                             R26 R16
      487 DUPTABLE                         R27 K186 [{["BorderColor3"], ["Padding"] = 0, ["ScrollBarThickness"] = 4, ["VerticalScrollBarInset"]}]
      488 GETTABLEKS                       R28 R6 K187 ["Border"]
      490 SETTABLEKS                       R28 R27 K183 ["BorderColor3"]
      492 GETIMPORT                        R28 K191 [Enum.ScrollBarInset.Always]
      494 SETTABLEKS                       R28 R27 K185 ["VerticalScrollBarInset"]
      496 CALL                             R25 2 1
      497 SETTABLEKS                       R25 R24 K30 ["ScrollingFrame"]
      499 GETIMPORT                        R25 K60 [UDim.new]
      501 LOADN                            R26 1
      502 LOADN                            R27 -50
      503 CALL                             R25 2 1
      504 SETTABLEKS                       R25 R24 K180 ["ScrollingFrameHeight"]
      506 GETIMPORT                        R25 K193 [UDim2.fromOffset]
      508 LOADN                            R26 90
      509 LOADN                            R27 90
      510 CALL                             R25 2 1
      511 SETTABLEKS                       R25 R24 K181 ["CellSize"]
      513 SETTABLE                         R24 R22 R23
      514 LOADK                            R25 K194 ["CatalogItemButton"]
      515 NAMECALL                         R23 R8 K40 ["add"]
      517 CALL                             R23 2 0
      518 GETTABLEKS                       R23 R8 K194 ["CatalogItemButton"]
      520 DUPTABLE                         R24 K199 [{["HoverX"], ["AccessoryTypeImage"], ["UserImage"], ["Padding"] = 4, ["TextLabelPadding"]}]
      521 DUPTABLE                         R25 K202 [{["Color"], ["Image"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Standard/x_dark.png", ["AnchorPoint"], ["Position"], ["Size"]}]
      522 GETTABLEKS                       R26 R6 K56 ["TextSecondary"]
      524 SETTABLEKS                       R26 R25 K200 ["Color"]
      526 GETIMPORT                        R26 K129 [Vector2.new]
      528 LOADN                            R27 1
      529 LOADN                            R28 0
      530 CALL                             R26 2 1
      531 SETTABLEKS                       R26 R25 K117 ["AnchorPoint"]
      533 GETIMPORT                        R26 K68 [UDim2.new]
      535 LOADN                            R27 1
      536 LOADN                            R28 -4
      537 LOADN                            R29 0
      538 LOADN                            R30 4
      539 CALL                             R26 4 1
      540 SETTABLEKS                       R26 R25 K64 ["Position"]
      542 GETIMPORT                        R26 K193 [UDim2.fromOffset]
      544 LOADN                            R27 13
      545 LOADN                            R28 13
      546 CALL                             R26 2 1
      547 SETTABLEKS                       R26 R25 K65 ["Size"]
      549 SETTABLEKS                       R25 R24 K195 ["HoverX"]
      551 DUPTABLE                         R25 K207 [{["Color"], ["AnchorPoint"], ["Position"], ["Size"], ["LayeredImage"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Standard/layered@2x.png", ["RigidImage"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Standard/rigid@2x.png"}]
      552 GETTABLEKS                       R26 R6 K56 ["TextSecondary"]
      554 SETTABLEKS                       R26 R25 K200 ["Color"]
      556 GETIMPORT                        R26 K129 [Vector2.new]
      558 LOADN                            R27 0
      559 LOADN                            R28 0
      560 CALL                             R26 2 1
      561 SETTABLEKS                       R26 R25 K117 ["AnchorPoint"]
      563 GETIMPORT                        R26 K193 [UDim2.fromOffset]
      565 LOADN                            R27 4
      566 LOADN                            R28 4
      567 CALL                             R26 2 1
      568 SETTABLEKS                       R26 R25 K64 ["Position"]
      570 GETIMPORT                        R26 K193 [UDim2.fromOffset]
      572 LOADN                            R27 13
      573 LOADN                            R28 13
      574 CALL                             R26 2 1
      575 SETTABLEKS                       R26 R25 K65 ["Size"]
      577 SETTABLEKS                       R25 R24 K196 ["AccessoryTypeImage"]
      579 DUPTABLE                         R25 K209 [{["Color"], ["Image"] = "rbxasset://textures/AvatarCompatibilityPreviewer/user.png", ["AnchorPoint"], ["Position"], ["Size"]}]
      580 GETTABLEKS                       R26 R6 K56 ["TextSecondary"]
      582 SETTABLEKS                       R26 R25 K200 ["Color"]
      584 GETIMPORT                        R26 K129 [Vector2.new]
      586 LOADN                            R27 1
      587 LOADN                            R28 0
      588 CALL                             R26 2 1
      589 SETTABLEKS                       R26 R25 K117 ["AnchorPoint"]
      591 GETIMPORT                        R26 K68 [UDim2.new]
      593 LOADN                            R27 1
      594 LOADN                            R28 -4
      595 LOADN                            R29 1
      596 LOADN                            R30 -20
      597 CALL                             R26 4 1
      598 SETTABLEKS                       R26 R25 K64 ["Position"]
      600 GETIMPORT                        R26 K193 [UDim2.fromOffset]
      602 LOADN                            R27 13
      603 LOADN                            R28 16
      604 CALL                             R26 2 1
      605 SETTABLEKS                       R26 R25 K65 ["Size"]
      607 SETTABLEKS                       R25 R24 K197 ["UserImage"]
      609 GETIMPORT                        R25 K60 [UDim.new]
      611 LOADN                            R26 0
      612 LOADN                            R27 8
      613 CALL                             R25 2 1
      614 SETTABLEKS                       R25 R24 K198 ["TextLabelPadding"]
      616 SETTABLE                         R24 R22 R23
      617 LOADK                            R25 K210 ["ContextualSurveyDialogButton"]
      618 NAMECALL                         R23 R8 K40 ["add"]
      620 CALL                             R23 2 0
      621 GETTABLEKS                       R23 R8 K210 ["ContextualSurveyDialogButton"]
      623 DUPTABLE                         R24 K211 [{"Image", "Position", "Size"}]
      624 GETTABLEKS                       R25 R6 K212 ["SendFeedback"]
      626 SETTABLEKS                       R25 R24 K28 ["Image"]
      628 GETIMPORT                        R25 K68 [UDim2.new]
      630 LOADN                            R26 0
      631 LOADN                            R27 28
      632 LOADN                            R28 1
      633 LOADN                            R29 -60
      634 CALL                             R25 4 1
      635 SETTABLEKS                       R25 R24 K64 ["Position"]
      637 GETIMPORT                        R25 K193 [UDim2.fromOffset]
      639 LOADN                            R26 24
      640 LOADN                            R27 24
      641 CALL                             R25 2 1
      642 SETTABLEKS                       R25 R24 K65 ["Size"]
      644 SETTABLE                         R24 R22 R23
      645 LOADK                            R25 K213 ["EditingTools"]
      646 NAMECALL                         R23 R8 K40 ["add"]
      648 CALL                             R23 2 0
      649 GETTABLEKS                       R23 R8 K213 ["EditingTools"]
      651 DUPTABLE                         R24 K218 [{"AttachmentToolImage", "CageEditingToolImage", "ShowClothingOffImage", "ShowClothingOnImage"}]
      652 GETTABLEKS                       R25 R6 K219 ["AttachmentTool"]
      654 SETTABLEKS                       R25 R24 K214 ["AttachmentToolImage"]
      656 GETTABLEKS                       R25 R6 K220 ["CageTool"]
      658 SETTABLEKS                       R25 R24 K215 ["CageEditingToolImage"]
      660 GETTABLEKS                       R25 R6 K221 ["ShowClothingOff"]
      662 SETTABLEKS                       R25 R24 K216 ["ShowClothingOffImage"]
      664 GETTABLEKS                       R25 R6 K222 ["ShowClothingOn"]
      666 SETTABLEKS                       R25 R24 K217 ["ShowClothingOnImage"]
      668 SETTABLE                         R24 R22 R23
      669 LOADK                            R25 K223 ["EquippedItemsSidebar"]
      670 NAMECALL                         R23 R8 K40 ["add"]
      672 CALL                             R23 2 0
      673 GETTABLEKS                       R23 R8 K223 ["EquippedItemsSidebar"]
      675 DUPTABLE                         R24 K232 [{["CellSize"], ["FrameSizeOffset"] = 50, ["ItemSpacing"], ["ScrollingFrameSizeOffset"] = 90, ["ScrollBarThickness"] = 4, ["SidebarSpacing"] = 15, ["Size"], ["SidebarPadding"] = 10}]
      676 GETIMPORT                        R25 K193 [UDim2.fromOffset]
      678 LOADN                            R26 45
      679 LOADN                            R27 45
      680 CALL                             R25 2 1
      681 SETTABLEKS                       R25 R24 K181 ["CellSize"]
      683 GETIMPORT                        R25 K60 [UDim.new]
      685 LOADN                            R26 0
      686 LOADN                            R27 5
      687 CALL                             R25 2 1
      688 SETTABLEKS                       R25 R24 K225 ["ItemSpacing"]
      690 GETIMPORT                        R25 K193 [UDim2.fromOffset]
      692 LOADN                            R26 0
      693 LOADN                            R27 0
      694 CALL                             R25 2 1
      695 SETTABLEKS                       R25 R24 K65 ["Size"]
      697 SETTABLE                         R24 R22 R23
      698 LOADK                            R25 K233 ["EquippedItemPreview"]
      699 NAMECALL                         R23 R8 K40 ["add"]
      701 CALL                             R23 2 0
      702 GETTABLEKS                       R23 R8 K233 ["EquippedItemPreview"]
      704 DUPTABLE                         R24 K241 [{["HoverX"], ["CornerRadius"], ["StrokeColor"], ["StrokeThickness"] = 1, ["ItemHiddenTransparency"] = 0.7, ["ItemWornTransparency"] = 0}]
      705 DUPTABLE                         R25 K242 [{["Image"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Standard/x_dark.png", ["AnchorPoint"], ["Position"], ["Size"]}]
      706 GETIMPORT                        R26 K129 [Vector2.new]
      708 LOADN                            R27 1
      709 LOADN                            R28 0
      710 CALL                             R26 2 1
      711 SETTABLEKS                       R26 R25 K117 ["AnchorPoint"]
      713 GETIMPORT                        R26 K68 [UDim2.new]
      715 LOADN                            R27 1
      716 LOADN                            R28 -2
      717 LOADN                            R29 0
      718 LOADN                            R30 2
      719 CALL                             R26 4 1
      720 SETTABLEKS                       R26 R25 K64 ["Position"]
      722 GETIMPORT                        R26 K193 [UDim2.fromOffset]
      724 LOADN                            R27 13
      725 LOADN                            R28 13
      726 CALL                             R26 2 1
      727 SETTABLEKS                       R26 R25 K65 ["Size"]
      729 SETTABLEKS                       R25 R24 K195 ["HoverX"]
      731 GETIMPORT                        R25 K60 [UDim.new]
      733 LOADN                            R26 0
      734 LOADN                            R27 4
      735 CALL                             R25 2 1
      736 SETTABLEKS                       R25 R24 K234 ["CornerRadius"]
      738 GETTABLEKS                       R25 R6 K187 ["Border"]
      740 SETTABLEKS                       R25 R24 K235 ["StrokeColor"]
      742 SETTABLE                         R24 R22 R23
      743 LOADK                            R25 K243 ["EquippedItemSideMenu"]
      744 NAMECALL                         R23 R8 K40 ["add"]
      746 CALL                             R23 2 0
      747 GETTABLEKS                       R23 R8 K243 ["EquippedItemSideMenu"]
      749 DUPTABLE                         R24 K249 [{["DotsBackground"], ["DotsBackgroundHover"], ["IconSize"] = 16, ["Margin"] = 1}]
      750 GETTABLEKS                       R25 R6 K56 ["TextSecondary"]
      752 SETTABLEKS                       R25 R24 K244 ["DotsBackground"]
      754 GETTABLEKS                       R25 R6 K250 ["TextContrast"]
      756 SETTABLEKS                       R25 R24 K245 ["DotsBackgroundHover"]
      758 SETTABLE                         R24 R22 R23
      759 LOADK                            R25 K251 ["GenerationCard"]
      760 NAMECALL                         R23 R8 K40 ["add"]
      762 CALL                             R23 2 0
      763 GETTABLEKS                       R23 R8 K251 ["GenerationCard"]
      765 DUPTABLE                         R24 K262 [{["TitleFont"], ["PrimaryActionFont"], ["BackgroundColor"], ["BackgroundColorHoverDarkerMultiplier"] = 0.15, ["TextColor"], ["TextSize"] = 18, ["CornerRadius"], ["InnerPadding"] = 12, ["MaxWidth"] = 500, ["StrokeColor"], ["StrokeThickness"] = 1}]
      766 GETIMPORT                        R25 K265 [Enum.Font.SourceSansBold]
      768 SETTABLEKS                       R25 R24 K252 ["TitleFont"]
      770 GETIMPORT                        R25 K267 [Enum.Font.SourceSans]
      772 SETTABLEKS                       R25 R24 K253 ["PrimaryActionFont"]
      774 GETTABLEKS                       R25 R6 K268 ["AlertBackgroundDefault"]
      776 SETTABLEKS                       R25 R24 K92 ["BackgroundColor"]
      778 GETTABLEKS                       R25 R6 K269 ["TextPrimary"]
      780 SETTABLEKS                       R25 R24 K256 ["TextColor"]
      782 GETIMPORT                        R25 K60 [UDim.new]
      784 LOADN                            R26 0
      785 LOADN                            R27 8
      786 CALL                             R25 2 1
      787 SETTABLEKS                       R25 R24 K234 ["CornerRadius"]
      789 GETTABLEKS                       R25 R6 K270 ["OtherDivider"]
      791 SETTABLEKS                       R25 R24 K235 ["StrokeColor"]
      793 SETTABLE                         R24 R22 R23
      794 LOADK                            R25 K271 ["ImportPage"]
      795 NAMECALL                         R23 R8 K40 ["add"]
      797 CALL                             R23 2 0
      798 GETTABLEKS                       R23 R8 K271 ["ImportPage"]
      800 DUPTABLE                         R24 K281 [{["ArrowImage"] = "rbxasset://textures/AvatarCompatibilityPreviewer/img_triangle.png", ["ArrowColor"], ["Avatar"], ["BackButton"], ["HeaderHeight"] = 35, ["GridPadding"], ["SearchBarHeight"]}]
      801 GETTABLEKS                       R25 R6 K269 ["TextPrimary"]
      803 SETTABLEKS                       R25 R24 K274 ["ArrowColor"]
      805 DUPTABLE                         R25 K288 [{["IconSize"] = 75, ["InnerPadding"] = 2, ["NameFontSize"] = 16, ["NameLines"] = 2, ["Padding"] = 4, ["TitleColor"], ["PreviewAmbient"]}]
      806 GETTABLEKS                       R26 R6 K289 ["TextLink"]
      808 SETTABLEKS                       R26 R25 K286 ["TitleColor"]
      810 GETIMPORT                        R26 K291 [Color3.new]
      812 LOADK                            R27 K82 [0.4]
      813 LOADK                            R28 K82 [0.4]
      814 LOADK                            R29 K82 [0.4]
      815 CALL                             R26 3 1
      816 SETTABLEKS                       R26 R25 K287 ["PreviewAmbient"]
      818 SETTABLEKS                       R25 R24 K275 ["Avatar"]
      820 DUPTABLE                         R25 K292 [{["Size"], ["IconSize"] = 12}]
      821 GETIMPORT                        R26 K193 [UDim2.fromOffset]
      823 LOADN                            R27 24
      824 LOADN                            R28 24
      825 CALL                             R26 2 1
      826 SETTABLEKS                       R26 R25 K65 ["Size"]
      828 SETTABLEKS                       R25 R24 K276 ["BackButton"]
      830 GETIMPORT                        R25 K193 [UDim2.fromOffset]
      832 LOADN                            R26 5
      833 LOADN                            R27 15
      834 CALL                             R25 2 1
      835 SETTABLEKS                       R25 R24 K279 ["GridPadding"]
      837 GETIMPORT                        R25 K60 [UDim.new]
      839 LOADK                            R26 K293 [0.8]
      840 LOADN                            R27 0
      841 CALL                             R25 2 1
      842 SETTABLEKS                       R25 R24 K280 ["SearchBarHeight"]
      844 SETTABLE                         R24 R22 R23
      845 LOADK                            R25 K294 ["ItemDataPreviewModel"]
      846 NAMECALL                         R23 R8 K40 ["add"]
      848 CALL                             R23 2 0
      849 GETTABLEKS                       R23 R8 K294 ["ItemDataPreviewModel"]
      851 DUPTABLE                         R24 K296 [{"InstanceAmbient"}]
      852 GETIMPORT                        R25 K291 [Color3.new]
      854 LOADK                            R26 K82 [0.4]
      855 LOADK                            R27 K82 [0.4]
      856 LOADK                            R28 K82 [0.4]
      857 CALL                             R25 3 1
      858 SETTABLEKS                       R25 R24 K295 ["InstanceAmbient"]
      860 SETTABLE                         R24 R22 R23
      861 LOADK                            R25 K297 ["ModelPreview"]
      862 NAMECALL                         R23 R8 K40 ["add"]
      864 CALL                             R23 2 0
      865 GETTABLEKS                       R23 R8 K297 ["ModelPreview"]
      867 DUPTABLE                         R24 K307 [{["Ambient"], ["EnableSky"] = True, ["LightColor"], ["LightDirection"] = {0.4, -0.5, 0.6}, ["PanSpeedMultiplier"] = 0.25, ["Platform"]}]
      868 GETIMPORT                        R25 K309 [Color3.fromRGB]
      870 LOADN                            R26 170
      871 LOADN                            R27 185
      872 LOADN                            R28 200
      873 CALL                             R25 3 1
      874 SETTABLEKS                       R25 R24 K298 ["Ambient"]
      876 GETIMPORT                        R25 K309 [Color3.fromRGB]
      878 LOADN                            R26 221
      879 LOADN                            R27 242
      880 LOADN                            R28 242
      881 CALL                             R25 3 1
      882 SETTABLEKS                       R25 R24 K301 ["LightColor"]
      884 DUPTABLE                         R25 K312 [{["Height"] = 0.2, ["Size"] = 5, ["FrontIndicatorColor"]}]
      885 GETTABLEKS                       R26 R4 K200 ["Color"]
      887 GETTABLEKS                       R26 R26 K313 ["Extended"]
      889 GETTABLEKS                       R26 R26 K314 ["Blue"]
      891 GETTABLEKS                       R26 R26 K315 ["Blue_700"]
      893 GETTABLEKS                       R26 R26 K290 ["Color3"]
      895 SETTABLEKS                       R26 R25 K311 ["FrontIndicatorColor"]
      897 SETTABLEKS                       R25 R24 K306 ["Platform"]
      899 SETTABLE                         R24 R22 R23
      900 LOADK                            R25 K316 ["Notice"]
      901 NAMECALL                         R23 R8 K40 ["add"]
      903 CALL                             R23 2 0
      904 GETTABLEKS                       R23 R8 K316 ["Notice"]
      906 DUPTABLE                         R24 K317 [{["BackgroundColor"], ["CornerRadius"], ["TextColor"], ["TextSize"] = 20, ["Padding"]}]
      907 GETTABLEKS                       R25 R6 K152 ["SubBackground"]
      909 SETTABLEKS                       R25 R24 K92 ["BackgroundColor"]
      911 GETIMPORT                        R25 K60 [UDim.new]
      913 LOADN                            R26 0
      914 LOADN                            R27 6
      915 CALL                             R25 2 1
      916 SETTABLEKS                       R25 R24 K234 ["CornerRadius"]
      918 GETTABLEKS                       R25 R6 K269 ["TextPrimary"]
      920 SETTABLEKS                       R25 R24 K256 ["TextColor"]
      922 DUPTABLE                         R25 K322 [{["Left"] = 8, ["Right"] = 8, ["Top"] = 4, ["Bottom"] = 4}]
      923 SETTABLEKS                       R25 R24 K62 ["Padding"]
      925 SETTABLE                         R24 R22 R23
      926 LOADK                            R25 K323 ["PickTabMenu"]
      927 NAMECALL                         R23 R8 K40 ["add"]
      929 CALL                             R23 2 0
      930 GETTABLEKS                       R23 R8 K323 ["PickTabMenu"]
      932 DUPTABLE                         R24 K325 [{["CornerRadius"], ["ImageColor"], ["Padding"] = 6, ["Position"], ["Size"]}]
      933 GETIMPORT                        R25 K60 [UDim.new]
      935 LOADN                            R26 0
      936 LOADN                            R27 6
      937 CALL                             R25 2 1
      938 SETTABLEKS                       R25 R24 K234 ["CornerRadius"]
      940 GETTABLEKS                       R25 R6 K269 ["TextPrimary"]
      942 SETTABLEKS                       R25 R24 K44 ["ImageColor"]
      944 GETIMPORT                        R25 K68 [UDim2.new]
      946 LOADN                            R26 1
      947 LOADN                            R27 -32
      948 LOADN                            R28 0
      949 LOADN                            R29 0
      950 CALL                             R25 4 1
      951 SETTABLEKS                       R25 R24 K64 ["Position"]
      953 GETIMPORT                        R25 K193 [UDim2.fromOffset]
      955 LOADN                            R26 32
      956 LOADN                            R27 32
      957 CALL                             R25 2 1
      958 SETTABLEKS                       R25 R24 K65 ["Size"]
      960 SETTABLE                         R24 R22 R23
      961 LOADK                            R25 K326 ["ResetCameraButton"]
      962 NAMECALL                         R23 R8 K40 ["add"]
      964 CALL                             R23 2 0
      965 GETTABLEKS                       R23 R8 K326 ["ResetCameraButton"]
      967 DUPTABLE                         R24 K327 [{["Size"], ["Spacing"] = 5, ["Image"]}]
      968 GETIMPORT                        R25 K193 [UDim2.fromOffset]
      970 LOADN                            R26 45
      971 LOADN                            R27 45
      972 CALL                             R25 2 1
      973 SETTABLEKS                       R25 R24 K65 ["Size"]
      975 GETTABLEKS                       R25 R6 K328 ["ResetCameraImage"]
      977 SETTABLEKS                       R25 R24 K28 ["Image"]
      979 SETTABLE                         R24 R22 R23
      980 LOADK                            R25 K329 ["SelectScreen"]
      981 NAMECALL                         R23 R8 K40 ["add"]
      983 CALL                             R23 2 0
      984 GETTABLEKS                       R23 R8 K329 ["SelectScreen"]
      986 DUPTABLE                         R24 K330 [{["ButtonHeight"] = 24, ["Spacing"]}]
      987 GETIMPORT                        R25 K60 [UDim.new]
      989 LOADN                            R26 0
      990 LOADN                            R27 18
      991 CALL                             R25 2 1
      992 SETTABLEKS                       R25 R24 K103 ["Spacing"]
      994 SETTABLE                         R24 R22 R23
      995 LOADK                            R25 K331 ["SimpleSelectScreen"]
      996 NAMECALL                         R23 R8 K40 ["add"]
      998 CALL                             R23 2 0
      999 GETTABLEKS                       R23 R8 K331 ["SimpleSelectScreen"]
     1001 DUPTABLE                         R24 K338 [{["BackgroundColor"], ["ImageBackgroundColor"], ["IconColor"], ["LineColor"], ["FontFace"], ["TextSize"] = 18, ["ImageSize"], ["Spacing"], ["LineSize"], ["ButtonHeight"] = 32, ["Image"]}]
     1002 GETTABLEKS                       R25 R6 K339 ["IconBackgroundColor"]
     1004 SETTABLEKS                       R25 R24 K92 ["BackgroundColor"]
     1006 GETTABLEKS                       R25 R6 K152 ["SubBackground"]
     1008 SETTABLEKS                       R25 R24 K332 ["ImageBackgroundColor"]
     1010 GETIMPORT                        R25 K309 [Color3.fromRGB]
     1012 LOADN                            R26 248
     1013 LOADN                            R27 121
     1014 LOADN                            R28 43
     1015 CALL                             R25 3 1
     1016 SETTABLEKS                       R25 R24 K333 ["IconColor"]
     1018 GETTABLEKS                       R25 R3 K17 ["Style"]
     1020 GETTABLEKS                       R25 R25 K340 ["Colors"]
     1022 GETTABLEKS                       R25 R25 K341 ["Gray_Mid"]
     1024 SETTABLEKS                       R25 R24 K334 ["LineColor"]
     1026 GETIMPORT                        R25 K342 [Font.new]
     1028 GETIMPORT                        R26 K344 [Font.fromEnum]
     1030 GETIMPORT                        R27 K267 [Enum.Font.SourceSans]
     1032 CALL                             R26 1 1
     1033 GETTABLEKS                       R26 R26 K345 ["Family"]
     1035 GETIMPORT                        R27 K348 [Enum.FontWeight.SemiBold]
     1037 CALL                             R25 2 1
     1038 SETTABLEKS                       R25 R24 K335 ["FontFace"]
     1040 GETIMPORT                        R25 K193 [UDim2.fromOffset]
     1042 LOADN                            R26 50
     1043 LOADN                            R27 50
     1044 CALL                             R25 2 1
     1045 SETTABLEKS                       R25 R24 K46 ["ImageSize"]
     1047 GETIMPORT                        R25 K60 [UDim.new]
     1049 LOADN                            R26 0
     1050 LOADN                            R27 5
     1051 CALL                             R25 2 1
     1052 SETTABLEKS                       R25 R24 K103 ["Spacing"]
     1054 GETIMPORT                        R25 K193 [UDim2.fromOffset]
     1056 LOADN                            R26 15
     1057 LOADN                            R27 1
     1058 CALL                             R25 2 1
     1059 SETTABLEKS                       R25 R24 K336 ["LineSize"]
     1061 GETTABLEKS                       R25 R6 K349 ["EmptyState"]
     1063 SETTABLEKS                       R25 R24 K28 ["Image"]
     1065 SETTABLE                         R24 R22 R23
     1066 LOADK                            R25 K350 ["SkinPreview"]
     1067 NAMECALL                         R23 R8 K40 ["add"]
     1069 CALL                             R23 2 0
     1070 GETTABLEKS                       R23 R8 K350 ["SkinPreview"]
     1072 DUPTABLE                         R24 K356 [{["HoveredBorderColor"], ["HoveredBorderThickness"] = 1, ["SelectedBorderColor"], ["SelectedBorderThickness"] = 2, ["DisabledColorToBlend"]}]
     1073 GETTABLEKS                       R25 R6 K357 ["SecondaryStatesHoverOutlineBorder"]
     1075 SETTABLEKS                       R25 R24 K351 ["HoveredBorderColor"]
     1077 GETTABLEKS                       R25 R6 K358 ["PrimaryMain"]
     1079 SETTABLEKS                       R25 R24 K353 ["SelectedBorderColor"]
     1081 GETIMPORT                        R25 K309 [Color3.fromRGB]
     1083 LOADN                            R26 76
     1084 LOADN                            R27 76
     1085 LOADN                            R28 76
     1086 CALL                             R25 3 1
     1087 SETTABLEKS                       R25 R24 K355 ["DisabledColorToBlend"]
     1089 SETTABLE                         R24 R22 R23
     1090 LOADK                            R25 K359 ["SortClothingTable"]
     1091 NAMECALL                         R23 R8 K40 ["add"]
     1093 CALL                             R23 2 0
     1094 GETTABLEKS                       R23 R8 K359 ["SortClothingTable"]
     1096 DUPTABLE                         R24 K364 [{["CellPadding"], ["RowHeight"] = 28, ["TableHeight"] = 200}]
     1097 DUPTABLE                         R25 K365 [{["Left"] = 4, ["Right"] = 4, ["Top"] = 2, ["Bottom"] = 2}]
     1098 SETTABLEKS                       R25 R24 K360 ["CellPadding"]
     1100 SETTABLE                         R24 R22 R23
     1101 LOADK                            R25 K366 ["StageSelector"]
     1102 NAMECALL                         R23 R8 K40 ["add"]
     1104 CALL                             R23 2 0
     1105 GETTABLEKS                       R23 R8 K366 ["StageSelector"]
     1107 DUPTABLE                         R24 K371 [{["BackgroundColor"], ["BorderColor"], ["ButtonSelectedBackgroundColor"], ["ButtonHeight"] = 32, ["IconColor"], ["IconColorDisabled"], ["IconSize"] = 18, ["MenuIndicatorSize"] = 20, ["Width"] = 64}]
     1108 GETTABLEKS                       R25 R6 K372 ["MainBackground"]
     1110 SETTABLEKS                       R25 R24 K92 ["BackgroundColor"]
     1112 GETTABLEKS                       R25 R6 K373 ["BackgroundPaper"]
     1114 SETTABLEKS                       R25 R24 K367 ["BorderColor"]
     1116 GETTABLEKS                       R25 R6 K374 ["ButtonHover"]
     1118 SETTABLEKS                       R25 R24 K368 ["ButtonSelectedBackgroundColor"]
     1120 GETTABLEKS                       R25 R6 K375 ["MainText"]
     1122 SETTABLEKS                       R25 R24 K333 ["IconColor"]
     1124 GETTABLEKS                       R25 R6 K376 ["MainTextDisabled"]
     1126 SETTABLEKS                       R25 R24 K369 ["IconColorDisabled"]
     1128 SETTABLE                         R24 R22 R23
     1129 LOADK                            R25 K377 ["Stars"]
     1130 NAMECALL                         R23 R8 K40 ["add"]
     1132 CALL                             R23 2 0
     1133 GETTABLEKS                       R23 R8 K377 ["Stars"]
     1135 DUPTABLE                         R24 K384 [{["StarColor"], ["StarSize"], ["StarFilled"], ["StarUnfilled"], ["StarSpacing"] = 4, ["RatingSpacing"] = 10}]
     1136 GETTABLEKS                       R25 R6 K375 ["MainText"]
     1138 SETTABLEKS                       R25 R24 K378 ["StarColor"]
     1140 GETIMPORT                        R25 K193 [UDim2.fromOffset]
     1142 LOADN                            R26 16
     1143 LOADN                            R27 16
     1144 CALL                             R25 2 1
     1145 SETTABLEKS                       R25 R24 K379 ["StarSize"]
     1147 GETTABLEKS                       R25 R6 K385 ["Star"]
     1149 SETTABLEKS                       R25 R24 K380 ["StarFilled"]
     1151 GETTABLEKS                       R25 R6 K381 ["StarUnfilled"]
     1153 SETTABLEKS                       R25 R24 K381 ["StarUnfilled"]
     1155 SETTABLE                         R24 R22 R23
     1156 LOADK                            R25 K386 ["SubmitDialog"]
     1157 NAMECALL                         R23 R8 K40 ["add"]
     1159 CALL                             R23 2 0
     1160 GETTABLEKS                       R23 R8 K386 ["SubmitDialog"]
     1162 DUPTABLE                         R24 K387 [{["Width"] = 500}]
     1163 SETTABLE                         R24 R22 R23
     1164 LOADK                            R25 K388 ["Survey"]
     1165 NAMECALL                         R23 R8 K40 ["add"]
     1167 CALL                             R23 2 0
     1168 GETTABLEKS                       R23 R8 K388 ["Survey"]
     1170 DUPTABLE                         R24 K392 [{["HeadIndent"] = 22, ["Spacing"] = 10, ["MessageHeight"] = 96}]
     1171 SETTABLE                         R24 R22 R23
     1172 LOADK                            R25 K393 ["SurveyDialog"]
     1173 NAMECALL                         R23 R8 K40 ["add"]
     1175 CALL                             R23 2 0
     1176 GETTABLEKS                       R23 R8 K393 ["SurveyDialog"]
     1178 DUPTABLE                         R24 K396 [{["Width"] = 440, ["FinishDialogSize"]}]
     1179 GETIMPORT                        R25 K129 [Vector2.new]
     1181 LOADN                            R26 250
     1182 LOADN                            R27 30
     1183 CALL                             R25 2 1
     1184 SETTABLEKS                       R25 R24 K395 ["FinishDialogSize"]
     1186 SETTABLE                         R24 R22 R23
     1187 LOADK                            R25 K397 ["TabBar"]
     1188 NAMECALL                         R23 R8 K40 ["add"]
     1190 CALL                             R23 2 0
     1191 GETTABLEKS                       R23 R8 K397 ["TabBar"]
     1193 DUPTABLE                         R24 K398 [{"BackgroundColor", "BackgroundColorHover"}]
     1194 GETTABLEKS                       R25 R6 K152 ["SubBackground"]
     1196 SETTABLEKS                       R25 R24 K92 ["BackgroundColor"]
     1198 GETTABLEKS                       R25 R6 K96 ["ActionHover"]
     1200 SETTABLEKS                       R25 R24 K93 ["BackgroundColorHover"]
     1202 SETTABLE                         R24 R22 R23
     1203 LOADK                            R25 K399 ["TestingScreen"]
     1204 NAMECALL                         R23 R8 K40 ["add"]
     1206 CALL                             R23 2 0
     1207 GETTABLEKS                       R23 R8 K399 ["TestingScreen"]
     1209 DUPTABLE                         R24 K330 [{["ButtonHeight"] = 24, ["Spacing"]}]
     1210 GETIMPORT                        R25 K60 [UDim.new]
     1212 LOADN                            R26 0
     1213 LOADN                            R27 18
     1214 CALL                             R25 2 1
     1215 SETTABLEKS                       R25 R24 K103 ["Spacing"]
     1217 SETTABLE                         R24 R22 R23
     1218 LOADK                            R25 K400 ["ResizeNotice"]
     1219 NAMECALL                         R23 R8 K40 ["add"]
     1221 CALL                             R23 2 0
     1222 GETTABLEKS                       R23 R8 K400 ["ResizeNotice"]
     1224 DUPTABLE                         R24 K401 [{"BackgroundColor", "Position", "AnchorPoint", "Size"}]
     1225 GETTABLEKS                       R25 R6 K152 ["SubBackground"]
     1227 SETTABLEKS                       R25 R24 K92 ["BackgroundColor"]
     1229 GETIMPORT                        R25 K193 [UDim2.fromOffset]
     1231 LOADN                            R26 10
     1232 LOADN                            R27 60
     1233 CALL                             R25 2 1
     1234 SETTABLEKS                       R25 R24 K64 ["Position"]
     1236 GETIMPORT                        R25 K129 [Vector2.new]
     1238 LOADN                            R26 0
     1239 LOADN                            R27 0
     1240 CALL                             R25 2 1
     1241 SETTABLEKS                       R25 R24 K117 ["AnchorPoint"]
     1243 GETIMPORT                        R25 K68 [UDim2.new]
     1245 LOADN                            R26 1
     1246 LOADN                            R27 -95
     1247 LOADN                            R28 0
     1248 LOADN                            R29 0
     1249 CALL                             R25 4 1
     1250 SETTABLEKS                       R25 R24 K65 ["Size"]
     1252 SETTABLE                         R24 R22 R23
     1253 LOADK                            R25 K402 ["UGCValidationErrorDialog"]
     1254 NAMECALL                         R23 R8 K40 ["add"]
     1256 CALL                             R23 2 0
     1257 GETTABLEKS                       R23 R8 K402 ["UGCValidationErrorDialog"]
     1259 DUPTABLE                         R24 K412 [{["DetailsSpacing"] = 12, ["IconTextSpacing"] = 4, ["TitleDetailsSpacing"] = 26, ["AlertMinContentSize"], ["TextSize"] = 18, ["WarningColor"], ["WarningFont"], ["WarningImage"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/warning.png"}]
     1260 GETIMPORT                        R25 K129 [Vector2.new]
     1262 LOADN                            R26 500
     1263 LOADN                            R27 300
     1264 CALL                             R25 2 1
     1265 SETTABLEKS                       R25 R24 K407 ["AlertMinContentSize"]
     1267 GETTABLEKS                       R25 R6 K413 ["WarningText"]
     1269 SETTABLEKS                       R25 R24 K408 ["WarningColor"]
     1271 GETIMPORT                        R25 K415 [Enum.Font.SourceSansSemibold]
     1273 SETTABLEKS                       R25 R24 K409 ["WarningFont"]
     1275 SETTABLE                         R24 R22 R23
     1276 LOADK                            R25 K416 ["UGCValidationNotice"]
     1277 NAMECALL                         R23 R8 K40 ["add"]
     1279 CALL                             R23 2 0
     1280 GETTABLEKS                       R23 R8 K416 ["UGCValidationNotice"]
     1282 DUPTABLE                         R24 K418 [{["Position"], ["Size"], ["ValidationIconSize"], ["WarningColor"], ["WarningImage"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/warning.png"}]
     1283 GETIMPORT                        R25 K193 [UDim2.fromOffset]
     1285 LOADN                            R26 10
     1286 LOADN                            R27 10
     1287 CALL                             R25 2 1
     1288 SETTABLEKS                       R25 R24 K64 ["Position"]
     1290 GETIMPORT                        R25 K68 [UDim2.new]
     1292 LOADN                            R26 1
     1293 LOADN                            R27 -95
     1294 LOADN                            R28 0
     1295 LOADN                            R29 48
     1296 CALL                             R25 4 1
     1297 SETTABLEKS                       R25 R24 K65 ["Size"]
     1299 GETIMPORT                        R25 K193 [UDim2.fromOffset]
     1301 LOADN                            R26 24
     1302 LOADN                            R27 24
     1303 CALL                             R25 2 1
     1304 SETTABLEKS                       R25 R24 K417 ["ValidationIconSize"]
     1306 GETTABLEKS                       R25 R6 K413 ["WarningText"]
     1308 SETTABLEKS                       R25 R24 K408 ["WarningColor"]
     1310 SETTABLE                         R24 R22 R23
     1311 LOADK                            R25 K419 ["UGCValidationStatusIcon"]
     1312 NAMECALL                         R23 R8 K40 ["add"]
     1314 CALL                             R23 2 0
     1315 DUPTABLE                         R23 K420 [{"Color", "Position", "Size"}]
     1316 GETIMPORT                        R24 K291 [Color3.new]
     1318 LOADN                            R25 1
     1319 LOADN                            R26 1
     1320 LOADN                            R27 1
     1321 CALL                             R24 3 1
     1322 SETTABLEKS                       R24 R23 K200 ["Color"]
     1324 GETIMPORT                        R24 K193 [UDim2.fromOffset]
     1326 LOADN                            R25 4
     1327 LOADN                            R26 14
     1328 CALL                             R24 2 1
     1329 SETTABLEKS                       R24 R23 K64 ["Position"]
     1331 GETIMPORT                        R24 K193 [UDim2.fromOffset]
     1333 LOADN                            R25 24
     1334 LOADN                            R26 24
     1335 CALL                             R24 2 1
     1336 SETTABLEKS                       R24 R23 K65 ["Size"]
     1338 GETTABLEKS                       R24 R8 K419 ["UGCValidationStatusIcon"]
     1340 NEWTABLE                         R25 4 0
     1342 GETTABLEKS                       R26 R1 K97 ["Dictionary"]
     1344 GETTABLEKS                       R26 R26 K98 ["join"]
     1346 MOVE                             R27 R23
     1347 DUPTABLE                         R28 K421 [{["Color"], ["Image"] = "rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/Dark/Large/warning.png"}]
     1348 GETTABLEKS                       R29 R6 K413 ["WarningText"]
     1350 SETTABLEKS                       R29 R28 K200 ["Color"]
     1352 CALL                             R26 2 1
     1353 SETTABLEKS                       R26 R25 K422 ["&Failure"]
     1355 GETTABLEKS                       R26 R1 K97 ["Dictionary"]
     1357 GETTABLEKS                       R26 R26 K98 ["join"]
     1359 MOVE                             R27 R23
     1360 DUPTABLE                         R28 K158 [{"Image"}]
     1361 GETTABLEKS                       R29 R6 K423 ["UGCValidationSuccessImage"]
     1363 SETTABLEKS                       R29 R28 K28 ["Image"]
     1365 CALL                             R26 2 1
     1366 SETTABLEKS                       R26 R25 K424 ["&Success"]
     1368 DUPTABLE                         R26 K426 [{["Color"], ["Position"], ["Size"], ["Image"] = "rbxasset://textures/StudioToolbox/AssetConfig/recent.png"}]
     1369 GETTABLEKS                       R27 R6 K427 ["DimmedText"]
     1371 SETTABLEKS                       R27 R26 K200 ["Color"]
     1373 GETIMPORT                        R27 K193 [UDim2.fromOffset]
     1375 LOADN                            R28 4
     1376 LOADN                            R29 14
     1377 CALL                             R27 2 1
     1378 SETTABLEKS                       R27 R26 K64 ["Position"]
     1380 GETIMPORT                        R27 K193 [UDim2.fromOffset]
     1382 LOADN                            R28 20
     1383 LOADN                            R29 20
     1384 CALL                             R27 2 1
     1385 SETTABLEKS                       R27 R26 K65 ["Size"]
     1387 SETTABLEKS                       R26 R25 K428 ["&InProgress"]
     1389 SETTABLE                         R25 R22 R24
     1390 LOADK                            R26 K429 ["DisambiguationMenu"]
     1391 NAMECALL                         R24 R8 K40 ["add"]
     1393 CALL                             R24 2 0
     1394 GETTABLEKS                       R24 R8 K429 ["DisambiguationMenu"]
     1396 DUPTABLE                         R25 K431 [{"MinContentSize"}]
     1397 GETIMPORT                        R26 K129 [Vector2.new]
     1399 LOADN                            R27 500
     1400 LOADN                            R28 300
     1401 CALL                             R26 2 1
     1402 SETTABLEKS                       R26 R25 K430 ["MinContentSize"]
     1404 SETTABLE                         R25 R22 R24
     1405 LOADK                            R26 K432 ["AvatarSizeRuler"]
     1406 NAMECALL                         R24 R8 K40 ["add"]
     1408 CALL                             R24 2 0
     1409 GETTABLEKS                       R24 R8 K432 ["AvatarSizeRuler"]
     1411 DUPTABLE                         R25 K441 [{["GridSize"] = 0.1, ["DimTransparency"] = 0.75, ["MainTransparency"] = 0.5, ["Padding"] = 30, ["TextSize"] = 60, ["PixelsPerStud"] = 200, ["MajorStep"] = 10, ["RulerColor"]}]
     1412 GETIMPORT                        R26 K291 [Color3.new]
     1414 LOADN                            R27 1
     1415 LOADN                            R28 1
     1416 LOADN                            R29 1
     1417 CALL                             R26 3 1
     1418 SETTABLEKS                       R26 R25 K440 ["RulerColor"]
     1420 SETTABLE                         R25 R22 R24
     1421 LOADK                            R26 K442 ["AvatarSizingBoundingBox"]
     1422 NAMECALL                         R24 R8 K40 ["add"]
     1424 CALL                             R24 2 0
     1425 GETTABLEKS                       R24 R8 K442 ["AvatarSizingBoundingBox"]
     1427 DUPTABLE                         R25 K448 [{["NeutralColor"], ["ValidColor"], ["InvalidColor"], ["ValidTransparency"] = 0.8, ["NeutralTransparency"] = 0.5}]
     1428 GETIMPORT                        R26 K291 [Color3.new]
     1430 LOADK                            R27 K79 [0.5]
     1431 LOADK                            R28 K79 [0.5]
     1432 LOADK                            R29 K79 [0.5]
     1433 CALL                             R26 3 1
     1434 SETTABLEKS                       R26 R25 K443 ["NeutralColor"]
     1436 GETIMPORT                        R26 K291 [Color3.new]
     1438 LOADK                            R27 K79 [0.5]
     1439 LOADN                            R28 1
     1440 LOADK                            R29 K79 [0.5]
     1441 CALL                             R26 3 1
     1442 SETTABLEKS                       R26 R25 K444 ["ValidColor"]
     1444 GETIMPORT                        R26 K291 [Color3.new]
     1446 LOADN                            R27 1
     1447 LOADK                            R28 K79 [0.5]
     1448 LOADK                            R29 K79 [0.5]
     1449 CALL                             R26 3 1
     1450 SETTABLEKS                       R26 R25 K445 ["InvalidColor"]
     1452 SETTABLE                         R25 R22 R24
     1453 GETTABLEKS                       R24 R8 K23 ["Alert"]
     1455 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1457 GETTABLEKS                       R25 R25 K98 ["join"]
     1459 MOVE                             R26 R10
     1460 NEWTABLE                         R27 8 0
     1462 GETTABLEKS                       R28 R1 K97 ["Dictionary"]
     1464 GETTABLEKS                       R28 R28 K98 ["join"]
     1466 GETTABLEKS                       R29 R10 K449 ["&Warning"]
     1468 DUPTABLE                         R30 K452 [{"HorizontalPadding", "TopPadding"}]
     1469 GETIMPORT                        R31 K60 [UDim.new]
     1471 LOADN                            R32 0
     1472 LOADN                            R33 0
     1473 CALL                             R31 2 1
     1474 SETTABLEKS                       R31 R30 K450 ["HorizontalPadding"]
     1476 GETIMPORT                        R31 K60 [UDim.new]
     1478 LOADN                            R32 0
     1479 LOADN                            R33 0
     1480 CALL                             R31 2 1
     1481 SETTABLEKS                       R31 R30 K451 ["TopPadding"]
     1483 CALL                             R28 2 1
     1484 SETTABLEKS                       R28 R27 K449 ["&Warning"]
     1486 GETTABLEKS                       R28 R1 K97 ["Dictionary"]
     1488 GETTABLEKS                       R28 R28 K98 ["join"]
     1490 GETTABLEKS                       R29 R10 K453 ["&Error"]
     1492 DUPTABLE                         R30 K452 [{"HorizontalPadding", "TopPadding"}]
     1493 GETIMPORT                        R31 K60 [UDim.new]
     1495 LOADN                            R32 0
     1496 LOADN                            R33 0
     1497 CALL                             R31 2 1
     1498 SETTABLEKS                       R31 R30 K450 ["HorizontalPadding"]
     1500 GETIMPORT                        R31 K60 [UDim.new]
     1502 LOADN                            R32 0
     1503 LOADN                            R33 0
     1504 CALL                             R31 2 1
     1505 SETTABLEKS                       R31 R30 K451 ["TopPadding"]
     1507 CALL                             R28 2 1
     1508 SETTABLEKS                       R28 R27 K453 ["&Error"]
     1510 GETTABLEKS                       R28 R1 K97 ["Dictionary"]
     1512 GETTABLEKS                       R28 R28 K98 ["join"]
     1514 GETTABLEKS                       R29 R10 K424 ["&Success"]
     1516 DUPTABLE                         R30 K452 [{"HorizontalPadding", "TopPadding"}]
     1517 GETIMPORT                        R31 K60 [UDim.new]
     1519 LOADN                            R32 0
     1520 LOADN                            R33 0
     1521 CALL                             R31 2 1
     1522 SETTABLEKS                       R31 R30 K450 ["HorizontalPadding"]
     1524 GETIMPORT                        R31 K60 [UDim.new]
     1526 LOADN                            R32 0
     1527 LOADN                            R33 0
     1528 CALL                             R31 2 1
     1529 SETTABLEKS                       R31 R30 K451 ["TopPadding"]
     1531 CALL                             R28 2 1
     1532 SETTABLEKS                       R28 R27 K424 ["&Success"]
     1534 GETTABLEKS                       R28 R1 K97 ["Dictionary"]
     1536 GETTABLEKS                       R28 R28 K98 ["join"]
     1538 GETTABLEKS                       R29 R10 K454 ["&Info"]
     1540 DUPTABLE                         R30 K452 [{"HorizontalPadding", "TopPadding"}]
     1541 GETIMPORT                        R31 K60 [UDim.new]
     1543 LOADN                            R32 0
     1544 LOADN                            R33 0
     1545 CALL                             R31 2 1
     1546 SETTABLEKS                       R31 R30 K450 ["HorizontalPadding"]
     1548 GETIMPORT                        R31 K60 [UDim.new]
     1550 LOADN                            R32 0
     1551 LOADN                            R33 0
     1552 CALL                             R31 2 1
     1553 SETTABLEKS                       R31 R30 K451 ["TopPadding"]
     1555 CALL                             R28 2 1
     1556 SETTABLEKS                       R28 R27 K454 ["&Info"]
     1558 GETTABLEKS                       R28 R1 K97 ["Dictionary"]
     1560 GETTABLEKS                       R28 R28 K98 ["join"]
     1562 GETTABLEKS                       R29 R10 K449 ["&Warning"]
     1564 DUPTABLE                         R30 K456 [{["HorizontalPadding"], ["TopPadding"], ["MaxWidth"] = 900}]
     1565 GETIMPORT                        R31 K60 [UDim.new]
     1567 LOADN                            R32 0
     1568 LOADN                            R33 0
     1569 CALL                             R31 2 1
     1570 SETTABLEKS                       R31 R30 K450 ["HorizontalPadding"]
     1572 GETIMPORT                        R31 K60 [UDim.new]
     1574 LOADN                            R32 0
     1575 LOADN                            R33 0
     1576 CALL                             R31 2 1
     1577 SETTABLEKS                       R31 R30 K451 ["TopPadding"]
     1579 CALL                             R28 2 1
     1580 SETTABLEKS                       R28 R27 K457 ["&WarningLong"]
     1582 CALL                             R25 2 1
     1583 SETTABLE                         R25 R22 R24
     1584 GETTABLEKS                       R24 R8 K25 ["Button"]
     1586 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1588 GETTABLEKS                       R25 R25 K98 ["join"]
     1590 MOVE                             R26 R11
     1591 NEWTABLE                         R27 1 0
     1593 GETTABLEKS                       R28 R1 K97 ["Dictionary"]
     1595 GETTABLEKS                       R28 R28 K98 ["join"]
     1597 GETTABLEKS                       R29 R11 K458 ["&Round"]
     1599 NEWTABLE                         R30 2 0
     1601 GETTABLEKS                       R31 R1 K97 ["Dictionary"]
     1603 GETTABLEKS                       R31 R31 K98 ["join"]
     1605 GETTABLEKS                       R32 R11 K459 ["BackgroundStyle"]
     1607 DUPTABLE                         R33 K460 [{"BorderColor"}]
     1608 GETTABLEKS                       R34 R6 K461 ["SubText"]
     1610 SETTABLEKS                       R34 R33 K367 ["BorderColor"]
     1612 CALL                             R31 2 1
     1613 SETTABLEKS                       R31 R30 K459 ["BackgroundStyle"]
     1615 GETTABLEKS                       R31 R7 K462 ["Hover"]
     1617 GETTABLEKS                       R32 R1 K97 ["Dictionary"]
     1619 GETTABLEKS                       R32 R32 K98 ["join"]
     1621 GETTABLEKS                       R34 R7 K462 ["Hover"]
     1623 GETTABLE                         R33 R11 R34
     1624 DUPTABLE                         R34 K463 [{"BackgroundStyle"}]
     1625 GETTABLEKS                       R35 R1 K97 ["Dictionary"]
     1627 GETTABLEKS                       R35 R35 K98 ["join"]
     1629 GETTABLEKS                       R37 R7 K462 ["Hover"]
     1631 GETTABLE                         R36 R11 R37
     1632 GETTABLEKS                       R36 R36 K459 ["BackgroundStyle"]
     1634 DUPTABLE                         R37 K460 [{"BorderColor"}]
     1635 GETTABLEKS                       R38 R6 K461 ["SubText"]
     1637 SETTABLEKS                       R38 R37 K367 ["BorderColor"]
     1639 CALL                             R35 2 1
     1640 SETTABLEKS                       R35 R34 K459 ["BackgroundStyle"]
     1642 CALL                             R32 2 1
     1643 SETTABLE                         R32 R30 R31
     1644 CALL                             R28 2 1
     1645 SETTABLEKS                       R28 R27 K464 ["&RoundHighlighted"]
     1647 CALL                             R25 2 1
     1648 SETTABLE                         R25 R22 R24
     1649 JUMPIFNOT                        R21 ; [+30]
     1650 GETTABLEKS                       R24 R8 K26 ["DropdownMenu"]
     1652 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1654 GETTABLEKS                       R25 R25 K98 ["join"]
     1656 MOVE                             R26 R12
     1657 DUPTABLE                         R27 K467 [{["MaxHeight"] = Infinity}]
     1658 CALL                             R25 2 1
     1659 SETTABLE                         R25 R22 R24
     1660 GETTABLEKS                       R24 R8 K31 ["SelectInput"]
     1662 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1664 GETTABLEKS                       R25 R25 K98 ["join"]
     1666 MOVE                             R26 R17
     1667 DUPTABLE                         R27 K468 [{"DropdownMenu"}]
     1668 GETTABLEKS                       R28 R1 K97 ["Dictionary"]
     1670 GETTABLEKS                       R28 R28 K98 ["join"]
     1672 GETTABLEKS                       R29 R17 K26 ["DropdownMenu"]
     1674 DUPTABLE                         R30 K467 [{["MaxHeight"] = Infinity}]
     1675 CALL                             R28 2 1
     1676 SETTABLEKS                       R28 R27 K26 ["DropdownMenu"]
     1678 CALL                             R25 2 1
     1679 SETTABLE                         R25 R22 R24
     1680 GETTABLEKS                       R24 R8 K27 ["IconButton"]
     1682 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1684 GETTABLEKS                       R25 R25 K98 ["join"]
     1686 MOVE                             R26 R13
     1687 NEWTABLE                         R27 1 0
     1689 DUPTABLE                         R28 K469 [{"BackgroundColor", "TextColor", "Hover"}]
     1690 GETTABLEKS                       R29 R6 K470 ["IconButtonSecondaryMain"]
     1692 SETTABLEKS                       R29 R28 K92 ["BackgroundColor"]
     1694 GETTABLEKS                       R29 R6 K269 ["TextPrimary"]
     1696 SETTABLEKS                       R29 R28 K256 ["TextColor"]
     1698 DUPTABLE                         R29 K471 [{"Background"}]
     1699 GETTABLEKS                       R30 R6 K472 ["IconButtonSecondaryHover"]
     1701 SETTABLEKS                       R30 R29 K157 ["Background"]
     1703 SETTABLEKS                       R29 R28 K462 ["Hover"]
     1705 SETTABLEKS                       R28 R27 K473 ["&Secondary"]
     1707 CALL                             R25 2 1
     1708 SETTABLE                         R25 R22 R24
     1709 GETTABLEKS                       R24 R8 K28 ["Image"]
     1711 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1713 GETTABLEKS                       R25 R25 K98 ["join"]
     1715 MOVE                             R26 R14
     1716 NEWTABLE                         R27 16 0
     1718 DUPTABLE                         R28 K474 [{"Image", "Size"}]
     1719 GETTABLEKS                       R29 R6 K475 ["Collapse"]
     1721 SETTABLEKS                       R29 R28 K28 ["Image"]
     1723 GETIMPORT                        R29 K193 [UDim2.fromOffset]
     1725 LOADN                            R30 16
     1726 LOADN                            R31 16
     1727 CALL                             R29 2 1
     1728 SETTABLEKS                       R29 R28 K65 ["Size"]
     1730 SETTABLEKS                       R28 R27 K476 ["&Collapse"]
     1732 DUPTABLE                         R28 K158 [{"Image"}]
     1733 GETTABLEKS                       R29 R6 K477 ["Hide"]
     1735 SETTABLEKS                       R29 R28 K28 ["Image"]
     1737 SETTABLEKS                       R28 R27 K478 ["&EquippedItemHideIcon"]
     1739 DUPTABLE                         R28 K158 [{"Image"}]
     1740 GETTABLEKS                       R29 R6 K479 ["HideHover"]
     1742 SETTABLEKS                       R29 R28 K28 ["Image"]
     1744 SETTABLEKS                       R28 R27 K480 ["&EquippedItemHideHoverIcon"]
     1746 DUPTABLE                         R28 K158 [{"Image"}]
     1747 GETTABLEKS                       R29 R6 K481 ["HoverMenu"]
     1749 SETTABLEKS                       R29 R28 K28 ["Image"]
     1751 SETTABLEKS                       R28 R27 K482 ["&EquippedItemHoverMenuBackground"]
     1753 DUPTABLE                         R28 K158 [{"Image"}]
     1754 GETTABLEKS                       R29 R6 K483 ["Unhide"]
     1756 SETTABLEKS                       R29 R28 K28 ["Image"]
     1758 SETTABLEKS                       R28 R27 K484 ["&EquippedItemUnhideIcon"]
     1760 DUPTABLE                         R28 K158 [{"Image"}]
     1761 GETTABLEKS                       R29 R6 K485 ["UnhideHover"]
     1763 SETTABLEKS                       R29 R28 K28 ["Image"]
     1765 SETTABLEKS                       R28 R27 K486 ["&EquippedItemUnhideHoverIcon"]
     1767 DUPTABLE                         R28 K158 [{"Image"}]
     1768 GETTABLEKS                       R29 R6 K487 ["HoverMenuDisabled"]
     1770 SETTABLEKS                       R29 R28 K28 ["Image"]
     1772 SETTABLEKS                       R28 R27 K488 ["&EquippedItemDisabledBackground"]
     1774 NEWTABLE                         R28 4 0
     1776 GETTABLEKS                       R29 R6 K489 ["Dots"]
     1778 SETTABLEKS                       R29 R28 K28 ["Image"]
     1780 GETTABLEKS                       R29 R6 K25 ["Button"]
     1782 SETTABLEKS                       R29 R28 K490 ["ImageColor3"]
     1784 GETTABLEKS                       R29 R7 K462 ["Hover"]
     1786 DUPTABLE                         R30 K491 [{"ImageColor3"}]
     1787 GETTABLEKS                       R31 R6 K492 ["ImageButtonHover"]
     1789 SETTABLEKS                       R31 R30 K490 ["ImageColor3"]
     1791 SETTABLE                         R30 R28 R29
     1792 SETTABLEKS                       R28 R27 K493 ["&EquippedItemDotsIcon"]
     1794 DUPTABLE                         R28 K474 [{"Image", "Size"}]
     1795 GETTABLEKS                       R29 R6 K494 ["DotsVertical"]
     1797 SETTABLEKS                       R29 R28 K28 ["Image"]
     1799 GETIMPORT                        R29 K193 [UDim2.fromOffset]
     1801 LOADN                            R30 20
     1802 LOADN                            R31 20
     1803 CALL                             R29 2 1
     1804 SETTABLEKS                       R29 R28 K65 ["Size"]
     1806 SETTABLEKS                       R28 R27 K495 ["&PickTabMenu"]
     1808 DUPTABLE                         R28 K474 [{"Image", "Size"}]
     1809 GETTABLEKS                       R29 R6 K496 ["Unfold"]
     1811 SETTABLEKS                       R29 R28 K28 ["Image"]
     1813 GETIMPORT                        R29 K193 [UDim2.fromOffset]
     1815 LOADN                            R30 32
     1816 LOADN                            R31 32
     1817 CALL                             R29 2 1
     1818 SETTABLEKS                       R29 R28 K65 ["Size"]
     1820 SETTABLEKS                       R28 R27 K497 ["&Unfold"]
     1822 CALL                             R25 2 1
     1823 SETTABLE                         R25 R22 R24
     1824 GETTABLEKS                       R24 R8 K32 ["Separator"]
     1826 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1828 GETTABLEKS                       R25 R25 K98 ["join"]
     1830 MOVE                             R26 R18
     1831 NEWTABLE                         R27 1 0
     1833 DUPTABLE                         R28 K499 [{["StretchMargin"] = 5}]
     1834 SETTABLEKS                       R28 R27 K500 ["&SelectScreenSeparator"]
     1836 CALL                             R25 2 1
     1837 SETTABLE                         R25 R22 R24
     1838 GETTABLEKS                       R24 R8 K29 ["Pane"]
     1840 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1842 GETTABLEKS                       R25 R25 K98 ["join"]
     1844 MOVE                             R26 R15
     1845 NEWTABLE                         R27 4 0
     1847 NEWTABLE                         R28 4 0
     1849 GETTABLEKS                       R29 R6 K25 ["Button"]
     1851 SETTABLEKS                       R29 R28 K157 ["Background"]
     1853 GETIMPORT                        R29 K60 [UDim.new]
     1855 LOADN                            R30 0
     1856 LOADN                            R31 4
     1857 CALL                             R29 2 1
     1858 SETTABLEKS                       R29 R28 K234 ["CornerRadius"]
     1860 GETTABLEKS                       R29 R7 K462 ["Hover"]
     1862 DUPTABLE                         R30 K471 [{"Background"}]
     1863 GETTABLEKS                       R31 R6 K374 ["ButtonHover"]
     1865 SETTABLEKS                       R31 R30 K157 ["Background"]
     1867 SETTABLE                         R30 R28 R29
     1868 GETTABLEKS                       R29 R7 K501 ["Disabled"]
     1870 DUPTABLE                         R30 K471 [{"Background"}]
     1871 GETTABLEKS                       R31 R6 K502 ["ButtonPressed"]
     1873 SETTABLEKS                       R31 R30 K157 ["Background"]
     1875 SETTABLE                         R30 R28 R29
     1876 SETTABLEKS                       R28 R27 K503 ["&EquippedItemPreview"]
     1878 DUPTABLE                         R28 K504 [{"CornerRadius"}]
     1879 GETIMPORT                        R29 K60 [UDim.new]
     1881 LOADN                            R30 0
     1882 LOADN                            R31 4
     1883 CALL                             R29 2 1
     1884 SETTABLEKS                       R29 R28 K234 ["CornerRadius"]
     1886 SETTABLEKS                       R28 R27 K505 ["&EquippedItemPreviewInner"]
     1888 DUPTABLE                         R28 K471 [{"Background"}]
     1889 GETTABLEKS                       R29 R6 K506 ["ForegroundMuted"]
     1891 SETTABLEKS                       R29 R28 K157 ["Background"]
     1893 SETTABLEKS                       R28 R27 K507 ["&EquippedItemHoverMenu"]
     1895 DUPTABLE                         R28 K504 [{"CornerRadius"}]
     1896 GETIMPORT                        R29 K60 [UDim.new]
     1898 LOADN                            R30 0
     1899 LOADN                            R31 4
     1900 CALL                             R29 2 1
     1901 SETTABLEKS                       R29 R28 K234 ["CornerRadius"]
     1903 SETTABLEKS                       R28 R27 K508 ["&SkinPreview"]
     1905 CALL                             R25 2 1
     1906 SETTABLE                         R25 R22 R24
     1907 GETTABLEKS                       R24 R8 K33 ["SimpleTab"]
     1909 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1911 GETTABLEKS                       R25 R25 K98 ["join"]
     1913 MOVE                             R26 R19
     1914 NEWTABLE                         R27 2 0
     1916 NEWTABLE                         R28 8 0
     1918 GETTABLEKS                       R29 R6 K95 ["SubBackground2"]
     1920 SETTABLEKS                       R29 R28 K92 ["BackgroundColor"]
     1922 LOADN                            R29 1
     1923 SETTABLEKS                       R29 R28 K100 ["BackgroundTransparency"]
     1925 LOADN                            R29 0
     1926 SETTABLEKS                       R29 R28 K509 ["BorderSize"]
     1928 DUPTABLE                         R29 K510 [{["Left"] = 12, ["Top"] = 2, ["Bottom"] = 0, ["Right"] = 12}]
     1929 SETTABLEKS                       R29 R28 K62 ["Padding"]
     1931 LOADN                            R29 0
     1932 SETTABLEKS                       R29 R28 K511 ["TopLineHeight"]
     1934 GETTABLEKS                       R29 R7 K512 ["Selected"]
     1936 DUPTABLE                         R30 K513 [{"BackgroundColor", "Font"}]
     1937 GETTABLEKS                       R31 R6 K95 ["SubBackground2"]
     1939 SETTABLEKS                       R31 R30 K92 ["BackgroundColor"]
     1941 GETIMPORT                        R31 K265 [Enum.Font.SourceSansBold]
     1943 SETTABLEKS                       R31 R30 K263 ["Font"]
     1945 SETTABLE                         R30 R28 R29
     1946 SETTABLEKS                       R28 R27 K514 ["&AssetPaletteTab"]
     1948 DUPTABLE                         R28 K516 [{["BorderSize"] = 0, ["TopLineHeight"] = 3}]
     1949 SETTABLEKS                       R28 R27 K517 ["&CategoryTab"]
     1951 CALL                             R25 2 1
     1952 SETTABLE                         R25 R22 R24
     1953 GETTABLEKS                       R24 R8 K34 ["Tooltip"]
     1955 GETTABLEKS                       R25 R1 K97 ["Dictionary"]
     1957 GETTABLEKS                       R25 R25 K98 ["join"]
     1959 MOVE                             R26 R20
     1960 NEWTABLE                         R27 1 0
     1962 DUPTABLE                         R28 K519 [{["ShowDelay"] = 0}]
     1963 SETTABLEKS                       R28 R27 K520 ["&NoDelay"]
     1965 CALL                             R25 2 1
     1966 SETTABLE                         R25 R22 R24
     1967 LOADK                            R26 K521 ["StageInfoBar"]
     1968 NAMECALL                         R24 R8 K40 ["add"]
     1970 CALL                             R24 2 0
     1971 GETTABLEKS                       R24 R8 K521 ["StageInfoBar"]
     1973 DUPTABLE                         R25 K527 [{"CircleBackground", "CircleStrokeSelected", "CircleStrokeUnselected", "DividerSelected", "DividerUnselected"}]
     1974 GETTABLEKS                       R26 R6 K152 ["SubBackground"]
     1976 SETTABLEKS                       R26 R25 K522 ["CircleBackground"]
     1978 GETTABLEKS                       R26 R6 K269 ["TextPrimary"]
     1980 SETTABLEKS                       R26 R25 K523 ["CircleStrokeSelected"]
     1982 GETTABLEKS                       R26 R6 K187 ["Border"]
     1984 SETTABLEKS                       R26 R25 K524 ["CircleStrokeUnselected"]
     1986 GETTABLEKS                       R26 R6 K269 ["TextPrimary"]
     1988 SETTABLEKS                       R26 R25 K525 ["DividerSelected"]
     1990 GETTABLEKS                       R26 R6 K187 ["Border"]
     1992 SETTABLEKS                       R26 R25 K526 ["DividerUnselected"]
     1994 SETTABLE                         R25 R22 R24
     1995 RETURN                           R22 1
