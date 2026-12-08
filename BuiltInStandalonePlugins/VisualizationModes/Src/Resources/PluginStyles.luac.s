MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["VisualizationModes"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 GETTABLEKS                       R2 R2 K8 ["getEngineFeatureNewCameraControls_BetaUpdate"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K11 ["Styling"]
       25 GETTABLEKS                       R3 R3 K12 ["createStyleRule"]
       27 GETTABLEKS                       R4 R2 K11 ["Styling"]
       29 GETTABLEKS                       R4 R4 K13 ["createStyleSheet"]
       31 NEWTABLE                         R5 0 18
       33 MOVE                             R6 R3
       34 LOADK                            R7 K14 [".VisualizationModes-Bottom-Divider"]
       35 DUPTABLE                         R8 K20 [{["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1}]
       36 GETIMPORT                        R9 K23 [UDim2.new]
       38 LOADN                            R10 1
       39 LOADN                            R11 0
       40 LOADN                            R12 0
       41 LOADN                            R13 5
       42 CALL                             R9 4 1
       43 SETTABLEKS                       R9 R8 K15 ["Size"]
       45 GETIMPORT                        R9 K25 [UDim2.fromScale]
       47 LOADK                            R10 K26 [0.5]
       48 LOADN                            R11 1
       49 CALL                             R9 2 1
       50 SETTABLEKS                       R9 R8 K16 ["Position"]
       52 GETIMPORT                        R9 K28 [Vector2.new]
       54 LOADK                            R10 K26 [0.5]
       55 LOADN                            R11 1
       56 CALL                             R9 2 1
       57 SETTABLEKS                       R9 R8 K17 ["AnchorPoint"]
       59 NEWTABLE                         R9 0 1
       61 MOVE                             R10 R3
       62 LOADK                            R11 K29 ["> #DividerRender"]
       63 DUPTABLE                         R12 K34 [{["Size"], ["Position"], ["BackgroundColor3"] = "$VisualizationModesDivider", ["BorderSizePixel"] = 0}]
       64 GETIMPORT                        R13 K23 [UDim2.new]
       66 LOADN                            R14 1
       67 LOADN                            R15 0
       68 LOADN                            R16 0
       69 LOADN                            R17 1
       70 CALL                             R13 4 1
       71 SETTABLEKS                       R13 R12 K15 ["Size"]
       73 GETIMPORT                        R13 K36 [UDim2.fromOffset]
       75 LOADN                            R14 0
       76 LOADN                            R15 2
       77 CALL                             R13 2 1
       78 SETTABLEKS                       R13 R12 K16 ["Position"]
       80 CALL                             R10 2 -1
       81 SETLIST                          R9 R10 -1 [1]
       83 CALL                             R6 3 1
       84 MOVE                             R7 R3
       85 LOADK                            R8 K37 [".VisualizationModes-TextLabel-Container"]
       86 DUPTABLE                         R9 K39 [{["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["Size"], ["AutomaticSize"]}]
       87 GETIMPORT                        R10 K25 [UDim2.fromScale]
       89 LOADN                            R11 0
       90 LOADN                            R12 1
       91 CALL                             R10 2 1
       92 SETTABLEKS                       R10 R9 K15 ["Size"]
       94 GETIMPORT                        R10 K42 [Enum.AutomaticSize.X]
       96 SETTABLEKS                       R10 R9 K38 ["AutomaticSize"]
       98 CALL                             R7 2 1
       99 MOVE                             R8 R3
      100 LOADK                            R9 K43 [".VisualizationModes-Highlight"]
      101 DUPTABLE                         R10 K45 [{["BackgroundTransparency"] = 0, ["BorderSizePixel"] = 0, ["BackgroundColor3"] = "$VisualizationModesHighlightColor", ["AnchorPoint"], ["Position"]}]
      102 GETIMPORT                        R11 K28 [Vector2.new]
      104 LOADN                            R12 0
      105 LOADK                            R13 K26 [0.5]
      106 CALL                             R11 2 1
      107 SETTABLEKS                       R11 R10 K17 ["AnchorPoint"]
      109 GETIMPORT                        R11 K25 [UDim2.fromScale]
      111 LOADN                            R12 0
      112 LOADK                            R13 K26 [0.5]
      113 CALL                             R11 2 1
      114 SETTABLEKS                       R11 R10 K16 ["Position"]
      116 CALL                             R8 2 1
      117 MOVE                             R9 R3
      118 LOADK                            R10 K46 [".VisualizationModes-Highlight-TextLabel"]
      119 DUPTABLE                         R11 K49 [{["TextColor3"] = "$VisualizationModesHighlightTextColor", ["AnchorPoint"], ["Position"]}]
      120 GETIMPORT                        R12 K28 [Vector2.new]
      122 LOADN                            R13 0
      123 LOADK                            R14 K26 [0.5]
      124 CALL                             R12 2 1
      125 SETTABLEKS                       R12 R11 K17 ["AnchorPoint"]
      127 GETIMPORT                        R12 K25 [UDim2.fromScale]
      129 LOADN                            R13 0
      130 LOADK                            R14 K26 [0.5]
      131 CALL                             R12 2 1
      132 SETTABLEKS                       R12 R11 K16 ["Position"]
      134 CALL                             R9 2 1
      135 MOVE                             R10 R3
      136 LOADK                            R11 K50 [".VisualizationModes-TextLabel"]
      137 DUPTABLE                         R12 K54 [{["TextColor3"] = "$TextPrimary", ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"], ["Size"], ["AutomaticSize"]}]
      138 GETIMPORT                        R13 K56 [Enum.TextXAlignment.Left]
      140 SETTABLEKS                       R13 R12 K52 ["TextXAlignment"]
      142 GETIMPORT                        R13 K58 [Enum.TextYAlignment.Center]
      144 SETTABLEKS                       R13 R12 K53 ["TextYAlignment"]
      146 GETIMPORT                        R13 K25 [UDim2.fromScale]
      148 LOADN                            R14 0
      149 LOADN                            R15 1
      150 CALL                             R13 2 1
      151 SETTABLEKS                       R13 R12 K15 ["Size"]
      153 GETIMPORT                        R13 K42 [Enum.AutomaticSize.X]
      155 SETTABLEKS                       R13 R12 K38 ["AutomaticSize"]
      157 NEWTABLE                         R13 0 1
      159 MOVE                             R14 R3
      160 LOADK                            R15 K59 [".VisualizationModes-Disabled"]
      161 DUPTABLE                         R16 K61 [{["TextColor3"] = "$TextDisabled"}]
      162 CALL                             R14 2 -1
      163 SETLIST                          R13 R14 -1 [1]
      165 CALL                             R10 3 1
      166 MOVE                             R11 R3
      167 LOADK                            R12 K62 [".VisualizationModes-Badge"]
      168 DUPTABLE                         R13 K64 [{["BorderSizePixel"] = 0, ["BackgroundColor3"] = "$VisualizationModesBadgeBackground"}]
      169 NEWTABLE                         R14 0 3
      171 MOVE                             R15 R3
      172 LOADK                            R16 K65 ["::UICorner"]
      173 DUPTABLE                         R17 K67 [{"CornerRadius"}]
      174 GETIMPORT                        R18 K69 [UDim.new]
      176 LOADK                            R19 K26 [0.5]
      177 LOADN                            R20 0
      178 CALL                             R18 2 1
      179 SETTABLEKS                       R18 R17 K66 ["CornerRadius"]
      181 CALL                             R15 2 1
      182 MOVE                             R16 R3
      183 LOADK                            R17 K70 ["::UIPadding"]
      184 DUPTABLE                         R18 K75 [{"PaddingLeft", "PaddingTop", "PaddingBottom", "PaddingRight"}]
      185 GETIMPORT                        R19 K69 [UDim.new]
      187 LOADN                            R20 0
      188 LOADN                            R21 6
      189 CALL                             R19 2 1
      190 SETTABLEKS                       R19 R18 K71 ["PaddingLeft"]
      192 GETIMPORT                        R19 K69 [UDim.new]
      194 LOADN                            R20 0
      195 LOADN                            R21 1
      196 CALL                             R19 2 1
      197 SETTABLEKS                       R19 R18 K72 ["PaddingTop"]
      199 GETIMPORT                        R19 K69 [UDim.new]
      201 LOADN                            R20 0
      202 LOADN                            R21 1
      203 CALL                             R19 2 1
      204 SETTABLEKS                       R19 R18 K73 ["PaddingBottom"]
      206 GETIMPORT                        R19 K69 [UDim.new]
      208 LOADN                            R20 0
      209 LOADN                            R21 6
      210 CALL                             R19 2 1
      211 SETTABLEKS                       R19 R18 K74 ["PaddingRight"]
      213 CALL                             R16 2 1
      214 MOVE                             R17 R3
      215 LOADK                            R18 K76 [">> .Component-TextLabel"]
      216 DUPTABLE                         R19 K80 [{["TextSize"] = 12, ["TextColor3"] = "$VisualizationModesBadgeText", ["TextYAlignment"]}]
      217 GETIMPORT                        R20 K58 [Enum.TextYAlignment.Center]
      219 SETTABLEKS                       R20 R19 K53 ["TextYAlignment"]
      221 CALL                             R17 2 -1
      222 SETLIST                          R14 R15 -1 [1]
      224 CALL                             R11 3 1
      225 MOVE                             R12 R3
      226 LOADK                            R13 K81 [".VisualizationModes-MainPane"]
      227 NEWTABLE                         R14 0 0
      229 NEWTABLE                         R15 0 1
      231 MOVE                             R16 R3
      232 LOADK                            R17 K82 ["::UIStroke"]
      233 NEWTABLE                         R18 0 0
      235 CALL                             R16 2 -1
      236 SETLIST                          R15 R16 -1 [1]
      238 CALL                             R12 3 1
      239 MOVE                             R13 R3
      240 LOADK                            R14 K83 [".VisualizationModes-ExpandIcon"]
      241 DUPTABLE                         R15 K85 [{["BackgroundTransparency"] = 1, ["ImageColor3"] = "$TextPrimary"}]
      242 NEWTABLE                         R16 0 3
      244 MOVE                             R17 R3
      245 LOADK                            R18 K86 ["ArrowImage"]
      246 DUPTABLE                         R19 K87 [{"Size", "AnchorPoint", "Position"}]
      247 GETIMPORT                        R20 K36 [UDim2.fromOffset]
      249 LOADN                            R21 16
      250 LOADN                            R22 16
      251 CALL                             R20 2 1
      252 SETTABLEKS                       R20 R19 K15 ["Size"]
      254 GETIMPORT                        R20 K28 [Vector2.new]
      256 LOADK                            R21 K26 [0.5]
      257 LOADK                            R22 K26 [0.5]
      258 CALL                             R20 2 1
      259 SETTABLEKS                       R20 R19 K17 ["AnchorPoint"]
      261 GETIMPORT                        R20 K25 [UDim2.fromScale]
      263 LOADK                            R21 K26 [0.5]
      264 LOADK                            R22 K26 [0.5]
      265 CALL                             R20 2 1
      266 SETTABLEKS                       R20 R19 K16 ["Position"]
      268 CALL                             R17 2 1
      269 MOVE                             R18 R3
      270 LOADK                            R19 K88 [":press"]
      271 DUPTABLE                         R20 K90 [{["ImageColor3"] = "$TextSecondary"}]
      272 CALL                             R18 2 1
      273 MOVE                             R19 R3
      274 LOADK                            R20 K91 [":hover"]
      275 DUPTABLE                         R21 K90 [{["ImageColor3"] = "$TextSecondary"}]
      276 CALL                             R19 2 -1
      277 SETLIST                          R16 R17 -1 [1]
      279 CALL                             R13 3 1
      280 MOVE                             R14 R3
      281 LOADK                            R15 K92 [".VisualizationModes-ExpandIcon-Expanded"]
      282 DUPTABLE                         R16 K95 [{["Image"] = "rbxasset://studio_svg_textures/Shared/Navigation/Dark/Standard/ArrowDown.png"}]
      283 CALL                             R14 2 1
      284 MOVE                             R15 R3
      285 LOADK                            R16 K96 [".VisualizationModes-ExpandIcon-Collapsed"]
      286 DUPTABLE                         R17 K98 [{["Image"] = "rbxasset://studio_svg_textures/Shared/Navigation/Dark/Standard/ArrowRight.png"}]
      287 CALL                             R15 2 1
      288 MOVE                             R16 R3
      289 LOADK                            R17 K99 [".VisualizationModes-Entry"]
      290 DUPTABLE                         R18 K102 [{["BackgroundTransparency"] = 1, ["Size"], ["AutoButtonColor"] = False}]
      291 GETIMPORT                        R19 K23 [UDim2.new]
      293 LOADN                            R20 1
      294 LOADN                            R21 0
      295 LOADN                            R22 0
      296 LOADN                            R23 32
      297 CALL                             R19 4 1
      298 SETTABLEKS                       R19 R18 K15 ["Size"]
      300 NEWTABLE                         R19 0 3
      302 MOVE                             R20 R3
      303 LOADK                            R21 K103 ["> #VisualizationModesEntryBacking"]
      304 DUPTABLE                         R22 K104 [{["BorderSizePixel"] = 0, ["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
      305 GETIMPORT                        R23 K23 [UDim2.new]
      307 LOADN                            R24 1
      308 LOADN                            R25 0
      309 LOADN                            R26 0
      310 LOADN                            R27 28
      311 CALL                             R23 4 1
      312 SETTABLEKS                       R23 R22 K15 ["Size"]
      314 GETIMPORT                        R23 K28 [Vector2.new]
      316 LOADK                            R24 K26 [0.5]
      317 LOADK                            R25 K26 [0.5]
      318 CALL                             R23 2 1
      319 SETTABLEKS                       R23 R22 K17 ["AnchorPoint"]
      321 GETIMPORT                        R23 K25 [UDim2.fromScale]
      323 LOADK                            R24 K26 [0.5]
      324 LOADK                            R25 K26 [0.5]
      325 CALL                             R23 2 1
      326 SETTABLEKS                       R23 R22 K16 ["Position"]
      328 NEWTABLE                         R23 0 1
      330 MOVE                             R24 R3
      331 LOADK                            R25 K65 ["::UICorner"]
      332 DUPTABLE                         R26 K67 [{"CornerRadius"}]
      333 GETIMPORT                        R27 K69 [UDim.new]
      335 LOADN                            R28 0
      336 LOADN                            R29 4
      337 CALL                             R27 2 1
      338 SETTABLEKS                       R27 R26 K66 ["CornerRadius"]
      340 CALL                             R24 2 -1
      341 SETLIST                          R23 R24 -1 [1]
      343 CALL                             R20 3 1
      344 MOVE                             R21 R3
      345 LOADK                            R22 K105 [".VisualizationModes-Active:press > .VisualizationModesEntryBacking-Enabled"]
      346 DUPTABLE                         R23 K107 [{["BackgroundTransparency"] = 0, ["BackgroundColor3"] = "$ActionActivated"}]
      347 CALL                             R21 2 1
      348 MOVE                             R22 R3
      349 LOADK                            R23 K108 [".VisualizationModes-Active:hover > .VisualizationModesEntryBacking-Enabled"]
      350 DUPTABLE                         R24 K110 [{["BackgroundTransparency"] = 0, ["BackgroundColor3"] = "$VisualizationModesDimActionHover"}]
      351 CALL                             R22 2 -1
      352 SETLIST                          R19 R20 -1 [1]
      354 CALL                             R16 3 1
      355 MOVE                             R17 R3
      356 LOADK                            R18 K111 [".ScrollingAutomaticSize"]
      357 DUPTABLE                         R19 K114 [{"AutomaticCanvasSize", "CanvasSize"}]
      358 GETIMPORT                        R20 K116 [Enum.AutomaticSize.Y]
      360 SETTABLEKS                       R20 R19 K112 ["AutomaticCanvasSize"]
      362 GETIMPORT                        R20 K23 [UDim2.new]
      364 LOADN                            R21 1
      365 LOADN                            R22 0
      366 LOADN                            R23 0
      367 LOADN                            R24 20
      368 CALL                             R20 4 1
      369 SETTABLEKS                       R20 R19 K113 ["CanvasSize"]
      371 CALL                             R17 2 1
      372 MOVE                             R18 R3
      373 LOADK                            R19 K117 [".VisualizationModes-EntryButton"]
      374 DUPTABLE                         R20 K118 [{["BorderSizePixel"] = 0, ["Size"], ["BackgroundTransparency"] = 1, ["AutoButtonColor"] = False}]
      375 GETIMPORT                        R21 K23 [UDim2.new]
      377 LOADN                            R22 1
      378 LOADN                            R23 -20
      379 LOADN                            R24 1
      380 LOADN                            R25 0
      381 CALL                             R21 4 1
      382 SETTABLEKS                       R21 R20 K15 ["Size"]
      384 CALL                             R18 2 1
      385 MOVE                             R19 R3
      386 LOADK                            R20 K119 [".VisualizationModes-Group"]
      387 DUPTABLE                         R21 K120 [{["BorderSizePixel"] = 0, ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["AutoButtonColor"] = False}]
      388 GETIMPORT                        R22 K25 [UDim2.fromScale]
      390 LOADN                            R23 1
      391 LOADN                            R24 0
      392 CALL                             R22 2 1
      393 SETTABLEKS                       R22 R21 K15 ["Size"]
      395 GETIMPORT                        R22 K116 [Enum.AutomaticSize.Y]
      397 SETTABLEKS                       R22 R21 K38 ["AutomaticSize"]
      399 CALL                             R19 2 1
      400 MOVE                             R20 R3
      401 LOADK                            R21 K121 [".VisualizationModes-MainScrollingFrame"]
      402 DUPTABLE                         R22 K124 [{["ScrollBarThickness"] = 8}]
      403 NEWTABLE                         R23 0 1
      405 MOVE                             R24 R3
      406 LOADK                            R25 K125 ["> #Content"]
      407 DUPTABLE                         R26 K126 [{"Size"}]
      408 GETIMPORT                        R27 K23 [UDim2.new]
      410 LOADN                            R28 1
      411 LOADN                            R29 -9
      412 LOADN                            R30 0
      413 LOADN                            R31 0
      414 CALL                             R27 4 1
      415 SETTABLEKS                       R27 R26 K15 ["Size"]
      417 CALL                             R24 2 -1
      418 SETLIST                          R23 R24 -1 [1]
      420 CALL                             R20 3 1
      421 MOVE                             R21 R3
      422 LOADK                            R22 K127 [".VisualizationModes-Popup"]
      423 NEWTABLE                         R23 0 0
      425 NEWTABLE                         R24 0 1
      427 MOVE                             R25 R3
      428 LOADK                            R26 K70 ["::UIPadding"]
      429 DUPTABLE                         R27 K128 [{"PaddingLeft", "PaddingBottom", "PaddingTop", "PaddingRight"}]
      430 GETIMPORT                        R28 K69 [UDim.new]
      432 LOADN                            R29 0
      433 LOADN                            R30 5
      434 CALL                             R28 2 1
      435 SETTABLEKS                       R28 R27 K71 ["PaddingLeft"]
      437 GETIMPORT                        R28 K69 [UDim.new]
      439 LOADN                            R29 0
      440 LOADN                            R30 5
      441 CALL                             R28 2 1
      442 SETTABLEKS                       R28 R27 K73 ["PaddingBottom"]
      444 GETIMPORT                        R28 K69 [UDim.new]
      446 LOADN                            R29 0
      447 LOADN                            R30 5
      448 CALL                             R28 2 1
      449 SETTABLEKS                       R28 R27 K72 ["PaddingTop"]
      451 GETIMPORT                        R28 K69 [UDim.new]
      453 LOADN                            R29 0
      454 LOADN                            R30 2
      455 CALL                             R28 2 1
      456 SETTABLEKS                       R28 R27 K74 ["PaddingRight"]
      458 CALL                             R25 2 -1
      459 SETLIST                          R24 R25 -1 [1]
      461 CALL                             R21 3 1
      462 SETLIST                          R5 R6 16 [1]
      464 MOVE                             R6 R3
      465 LOADK                            R7 K129 [".VisualizationModesStrokePane"]
      466 DUPTABLE                         R8 K130 [{["BackgroundTransparency"] = 1, ["Size"], ["AnchorPoint"], ["Position"]}]
      467 GETIMPORT                        R9 K23 [UDim2.new]
      469 LOADN                            R10 1
      470 LOADN                            R11 -2
      471 LOADN                            R12 1
      472 LOADN                            R13 -2
      473 CALL                             R9 4 1
      474 SETTABLEKS                       R9 R8 K15 ["Size"]
      476 GETIMPORT                        R9 K28 [Vector2.new]
      478 LOADK                            R10 K26 [0.5]
      479 LOADK                            R11 K26 [0.5]
      480 CALL                             R9 2 1
      481 SETTABLEKS                       R9 R8 K17 ["AnchorPoint"]
      483 GETIMPORT                        R9 K25 [UDim2.fromScale]
      485 LOADK                            R10 K26 [0.5]
      486 LOADK                            R11 K26 [0.5]
      487 CALL                             R9 2 1
      488 SETTABLEKS                       R9 R8 K16 ["Position"]
      490 NEWTABLE                         R9 0 1
      492 MOVE                             R10 R3
      493 LOADK                            R11 K82 ["::UIStroke"]
      494 DUPTABLE                         R12 K133 [{["Color"] = "$Divider"}]
      495 CALL                             R10 2 -1
      496 SETLIST                          R9 R10 -1 [1]
      498 CALL                             R6 3 1
      499 MOVE                             R7 R3
      500 LOADK                            R8 K134 [".VisualizationModes-HiddenCountLabel"]
      501 DUPTABLE                         R9 K135 [{["TextXAlignment"], ["TextYAlignment"], ["TextColor3"] = "$TextSecondary", ["Size"], ["BackgroundTransparency"] = 1}]
      502 GETIMPORT                        R10 K136 [Enum.TextXAlignment.Center]
      504 SETTABLEKS                       R10 R9 K52 ["TextXAlignment"]
      506 GETIMPORT                        R10 K58 [Enum.TextYAlignment.Center]
      508 SETTABLEKS                       R10 R9 K53 ["TextYAlignment"]
      510 GETIMPORT                        R10 K23 [UDim2.new]
      512 LOADN                            R11 1
      513 LOADN                            R12 0
      514 LOADN                            R13 0
      515 LOADN                            R14 28
      516 CALL                             R10 4 1
      517 SETTABLEKS                       R10 R9 K15 ["Size"]
      519 CALL                             R7 2 -1
      520 SETLIST                          R5 R6 -1 [17]
      522 MOVE                             R6 R1
      523 CALL                             R6 0 1
      524 JUMPIF                           R6 ; [+30]
      525 MOVE                             R7 R5
      526 MOVE                             R8 R3
      527 LOADK                            R9 K137 [".Component-Checkbox .VisualizationModes-CameraSpeedLockUnlock"]
      528 NEWTABLE                         R10 0 0
      530 NEWTABLE                         R11 0 4
      532 MOVE                             R12 R3
      533 LOADK                            R13 K138 [">> ImageLabel"]
      534 DUPTABLE                         R14 K140 [{["Image"] = "$VisualizationModesCameraSpeedUnlocked"}]
      535 CALL                             R12 2 1
      536 MOVE                             R13 R3
      537 LOADK                            R14 K141 [".Checked >> ImageLabel"]
      538 DUPTABLE                         R15 K143 [{["Image"] = "$VisualizationModesCameraSpeedLocked"}]
      539 CALL                             R13 2 1
      540 MOVE                             R14 R3
      541 LOADK                            R15 K144 [":hover >> ImageLabel"]
      542 DUPTABLE                         R16 K90 [{["ImageColor3"] = "$TextSecondary"}]
      543 CALL                             R14 2 1
      544 MOVE                             R15 R3
      545 LOADK                            R16 K145 [":press >> ImageLabel"]
      546 DUPTABLE                         R17 K90 [{["ImageColor3"] = "$TextSecondary"}]
      547 CALL                             R15 2 -1
      548 SETLIST                          R11 R12 -1 [1]
      550 CALL                             R8 3 -1
      551 FASTCALL                         TABLE_INSERT ; [+2]
      552 GETIMPORT                        R6 K148 [table.insert]
      554 CALL                             R6 -1 0
      555 NEWTABLE                         R6 0 0
      557 MOVE                             R7 R4
      558 LOADK                            R8 K2 ["VisualizationModes"]
      559 MOVE                             R9 R5
      560 MOVE                             R10 R6
      561 CALL                             R7 3 -1
      562 RETURN                           R7 -1
