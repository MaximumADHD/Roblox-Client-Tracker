PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["onClearButtonClicked"]
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K2 ["onClearButtonHoverEnded"]
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K3 [{[1] = False, ["isClearButtonHovered"] = False}]
        1 SETTABLEKS                       R1 R0 K4 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K5 ["onClearButtonHovered"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K6 ["onClearButtonHoverEnded"]
       11 NEWCLOSURE                       R1 P2
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R1 R0 K7 ["onClearButtonClicked"]
       15 NEWCLOSURE                       R1 P3
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R1 R0 K8 ["onSearchButtonHovered"]
       19 NEWCLOSURE                       R1 P4
       20 CAPTURE                          VAL R0
       21 SETTABLEKS                       R1 R0 K9 ["onSearchButtonHoverEnded"]
       23 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R2 K3 ["isSearchButtonHovered"]
        8 GETTABLEKS                       R5 R2 K4 ["isClearButtonHovered"]
       10 GETTABLEKS                       R6 R1 K5 ["showClearButton"]
       12 GETTABLEKS                       R7 R1 K6 ["showSearchButton"]
       14 GETTABLEKS                       R8 R1 K7 ["onSearchButtonClicked"]
       16 GETUPVAL                         R9 0
       17 GETTABLEKS                       R9 R9 K8 ["SEARCH_BAR_BUTTON_WIDTH"]
       19 JUMPIFNOT                        R7 ; [+4]
       20 LOADN                            R12 2
       21 MUL                              R11 R12 R9
       22 ADDK                             R10 R11 K9 [1]
       23 JUMPIF                           R10 ; [+1]
       24 MOVE                             R10 R9
       25 GETUPVAL                         R11 0
       26 GETTABLEKS                       R11 R11 K10 ["SEARCH_BAR_BUTTON_INSET"]
       28 GETTABLEKS                       R12 R3 K11 ["searchBar"]
       30 GETUPVAL                         R13 1
       31 GETTABLEKS                       R13 R13 K12 ["createElement"]
       33 LOADK                            R14 K13 ["Frame"]
       34 DUPTABLE                         R15 K18 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
       35 GETIMPORT                        R16 K21 [Vector2.new]
       37 LOADN                            R17 1
       38 LOADN                            R18 0
       39 CALL                             R16 2 1
       40 SETTABLEKS                       R16 R15 K14 ["AnchorPoint"]
       42 GETIMPORT                        R16 K24 [UDim2.fromScale]
       44 LOADN                            R17 1
       45 LOADN                            R18 0
       46 CALL                             R16 2 1
       47 SETTABLEKS                       R16 R15 K15 ["Position"]
       49 GETIMPORT                        R16 K25 [UDim2.new]
       51 LOADN                            R17 0
       52 MOVE                             R18 R10
       53 LOADN                            R19 1
       54 LOADN                            R20 0
       55 CALL                             R16 4 1
       56 SETTABLEKS                       R16 R15 K16 ["Size"]
       58 DUPTABLE                         R16 K29 [{"ClearButton", "Line", "SearchButton"}]
       59 MOVE                             R17 R6
       60 JUMPIFNOT                        R17 ; [+119]
       61 GETUPVAL                         R17 1
       62 GETTABLEKS                       R17 R17 K12 ["createElement"]
       64 LOADK                            R18 K30 ["ImageButton"]
       65 NEWTABLE                         R19 8 0
       67 GETIMPORT                        R20 K21 [Vector2.new]
       69 LOADN                            R21 0
       70 LOADN                            R22 0
       71 CALL                             R20 2 1
       72 SETTABLEKS                       R20 R19 K14 ["AnchorPoint"]
       74 GETIMPORT                        R20 K32 [UDim2.fromOffset]
       76 MOVE                             R21 R11
       77 MOVE                             R22 R11
       78 CALL                             R20 2 1
       79 SETTABLEKS                       R20 R19 K15 ["Position"]
       81 GETIMPORT                        R20 K25 [UDim2.new]
       83 LOADN                            R21 0
       84 LOADN                            R24 2
       85 MUL                              R23 R24 R11
       86 SUB                              R22 R9 R23
       87 LOADN                            R23 1
       88 LOADN                            R26 2
       89 MUL                              R25 R26 R11
       90 MINUS                            R24 R25
       91 CALL                             R20 4 1
       92 SETTABLEKS                       R20 R19 K16 ["Size"]
       94 LOADN                            R20 1
       95 SETTABLEKS                       R20 R19 K17 ["BackgroundTransparency"]
       97 GETUPVAL                         R20 1
       98 GETTABLEKS                       R20 R20 K33 ["Event"]
      100 GETTABLEKS                       R20 R20 K34 ["MouseEnter"]
      102 GETTABLEKS                       R21 R0 K35 ["onClearButtonHovered"]
      104 SETTABLE                         R21 R19 R20
      105 GETUPVAL                         R20 1
      106 GETTABLEKS                       R20 R20 K33 ["Event"]
      108 GETTABLEKS                       R20 R20 K36 ["MouseMoved"]
      110 GETTABLEKS                       R21 R0 K35 ["onClearButtonHovered"]
      112 SETTABLE                         R21 R19 R20
      113 GETUPVAL                         R20 1
      114 GETTABLEKS                       R20 R20 K33 ["Event"]
      116 GETTABLEKS                       R20 R20 K37 ["MouseLeave"]
      118 GETTABLEKS                       R21 R0 K38 ["onClearButtonHoverEnded"]
      120 SETTABLE                         R21 R19 R20
      121 GETUPVAL                         R20 1
      122 GETTABLEKS                       R20 R20 K33 ["Event"]
      124 GETTABLEKS                       R20 R20 K39 ["MouseButton1Down"]
      126 GETTABLEKS                       R21 R0 K40 ["onClearButtonClicked"]
      128 SETTABLE                         R21 R19 R20
      129 DUPTABLE                         R20 K42 [{"ImageLabel"}]
      130 GETUPVAL                         R21 1
      131 GETTABLEKS                       R21 R21 K12 ["createElement"]
      133 LOADK                            R22 K41 ["ImageLabel"]
      134 DUPTABLE                         R23 K45 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"]}]
      135 GETIMPORT                        R24 K21 [Vector2.new]
      137 LOADK                            R25 K46 [0.5]
      138 LOADK                            R26 K46 [0.5]
      139 CALL                             R24 2 1
      140 SETTABLEKS                       R24 R23 K14 ["AnchorPoint"]
      142 GETIMPORT                        R24 K24 [UDim2.fromScale]
      144 LOADK                            R25 K46 [0.5]
      145 LOADK                            R26 K46 [0.5]
      146 CALL                             R24 2 1
      147 SETTABLEKS                       R24 R23 K15 ["Position"]
      149 GETIMPORT                        R24 K32 [UDim2.fromOffset]
      151 GETUPVAL                         R25 0
      152 GETTABLEKS                       R25 R25 K47 ["SEARCH_BAR_BUTTON_ICON_SIZE"]
      154 GETUPVAL                         R26 0
      155 GETTABLEKS                       R26 R26 K47 ["SEARCH_BAR_BUTTON_ICON_SIZE"]
      157 CALL                             R24 2 1
      158 SETTABLEKS                       R24 R23 K16 ["Size"]
      160 JUMPIFNOT                        R5 ; [+4]
      161 GETUPVAL                         R24 2
      162 GETTABLEKS                       R24 R24 K48 ["CLEAR_ICON_HOVER"]
      164 JUMPIF                           R24 ; [+3]
      165 GETUPVAL                         R24 2
      166 GETTABLEKS                       R24 R24 K49 ["CLEAR_ICON"]
      168 SETTABLEKS                       R24 R23 K43 ["Image"]
      170 GETTABLEKS                       R24 R12 K50 ["clearButton"]
      172 GETTABLEKS                       R24 R24 K51 ["imageColor"]
      174 SETTABLEKS                       R24 R23 K44 ["ImageColor3"]
      176 CALL                             R21 2 1
      177 SETTABLEKS                       R21 R20 K41 ["ImageLabel"]
      179 CALL                             R17 3 1
      180 SETTABLEKS                       R17 R16 K26 ["ClearButton"]
      182 MOVE                             R17 R7
      183 JUMPIFNOT                        R17 ; [+33]
      184 GETUPVAL                         R17 1
      185 GETTABLEKS                       R17 R17 K12 ["createElement"]
      187 LOADK                            R18 K13 ["Frame"]
      188 DUPTABLE                         R19 K55 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      189 GETIMPORT                        R20 K21 [Vector2.new]
      191 LOADN                            R21 0
      192 LOADN                            R22 0
      193 CALL                             R20 2 1
      194 SETTABLEKS                       R20 R19 K14 ["AnchorPoint"]
      196 GETIMPORT                        R20 K32 [UDim2.fromOffset]
      198 MOVE                             R21 R9
      199 LOADN                            R22 1
      200 CALL                             R20 2 1
      201 SETTABLEKS                       R20 R19 K15 ["Position"]
      203 GETIMPORT                        R20 K25 [UDim2.new]
      205 LOADN                            R21 0
      206 LOADN                            R22 1
      207 LOADN                            R23 1
      208 LOADN                            R24 -2
      209 CALL                             R20 4 1
      210 SETTABLEKS                       R20 R19 K16 ["Size"]
      212 GETTABLEKS                       R20 R12 K56 ["divideLineColor"]
      214 SETTABLEKS                       R20 R19 K52 ["BackgroundColor3"]
      216 CALL                             R17 2 1
      217 SETTABLEKS                       R17 R16 K27 ["Line"]
      219 MOVE                             R17 R7
      220 JUMPIFNOT                        R17 ; [+120]
      221 GETUPVAL                         R17 1
      222 GETTABLEKS                       R17 R17 K12 ["createElement"]
      224 LOADK                            R18 K30 ["ImageButton"]
      225 NEWTABLE                         R19 8 0
      227 GETIMPORT                        R20 K21 [Vector2.new]
      229 LOADN                            R21 1
      230 LOADN                            R22 0
      231 CALL                             R20 2 1
      232 SETTABLEKS                       R20 R19 K14 ["AnchorPoint"]
      234 GETIMPORT                        R20 K25 [UDim2.new]
      236 LOADN                            R21 1
      237 MINUS                            R22 R11
      238 LOADN                            R23 0
      239 MOVE                             R24 R11
      240 CALL                             R20 4 1
      241 SETTABLEKS                       R20 R19 K15 ["Position"]
      243 GETIMPORT                        R20 K25 [UDim2.new]
      245 LOADN                            R21 0
      246 LOADN                            R24 2
      247 MUL                              R23 R24 R11
      248 SUB                              R22 R9 R23
      249 LOADN                            R23 1
      250 LOADN                            R26 2
      251 MUL                              R25 R26 R11
      252 MINUS                            R24 R25
      253 CALL                             R20 4 1
      254 SETTABLEKS                       R20 R19 K16 ["Size"]
      256 LOADN                            R20 1
      257 SETTABLEKS                       R20 R19 K17 ["BackgroundTransparency"]
      259 GETUPVAL                         R20 1
      260 GETTABLEKS                       R20 R20 K33 ["Event"]
      262 GETTABLEKS                       R20 R20 K34 ["MouseEnter"]
      264 GETTABLEKS                       R21 R0 K57 ["onSearchButtonHovered"]
      266 SETTABLE                         R21 R19 R20
      267 GETUPVAL                         R20 1
      268 GETTABLEKS                       R20 R20 K33 ["Event"]
      270 GETTABLEKS                       R20 R20 K36 ["MouseMoved"]
      272 GETTABLEKS                       R21 R0 K57 ["onSearchButtonHovered"]
      274 SETTABLE                         R21 R19 R20
      275 GETUPVAL                         R20 1
      276 GETTABLEKS                       R20 R20 K33 ["Event"]
      278 GETTABLEKS                       R20 R20 K37 ["MouseLeave"]
      280 GETTABLEKS                       R21 R0 K58 ["onSearchButtonHoverEnded"]
      282 SETTABLE                         R21 R19 R20
      283 GETUPVAL                         R20 1
      284 GETTABLEKS                       R20 R20 K33 ["Event"]
      286 GETTABLEKS                       R20 R20 K39 ["MouseButton1Down"]
      288 SETTABLE                         R8 R19 R20
      289 DUPTABLE                         R20 K42 [{"ImageLabel"}]
      290 GETUPVAL                         R21 1
      291 GETTABLEKS                       R21 R21 K12 ["createElement"]
      293 LOADK                            R22 K41 ["ImageLabel"]
      294 DUPTABLE                         R23 K45 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"]}]
      295 GETIMPORT                        R24 K21 [Vector2.new]
      297 LOADK                            R25 K46 [0.5]
      298 LOADK                            R26 K46 [0.5]
      299 CALL                             R24 2 1
      300 SETTABLEKS                       R24 R23 K14 ["AnchorPoint"]
      302 GETIMPORT                        R24 K24 [UDim2.fromScale]
      304 LOADK                            R25 K46 [0.5]
      305 LOADK                            R26 K46 [0.5]
      306 CALL                             R24 2 1
      307 SETTABLEKS                       R24 R23 K15 ["Position"]
      309 GETIMPORT                        R24 K32 [UDim2.fromOffset]
      311 GETUPVAL                         R25 0
      312 GETTABLEKS                       R25 R25 K47 ["SEARCH_BAR_BUTTON_ICON_SIZE"]
      314 GETUPVAL                         R26 0
      315 GETTABLEKS                       R26 R26 K47 ["SEARCH_BAR_BUTTON_ICON_SIZE"]
      317 CALL                             R24 2 1
      318 SETTABLEKS                       R24 R23 K16 ["Size"]
      320 GETUPVAL                         R24 2
      321 GETTABLEKS                       R24 R24 K59 ["SEARCH_ICON"]
      323 SETTABLEKS                       R24 R23 K43 ["Image"]
      325 JUMPIFNOT                        R4 ; [+5]
      326 GETTABLEKS                       R24 R12 K60 ["searchButton"]
      328 GETTABLEKS                       R24 R24 K61 ["imageSelectedColor"]
      330 JUMPIF                           R24 ; [+4]
      331 GETTABLEKS                       R24 R12 K60 ["searchButton"]
      333 GETTABLEKS                       R24 R24 K51 ["imageColor"]
      335 SETTABLEKS                       R24 R23 K44 ["ImageColor3"]
      337 CALL                             R21 2 1
      338 SETTABLEKS                       R21 R20 K41 ["ImageLabel"]
      340 CALL                             R17 3 1
      341 SETTABLEKS                       R17 R16 K28 ["SearchButton"]
      343 CALL                             R13 3 -1
      344 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Roact"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Framework"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R0 K8 ["Src"]
       27 GETTABLEKS                       R5 R5 K9 ["Util"]
       29 GETTABLEKS                       R5 R5 K10 ["Constants"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K8 ["Src"]
       36 GETTABLEKS                       R6 R6 K9 ["Util"]
       38 GETTABLEKS                       R6 R6 K11 ["Images"]
       40 CALL                             R5 1 1
       41 GETTABLEKS                       R6 R3 K12 ["ContextServices"]
       43 GETTABLEKS                       R7 R6 K13 ["withContext"]
       45 GETTABLEKS                       R8 R2 K14 ["PureComponent"]
       47 LOADK                            R10 K15 ["SearchBar"]
       48 NAMECALL                         R8 R8 K16 ["extend"]
       50 CALL                             R8 2 1
       51 DUPCLOSURE                       R9 K17 [PROTO_5]
       52 SETTABLEKS                       R9 R8 K18 ["init"]
       54 DUPCLOSURE                       R9 K19 [PROTO_6]
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R5
       58 SETTABLEKS                       R9 R8 K20 ["render"]
       60 MOVE                             R9 R7
       61 DUPTABLE                         R10 K22 [{"Stylizer"}]
       62 GETTABLEKS                       R11 R6 K21 ["Stylizer"]
       64 SETTABLEKS                       R11 R10 K21 ["Stylizer"]
       66 CALL                             R9 1 1
       67 MOVE                             R10 R8
       68 CALL                             R9 1 1
       69 MOVE                             R8 R9
       70 RETURN                           R8 1
