PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["IsDropdownMenuVisible"]
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETUPVAL                         R2 1
        5 LENGTH                           R1 R2
        6 LOADN                            R2 0
        7 JUMPIFLT                         R2 R1 ; [+2]
        9 RETURN                           R0 0
       10 LOADK                            R3 K1 ["PluginGui"]
       11 NAMECALL                         R1 R0 K2 ["FindFirstAncestorWhichIsA"]
       13 CALL                             R1 2 1
       14 JUMPIFNOTEQKNIL                  R1 ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R2 2
       18 GETTABLEKS                       R2 R2 K3 ["current"]
       20 NAMECALL                         R4 R1 K4 ["GetRelativeMousePosition"]
       22 CALL                             R4 1 -1
       23 NAMECALL                         R2 R2 K5 ["SetPosition"]
       25 CALL                             R2 -1 0
       26 GETUPVAL                         R2 3
       27 LOADB                            R3 1
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClick"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 0
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+21]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["current"]
        7 GETTABLEKS                       R4 R0 K1 ["AbsolutePosition"]
        9 GETIMPORT                        R5 K4 [Vector2.new]
       11 GETTABLEKS                       R7 R0 K6 ["AbsoluteSize"]
       13 GETTABLEKS                       R7 R7 K7 ["X"]
       15 DIVK                             R6 R7 K5 [2]
       16 GETTABLEKS                       R7 R0 K6 ["AbsoluteSize"]
       18 GETTABLEKS                       R7 R7 K8 ["Y"]
       20 CALL                             R5 2 1
       21 ADD                              R3 R4 R5
       22 NAMECALL                         R1 R1 K9 ["SetPosition"]
       24 CALL                             R1 2 0
       25 GETUPVAL                         R1 2
       26 GETUPVAL                         R3 3
       27 NOT                              R2 R3
       28 CALL                             R1 1 0
       29 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 LOADK                            R4 K1 ["PointingHand"]
        8 CALL                             R3 1 2
        9 GETUPVAL                         R5 3
       10 LOADB                            R6 0
       11 CALL                             R5 1 2
       12 GETUPVAL                         R7 3
       13 LOADNIL                          R8
       14 CALL                             R7 1 2
       15 GETUPVAL                         R9 3
       16 GETIMPORT                        R10 K4 [Vector2.new]
       18 LOADN                            R11 0
       19 LOADN                            R12 0
       20 CALL                             R10 2 -1
       21 CALL                             R9 -1 2
       22 GETUPVAL                         R11 4
       23 LOADNIL                          R12
       24 CALL                             R11 1 1
       25 LOADNIL                          R12
       26 GETUPVAL                         R13 5
       27 JUMPIFNOT                        R13 ; [+5]
       28 GETUPVAL                         R13 6
       29 GETIMPORT                        R14 K6 [Vector2.zero]
       31 CALL                             R13 1 1
       32 MOVE                             R12 R13
       33 GETUPVAL                         R13 7
       34 GETTABLEKS                       R13 R13 K7 ["useContextMenuActions"]
       36 CALL                             R13 0 1
       37 GETUPVAL                         R14 8
       38 GETTABLEKS                       R15 R0 K8 ["Cell"]
       40 MOVE                             R16 R13
       41 JUMPIF                           R16 ; [+2]
       42 NEWTABLE                         R16 0 0
       44 CALL                             R14 2 1
       45 LOADNIL                          R15
       46 GETUPVAL                         R16 5
       47 JUMPIFNOT                        R16 ; [+19]
       48 GETUPVAL                         R16 9
       49 GETTABLEKS                       R16 R16 K9 ["useCallback"]
       51 NEWCLOSURE                       R17 P0
       52 CAPTURE                          VAL R0
       53 CAPTURE                          VAL R14
       54 CAPTURE                          REF R12
       55 CAPTURE                          VAL R6
       56 NEWTABLE                         R18 0 4
       58 GETTABLEKS                       R19 R0 K10 ["IsDropdownMenuVisible"]
       60 MOVE                             R20 R14
       61 MOVE                             R21 R12
       62 MOVE                             R22 R6
       63 SETLIST                          R18 R19 4 [1]
       65 CALL                             R16 2 1
       66 MOVE                             R15 R16
       67 GETTABLEKS                       R16 R0 K8 ["Cell"]
       69 GETTABLEKS                       R16 R16 K11 ["IsPlaceholder"]
       71 JUMPIFNOT                        R16 ; [+18]
       72 GETUPVAL                         R16 9
       73 GETTABLEKS                       R16 R16 K12 ["createElement"]
       75 GETUPVAL                         R17 10
       76 GETTABLEKS                       R17 R17 K13 ["Component"]
       78 DUPTABLE                         R18 K16 [{"Size", "Position"}]
       79 GETTABLEKS                       R19 R0 K14 ["Size"]
       81 SETTABLEKS                       R19 R18 K14 ["Size"]
       83 GETTABLEKS                       R19 R0 K15 ["Position"]
       85 SETTABLEKS                       R19 R18 K15 ["Position"]
       87 CALL                             R16 2 -1
       88 CLOSEUPVALS                      R12
       89 RETURN                           R16 -1
       90 GETTABLEKS                       R16 R0 K8 ["Cell"]
       92 GETUPVAL                         R18 11
       93 GETTABLEKS                       R19 R16 K17 ["ReachStatus"]
       95 CALL                             R18 1 1
       96 JUMPIFNOTEQKNIL                  R18 ; [+2]
       98 LOADB                            R17 0 +1
       99 LOADB                            R17 1
      100 LOADNIL                          R18
      101 GETTABLEKS                       R19 R16 K18 ["LastViewed"]
      103 JUMPIFNOT                        R19 ; [+6]
      104 GETUPVAL                         R19 12
      105 GETTABLEKS                       R20 R16 K18 ["LastViewed"]
      107 MOVE                             R21 R1
      108 CALL                             R19 2 1
      109 MOVE                             R18 R19
      110 NEWTABLE                         R19 0 0
      112 GETTABLEKS                       R20 R16 K19 ["TeamCreatePresence"]
      114 JUMPIFNOT                        R20 ; [+166]
      115 LOADN                            R20 2
      116 GETTABLEKS                       R22 R16 K19 ["TeamCreatePresence"]
      118 LENGTH                           R21 R22
      119 JUMPIFNOTEQKN                    R21 K20 [3] ; [+2]
      121 LOADN                            R20 3
      122 LOADN                            R23 1
      123 GETTABLEKS                       R26 R16 K19 ["TeamCreatePresence"]
      125 LENGTH                           R25 R26
      126 FASTCALL2                        MATH_MIN R25 R20 ; [+4]
      128 MOVE                             R26 R20
      129 GETIMPORT                        R24 K23 [math.min]
      131 CALL                             R24 2 1
      132 MOVE                             R21 R24
      133 LOADN                            R22 1
      134 FORNPREP                         R21
      135 MOVE                             R25 R19
      136 GETUPVAL                         R26 9
      137 GETTABLEKS                       R26 R26 K12 ["createElement"]
      139 LOADK                            R27 K24 ["Frame"]
      140 NEWTABLE                         R28 2 0
      142 GETIMPORT                        R29 K27 [UDim2.fromOffset]
      144 LOADN                            R30 35
      145 LOADN                            R31 35
      146 CALL                             R29 2 1
      147 SETTABLEKS                       R29 R28 K14 ["Size"]
      149 GETUPVAL                         R29 9
      150 GETTABLEKS                       R29 R29 K28 ["Tag"]
      152 LOADK                            R30 K29 ["X-Fit X-Middle X-Center StartPage-TeamCreateOnlineBackground StartPage-Circular"]
      153 SETTABLE                         R30 R28 R29
      154 NEWTABLE                         R29 0 1
      156 GETUPVAL                         R30 9
      157 GETTABLEKS                       R30 R30 K12 ["createElement"]
      159 LOADK                            R31 K24 ["Frame"]
      160 NEWTABLE                         R32 2 0
      162 GETIMPORT                        R33 K27 [UDim2.fromOffset]
      164 LOADN                            R34 30
      165 LOADN                            R35 30
      166 CALL                             R33 2 1
      167 SETTABLEKS                       R33 R32 K14 ["Size"]
      169 GETUPVAL                         R33 9
      170 GETTABLEKS                       R33 R33 K28 ["Tag"]
      172 LOADK                            R34 K30 ["X-Fit X-Middle X-Center StartPage-Standard StartPage-Circular"]
      173 SETTABLE                         R34 R32 R33
      174 NEWTABLE                         R33 0 1
      176 GETUPVAL                         R34 9
      177 GETTABLEKS                       R34 R34 K12 ["createElement"]
      179 GETUPVAL                         R35 13
      180 DUPTABLE                         R36 K32 [{"Style", "Size"}]
      181 DUPTABLE                         R37 K34 [{"Image"}]
      182 GETTABLEKS                       R39 R16 K19 ["TeamCreatePresence"]
      184 GETTABLE                         R38 R39 R23
      185 SETTABLEKS                       R38 R37 K33 ["Image"]
      187 SETTABLEKS                       R37 R36 K31 ["Style"]
      189 GETIMPORT                        R37 K27 [UDim2.fromOffset]
      191 LOADN                            R38 30
      192 LOADN                            R39 30
      193 CALL                             R37 2 1
      194 SETTABLEKS                       R37 R36 K14 ["Size"]
      196 CALL                             R34 2 -1
      197 SETLIST                          R33 R34 -1 [1]
      199 CALL                             R30 3 -1
      200 SETLIST                          R29 R30 -1 [1]
      202 CALL                             R26 3 -1
      203 FASTCALL                         TABLE_INSERT ; [+2]
      204 GETIMPORT                        R24 K37 [table.insert]
      206 CALL                             R24 -1 0
      207 FORNLOOP                         R21
      208 GETTABLEKS                       R22 R16 K19 ["TeamCreatePresence"]
      210 LENGTH                           R21 R22
      211 LOADN                            R22 3
      212 JUMPIFNOTLT                      R22 R21 ; [+68]
      214 MOVE                             R22 R19
      215 GETUPVAL                         R23 9
      216 GETTABLEKS                       R23 R23 K12 ["createElement"]
      218 LOADK                            R24 K24 ["Frame"]
      219 NEWTABLE                         R25 2 0
      221 GETIMPORT                        R26 K27 [UDim2.fromOffset]
      223 LOADN                            R27 35
      224 LOADN                            R28 35
      225 CALL                             R26 2 1
      226 SETTABLEKS                       R26 R25 K14 ["Size"]
      228 GETUPVAL                         R26 9
      229 GETTABLEKS                       R26 R26 K28 ["Tag"]
      231 LOADK                            R27 K30 ["X-Fit X-Middle X-Center StartPage-Standard StartPage-Circular"]
      232 SETTABLE                         R27 R25 R26
      233 NEWTABLE                         R26 0 1
      235 GETUPVAL                         R27 9
      236 GETTABLEKS                       R27 R27 K12 ["createElement"]
      238 LOADK                            R28 K38 ["TextLabel"]
      239 NEWTABLE                         R29 8 0
      241 GETIMPORT                        R30 K27 [UDim2.fromOffset]
      243 LOADN                            R31 30
      244 LOADN                            R32 30
      245 CALL                             R30 2 1
      246 SETTABLEKS                       R30 R29 K14 ["Size"]
      248 LOADK                            R31 K39 ["+"]
      249 GETTABLEKS                       R36 R16 K19 ["TeamCreatePresence"]
      251 LENGTH                           R35 R36
      252 SUBK                             R34 R35 K20 [3]
      253 ADDK                             R33 R34 K40 [1]
      254 FASTCALL1                        TOSTRING R33 ; [+2]
      255 GETIMPORT                        R32 K42 [tostring]
      257 CALL                             R32 1 1
      258 CONCAT                           R30 R31 R32
      259 SETTABLEKS                       R30 R29 K43 ["Text"]
      261 GETIMPORT                        R30 K47 [Enum.Font.BuilderSans]
      263 SETTABLEKS                       R30 R29 K45 ["Font"]
      265 LOADN                            R30 18
      266 SETTABLEKS                       R30 R29 K48 ["TextSize"]
      268 GETUPVAL                         R30 9
      269 GETTABLEKS                       R30 R30 K28 ["Tag"]
      271 LOADK                            R31 K49 ["X-Fit X-Transparent StartPage-StandardDarkTextColor"]
      272 SETTABLE                         R31 R29 R30
      273 CALL                             R27 2 -1
      274 SETLIST                          R26 R27 -1 [1]
      276 CALL                             R23 3 -1
      277 FASTCALL                         TABLE_INSERT ; [+2]
      278 GETIMPORT                        R21 K37 [table.insert]
      280 CALL                             R21 -1 0
      281 LOADNIL                          R20
      282 GETTABLEKS                       R21 R16 K50 ["ImageUrl"]
      284 JUMPIFNOT                        R21 ; [+86]
      285 GETUPVAL                         R21 9
      286 GETTABLEKS                       R21 R21 K12 ["createElement"]
      288 GETUPVAL                         R22 13
      289 NEWTABLE                         R23 4 0
      291 DUPTABLE                         R24 K34 [{"Image"}]
      292 GETTABLEKS                       R25 R16 K50 ["ImageUrl"]
      294 SETTABLEKS                       R25 R24 K33 ["Image"]
      296 SETTABLEKS                       R24 R23 K31 ["Style"]
      298 GETTABLEKS                       R24 R0 K51 ["ImageSize"]
      300 SETTABLEKS                       R24 R23 K14 ["Size"]
      302 MOVE                             R24 R2
      303 CALL                             R24 0 1
      304 SETTABLEKS                       R24 R23 K52 ["LayoutOrder"]
      306 GETUPVAL                         R24 9
      307 GETTABLEKS                       R24 R24 K28 ["Tag"]
      309 LOADK                            R25 K53 ["X-Corner"]
      310 SETTABLE                         R25 R23 R24
      311 DUPTABLE                         R24 K56 [{"Difficulty", "Collaborators"}]
      312 GETTABLEKS                       R26 R0 K57 ["IsDifficultyVisible"]
      314 JUMPIFNOT                        R26 ; [+35]
      315 GETTABLEKS                       R26 R16 K54 ["Difficulty"]
      317 JUMPIFNOT                        R26 ; [+32]
      318 GETTABLEKS                       R26 R16 K54 ["Difficulty"]
      320 JUMPIFEQKS                       R26 K58 [""] ; [+29]
      322 GETUPVAL                         R25 9
      323 GETTABLEKS                       R25 R25 K12 ["createElement"]
      325 LOADK                            R26 K24 ["Frame"]
      326 NEWTABLE                         R27 1 0
      328 GETUPVAL                         R28 9
      329 GETTABLEKS                       R28 R28 K28 ["Tag"]
      331 LOADK                            R29 K59 ["X-Pad X-Fill X-Top X-Left X-Transparent"]
      332 SETTABLE                         R29 R27 R28
      333 GETUPVAL                         R28 9
      334 GETTABLEKS                       R28 R28 K12 ["createElement"]
      336 GETUPVAL                         R29 14
      337 DUPTABLE                         R30 K62 [{"text", "variant"}]
      338 GETTABLEKS                       R31 R16 K54 ["Difficulty"]
      340 SETTABLEKS                       R31 R30 K60 ["text"]
      342 GETUPVAL                         R31 15
      343 GETTABLEKS                       R31 R31 K63 ["Neutral"]
      345 SETTABLEKS                       R31 R30 K61 ["variant"]
      347 CALL                             R28 2 -1
      348 CALL                             R25 -1 1
      349 JUMP                             ; [+1]
      350 LOADNIL                          R25
      351 SETTABLEKS                       R25 R24 K54 ["Difficulty"]
      353 GETUPVAL                         R25 9
      354 GETTABLEKS                       R25 R25 K12 ["createElement"]
      356 LOADK                            R26 K24 ["Frame"]
      357 NEWTABLE                         R27 1 0
      359 GETUPVAL                         R28 9
      360 GETTABLEKS                       R28 R28 K28 ["Tag"]
      362 LOADK                            R29 K64 ["X-Pad X-Bottom X-Right X-Fill X-Row X-Transparent"]
      363 SETTABLE                         R29 R27 R28
      364 MOVE                             R28 R19
      365 CALL                             R25 3 1
      366 SETTABLEKS                       R25 R24 K55 ["Collaborators"]
      368 CALL                             R21 3 1
      369 MOVE                             R20 R21
      370 JUMP                             ; [+63]
      371 GETTABLEKS                       R21 R16 K65 ["NoLoadableImage"]
      373 JUMPIFNOT                        R21 ; [+47]
      374 GETUPVAL                         R21 9
      375 GETTABLEKS                       R21 R21 K12 ["createElement"]
      377 LOADK                            R22 K24 ["Frame"]
      378 NEWTABLE                         R23 4 0
      380 GETTABLEKS                       R24 R0 K51 ["ImageSize"]
      382 SETTABLEKS                       R24 R23 K14 ["Size"]
      384 LOADK                            R24 K66 [0.84]
      385 SETTABLEKS                       R24 R23 K67 ["BackgroundTransparency"]
      387 MOVE                             R24 R2
      388 CALL                             R24 0 1
      389 SETTABLEKS                       R24 R23 K52 ["LayoutOrder"]
      391 GETUPVAL                         R24 9
      392 GETTABLEKS                       R24 R24 K28 ["Tag"]
      394 LOADK                            R25 K68 ["X-Corner X-Center X-Middle StartPage-StandardDarkBackground"]
      395 SETTABLE                         R25 R23 R24
      396 GETUPVAL                         R24 9
      397 GETTABLEKS                       R24 R24 K12 ["createElement"]
      399 GETUPVAL                         R25 13
      400 NEWTABLE                         R26 4 0
      402 DUPTABLE                         R27 K70 [{["Image"] = "rbxasset://studio_svg_textures/Lua/StartPage/Light/SI-Standard/Placeholder.png"}]
      403 SETTABLEKS                       R27 R26 K31 ["Style"]
      405 GETIMPORT                        R27 K27 [UDim2.fromOffset]
      407 LOADN                            R28 100
      408 LOADN                            R29 100
      409 CALL                             R27 2 1
      410 SETTABLEKS                       R27 R26 K14 ["Size"]
      412 GETUPVAL                         R27 9
      413 GETTABLEKS                       R27 R27 K28 ["Tag"]
      415 LOADK                            R28 K53 ["X-Corner"]
      416 SETTABLE                         R28 R26 R27
      417 CALL                             R24 2 -1
      418 CALL                             R21 -1 1
      419 MOVE                             R20 R21
      420 JUMP                             ; [+13]
      421 GETUPVAL                         R21 9
      422 GETTABLEKS                       R21 R21 K12 ["createElement"]
      424 GETUPVAL                         R22 10
      425 GETTABLEKS                       R22 R22 K13 ["Component"]
      427 DUPTABLE                         R23 K71 [{"Size"}]
      428 GETTABLEKS                       R24 R0 K51 ["ImageSize"]
      430 SETTABLEKS                       R24 R23 K14 ["Size"]
      432 CALL                             R21 2 1
      433 MOVE                             R20 R21
      434 GETUPVAL                         R21 9
      435 GETTABLEKS                       R21 R21 K12 ["createElement"]
      437 LOADK                            R22 K72 ["TextButton"]
      438 NEWTABLE                         R23 8 0
      440 GETTABLEKS                       R24 R0 K15 ["Position"]
      442 SETTABLEKS                       R24 R23 K15 ["Position"]
      444 GETTABLEKS                       R24 R0 K14 ["Size"]
      446 SETTABLEKS                       R24 R23 K14 ["Size"]
      448 GETUPVAL                         R24 9
      449 GETTABLEKS                       R24 R24 K73 ["Event"]
      451 GETTABLEKS                       R24 R24 K74 ["Activated"]
      453 NEWCLOSURE                       R25 P1
      454 CAPTURE                          VAL R0
      455 CAPTURE                          VAL R16
      456 CAPTURE                          VAL R6
      457 SETTABLE                         R25 R23 R24
      458 GETUPVAL                         R24 9
      459 GETTABLEKS                       R24 R24 K73 ["Event"]
      461 GETTABLEKS                       R24 R24 K75 ["SecondaryActivated"]
      463 GETUPVAL                         R26 5
      464 JUMPIFNOT                        R26 ; [+2]
      465 MOVE                             R25 R15
      466 JUMP                             ; [+1]
      467 LOADNIL                          R25
      468 SETTABLE                         R25 R23 R24
      469 GETUPVAL                         R24 9
      470 GETTABLEKS                       R24 R24 K73 ["Event"]
      472 GETTABLEKS                       R24 R24 K76 ["MouseEnter"]
      474 SETTABLE                         R3 R23 R24
      475 GETUPVAL                         R24 9
      476 GETTABLEKS                       R24 R24 K73 ["Event"]
      478 GETTABLEKS                       R24 R24 K77 ["MouseLeave"]
      480 SETTABLE                         R4 R23 R24
      481 GETUPVAL                         R24 9
      482 GETTABLEKS                       R24 R24 K28 ["Tag"]
      484 LOADK                            R25 K78 ["X-Transparent data-testid=--start-page-InfoTile"]
      485 SETTABLE                         R25 R23 R24
      486 DUPTABLE                         R24 K80 [{"Child"}]
      487 GETUPVAL                         R25 9
      488 GETTABLEKS                       R25 R25 K12 ["createElement"]
      490 LOADK                            R26 K24 ["Frame"]
      491 NEWTABLE                         R27 1 0
      493 GETUPVAL                         R28 9
      494 GETTABLEKS                       R28 R28 K28 ["Tag"]
      496 LOADK                            R29 K81 ["X-Fill StartPage-TileBackground StartPage-TilePadding StartPage-RoundedCorner8 X-Column"]
      497 SETTABLE                         R29 R27 R28
      498 DUPTABLE                         R28 K83 [{"Image", "Body"}]
      499 SETTABLEKS                       R20 R28 K33 ["Image"]
      501 GETUPVAL                         R29 9
      502 GETTABLEKS                       R29 R29 K12 ["createElement"]
      504 LOADK                            R30 K24 ["Frame"]
      505 NEWTABLE                         R31 2 0
      507 MOVE                             R32 R2
      508 CALL                             R32 0 1
      509 SETTABLEKS                       R32 R31 K52 ["LayoutOrder"]
      511 GETUPVAL                         R32 9
      512 GETTABLEKS                       R32 R32 K28 ["Tag"]
      514 LOADK                            R33 K84 ["X-Fit X-Row StartPage-DescPadding X-Transparent"]
      515 SETTABLE                         R33 R31 R32
      516 DUPTABLE                         R32 K88 [{"Options", "Kebab", "Focus"}]
      517 GETUPVAL                         R33 9
      518 GETTABLEKS                       R33 R33 K12 ["createElement"]
      520 LOADK                            R34 K24 ["Frame"]
      521 NEWTABLE                         R35 4 0
      523 GETIMPORT                        R36 K89 [UDim2.new]
      525 LOADN                            R37 0
      526 LOADN                            R38 170
      527 LOADN                            R39 1
      528 LOADN                            R40 -200
      529 CALL                             R36 4 1
      530 SETTABLEKS                       R36 R35 K14 ["Size"]
      532 MOVE                             R36 R2
      533 CALL                             R36 0 1
      534 SETTABLEKS                       R36 R35 K52 ["LayoutOrder"]
      536 GETUPVAL                         R36 9
      537 GETTABLEKS                       R36 R36 K28 ["Tag"]
      539 LOADK                            R37 K90 ["X-Fit X-Top StartPage-SearchResultRowColumn X-Transparent"]
      540 SETTABLE                         R37 R35 R36
      541 DUPTABLE                         R36 K98 [{"Privacy", "Title", "CollaborationRestriction", "FormattedDate", "Description", "CreatorName", "Categories"}]
      542 GETTABLEKS                       R38 R0 K99 ["IsPrivacyVisible"]
      544 JUMPIFNOT                        R38 ; [+143]
      545 GETTABLEKS                       R38 R16 K100 ["PrivacyType"]
      547 JUMPIF                           R38 ; [+3]
      548 GETTABLEKS                       R38 R16 K101 ["Audiences"]
      550 JUMPIFNOT                        R38 ; [+137]
      551 GETUPVAL                         R37 9
      552 GETTABLEKS                       R37 R37 K12 ["createElement"]
      554 LOADK                            R38 K24 ["Frame"]
      555 NEWTABLE                         R39 2 0
      557 MOVE                             R40 R2
      558 CALL                             R40 0 1
      559 SETTABLEKS                       R40 R39 K52 ["LayoutOrder"]
      561 GETUPVAL                         R40 9
      562 GETTABLEKS                       R40 R40 K28 ["Tag"]
      564 LOADK                            R41 K102 ["X-RowS X-Fit X-Transparent"]
      565 SETTABLE                         R41 R39 R40
      566 DUPTABLE                         R40 K105 [{"PrivacyBadge", "BuildSealBadge"}]
      567 JUMPIF                           R17 ; [+51]
      568 GETUPVAL                         R41 9
      569 GETTABLEKS                       R41 R41 K12 ["createElement"]
      571 GETUPVAL                         R42 16
      572 DUPTABLE                         R43 K114 [{"PrivacyType", "Audiences", "ContentMaturity", "IsFriendsOnly", "CreatorType", "CoreContentSelectStatus", "CoreContentReasons", "AgeRecommendation", "IsSequestered", "IsDiscoveryBlocked", "LayoutOrder"}]
      573 GETTABLEKS                       R44 R16 K100 ["PrivacyType"]
      575 SETTABLEKS                       R44 R43 K100 ["PrivacyType"]
      577 GETTABLEKS                       R44 R16 K101 ["Audiences"]
      579 SETTABLEKS                       R44 R43 K101 ["Audiences"]
      581 GETTABLEKS                       R44 R16 K106 ["ContentMaturity"]
      583 SETTABLEKS                       R44 R43 K106 ["ContentMaturity"]
      585 GETTABLEKS                       R44 R16 K107 ["IsFriendsOnly"]
      587 SETTABLEKS                       R44 R43 K107 ["IsFriendsOnly"]
      589 GETTABLEKS                       R44 R16 K108 ["CreatorType"]
      591 SETTABLEKS                       R44 R43 K108 ["CreatorType"]
      593 GETTABLEKS                       R44 R16 K109 ["CoreContentSelectStatus"]
      595 SETTABLEKS                       R44 R43 K109 ["CoreContentSelectStatus"]
      597 GETTABLEKS                       R44 R16 K110 ["CoreContentReasons"]
      599 SETTABLEKS                       R44 R43 K110 ["CoreContentReasons"]
      601 GETTABLEKS                       R44 R16 K111 ["AgeRecommendation"]
      603 SETTABLEKS                       R44 R43 K111 ["AgeRecommendation"]
      605 GETTABLEKS                       R44 R16 K112 ["IsSequestered"]
      607 SETTABLEKS                       R44 R43 K112 ["IsSequestered"]
      609 GETTABLEKS                       R44 R16 K113 ["IsDiscoveryBlocked"]
      611 SETTABLEKS                       R44 R43 K113 ["IsDiscoveryBlocked"]
      613 MOVE                             R44 R2
      614 CALL                             R44 0 1
      615 SETTABLEKS                       R44 R43 K52 ["LayoutOrder"]
      617 CALL                             R41 2 1
      618 JUMP                             ; [+14]
      619 GETUPVAL                         R41 9
      620 GETTABLEKS                       R41 R41 K12 ["createElement"]
      622 GETUPVAL                         R42 17
      623 DUPTABLE                         R43 K115 [{"ReachStatus", "LayoutOrder"}]
      624 GETTABLEKS                       R44 R16 K17 ["ReachStatus"]
      626 SETTABLEKS                       R44 R43 K17 ["ReachStatus"]
      628 MOVE                             R44 R2
      629 CALL                             R44 0 1
      630 SETTABLEKS                       R44 R43 K52 ["LayoutOrder"]
      632 CALL                             R41 2 1
      633 SETTABLEKS                       R41 R40 K103 ["PrivacyBadge"]
      635 GETTABLEKS                       R42 R16 K116 ["IsBuildSealed"]
      637 JUMPIFNOT                        R42 ; [+45]
      638 GETUPVAL                         R41 9
      639 GETTABLEKS                       R41 R41 K12 ["createElement"]
      641 GETUPVAL                         R42 14
      642 DUPTABLE                         R43 K118 [{"icon", "text", "variant", "LayoutOrder"}]
      643 GETUPVAL                         R45 18
      644 JUMPIFNOT                        R45 ; [+17]
      645 DUPTABLE                         R44 K122 [{"name", "position", "iconVariant"}]
      646 GETUPVAL                         R45 19
      647 GETTABLEKS                       R45 R45 K123 ["Nebula"]
      649 SETTABLEKS                       R45 R44 K119 ["name"]
      651 GETUPVAL                         R45 20
      652 GETTABLEKS                       R45 R45 K124 ["Left"]
      654 SETTABLEKS                       R45 R44 K120 ["position"]
      656 GETUPVAL                         R45 21
      657 GETTABLEKS                       R45 R45 K125 ["Filled"]
      659 SETTABLEKS                       R45 R44 K121 ["iconVariant"]
      661 JUMP                             ; [+1]
      662 LOADNIL                          R44
      663 SETTABLEKS                       R44 R43 K117 ["icon"]
      665 LOADK                            R46 K126 ["Plugin"]
      666 LOADK                            R47 K104 ["BuildSealBadge"]
      667 NAMECALL                         R44 R1 K127 ["getText"]
      669 CALL                             R44 3 1
      670 SETTABLEKS                       R44 R43 K60 ["text"]
      672 GETUPVAL                         R44 15
      673 GETTABLEKS                       R44 R44 K128 ["Contrast"]
      675 SETTABLEKS                       R44 R43 K61 ["variant"]
      677 MOVE                             R44 R2
      678 CALL                             R44 0 1
      679 SETTABLEKS                       R44 R43 K52 ["LayoutOrder"]
      681 CALL                             R41 2 1
      682 JUMP                             ; [+1]
      683 LOADNIL                          R41
      684 SETTABLEKS                       R41 R40 K104 ["BuildSealBadge"]
      686 CALL                             R37 3 1
      687 JUMP                             ; [+1]
      688 LOADNIL                          R37
      689 SETTABLEKS                       R37 R36 K91 ["Privacy"]
      691 GETUPVAL                         R37 9
      692 GETTABLEKS                       R37 R37 K12 ["createElement"]
      694 LOADK                            R38 K38 ["TextLabel"]
      695 NEWTABLE                         R39 8 0
      697 GETIMPORT                        R40 K131 [Enum.AutomaticSize.Y]
      699 SETTABLEKS                       R40 R39 K129 ["AutomaticSize"]
      701 GETTABLEKS                       R40 R16 K132 ["Name"]
      703 SETTABLEKS                       R40 R39 K43 ["Text"]
      705 LOADB                            R40 1
      706 SETTABLEKS                       R40 R39 K133 ["TextWrapped"]
      708 GETIMPORT                        R40 K136 [Enum.TextTruncate.AtEnd]
      710 SETTABLEKS                       R40 R39 K134 ["TextTruncate"]
      712 GETIMPORT                        R40 K138 [Enum.TextXAlignment.Left]
      714 SETTABLEKS                       R40 R39 K137 ["TextXAlignment"]
      716 GETIMPORT                        R40 K89 [UDim2.new]
      718 LOADN                            R41 1
      719 LOADN                            R42 -30
      720 LOADN                            R43 0
      721 LOADN                            R44 0
      722 CALL                             R40 4 1
      723 SETTABLEKS                       R40 R39 K14 ["Size"]
      725 MOVE                             R40 R2
      726 CALL                             R40 0 1
      727 SETTABLEKS                       R40 R39 K52 ["LayoutOrder"]
      729 GETUPVAL                         R40 9
      730 GETTABLEKS                       R40 R40 K28 ["Tag"]
      732 LOADK                            R41 K139 ["StartPage-TextColor StartPage-TextSize StartPage-FontBold X-Transparent"]
      733 SETTABLE                         R41 R39 R40
      734 DUPTABLE                         R40 K71 [{"Size"}]
      735 GETUPVAL                         R41 9
      736 GETTABLEKS                       R41 R41 K12 ["createElement"]
      738 LOADK                            R42 K140 ["UISizeConstraint"]
      739 DUPTABLE                         R43 K142 [{"MaxSize"}]
      740 GETIMPORT                        R44 K4 [Vector2.new]
      742 LOADK                            R45 K143 [Infinity]
      743 LOADN                            R46 50
      744 CALL                             R44 2 1
      745 SETTABLEKS                       R44 R43 K141 ["MaxSize"]
      747 CALL                             R41 2 1
      748 SETTABLEKS                       R41 R40 K14 ["Size"]
      750 CALL                             R37 3 1
      751 SETTABLEKS                       R37 R36 K92 ["Title"]
      753 GETTABLEKS                       R38 R16 K144 ["IsGame"]
      755 JUMPIFNOT                        R38 ; [+40]
      756 GETTABLEKS                       R38 R16 K145 ["IsAgeRestrictedCollaboration"]
      758 JUMPIFNOT                        R38 ; [+37]
      759 GETUPVAL                         R37 9
      760 GETTABLEKS                       R37 R37 K12 ["createElement"]
      762 LOADK                            R38 K24 ["Frame"]
      763 NEWTABLE                         R39 2 0
      765 MOVE                             R40 R2
      766 CALL                             R40 0 1
      767 SETTABLEKS                       R40 R39 K52 ["LayoutOrder"]
      769 GETUPVAL                         R40 9
      770 GETTABLEKS                       R40 R40 K28 ["Tag"]
      772 LOADK                            R41 K146 ["X-Fit X-Transparent"]
      773 SETTABLE                         R41 R39 R40
      774 DUPTABLE                         R40 K148 [{"Badge"}]
      775 GETUPVAL                         R41 9
      776 GETTABLEKS                       R41 R41 K12 ["createElement"]
      778 GETUPVAL                         R42 22
      779 DUPTABLE                         R43 K151 [{"label", "UniverseId"}]
      780 LOADK                            R46 K126 ["Plugin"]
      781 LOADK                            R47 K152 ["ExperienceStatus.Collaborate"]
      782 NAMECALL                         R44 R1 K127 ["getText"]
      784 CALL                             R44 3 1
      785 SETTABLEKS                       R44 R43 K149 ["label"]
      787 GETTABLEKS                       R44 R16 K153 ["Id"]
      789 SETTABLEKS                       R44 R43 K150 ["UniverseId"]
      791 CALL                             R41 2 1
      792 SETTABLEKS                       R41 R40 K147 ["Badge"]
      794 CALL                             R37 3 1
      795 JUMP                             ; [+1]
      796 LOADNIL                          R37
      797 SETTABLEKS                       R37 R36 K93 ["CollaborationRestriction"]
      799 JUMPIFNOT                        R18 ; [+37]
      800 GETTABLEKS                       R38 R0 K154 ["IsDateModifiedVisible"]
      802 JUMPIFNOT                        R38 ; [+34]
      803 GETUPVAL                         R37 9
      804 GETTABLEKS                       R37 R37 K12 ["createElement"]
      806 LOADK                            R38 K38 ["TextLabel"]
      807 NEWTABLE                         R39 8 0
      809 LOADK                            R42 K126 ["Plugin"]
      810 LOADK                            R43 K155 ["LastModified"]
      811 DUPTABLE                         R44 K157 [{"lastModified"}]
      812 SETTABLEKS                       R18 R44 K156 ["lastModified"]
      814 NAMECALL                         R40 R1 K127 ["getText"]
      816 CALL                             R40 4 1
      817 SETTABLEKS                       R40 R39 K43 ["Text"]
      819 LOADN                            R40 12
      820 SETTABLEKS                       R40 R39 K48 ["TextSize"]
      822 GETIMPORT                        R40 K138 [Enum.TextXAlignment.Left]
      824 SETTABLEKS                       R40 R39 K137 ["TextXAlignment"]
      826 MOVE                             R40 R2
      827 CALL                             R40 0 1
      828 SETTABLEKS                       R40 R39 K52 ["LayoutOrder"]
      830 GETUPVAL                         R40 9
      831 GETTABLEKS                       R40 R40 K28 ["Tag"]
      833 LOADK                            R41 K158 ["X-Fit StartPage-MutedTextColor X-Transparent StartPage-Font"]
      834 SETTABLE                         R41 R39 R40
      835 CALL                             R37 2 1
      836 JUMP                             ; [+1]
      837 LOADNIL                          R37
      838 SETTABLEKS                       R37 R36 K94 ["FormattedDate"]
      840 GETTABLEKS                       R38 R16 K95 ["Description"]
      842 JUMPIFNOT                        R38 ; [+34]
      843 GETTABLEKS                       R38 R0 K159 ["IsDescriptionVisible"]
      845 JUMPIFNOT                        R38 ; [+31]
      846 GETUPVAL                         R37 9
      847 GETTABLEKS                       R37 R37 K12 ["createElement"]
      849 LOADK                            R38 K38 ["TextLabel"]
      850 NEWTABLE                         R39 8 0
      852 GETTABLEKS                       R40 R16 K95 ["Description"]
      854 SETTABLEKS                       R40 R39 K43 ["Text"]
      856 LOADN                            R40 12
      857 SETTABLEKS                       R40 R39 K48 ["TextSize"]
      859 LOADB                            R40 1
      860 SETTABLEKS                       R40 R39 K133 ["TextWrapped"]
      862 GETIMPORT                        R40 K138 [Enum.TextXAlignment.Left]
      864 SETTABLEKS                       R40 R39 K137 ["TextXAlignment"]
      866 MOVE                             R40 R2
      867 CALL                             R40 0 1
      868 SETTABLEKS                       R40 R39 K52 ["LayoutOrder"]
      870 GETUPVAL                         R40 9
      871 GETTABLEKS                       R40 R40 K28 ["Tag"]
      873 LOADK                            R41 K158 ["X-Fit StartPage-MutedTextColor X-Transparent StartPage-Font"]
      874 SETTABLE                         R41 R39 R40
      875 CALL                             R37 2 1
      876 JUMP                             ; [+1]
      877 LOADNIL                          R37
      878 SETTABLEKS                       R37 R36 K95 ["Description"]
      880 GETTABLEKS                       R38 R16 K96 ["CreatorName"]
      882 JUMPIFNOT                        R38 ; [+34]
      883 GETTABLEKS                       R38 R0 K160 ["IsCreatorNameVisible"]
      885 JUMPIFNOT                        R38 ; [+31]
      886 GETUPVAL                         R37 9
      887 GETTABLEKS                       R37 R37 K12 ["createElement"]
      889 LOADK                            R38 K38 ["TextLabel"]
      890 NEWTABLE                         R39 8 0
      892 GETTABLEKS                       R40 R16 K96 ["CreatorName"]
      894 SETTABLEKS                       R40 R39 K43 ["Text"]
      896 LOADN                            R40 12
      897 SETTABLEKS                       R40 R39 K48 ["TextSize"]
      899 LOADB                            R40 1
      900 SETTABLEKS                       R40 R39 K133 ["TextWrapped"]
      902 GETIMPORT                        R40 K138 [Enum.TextXAlignment.Left]
      904 SETTABLEKS                       R40 R39 K137 ["TextXAlignment"]
      906 MOVE                             R40 R2
      907 CALL                             R40 0 1
      908 SETTABLEKS                       R40 R39 K52 ["LayoutOrder"]
      910 GETUPVAL                         R40 9
      911 GETTABLEKS                       R40 R40 K28 ["Tag"]
      913 LOADK                            R41 K158 ["X-Fit StartPage-MutedTextColor X-Transparent StartPage-Font"]
      914 SETTABLE                         R41 R39 R40
      915 CALL                             R37 2 1
      916 JUMP                             ; [+1]
      917 LOADNIL                          R37
      918 SETTABLEKS                       R37 R36 K96 ["CreatorName"]
      920 GETTABLEKS                       R38 R16 K97 ["Categories"]
      922 JUMPIFNOT                        R38 ; [+44]
      923 GETTABLEKS                       R38 R0 K161 ["IsCategoriesVisible"]
      925 JUMPIFNOT                        R38 ; [+41]
      926 GETUPVAL                         R37 9
      927 GETTABLEKS                       R37 R37 K12 ["createElement"]
      929 LOADK                            R38 K38 ["TextLabel"]
      930 NEWTABLE                         R39 8 0
      932 LOADK                            R41 K162 ["<i>"]
      933 GETIMPORT                        R42 K164 [table.concat]
      935 GETTABLEKS                       R43 R16 K97 ["Categories"]
      937 LOADK                            R44 K165 [", "]
      938 CALL                             R42 2 1
      939 LOADK                            R43 K166 ["</i>"]
      940 CONCAT                           R40 R41 R43
      941 SETTABLEKS                       R40 R39 K43 ["Text"]
      943 LOADN                            R40 12
      944 SETTABLEKS                       R40 R39 K48 ["TextSize"]
      946 LOADB                            R40 1
      947 SETTABLEKS                       R40 R39 K133 ["TextWrapped"]
      949 LOADB                            R40 1
      950 SETTABLEKS                       R40 R39 K167 ["RichText"]
      952 GETIMPORT                        R40 K138 [Enum.TextXAlignment.Left]
      954 SETTABLEKS                       R40 R39 K137 ["TextXAlignment"]
      956 MOVE                             R40 R2
      957 CALL                             R40 0 1
      958 SETTABLEKS                       R40 R39 K52 ["LayoutOrder"]
      960 GETUPVAL                         R40 9
      961 GETTABLEKS                       R40 R40 K28 ["Tag"]
      963 LOADK                            R41 K158 ["X-Fit StartPage-MutedTextColor X-Transparent StartPage-Font"]
      964 SETTABLE                         R41 R39 R40
      965 CALL                             R37 2 1
      966 JUMP                             ; [+1]
      967 LOADNIL                          R37
      968 SETTABLEKS                       R37 R36 K97 ["Categories"]
      970 CALL                             R33 3 1
      971 SETTABLEKS                       R33 R32 K85 ["Options"]
      973 GETTABLEKS                       R34 R0 K10 ["IsDropdownMenuVisible"]
      975 JUMPIFNOT                        R34 ; [+43]
      976 GETUPVAL                         R34 5
      977 JUMPIFNOT                        R34 ; [+41]
      978 LENGTH                           R34 R14
      979 LOADN                            R35 0
      980 JUMPIFNOTLT                      R35 R34 ; [+36]
      982 GETUPVAL                         R33 9
      983 GETTABLEKS                       R33 R33 K12 ["createElement"]
      985 GETUPVAL                         R34 23
      986 DUPTABLE                         R35 K173 [{["ref"], ["icon"], ["size"], ["variant"], ["LayoutOrder"], ["testId"] = "--start-page-TileKebab", ["onActivated"]}]
      987 SETTABLEKS                       R11 R35 K168 ["ref"]
      989 GETUPVAL                         R36 19
      990 GETTABLEKS                       R36 R36 K174 ["ThreeDotsVertical"]
      992 SETTABLEKS                       R36 R35 K117 ["icon"]
      994 GETUPVAL                         R36 24
      995 GETTABLEKS                       R36 R36 K175 ["Small"]
      997 SETTABLEKS                       R36 R35 K169 ["size"]
      999 GETUPVAL                         R36 25
     1000 GETTABLEKS                       R36 R36 K176 ["Utility"]
     1002 SETTABLEKS                       R36 R35 K61 ["variant"]
     1004 MOVE                             R36 R2
     1005 CALL                             R36 0 1
     1006 SETTABLEKS                       R36 R35 K52 ["LayoutOrder"]
     1008 NEWCLOSURE                       R36 P2
     1009 CAPTURE                          VAL R11
     1010 CAPTURE                          REF R12
     1011 CAPTURE                          VAL R6
     1012 CAPTURE                          VAL R5
     1013 SETTABLEKS                       R36 R35 K172 ["onActivated"]
     1015 CALL                             R33 2 1
     1016 JUMP                             ; [+66]
     1017 LOADNIL                          R33
     1018 JUMP                             ; [+64]
     1019 GETTABLEKS                       R34 R0 K10 ["IsDropdownMenuVisible"]
     1021 JUMPIFNOT                        R34 ; [+60]
     1022 GETUPVAL                         R33 9
     1023 GETTABLEKS                       R33 R33 K12 ["createElement"]
     1025 LOADK                            R34 K177 ["ImageButton"]
     1026 NEWTABLE                         R35 8 0
     1028 GETIMPORT                        R36 K89 [UDim2.new]
     1030 LOADN                            R37 1
     1031 LOADN                            R38 -32
     1032 LOADN                            R39 0
     1033 LOADN                            R40 0
     1034 CALL                             R36 4 1
     1035 SETTABLEKS                       R36 R35 K15 ["Position"]
     1037 LOADB                            R36 0
     1038 SETTABLEKS                       R36 R35 K178 ["Selectable"]
     1040 GETUPVAL                         R36 9
     1041 GETTABLEKS                       R36 R36 K73 ["Event"]
     1043 GETTABLEKS                       R36 R36 K74 ["Activated"]
     1045 NEWCLOSURE                       R37 P3
     1046 CAPTURE                          VAL R6
     1047 CAPTURE                          VAL R5
     1048 SETTABLE                         R37 R35 R36
     1049 GETUPVAL                         R36 9
     1050 GETTABLEKS                       R36 R36 K73 ["Event"]
     1052 GETTABLEKS                       R36 R36 K76 ["MouseEnter"]
     1054 SETTABLE                         R3 R35 R36
     1055 GETUPVAL                         R36 9
     1056 GETTABLEKS                       R36 R36 K73 ["Event"]
     1058 GETTABLEKS                       R36 R36 K77 ["MouseLeave"]
     1060 SETTABLE                         R4 R35 R36
     1061 GETUPVAL                         R36 9
     1062 GETTABLEKS                       R36 R36 K179 ["Change"]
     1064 GETTABLEKS                       R36 R36 K180 ["AbsolutePosition"]
     1066 NEWCLOSURE                       R37 P4
     1067 CAPTURE                          VAL R8
     1068 SETTABLE                         R37 R35 R36
     1069 MOVE                             R36 R2
     1070 CALL                             R36 0 1
     1071 SETTABLEKS                       R36 R35 K52 ["LayoutOrder"]
     1073 GETUPVAL                         R36 9
     1074 GETTABLEKS                       R36 R36 K28 ["Tag"]
     1076 LOADK                            R37 K181 ["X-Corner StartPage-TileBackground StartPage-NoBorder StartPage-KebabIcon"]
     1077 SETTABLE                         R37 R35 R36
     1078 NEWTABLE                         R36 0 0
     1080 CALL                             R33 3 1
     1081 JUMP                             ; [+1]
     1082 LOADNIL                          R33
     1083 SETTABLEKS                       R33 R32 K86 ["Kebab"]
     1085 JUMPIFNOT                        R5 ; [+116]
     1086 GETUPVAL                         R34 5
     1087 JUMPIFNOT                        R34 ; [+21]
     1088 GETUPVAL                         R33 9
     1089 GETTABLEKS                       R33 R33 K12 ["createElement"]
     1091 GETUPVAL                         R34 26
     1092 DUPTABLE                         R35 K187 [{"isOpen", "actions", "onClose", "onItemActivated", "anchorRef"}]
     1093 SETTABLEKS                       R5 R35 K182 ["isOpen"]
     1095 SETTABLEKS                       R14 R35 K183 ["actions"]
     1097 NEWCLOSURE                       R36 P5
     1098 CAPTURE                          VAL R6
     1099 SETTABLEKS                       R36 R35 K184 ["onClose"]
     1101 NEWCLOSURE                       R36 P6
     1102 CAPTURE                          VAL R6
     1103 SETTABLEKS                       R36 R35 K185 ["onItemActivated"]
     1105 SETTABLEKS                       R12 R35 K186 ["anchorRef"]
     1107 CALL                             R33 2 1
     1108 JUMP                             ; [+94]
     1109 GETUPVAL                         R33 9
     1110 GETTABLEKS                       R33 R33 K12 ["createElement"]
     1112 GETUPVAL                         R34 27
     1113 NEWTABLE                         R35 2 0
     1115 NEWCLOSURE                       R36 P7
     1116 CAPTURE                          VAL R6
     1117 SETTABLEKS                       R36 R35 K188 ["OnFocusLost"]
     1119 GETUPVAL                         R36 9
     1120 GETTABLEKS                       R36 R36 K28 ["Tag"]
     1122 LOADK                            R37 K189 ["X-Fill X-Transparent"]
     1123 SETTABLE                         R37 R35 R36
     1124 GETUPVAL                         R36 9
     1125 GETTABLEKS                       R36 R36 K12 ["createElement"]
     1127 GETUPVAL                         R37 26
     1128 NEWTABLE                         R38 8 0
     1130 GETUPVAL                         R40 28
     1131 JUMPIFNOT                        R40 ; [+9]
     1132 GETIMPORT                        R39 K27 [UDim2.fromOffset]
     1134 GETTABLEKS                       R41 R7 K191 ["X"]
     1136 ADDK                             R40 R41 K190 [32]
     1137 GETTABLEKS                       R41 R7 K130 ["Y"]
     1139 CALL                             R39 2 1
     1140 JUMP                             ; [+14]
     1141 GETIMPORT                        R39 K27 [UDim2.fromOffset]
     1143 GETTABLEKS                       R42 R7 K191 ["X"]
     1145 GETTABLEKS                       R43 R9 K191 ["X"]
     1147 SUB                              R41 R42 R43
     1148 ADDK                             R40 R41 K190 [32]
     1149 GETTABLEKS                       R42 R7 K130 ["Y"]
     1151 GETTABLEKS                       R43 R9 K130 ["Y"]
     1153 SUB                              R41 R42 R43
     1154 CALL                             R39 2 1
     1155 SETTABLEKS                       R39 R38 K15 ["Position"]
     1157 GETUPVAL                         R40 28
     1158 JUMPIFNOT                        R40 ; [+2]
     1159 NOT                              R39 R5
     1160 JUMP                             ; [+13]
     1161 NOT                              R39 R5
     1162 JUMPIF                           R39 ; [+11]
     1163 LOADB                            R39 1
     1164 GETTABLEKS                       R40 R9 K191 ["X"]
     1166 JUMPIFEQKN                       R40 K192 [0] ; [+7]
     1168 GETTABLEKS                       R40 R9 K130 ["Y"]
     1170 JUMPIFEQKN                       R40 K192 [0] ; [+2]
     1172 LOADB                            R39 0 +1
     1173 LOADB                            R39 1
     1174 SETTABLEKS                       R39 R38 K193 ["Hide"]
     1176 GETTABLEKS                       R39 R0 K194 ["KebabMenu"]
     1178 SETTABLEKS                       R39 R38 K194 ["KebabMenu"]
     1180 SETTABLEKS                       R16 R38 K8 ["Cell"]
     1182 NEWCLOSURE                       R39 P8
     1183 CAPTURE                          VAL R6
     1184 SETTABLEKS                       R39 R38 K195 ["OnItemActivated"]
     1186 NEWCLOSURE                       R39 P9
     1187 CAPTURE                          VAL R10
     1188 SETTABLEKS                       R39 R38 K196 ["MenuContainerSizeChanged"]
     1190 GETUPVAL                         R39 9
     1191 GETTABLEKS                       R39 R39 K28 ["Tag"]
     1193 GETUPVAL                         R41 28
     1194 JUMPIFNOT                        R41 ; [+2]
     1195 LOADK                            R40 K197 ["StartPage-Anchor-Bottom-Right"]
     1196 JUMP                             ; [+1]
     1197 LOADNIL                          R40
     1198 SETTABLE                         R40 R38 R39
     1199 CALL                             R36 2 -1
     1200 CALL                             R33 -1 1
     1201 JUMP                             ; [+1]
     1202 LOADNIL                          R33
     1203 SETTABLEKS                       R33 R32 K87 ["Focus"]
     1205 CALL                             R29 3 1
     1206 SETTABLEKS                       R29 R28 K82 ["Body"]
     1208 CALL                             R25 3 1
     1209 SETTABLEKS                       R25 R24 K79 ["Child"]
     1211 CALL                             R21 3 -1
     1212 CLOSEUPVALS                      R12
     1213 RETURN                           R21 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["useState"]
       16 GETTABLEKS                       R3 R1 K9 ["useRef"]
       18 GETIMPORT                        R4 K5 [require]
       20 GETTABLEKS                       R5 R0 K6 ["Packages"]
       22 GETTABLEKS                       R5 R5 K10 ["Framework"]
       24 CALL                             R4 1 1
       25 GETTABLEKS                       R5 R4 K11 ["Util"]
       27 GETTABLEKS                       R5 R5 K12 ["counter"]
       29 GETTABLEKS                       R6 R4 K13 ["ContextServices"]
       31 GETTABLEKS                       R6 R6 K14 ["Localization"]
       33 GETTABLEKS                       R7 R4 K15 ["UI"]
       35 GETTABLEKS                       R8 R7 K16 ["Image"]
       37 GETTABLEKS                       R9 R7 K17 ["CaptureFocus"]
       39 GETIMPORT                        R10 K5 [require]
       41 GETTABLEKS                       R11 R0 K18 ["Src"]
       43 GETTABLEKS                       R11 R11 K19 ["Types"]
       45 CALL                             R10 1 1
       46 GETIMPORT                        R11 K5 [require]
       48 GETTABLEKS                       R12 R0 K18 ["Src"]
       50 GETTABLEKS                       R12 R12 K20 ["Components"]
       52 GETTABLEKS                       R12 R12 K21 ["Shimmer"]
       54 CALL                             R11 1 1
       55 GETIMPORT                        R12 K5 [require]
       57 GETTABLEKS                       R13 R0 K18 ["Src"]
       59 GETTABLEKS                       R13 R13 K22 ["SharedFlags"]
       61 GETTABLEKS                       R13 R13 K23 ["getFFlagLuaStartPageTableContextMenu"]
       63 CALL                             R12 1 1
       64 CALL                             R12 0 1
       65 JUMPIFNOT                        R12 ; [+12]
       66 GETIMPORT                        R13 K5 [require]
       68 GETTABLEKS                       R14 R0 K18 ["Src"]
       70 GETTABLEKS                       R14 R14 K24 ["Foundation"]
       72 GETTABLEKS                       R14 R14 K20 ["Components"]
       74 GETTABLEKS                       R14 R14 K25 ["ContextMenu"]
       76 CALL                             R13 1 1
       77 JUMP                             ; [+9]
       78 GETIMPORT                        R13 K5 [require]
       80 GETTABLEKS                       R14 R0 K18 ["Src"]
       82 GETTABLEKS                       R14 R14 K20 ["Components"]
       84 GETTABLEKS                       R14 R14 K25 ["ContextMenu"]
       86 CALL                             R13 1 1
       87 GETIMPORT                        R14 K5 [require]
       89 GETTABLEKS                       R15 R0 K18 ["Src"]
       91 GETTABLEKS                       R15 R15 K26 ["Hooks"]
       93 GETTABLEKS                       R15 R15 K27 ["useCursor"]
       95 CALL                             R14 1 1
       96 GETIMPORT                        R15 K5 [require]
       98 GETTABLEKS                       R16 R0 K18 ["Src"]
      100 GETTABLEKS                       R16 R16 K28 ["Contexts"]
      102 GETTABLEKS                       R16 R16 K29 ["ContextMenuActions"]
      104 CALL                             R15 1 1
      105 GETIMPORT                        R16 K5 [require]
      107 GETTABLEKS                       R17 R0 K18 ["Src"]
      109 GETTABLEKS                       R17 R17 K26 ["Hooks"]
      111 GETTABLEKS                       R17 R17 K30 ["useCellContextActions"]
      113 CALL                             R16 1 1
      114 GETIMPORT                        R17 K5 [require]
      116 GETTABLEKS                       R18 R0 K18 ["Src"]
      118 GETTABLEKS                       R18 R18 K11 ["Util"]
      120 GETTABLEKS                       R18 R18 K31 ["formatISOTimestamp"]
      122 CALL                             R17 1 1
      123 GETIMPORT                        R18 K5 [require]
      125 GETTABLEKS                       R19 R0 K18 ["Src"]
      127 GETTABLEKS                       R19 R19 K11 ["Util"]
      129 GETTABLEKS                       R19 R19 K24 ["Foundation"]
      131 CALL                             R18 1 1
      132 GETTABLEKS                       R19 R18 K32 ["Badge"]
      134 GETTABLEKS                       R20 R18 K33 ["IconButton"]
      136 GETTABLEKS                       R21 R18 K34 ["Enums"]
      138 GETTABLEKS                       R21 R21 K35 ["BadgeVariant"]
      140 GETTABLEKS                       R22 R18 K34 ["Enums"]
      142 GETTABLEKS                       R22 R22 K36 ["IconPosition"]
      144 GETTABLEKS                       R23 R18 K34 ["Enums"]
      146 GETTABLEKS                       R23 R23 K37 ["IconVariant"]
      148 GETTABLEKS                       R24 R18 K34 ["Enums"]
      150 GETTABLEKS                       R24 R24 K38 ["InputSize"]
      152 GETTABLEKS                       R25 R18 K34 ["Enums"]
      154 GETTABLEKS                       R25 R25 K39 ["ButtonVariant"]
      156 GETTABLEKS                       R26 R18 K34 ["Enums"]
      158 GETTABLEKS                       R26 R26 K40 ["IconName"]
      160 GETTABLEKS                       R27 R18 K26 ["Hooks"]
      162 GETTABLEKS                       R27 R27 K41 ["useMeasurableRef"]
      164 GETIMPORT                        R28 K5 [require]
      166 GETTABLEKS                       R29 R0 K18 ["Src"]
      168 GETTABLEKS                       R29 R29 K20 ["Components"]
      170 GETTABLEKS                       R29 R29 K42 ["PrivacyStatusBadge"]
      172 CALL                             R28 1 1
      173 GETIMPORT                        R29 K5 [require]
      175 GETTABLEKS                       R30 R0 K18 ["Src"]
      177 GETTABLEKS                       R30 R30 K20 ["Components"]
      179 GETTABLEKS                       R30 R30 K43 ["ReachStatusBadge"]
      181 CALL                             R29 1 1
      182 GETIMPORT                        R30 K5 [require]
      184 GETTABLEKS                       R31 R0 K18 ["Src"]
      186 GETTABLEKS                       R31 R31 K11 ["Util"]
      188 GETTABLEKS                       R31 R31 K44 ["getReachStatusBadgePresentation"]
      190 CALL                             R30 1 1
      191 GETIMPORT                        R31 K5 [require]
      193 GETTABLEKS                       R32 R0 K18 ["Src"]
      195 GETTABLEKS                       R32 R32 K20 ["Components"]
      197 GETTABLEKS                       R32 R32 K45 ["AgeRestrictedCollaborationBadge"]
      199 CALL                             R31 1 1
      200 GETIMPORT                        R32 K5 [require]
      202 GETTABLEKS                       R33 R0 K18 ["Src"]
      204 GETTABLEKS                       R33 R33 K22 ["SharedFlags"]
      206 GETTABLEKS                       R33 R33 K46 ["getFFlagLuaStartPageBuildSealBadgeIcon"]
      208 CALL                             R32 1 1
      209 CALL                             R32 0 1
      210 GETIMPORT                        R33 K48 [game]
      212 LOADK                            R35 K49 ["DontLayoutInvisibleGuiObjects"]
      213 NAMECALL                         R33 R33 K50 ["GetEngineFeature"]
      215 CALL                             R33 2 1
      216 DUPCLOSURE                       R34 K51 [PROTO_10]
      217 CAPTURE                          VAL R6
      218 CAPTURE                          VAL R5
      219 CAPTURE                          VAL R14
      220 CAPTURE                          VAL R2
      221 CAPTURE                          VAL R3
      222 CAPTURE                          VAL R12
      223 CAPTURE                          VAL R27
      224 CAPTURE                          VAL R15
      225 CAPTURE                          VAL R16
      226 CAPTURE                          VAL R1
      227 CAPTURE                          VAL R11
      228 CAPTURE                          VAL R30
      229 CAPTURE                          VAL R17
      230 CAPTURE                          VAL R8
      231 CAPTURE                          VAL R19
      232 CAPTURE                          VAL R21
      233 CAPTURE                          VAL R28
      234 CAPTURE                          VAL R29
      235 CAPTURE                          VAL R32
      236 CAPTURE                          VAL R26
      237 CAPTURE                          VAL R22
      238 CAPTURE                          VAL R23
      239 CAPTURE                          VAL R31
      240 CAPTURE                          VAL R20
      241 CAPTURE                          VAL R24
      242 CAPTURE                          VAL R25
      243 CAPTURE                          VAL R13
      244 CAPTURE                          VAL R9
      245 CAPTURE                          VAL R33
      246 RETURN                           R34 1
