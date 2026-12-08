PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Disabled"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["props"]
        8 GETTABLEKS                       R1 R1 K2 ["Key"]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K0 ["props"]
       13 GETTABLEKS                       R2 R2 K3 ["OnClick"]
       15 JUMPIF                           R0 ; [+3]
       16 MOVE                             R3 R2
       17 MOVE                             R4 R1
       18 CALL                             R3 1 0
       19 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["onClick"]
        4 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["AutomaticSize"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Description"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["LinkProps"]
       12 GETTABLEKS                       R4 R0 K0 ["props"]
       14 GETTABLEKS                       R4 R4 K4 ["Selected"]
       16 GETTABLEKS                       R5 R0 K0 ["props"]
       18 GETTABLEKS                       R5 R5 K5 ["Disabled"]
       20 GETTABLEKS                       R6 R0 K0 ["props"]
       22 GETTABLEKS                       R6 R6 K6 ["LayoutOrder"]
       24 GETTABLEKS                       R7 R0 K0 ["props"]
       26 GETTABLEKS                       R7 R7 K7 ["Size"]
       28 GETTABLEKS                       R8 R0 K0 ["props"]
       30 GETTABLEKS                       R8 R8 K8 ["Text"]
       32 GETTABLEKS                       R9 R0 K0 ["props"]
       34 GETTABLEKS                       R9 R9 K9 ["Stylizer"]
       36 GETUPVAL                         R10 0
       37 GETTABLEKS                       R11 R0 K0 ["props"]
       39 GETTABLEKS                       R11 R11 K10 ["TextWrapped"]
       41 GETTABLEKS                       R12 R9 K10 ["TextWrapped"]
       43 CALL                             R10 2 1
       44 GETUPVAL                         R11 0
       45 GETTABLEKS                       R12 R0 K0 ["props"]
       47 GETTABLEKS                       R12 R12 K11 ["TextXAlignment"]
       49 GETTABLEKS                       R13 R9 K11 ["TextXAlignment"]
       51 CALL                             R11 2 1
       52 GETUPVAL                         R12 0
       53 GETTABLEKS                       R13 R0 K0 ["props"]
       55 GETTABLEKS                       R13 R13 K12 ["VerticalAlignment"]
       57 GETTABLEKS                       R14 R9 K12 ["VerticalAlignment"]
       59 CALL                             R12 2 1
       60 GETTABLEKS                       R13 R9 K13 ["Font"]
       62 LOADNIL                          R14
       63 GETUPVAL                         R15 0
       64 GETTABLEKS                       R16 R0 K0 ["props"]
       66 GETTABLEKS                       R16 R16 K14 ["TextSize"]
       68 GETTABLEKS                       R17 R9 K14 ["TextSize"]
       70 CALL                             R15 2 1
       71 FASTCALL1                        TYPEOF R15 ; [+3]
       72 MOVE                             R17 R15
       73 GETIMPORT                        R16 K16 [typeof]
       75 CALL                             R16 1 1
       76 JUMPIFNOTEQKS                    R16 K17 ["table"] ; [+13]
       78 GETTABLEKS                       R16 R0 K0 ["props"]
       80 GETTABLEKS                       R16 R16 K14 ["TextSize"]
       82 GETTABLEKS                       R15 R16 K18 ["MainText"]
       84 GETTABLEKS                       R16 R0 K0 ["props"]
       86 GETTABLEKS                       R16 R16 K14 ["TextSize"]
       88 GETTABLEKS                       R14 R16 K2 ["Description"]
       90 GETTABLEKS                       R16 R9 K19 ["ImageSize"]
       92 GETTABLEKS                       R18 R9 K21 ["Padding"]
       94 ORK                              R17 R18 K20 [0]
       95 LOADNIL                          R18
       96 JUMPIFNOT                        R13 ; [+10]
       97 GETUPVAL                         R19 1
       98 MOVE                             R21 R8
       99 MOVE                             R22 R15
      100 MOVE                             R23 R13
      101 GETUPVAL                         R24 2
      102 NAMECALL                         R19 R19 K22 ["GetTextSize"]
      104 CALL                             R19 5 1
      105 MOVE                             R18 R19
      106 JUMP                             ; [+4]
      107 GETIMPORT                        R19 K25 [Vector2.new]
      109 CALL                             R19 0 1
      110 MOVE                             R18 R19
      111 LOADNIL                          R19
      112 JUMPIFNOT                        R2 ; [+17]
      113 JUMPIFNOT                        R14 ; [+16]
      114 JUMPIFNOT                        R13 ; [+10]
      115 GETUPVAL                         R20 1
      116 MOVE                             R22 R2
      117 MOVE                             R23 R14
      118 MOVE                             R24 R13
      119 GETUPVAL                         R25 2
      120 NAMECALL                         R20 R20 K22 ["GetTextSize"]
      122 CALL                             R20 5 1
      123 MOVE                             R19 R20
      124 JUMP                             ; [+21]
      125 GETIMPORT                        R20 K25 [Vector2.new]
      127 CALL                             R20 0 1
      128 MOVE                             R19 R20
      129 JUMP                             ; [+16]
      130 JUMPIFNOT                        R2 ; [+15]
      131 JUMPIFNOT                        R13 ; [+10]
      132 GETUPVAL                         R20 1
      133 MOVE                             R22 R2
      134 MOVE                             R23 R15
      135 MOVE                             R24 R13
      136 GETUPVAL                         R25 2
      137 NAMECALL                         R20 R20 K22 ["GetTextSize"]
      139 CALL                             R20 5 1
      140 MOVE                             R19 R20
      141 JUMP                             ; [+4]
      142 GETIMPORT                        R20 K25 [Vector2.new]
      144 CALL                             R20 0 1
      145 MOVE                             R19 R20
      146 GETTABLEKS                       R21 R18 K26 ["X"]
      148 ADD                              R20 R21 R17
      149 GETTABLEKS                       R21 R18 K27 ["Y"]
      151 JUMPIFNOT                        R19 ; [+6]
      152 GETTABLEKS                       R22 R19 K26 ["X"]
      154 ADD                              R20 R21 R22
      155 GETTABLEKS                       R22 R19 K27 ["Y"]
      157 ADD                              R21 R21 R22
      158 JUMPIFNOT                        R16 ; [+16]
      159 GETTABLEKS                       R22 R16 K26 ["X"]
      161 GETTABLEKS                       R22 R22 K28 ["Offset"]
      163 ADD                              R20 R20 R22
      164 GETTABLEKS                       R23 R16 K27 ["Y"]
      166 GETTABLEKS                       R23 R23 K28 ["Offset"]
      168 FASTCALL2                        MATH_MAX R23 R21 ; [+4]
      170 MOVE                             R24 R21
      171 GETIMPORT                        R22 K31 [math.max]
      173 CALL                             R22 2 1
      174 MOVE                             R21 R22
      175 LOADNIL                          R22
      176 LOADNIL                          R23
      177 LOADNIL                          R24
      178 JUMPIFEQKNIL                     R1 ; [+5]
      180 MOVE                             R22 R7
      181 MOVE                             R23 R7
      182 MOVE                             R24 R7
      183 JUMP                             ; [+25]
      184 GETIMPORT                        R25 K34 [UDim2.fromOffset]
      186 MOVE                             R26 R20
      187 MOVE                             R27 R21
      188 CALL                             R25 2 1
      189 MOVE                             R22 R25
      190 JUMPIFNOT                        R19 ; [+9]
      191 GETIMPORT                        R25 K34 [UDim2.fromOffset]
      193 GETTABLEKS                       R26 R19 K26 ["X"]
      195 GETTABLEKS                       R27 R19 K27 ["Y"]
      197 CALL                             R25 2 1
      198 MOVE                             R23 R25
      199 JUMP                             ; [+1]
      200 LOADNIL                          R23
      201 GETIMPORT                        R25 K34 [UDim2.fromOffset]
      203 GETTABLEKS                       R26 R18 K26 ["X"]
      205 GETTABLEKS                       R27 R18 K27 ["Y"]
      207 CALL                             R25 2 1
      208 MOVE                             R24 R25
      209 LOADNIL                          R25
      210 JUMPIFNOT                        R5 ; [+5]
      211 JUMPIFNOT                        R4 ; [+4]
      212 GETUPVAL                         R26 3
      213 GETTABLEKS                       R25 R26 K35 ["Indeterminate"]
      215 JUMP                             ; [+9]
      216 JUMPIFNOT                        R5 ; [+4]
      217 GETUPVAL                         R26 3
      218 GETTABLEKS                       R25 R26 K5 ["Disabled"]
      220 JUMP                             ; [+4]
      221 JUMPIFNOT                        R4 ; [+3]
      222 GETUPVAL                         R26 3
      223 GETTABLEKS                       R25 R26 K4 ["Selected"]
      225 GETUPVAL                         R26 4
      226 GETTABLEKS                       R26 R26 K36 ["createElement"]
      228 LOADK                            R27 K37 ["TextButton"]
      229 NEWTABLE                         R28 8 0
      231 SETTABLEKS                       R1 R28 K1 ["AutomaticSize"]
      233 LOADN                            R29 1
      234 SETTABLEKS                       R29 R28 K38 ["BackgroundTransparency"]
      236 SETTABLEKS                       R6 R28 K6 ["LayoutOrder"]
      238 SETTABLEKS                       R22 R28 K7 ["Size"]
      240 LOADB                            R29 0
      241 SETTABLEKS                       R29 R28 K39 ["Selectable"]
      243 LOADK                            R29 K40 [""]
      244 SETTABLEKS                       R29 R28 K8 ["Text"]
      246 GETUPVAL                         R29 4
      247 GETTABLEKS                       R29 R29 K41 ["Event"]
      249 GETTABLEKS                       R29 R29 K42 ["Activated"]
      251 GETTABLEKS                       R30 R0 K43 ["onClick"]
      253 SETTABLE                         R30 R28 R29
      254 DUPTABLE                         R29 K47 [{"UIListLayout", "RadioImage", "TextFrame"}]
      255 GETUPVAL                         R30 4
      256 GETTABLEKS                       R30 R30 K36 ["createElement"]
      258 LOADK                            R31 K44 ["UIListLayout"]
      259 DUPTABLE                         R32 K50 [{"FillDirection", "Padding", "SortOrder", "VerticalAlignment"}]
      260 GETIMPORT                        R33 K53 [Enum.FillDirection.Horizontal]
      262 SETTABLEKS                       R33 R32 K48 ["FillDirection"]
      264 GETIMPORT                        R33 K55 [UDim.new]
      266 LOADN                            R34 0
      267 GETTABLEKS                       R35 R9 K21 ["Padding"]
      269 CALL                             R33 2 1
      270 SETTABLEKS                       R33 R32 K21 ["Padding"]
      272 GETIMPORT                        R33 K56 [Enum.SortOrder.LayoutOrder]
      274 SETTABLEKS                       R33 R32 K49 ["SortOrder"]
      276 SETTABLEKS                       R12 R32 K12 ["VerticalAlignment"]
      278 CALL                             R30 2 1
      279 SETTABLEKS                       R30 R29 K44 ["UIListLayout"]
      281 GETUPVAL                         R30 4
      282 GETTABLEKS                       R30 R30 K36 ["createElement"]
      284 GETUPVAL                         R31 5
      285 DUPTABLE                         R32 K61 [{["LayoutOrder"] = 1, ["OnClick"], ["Size"], ["Style"], ["StyleModifier"]}]
      286 GETTABLEKS                       R33 R0 K43 ["onClick"]
      288 SETTABLEKS                       R33 R32 K58 ["OnClick"]
      290 GETTABLEKS                       R33 R9 K19 ["ImageSize"]
      292 SETTABLEKS                       R33 R32 K7 ["Size"]
      294 GETTABLEKS                       R33 R9 K62 ["BackgroundStyle"]
      296 SETTABLEKS                       R33 R32 K59 ["Style"]
      298 SETTABLEKS                       R25 R32 K60 ["StyleModifier"]
      300 CALL                             R30 2 1
      301 SETTABLEKS                       R30 R29 K45 ["RadioImage"]
      303 GETUPVAL                         R30 4
      304 GETTABLEKS                       R30 R30 K36 ["createElement"]
      306 GETUPVAL                         R31 6
      307 DUPTABLE                         R32 K66 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"] = 2}]
      308 GETIMPORT                        R33 K67 [Enum.AutomaticSize.Y]
      310 SETTABLEKS                       R33 R32 K1 ["AutomaticSize"]
      312 GETIMPORT                        R33 K69 [Enum.HorizontalAlignment.Left]
      314 SETTABLEKS                       R33 R32 K63 ["HorizontalAlignment"]
      316 GETIMPORT                        R33 K71 [Enum.FillDirection.Vertical]
      318 SETTABLEKS                       R33 R32 K64 ["Layout"]
      320 DUPTABLE                         R33 K75 [{"MainTextLabel", "DescriptionTextLabel", "LinkText"}]
      321 GETUPVAL                         R34 4
      322 GETTABLEKS                       R34 R34 K36 ["createElement"]
      324 GETUPVAL                         R35 7
      325 DUPTABLE                         R36 K77 [{["AutomaticSize"], ["LayoutOrder"] = 1, ["Size"], ["TextTransparency"], ["Text"], ["TextSize"], ["TextWrapped"], ["TextXAlignment"]}]
      326 SETTABLEKS                       R1 R36 K1 ["AutomaticSize"]
      328 SETTABLEKS                       R24 R36 K7 ["Size"]
      330 JUMPIFNOT                        R5 ; [+2]
      331 LOADK                            R37 K78 [0.5]
      332 JUMP                             ; [+1]
      333 LOADN                            R37 0
      334 SETTABLEKS                       R37 R36 K76 ["TextTransparency"]
      336 SETTABLEKS                       R8 R36 K8 ["Text"]
      338 SETTABLEKS                       R15 R36 K14 ["TextSize"]
      340 SETTABLEKS                       R10 R36 K10 ["TextWrapped"]
      342 SETTABLEKS                       R11 R36 K11 ["TextXAlignment"]
      344 DUPTABLE                         R37 K80 [{"Tooltip"}]
      345 GETTABLEKS                       R39 R0 K0 ["props"]
      347 GETTABLEKS                       R39 R39 K79 ["Tooltip"]
      349 JUMPIFNOT                        R39 ; [+13]
      350 GETUPVAL                         R38 4
      351 GETTABLEKS                       R38 R38 K36 ["createElement"]
      353 GETUPVAL                         R39 8
      354 DUPTABLE                         R40 K81 [{"Text"}]
      355 GETTABLEKS                       R41 R0 K0 ["props"]
      357 GETTABLEKS                       R41 R41 K79 ["Tooltip"]
      359 SETTABLEKS                       R41 R40 K8 ["Text"]
      361 CALL                             R38 2 1
      362 JUMP                             ; [+1]
      363 LOADNIL                          R38
      364 SETTABLEKS                       R38 R37 K79 ["Tooltip"]
      366 CALL                             R34 3 1
      367 SETTABLEKS                       R34 R33 K72 ["MainTextLabel"]
      369 MOVE                             R34 R2
      370 JUMPIFNOT                        R34 ; [+24]
      371 GETUPVAL                         R34 4
      372 GETTABLEKS                       R34 R34 K36 ["createElement"]
      374 GETUPVAL                         R35 7
      375 DUPTABLE                         R36 K82 [{["AutomaticSize"], ["LayoutOrder"] = 2, ["Size"], ["StyleModifier"], ["Text"], ["TextSize"], ["TextWrapped"], ["TextXAlignment"]}]
      376 SETTABLEKS                       R1 R36 K1 ["AutomaticSize"]
      378 SETTABLEKS                       R23 R36 K7 ["Size"]
      380 GETUPVAL                         R37 3
      381 GETTABLEKS                       R37 R37 K5 ["Disabled"]
      383 SETTABLEKS                       R37 R36 K60 ["StyleModifier"]
      385 SETTABLEKS                       R2 R36 K8 ["Text"]
      387 ORK                              R37 R14 K83 []
      388 SETTABLEKS                       R37 R36 K14 ["TextSize"]
      390 SETTABLEKS                       R10 R36 K10 ["TextWrapped"]
      392 SETTABLEKS                       R11 R36 K11 ["TextXAlignment"]
      394 CALL                             R34 2 1
      395 SETTABLEKS                       R34 R33 K73 ["DescriptionTextLabel"]
      397 JUMPIFNOT                        R3 ; [+19]
      398 GETUPVAL                         R34 4
      399 GETTABLEKS                       R34 R34 K36 ["createElement"]
      401 GETUPVAL                         R35 9
      402 GETUPVAL                         R36 10
      403 DUPTABLE                         R37 K85 [{["LayoutOrder"] = 3, ["StyleModifier"], ["TextXAlignment"], ["Size"]}]
      404 GETUPVAL                         R38 3
      405 GETTABLEKS                       R38 R38 K5 ["Disabled"]
      407 SETTABLEKS                       R38 R37 K60 ["StyleModifier"]
      409 SETTABLEKS                       R11 R37 K11 ["TextXAlignment"]
      411 SETTABLEKS                       R23 R37 K7 ["Size"]
      413 MOVE                             R38 R3
      414 CALL                             R36 2 -1
      415 CALL                             R34 -1 1
      416 JUMP                             ; [+1]
      417 LOADNIL                          R34
      418 SETTABLEKS                       R34 R33 K74 ["LinkText"]
      420 CALL                             R30 3 1
      421 SETTABLEKS                       R30 R29 K46 ["TextFrame"]
      423 CALL                             R26 3 -1
      424 RETURN                           R26 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["TextService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["UI"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETTABLEKS                       R1 R1 K8 ["Parent"]
       15 GETIMPORT                        R2 K10 [require]
       17 GETTABLEKS                       R3 R1 K8 ["Parent"]
       19 GETTABLEKS                       R3 R3 K11 ["Roact"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K10 [require]
       24 GETTABLEKS                       R4 R1 K6 ["UI"]
       26 GETTABLEKS                       R4 R4 K12 ["ContextServices"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R3 K13 ["withContext"]
       31 GETIMPORT                        R5 K10 [require]
       33 GETTABLEKS                       R6 R1 K6 ["UI"]
       35 GETTABLEKS                       R6 R6 K14 ["Components"]
       37 GETTABLEKS                       R6 R6 K15 ["DEPRECATED_Button"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K10 [require]
       42 GETTABLEKS                       R7 R1 K6 ["UI"]
       44 GETTABLEKS                       R7 R7 K14 ["Components"]
       46 GETTABLEKS                       R7 R7 K16 ["Pane"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K10 [require]
       51 GETTABLEKS                       R8 R1 K6 ["UI"]
       53 GETTABLEKS                       R8 R8 K14 ["Components"]
       55 GETTABLEKS                       R8 R8 K17 ["TextLabel"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K10 [require]
       60 GETTABLEKS                       R9 R1 K6 ["UI"]
       62 GETTABLEKS                       R9 R9 K14 ["Components"]
       64 GETTABLEKS                       R9 R9 K18 ["LinkText"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K10 [require]
       69 GETTABLEKS                       R10 R1 K6 ["UI"]
       71 GETTABLEKS                       R10 R10 K14 ["Components"]
       73 GETTABLEKS                       R10 R10 K19 ["Tooltip"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K10 [require]
       78 GETTABLEKS                       R11 R1 K20 ["Util"]
       80 GETTABLEKS                       R11 R11 K21 ["prioritize"]
       82 CALL                             R10 1 1
       83 GETIMPORT                        R11 K10 [require]
       85 GETTABLEKS                       R12 R1 K20 ["Util"]
       87 GETTABLEKS                       R12 R12 K22 ["Typecheck"]
       89 CALL                             R11 1 1
       90 GETIMPORT                        R12 K10 [require]
       92 GETTABLEKS                       R13 R1 K20 ["Util"]
       94 GETTABLEKS                       R13 R13 K23 ["StyleModifier"]
       96 CALL                             R12 1 1
       97 GETIMPORT                        R13 K10 [require]
       99 GETTABLEKS                       R14 R1 K8 ["Parent"]
      101 GETTABLEKS                       R14 R14 K24 ["Dash"]
      103 CALL                             R13 1 1
      104 GETTABLEKS                       R14 R13 K25 ["join"]
      106 GETTABLEKS                       R15 R2 K26 ["PureComponent"]
      108 LOADK                            R17 K27 ["RadioButton"]
      109 NAMECALL                         R15 R15 K28 ["extend"]
      111 CALL                             R15 2 1
      112 GETTABLEKS                       R16 R11 K29 ["wrap"]
      114 MOVE                             R17 R15
      115 GETIMPORT                        R18 K5 [script]
      117 CALL                             R16 2 0
      118 GETIMPORT                        R16 K32 [Vector2.new]
      120 LOADK                            R17 K33 [1000000]
      121 LOADN                            R18 50
      122 CALL                             R16 2 1
      123 DUPTABLE                         R17 K39 [{["Disabled"] = False, ["Selected"] = False, ["OnClick"], ["VerticalAlignment"]}]
      124 DUPCLOSURE                       R18 K40 [PROTO_0]
      125 SETTABLEKS                       R18 R17 K37 ["OnClick"]
      127 GETIMPORT                        R18 K43 [Enum.VerticalAlignment.Center]
      129 SETTABLEKS                       R18 R17 K38 ["VerticalAlignment"]
      131 SETTABLEKS                       R17 R15 K44 ["defaultProps"]
      133 DUPCLOSURE                       R17 K45 [PROTO_2]
      134 SETTABLEKS                       R17 R15 K46 ["init"]
      136 DUPCLOSURE                       R17 K47 [PROTO_3]
      137 CAPTURE                          VAL R10
      138 CAPTURE                          VAL R0
      139 CAPTURE                          VAL R16
      140 CAPTURE                          VAL R12
      141 CAPTURE                          VAL R2
      142 CAPTURE                          VAL R5
      143 CAPTURE                          VAL R6
      144 CAPTURE                          VAL R7
      145 CAPTURE                          VAL R9
      146 CAPTURE                          VAL R8
      147 CAPTURE                          VAL R14
      148 SETTABLEKS                       R17 R15 K48 ["render"]
      150 MOVE                             R17 R4
      151 DUPTABLE                         R18 K50 [{"Stylizer"}]
      152 GETTABLEKS                       R19 R3 K49 ["Stylizer"]
      154 SETTABLEKS                       R19 R18 K49 ["Stylizer"]
      156 CALL                             R17 1 1
      157 MOVE                             R18 R15
      158 CALL                             R17 1 1
      159 MOVE                             R15 R17
      160 RETURN                           R15 1
