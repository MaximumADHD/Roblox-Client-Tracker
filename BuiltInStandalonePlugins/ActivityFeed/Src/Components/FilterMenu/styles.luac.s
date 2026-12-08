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
       31 GETTABLEKS                       R4 R2 K12 ["buttonPaddingHorizontal"]
       33 GETTABLEKS                       R5 R2 K13 ["defaultPadding"]
       35 GETTABLEKS                       R6 R2 K14 ["filterHeaderHeight"]
       37 GETTABLEKS                       R7 R2 K15 ["checkBoxRowHeight"]
       39 GETTABLEKS                       R8 R2 K16 ["normalFontSize"]
       41 GETTABLEKS                       R9 R2 K17 ["headerFontSize"]
       43 GETIMPORT                        R10 K19 [game]
       45 LOADK                            R12 K20 ["ActivityHistoryCompactUI"]
       46 NAMECALL                         R10 R10 K21 ["GetFastFlag"]
       48 CALL                             R10 2 1
       49 MOVE                             R11 R3
       50 LOADK                            R12 K22 [".Component-FilterMenu"]
       51 DUPTABLE                         R13 K24 [{"BackgroundColor3"}]
       52 JUMPIFNOT                        R10 ; [+2]
       53 LOADK                            R14 K25 ["$FoundationColorsBackgroundDefault"]
       54 JUMP                             ; [+1]
       55 LOADK                            R14 K26 ["$ForegroundMain"]
       56 SETTABLEKS                       R14 R13 K23 ["BackgroundColor3"]
       58 NEWTABLE                         R14 0 3
       60 MOVE                             R15 R3
       61 LOADK                            R16 K27 [">> .Component-OptionButton"]
       62 DUPTABLE                         R17 K31 [{["AutoButtonColor"] = False, ["TextColor3"]}]
       63 JUMPIFNOT                        R10 ; [+2]
       64 LOADK                            R18 K32 ["$FoundationColorsContentEmphasis"]
       65 JUMP                             ; [+1]
       66 LOADK                            R18 K33 ["$TextPrimary"]
       67 SETTABLEKS                       R18 R17 K30 ["TextColor3"]
       69 NEWTABLE                         R18 0 2
       71 MOVE                             R19 R3
       72 LOADK                            R20 K34 ["::UICorner"]
       73 DUPTABLE                         R21 K36 [{"CornerRadius"}]
       74 GETIMPORT                        R22 K39 [UDim.new]
       76 LOADN                            R23 0
       77 LOADN                            R24 4
       78 CALL                             R22 2 1
       79 SETTABLEKS                       R22 R21 K35 ["CornerRadius"]
       81 CALL                             R19 2 1
       82 MOVE                             R20 R3
       83 LOADK                            R21 K40 ["::UIPadding"]
       84 DUPTABLE                         R22 K45 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
       85 GETIMPORT                        R23 K39 [UDim.new]
       87 LOADN                            R24 0
       88 MOVE                             R25 R4
       89 CALL                             R23 2 1
       90 SETTABLEKS                       R23 R22 K41 ["PaddingLeft"]
       92 GETIMPORT                        R23 K39 [UDim.new]
       94 LOADN                            R24 0
       95 MOVE                             R25 R4
       96 CALL                             R23 2 1
       97 SETTABLEKS                       R23 R22 K42 ["PaddingRight"]
       99 GETIMPORT                        R23 K39 [UDim.new]
      101 LOADN                            R24 0
      102 LOADN                            R25 0
      103 CALL                             R23 2 1
      104 SETTABLEKS                       R23 R22 K43 ["PaddingTop"]
      106 GETIMPORT                        R23 K39 [UDim.new]
      108 LOADN                            R24 0
      109 LOADN                            R25 0
      110 CALL                             R23 2 1
      111 SETTABLEKS                       R23 R22 K44 ["PaddingBottom"]
      113 CALL                             R20 2 -1
      114 SETLIST                          R18 R19 -1 [1]
      116 CALL                             R15 3 1
      117 MOVE                             R16 R3
      118 LOADK                            R17 K46 [">> #Header"]
      119 DUPTABLE                         R18 K48 [{"Size"}]
      120 GETIMPORT                        R19 K50 [UDim2.new]
      122 LOADN                            R20 1
      123 LOADN                            R21 0
      124 LOADN                            R22 0
      125 MOVE                             R23 R6
      126 CALL                             R19 4 1
      127 SETTABLEKS                       R19 R18 K47 ["Size"]
      129 NEWTABLE                         R19 0 4
      131 MOVE                             R20 R3
      132 LOADK                            R21 K40 ["::UIPadding"]
      133 DUPTABLE                         R22 K51 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      134 GETIMPORT                        R23 K39 [UDim.new]
      136 LOADN                            R24 0
      137 JUMPIFNOT                        R10 ; [+2]
      138 LOADN                            R25 2
      139 JUMP                             ; [+1]
      140 LOADN                            R25 4
      141 CALL                             R23 2 1
      142 SETTABLEKS                       R23 R22 K43 ["PaddingTop"]
      144 GETIMPORT                        R23 K39 [UDim.new]
      146 LOADN                            R24 0
      147 JUMPIFNOT                        R10 ; [+2]
      148 LOADN                            R25 1
      149 JUMP                             ; [+1]
      150 LOADN                            R25 4
      151 CALL                             R23 2 1
      152 SETTABLEKS                       R23 R22 K44 ["PaddingBottom"]
      154 GETIMPORT                        R23 K39 [UDim.new]
      156 LOADN                            R24 0
      157 LOADN                            R25 16
      158 CALL                             R23 2 1
      159 SETTABLEKS                       R23 R22 K41 ["PaddingLeft"]
      161 GETIMPORT                        R23 K39 [UDim.new]
      163 LOADN                            R24 0
      164 LOADN                            R25 16
      165 CALL                             R23 2 1
      166 SETTABLEKS                       R23 R22 K42 ["PaddingRight"]
      168 CALL                             R20 2 1
      169 MOVE                             R21 R3
      170 LOADK                            R22 K52 ["::UIListLayout"]
      171 DUPTABLE                         R23 K54 [{"HorizontalFlex"}]
      172 GETIMPORT                        R24 K58 [Enum.UIFlexAlignment.SpaceBetween]
      174 SETTABLEKS                       R24 R23 K53 ["HorizontalFlex"]
      176 CALL                             R21 2 1
      177 MOVE                             R22 R3
      178 LOADK                            R23 K59 ["> #Text"]
      179 DUPTABLE                         R24 K65 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["TextSize"], ["TextColor3"], ["TextXAlignment"]}]
      180 GETIMPORT                        R25 K67 [UDim2.fromScale]
      182 LOADN                            R26 0
      183 LOADN                            R27 1
      184 CALL                             R25 2 1
      185 SETTABLEKS                       R25 R24 K47 ["Size"]
      187 GETIMPORT                        R25 K69 [Enum.AutomaticSize.Y]
      189 SETTABLEKS                       R25 R24 K60 ["AutomaticSize"]
      191 SETTABLEKS                       R9 R24 K63 ["TextSize"]
      193 JUMPIFNOT                        R10 ; [+2]
      194 LOADK                            R25 K32 ["$FoundationColorsContentEmphasis"]
      195 JUMP                             ; [+1]
      196 LOADK                            R25 K33 ["$TextPrimary"]
      197 SETTABLEKS                       R25 R24 K30 ["TextColor3"]
      199 GETIMPORT                        R25 K71 [Enum.TextXAlignment.Left]
      201 SETTABLEKS                       R25 R24 K64 ["TextXAlignment"]
      203 CALL                             R22 2 1
      204 MOVE                             R23 R3
      205 LOADK                            R24 K72 ["> #Buttons"]
      206 NEWTABLE                         R25 0 0
      208 NEWTABLE                         R26 0 3
      210 MOVE                             R27 R3
      211 LOADK                            R28 K52 ["::UIListLayout"]
      212 DUPTABLE                         R29 K74 [{"Padding"}]
      213 GETIMPORT                        R30 K39 [UDim.new]
      215 LOADN                            R31 0
      216 MOVE                             R32 R5
      217 CALL                             R30 2 1
      218 SETTABLEKS                       R30 R29 K73 ["Padding"]
      220 CALL                             R27 2 1
      221 MOVE                             R28 R3
      222 LOADK                            R29 K75 ["> #Clear"]
      223 DUPTABLE                         R30 K77 [{["BackgroundColor3"] = "$SecondaryMain"}]
      224 NEWTABLE                         R31 0 1
      226 MOVE                             R32 R3
      227 LOADK                            R33 K78 [":hover"]
      228 DUPTABLE                         R34 K80 [{["BackgroundColor3"] = "$SecondaryHoverBackground"}]
      229 CALL                             R32 2 -1
      230 SETLIST                          R31 R32 -1 [1]
      232 CALL                             R28 3 1
      233 MOVE                             R29 R3
      234 LOADK                            R30 K81 ["> #Apply"]
      235 DUPTABLE                         R31 K83 [{["BackgroundColor3"] = "$PrimaryMain"}]
      236 NEWTABLE                         R32 0 1
      238 MOVE                             R33 R3
      239 LOADK                            R34 K78 [":hover"]
      240 DUPTABLE                         R35 K85 [{["BackgroundColor3"] = "$PrimaryHoverBackground"}]
      241 CALL                             R33 2 -1
      242 SETLIST                          R32 R33 -1 [1]
      244 CALL                             R29 3 -1
      245 SETLIST                          R26 R27 -1 [1]
      247 CALL                             R23 3 -1
      248 SETLIST                          R19 R20 -1 [1]
      250 CALL                             R16 3 1
      251 MOVE                             R17 R3
      252 LOADK                            R18 K86 ["> #Contents"]
      253 DUPTABLE                         R19 K90 [{["Size"], ["BorderSizePixel"] = 0, ["ScrollBarThickness"] = 0}]
      254 GETIMPORT                        R20 K50 [UDim2.new]
      256 LOADN                            R21 1
      257 LOADN                            R22 0
      258 LOADN                            R23 1
      259 MINUS                            R24 R6
      260 CALL                             R20 4 1
      261 SETTABLEKS                       R20 R19 K47 ["Size"]
      263 NEWTABLE                         R20 0 5
      265 MOVE                             R21 R3
      266 LOADK                            R22 K40 ["::UIPadding"]
      267 DUPTABLE                         R23 K51 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      268 GETIMPORT                        R24 K39 [UDim.new]
      270 LOADN                            R25 0
      271 LOADN                            R26 16
      272 CALL                             R24 2 1
      273 SETTABLEKS                       R24 R23 K43 ["PaddingTop"]
      275 GETIMPORT                        R24 K39 [UDim.new]
      277 LOADN                            R25 0
      278 LOADN                            R26 16
      279 CALL                             R24 2 1
      280 SETTABLEKS                       R24 R23 K44 ["PaddingBottom"]
      282 GETIMPORT                        R24 K39 [UDim.new]
      284 LOADN                            R25 0
      285 LOADN                            R26 16
      286 CALL                             R24 2 1
      287 SETTABLEKS                       R24 R23 K41 ["PaddingLeft"]
      289 GETIMPORT                        R24 K39 [UDim.new]
      291 LOADN                            R25 0
      292 LOADN                            R26 16
      293 CALL                             R24 2 1
      294 SETTABLEKS                       R24 R23 K42 ["PaddingRight"]
      296 CALL                             R21 2 1
      297 MOVE                             R22 R3
      298 LOADK                            R23 K91 ["> #Layout"]
      299 DUPTABLE                         R24 K74 [{"Padding"}]
      300 GETIMPORT                        R25 K39 [UDim.new]
      302 LOADN                            R26 0
      303 JUMPIFNOT                        R10 ; [+2]
      304 LOADN                            R27 12
      305 JUMP                             ; [+1]
      306 LOADN                            R27 24
      307 CALL                             R25 2 1
      308 SETTABLEKS                       R25 R24 K73 ["Padding"]
      310 CALL                             R22 2 1
      311 MOVE                             R23 R3
      312 LOADK                            R24 K92 [">> #ByDateRange"]
      313 NEWTABLE                         R25 0 0
      315 NEWTABLE                         R26 0 3
      317 MOVE                             R27 R3
      318 LOADK                            R28 K52 ["::UIListLayout"]
      319 DUPTABLE                         R29 K74 [{"Padding"}]
      320 GETIMPORT                        R30 K39 [UDim.new]
      322 LOADN                            R31 0
      323 MOVE                             R32 R5
      324 CALL                             R30 2 1
      325 SETTABLEKS                       R30 R29 K73 ["Padding"]
      327 CALL                             R27 2 1
      328 MOVE                             R28 R3
      329 LOADK                            R29 K93 ["> #Label"]
      330 DUPTABLE                         R30 K95 [{["AutomaticSize"], ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["BackgroundTransparency"] = 1}]
      331 GETIMPORT                        R31 K69 [Enum.AutomaticSize.Y]
      333 SETTABLEKS                       R31 R30 K60 ["AutomaticSize"]
      335 SETTABLEKS                       R8 R30 K63 ["TextSize"]
      337 JUMPIFNOT                        R10 ; [+2]
      338 LOADK                            R31 K32 ["$FoundationColorsContentEmphasis"]
      339 JUMP                             ; [+1]
      340 LOADK                            R31 K33 ["$TextPrimary"]
      341 SETTABLEKS                       R31 R30 K30 ["TextColor3"]
      343 GETIMPORT                        R31 K71 [Enum.TextXAlignment.Left]
      345 SETTABLEKS                       R31 R30 K64 ["TextXAlignment"]
      347 GETIMPORT                        R31 K97 [Enum.TextYAlignment.Center]
      349 SETTABLEKS                       R31 R30 K94 ["TextYAlignment"]
      351 CALL                             R28 2 1
      352 MOVE                             R29 R3
      353 LOADK                            R30 K98 ["> #ByDateRangeFilter"]
      354 DUPTABLE                         R31 K99 [{"Size", "AutomaticSize"}]
      355 GETIMPORT                        R32 K67 [UDim2.fromScale]
      357 LOADN                            R33 1
      358 LOADN                            R34 0
      359 CALL                             R32 2 1
      360 SETTABLEKS                       R32 R31 K47 ["Size"]
      362 GETIMPORT                        R32 K69 [Enum.AutomaticSize.Y]
      364 SETTABLEKS                       R32 R31 K60 ["AutomaticSize"]
      366 CALL                             R29 2 -1
      367 SETLIST                          R26 R27 -1 [1]
      369 CALL                             R23 3 1
      370 MOVE                             R24 R3
      371 LOADK                            R25 K100 [">> .Component-FilterMenu-By"]
      372 DUPTABLE                         R26 K101 [{["Size"], ["BackgroundTransparency"] = 1}]
      373 GETIMPORT                        R27 K50 [UDim2.new]
      375 LOADN                            R28 1
      376 LOADN                            R29 0
      377 LOADN                            R30 0
      378 GETTABLEKS                       R31 R2 K102 ["byHeight"]
      380 CALL                             R27 4 1
      381 SETTABLEKS                       R27 R26 K47 ["Size"]
      383 NEWTABLE                         R27 0 2
      385 MOVE                             R28 R3
      386 LOADK                            R29 K93 ["> #Label"]
      387 DUPTABLE                         R30 K104 [{["Position"], ["Size"], ["TextSize"], ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["BackgroundTransparency"] = 1}]
      388 GETIMPORT                        R31 K106 [UDim2.fromOffset]
      390 LOADN                            R32 2
      391 LOADN                            R33 0
      392 CALL                             R31 2 1
      393 SETTABLEKS                       R31 R30 K103 ["Position"]
      395 GETIMPORT                        R31 K67 [UDim2.fromScale]
      397 LOADK                            R32 K107 [0.5]
      398 LOADN                            R33 1
      399 CALL                             R31 2 1
      400 SETTABLEKS                       R31 R30 K47 ["Size"]
      402 SETTABLEKS                       R8 R30 K63 ["TextSize"]
      404 JUMPIFNOT                        R10 ; [+2]
      405 LOADK                            R31 K32 ["$FoundationColorsContentEmphasis"]
      406 JUMP                             ; [+1]
      407 LOADK                            R31 K33 ["$TextPrimary"]
      408 SETTABLEKS                       R31 R30 K30 ["TextColor3"]
      410 GETIMPORT                        R31 K71 [Enum.TextXAlignment.Left]
      412 SETTABLEKS                       R31 R30 K64 ["TextXAlignment"]
      414 GETIMPORT                        R31 K97 [Enum.TextYAlignment.Center]
      416 SETTABLEKS                       R31 R30 K94 ["TextYAlignment"]
      418 CALL                             R28 2 1
      419 MOVE                             R29 R3
      420 LOADK                            R30 K108 ["> #SelectAll"]
      421 DUPTABLE                         R31 K109 [{["Size"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["BackgroundTransparency"] = 1, ["TextColor3"]}]
      422 GETIMPORT                        R32 K67 [UDim2.fromScale]
      424 LOADK                            R33 K107 [0.5]
      425 LOADN                            R34 1
      426 CALL                             R32 2 1
      427 SETTABLEKS                       R32 R31 K47 ["Size"]
      429 SETTABLEKS                       R8 R31 K63 ["TextSize"]
      431 GETIMPORT                        R32 K111 [Enum.TextXAlignment.Right]
      433 SETTABLEKS                       R32 R31 K64 ["TextXAlignment"]
      435 GETIMPORT                        R32 K97 [Enum.TextYAlignment.Center]
      437 SETTABLEKS                       R32 R31 K94 ["TextYAlignment"]
      439 JUMPIFNOT                        R10 ; [+2]
      440 LOADK                            R32 K32 ["$FoundationColorsContentEmphasis"]
      441 JUMP                             ; [+1]
      442 LOADK                            R32 K33 ["$TextPrimary"]
      443 SETTABLEKS                       R32 R31 K30 ["TextColor3"]
      445 NEWTABLE                         R32 0 1
      447 MOVE                             R33 R3
      448 LOADK                            R34 K78 [":hover"]
      449 DUPTABLE                         R35 K112 [{"TextColor3"}]
      450 JUMPIFNOT                        R10 ; [+2]
      451 LOADK                            R36 K113 ["$FoundationColorsContentMuted"]
      452 JUMP                             ; [+1]
      453 LOADK                            R36 K114 ["$TextSecondary"]
      454 SETTABLEKS                       R36 R35 K30 ["TextColor3"]
      456 CALL                             R33 2 -1
      457 SETLIST                          R32 R33 -1 [1]
      459 CALL                             R29 3 -1
      460 SETLIST                          R27 R28 -1 [1]
      462 CALL                             R24 3 1
      463 MOVE                             R25 R3
      464 LOADK                            R26 K115 [">> .Component-FilterMenu-CheckBoxes"]
      465 DUPTABLE                         R27 K48 [{"Size"}]
      466 GETIMPORT                        R28 K50 [UDim2.new]
      468 LOADN                            R29 1
      469 LOADN                            R30 0
      470 LOADN                            R31 0
      471 MOVE                             R32 R7
      472 CALL                             R28 4 1
      473 SETTABLEKS                       R28 R27 K47 ["Size"]
      475 NEWTABLE                         R28 0 4
      477 MOVE                             R29 R3
      478 LOADK                            R30 K52 ["::UIListLayout"]
      479 DUPTABLE                         R31 K74 [{"Padding"}]
      480 GETIMPORT                        R32 K39 [UDim.new]
      482 LOADN                            R33 0
      483 MOVE                             R34 R5
      484 CALL                             R32 2 1
      485 SETTABLEKS                       R32 R31 K73 ["Padding"]
      487 CALL                             R29 2 1
      488 MOVE                             R30 R3
      489 LOADK                            R31 K116 [">> #CheckboxContainer"]
      490 DUPTABLE                         R32 K48 [{"Size"}]
      491 GETIMPORT                        R33 K106 [UDim2.fromOffset]
      493 LOADN                            R34 24
      494 MOVE                             R35 R7
      495 CALL                             R33 2 1
      496 SETTABLEKS                       R33 R32 K47 ["Size"]
      498 CALL                             R30 2 1
      499 MOVE                             R31 R3
      500 LOADK                            R32 K117 [">> .Component-Checkbox"]
      501 DUPTABLE                         R33 K118 [{"Position"}]
      502 GETIMPORT                        R34 K106 [UDim2.fromOffset]
      504 LOADN                            R35 0
      505 DIVK                             R37 R7 K120 [2]
      506 SUBK                             R36 R37 K119 [12]
      507 CALL                             R34 2 1
      508 SETTABLEKS                       R34 R33 K103 ["Position"]
      510 CALL                             R31 2 1
      511 MOVE                             R32 R3
      512 LOADK                            R33 K121 [">> .Component-CheckboxButton"]
      513 DUPTABLE                         R34 K122 [{["TextColor3"], ["Size"], ["BackgroundTransparency"] = 1, ["TextSize"], ["TextXAlignment"], ["TextYAlignment"]}]
      514 JUMPIFNOT                        R10 ; [+2]
      515 LOADK                            R35 K32 ["$FoundationColorsContentEmphasis"]
      516 JUMP                             ; [+1]
      517 LOADK                            R35 K33 ["$TextPrimary"]
      518 SETTABLEKS                       R35 R34 K30 ["TextColor3"]
      520 GETIMPORT                        R35 K50 [UDim2.new]
      522 LOADN                            R36 1
      523 LOADN                            R37 -100
      524 LOADN                            R38 0
      525 MOVE                             R39 R7
      526 CALL                             R35 4 1
      527 SETTABLEKS                       R35 R34 K47 ["Size"]
      529 SETTABLEKS                       R8 R34 K63 ["TextSize"]
      531 GETIMPORT                        R35 K71 [Enum.TextXAlignment.Left]
      533 SETTABLEKS                       R35 R34 K64 ["TextXAlignment"]
      535 GETIMPORT                        R35 K97 [Enum.TextYAlignment.Center]
      537 SETTABLEKS                       R35 R34 K94 ["TextYAlignment"]
      539 CALL                             R32 2 -1
      540 SETLIST                          R28 R29 -1 [1]
      542 CALL                             R25 3 -1
      543 SETLIST                          R20 R21 -1 [1]
      545 CALL                             R17 3 -1
      546 SETLIST                          R14 R15 -1 [1]
      548 CALL                             R11 3 -1
      549 RETURN                           R11 -1
