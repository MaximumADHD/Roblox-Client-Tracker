PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Height"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["LayoutOrder"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["Name"]
       12 GETTABLEKS                       R4 R0 K0 ["props"]
       14 GETTABLEKS                       R4 R4 K4 ["Subscribers"]
       16 GETTABLEKS                       R5 R0 K0 ["props"]
       18 GETTABLEKS                       R5 R5 K5 ["Id"]
       20 GETTABLEKS                       R6 R0 K0 ["props"]
       22 GETTABLEKS                       R6 R6 K6 ["CreationDate"]
       24 GETTABLEKS                       R7 R0 K0 ["props"]
       26 GETTABLEKS                       R7 R7 K7 ["OnEditButtonActivated"]
       28 GETTABLEKS                       R8 R0 K0 ["props"]
       30 GETTABLEKS                       R8 R8 K8 ["Stylizer"]
       32 GETTABLEKS                       R9 R0 K0 ["props"]
       34 GETTABLEKS                       R9 R9 K9 ["Localization"]
       36 GETUPVAL                         R10 0
       37 GETTABLEKS                       R10 R10 K10 ["new"]
       39 CALL                             R10 0 1
       40 GETUPVAL                         R11 1
       41 GETTABLEKS                       R11 R11 K11 ["createElement"]
       43 LOADK                            R12 K12 ["ImageLabel"]
       44 DUPTABLE                         R13 K22 [{["Size"], ["LayoutOrder"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageTransparency"] = 0, ["ImageColor3"], ["ScaleType"], ["SliceCenter"]}]
       45 GETIMPORT                        R14 K24 [UDim2.new]
       47 LOADN                            R15 1
       48 LOADN                            R16 0
       49 LOADN                            R17 0
       50 MOVE                             R18 R1
       51 CALL                             R14 4 1
       52 SETTABLEKS                       R14 R13 K13 ["Size"]
       54 SETTABLEKS                       R2 R13 K2 ["LayoutOrder"]
       56 GETUPVAL                         R14 2
       57 GETTABLEKS                       R14 R14 K25 ["ROUNDED_BACKGROUND_IMAGE"]
       59 SETTABLEKS                       R14 R13 K16 ["Image"]
       61 GETTABLEKS                       R14 R8 K26 ["table"]
       63 GETTABLEKS                       R14 R14 K27 ["item"]
       65 GETTABLEKS                       R14 R14 K28 ["background"]
       67 SETTABLEKS                       R14 R13 K19 ["ImageColor3"]
       69 GETIMPORT                        R14 K31 [Enum.ScaleType.Slice]
       71 SETTABLEKS                       R14 R13 K20 ["ScaleType"]
       73 GETUPVAL                         R14 2
       74 GETTABLEKS                       R14 R14 K32 ["ROUNDED_FRAME_SLICE"]
       76 SETTABLEKS                       R14 R13 K21 ["SliceCenter"]
       78 DUPTABLE                         R14 K35 [{"DetailsFrame", "ErrorIcon"}]
       79 GETUPVAL                         R15 1
       80 GETTABLEKS                       R15 R15 K11 ["createElement"]
       82 LOADK                            R16 K36 ["Frame"]
       83 DUPTABLE                         R17 K37 [{["BackgroundTransparency"] = 1, ["Size"]}]
       84 GETIMPORT                        R18 K39 [UDim2.fromScale]
       86 LOADN                            R19 1
       87 LOADN                            R20 1
       88 CALL                             R18 2 1
       89 SETTABLEKS                       R18 R17 K13 ["Size"]
       91 DUPTABLE                         R18 K47 [{"Padding", "Layout", "IdText", "NameText", "SubscribersText", "CreationDateText", "EditFrame"}]
       92 GETUPVAL                         R19 1
       93 GETTABLEKS                       R19 R19 K11 ["createElement"]
       95 LOADK                            R20 K48 ["UIPadding"]
       96 DUPTABLE                         R21 K51 [{"PaddingLeft", "PaddingRight"}]
       97 GETIMPORT                        R22 K53 [UDim.new]
       99 LOADN                            R23 0
      100 LOADN                            R24 4
      101 CALL                             R22 2 1
      102 SETTABLEKS                       R22 R21 K49 ["PaddingLeft"]
      104 GETIMPORT                        R22 K53 [UDim.new]
      106 LOADN                            R23 0
      107 LOADN                            R24 24
      108 CALL                             R22 2 1
      109 SETTABLEKS                       R22 R21 K50 ["PaddingRight"]
      111 CALL                             R19 2 1
      112 SETTABLEKS                       R19 R18 K40 ["Padding"]
      114 GETUPVAL                         R19 1
      115 GETTABLEKS                       R19 R19 K11 ["createElement"]
      117 LOADK                            R20 K54 ["UIListLayout"]
      118 DUPTABLE                         R21 K57 [{"SortOrder", "FillDirection"}]
      119 GETIMPORT                        R22 K58 [Enum.SortOrder.LayoutOrder]
      121 SETTABLEKS                       R22 R21 K55 ["SortOrder"]
      123 GETIMPORT                        R22 K60 [Enum.FillDirection.Horizontal]
      125 SETTABLEKS                       R22 R21 K56 ["FillDirection"]
      127 CALL                             R19 2 1
      128 SETTABLEKS                       R19 R18 K41 ["Layout"]
      130 GETUPVAL                         R19 1
      131 GETTABLEKS                       R19 R19 K11 ["createElement"]
      133 GETUPVAL                         R20 3
      134 DUPTABLE                         R21 K63 [{"Size", "Text", "LayoutOrder", "Alignment"}]
      135 GETIMPORT                        R22 K39 [UDim2.fromScale]
      137 LOADK                            R23 K64 [0.25]
      138 LOADN                            R24 1
      139 CALL                             R22 2 1
      140 SETTABLEKS                       R22 R21 K13 ["Size"]
      142 JUMPIFEQKN                       R5 K65 [-1] ; [+3]
      144 MOVE                             R22 R5
      145 JUMPIF                           R22 ; [+5]
      146 LOADK                            R24 K66 ["Monetization"]
      147 LOADK                            R25 K67 ["UnsavedDevProduct"]
      148 NAMECALL                         R22 R9 K68 ["getText"]
      150 CALL                             R22 3 1
      151 SETTABLEKS                       R22 R21 K61 ["Text"]
      153 NAMECALL                         R22 R10 K69 ["getNextOrder"]
      155 CALL                             R22 1 1
      156 SETTABLEKS                       R22 R21 K2 ["LayoutOrder"]
      158 GETIMPORT                        R22 K72 [Enum.TextXAlignment.Left]
      160 SETTABLEKS                       R22 R21 K62 ["Alignment"]
      162 CALL                             R19 2 1
      163 SETTABLEKS                       R19 R18 K42 ["IdText"]
      165 GETUPVAL                         R19 1
      166 GETTABLEKS                       R19 R19 K11 ["createElement"]
      168 GETUPVAL                         R20 3
      169 DUPTABLE                         R21 K63 [{"Size", "Text", "LayoutOrder", "Alignment"}]
      170 GETIMPORT                        R22 K39 [UDim2.fromScale]
      172 LOADK                            R23 K64 [0.25]
      173 LOADN                            R24 1
      174 CALL                             R22 2 1
      175 SETTABLEKS                       R22 R21 K13 ["Size"]
      177 SETTABLEKS                       R3 R21 K61 ["Text"]
      179 NAMECALL                         R22 R10 K69 ["getNextOrder"]
      181 CALL                             R22 1 1
      182 SETTABLEKS                       R22 R21 K2 ["LayoutOrder"]
      184 GETIMPORT                        R22 K72 [Enum.TextXAlignment.Left]
      186 SETTABLEKS                       R22 R21 K62 ["Alignment"]
      188 CALL                             R19 2 1
      189 SETTABLEKS                       R19 R18 K43 ["NameText"]
      191 GETUPVAL                         R19 1
      192 GETTABLEKS                       R19 R19 K11 ["createElement"]
      194 GETUPVAL                         R20 3
      195 DUPTABLE                         R21 K63 [{"Size", "Text", "LayoutOrder", "Alignment"}]
      196 GETIMPORT                        R22 K39 [UDim2.fromScale]
      198 LOADK                            R23 K73 [0.2]
      199 LOADN                            R24 1
      200 CALL                             R22 2 1
      201 SETTABLEKS                       R22 R21 K13 ["Size"]
      203 GETUPVAL                         R22 4
      204 MOVE                             R23 R4
      205 CALL                             R22 1 1
      206 SETTABLEKS                       R22 R21 K61 ["Text"]
      208 NAMECALL                         R22 R10 K69 ["getNextOrder"]
      210 CALL                             R22 1 1
      211 SETTABLEKS                       R22 R21 K2 ["LayoutOrder"]
      213 GETIMPORT                        R22 K72 [Enum.TextXAlignment.Left]
      215 SETTABLEKS                       R22 R21 K62 ["Alignment"]
      217 CALL                             R19 2 1
      218 SETTABLEKS                       R19 R18 K44 ["SubscribersText"]
      220 GETUPVAL                         R19 1
      221 GETTABLEKS                       R19 R19 K11 ["createElement"]
      223 GETUPVAL                         R20 3
      224 DUPTABLE                         R21 K63 [{"Size", "Text", "LayoutOrder", "Alignment"}]
      225 GETIMPORT                        R22 K39 [UDim2.fromScale]
      227 LOADK                            R23 K73 [0.2]
      228 LOADN                            R24 1
      229 CALL                             R22 2 1
      230 SETTABLEKS                       R22 R21 K13 ["Size"]
      232 LOADN                            R24 0
      233 LOADN                            R25 10
      234 NAMECALL                         R22 R6 K74 ["sub"]
      236 CALL                             R22 3 1
      237 SETTABLEKS                       R22 R21 K61 ["Text"]
      239 NAMECALL                         R22 R10 K69 ["getNextOrder"]
      241 CALL                             R22 1 1
      242 SETTABLEKS                       R22 R21 K2 ["LayoutOrder"]
      244 GETIMPORT                        R22 K72 [Enum.TextXAlignment.Left]
      246 SETTABLEKS                       R22 R21 K62 ["Alignment"]
      248 CALL                             R19 2 1
      249 SETTABLEKS                       R19 R18 K45 ["CreationDateText"]
      251 GETUPVAL                         R19 1
      252 GETTABLEKS                       R19 R19 K11 ["createElement"]
      254 LOADK                            R20 K36 ["Frame"]
      255 DUPTABLE                         R21 K75 [{["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"]}]
      256 GETIMPORT                        R22 K39 [UDim2.fromScale]
      258 LOADK                            R23 K76 [0.1]
      259 LOADN                            R24 1
      260 CALL                             R22 2 1
      261 SETTABLEKS                       R22 R21 K13 ["Size"]
      263 NAMECALL                         R22 R10 K69 ["getNextOrder"]
      265 CALL                             R22 1 1
      266 SETTABLEKS                       R22 R21 K2 ["LayoutOrder"]
      268 DUPTABLE                         R22 K78 [{"Button"}]
      269 GETUPVAL                         R23 1
      270 GETTABLEKS                       R23 R23 K11 ["createElement"]
      272 LOADK                            R24 K79 ["ImageButton"]
      273 NEWTABLE                         R25 8 0
      275 LOADN                            R26 1
      276 SETTABLEKS                       R26 R25 K14 ["BackgroundTransparency"]
      278 GETIMPORT                        R26 K81 [UDim2.fromOffset]
      280 GETTABLEKS                       R27 R8 K26 ["table"]
      282 GETTABLEKS                       R27 R27 K82 ["menu"]
      284 GETTABLEKS                       R27 R27 K83 ["buttonSize"]
      286 GETTABLEKS                       R28 R8 K26 ["table"]
      288 GETTABLEKS                       R28 R28 K82 ["menu"]
      290 GETTABLEKS                       R28 R28 K83 ["buttonSize"]
      292 CALL                             R26 2 1
      293 SETTABLEKS                       R26 R25 K13 ["Size"]
      295 GETIMPORT                        R26 K85 [Vector2.new]
      297 LOADN                            R27 1
      298 LOADK                            R28 K86 [0.5]
      299 CALL                             R26 2 1
      300 SETTABLEKS                       R26 R25 K87 ["AnchorPoint"]
      302 GETIMPORT                        R26 K39 [UDim2.fromScale]
      304 LOADN                            R27 1
      305 LOADK                            R28 K86 [0.5]
      306 CALL                             R26 2 1
      307 SETTABLEKS                       R26 R25 K88 ["Position"]
      309 GETUPVAL                         R26 1
      310 GETTABLEKS                       R26 R26 K89 ["Event"]
      312 GETTABLEKS                       R26 R26 K90 ["Activated"]
      314 SETTABLE                         R7 R25 R26
      315 NEWTABLE                         R26 1 1
      317 GETUPVAL                         R28 1
      318 GETTABLEKS                       R28 R28 K11 ["createElement"]
      320 GETUPVAL                         R29 5
      321 GETUPVAL                         R30 6
      322 GETTABLEKS                       R30 R30 K91 ["Dictionary"]
      324 GETTABLEKS                       R30 R30 K92 ["join"]
      326 GETTABLEKS                       R31 R8 K93 ["fontStyle"]
      328 GETTABLEKS                       R31 R31 K94 ["Normal"]
      330 DUPTABLE                         R32 K98 [{["Position"], ["AnchorPoint"], ["Text"] = "...", ["Font"], ["BackgroundTransparency"] = 1, ["width"]}]
      331 GETIMPORT                        R33 K39 [UDim2.fromScale]
      333 LOADK                            R34 K86 [0.5]
      334 LOADK                            R35 K86 [0.5]
      335 CALL                             R33 2 1
      336 SETTABLEKS                       R33 R32 K88 ["Position"]
      338 GETIMPORT                        R33 K85 [Vector2.new]
      340 LOADK                            R34 K86 [0.5]
      341 LOADK                            R35 K86 [0.5]
      342 CALL                             R33 2 1
      343 SETTABLEKS                       R33 R32 K87 ["AnchorPoint"]
      345 GETIMPORT                        R33 K100 [Enum.Font.SourceSansBold]
      347 SETTABLEKS                       R33 R32 K96 ["Font"]
      349 GETTABLEKS                       R33 R8 K26 ["table"]
      351 GETTABLEKS                       R33 R33 K82 ["menu"]
      353 GETTABLEKS                       R33 R33 K83 ["buttonSize"]
      355 SETTABLEKS                       R33 R32 K97 ["width"]
      357 CALL                             R30 2 -1
      358 CALL                             R28 -1 1
      359 SETTABLEKS                       R28 R26 K101 ["Dots"]
      361 GETUPVAL                         R27 1
      362 GETTABLEKS                       R27 R27 K11 ["createElement"]
      364 GETUPVAL                         R28 7
      365 DUPTABLE                         R29 K104 [{["Cursor"] = "PointingHand"}]
      366 CALL                             R27 2 -1
      367 SETLIST                          R26 R27 -1 [1]
      369 CALL                             R23 3 1
      370 SETTABLEKS                       R23 R22 K77 ["Button"]
      372 CALL                             R19 3 1
      373 SETTABLEKS                       R19 R18 K46 ["EditFrame"]
      375 CALL                             R15 3 1
      376 SETTABLEKS                       R15 R14 K33 ["DetailsFrame"]
      378 GETTABLEKS                       R15 R0 K0 ["props"]
      380 GETTABLEKS                       R15 R15 K105 ["HasError"]
      382 JUMPIFNOT                        R15 ; [+34]
      383 GETUPVAL                         R15 1
      384 GETTABLEKS                       R15 R15 K11 ["createElement"]
      386 LOADK                            R16 K79 ["ImageButton"]
      387 DUPTABLE                         R17 K106 [{["BackgroundTransparency"] = 1, ["Image"], ["Size"], ["Position"], ["AnchorPoint"]}]
      388 GETUPVAL                         R18 2
      389 GETTABLEKS                       R18 R18 K107 ["ERROR_IMAGE"]
      391 SETTABLEKS                       R18 R17 K16 ["Image"]
      393 GETIMPORT                        R18 K81 [UDim2.fromOffset]
      395 LOADN                            R19 16
      396 LOADN                            R20 16
      397 CALL                             R18 2 1
      398 SETTABLEKS                       R18 R17 K13 ["Size"]
      400 GETIMPORT                        R18 K24 [UDim2.new]
      402 LOADN                            R19 1
      403 LOADN                            R20 -16
      404 LOADN                            R21 0
      405 LOADN                            R22 16
      406 CALL                             R18 4 1
      407 SETTABLEKS                       R18 R17 K88 ["Position"]
      409 GETIMPORT                        R18 K85 [Vector2.new]
      411 LOADK                            R19 K86 [0.5]
      412 LOADK                            R20 K86 [0.5]
      413 CALL                             R18 2 1
      414 SETTABLEKS                       R18 R17 K87 ["AnchorPoint"]
      416 CALL                             R15 2 1
      417 SETTABLEKS                       R15 R14 K34 ["ErrorIcon"]
      419 CALL                             R11 3 -1
      420 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["FitFrame"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K1 [script]
       20 GETTABLEKS                       R2 R2 K2 ["Parent"]
       22 GETTABLEKS                       R2 R2 K2 ["Parent"]
       24 GETIMPORT                        R3 K4 [require]
       26 GETTABLEKS                       R4 R0 K5 ["Packages"]
       28 GETTABLEKS                       R4 R4 K7 ["Roact"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K4 [require]
       33 GETTABLEKS                       R5 R0 K5 ["Packages"]
       35 GETTABLEKS                       R5 R5 K8 ["Cryo"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K4 [require]
       40 GETTABLEKS                       R6 R0 K9 ["Src"]
       42 GETTABLEKS                       R6 R6 K10 ["Util"]
       44 GETTABLEKS                       R6 R6 K11 ["DEPRECATED_Constants"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K4 [require]
       49 GETTABLEKS                       R7 R2 K10 ["Util"]
       51 GETTABLEKS                       R7 R7 K12 ["numberWithCommas"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K4 [require]
       56 GETIMPORT                        R8 K1 [script]
       58 GETTABLEKS                       R8 R8 K2 ["Parent"]
       60 GETTABLEKS                       R8 R8 K13 ["DevSubListItemText"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K4 [require]
       65 GETTABLEKS                       R9 R0 K5 ["Packages"]
       67 GETTABLEKS                       R9 R9 K14 ["Framework"]
       69 CALL                             R8 1 1
       70 GETTABLEKS                       R9 R8 K15 ["ContextServices"]
       72 GETTABLEKS                       R10 R9 K16 ["withContext"]
       74 GETTABLEKS                       R11 R8 K10 ["Util"]
       76 GETTABLEKS                       R12 R1 K17 ["FitTextLabel"]
       78 GETTABLEKS                       R13 R11 K18 ["LayoutOrderIterator"]
       80 GETTABLEKS                       R14 R8 K19 ["UI"]
       82 GETTABLEKS                       R15 R14 K20 ["HoverArea"]
       84 GETTABLEKS                       R16 R3 K21 ["Component"]
       86 LOADK                            R18 K22 ["DeveloperSubscriptionListItem"]
       87 NAMECALL                         R16 R16 K23 ["extend"]
       89 CALL                             R16 2 1
       90 DUPCLOSURE                       R17 K24 [PROTO_0]
       91 CAPTURE                          VAL R13
       92 CAPTURE                          VAL R3
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R7
       95 CAPTURE                          VAL R6
       96 CAPTURE                          VAL R12
       97 CAPTURE                          VAL R4
       98 CAPTURE                          VAL R15
       99 SETTABLEKS                       R17 R16 K25 ["render"]
      101 MOVE                             R17 R10
      102 DUPTABLE                         R18 K28 [{"Stylizer", "Localization"}]
      103 GETTABLEKS                       R19 R9 K26 ["Stylizer"]
      105 SETTABLEKS                       R19 R18 K26 ["Stylizer"]
      107 GETTABLEKS                       R19 R9 K27 ["Localization"]
      109 SETTABLEKS                       R19 R18 K27 ["Localization"]
      111 CALL                             R17 1 1
      112 MOVE                             R18 R16
      113 CALL                             R17 1 1
      114 MOVE                             R16 R17
      115 RETURN                           R16 1
