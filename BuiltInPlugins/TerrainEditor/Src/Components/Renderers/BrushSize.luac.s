PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Height"]
        2 GETTABLEKS                       R2 R0 K1 ["Value"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["createElement"]
        7 GETUPVAL                         R4 1
        8 DUPTABLE                         R5 K14 [{["Max"] = 64, ["Min"] = 1, ["OnValueChanged"], ["ShowInput"] = True, ["Size"], ["SnapIncrement"] = 1, ["VerticalDragTolerance"] = 0, ["Value"]}]
        9 GETTABLEKS                       R6 R0 K15 ["OnChanged"]
       11 SETTABLEKS                       R6 R5 K7 ["OnValueChanged"]
       13 GETIMPORT                        R6 K18 [UDim2.new]
       15 LOADN                            R7 1
       16 LOADN                            R8 0
       17 LOADN                            R9 0
       18 MOVE                             R10 R1
       19 CALL                             R6 4 1
       20 SETTABLEKS                       R6 R5 K10 ["Size"]
       22 SETTABLEKS                       R2 R5 K1 ["Value"]
       24 CALL                             R3 2 -1
       25 RETURN                           R3 -1

PROTO_1:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K3 ["Value"]
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K3 ["Value"]
        9 GETTABLEKS                       R3 R3 K4 ["Locked"]
       11 JUMPIFNOT                        R3 ; [+12]
       12 OR                               R3 R0 R1
       13 SETTABLEKS                       R3 R2 K5 ["Height"]
       15 OR                               R3 R0 R1
       16 SETTABLEKS                       R3 R2 K6 ["Size"]
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K7 ["OnChanged"]
       21 MOVE                             R4 R2
       22 CALL                             R3 1 0
       23 RETURN                           R0 0
       24 JUMPIFNOT                        R0 ; [+8]
       25 SETTABLEKS                       R0 R2 K6 ["Size"]
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K7 ["OnChanged"]
       30 MOVE                             R4 R2
       31 CALL                             R3 1 0
       32 RETURN                           R0 0
       33 SETTABLEKS                       R1 R2 K5 ["Height"]
       35 GETUPVAL                         R3 0
       36 GETTABLEKS                       R3 R3 K7 ["OnChanged"]
       38 MOVE                             R4 R2
       39 CALL                             R3 1 0
       40 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADNIL                          R3
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K3 ["Value"]
        5 CALL                             R0 1 1
        6 GETTABLEKS                       R2 R0 K4 ["Locked"]
        8 NOT                              R1 R2
        9 SETTABLEKS                       R1 R0 K4 ["Locked"]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K5 ["OnChanged"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["Schema"]
        2 GETUPVAL                         R2 0
        3 LOADK                            R4 K1 ["BrushSizeRenderer"]
        4 NAMECALL                         R2 R2 K2 ["use"]
        6 CALL                             R2 2 1
        7 GETTABLEKS                       R3 R1 K3 ["Shape"]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K4 ["new"]
       12 CALL                             R4 0 1
       13 GETUPVAL                         R5 2
       14 NEWCLOSURE                       R6 P0
       15 CAPTURE                          VAL R0
       16 NEWTABLE                         R7 0 3
       18 GETTABLEKS                       R8 R0 K5 ["Value"]
       20 GETTABLEKS                       R8 R8 K6 ["Size"]
       22 GETTABLEKS                       R9 R0 K5 ["Value"]
       24 GETTABLEKS                       R9 R9 K7 ["Height"]
       26 GETTABLEKS                       R10 R0 K5 ["Value"]
       28 GETTABLEKS                       R10 R10 K8 ["Locked"]
       30 SETLIST                          R7 R8 3 [1]
       32 CALL                             R5 2 1
       33 GETUPVAL                         R6 2
       34 NEWCLOSURE                       R7 P1
       35 CAPTURE                          VAL R5
       36 NEWTABLE                         R8 0 1
       38 MOVE                             R9 R5
       39 SETLIST                          R8 R9 1 [1]
       41 CALL                             R6 2 1
       42 GETUPVAL                         R7 2
       43 NEWCLOSURE                       R8 P2
       44 CAPTURE                          VAL R5
       45 NEWTABLE                         R9 0 1
       47 MOVE                             R10 R5
       48 SETLIST                          R9 R10 1 [1]
       50 CALL                             R7 2 1
       51 GETUPVAL                         R8 2
       52 NEWCLOSURE                       R9 P3
       53 CAPTURE                          VAL R0
       54 NEWTABLE                         R10 0 4
       56 GETTABLEKS                       R11 R0 K5 ["Value"]
       58 GETTABLEKS                       R11 R11 K6 ["Size"]
       60 GETTABLEKS                       R12 R0 K5 ["Value"]
       62 GETTABLEKS                       R12 R12 K7 ["Height"]
       64 GETTABLEKS                       R13 R0 K5 ["Value"]
       66 GETTABLEKS                       R13 R13 K8 ["Locked"]
       68 MOVE                             R14 R5
       69 SETLIST                          R10 R11 4 [1]
       71 CALL                             R8 2 1
       72 GETUPVAL                         R9 3
       73 GETTABLEKS                       R9 R9 K9 ["createElement"]
       75 GETUPVAL                         R10 4
       76 NEWTABLE                         R11 8 0
       78 GETUPVAL                         R12 3
       79 GETTABLEKS                       R12 R12 K10 ["Tag"]
       81 LOADK                            R13 K11 ["data-testid=terrain-brush-size"]
       82 SETTABLE                         R13 R11 R12
       83 GETIMPORT                        R12 K15 [Enum.AutomaticSize.Y]
       85 SETTABLEKS                       R12 R11 K13 ["AutomaticSize"]
       87 GETIMPORT                        R12 K18 [Enum.FillDirection.Horizontal]
       89 SETTABLEKS                       R12 R11 K19 ["Layout"]
       91 GETIMPORT                        R12 K22 [UDim2.fromScale]
       93 LOADN                            R13 1
       94 LOADN                            R14 0
       95 CALL                             R12 2 1
       96 SETTABLEKS                       R12 R11 K6 ["Size"]
       98 GETIMPORT                        R12 K25 [Enum.VerticalAlignment.Top]
      100 SETTABLEKS                       R12 R11 K23 ["VerticalAlignment"]
      102 DUPTABLE                         R12 K28 [{"Inputs", "LockingContainer"}]
      103 GETUPVAL                         R13 3
      104 GETTABLEKS                       R13 R13 K9 ["createElement"]
      106 GETUPVAL                         R14 4
      107 DUPTABLE                         R15 K32 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"], ["Size"], ["Spacing"] = 10, ["VerticalAlignment"]}]
      108 GETIMPORT                        R16 K15 [Enum.AutomaticSize.Y]
      110 SETTABLEKS                       R16 R15 K13 ["AutomaticSize"]
      112 GETIMPORT                        R16 K34 [Enum.FillDirection.Vertical]
      114 SETTABLEKS                       R16 R15 K19 ["Layout"]
      116 NAMECALL                         R16 R4 K35 ["getNextOrder"]
      118 CALL                             R16 1 1
      119 SETTABLEKS                       R16 R15 K29 ["LayoutOrder"]
      121 GETIMPORT                        R16 K36 [UDim2.new]
      123 LOADN                            R17 1
      124 GETTABLEKS                       R19 R2 K37 ["LockButtonWidth"]
      126 MINUS                            R18 R19
      127 LOADN                            R19 0
      128 LOADN                            R20 0
      129 CALL                             R16 4 1
      130 SETTABLEKS                       R16 R15 K6 ["Size"]
      132 GETIMPORT                        R16 K25 [Enum.VerticalAlignment.Top]
      134 SETTABLEKS                       R16 R15 K23 ["VerticalAlignment"]
      136 DUPTABLE                         R16 K38 [{"Size", "Height"}]
      137 GETUPVAL                         R17 3
      138 GETTABLEKS                       R17 R17 K9 ["createElement"]
      140 GETUPVAL                         R18 4
      141 DUPTABLE                         R19 K39 [{"AutomaticSize", "Layout", "LayoutOrder"}]
      142 GETIMPORT                        R20 K15 [Enum.AutomaticSize.Y]
      144 SETTABLEKS                       R20 R19 K13 ["AutomaticSize"]
      146 GETIMPORT                        R20 K18 [Enum.FillDirection.Horizontal]
      148 SETTABLEKS                       R20 R19 K19 ["Layout"]
      150 NAMECALL                         R20 R4 K35 ["getNextOrder"]
      152 CALL                             R20 1 1
      153 SETTABLEKS                       R20 R19 K29 ["LayoutOrder"]
      155 DUPTABLE                         R20 K42 [{"SizeLabel", "SizeSliderContainer"}]
      156 GETUPVAL                         R21 3
      157 GETTABLEKS                       R21 R21 K9 ["createElement"]
      159 GETUPVAL                         R22 5
      160 DUPTABLE                         R23 K45 [{"LayoutOrder", "Size", "Text", "TextYAlignment"}]
      161 NAMECALL                         R24 R4 K35 ["getNextOrder"]
      163 CALL                             R24 1 1
      164 SETTABLEKS                       R24 R23 K29 ["LayoutOrder"]
      166 GETIMPORT                        R24 K47 [UDim2.fromOffset]
      168 GETTABLEKS                       R25 R2 K48 ["LabelWidth"]
      170 GETTABLEKS                       R26 R2 K49 ["RowHeight"]
      172 CALL                             R24 2 1
      173 SETTABLEKS                       R24 R23 K6 ["Size"]
      175 GETUPVAL                         R25 6
      176 GETTABLEKS                       R25 R25 K50 ["Cylinder"]
      178 JUMPIFNOTEQ                      R3 R25 ; [+3]
      180 LOADK                            R24 K51 ["R"]
      181 JUMP                             ; [+1]
      182 LOADK                            R24 K52 ["W"]
      183 SETTABLEKS                       R24 R23 K43 ["Text"]
      185 GETIMPORT                        R24 K54 [Enum.TextYAlignment.Center]
      187 SETTABLEKS                       R24 R23 K44 ["TextYAlignment"]
      189 CALL                             R21 2 1
      190 SETTABLEKS                       R21 R20 K40 ["SizeLabel"]
      192 GETUPVAL                         R21 3
      193 GETTABLEKS                       R21 R21 K9 ["createElement"]
      195 GETUPVAL                         R22 4
      196 DUPTABLE                         R23 K55 [{"LayoutOrder", "Size"}]
      197 NAMECALL                         R24 R4 K35 ["getNextOrder"]
      199 CALL                             R24 1 1
      200 SETTABLEKS                       R24 R23 K29 ["LayoutOrder"]
      202 GETIMPORT                        R24 K36 [UDim2.new]
      204 LOADN                            R25 1
      205 GETTABLEKS                       R27 R2 K48 ["LabelWidth"]
      207 MINUS                            R26 R27
      208 LOADN                            R27 0
      209 GETTABLEKS                       R28 R2 K49 ["RowHeight"]
      211 CALL                             R24 4 1
      212 SETTABLEKS                       R24 R23 K6 ["Size"]
      214 DUPTABLE                         R24 K57 [{"SizeSlider"}]
      215 GETUPVAL                         R25 3
      216 GETTABLEKS                       R25 R25 K9 ["createElement"]
      218 GETUPVAL                         R26 7
      219 DUPTABLE                         R27 K59 [{"Height", "OnChanged", "Value"}]
      220 GETTABLEKS                       R28 R2 K49 ["RowHeight"]
      222 SETTABLEKS                       R28 R27 K7 ["Height"]
      224 SETTABLEKS                       R6 R27 K58 ["OnChanged"]
      226 GETTABLEKS                       R28 R0 K5 ["Value"]
      228 GETTABLEKS                       R28 R28 K6 ["Size"]
      230 SETTABLEKS                       R28 R27 K5 ["Value"]
      232 CALL                             R25 2 1
      233 SETTABLEKS                       R25 R24 K56 ["SizeSlider"]
      235 CALL                             R21 3 1
      236 SETTABLEKS                       R21 R20 K41 ["SizeSliderContainer"]
      238 CALL                             R17 3 1
      239 SETTABLEKS                       R17 R16 K6 ["Size"]
      241 GETUPVAL                         R17 3
      242 GETTABLEKS                       R17 R17 K9 ["createElement"]
      244 GETUPVAL                         R18 4
      245 DUPTABLE                         R19 K39 [{"AutomaticSize", "Layout", "LayoutOrder"}]
      246 GETIMPORT                        R20 K15 [Enum.AutomaticSize.Y]
      248 SETTABLEKS                       R20 R19 K13 ["AutomaticSize"]
      250 GETIMPORT                        R20 K18 [Enum.FillDirection.Horizontal]
      252 SETTABLEKS                       R20 R19 K19 ["Layout"]
      254 NAMECALL                         R20 R4 K35 ["getNextOrder"]
      256 CALL                             R20 1 1
      257 SETTABLEKS                       R20 R19 K29 ["LayoutOrder"]
      259 DUPTABLE                         R20 K62 [{"HeightLabel", "HeightSliderContainer"}]
      260 GETUPVAL                         R21 3
      261 GETTABLEKS                       R21 R21 K9 ["createElement"]
      263 GETUPVAL                         R22 5
      264 DUPTABLE                         R23 K64 [{["LayoutOrder"], ["Size"], ["Text"] = "H", ["TextYAlignment"]}]
      265 NAMECALL                         R24 R4 K35 ["getNextOrder"]
      267 CALL                             R24 1 1
      268 SETTABLEKS                       R24 R23 K29 ["LayoutOrder"]
      270 GETIMPORT                        R24 K47 [UDim2.fromOffset]
      272 GETTABLEKS                       R25 R2 K48 ["LabelWidth"]
      274 GETTABLEKS                       R26 R2 K49 ["RowHeight"]
      276 CALL                             R24 2 1
      277 SETTABLEKS                       R24 R23 K6 ["Size"]
      279 GETIMPORT                        R24 K54 [Enum.TextYAlignment.Center]
      281 SETTABLEKS                       R24 R23 K44 ["TextYAlignment"]
      283 CALL                             R21 2 1
      284 SETTABLEKS                       R21 R20 K60 ["HeightLabel"]
      286 GETUPVAL                         R21 3
      287 GETTABLEKS                       R21 R21 K9 ["createElement"]
      289 GETUPVAL                         R22 4
      290 DUPTABLE                         R23 K55 [{"LayoutOrder", "Size"}]
      291 NAMECALL                         R24 R4 K35 ["getNextOrder"]
      293 CALL                             R24 1 1
      294 SETTABLEKS                       R24 R23 K29 ["LayoutOrder"]
      296 GETIMPORT                        R24 K36 [UDim2.new]
      298 LOADN                            R25 1
      299 GETTABLEKS                       R27 R2 K48 ["LabelWidth"]
      301 MINUS                            R26 R27
      302 LOADN                            R27 0
      303 GETTABLEKS                       R28 R2 K49 ["RowHeight"]
      305 CALL                             R24 4 1
      306 SETTABLEKS                       R24 R23 K6 ["Size"]
      308 DUPTABLE                         R24 K66 [{"HeightSlider"}]
      309 GETUPVAL                         R25 3
      310 GETTABLEKS                       R25 R25 K9 ["createElement"]
      312 GETUPVAL                         R26 7
      313 DUPTABLE                         R27 K59 [{"Height", "OnChanged", "Value"}]
      314 GETTABLEKS                       R28 R2 K49 ["RowHeight"]
      316 SETTABLEKS                       R28 R27 K7 ["Height"]
      318 SETTABLEKS                       R7 R27 K58 ["OnChanged"]
      320 GETTABLEKS                       R28 R0 K5 ["Value"]
      322 GETTABLEKS                       R28 R28 K7 ["Height"]
      324 SETTABLEKS                       R28 R27 K5 ["Value"]
      326 CALL                             R25 2 1
      327 SETTABLEKS                       R25 R24 K65 ["HeightSlider"]
      329 CALL                             R21 3 1
      330 SETTABLEKS                       R21 R20 K61 ["HeightSliderContainer"]
      332 CALL                             R17 3 1
      333 SETTABLEKS                       R17 R16 K7 ["Height"]
      335 CALL                             R13 3 1
      336 SETTABLEKS                       R13 R12 K26 ["Inputs"]
      338 GETUPVAL                         R13 3
      339 GETTABLEKS                       R13 R13 K9 ["createElement"]
      341 GETUPVAL                         R14 4
      342 DUPTABLE                         R15 K67 [{"AutomaticSize", "Layout", "LayoutOrder", "Size", "VerticalAlignment"}]
      343 GETIMPORT                        R16 K69 [Enum.AutomaticSize.X]
      345 SETTABLEKS                       R16 R15 K13 ["AutomaticSize"]
      347 GETIMPORT                        R16 K18 [Enum.FillDirection.Horizontal]
      349 SETTABLEKS                       R16 R15 K19 ["Layout"]
      351 NAMECALL                         R16 R4 K35 ["getNextOrder"]
      353 CALL                             R16 1 1
      354 SETTABLEKS                       R16 R15 K29 ["LayoutOrder"]
      356 GETIMPORT                        R16 K47 [UDim2.fromOffset]
      358 LOADN                            R17 0
      359 GETTABLEKS                       R20 R2 K49 ["RowHeight"]
      361 MULK                             R19 R20 K70 [2]
      362 ADDK                             R18 R19 K31 [10]
      363 CALL                             R16 2 1
      364 SETTABLEKS                       R16 R15 K6 ["Size"]
      366 GETIMPORT                        R16 K71 [Enum.VerticalAlignment.Center]
      368 SETTABLEKS                       R16 R15 K23 ["VerticalAlignment"]
      370 DUPTABLE                         R16 K73 [{"Locking"}]
      371 GETUPVAL                         R17 3
      372 GETTABLEKS                       R17 R17 K9 ["createElement"]
      374 GETUPVAL                         R18 8
      375 DUPTABLE                         R19 K77 [{["LayoutOrder"], ["OnClick"], ["Size"], ["Style"] = "RoundSubtle"}]
      376 NAMECALL                         R20 R4 K35 ["getNextOrder"]
      378 CALL                             R20 1 1
      379 SETTABLEKS                       R20 R19 K29 ["LayoutOrder"]
      381 SETTABLEKS                       R8 R19 K74 ["OnClick"]
      383 GETIMPORT                        R20 K47 [UDim2.fromOffset]
      385 GETTABLEKS                       R21 R2 K37 ["LockButtonWidth"]
      387 GETTABLEKS                       R22 R2 K37 ["LockButtonWidth"]
      389 CALL                             R20 2 1
      390 SETTABLEKS                       R20 R19 K6 ["Size"]
      392 DUPTABLE                         R20 K79 [{"ImageContainer"}]
      393 GETUPVAL                         R21 3
      394 GETTABLEKS                       R21 R21 K9 ["createElement"]
      396 GETUPVAL                         R22 4
      397 DUPTABLE                         R23 K81 [{"HorizontalAlignment", "Layout", "VerticalAlignment"}]
      398 GETIMPORT                        R24 K82 [Enum.HorizontalAlignment.Center]
      400 SETTABLEKS                       R24 R23 K80 ["HorizontalAlignment"]
      402 GETIMPORT                        R24 K34 [Enum.FillDirection.Vertical]
      404 SETTABLEKS                       R24 R23 K19 ["Layout"]
      406 GETIMPORT                        R24 K71 [Enum.VerticalAlignment.Center]
      408 SETTABLEKS                       R24 R23 K23 ["VerticalAlignment"]
      410 DUPTABLE                         R24 K84 [{"Icon"}]
      411 GETUPVAL                         R25 3
      412 GETTABLEKS                       R25 R25 K9 ["createElement"]
      414 GETUPVAL                         R26 9
      415 DUPTABLE                         R27 K86 [{"Image", "Size"}]
      416 GETTABLEKS                       R29 R0 K5 ["Value"]
      418 GETTABLEKS                       R29 R29 K8 ["Locked"]
      420 JUMPIFNOT                        R29 ; [+3]
      421 GETTABLEKS                       R28 R2 K8 ["Locked"]
      423 JUMP                             ; [+2]
      424 GETTABLEKS                       R28 R2 K87 ["Unlocked"]
      426 SETTABLEKS                       R28 R27 K85 ["Image"]
      428 GETIMPORT                        R28 K47 [UDim2.fromOffset]
      430 LOADN                            R29 16
      431 LOADN                            R30 16
      432 CALL                             R28 2 1
      433 SETTABLEKS                       R28 R27 K6 ["Size"]
      435 CALL                             R25 2 1
      436 SETTABLEKS                       R25 R24 K83 ["Icon"]
      438 CALL                             R21 3 1
      439 SETTABLEKS                       R21 R20 K78 ["ImageContainer"]
      441 CALL                             R17 3 1
      442 SETTABLEKS                       R17 R16 K72 ["Locking"]
      444 CALL                             R13 3 1
      445 SETTABLEKS                       R13 R12 K27 ["LockingContainer"]
      447 CALL                             R9 3 1
      448 GETUPVAL                         R10 3
      449 GETTABLEKS                       R10 R10 K9 ["createElement"]
      451 GETUPVAL                         R11 4
      452 NEWTABLE                         R12 2 0
      454 GETUPVAL                         R13 3
      455 GETTABLEKS                       R13 R13 K10 ["Tag"]
      457 LOADK                            R14 K11 ["data-testid=terrain-brush-size"]
      458 SETTABLE                         R14 R12 R13
      459 GETIMPORT                        R13 K36 [UDim2.new]
      461 LOADN                            R14 1
      462 LOADN                            R15 0
      463 LOADN                            R16 0
      464 GETTABLEKS                       R17 R2 K49 ["RowHeight"]
      466 CALL                             R13 4 1
      467 SETTABLEKS                       R13 R12 K6 ["Size"]
      469 DUPTABLE                         R13 K89 [{"Slider"}]
      470 GETUPVAL                         R14 3
      471 GETTABLEKS                       R14 R14 K9 ["createElement"]
      473 GETUPVAL                         R15 7
      474 DUPTABLE                         R16 K59 [{"Height", "OnChanged", "Value"}]
      475 GETTABLEKS                       R17 R2 K49 ["RowHeight"]
      477 SETTABLEKS                       R17 R16 K7 ["Height"]
      479 SETTABLEKS                       R6 R16 K58 ["OnChanged"]
      481 GETTABLEKS                       R17 R0 K5 ["Value"]
      483 GETTABLEKS                       R17 R17 K6 ["Size"]
      485 SETTABLEKS                       R17 R16 K5 ["Value"]
      487 CALL                             R14 2 1
      488 SETTABLEKS                       R14 R13 K88 ["Slider"]
      490 CALL                             R10 3 1
      491 GETUPVAL                         R12 6
      492 GETTABLEKS                       R12 R12 K90 ["Sphere"]
      494 JUMPIFNOTEQ                      R3 R12 ; [+3]
      496 MOVE                             R11 R10
      497 RETURN                           R11 1
      498 MOVE                             R11 R9
      499 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["useCallback"]
       23 GETTABLEKS                       R4 R1 K10 ["ContextServices"]
       25 GETTABLEKS                       R4 R4 K11 ["Stylizer"]
       27 GETTABLEKS                       R5 R1 K12 ["Util"]
       29 GETTABLEKS                       R5 R5 K13 ["LayoutOrderIterator"]
       31 GETTABLEKS                       R6 R1 K14 ["UI"]
       33 GETTABLEKS                       R7 R6 K15 ["Button"]
       35 GETTABLEKS                       R8 R6 K16 ["Image"]
       37 GETTABLEKS                       R9 R6 K17 ["Pane"]
       39 GETTABLEKS                       R10 R6 K18 ["Slider"]
       41 GETTABLEKS                       R11 R6 K19 ["TextLabel"]
       43 GETIMPORT                        R12 K5 [require]
       45 GETTABLEKS                       R13 R0 K20 ["Src"]
       47 GETTABLEKS                       R13 R13 K21 ["Types"]
       49 CALL                             R12 1 1
       50 GETTABLEKS                       R13 R12 K22 ["BrushShape"]
       52 GETIMPORT                        R14 K5 [require]
       54 GETTABLEKS                       R15 R0 K20 ["Src"]
       56 GETTABLEKS                       R15 R15 K23 ["Resources"]
       58 GETTABLEKS                       R15 R15 K24 ["Theme"]
       60 CALL                             R14 1 1
       61 DUPCLOSURE                       R15 K25 [PROTO_0]
       62 CAPTURE                          VAL R2
       63 CAPTURE                          VAL R10
       64 DUPCLOSURE                       R16 K26 [PROTO_5]
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R5
       67 CAPTURE                          VAL R3
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R9
       70 CAPTURE                          VAL R11
       71 CAPTURE                          VAL R13
       72 CAPTURE                          VAL R15
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R8
       75 RETURN                           R16 1
