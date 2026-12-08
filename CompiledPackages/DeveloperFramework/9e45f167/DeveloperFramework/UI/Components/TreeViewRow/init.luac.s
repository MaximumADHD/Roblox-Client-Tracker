PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnToggle"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["props"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["onToggle"]
        4 RETURN                           R0 0

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETUPVAL                         R3 0
        3 JUMPIFNOT                        R3 ; [+6]
        4 GETTABLEKS                       R2 R1 K1 ["Style"]
        6 JUMPIF                           R2 ; [+5]
        7 NEWTABLE                         R2 0 0
        9 JUMP                             ; [+2]
       10 GETTABLEKS                       R2 R1 K2 ["Stylizer"]
       12 GETTABLEKS                       R3 R1 K3 ["Index"]
       14 GETTABLEKS                       R4 R1 K4 ["Item"]
       16 GETTABLEKS                       R5 R1 K5 ["Depth"]
       18 GETTABLEKS                       R8 R1 K6 ["Children"]
       20 LENGTH                           R7 R8
       21 LOADN                            R8 0
       22 JUMPIFLT                         R8 R7 ; [+2]
       24 LOADB                            R6 0 +1
       25 LOADB                            R6 1
       26 GETTABLEKS                       R7 R1 K7 ["Expanded"]
       28 GETUPVAL                         R9 0
       29 JUMPIFNOT                        R9 ; [+6]
       30 GETUPVAL                         R8 1
       31 LOADK                            R10 K8 ["ArrowSize"]
       32 NAMECALL                         R8 R8 K9 ["GetAttribute"]
       34 CALL                             R8 2 1
       35 JUMP                             ; [+4]
       36 GETTABLEKS                       R8 R2 K10 ["Arrow"]
       38 GETTABLEKS                       R8 R8 K11 ["Size"]
       40 GETTABLEKS                       R9 R1 K12 ["BeforeToggle"]
       42 GETTABLEKS                       R10 R1 K13 ["BeforeIcon"]
       44 GETTABLEKS                       R11 R1 K14 ["AfterItem"]
       46 GETTABLEKS                       R12 R1 K15 ["TailItem"]
       48 GETTABLEKS                       R13 R1 K16 ["BeforeIndentItem"]
       50 GETTABLEKS                       R14 R1 K17 ["ExpandableRoot"]
       52 GETTABLEKS                       R15 R1 K18 ["Position"]
       54 LOADNIL                          R16
       55 LOADNIL                          R17
       56 LOADNIL                          R18
       57 GETUPVAL                         R20 0
       58 JUMPIFNOT                        R20 ; [+6]
       59 GETUPVAL                         R19 1
       60 LOADK                            R21 K19 ["ArrowExpandedOffset"]
       61 NAMECALL                         R19 R19 K9 ["GetAttribute"]
       63 CALL                             R19 2 1
       64 JUMP                             ; [+4]
       65 GETTABLEKS                       R19 R2 K10 ["Arrow"]
       67 GETTABLEKS                       R19 R19 K20 ["ExpandedOffset"]
       69 GETUPVAL                         R21 0
       70 JUMPIFNOT                        R21 ; [+6]
       71 GETUPVAL                         R20 1
       72 LOADK                            R22 K21 ["ArrowCollapsedOffset"]
       73 NAMECALL                         R20 R20 K9 ["GetAttribute"]
       75 CALL                             R20 2 1
       76 JUMP                             ; [+4]
       77 GETTABLEKS                       R20 R2 K10 ["Arrow"]
       79 GETTABLEKS                       R20 R20 K22 ["CollapsedOffset"]
       81 GETTABLEKS                       R21 R1 K23 ["GetContents"]
       83 JUMPIFNOT                        R21 ; [+7]
       84 GETTABLEKS                       R21 R1 K23 ["GetContents"]
       86 MOVE                             R22 R4
       87 CALL                             R21 1 2
       88 MOVE                             R16 R21
       89 MOVE                             R17 R22
       90 JUMP                             ; [+6]
       91 GETTABLEKS                       R16 R4 K24 ["text"]
       93 GETTABLEKS                       R17 R4 K25 ["icon"]
       95 GETTABLEKS                       R18 R4 K26 ["tooltip"]
       97 LOADB                            R21 1
       98 JUMPIFNOTEQKN                    R5 K27 [0] ; [+2]
      100 MOVE                             R21 R14
      101 JUMPIF                           R14 ; [+2]
      102 LOADN                            R23 1
      103 JUMP                             ; [+1]
      104 LOADN                            R23 0
      105 SUB                              R22 R5 R23
      106 GETUPVAL                         R25 0
      107 JUMPIFNOT                        R25 ; [+6]
      108 GETUPVAL                         R24 1
      109 LOADK                            R26 K28 ["Indent"]
      110 NAMECALL                         R24 R24 K9 ["GetAttribute"]
      112 CALL                             R24 2 1
      113 JUMP                             ; [+2]
      114 GETTABLEKS                       R24 R2 K28 ["Indent"]
      116 MUL                              R23 R22 R24
      117 GETUPVAL                         R25 0
      118 JUMPIFNOT                        R25 ; [+2]
      119 LOADNIL                          R24
      120 JUMP                             ; [+25]
      121 DUPTABLE                         R24 K33 [{"Top", "Left", "Right", "Bottom"}]
      122 GETTABLEKS                       R25 R2 K34 ["Padding"]
      124 GETTABLEKS                       R25 R25 K29 ["Top"]
      126 SETTABLEKS                       R25 R24 K29 ["Top"]
      128 GETTABLEKS                       R25 R2 K34 ["Padding"]
      130 GETTABLEKS                       R25 R25 K30 ["Left"]
      132 SETTABLEKS                       R25 R24 K30 ["Left"]
      134 GETTABLEKS                       R25 R2 K34 ["Padding"]
      136 GETTABLEKS                       R25 R25 K31 ["Right"]
      138 SETTABLEKS                       R25 R24 K31 ["Right"]
      140 GETTABLEKS                       R25 R2 K34 ["Padding"]
      142 GETTABLEKS                       R25 R25 K32 ["Bottom"]
      144 SETTABLEKS                       R25 R24 K32 ["Bottom"]
      146 DUPTABLE                         R25 K39 [{"BeforeIndentItem", "Spacer", "BeforeToggle", "Toggle", "BeforeIcon", "LeftIcon", "Text", "AfterItem"}]
      147 JUMPIFNOT                        R13 ; [+10]
      148 GETUPVAL                         R26 2
      149 GETTABLEKS                       R26 R26 K40 ["createElement"]
      151 MOVE                             R27 R13
      152 GETUPVAL                         R28 3
      153 MOVE                             R29 R1
      154 DUPTABLE                         R30 K43 [{["LayoutOrder"] = 1}]
      155 CALL                             R28 2 -1
      156 CALL                             R26 -1 1
      157 JUMP                             ; [+1]
      158 LOADNIL                          R26
      159 SETTABLEKS                       R26 R25 K16 ["BeforeIndentItem"]
      161 JUMPIFNOT                        R21 ; [+14]
      162 GETUPVAL                         R26 2
      163 GETTABLEKS                       R26 R26 K40 ["createElement"]
      165 GETUPVAL                         R27 4
      166 DUPTABLE                         R28 K45 [{["LayoutOrder"] = 2, ["Size"]}]
      167 GETIMPORT                        R29 K48 [UDim2.fromOffset]
      169 MOVE                             R30 R23
      170 LOADN                            R31 0
      171 CALL                             R29 2 1
      172 SETTABLEKS                       R29 R28 K11 ["Size"]
      174 CALL                             R26 2 1
      175 JUMP                             ; [+1]
      176 LOADNIL                          R26
      177 SETTABLEKS                       R26 R25 K35 ["Spacer"]
      179 JUMPIFNOT                        R9 ; [+10]
      180 GETUPVAL                         R26 2
      181 GETTABLEKS                       R26 R26 K40 ["createElement"]
      183 MOVE                             R27 R9
      184 GETUPVAL                         R28 3
      185 MOVE                             R29 R1
      186 DUPTABLE                         R30 K50 [{["LayoutOrder"] = 3}]
      187 CALL                             R28 2 -1
      188 CALL                             R26 -1 1
      189 JUMP                             ; [+1]
      190 LOADNIL                          R26
      191 SETTABLEKS                       R26 R25 K12 ["BeforeToggle"]
      193 JUMPIFNOT                        R21 ; [+96]
      194 JUMPIFNOT                        R6 ; [+81]
      195 GETUPVAL                         R26 2
      196 GETTABLEKS                       R26 R26 K40 ["createElement"]
      198 LOADK                            R27 K51 ["ImageButton"]
      199 GETUPVAL                         R29 0
      200 JUMPIFNOT                        R29 ; [+25]
      201 NEWTABLE                         R28 4 0
      203 JUMPIFNOT                        R7 ; [+2]
      204 MOVE                             R29 R19
      205 JUMP                             ; [+1]
      206 MOVE                             R29 R20
      207 SETTABLEKS                       R29 R28 K52 ["ImageRectOffset"]
      209 LOADN                            R29 4
      210 SETTABLEKS                       R29 R28 K41 ["LayoutOrder"]
      212 GETUPVAL                         R29 2
      213 GETTABLEKS                       R29 R29 K53 ["Event"]
      215 GETTABLEKS                       R29 R29 K54 ["Activated"]
      217 GETTABLEKS                       R30 R0 K55 ["onToggle"]
      219 SETTABLE                         R30 R28 R29
      220 GETUPVAL                         R29 5
      221 GETTABLEKS                       R29 R29 K56 ["Tag"]
      223 LOADK                            R30 K10 ["Arrow"]
      224 SETTABLE                         R30 R28 R29
      225 JUMP                             ; [+48]
      226 NEWTABLE                         R28 8 0
      228 LOADN                            R29 4
      229 SETTABLEKS                       R29 R28 K41 ["LayoutOrder"]
      231 GETIMPORT                        R29 K48 [UDim2.fromOffset]
      233 MOVE                             R30 R8
      234 MOVE                             R31 R8
      235 CALL                             R29 2 1
      236 SETTABLEKS                       R29 R28 K11 ["Size"]
      238 LOADN                            R29 1
      239 SETTABLEKS                       R29 R28 K57 ["BackgroundTransparency"]
      241 GETTABLEKS                       R29 R2 K10 ["Arrow"]
      243 GETTABLEKS                       R29 R29 K58 ["Image"]
      245 SETTABLEKS                       R29 R28 K58 ["Image"]
      247 GETTABLEKS                       R29 R2 K10 ["Arrow"]
      249 GETTABLEKS                       R29 R29 K59 ["Color"]
      251 SETTABLEKS                       R29 R28 K60 ["ImageColor3"]
      253 GETIMPORT                        R29 K63 [Vector2.new]
      255 MOVE                             R30 R8
      256 MOVE                             R31 R8
      257 CALL                             R29 2 1
      258 SETTABLEKS                       R29 R28 K64 ["ImageRectSize"]
      260 JUMPIFNOT                        R7 ; [+2]
      261 MOVE                             R29 R19
      262 JUMP                             ; [+1]
      263 MOVE                             R29 R20
      264 SETTABLEKS                       R29 R28 K52 ["ImageRectOffset"]
      266 GETUPVAL                         R29 2
      267 GETTABLEKS                       R29 R29 K53 ["Event"]
      269 GETTABLEKS                       R29 R29 K54 ["Activated"]
      271 GETTABLEKS                       R30 R0 K55 ["onToggle"]
      273 SETTABLE                         R30 R28 R29
      274 CALL                             R26 2 1
      275 JUMP                             ; [+15]
      276 GETUPVAL                         R26 2
      277 GETTABLEKS                       R26 R26 K40 ["createElement"]
      279 GETUPVAL                         R27 4
      280 DUPTABLE                         R28 K66 [{["LayoutOrder"] = 4, ["Size"]}]
      281 GETIMPORT                        R29 K48 [UDim2.fromOffset]
      283 MOVE                             R30 R8
      284 MOVE                             R31 R8
      285 CALL                             R29 2 1
      286 SETTABLEKS                       R29 R28 K11 ["Size"]
      288 CALL                             R26 2 1
      289 JUMP                             ; [+1]
      290 LOADNIL                          R26
      291 SETTABLEKS                       R26 R25 K36 ["Toggle"]
      293 JUMPIFNOT                        R10 ; [+10]
      294 GETUPVAL                         R26 2
      295 GETTABLEKS                       R26 R26 K40 ["createElement"]
      297 MOVE                             R27 R10
      298 GETUPVAL                         R28 3
      299 MOVE                             R29 R1
      300 DUPTABLE                         R30 K68 [{["LayoutOrder"] = 5}]
      301 CALL                             R28 2 -1
      302 CALL                             R26 -1 1
      303 JUMP                             ; [+1]
      304 LOADNIL                          R26
      305 SETTABLEKS                       R26 R25 K13 ["BeforeIcon"]
      307 JUMPIFNOT                        R17 ; [+10]
      308 GETUPVAL                         R26 2
      309 GETTABLEKS                       R26 R26 K40 ["createElement"]
      311 GETUPVAL                         R27 6
      312 GETUPVAL                         R28 3
      313 DUPTABLE                         R29 K70 [{["LayoutOrder"] = 6}]
      314 MOVE                             R30 R17
      315 CALL                             R28 2 -1
      316 CALL                             R26 -1 1
      317 JUMP                             ; [+1]
      318 LOADNIL                          R26
      319 SETTABLEKS                       R26 R25 K37 ["LeftIcon"]
      321 JUMPIFNOT                        R16 ; [+31]
      322 GETUPVAL                         R26 2
      323 GETTABLEKS                       R26 R26 K40 ["createElement"]
      325 GETUPVAL                         R27 7
      326 DUPTABLE                         R28 K74 [{["TextColor"], ["LayoutOrder"] = 7, ["Text"], ["AutomaticSize"]}]
      327 GETTABLEKS                       R29 R2 K71 ["TextColor"]
      329 SETTABLEKS                       R29 R28 K71 ["TextColor"]
      331 SETTABLEKS                       R16 R28 K38 ["Text"]
      333 GETIMPORT                        R29 K77 [Enum.AutomaticSize.XY]
      335 SETTABLEKS                       R29 R28 K73 ["AutomaticSize"]
      337 JUMPIFNOT                        R18 ; [+12]
      338 DUPTABLE                         R29 K79 [{"Tooltip"}]
      339 GETUPVAL                         R30 2
      340 GETTABLEKS                       R30 R30 K40 ["createElement"]
      342 GETUPVAL                         R31 8
      343 DUPTABLE                         R32 K80 [{"Text"}]
      344 SETTABLEKS                       R18 R32 K38 ["Text"]
      346 CALL                             R30 2 1
      347 SETTABLEKS                       R30 R29 K78 ["Tooltip"]
      349 JUMP                             ; [+1]
      350 LOADNIL                          R29
      351 CALL                             R26 3 1
      352 JUMP                             ; [+1]
      353 LOADNIL                          R26
      354 SETTABLEKS                       R26 R25 K38 ["Text"]
      356 JUMPIFNOT                        R11 ; [+10]
      357 GETUPVAL                         R26 2
      358 GETTABLEKS                       R26 R26 K40 ["createElement"]
      360 MOVE                             R27 R11
      361 GETUPVAL                         R28 3
      362 MOVE                             R29 R1
      363 DUPTABLE                         R30 K82 [{["LayoutOrder"] = 8}]
      364 CALL                             R28 2 -1
      365 CALL                             R26 -1 1
      366 JUMP                             ; [+1]
      367 LOADNIL                          R26
      368 SETTABLEKS                       R26 R25 K14 ["AfterItem"]
      370 GETUPVAL                         R26 2
      371 GETTABLEKS                       R26 R26 K40 ["createElement"]
      373 GETUPVAL                         R27 4
      374 GETUPVAL                         R28 9
      375 DUPTABLE                         R29 K84 [{"OnClick", "LayoutOrder", "Position", "Size"}]
      376 DUPCLOSURE                       R30 K85 [PROTO_2]
      377 SETTABLEKS                       R30 R29 K83 ["OnClick"]
      379 JUMPIFNOT                        R13 ; [+2]
      380 LOADN                            R30 2
      381 JUMP                             ; [+1]
      382 MOVE                             R30 R3
      383 SETTABLEKS                       R30 R29 K41 ["LayoutOrder"]
      385 SETTABLEKS                       R15 R29 K18 ["Position"]
      387 GETTABLEKS                       R30 R1 K11 ["Size"]
      389 SETTABLEKS                       R30 R29 K11 ["Size"]
      391 GETTABLEKS                       R30 R1 K86 ["WrapperProps"]
      393 GETUPVAL                         R32 0
      394 JUMPIFNOT                        R32 ; [+15]
      395 NEWTABLE                         R31 1 0
      397 GETUPVAL                         R32 5
      398 GETTABLEKS                       R32 R32 K56 ["Tag"]
      400 GETUPVAL                         R33 10
      401 LOADK                            R34 K87 ["Component-TreeViewRow"]
      402 GETUPVAL                         R37 5
      403 GETTABLEKS                       R37 R37 K56 ["Tag"]
      405 GETTABLE                         R36 R1 R37
      406 ORK                              R35 R36 K88 ["Row Fit-X X-Stroke X-Corner X-RowM X-Middle"]
      407 CALL                             R33 2 1
      408 SETTABLE                         R33 R31 R32
      409 JUMP                             ; [+42]
      410 DUPTABLE                         R31 K94 [{["AutomaticSize"], ["Style"] = "Box", ["Layout"], ["HorizontalAlignment"], ["BackgroundColor3"], ["Padding"], ["Size"], ["Spacing"]}]
      411 GETIMPORT                        R32 K96 [Enum.AutomaticSize.X]
      413 SETTABLEKS                       R32 R31 K73 ["AutomaticSize"]
      415 JUMPIFNOT                        R12 ; [+2]
      416 LOADNIL                          R32
      417 JUMP                             ; [+2]
      418 GETIMPORT                        R32 K99 [Enum.FillDirection.Horizontal]
      420 SETTABLEKS                       R32 R31 K90 ["Layout"]
      422 JUMPIFNOT                        R12 ; [+2]
      423 LOADNIL                          R32
      424 JUMP                             ; [+2]
      425 GETIMPORT                        R32 K100 [Enum.HorizontalAlignment.Left]
      427 SETTABLEKS                       R32 R31 K91 ["HorizontalAlignment"]
      429 GETTABLEKS                       R32 R2 K101 ["Background"]
      431 SETTABLEKS                       R32 R31 K92 ["BackgroundColor3"]
      433 SETTABLEKS                       R24 R31 K34 ["Padding"]
      435 GETTABLEKS                       R32 R1 K11 ["Size"]
      437 JUMPIF                           R32 ; [+8]
      438 GETIMPORT                        R32 K102 [UDim2.new]
      440 LOADN                            R33 1
      441 LOADN                            R34 0
      442 LOADN                            R35 0
      443 GETTABLEKS                       R36 R2 K103 ["RowHeight"]
      445 CALL                             R32 4 1
      446 SETTABLEKS                       R32 R31 K11 ["Size"]
      448 GETTABLEKS                       R32 R2 K93 ["Spacing"]
      450 SETTABLEKS                       R32 R31 K93 ["Spacing"]
      452 CALL                             R28 3 1
      453 JUMPIFNOT                        R12 ; [+79]
      454 DUPTABLE                         R29 K106 [{"Row", "Tail"}]
      455 GETUPVAL                         R30 2
      456 GETTABLEKS                       R30 R30 K40 ["createElement"]
      458 GETUPVAL                         R31 4
      459 DUPTABLE                         R32 K107 [{"Layout", "HorizontalAlignment"}]
      460 GETIMPORT                        R33 K99 [Enum.FillDirection.Horizontal]
      462 SETTABLEKS                       R33 R32 K90 ["Layout"]
      464 GETIMPORT                        R33 K100 [Enum.HorizontalAlignment.Left]
      466 SETTABLEKS                       R33 R32 K91 ["HorizontalAlignment"]
      468 MOVE                             R33 R25
      469 CALL                             R30 3 1
      470 SETTABLEKS                       R30 R29 K104 ["Row"]
      472 GETUPVAL                         R30 2
      473 GETTABLEKS                       R30 R30 K40 ["createElement"]
      475 GETUPVAL                         R31 4
      476 GETUPVAL                         R33 0
      477 JUMPIFNOT                        R33 ; [+8]
      478 NEWTABLE                         R32 1 0
      480 GETUPVAL                         R33 5
      481 GETTABLEKS                       R33 R33 K56 ["Tag"]
      483 LOADK                            R34 K105 ["Tail"]
      484 SETTABLE                         R34 R32 R33
      485 JUMP                             ; [+34]
      486 DUPTABLE                         R32 K110 [{["AnchorPoint"], ["AutomaticSize"], ["Padding"], ["Position"], ["Size"], ["BackgroundColor3"], ["ZIndex"] = 2}]
      487 GETIMPORT                        R33 K63 [Vector2.new]
      489 LOADN                            R34 1
      490 LOADN                            R35 0
      491 CALL                             R33 2 1
      492 SETTABLEKS                       R33 R32 K108 ["AnchorPoint"]
      494 GETIMPORT                        R33 K96 [Enum.AutomaticSize.X]
      496 SETTABLEKS                       R33 R32 K73 ["AutomaticSize"]
      498 GETTABLEKS                       R33 R2 K111 ["TailPadding"]
      500 SETTABLEKS                       R33 R32 K34 ["Padding"]
      502 GETIMPORT                        R33 K113 [UDim2.fromScale]
      504 LOADN                            R34 1
      505 LOADN                            R35 0
      506 CALL                             R33 2 1
      507 SETTABLEKS                       R33 R32 K18 ["Position"]
      509 GETIMPORT                        R33 K113 [UDim2.fromScale]
      511 LOADN                            R34 0
      512 LOADN                            R35 1
      513 CALL                             R33 2 1
      514 SETTABLEKS                       R33 R32 K11 ["Size"]
      516 GETTABLEKS                       R33 R2 K101 ["Background"]
      518 SETTABLEKS                       R33 R32 K92 ["BackgroundColor3"]
      520 DUPTABLE                         R33 K115 [{"Child"}]
      521 GETUPVAL                         R34 2
      522 GETTABLEKS                       R34 R34 K40 ["createElement"]
      524 MOVE                             R35 R12
      525 MOVE                             R36 R1
      526 CALL                             R34 2 1
      527 SETTABLEKS                       R34 R33 K114 ["Child"]
      529 CALL                             R30 3 1
      530 SETTABLEKS                       R30 R29 K105 ["Tail"]
      532 JUMP                             ; [+1]
      533 MOVE                             R29 R25
      534 CALL                             R26 3 -1
      535 RETURN                           R26 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K2 ["UI"]
       20 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K9 ["withContext"]
       25 GETTABLEKS                       R5 R0 K4 ["Parent"]
       27 LOADK                            R7 K10 ["React"]
       28 NAMECALL                         R5 R5 K11 ["FindFirstChild"]
       30 CALL                             R5 2 1
       31 JUMPIFNOT                        R5 ; [+8]
       32 GETIMPORT                        R4 K6 [require]
       34 GETTABLEKS                       R5 R0 K4 ["Parent"]
       36 GETTABLEKS                       R5 R5 K10 ["React"]
       38 CALL                             R4 1 1
       39 JUMP                             ; [+1]
       40 LOADNIL                          R4
       41 GETIMPORT                        R5 K6 [require]
       43 GETTABLEKS                       R6 R0 K12 ["Styling"]
       45 GETTABLEKS                       R6 R6 K13 ["supportsStyleSheets"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K6 [require]
       50 GETTABLEKS                       R7 R0 K12 ["Styling"]
       52 GETTABLEKS                       R7 R7 K14 ["joinTags"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K6 [require]
       57 GETIMPORT                        R8 K1 [script]
       59 GETTABLEKS                       R8 R8 K15 ["styles"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K6 [require]
       64 GETTABLEKS                       R9 R0 K16 ["Util"]
       66 GETTABLEKS                       R9 R9 K17 ["Typecheck"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K6 [require]
       71 GETTABLEKS                       R10 R0 K4 ["Parent"]
       73 GETTABLEKS                       R10 R10 K18 ["Dash"]
       75 CALL                             R9 1 1
       76 GETTABLEKS                       R10 R9 K19 ["assign"]
       78 GETTABLEKS                       R11 R9 K20 ["join"]
       80 GETIMPORT                        R12 K6 [require]
       82 GETTABLEKS                       R13 R0 K21 ["Wrappers"]
       84 GETTABLEKS                       R13 R13 K22 ["withControl"]
       86 CALL                             R12 1 1
       87 GETTABLEKS                       R13 R0 K2 ["UI"]
       89 GETIMPORT                        R14 K6 [require]
       91 GETTABLEKS                       R15 R13 K23 ["Components"]
       93 GETTABLEKS                       R15 R15 K24 ["Image"]
       95 CALL                             R14 1 1
       96 GETIMPORT                        R15 K6 [require]
       98 GETTABLEKS                       R16 R13 K23 ["Components"]
      100 GETTABLEKS                       R16 R16 K25 ["Pane"]
      102 CALL                             R15 1 1
      103 GETIMPORT                        R16 K6 [require]
      105 GETTABLEKS                       R17 R13 K23 ["Components"]
      107 GETTABLEKS                       R17 R17 K26 ["TextLabel"]
      109 CALL                             R16 1 1
      110 GETIMPORT                        R17 K6 [require]
      112 GETTABLEKS                       R18 R13 K23 ["Components"]
      114 GETTABLEKS                       R18 R18 K27 ["Tooltip"]
      116 CALL                             R17 1 1
      117 GETTABLEKS                       R18 R1 K28 ["PureComponent"]
      119 LOADK                            R20 K29 ["TreeViewRow"]
      120 NAMECALL                         R18 R18 K30 ["extend"]
      122 CALL                             R18 2 1
      123 GETTABLEKS                       R19 R8 K31 ["wrap"]
      125 MOVE                             R20 R18
      126 GETIMPORT                        R21 K1 [script]
      128 CALL                             R19 2 0
      129 DUPCLOSURE                       R19 K32 [PROTO_1]
      130 SETTABLEKS                       R19 R18 K33 ["init"]
      132 DUPCLOSURE                       R19 K34 [PROTO_3]
      133 CAPTURE                          VAL R5
      134 CAPTURE                          VAL R7
      135 CAPTURE                          VAL R1
      136 CAPTURE                          VAL R11
      137 CAPTURE                          VAL R15
      138 CAPTURE                          VAL R4
      139 CAPTURE                          VAL R14
      140 CAPTURE                          VAL R16
      141 CAPTURE                          VAL R17
      142 CAPTURE                          VAL R10
      143 CAPTURE                          VAL R6
      144 SETTABLEKS                       R19 R18 K35 ["render"]
      146 DUPTABLE                         R19 K38 [{["ExpandableRoot"] = True}]
      147 SETTABLEKS                       R19 R18 K39 ["defaultProps"]
      149 MOVE                             R19 R3
      150 DUPTABLE                         R20 K41 [{"Stylizer"}]
      151 JUMPIFNOT                        R5 ; [+2]
      152 LOADNIL                          R21
      153 JUMP                             ; [+2]
      154 GETTABLEKS                       R21 R2 K40 ["Stylizer"]
      156 SETTABLEKS                       R21 R20 K40 ["Stylizer"]
      158 CALL                             R19 1 1
      159 MOVE                             R20 R18
      160 CALL                             R19 1 1
      161 MOVE                             R18 R19
      162 MOVE                             R19 R12
      163 MOVE                             R20 R18
      164 CALL                             R19 1 -1
      165 RETURN                           R19 -1
