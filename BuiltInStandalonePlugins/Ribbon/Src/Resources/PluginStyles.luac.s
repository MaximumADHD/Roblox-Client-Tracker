MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K7 ["Src"]
       20 GETTABLEKS                       R3 R3 K8 ["SharedFlags"]
       22 GETTABLEKS                       R3 R3 K9 ["getFFlagStudioUpdateStatusV2"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K7 ["Src"]
       29 GETTABLEKS                       R4 R4 K8 ["SharedFlags"]
       31 GETTABLEKS                       R4 R4 K10 ["getFFlagRibbonToggleHoverStateFix"]
       33 CALL                             R3 1 1
       34 GETTABLEKS                       R4 R1 K11 ["Styling"]
       36 GETTABLEKS                       R4 R4 K12 ["createStyleRule"]
       38 GETTABLEKS                       R5 R1 K11 ["Styling"]
       40 GETTABLEKS                       R5 R5 K13 ["createStyleSheet"]
       42 GETIMPORT                        R6 K15 [game]
       44 LOADK                            R8 K16 ["RibbonSpinboxDefaultSize"]
       45 LOADN                            R9 75
       46 NAMECALL                         R6 R6 K17 ["DefineFastInt"]
       48 CALL                             R6 3 1
       49 NEWTABLE                         R7 0 38
       51 MOVE                             R8 R4
       52 LOADK                            R9 K18 ["TextLabel, TextButton, TextBox"]
       53 DUPTABLE                         R10 K21 [{["Font"] = "$FontWeight400"}]
       54 CALL                             R8 2 1
       55 MOVE                             R9 R4
       56 LOADK                            R10 K22 [".Role-Surface"]
       57 DUPTABLE                         R11 K27 [{["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone"}]
       58 CALL                             R9 2 1
       59 MOVE                             R10 R4
       60 LOADK                            R11 K28 [".Role-Surface100"]
       61 DUPTABLE                         R12 K31 [{["BackgroundColor3"] = "$SemanticColorSurface100", ["BorderSizePixel"] = "$BorderNone"}]
       62 CALL                             R10 2 1
       63 MOVE                             R11 R4
       64 LOADK                            R12 K32 [".Role-Surface200"]
       65 DUPTABLE                         R13 K34 [{["BackgroundColor3"] = "$SemanticColorSurface200", ["BorderSizePixel"] = "$BorderNone"}]
       66 CALL                             R11 2 1
       67 MOVE                             R12 R4
       68 LOADK                            R13 K35 [".Role-Text"]
       69 DUPTABLE                         R14 K38 [{["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["TextColor3"] = "$SemanticColorContentStandard"}]
       70 CALL                             R12 2 1
       71 MOVE                             R13 R4
       72 LOADK                            R14 K39 [".Text-Label"]
       73 DUPTABLE                         R15 K43 [{["Font"] = "$ContentTextFontWeight", ["TextSize"] = "$ContentTextFontSize"}]
       74 CALL                             R13 2 1
       75 MOVE                             R14 R4
       76 LOADK                            R15 K44 [".Text-Title"]
       77 DUPTABLE                         R16 K47 [{["Font"] = "$TitleTextFontWeight", ["TextSize"] = "$TitleTextFontSize"}]
       78 CALL                             R14 2 1
       79 MOVE                             R15 R4
       80 LOADK                            R16 K48 [".Role-Row"]
       81 NEWTABLE                         R17 0 0
       83 NEWTABLE                         R18 0 2
       85 MOVE                             R19 R4
       86 LOADK                            R20 K49 ["::UIListLayout"]
       87 DUPTABLE                         R21 K54 [{["FillDirection"], ["Padding"] = "$RowSpacingDefault", ["SortOrder"]}]
       88 GETIMPORT                        R22 K57 [Enum.FillDirection.Horizontal]
       90 SETTABLEKS                       R22 R21 K50 ["FillDirection"]
       92 GETIMPORT                        R22 K59 [Enum.SortOrder.LayoutOrder]
       94 SETTABLEKS                       R22 R21 K53 ["SortOrder"]
       96 CALL                             R19 2 1
       97 MOVE                             R20 R4
       98 LOADK                            R21 K60 [".ConvertibleToColumn"]
       99 NEWTABLE                         R22 0 0
      101 NEWTABLE                         R23 0 2
      103 MOVE                             R24 R4
      104 LOADK                            R25 K49 ["::UIListLayout"]
      105 DUPTABLE                         R26 K63 [{["FillDirection"] = "$ConvertibleRowToColumnFillDirection", ["Padding"] = "$ConvertibleRowToColumnPadding", ["SortOrder"]}]
      106 GETIMPORT                        R27 K59 [Enum.SortOrder.LayoutOrder]
      108 SETTABLEKS                       R27 R26 K53 ["SortOrder"]
      110 CALL                             R24 2 1
      111 MOVE                             R25 R4
      112 LOADK                            R26 K64 ["::UIPadding"]
      113 DUPTABLE                         R27 K67 [{["PaddingLeft"] = "$PaddingLeftMedium"}]
      114 CALL                             R25 2 -1
      115 SETLIST                          R23 R24 -1 [1]
      117 CALL                             R20 3 -1
      118 SETLIST                          R18 R19 -1 [1]
      120 CALL                             R15 3 1
      121 MOVE                             R16 R4
      122 LOADK                            R17 K68 [".Role-Column"]
      123 NEWTABLE                         R18 0 0
      125 NEWTABLE                         R19 0 2
      127 MOVE                             R20 R4
      128 LOADK                            R21 K49 ["::UIListLayout"]
      129 DUPTABLE                         R22 K70 [{["FillDirection"], ["Padding"] = "$ColumnSpacingDefault", ["SortOrder"]}]
      130 GETIMPORT                        R23 K72 [Enum.FillDirection.Vertical]
      132 SETTABLEKS                       R23 R22 K50 ["FillDirection"]
      134 GETIMPORT                        R23 K59 [Enum.SortOrder.LayoutOrder]
      136 SETTABLEKS                       R23 R22 K53 ["SortOrder"]
      138 CALL                             R20 2 1
      139 MOVE                             R21 R4
      140 LOADK                            R22 K73 [".SpacingMedium"]
      141 NEWTABLE                         R23 0 0
      143 NEWTABLE                         R24 0 1
      145 MOVE                             R25 R4
      146 LOADK                            R26 K49 ["::UIListLayout"]
      147 DUPTABLE                         R27 K75 [{["Padding"] = "$ColumnSpacingMedium"}]
      148 CALL                             R25 2 -1
      149 SETLIST                          R24 R25 -1 [1]
      151 CALL                             R21 3 -1
      152 SETLIST                          R19 R20 -1 [1]
      154 CALL                             R16 3 1
      155 MOVE                             R17 R4
      156 LOADK                            R18 K76 [".X-RowSpace50"]
      157 NEWTABLE                         R19 0 0
      159 NEWTABLE                         R20 0 1
      161 MOVE                             R21 R4
      162 LOADK                            R22 K49 ["::UIListLayout"]
      163 DUPTABLE                         R23 K78 [{["FillDirection"], ["Padding"] = "$GlobalSpace50", ["SortOrder"]}]
      164 GETIMPORT                        R24 K57 [Enum.FillDirection.Horizontal]
      166 SETTABLEKS                       R24 R23 K50 ["FillDirection"]
      168 GETIMPORT                        R24 K59 [Enum.SortOrder.LayoutOrder]
      170 SETTABLEKS                       R24 R23 K53 ["SortOrder"]
      172 CALL                             R21 2 -1
      173 SETLIST                          R20 R21 -1 [1]
      175 CALL                             R17 3 1
      176 MOVE                             R18 R4
      177 LOADK                            R19 K79 [".X-RowSpace100"]
      178 NEWTABLE                         R20 0 0
      180 NEWTABLE                         R21 0 1
      182 MOVE                             R22 R4
      183 LOADK                            R23 K49 ["::UIListLayout"]
      184 DUPTABLE                         R24 K81 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"]}]
      185 GETIMPORT                        R25 K57 [Enum.FillDirection.Horizontal]
      187 SETTABLEKS                       R25 R24 K50 ["FillDirection"]
      189 GETIMPORT                        R25 K59 [Enum.SortOrder.LayoutOrder]
      191 SETTABLEKS                       R25 R24 K53 ["SortOrder"]
      193 CALL                             R22 2 -1
      194 SETLIST                          R21 R22 -1 [1]
      196 CALL                             R18 3 1
      197 MOVE                             R19 R4
      198 LOADK                            R20 K82 [".X-RowSpace200"]
      199 NEWTABLE                         R21 0 0
      201 NEWTABLE                         R22 0 1
      203 MOVE                             R23 R4
      204 LOADK                            R24 K49 ["::UIListLayout"]
      205 DUPTABLE                         R25 K84 [{["FillDirection"], ["Padding"] = "$GlobalSpace200", ["SortOrder"]}]
      206 GETIMPORT                        R26 K57 [Enum.FillDirection.Horizontal]
      208 SETTABLEKS                       R26 R25 K50 ["FillDirection"]
      210 GETIMPORT                        R26 K59 [Enum.SortOrder.LayoutOrder]
      212 SETTABLEKS                       R26 R25 K53 ["SortOrder"]
      214 CALL                             R23 2 -1
      215 SETLIST                          R22 R23 -1 [1]
      217 CALL                             R19 3 1
      218 MOVE                             R20 R4
      219 LOADK                            R21 K85 [".X-Pad150 ::UIPadding"]
      220 DUPTABLE                         R22 K90 [{["PaddingBottom"] = "$GlobalSpace150", ["PaddingLeft"] = "$GlobalSpace150", ["PaddingRight"] = "$GlobalSpace150", ["PaddingTop"] = "$GlobalSpace150"}]
      221 CALL                             R20 2 1
      222 MOVE                             R21 R4
      223 LOADK                            R22 K91 [".Role-Menu"]
      224 DUPTABLE                         R23 K96 [{["BackgroundColor3"] = "$SemanticColorSurface100", ["BorderColor3"] = "$SemanticColorDividerTransparency88", ["BorderMode"], ["BorderSizePixel"] = "$BorderMedium"}]
      225 GETIMPORT                        R24 K98 [Enum.BorderMode.Inset]
      227 SETTABLEKS                       R24 R23 K94 ["BorderMode"]
      229 NEWTABLE                         R24 0 2
      231 MOVE                             R25 R4
      232 LOADK                            R26 K64 ["::UIPadding"]
      233 DUPTABLE                         R27 K100 [{["PaddingLeft"] = "$MenuPadding", ["PaddingRight"] = "$MenuPadding", ["PaddingTop"] = "$MenuPadding", ["PaddingBottom"] = "$MenuPadding"}]
      234 CALL                             R25 2 1
      235 MOVE                             R26 R4
      236 LOADK                            R27 K101 ["> #Menu ::UIListLayout"]
      237 DUPTABLE                         R28 K103 [{["FillDirection"], ["Padding"] = "$MenuColumnSpacing", ["SortOrder"]}]
      238 GETIMPORT                        R29 K57 [Enum.FillDirection.Horizontal]
      240 SETTABLEKS                       R29 R28 K50 ["FillDirection"]
      242 GETIMPORT                        R29 K59 [Enum.SortOrder.LayoutOrder]
      244 SETTABLEKS                       R29 R28 K53 ["SortOrder"]
      246 CALL                             R26 2 -1
      247 SETLIST                          R24 R25 -1 [1]
      249 CALL                             R21 3 1
      250 MOVE                             R22 R4
      251 LOADK                            R23 K104 [".Role-Tooltip"]
      252 DUPTABLE                         R24 K107 [{["BackgroundColor3"] = "$SemanticColorSurface300Inverse", ["BorderColor3"] = "$SemanticColorDivider", ["BorderMode"], ["BorderSizePixel"] = "$BorderMedium"}]
      253 GETIMPORT                        R25 K98 [Enum.BorderMode.Inset]
      255 SETTABLEKS                       R25 R24 K94 ["BorderMode"]
      257 NEWTABLE                         R25 0 1
      259 MOVE                             R26 R4
      260 LOADK                            R27 K108 ["> #Wrapper"]
      261 DUPTABLE                         R28 K110 [{"Size"}]
      262 GETIMPORT                        R29 K113 [UDim2.fromOffset]
      264 LOADN                            R30 1000
      265 LOADN                            R31 0
      266 CALL                             R29 2 1
      267 SETTABLEKS                       R29 R28 K109 ["Size"]
      269 NEWTABLE                         R29 0 3
      271 MOVE                             R30 R4
      272 LOADK                            R31 K114 ["::UISizeConstraint"]
      273 DUPTABLE                         R32 K117 [{["MaxSize"] = "$TooltipMaxSize"}]
      274 CALL                             R30 2 1
      275 MOVE                             R31 R4
      276 LOADK                            R32 K49 ["::UIListLayout"]
      277 DUPTABLE                         R33 K119 [{["FillDirection"], ["Padding"] = "$TooltipContentSpacing", ["SortOrder"]}]
      278 GETIMPORT                        R34 K57 [Enum.FillDirection.Horizontal]
      280 SETTABLEKS                       R34 R33 K50 ["FillDirection"]
      282 GETIMPORT                        R34 K59 [Enum.SortOrder.LayoutOrder]
      284 SETTABLEKS                       R34 R33 K53 ["SortOrder"]
      286 CALL                             R31 2 1
      287 MOVE                             R32 R4
      288 LOADK                            R33 K120 ["> #Content"]
      289 NEWTABLE                         R34 0 0
      291 NEWTABLE                         R35 0 5
      293 MOVE                             R36 R4
      294 LOADK                            R37 K49 ["::UIListLayout"]
      295 DUPTABLE                         R38 K122 [{["FillDirection"], ["Padding"] = "$TooltipTextSpacing", ["SortOrder"]}]
      296 GETIMPORT                        R39 K72 [Enum.FillDirection.Vertical]
      298 SETTABLEKS                       R39 R38 K50 ["FillDirection"]
      300 GETIMPORT                        R39 K59 [Enum.SortOrder.LayoutOrder]
      302 SETTABLEKS                       R39 R38 K53 ["SortOrder"]
      304 CALL                             R36 2 1
      305 MOVE                             R37 R4
      306 LOADK                            R38 K123 ["> #TitleFrame"]
      307 NEWTABLE                         R39 0 0
      309 NEWTABLE                         R40 0 2
      311 MOVE                             R41 R4
      312 LOADK                            R42 K49 ["::UIListLayout"]
      313 DUPTABLE                         R43 K124 [{"FillDirection", "SortOrder"}]
      314 GETIMPORT                        R44 K57 [Enum.FillDirection.Horizontal]
      316 SETTABLEKS                       R44 R43 K50 ["FillDirection"]
      318 GETIMPORT                        R44 K59 [Enum.SortOrder.LayoutOrder]
      320 SETTABLEKS                       R44 R43 K53 ["SortOrder"]
      322 CALL                             R41 2 1
      323 MOVE                             R42 R4
      324 LOADK                            R43 K125 ["> #Spacer"]
      325 NEWTABLE                         R44 0 0
      327 NEWTABLE                         R45 0 1
      329 MOVE                             R46 R4
      330 LOADK                            R47 K126 ["::UIFlexItem"]
      331 DUPTABLE                         R48 K128 [{"FlexMode"}]
      332 GETIMPORT                        R49 K131 [Enum.UIFlexMode.Fill]
      334 SETTABLEKS                       R49 R48 K127 ["FlexMode"]
      336 CALL                             R46 2 -1
      337 SETLIST                          R45 R46 -1 [1]
      339 CALL                             R42 3 -1
      340 SETLIST                          R40 R41 -1 [1]
      342 CALL                             R37 3 1
      343 MOVE                             R38 R4
      344 LOADK                            R39 K132 ["> #Text"]
      345 DUPTABLE                         R40 K136 [{["TextWrapped"] = True, ["TextXAlignment"]}]
      346 GETIMPORT                        R41 K138 [Enum.TextXAlignment.Left]
      348 SETTABLEKS                       R41 R40 K135 ["TextXAlignment"]
      350 CALL                             R38 2 1
      351 MOVE                             R39 R4
      352 LOADK                            R40 K139 [">> TextLabel"]
      353 DUPTABLE                         R41 K141 [{["Font"] = "$FontWeight400", ["TextColor3"] = "$SemanticColorContentStandardInverse", ["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100"}]
      354 CALL                             R39 2 1
      355 MOVE                             R40 R4
      356 LOADK                            R41 K142 [">> #Title"]
      357 DUPTABLE                         R42 K144 [{["Font"] = "$FontWeight700", ["TextWrapped"], ["TextXAlignment"]}]
      358 MOVE                             R44 R2
      359 CALL                             R44 0 1
      360 JUMPIFNOT                        R44 ; [+2]
      361 LOADB                            R43 1
      362 JUMP                             ; [+1]
      363 LOADNIL                          R43
      364 SETTABLEKS                       R43 R42 K133 ["TextWrapped"]
      366 MOVE                             R44 R2
      367 CALL                             R44 0 1
      368 JUMPIFNOT                        R44 ; [+3]
      369 GETIMPORT                        R43 K138 [Enum.TextXAlignment.Left]
      371 JUMP                             ; [+1]
      372 LOADNIL                          R43
      373 SETTABLEKS                       R43 R42 K135 ["TextXAlignment"]
      375 CALL                             R40 2 -1
      376 SETLIST                          R35 R36 -1 [1]
      378 CALL                             R32 3 -1
      379 SETLIST                          R29 R30 -1 [1]
      381 CALL                             R26 3 -1
      382 SETLIST                          R25 R26 -1 [1]
      384 CALL                             R22 3 1
      385 MOVE                             R23 R4
      386 LOADK                            R24 K145 [".Role-Scroller"]
      387 NEWTABLE                         R25 0 0
      389 NEWTABLE                         R26 0 3
      391 MOVE                             R27 R4
      392 LOADK                            R28 K146 ["> #Scroller"]
      393 DUPTABLE                         R29 K152 [{["AutomaticCanvasSize"], ["ScrollingDirection"], ["ScrollBarThickness"] = 0, ["HorizontalScrollBarInset"]}]
      394 GETIMPORT                        R30 K155 [Enum.AutomaticSize.XY]
      396 SETTABLEKS                       R30 R29 K147 ["AutomaticCanvasSize"]
      398 GETIMPORT                        R30 K157 [Enum.ScrollingDirection.X]
      400 SETTABLEKS                       R30 R29 K148 ["ScrollingDirection"]
      402 GETIMPORT                        R30 K160 [Enum.ScrollBarInset.None]
      404 SETTABLEKS                       R30 R29 K151 ["HorizontalScrollBarInset"]
      406 CALL                             R27 2 1
      407 MOVE                             R28 R4
      408 LOADK                            R29 K161 ["> #LeftGradient"]
      409 DUPTABLE                         R30 K165 [{["Size"] = "$TabGradientSize", ["ZIndex"] = 10}]
      410 CALL                             R28 2 1
      411 MOVE                             R29 R4
      412 LOADK                            R30 K166 ["> #RightGradient"]
      413 DUPTABLE                         R31 K169 [{["AnchorPoint"], ["Size"] = "$TabGradientSize", ["Position"], ["ZIndex"] = 10}]
      414 GETIMPORT                        R32 K172 [Vector2.new]
      416 LOADN                            R33 1
      417 LOADN                            R34 0
      418 CALL                             R32 2 1
      419 SETTABLEKS                       R32 R31 K167 ["AnchorPoint"]
      421 GETIMPORT                        R32 K174 [UDim2.fromScale]
      423 LOADN                            R33 1
      424 LOADN                            R34 0
      425 CALL                             R32 2 1
      426 SETTABLEKS                       R32 R31 K168 ["Position"]
      428 CALL                             R29 2 -1
      429 SETLIST                          R26 R27 -1 [1]
      431 CALL                             R23 3 1
      432 SETLIST                          R7 R8 16 [1]
      434 MOVE                             R8 R4
      435 LOADK                            R9 K175 [".Role-DividerH"]
      436 DUPTABLE                         R10 K110 [{"Size"}]
      437 GETIMPORT                        R11 K176 [UDim2.new]
      439 LOADN                            R12 1
      440 LOADN                            R13 0
      441 LOADN                            R14 0
      442 LOADN                            R15 1
      443 CALL                             R11 4 1
      444 SETTABLEKS                       R11 R10 K109 ["Size"]
      446 NEWTABLE                         R11 0 1
      448 MOVE                             R12 R4
      449 LOADK                            R13 K177 ["> Frame"]
      450 DUPTABLE                         R14 K179 [{["BackgroundColor3"] = "$SemanticColorDivider", ["BackgroundTransparency"] = "$SemanticColorDividerTransparency", ["BorderSizePixel"] = "$BorderNone", ["Size"]}]
      451 GETIMPORT                        R15 K176 [UDim2.new]
      453 LOADN                            R16 1
      454 LOADN                            R17 0
      455 LOADN                            R18 0
      456 LOADN                            R19 1
      457 CALL                             R15 4 1
      458 SETTABLEKS                       R15 R14 K109 ["Size"]
      460 CALL                             R12 2 -1
      461 SETLIST                          R11 R12 -1 [1]
      463 CALL                             R8 3 1
      464 MOVE                             R9 R4
      465 LOADK                            R10 K180 [".Role-DividerV"]
      466 NEWTABLE                         R11 0 0
      468 NEWTABLE                         R12 0 2
      470 MOVE                             R13 R4
      471 LOADK                            R14 K177 ["> Frame"]
      472 DUPTABLE                         R15 K181 [{["BackgroundColor3"] = "$SemanticColorDivider", ["BackgroundTransparency"] = "$SemanticColorDividerTransparency", ["BorderSizePixel"] = "$BorderNone"}]
      473 CALL                             R13 2 1
      474 MOVE                             R14 R4
      475 LOADK                            R15 K182 [".Small"]
      476 NEWTABLE                         R16 0 0
      478 NEWTABLE                         R17 0 1
      480 MOVE                             R18 R4
      481 LOADK                            R19 K177 ["> Frame"]
      482 DUPTABLE                         R20 K184 [{["Size"] = "$SmallSeparator"}]
      483 CALL                             R18 2 -1
      484 SETLIST                          R17 R18 -1 [1]
      486 CALL                             R14 3 -1
      487 SETLIST                          R12 R13 -1 [1]
      489 CALL                             R9 3 1
      490 MOVE                             R10 R4
      491 LOADK                            R11 K185 [".Role-Mezzanine"]
      492 DUPTABLE                         R12 K110 [{"Size"}]
      493 GETIMPORT                        R13 K176 [UDim2.new]
      495 LOADN                            R14 1
      496 LOADN                            R15 0
      497 LOADN                            R16 0
      498 LOADN                            R17 36
      499 CALL                             R13 4 1
      500 SETTABLEKS                       R13 R12 K109 ["Size"]
      502 NEWTABLE                         R13 0 3
      504 MOVE                             R14 R4
      505 LOADK                            R15 K49 ["::UIListLayout"]
      506 DUPTABLE                         R16 K188 [{["FillDirection"], ["HorizontalFlex"], ["Padding"] = "$GlobalSpace50", ["SortOrder"], ["VerticalAlignment"]}]
      507 GETIMPORT                        R17 K57 [Enum.FillDirection.Horizontal]
      509 SETTABLEKS                       R17 R16 K50 ["FillDirection"]
      511 GETIMPORT                        R17 K191 [Enum.UIFlexAlignment.SpaceBetween]
      513 SETTABLEKS                       R17 R16 K186 ["HorizontalFlex"]
      515 GETIMPORT                        R17 K59 [Enum.SortOrder.LayoutOrder]
      517 SETTABLEKS                       R17 R16 K53 ["SortOrder"]
      519 GETIMPORT                        R17 K193 [Enum.VerticalAlignment.Center]
      521 SETTABLEKS                       R17 R16 K187 ["VerticalAlignment"]
      523 CALL                             R14 2 1
      524 MOVE                             R15 R4
      525 LOADK                            R16 K194 [">> .LeftMezzControls"]
      526 NEWTABLE                         R17 0 0
      528 NEWTABLE                         R18 0 2
      530 MOVE                             R19 R4
      531 LOADK                            R20 K49 ["::UIListLayout"]
      532 DUPTABLE                         R21 K81 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"]}]
      533 GETIMPORT                        R22 K57 [Enum.FillDirection.Horizontal]
      535 SETTABLEKS                       R22 R21 K50 ["FillDirection"]
      537 GETIMPORT                        R22 K59 [Enum.SortOrder.LayoutOrder]
      539 SETTABLEKS                       R22 R21 K53 ["SortOrder"]
      541 CALL                             R19 2 1
      542 MOVE                             R20 R4
      543 LOADK                            R21 K64 ["::UIPadding"]
      544 DUPTABLE                         R22 K196 [{["PaddingLeft"] = "$MezzaninePadding"}]
      545 CALL                             R20 2 -1
      546 SETLIST                          R18 R19 -1 [1]
      548 CALL                             R15 3 1
      549 MOVE                             R16 R4
      550 LOADK                            R17 K197 [">> .RightMezzControls"]
      551 NEWTABLE                         R18 0 0
      553 NEWTABLE                         R19 0 2
      555 MOVE                             R20 R4
      556 LOADK                            R21 K49 ["::UIListLayout"]
      557 DUPTABLE                         R22 K81 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"]}]
      558 GETIMPORT                        R23 K57 [Enum.FillDirection.Horizontal]
      560 SETTABLEKS                       R23 R22 K50 ["FillDirection"]
      562 GETIMPORT                        R23 K59 [Enum.SortOrder.LayoutOrder]
      564 SETTABLEKS                       R23 R22 K53 ["SortOrder"]
      566 CALL                             R20 2 1
      567 MOVE                             R21 R4
      568 LOADK                            R22 K64 ["::UIPadding"]
      569 DUPTABLE                         R23 K198 [{["PaddingRight"] = "$MezzaninePadding"}]
      570 CALL                             R21 2 -1
      571 SETLIST                          R19 R20 -1 [1]
      573 CALL                             R16 3 -1
      574 SETLIST                          R13 R14 -1 [1]
      576 CALL                             R10 3 1
      577 MOVE                             R11 R4
      578 LOADK                            R12 K199 [".X-Shrink ::UIFlexItem"]
      579 DUPTABLE                         R13 K128 [{"FlexMode"}]
      580 GETIMPORT                        R14 K201 [Enum.UIFlexMode.Shrink]
      582 SETTABLEKS                       R14 R13 K127 ["FlexMode"]
      584 CALL                             R11 2 1
      585 MOVE                             R12 R4
      586 LOADK                            R13 K202 [".X-FadeLeft ::UIGradient"]
      587 DUPTABLE                         R14 K204 [{"Transparency"}]
      588 GETIMPORT                        R15 K206 [NumberSequence.new]
      590 NEWTABLE                         R16 0 2
      592 GETIMPORT                        R17 K208 [NumberSequenceKeypoint.new]
      594 LOADN                            R18 0
      595 LOADN                            R19 1
      596 CALL                             R17 2 1
      597 GETIMPORT                        R18 K208 [NumberSequenceKeypoint.new]
      599 LOADN                            R19 1
      600 LOADN                            R20 0
      601 CALL                             R18 2 -1
      602 SETLIST                          R16 R17 -1 [1]
      604 CALL                             R15 1 1
      605 SETTABLEKS                       R15 R14 K203 ["Transparency"]
      607 CALL                             R12 2 1
      608 MOVE                             R13 R4
      609 LOADK                            R14 K209 [".X-FadeRight ::UIGradient"]
      610 DUPTABLE                         R15 K204 [{"Transparency"}]
      611 GETIMPORT                        R16 K206 [NumberSequence.new]
      613 NEWTABLE                         R17 0 2
      615 GETIMPORT                        R18 K208 [NumberSequenceKeypoint.new]
      617 LOADN                            R19 0
      618 LOADN                            R20 0
      619 CALL                             R18 2 1
      620 GETIMPORT                        R19 K208 [NumberSequenceKeypoint.new]
      622 LOADN                            R20 1
      623 LOADN                            R21 1
      624 CALL                             R19 2 -1
      625 SETLIST                          R17 R18 -1 [1]
      627 CALL                             R16 1 1
      628 SETTABLEKS                       R16 R15 K203 ["Transparency"]
      630 CALL                             R13 2 1
      631 MOVE                             R14 R4
      632 LOADK                            R15 K210 [".Component-RibbonTab"]
      633 DUPTABLE                         R16 K215 [{["BackgroundTransparency"] = "$Transparency100", ["Font"] = "$FontWeight600", ["TextColor3"] = "$SemanticColorContentMuted", ["TextSize"] = "$FontSize50", ["TextTruncate"]}]
      634 GETIMPORT                        R17 K217 [Enum.TextTruncate.SplitWord]
      636 SETTABLEKS                       R17 R16 K214 ["TextTruncate"]
      638 NEWTABLE                         R17 0 7
      640 MOVE                             R18 R4
      641 LOADK                            R19 K218 [".State-Selected"]
      642 DUPTABLE                         R20 K221 [{["BackgroundColor3"] = "$SemanticColorStatesSelected", ["BackgroundTransparency"] = "$SemanticColorStatesSelectedTransparency", ["TextColor3"] = "$SemanticColorContentStandard"}]
      643 CALL                             R18 2 1
      644 MOVE                             R19 R4
      645 LOADK                            R20 K222 [".State-Disabled"]
      646 DUPTABLE                         R21 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
      647 CALL                             R19 2 1
      648 MOVE                             R20 R4
      649 LOADK                            R21 K225 [".State-Default"]
      650 NEWTABLE                         R22 0 0
      652 NEWTABLE                         R23 0 2
      654 MOVE                             R24 R4
      655 LOADK                            R25 K226 [":hover"]
      656 DUPTABLE                         R26 K229 [{["BackgroundColor3"] = "$SemanticColorStateLayerHover", ["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency"}]
      657 CALL                             R24 2 1
      658 MOVE                             R25 R4
      659 LOADK                            R26 K230 [":press"]
      660 DUPTABLE                         R27 K233 [{["BackgroundColor3"] = "$SemanticColorStateLayerPress", ["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency"}]
      661 CALL                             R25 2 -1
      662 SETLIST                          R23 R24 -1 [1]
      664 CALL                             R20 3 1
      665 MOVE                             R21 R4
      666 LOADK                            R22 K234 [".State-Editing"]
      667 DUPTABLE                         R23 K236 [{["BackgroundColor3"] = "$SemanticColorStatesSelected", ["BackgroundTransparency"] = "$SemanticColorStatesSelectedTransparency", ["ClipsDescendants"] = True, ["Font"] = "$FontWeight700", ["TextColor3"] = "$SemanticColorContentStandard", ["TextTruncate"]}]
      668 GETIMPORT                        R24 K237 [Enum.TextTruncate.None]
      670 SETTABLEKS                       R24 R23 K214 ["TextTruncate"]
      672 CALL                             R21 2 1
      673 MOVE                             R22 R4
      674 LOADK                            R23 K114 ["::UISizeConstraint"]
      675 DUPTABLE                         R24 K239 [{"MinSize", "MaxSize"}]
      676 GETIMPORT                        R25 K172 [Vector2.new]
      678 LOADN                            R26 80
      679 LOADN                            R27 24
      680 CALL                             R25 2 1
      681 SETTABLEKS                       R25 R24 K238 ["MinSize"]
      683 GETIMPORT                        R25 K172 [Vector2.new]
      685 LOADN                            R26 80
      686 LOADN                            R27 24
      687 CALL                             R25 2 1
      688 SETTABLEKS                       R25 R24 K115 ["MaxSize"]
      690 CALL                             R22 2 1
      691 MOVE                             R23 R4
      692 LOADK                            R24 K64 ["::UIPadding"]
      693 DUPTABLE                         R25 K241 [{["PaddingTop"] = "$GlobalSpace75", ["PaddingBottom"] = "$GlobalSpace75", ["PaddingLeft"] = "$GlobalSpace100", ["PaddingRight"] = "$GlobalSpace100"}]
      694 CALL                             R23 2 1
      695 MOVE                             R24 R4
      696 LOADK                            R25 K242 ["::UICorner"]
      697 DUPTABLE                         R26 K245 [{["CornerRadius"] = "$TabCornerRadius"}]
      698 CALL                             R24 2 -1
      699 SETLIST                          R17 R18 -1 [1]
      701 CALL                             R14 3 1
      702 MOVE                             R15 R4
      703 LOADK                            R16 K246 [".Component-RibbonTabs"]
      704 NEWTABLE                         R17 0 0
      706 NEWTABLE                         R18 0 5
      708 MOVE                             R19 R4
      709 LOADK                            R20 K126 ["::UIFlexItem"]
      710 DUPTABLE                         R21 K251 [{["FlexMode"], ["GrowRatio"] = 10000000000, ["ShrinkRatio"] = 1E-10}]
      711 GETIMPORT                        R22 K253 [Enum.UIFlexMode.Custom]
      713 SETTABLEKS                       R22 R21 K127 ["FlexMode"]
      715 CALL                             R19 2 1
      716 MOVE                             R20 R4
      717 LOADK                            R21 K49 ["::UIListLayout"]
      718 DUPTABLE                         R22 K255 [{["FillDirection"], ["Padding"] = "$RibbonTabsContainerSpacing", ["SortOrder"]}]
      719 GETIMPORT                        R23 K57 [Enum.FillDirection.Horizontal]
      721 SETTABLEKS                       R23 R22 K50 ["FillDirection"]
      723 GETIMPORT                        R23 K59 [Enum.SortOrder.LayoutOrder]
      725 SETTABLEKS                       R23 R22 K53 ["SortOrder"]
      727 CALL                             R20 2 1
      728 MOVE                             R21 R4
      729 LOADK                            R22 K256 ["> #CollapsibleScroller"]
      730 NEWTABLE                         R23 0 0
      732 NEWTABLE                         R24 0 3
      734 MOVE                             R25 R4
      735 LOADK                            R26 K146 ["> #Scroller"]
      736 DUPTABLE                         R27 K257 [{["AutomaticCanvasSize"], ["ScrollingDirection"], ["ScrollBarThickness"] = 0, ["HorizontalScrollBarInset"], ["Size"]}]
      737 GETIMPORT                        R28 K155 [Enum.AutomaticSize.XY]
      739 SETTABLEKS                       R28 R27 K147 ["AutomaticCanvasSize"]
      741 GETIMPORT                        R28 K157 [Enum.ScrollingDirection.X]
      743 SETTABLEKS                       R28 R27 K148 ["ScrollingDirection"]
      745 GETIMPORT                        R28 K160 [Enum.ScrollBarInset.None]
      747 SETTABLEKS                       R28 R27 K151 ["HorizontalScrollBarInset"]
      749 GETIMPORT                        R28 K174 [UDim2.fromScale]
      751 LOADN                            R29 1
      752 LOADN                            R30 1
      753 CALL                             R28 2 1
      754 SETTABLEKS                       R28 R27 K109 ["Size"]
      756 NEWTABLE                         R28 0 1
      758 MOVE                             R29 R4
      759 LOADK                            R30 K108 ["> #Wrapper"]
      760 NEWTABLE                         R31 0 0
      762 NEWTABLE                         R32 0 1
      764 MOVE                             R33 R4
      765 LOADK                            R34 K49 ["::UIListLayout"]
      766 DUPTABLE                         R35 K259 [{["FillDirection"], ["Padding"] = "$RibbonTabsSpacing", ["SortOrder"]}]
      767 GETIMPORT                        R36 K57 [Enum.FillDirection.Horizontal]
      769 SETTABLEKS                       R36 R35 K50 ["FillDirection"]
      771 GETIMPORT                        R36 K59 [Enum.SortOrder.LayoutOrder]
      773 SETTABLEKS                       R36 R35 K53 ["SortOrder"]
      775 CALL                             R33 2 -1
      776 SETLIST                          R32 R33 -1 [1]
      778 CALL                             R29 3 -1
      779 SETLIST                          R28 R29 -1 [1]
      781 CALL                             R25 3 1
      782 MOVE                             R26 R4
      783 LOADK                            R27 K161 ["> #LeftGradient"]
      784 DUPTABLE                         R28 K165 [{["Size"] = "$TabGradientSize", ["ZIndex"] = 10}]
      785 CALL                             R26 2 1
      786 MOVE                             R27 R4
      787 LOADK                            R28 K166 ["> #RightGradient"]
      788 DUPTABLE                         R29 K169 [{["AnchorPoint"], ["Size"] = "$TabGradientSize", ["Position"], ["ZIndex"] = 10}]
      789 GETIMPORT                        R30 K172 [Vector2.new]
      791 LOADN                            R31 1
      792 LOADN                            R32 0
      793 CALL                             R30 2 1
      794 SETTABLEKS                       R30 R29 K167 ["AnchorPoint"]
      796 GETIMPORT                        R30 K174 [UDim2.fromScale]
      798 LOADN                            R31 1
      799 LOADN                            R32 0
      800 CALL                             R30 2 1
      801 SETTABLEKS                       R30 R29 K168 ["Position"]
      803 CALL                             R27 2 -1
      804 SETLIST                          R24 R25 -1 [1]
      806 CALL                             R21 3 1
      807 MOVE                             R22 R4
      808 LOADK                            R23 K260 ["> #More"]
      809 DUPTABLE                         R24 K263 [{["Visible"] = False}]
      810 CALL                             R22 2 1
      811 MOVE                             R23 R4
      812 LOADK                            R24 K264 [".Compact > #More"]
      813 DUPTABLE                         R25 K265 [{["Visible"] = True}]
      814 CALL                             R23 2 -1
      815 SETLIST                          R18 R19 -1 [1]
      817 CALL                             R15 3 1
      818 MOVE                             R16 R4
      819 LOADK                            R17 K266 [".Component-RibbonButton"]
      820 DUPTABLE                         R18 K270 [{["AutoButtonColor"] = False, ["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone", ["Text"] = ""}]
      821 NEWTABLE                         R19 0 8
      823 MOVE                             R20 R4
      824 LOADK                            R21 K182 [".Small"]
      825 NEWTABLE                         R22 0 0
      827 NEWTABLE                         R23 0 1
      829 MOVE                             R24 R4
      830 LOADK                            R25 K114 ["::UISizeConstraint"]
      831 DUPTABLE                         R26 K272 [{["MaxSize"] = "$RibbonButtonSmallMaxSize"}]
      832 CALL                             R24 2 -1
      833 SETLIST                          R23 R24 -1 [1]
      835 CALL                             R20 3 1
      836 MOVE                             R21 R4
      837 LOADK                            R22 K273 ["> TextLabel"]
      838 DUPTABLE                         R23 K276 [{["BackgroundTransparency"] = "$Transparency100", ["Font"] = "$FontWeight400", ["LayoutOrder"] = 2, ["TextColor3"] = "$SemanticColorContentMuted", ["TextSize"] = "$RibbonButtonLabelTextSize", ["TextTruncate"]}]
      839 GETIMPORT                        R24 K278 [Enum.TextTruncate.AtEnd]
      841 SETTABLEKS                       R24 R23 K214 ["TextTruncate"]
      843 CALL                             R21 2 1
      844 MOVE                             R22 R4
      845 LOADK                            R23 K279 [">> #RibbonToolButtonIcon, >> #ButtonIcon"]
      846 DUPTABLE                         R24 K280 [{["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone", ["LayoutOrder"] = 0}]
      847 NEWTABLE                         R25 0 2
      849 MOVE                             R26 R4
      850 LOADK                            R27 K281 [".Icon-Large"]
      851 DUPTABLE                         R28 K283 [{["Size"] = "$IconLarge"}]
      852 CALL                             R26 2 1
      853 MOVE                             R27 R4
      854 LOADK                            R28 K284 [".Icon-Small"]
      855 DUPTABLE                         R29 K286 [{["Size"] = "$IconSmall"}]
      856 CALL                             R27 2 -1
      857 SETLIST                          R25 R26 -1 [1]
      859 CALL                             R22 3 1
      860 MOVE                             R23 R4
      861 LOADK                            R24 K287 ["> #RibbonTool"]
      862 NEWTABLE                         R25 0 0
      864 NEWTABLE                         R26 0 1
      866 MOVE                             R27 R4
      867 LOADK                            R28 K242 ["::UICorner"]
      868 DUPTABLE                         R29 K289 [{["CornerRadius"] = "$GlobalRadiusXSmall"}]
      869 CALL                             R27 2 -1
      870 SETLIST                          R26 R27 -1 [1]
      872 CALL                             R23 3 1
      873 MOVE                             R24 R4
      874 LOADK                            R25 K222 [".State-Disabled"]
      875 NEWTABLE                         R26 0 0
      877 NEWTABLE                         R27 0 1
      879 MOVE                             R28 R4
      880 LOADK                            R29 K290 [">> #RibbonTool"]
      881 NEWTABLE                         R30 0 0
      883 NEWTABLE                         R31 0 1
      885 MOVE                             R32 R4
      886 LOADK                            R33 K291 ["> #RibbonToolButtonIcon"]
      887 DUPTABLE                         R34 K294 [{["ImageTransparency"] = "$Transparency62"}]
      888 CALL                             R32 2 -1
      889 SETLIST                          R31 R32 -1 [1]
      891 CALL                             R28 3 -1
      892 SETLIST                          R27 R28 -1 [1]
      894 CALL                             R24 3 1
      895 MOVE                             R25 R4
      896 LOADK                            R26 K225 [".State-Default"]
      897 NEWTABLE                         R27 0 0
      899 NEWTABLE                         R28 0 1
      901 MOVE                             R29 R4
      902 LOADK                            R30 K295 ["> #RibbonTool, >> #StateLayer"]
      903 NEWTABLE                         R31 0 0
      905 NEWTABLE                         R32 0 2
      907 MOVE                             R33 R4
      908 LOADK                            R34 K226 [":hover"]
      909 DUPTABLE                         R35 K296 [{["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency", ["BackgroundColor3"] = "$SemanticColorStateLayerHover"}]
      910 CALL                             R33 2 1
      911 MOVE                             R34 R4
      912 LOADK                            R35 K230 [":press"]
      913 DUPTABLE                         R36 K297 [{["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency", ["BackgroundColor3"] = "$SemanticColorStateLayerPress"}]
      914 CALL                             R34 2 -1
      915 SETLIST                          R32 R33 -1 [1]
      917 CALL                             R29 3 -1
      918 SETLIST                          R28 R29 -1 [1]
      920 CALL                             R25 3 1
      921 MOVE                             R26 R4
      922 LOADK                            R27 K218 [".State-Selected"]
      923 NEWTABLE                         R28 0 0
      925 NEWTABLE                         R29 0 1
      927 MOVE                             R30 R4
      928 LOADK                            R31 K290 [">> #RibbonTool"]
      929 DUPTABLE                         R32 K298 [{["BackgroundTransparency"] = "$SemanticColorStatesSelectedTransparency", ["BackgroundColor3"] = "$SemanticColorStatesSelected"}]
      930 CALL                             R30 2 -1
      931 SETLIST                          R29 R30 -1 [1]
      933 CALL                             R26 3 1
      934 MOVE                             R27 R4
      935 LOADK                            R28 K299 ["> Frame #StateLayer"]
      936 NEWTABLE                         R29 0 0
      938 NEWTABLE                         R30 0 2
      940 MOVE                             R31 R4
      941 LOADK                            R32 K300 [".State-Gradient-Hover"]
      942 DUPTABLE                         R33 K302 [{["BackgroundTransparency"] = "$Transparency0"}]
      943 NEWTABLE                         R34 0 1
      945 MOVE                             R35 R4
      946 LOADK                            R36 K303 ["::UIGradient"]
      947 DUPTABLE                         R37 K309 [{["Color"] = "$SemanticColorStateLayerHoverGradient", ["Rotation"] = "$SemanticColorStateLayerHoverGradientRotation", ["Transparency"] = "$SemanticColorStateLayerHoverGradientTransparency"}]
      948 CALL                             R35 2 -1
      949 SETLIST                          R34 R35 -1 [1]
      951 CALL                             R31 3 1
      952 MOVE                             R32 R4
      953 LOADK                            R33 K310 [".State-Gradient-Pressed"]
      954 DUPTABLE                         R34 K302 [{["BackgroundTransparency"] = "$Transparency0"}]
      955 NEWTABLE                         R35 0 1
      957 MOVE                             R36 R4
      958 LOADK                            R37 K303 ["::UIGradient"]
      959 DUPTABLE                         R38 K314 [{["Color"] = "$SemanticColorStateLayerPressGradient", ["Rotation"] = "$SemanticColorStateLayerPressGradientRotation", ["Transparency"] = "$SemanticColorStateLayerPressGradientTransparency"}]
      960 CALL                             R36 2 -1
      961 SETLIST                          R35 R36 -1 [1]
      963 CALL                             R32 3 -1
      964 SETLIST                          R30 R31 -1 [1]
      966 CALL                             R27 3 -1
      967 SETLIST                          R19 R20 -1 [1]
      969 CALL                             R16 3 1
      970 MOVE                             R17 R4
      971 LOADK                            R18 K315 [".Component-CollaboratorRibbon"]
      972 NEWTABLE                         R19 0 0
      974 NEWTABLE                         R20 0 2
      976 MOVE                             R21 R4
      977 LOADK                            R22 K49 ["::UIListLayout"]
      978 DUPTABLE                         R23 K81 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"]}]
      979 GETIMPORT                        R24 K57 [Enum.FillDirection.Horizontal]
      981 SETTABLEKS                       R24 R23 K50 ["FillDirection"]
      983 GETIMPORT                        R24 K59 [Enum.SortOrder.LayoutOrder]
      985 SETTABLEKS                       R24 R23 K53 ["SortOrder"]
      987 CALL                             R21 2 1
      988 MOVE                             R22 R4
      989 LOADK                            R23 K316 ["> #CollaboratorContainer"]
      990 NEWTABLE                         R24 0 0
      992 NEWTABLE                         R25 0 1
      994 MOVE                             R26 R4
      995 LOADK                            R27 K317 [".UnderMax ::UIListLayout"]
      996 DUPTABLE                         R28 K78 [{["FillDirection"], ["Padding"] = "$GlobalSpace50", ["SortOrder"]}]
      997 GETIMPORT                        R29 K57 [Enum.FillDirection.Horizontal]
      999 SETTABLEKS                       R29 R28 K50 ["FillDirection"]
     1001 GETIMPORT                        R29 K59 [Enum.SortOrder.LayoutOrder]
     1003 SETTABLEKS                       R29 R28 K53 ["SortOrder"]
     1005 CALL                             R26 2 -1
     1006 SETLIST                          R25 R26 -1 [1]
     1008 CALL                             R22 3 -1
     1009 SETLIST                          R20 R21 -1 [1]
     1011 CALL                             R17 3 1
     1012 MOVE                             R18 R4
     1013 LOADK                            R19 K318 [".Component-Button"]
     1014 DUPTABLE                         R20 K319 [{["AutoButtonColor"] = False, ["Text"] = "", ["Size"]}]
     1015 GETIMPORT                        R21 K113 [UDim2.fromOffset]
     1017 LOADN                            R22 0
     1018 LOADN                            R23 24
     1019 CALL                             R21 2 1
     1020 SETTABLEKS                       R21 R20 K109 ["Size"]
     1022 NEWTABLE                         R21 0 6
     1024 MOVE                             R22 R4
     1025 LOADK                            R23 K242 ["::UICorner"]
     1026 DUPTABLE                         R24 K289 [{["CornerRadius"] = "$GlobalRadiusXSmall"}]
     1027 CALL                             R22 2 1
     1028 MOVE                             R23 R4
     1029 LOADK                            R24 K320 ["> #StateLayer"]
     1030 NEWTABLE                         R25 0 0
     1032 NEWTABLE                         R26 0 2
     1034 MOVE                             R27 R4
     1035 LOADK                            R28 K321 ["> #ButtonIcon"]
     1036 DUPTABLE                         R29 K322 [{["LayoutOrder"] = 0}]
     1037 NEWTABLE                         R30 0 3
     1039 MOVE                             R31 R4
     1040 LOADK                            R32 K281 [".Icon-Large"]
     1041 DUPTABLE                         R33 K283 [{["Size"] = "$IconLarge"}]
     1042 CALL                             R31 2 1
     1043 MOVE                             R32 R4
     1044 LOADK                            R33 K284 [".Icon-Small"]
     1045 DUPTABLE                         R34 K286 [{["Size"] = "$IconSmall"}]
     1046 CALL                             R32 2 1
     1047 MOVE                             R33 R4
     1048 LOADK                            R34 K323 [".Right"]
     1049 DUPTABLE                         R35 K325 [{["LayoutOrder"] = 3}]
     1050 CALL                             R33 2 -1
     1051 SETLIST                          R30 R31 -1 [1]
     1053 CALL                             R27 3 1
     1054 MOVE                             R28 R4
     1055 LOADK                            R29 K326 ["> #ButtonText"]
     1056 DUPTABLE                         R30 K328 [{["Font"] = "$FontWeight700", ["TextSize"] = "$FontSize75", ["LayoutOrder"] = 2, ["TextColor3"] = "$SemanticColorContentStandard"}]
     1057 NEWTABLE                         R31 0 2
     1059 MOVE                             R32 R4
     1060 LOADK                            R33 K182 [".Small"]
     1061 DUPTABLE                         R34 K329 [{["TextSize"] = "$FontSize50"}]
     1062 CALL                             R32 2 1
     1063 MOVE                             R33 R4
     1064 LOADK                            R34 K330 [".Large"]
     1065 DUPTABLE                         R35 K332 [{["TextSize"] = "$FontSize100"}]
     1066 CALL                             R33 2 -1
     1067 SETLIST                          R31 R32 -1 [1]
     1069 CALL                             R28 3 -1
     1070 SETLIST                          R26 R27 -1 [1]
     1072 CALL                             R23 3 1
     1073 MOVE                             R24 R4
     1074 LOADK                            R25 K222 [".State-Disabled"]
     1075 NEWTABLE                         R26 0 0
     1077 NEWTABLE                         R27 0 2
     1079 MOVE                             R28 R4
     1080 LOADK                            R29 K333 [">> #ButtonIcon"]
     1081 DUPTABLE                         R30 K294 [{["ImageTransparency"] = "$Transparency62"}]
     1082 CALL                             R28 2 1
     1083 MOVE                             R29 R4
     1084 LOADK                            R30 K334 [">> #ButtonText"]
     1085 DUPTABLE                         R31 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     1086 CALL                             R29 2 -1
     1087 SETLIST                          R27 R28 -1 [1]
     1089 CALL                             R24 3 1
     1090 MOVE                             R25 R4
     1091 LOADK                            R26 K225 [".State-Default"]
     1092 NEWTABLE                         R27 0 0
     1094 NEWTABLE                         R28 0 2
     1096 MOVE                             R29 R4
     1097 LOADK                            R30 K335 [":hover > #StateLayer"]
     1098 DUPTABLE                         R31 K296 [{["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency", ["BackgroundColor3"] = "$SemanticColorStateLayerHover"}]
     1099 CALL                             R29 2 1
     1100 MOVE                             R30 R4
     1101 LOADK                            R31 K336 [":press > #StateLayer"]
     1102 DUPTABLE                         R32 K297 [{["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency", ["BackgroundColor3"] = "$SemanticColorStateLayerPress"}]
     1103 CALL                             R30 2 -1
     1104 SETLIST                          R28 R29 -1 [1]
     1106 CALL                             R25 3 1
     1107 MOVE                             R26 R4
     1108 LOADK                            R27 K337 [".Outline"]
     1109 NEWTABLE                         R28 0 0
     1111 NEWTABLE                         R29 0 1
     1113 MOVE                             R30 R4
     1114 LOADK                            R31 K338 ["::UIStroke"]
     1115 DUPTABLE                         R32 K341 [{["ApplyStrokeMode"], ["Color"] = "$SemanticColorDivider", ["Thickness"] = "$BorderMedium", ["Transparency"] = "$SemanticColorDividerTransparency"}]
     1116 GETIMPORT                        R33 K343 [Enum.ApplyStrokeMode.Border]
     1118 SETTABLEKS                       R33 R32 K339 ["ApplyStrokeMode"]
     1120 CALL                             R30 2 -1
     1121 SETLIST                          R29 R30 -1 [1]
     1123 CALL                             R26 3 1
     1124 MOVE                             R27 R4
     1125 LOADK                            R28 K344 [".Primary"]
     1126 DUPTABLE                         R29 K347 [{["BackgroundColor3"] = "$SemanticColorActionSoftEmphasisBackground", ["BackgroundTransparency"] = "$SemanticColorActionSoftEmphasisBackgroundTransparency"}]
     1127 NEWTABLE                         R30 0 2
     1129 MOVE                             R31 R4
     1130 LOADK                            R32 K225 [".State-Default"]
     1131 NEWTABLE                         R33 0 0
     1133 NEWTABLE                         R34 0 2
     1135 MOVE                             R35 R4
     1136 LOADK                            R36 K335 [":hover > #StateLayer"]
     1137 DUPTABLE                         R37 K229 [{["BackgroundColor3"] = "$SemanticColorStateLayerHover", ["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency"}]
     1138 CALL                             R35 2 1
     1139 MOVE                             R36 R4
     1140 LOADK                            R37 K336 [":press > #StateLayer"]
     1141 DUPTABLE                         R38 K233 [{["BackgroundColor3"] = "$SemanticColorStateLayerPress", ["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency"}]
     1142 CALL                             R36 2 -1
     1143 SETLIST                          R34 R35 -1 [1]
     1145 CALL                             R31 3 1
     1146 MOVE                             R32 R4
     1147 LOADK                            R33 K334 [">> #ButtonText"]
     1148 DUPTABLE                         R34 K351 [{["TextColor3"] = "$SemanticColorActionSoftEmphasisForeground", ["TextTransparency"] = "$SemanticColorActionSoftEmphasisForegroundTransparency"}]
     1149 CALL                             R32 2 -1
     1150 SETLIST                          R30 R31 -1 [1]
     1152 CALL                             R27 3 -1
     1153 SETLIST                          R21 R22 -1 [1]
     1155 CALL                             R18 3 1
     1156 MOVE                             R19 R4
     1157 LOADK                            R20 K352 [".Component-RibbonCheckbox"]
     1158 DUPTABLE                         R21 K27 [{["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone"}]
     1159 NEWTABLE                         R22 0 7
     1161 MOVE                             R23 R4
     1162 LOADK                            R24 K353 ["> #CheckboxContainer"]
     1163 DUPTABLE                         R25 K355 [{["AutoButtonColor"] = False, ["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone", ["LayoutOrder"] = 1, ["Text"] = ""}]
     1164 NEWTABLE                         R26 0 2
     1166 MOVE                             R27 R4
     1167 LOADK                            R28 K356 ["> #CheckboxLabel"]
     1168 DUPTABLE                         R29 K357 [{["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone", ["Font"] = "$FontWeight400", ["LayoutOrder"] = 2}]
     1169 CALL                             R27 2 1
     1170 MOVE                             R28 R4
     1171 LOADK                            R29 K358 ["> #CheckboxIcon"]
     1172 DUPTABLE                         R30 K27 [{["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone"}]
     1173 CALL                             R28 2 -1
     1174 SETLIST                          R26 R27 -1 [1]
     1176 CALL                             R23 3 1
     1177 MOVE                             R24 R4
     1178 LOADK                            R25 K359 [".Small, .Medium"]
     1179 NEWTABLE                         R26 0 0
     1181 NEWTABLE                         R27 0 1
     1183 MOVE                             R28 R4
     1184 LOADK                            R29 K353 ["> #CheckboxContainer"]
     1185 NEWTABLE                         R30 0 0
     1187 NEWTABLE                         R31 0 2
     1189 MOVE                             R32 R4
     1190 LOADK                            R33 K49 ["::UIListLayout"]
     1191 DUPTABLE                         R34 K360 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"], ["VerticalAlignment"]}]
     1192 GETIMPORT                        R35 K57 [Enum.FillDirection.Horizontal]
     1194 SETTABLEKS                       R35 R34 K50 ["FillDirection"]
     1196 GETIMPORT                        R35 K59 [Enum.SortOrder.LayoutOrder]
     1198 SETTABLEKS                       R35 R34 K53 ["SortOrder"]
     1200 GETIMPORT                        R35 K193 [Enum.VerticalAlignment.Center]
     1202 SETTABLEKS                       R35 R34 K187 ["VerticalAlignment"]
     1204 CALL                             R32 2 1
     1205 MOVE                             R33 R4
     1206 LOADK                            R34 K358 ["> #CheckboxIcon"]
     1207 DUPTABLE                         R35 K286 [{["Size"] = "$IconSmall"}]
     1208 CALL                             R33 2 -1
     1209 SETLIST                          R31 R32 -1 [1]
     1211 CALL                             R28 3 -1
     1212 SETLIST                          R27 R28 -1 [1]
     1214 CALL                             R24 3 1
     1215 MOVE                             R25 R4
     1216 LOADK                            R26 K182 [".Small"]
     1217 NEWTABLE                         R27 0 0
     1219 NEWTABLE                         R28 0 1
     1221 MOVE                             R29 R4
     1222 LOADK                            R30 K353 ["> #CheckboxContainer"]
     1223 NEWTABLE                         R31 0 0
     1225 NEWTABLE                         R32 0 1
     1227 MOVE                             R33 R4
     1228 LOADK                            R34 K356 ["> #CheckboxLabel"]
     1229 DUPTABLE                         R35 K329 [{["TextSize"] = "$FontSize50"}]
     1230 CALL                             R33 2 -1
     1231 SETLIST                          R32 R33 -1 [1]
     1233 CALL                             R29 3 -1
     1234 SETLIST                          R28 R29 -1 [1]
     1236 CALL                             R25 3 1
     1237 MOVE                             R26 R4
     1238 LOADK                            R27 K361 [".Medium"]
     1239 NEWTABLE                         R28 0 0
     1241 NEWTABLE                         R29 0 1
     1243 MOVE                             R30 R4
     1244 LOADK                            R31 K353 ["> #CheckboxContainer"]
     1245 NEWTABLE                         R32 0 0
     1247 NEWTABLE                         R33 0 1
     1249 MOVE                             R34 R4
     1250 LOADK                            R35 K356 ["> #CheckboxLabel"]
     1251 DUPTABLE                         R36 K362 [{["TextSize"] = "$FontSize75"}]
     1252 CALL                             R34 2 -1
     1253 SETLIST                          R33 R34 -1 [1]
     1255 CALL                             R30 3 -1
     1256 SETLIST                          R29 R30 -1 [1]
     1258 CALL                             R26 3 1
     1259 MOVE                             R27 R4
     1260 LOADK                            R28 K330 [".Large"]
     1261 NEWTABLE                         R29 0 0
     1263 NEWTABLE                         R30 0 1
     1265 MOVE                             R31 R4
     1266 LOADK                            R32 K353 ["> #CheckboxContainer"]
     1267 NEWTABLE                         R33 0 0
     1269 NEWTABLE                         R34 0 3
     1271 MOVE                             R35 R4
     1272 LOADK                            R36 K49 ["::UIListLayout"]
     1273 DUPTABLE                         R37 K363 [{["FillDirection"], ["Padding"] = "$GlobalSpace150", ["SortOrder"], ["VerticalAlignment"]}]
     1274 GETIMPORT                        R38 K57 [Enum.FillDirection.Horizontal]
     1276 SETTABLEKS                       R38 R37 K50 ["FillDirection"]
     1278 GETIMPORT                        R38 K59 [Enum.SortOrder.LayoutOrder]
     1280 SETTABLEKS                       R38 R37 K53 ["SortOrder"]
     1282 GETIMPORT                        R38 K193 [Enum.VerticalAlignment.Center]
     1284 SETTABLEKS                       R38 R37 K187 ["VerticalAlignment"]
     1286 CALL                             R35 2 1
     1287 MOVE                             R36 R4
     1288 LOADK                            R37 K358 ["> #CheckboxIcon"]
     1289 DUPTABLE                         R38 K283 [{["Size"] = "$IconLarge"}]
     1290 CALL                             R36 2 1
     1291 MOVE                             R37 R4
     1292 LOADK                            R38 K356 ["> #CheckboxLabel"]
     1293 DUPTABLE                         R39 K332 [{["TextSize"] = "$FontSize100"}]
     1294 CALL                             R37 2 -1
     1295 SETLIST                          R34 R35 -1 [1]
     1297 CALL                             R31 3 -1
     1298 SETLIST                          R30 R31 -1 [1]
     1300 CALL                             R27 3 1
     1301 MOVE                             R28 R4
     1302 LOADK                            R29 K225 [".State-Default"]
     1303 NEWTABLE                         R30 0 0
     1305 NEWTABLE                         R31 0 4
     1307 MOVE                             R32 R4
     1308 LOADK                            R33 K353 ["> #CheckboxContainer"]
     1309 NEWTABLE                         R34 0 0
     1311 NEWTABLE                         R35 0 2
     1313 MOVE                             R36 R4
     1314 LOADK                            R37 K364 [">> #CheckboxIcon"]
     1315 DUPTABLE                         R38 K367 [{["Image"] = "$CheckboxOffDefault"}]
     1316 CALL                             R36 2 1
     1317 MOVE                             R37 R4
     1318 LOADK                            R38 K368 [">> #CheckboxLabel"]
     1319 DUPTABLE                         R39 K369 [{["TextColor3"] = "$SemanticColorContentStandard"}]
     1320 CALL                             R37 2 -1
     1321 SETLIST                          R35 R36 -1 [1]
     1323 CALL                             R32 3 1
     1324 MOVE                             R33 R4
     1325 LOADK                            R34 K370 [":hover >> #CheckboxIcon"]
     1326 DUPTABLE                         R35 K372 [{["Image"] = "$CheckboxOffHover"}]
     1327 CALL                             R33 2 1
     1328 MOVE                             R34 R4
     1329 LOADK                            R35 K373 [".Checked"]
     1330 NEWTABLE                         R36 0 0
     1332 NEWTABLE                         R37 0 1
     1334 MOVE                             R38 R4
     1335 LOADK                            R39 K353 ["> #CheckboxContainer"]
     1336 NEWTABLE                         R40 0 0
     1338 NEWTABLE                         R41 0 1
     1340 MOVE                             R42 R4
     1341 LOADK                            R43 K358 ["> #CheckboxIcon"]
     1342 DUPTABLE                         R44 K375 [{["Image"] = "$CheckboxCheckedDefault"}]
     1343 CALL                             R42 2 -1
     1344 SETLIST                          R41 R42 -1 [1]
     1346 CALL                             R38 3 -1
     1347 SETLIST                          R37 R38 -1 [1]
     1349 CALL                             R34 3 1
     1350 MOVE                             R35 R4
     1351 LOADK                            R36 K376 [".Indeterminate"]
     1352 NEWTABLE                         R37 0 0
     1354 NEWTABLE                         R38 0 1
     1356 MOVE                             R39 R4
     1357 LOADK                            R40 K353 ["> #CheckboxContainer"]
     1358 NEWTABLE                         R41 0 0
     1360 NEWTABLE                         R42 0 1
     1362 MOVE                             R43 R4
     1363 LOADK                            R44 K358 ["> #CheckboxIcon"]
     1364 DUPTABLE                         R45 K378 [{["Image"] = "$CheckboxMixDefault"}]
     1365 CALL                             R43 2 -1
     1366 SETLIST                          R42 R43 -1 [1]
     1368 CALL                             R39 3 -1
     1369 SETLIST                          R38 R39 -1 [1]
     1371 CALL                             R35 3 -1
     1372 SETLIST                          R31 R32 -1 [1]
     1374 CALL                             R28 3 1
     1375 MOVE                             R29 R4
     1376 LOADK                            R30 K222 [".State-Disabled"]
     1377 NEWTABLE                         R31 0 0
     1379 NEWTABLE                         R32 0 3
     1381 MOVE                             R33 R4
     1382 LOADK                            R34 K353 ["> #CheckboxContainer"]
     1383 NEWTABLE                         R35 0 0
     1385 NEWTABLE                         R36 0 2
     1387 MOVE                             R37 R4
     1388 LOADK                            R38 K358 ["> #CheckboxIcon"]
     1389 DUPTABLE                         R39 K380 [{["Image"] = "$CheckboxOffDisabled"}]
     1390 CALL                             R37 2 1
     1391 MOVE                             R38 R4
     1392 LOADK                            R39 K356 ["> #CheckboxLabel"]
     1393 DUPTABLE                         R40 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     1394 CALL                             R38 2 -1
     1395 SETLIST                          R36 R37 -1 [1]
     1397 CALL                             R33 3 1
     1398 MOVE                             R34 R4
     1399 LOADK                            R35 K373 [".Checked"]
     1400 NEWTABLE                         R36 0 0
     1402 NEWTABLE                         R37 0 1
     1404 MOVE                             R38 R4
     1405 LOADK                            R39 K353 ["> #CheckboxContainer"]
     1406 NEWTABLE                         R40 0 0
     1408 NEWTABLE                         R41 0 1
     1410 MOVE                             R42 R4
     1411 LOADK                            R43 K358 ["> #CheckboxIcon"]
     1412 DUPTABLE                         R44 K382 [{["Image"] = "$CheckboxCheckedDisabled"}]
     1413 CALL                             R42 2 -1
     1414 SETLIST                          R41 R42 -1 [1]
     1416 CALL                             R38 3 -1
     1417 SETLIST                          R37 R38 -1 [1]
     1419 CALL                             R34 3 1
     1420 MOVE                             R35 R4
     1421 LOADK                            R36 K376 [".Indeterminate"]
     1422 NEWTABLE                         R37 0 0
     1424 NEWTABLE                         R38 0 1
     1426 MOVE                             R39 R4
     1427 LOADK                            R40 K353 ["> #CheckboxContainer"]
     1428 NEWTABLE                         R41 0 0
     1430 NEWTABLE                         R42 0 1
     1432 MOVE                             R43 R4
     1433 LOADK                            R44 K358 ["> #CheckboxIcon"]
     1434 DUPTABLE                         R45 K384 [{["Image"] = "$CheckboxMixDisabled"}]
     1435 CALL                             R43 2 -1
     1436 SETLIST                          R42 R43 -1 [1]
     1438 CALL                             R39 3 -1
     1439 SETLIST                          R38 R39 -1 [1]
     1441 CALL                             R35 3 -1
     1442 SETLIST                          R32 R33 -1 [1]
     1444 CALL                             R29 3 -1
     1445 SETLIST                          R22 R23 -1 [1]
     1447 CALL                             R19 3 1
     1448 MOVE                             R20 R4
     1449 LOADK                            R21 K385 [".Component-MenuItem"]
     1450 DUPTABLE                         R22 K386 [{["AutoButtonColor"] = False, ["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["Text"] = ""}]
     1451 NEWTABLE                         R23 0 9
     1453 MOVE                             R24 R4
     1454 LOADK                            R25 K64 ["::UIPadding"]
     1455 DUPTABLE                         R26 K389 [{["PaddingLeft"] = "$MenuItemPaddingHorizontal", ["PaddingRight"] = "$MenuItemPaddingHorizontal", ["PaddingTop"] = "$MenuItemPaddingVertical", ["PaddingBottom"] = "$MenuItemPaddingVertical"}]
     1456 CALL                             R24 2 1
     1457 MOVE                             R25 R4
     1458 LOADK                            R26 K242 ["::UICorner"]
     1459 DUPTABLE                         R27 K289 [{["CornerRadius"] = "$GlobalRadiusXSmall"}]
     1460 CALL                             R25 2 1
     1461 MOVE                             R26 R4
     1462 LOADK                            R27 K390 ["> #Row"]
     1463 NEWTABLE                         R28 0 0
     1465 NEWTABLE                         R29 0 6
     1467 MOVE                             R30 R4
     1468 LOADK                            R31 K49 ["::UIListLayout"]
     1469 DUPTABLE                         R32 K392 [{["FillDirection"], ["Padding"] = "$MenuItemSpacing", ["SortOrder"]}]
     1470 GETIMPORT                        R33 K57 [Enum.FillDirection.Horizontal]
     1472 SETTABLEKS                       R33 R32 K50 ["FillDirection"]
     1474 GETIMPORT                        R33 K59 [Enum.SortOrder.LayoutOrder]
     1476 SETTABLEKS                       R33 R32 K53 ["SortOrder"]
     1478 CALL                             R30 2 1
     1479 MOVE                             R31 R4
     1480 LOADK                            R32 K393 ["> #CheckSpace"]
     1481 DUPTABLE                         R33 K394 [{["LayoutOrder"] = 0, ["Size"] = "$IconSmall"}]
     1482 CALL                             R31 2 1
     1483 MOVE                             R32 R4
     1484 LOADK                            R33 K395 ["> #Check"]
     1485 DUPTABLE                         R34 K396 [{["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["LayoutOrder"] = 0, ["Size"] = "$IconSmall"}]
     1486 CALL                             R32 2 1
     1487 MOVE                             R33 R4
     1488 LOADK                            R34 K397 ["> #Image"]
     1489 DUPTABLE                         R35 K398 [{["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["LayoutOrder"] = 1, ["Size"] = "$IconLarge"}]
     1490 CALL                             R33 2 1
     1491 MOVE                             R34 R4
     1492 LOADK                            R35 K132 ["> #Text"]
     1493 DUPTABLE                         R36 K399 [{["BackgroundTransparency"] = "$Transparency100", ["Font"] = "$FontWeight400", ["TextSize"] = "$FontSize50", ["LayoutOrder"] = 2, ["TextColor3"] = "$SemanticColorContentStandard"}]
     1494 CALL                             R34 2 1
     1495 MOVE                             R35 R4
     1496 LOADK                            R36 K400 ["> #ArrowSpace"]
     1497 DUPTABLE                         R37 K401 [{["LayoutOrder"] = 3, ["Size"] = "$IconSmall"}]
     1498 CALL                             R35 2 -1
     1499 SETLIST                          R29 R30 -1 [1]
     1501 CALL                             R26 3 1
     1502 MOVE                             R27 R4
     1503 LOADK                            R28 K402 ["> #Arrow"]
     1504 DUPTABLE                         R29 K404 [{["AnchorPoint"], ["Position"], ["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["Image"] = "$ArrowRightSmall", ["LayoutOrder"] = 3, ["Size"] = "$IconSmall"}]
     1505 GETIMPORT                        R30 K172 [Vector2.new]
     1507 LOADN                            R31 1
     1508 LOADK                            R32 K405 [0.5]
     1509 CALL                             R30 2 1
     1510 SETTABLEKS                       R30 R29 K167 ["AnchorPoint"]
     1512 GETIMPORT                        R30 K174 [UDim2.fromScale]
     1514 LOADN                            R31 1
     1515 LOADK                            R32 K405 [0.5]
     1516 CALL                             R30 2 1
     1517 SETTABLEKS                       R30 R29 K168 ["Position"]
     1519 CALL                             R27 2 1
     1520 MOVE                             R28 R4
     1521 LOADK                            R29 K406 [".Small > #Row > #Image"]
     1522 DUPTABLE                         R30 K286 [{["Size"] = "$IconSmall"}]
     1523 CALL                             R28 2 1
     1524 MOVE                             R29 R4
     1525 LOADK                            R30 K218 [".State-Selected"]
     1526 DUPTABLE                         R31 K407 [{["BackgroundColor3"] = "$SemanticColorStatesSelected", ["BackgroundTransparency"] = "$SemanticColorStatesSelectedTransparency"}]
     1527 CALL                             R29 2 1
     1528 MOVE                             R30 R4
     1529 LOADK                            R31 K408 [".State-Checked"]
     1530 NEWTABLE                         R32 0 0
     1532 NEWTABLE                         R33 0 1
     1534 MOVE                             R34 R4
     1535 LOADK                            R35 K390 ["> #Row"]
     1536 NEWTABLE                         R36 0 0
     1538 NEWTABLE                         R37 0 1
     1540 MOVE                             R38 R4
     1541 LOADK                            R39 K395 ["> #Check"]
     1542 DUPTABLE                         R40 K410 [{["Image"] = "$Checkmark"}]
     1543 CALL                             R38 2 -1
     1544 SETLIST                          R37 R38 -1 [1]
     1546 CALL                             R34 3 -1
     1547 SETLIST                          R33 R34 -1 [1]
     1549 CALL                             R30 3 1
     1550 MOVE                             R31 R4
     1551 LOADK                            R32 K411 [".State-Default, .State-ActionDisabled"]
     1552 NEWTABLE                         R33 0 0
     1554 NEWTABLE                         R34 0 1
     1556 MOVE                             R35 R4
     1557 LOADK                            R36 K226 [":hover"]
     1558 DUPTABLE                         R37 K414 [{["BackgroundColor3"] = "$SemanticColorStatesHover", ["BackgroundTransparency"] = "$SemanticColorStatesHoverTransparency"}]
     1559 CALL                             R35 2 -1
     1560 SETLIST                          R34 R35 -1 [1]
     1562 CALL                             R31 3 1
     1563 MOVE                             R32 R4
     1564 LOADK                            R33 K222 [".State-Disabled"]
     1565 NEWTABLE                         R34 0 0
     1567 NEWTABLE                         R35 0 1
     1569 MOVE                             R36 R4
     1570 LOADK                            R37 K390 ["> #Row"]
     1571 NEWTABLE                         R38 0 0
     1573 NEWTABLE                         R39 0 2
     1575 MOVE                             R40 R4
     1576 LOADK                            R41 K415 ["> #Image, > #Check"]
     1577 DUPTABLE                         R42 K294 [{["ImageTransparency"] = "$Transparency62"}]
     1578 CALL                             R40 2 1
     1579 MOVE                             R41 R4
     1580 LOADK                            R42 K132 ["> #Text"]
     1581 DUPTABLE                         R43 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     1582 CALL                             R41 2 -1
     1583 SETLIST                          R39 R40 -1 [1]
     1585 CALL                             R36 3 -1
     1586 SETLIST                          R35 R36 -1 [1]
     1588 CALL                             R32 3 -1
     1589 SETLIST                          R23 R24 -1 [1]
     1591 CALL                             R20 3 1
     1592 MOVE                             R21 R4
     1593 LOADK                            R22 K416 [".Component-RibbonSpinboxLeftIcon"]
     1594 NEWTABLE                         R23 0 0
     1596 NEWTABLE                         R24 0 1
     1598 MOVE                             R25 R4
     1599 LOADK                            R26 K222 [".State-Disabled"]
     1600 DUPTABLE                         R27 K294 [{["ImageTransparency"] = "$Transparency62"}]
     1601 CALL                             R25 2 -1
     1602 SETLIST                          R24 R25 -1 [1]
     1604 CALL                             R21 3 1
     1605 MOVE                             R22 R4
     1606 LOADK                            R23 K417 [".Component-RibbonSpinboxWrapper"]
     1607 NEWTABLE                         R24 0 0
     1609 NEWTABLE                         R25 0 1
     1611 MOVE                             R26 R4
     1612 LOADK                            R27 K64 ["::UIPadding"]
     1613 DUPTABLE                         R28 K419 [{["PaddingLeft"] = "$GlobalSpace25", ["PaddingTop"] = "$GlobalSpace25", ["PaddingBottom"] = "$GlobalSpace25"}]
     1614 CALL                             R26 2 -1
     1615 SETLIST                          R25 R26 -1 [1]
     1617 CALL                             R22 3 1
     1618 MOVE                             R23 R4
     1619 LOADK                            R24 K420 [".Component-RibbonSpinbox"]
     1620 NEWTABLE                         R25 0 0
     1622 NEWTABLE                         R26 0 7
     1624 MOVE                             R27 R4
     1625 LOADK                            R28 K338 ["::UIStroke"]
     1626 DUPTABLE                         R29 K421 [{["Thickness"] = "$BorderNone"}]
     1627 CALL                             R27 2 1
     1628 MOVE                             R28 R4
     1629 LOADK                            R29 K242 ["::UICorner"]
     1630 DUPTABLE                         R30 K423 [{["CornerRadius"] = "$SpinboxCornerRadius"}]
     1631 CALL                             R28 2 1
     1632 MOVE                             R29 R4
     1633 LOADK                            R30 K424 [">> TextBox"]
     1634 DUPTABLE                         R31 K425 [{["TextSize"] = "$FontSize50", ["TextXAlignment"], ["TextTruncate"]}]
     1635 GETIMPORT                        R32 K138 [Enum.TextXAlignment.Left]
     1637 SETTABLEKS                       R32 R31 K135 ["TextXAlignment"]
     1639 GETIMPORT                        R32 K217 [Enum.TextTruncate.SplitWord]
     1641 SETTABLEKS                       R32 R31 K214 ["TextTruncate"]
     1643 NEWTABLE                         R32 0 1
     1645 MOVE                             R33 R4
     1646 LOADK                            R34 K64 ["::UIPadding"]
     1647 DUPTABLE                         R35 K426 [{["PaddingLeft"] = "$GlobalSpace50", ["PaddingRight"] = "$GlobalSpace50"}]
     1648 CALL                             R33 2 -1
     1649 SETLIST                          R32 R33 -1 [1]
     1651 CALL                             R29 3 1
     1652 MOVE                             R30 R4
     1653 LOADK                            R31 K225 [".State-Default"]
     1654 DUPTABLE                         R32 K429 [{["BackgroundColor3"] = "$SemanticColorComponentInputFill", ["BackgroundTransparency"] = "$SemanticColorComponentInputFillTransparency"}]
     1655 NEWTABLE                         R33 0 1
     1657 MOVE                             R34 R4
     1658 LOADK                            R35 K424 [">> TextBox"]
     1659 DUPTABLE                         R36 K430 [{["TextColor3"] = "$SemanticColorContentMuted"}]
     1660 CALL                             R34 2 -1
     1661 SETLIST                          R33 R34 -1 [1]
     1663 CALL                             R30 3 1
     1664 MOVE                             R31 R4
     1665 LOADK                            R32 K431 [".State-Focus"]
     1666 NEWTABLE                         R33 0 0
     1668 NEWTABLE                         R34 0 2
     1670 MOVE                             R35 R4
     1671 LOADK                            R36 K338 ["::UIStroke"]
     1672 DUPTABLE                         R37 K433 [{["ApplyStrokeMode"], ["Color"] = "$SemanticColorFocusBorderPrimaryBrand", ["Thickness"] = "$BorderMedium"}]
     1673 GETIMPORT                        R38 K343 [Enum.ApplyStrokeMode.Border]
     1675 SETTABLEKS                       R38 R37 K339 ["ApplyStrokeMode"]
     1677 CALL                             R35 2 1
     1678 MOVE                             R36 R4
     1679 LOADK                            R37 K424 [">> TextBox"]
     1680 DUPTABLE                         R38 K369 [{["TextColor3"] = "$SemanticColorContentStandard"}]
     1681 CALL                             R36 2 -1
     1682 SETLIST                          R34 R35 -1 [1]
     1684 CALL                             R31 3 1
     1685 MOVE                             R32 R4
     1686 LOADK                            R33 K434 [".State-Default :hover"]
     1687 DUPTABLE                         R34 K437 [{["BackgroundColor3"] = "$SemanticColorComponentInputHover", ["BackgroundTransparency"] = "$SemanticColorComponentInputHoverTransparency"}]
     1688 NEWTABLE                         R35 0 1
     1690 MOVE                             R36 R4
     1691 LOADK                            R37 K424 [">> TextBox"]
     1692 DUPTABLE                         R38 K369 [{["TextColor3"] = "$SemanticColorContentStandard"}]
     1693 CALL                             R36 2 -1
     1694 SETLIST                          R35 R36 -1 [1]
     1696 CALL                             R32 3 1
     1697 MOVE                             R33 R4
     1698 LOADK                            R34 K222 [".State-Disabled"]
     1699 DUPTABLE                         R35 K429 [{["BackgroundColor3"] = "$SemanticColorComponentInputFill", ["BackgroundTransparency"] = "$SemanticColorComponentInputFillTransparency"}]
     1700 NEWTABLE                         R36 0 1
     1702 MOVE                             R37 R4
     1703 LOADK                            R38 K424 [">> TextBox"]
     1704 DUPTABLE                         R39 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     1705 CALL                             R37 2 -1
     1706 SETLIST                          R36 R37 -1 [1]
     1708 CALL                             R33 3 -1
     1709 SETLIST                          R26 R27 -1 [1]
     1711 CALL                             R23 3 1
     1712 SETLIST                          R7 R8 16 [17]
     1714 MOVE                             R8 R4
     1715 LOADK                            R9 K438 [".Component-RibbonSpinboxController"]
     1716 NEWTABLE                         R10 0 0
     1718 NEWTABLE                         R11 0 3
     1720 MOVE                             R12 R4
     1721 LOADK                            R13 K439 ["> TextButton"]
     1722 DUPTABLE                         R14 K110 [{"Size"}]
     1723 GETIMPORT                        R15 K113 [UDim2.fromOffset]
     1725 LOADN                            R16 16
     1726 LOADN                            R17 8
     1727 CALL                             R15 2 1
     1728 SETTABLEKS                       R15 R14 K109 ["Size"]
     1730 NEWTABLE                         R15 0 1
     1732 MOVE                             R16 R4
     1733 LOADK                            R17 K440 [">> #LeftIcon"]
     1734 DUPTABLE                         R18 K110 [{"Size"}]
     1735 GETIMPORT                        R19 K113 [UDim2.fromOffset]
     1737 LOADN                            R20 16
     1738 LOADN                            R21 8
     1739 CALL                             R19 2 1
     1740 SETTABLEKS                       R19 R18 K109 ["Size"]
     1742 CALL                             R16 2 -1
     1743 SETLIST                          R15 R16 -1 [1]
     1745 CALL                             R12 3 1
     1746 MOVE                             R13 R4
     1747 LOADK                            R14 K225 [".State-Default"]
     1748 NEWTABLE                         R15 0 0
     1750 NEWTABLE                         R16 0 2
     1752 MOVE                             R17 R4
     1753 LOADK                            R18 K441 ["> .ControlUp"]
     1754 NEWTABLE                         R19 0 0
     1756 NEWTABLE                         R20 0 3
     1758 MOVE                             R21 R4
     1759 LOADK                            R22 K442 [".State-Default >> ImageLabel"]
     1760 DUPTABLE                         R23 K444 [{["Image"] = "$SpinboxControllerUpDefault"}]
     1761 CALL                             R21 2 1
     1762 MOVE                             R22 R4
     1763 LOADK                            R23 K445 [".State-Default :hover >> ImageLabel"]
     1764 DUPTABLE                         R24 K447 [{["Image"] = "$SpinboxControllerUpHover"}]
     1765 CALL                             R22 2 1
     1766 MOVE                             R23 R4
     1767 LOADK                            R24 K448 [".State-Disabled >> ImageLabel"]
     1768 DUPTABLE                         R25 K450 [{["Image"] = "$SpinboxControllerUpDisabled"}]
     1769 CALL                             R23 2 -1
     1770 SETLIST                          R20 R21 -1 [1]
     1772 CALL                             R17 3 1
     1773 MOVE                             R18 R4
     1774 LOADK                            R19 K451 ["> .ControlDown"]
     1775 NEWTABLE                         R20 0 0
     1777 NEWTABLE                         R21 0 3
     1779 MOVE                             R22 R4
     1780 LOADK                            R23 K442 [".State-Default >> ImageLabel"]
     1781 DUPTABLE                         R24 K453 [{["Image"] = "$SpinboxControllerDownDefault"}]
     1782 CALL                             R22 2 1
     1783 MOVE                             R23 R4
     1784 LOADK                            R24 K445 [".State-Default :hover >> ImageLabel"]
     1785 DUPTABLE                         R25 K455 [{["Image"] = "$SpinboxControllerDownHover"}]
     1786 CALL                             R23 2 1
     1787 MOVE                             R24 R4
     1788 LOADK                            R25 K448 [".State-Disabled >> ImageLabel"]
     1789 DUPTABLE                         R26 K457 [{["Image"] = "$SpinboxControllerDownDisabled"}]
     1790 CALL                             R24 2 -1
     1791 SETLIST                          R21 R22 -1 [1]
     1793 CALL                             R18 3 -1
     1794 SETLIST                          R16 R17 -1 [1]
     1796 CALL                             R13 3 1
     1797 MOVE                             R14 R4
     1798 LOADK                            R15 K222 [".State-Disabled"]
     1799 NEWTABLE                         R16 0 0
     1801 NEWTABLE                         R17 0 2
     1803 MOVE                             R18 R4
     1804 LOADK                            R19 K441 ["> .ControlUp"]
     1805 NEWTABLE                         R20 0 0
     1807 NEWTABLE                         R21 0 1
     1809 MOVE                             R22 R4
     1810 LOADK                            R23 K458 [">> ImageLabel"]
     1811 DUPTABLE                         R24 K450 [{["Image"] = "$SpinboxControllerUpDisabled"}]
     1812 CALL                             R22 2 -1
     1813 SETLIST                          R21 R22 -1 [1]
     1815 CALL                             R18 3 1
     1816 MOVE                             R19 R4
     1817 LOADK                            R20 K451 ["> .ControlDown"]
     1818 NEWTABLE                         R21 0 0
     1820 NEWTABLE                         R22 0 1
     1822 MOVE                             R23 R4
     1823 LOADK                            R24 K458 [">> ImageLabel"]
     1824 DUPTABLE                         R25 K457 [{["Image"] = "$SpinboxControllerDownDisabled"}]
     1825 CALL                             R23 2 -1
     1826 SETLIST                          R22 R23 -1 [1]
     1828 CALL                             R19 3 -1
     1829 SETLIST                          R17 R18 -1 [1]
     1831 CALL                             R14 3 -1
     1832 SETLIST                          R11 R12 -1 [1]
     1834 CALL                             R8 3 1
     1835 MOVE                             R9 R4
     1836 LOADK                            R10 K459 [".Component-RibbonSegmentedButton"]
     1837 DUPTABLE                         R11 K460 [{["BackgroundTransparency"] = "$Transparency100"}]
     1838 NEWTABLE                         R12 0 3
     1840 MOVE                             R13 R4
     1841 LOADK                            R14 K461 [":: UICorner"]
     1842 DUPTABLE                         R15 K289 [{["CornerRadius"] = "$GlobalRadiusXSmall"}]
     1843 CALL                             R13 2 1
     1844 MOVE                             R14 R4
     1845 LOADK                            R15 K462 [":: UIStroke"]
     1846 DUPTABLE                         R16 K341 [{["ApplyStrokeMode"], ["Color"] = "$SemanticColorDivider", ["Thickness"] = "$BorderMedium", ["Transparency"] = "$SemanticColorDividerTransparency"}]
     1847 GETIMPORT                        R17 K343 [Enum.ApplyStrokeMode.Border]
     1849 SETTABLEKS                       R17 R16 K339 ["ApplyStrokeMode"]
     1851 CALL                             R14 2 1
     1852 MOVE                             R15 R4
     1853 LOADK                            R16 K463 ["> CanvasGroup"]
     1854 DUPTABLE                         R17 K460 [{["BackgroundTransparency"] = "$Transparency100"}]
     1855 NEWTABLE                         R18 0 4
     1857 MOVE                             R19 R4
     1858 LOADK                            R20 K461 [":: UICorner"]
     1859 DUPTABLE                         R21 K289 [{["CornerRadius"] = "$GlobalRadiusXSmall"}]
     1860 CALL                             R19 2 1
     1861 MOVE                             R20 R4
     1862 LOADK                            R21 K464 ["> Frame .StateLayer"]
     1863 DUPTABLE                         R22 K27 [{["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone"}]
     1864 NEWTABLE                         R23 0 2
     1866 MOVE                             R24 R4
     1867 LOADK                            R25 K226 [":hover"]
     1868 DUPTABLE                         R26 K229 [{["BackgroundColor3"] = "$SemanticColorStateLayerHover", ["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency"}]
     1869 CALL                             R24 2 1
     1870 MOVE                             R25 R4
     1871 LOADK                            R26 K465 [".State-Pressed"]
     1872 DUPTABLE                         R27 K233 [{["BackgroundColor3"] = "$SemanticColorStateLayerPress", ["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency"}]
     1873 CALL                             R25 2 -1
     1874 SETLIST                          R23 R24 -1 [1]
     1876 CALL                             R20 3 1
     1877 MOVE                             R21 R4
     1878 LOADK                            R22 K466 ["> Frame > TextButton"]
     1879 DUPTABLE                         R23 K467 [{["Size"], ["TextSize"] = "$FontSize50", ["Font"] = "$FontWeight600", ["AutoButtonColor"] = False, ["BorderSizePixel"] = "$BorderNone"}]
     1880 GETIMPORT                        R24 K113 [UDim2.fromOffset]
     1882 LOADN                            R25 82
     1883 LOADN                            R26 24
     1884 CALL                             R24 2 1
     1885 SETTABLEKS                       R24 R23 K109 ["Size"]
     1887 NEWTABLE                         R24 0 3
     1889 MOVE                             R25 R4
     1890 LOADK                            R26 K64 ["::UIPadding"]
     1891 DUPTABLE                         R27 K468 [{["PaddingLeft"] = "$GlobalSpace150", ["PaddingRight"] = "$GlobalSpace150"}]
     1892 CALL                             R25 2 1
     1893 MOVE                             R26 R4
     1894 LOADK                            R27 K225 [".State-Default"]
     1895 DUPTABLE                         R28 K469 [{["BackgroundTransparency"] = "$Transparency100", ["TextColor3"] = "$SemanticColorContentMuted"}]
     1896 CALL                             R26 2 1
     1897 MOVE                             R27 R4
     1898 LOADK                            R28 K218 [".State-Selected"]
     1899 DUPTABLE                         R29 K221 [{["BackgroundColor3"] = "$SemanticColorStatesSelected", ["BackgroundTransparency"] = "$SemanticColorStatesSelectedTransparency", ["TextColor3"] = "$SemanticColorContentStandard"}]
     1900 CALL                             R27 2 -1
     1901 SETLIST                          R24 R25 -1 [1]
     1903 CALL                             R21 3 1
     1904 MOVE                             R22 R4
     1905 LOADK                            R23 K470 ["> Frame > Frame"]
     1906 DUPTABLE                         R24 K471 [{["BackgroundColor3"] = "$SemanticColorDivider", ["BackgroundTransparency"] = "$SemanticColorDividerTransparency", ["BorderSizePixel"] = "$BorderNone", ["Size"] = "$SmallSeparator"}]
     1907 CALL                             R22 2 -1
     1908 SETLIST                          R18 R19 -1 [1]
     1910 CALL                             R15 3 -1
     1911 SETLIST                          R12 R13 -1 [1]
     1913 CALL                             R9 3 1
     1914 MOVE                             R10 R4
     1915 LOADK                            R11 K472 [".Role-ManageTabsWrapper"]
     1916 NEWTABLE                         R12 0 0
     1918 NEWTABLE                         R13 0 4
     1920 MOVE                             R14 R4
     1921 LOADK                            R15 K49 ["::UIListLayout"]
     1922 DUPTABLE                         R16 K81 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"]}]
     1923 GETIMPORT                        R17 K72 [Enum.FillDirection.Vertical]
     1925 SETTABLEKS                       R17 R16 K50 ["FillDirection"]
     1927 GETIMPORT                        R17 K59 [Enum.SortOrder.LayoutOrder]
     1929 SETTABLEKS                       R17 R16 K53 ["SortOrder"]
     1931 CALL                             R14 2 1
     1932 MOVE                             R15 R4
     1933 LOADK                            R16 K64 ["::UIPadding"]
     1934 DUPTABLE                         R17 K473 [{["PaddingLeft"] = "$GlobalSpace150", ["PaddingRight"] = "$GlobalSpace150", ["PaddingTop"] = "$GlobalSpace100", ["PaddingBottom"] = "$GlobalSpace100"}]
     1935 CALL                             R15 2 1
     1936 MOVE                             R16 R4
     1937 LOADK                            R17 K474 ["> #Buttons"]
     1938 NEWTABLE                         R18 0 0
     1940 NEWTABLE                         R19 0 2
     1942 MOVE                             R20 R4
     1943 LOADK                            R21 K49 ["::UIListLayout"]
     1944 DUPTABLE                         R22 K81 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"]}]
     1945 GETIMPORT                        R23 K57 [Enum.FillDirection.Horizontal]
     1947 SETTABLEKS                       R23 R22 K50 ["FillDirection"]
     1949 GETIMPORT                        R23 K59 [Enum.SortOrder.LayoutOrder]
     1951 SETTABLEKS                       R23 R22 K53 ["SortOrder"]
     1953 CALL                             R20 2 1
     1954 MOVE                             R21 R4
     1955 LOADK                            R22 K177 ["> Frame"]
     1956 NEWTABLE                         R23 0 0
     1958 NEWTABLE                         R24 0 1
     1960 MOVE                             R25 R4
     1961 LOADK                            R26 K475 ["> #Divider"]
     1962 DUPTABLE                         R27 K471 [{["BackgroundColor3"] = "$SemanticColorDivider", ["BackgroundTransparency"] = "$SemanticColorDividerTransparency", ["BorderSizePixel"] = "$BorderNone", ["Size"] = "$SmallSeparator"}]
     1963 CALL                             R25 2 -1
     1964 SETLIST                          R24 R25 -1 [1]
     1966 CALL                             R21 3 -1
     1967 SETLIST                          R19 R20 -1 [1]
     1969 CALL                             R16 3 1
     1970 MOVE                             R17 R4
     1971 LOADK                            R18 K476 ["> .Role-TabLocation"]
     1972 NEWTABLE                         R19 0 0
     1974 NEWTABLE                         R20 0 1
     1976 MOVE                             R21 R4
     1977 LOADK                            R22 K125 ["> #Spacer"]
     1978 NEWTABLE                         R23 0 0
     1980 NEWTABLE                         R24 0 1
     1982 MOVE                             R25 R4
     1983 LOADK                            R26 K126 ["::UIFlexItem"]
     1984 DUPTABLE                         R27 K128 [{"FlexMode"}]
     1985 GETIMPORT                        R28 K131 [Enum.UIFlexMode.Fill]
     1987 SETTABLEKS                       R28 R27 K127 ["FlexMode"]
     1989 CALL                             R25 2 -1
     1990 SETLIST                          R24 R25 -1 [1]
     1992 CALL                             R21 3 -1
     1993 SETLIST                          R20 R21 -1 [1]
     1995 CALL                             R17 3 -1
     1996 SETLIST                          R13 R14 -1 [1]
     1998 CALL                             R10 3 1
     1999 MOVE                             R11 R4
     2000 LOADK                            R12 K477 [".Component-RibbonToggle"]
     2001 NEWTABLE                         R13 0 0
     2003 NEWTABLE                         R14 0 2
     2005 MOVE                             R15 R4
     2006 LOADK                            R16 K49 ["::UIListLayout"]
     2007 DUPTABLE                         R17 K480 [{["FillDirection"], ["HorizontalAlignment"], ["SortOrder"], ["VerticalAlignment"], ["Padding"] = "$RibbonToggleSpacing"}]
     2008 GETIMPORT                        R18 K57 [Enum.FillDirection.Horizontal]
     2010 SETTABLEKS                       R18 R17 K50 ["FillDirection"]
     2012 GETIMPORT                        R18 K481 [Enum.HorizontalAlignment.Left]
     2014 SETTABLEKS                       R18 R17 K478 ["HorizontalAlignment"]
     2016 GETIMPORT                        R18 K59 [Enum.SortOrder.LayoutOrder]
     2018 SETTABLEKS                       R18 R17 K53 ["SortOrder"]
     2020 GETIMPORT                        R18 K193 [Enum.VerticalAlignment.Center]
     2022 SETTABLEKS                       R18 R17 K187 ["VerticalAlignment"]
     2024 CALL                             R15 2 1
     2025 MOVE                             R16 R4
     2026 LOADK                            R17 K273 ["> TextLabel"]
     2027 DUPTABLE                         R18 K483 [{["BackgroundTransparency"] = "$Transparency100", ["Font"] = "$FontWeight400", ["TextSize"] = "$ToggleControlFontSize", ["LayoutOrder"] = 0, ["TextColor3"] = "$SemanticColorContentStandard"}]
     2028 CALL                             R16 2 -1
     2029 SETLIST                          R14 R15 -1 [1]
     2031 CALL                             R11 3 1
     2032 MOVE                             R12 R4
     2033 LOADK                            R13 K484 [".Component-Toggle"]
     2034 DUPTABLE                         R14 K485 [{["BackgroundColor3"], ["BackgroundTransparency"] = "$Transparency0", ["Size"]}]
     2035 GETIMPORT                        R15 K488 [Color3.fromHex]
     2037 LOADK                            R16 K489 ["#3F4046"]
     2038 CALL                             R15 1 1
     2039 SETTABLEKS                       R15 R14 K29 ["BackgroundColor3"]
     2041 GETIMPORT                        R15 K113 [UDim2.fromOffset]
     2043 LOADN                            R16 40
     2044 LOADN                            R17 24
     2045 CALL                             R15 2 1
     2046 SETTABLEKS                       R15 R14 K109 ["Size"]
     2048 NEWTABLE                         R15 0 7
     2050 MOVE                             R16 R4
     2051 LOADK                            R17 K242 ["::UICorner"]
     2052 DUPTABLE                         R18 K491 [{["CornerRadius"] = "$GlobalRadiusCircle"}]
     2053 CALL                             R16 2 1
     2054 MOVE                             R17 R4
     2055 LOADK                            R18 K64 ["::UIPadding"]
     2056 DUPTABLE                         R19 K492 [{["PaddingBottom"] = "$GlobalSpace25", ["PaddingLeft"] = "$GlobalSpace25", ["PaddingRight"] = "$GlobalSpace25", ["PaddingTop"] = "$GlobalSpace25"}]
     2057 CALL                             R17 2 1
     2058 MOVE                             R18 R4
     2059 LOADK                            R19 K49 ["::UIListLayout"]
     2060 DUPTABLE                         R20 K493 [{"FillDirection", "HorizontalAlignment", "SortOrder", "VerticalAlignment"}]
     2061 GETIMPORT                        R21 K72 [Enum.FillDirection.Vertical]
     2063 SETTABLEKS                       R21 R20 K50 ["FillDirection"]
     2065 GETIMPORT                        R21 K481 [Enum.HorizontalAlignment.Left]
     2067 SETTABLEKS                       R21 R20 K478 ["HorizontalAlignment"]
     2069 GETIMPORT                        R21 K59 [Enum.SortOrder.LayoutOrder]
     2071 SETTABLEKS                       R21 R20 K53 ["SortOrder"]
     2073 GETIMPORT                        R21 K193 [Enum.VerticalAlignment.Center]
     2075 SETTABLEKS                       R21 R20 K187 ["VerticalAlignment"]
     2077 CALL                             R18 2 1
     2078 MOVE                             R19 R4
     2079 LOADK                            R20 K177 ["> Frame"]
     2080 DUPTABLE                         R21 K495 [{["BackgroundColor3"] = "$White", ["Size"]}]
     2081 GETIMPORT                        R22 K113 [UDim2.fromOffset]
     2083 LOADN                            R23 20
     2084 LOADN                            R24 20
     2085 CALL                             R22 2 1
     2086 SETTABLEKS                       R22 R21 K109 ["Size"]
     2088 NEWTABLE                         R22 0 1
     2090 MOVE                             R23 R4
     2091 LOADK                            R24 K242 ["::UICorner"]
     2092 DUPTABLE                         R25 K491 [{["CornerRadius"] = "$GlobalRadiusCircle"}]
     2093 CALL                             R23 2 -1
     2094 SETLIST                          R22 R23 -1 [1]
     2096 CALL                             R19 3 1
     2097 MOVE                             R21 R3
     2098 CALL                             R21 0 1
     2099 JUMPIFNOT                        R21 ; [+18]
     2100 MOVE                             R20 R4
     2101 LOADK                            R21 K225 [".State-Default"]
     2102 NEWTABLE                         R22 0 0
     2104 NEWTABLE                         R23 0 2
     2106 MOVE                             R24 R4
     2107 LOADK                            R25 K226 [":hover"]
     2108 DUPTABLE                         R26 K496 [{["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency"}]
     2109 CALL                             R24 2 1
     2110 MOVE                             R25 R4
     2111 LOADK                            R26 K230 [":press"]
     2112 DUPTABLE                         R27 K497 [{["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency"}]
     2113 CALL                             R25 2 -1
     2114 SETLIST                          R23 R24 -1 [1]
     2116 CALL                             R20 3 1
     2117 JUMP                             ; [+5]
     2118 MOVE                             R20 R4
     2119 LOADK                            R21 K225 [".State-Default"]
     2120 NEWTABLE                         R22 0 0
     2122 CALL                             R20 2 1
     2123 MOVE                             R22 R3
     2124 CALL                             R22 0 1
     2125 JUMPIFNOT                        R22 ; [+31]
     2126 MOVE                             R21 R4
     2127 LOADK                            R22 K218 [".State-Selected"]
     2128 DUPTABLE                         R23 K498 [{"BackgroundColor3"}]
     2129 GETIMPORT                        R24 K488 [Color3.fromHex]
     2131 LOADK                            R25 K499 ["#48D149"]
     2132 CALL                             R24 1 1
     2133 SETTABLEKS                       R24 R23 K29 ["BackgroundColor3"]
     2135 NEWTABLE                         R24 0 3
     2137 MOVE                             R25 R4
     2138 LOADK                            R26 K49 ["::UIListLayout"]
     2139 DUPTABLE                         R27 K500 [{"HorizontalAlignment"}]
     2140 GETIMPORT                        R28 K502 [Enum.HorizontalAlignment.Right]
     2142 SETTABLEKS                       R28 R27 K478 ["HorizontalAlignment"]
     2144 CALL                             R25 2 1
     2145 MOVE                             R26 R4
     2146 LOADK                            R27 K226 [":hover"]
     2147 DUPTABLE                         R28 K496 [{["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency"}]
     2148 CALL                             R26 2 1
     2149 MOVE                             R27 R4
     2150 LOADK                            R28 K230 [":press"]
     2151 DUPTABLE                         R29 K497 [{["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency"}]
     2152 CALL                             R27 2 -1
     2153 SETLIST                          R24 R25 -1 [1]
     2155 CALL                             R21 3 1
     2156 JUMP                             ; [+22]
     2157 MOVE                             R21 R4
     2158 LOADK                            R22 K218 [".State-Selected"]
     2159 DUPTABLE                         R23 K498 [{"BackgroundColor3"}]
     2160 GETIMPORT                        R24 K488 [Color3.fromHex]
     2162 LOADK                            R25 K499 ["#48D149"]
     2163 CALL                             R24 1 1
     2164 SETTABLEKS                       R24 R23 K29 ["BackgroundColor3"]
     2166 NEWTABLE                         R24 0 1
     2168 MOVE                             R25 R4
     2169 LOADK                            R26 K49 ["::UIListLayout"]
     2170 DUPTABLE                         R27 K500 [{"HorizontalAlignment"}]
     2171 GETIMPORT                        R28 K502 [Enum.HorizontalAlignment.Right]
     2173 SETTABLEKS                       R28 R27 K478 ["HorizontalAlignment"]
     2175 CALL                             R25 2 -1
     2176 SETLIST                          R24 R25 -1 [1]
     2178 CALL                             R21 3 1
     2179 MOVE                             R22 R4
     2180 LOADK                            R23 K222 [".State-Disabled"]
     2181 DUPTABLE                         R24 K504 [{["BackgroundTransparency"] = "$Transparency50"}]
     2182 NEWTABLE                         R25 0 1
     2184 MOVE                             R26 R4
     2185 LOADK                            R27 K177 ["> Frame"]
     2186 DUPTABLE                         R28 K504 [{["BackgroundTransparency"] = "$Transparency50"}]
     2187 CALL                             R26 2 -1
     2188 SETLIST                          R25 R26 -1 [1]
     2190 CALL                             R22 3 -1
     2191 SETLIST                          R15 R16 -1 [1]
     2193 CALL                             R12 3 1
     2194 MOVE                             R13 R4
     2195 LOADK                            R14 K505 [".Component-RibbonSelectInput"]
     2196 DUPTABLE                         R15 K319 [{["AutoButtonColor"] = False, ["Text"] = "", ["Size"]}]
     2197 GETIMPORT                        R16 K113 [UDim2.fromOffset]
     2199 LOADN                            R17 85
     2200 LOADN                            R18 24
     2201 CALL                             R16 2 1
     2202 SETTABLEKS                       R16 R15 K109 ["Size"]
     2204 NEWTABLE                         R16 0 13
     2206 MOVE                             R17 R4
     2207 LOADK                            R18 K242 ["::UICorner"]
     2208 DUPTABLE                         R19 K507 [{["CornerRadius"] = "$SelectInputCornerRadius"}]
     2209 CALL                             R17 2 1
     2210 MOVE                             R18 R4
     2211 LOADK                            R19 K508 [".Size-Large"]
     2212 DUPTABLE                         R20 K110 [{"Size"}]
     2213 GETIMPORT                        R21 K113 [UDim2.fromOffset]
     2215 LOADN                            R22 120
     2216 LOADN                            R23 24
     2217 CALL                             R21 2 1
     2218 SETTABLEKS                       R21 R20 K109 ["Size"]
     2220 CALL                             R18 2 1
     2221 MOVE                             R19 R4
     2222 LOADK                            R20 K49 ["::UIListLayout"]
     2223 DUPTABLE                         R21 K509 [{"HorizontalFlex"}]
     2224 GETIMPORT                        R22 K510 [Enum.UIFlexAlignment.Fill]
     2226 SETTABLEKS                       R22 R21 K186 ["HorizontalFlex"]
     2228 CALL                             R19 2 1
     2229 MOVE                             R20 R4
     2230 LOADK                            R21 K64 ["::UIPadding"]
     2231 DUPTABLE                         R22 K515 [{["PaddingLeft"] = "$SelectInputPaddingLeft", ["PaddingRight"] = "$SelectInputPaddingRight", ["PaddingTop"] = "$SelectInputPaddingTop", ["PaddingBottom"] = "$SelectInputPaddingBottom"}]
     2232 CALL                             R20 2 1
     2233 MOVE                             R21 R4
     2234 LOADK                            R22 K516 ["> #Value"]
     2235 NEWTABLE                         R23 0 0
     2237 NEWTABLE                         R24 0 1
     2239 MOVE                             R25 R4
     2240 LOADK                            R26 K49 ["::UIListLayout"]
     2241 DUPTABLE                         R27 K517 [{"HorizontalFlex", "FillDirection", "SortOrder"}]
     2242 GETIMPORT                        R28 K510 [Enum.UIFlexAlignment.Fill]
     2244 SETTABLEKS                       R28 R27 K186 ["HorizontalFlex"]
     2246 GETIMPORT                        R28 K57 [Enum.FillDirection.Horizontal]
     2248 SETTABLEKS                       R28 R27 K50 ["FillDirection"]
     2250 GETIMPORT                        R28 K59 [Enum.SortOrder.LayoutOrder]
     2252 SETTABLEKS                       R28 R27 K53 ["SortOrder"]
     2254 CALL                             R25 2 -1
     2255 SETLIST                          R24 R25 -1 [1]
     2257 CALL                             R21 3 1
     2258 MOVE                             R22 R4
     2259 LOADK                            R23 K458 [">> ImageLabel"]
     2260 DUPTABLE                         R24 K286 [{["Size"] = "$IconSmall"}]
     2261 NEWTABLE                         R25 0 1
     2263 MOVE                             R26 R4
     2264 LOADK                            R27 K126 ["::UIFlexItem"]
     2265 DUPTABLE                         R28 K519 [{["FlexMode"], ["ShrinkRation"] = 0}]
     2266 GETIMPORT                        R29 K253 [Enum.UIFlexMode.Custom]
     2268 SETTABLEKS                       R29 R28 K127 ["FlexMode"]
     2270 CALL                             R26 2 -1
     2271 SETLIST                          R25 R26 -1 [1]
     2273 CALL                             R22 3 1
     2274 MOVE                             R23 R4
     2275 LOADK                            R24 K520 [">> #Icon"]
     2276 DUPTABLE                         R25 K322 [{["LayoutOrder"] = 0}]
     2277 NEWTABLE                         R26 0 1
     2279 MOVE                             R27 R4
     2280 LOADK                            R28 K323 [".Right"]
     2281 DUPTABLE                         R29 K325 [{["LayoutOrder"] = 3}]
     2282 CALL                             R27 2 -1
     2283 SETLIST                          R26 R27 -1 [1]
     2285 CALL                             R23 3 1
     2286 MOVE                             R24 R4
     2287 LOADK                            R25 K521 ["> #DropdownIcon"]
     2288 DUPTABLE                         R26 K524 [{["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["Image"] = "$DropDownArrowDown", ["LayoutOrder"] = 4}]
     2289 NEWTABLE                         R27 0 1
     2291 MOVE                             R28 R4
     2292 LOADK                            R29 K525 [".Icon-Up"]
     2293 DUPTABLE                         R30 K527 [{["Image"] = "$DropDownArrowUp"}]
     2294 CALL                             R28 2 -1
     2295 SETLIST                          R27 R28 -1 [1]
     2297 CALL                             R24 3 1
     2298 MOVE                             R25 R4
     2299 LOADK                            R26 K528 [">> #Text"]
     2300 DUPTABLE                         R27 K529 [{["Font"] = "$FontWeight400", ["TextSize"] = "$FontSize50", ["TextColor3"] = "$SemanticColorContentStandard", ["TextTruncate"], ["TextXAlignment"], ["LayoutOrder"] = 2}]
     2301 GETIMPORT                        R28 K278 [Enum.TextTruncate.AtEnd]
     2303 SETTABLEKS                       R28 R27 K214 ["TextTruncate"]
     2305 GETIMPORT                        R28 K138 [Enum.TextXAlignment.Left]
     2307 SETTABLEKS                       R28 R27 K135 ["TextXAlignment"]
     2309 CALL                             R25 2 1
     2310 MOVE                             R26 R4
     2311 LOADK                            R27 K225 [".State-Default"]
     2312 DUPTABLE                         R28 K429 [{["BackgroundColor3"] = "$SemanticColorComponentInputFill", ["BackgroundTransparency"] = "$SemanticColorComponentInputFillTransparency"}]
     2313 NEWTABLE                         R29 0 1
     2315 MOVE                             R30 R4
     2316 LOADK                            R31 K520 [">> #Icon"]
     2317 DUPTABLE                         R32 K531 [{["ImageTransparency"] = "$Transparency40"}]
     2318 CALL                             R30 2 -1
     2319 SETLIST                          R29 R30 -1 [1]
     2321 CALL                             R26 3 1
     2322 MOVE                             R27 R4
     2323 LOADK                            R28 K532 [".State-Default:hover"]
     2324 DUPTABLE                         R29 K437 [{["BackgroundColor3"] = "$SemanticColorComponentInputHover", ["BackgroundTransparency"] = "$SemanticColorComponentInputHoverTransparency"}]
     2325 NEWTABLE                         R30 0 1
     2327 MOVE                             R31 R4
     2328 LOADK                            R32 K520 [">> #Icon"]
     2329 DUPTABLE                         R33 K533 [{["ImageTransparency"] = "$Transparency0"}]
     2330 CALL                             R31 2 -1
     2331 SETLIST                          R30 R31 -1 [1]
     2333 CALL                             R27 3 1
     2334 MOVE                             R28 R4
     2335 LOADK                            R29 K431 [".State-Focus"]
     2336 NEWTABLE                         R30 0 0
     2338 NEWTABLE                         R31 0 2
     2340 MOVE                             R32 R4
     2341 LOADK                            R33 K338 ["::UIStroke"]
     2342 DUPTABLE                         R34 K433 [{["ApplyStrokeMode"], ["Color"] = "$SemanticColorFocusBorderPrimaryBrand", ["Thickness"] = "$BorderMedium"}]
     2343 GETIMPORT                        R35 K343 [Enum.ApplyStrokeMode.Border]
     2345 SETTABLEKS                       R35 R34 K339 ["ApplyStrokeMode"]
     2347 CALL                             R32 2 1
     2348 MOVE                             R33 R4
     2349 LOADK                            R34 K520 [">> #Icon"]
     2350 DUPTABLE                         R35 K533 [{["ImageTransparency"] = "$Transparency0"}]
     2351 CALL                             R33 2 -1
     2352 SETLIST                          R31 R32 -1 [1]
     2354 CALL                             R28 3 1
     2355 MOVE                             R29 R4
     2356 LOADK                            R30 K222 [".State-Disabled"]
     2357 DUPTABLE                         R31 K429 [{["BackgroundColor3"] = "$SemanticColorComponentInputFill", ["BackgroundTransparency"] = "$SemanticColorComponentInputFillTransparency"}]
     2358 NEWTABLE                         R32 0 2
     2360 MOVE                             R33 R4
     2361 LOADK                            R34 K528 [">> #Text"]
     2362 DUPTABLE                         R35 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     2363 CALL                             R33 2 1
     2364 MOVE                             R34 R4
     2365 LOADK                            R35 K534 [">> #Icon, >> #DropdownIcon"]
     2366 DUPTABLE                         R36 K294 [{["ImageTransparency"] = "$Transparency62"}]
     2367 CALL                             R34 2 -1
     2368 SETLIST                          R32 R33 -1 [1]
     2370 CALL                             R29 3 -1
     2371 SETLIST                          R16 R17 -1 [1]
     2373 CALL                             R13 3 -1
     2374 SETLIST                          R7 R8 -1 [33]
     2376 MOVE                             R8 R5
     2377 LOADK                            R9 K535 ["Ribbon"]
     2378 MOVE                             R10 R7
     2379 DUPTABLE                         R11 K541 [{"SpinboxDefaultSize", "SpinboxWithIconSize", "SpinboxShortSize", "Size", "SizeDense", "SliderSize"}]
     2380 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2382 MOVE                             R13 R6
     2383 LOADN                            R14 20
     2384 CALL                             R12 2 1
     2385 SETTABLEKS                       R12 R11 K536 ["SpinboxDefaultSize"]
     2387 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2389 ADDK                             R13 R6 K164 [10]
     2390 LOADN                            R14 20
     2391 CALL                             R12 2 1
     2392 SETTABLEKS                       R12 R11 K537 ["SpinboxWithIconSize"]
     2394 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2396 LOADN                            R14 14
     2397 SUB                              R13 R6 R14
     2398 LOADN                            R14 20
     2399 CALL                             R12 2 1
     2400 SETTABLEKS                       R12 R11 K538 ["SpinboxShortSize"]
     2402 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2404 LOADN                            R13 90
     2405 LOADN                            R14 24
     2406 CALL                             R12 2 1
     2407 SETTABLEKS                       R12 R11 K109 ["Size"]
     2409 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2411 LOADN                            R13 90
     2412 LOADN                            R14 20
     2413 CALL                             R12 2 1
     2414 SETTABLEKS                       R12 R11 K539 ["SizeDense"]
     2416 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2418 LOADN                            R13 180
     2419 LOADN                            R14 24
     2420 CALL                             R12 2 1
     2421 SETTABLEKS                       R12 R11 K540 ["SliderSize"]
     2423 CALL                             R8 3 -1
     2424 RETURN                           R8 -1
