PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["createElement"]
        7 GETUPVAL                         R4 1
        8 DUPTABLE                         R5 K7 [{["LayoutOrder"] = 2, ["Size"], ["Layout"]}]
        9 GETIMPORT                        R6 K10 [UDim2.fromScale]
       11 LOADN                            R7 1
       12 LOADN                            R8 1
       13 CALL                             R6 2 1
       14 SETTABLEKS                       R6 R5 K5 ["Size"]
       16 GETIMPORT                        R6 K14 [Enum.FillDirection.Horizontal]
       18 SETTABLEKS                       R6 R5 K6 ["Layout"]
       20 DUPTABLE                         R6 K17 [{"Left", "Right"}]
       21 GETUPVAL                         R7 0
       22 GETTABLEKS                       R7 R7 K2 ["createElement"]
       24 GETUPVAL                         R8 1
       25 DUPTABLE                         R9 K22 [{["HorizontalAlignment"], ["Layout"], ["Size"], ["Style"] = "Box", ["LayoutOrder"] = 1}]
       26 GETIMPORT                        R10 K23 [Enum.HorizontalAlignment.Left]
       28 SETTABLEKS                       R10 R9 K18 ["HorizontalAlignment"]
       30 GETIMPORT                        R10 K25 [Enum.FillDirection.Vertical]
       32 SETTABLEKS                       R10 R9 K6 ["Layout"]
       34 GETIMPORT                        R10 K10 [UDim2.fromScale]
       36 LOADK                            R11 K26 [0.65]
       37 LOADN                            R12 1
       38 CALL                             R10 2 1
       39 SETTABLEKS                       R10 R9 K5 ["Size"]
       41 DUPTABLE                         R10 K29 [{"Top", "Main"}]
       42 GETUPVAL                         R11 0
       43 GETTABLEKS                       R11 R11 K2 ["createElement"]
       45 GETUPVAL                         R12 1
       46 DUPTABLE                         R13 K32 [{["Size"], ["HorizontalAlignment"], ["Padding"] = 5, ["LayoutOrder"] = 1}]
       47 GETIMPORT                        R14 K34 [UDim2.new]
       49 LOADN                            R15 1
       50 LOADN                            R16 0
       51 LOADN                            R17 0
       52 LOADN                            R18 34
       53 CALL                             R14 4 1
       54 SETTABLEKS                       R14 R13 K5 ["Size"]
       56 GETIMPORT                        R14 K23 [Enum.HorizontalAlignment.Left]
       58 SETTABLEKS                       R14 R13 K18 ["HorizontalAlignment"]
       60 DUPTABLE                         R14 K37 [{"Info", "Refresh"}]
       61 GETUPVAL                         R15 0
       62 GETTABLEKS                       R15 R15 K2 ["createElement"]
       64 GETUPVAL                         R16 2
       65 DUPTABLE                         R17 K42 [{["AutomaticSize"], ["LayoutOrder"] = 1, ["Text"], ["TextXAlignment"], ["Font"]}]
       66 GETIMPORT                        R18 K44 [Enum.AutomaticSize.XY]
       68 SETTABLEKS                       R18 R17 K38 ["AutomaticSize"]
       70 LOADK                            R21 K45 ["Plugin"]
       71 LOADK                            R22 K46 ["LeftPaneInfo"]
       72 NAMECALL                         R19 R2 K47 ["getText"]
       74 CALL                             R19 3 1
       75 LOADK                            R20 K48 [" (%d)"]
       76 GETTABLEKS                       R23 R1 K49 ["Rows"]
       78 LENGTH                           R22 R23
       79 NAMECALL                         R20 R20 K50 ["format"]
       81 CALL                             R20 2 1
       82 CONCAT                           R18 R19 R20
       83 SETTABLEKS                       R18 R17 K39 ["Text"]
       85 GETIMPORT                        R18 K51 [Enum.TextXAlignment.Left]
       87 SETTABLEKS                       R18 R17 K40 ["TextXAlignment"]
       89 GETIMPORT                        R18 K53 [Enum.Font.SourceSansBold]
       91 SETTABLEKS                       R18 R17 K41 ["Font"]
       93 CALL                             R15 2 1
       94 SETTABLEKS                       R15 R14 K35 ["Info"]
       96 GETUPVAL                         R15 0
       97 GETTABLEKS                       R15 R15 K2 ["createElement"]
       99 GETUPVAL                         R16 3
      100 DUPTABLE                         R17 K58 [{["Text"], ["OnClick"], ["Size"], ["Position"], ["AnchorPoint"], ["Style"] = "Round"}]
      101 LOADK                            R20 K45 ["Plugin"]
      102 LOADK                            R21 K36 ["Refresh"]
      103 NAMECALL                         R18 R2 K47 ["getText"]
      105 CALL                             R18 3 1
      106 SETTABLEKS                       R18 R17 K39 ["Text"]
      108 GETTABLEKS                       R18 R1 K36 ["Refresh"]
      110 SETTABLEKS                       R18 R17 K54 ["OnClick"]
      112 GETIMPORT                        R18 K60 [UDim2.fromOffset]
      114 LOADN                            R19 80
      115 LOADN                            R20 24
      116 CALL                             R18 2 1
      117 SETTABLEKS                       R18 R17 K5 ["Size"]
      119 GETIMPORT                        R18 K10 [UDim2.fromScale]
      121 LOADN                            R19 1
      122 LOADN                            R20 0
      123 CALL                             R18 2 1
      124 SETTABLEKS                       R18 R17 K55 ["Position"]
      126 GETIMPORT                        R18 K62 [Vector2.new]
      128 LOADN                            R19 1
      129 LOADN                            R20 0
      130 CALL                             R18 2 1
      131 SETTABLEKS                       R18 R17 K56 ["AnchorPoint"]
      133 CALL                             R15 2 1
      134 SETTABLEKS                       R15 R14 K36 ["Refresh"]
      136 CALL                             R11 3 1
      137 SETTABLEKS                       R11 R10 K27 ["Top"]
      139 GETUPVAL                         R11 0
      140 GETTABLEKS                       R11 R11 K2 ["createElement"]
      142 GETUPVAL                         R12 1
      143 DUPTABLE                         R13 K65 [{["Size"], ["ClipsDescendants"] = True, ["LayoutOrder"] = 2}]
      144 GETIMPORT                        R14 K34 [UDim2.new]
      146 LOADN                            R15 1
      147 LOADN                            R16 0
      148 LOADN                            R17 1
      149 LOADN                            R18 -34
      150 CALL                             R14 4 1
      151 SETTABLEKS                       R14 R13 K5 ["Size"]
      153 DUPTABLE                         R14 K67 [{"Child"}]
      154 GETUPVAL                         R15 0
      155 GETTABLEKS                       R15 R15 K2 ["createElement"]
      157 GETUPVAL                         R16 4
      158 CALL                             R15 1 1
      159 SETTABLEKS                       R15 R14 K66 ["Child"]
      161 CALL                             R11 3 1
      162 SETTABLEKS                       R11 R10 K28 ["Main"]
      164 CALL                             R7 3 1
      165 SETTABLEKS                       R7 R6 K15 ["Left"]
      167 GETUPVAL                         R7 0
      168 GETTABLEKS                       R7 R7 K2 ["createElement"]
      170 GETUPVAL                         R8 1
      171 DUPTABLE                         R9 K68 [{["HorizontalAlignment"], ["Layout"], ["Size"], ["Style"] = "Box", ["LayoutOrder"] = 2}]
      172 GETIMPORT                        R10 K23 [Enum.HorizontalAlignment.Left]
      174 SETTABLEKS                       R10 R9 K18 ["HorizontalAlignment"]
      176 GETIMPORT                        R10 K25 [Enum.FillDirection.Vertical]
      178 SETTABLEKS                       R10 R9 K6 ["Layout"]
      180 GETIMPORT                        R10 K10 [UDim2.fromScale]
      182 LOADK                            R11 K69 [0.35]
      183 LOADN                            R12 1
      184 CALL                             R10 2 1
      185 SETTABLEKS                       R10 R9 K5 ["Size"]
      187 DUPTABLE                         R10 K29 [{"Top", "Main"}]
      188 GETUPVAL                         R11 0
      189 GETTABLEKS                       R11 R11 K2 ["createElement"]
      191 GETUPVAL                         R12 1
      192 DUPTABLE                         R13 K70 [{["AutomaticSize"], ["HorizontalAlignment"], ["Padding"] = 5, ["LayoutOrder"] = 1}]
      193 GETIMPORT                        R14 K44 [Enum.AutomaticSize.XY]
      195 SETTABLEKS                       R14 R13 K38 ["AutomaticSize"]
      197 GETIMPORT                        R14 K23 [Enum.HorizontalAlignment.Left]
      199 SETTABLEKS                       R14 R13 K18 ["HorizontalAlignment"]
      201 DUPTABLE                         R14 K71 [{"Info"}]
      202 GETUPVAL                         R15 0
      203 GETTABLEKS                       R15 R15 K2 ["createElement"]
      205 GETUPVAL                         R16 2
      206 DUPTABLE                         R17 K72 [{"AutomaticSize", "Text", "TextXAlignment", "Font"}]
      207 GETIMPORT                        R18 K44 [Enum.AutomaticSize.XY]
      209 SETTABLEKS                       R18 R17 K38 ["AutomaticSize"]
      211 LOADK                            R20 K45 ["Plugin"]
      212 LOADK                            R21 K73 ["RightPaneInfo"]
      213 NAMECALL                         R18 R2 K47 ["getText"]
      215 CALL                             R18 3 1
      216 SETTABLEKS                       R18 R17 K39 ["Text"]
      218 GETIMPORT                        R18 K51 [Enum.TextXAlignment.Left]
      220 SETTABLEKS                       R18 R17 K40 ["TextXAlignment"]
      222 GETIMPORT                        R18 K53 [Enum.Font.SourceSansBold]
      224 SETTABLEKS                       R18 R17 K41 ["Font"]
      226 CALL                             R15 2 1
      227 SETTABLEKS                       R15 R14 K35 ["Info"]
      229 CALL                             R11 3 1
      230 SETTABLEKS                       R11 R10 K27 ["Top"]
      232 GETUPVAL                         R11 0
      233 GETTABLEKS                       R11 R11 K2 ["createElement"]
      235 GETUPVAL                         R12 1
      236 DUPTABLE                         R13 K65 [{["Size"], ["ClipsDescendants"] = True, ["LayoutOrder"] = 2}]
      237 GETIMPORT                        R14 K34 [UDim2.new]
      239 LOADN                            R15 1
      240 LOADN                            R16 0
      241 LOADN                            R17 1
      242 LOADN                            R18 -34
      243 CALL                             R14 4 1
      244 SETTABLEKS                       R14 R13 K5 ["Size"]
      246 DUPTABLE                         R14 K67 [{"Child"}]
      247 GETUPVAL                         R15 0
      248 GETTABLEKS                       R15 R15 K2 ["createElement"]
      250 GETUPVAL                         R16 5
      251 CALL                             R15 1 1
      252 SETTABLEKS                       R15 R14 K66 ["Child"]
      254 CALL                             R11 3 1
      255 SETTABLEKS                       R11 R10 K28 ["Main"]
      257 CALL                             R7 3 1
      258 SETTABLEKS                       R7 R6 K16 ["Right"]
      260 CALL                             R3 3 1
      261 GETTABLEKS                       R4 R1 K74 ["Paused"]
      263 JUMPIFNOT                        R4 ; [+164]
      264 GETUPVAL                         R4 0
      265 GETTABLEKS                       R4 R4 K2 ["createElement"]
      267 GETUPVAL                         R5 1
      268 DUPTABLE                         R6 K75 [{["Style"] = "Box"}]
      269 DUPTABLE                         R7 K78 [{"Pane", "Overlay"}]
      270 SETTABLEKS                       R3 R7 K76 ["Pane"]
      272 GETUPVAL                         R8 0
      273 GETTABLEKS                       R8 R8 K2 ["createElement"]
      275 GETUPVAL                         R9 1
      276 DUPTABLE                         R10 K83 [{["Active"] = True, ["Style"] = "Box", ["BackgroundTransparency"] = 0.2, ["ZIndex"] = 2}]
      277 DUPTABLE                         R11 K85 [{"Dialog"}]
      278 GETUPVAL                         R12 0
      279 GETTABLEKS                       R12 R12 K2 ["createElement"]
      281 GETUPVAL                         R13 1
      282 DUPTABLE                         R14 K86 [{"Position", "AnchorPoint", "Size"}]
      283 GETIMPORT                        R15 K10 [UDim2.fromScale]
      285 LOADK                            R16 K87 [0.5]
      286 LOADK                            R17 K87 [0.5]
      287 CALL                             R15 2 1
      288 SETTABLEKS                       R15 R14 K55 ["Position"]
      290 GETIMPORT                        R15 K62 [Vector2.new]
      292 LOADK                            R16 K87 [0.5]
      293 LOADK                            R17 K87 [0.5]
      294 CALL                             R15 2 1
      295 SETTABLEKS                       R15 R14 K56 ["AnchorPoint"]
      297 GETIMPORT                        R15 K60 [UDim2.fromOffset]
      299 LOADN                            R16 400
      300 LOADN                            R17 150
      301 CALL                             R15 2 1
      302 SETTABLEKS                       R15 R14 K5 ["Size"]
      304 DUPTABLE                         R15 K89 [{"DropShadow"}]
      305 GETUPVAL                         R16 0
      306 GETTABLEKS                       R16 R16 K2 ["createElement"]
      308 GETUPVAL                         R17 6
      309 NEWTABLE                         R18 0 0
      311 DUPTABLE                         R19 K67 [{"Child"}]
      312 GETUPVAL                         R20 0
      313 GETTABLEKS                       R20 R20 K2 ["createElement"]
      315 GETUPVAL                         R21 1
      316 DUPTABLE                         R22 K92 [{["Style"] = "Box", ["Layout"], ["HorizontalAlignment"], ["Padding"] = 20, ["Spacing"] = 5}]
      317 GETIMPORT                        R23 K25 [Enum.FillDirection.Vertical]
      319 SETTABLEKS                       R23 R22 K6 ["Layout"]
      321 GETIMPORT                        R23 K93 [Enum.HorizontalAlignment.Right]
      323 SETTABLEKS                       R23 R22 K18 ["HorizontalAlignment"]
      325 DUPTABLE                         R23 K96 [{"Title", "Text", "Close"}]
      326 GETUPVAL                         R24 0
      327 GETTABLEKS                       R24 R24 K2 ["createElement"]
      329 GETUPVAL                         R25 2
      330 DUPTABLE                         R26 K99 [{["TextSize"] = 24, ["TextXAlignment"], ["Text"], ["AutomaticSize"], ["Size"], ["LayoutOrder"] = 1}]
      331 GETIMPORT                        R27 K51 [Enum.TextXAlignment.Left]
      333 SETTABLEKS                       R27 R26 K40 ["TextXAlignment"]
      335 LOADK                            R29 K100 ["PausedDialog"]
      336 LOADK                            R30 K94 ["Title"]
      337 NAMECALL                         R27 R2 K47 ["getText"]
      339 CALL                             R27 3 1
      340 SETTABLEKS                       R27 R26 K39 ["Text"]
      342 GETIMPORT                        R27 K102 [Enum.AutomaticSize.Y]
      344 SETTABLEKS                       R27 R26 K38 ["AutomaticSize"]
      346 GETIMPORT                        R27 K10 [UDim2.fromScale]
      348 LOADN                            R28 1
      349 LOADN                            R29 0
      350 CALL                             R27 2 1
      351 SETTABLEKS                       R27 R26 K5 ["Size"]
      353 CALL                             R24 2 1
      354 SETTABLEKS                       R24 R23 K94 ["Title"]
      356 GETUPVAL                         R24 0
      357 GETTABLEKS                       R24 R24 K2 ["createElement"]
      359 GETUPVAL                         R25 2
      360 DUPTABLE                         R26 K106 [{["TextSize"] = 17, ["TextXAlignment"], ["Text"], ["RichText"] = True, ["AutomaticSize"], ["Size"], ["TextWrapped"] = True, ["LayoutOrder"] = 2}]
      361 GETIMPORT                        R27 K51 [Enum.TextXAlignment.Left]
      363 SETTABLEKS                       R27 R26 K40 ["TextXAlignment"]
      365 LOADK                            R29 K100 ["PausedDialog"]
      366 LOADK                            R30 K39 ["Text"]
      367 NAMECALL                         R27 R2 K47 ["getText"]
      369 CALL                             R27 3 1
      370 SETTABLEKS                       R27 R26 K39 ["Text"]
      372 GETIMPORT                        R27 K102 [Enum.AutomaticSize.Y]
      374 SETTABLEKS                       R27 R26 K38 ["AutomaticSize"]
      376 GETIMPORT                        R27 K10 [UDim2.fromScale]
      378 LOADN                            R28 1
      379 LOADN                            R29 0
      380 CALL                             R27 2 1
      381 SETTABLEKS                       R27 R26 K5 ["Size"]
      383 CALL                             R24 2 1
      384 SETTABLEKS                       R24 R23 K39 ["Text"]
      386 GETUPVAL                         R24 0
      387 GETTABLEKS                       R24 R24 K2 ["createElement"]
      389 GETUPVAL                         R25 3
      390 DUPTABLE                         R26 K108 [{["Text"], ["OnClick"], ["Size"], ["LayoutOrder"] = 3, ["Style"] = "Round"}]
      391 LOADK                            R29 K100 ["PausedDialog"]
      392 LOADK                            R30 K95 ["Close"]
      393 NAMECALL                         R27 R2 K47 ["getText"]
      395 CALL                             R27 3 1
      396 SETTABLEKS                       R27 R26 K39 ["Text"]
      398 GETTABLEKS                       R27 R0 K0 ["props"]
      400 GETTABLEKS                       R27 R27 K109 ["Unpause"]
      402 SETTABLEKS                       R27 R26 K54 ["OnClick"]
      404 GETIMPORT                        R27 K60 [UDim2.fromOffset]
      406 LOADN                            R28 120
      407 LOADN                            R29 32
      408 CALL                             R27 2 1
      409 SETTABLEKS                       R27 R26 K5 ["Size"]
      411 CALL                             R24 2 1
      412 SETTABLEKS                       R24 R23 K95 ["Close"]
      414 CALL                             R20 3 1
      415 SETTABLEKS                       R20 R19 K66 ["Child"]
      417 CALL                             R16 3 1
      418 SETTABLEKS                       R16 R15 K88 ["DropShadow"]
      420 CALL                             R12 3 1
      421 SETTABLEKS                       R12 R11 K84 ["Dialog"]
      423 CALL                             R8 3 1
      424 SETTABLEKS                       R8 R7 K77 ["Overlay"]
      426 CALL                             R4 3 -1
      427 RETURN                           R4 -1
      428 GETTABLEKS                       R4 R1 K84 ["Dialog"]
      430 JUMPIFNOT                        R4 ; [+162]
      431 GETUPVAL                         R4 0
      432 GETTABLEKS                       R4 R4 K2 ["createElement"]
      434 GETUPVAL                         R5 1
      435 DUPTABLE                         R6 K75 [{["Style"] = "Box"}]
      436 DUPTABLE                         R7 K78 [{"Pane", "Overlay"}]
      437 SETTABLEKS                       R3 R7 K76 ["Pane"]
      439 GETUPVAL                         R8 0
      440 GETTABLEKS                       R8 R8 K2 ["createElement"]
      442 GETUPVAL                         R9 1
      443 DUPTABLE                         R10 K83 [{["Active"] = True, ["Style"] = "Box", ["BackgroundTransparency"] = 0.2, ["ZIndex"] = 2}]
      444 DUPTABLE                         R11 K85 [{"Dialog"}]
      445 GETUPVAL                         R12 0
      446 GETTABLEKS                       R12 R12 K2 ["createElement"]
      448 GETUPVAL                         R13 1
      449 DUPTABLE                         R14 K86 [{"Position", "AnchorPoint", "Size"}]
      450 GETIMPORT                        R15 K10 [UDim2.fromScale]
      452 LOADK                            R16 K87 [0.5]
      453 LOADK                            R17 K87 [0.5]
      454 CALL                             R15 2 1
      455 SETTABLEKS                       R15 R14 K55 ["Position"]
      457 GETIMPORT                        R15 K62 [Vector2.new]
      459 LOADK                            R16 K87 [0.5]
      460 LOADK                            R17 K87 [0.5]
      461 CALL                             R15 2 1
      462 SETTABLEKS                       R15 R14 K56 ["AnchorPoint"]
      464 GETIMPORT                        R15 K60 [UDim2.fromOffset]
      466 LOADN                            R16 400
      467 LOADN                            R17 250
      468 CALL                             R15 2 1
      469 SETTABLEKS                       R15 R14 K5 ["Size"]
      471 DUPTABLE                         R15 K89 [{"DropShadow"}]
      472 GETUPVAL                         R16 0
      473 GETTABLEKS                       R16 R16 K2 ["createElement"]
      475 GETUPVAL                         R17 6
      476 NEWTABLE                         R18 0 0
      478 DUPTABLE                         R19 K67 [{"Child"}]
      479 GETUPVAL                         R20 0
      480 GETTABLEKS                       R20 R20 K2 ["createElement"]
      482 GETUPVAL                         R21 1
      483 DUPTABLE                         R22 K92 [{["Style"] = "Box", ["Layout"], ["HorizontalAlignment"], ["Padding"] = 20, ["Spacing"] = 5}]
      484 GETIMPORT                        R23 K25 [Enum.FillDirection.Vertical]
      486 SETTABLEKS                       R23 R22 K6 ["Layout"]
      488 GETIMPORT                        R23 K93 [Enum.HorizontalAlignment.Right]
      490 SETTABLEKS                       R23 R22 K18 ["HorizontalAlignment"]
      492 DUPTABLE                         R23 K96 [{"Title", "Text", "Close"}]
      493 GETUPVAL                         R24 0
      494 GETTABLEKS                       R24 R24 K2 ["createElement"]
      496 GETUPVAL                         R25 2
      497 DUPTABLE                         R26 K99 [{["TextSize"] = 24, ["TextXAlignment"], ["Text"], ["AutomaticSize"], ["Size"], ["LayoutOrder"] = 1}]
      498 GETIMPORT                        R27 K51 [Enum.TextXAlignment.Left]
      500 SETTABLEKS                       R27 R26 K40 ["TextXAlignment"]
      502 LOADK                            R29 K84 ["Dialog"]
      503 LOADK                            R30 K94 ["Title"]
      504 NAMECALL                         R27 R2 K47 ["getText"]
      506 CALL                             R27 3 1
      507 SETTABLEKS                       R27 R26 K39 ["Text"]
      509 GETIMPORT                        R27 K102 [Enum.AutomaticSize.Y]
      511 SETTABLEKS                       R27 R26 K38 ["AutomaticSize"]
      513 GETIMPORT                        R27 K10 [UDim2.fromScale]
      515 LOADN                            R28 1
      516 LOADN                            R29 0
      517 CALL                             R27 2 1
      518 SETTABLEKS                       R27 R26 K5 ["Size"]
      520 CALL                             R24 2 1
      521 SETTABLEKS                       R24 R23 K94 ["Title"]
      523 GETUPVAL                         R24 0
      524 GETTABLEKS                       R24 R24 K2 ["createElement"]
      526 GETUPVAL                         R25 2
      527 DUPTABLE                         R26 K106 [{["TextSize"] = 17, ["TextXAlignment"], ["Text"], ["RichText"] = True, ["AutomaticSize"], ["Size"], ["TextWrapped"] = True, ["LayoutOrder"] = 2}]
      528 GETIMPORT                        R27 K51 [Enum.TextXAlignment.Left]
      530 SETTABLEKS                       R27 R26 K40 ["TextXAlignment"]
      532 LOADK                            R29 K84 ["Dialog"]
      533 LOADK                            R30 K39 ["Text"]
      534 NAMECALL                         R27 R2 K47 ["getText"]
      536 CALL                             R27 3 1
      537 SETTABLEKS                       R27 R26 K39 ["Text"]
      539 GETIMPORT                        R27 K102 [Enum.AutomaticSize.Y]
      541 SETTABLEKS                       R27 R26 K38 ["AutomaticSize"]
      543 GETIMPORT                        R27 K10 [UDim2.fromScale]
      545 LOADN                            R28 1
      546 LOADN                            R29 0
      547 CALL                             R27 2 1
      548 SETTABLEKS                       R27 R26 K5 ["Size"]
      550 CALL                             R24 2 1
      551 SETTABLEKS                       R24 R23 K39 ["Text"]
      553 GETUPVAL                         R24 0
      554 GETTABLEKS                       R24 R24 K2 ["createElement"]
      556 GETUPVAL                         R25 3
      557 DUPTABLE                         R26 K108 [{["Text"], ["OnClick"], ["Size"], ["LayoutOrder"] = 3, ["Style"] = "Round"}]
      558 LOADK                            R29 K84 ["Dialog"]
      559 LOADK                            R30 K95 ["Close"]
      560 NAMECALL                         R27 R2 K47 ["getText"]
      562 CALL                             R27 3 1
      563 SETTABLEKS                       R27 R26 K39 ["Text"]
      565 GETTABLEKS                       R27 R1 K110 ["CloseDialog"]
      567 SETTABLEKS                       R27 R26 K54 ["OnClick"]
      569 GETIMPORT                        R27 K60 [UDim2.fromOffset]
      571 LOADN                            R28 120
      572 LOADN                            R29 32
      573 CALL                             R27 2 1
      574 SETTABLEKS                       R27 R26 K5 ["Size"]
      576 CALL                             R24 2 1
      577 SETTABLEKS                       R24 R23 K95 ["Close"]
      579 CALL                             R20 3 1
      580 SETTABLEKS                       R20 R19 K66 ["Child"]
      582 CALL                             R16 3 1
      583 SETTABLEKS                       R16 R15 K88 ["DropShadow"]
      585 CALL                             R12 3 1
      586 SETTABLEKS                       R12 R11 K84 ["Dialog"]
      588 CALL                             R8 3 1
      589 SETTABLEKS                       R8 R7 K77 ["Overlay"]
      591 CALL                             R4 3 -1
      592 RETURN                           R4 -1
      593 RETURN                           R3 1

PROTO_1:
        0 DUPTABLE                         R2 K3 [{"Paused", "Dialog", "Rows"}]
        1 GETTABLEKS                       R3 R0 K4 ["Audio"]
        3 GETTABLEKS                       R3 R3 K0 ["Paused"]
        5 SETTABLEKS                       R3 R2 K0 ["Paused"]
        7 GETTABLEKS                       R3 R0 K4 ["Audio"]
        9 GETTABLEKS                       R3 R3 K1 ["Dialog"]
       11 SETTABLEKS                       R3 R2 K1 ["Dialog"]
       13 GETTABLEKS                       R3 R0 K4 ["Audio"]
       15 GETTABLEKS                       R3 R3 K2 ["Rows"]
       17 SETTABLEKS                       R3 R2 K2 ["Rows"]
       19 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADB                            R2 0
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 GETUPVAL                         R0 0
        5 GETUPVAL                         R1 2
        6 CALL                             R1 0 -1
        7 CALL                             R0 -1 0
        8 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K3 [{"Refresh", "CloseDialog", "Unpause"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["Refresh"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["CloseDialog"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U0
       15 SETTABLEKS                       R2 R1 K2 ["Unpause"]
       17 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["RoactRodux"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Thunks"]
       29 GETTABLEKS                       R4 R4 K10 ["DiscoverAudio"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Actions"]
       38 GETTABLEKS                       R5 R5 K12 ["SetDialog"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K4 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K11 ["Actions"]
       47 GETTABLEKS                       R6 R6 K13 ["Unpause"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K4 [require]
       52 GETTABLEKS                       R7 R0 K5 ["Packages"]
       54 GETTABLEKS                       R7 R7 K14 ["Framework"]
       56 CALL                             R6 1 1
       57 GETTABLEKS                       R7 R6 K15 ["UI"]
       59 GETTABLEKS                       R8 R7 K16 ["DropShadow"]
       61 GETTABLEKS                       R9 R7 K17 ["Button"]
       63 GETTABLEKS                       R10 R7 K18 ["Pane"]
       65 GETTABLEKS                       R11 R7 K19 ["TextLabel"]
       67 GETTABLEKS                       R12 R6 K20 ["ContextServices"]
       69 GETTABLEKS                       R13 R12 K21 ["withContext"]
       71 GETTABLEKS                       R14 R12 K22 ["Localization"]
       73 GETIMPORT                        R15 K4 [require]
       75 GETTABLEKS                       R16 R0 K8 ["Src"]
       77 GETTABLEKS                       R16 R16 K23 ["Components"]
       79 GETTABLEKS                       R16 R16 K24 ["LeftPanel"]
       81 CALL                             R15 1 1
       82 GETIMPORT                        R16 K4 [require]
       84 GETTABLEKS                       R17 R0 K8 ["Src"]
       86 GETTABLEKS                       R17 R17 K23 ["Components"]
       88 GETTABLEKS                       R17 R17 K25 ["RightPanel"]
       90 CALL                             R16 1 1
       91 GETTABLEKS                       R17 R1 K26 ["PureComponent"]
       93 LOADK                            R19 K27 ["Window"]
       94 NAMECALL                         R17 R17 K28 ["extend"]
       96 CALL                             R17 2 1
       97 DUPCLOSURE                       R18 K29 [PROTO_0]
       98 CAPTURE                          VAL R1
       99 CAPTURE                          VAL R10
      100 CAPTURE                          VAL R11
      101 CAPTURE                          VAL R9
      102 CAPTURE                          VAL R15
      103 CAPTURE                          VAL R16
      104 CAPTURE                          VAL R8
      105 SETTABLEKS                       R18 R17 K30 ["render"]
      107 MOVE                             R18 R13
      108 DUPTABLE                         R19 K31 [{"Localization"}]
      109 SETTABLEKS                       R14 R19 K22 ["Localization"]
      111 CALL                             R18 1 1
      112 MOVE                             R19 R17
      113 CALL                             R18 1 1
      114 MOVE                             R17 R18
      115 GETTABLEKS                       R18 R2 K32 ["connect"]
      117 DUPCLOSURE                       R19 K33 [PROTO_1]
      118 DUPCLOSURE                       R20 K34 [PROTO_5]
      119 CAPTURE                          VAL R3
      120 CAPTURE                          VAL R4
      121 CAPTURE                          VAL R5
      122 CALL                             R18 2 1
      123 MOVE                             R19 R17
      124 CALL                             R18 1 -1
      125 RETURN                           R18 -1
