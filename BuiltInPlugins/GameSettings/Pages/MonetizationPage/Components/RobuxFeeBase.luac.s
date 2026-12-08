PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["new"]
        9 CALL                             R4 0 1
       10 GETTABLEKS                       R6 R1 K4 ["TaxRate"]
       12 JUMPIFNOT                        R6 ; [+3]
       13 GETTABLEKS                       R5 R1 K4 ["TaxRate"]
       15 JUMPIF                           R5 ; [+1]
       16 LOADK                            R5 K5 [0.9]
       17 GETTABLEKS                       R8 R1 K6 ["Price"]
       19 FASTCALL1                        TYPE R8 ; [+2]
       20 GETIMPORT                        R7 K8 [type]
       22 CALL                             R7 1 1
       23 JUMPIFNOTEQKS                    R7 K9 ["number"] ; [+4]
       25 GETTABLEKS                       R6 R1 K6 ["Price"]
       27 JUMPIF                           R6 ; [+1]
       28 LOADN                            R6 0
       29 LOADN                            R8 0
       30 JUMPIFNOTLT                      R8 R6 ; [+4]
       32 GETTABLEKS                       R7 R1 K10 ["MinimumFee"]
       34 JUMPIF                           R7 ; [+1]
       35 LOADN                            R7 0
       36 GETIMPORT                        R8 K13 [string.format]
       38 LOADK                            R9 K14 ["%.f"]
       39 MOVE                             R10 R6
       40 CALL                             R8 2 1
       41 GETTABLEKS                       R9 R1 K15 ["SubText"]
       43 MOVE                             R10 R9
       44 JUMPIFNOT                        R10 ; [+20]
       45 GETUPVAL                         R10 1
       46 MOVE                             R11 R9
       47 GETTABLEKS                       R12 R2 K16 ["fontStyle"]
       49 GETTABLEKS                       R12 R12 K17 ["Subtitle"]
       51 GETTABLEKS                       R12 R12 K18 ["TextSize"]
       53 GETTABLEKS                       R13 R2 K16 ["fontStyle"]
       55 GETTABLEKS                       R13 R13 K17 ["Subtitle"]
       57 GETTABLEKS                       R13 R13 K19 ["Font"]
       59 GETIMPORT                        R14 K21 [Vector2.new]
       61 LOADN                            R15 500
       62 LOADK                            R16 K22 [Infinity]
       63 CALL                             R14 2 -1
       64 CALL                             R10 -1 1
       65 GETTABLEKS                       R11 R1 K23 ["Enabled"]
       67 GETTABLEKS                       R12 R1 K24 ["OnPriceChanged"]
       69 LOADK                            R15 K25 ["Monetization"]
       70 LOADK                            R16 K26 ["MarketplaceFee"]
       71 NAMECALL                         R13 R3 K27 ["getText"]
       73 CALL                             R13 3 1
       74 GETUPVAL                         R14 1
       75 MOVE                             R15 R13
       76 GETTABLEKS                       R16 R2 K16 ["fontStyle"]
       78 GETTABLEKS                       R16 R16 K28 ["Normal"]
       80 GETTABLEKS                       R16 R16 K18 ["TextSize"]
       82 GETTABLEKS                       R17 R2 K16 ["fontStyle"]
       84 GETTABLEKS                       R17 R17 K28 ["Normal"]
       86 GETTABLEKS                       R17 R17 K19 ["Font"]
       88 CALL                             R14 3 1
       89 LOADK                            R17 K25 ["Monetization"]
       90 LOADK                            R18 K29 ["MarketplaceFeeIs"]
       91 NEWTABLE                         R19 0 1
       93 GETIMPORT                        R20 K13 [string.format]
       95 LOADK                            R21 K30 ["%2d"]
       96 MULK                             R22 R5 K31 [100]
       97 CALL                             R20 2 -1
       98 SETLIST                          R19 R20 -1 [1]
      100 NAMECALL                         R15 R3 K27 ["getText"]
      102 CALL                             R15 4 1
      103 GETUPVAL                         R17 2
      104 JUMPIFNOT                        R17 ; [+2]
      105 LOADNIL                          R16
      106 JUMP                             ; [+25]
      107 GETUPVAL                         R16 1
      108 MOVE                             R17 R15
      109 GETTABLEKS                       R18 R2 K16 ["fontStyle"]
      111 GETTABLEKS                       R18 R18 K32 ["Subtext"]
      113 GETTABLEKS                       R18 R18 K18 ["TextSize"]
      115 GETTABLEKS                       R19 R2 K16 ["fontStyle"]
      117 GETTABLEKS                       R19 R19 K32 ["Subtext"]
      119 GETTABLEKS                       R19 R19 K19 ["Font"]
      121 GETIMPORT                        R20 K21 [Vector2.new]
      123 GETTABLEKS                       R21 R2 K33 ["robuxFeeBase"]
      125 GETTABLEKS                       R21 R21 K34 ["subText"]
      127 GETTABLEKS                       R21 R21 K35 ["width"]
      129 LOADK                            R22 K22 [Infinity]
      130 CALL                             R20 2 -1
      131 CALL                             R16 -1 1
      132 MUL                              R20 R6 R5
      133 FASTCALL1                        MATH_CEIL R20 ; [+2]
      134 GETIMPORT                        R19 K38 [math.ceil]
      136 CALL                             R19 1 1
      137 FASTCALL2                        MATH_MAX R7 R19 ; [+4]
      139 MOVE                             R18 R7
      140 GETIMPORT                        R17 K40 [math.max]
      142 CALL                             R17 2 1
      143 GETIMPORT                        R18 K13 [string.format]
      145 LOADK                            R19 K14 ["%.f"]
      146 MOVE                             R20 R17
      147 CALL                             R18 2 1
      148 LOADK                            R21 K25 ["Monetization"]
      149 LOADK                            R22 K41 ["EarnLabel"]
      150 NAMECALL                         R19 R3 K27 ["getText"]
      152 CALL                             R19 3 1
      153 GETUPVAL                         R20 1
      154 MOVE                             R21 R19
      155 GETTABLEKS                       R22 R2 K16 ["fontStyle"]
      157 GETTABLEKS                       R22 R22 K28 ["Normal"]
      159 GETTABLEKS                       R22 R22 K18 ["TextSize"]
      161 GETTABLEKS                       R23 R2 K16 ["fontStyle"]
      163 GETTABLEKS                       R23 R23 K28 ["Normal"]
      165 GETTABLEKS                       R23 R23 K19 ["Font"]
      167 CALL                             R20 3 1
      168 SUB                              R22 R6 R17
      169 LOADN                            R23 0
      170 JUMPIFNOTLT                      R23 R22 ; [+3]
      172 SUB                              R21 R6 R17
      173 JUMPIF                           R21 ; [+1]
      174 LOADN                            R21 0
      175 GETIMPORT                        R22 K13 [string.format]
      177 LOADK                            R23 K14 ["%.f"]
      178 MOVE                             R24 R21
      179 CALL                             R22 2 1
      180 NOT                              R23 R9
      181 JUMPIF                           R23 ; [+2]
      182 GETTABLEKS                       R23 R1 K42 ["ShowPriceChangeWarning"]
      184 JUMPIFNOT                        R11 ; [+7]
      185 GETTABLEKS                       R24 R2 K33 ["robuxFeeBase"]
      187 GETTABLEKS                       R24 R24 K43 ["transparency"]
      189 GETTABLEKS                       R24 R24 K44 ["enabled"]
      191 JUMPIF                           R24 ; [+6]
      192 GETTABLEKS                       R24 R2 K33 ["robuxFeeBase"]
      194 GETTABLEKS                       R24 R24 K43 ["transparency"]
      196 GETTABLEKS                       R24 R24 K45 ["disabled"]
      198 MOVE                             R25 R23
      199 JUMPIFNOT                        R25 ; [+226]
      200 GETUPVAL                         R25 3
      201 GETTABLEKS                       R25 R25 K46 ["createElement"]
      203 GETUPVAL                         R27 2
      204 JUMPIFNOT                        R27 ; [+2]
      205 GETUPVAL                         R26 4
      206 JUMP                             ; [+1]
      207 LOADK                            R26 K47 ["Frame"]
      208 GETUPVAL                         R28 2
      209 JUMPIFNOT                        R28 ; [+21]
      210 DUPTABLE                         R27 K52 [{"AutomaticSize", "LayoutOrder", "Layout", "Spacing"}]
      211 GETIMPORT                        R28 K55 [Enum.AutomaticSize.XY]
      213 SETTABLEKS                       R28 R27 K48 ["AutomaticSize"]
      215 NAMECALL                         R28 R4 K56 ["getNextOrder"]
      217 CALL                             R28 1 1
      218 SETTABLEKS                       R28 R27 K49 ["LayoutOrder"]
      220 GETIMPORT                        R28 K59 [Enum.FillDirection.Horizontal]
      222 SETTABLEKS                       R28 R27 K50 ["Layout"]
      224 GETTABLEKS                       R28 R2 K33 ["robuxFeeBase"]
      226 GETTABLEKS                       R28 R28 K60 ["spacing"]
      228 SETTABLEKS                       R28 R27 K51 ["Spacing"]
      230 JUMP                             ; [+16]
      231 DUPTABLE                         R27 K64 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      232 GETIMPORT                        R28 K66 [UDim2.new]
      234 LOADN                            R29 1
      235 LOADN                            R30 0
      236 LOADN                            R31 0
      237 GETTABLEKS                       R32 R2 K67 ["rowHeight"]
      239 CALL                             R28 4 1
      240 SETTABLEKS                       R28 R27 K61 ["Size"]
      242 NAMECALL                         R28 R4 K56 ["getNextOrder"]
      244 CALL                             R28 1 1
      245 SETTABLEKS                       R28 R27 K49 ["LayoutOrder"]
      247 DUPTABLE                         R28 K72 [{"HorizontalLayout", "FeeLabel", "RobuxIcon", "FeeAmount"}]
      248 GETUPVAL                         R30 2
      249 JUMPIFNOT                        R30 ; [+2]
      250 LOADNIL                          R29
      251 JUMP                             ; [+18]
      252 GETUPVAL                         R29 3
      253 GETTABLEKS                       R29 R29 K46 ["createElement"]
      255 LOADK                            R30 K73 ["UIListLayout"]
      256 DUPTABLE                         R31 K76 [{"FillDirection", "SortOrder", "VerticalAlignment"}]
      257 GETIMPORT                        R32 K59 [Enum.FillDirection.Horizontal]
      259 SETTABLEKS                       R32 R31 K57 ["FillDirection"]
      261 GETIMPORT                        R32 K77 [Enum.SortOrder.LayoutOrder]
      263 SETTABLEKS                       R32 R31 K74 ["SortOrder"]
      265 GETIMPORT                        R32 K79 [Enum.VerticalAlignment.Center]
      267 SETTABLEKS                       R32 R31 K75 ["VerticalAlignment"]
      269 CALL                             R29 2 1
      270 SETTABLEKS                       R29 R28 K68 ["HorizontalLayout"]
      272 GETUPVAL                         R30 2
      273 JUMPIFNOT                        R30 ; [+13]
      274 GETUPVAL                         R29 3
      275 GETTABLEKS                       R29 R29 K46 ["createElement"]
      277 GETUPVAL                         R30 5
      278 DUPTABLE                         R31 K81 [{["AutomaticSize"], ["LayoutOrder"] = 1, ["Text"]}]
      279 GETIMPORT                        R32 K55 [Enum.AutomaticSize.XY]
      281 SETTABLEKS                       R32 R31 K48 ["AutomaticSize"]
      283 SETTABLEKS                       R13 R31 K80 ["Text"]
      285 CALL                             R29 2 1
      286 JUMP                             ; [+38]
      287 GETUPVAL                         R29 3
      288 GETTABLEKS                       R29 R29 K46 ["createElement"]
      290 LOADK                            R30 K82 ["TextLabel"]
      291 GETUPVAL                         R31 6
      292 GETTABLEKS                       R31 R31 K83 ["Dictionary"]
      294 GETTABLEKS                       R31 R31 K84 ["join"]
      296 GETTABLEKS                       R32 R2 K16 ["fontStyle"]
      298 GETTABLEKS                       R32 R32 K28 ["Normal"]
      300 DUPTABLE                         R33 K88 [{["Size"], ["BackgroundTransparency"] = 1, ["TextYAlignment"], ["TextXAlignment"], ["TextTransparency"], ["Text"], ["LayoutOrder"] = 1}]
      301 GETIMPORT                        R34 K66 [UDim2.new]
      303 LOADN                            R35 0
      304 GETTABLEKS                       R36 R14 K89 ["X"]
      306 LOADN                            R37 1
      307 LOADN                            R38 0
      308 CALL                             R34 4 1
      309 SETTABLEKS                       R34 R33 K61 ["Size"]
      311 GETIMPORT                        R34 K90 [Enum.TextYAlignment.Center]
      313 SETTABLEKS                       R34 R33 K85 ["TextYAlignment"]
      315 GETIMPORT                        R34 K92 [Enum.TextXAlignment.Left]
      317 SETTABLEKS                       R34 R33 K86 ["TextXAlignment"]
      319 SETTABLEKS                       R24 R33 K87 ["TextTransparency"]
      321 SETTABLEKS                       R13 R33 K80 ["Text"]
      323 CALL                             R31 2 -1
      324 CALL                             R29 -1 1
      325 SETTABLEKS                       R29 R28 K69 ["FeeLabel"]
      327 GETUPVAL                         R29 3
      328 GETTABLEKS                       R29 R29 K46 ["createElement"]
      330 LOADK                            R30 K93 ["ImageLabel"]
      331 DUPTABLE                         R31 K98 [{["Size"], ["ImageColor3"], ["Image"], ["ImageTransparency"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2}]
      332 GETIMPORT                        R32 K100 [UDim2.fromOffset]
      334 GETTABLEKS                       R33 R2 K33 ["robuxFeeBase"]
      336 GETTABLEKS                       R33 R33 K101 ["icon"]
      338 GETTABLEKS                       R33 R33 K102 ["size"]
      340 GETTABLEKS                       R34 R2 K33 ["robuxFeeBase"]
      342 GETTABLEKS                       R34 R34 K101 ["icon"]
      344 GETTABLEKS                       R34 R34 K102 ["size"]
      346 CALL                             R32 2 1
      347 SETTABLEKS                       R32 R31 K61 ["Size"]
      349 GETTABLEKS                       R32 R2 K33 ["robuxFeeBase"]
      351 GETTABLEKS                       R32 R32 K101 ["icon"]
      353 GETTABLEKS                       R32 R32 K103 ["imageColor"]
      355 SETTABLEKS                       R32 R31 K94 ["ImageColor3"]
      357 GETTABLEKS                       R32 R2 K33 ["robuxFeeBase"]
      359 GETTABLEKS                       R32 R32 K101 ["icon"]
      361 GETTABLEKS                       R32 R32 K104 ["image"]
      363 SETTABLEKS                       R32 R31 K95 ["Image"]
      365 SETTABLEKS                       R24 R31 K96 ["ImageTransparency"]
      367 CALL                             R29 2 1
      368 SETTABLEKS                       R29 R28 K70 ["RobuxIcon"]
      370 GETUPVAL                         R30 2
      371 JUMPIFNOT                        R30 ; [+13]
      372 GETUPVAL                         R29 3
      373 GETTABLEKS                       R29 R29 K46 ["createElement"]
      375 GETUPVAL                         R30 5
      376 DUPTABLE                         R31 K106 [{["AutomaticSize"], ["LayoutOrder"] = 3, ["Text"]}]
      377 GETIMPORT                        R32 K55 [Enum.AutomaticSize.XY]
      379 SETTABLEKS                       R32 R31 K48 ["AutomaticSize"]
      381 SETTABLEKS                       R18 R31 K80 ["Text"]
      383 CALL                             R29 2 1
      384 JUMP                             ; [+38]
      385 GETUPVAL                         R29 3
      386 GETTABLEKS                       R29 R29 K46 ["createElement"]
      388 LOADK                            R30 K82 ["TextLabel"]
      389 GETUPVAL                         R31 6
      390 GETTABLEKS                       R31 R31 K83 ["Dictionary"]
      392 GETTABLEKS                       R31 R31 K84 ["join"]
      394 GETTABLEKS                       R32 R2 K16 ["fontStyle"]
      396 GETTABLEKS                       R32 R32 K28 ["Normal"]
      398 DUPTABLE                         R33 K109 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["TextYAlignment"], ["TextXAlignment"], ["TextTransparency"], ["Text"], ["LayoutOrder"] = 3}]
      399 GETIMPORT                        R34 K66 [UDim2.new]
      401 LOADN                            R35 1
      402 LOADN                            R36 0
      403 LOADN                            R37 0
      404 GETTABLEKS                       R38 R2 K67 ["rowHeight"]
      406 CALL                             R34 4 1
      407 SETTABLEKS                       R34 R33 K61 ["Size"]
      409 GETIMPORT                        R34 K90 [Enum.TextYAlignment.Center]
      411 SETTABLEKS                       R34 R33 K85 ["TextYAlignment"]
      413 GETIMPORT                        R34 K92 [Enum.TextXAlignment.Left]
      415 SETTABLEKS                       R34 R33 K86 ["TextXAlignment"]
      417 SETTABLEKS                       R24 R33 K87 ["TextTransparency"]
      419 SETTABLEKS                       R18 R33 K80 ["Text"]
      421 CALL                             R31 2 -1
      422 CALL                             R29 -1 1
      423 SETTABLEKS                       R29 R28 K71 ["FeeAmount"]
      425 CALL                             R25 3 1
      426 MOVE                             R26 R23
      427 JUMPIFNOT                        R26 ; [+64]
      428 GETUPVAL                         R27 2
      429 JUMPIFNOT                        R27 ; [+18]
      430 GETUPVAL                         R26 3
      431 GETTABLEKS                       R26 R26 K46 ["createElement"]
      433 GETUPVAL                         R27 5
      434 DUPTABLE                         R28 K114 [{["AutomaticSize"], ["LayoutOrder"], ["Style"] = "Label", ["Text"], ["TextWrapped"] = True}]
      435 GETIMPORT                        R29 K55 [Enum.AutomaticSize.XY]
      437 SETTABLEKS                       R29 R28 K48 ["AutomaticSize"]
      439 NAMECALL                         R29 R4 K56 ["getNextOrder"]
      441 CALL                             R29 1 1
      442 SETTABLEKS                       R29 R28 K49 ["LayoutOrder"]
      444 SETTABLEKS                       R15 R28 K80 ["Text"]
      446 CALL                             R26 2 1
      447 JUMP                             ; [+44]
      448 GETUPVAL                         R26 3
      449 GETTABLEKS                       R26 R26 K46 ["createElement"]
      451 LOADK                            R27 K82 ["TextLabel"]
      452 GETUPVAL                         R28 6
      453 GETTABLEKS                       R28 R28 K83 ["Dictionary"]
      455 GETTABLEKS                       R28 R28 K84 ["join"]
      457 GETTABLEKS                       R29 R2 K16 ["fontStyle"]
      459 GETTABLEKS                       R29 R29 K32 ["Subtext"]
      461 DUPTABLE                         R30 K115 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextYAlignment"], ["TextXAlignment"], ["TextWrapped"] = True, ["LayoutOrder"]}]
      462 GETIMPORT                        R31 K100 [UDim2.fromOffset]
      464 GETTABLEKS                       R33 R16 K89 ["X"]
      466 FASTCALL1                        MATH_CEIL R33 ; [+2]
      467 GETIMPORT                        R32 K38 [math.ceil]
      469 CALL                             R32 1 1
      470 GETTABLEKS                       R33 R16 K116 ["Y"]
      472 CALL                             R31 2 1
      473 SETTABLEKS                       R31 R30 K61 ["Size"]
      475 SETTABLEKS                       R15 R30 K80 ["Text"]
      477 GETIMPORT                        R31 K90 [Enum.TextYAlignment.Center]
      479 SETTABLEKS                       R31 R30 K85 ["TextYAlignment"]
      481 GETIMPORT                        R31 K92 [Enum.TextXAlignment.Left]
      483 SETTABLEKS                       R31 R30 K86 ["TextXAlignment"]
      485 NAMECALL                         R31 R4 K56 ["getNextOrder"]
      487 CALL                             R31 1 1
      488 SETTABLEKS                       R31 R30 K49 ["LayoutOrder"]
      490 CALL                             R28 2 -1
      491 CALL                             R26 -1 1
      492 MOVE                             R27 R23
      493 JUMPIFNOT                        R27 ; [+228]
      494 GETUPVAL                         R27 3
      495 GETTABLEKS                       R27 R27 K46 ["createElement"]
      497 GETUPVAL                         R29 2
      498 JUMPIFNOT                        R29 ; [+2]
      499 GETUPVAL                         R28 4
      500 JUMP                             ; [+1]
      501 LOADK                            R28 K47 ["Frame"]
      502 GETUPVAL                         R30 2
      503 JUMPIFNOT                        R30 ; [+21]
      504 DUPTABLE                         R29 K52 [{"AutomaticSize", "LayoutOrder", "Layout", "Spacing"}]
      505 GETIMPORT                        R30 K55 [Enum.AutomaticSize.XY]
      507 SETTABLEKS                       R30 R29 K48 ["AutomaticSize"]
      509 NAMECALL                         R30 R4 K56 ["getNextOrder"]
      511 CALL                             R30 1 1
      512 SETTABLEKS                       R30 R29 K49 ["LayoutOrder"]
      514 GETIMPORT                        R30 K59 [Enum.FillDirection.Horizontal]
      516 SETTABLEKS                       R30 R29 K50 ["Layout"]
      518 GETTABLEKS                       R30 R2 K33 ["robuxFeeBase"]
      520 GETTABLEKS                       R30 R30 K60 ["spacing"]
      522 SETTABLEKS                       R30 R29 K51 ["Spacing"]
      524 JUMP                             ; [+16]
      525 DUPTABLE                         R29 K64 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      526 GETIMPORT                        R30 K66 [UDim2.new]
      528 LOADN                            R31 1
      529 LOADN                            R32 0
      530 LOADN                            R33 0
      531 GETTABLEKS                       R34 R2 K67 ["rowHeight"]
      533 CALL                             R30 4 1
      534 SETTABLEKS                       R30 R29 K61 ["Size"]
      536 NAMECALL                         R30 R4 K56 ["getNextOrder"]
      538 CALL                             R30 1 1
      539 SETTABLEKS                       R30 R29 K49 ["LayoutOrder"]
      541 DUPTABLE                         R30 K118 [{"HorizontalLayout", "EarnLabel", "RobuxIcon", "EarnAmount"}]
      542 GETUPVAL                         R32 2
      543 JUMPIFNOT                        R32 ; [+2]
      544 LOADNIL                          R31
      545 JUMP                             ; [+18]
      546 GETUPVAL                         R31 3
      547 GETTABLEKS                       R31 R31 K46 ["createElement"]
      549 LOADK                            R32 K73 ["UIListLayout"]
      550 DUPTABLE                         R33 K76 [{"FillDirection", "SortOrder", "VerticalAlignment"}]
      551 GETIMPORT                        R34 K59 [Enum.FillDirection.Horizontal]
      553 SETTABLEKS                       R34 R33 K57 ["FillDirection"]
      555 GETIMPORT                        R34 K77 [Enum.SortOrder.LayoutOrder]
      557 SETTABLEKS                       R34 R33 K74 ["SortOrder"]
      559 GETIMPORT                        R34 K79 [Enum.VerticalAlignment.Center]
      561 SETTABLEKS                       R34 R33 K75 ["VerticalAlignment"]
      563 CALL                             R31 2 1
      564 SETTABLEKS                       R31 R30 K68 ["HorizontalLayout"]
      566 GETUPVAL                         R32 2
      567 JUMPIFNOT                        R32 ; [+13]
      568 GETUPVAL                         R31 3
      569 GETTABLEKS                       R31 R31 K46 ["createElement"]
      571 GETUPVAL                         R32 5
      572 DUPTABLE                         R33 K81 [{["AutomaticSize"], ["LayoutOrder"] = 1, ["Text"]}]
      573 GETIMPORT                        R34 K55 [Enum.AutomaticSize.XY]
      575 SETTABLEKS                       R34 R33 K48 ["AutomaticSize"]
      577 SETTABLEKS                       R19 R33 K80 ["Text"]
      579 CALL                             R31 2 1
      580 JUMP                             ; [+38]
      581 GETUPVAL                         R31 3
      582 GETTABLEKS                       R31 R31 K46 ["createElement"]
      584 LOADK                            R32 K82 ["TextLabel"]
      585 GETUPVAL                         R33 6
      586 GETTABLEKS                       R33 R33 K83 ["Dictionary"]
      588 GETTABLEKS                       R33 R33 K84 ["join"]
      590 GETTABLEKS                       R34 R2 K16 ["fontStyle"]
      592 GETTABLEKS                       R34 R34 K28 ["Normal"]
      594 DUPTABLE                         R35 K119 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["TextYAlignment"], ["TextXAlignment"], ["TextTransparency"], ["Text"], ["LayoutOrder"] = 1}]
      595 GETIMPORT                        R36 K66 [UDim2.new]
      597 LOADN                            R37 0
      598 GETTABLEKS                       R38 R20 K89 ["X"]
      600 LOADN                            R39 1
      601 LOADN                            R40 0
      602 CALL                             R36 4 1
      603 SETTABLEKS                       R36 R35 K61 ["Size"]
      605 GETIMPORT                        R36 K90 [Enum.TextYAlignment.Center]
      607 SETTABLEKS                       R36 R35 K85 ["TextYAlignment"]
      609 GETIMPORT                        R36 K92 [Enum.TextXAlignment.Left]
      611 SETTABLEKS                       R36 R35 K86 ["TextXAlignment"]
      613 SETTABLEKS                       R24 R35 K87 ["TextTransparency"]
      615 SETTABLEKS                       R19 R35 K80 ["Text"]
      617 CALL                             R33 2 -1
      618 CALL                             R31 -1 1
      619 SETTABLEKS                       R31 R30 K41 ["EarnLabel"]
      621 GETUPVAL                         R31 3
      622 GETTABLEKS                       R31 R31 K46 ["createElement"]
      624 LOADK                            R32 K93 ["ImageLabel"]
      625 DUPTABLE                         R33 K98 [{["Size"], ["ImageColor3"], ["Image"], ["ImageTransparency"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2}]
      626 GETIMPORT                        R34 K100 [UDim2.fromOffset]
      628 GETTABLEKS                       R35 R2 K33 ["robuxFeeBase"]
      630 GETTABLEKS                       R35 R35 K101 ["icon"]
      632 GETTABLEKS                       R35 R35 K102 ["size"]
      634 GETTABLEKS                       R36 R2 K33 ["robuxFeeBase"]
      636 GETTABLEKS                       R36 R36 K101 ["icon"]
      638 GETTABLEKS                       R36 R36 K102 ["size"]
      640 CALL                             R34 2 1
      641 SETTABLEKS                       R34 R33 K61 ["Size"]
      643 GETTABLEKS                       R34 R2 K33 ["robuxFeeBase"]
      645 GETTABLEKS                       R34 R34 K101 ["icon"]
      647 GETTABLEKS                       R34 R34 K103 ["imageColor"]
      649 SETTABLEKS                       R34 R33 K94 ["ImageColor3"]
      651 GETTABLEKS                       R34 R2 K33 ["robuxFeeBase"]
      653 GETTABLEKS                       R34 R34 K101 ["icon"]
      655 GETTABLEKS                       R34 R34 K104 ["image"]
      657 SETTABLEKS                       R34 R33 K95 ["Image"]
      659 SETTABLEKS                       R24 R33 K96 ["ImageTransparency"]
      661 CALL                             R31 2 1
      662 SETTABLEKS                       R31 R30 K70 ["RobuxIcon"]
      664 GETUPVAL                         R32 2
      665 JUMPIFNOT                        R32 ; [+15]
      666 GETUPVAL                         R31 3
      667 GETTABLEKS                       R31 R31 K46 ["createElement"]
      669 GETUPVAL                         R32 5
      670 DUPTABLE                         R33 K120 [{["AutomaticSize"], ["LayoutOrder"] = 3, ["Text"], ["TextTransparency"]}]
      671 GETIMPORT                        R34 K55 [Enum.AutomaticSize.XY]
      673 SETTABLEKS                       R34 R33 K48 ["AutomaticSize"]
      675 SETTABLEKS                       R22 R33 K80 ["Text"]
      677 SETTABLEKS                       R24 R33 K87 ["TextTransparency"]
      679 CALL                             R31 2 1
      680 JUMP                             ; [+38]
      681 GETUPVAL                         R31 3
      682 GETTABLEKS                       R31 R31 K46 ["createElement"]
      684 LOADK                            R32 K82 ["TextLabel"]
      685 GETUPVAL                         R33 6
      686 GETTABLEKS                       R33 R33 K83 ["Dictionary"]
      688 GETTABLEKS                       R33 R33 K84 ["join"]
      690 GETTABLEKS                       R34 R2 K16 ["fontStyle"]
      692 GETTABLEKS                       R34 R34 K28 ["Normal"]
      694 DUPTABLE                         R35 K109 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["TextYAlignment"], ["TextXAlignment"], ["TextTransparency"], ["Text"], ["LayoutOrder"] = 3}]
      695 GETIMPORT                        R36 K66 [UDim2.new]
      697 LOADN                            R37 1
      698 LOADN                            R38 0
      699 LOADN                            R39 0
      700 GETTABLEKS                       R40 R2 K67 ["rowHeight"]
      702 CALL                             R36 4 1
      703 SETTABLEKS                       R36 R35 K61 ["Size"]
      705 GETIMPORT                        R36 K90 [Enum.TextYAlignment.Center]
      707 SETTABLEKS                       R36 R35 K85 ["TextYAlignment"]
      709 GETIMPORT                        R36 K92 [Enum.TextXAlignment.Left]
      711 SETTABLEKS                       R36 R35 K86 ["TextXAlignment"]
      713 SETTABLEKS                       R24 R35 K87 ["TextTransparency"]
      715 SETTABLEKS                       R22 R35 K80 ["Text"]
      717 CALL                             R33 2 -1
      718 CALL                             R31 -1 1
      719 SETTABLEKS                       R31 R30 K117 ["EarnAmount"]
      721 CALL                             R27 3 1
      722 GETUPVAL                         R28 3
      723 GETTABLEKS                       R28 R28 K46 ["createElement"]
      725 GETUPVAL                         R29 4
      726 DUPTABLE                         R30 K122 [{"AutomaticSize", "Layout", "Spacing", "HorizontalAlignment"}]
      727 GETIMPORT                        R31 K55 [Enum.AutomaticSize.XY]
      729 SETTABLEKS                       R31 R30 K48 ["AutomaticSize"]
      731 GETIMPORT                        R31 K124 [Enum.FillDirection.Vertical]
      733 SETTABLEKS                       R31 R30 K50 ["Layout"]
      735 GETUPVAL                         R32 2
      736 JUMPIFNOT                        R32 ; [+5]
      737 GETTABLEKS                       R31 R2 K33 ["robuxFeeBase"]
      739 GETTABLEKS                       R31 R31 K125 ["pricePadding"]
      741 JUMP                             ; [+1]
      742 LOADNIL                          R31
      743 SETTABLEKS                       R31 R30 K51 ["Spacing"]
      745 GETUPVAL                         R32 2
      746 JUMPIFNOT                        R32 ; [+3]
      747 GETIMPORT                        R31 K126 [Enum.HorizontalAlignment.Left]
      749 JUMP                             ; [+1]
      750 LOADNIL                          R31
      751 SETTABLEKS                       R31 R30 K121 ["HorizontalAlignment"]
      753 DUPTABLE                         R31 K131 [{"TextInput", "SubText", "FeeFrame", "FeeSubText", "EarnFrame"}]
      754 GETUPVAL                         R32 3
      755 GETTABLEKS                       R32 R32 K46 ["createElement"]
      757 GETUPVAL                         R33 7
      758 DUPTABLE                         R34 K137 [{["Disabled"], ["LayoutOrder"] = 0, ["LeadingComponent"], ["LeadingComponentProps"], ["OnTextChanged"], ["Width"], ["Text"]}]
      759 NOT                              R35 R11
      760 SETTABLEKS                       R35 R34 K132 ["Disabled"]
      762 GETUPVAL                         R35 8
      763 SETTABLEKS                       R35 R34 K133 ["LeadingComponent"]
      765 DUPTABLE                         R35 K138 [{"ImageColor3", "Image", "Size"}]
      766 GETTABLEKS                       R36 R2 K33 ["robuxFeeBase"]
      768 GETTABLEKS                       R36 R36 K101 ["icon"]
      770 GETTABLEKS                       R36 R36 K103 ["imageColor"]
      772 SETTABLEKS                       R36 R35 K94 ["ImageColor3"]
      774 GETTABLEKS                       R36 R2 K33 ["robuxFeeBase"]
      776 GETTABLEKS                       R36 R36 K101 ["icon"]
      778 GETTABLEKS                       R36 R36 K104 ["image"]
      780 SETTABLEKS                       R36 R35 K95 ["Image"]
      782 GETIMPORT                        R36 K100 [UDim2.fromOffset]
      784 GETTABLEKS                       R37 R2 K33 ["robuxFeeBase"]
      786 GETTABLEKS                       R37 R37 K101 ["icon"]
      788 GETTABLEKS                       R37 R37 K102 ["size"]
      790 GETTABLEKS                       R38 R2 K33 ["robuxFeeBase"]
      792 GETTABLEKS                       R38 R38 K101 ["icon"]
      794 GETTABLEKS                       R38 R38 K102 ["size"]
      796 CALL                             R36 2 1
      797 SETTABLEKS                       R36 R35 K61 ["Size"]
      799 SETTABLEKS                       R35 R34 K134 ["LeadingComponentProps"]
      801 SETTABLEKS                       R12 R34 K135 ["OnTextChanged"]
      803 GETTABLEKS                       R35 R2 K33 ["robuxFeeBase"]
      805 GETTABLEKS                       R35 R35 K139 ["priceField"]
      807 GETTABLEKS                       R35 R35 K35 ["width"]
      809 SETTABLEKS                       R35 R34 K136 ["Width"]
      811 SETTABLEKS                       R8 R34 K80 ["Text"]
      813 CALL                             R32 2 1
      814 SETTABLEKS                       R32 R31 K127 ["TextInput"]
      816 MOVE                             R32 R10
      817 JUMPIFNOT                        R32 ; [+39]
      818 GETUPVAL                         R32 3
      819 GETTABLEKS                       R32 R32 K46 ["createElement"]
      821 LOADK                            R33 K82 ["TextLabel"]
      822 GETUPVAL                         R34 6
      823 GETTABLEKS                       R34 R34 K83 ["Dictionary"]
      825 GETTABLEKS                       R34 R34 K84 ["join"]
      827 GETTABLEKS                       R35 R2 K16 ["fontStyle"]
      829 GETTABLEKS                       R35 R35 K17 ["Subtitle"]
      831 DUPTABLE                         R36 K140 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"], ["LayoutOrder"] = 1}]
      832 GETIMPORT                        R37 K100 [UDim2.fromOffset]
      834 GETTABLEKS                       R39 R10 K89 ["X"]
      836 FASTCALL1                        MATH_CEIL R39 ; [+2]
      837 GETIMPORT                        R38 K38 [math.ceil]
      839 CALL                             R38 1 1
      840 GETTABLEKS                       R39 R10 K116 ["Y"]
      842 CALL                             R37 2 1
      843 SETTABLEKS                       R37 R36 K61 ["Size"]
      845 SETTABLEKS                       R9 R36 K80 ["Text"]
      847 GETIMPORT                        R37 K92 [Enum.TextXAlignment.Left]
      849 SETTABLEKS                       R37 R36 K86 ["TextXAlignment"]
      851 GETIMPORT                        R37 K142 [Enum.TextYAlignment.Top]
      853 SETTABLEKS                       R37 R36 K85 ["TextYAlignment"]
      855 CALL                             R34 2 -1
      856 CALL                             R32 -1 1
      857 SETTABLEKS                       R32 R31 K15 ["SubText"]
      859 SETTABLEKS                       R25 R31 K128 ["FeeFrame"]
      861 SETTABLEKS                       R26 R31 K129 ["FeeSubText"]
      863 SETTABLEKS                       R27 R31 K130 ["EarnFrame"]
      865 CALL                             R28 3 -1
      866 RETURN                           R28 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Cryo"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Roact"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K8 ["Framework"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K9 ["Src"]
       36 GETTABLEKS                       R5 R5 K10 ["Flags"]
       38 GETTABLEKS                       R5 R5 K11 ["getFFlagGameSettingsFixMoreLayoutIssues"]
       40 CALL                             R4 1 1
       41 CALL                             R4 0 1
       42 GETTABLEKS                       R5 R3 K12 ["Util"]
       44 GETTABLEKS                       R6 R5 K13 ["GetTextSize"]
       46 GETTABLEKS                       R7 R5 K14 ["LayoutOrderIterator"]
       48 GETTABLEKS                       R8 R3 K15 ["UI"]
       50 GETTABLEKS                       R9 R8 K16 ["Image"]
       52 GETTABLEKS                       R10 R8 K17 ["Pane"]
       54 GETTABLEKS                       R11 R8 K18 ["TextLabel"]
       56 GETTABLEKS                       R12 R8 K19 ["TextInput"]
       58 GETTABLEKS                       R13 R3 K20 ["ContextServices"]
       60 GETTABLEKS                       R14 R13 K21 ["withContext"]
       62 GETTABLEKS                       R15 R2 K22 ["PureComponent"]
       64 LOADK                            R17 K23 ["RobuxFeeBase"]
       65 NAMECALL                         R15 R15 K24 ["extend"]
       67 CALL                             R15 2 1
       68 DUPCLOSURE                       R16 K25 [PROTO_0]
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R10
       74 CAPTURE                          VAL R11
       75 CAPTURE                          VAL R1
       76 CAPTURE                          VAL R12
       77 CAPTURE                          VAL R9
       78 SETTABLEKS                       R16 R15 K26 ["render"]
       80 MOVE                             R16 R14
       81 DUPTABLE                         R17 K29 [{"Localization", "Stylizer"}]
       82 GETTABLEKS                       R18 R13 K27 ["Localization"]
       84 SETTABLEKS                       R18 R17 K27 ["Localization"]
       86 GETTABLEKS                       R18 R13 K28 ["Stylizer"]
       88 SETTABLEKS                       R18 R17 K28 ["Stylizer"]
       90 CALL                             R16 1 1
       91 MOVE                             R17 R15
       92 CALL                             R16 1 1
       93 MOVE                             R15 R16
       94 RETURN                           R15 1
