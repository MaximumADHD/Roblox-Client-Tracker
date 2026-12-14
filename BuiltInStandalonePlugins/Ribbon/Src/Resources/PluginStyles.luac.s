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
     1451 NEWTABLE                         R23 0 13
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
     1465 NEWTABLE                         R29 0 7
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
     1498 CALL                             R35 2 1
     1499 MOVE                             R36 R4
     1500 LOADK                            R37 K402 ["> #SecondarySpace"]
     1501 DUPTABLE                         R38 K404 [{["BackgroundTransparency"] = "$Transparency100", ["Font"] = "$FontWeight400", ["TextSize"] = "$FontSize50", ["TextTransparency"] = "$Transparency100", ["LayoutOrder"] = 4}]
     1502 NEWTABLE                         R39 0 1
     1504 MOVE                             R40 R4
     1505 LOADK                            R41 K64 ["::UIPadding"]
     1506 DUPTABLE                         R42 K405 [{["PaddingLeft"] = "$GlobalSpace50"}]
     1507 CALL                             R40 2 -1
     1508 SETLIST                          R39 R40 -1 [1]
     1510 CALL                             R36 3 -1
     1511 SETLIST                          R29 R30 -1 [1]
     1513 CALL                             R26 3 1
     1514 MOVE                             R27 R4
     1515 LOADK                            R28 K406 ["> #Trailing"]
     1516 DUPTABLE                         R29 K407 [{["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = "$Transparency100"}]
     1517 GETIMPORT                        R30 K172 [Vector2.new]
     1519 LOADN                            R31 1
     1520 LOADK                            R32 K408 [0.5]
     1521 CALL                             R30 2 1
     1522 SETTABLEKS                       R30 R29 K167 ["AnchorPoint"]
     1524 GETIMPORT                        R30 K174 [UDim2.fromScale]
     1526 LOADN                            R31 1
     1527 LOADK                            R32 K408 [0.5]
     1528 CALL                             R30 2 1
     1529 SETTABLEKS                       R30 R29 K168 ["Position"]
     1531 NEWTABLE                         R30 0 2
     1533 MOVE                             R31 R4
     1534 LOADK                            R32 K409 ["> #Secondary"]
     1535 DUPTABLE                         R33 K410 [{["BackgroundTransparency"] = "$Transparency100", ["Font"] = "$FontWeight400", ["TextSize"] = "$FontSize50", ["TextColor3"] = "$SemanticColorContentMuted", ["LayoutOrder"] = 1}]
     1536 CALL                             R31 2 1
     1537 MOVE                             R32 R4
     1538 LOADK                            R33 K411 ["> #Arrow"]
     1539 DUPTABLE                         R34 K413 [{["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["Image"] = "$ArrowRightSmall", ["LayoutOrder"] = 2, ["Size"] = "$IconSmall"}]
     1540 CALL                             R32 2 -1
     1541 SETLIST                          R30 R31 -1 [1]
     1543 CALL                             R27 3 1
     1544 MOVE                             R28 R4
     1545 LOADK                            R29 K414 [".State-Disabled > #Trailing > #Secondary"]
     1546 DUPTABLE                         R30 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     1547 CALL                             R28 2 1
     1548 MOVE                             R29 R4
     1549 LOADK                            R30 K415 [".Has-SecondaryText > #Row"]
     1550 NEWTABLE                         R31 0 0
     1552 NEWTABLE                         R32 0 2
     1554 MOVE                             R33 R4
     1555 LOADK                            R34 K132 ["> #Text"]
     1556 DUPTABLE                         R35 K416 [{"TextTruncate"}]
     1557 GETIMPORT                        R36 K278 [Enum.TextTruncate.AtEnd]
     1559 SETTABLEKS                       R36 R35 K214 ["TextTruncate"]
     1561 NEWTABLE                         R36 0 1
     1563 MOVE                             R37 R4
     1564 LOADK                            R38 K114 ["::UISizeConstraint"]
     1565 DUPTABLE                         R39 K417 [{"MaxSize"}]
     1566 GETIMPORT                        R40 K172 [Vector2.new]
     1568 LOADN                            R41 280
     1569 LOADK                            R42 K418 [Infinity]
     1570 CALL                             R40 2 1
     1571 SETTABLEKS                       R40 R39 K115 ["MaxSize"]
     1573 CALL                             R37 2 -1
     1574 SETLIST                          R36 R37 -1 [1]
     1576 CALL                             R33 3 1
     1577 MOVE                             R34 R4
     1578 LOADK                            R35 K419 ["> #SecondarySpace ::UISizeConstraint"]
     1579 DUPTABLE                         R36 K420 [{"MinSize"}]
     1580 GETIMPORT                        R37 K172 [Vector2.new]
     1582 LOADN                            R38 44
     1583 LOADN                            R39 0
     1584 CALL                             R37 2 1
     1585 SETTABLEKS                       R37 R36 K238 ["MinSize"]
     1587 CALL                             R34 2 -1
     1588 SETLIST                          R32 R33 -1 [1]
     1590 CALL                             R29 3 1
     1591 MOVE                             R30 R4
     1592 LOADK                            R31 K421 [".Header > #Row > #Text"]
     1593 DUPTABLE                         R32 K423 [{["TextSize"] = "$FontSize25", ["TextColor3"] = "$SemanticColorContentMuted"}]
     1594 CALL                             R30 2 1
     1595 MOVE                             R31 R4
     1596 LOADK                            R32 K411 ["> #Arrow"]
     1597 DUPTABLE                         R33 K424 [{["AnchorPoint"], ["Position"], ["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["Image"] = "$ArrowRightSmall", ["LayoutOrder"] = 3, ["Size"] = "$IconSmall"}]
     1598 GETIMPORT                        R34 K172 [Vector2.new]
     1600 LOADN                            R35 1
     1601 LOADK                            R36 K408 [0.5]
     1602 CALL                             R34 2 1
     1603 SETTABLEKS                       R34 R33 K167 ["AnchorPoint"]
     1605 GETIMPORT                        R34 K174 [UDim2.fromScale]
     1607 LOADN                            R35 1
     1608 LOADK                            R36 K408 [0.5]
     1609 CALL                             R34 2 1
     1610 SETTABLEKS                       R34 R33 K168 ["Position"]
     1612 CALL                             R31 2 1
     1613 MOVE                             R32 R4
     1614 LOADK                            R33 K425 [".Small > #Row > #Image"]
     1615 DUPTABLE                         R34 K286 [{["Size"] = "$IconSmall"}]
     1616 CALL                             R32 2 1
     1617 MOVE                             R33 R4
     1618 LOADK                            R34 K218 [".State-Selected"]
     1619 DUPTABLE                         R35 K426 [{["BackgroundColor3"] = "$SemanticColorStatesSelected", ["BackgroundTransparency"] = "$SemanticColorStatesSelectedTransparency"}]
     1620 CALL                             R33 2 1
     1621 MOVE                             R34 R4
     1622 LOADK                            R35 K427 [".State-Checked"]
     1623 NEWTABLE                         R36 0 0
     1625 NEWTABLE                         R37 0 1
     1627 MOVE                             R38 R4
     1628 LOADK                            R39 K390 ["> #Row"]
     1629 NEWTABLE                         R40 0 0
     1631 NEWTABLE                         R41 0 1
     1633 MOVE                             R42 R4
     1634 LOADK                            R43 K395 ["> #Check"]
     1635 DUPTABLE                         R44 K429 [{["Image"] = "$Checkmark"}]
     1636 CALL                             R42 2 -1
     1637 SETLIST                          R41 R42 -1 [1]
     1639 CALL                             R38 3 -1
     1640 SETLIST                          R37 R38 -1 [1]
     1642 CALL                             R34 3 1
     1643 MOVE                             R35 R4
     1644 LOADK                            R36 K430 [".State-Default, .State-ActionDisabled"]
     1645 NEWTABLE                         R37 0 0
     1647 NEWTABLE                         R38 0 1
     1649 MOVE                             R39 R4
     1650 LOADK                            R40 K226 [":hover"]
     1651 DUPTABLE                         R41 K433 [{["BackgroundColor3"] = "$SemanticColorStatesHover", ["BackgroundTransparency"] = "$SemanticColorStatesHoverTransparency"}]
     1652 CALL                             R39 2 -1
     1653 SETLIST                          R38 R39 -1 [1]
     1655 CALL                             R35 3 1
     1656 MOVE                             R36 R4
     1657 LOADK                            R37 K222 [".State-Disabled"]
     1658 NEWTABLE                         R38 0 0
     1660 NEWTABLE                         R39 0 1
     1662 MOVE                             R40 R4
     1663 LOADK                            R41 K390 ["> #Row"]
     1664 NEWTABLE                         R42 0 0
     1666 NEWTABLE                         R43 0 2
     1668 MOVE                             R44 R4
     1669 LOADK                            R45 K434 ["> #Image, > #Check"]
     1670 DUPTABLE                         R46 K294 [{["ImageTransparency"] = "$Transparency62"}]
     1671 CALL                             R44 2 1
     1672 MOVE                             R45 R4
     1673 LOADK                            R46 K132 ["> #Text"]
     1674 DUPTABLE                         R47 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     1675 CALL                             R45 2 -1
     1676 SETLIST                          R43 R44 -1 [1]
     1678 CALL                             R40 3 -1
     1679 SETLIST                          R39 R40 -1 [1]
     1681 CALL                             R36 3 -1
     1682 SETLIST                          R23 R24 -1 [1]
     1684 CALL                             R20 3 1
     1685 MOVE                             R21 R4
     1686 LOADK                            R22 K435 [".Component-RibbonSpinboxLeftIcon"]
     1687 NEWTABLE                         R23 0 0
     1689 NEWTABLE                         R24 0 1
     1691 MOVE                             R25 R4
     1692 LOADK                            R26 K222 [".State-Disabled"]
     1693 DUPTABLE                         R27 K294 [{["ImageTransparency"] = "$Transparency62"}]
     1694 CALL                             R25 2 -1
     1695 SETLIST                          R24 R25 -1 [1]
     1697 CALL                             R21 3 1
     1698 MOVE                             R22 R4
     1699 LOADK                            R23 K436 [".Component-RibbonSpinboxWrapper"]
     1700 NEWTABLE                         R24 0 0
     1702 NEWTABLE                         R25 0 1
     1704 MOVE                             R26 R4
     1705 LOADK                            R27 K64 ["::UIPadding"]
     1706 DUPTABLE                         R28 K438 [{["PaddingLeft"] = "$GlobalSpace25", ["PaddingTop"] = "$GlobalSpace25", ["PaddingBottom"] = "$GlobalSpace25"}]
     1707 CALL                             R26 2 -1
     1708 SETLIST                          R25 R26 -1 [1]
     1710 CALL                             R22 3 1
     1711 MOVE                             R23 R4
     1712 LOADK                            R24 K439 [".Component-RibbonSpinbox"]
     1713 NEWTABLE                         R25 0 0
     1715 NEWTABLE                         R26 0 7
     1717 MOVE                             R27 R4
     1718 LOADK                            R28 K338 ["::UIStroke"]
     1719 DUPTABLE                         R29 K440 [{["Thickness"] = "$BorderNone"}]
     1720 CALL                             R27 2 1
     1721 MOVE                             R28 R4
     1722 LOADK                            R29 K242 ["::UICorner"]
     1723 DUPTABLE                         R30 K442 [{["CornerRadius"] = "$SpinboxCornerRadius"}]
     1724 CALL                             R28 2 1
     1725 MOVE                             R29 R4
     1726 LOADK                            R30 K443 [">> TextBox"]
     1727 DUPTABLE                         R31 K444 [{["TextSize"] = "$FontSize50", ["TextXAlignment"], ["TextTruncate"]}]
     1728 GETIMPORT                        R32 K138 [Enum.TextXAlignment.Left]
     1730 SETTABLEKS                       R32 R31 K135 ["TextXAlignment"]
     1732 GETIMPORT                        R32 K217 [Enum.TextTruncate.SplitWord]
     1734 SETTABLEKS                       R32 R31 K214 ["TextTruncate"]
     1736 NEWTABLE                         R32 0 1
     1738 MOVE                             R33 R4
     1739 LOADK                            R34 K64 ["::UIPadding"]
     1740 DUPTABLE                         R35 K445 [{["PaddingLeft"] = "$GlobalSpace50", ["PaddingRight"] = "$GlobalSpace50"}]
     1741 CALL                             R33 2 -1
     1742 SETLIST                          R32 R33 -1 [1]
     1744 CALL                             R29 3 1
     1745 MOVE                             R30 R4
     1746 LOADK                            R31 K225 [".State-Default"]
     1747 DUPTABLE                         R32 K448 [{["BackgroundColor3"] = "$SemanticColorComponentInputFill", ["BackgroundTransparency"] = "$SemanticColorComponentInputFillTransparency"}]
     1748 NEWTABLE                         R33 0 1
     1750 MOVE                             R34 R4
     1751 LOADK                            R35 K443 [">> TextBox"]
     1752 DUPTABLE                         R36 K449 [{["TextColor3"] = "$SemanticColorContentMuted"}]
     1753 CALL                             R34 2 -1
     1754 SETLIST                          R33 R34 -1 [1]
     1756 CALL                             R30 3 1
     1757 MOVE                             R31 R4
     1758 LOADK                            R32 K450 [".State-Focus"]
     1759 NEWTABLE                         R33 0 0
     1761 NEWTABLE                         R34 0 2
     1763 MOVE                             R35 R4
     1764 LOADK                            R36 K338 ["::UIStroke"]
     1765 DUPTABLE                         R37 K452 [{["ApplyStrokeMode"], ["Color"] = "$SemanticColorFocusBorderPrimaryBrand", ["Thickness"] = "$BorderMedium"}]
     1766 GETIMPORT                        R38 K343 [Enum.ApplyStrokeMode.Border]
     1768 SETTABLEKS                       R38 R37 K339 ["ApplyStrokeMode"]
     1770 CALL                             R35 2 1
     1771 MOVE                             R36 R4
     1772 LOADK                            R37 K443 [">> TextBox"]
     1773 DUPTABLE                         R38 K369 [{["TextColor3"] = "$SemanticColorContentStandard"}]
     1774 CALL                             R36 2 -1
     1775 SETLIST                          R34 R35 -1 [1]
     1777 CALL                             R31 3 1
     1778 MOVE                             R32 R4
     1779 LOADK                            R33 K453 [".State-Default :hover"]
     1780 DUPTABLE                         R34 K456 [{["BackgroundColor3"] = "$SemanticColorComponentInputHover", ["BackgroundTransparency"] = "$SemanticColorComponentInputHoverTransparency"}]
     1781 NEWTABLE                         R35 0 1
     1783 MOVE                             R36 R4
     1784 LOADK                            R37 K443 [">> TextBox"]
     1785 DUPTABLE                         R38 K369 [{["TextColor3"] = "$SemanticColorContentStandard"}]
     1786 CALL                             R36 2 -1
     1787 SETLIST                          R35 R36 -1 [1]
     1789 CALL                             R32 3 1
     1790 MOVE                             R33 R4
     1791 LOADK                            R34 K222 [".State-Disabled"]
     1792 DUPTABLE                         R35 K448 [{["BackgroundColor3"] = "$SemanticColorComponentInputFill", ["BackgroundTransparency"] = "$SemanticColorComponentInputFillTransparency"}]
     1793 NEWTABLE                         R36 0 1
     1795 MOVE                             R37 R4
     1796 LOADK                            R38 K443 [">> TextBox"]
     1797 DUPTABLE                         R39 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     1798 CALL                             R37 2 -1
     1799 SETLIST                          R36 R37 -1 [1]
     1801 CALL                             R33 3 -1
     1802 SETLIST                          R26 R27 -1 [1]
     1804 CALL                             R23 3 1
     1805 SETLIST                          R7 R8 16 [17]
     1807 MOVE                             R8 R4
     1808 LOADK                            R9 K457 [".Component-RibbonSpinboxController"]
     1809 NEWTABLE                         R10 0 0
     1811 NEWTABLE                         R11 0 3
     1813 MOVE                             R12 R4
     1814 LOADK                            R13 K458 ["> TextButton"]
     1815 DUPTABLE                         R14 K110 [{"Size"}]
     1816 GETIMPORT                        R15 K113 [UDim2.fromOffset]
     1818 LOADN                            R16 16
     1819 LOADN                            R17 8
     1820 CALL                             R15 2 1
     1821 SETTABLEKS                       R15 R14 K109 ["Size"]
     1823 NEWTABLE                         R15 0 1
     1825 MOVE                             R16 R4
     1826 LOADK                            R17 K459 [">> #LeftIcon"]
     1827 DUPTABLE                         R18 K110 [{"Size"}]
     1828 GETIMPORT                        R19 K113 [UDim2.fromOffset]
     1830 LOADN                            R20 16
     1831 LOADN                            R21 8
     1832 CALL                             R19 2 1
     1833 SETTABLEKS                       R19 R18 K109 ["Size"]
     1835 CALL                             R16 2 -1
     1836 SETLIST                          R15 R16 -1 [1]
     1838 CALL                             R12 3 1
     1839 MOVE                             R13 R4
     1840 LOADK                            R14 K225 [".State-Default"]
     1841 NEWTABLE                         R15 0 0
     1843 NEWTABLE                         R16 0 2
     1845 MOVE                             R17 R4
     1846 LOADK                            R18 K460 ["> .ControlUp"]
     1847 NEWTABLE                         R19 0 0
     1849 NEWTABLE                         R20 0 3
     1851 MOVE                             R21 R4
     1852 LOADK                            R22 K461 [".State-Default >> ImageLabel"]
     1853 DUPTABLE                         R23 K463 [{["Image"] = "$SpinboxControllerUpDefault"}]
     1854 CALL                             R21 2 1
     1855 MOVE                             R22 R4
     1856 LOADK                            R23 K464 [".State-Default :hover >> ImageLabel"]
     1857 DUPTABLE                         R24 K466 [{["Image"] = "$SpinboxControllerUpHover"}]
     1858 CALL                             R22 2 1
     1859 MOVE                             R23 R4
     1860 LOADK                            R24 K467 [".State-Disabled >> ImageLabel"]
     1861 DUPTABLE                         R25 K469 [{["Image"] = "$SpinboxControllerUpDisabled"}]
     1862 CALL                             R23 2 -1
     1863 SETLIST                          R20 R21 -1 [1]
     1865 CALL                             R17 3 1
     1866 MOVE                             R18 R4
     1867 LOADK                            R19 K470 ["> .ControlDown"]
     1868 NEWTABLE                         R20 0 0
     1870 NEWTABLE                         R21 0 3
     1872 MOVE                             R22 R4
     1873 LOADK                            R23 K461 [".State-Default >> ImageLabel"]
     1874 DUPTABLE                         R24 K472 [{["Image"] = "$SpinboxControllerDownDefault"}]
     1875 CALL                             R22 2 1
     1876 MOVE                             R23 R4
     1877 LOADK                            R24 K464 [".State-Default :hover >> ImageLabel"]
     1878 DUPTABLE                         R25 K474 [{["Image"] = "$SpinboxControllerDownHover"}]
     1879 CALL                             R23 2 1
     1880 MOVE                             R24 R4
     1881 LOADK                            R25 K467 [".State-Disabled >> ImageLabel"]
     1882 DUPTABLE                         R26 K476 [{["Image"] = "$SpinboxControllerDownDisabled"}]
     1883 CALL                             R24 2 -1
     1884 SETLIST                          R21 R22 -1 [1]
     1886 CALL                             R18 3 -1
     1887 SETLIST                          R16 R17 -1 [1]
     1889 CALL                             R13 3 1
     1890 MOVE                             R14 R4
     1891 LOADK                            R15 K222 [".State-Disabled"]
     1892 NEWTABLE                         R16 0 0
     1894 NEWTABLE                         R17 0 2
     1896 MOVE                             R18 R4
     1897 LOADK                            R19 K460 ["> .ControlUp"]
     1898 NEWTABLE                         R20 0 0
     1900 NEWTABLE                         R21 0 1
     1902 MOVE                             R22 R4
     1903 LOADK                            R23 K477 [">> ImageLabel"]
     1904 DUPTABLE                         R24 K469 [{["Image"] = "$SpinboxControllerUpDisabled"}]
     1905 CALL                             R22 2 -1
     1906 SETLIST                          R21 R22 -1 [1]
     1908 CALL                             R18 3 1
     1909 MOVE                             R19 R4
     1910 LOADK                            R20 K470 ["> .ControlDown"]
     1911 NEWTABLE                         R21 0 0
     1913 NEWTABLE                         R22 0 1
     1915 MOVE                             R23 R4
     1916 LOADK                            R24 K477 [">> ImageLabel"]
     1917 DUPTABLE                         R25 K476 [{["Image"] = "$SpinboxControllerDownDisabled"}]
     1918 CALL                             R23 2 -1
     1919 SETLIST                          R22 R23 -1 [1]
     1921 CALL                             R19 3 -1
     1922 SETLIST                          R17 R18 -1 [1]
     1924 CALL                             R14 3 -1
     1925 SETLIST                          R11 R12 -1 [1]
     1927 CALL                             R8 3 1
     1928 MOVE                             R9 R4
     1929 LOADK                            R10 K478 [".Component-RibbonSegmentedButton"]
     1930 DUPTABLE                         R11 K479 [{["BackgroundTransparency"] = "$Transparency100"}]
     1931 NEWTABLE                         R12 0 3
     1933 MOVE                             R13 R4
     1934 LOADK                            R14 K480 [":: UICorner"]
     1935 DUPTABLE                         R15 K289 [{["CornerRadius"] = "$GlobalRadiusXSmall"}]
     1936 CALL                             R13 2 1
     1937 MOVE                             R14 R4
     1938 LOADK                            R15 K481 [":: UIStroke"]
     1939 DUPTABLE                         R16 K341 [{["ApplyStrokeMode"], ["Color"] = "$SemanticColorDivider", ["Thickness"] = "$BorderMedium", ["Transparency"] = "$SemanticColorDividerTransparency"}]
     1940 GETIMPORT                        R17 K343 [Enum.ApplyStrokeMode.Border]
     1942 SETTABLEKS                       R17 R16 K339 ["ApplyStrokeMode"]
     1944 CALL                             R14 2 1
     1945 MOVE                             R15 R4
     1946 LOADK                            R16 K482 ["> CanvasGroup"]
     1947 DUPTABLE                         R17 K479 [{["BackgroundTransparency"] = "$Transparency100"}]
     1948 NEWTABLE                         R18 0 4
     1950 MOVE                             R19 R4
     1951 LOADK                            R20 K480 [":: UICorner"]
     1952 DUPTABLE                         R21 K289 [{["CornerRadius"] = "$GlobalRadiusXSmall"}]
     1953 CALL                             R19 2 1
     1954 MOVE                             R20 R4
     1955 LOADK                            R21 K483 ["> Frame .StateLayer"]
     1956 DUPTABLE                         R22 K27 [{["BackgroundTransparency"] = "$Transparency100", ["BorderSizePixel"] = "$BorderNone"}]
     1957 NEWTABLE                         R23 0 2
     1959 MOVE                             R24 R4
     1960 LOADK                            R25 K226 [":hover"]
     1961 DUPTABLE                         R26 K229 [{["BackgroundColor3"] = "$SemanticColorStateLayerHover", ["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency"}]
     1962 CALL                             R24 2 1
     1963 MOVE                             R25 R4
     1964 LOADK                            R26 K484 [".State-Pressed"]
     1965 DUPTABLE                         R27 K233 [{["BackgroundColor3"] = "$SemanticColorStateLayerPress", ["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency"}]
     1966 CALL                             R25 2 -1
     1967 SETLIST                          R23 R24 -1 [1]
     1969 CALL                             R20 3 1
     1970 MOVE                             R21 R4
     1971 LOADK                            R22 K485 ["> Frame > TextButton"]
     1972 DUPTABLE                         R23 K486 [{["Size"], ["TextSize"] = "$FontSize50", ["Font"] = "$FontWeight600", ["AutoButtonColor"] = False, ["BorderSizePixel"] = "$BorderNone"}]
     1973 GETIMPORT                        R24 K113 [UDim2.fromOffset]
     1975 LOADN                            R25 82
     1976 LOADN                            R26 24
     1977 CALL                             R24 2 1
     1978 SETTABLEKS                       R24 R23 K109 ["Size"]
     1980 NEWTABLE                         R24 0 3
     1982 MOVE                             R25 R4
     1983 LOADK                            R26 K64 ["::UIPadding"]
     1984 DUPTABLE                         R27 K487 [{["PaddingLeft"] = "$GlobalSpace150", ["PaddingRight"] = "$GlobalSpace150"}]
     1985 CALL                             R25 2 1
     1986 MOVE                             R26 R4
     1987 LOADK                            R27 K225 [".State-Default"]
     1988 DUPTABLE                         R28 K488 [{["BackgroundTransparency"] = "$Transparency100", ["TextColor3"] = "$SemanticColorContentMuted"}]
     1989 CALL                             R26 2 1
     1990 MOVE                             R27 R4
     1991 LOADK                            R28 K218 [".State-Selected"]
     1992 DUPTABLE                         R29 K221 [{["BackgroundColor3"] = "$SemanticColorStatesSelected", ["BackgroundTransparency"] = "$SemanticColorStatesSelectedTransparency", ["TextColor3"] = "$SemanticColorContentStandard"}]
     1993 CALL                             R27 2 -1
     1994 SETLIST                          R24 R25 -1 [1]
     1996 CALL                             R21 3 1
     1997 MOVE                             R22 R4
     1998 LOADK                            R23 K489 ["> Frame > Frame"]
     1999 DUPTABLE                         R24 K490 [{["BackgroundColor3"] = "$SemanticColorDivider", ["BackgroundTransparency"] = "$SemanticColorDividerTransparency", ["BorderSizePixel"] = "$BorderNone", ["Size"] = "$SmallSeparator"}]
     2000 CALL                             R22 2 -1
     2001 SETLIST                          R18 R19 -1 [1]
     2003 CALL                             R15 3 -1
     2004 SETLIST                          R12 R13 -1 [1]
     2006 CALL                             R9 3 1
     2007 MOVE                             R10 R4
     2008 LOADK                            R11 K491 [".Role-ManageTabsWrapper"]
     2009 NEWTABLE                         R12 0 0
     2011 NEWTABLE                         R13 0 4
     2013 MOVE                             R14 R4
     2014 LOADK                            R15 K49 ["::UIListLayout"]
     2015 DUPTABLE                         R16 K81 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"]}]
     2016 GETIMPORT                        R17 K72 [Enum.FillDirection.Vertical]
     2018 SETTABLEKS                       R17 R16 K50 ["FillDirection"]
     2020 GETIMPORT                        R17 K59 [Enum.SortOrder.LayoutOrder]
     2022 SETTABLEKS                       R17 R16 K53 ["SortOrder"]
     2024 CALL                             R14 2 1
     2025 MOVE                             R15 R4
     2026 LOADK                            R16 K64 ["::UIPadding"]
     2027 DUPTABLE                         R17 K492 [{["PaddingLeft"] = "$GlobalSpace150", ["PaddingRight"] = "$GlobalSpace150", ["PaddingTop"] = "$GlobalSpace100", ["PaddingBottom"] = "$GlobalSpace100"}]
     2028 CALL                             R15 2 1
     2029 MOVE                             R16 R4
     2030 LOADK                            R17 K493 ["> #Buttons"]
     2031 NEWTABLE                         R18 0 0
     2033 NEWTABLE                         R19 0 2
     2035 MOVE                             R20 R4
     2036 LOADK                            R21 K49 ["::UIListLayout"]
     2037 DUPTABLE                         R22 K81 [{["FillDirection"], ["Padding"] = "$GlobalSpace100", ["SortOrder"]}]
     2038 GETIMPORT                        R23 K57 [Enum.FillDirection.Horizontal]
     2040 SETTABLEKS                       R23 R22 K50 ["FillDirection"]
     2042 GETIMPORT                        R23 K59 [Enum.SortOrder.LayoutOrder]
     2044 SETTABLEKS                       R23 R22 K53 ["SortOrder"]
     2046 CALL                             R20 2 1
     2047 MOVE                             R21 R4
     2048 LOADK                            R22 K177 ["> Frame"]
     2049 NEWTABLE                         R23 0 0
     2051 NEWTABLE                         R24 0 1
     2053 MOVE                             R25 R4
     2054 LOADK                            R26 K494 ["> #Divider"]
     2055 DUPTABLE                         R27 K490 [{["BackgroundColor3"] = "$SemanticColorDivider", ["BackgroundTransparency"] = "$SemanticColorDividerTransparency", ["BorderSizePixel"] = "$BorderNone", ["Size"] = "$SmallSeparator"}]
     2056 CALL                             R25 2 -1
     2057 SETLIST                          R24 R25 -1 [1]
     2059 CALL                             R21 3 -1
     2060 SETLIST                          R19 R20 -1 [1]
     2062 CALL                             R16 3 1
     2063 MOVE                             R17 R4
     2064 LOADK                            R18 K495 ["> .Role-TabLocation"]
     2065 NEWTABLE                         R19 0 0
     2067 NEWTABLE                         R20 0 1
     2069 MOVE                             R21 R4
     2070 LOADK                            R22 K125 ["> #Spacer"]
     2071 NEWTABLE                         R23 0 0
     2073 NEWTABLE                         R24 0 1
     2075 MOVE                             R25 R4
     2076 LOADK                            R26 K126 ["::UIFlexItem"]
     2077 DUPTABLE                         R27 K128 [{"FlexMode"}]
     2078 GETIMPORT                        R28 K131 [Enum.UIFlexMode.Fill]
     2080 SETTABLEKS                       R28 R27 K127 ["FlexMode"]
     2082 CALL                             R25 2 -1
     2083 SETLIST                          R24 R25 -1 [1]
     2085 CALL                             R21 3 -1
     2086 SETLIST                          R20 R21 -1 [1]
     2088 CALL                             R17 3 -1
     2089 SETLIST                          R13 R14 -1 [1]
     2091 CALL                             R10 3 1
     2092 MOVE                             R11 R4
     2093 LOADK                            R12 K496 [".Component-RibbonToggle"]
     2094 NEWTABLE                         R13 0 0
     2096 NEWTABLE                         R14 0 2
     2098 MOVE                             R15 R4
     2099 LOADK                            R16 K49 ["::UIListLayout"]
     2100 DUPTABLE                         R17 K499 [{["FillDirection"], ["HorizontalAlignment"], ["SortOrder"], ["VerticalAlignment"], ["Padding"] = "$RibbonToggleSpacing"}]
     2101 GETIMPORT                        R18 K57 [Enum.FillDirection.Horizontal]
     2103 SETTABLEKS                       R18 R17 K50 ["FillDirection"]
     2105 GETIMPORT                        R18 K500 [Enum.HorizontalAlignment.Left]
     2107 SETTABLEKS                       R18 R17 K497 ["HorizontalAlignment"]
     2109 GETIMPORT                        R18 K59 [Enum.SortOrder.LayoutOrder]
     2111 SETTABLEKS                       R18 R17 K53 ["SortOrder"]
     2113 GETIMPORT                        R18 K193 [Enum.VerticalAlignment.Center]
     2115 SETTABLEKS                       R18 R17 K187 ["VerticalAlignment"]
     2117 CALL                             R15 2 1
     2118 MOVE                             R16 R4
     2119 LOADK                            R17 K273 ["> TextLabel"]
     2120 DUPTABLE                         R18 K502 [{["BackgroundTransparency"] = "$Transparency100", ["Font"] = "$FontWeight400", ["TextSize"] = "$ToggleControlFontSize", ["LayoutOrder"] = 0, ["TextColor3"] = "$SemanticColorContentStandard"}]
     2121 CALL                             R16 2 -1
     2122 SETLIST                          R14 R15 -1 [1]
     2124 CALL                             R11 3 1
     2125 MOVE                             R12 R4
     2126 LOADK                            R13 K503 [".Component-Toggle"]
     2127 DUPTABLE                         R14 K504 [{["BackgroundColor3"], ["BackgroundTransparency"] = "$Transparency0", ["Size"]}]
     2128 GETIMPORT                        R15 K507 [Color3.fromHex]
     2130 LOADK                            R16 K508 ["#3F4046"]
     2131 CALL                             R15 1 1
     2132 SETTABLEKS                       R15 R14 K29 ["BackgroundColor3"]
     2134 GETIMPORT                        R15 K113 [UDim2.fromOffset]
     2136 LOADN                            R16 40
     2137 LOADN                            R17 24
     2138 CALL                             R15 2 1
     2139 SETTABLEKS                       R15 R14 K109 ["Size"]
     2141 NEWTABLE                         R15 0 7
     2143 MOVE                             R16 R4
     2144 LOADK                            R17 K242 ["::UICorner"]
     2145 DUPTABLE                         R18 K510 [{["CornerRadius"] = "$GlobalRadiusCircle"}]
     2146 CALL                             R16 2 1
     2147 MOVE                             R17 R4
     2148 LOADK                            R18 K64 ["::UIPadding"]
     2149 DUPTABLE                         R19 K511 [{["PaddingBottom"] = "$GlobalSpace25", ["PaddingLeft"] = "$GlobalSpace25", ["PaddingRight"] = "$GlobalSpace25", ["PaddingTop"] = "$GlobalSpace25"}]
     2150 CALL                             R17 2 1
     2151 MOVE                             R18 R4
     2152 LOADK                            R19 K49 ["::UIListLayout"]
     2153 DUPTABLE                         R20 K512 [{"FillDirection", "HorizontalAlignment", "SortOrder", "VerticalAlignment"}]
     2154 GETIMPORT                        R21 K72 [Enum.FillDirection.Vertical]
     2156 SETTABLEKS                       R21 R20 K50 ["FillDirection"]
     2158 GETIMPORT                        R21 K500 [Enum.HorizontalAlignment.Left]
     2160 SETTABLEKS                       R21 R20 K497 ["HorizontalAlignment"]
     2162 GETIMPORT                        R21 K59 [Enum.SortOrder.LayoutOrder]
     2164 SETTABLEKS                       R21 R20 K53 ["SortOrder"]
     2166 GETIMPORT                        R21 K193 [Enum.VerticalAlignment.Center]
     2168 SETTABLEKS                       R21 R20 K187 ["VerticalAlignment"]
     2170 CALL                             R18 2 1
     2171 MOVE                             R19 R4
     2172 LOADK                            R20 K177 ["> Frame"]
     2173 DUPTABLE                         R21 K514 [{["BackgroundColor3"] = "$White", ["Size"]}]
     2174 GETIMPORT                        R22 K113 [UDim2.fromOffset]
     2176 LOADN                            R23 20
     2177 LOADN                            R24 20
     2178 CALL                             R22 2 1
     2179 SETTABLEKS                       R22 R21 K109 ["Size"]
     2181 NEWTABLE                         R22 0 1
     2183 MOVE                             R23 R4
     2184 LOADK                            R24 K242 ["::UICorner"]
     2185 DUPTABLE                         R25 K510 [{["CornerRadius"] = "$GlobalRadiusCircle"}]
     2186 CALL                             R23 2 -1
     2187 SETLIST                          R22 R23 -1 [1]
     2189 CALL                             R19 3 1
     2190 MOVE                             R21 R3
     2191 CALL                             R21 0 1
     2192 JUMPIFNOT                        R21 ; [+18]
     2193 MOVE                             R20 R4
     2194 LOADK                            R21 K225 [".State-Default"]
     2195 NEWTABLE                         R22 0 0
     2197 NEWTABLE                         R23 0 2
     2199 MOVE                             R24 R4
     2200 LOADK                            R25 K226 [":hover"]
     2201 DUPTABLE                         R26 K515 [{["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency"}]
     2202 CALL                             R24 2 1
     2203 MOVE                             R25 R4
     2204 LOADK                            R26 K230 [":press"]
     2205 DUPTABLE                         R27 K516 [{["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency"}]
     2206 CALL                             R25 2 -1
     2207 SETLIST                          R23 R24 -1 [1]
     2209 CALL                             R20 3 1
     2210 JUMP                             ; [+5]
     2211 MOVE                             R20 R4
     2212 LOADK                            R21 K225 [".State-Default"]
     2213 NEWTABLE                         R22 0 0
     2215 CALL                             R20 2 1
     2216 MOVE                             R22 R3
     2217 CALL                             R22 0 1
     2218 JUMPIFNOT                        R22 ; [+31]
     2219 MOVE                             R21 R4
     2220 LOADK                            R22 K218 [".State-Selected"]
     2221 DUPTABLE                         R23 K517 [{"BackgroundColor3"}]
     2222 GETIMPORT                        R24 K507 [Color3.fromHex]
     2224 LOADK                            R25 K518 ["#48D149"]
     2225 CALL                             R24 1 1
     2226 SETTABLEKS                       R24 R23 K29 ["BackgroundColor3"]
     2228 NEWTABLE                         R24 0 3
     2230 MOVE                             R25 R4
     2231 LOADK                            R26 K49 ["::UIListLayout"]
     2232 DUPTABLE                         R27 K519 [{"HorizontalAlignment"}]
     2233 GETIMPORT                        R28 K521 [Enum.HorizontalAlignment.Right]
     2235 SETTABLEKS                       R28 R27 K497 ["HorizontalAlignment"]
     2237 CALL                             R25 2 1
     2238 MOVE                             R26 R4
     2239 LOADK                            R27 K226 [":hover"]
     2240 DUPTABLE                         R28 K515 [{["BackgroundTransparency"] = "$SemanticColorStateLayerHoverTransparency"}]
     2241 CALL                             R26 2 1
     2242 MOVE                             R27 R4
     2243 LOADK                            R28 K230 [":press"]
     2244 DUPTABLE                         R29 K516 [{["BackgroundTransparency"] = "$SemanticColorStateLayerPressTransparency"}]
     2245 CALL                             R27 2 -1
     2246 SETLIST                          R24 R25 -1 [1]
     2248 CALL                             R21 3 1
     2249 JUMP                             ; [+22]
     2250 MOVE                             R21 R4
     2251 LOADK                            R22 K218 [".State-Selected"]
     2252 DUPTABLE                         R23 K517 [{"BackgroundColor3"}]
     2253 GETIMPORT                        R24 K507 [Color3.fromHex]
     2255 LOADK                            R25 K518 ["#48D149"]
     2256 CALL                             R24 1 1
     2257 SETTABLEKS                       R24 R23 K29 ["BackgroundColor3"]
     2259 NEWTABLE                         R24 0 1
     2261 MOVE                             R25 R4
     2262 LOADK                            R26 K49 ["::UIListLayout"]
     2263 DUPTABLE                         R27 K519 [{"HorizontalAlignment"}]
     2264 GETIMPORT                        R28 K521 [Enum.HorizontalAlignment.Right]
     2266 SETTABLEKS                       R28 R27 K497 ["HorizontalAlignment"]
     2268 CALL                             R25 2 -1
     2269 SETLIST                          R24 R25 -1 [1]
     2271 CALL                             R21 3 1
     2272 MOVE                             R22 R4
     2273 LOADK                            R23 K222 [".State-Disabled"]
     2274 DUPTABLE                         R24 K523 [{["BackgroundTransparency"] = "$Transparency50"}]
     2275 NEWTABLE                         R25 0 1
     2277 MOVE                             R26 R4
     2278 LOADK                            R27 K177 ["> Frame"]
     2279 DUPTABLE                         R28 K523 [{["BackgroundTransparency"] = "$Transparency50"}]
     2280 CALL                             R26 2 -1
     2281 SETLIST                          R25 R26 -1 [1]
     2283 CALL                             R22 3 -1
     2284 SETLIST                          R15 R16 -1 [1]
     2286 CALL                             R12 3 1
     2287 MOVE                             R13 R4
     2288 LOADK                            R14 K524 [".Component-RibbonSelectInput"]
     2289 DUPTABLE                         R15 K319 [{["AutoButtonColor"] = False, ["Text"] = "", ["Size"]}]
     2290 GETIMPORT                        R16 K113 [UDim2.fromOffset]
     2292 LOADN                            R17 85
     2293 LOADN                            R18 24
     2294 CALL                             R16 2 1
     2295 SETTABLEKS                       R16 R15 K109 ["Size"]
     2297 NEWTABLE                         R16 0 14
     2299 MOVE                             R17 R4
     2300 LOADK                            R18 K242 ["::UICorner"]
     2301 DUPTABLE                         R19 K526 [{["CornerRadius"] = "$SelectInputCornerRadius"}]
     2302 CALL                             R17 2 1
     2303 MOVE                             R18 R4
     2304 LOADK                            R19 K527 [".Size-Large"]
     2305 DUPTABLE                         R20 K110 [{"Size"}]
     2306 GETIMPORT                        R21 K113 [UDim2.fromOffset]
     2308 LOADN                            R22 120
     2309 LOADN                            R23 24
     2310 CALL                             R21 2 1
     2311 SETTABLEKS                       R21 R20 K109 ["Size"]
     2313 CALL                             R18 2 1
     2314 MOVE                             R19 R4
     2315 LOADK                            R20 K528 [".Fit-Text"]
     2316 DUPTABLE                         R21 K529 [{"AutomaticSize", "Size"}]
     2317 GETIMPORT                        R22 K530 [Enum.AutomaticSize.X]
     2319 SETTABLEKS                       R22 R21 K153 ["AutomaticSize"]
     2321 GETIMPORT                        R22 K113 [UDim2.fromOffset]
     2323 LOADN                            R23 0
     2324 LOADN                            R24 24
     2325 CALL                             R22 2 1
     2326 SETTABLEKS                       R22 R21 K109 ["Size"]
     2328 NEWTABLE                         R22 0 3
     2330 MOVE                             R23 R4
     2331 LOADK                            R24 K114 ["::UISizeConstraint"]
     2332 DUPTABLE                         R25 K239 [{"MinSize", "MaxSize"}]
     2333 GETIMPORT                        R26 K172 [Vector2.new]
     2335 LOADN                            R27 73
     2336 LOADN                            R28 0
     2337 CALL                             R26 2 1
     2338 SETTABLEKS                       R26 R25 K238 ["MinSize"]
     2340 GETIMPORT                        R26 K172 [Vector2.new]
     2342 LOADN                            R27 220
     2343 LOADK                            R28 K418 [Infinity]
     2344 CALL                             R26 2 1
     2345 SETTABLEKS                       R26 R25 K115 ["MaxSize"]
     2347 CALL                             R23 2 1
     2348 MOVE                             R24 R4
     2349 LOADK                            R25 K531 ["> #Value"]
     2350 DUPTABLE                         R26 K529 [{"AutomaticSize", "Size"}]
     2351 GETIMPORT                        R27 K530 [Enum.AutomaticSize.X]
     2353 SETTABLEKS                       R27 R26 K153 ["AutomaticSize"]
     2355 GETIMPORT                        R27 K174 [UDim2.fromScale]
     2357 LOADN                            R28 0
     2358 LOADN                            R29 1
     2359 CALL                             R27 2 1
     2360 SETTABLEKS                       R27 R26 K109 ["Size"]
     2362 CALL                             R24 2 1
     2363 MOVE                             R25 R4
     2364 LOADK                            R26 K532 [">> #Text"]
     2365 DUPTABLE                         R27 K529 [{"AutomaticSize", "Size"}]
     2366 GETIMPORT                        R28 K530 [Enum.AutomaticSize.X]
     2368 SETTABLEKS                       R28 R27 K153 ["AutomaticSize"]
     2370 GETIMPORT                        R28 K174 [UDim2.fromScale]
     2372 LOADN                            R29 0
     2373 LOADN                            R30 1
     2374 CALL                             R28 2 1
     2375 SETTABLEKS                       R28 R27 K109 ["Size"]
     2377 CALL                             R25 2 -1
     2378 SETLIST                          R22 R23 -1 [1]
     2380 CALL                             R19 3 1
     2381 MOVE                             R20 R4
     2382 LOADK                            R21 K49 ["::UIListLayout"]
     2383 DUPTABLE                         R22 K533 [{"HorizontalFlex"}]
     2384 GETIMPORT                        R23 K534 [Enum.UIFlexAlignment.Fill]
     2386 SETTABLEKS                       R23 R22 K186 ["HorizontalFlex"]
     2388 CALL                             R20 2 1
     2389 MOVE                             R21 R4
     2390 LOADK                            R22 K64 ["::UIPadding"]
     2391 DUPTABLE                         R23 K539 [{["PaddingLeft"] = "$SelectInputPaddingLeft", ["PaddingRight"] = "$SelectInputPaddingRight", ["PaddingTop"] = "$SelectInputPaddingTop", ["PaddingBottom"] = "$SelectInputPaddingBottom"}]
     2392 CALL                             R21 2 1
     2393 MOVE                             R22 R4
     2394 LOADK                            R23 K531 ["> #Value"]
     2395 NEWTABLE                         R24 0 0
     2397 NEWTABLE                         R25 0 1
     2399 MOVE                             R26 R4
     2400 LOADK                            R27 K49 ["::UIListLayout"]
     2401 DUPTABLE                         R28 K540 [{"HorizontalFlex", "FillDirection", "SortOrder"}]
     2402 GETIMPORT                        R29 K534 [Enum.UIFlexAlignment.Fill]
     2404 SETTABLEKS                       R29 R28 K186 ["HorizontalFlex"]
     2406 GETIMPORT                        R29 K57 [Enum.FillDirection.Horizontal]
     2408 SETTABLEKS                       R29 R28 K50 ["FillDirection"]
     2410 GETIMPORT                        R29 K59 [Enum.SortOrder.LayoutOrder]
     2412 SETTABLEKS                       R29 R28 K53 ["SortOrder"]
     2414 CALL                             R26 2 -1
     2415 SETLIST                          R25 R26 -1 [1]
     2417 CALL                             R22 3 1
     2418 MOVE                             R23 R4
     2419 LOADK                            R24 K477 [">> ImageLabel"]
     2420 DUPTABLE                         R25 K286 [{["Size"] = "$IconSmall"}]
     2421 NEWTABLE                         R26 0 1
     2423 MOVE                             R27 R4
     2424 LOADK                            R28 K126 ["::UIFlexItem"]
     2425 DUPTABLE                         R29 K542 [{["FlexMode"], ["ShrinkRation"] = 0}]
     2426 GETIMPORT                        R30 K253 [Enum.UIFlexMode.Custom]
     2428 SETTABLEKS                       R30 R29 K127 ["FlexMode"]
     2430 CALL                             R27 2 -1
     2431 SETLIST                          R26 R27 -1 [1]
     2433 CALL                             R23 3 1
     2434 MOVE                             R24 R4
     2435 LOADK                            R25 K543 [">> #Icon"]
     2436 DUPTABLE                         R26 K322 [{["LayoutOrder"] = 0}]
     2437 NEWTABLE                         R27 0 1
     2439 MOVE                             R28 R4
     2440 LOADK                            R29 K323 [".Right"]
     2441 DUPTABLE                         R30 K325 [{["LayoutOrder"] = 3}]
     2442 CALL                             R28 2 -1
     2443 SETLIST                          R27 R28 -1 [1]
     2445 CALL                             R24 3 1
     2446 MOVE                             R25 R4
     2447 LOADK                            R26 K544 ["> #DropdownIcon"]
     2448 DUPTABLE                         R27 K546 [{["BorderSizePixel"] = "$BorderNone", ["BackgroundTransparency"] = "$Transparency100", ["Image"] = "$DropDownArrowDown", ["LayoutOrder"] = 4}]
     2449 NEWTABLE                         R28 0 1
     2451 MOVE                             R29 R4
     2452 LOADK                            R30 K547 [".Icon-Up"]
     2453 DUPTABLE                         R31 K549 [{["Image"] = "$DropDownArrowUp"}]
     2454 CALL                             R29 2 -1
     2455 SETLIST                          R28 R29 -1 [1]
     2457 CALL                             R25 3 1
     2458 MOVE                             R26 R4
     2459 LOADK                            R27 K532 [">> #Text"]
     2460 DUPTABLE                         R28 K550 [{["Font"] = "$FontWeight400", ["TextSize"] = "$FontSize50", ["TextColor3"] = "$SemanticColorContentStandard", ["TextTruncate"], ["TextXAlignment"], ["LayoutOrder"] = 2}]
     2461 GETIMPORT                        R29 K278 [Enum.TextTruncate.AtEnd]
     2463 SETTABLEKS                       R29 R28 K214 ["TextTruncate"]
     2465 GETIMPORT                        R29 K138 [Enum.TextXAlignment.Left]
     2467 SETTABLEKS                       R29 R28 K135 ["TextXAlignment"]
     2469 CALL                             R26 2 1
     2470 MOVE                             R27 R4
     2471 LOADK                            R28 K225 [".State-Default"]
     2472 DUPTABLE                         R29 K448 [{["BackgroundColor3"] = "$SemanticColorComponentInputFill", ["BackgroundTransparency"] = "$SemanticColorComponentInputFillTransparency"}]
     2473 NEWTABLE                         R30 0 1
     2475 MOVE                             R31 R4
     2476 LOADK                            R32 K543 [">> #Icon"]
     2477 DUPTABLE                         R33 K552 [{["ImageTransparency"] = "$Transparency40"}]
     2478 CALL                             R31 2 -1
     2479 SETLIST                          R30 R31 -1 [1]
     2481 CALL                             R27 3 1
     2482 MOVE                             R28 R4
     2483 LOADK                            R29 K553 [".State-Default:hover"]
     2484 DUPTABLE                         R30 K456 [{["BackgroundColor3"] = "$SemanticColorComponentInputHover", ["BackgroundTransparency"] = "$SemanticColorComponentInputHoverTransparency"}]
     2485 NEWTABLE                         R31 0 1
     2487 MOVE                             R32 R4
     2488 LOADK                            R33 K543 [">> #Icon"]
     2489 DUPTABLE                         R34 K554 [{["ImageTransparency"] = "$Transparency0"}]
     2490 CALL                             R32 2 -1
     2491 SETLIST                          R31 R32 -1 [1]
     2493 CALL                             R28 3 1
     2494 MOVE                             R29 R4
     2495 LOADK                            R30 K450 [".State-Focus"]
     2496 NEWTABLE                         R31 0 0
     2498 NEWTABLE                         R32 0 2
     2500 MOVE                             R33 R4
     2501 LOADK                            R34 K338 ["::UIStroke"]
     2502 DUPTABLE                         R35 K452 [{["ApplyStrokeMode"], ["Color"] = "$SemanticColorFocusBorderPrimaryBrand", ["Thickness"] = "$BorderMedium"}]
     2503 GETIMPORT                        R36 K343 [Enum.ApplyStrokeMode.Border]
     2505 SETTABLEKS                       R36 R35 K339 ["ApplyStrokeMode"]
     2507 CALL                             R33 2 1
     2508 MOVE                             R34 R4
     2509 LOADK                            R35 K543 [">> #Icon"]
     2510 DUPTABLE                         R36 K554 [{["ImageTransparency"] = "$Transparency0"}]
     2511 CALL                             R34 2 -1
     2512 SETLIST                          R32 R33 -1 [1]
     2514 CALL                             R29 3 1
     2515 MOVE                             R30 R4
     2516 LOADK                            R31 K222 [".State-Disabled"]
     2517 DUPTABLE                         R32 K448 [{["BackgroundColor3"] = "$SemanticColorComponentInputFill", ["BackgroundTransparency"] = "$SemanticColorComponentInputFillTransparency"}]
     2518 NEWTABLE                         R33 0 2
     2520 MOVE                             R34 R4
     2521 LOADK                            R35 K532 [">> #Text"]
     2522 DUPTABLE                         R36 K224 [{["TextColor3"] = "$SemanticColorContentDisabled"}]
     2523 CALL                             R34 2 1
     2524 MOVE                             R35 R4
     2525 LOADK                            R36 K555 [">> #Icon, >> #DropdownIcon"]
     2526 DUPTABLE                         R37 K294 [{["ImageTransparency"] = "$Transparency62"}]
     2527 CALL                             R35 2 -1
     2528 SETLIST                          R33 R34 -1 [1]
     2530 CALL                             R30 3 -1
     2531 SETLIST                          R16 R17 -1 [1]
     2533 CALL                             R13 3 -1
     2534 SETLIST                          R7 R8 -1 [33]
     2536 MOVE                             R8 R5
     2537 LOADK                            R9 K556 ["Ribbon"]
     2538 MOVE                             R10 R7
     2539 DUPTABLE                         R11 K562 [{"SpinboxDefaultSize", "SpinboxWithIconSize", "SpinboxShortSize", "Size", "SizeDense", "SliderSize"}]
     2540 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2542 MOVE                             R13 R6
     2543 LOADN                            R14 20
     2544 CALL                             R12 2 1
     2545 SETTABLEKS                       R12 R11 K557 ["SpinboxDefaultSize"]
     2547 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2549 ADDK                             R13 R6 K164 [10]
     2550 LOADN                            R14 20
     2551 CALL                             R12 2 1
     2552 SETTABLEKS                       R12 R11 K558 ["SpinboxWithIconSize"]
     2554 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2556 LOADN                            R14 14
     2557 SUB                              R13 R6 R14
     2558 LOADN                            R14 20
     2559 CALL                             R12 2 1
     2560 SETTABLEKS                       R12 R11 K559 ["SpinboxShortSize"]
     2562 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2564 LOADN                            R13 90
     2565 LOADN                            R14 24
     2566 CALL                             R12 2 1
     2567 SETTABLEKS                       R12 R11 K109 ["Size"]
     2569 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2571 LOADN                            R13 90
     2572 LOADN                            R14 20
     2573 CALL                             R12 2 1
     2574 SETTABLEKS                       R12 R11 K560 ["SizeDense"]
     2576 GETIMPORT                        R12 K113 [UDim2.fromOffset]
     2578 LOADN                            R13 180
     2579 LOADN                            R14 24
     2580 CALL                             R12 2 1
     2581 SETTABLEKS                       R12 R11 K561 ["SliderSize"]
     2583 CALL                             R8 3 -1
     2584 RETURN                           R8 -1
