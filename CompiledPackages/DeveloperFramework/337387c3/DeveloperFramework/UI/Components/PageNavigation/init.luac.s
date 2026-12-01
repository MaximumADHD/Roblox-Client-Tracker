PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pageChange"]
        3 LOADN                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pageChange"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K2 ["props"]
        6 GETTABLEKS                       R2 R2 K3 ["PageIndex"]
        8 ADDK                             R1 R2 K1 [1]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pageChange"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["props"]
        6 GETTABLEKS                       R1 R1 K2 ["PageCount"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pageChange"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K2 ["props"]
        6 GETTABLEKS                       R2 R2 K3 ["PageIndex"]
        8 SUBK                             R1 R2 K1 [1]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_4:
        0 FASTCALL1                        TONUMBER R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K2 [tonumber]
        4 CALL                             R2 1 1
        5 ORK                              R1 R2 K0 [1]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K3 ["pageChange"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_5:
        0 LOADN                            R3 1
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["props"]
        4 GETTABLEKS                       R4 R4 K1 ["PageCount"]
        6 FASTCALL3                        MATH_CLAMP R0 R3 R4
        8 MOVE                             R2 R0
        9 GETIMPORT                        R1 K4 [math.clamp]
       11 CALL                             R1 3 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["props"]
       15 GETTABLEKS                       R2 R2 K5 ["PageIndex"]
       17 JUMPIFEQ                         R1 R2 ; [+8]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K0 ["props"]
       22 GETTABLEKS                       R2 R2 K6 ["OnPageChange"]
       24 MOVE                             R3 R1
       25 CALL                             R2 1 0
       26 RETURN                           R0 0

PROTO_6:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["firstPage"]
        4 NEWCLOSURE                       R1 P1
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R1 R0 K1 ["nextPage"]
        8 NEWCLOSURE                       R1 P2
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R1 R0 K2 ["lastPage"]
       12 NEWCLOSURE                       R1 P3
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R1 R0 K3 ["prevPage"]
       16 NEWCLOSURE                       R1 P4
       17 CAPTURE                          VAL R0
       18 SETTABLEKS                       R1 R0 K4 ["textChanged"]
       20 NEWCLOSURE                       R1 P5
       21 CAPTURE                          VAL R0
       22 SETTABLEKS                       R1 R0 K5 ["pageChange"]
       24 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["PageIndex"]
        6 GETTABLEKS                       R4 R0 K0 ["props"]
        8 GETTABLEKS                       R4 R4 K3 ["Localization"]
       10 JUMPIFNOTEQKN                    R3 K4 [1] ; [+5]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K5 ["Disabled"]
       15 JUMPIF                           R5 ; [+1]
       16 LOADNIL                          R5
       17 GETTABLEKS                       R7 R1 K6 ["PageCount"]
       19 JUMPIFNOTLE                      R7 R3 ; [+5]
       21 GETUPVAL                         R6 0
       22 GETTABLEKS                       R6 R6 K5 ["Disabled"]
       24 JUMPIF                           R6 ; [+1]
       25 LOADNIL                          R6
       26 GETUPVAL                         R7 1
       27 GETTABLEKS                       R7 R7 K7 ["createElement"]
       29 GETUPVAL                         R8 2
       30 DUPTABLE                         R9 K12 [{"Padding", "AutomaticSize", "Layout", "Spacing"}]
       31 GETTABLEKS                       R10 R2 K8 ["Padding"]
       33 SETTABLEKS                       R10 R9 K8 ["Padding"]
       35 GETIMPORT                        R10 K15 [Enum.AutomaticSize.XY]
       37 SETTABLEKS                       R10 R9 K9 ["AutomaticSize"]
       39 GETIMPORT                        R10 K18 [Enum.FillDirection.Horizontal]
       41 SETTABLEKS                       R10 R9 K10 ["Layout"]
       43 GETTABLEKS                       R10 R2 K11 ["Spacing"]
       45 SETTABLEKS                       R10 R9 K11 ["Spacing"]
       47 DUPTABLE                         R10 K24 [{"First", "Prev", "Page", "PageIndex", "PageCount", "Next", "Last"}]
       48 GETUPVAL                         R11 1
       49 GETTABLEKS                       R11 R11 K7 ["createElement"]
       51 GETUPVAL                         R12 3
       52 DUPTABLE                         R13 K31 [{["StyleModifier"], ["Style"] = "RoundSubtle", ["Size"], ["LayoutOrder"] = 1, ["OnClick"]}]
       53 SETTABLEKS                       R5 R13 K25 ["StyleModifier"]
       55 GETIMPORT                        R14 K34 [UDim2.fromOffset]
       57 GETTABLEKS                       R15 R2 K35 ["ButtonSize"]
       59 GETTABLEKS                       R16 R2 K35 ["ButtonSize"]
       61 CALL                             R14 2 1
       62 SETTABLEKS                       R14 R13 K28 ["Size"]
       64 GETTABLEKS                       R14 R0 K36 ["firstPage"]
       66 SETTABLEKS                       R14 R13 K30 ["OnClick"]
       68 DUPTABLE                         R14 K39 [{"Tooltip", "Icon"}]
       69 GETUPVAL                         R15 1
       70 GETTABLEKS                       R15 R15 K7 ["createElement"]
       72 GETUPVAL                         R16 4
       73 DUPTABLE                         R17 K41 [{"Text"}]
       74 GETUPVAL                         R20 5
       75 LOADK                            R21 K42 ["PageNavigation"]
       76 LOADK                            R22 K43 ["FirstPage"]
       77 NAMECALL                         R18 R4 K44 ["getProjectText"]
       79 CALL                             R18 4 1
       80 SETTABLEKS                       R18 R17 K40 ["Text"]
       82 CALL                             R15 2 1
       83 SETTABLEKS                       R15 R14 K37 ["Tooltip"]
       85 GETUPVAL                         R15 1
       86 GETTABLEKS                       R15 R15 K7 ["createElement"]
       88 GETUPVAL                         R16 6
       89 DUPTABLE                         R17 K50 [{["Size"], ["Position"], ["AnchorPoint"], ["ImageColor3"], ["Image"] = "rbxasset://textures/DeveloperFramework/PageNavigation/button_control_start.png"}]
       90 GETIMPORT                        R18 K34 [UDim2.fromOffset]
       92 GETTABLEKS                       R19 R2 K51 ["IconSize"]
       94 GETTABLEKS                       R20 R2 K51 ["IconSize"]
       96 CALL                             R18 2 1
       97 SETTABLEKS                       R18 R17 K28 ["Size"]
       99 GETIMPORT                        R18 K53 [UDim2.fromScale]
      101 LOADK                            R19 K54 [0.5]
      102 LOADK                            R20 K54 [0.5]
      103 CALL                             R18 2 1
      104 SETTABLEKS                       R18 R17 K45 ["Position"]
      106 GETIMPORT                        R18 K57 [Vector2.new]
      108 LOADK                            R19 K54 [0.5]
      109 LOADK                            R20 K54 [0.5]
      110 CALL                             R18 2 1
      111 SETTABLEKS                       R18 R17 K46 ["AnchorPoint"]
      113 GETTABLEKS                       R18 R2 K58 ["IconColor"]
      115 SETTABLEKS                       R18 R17 K47 ["ImageColor3"]
      117 CALL                             R15 2 1
      118 SETTABLEKS                       R15 R14 K38 ["Icon"]
      120 CALL                             R11 3 1
      121 SETTABLEKS                       R11 R10 K19 ["First"]
      123 GETUPVAL                         R11 1
      124 GETTABLEKS                       R11 R11 K7 ["createElement"]
      126 GETUPVAL                         R12 3
      127 DUPTABLE                         R13 K60 [{["StyleModifier"], ["Style"] = "RoundSubtle", ["Size"], ["LayoutOrder"] = 2, ["OnClick"]}]
      128 SETTABLEKS                       R5 R13 K25 ["StyleModifier"]
      130 GETIMPORT                        R14 K34 [UDim2.fromOffset]
      132 GETTABLEKS                       R15 R2 K35 ["ButtonSize"]
      134 GETTABLEKS                       R16 R2 K35 ["ButtonSize"]
      136 CALL                             R14 2 1
      137 SETTABLEKS                       R14 R13 K28 ["Size"]
      139 GETTABLEKS                       R14 R0 K61 ["prevPage"]
      141 SETTABLEKS                       R14 R13 K30 ["OnClick"]
      143 DUPTABLE                         R14 K39 [{"Tooltip", "Icon"}]
      144 GETUPVAL                         R15 1
      145 GETTABLEKS                       R15 R15 K7 ["createElement"]
      147 GETUPVAL                         R16 4
      148 DUPTABLE                         R17 K41 [{"Text"}]
      149 GETUPVAL                         R20 5
      150 LOADK                            R21 K42 ["PageNavigation"]
      151 LOADK                            R22 K62 ["PreviousPage"]
      152 NAMECALL                         R18 R4 K44 ["getProjectText"]
      154 CALL                             R18 4 1
      155 SETTABLEKS                       R18 R17 K40 ["Text"]
      157 CALL                             R15 2 1
      158 SETTABLEKS                       R15 R14 K37 ["Tooltip"]
      160 GETUPVAL                         R15 1
      161 GETTABLEKS                       R15 R15 K7 ["createElement"]
      163 GETUPVAL                         R16 6
      164 DUPTABLE                         R17 K64 [{["Size"], ["Position"], ["AnchorPoint"], ["ImageColor3"], ["Image"] = "rbxasset://textures/DeveloperFramework/PageNavigation/button_control_previous.png"}]
      165 GETIMPORT                        R18 K34 [UDim2.fromOffset]
      167 GETTABLEKS                       R19 R2 K51 ["IconSize"]
      169 GETTABLEKS                       R20 R2 K51 ["IconSize"]
      171 CALL                             R18 2 1
      172 SETTABLEKS                       R18 R17 K28 ["Size"]
      174 GETIMPORT                        R18 K53 [UDim2.fromScale]
      176 LOADK                            R19 K54 [0.5]
      177 LOADK                            R20 K54 [0.5]
      178 CALL                             R18 2 1
      179 SETTABLEKS                       R18 R17 K45 ["Position"]
      181 GETIMPORT                        R18 K57 [Vector2.new]
      183 LOADK                            R19 K54 [0.5]
      184 LOADK                            R20 K54 [0.5]
      185 CALL                             R18 2 1
      186 SETTABLEKS                       R18 R17 K46 ["AnchorPoint"]
      188 GETTABLEKS                       R18 R2 K58 ["IconColor"]
      190 SETTABLEKS                       R18 R17 K47 ["ImageColor3"]
      192 CALL                             R15 2 1
      193 SETTABLEKS                       R15 R14 K38 ["Icon"]
      195 CALL                             R11 3 1
      196 SETTABLEKS                       R11 R10 K20 ["Prev"]
      198 GETUPVAL                         R11 1
      199 GETTABLEKS                       R11 R11 K7 ["createElement"]
      201 GETUPVAL                         R12 7
      202 DUPTABLE                         R13 K66 [{["Text"] = "Page", ["LayoutOrder"] = 3, ["AutomaticSize"]}]
      203 GETIMPORT                        R14 K15 [Enum.AutomaticSize.XY]
      205 SETTABLEKS                       R14 R13 K9 ["AutomaticSize"]
      207 CALL                             R11 2 1
      208 SETTABLEKS                       R11 R10 K21 ["Page"]
      210 GETUPVAL                         R11 1
      211 GETTABLEKS                       R11 R11 K7 ["createElement"]
      213 GETUPVAL                         R12 8
      214 DUPTABLE                         R13 K70 [{["LayoutOrder"] = 4, ["Text"], ["OnTextChanged"], ["Style"] = "RoundedBorder", ["Size"]}]
      215 GETTABLEKS                       R15 R1 K2 ["PageIndex"]
      217 FASTCALL1                        TOSTRING R15 ; [+2]
      218 GETIMPORT                        R14 K72 [tostring]
      220 CALL                             R14 1 1
      221 SETTABLEKS                       R14 R13 K40 ["Text"]
      223 GETTABLEKS                       R14 R0 K73 ["textChanged"]
      225 SETTABLEKS                       R14 R13 K68 ["OnTextChanged"]
      227 GETIMPORT                        R14 K34 [UDim2.fromOffset]
      229 GETTABLEKS                       R15 R2 K74 ["InputWidth"]
      231 GETTABLEKS                       R16 R2 K35 ["ButtonSize"]
      233 CALL                             R14 2 1
      234 SETTABLEKS                       R14 R13 K28 ["Size"]
      236 CALL                             R11 2 1
      237 SETTABLEKS                       R11 R10 K2 ["PageIndex"]
      239 GETUPVAL                         R11 1
      240 GETTABLEKS                       R11 R11 K7 ["createElement"]
      242 GETUPVAL                         R12 7
      243 DUPTABLE                         R13 K76 [{["LayoutOrder"] = 5, ["Text"], ["AutomaticSize"]}]
      244 GETUPVAL                         R16 5
      245 LOADK                            R17 K42 ["PageNavigation"]
      246 LOADK                            R18 K6 ["PageCount"]
      247 DUPTABLE                         R19 K78 [{"count"}]
      248 GETTABLEKS                       R20 R1 K6 ["PageCount"]
      250 SETTABLEKS                       R20 R19 K77 ["count"]
      252 NAMECALL                         R14 R4 K44 ["getProjectText"]
      254 CALL                             R14 5 1
      255 SETTABLEKS                       R14 R13 K40 ["Text"]
      257 GETIMPORT                        R14 K15 [Enum.AutomaticSize.XY]
      259 SETTABLEKS                       R14 R13 K9 ["AutomaticSize"]
      261 CALL                             R11 2 1
      262 SETTABLEKS                       R11 R10 K6 ["PageCount"]
      264 GETUPVAL                         R11 1
      265 GETTABLEKS                       R11 R11 K7 ["createElement"]
      267 GETUPVAL                         R12 3
      268 DUPTABLE                         R13 K80 [{["StyleModifier"], ["Style"] = "RoundSubtle", ["Size"], ["LayoutOrder"] = 6, ["OnClick"]}]
      269 SETTABLEKS                       R6 R13 K25 ["StyleModifier"]
      271 GETIMPORT                        R14 K34 [UDim2.fromOffset]
      273 GETTABLEKS                       R15 R2 K35 ["ButtonSize"]
      275 GETTABLEKS                       R16 R2 K35 ["ButtonSize"]
      277 CALL                             R14 2 1
      278 SETTABLEKS                       R14 R13 K28 ["Size"]
      280 GETTABLEKS                       R14 R0 K81 ["nextPage"]
      282 SETTABLEKS                       R14 R13 K30 ["OnClick"]
      284 DUPTABLE                         R14 K39 [{"Tooltip", "Icon"}]
      285 GETUPVAL                         R15 1
      286 GETTABLEKS                       R15 R15 K7 ["createElement"]
      288 GETUPVAL                         R16 4
      289 DUPTABLE                         R17 K41 [{"Text"}]
      290 GETUPVAL                         R20 5
      291 LOADK                            R21 K42 ["PageNavigation"]
      292 LOADK                            R22 K82 ["NextPage"]
      293 NAMECALL                         R18 R4 K44 ["getProjectText"]
      295 CALL                             R18 4 1
      296 SETTABLEKS                       R18 R17 K40 ["Text"]
      298 CALL                             R15 2 1
      299 SETTABLEKS                       R15 R14 K37 ["Tooltip"]
      301 GETUPVAL                         R15 1
      302 GETTABLEKS                       R15 R15 K7 ["createElement"]
      304 GETUPVAL                         R16 6
      305 DUPTABLE                         R17 K84 [{["Size"], ["Position"], ["AnchorPoint"], ["ImageColor3"], ["Image"] = "rbxasset://textures/DeveloperFramework/PageNavigation/button_control_next.png"}]
      306 GETIMPORT                        R18 K34 [UDim2.fromOffset]
      308 GETTABLEKS                       R19 R2 K51 ["IconSize"]
      310 GETTABLEKS                       R20 R2 K51 ["IconSize"]
      312 CALL                             R18 2 1
      313 SETTABLEKS                       R18 R17 K28 ["Size"]
      315 GETIMPORT                        R18 K53 [UDim2.fromScale]
      317 LOADK                            R19 K54 [0.5]
      318 LOADK                            R20 K54 [0.5]
      319 CALL                             R18 2 1
      320 SETTABLEKS                       R18 R17 K45 ["Position"]
      322 GETIMPORT                        R18 K57 [Vector2.new]
      324 LOADK                            R19 K54 [0.5]
      325 LOADK                            R20 K54 [0.5]
      326 CALL                             R18 2 1
      327 SETTABLEKS                       R18 R17 K46 ["AnchorPoint"]
      329 GETTABLEKS                       R18 R2 K58 ["IconColor"]
      331 SETTABLEKS                       R18 R17 K47 ["ImageColor3"]
      333 CALL                             R15 2 1
      334 SETTABLEKS                       R15 R14 K38 ["Icon"]
      336 CALL                             R11 3 1
      337 SETTABLEKS                       R11 R10 K22 ["Next"]
      339 GETUPVAL                         R11 1
      340 GETTABLEKS                       R11 R11 K7 ["createElement"]
      342 GETUPVAL                         R12 3
      343 DUPTABLE                         R13 K86 [{["StyleModifier"], ["Style"] = "RoundSubtle", ["Size"], ["LayoutOrder"] = 7, ["OnClick"]}]
      344 SETTABLEKS                       R6 R13 K25 ["StyleModifier"]
      346 GETIMPORT                        R14 K34 [UDim2.fromOffset]
      348 GETTABLEKS                       R15 R2 K35 ["ButtonSize"]
      350 GETTABLEKS                       R16 R2 K35 ["ButtonSize"]
      352 CALL                             R14 2 1
      353 SETTABLEKS                       R14 R13 K28 ["Size"]
      355 GETTABLEKS                       R14 R0 K87 ["lastPage"]
      357 SETTABLEKS                       R14 R13 K30 ["OnClick"]
      359 DUPTABLE                         R14 K39 [{"Tooltip", "Icon"}]
      360 GETUPVAL                         R15 1
      361 GETTABLEKS                       R15 R15 K7 ["createElement"]
      363 GETUPVAL                         R16 4
      364 DUPTABLE                         R17 K41 [{"Text"}]
      365 GETUPVAL                         R20 5
      366 LOADK                            R21 K42 ["PageNavigation"]
      367 LOADK                            R22 K88 ["LastPage"]
      368 NAMECALL                         R18 R4 K44 ["getProjectText"]
      370 CALL                             R18 4 1
      371 SETTABLEKS                       R18 R17 K40 ["Text"]
      373 CALL                             R15 2 1
      374 SETTABLEKS                       R15 R14 K37 ["Tooltip"]
      376 GETUPVAL                         R15 1
      377 GETTABLEKS                       R15 R15 K7 ["createElement"]
      379 GETUPVAL                         R16 6
      380 DUPTABLE                         R17 K90 [{["Size"], ["Position"], ["AnchorPoint"], ["ImageColor3"], ["Image"] = "rbxasset://textures/DeveloperFramework/PageNavigation/button_control_end.png"}]
      381 GETIMPORT                        R18 K34 [UDim2.fromOffset]
      383 GETTABLEKS                       R19 R2 K51 ["IconSize"]
      385 GETTABLEKS                       R20 R2 K51 ["IconSize"]
      387 CALL                             R18 2 1
      388 SETTABLEKS                       R18 R17 K28 ["Size"]
      390 GETIMPORT                        R18 K53 [UDim2.fromScale]
      392 LOADK                            R19 K54 [0.5]
      393 LOADK                            R20 K54 [0.5]
      394 CALL                             R18 2 1
      395 SETTABLEKS                       R18 R17 K45 ["Position"]
      397 GETIMPORT                        R18 K57 [Vector2.new]
      399 LOADK                            R19 K54 [0.5]
      400 LOADK                            R20 K54 [0.5]
      401 CALL                             R18 2 1
      402 SETTABLEKS                       R18 R17 K46 ["AnchorPoint"]
      404 GETTABLEKS                       R18 R2 K58 ["IconColor"]
      406 SETTABLEKS                       R18 R17 K47 ["ImageColor3"]
      408 CALL                             R15 2 1
      409 SETTABLEKS                       R15 R14 K38 ["Icon"]
      411 CALL                             R11 3 1
      412 SETTABLEKS                       R11 R10 K23 ["Last"]
      414 CALL                             R7 3 -1
      415 RETURN                           R7 -1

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
       25 GETIMPORT                        R4 K6 [require]
       27 GETTABLEKS                       R5 R0 K10 ["Resources"]
       29 CALL                             R4 1 1
       30 GETTABLEKS                       R5 R4 K11 ["LOCALIZATION_PROJECT_NAME"]
       32 GETIMPORT                        R6 K6 [require]
       34 GETTABLEKS                       R7 R0 K2 ["UI"]
       36 GETTABLEKS                       R7 R7 K12 ["Components"]
       38 GETTABLEKS                       R7 R7 K13 ["Pane"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K6 [require]
       43 GETTABLEKS                       R8 R0 K2 ["UI"]
       45 GETTABLEKS                       R8 R8 K12 ["Components"]
       47 GETTABLEKS                       R8 R8 K14 ["DEPRECATED_Button"]
       49 CALL                             R7 1 1
       50 GETIMPORT                        R8 K6 [require]
       52 GETTABLEKS                       R9 R0 K2 ["UI"]
       54 GETTABLEKS                       R9 R9 K12 ["Components"]
       56 GETTABLEKS                       R9 R9 K15 ["Tooltip"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K6 [require]
       61 GETTABLEKS                       R10 R0 K2 ["UI"]
       63 GETTABLEKS                       R10 R10 K12 ["Components"]
       65 GETTABLEKS                       R10 R10 K16 ["Image"]
       67 CALL                             R9 1 1
       68 GETIMPORT                        R10 K6 [require]
       70 GETTABLEKS                       R11 R0 K2 ["UI"]
       72 GETTABLEKS                       R11 R11 K12 ["Components"]
       74 GETTABLEKS                       R11 R11 K17 ["DEPRECATED_TextInput"]
       76 CALL                             R10 1 1
       77 GETIMPORT                        R11 K6 [require]
       79 GETTABLEKS                       R12 R0 K2 ["UI"]
       81 GETTABLEKS                       R12 R12 K12 ["Components"]
       83 GETTABLEKS                       R12 R12 K18 ["TextLabel"]
       85 CALL                             R11 1 1
       86 GETIMPORT                        R12 K6 [require]
       88 GETTABLEKS                       R13 R0 K19 ["Util"]
       90 GETTABLEKS                       R13 R13 K20 ["StyleModifier"]
       92 CALL                             R12 1 1
       93 GETIMPORT                        R13 K6 [require]
       95 GETTABLEKS                       R14 R0 K19 ["Util"]
       97 GETTABLEKS                       R14 R14 K21 ["Typecheck"]
       99 CALL                             R13 1 1
      100 GETTABLEKS                       R14 R1 K22 ["PureComponent"]
      102 LOADK                            R16 K23 ["PageNavigation"]
      103 NAMECALL                         R14 R14 K24 ["extend"]
      105 CALL                             R14 2 1
      106 GETTABLEKS                       R15 R13 K25 ["wrap"]
      108 MOVE                             R16 R14
      109 GETIMPORT                        R17 K1 [script]
      111 CALL                             R15 2 0
      112 DUPCLOSURE                       R15 K26 [PROTO_6]
      113 SETTABLEKS                       R15 R14 K27 ["init"]
      115 DUPCLOSURE                       R15 K28 [PROTO_7]
      116 CAPTURE                          VAL R12
      117 CAPTURE                          VAL R1
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R7
      120 CAPTURE                          VAL R8
      121 CAPTURE                          VAL R5
      122 CAPTURE                          VAL R9
      123 CAPTURE                          VAL R11
      124 CAPTURE                          VAL R10
      125 SETTABLEKS                       R15 R14 K29 ["render"]
      127 MOVE                             R15 R3
      128 DUPTABLE                         R16 K32 [{"Localization", "Stylizer"}]
      129 GETTABLEKS                       R17 R2 K30 ["Localization"]
      131 SETTABLEKS                       R17 R16 K30 ["Localization"]
      133 GETTABLEKS                       R17 R2 K31 ["Stylizer"]
      135 SETTABLEKS                       R17 R16 K31 ["Stylizer"]
      137 CALL                             R15 1 1
      138 MOVE                             R16 R14
      139 CALL                             R15 1 1
      140 MOVE                             R14 R15
      141 RETURN                           R14 1
