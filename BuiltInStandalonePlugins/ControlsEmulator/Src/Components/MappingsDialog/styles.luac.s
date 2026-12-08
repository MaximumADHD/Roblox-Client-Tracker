MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Framework"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K7 ["Styling"]
       20 GETTABLEKS                       R2 R2 K8 ["createStyleRule"]
       22 GETIMPORT                        R3 K4 [require]
       24 GETTABLEKS                       R4 R0 K9 ["Src"]
       26 GETTABLEKS                       R4 R4 K10 ["Resources"]
       28 GETTABLEKS                       R4 R4 K11 ["StyleConstants"]
       30 CALL                             R3 1 1
       31 GETTABLEKS                       R4 R3 K12 ["minimumMappingsDialogSize"]
       33 MOVE                             R5 R2
       34 LOADK                            R6 K13 [".Component-MappingsDialog"]
       35 DUPTABLE                         R7 K19 [{["Position"], ["AnchorPoint"], ["BorderSizePixel"] = 0, ["Size"]}]
       36 GETIMPORT                        R8 K22 [UDim2.fromScale]
       38 LOADK                            R9 K23 [0.5]
       39 LOADN                            R10 0
       40 CALL                             R8 2 1
       41 SETTABLEKS                       R8 R7 K14 ["Position"]
       43 GETIMPORT                        R8 K26 [Vector2.new]
       45 LOADK                            R9 K23 [0.5]
       46 LOADN                            R10 0
       47 CALL                             R8 2 1
       48 SETTABLEKS                       R8 R7 K15 ["AnchorPoint"]
       50 GETIMPORT                        R8 K27 [UDim2.new]
       52 LOADN                            R9 1
       53 LOADN                            R10 0
       54 LOADN                            R11 1
       55 GETTABLEKS                       R13 R3 K28 ["deviceHeaderHeight"]
       57 MINUS                            R12 R13
       58 CALL                             R8 4 1
       59 SETTABLEKS                       R8 R7 K18 ["Size"]
       61 NEWTABLE                         R8 0 5
       63 MOVE                             R9 R2
       64 LOADK                            R10 K29 ["> Frame"]
       65 NEWTABLE                         R11 0 0
       67 NEWTABLE                         R12 0 1
       69 MOVE                             R13 R2
       70 LOADK                            R14 K30 ["::UIListLayout"]
       71 DUPTABLE                         R15 K33 [{"FillDirection", "HorizontalAlignment"}]
       72 GETIMPORT                        R16 K36 [Enum.FillDirection.Horizontal]
       74 SETTABLEKS                       R16 R15 K31 ["FillDirection"]
       76 GETIMPORT                        R16 K38 [Enum.HorizontalAlignment.Center]
       78 SETTABLEKS                       R16 R15 K32 ["HorizontalAlignment"]
       80 CALL                             R13 2 -1
       81 SETLIST                          R12 R13 -1 [1]
       83 CALL                             R9 3 1
       84 MOVE                             R10 R2
       85 LOADK                            R11 K39 [">> #HorizontalScrollingFrame"]
       86 DUPTABLE                         R12 K45 [{["CanvasSize"], ["AutomaticCanvasSize"], ["ScrollingDirection"], ["ScrollBarThickness"] = 8}]
       87 GETIMPORT                        R13 K22 [UDim2.fromScale]
       89 LOADN                            R14 1
       90 LOADN                            R15 1
       91 CALL                             R13 2 1
       92 SETTABLEKS                       R13 R12 K40 ["CanvasSize"]
       94 GETIMPORT                        R13 K48 [Enum.AutomaticSize.XY]
       96 SETTABLEKS                       R13 R12 K41 ["AutomaticCanvasSize"]
       98 GETIMPORT                        R13 K50 [Enum.ScrollingDirection.X]
      100 SETTABLEKS                       R13 R12 K42 ["ScrollingDirection"]
      102 CALL                             R10 2 1
      103 MOVE                             R11 R2
      104 LOADK                            R12 K51 [">> #BlueprintAndListContainer"]
      105 NEWTABLE                         R13 0 0
      107 NEWTABLE                         R14 0 3
      109 MOVE                             R15 R2
      110 LOADK                            R16 K52 ["::UISizeConstraint"]
      111 DUPTABLE                         R17 K54 [{"MinSize"}]
      112 SETTABLEKS                       R4 R17 K53 ["MinSize"]
      114 CALL                             R15 2 1
      115 MOVE                             R16 R2
      116 LOADK                            R17 K55 [">> #BlueprintContainer"]
      117 DUPTABLE                         R18 K56 [{"Size", "AnchorPoint"}]
      118 GETIMPORT                        R19 K22 [UDim2.fromScale]
      120 LOADK                            R20 K23 [0.5]
      121 LOADN                            R21 1
      122 CALL                             R19 2 1
      123 SETTABLEKS                       R19 R18 K18 ["Size"]
      125 GETIMPORT                        R19 K26 [Vector2.new]
      127 LOADK                            R20 K23 [0.5]
      128 LOADK                            R21 K23 [0.5]
      129 CALL                             R19 2 1
      130 SETTABLEKS                       R19 R18 K15 ["AnchorPoint"]
      132 NEWTABLE                         R19 0 3
      134 MOVE                             R20 R2
      135 LOADK                            R21 K30 ["::UIListLayout"]
      136 DUPTABLE                         R22 K58 [{"SortOrder", "FillDirection", "HorizontalAlignment"}]
      137 GETIMPORT                        R23 K60 [Enum.SortOrder.LayoutOrder]
      139 SETTABLEKS                       R23 R22 K57 ["SortOrder"]
      141 GETIMPORT                        R23 K36 [Enum.FillDirection.Horizontal]
      143 SETTABLEKS                       R23 R22 K31 ["FillDirection"]
      145 GETIMPORT                        R23 K38 [Enum.HorizontalAlignment.Center]
      147 SETTABLEKS                       R23 R22 K32 ["HorizontalAlignment"]
      149 CALL                             R20 2 1
      150 MOVE                             R21 R2
      151 LOADK                            R22 K61 ["::UIPadding"]
      152 DUPTABLE                         R23 K64 [{["PaddingTop"] = "$BlueprintWithMappingsPadding"}]
      153 CALL                             R21 2 1
      154 MOVE                             R22 R2
      155 LOADK                            R23 K65 [">> #DeviceBlueprint"]
      156 NEWTABLE                         R24 0 0
      158 NEWTABLE                         R25 0 1
      160 MOVE                             R26 R2
      161 LOADK                            R27 K52 ["::UISizeConstraint"]
      162 DUPTABLE                         R28 K67 [{"MaxSize"}]
      163 GETIMPORT                        R29 K26 [Vector2.new]
      165 LOADN                            R30 400
      166 LOADN                            R31 10000
      167 CALL                             R29 2 1
      168 SETTABLEKS                       R29 R28 K66 ["MaxSize"]
      170 CALL                             R26 2 -1
      171 SETLIST                          R25 R26 -1 [1]
      173 CALL                             R22 3 -1
      174 SETLIST                          R19 R20 -1 [1]
      176 CALL                             R16 3 1
      177 MOVE                             R17 R2
      178 LOADK                            R18 K68 [">> #ListScrollingContainer"]
      179 DUPTABLE                         R19 K69 [{"ScrollingDirection", "Size", "Position"}]
      180 GETIMPORT                        R20 K71 [Enum.ScrollingDirection.Y]
      182 SETTABLEKS                       R20 R19 K42 ["ScrollingDirection"]
      184 GETIMPORT                        R20 K22 [UDim2.fromScale]
      186 LOADK                            R21 K23 [0.5]
      187 LOADN                            R22 1
      188 CALL                             R20 2 1
      189 SETTABLEKS                       R20 R19 K18 ["Size"]
      191 GETIMPORT                        R20 K22 [UDim2.fromScale]
      193 LOADK                            R21 K23 [0.5]
      194 LOADN                            R22 0
      195 CALL                             R20 2 1
      196 SETTABLEKS                       R20 R19 K14 ["Position"]
      198 CALL                             R17 2 -1
      199 SETLIST                          R14 R15 -1 [1]
      201 CALL                             R11 3 1
      202 MOVE                             R12 R2
      203 LOADK                            R13 K72 [">> .Component-ResetMappingsConfirmationDialog"]
      204 NEWTABLE                         R14 0 0
      206 NEWTABLE                         R15 0 1
      208 MOVE                             R16 R2
      209 LOADK                            R17 K73 [">> #DialogContents"]
      210 DUPTABLE                         R18 K79 [{["Size"], ["Position"], ["BackgroundColor3"] = "$FilledInputBackground", ["BorderSizePixel"] = 1, ["BorderColor3"] = "$TextPrimary"}]
      211 GETIMPORT                        R19 K81 [UDim2.fromOffset]
      213 LOADN                            R20 250
      214 LOADN                            R21 140
      215 CALL                             R19 2 1
      216 SETTABLEKS                       R19 R18 K18 ["Size"]
      218 GETIMPORT                        R19 K27 [UDim2.new]
      220 LOADK                            R20 K23 [0.5]
      221 LOADN                            R21 -125
      222 LOADN                            R22 0
      223 LOADN                            R23 100
      224 CALL                             R19 4 1
      225 SETTABLEKS                       R19 R18 K14 ["Position"]
      227 NEWTABLE                         R19 0 6
      229 MOVE                             R20 R2
      230 LOADK                            R21 K30 ["::UIListLayout"]
      231 DUPTABLE                         R22 K85 [{"SortOrder", "VerticalAlignment", "VerticalFlex", "Padding"}]
      232 GETIMPORT                        R23 K60 [Enum.SortOrder.LayoutOrder]
      234 SETTABLEKS                       R23 R22 K57 ["SortOrder"]
      236 GETIMPORT                        R23 K86 [Enum.VerticalAlignment.Center]
      238 SETTABLEKS                       R23 R22 K82 ["VerticalAlignment"]
      240 GETIMPORT                        R23 K89 [Enum.UIFlexAlignment.SpaceBetween]
      242 SETTABLEKS                       R23 R22 K83 ["VerticalFlex"]
      244 GETIMPORT                        R23 K91 [UDim.new]
      246 LOADN                            R24 0
      247 LOADN                            R25 4
      248 CALL                             R23 2 1
      249 SETTABLEKS                       R23 R22 K84 ["Padding"]
      251 CALL                             R20 2 1
      252 MOVE                             R21 R2
      253 LOADK                            R22 K92 ["::UICorner"]
      254 DUPTABLE                         R23 K94 [{"CornerRadius"}]
      255 GETIMPORT                        R24 K91 [UDim.new]
      257 LOADN                            R25 0
      258 LOADN                            R26 8
      259 CALL                             R24 2 1
      260 SETTABLEKS                       R24 R23 K93 ["CornerRadius"]
      262 CALL                             R21 2 1
      263 MOVE                             R22 R2
      264 LOADK                            R23 K95 ["::UIStroke"]
      265 DUPTABLE                         R24 K99 [{["Thickness"] = 1, ["Color"] = "$ControlInactiveColor"}]
      266 CALL                             R22 2 1
      267 MOVE                             R23 R2
      268 LOADK                            R24 K61 ["::UIPadding"]
      269 DUPTABLE                         R25 K103 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      270 GETIMPORT                        R26 K91 [UDim.new]
      272 LOADN                            R27 0
      273 LOADN                            R28 8
      274 CALL                             R26 2 1
      275 SETTABLEKS                       R26 R25 K100 ["PaddingLeft"]
      277 GETIMPORT                        R26 K91 [UDim.new]
      279 LOADN                            R27 0
      280 LOADN                            R28 12
      281 CALL                             R26 2 1
      282 SETTABLEKS                       R26 R25 K101 ["PaddingRight"]
      284 GETIMPORT                        R26 K91 [UDim.new]
      286 LOADN                            R27 0
      287 LOADN                            R28 8
      288 CALL                             R26 2 1
      289 SETTABLEKS                       R26 R25 K62 ["PaddingTop"]
      291 GETIMPORT                        R26 K91 [UDim.new]
      293 LOADN                            R27 0
      294 LOADN                            R28 12
      295 CALL                             R26 2 1
      296 SETTABLEKS                       R26 R25 K102 ["PaddingBottom"]
      298 CALL                             R23 2 1
      299 MOVE                             R24 R2
      300 LOADK                            R25 K104 [">> #IconAndTextContainer"]
      301 DUPTABLE                         R26 K106 [{["Size"], ["BackgroundTransparency"] = 1}]
      302 GETIMPORT                        R27 K27 [UDim2.new]
      304 LOADN                            R28 1
      305 LOADN                            R29 0
      306 LOADN                            R30 0
      307 LOADN                            R31 80
      308 CALL                             R27 4 1
      309 SETTABLEKS                       R27 R26 K18 ["Size"]
      311 NEWTABLE                         R27 0 3
      313 MOVE                             R28 R2
      314 LOADK                            R29 K30 ["::UIListLayout"]
      315 DUPTABLE                         R30 K108 [{"SortOrder", "HorizontalAlignment", "HorizontalFlex", "FillDirection", "VerticalAlignment", "Padding"}]
      316 GETIMPORT                        R31 K60 [Enum.SortOrder.LayoutOrder]
      318 SETTABLEKS                       R31 R30 K57 ["SortOrder"]
      320 GETIMPORT                        R31 K38 [Enum.HorizontalAlignment.Center]
      322 SETTABLEKS                       R31 R30 K32 ["HorizontalAlignment"]
      324 GETIMPORT                        R31 K89 [Enum.UIFlexAlignment.SpaceBetween]
      326 SETTABLEKS                       R31 R30 K107 ["HorizontalFlex"]
      328 GETIMPORT                        R31 K36 [Enum.FillDirection.Horizontal]
      330 SETTABLEKS                       R31 R30 K31 ["FillDirection"]
      332 GETIMPORT                        R31 K86 [Enum.VerticalAlignment.Center]
      334 SETTABLEKS                       R31 R30 K82 ["VerticalAlignment"]
      336 GETIMPORT                        R31 K91 [UDim.new]
      338 LOADN                            R32 0
      339 LOADN                            R33 15
      340 CALL                             R31 2 1
      341 SETTABLEKS                       R31 R30 K84 ["Padding"]
      343 CALL                             R28 2 1
      344 MOVE                             R29 R2
      345 LOADK                            R30 K109 [">> #WarningIcon"]
      346 DUPTABLE                         R31 K112 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Image"] = "$WarningLargeImage", ["Size"]}]
      347 GETIMPORT                        R32 K81 [UDim2.fromOffset]
      349 LOADN                            R33 36
      350 LOADN                            R34 36
      351 CALL                             R32 2 1
      352 SETTABLEKS                       R32 R31 K18 ["Size"]
      354 CALL                             R29 2 1
      355 MOVE                             R30 R2
      356 LOADK                            R31 K113 [">> #ConfirmationText"]
      357 DUPTABLE                         R32 K119 [{["BackgroundTransparency"] = 1, ["Size"], ["TextWrapped"] = True, ["TextColor3"] = "$TextPrimary", ["TextXAlignment"], ["TextYAlignment"]}]
      358 GETIMPORT                        R33 K22 [UDim2.fromScale]
      360 LOADN                            R34 1
      361 LOADN                            R35 1
      362 CALL                             R33 2 1
      363 SETTABLEKS                       R33 R32 K18 ["Size"]
      365 GETIMPORT                        R33 K121 [Enum.TextXAlignment.Left]
      367 SETTABLEKS                       R33 R32 K117 ["TextXAlignment"]
      369 GETIMPORT                        R33 K122 [Enum.TextYAlignment.Center]
      371 SETTABLEKS                       R33 R32 K118 ["TextYAlignment"]
      373 NEWTABLE                         R33 0 1
      375 MOVE                             R34 R2
      376 LOADK                            R35 K123 ["::UIFlexItem"]
      377 DUPTABLE                         R36 K125 [{"FlexMode"}]
      378 GETIMPORT                        R37 K128 [Enum.UIFlexMode.Fill]
      380 SETTABLEKS                       R37 R36 K124 ["FlexMode"]
      382 CALL                             R34 2 -1
      383 SETLIST                          R33 R34 -1 [1]
      385 CALL                             R30 3 -1
      386 SETLIST                          R27 R28 -1 [1]
      388 CALL                             R24 3 1
      389 MOVE                             R25 R2
      390 LOADK                            R26 K129 [">> #ButtonsContainer"]
      391 DUPTABLE                         R27 K130 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
      392 GETIMPORT                        R28 K22 [UDim2.fromScale]
      394 LOADN                            R29 1
      395 LOADN                            R30 0
      396 CALL                             R28 2 1
      397 SETTABLEKS                       R28 R27 K18 ["Size"]
      399 GETIMPORT                        R28 K131 [Enum.AutomaticSize.Y]
      401 SETTABLEKS                       R28 R27 K46 ["AutomaticSize"]
      403 NEWTABLE                         R28 0 2
      405 MOVE                             R29 R2
      406 LOADK                            R30 K30 ["::UIListLayout"]
      407 DUPTABLE                         R31 K132 [{"FillDirection", "SortOrder", "Padding", "HorizontalAlignment"}]
      408 GETIMPORT                        R32 K36 [Enum.FillDirection.Horizontal]
      410 SETTABLEKS                       R32 R31 K31 ["FillDirection"]
      412 GETIMPORT                        R32 K60 [Enum.SortOrder.LayoutOrder]
      414 SETTABLEKS                       R32 R31 K57 ["SortOrder"]
      416 GETIMPORT                        R32 K91 [UDim.new]
      418 LOADN                            R33 0
      419 LOADN                            R34 8
      420 CALL                             R32 2 1
      421 SETTABLEKS                       R32 R31 K84 ["Padding"]
      423 GETIMPORT                        R32 K134 [Enum.HorizontalAlignment.Right]
      425 SETTABLEKS                       R32 R31 K32 ["HorizontalAlignment"]
      427 CALL                             R29 2 1
      428 MOVE                             R30 R2
      429 LOADK                            R31 K135 [">> .Button"]
      430 DUPTABLE                         R32 K137 [{"TextSize", "Size"}]
      431 GETTABLEKS                       R33 R3 K138 ["buttonFontSize"]
      433 SETTABLEKS                       R33 R32 K136 ["TextSize"]
      435 GETIMPORT                        R33 K81 [UDim2.fromOffset]
      437 LOADN                            R34 78
      438 GETTABLEKS                       R36 R3 K138 ["buttonFontSize"]
      440 ADDK                             R35 R36 K44 [8]
      441 CALL                             R33 2 1
      442 SETTABLEKS                       R33 R32 K18 ["Size"]
      444 CALL                             R30 2 -1
      445 SETLIST                          R28 R29 -1 [1]
      447 CALL                             R25 3 -1
      448 SETLIST                          R19 R20 -1 [1]
      450 CALL                             R16 3 -1
      451 SETLIST                          R15 R16 -1 [1]
      453 CALL                             R12 3 1
      454 MOVE                             R13 R2
      455 LOADK                            R14 K139 [">> .Component-MappingsCollisionsBanner"]
      456 NEWTABLE                         R15 0 0
      458 NEWTABLE                         R16 0 2
      460 MOVE                             R17 R2
      461 LOADK                            R18 K61 ["::UIPadding"]
      462 DUPTABLE                         R19 K140 [{"PaddingTop"}]
      463 GETIMPORT                        R20 K91 [UDim.new]
      465 LOADN                            R21 0
      466 LOADN                            R22 37
      467 CALL                             R20 2 1
      468 SETTABLEKS                       R20 R19 K62 ["PaddingTop"]
      470 CALL                             R17 2 1
      471 MOVE                             R18 R2
      472 LOADK                            R19 K141 [">> #BannerContents"]
      473 DUPTABLE                         R20 K143 [{["Size"], ["BackgroundColor3"] = "$WarningMain", ["BackgroundTransparency"] = 0, ["AnchorPoint"], ["Position"], ["TextXAlignment"], ["AutomaticSize"]}]
      474 GETIMPORT                        R21 K81 [UDim2.fromOffset]
      476 LOADN                            R22 291
      477 LOADN                            R23 0
      478 CALL                             R21 2 1
      479 SETTABLEKS                       R21 R20 K18 ["Size"]
      481 GETIMPORT                        R21 K26 [Vector2.new]
      483 LOADK                            R22 K23 [0.5]
      484 LOADN                            R23 0
      485 CALL                             R21 2 1
      486 SETTABLEKS                       R21 R20 K15 ["AnchorPoint"]
      488 GETIMPORT                        R21 K22 [UDim2.fromScale]
      490 LOADK                            R22 K23 [0.5]
      491 LOADN                            R23 0
      492 CALL                             R21 2 1
      493 SETTABLEKS                       R21 R20 K14 ["Position"]
      495 GETIMPORT                        R21 K144 [Enum.TextXAlignment.Center]
      497 SETTABLEKS                       R21 R20 K117 ["TextXAlignment"]
      499 GETIMPORT                        R21 K48 [Enum.AutomaticSize.XY]
      501 SETTABLEKS                       R21 R20 K46 ["AutomaticSize"]
      503 NEWTABLE                         R21 0 3
      505 MOVE                             R22 R2
      506 LOADK                            R23 K61 ["::UIPadding"]
      507 DUPTABLE                         R24 K103 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      508 GETIMPORT                        R25 K91 [UDim.new]
      510 LOADN                            R26 0
      511 LOADN                            R27 5
      512 CALL                             R25 2 1
      513 SETTABLEKS                       R25 R24 K100 ["PaddingLeft"]
      515 GETIMPORT                        R25 K91 [UDim.new]
      517 LOADN                            R26 0
      518 LOADN                            R27 5
      519 CALL                             R25 2 1
      520 SETTABLEKS                       R25 R24 K101 ["PaddingRight"]
      522 GETIMPORT                        R25 K91 [UDim.new]
      524 LOADN                            R26 0
      525 LOADN                            R27 2
      526 CALL                             R25 2 1
      527 SETTABLEKS                       R25 R24 K62 ["PaddingTop"]
      529 GETIMPORT                        R25 K91 [UDim.new]
      531 LOADN                            R26 0
      532 LOADN                            R27 2
      533 CALL                             R25 2 1
      534 SETTABLEKS                       R25 R24 K102 ["PaddingBottom"]
      536 CALL                             R22 2 1
      537 MOVE                             R23 R2
      538 LOADK                            R24 K92 ["::UICorner"]
      539 DUPTABLE                         R25 K94 [{"CornerRadius"}]
      540 GETIMPORT                        R26 K91 [UDim.new]
      542 LOADN                            R27 0
      543 LOADN                            R28 8
      544 CALL                             R26 2 1
      545 SETTABLEKS                       R26 R25 K93 ["CornerRadius"]
      547 CALL                             R23 2 1
      548 MOVE                             R24 R2
      549 LOADK                            R25 K145 [">> #WarningText"]
      550 DUPTABLE                         R26 K146 [{["Size"], ["BackgroundTransparency"] = 1, ["TextWrapped"] = True, ["AutomaticSize"]}]
      551 GETIMPORT                        R27 K22 [UDim2.fromScale]
      553 LOADN                            R28 1
      554 LOADN                            R29 0
      555 CALL                             R27 2 1
      556 SETTABLEKS                       R27 R26 K18 ["Size"]
      558 GETIMPORT                        R27 K131 [Enum.AutomaticSize.Y]
      560 SETTABLEKS                       R27 R26 K46 ["AutomaticSize"]
      562 CALL                             R24 2 -1
      563 SETLIST                          R21 R22 -1 [1]
      565 CALL                             R18 3 -1
      566 SETLIST                          R16 R17 -1 [1]
      568 CALL                             R13 3 -1
      569 SETLIST                          R8 R9 -1 [1]
      571 CALL                             R5 3 -1
      572 RETURN                           R5 -1
