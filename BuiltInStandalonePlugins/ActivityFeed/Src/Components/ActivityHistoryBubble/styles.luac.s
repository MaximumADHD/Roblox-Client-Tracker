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
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K7 ["Src"]
       22 GETTABLEKS                       R3 R3 K8 ["Resources"]
       24 GETTABLEKS                       R3 R3 K9 ["StyleTips"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R3 R1 K10 ["Styling"]
       29 GETTABLEKS                       R3 R3 K11 ["createStyleRule"]
       31 GETTABLEKS                       R4 R2 K12 ["bubbleTopHeight"]
       33 GETTABLEKS                       R5 R2 K13 ["bubbleMiddleHeight"]
       35 GETTABLEKS                       R6 R2 K14 ["bubbleBottomHeight"]
       37 GETTABLEKS                       R7 R2 K15 ["bubbleHeight"]
       39 GETTABLEKS                       R8 R2 K16 ["bubblePaddingHalf"]
       41 GETTABLEKS                       R9 R2 K17 ["defaultPadding"]
       43 GETTABLEKS                       R10 R2 K18 ["smallPadding"]
       45 GETIMPORT                        R11 K20 [game]
       47 LOADK                            R13 K21 ["ActivityHistoryCompactUI"]
       48 NAMECALL                         R11 R11 K22 ["GetFastFlag"]
       50 CALL                             R11 2 1
       51 MOVE                             R12 R3
       52 LOADK                            R13 K23 [".Component-ActivityHistoryBubble"]
       53 DUPTABLE                         R14 K27 [{"Size", "AutomaticSize", "BackgroundColor3"}]
       54 GETIMPORT                        R15 K30 [UDim2.new]
       56 LOADN                            R16 1
       57 LOADN                            R17 0
       58 LOADN                            R18 0
       59 JUMPIFNOT                        R11 ; [+2]
       60 LOADN                            R19 0
       61 JUMP                             ; [+1]
       62 MOVE                             R19 R7
       63 CALL                             R15 4 1
       64 SETTABLEKS                       R15 R14 K24 ["Size"]
       66 GETIMPORT                        R15 K33 [Enum.AutomaticSize.Y]
       68 SETTABLEKS                       R15 R14 K25 ["AutomaticSize"]
       70 JUMPIFNOT                        R11 ; [+2]
       71 LOADK                            R15 K34 ["$FoundationColorsBackgroundDefault"]
       72 JUMP                             ; [+1]
       73 LOADK                            R15 K35 ["$ForegroundMain"]
       74 SETTABLEKS                       R15 R14 K26 ["BackgroundColor3"]
       76 NEWTABLE                         R15 0 8
       78 MOVE                             R16 R3
       79 LOADK                            R17 K36 ["::UICorner"]
       80 DUPTABLE                         R18 K38 [{"CornerRadius"}]
       81 GETIMPORT                        R19 K40 [UDim.new]
       83 LOADN                            R20 0
       84 JUMPIF                           R11 ; [+3]
       85 GETTABLEKS                       R21 R2 K41 ["bubbleCornerRadius"]
       87 JUMPIF                           R21 ; [+1]
       88 LOADN                            R21 0
       89 CALL                             R19 2 1
       90 SETTABLEKS                       R19 R18 K37 ["CornerRadius"]
       92 CALL                             R16 2 1
       93 MOVE                             R17 R3
       94 LOADK                            R18 K42 ["::UIStroke"]
       95 DUPTABLE                         R19 K46 [{["Color"], ["Thickness"] = 1}]
       96 JUMPIFNOT                        R11 ; [+2]
       97 LOADK                            R20 K47 ["$FoundationColorsShift300"]
       98 JUMP                             ; [+1]
       99 LOADK                            R20 K48 ["$Divider"]
      100 SETTABLEKS                       R20 R19 K43 ["Color"]
      102 CALL                             R17 2 1
      103 MOVE                             R18 R3
      104 LOADK                            R19 K49 ["::UIPadding"]
      105 DUPTABLE                         R20 K54 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      106 GETIMPORT                        R21 K40 [UDim.new]
      108 LOADN                            R22 0
      109 MOVE                             R23 R8
      110 CALL                             R21 2 1
      111 SETTABLEKS                       R21 R20 K50 ["PaddingTop"]
      113 GETIMPORT                        R21 K40 [UDim.new]
      115 LOADN                            R22 0
      116 MOVE                             R23 R8
      117 CALL                             R21 2 1
      118 SETTABLEKS                       R21 R20 K51 ["PaddingBottom"]
      120 GETIMPORT                        R21 K40 [UDim.new]
      122 LOADN                            R22 0
      123 MOVE                             R23 R8
      124 CALL                             R21 2 1
      125 SETTABLEKS                       R21 R20 K52 ["PaddingLeft"]
      127 GETIMPORT                        R21 K40 [UDim.new]
      129 LOADN                            R22 0
      130 MOVE                             R23 R8
      131 CALL                             R21 2 1
      132 SETTABLEKS                       R21 R20 K53 ["PaddingRight"]
      134 CALL                             R18 2 1
      135 MOVE                             R19 R3
      136 LOADK                            R20 K55 [":hover"]
      137 DUPTABLE                         R21 K56 [{"BackgroundColor3"}]
      138 JUMPIFNOT                        R11 ; [+2]
      139 LOADK                            R22 K57 ["$FoundationColorsShift100"]
      140 JUMP                             ; [+1]
      141 LOADK                            R22 K58 ["$ForegroundContrast"]
      142 SETTABLEKS                       R22 R21 K26 ["BackgroundColor3"]
      144 CALL                             R19 2 1
      145 MOVE                             R20 R3
      146 LOADK                            R21 K59 [">> TextLabel"]
      147 DUPTABLE                         R22 K62 [{["TextColor3"], ["BackgroundTransparency"] = 1}]
      148 JUMPIFNOT                        R11 ; [+2]
      149 LOADK                            R23 K63 ["$FoundationColorsContentEmphasis"]
      150 JUMP                             ; [+1]
      151 LOADK                            R23 K64 ["$TextPrimary"]
      152 SETTABLEKS                       R23 R22 K60 ["TextColor3"]
      154 CALL                             R20 2 1
      155 MOVE                             R21 R3
      156 LOADK                            R22 K65 ["> #Left"]
      157 DUPTABLE                         R23 K66 [{"Size"}]
      158 GETIMPORT                        R24 K30 [UDim2.new]
      160 LOADN                            R25 0
      161 LOADN                            R26 36
      162 LOADN                            R27 1
      163 LOADN                            R28 0
      164 CALL                             R24 4 1
      165 SETTABLEKS                       R24 R23 K24 ["Size"]
      167 NEWTABLE                         R24 0 4
      169 MOVE                             R25 R3
      170 LOADK                            R26 K67 ["> #Icon"]
      171 DUPTABLE                         R27 K69 [{"Position", "Size"}]
      172 GETIMPORT                        R28 K30 [UDim2.new]
      174 LOADN                            R29 0
      175 LOADN                            R30 0
      176 LOADN                            R31 0
      177 LOADN                            R32 0
      178 CALL                             R28 4 1
      179 SETTABLEKS                       R28 R27 K68 ["Position"]
      181 GETIMPORT                        R28 K71 [UDim2.fromOffset]
      183 LOADN                            R29 36
      184 LOADN                            R30 36
      185 CALL                             R28 2 1
      186 SETTABLEKS                       R28 R27 K24 ["Size"]
      188 CALL                             R25 2 1
      189 MOVE                             R26 R3
      190 LOADK                            R27 K72 ["> .RoundIcon"]
      191 NEWTABLE                         R28 0 0
      193 NEWTABLE                         R29 0 1
      195 MOVE                             R30 R3
      196 LOADK                            R31 K36 ["::UICorner"]
      197 DUPTABLE                         R32 K38 [{"CornerRadius"}]
      198 GETIMPORT                        R33 K40 [UDim.new]
      200 LOADN                            R34 0
      201 LOADN                            R35 18
      202 CALL                             R33 2 1
      203 SETTABLEKS                       R33 R32 K37 ["CornerRadius"]
      205 CALL                             R30 2 -1
      206 SETLIST                          R29 R30 -1 [1]
      208 CALL                             R26 3 1
      209 MOVE                             R27 R3
      210 LOADK                            R28 K73 ["> .SquareIcon"]
      211 NEWTABLE                         R29 0 0
      213 NEWTABLE                         R30 0 1
      215 MOVE                             R31 R3
      216 LOADK                            R32 K36 ["::UICorner"]
      217 DUPTABLE                         R33 K38 [{"CornerRadius"}]
      218 GETIMPORT                        R34 K40 [UDim.new]
      220 LOADN                            R35 0
      221 LOADN                            R36 5
      222 CALL                             R34 2 1
      223 SETTABLEKS                       R34 R33 K37 ["CornerRadius"]
      225 CALL                             R31 2 -1
      226 SETLIST                          R30 R31 -1 [1]
      228 CALL                             R27 3 1
      229 MOVE                             R28 R3
      230 LOADK                            R29 K74 [">.ScriptIcon"]
      231 DUPTABLE                         R30 K77 [{["Image"] = "$scripticon"}]
      232 CALL                             R28 2 -1
      233 SETLIST                          R24 R25 -1 [1]
      235 CALL                             R21 3 1
      236 MOVE                             R22 R3
      237 LOADK                            R23 K78 ["> #Right"]
      238 DUPTABLE                         R24 K66 [{"Size"}]
      239 GETIMPORT                        R25 K30 [UDim2.new]
      241 LOADN                            R26 1
      242 LOADN                            R27 -36
      243 LOADN                            R28 1
      244 LOADN                            R29 0
      245 CALL                             R25 4 1
      246 SETTABLEKS                       R25 R24 K24 ["Size"]
      248 NEWTABLE                         R25 0 5
      250 MOVE                             R26 R3
      251 LOADK                            R27 K49 ["::UIPadding"]
      252 DUPTABLE                         R28 K79 [{"PaddingLeft"}]
      253 GETIMPORT                        R29 K40 [UDim.new]
      255 LOADN                            R30 0
      256 MOVE                             R31 R9
      257 CALL                             R29 2 1
      258 SETTABLEKS                       R29 R28 K52 ["PaddingLeft"]
      260 CALL                             R26 2 1
      261 MOVE                             R27 R3
      262 LOADK                            R28 K59 [">> TextLabel"]
      263 DUPTABLE                         R29 K82 [{"TextXAlignment", "TextYAlignment"}]
      264 GETIMPORT                        R30 K84 [Enum.TextXAlignment.Left]
      266 SETTABLEKS                       R30 R29 K80 ["TextXAlignment"]
      268 GETIMPORT                        R30 K86 [Enum.TextYAlignment.Center]
      270 SETTABLEKS                       R30 R29 K81 ["TextYAlignment"]
      272 CALL                             R27 2 1
      273 MOVE                             R28 R3
      274 LOADK                            R29 K87 ["> #Top"]
      275 DUPTABLE                         R30 K66 [{"Size"}]
      276 GETIMPORT                        R31 K30 [UDim2.new]
      278 LOADN                            R32 1
      279 LOADN                            R33 0
      280 LOADN                            R34 0
      281 MOVE                             R35 R4
      282 CALL                             R31 4 1
      283 SETTABLEKS                       R31 R30 K24 ["Size"]
      285 NEWTABLE                         R31 0 3
      287 MOVE                             R32 R3
      288 LOADK                            R33 K88 ["> #DotDotDot"]
      289 DUPTABLE                         R34 K66 [{"Size"}]
      290 GETIMPORT                        R35 K71 [UDim2.fromOffset]
      292 MOVE                             R36 R4
      293 MOVE                             R37 R4
      294 CALL                             R35 2 1
      295 SETTABLEKS                       R35 R34 K24 ["Size"]
      297 NEWTABLE                         R35 0 1
      299 MOVE                             R36 R3
      300 LOADK                            R37 K89 ["> ImageButton"]
      301 DUPTABLE                         R38 K94 [{["BorderSizePixel"] = 0, ["Image"] = "$threedotsicon", ["ScaleType"], ["BackgroundColor3"]}]
      302 GETIMPORT                        R39 K96 [Enum.ScaleType.Fit]
      304 SETTABLEKS                       R39 R38 K93 ["ScaleType"]
      306 JUMPIFNOT                        R11 ; [+2]
      307 LOADK                            R39 K57 ["$FoundationColorsShift100"]
      308 JUMP                             ; [+1]
      309 LOADK                            R39 K58 ["$ForegroundContrast"]
      310 SETTABLEKS                       R39 R38 K26 ["BackgroundColor3"]
      312 NEWTABLE                         R39 0 2
      314 MOVE                             R40 R3
      315 LOADK                            R41 K55 [":hover"]
      316 DUPTABLE                         R42 K56 [{"BackgroundColor3"}]
      317 JUMPIFNOT                        R11 ; [+2]
      318 LOADK                            R43 K97 ["$FoundationColorsShift400"]
      319 JUMP                             ; [+1]
      320 LOADK                            R43 K98 ["$ActionHover"]
      321 SETTABLEKS                       R43 R42 K26 ["BackgroundColor3"]
      323 CALL                             R40 2 1
      324 MOVE                             R41 R3
      325 LOADK                            R42 K36 ["::UICorner"]
      326 DUPTABLE                         R43 K38 [{"CornerRadius"}]
      327 GETIMPORT                        R44 K40 [UDim.new]
      329 LOADN                            R45 0
      330 LOADN                            R46 2
      331 CALL                             R44 2 1
      332 SETTABLEKS                       R44 R43 K37 ["CornerRadius"]
      334 CALL                             R41 2 -1
      335 SETLIST                          R39 R40 -1 [1]
      337 CALL                             R36 3 -1
      338 SETLIST                          R35 R36 -1 [1]
      340 CALL                             R32 3 1
      341 MOVE                             R33 R3
      342 LOADK                            R34 K99 ["> #Date"]
      343 JUMPIFNOT                        R11 ; [+3]
      344 NEWTABLE                         R35 0 0
      346 JUMPIF                           R35 ; [+14]
      347 DUPTABLE                         R35 K101 [{["Size"], ["TextSize"], ["TextColor3"] = "$TextPrimary"}]
      348 GETIMPORT                        R36 K30 [UDim2.new]
      350 LOADN                            R37 1
      351 MINUS                            R38 R4
      352 LOADN                            R39 1
      353 LOADN                            R40 0
      354 CALL                             R36 4 1
      355 SETTABLEKS                       R36 R35 K24 ["Size"]
      357 GETTABLEKS                       R36 R2 K102 ["detailFontSize"]
      359 SETTABLEKS                       R36 R35 K100 ["TextSize"]
      361 CALL                             R33 2 1
      362 MOVE                             R34 R3
      363 LOADK                            R35 K103 ["> #Info"]
      364 JUMPIFNOT                        R11 ; [+11]
      365 DUPTABLE                         R36 K66 [{"Size"}]
      366 GETIMPORT                        R37 K30 [UDim2.new]
      368 LOADN                            R38 1
      369 MINUS                            R39 R4
      370 LOADN                            R40 1
      371 LOADN                            R41 0
      372 CALL                             R37 4 1
      373 SETTABLEKS                       R37 R36 K24 ["Size"]
      375 JUMPIF                           R36 ; [+2]
      376 NEWTABLE                         R36 0 0
      378 JUMPIFNOT                        R11 ; [+95]
      379 NEWTABLE                         R37 0 3
      381 MOVE                             R38 R3
      382 LOADK                            R39 K104 ["::UIListLayout"]
      383 DUPTABLE                         R40 K106 [{"Padding"}]
      384 GETIMPORT                        R41 K40 [UDim.new]
      386 LOADN                            R42 0
      387 LOADN                            R43 4
      388 CALL                             R41 2 1
      389 SETTABLEKS                       R41 R40 K105 ["Padding"]
      391 CALL                             R38 2 1
      392 MOVE                             R39 R3
      393 LOADK                            R40 K107 ["> TextLabel, >> TextLabel"]
      394 DUPTABLE                         R41 K108 [{"AutomaticSize", "TextSize", "TextColor3"}]
      395 GETIMPORT                        R42 K110 [Enum.AutomaticSize.XY]
      397 SETTABLEKS                       R42 R41 K25 ["AutomaticSize"]
      399 GETTABLEKS                       R42 R2 K102 ["detailFontSize"]
      401 SETTABLEKS                       R42 R41 K100 ["TextSize"]
      403 JUMPIFNOT                        R11 ; [+2]
      404 LOADK                            R42 K111 ["$FoundationColorsContentMuted"]
      405 JUMP                             ; [+1]
      406 LOADK                            R42 K112 ["$TextSecondary"]
      407 SETTABLEKS                       R42 R41 K60 ["TextColor3"]
      409 CALL                             R39 2 1
      410 MOVE                             R40 R3
      411 LOADK                            R41 K113 ["> #TargetNameContainer"]
      412 DUPTABLE                         R42 K114 [{"AutomaticSize"}]
      413 GETIMPORT                        R43 K110 [Enum.AutomaticSize.XY]
      415 SETTABLEKS                       R43 R42 K25 ["AutomaticSize"]
      417 NEWTABLE                         R43 0 1
      419 MOVE                             R44 R3
      420 LOADK                            R45 K115 ["> #MiniUserIconContainer"]
      421 DUPTABLE                         R46 K116 [{"Size", "AutomaticSize"}]
      422 GETIMPORT                        R47 K118 [UDim2.fromScale]
      424 LOADN                            R48 0
      425 LOADN                            R49 1
      426 CALL                             R47 2 1
      427 SETTABLEKS                       R47 R46 K24 ["Size"]
      429 GETIMPORT                        R47 K120 [Enum.AutomaticSize.X]
      431 SETTABLEKS                       R47 R46 K25 ["AutomaticSize"]
      433 NEWTABLE                         R47 0 3
      435 MOVE                             R48 R3
      436 LOADK                            R49 K49 ["::UIPadding"]
      437 DUPTABLE                         R50 K121 [{"PaddingRight"}]
      438 GETIMPORT                        R51 K40 [UDim.new]
      440 LOADN                            R52 0
      441 LOADN                            R53 2
      442 CALL                             R51 2 1
      443 SETTABLEKS                       R51 R50 K53 ["PaddingRight"]
      445 CALL                             R48 2 1
      446 MOVE                             R49 R3
      447 LOADK                            R50 K104 ["::UIListLayout"]
      448 DUPTABLE                         R51 K123 [{"VerticalAlignment"}]
      449 GETIMPORT                        R52 K124 [Enum.VerticalAlignment.Center]
      451 SETTABLEKS                       R52 R51 K122 ["VerticalAlignment"]
      453 CALL                             R49 2 1
      454 MOVE                             R50 R3
      455 LOADK                            R51 K125 ["> #MiniUserIcon"]
      456 DUPTABLE                         R52 K127 [{["Size"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["Image"] = "$miniuser"}]
      457 GETIMPORT                        R53 K71 [UDim2.fromOffset]
      459 LOADN                            R54 12
      460 LOADN                            R55 12
      461 CALL                             R53 2 1
      462 SETTABLEKS                       R53 R52 K24 ["Size"]
      464 CALL                             R50 2 -1
      465 SETLIST                          R47 R48 -1 [1]
      467 CALL                             R44 3 -1
      468 SETLIST                          R43 R44 -1 [1]
      470 CALL                             R40 3 -1
      471 SETLIST                          R37 R38 -1 [1]
      473 JUMPIF                           R37 ; [+2]
      474 NEWTABLE                         R37 0 0
      476 CALL                             R34 3 -1
      477 SETLIST                          R31 R32 -1 [1]
      479 CALL                             R28 3 1
      480 MOVE                             R29 R3
      481 LOADK                            R30 K128 ["> #Middle"]
      482 DUPTABLE                         R31 K116 [{"Size", "AutomaticSize"}]
      483 GETIMPORT                        R32 K30 [UDim2.new]
      485 LOADN                            R33 1
      486 LOADN                            R34 0
      487 LOADN                            R35 0
      488 MOVE                             R36 R5
      489 CALL                             R32 4 1
      490 SETTABLEKS                       R32 R31 K24 ["Size"]
      492 GETIMPORT                        R32 K33 [Enum.AutomaticSize.Y]
      494 SETTABLEKS                       R32 R31 K25 ["AutomaticSize"]
      496 NEWTABLE                         R32 0 2
      498 MOVE                             R33 R3
      499 LOADK                            R34 K49 ["::UIPadding"]
      500 DUPTABLE                         R35 K129 [{"PaddingBottom"}]
      501 GETIMPORT                        R36 K40 [UDim.new]
      503 LOADN                            R37 0
      504 MOVE                             R38 R9
      505 CALL                             R36 2 1
      506 SETTABLEKS                       R36 R35 K51 ["PaddingBottom"]
      508 CALL                             R33 2 1
      509 MOVE                             R34 R3
      510 LOADK                            R35 K130 ["> #Description"]
      511 DUPTABLE                         R36 K114 [{"AutomaticSize"}]
      512 GETIMPORT                        R37 K110 [Enum.AutomaticSize.XY]
      514 SETTABLEKS                       R37 R36 K25 ["AutomaticSize"]
      516 NEWTABLE                         R37 0 4
      518 MOVE                             R38 R3
      519 LOADK                            R39 K104 ["::UIListLayout"]
      520 DUPTABLE                         R40 K132 [{"HorizontalFlex"}]
      521 GETIMPORT                        R41 K135 [Enum.UIFlexAlignment.Fill]
      523 SETTABLEKS                       R41 R40 K131 ["HorizontalFlex"]
      525 CALL                             R38 2 1
      526 MOVE                             R39 R3
      527 LOADK                            R40 K136 [">> #LinkButton"]
      528 DUPTABLE                         R41 K138 [{["TextColor3"] = "$TextLink"}]
      529 CALL                             R39 2 1
      530 MOVE                             R40 R3
      531 LOADK                            R41 K139 [">> #ShowMore"]
      532 DUPTABLE                         R42 K138 [{["TextColor3"] = "$TextLink"}]
      533 CALL                             R40 2 1
      534 MOVE                             R41 R3
      535 LOADK                            R42 K140 ["> .SecondaryText >> TextLabel"]
      536 DUPTABLE                         R43 K142 [{["TextColor3"] = "$SecondaryContrast"}]
      537 CALL                             R41 2 -1
      538 SETLIST                          R37 R38 -1 [1]
      540 CALL                             R34 3 -1
      541 SETLIST                          R32 R33 -1 [1]
      543 CALL                             R29 3 1
      544 MOVE                             R30 R3
      545 LOADK                            R31 K143 ["> #Bottom"]
      546 DUPTABLE                         R32 K116 [{"Size", "AutomaticSize"}]
      547 GETIMPORT                        R33 K71 [UDim2.fromOffset]
      549 LOADN                            R34 0
      550 MOVE                             R35 R6
      551 CALL                             R33 2 1
      552 SETTABLEKS                       R33 R32 K24 ["Size"]
      554 GETIMPORT                        R33 K120 [Enum.AutomaticSize.X]
      556 SETTABLEKS                       R33 R32 K25 ["AutomaticSize"]
      558 NEWTABLE                         R33 0 4
      560 MOVE                             R34 R3
      561 LOADK                            R35 K36 ["::UICorner"]
      562 DUPTABLE                         R36 K38 [{"CornerRadius"}]
      563 GETIMPORT                        R37 K40 [UDim.new]
      565 LOADN                            R38 0
      566 LOADN                            R39 2
      567 CALL                             R37 2 1
      568 SETTABLEKS                       R37 R36 K37 ["CornerRadius"]
      570 CALL                             R34 2 1
      571 MOVE                             R35 R3
      572 LOADK                            R36 K55 [":hover"]
      573 DUPTABLE                         R37 K56 [{"BackgroundColor3"}]
      574 JUMPIFNOT                        R11 ; [+2]
      575 LOADK                            R38 K97 ["$FoundationColorsShift400"]
      576 JUMP                             ; [+1]
      577 LOADK                            R38 K98 ["$ActionHover"]
      578 SETTABLEKS                       R38 R37 K26 ["BackgroundColor3"]
      580 CALL                             R35 2 1
      581 MOVE                             R36 R3
      582 LOADK                            R37 K144 ["> #IconFrame"]
      583 DUPTABLE                         R38 K114 [{"AutomaticSize"}]
      584 GETIMPORT                        R39 K110 [Enum.AutomaticSize.XY]
      586 SETTABLEKS                       R39 R38 K25 ["AutomaticSize"]
      588 NEWTABLE                         R39 0 2
      590 MOVE                             R40 R3
      591 LOADK                            R41 K49 ["::UIPadding"]
      592 DUPTABLE                         R42 K121 [{"PaddingRight"}]
      593 GETIMPORT                        R43 K40 [UDim.new]
      595 LOADN                            R44 0
      596 MOVE                             R45 R10
      597 CALL                             R43 2 1
      598 SETTABLEKS                       R43 R42 K53 ["PaddingRight"]
      600 CALL                             R40 2 1
      601 MOVE                             R41 R3
      602 LOADK                            R42 K67 ["> #Icon"]
      603 DUPTABLE                         R43 K66 [{"Size"}]
      604 GETIMPORT                        R44 K71 [UDim2.fromOffset]
      606 LOADN                            R45 16
      607 LOADN                            R46 16
      608 CALL                             R44 2 1
      609 SETTABLEKS                       R44 R43 K24 ["Size"]
      611 NEWTABLE                         R44 0 1
      613 MOVE                             R45 R3
      614 LOADK                            R46 K36 ["::UICorner"]
      615 DUPTABLE                         R47 K38 [{"CornerRadius"}]
      616 GETIMPORT                        R48 K40 [UDim.new]
      618 LOADN                            R49 0
      619 LOADN                            R50 8
      620 CALL                             R48 2 1
      621 SETTABLEKS                       R48 R47 K37 ["CornerRadius"]
      623 CALL                             R45 2 -1
      624 SETLIST                          R44 R45 -1 [1]
      626 CALL                             R41 3 -1
      627 SETLIST                          R39 R40 -1 [1]
      629 CALL                             R36 3 1
      630 MOVE                             R37 R3
      631 LOADK                            R38 K145 ["> #TargetName"]
      632 DUPTABLE                         R39 K146 [{["Size"], ["AutomaticSize"], ["TextSize"], ["TextColor3"] = "$TextPrimary", ["TextXAlignment"], ["TextYAlignment"], ["BackgroundTransparency"] = 1}]
      633 GETIMPORT                        R40 K118 [UDim2.fromScale]
      635 LOADN                            R41 0
      636 LOADN                            R42 1
      637 CALL                             R40 2 1
      638 SETTABLEKS                       R40 R39 K24 ["Size"]
      640 GETIMPORT                        R40 K120 [Enum.AutomaticSize.X]
      642 SETTABLEKS                       R40 R39 K25 ["AutomaticSize"]
      644 GETTABLEKS                       R40 R2 K102 ["detailFontSize"]
      646 SETTABLEKS                       R40 R39 K100 ["TextSize"]
      648 GETIMPORT                        R40 K84 [Enum.TextXAlignment.Left]
      650 SETTABLEKS                       R40 R39 K80 ["TextXAlignment"]
      652 GETIMPORT                        R40 K86 [Enum.TextYAlignment.Center]
      654 SETTABLEKS                       R40 R39 K81 ["TextYAlignment"]
      656 NEWTABLE                         R40 0 1
      658 MOVE                             R41 R3
      659 LOADK                            R42 K55 [":hover"]
      660 DUPTABLE                         R43 K148 [{"Font"}]
      661 GETTABLEKS                       R44 R2 K149 ["boldedFont"]
      663 SETTABLEKS                       R44 R43 K147 ["Font"]
      665 CALL                             R41 2 -1
      666 SETLIST                          R40 R41 -1 [1]
      668 CALL                             R37 3 -1
      669 SETLIST                          R33 R34 -1 [1]
      671 CALL                             R30 3 -1
      672 SETLIST                          R25 R26 -1 [1]
      674 CALL                             R22 3 1
      675 MOVE                             R23 R3
      676 LOADK                            R24 K150 [".TargetIcon ::UICorner"]
      677 DUPTABLE                         R25 K38 [{"CornerRadius"}]
      678 GETIMPORT                        R26 K40 [UDim.new]
      680 LOADN                            R27 0
      681 LOADN                            R28 8
      682 CALL                             R26 2 1
      683 SETTABLEKS                       R26 R25 K37 ["CornerRadius"]
      685 CALL                             R23 2 -1
      686 SETLIST                          R15 R16 -1 [1]
      688 CALL                             R12 3 -1
      689 RETURN                           R12 -1
