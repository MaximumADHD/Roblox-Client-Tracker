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
       31 GETIMPORT                        R4 K4 [require]
       33 GETTABLEKS                       R5 R0 K12 ["Bin"]
       35 GETTABLEKS                       R5 R5 K13 ["Common"]
       37 GETTABLEKS                       R5 R5 K14 ["defineLuaFlags"]
       39 CALL                             R4 1 1
       40 MOVE                             R5 R2
       41 LOADK                            R6 K15 [".Component-VRControls"]
       42 DUPTABLE                         R7 K18 [{"Size", "AutomaticSize"}]
       43 GETIMPORT                        R8 K21 [UDim2.new]
       45 LOADN                            R9 1
       46 LOADN                            R10 -1
       47 LOADN                            R11 0
       48 GETTABLEKS                       R12 R3 K22 ["vrControlsHeight"]
       50 CALL                             R8 4 1
       51 SETTABLEKS                       R8 R7 K16 ["Size"]
       53 GETTABLEKS                       R9 R4 K23 ["getFFlagVRFooterFitContent"]
       55 CALL                             R9 0 1
       56 JUMPIFNOT                        R9 ; [+3]
       57 GETIMPORT                        R8 K26 [Enum.AutomaticSize.Y]
       59 JUMP                             ; [+1]
       60 LOADNIL                          R8
       61 SETTABLEKS                       R8 R7 K17 ["AutomaticSize"]
       63 NEWTABLE                         R8 0 3
       65 MOVE                             R9 R2
       66 LOADK                            R10 K27 ["::UIListLayout"]
       67 DUPTABLE                         R11 K31 [{"SortOrder", "HorizontalAlignment", "FillDirection"}]
       68 GETIMPORT                        R12 K33 [Enum.SortOrder.LayoutOrder]
       70 SETTABLEKS                       R12 R11 K28 ["SortOrder"]
       72 GETIMPORT                        R12 K35 [Enum.HorizontalAlignment.Center]
       74 SETTABLEKS                       R12 R11 K29 ["HorizontalAlignment"]
       76 GETIMPORT                        R12 K37 [Enum.FillDirection.Vertical]
       78 SETTABLEKS                       R12 R11 K30 ["FillDirection"]
       80 CALL                             R9 2 1
       81 MOVE                             R10 R2
       82 LOADK                            R11 K38 [">> TextLabel, >> TextButton"]
       83 DUPTABLE                         R12 K41 [{["TextColor3"] = "$TextPrimary"}]
       84 CALL                             R10 2 1
       85 MOVE                             R11 R2
       86 LOADK                            R12 K42 [">> #InnerContainer"]
       87 DUPTABLE                         R13 K45 [{["Size"], ["AutomaticSize"], ["BorderSizePixel"] = 0}]
       88 GETIMPORT                        R14 K47 [UDim2.fromScale]
       90 LOADN                            R15 1
       91 LOADN                            R16 0
       92 CALL                             R14 2 1
       93 SETTABLEKS                       R14 R13 K16 ["Size"]
       95 GETIMPORT                        R14 K26 [Enum.AutomaticSize.Y]
       97 SETTABLEKS                       R14 R13 K17 ["AutomaticSize"]
       99 NEWTABLE                         R14 0 5
      101 MOVE                             R15 R2
      102 LOADK                            R16 K48 ["::UISizeConstraint"]
      103 DUPTABLE                         R17 K50 [{"MaxSize"}]
      104 GETIMPORT                        R18 K52 [Vector2.new]
      106 LOADN                            R19 600
      107 GETTABLEKS                       R21 R4 K23 ["getFFlagVRFooterFitContent"]
      109 CALL                             R21 0 1
      110 JUMPIFNOT                        R21 ; [+2]
      111 LOADK                            R20 K53 [Infinity]
      112 JUMP                             ; [+1]
      113 LOADN                            R20 1
      114 CALL                             R18 2 1
      115 SETTABLEKS                       R18 R17 K49 ["MaxSize"]
      117 CALL                             R15 2 1
      118 MOVE                             R16 R2
      119 LOADK                            R17 K54 [">> #Separator"]
      120 DUPTABLE                         R18 K58 [{["Size"], ["BorderSizePixel"] = 1, ["BorderColor3"] = "$SeparatorColor"}]
      121 GETIMPORT                        R19 K47 [UDim2.fromScale]
      123 LOADN                            R20 1
      124 LOADN                            R21 0
      125 CALL                             R19 2 1
      126 SETTABLEKS                       R19 R18 K16 ["Size"]
      128 CALL                             R16 2 1
      129 MOVE                             R17 R2
      130 LOADK                            R18 K59 [">> #Controls"]
      131 DUPTABLE                         R19 K45 [{["Size"], ["AutomaticSize"], ["BorderSizePixel"] = 0}]
      132 GETIMPORT                        R20 K47 [UDim2.fromScale]
      134 LOADN                            R21 1
      135 LOADN                            R22 0
      136 CALL                             R20 2 1
      137 SETTABLEKS                       R20 R19 K16 ["Size"]
      139 GETIMPORT                        R20 K26 [Enum.AutomaticSize.Y]
      141 SETTABLEKS                       R20 R19 K17 ["AutomaticSize"]
      143 NEWTABLE                         R20 0 3
      145 MOVE                             R21 R2
      146 LOADK                            R22 K60 [">> #LabelAndTooltipFrame"]
      147 DUPTABLE                         R23 K62 [{["Size"], ["BackgroundTransparency"] = 1}]
      148 GETIMPORT                        R24 K21 [UDim2.new]
      150 LOADN                            R25 1
      151 LOADN                            R26 0
      152 LOADN                            R27 0
      153 LOADN                            R28 45
      154 CALL                             R24 4 1
      155 SETTABLEKS                       R24 R23 K16 ["Size"]
      157 NEWTABLE                         R24 0 3
      159 MOVE                             R25 R2
      160 LOADK                            R26 K27 ["::UIListLayout"]
      161 DUPTABLE                         R27 K65 [{"FillDirection", "SortOrder", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
      162 GETIMPORT                        R28 K67 [Enum.FillDirection.Horizontal]
      164 SETTABLEKS                       R28 R27 K30 ["FillDirection"]
      166 GETIMPORT                        R28 K33 [Enum.SortOrder.LayoutOrder]
      168 SETTABLEKS                       R28 R27 K28 ["SortOrder"]
      170 GETIMPORT                        R28 K69 [Enum.HorizontalAlignment.Left]
      172 SETTABLEKS                       R28 R27 K29 ["HorizontalAlignment"]
      174 GETIMPORT                        R28 K70 [Enum.VerticalAlignment.Center]
      176 SETTABLEKS                       R28 R27 K63 ["VerticalAlignment"]
      178 GETIMPORT                        R28 K72 [UDim.new]
      180 LOADN                            R29 0
      181 LOADN                            R30 17
      182 CALL                             R28 2 1
      183 SETTABLEKS                       R28 R27 K64 ["Padding"]
      185 CALL                             R25 2 1
      186 MOVE                             R26 R2
      187 LOADK                            R27 K73 ["#TooltipButton"]
      188 DUPTABLE                         R28 K80 [{["BorderSizePixel"] = 0, ["TextSize"] = 18, ["TextColor3"] = "$TextPrimary", ["BorderMode"], ["TextXAlignment"], ["TextYAlignment"], ["BackgroundColor3"] = "$TextPrimary", ["BackgroundTransparency"] = 1}]
      189 GETIMPORT                        R29 K82 [Enum.BorderMode.Inset]
      191 SETTABLEKS                       R29 R28 K76 ["BorderMode"]
      193 GETIMPORT                        R29 K83 [Enum.TextXAlignment.Center]
      195 SETTABLEKS                       R29 R28 K77 ["TextXAlignment"]
      197 GETIMPORT                        R29 K84 [Enum.TextYAlignment.Center]
      199 SETTABLEKS                       R29 R28 K78 ["TextYAlignment"]
      201 NEWTABLE                         R29 0 3
      203 MOVE                             R30 R2
      204 LOADK                            R31 K85 ["::UIStroke"]
      205 DUPTABLE                         R32 K89 [{["Color"] = "$TextPrimary", ["ApplyStrokeMode"], ["Thickness"] = 1}]
      206 GETIMPORT                        R33 K91 [Enum.ApplyStrokeMode.Border]
      208 SETTABLEKS                       R33 R32 K87 ["ApplyStrokeMode"]
      210 CALL                             R30 2 1
      211 MOVE                             R31 R2
      212 LOADK                            R32 K92 [".FilledIn"]
      213 DUPTABLE                         R33 K95 [{["TextColor3"] = "$BlueprintBackgroundColor", ["BackgroundColor3"] = "$ActionHover", ["BackgroundTransparency"] = 0}]
      214 CALL                             R31 2 1
      215 MOVE                             R32 R2
      216 LOADK                            R33 K96 ["::UIAspectRatioConstraint"]
      217 DUPTABLE                         R34 K99 [{["AspectRatio"] = 1, ["DominantAxis"]}]
      218 GETIMPORT                        R35 K101 [Enum.DominantAxis.Width]
      220 SETTABLEKS                       R35 R34 K98 ["DominantAxis"]
      222 CALL                             R32 2 -1
      223 SETLIST                          R29 R30 -1 [1]
      225 CALL                             R26 3 1
      226 MOVE                             R27 R2
      227 LOADK                            R28 K102 ["#Label"]
      228 DUPTABLE                         R29 K103 [{["AutomaticSize"], ["BorderSizePixel"] = 0}]
      229 GETIMPORT                        R30 K105 [Enum.AutomaticSize.XY]
      231 SETTABLEKS                       R30 R29 K17 ["AutomaticSize"]
      233 NEWTABLE                         R30 0 1
      235 MOVE                             R31 R2
      236 LOADK                            R32 K106 ["::UIPadding"]
      237 DUPTABLE                         R33 K110 [{"PaddingTop", "PaddingBottom", "PaddingLeft"}]
      238 GETIMPORT                        R34 K72 [UDim.new]
      240 LOADN                            R35 0
      241 LOADN                            R36 2
      242 CALL                             R34 2 1
      243 SETTABLEKS                       R34 R33 K107 ["PaddingTop"]
      245 GETIMPORT                        R34 K72 [UDim.new]
      247 LOADN                            R35 0
      248 LOADN                            R36 3
      249 CALL                             R34 2 1
      250 SETTABLEKS                       R34 R33 K108 ["PaddingBottom"]
      252 GETIMPORT                        R34 K72 [UDim.new]
      254 LOADN                            R35 0
      255 LOADN                            R36 5
      256 CALL                             R34 2 1
      257 SETTABLEKS                       R34 R33 K109 ["PaddingLeft"]
      259 CALL                             R31 2 -1
      260 SETLIST                          R30 R31 -1 [1]
      262 CALL                             R27 3 -1
      263 SETLIST                          R24 R25 -1 [1]
      265 CALL                             R21 3 1
      266 MOVE                             R22 R2
      267 LOADK                            R23 K111 [">> #ContainerFrame"]
      268 DUPTABLE                         R24 K112 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["VerticalAlignment"]}]
      269 GETIMPORT                        R25 K47 [UDim2.fromScale]
      271 LOADN                            R26 1
      272 LOADN                            R27 0
      273 CALL                             R25 2 1
      274 SETTABLEKS                       R25 R24 K16 ["Size"]
      276 GETIMPORT                        R25 K26 [Enum.AutomaticSize.Y]
      278 SETTABLEKS                       R25 R24 K17 ["AutomaticSize"]
      280 GETIMPORT                        R25 K114 [Enum.VerticalAlignment.Bottom]
      282 SETTABLEKS                       R25 R24 K63 ["VerticalAlignment"]
      284 NEWTABLE                         R25 0 4
      286 MOVE                             R26 R2
      287 LOADK                            R27 K27 ["::UIListLayout"]
      288 DUPTABLE                         R28 K115 [{"FillDirection", "SortOrder", "Padding"}]
      289 GETIMPORT                        R29 K67 [Enum.FillDirection.Horizontal]
      291 SETTABLEKS                       R29 R28 K30 ["FillDirection"]
      293 GETIMPORT                        R29 K33 [Enum.SortOrder.LayoutOrder]
      295 SETTABLEKS                       R29 R28 K28 ["SortOrder"]
      297 GETIMPORT                        R29 K72 [UDim.new]
      299 LOADN                            R30 0
      300 LOADN                            R31 0
      301 CALL                             R29 2 1
      302 SETTABLEKS                       R29 R28 K64 ["Padding"]
      304 CALL                             R26 2 1
      305 MOVE                             R27 R2
      306 LOADK                            R28 K106 ["::UIPadding"]
      307 DUPTABLE                         R29 K117 [{"PaddingRight", "PaddingLeft"}]
      308 GETIMPORT                        R30 K72 [UDim.new]
      310 LOADN                            R31 0
      311 LOADN                            R32 7
      312 CALL                             R30 2 1
      313 SETTABLEKS                       R30 R29 K116 ["PaddingRight"]
      315 GETIMPORT                        R30 K72 [UDim.new]
      317 LOADN                            R31 0
      318 LOADN                            R32 -7
      319 CALL                             R30 2 1
      320 SETTABLEKS                       R30 R29 K109 ["PaddingLeft"]
      322 CALL                             R27 2 1
      323 MOVE                             R28 R2
      324 LOADK                            R29 K118 ["#CheckboxFrame"]
      325 DUPTABLE                         R30 K119 [{["BackgroundTransparency"] = 0}]
      326 NEWTABLE                         R31 0 2
      328 MOVE                             R32 R2
      329 LOADK                            R33 K27 ["::UIListLayout"]
      330 DUPTABLE                         R34 K120 [{"FillDirection", "SortOrder", "HorizontalAlignment"}]
      331 GETIMPORT                        R35 K67 [Enum.FillDirection.Horizontal]
      333 SETTABLEKS                       R35 R34 K30 ["FillDirection"]
      335 GETIMPORT                        R35 K33 [Enum.SortOrder.LayoutOrder]
      337 SETTABLEKS                       R35 R34 K28 ["SortOrder"]
      339 GETIMPORT                        R35 K69 [Enum.HorizontalAlignment.Left]
      341 SETTABLEKS                       R35 R34 K29 ["HorizontalAlignment"]
      343 CALL                             R32 2 1
      344 MOVE                             R33 R2
      345 LOADK                            R34 K121 [">> .Component-Checkbox"]
      346 DUPTABLE                         R35 K122 [{"VerticalAlignment", "HorizontalAlignment"}]
      347 GETIMPORT                        R36 K70 [Enum.VerticalAlignment.Center]
      349 SETTABLEKS                       R36 R35 K63 ["VerticalAlignment"]
      351 GETIMPORT                        R36 K35 [Enum.HorizontalAlignment.Center]
      353 SETTABLEKS                       R36 R35 K29 ["HorizontalAlignment"]
      355 NEWTABLE                         R36 0 3
      357 MOVE                             R37 R2
      358 LOADK                            R38 K27 ["::UIListLayout"]
      359 DUPTABLE                         R39 K115 [{"FillDirection", "SortOrder", "Padding"}]
      360 GETIMPORT                        R40 K67 [Enum.FillDirection.Horizontal]
      362 SETTABLEKS                       R40 R39 K30 ["FillDirection"]
      364 GETIMPORT                        R40 K33 [Enum.SortOrder.LayoutOrder]
      366 SETTABLEKS                       R40 R39 K28 ["SortOrder"]
      368 GETIMPORT                        R40 K72 [UDim.new]
      370 LOADN                            R41 0
      371 LOADN                            R42 2
      372 CALL                             R40 2 1
      373 SETTABLEKS                       R40 R39 K64 ["Padding"]
      375 CALL                             R37 2 1
      376 MOVE                             R38 R2
      377 LOADK                            R39 K106 ["::UIPadding"]
      378 DUPTABLE                         R40 K123 [{"PaddingLeft", "PaddingBottom"}]
      379 GETIMPORT                        R41 K72 [UDim.new]
      381 LOADN                            R42 0
      382 LOADN                            R43 5
      383 CALL                             R41 2 1
      384 SETTABLEKS                       R41 R40 K109 ["PaddingLeft"]
      386 GETIMPORT                        R41 K72 [UDim.new]
      388 LOADN                            R42 0
      389 LOADN                            R43 4
      390 CALL                             R41 2 1
      391 SETTABLEKS                       R41 R40 K108 ["PaddingBottom"]
      393 CALL                             R38 2 1
      394 MOVE                             R39 R2
      395 LOADK                            R40 K124 [">> #Label"]
      396 DUPTABLE                         R41 K125 [{"Size", "VerticalAlignment"}]
      397 GETIMPORT                        R42 K127 [UDim2.fromOffset]
      399 LOADN                            R43 12
      400 LOADN                            R44 12
      401 CALL                             R42 2 1
      402 SETTABLEKS                       R42 R41 K16 ["Size"]
      404 GETIMPORT                        R42 K70 [Enum.VerticalAlignment.Center]
      406 SETTABLEKS                       R42 R41 K63 ["VerticalAlignment"]
      408 NEWTABLE                         R42 0 1
      410 MOVE                             R43 R2
      411 LOADK                            R44 K106 ["::UIPadding"]
      412 DUPTABLE                         R45 K128 [{"PaddingLeft", "PaddingTop"}]
      413 GETIMPORT                        R46 K72 [UDim.new]
      415 LOADN                            R47 0
      416 LOADN                            R48 0
      417 CALL                             R46 2 1
      418 SETTABLEKS                       R46 R45 K109 ["PaddingLeft"]
      420 GETIMPORT                        R46 K72 [UDim.new]
      422 LOADN                            R47 0
      423 LOADN                            R48 -4
      424 CALL                             R46 2 1
      425 SETTABLEKS                       R46 R45 K107 ["PaddingTop"]
      427 CALL                             R43 2 -1
      428 SETLIST                          R42 R43 -1 [1]
      430 CALL                             R39 3 -1
      431 SETLIST                          R36 R37 -1 [1]
      433 CALL                             R33 3 -1
      434 SETLIST                          R31 R32 -1 [1]
      436 CALL                             R28 3 1
      437 MOVE                             R29 R2
      438 LOADK                            R30 K129 [">> #ResetPositionsFrame"]
      439 DUPTABLE                         R31 K130 [{["Size"], ["BackgroundTransparency"] = 0}]
      440 GETIMPORT                        R32 K21 [UDim2.new]
      442 LOADN                            R33 1
      443 LOADN                            R34 1
      444 LOADN                            R35 0
      445 LOADN                            R36 0
      446 CALL                             R32 4 1
      447 SETTABLEKS                       R32 R31 K16 ["Size"]
      449 NEWTABLE                         R32 0 3
      451 MOVE                             R33 R2
      452 LOADK                            R34 K27 ["::UIListLayout"]
      453 DUPTABLE                         R35 K120 [{"FillDirection", "SortOrder", "HorizontalAlignment"}]
      454 GETIMPORT                        R36 K67 [Enum.FillDirection.Horizontal]
      456 SETTABLEKS                       R36 R35 K30 ["FillDirection"]
      458 GETIMPORT                        R36 K33 [Enum.SortOrder.LayoutOrder]
      460 SETTABLEKS                       R36 R35 K28 ["SortOrder"]
      462 GETIMPORT                        R36 K132 [Enum.HorizontalAlignment.Right]
      464 SETTABLEKS                       R36 R35 K29 ["HorizontalAlignment"]
      466 CALL                             R33 2 1
      467 MOVE                             R34 R2
      468 LOADK                            R35 K106 ["::UIPadding"]
      469 DUPTABLE                         R36 K133 [{"PaddingBottom"}]
      470 GETIMPORT                        R37 K72 [UDim.new]
      472 LOADN                            R38 0
      473 LOADN                            R39 1
      474 CALL                             R37 2 1
      475 SETTABLEKS                       R37 R36 K108 ["PaddingBottom"]
      477 CALL                             R34 2 1
      478 MOVE                             R35 R2
      479 LOADK                            R36 K134 ["#ResetPositionsButton"]
      480 DUPTABLE                         R37 K136 [{["Size"], ["BackgroundColor3"] = "$BackgroundPaper", ["BackgroundTransparency"] = 0}]
      481 GETIMPORT                        R38 K127 [UDim2.fromOffset]
      483 LOADN                            R39 24
      484 LOADN                            R40 24
      485 CALL                             R38 2 1
      486 SETTABLEKS                       R38 R37 K16 ["Size"]
      488 NEWTABLE                         R38 0 3
      490 MOVE                             R39 R2
      491 LOADK                            R40 K137 ["::UICorner"]
      492 DUPTABLE                         R41 K139 [{"CornerRadius"}]
      493 GETIMPORT                        R42 K72 [UDim.new]
      495 LOADN                            R43 0
      496 GETTABLEKS                       R44 R3 K140 ["buttonCornerRadius"]
      498 CALL                             R42 2 1
      499 SETTABLEKS                       R42 R41 K138 ["CornerRadius"]
      501 CALL                             R39 2 1
      502 MOVE                             R40 R2
      503 LOADK                            R41 K141 [">> ImageLabel"]
      504 DUPTABLE                         R42 K146 [{["Size"], ["Position"], ["AnchorPoint"], ["Image"] = "$ResetIcon", ["BackgroundTransparency"] = 1}]
      505 GETIMPORT                        R43 K47 [UDim2.fromScale]
      507 LOADK                            R44 K147 [0.6]
      508 LOADK                            R45 K147 [0.6]
      509 CALL                             R43 2 1
      510 SETTABLEKS                       R43 R42 K16 ["Size"]
      512 GETIMPORT                        R43 K47 [UDim2.fromScale]
      514 LOADK                            R44 K148 [0.5]
      515 LOADK                            R45 K148 [0.5]
      516 CALL                             R43 2 1
      517 SETTABLEKS                       R43 R42 K142 ["Position"]
      519 GETIMPORT                        R43 K52 [Vector2.new]
      521 LOADK                            R44 K148 [0.5]
      522 LOADK                            R45 K148 [0.5]
      523 CALL                             R43 2 1
      524 SETTABLEKS                       R43 R42 K143 ["AnchorPoint"]
      526 CALL                             R40 2 1
      527 MOVE                             R41 R2
      528 LOADK                            R42 K149 [":hover"]
      529 DUPTABLE                         R43 K152 [{["AutoButtonColor"] = False, ["BackgroundColor3"] = "$ActionHover"}]
      530 CALL                             R41 2 -1
      531 SETLIST                          R38 R39 -1 [1]
      533 CALL                             R35 3 -1
      534 SETLIST                          R32 R33 -1 [1]
      536 CALL                             R29 3 -1
      537 SETLIST                          R25 R26 -1 [1]
      539 CALL                             R22 3 1
      540 MOVE                             R23 R2
      541 LOADK                            R24 K153 [">> #SliderFrame"]
      542 DUPTABLE                         R25 K154 [{["AutomaticSize"], ["BackgroundTransparency"] = 1, ["FillDirection"]}]
      543 GETIMPORT                        R26 K105 [Enum.AutomaticSize.XY]
      545 SETTABLEKS                       R26 R25 K17 ["AutomaticSize"]
      547 GETIMPORT                        R26 K37 [Enum.FillDirection.Vertical]
      549 SETTABLEKS                       R26 R25 K30 ["FillDirection"]
      551 NEWTABLE                         R26 0 2
      553 MOVE                             R27 R2
      554 LOADK                            R28 K155 [">> #SliderLabel"]
      555 DUPTABLE                         R29 K103 [{["AutomaticSize"], ["BorderSizePixel"] = 0}]
      556 GETIMPORT                        R30 K105 [Enum.AutomaticSize.XY]
      558 SETTABLEKS                       R30 R29 K17 ["AutomaticSize"]
      560 NEWTABLE                         R30 0 1
      562 MOVE                             R31 R2
      563 LOADK                            R32 K106 ["::UIPadding"]
      564 DUPTABLE                         R33 K110 [{"PaddingTop", "PaddingBottom", "PaddingLeft"}]
      565 GETIMPORT                        R34 K72 [UDim.new]
      567 LOADN                            R35 0
      568 LOADN                            R36 5
      569 CALL                             R34 2 1
      570 SETTABLEKS                       R34 R33 K107 ["PaddingTop"]
      572 GETIMPORT                        R34 K72 [UDim.new]
      574 LOADN                            R35 0
      575 LOADN                            R36 3
      576 CALL                             R34 2 1
      577 SETTABLEKS                       R34 R33 K108 ["PaddingBottom"]
      579 GETIMPORT                        R34 K72 [UDim.new]
      581 LOADN                            R35 0
      582 LOADN                            R36 5
      583 CALL                             R34 2 1
      584 SETTABLEKS                       R34 R33 K109 ["PaddingLeft"]
      586 CALL                             R31 2 -1
      587 SETLIST                          R30 R31 -1 [1]
      589 CALL                             R27 3 1
      590 MOVE                             R28 R2
      591 LOADK                            R29 K156 [">> #TranslationSlider"]
      592 DUPTABLE                         R30 K157 [{"Size"}]
      593 GETIMPORT                        R31 K21 [UDim2.new]
      595 LOADN                            R32 1
      596 LOADN                            R33 0
      597 LOADN                            R34 0
      598 LOADN                            R35 35
      599 CALL                             R31 4 1
      600 SETTABLEKS                       R31 R30 K16 ["Size"]
      602 NEWTABLE                         R31 0 1
      604 MOVE                             R32 R2
      605 LOADK                            R33 K106 ["::UIPadding"]
      606 DUPTABLE                         R34 K158 [{"PaddingTop", "PaddingLeft"}]
      607 GETIMPORT                        R35 K72 [UDim.new]
      609 LOADN                            R36 0
      610 LOADN                            R37 60
      611 CALL                             R35 2 1
      612 SETTABLEKS                       R35 R34 K107 ["PaddingTop"]
      614 GETIMPORT                        R35 K72 [UDim.new]
      616 LOADN                            R36 0
      617 LOADN                            R37 10
      618 CALL                             R35 2 1
      619 SETTABLEKS                       R35 R34 K109 ["PaddingLeft"]
      621 CALL                             R32 2 -1
      622 SETLIST                          R31 R32 -1 [1]
      624 CALL                             R28 3 -1
      625 SETLIST                          R26 R27 -1 [1]
      627 CALL                             R23 3 -1
      628 SETLIST                          R20 R21 -1 [1]
      630 CALL                             R17 3 1
      631 MOVE                             R18 R2
      632 LOADK                            R19 K159 [">> #ResetPositionsTooltip"]
      633 DUPTABLE                         R20 K163 [{["AutomaticSize"], ["Position"], ["AnchorPoint"], ["BackgroundColor3"] = "$ResetAllToolTipBackgroundColor", ["TextColor3"] = "$ResetAllToolTipTextColor", ["ZIndex"]}]
      634 GETIMPORT                        R21 K105 [Enum.AutomaticSize.XY]
      636 SETTABLEKS                       R21 R20 K17 ["AutomaticSize"]
      638 GETIMPORT                        R21 K21 [UDim2.new]
      640 LOADN                            R22 1
      641 LOADN                            R23 -7
      642 LOADK                            R24 K148 [0.5]
      643 LOADN                            R25 15
      644 CALL                             R21 4 1
      645 SETTABLEKS                       R21 R20 K142 ["Position"]
      647 GETIMPORT                        R21 K52 [Vector2.new]
      649 LOADN                            R22 1
      650 LOADN                            R23 0
      651 CALL                             R21 2 1
      652 SETTABLEKS                       R21 R20 K143 ["AnchorPoint"]
      654 GETTABLEKS                       R21 R3 K164 ["ZIndexData"]
      656 GETTABLEKS                       R21 R21 K165 ["RESETALL_TOOLTIP"]
      658 SETTABLEKS                       R21 R20 K162 ["ZIndex"]
      660 NEWTABLE                         R21 0 4
      662 MOVE                             R22 R2
      663 LOADK                            R23 K166 [">> TextLabel"]
      664 DUPTABLE                         R24 K167 [{["TextColor3"] = "$ResetAllToolTipTextColor", ["TextXAlignment"], ["TextYAlignment"], ["AutomaticSize"], ["BackgroundTransparency"] = 0}]
      665 GETIMPORT                        R25 K83 [Enum.TextXAlignment.Center]
      667 SETTABLEKS                       R25 R24 K77 ["TextXAlignment"]
      669 GETIMPORT                        R25 K84 [Enum.TextYAlignment.Center]
      671 SETTABLEKS                       R25 R24 K78 ["TextYAlignment"]
      673 GETIMPORT                        R25 K105 [Enum.AutomaticSize.XY]
      675 SETTABLEKS                       R25 R24 K17 ["AutomaticSize"]
      677 CALL                             R22 2 1
      678 MOVE                             R23 R2
      679 LOADK                            R24 K137 ["::UICorner"]
      680 DUPTABLE                         R25 K139 [{"CornerRadius"}]
      681 GETIMPORT                        R26 K72 [UDim.new]
      683 LOADN                            R27 0
      684 GETTABLEKS                       R28 R3 K140 ["buttonCornerRadius"]
      686 CALL                             R26 2 1
      687 SETTABLEKS                       R26 R25 K138 ["CornerRadius"]
      689 CALL                             R23 2 1
      690 MOVE                             R24 R2
      691 LOADK                            R25 K85 ["::UIStroke"]
      692 DUPTABLE                         R26 K169 [{["Color"] = "$ResetAllToolTipBorderColor", ["ApplyStrokeMode"], ["Thickness"] = 0.6}]
      693 GETIMPORT                        R27 K91 [Enum.ApplyStrokeMode.Border]
      695 SETTABLEKS                       R27 R26 K87 ["ApplyStrokeMode"]
      697 CALL                             R24 2 1
      698 MOVE                             R25 R2
      699 LOADK                            R26 K106 ["::UIPadding"]
      700 DUPTABLE                         R27 K170 [{"PaddingLeft", "PaddingRight", "PaddingBottom"}]
      701 GETIMPORT                        R28 K72 [UDim.new]
      703 LOADN                            R29 0
      704 LOADN                            R30 5
      705 CALL                             R28 2 1
      706 SETTABLEKS                       R28 R27 K109 ["PaddingLeft"]
      708 GETIMPORT                        R28 K72 [UDim.new]
      710 LOADN                            R29 0
      711 LOADN                            R30 5
      712 CALL                             R28 2 1
      713 SETTABLEKS                       R28 R27 K116 ["PaddingRight"]
      715 GETIMPORT                        R28 K72 [UDim.new]
      717 LOADN                            R29 0
      718 LOADN                            R30 2
      719 CALL                             R28 2 1
      720 SETTABLEKS                       R28 R27 K108 ["PaddingBottom"]
      722 CALL                             R25 2 -1
      723 SETLIST                          R21 R22 -1 [1]
      725 CALL                             R18 3 1
      726 MOVE                             R19 R2
      727 LOADK                            R20 K171 [">> #Tooltip"]
      728 DUPTABLE                         R21 K174 [{["Size"], ["AutomaticSize"], ["Position"], ["AnchorPoint"], ["BackgroundColor3"] = "$InfoTooltipBackgroundColor", ["BorderSizePixel"] = 1, ["BorderColor3"] = "$TextPrimary", ["TextColor3"] = "$TextPrimary", ["TextSize"] = 14, ["TextXAlignment"], ["ZIndex"]}]
      729 GETIMPORT                        R22 K127 [UDim2.fromOffset]
      731 LOADN                            R23 340
      732 LOADN                            R24 0
      733 CALL                             R22 2 1
      734 SETTABLEKS                       R22 R21 K16 ["Size"]
      736 GETIMPORT                        R22 K26 [Enum.AutomaticSize.Y]
      738 SETTABLEKS                       R22 R21 K17 ["AutomaticSize"]
      740 GETIMPORT                        R22 K21 [UDim2.new]
      742 LOADN                            R23 0
      743 LOADN                            R24 2
      744 LOADK                            R25 K175 [-0.2]
      745 LOADN                            R26 0
      746 CALL                             R22 4 1
      747 SETTABLEKS                       R22 R21 K142 ["Position"]
      749 GETIMPORT                        R22 K52 [Vector2.new]
      751 LOADN                            R23 0
      752 LOADN                            R24 1
      753 CALL                             R22 2 1
      754 SETTABLEKS                       R22 R21 K143 ["AnchorPoint"]
      756 GETIMPORT                        R22 K176 [Enum.TextXAlignment.Left]
      758 SETTABLEKS                       R22 R21 K77 ["TextXAlignment"]
      760 GETTABLEKS                       R22 R3 K164 ["ZIndexData"]
      762 GETTABLEKS                       R22 R22 K177 ["VRCONTROLS_TOOLTIP"]
      764 SETTABLEKS                       R22 R21 K162 ["ZIndex"]
      766 NEWTABLE                         R22 0 6
      768 MOVE                             R23 R2
      769 LOADK                            R24 K137 ["::UICorner"]
      770 DUPTABLE                         R25 K139 [{"CornerRadius"}]
      771 GETIMPORT                        R26 K72 [UDim.new]
      773 LOADN                            R27 0
      774 LOADN                            R28 5
      775 CALL                             R26 2 1
      776 SETTABLEKS                       R26 R25 K138 ["CornerRadius"]
      778 CALL                             R23 2 1
      779 MOVE                             R24 R2
      780 LOADK                            R25 K85 ["::UIStroke"]
      781 DUPTABLE                         R26 K89 [{["Color"] = "$TextPrimary", ["ApplyStrokeMode"], ["Thickness"] = 1}]
      782 GETIMPORT                        R27 K91 [Enum.ApplyStrokeMode.Border]
      784 SETTABLEKS                       R27 R26 K87 ["ApplyStrokeMode"]
      786 CALL                             R24 2 1
      787 MOVE                             R25 R2
      788 LOADK                            R26 K27 ["::UIListLayout"]
      789 DUPTABLE                         R27 K178 [{"SortOrder", "HorizontalAlignment", "FillDirection", "Padding"}]
      790 GETIMPORT                        R28 K33 [Enum.SortOrder.LayoutOrder]
      792 SETTABLEKS                       R28 R27 K28 ["SortOrder"]
      794 GETIMPORT                        R28 K69 [Enum.HorizontalAlignment.Left]
      796 SETTABLEKS                       R28 R27 K29 ["HorizontalAlignment"]
      798 GETIMPORT                        R28 K37 [Enum.FillDirection.Vertical]
      800 SETTABLEKS                       R28 R27 K30 ["FillDirection"]
      802 GETIMPORT                        R28 K72 [UDim.new]
      804 LOADN                            R29 0
      805 LOADN                            R30 5
      806 CALL                             R28 2 1
      807 SETTABLEKS                       R28 R27 K64 ["Padding"]
      809 CALL                             R25 2 1
      810 MOVE                             R26 R2
      811 LOADK                            R27 K106 ["::UIPadding"]
      812 DUPTABLE                         R28 K180 [{["PaddingTop"] = "$TooltipPadding", ["PaddingBottom"] = "$TooltipPadding", ["PaddingLeft"] = "$TooltipPadding", ["PaddingRight"]}]
      813 GETIMPORT                        R29 K72 [UDim.new]
      815 LOADN                            R30 0
      816 LOADN                            R31 5
      817 CALL                             R29 2 1
      818 SETTABLEKS                       R29 R28 K116 ["PaddingRight"]
      820 CALL                             R26 2 1
      821 MOVE                             R27 R2
      822 LOADK                            R28 K166 [">> TextLabel"]
      823 DUPTABLE                         R29 K184 [{["TextColor3"] = "$TextPrimary", ["TextWrapped"] = True, ["TextXAlignment"], ["AutomaticSize"], ["Size"], ["RichText"] = True}]
      824 GETIMPORT                        R30 K176 [Enum.TextXAlignment.Left]
      826 SETTABLEKS                       R30 R29 K77 ["TextXAlignment"]
      828 GETIMPORT                        R30 K26 [Enum.AutomaticSize.Y]
      830 SETTABLEKS                       R30 R29 K17 ["AutomaticSize"]
      832 GETIMPORT                        R30 K47 [UDim2.fromScale]
      834 LOADN                            R31 1
      835 LOADN                            R32 0
      836 CALL                             R30 2 1
      837 SETTABLEKS                       R30 R29 K16 ["Size"]
      839 CALL                             R27 2 1
      840 MOVE                             R28 R2
      841 LOADK                            R29 K185 [">> .Component-VRMappingLabel"]
      842 DUPTABLE                         R30 K186 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
      843 GETIMPORT                        R31 K47 [UDim2.fromScale]
      845 LOADN                            R32 1
      846 LOADN                            R33 0
      847 CALL                             R31 2 1
      848 SETTABLEKS                       R31 R30 K16 ["Size"]
      850 GETIMPORT                        R31 K26 [Enum.AutomaticSize.Y]
      852 SETTABLEKS                       R31 R30 K17 ["AutomaticSize"]
      854 NEWTABLE                         R31 0 3
      856 MOVE                             R32 R2
      857 LOADK                            R33 K27 ["::UIListLayout"]
      858 DUPTABLE                         R34 K188 [{"SortOrder", "HorizontalAlignment", "FillDirection", "Padding", "ItemLineAlignment"}]
      859 GETIMPORT                        R35 K33 [Enum.SortOrder.LayoutOrder]
      861 SETTABLEKS                       R35 R34 K28 ["SortOrder"]
      863 GETIMPORT                        R35 K69 [Enum.HorizontalAlignment.Left]
      865 SETTABLEKS                       R35 R34 K29 ["HorizontalAlignment"]
      867 GETIMPORT                        R35 K67 [Enum.FillDirection.Horizontal]
      869 SETTABLEKS                       R35 R34 K30 ["FillDirection"]
      871 GETIMPORT                        R35 K72 [UDim.new]
      873 LOADN                            R36 0
      874 LOADN                            R37 5
      875 CALL                             R35 2 1
      876 SETTABLEKS                       R35 R34 K64 ["Padding"]
      878 GETIMPORT                        R35 K190 [Enum.ItemLineAlignment.Start]
      880 SETTABLEKS                       R35 R34 K187 ["ItemLineAlignment"]
      882 CALL                             R32 2 1
      883 MOVE                             R33 R2
      884 LOADK                            R34 K191 [">> #LeftText"]
      885 DUPTABLE                         R35 K157 [{"Size"}]
      886 GETIMPORT                        R36 K47 [UDim2.fromScale]
      888 LOADK                            R37 K192 [0.4]
      889 LOADN                            R38 0
      890 CALL                             R36 2 1
      891 SETTABLEKS                       R36 R35 K16 ["Size"]
      893 CALL                             R33 2 1
      894 MOVE                             R34 R2
      895 LOADK                            R35 K193 [">> #RightText"]
      896 DUPTABLE                         R36 K195 [{["TextColor3"] = "$TextSecondary"}]
      897 CALL                             R34 2 -1
      898 SETLIST                          R31 R32 -1 [1]
      900 CALL                             R28 3 -1
      901 SETLIST                          R22 R23 -1 [1]
      903 CALL                             R19 3 -1
      904 SETLIST                          R14 R15 -1 [1]
      906 CALL                             R11 3 -1
      907 SETLIST                          R8 R9 -1 [1]
      909 CALL                             R5 3 -1
      910 RETURN                           R5 -1
