PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["OnClose"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["Modal"]
        5 GETTABLEKS                       R1 R1 K2 ["onSearchOptionsMouse"]
        7 LOADB                            R2 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["Modal"]
        5 GETTABLEKS                       R1 R1 K2 ["onSearchOptionsMouse"]
        7 LOADB                            R2 0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["OnReset"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["search"]
        6 GETTABLEKS                       R2 R0 K2 ["GetSearchOptions"]
        8 CALL                             R2 0 -1
        9 CALL                             R1 -1 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R2 R1 K1 ["Network"]
        5 GETTABLEKS                       R2 R2 K2 ["networkInterface"]
        7 GETTABLEKS                       R3 R1 K3 ["Settings"]
        9 LOADK                            R5 K4 ["Plugin"]
       10 NAMECALL                         R3 R3 K5 ["get"]
       12 CALL                             R3 2 1
       13 GETTABLEKS                       R4 R1 K6 ["searchWithOptions"]
       15 MOVE                             R5 R2
       16 MOVE                             R6 R3
       17 MOVE                             R7 R0
       18 CALL                             R4 3 0
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K7 ["cancel"]
       22 CALL                             R4 0 0
       23 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"contentSize"}]
        2 SETTABLEKS                       R0 R3 K0 ["contentSize"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 SETTABLEKS                       R2 R0 K0 ["state"]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["createRef"]
        7 CALL                             R2 0 1
        8 SETTABLEKS                       R2 R0 K2 ["layoutRef"]
       10 NEWCLOSURE                       R2 P0
       11 CAPTURE                          VAL R0
       12 SETTABLEKS                       R2 R0 K3 ["cancel"]
       14 NEWCLOSURE                       R2 P1
       15 CAPTURE                          VAL R0
       16 SETTABLEKS                       R2 R0 K4 ["mouseEnter"]
       18 NEWCLOSURE                       R2 P2
       19 CAPTURE                          VAL R0
       20 SETTABLEKS                       R2 R0 K5 ["mouseLeave"]
       22 NEWCLOSURE                       R2 P3
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R2 R0 K6 ["onReset"]
       26 NEWCLOSURE                       R2 P4
       27 CAPTURE                          VAL R0
       28 SETTABLEKS                       R2 R0 K7 ["onSubmit"]
       30 NEWCLOSURE                       R2 P5
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R2 R0 K8 ["search"]
       34 NEWCLOSURE                       R2 P6
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R2 R0 K9 ["updateContentsSize"]
       38 RETURN                           R0 0

PROTO_8:
        0 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["AbsoluteSize"]
        6 GETTABLEKS                       R4 R1 K3 ["Localization"]
        8 GETTABLEKS                       R5 R1 K4 ["Stylizer"]
       10 GETTABLEKS                       R6 R2 K5 ["contentSize"]
       12 GETTABLEKS                       R7 R5 K6 ["searchOptions"]
       14 LOADK                            R10 K7 ["General"]
       15 LOADK                            R11 K8 ["SearchOptionsDone"]
       16 NAMECALL                         R8 R4 K9 ["getText"]
       18 CALL                             R8 3 1
       19 GETUPVAL                         R9 0
       20 MOVE                             R10 R8
       21 LOADNIL                          R11
       22 LOADNIL                          R12
       23 GETIMPORT                        R13 K12 [Vector2.new]
       25 LOADN                            R14 0
       26 LOADN                            R15 0
       27 CALL                             R13 2 -1
       28 CALL                             R9 -1 1
       29 LOADB                            R10 1
       30 GETIMPORT                        R11 K15 [UDim2.fromScale]
       32 LOADN                            R12 1
       33 LOADN                            R13 1
       34 CALL                             R11 2 1
       35 JUMPIFNOT                        R6 ; [+19]
       36 GETTABLEKS                       R13 R3 K16 ["Y"]
       38 GETUPVAL                         R15 1
       39 ADDK                             R14 R15 K17 [40]
       40 SUB                              R12 R13 R14
       41 GETTABLEKS                       R14 R6 K16 ["Y"]
       43 ADDK                             R13 R14 K18 [42]
       44 JUMPIFNOTLT                      R13 R12 ; [+10]
       46 GETIMPORT                        R14 K19 [UDim2.new]
       48 LOADN                            R15 1
       49 LOADN                            R16 0
       50 LOADN                            R17 0
       51 MOVE                             R18 R13
       52 CALL                             R14 4 1
       53 MOVE                             R11 R14
       54 LOADB                            R10 0
       55 GETUPVAL                         R12 2
       56 GETTABLEKS                       R12 R12 K11 ["new"]
       58 CALL                             R12 0 1
       59 GETUPVAL                         R13 3
       60 GETTABLEKS                       R13 R13 K20 ["createElement"]
       62 GETUPVAL                         R14 4
       63 DUPTABLE                         R15 K23 [{["Priority"] = 2}]
       64 DUPTABLE                         R16 K25 [{"ClickEventDetectFrame"}]
       65 GETUPVAL                         R17 3
       66 GETTABLEKS                       R17 R17 K20 ["createElement"]
       68 LOADK                            R18 K26 ["ImageButton"]
       69 NEWTABLE                         R19 8 0
       71 LOADB                            R20 0
       72 SETTABLEKS                       R20 R19 K27 ["AutoButtonColor"]
       74 LOADK                            R20 K28 [0.25]
       75 SETTABLEKS                       R20 R19 K29 ["BackgroundTransparency"]
       77 GETUPVAL                         R20 5
       78 SETTABLEKS                       R20 R19 K30 ["BackgroundColor3"]
       80 GETIMPORT                        R20 K15 [UDim2.fromScale]
       82 LOADN                            R21 1
       83 LOADN                            R22 1
       84 CALL                             R20 2 1
       85 SETTABLEKS                       R20 R19 K31 ["Size"]
       87 LOADN                            R20 10
       88 SETTABLEKS                       R20 R19 K32 ["ZIndex"]
       90 GETUPVAL                         R20 3
       91 GETTABLEKS                       R20 R20 K33 ["Event"]
       93 GETTABLEKS                       R20 R20 K34 ["Activated"]
       95 GETTABLEKS                       R21 R0 K35 ["cancel"]
       97 SETTABLE                         R21 R19 R20
       98 DUPTABLE                         R20 K37 [{"MainPositioning"}]
       99 GETUPVAL                         R21 3
      100 GETTABLEKS                       R21 R21 K20 ["createElement"]
      102 GETUPVAL                         R22 6
      103 GETUPVAL                         R23 7
      104 GETTABLEKS                       R23 R23 K38 ["join"]
      106 DUPTABLE                         R24 K41 [{"AnchorPoint", "Position", "Size"}]
      107 GETIMPORT                        R25 K12 [Vector2.new]
      109 LOADN                            R26 1
      110 LOADN                            R27 0
      111 CALL                             R25 2 1
      112 SETTABLEKS                       R25 R24 K39 ["AnchorPoint"]
      114 GETIMPORT                        R25 K19 [UDim2.new]
      116 LOADN                            R26 1
      117 LOADN                            R27 -4
      118 LOADN                            R28 0
      119 GETUPVAL                         R30 1
      120 ADDK                             R29 R30 K42 [4]
      121 CALL                             R25 4 1
      122 SETTABLEKS                       R25 R24 K40 ["Position"]
      124 GETIMPORT                        R25 K19 [UDim2.new]
      126 LOADN                            R26 0
      127 GETUPVAL                         R27 8
      128 GETTABLEKS                       R27 R27 K43 ["TOOLBOX_MIN_WIDTH"]
      130 LOADN                            R28 1
      131 GETUPVAL                         R32 1
      132 ADDK                             R31 R32 K44 [8]
      133 ADDK                             R30 R31 K18 [42]
      134 MINUS                            R29 R30
      135 CALL                             R25 4 1
      136 SETTABLEKS                       R25 R24 K31 ["Size"]
      138 GETTABLEKS                       R25 R1 K45 ["WrapperProps"]
      140 CALL                             R23 2 1
      141 DUPTABLE                         R24 K47 [{"Contents"}]
      142 GETUPVAL                         R25 3
      143 GETTABLEKS                       R25 R25 K20 ["createElement"]
      145 GETUPVAL                         R26 6
      146 NEWTABLE                         R27 8 0
      148 GETTABLEKS                       R28 R7 K48 ["background"]
      150 SETTABLEKS                       R28 R27 K49 ["BackgroundColor"]
      152 DUPCLOSURE                       R28 K50 [PROTO_8]
      153 SETTABLEKS                       R28 R27 K51 ["OnClick"]
      155 SETTABLEKS                       R11 R27 K31 ["Size"]
      157 LOADK                            R28 K52 ["BorderBox"]
      158 SETTABLEKS                       R28 R27 K53 ["Style"]
      160 GETUPVAL                         R28 3
      161 GETTABLEKS                       R28 R28 K33 ["Event"]
      163 GETTABLEKS                       R28 R28 K54 ["MouseEnter"]
      165 GETTABLEKS                       R29 R0 K55 ["mouseEnter"]
      167 SETTABLE                         R29 R27 R28
      168 GETUPVAL                         R28 3
      169 GETTABLEKS                       R28 R28 K33 ["Event"]
      171 GETTABLEKS                       R28 R28 K56 ["MouseLeave"]
      173 GETTABLEKS                       R29 R0 K57 ["mouseLeave"]
      175 SETTABLE                         R29 R27 R28
      176 DUPTABLE                         R28 K60 [{"Container", "BottomButtonsContainer"}]
      177 GETUPVAL                         R29 3
      178 GETTABLEKS                       R29 R29 K20 ["createElement"]
      180 GETUPVAL                         R30 9
      181 DUPTABLE                         R31 K66 [{["AutoSizeCanvas"] = True, ["AutoSizeLayoutOptions"], ["Layout"], ["OnCanvasResize"], ["Position"], ["Size"]}]
      182 DUPTABLE                         R32 K68 [{"SortOrder"}]
      183 GETIMPORT                        R33 K71 [Enum.SortOrder.LayoutOrder]
      185 SETTABLEKS                       R33 R32 K67 ["SortOrder"]
      187 SETTABLEKS                       R32 R31 K63 ["AutoSizeLayoutOptions"]
      189 GETIMPORT                        R32 K74 [Enum.FillDirection.Vertical]
      191 SETTABLEKS                       R32 R31 K64 ["Layout"]
      193 GETTABLEKS                       R32 R0 K75 ["updateContentsSize"]
      195 SETTABLEKS                       R32 R31 K65 ["OnCanvasResize"]
      197 GETIMPORT                        R32 K19 [UDim2.new]
      199 LOADN                            R33 0
      200 LOADN                            R34 0
      201 LOADN                            R35 0
      202 LOADN                            R36 0
      203 CALL                             R32 4 1
      204 SETTABLEKS                       R32 R31 K40 ["Position"]
      206 GETIMPORT                        R32 K19 [UDim2.new]
      208 LOADN                            R33 1
      209 LOADN                            R34 0
      210 LOADN                            R35 1
      211 LOADN                            R36 -42
      212 CALL                             R32 4 1
      213 SETTABLEKS                       R32 R31 K31 ["Size"]
      215 DUPTABLE                         R32 K79 [{"Padding", "Content", "ExtraPadding"}]
      216 GETUPVAL                         R33 3
      217 GETTABLEKS                       R33 R33 K20 ["createElement"]
      219 LOADK                            R34 K80 ["UIPadding"]
      220 DUPTABLE                         R35 K85 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      221 GETIMPORT                        R36 K87 [UDim.new]
      223 LOADN                            R37 0
      224 LOADN                            R38 10
      225 CALL                             R36 2 1
      226 SETTABLEKS                       R36 R35 K81 ["PaddingLeft"]
      228 GETIMPORT                        R36 K87 [UDim.new]
      230 LOADN                            R37 0
      231 LOADN                            R38 10
      232 CALL                             R36 2 1
      233 SETTABLEKS                       R36 R35 K82 ["PaddingRight"]
      235 GETIMPORT                        R36 K87 [UDim.new]
      237 LOADN                            R37 0
      238 LOADN                            R38 10
      239 CALL                             R36 2 1
      240 SETTABLEKS                       R36 R35 K83 ["PaddingTop"]
      242 GETIMPORT                        R36 K87 [UDim.new]
      244 LOADN                            R37 0
      245 LOADN                            R38 20
      246 CALL                             R36 2 1
      247 SETTABLEKS                       R36 R35 K84 ["PaddingBottom"]
      249 CALL                             R33 2 1
      250 SETTABLEKS                       R33 R32 K76 ["Padding"]
      252 GETUPVAL                         R33 3
      253 GETTABLEKS                       R33 R33 K20 ["createElement"]
      255 GETUPVAL                         R34 6
      256 DUPTABLE                         R35 K92 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["Spacing"] = 0, ["Size"]}]
      257 GETIMPORT                        R36 K94 [Enum.AutomaticSize.XY]
      259 SETTABLEKS                       R36 R35 K88 ["AutomaticSize"]
      261 GETIMPORT                        R36 K96 [Enum.HorizontalAlignment.Left]
      263 SETTABLEKS                       R36 R35 K89 ["HorizontalAlignment"]
      265 GETIMPORT                        R36 K74 [Enum.FillDirection.Vertical]
      267 SETTABLEKS                       R36 R35 K64 ["Layout"]
      269 GETIMPORT                        R36 K15 [UDim2.fromScale]
      271 LOADN                            R37 1
      272 LOADN                            R38 0
      273 CALL                             R36 2 1
      274 SETTABLEKS                       R36 R35 K31 ["Size"]
      276 GETTABLEKS                       R37 R0 K0 ["props"]
      278 GETUPVAL                         R38 3
      279 GETTABLEKS                       R38 R38 K97 ["Children"]
      281 GETTABLE                         R36 R37 R38
      282 CALL                             R33 3 1
      283 SETTABLEKS                       R33 R32 K77 ["Content"]
      285 GETUPVAL                         R33 3
      286 GETTABLEKS                       R33 R33 K20 ["createElement"]
      288 LOADK                            R34 K98 ["Frame"]
      289 DUPTABLE                         R35 K100 [{["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"]}]
      290 GETIMPORT                        R36 K19 [UDim2.new]
      292 LOADN                            R37 1
      293 LOADN                            R38 0
      294 LOADN                            R39 0
      295 LOADN                            R40 10
      296 CALL                             R36 4 1
      297 SETTABLEKS                       R36 R35 K31 ["Size"]
      299 NAMECALL                         R36 R12 K101 ["getNextOrder"]
      301 CALL                             R36 1 1
      302 SETTABLEKS                       R36 R35 K70 ["LayoutOrder"]
      304 CALL                             R33 2 1
      305 SETTABLEKS                       R33 R32 K78 ["ExtraPadding"]
      307 CALL                             R29 3 1
      308 SETTABLEKS                       R29 R28 K58 ["Container"]
      310 GETUPVAL                         R29 3
      311 GETTABLEKS                       R29 R29 K20 ["createElement"]
      313 GETUPVAL                         R30 6
      314 DUPTABLE                         R31 K104 [{["Padding"], ["Position"], ["Spacing"] = 20, ["Size"], ["ZIndex"] = 3}]
      315 DUPTABLE                         R32 K107 [{["Left"] = 10, ["Right"] = 10}]
      316 SETTABLEKS                       R32 R31 K76 ["Padding"]
      318 GETIMPORT                        R32 K19 [UDim2.new]
      320 LOADN                            R33 0
      321 LOADN                            R34 0
      322 LOADN                            R35 1
      323 LOADN                            R36 -42
      324 CALL                             R32 4 1
      325 SETTABLEKS                       R32 R31 K40 ["Position"]
      327 GETIMPORT                        R32 K19 [UDim2.new]
      329 LOADN                            R33 1
      330 LOADN                            R34 0
      331 LOADN                            R35 0
      332 LOADN                            R36 42
      333 CALL                             R32 4 1
      334 SETTABLEKS                       R32 R31 K31 ["Size"]
      336 DUPTABLE                         R32 K110 [{"GradientOverlay", "Footer"}]
      337 MOVE                             R33 R10
      338 JUMPIFNOT                        R33 ; [+78]
      339 GETUPVAL                         R33 3
      340 GETTABLEKS                       R33 R33 K20 ["createElement"]
      342 LOADK                            R34 K98 ["Frame"]
      343 DUPTABLE                         R35 K112 [{"LayoutOrder", "Size", "Position", "BackgroundColor3", "BorderColor3"}]
      344 NAMECALL                         R36 R12 K101 ["getNextOrder"]
      346 CALL                             R36 1 1
      347 SETTABLEKS                       R36 R35 K70 ["LayoutOrder"]
      349 GETIMPORT                        R36 K19 [UDim2.new]
      351 LOADN                            R37 1
      352 LOADN                            R38 -8
      353 LOADN                            R39 0
      354 LOADN                            R40 20
      355 CALL                             R36 4 1
      356 SETTABLEKS                       R36 R35 K31 ["Size"]
      358 GETIMPORT                        R36 K114 [UDim2.fromOffset]
      360 LOADN                            R37 0
      361 LOADN                            R38 -20
      362 CALL                             R36 2 1
      363 SETTABLEKS                       R36 R35 K40 ["Position"]
      365 GETIMPORT                        R36 K116 [Color3.new]
      367 LOADN                            R37 1
      368 LOADN                            R38 1
      369 LOADN                            R39 1
      370 CALL                             R36 3 1
      371 SETTABLEKS                       R36 R35 K30 ["BackgroundColor3"]
      373 GETIMPORT                        R36 K116 [Color3.new]
      375 LOADN                            R37 1
      376 LOADN                            R38 1
      377 LOADN                            R39 1
      378 CALL                             R36 3 1
      379 SETTABLEKS                       R36 R35 K111 ["BorderColor3"]
      381 DUPTABLE                         R36 K118 [{"Gradient"}]
      382 GETUPVAL                         R37 3
      383 GETTABLEKS                       R37 R37 K20 ["createElement"]
      385 LOADK                            R38 K119 ["UIGradient"]
      386 DUPTABLE                         R39 K124 [{["Color"], ["Rotation"] = 90, ["Transparency"]}]
      387 GETIMPORT                        R40 K126 [ColorSequence.new]
      389 GETTABLEKS                       R41 R7 K48 ["background"]
      391 CALL                             R40 1 1
      392 SETTABLEKS                       R40 R39 K120 ["Color"]
      394 GETIMPORT                        R40 K128 [NumberSequence.new]
      396 NEWTABLE                         R41 0 2
      398 GETIMPORT                        R42 K130 [NumberSequenceKeypoint.new]
      400 LOADN                            R43 0
      401 LOADN                            R44 1
      402 CALL                             R42 2 1
      403 GETIMPORT                        R43 K130 [NumberSequenceKeypoint.new]
      405 LOADN                            R44 1
      406 LOADK                            R45 K28 [0.25]
      407 CALL                             R43 2 -1
      408 SETLIST                          R41 R42 -1 [1]
      410 CALL                             R40 1 1
      411 SETTABLEKS                       R40 R39 K123 ["Transparency"]
      413 CALL                             R37 2 1
      414 SETTABLEKS                       R37 R36 K117 ["Gradient"]
      416 CALL                             R33 3 1
      417 SETTABLEKS                       R33 R32 K108 ["GradientOverlay"]
      419 GETUPVAL                         R33 3
      420 GETTABLEKS                       R33 R33 K20 ["createElement"]
      422 GETUPVAL                         R34 6
      423 DUPTABLE                         R35 K132 [{["AutomaticSize"], ["AnchorPoint"], ["HorizontalAlignment"], ["VerticalAlignment"], ["Layout"], ["OnClick"], ["Padding"], ["Position"], ["Size"], ["Spacing"] = 20}]
      424 GETIMPORT                        R36 K133 [Enum.AutomaticSize.Y]
      426 SETTABLEKS                       R36 R35 K88 ["AutomaticSize"]
      428 GETIMPORT                        R36 K12 [Vector2.new]
      430 LOADN                            R37 0
      431 LOADN                            R38 1
      432 CALL                             R36 2 1
      433 SETTABLEKS                       R36 R35 K39 ["AnchorPoint"]
      435 GETIMPORT                        R36 K134 [Enum.HorizontalAlignment.Right]
      437 SETTABLEKS                       R36 R35 K89 ["HorizontalAlignment"]
      439 GETIMPORT                        R36 K136 [Enum.VerticalAlignment.Center]
      441 SETTABLEKS                       R36 R35 K131 ["VerticalAlignment"]
      443 GETIMPORT                        R36 K138 [Enum.FillDirection.Horizontal]
      445 SETTABLEKS                       R36 R35 K64 ["Layout"]
      447 GETTABLEKS                       R36 R0 K139 ["footerButtonClicked"]
      449 SETTABLEKS                       R36 R35 K51 ["OnClick"]
      451 DUPTABLE                         R36 K141 [{["Bottom"] = 8}]
      452 SETTABLEKS                       R36 R35 K76 ["Padding"]
      454 GETIMPORT                        R36 K15 [UDim2.fromScale]
      456 LOADN                            R37 0
      457 LOADN                            R38 1
      458 CALL                             R36 2 1
      459 SETTABLEKS                       R36 R35 K40 ["Position"]
      461 GETIMPORT                        R36 K15 [UDim2.fromScale]
      463 LOADN                            R37 1
      464 LOADN                            R38 0
      465 CALL                             R36 2 1
      466 SETTABLEKS                       R36 R35 K31 ["Size"]
      468 DUPTABLE                         R36 K144 [{"CancelButton", "ApplyButton"}]
      469 GETUPVAL                         R37 3
      470 GETTABLEKS                       R37 R37 K20 ["createElement"]
      472 GETUPVAL                         R38 10
      473 DUPTABLE                         R39 K146 [{"AutomaticSize", "LayoutOrder", "OnClick", "Text"}]
      474 GETIMPORT                        R40 K94 [Enum.AutomaticSize.XY]
      476 SETTABLEKS                       R40 R39 K88 ["AutomaticSize"]
      478 NAMECALL                         R40 R12 K101 ["getNextOrder"]
      480 CALL                             R40 1 1
      481 SETTABLEKS                       R40 R39 K70 ["LayoutOrder"]
      483 GETTABLEKS                       R40 R0 K147 ["onReset"]
      485 SETTABLEKS                       R40 R39 K51 ["OnClick"]
      487 LOADK                            R42 K7 ["General"]
      488 LOADK                            R43 K148 ["SearchOptionsResetAll"]
      489 NAMECALL                         R40 R4 K9 ["getText"]
      491 CALL                             R40 3 1
      492 SETTABLEKS                       R40 R39 K145 ["Text"]
      494 CALL                             R37 2 1
      495 SETTABLEKS                       R37 R36 K142 ["CancelButton"]
      497 GETUPVAL                         R37 3
      498 GETTABLEKS                       R37 R37 K20 ["createElement"]
      500 GETUPVAL                         R38 11
      501 DUPTABLE                         R39 K150 [{["LayoutOrder"], ["OnClick"], ["Style"] = "RoundPrimary", ["Size"], ["Text"]}]
      502 NAMECALL                         R40 R12 K101 ["getNextOrder"]
      504 CALL                             R40 1 1
      505 SETTABLEKS                       R40 R39 K70 ["LayoutOrder"]
      507 GETTABLEKS                       R40 R0 K151 ["onSubmit"]
      509 SETTABLEKS                       R40 R39 K51 ["OnClick"]
      511 GETIMPORT                        R40 K114 [UDim2.fromOffset]
      513 GETTABLEKS                       R42 R9 K152 ["X"]
      515 GETUPVAL                         R44 12
      516 GETTABLEKS                       R44 R44 K152 ["X"]
      518 MULK                             R43 R44 K22 [2]
      519 ADD                              R41 R42 R43
      520 GETTABLEKS                       R43 R9 K16 ["Y"]
      522 GETUPVAL                         R45 12
      523 GETTABLEKS                       R45 R45 K16 ["Y"]
      525 MULK                             R44 R45 K22 [2]
      526 ADD                              R42 R43 R44
      527 CALL                             R40 2 1
      528 SETTABLEKS                       R40 R39 K31 ["Size"]
      530 SETTABLEKS                       R8 R39 K145 ["Text"]
      532 DUPTABLE                         R40 K154 [{"HoverArea"}]
      533 GETUPVAL                         R41 3
      534 GETTABLEKS                       R41 R41 K20 ["createElement"]
      536 GETUPVAL                         R42 13
      537 DUPTABLE                         R43 K157 [{["Cursor"] = "PointingHand"}]
      538 CALL                             R41 2 1
      539 SETTABLEKS                       R41 R40 K153 ["HoverArea"]
      541 CALL                             R37 3 1
      542 SETTABLEKS                       R37 R36 K143 ["ApplyButton"]
      544 CALL                             R33 3 1
      545 SETTABLEKS                       R33 R32 K109 ["Footer"]
      547 CALL                             R29 3 1
      548 SETTABLEKS                       R29 R28 K59 ["BottomButtonsContainer"]
      550 CALL                             R25 3 1
      551 SETTABLEKS                       R25 R24 K46 ["Contents"]
      553 CALL                             R21 3 1
      554 SETTABLEKS                       R21 R20 K36 ["MainPositioning"]
      556 CALL                             R17 3 1
      557 SETTABLEKS                       R17 R16 K24 ["ClickEventDetectFrame"]
      559 CALL                             R13 3 -1
      560 RETURN                           R13 -1

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_11:
        0 DUPTABLE                         R1 K1 [{"searchWithOptions"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["searchWithOptions"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Roact"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["RoactRodux"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Framework"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Src"]
       28 GETTABLEKS                       R6 R6 K11 ["Networking"]
       30 GETTABLEKS                       R6 R6 K12 ["Requests"]
       32 GETTABLEKS                       R6 R6 K13 ["SearchWithOptions"]
       34 CALL                             R5 1 1
       35 GETTABLEKS                       R6 R0 K10 ["Src"]
       37 GETTABLEKS                       R6 R6 K14 ["Util"]
       39 GETIMPORT                        R7 K6 [require]
       41 GETTABLEKS                       R8 R6 K15 ["Constants"]
       43 CALL                             R7 1 1
       44 GETTABLEKS                       R8 R4 K16 ["ContextServices"]
       46 GETTABLEKS                       R9 R8 K17 ["withContext"]
       48 GETIMPORT                        R10 K6 [require]
       50 GETTABLEKS                       R11 R0 K10 ["Src"]
       52 GETTABLEKS                       R11 R11 K16 ["ContextServices"]
       54 GETTABLEKS                       R11 R11 K18 ["ModalContext"]
       56 CALL                             R10 1 1
       57 GETIMPORT                        R11 K6 [require]
       59 GETTABLEKS                       R12 R0 K10 ["Src"]
       61 GETTABLEKS                       R12 R12 K16 ["ContextServices"]
       63 GETTABLEKS                       R12 R12 K19 ["Settings"]
       65 CALL                             R11 1 1
       66 GETIMPORT                        R12 K6 [require]
       68 GETTABLEKS                       R13 R0 K10 ["Src"]
       70 GETTABLEKS                       R13 R13 K16 ["ContextServices"]
       72 GETTABLEKS                       R13 R13 K20 ["NetworkContext"]
       74 CALL                             R12 1 1
       75 GETIMPORT                        R13 K6 [require]
       77 GETTABLEKS                       R14 R1 K21 ["Dash"]
       79 CALL                             R13 1 1
       80 GETTABLEKS                       R14 R4 K14 ["Util"]
       82 GETTABLEKS                       R14 R14 K22 ["GetTextSize"]
       84 GETTABLEKS                       R15 R4 K14 ["Util"]
       86 GETTABLEKS                       R15 R15 K23 ["LayoutOrderIterator"]
       88 GETTABLEKS                       R16 R4 K24 ["Wrappers"]
       90 GETTABLEKS                       R16 R16 K25 ["withAbsoluteSize"]
       92 GETTABLEKS                       R17 R4 K26 ["UI"]
       94 GETTABLEKS                       R17 R17 K27 ["Button"]
       96 GETTABLEKS                       R18 R4 K26 ["UI"]
       98 GETTABLEKS                       R18 R18 K28 ["HoverArea"]
      100 GETTABLEKS                       R19 R4 K26 ["UI"]
      102 GETTABLEKS                       R19 R19 K29 ["LinkText"]
      104 GETTABLEKS                       R20 R4 K26 ["UI"]
      106 GETTABLEKS                       R20 R20 K30 ["Pane"]
      108 GETTABLEKS                       R21 R4 K26 ["UI"]
      110 GETTABLEKS                       R21 R21 K31 ["ShowOnTop"]
      112 GETTABLEKS                       R22 R4 K26 ["UI"]
      114 GETTABLEKS                       R22 R22 K32 ["ScrollingFrame"]
      116 GETIMPORT                        R23 K35 [Vector2.new]
      118 LOADN                            R24 17
      119 LOADN                            R25 6
      120 CALL                             R23 2 1
      121 GETIMPORT                        R24 K38 [Color3.fromRGB]
      123 LOADN                            R25 0
      124 LOADN                            R26 0
      125 LOADN                            R27 0
      126 CALL                             R24 3 1
      127 GETTABLEKS                       R26 R7 K39 ["TAB_WIDGET_HEIGHT"]
      129 GETTABLEKS                       R27 R7 K40 ["HEADER_HEIGHT"]
      131 ADD                              R25 R26 R27
      132 GETTABLEKS                       R26 R2 K41 ["PureComponent"]
      134 LOADK                            R28 K42 ["SearchOptionsLayout"]
      135 NAMECALL                         R26 R26 K43 ["extend"]
      137 CALL                             R26 2 1
      138 DUPCLOSURE                       R27 K44 [PROTO_7]
      139 CAPTURE                          VAL R2
      140 SETTABLEKS                       R27 R26 K45 ["init"]
      142 DUPCLOSURE                       R27 K46 [PROTO_9]
      143 CAPTURE                          VAL R14
      144 CAPTURE                          VAL R25
      145 CAPTURE                          VAL R15
      146 CAPTURE                          VAL R2
      147 CAPTURE                          VAL R21
      148 CAPTURE                          VAL R24
      149 CAPTURE                          VAL R20
      150 CAPTURE                          VAL R13
      151 CAPTURE                          VAL R7
      152 CAPTURE                          VAL R22
      153 CAPTURE                          VAL R19
      154 CAPTURE                          VAL R17
      155 CAPTURE                          VAL R23
      156 CAPTURE                          VAL R18
      157 SETTABLEKS                       R27 R26 K47 ["render"]
      159 MOVE                             R27 R9
      160 DUPTABLE                         R28 K52 [{"Localization", "Modal", "Network", "Stylizer", "Settings"}]
      161 GETTABLEKS                       R29 R8 K48 ["Localization"]
      163 SETTABLEKS                       R29 R28 K48 ["Localization"]
      165 SETTABLEKS                       R10 R28 K49 ["Modal"]
      167 SETTABLEKS                       R12 R28 K50 ["Network"]
      169 GETTABLEKS                       R29 R8 K51 ["Stylizer"]
      171 SETTABLEKS                       R29 R28 K51 ["Stylizer"]
      173 SETTABLEKS                       R11 R28 K19 ["Settings"]
      175 CALL                             R27 1 1
      176 MOVE                             R28 R26
      177 CALL                             R27 1 1
      178 MOVE                             R26 R27
      179 DUPCLOSURE                       R27 K53 [PROTO_11]
      180 CAPTURE                          VAL R5
      181 GETTABLEKS                       R28 R3 K54 ["connect"]
      183 LOADNIL                          R29
      184 MOVE                             R30 R27
      185 CALL                             R28 2 1
      186 MOVE                             R29 R26
      187 CALL                             R28 1 1
      188 MOVE                             R26 R28
      189 MOVE                             R28 R16
      190 MOVE                             R29 R26
      191 CALL                             R28 1 -1
      192 RETURN                           R28 -1
