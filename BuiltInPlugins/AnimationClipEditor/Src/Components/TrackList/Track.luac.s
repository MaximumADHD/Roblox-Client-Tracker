PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnExpandToggled"]
        5 JUMPIFNOT                        R0 ; [+12]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K1 ["OnExpandToggled"]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K0 ["props"]
       14 GETTABLEKS                       R2 R2 K2 ["Expanded"]
       16 NOT                              R1 R2
       17 CALL                             R0 1 0
       18 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["isDoubleClick"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["onExpandToggled"]
        8 CALL                             R0 0 0
        9 GETUPVAL                         R0 1
       10 GETTABLEKS                       R0 R0 K2 ["props"]
       12 GETTABLEKS                       R0 R0 K3 ["OnTrackSelected"]
       14 JUMPIFNOT                        R0 ; [+6]
       15 GETUPVAL                         R0 1
       16 GETTABLEKS                       R0 R0 K2 ["props"]
       18 GETTABLEKS                       R0 R0 K3 ["OnTrackSelected"]
       20 CALL                             R0 0 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["ReadOnly"]
        5 JUMPIF                           R0 ; [+12]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K2 ["OnContextButtonClick"]
       11 JUMPIFNOT                        R0 ; [+6]
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K0 ["props"]
       15 GETTABLEKS                       R0 R0 K2 ["OnContextButtonClick"]
       17 CALL                             R0 0 0
       18 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["OnItemChanged"]
        5 JUMPIFNOT                        R2 ; [+9]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["props"]
        9 GETTABLEKS                       R2 R2 K1 ["OnItemChanged"]
       11 MOVE                             R3 R0
       12 MOVE                             R4 R1
       13 CALL                             R2 2 -1
       14 RETURN                           R2 -1
       15 LOADNIL                          R2
       16 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R2 R0 K1 ["onExpandToggled"]
        8 NEWCLOSURE                       R2 P1
        9 CAPTURE                          VAL R1
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R0 K2 ["onTrackSelected"]
       13 NEWCLOSURE                       R2 P2
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R2 R0 K3 ["onContextButtonClick"]
       17 NEWCLOSURE                       R2 P3
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R2 R0 K4 ["onItemChanged"]
       21 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OnChangeBegan"]
        3 CALL                             R1 0 0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["onItemChanged"]
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["Key"]
       10 MOVE                             R3 R0
       11 CALL                             R1 2 -1
       12 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onItemChanged"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Key"]
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K2 ["Value"]
        9 GETTABLEKS                       R6 R0 K3 ["Delta"]
       11 GETTABLEKS                       R6 R6 K4 ["X"]
       13 GETUPVAL                         R7 2
       14 MUL                              R5 R6 R7
       15 ADD                              R3 R4 R5
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["LayoutOrder"]
        6 GETTABLEKS                       R5 R1 K4 ["Indent"]
        8 ORK                              R4 R5 K3 [0]
        9 GETTABLEKS                       R5 R1 K5 ["Name"]
       11 GETTABLEKS                       R6 R1 K6 ["Items"]
       13 JUMPIF                           R6 ; [+2]
       14 NEWTABLE                         R6 0 0
       16 GETTABLEKS                       R7 R1 K7 ["DragMultiplier"]
       18 JUMPIF                           R7 ; [+3]
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K8 ["NUMBERBOX_DRAG_MULTIPLIER"]
       22 GETTABLEKS                       R8 R1 K9 ["ReadOnly"]
       24 GETTABLEKS                       R9 R2 K10 ["trackTheme"]
       26 GETTABLEKS                       R10 R9 K11 ["arrow"]
       28 GETTABLEKS                       R12 R1 K13 ["Expanded"]
       30 ORK                              R11 R12 K12 [False]
       31 GETTABLEKS                       R13 R1 K14 ["Selected"]
       33 ORK                              R12 R13 K12 [False]
       34 GETTABLEKS                       R14 R0 K0 ["props"]
       36 GETTABLEKS                       R14 R14 K15 ["OnExpandToggled"]
       38 JUMPIFNOTEQKNIL                  R14 ; [+2]
       40 LOADB                            R13 0 +1
       41 LOADB                            R13 1
       42 GETTABLEKS                       R15 R0 K0 ["props"]
       44 GETTABLEKS                       R15 R15 K16 ["OnContextButtonClick"]
       46 JUMPIFNOTEQKNIL                  R15 ; [+2]
       48 LOADB                            R14 0 +1
       49 LOADB                            R14 1
       50 GETTABLEKS                       R16 R0 K0 ["props"]
       52 GETTABLEKS                       R16 R16 K17 ["ErrorMessage"]
       54 JUMPIFNOTEQKNIL                  R16 ; [+2]
       56 LOADB                            R15 0 +1
       57 LOADB                            R15 1
       58 DUPTABLE                         R16 K22 [{"Arrow", "Error", "NameLabel", "ContextButton"}]
       59 JUMPIFNOT                        R13 ; [+72]
       60 GETUPVAL                         R17 1
       61 GETTABLEKS                       R17 R17 K23 ["createElement"]
       63 LOADK                            R18 K24 ["ImageButton"]
       64 NEWTABLE                         R19 16 0
       66 GETIMPORT                        R20 K27 [UDim2.fromOffset]
       68 GETUPVAL                         R21 0
       69 GETTABLEKS                       R21 R21 K28 ["ARROW_SIZE"]
       71 GETUPVAL                         R22 0
       72 GETTABLEKS                       R22 R22 K28 ["ARROW_SIZE"]
       74 CALL                             R20 2 1
       75 SETTABLEKS                       R20 R19 K29 ["Size"]
       77 GETIMPORT                        R20 K32 [Vector2.new]
       79 LOADN                            R21 0
       80 LOADK                            R22 K33 [0.5]
       81 CALL                             R20 2 1
       82 SETTABLEKS                       R20 R19 K34 ["AnchorPoint"]
       84 GETIMPORT                        R20 K35 [UDim2.new]
       86 LOADN                            R21 0
       87 GETUPVAL                         R23 0
       88 GETTABLEKS                       R23 R23 K28 ["ARROW_SIZE"]
       90 DIVK                             R22 R23 K36 [2]
       91 LOADK                            R23 K33 [0.5]
       92 LOADN                            R24 0
       93 CALL                             R20 4 1
       94 SETTABLEKS                       R20 R19 K37 ["Position"]
       96 LOADN                            R20 1
       97 SETTABLEKS                       R20 R19 K38 ["BackgroundTransparency"]
       99 LOADN                            R20 2
      100 SETTABLEKS                       R20 R19 K39 ["ZIndex"]
      102 JUMPIFNOT                        R11 ; [+3]
      103 GETTABLEKS                       R20 R10 K40 ["expanded"]
      105 JUMPIF                           R20 ; [+2]
      106 GETTABLEKS                       R20 R10 K41 ["collapsed"]
      108 SETTABLEKS                       R20 R19 K42 ["Image"]
      110 JUMPIFNOT                        R12 ; [+3]
      111 GETTABLEKS                       R20 R9 K43 ["selectedTextColor"]
      113 JUMPIF                           R20 ; [+2]
      114 GETTABLEKS                       R20 R9 K44 ["textColor"]
      116 SETTABLEKS                       R20 R19 K45 ["ImageColor3"]
      118 GETIMPORT                        R20 K49 [Enum.ScaleType.Fit]
      120 SETTABLEKS                       R20 R19 K47 ["ScaleType"]
      122 GETUPVAL                         R20 1
      123 GETTABLEKS                       R20 R20 K50 ["Event"]
      125 GETTABLEKS                       R20 R20 K51 ["Activated"]
      127 GETTABLEKS                       R21 R0 K52 ["onExpandToggled"]
      129 SETTABLE                         R21 R19 R20
      130 CALL                             R17 2 1
      131 JUMPIF                           R17 ; [+1]
      132 LOADNIL                          R17
      133 SETTABLEKS                       R17 R16 K18 ["Arrow"]
      135 GETUPVAL                         R18 2
      136 CALL                             R18 0 1
      137 JUMPIFNOT                        R18 ; [+57]
      138 JUMPIFNOT                        R15 ; [+56]
      139 GETUPVAL                         R17 1
      140 GETTABLEKS                       R17 R17 K23 ["createElement"]
      142 LOADK                            R18 K53 ["ImageLabel"]
      143 DUPTABLE                         R19 K55 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1, ["Image"]}]
      144 GETIMPORT                        R20 K27 [UDim2.fromOffset]
      146 GETUPVAL                         R21 0
      147 GETTABLEKS                       R21 R21 K28 ["ARROW_SIZE"]
      149 GETUPVAL                         R22 0
      150 GETTABLEKS                       R22 R22 K28 ["ARROW_SIZE"]
      152 CALL                             R20 2 1
      153 SETTABLEKS                       R20 R19 K29 ["Size"]
      155 GETIMPORT                        R20 K32 [Vector2.new]
      157 LOADN                            R21 0
      158 LOADK                            R22 K33 [0.5]
      159 CALL                             R20 2 1
      160 SETTABLEKS                       R20 R19 K34 ["AnchorPoint"]
      162 GETIMPORT                        R20 K35 [UDim2.new]
      164 LOADN                            R21 0
      165 GETUPVAL                         R23 0
      166 GETTABLEKS                       R23 R23 K28 ["ARROW_SIZE"]
      168 MULK                             R22 R23 K36 [2]
      169 LOADK                            R23 K33 [0.5]
      170 LOADN                            R24 0
      171 CALL                             R20 4 1
      172 SETTABLEKS                       R20 R19 K37 ["Position"]
      174 GETTABLEKS                       R20 R9 K56 ["errorImage"]
      176 SETTABLEKS                       R20 R19 K42 ["Image"]
      178 DUPTABLE                         R20 K58 [{"Tooltip"}]
      179 GETUPVAL                         R21 1
      180 GETTABLEKS                       R21 R21 K23 ["createElement"]
      182 GETUPVAL                         R22 3
      183 DUPTABLE                         R23 K61 [{["Text"], ["ShowDelay"] = 0}]
      184 GETTABLEKS                       R24 R0 K0 ["props"]
      186 GETTABLEKS                       R24 R24 K17 ["ErrorMessage"]
      188 SETTABLEKS                       R24 R23 K59 ["Text"]
      190 CALL                             R21 2 1
      191 SETTABLEKS                       R21 R20 K57 ["Tooltip"]
      193 CALL                             R17 3 1
      194 JUMP                             ; [+1]
      195 LOADNIL                          R17
      196 SETTABLEKS                       R17 R16 K19 ["Error"]
      198 GETUPVAL                         R17 1
      199 GETTABLEKS                       R17 R17 K23 ["createElement"]
      201 LOADK                            R18 K62 ["TextButton"]
      202 NEWTABLE                         R19 16 0
      204 GETIMPORT                        R20 K64 [UDim2.fromScale]
      206 LOADN                            R21 1
      207 LOADN                            R22 1
      208 CALL                             R20 2 1
      209 SETTABLEKS                       R20 R19 K29 ["Size"]
      211 GETUPVAL                         R21 2
      212 CALL                             R21 0 1
      213 JUMPIFNOT                        R21 ; [+13]
      214 GETIMPORT                        R20 K27 [UDim2.fromOffset]
      216 GETUPVAL                         R22 0
      217 GETTABLEKS                       R22 R22 K28 ["ARROW_SIZE"]
      219 JUMPIFNOT                        R15 ; [+2]
      220 LOADK                            R23 K65 [3.5]
      221 JUMP                             ; [+1]
      222 LOADN                            R23 2
      223 MUL                              R21 R22 R23
      224 LOADN                            R22 0
      225 CALL                             R20 2 1
      226 JUMP                             ; [+8]
      227 GETIMPORT                        R20 K27 [UDim2.fromOffset]
      229 GETUPVAL                         R22 0
      230 GETTABLEKS                       R22 R22 K28 ["ARROW_SIZE"]
      232 MULK                             R21 R22 K36 [2]
      233 LOADN                            R22 0
      234 CALL                             R20 2 1
      235 SETTABLEKS                       R20 R19 K37 ["Position"]
      237 LOADN                            R20 1
      238 SETTABLEKS                       R20 R19 K38 ["BackgroundTransparency"]
      240 LOADB                            R20 0
      241 SETTABLEKS                       R20 R19 K66 ["AutoButtonColor"]
      243 SETTABLEKS                       R5 R19 K59 ["Text"]
      245 GETTABLEKS                       R20 R2 K67 ["font"]
      247 SETTABLEKS                       R20 R19 K68 ["Font"]
      249 GETTABLEKS                       R20 R9 K69 ["textSize"]
      251 SETTABLEKS                       R20 R19 K70 ["TextSize"]
      253 JUMPIFNOT                        R12 ; [+3]
      254 GETTABLEKS                       R20 R9 K43 ["selectedTextColor"]
      256 JUMPIF                           R20 ; [+2]
      257 GETTABLEKS                       R20 R9 K44 ["textColor"]
      259 SETTABLEKS                       R20 R19 K71 ["TextColor3"]
      261 GETIMPORT                        R20 K74 [Enum.TextXAlignment.Left]
      263 SETTABLEKS                       R20 R19 K72 ["TextXAlignment"]
      265 GETUPVAL                         R20 1
      266 GETTABLEKS                       R20 R20 K50 ["Event"]
      268 GETTABLEKS                       R20 R20 K51 ["Activated"]
      270 GETTABLEKS                       R21 R0 K75 ["onTrackSelected"]
      272 SETTABLE                         R21 R19 R20
      273 CALL                             R17 2 1
      274 SETTABLEKS                       R17 R16 K20 ["NameLabel"]
      276 JUMPIFNOT                        R14 ; [+32]
      277 GETUPVAL                         R17 1
      278 GETTABLEKS                       R17 R17 K23 ["createElement"]
      280 GETUPVAL                         R18 4
      281 DUPTABLE                         R19 K78 [{["AnchorPoint"], ["Position"], ["ZIndex"] = 2, ["TrackSelected"], ["OnActivated"]}]
      282 GETIMPORT                        R20 K32 [Vector2.new]
      284 LOADN                            R21 1
      285 LOADK                            R22 K33 [0.5]
      286 CALL                             R20 2 1
      287 SETTABLEKS                       R20 R19 K34 ["AnchorPoint"]
      289 GETIMPORT                        R20 K35 [UDim2.new]
      291 LOADN                            R21 1
      292 GETUPVAL                         R23 0
      293 GETTABLEKS                       R23 R23 K79 ["TRACKLIST_RIGHT_PADDING"]
      295 MINUS                            R22 R23
      296 LOADK                            R23 K33 [0.5]
      297 LOADN                            R24 0
      298 CALL                             R20 4 1
      299 SETTABLEKS                       R20 R19 K37 ["Position"]
      301 SETTABLEKS                       R12 R19 K76 ["TrackSelected"]
      303 GETTABLEKS                       R20 R0 K80 ["onContextButtonClick"]
      305 SETTABLEKS                       R20 R19 K77 ["OnActivated"]
      307 CALL                             R17 2 1
      308 JUMPIF                           R17 ; [+1]
      309 LOADNIL                          R17
      310 SETTABLEKS                       R17 R16 K21 ["ContextButton"]
      312 GETIMPORT                        R17 K82 [ipairs]
      314 MOVE                             R18 R6
      315 CALL                             R17 1 3
      316 FORGPREP_INEXT                   R17
      317 GETUPVAL                         R24 0
      318 GETTABLEKS                       R24 R24 K83 ["TRACK_THEME_MAPPING"]
      320 GETTABLEKS                       R25 R21 K84 ["Type"]
      322 GETTABLE                         R23 R24 R25
      323 JUMPIFNOT                        R23 ; [+10]
      324 GETUPVAL                         R24 0
      325 GETTABLEKS                       R24 R24 K83 ["TRACK_THEME_MAPPING"]
      327 GETTABLEKS                       R25 R21 K84 ["Type"]
      329 GETTABLE                         R23 R24 R25
      330 GETTABLEKS                       R24 R21 K5 ["Name"]
      332 GETTABLE                         R22 R23 R24
      333 JUMPIF                           R22 ; [+1]
      334 LOADK                            R22 K85 ["Default"]
      335 GETTABLEKS                       R24 R2 K86 ["curveTheme"]
      337 GETTABLE                         R23 R24 R22
      338 GETTABLEKS                       R25 R21 K84 ["Type"]
      340 GETUPVAL                         R26 0
      341 GETTABLEKS                       R26 R26 K87 ["TRACK_TYPES"]
      343 GETTABLEKS                       R26 R26 K88 ["Facs"]
      345 JUMPIFNOTEQ                      R25 R26 ; [+5]
      347 GETUPVAL                         R24 0
      348 GETTABLEKS                       R24 R24 K89 ["NUMBER_FACS_PRECISION"]
      350 JUMP                             ; [+3]
      351 GETUPVAL                         R24 0
      352 GETTABLEKS                       R24 R24 K90 ["NUMBER_PRECISION"]
      354 GETTABLEKS                       R26 R21 K91 ["Key"]
      356 LOADK                            R27 K92 ["_Entry"]
      357 CONCAT                           R25 R26 R27
      358 GETUPVAL                         R26 1
      359 GETTABLEKS                       R26 R26 K23 ["createElement"]
      361 GETUPVAL                         R27 5
      362 DUPTABLE                         R28 K99 [{"Size", "Position", "AnchorPoint", "Number", "Name", "Color", "Precision", "ReadOnly", "SetNumber", "OnDragMoved", "OnDragBegan"}]
      363 GETIMPORT                        R29 K35 [UDim2.new]
      365 LOADN                            R30 0
      366 GETUPVAL                         R31 0
      367 GETTABLEKS                       R31 R31 K100 ["NUMBERBOX_WIDTH"]
      369 LOADN                            R32 1
      370 GETUPVAL                         R34 0
      371 GETTABLEKS                       R34 R34 K101 ["NUMBERBOX_PADDING"]
      373 MINUS                            R33 R34
      374 CALL                             R29 4 1
      375 SETTABLEKS                       R29 R28 K29 ["Size"]
      377 GETIMPORT                        R29 K35 [UDim2.new]
      379 LOADN                            R30 1
      380 LENGTH                           R36 R6
      381 SUB                              R35 R20 R36
      382 SUBK                             R34 R35 K54 [1]
      383 GETUPVAL                         R36 0
      384 GETTABLEKS                       R36 R36 K100 ["NUMBERBOX_WIDTH"]
      386 GETUPVAL                         R37 0
      387 GETTABLEKS                       R37 R37 K101 ["NUMBERBOX_PADDING"]
      389 ADD                              R35 R36 R37
      390 MUL                              R33 R34 R35
      391 GETUPVAL                         R34 0
      392 GETTABLEKS                       R34 R34 K102 ["TRACKLIST_BUTTON_SIZE"]
      394 SUB                              R32 R33 R34
      395 GETUPVAL                         R33 0
      396 GETTABLEKS                       R33 R33 K79 ["TRACKLIST_RIGHT_PADDING"]
      398 SUB                              R31 R32 R33
      399 LOADK                            R32 K33 [0.5]
      400 LOADN                            R33 0
      401 CALL                             R29 4 1
      402 SETTABLEKS                       R29 R28 K37 ["Position"]
      404 GETIMPORT                        R29 K32 [Vector2.new]
      406 LOADN                            R30 0
      407 LOADK                            R31 K33 [0.5]
      408 CALL                             R29 2 1
      409 SETTABLEKS                       R29 R28 K34 ["AnchorPoint"]
      411 GETTABLEKS                       R29 R21 K103 ["Value"]
      413 SETTABLEKS                       R29 R28 K93 ["Number"]
      415 GETTABLEKS                       R29 R21 K5 ["Name"]
      417 SETTABLEKS                       R29 R28 K5 ["Name"]
      419 SETTABLEKS                       R23 R28 K94 ["Color"]
      421 SETTABLEKS                       R24 R28 K95 ["Precision"]
      423 SETTABLEKS                       R8 R28 K9 ["ReadOnly"]
      425 NEWCLOSURE                       R29 P0
      426 CAPTURE                          VAL R1
      427 CAPTURE                          VAL R0
      428 CAPTURE                          VAL R21
      429 SETTABLEKS                       R29 R28 K96 ["SetNumber"]
      431 NEWCLOSURE                       R29 P1
      432 CAPTURE                          VAL R0
      433 CAPTURE                          VAL R21
      434 CAPTURE                          VAL R7
      435 SETTABLEKS                       R29 R28 K97 ["OnDragMoved"]
      437 GETTABLEKS                       R29 R1 K104 ["OnChangeBegan"]
      439 SETTABLEKS                       R29 R28 K98 ["OnDragBegan"]
      441 CALL                             R26 2 1
      442 SETTABLE                         R26 R16 R25
      443 FORGLOOP                         R17 2 [inext] ; [-127]
      445 GETUPVAL                         R17 1
      446 GETTABLEKS                       R17 R17 K23 ["createElement"]
      448 GETUPVAL                         R18 6
      449 DUPTABLE                         R19 K106 [{"Selected", "Height", "Indent", "LayoutOrder"}]
      450 SETTABLEKS                       R12 R19 K14 ["Selected"]
      452 GETUPVAL                         R20 0
      453 GETTABLEKS                       R20 R20 K107 ["TRACK_HEIGHT"]
      455 SETTABLEKS                       R20 R19 K105 ["Height"]
      457 SETTABLEKS                       R4 R19 K4 ["Indent"]
      459 SETTABLEKS                       R3 R19 K2 ["LayoutOrder"]
      461 MOVE                             R20 R16
      462 CALL                             R17 3 -1
      463 RETURN                           R17 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["DoubleClickDetector"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Packages"]
       27 GETTABLEKS                       R4 R4 K11 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K12 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K13 ["withContext"]
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R0 K8 ["Src"]
       38 GETTABLEKS                       R7 R7 K14 ["Components"]
       40 GETTABLEKS                       R7 R7 K15 ["TrackList"]
       42 GETTABLEKS                       R7 R7 K16 ["TrackListEntry"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R0 K8 ["Src"]
       49 GETTABLEKS                       R8 R8 K14 ["Components"]
       51 GETTABLEKS                       R8 R8 K15 ["TrackList"]
       53 GETTABLEKS                       R8 R8 K17 ["NumberBox"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K8 ["Src"]
       60 GETTABLEKS                       R9 R9 K14 ["Components"]
       62 GETTABLEKS                       R9 R9 K18 ["ContextButton"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETTABLEKS                       R10 R0 K8 ["Src"]
       69 GETTABLEKS                       R10 R10 K14 ["Components"]
       71 GETTABLEKS                       R10 R10 K19 ["Tooltip"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K5 [require]
       76 GETTABLEKS                       R11 R0 K8 ["Src"]
       78 GETTABLEKS                       R11 R11 K20 ["Flags"]
       80 GETTABLEKS                       R11 R11 K21 ["getFFlagControlRig"]
       82 CALL                             R10 1 1
       83 GETIMPORT                        R11 K5 [require]
       85 GETTABLEKS                       R12 R0 K8 ["Src"]
       87 GETTABLEKS                       R12 R12 K9 ["Util"]
       89 GETTABLEKS                       R12 R12 K22 ["Constants"]
       91 CALL                             R11 1 1
       92 GETTABLEKS                       R12 R1 K23 ["PureComponent"]
       94 LOADK                            R14 K24 ["Track"]
       95 NAMECALL                         R12 R12 K25 ["extend"]
       97 CALL                             R12 2 1
       98 DUPCLOSURE                       R13 K26 [PROTO_4]
       99 CAPTURE                          VAL R2
      100 SETTABLEKS                       R13 R12 K27 ["init"]
      102 DUPCLOSURE                       R13 K28 [PROTO_7]
      103 CAPTURE                          VAL R11
      104 CAPTURE                          VAL R1
      105 CAPTURE                          VAL R10
      106 CAPTURE                          VAL R9
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R7
      109 CAPTURE                          VAL R6
      110 SETTABLEKS                       R13 R12 K29 ["render"]
      112 MOVE                             R13 R5
      113 DUPTABLE                         R14 K31 [{"Stylizer"}]
      114 GETTABLEKS                       R15 R4 K30 ["Stylizer"]
      116 SETTABLEKS                       R15 R14 K30 ["Stylizer"]
      118 CALL                             R13 1 1
      119 MOVE                             R14 R12
      120 CALL                             R13 1 1
      121 MOVE                             R12 R13
      122 RETURN                           R12 1
