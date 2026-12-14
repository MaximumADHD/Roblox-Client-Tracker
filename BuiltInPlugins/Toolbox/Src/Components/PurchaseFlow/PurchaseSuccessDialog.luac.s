PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["OnClose"]
        4 GETTABLEKS                       R3 R1 K2 ["Name"]
        6 GETTABLEKS                       R5 R1 K4 ["Balance"]
        8 ORK                              R4 R5 K3 ["---"]
        9 GETTABLEKS                       R5 R1 K5 ["IsFree"]
       11 GETTABLEKS                       R6 R0 K0 ["props"]
       13 GETTABLEKS                       R6 R6 K6 ["Stylizer"]
       15 GETUPVAL                         R7 0
       16 GETTABLEKS                       R8 R1 K7 ["Localization"]
       18 LOADK                            R10 K8 ["Purchase"]
       19 LOADK                            R11 K9 ["RobuxBalance"]
       20 NAMECALL                         R8 R8 K10 ["getText"]
       22 CALL                             R8 3 1
       23 GETUPVAL                         R9 1
       24 GETTABLEKS                       R9 R9 K11 ["FONT_SIZE_MEDIUM"]
       26 LOADNIL                          R10
       27 GETIMPORT                        R11 K14 [Vector2.new]
       29 LOADN                            R12 0
       30 LOADN                            R13 0
       31 CALL                             R11 2 -1
       32 CALL                             R7 -1 1
       33 GETTABLEKS                       R7 R7 K15 ["X"]
       35 JUMPIFNOT                        R5 ; [+8]
       36 GETTABLEKS                       R8 R1 K7 ["Localization"]
       38 LOADK                            R10 K8 ["Purchase"]
       39 LOADK                            R11 K16 ["FreeTitle"]
       40 NAMECALL                         R8 R8 K10 ["getText"]
       42 CALL                             R8 3 1
       43 JUMP                             ; [+7]
       44 GETTABLEKS                       R8 R1 K7 ["Localization"]
       46 LOADK                            R10 K8 ["Purchase"]
       47 LOADK                            R11 K17 ["BuyTitle"]
       48 NAMECALL                         R8 R8 K10 ["getText"]
       50 CALL                             R8 3 1
       51 JUMPIFNOT                        R5 ; [+8]
       52 GETTABLEKS                       R9 R1 K7 ["Localization"]
       54 LOADK                            R11 K8 ["Purchase"]
       55 LOADK                            R12 K18 ["FreeSuccessHeader"]
       56 NAMECALL                         R9 R9 K10 ["getText"]
       58 CALL                             R9 3 1
       59 JUMP                             ; [+7]
       60 GETTABLEKS                       R9 R1 K7 ["Localization"]
       62 LOADK                            R11 K8 ["Purchase"]
       63 LOADK                            R12 K19 ["SuccessHeader"]
       64 NAMECALL                         R9 R9 K10 ["getText"]
       66 CALL                             R9 3 1
       67 GETUPVAL                         R11 2
       68 CALL                             R11 0 1
       69 JUMPIFNOT                        R11 ; [+20]
       70 DUPTABLE                         R10 K22 [{"DialogComponent", "DialogUri"}]
       71 GETUPVAL                         R11 3
       72 SETTABLEKS                       R11 R10 K20 ["DialogComponent"]
       74 GETUPVAL                         R11 4
       75 GETTABLEKS                       R11 R11 K23 ["join"]
       77 GETTABLEKS                       R12 R1 K24 ["Plugin"]
       79 NAMECALL                         R12 R12 K25 ["get"]
       81 CALL                             R12 1 1
       82 NAMECALL                         R12 R12 K26 ["GetUri"]
       84 CALL                             R12 1 1
       85 DUPTABLE                         R13 K31 [{["Category"] = "Widget", ["ItemId"] = "Dialog/PurchaseSuccessDialog"}]
       86 CALL                             R11 2 1
       87 SETTABLEKS                       R11 R10 K21 ["DialogUri"]
       89 JUMP                             ; [+1]
       90 LOADNIL                          R10
       91 GETUPVAL                         R11 5
       92 GETTABLEKS                       R11 R11 K32 ["createElement"]
       94 GETUPVAL                         R12 6
       95 DUPTABLE                         R13 K39 [{"AutomaticSize", "Title", "MinContentSize", "Buttons", "OnButtonPressed", "OnClose", "MigrateToStudioFoundation"}]
       96 GETIMPORT                        R14 K42 [Enum.AutomaticSize.Y]
       98 SETTABLEKS                       R14 R13 K33 ["AutomaticSize"]
      100 SETTABLEKS                       R8 R13 K34 ["Title"]
      102 GETIMPORT                        R14 K14 [Vector2.new]
      104 GETUPVAL                         R15 7
      105 GETTABLEKS                       R15 R15 K43 ["PROMPT_SIZE"]
      107 GETTABLEKS                       R15 R15 K15 ["X"]
      109 GETTABLEKS                       R15 R15 K44 ["Offset"]
      111 GETUPVAL                         R17 7
      112 GETTABLEKS                       R17 R17 K45 ["DETAILS_SIZE"]
      114 GETTABLEKS                       R17 R17 K41 ["Y"]
      116 GETTABLEKS                       R17 R17 K44 ["Offset"]
      118 GETUPVAL                         R18 7
      119 GETTABLEKS                       R18 R18 K46 ["BALANCE_SIZE"]
      121 GETTABLEKS                       R18 R18 K41 ["Y"]
      123 GETTABLEKS                       R18 R18 K44 ["Offset"]
      125 ADD                              R16 R17 R18
      126 CALL                             R14 2 1
      127 SETTABLEKS                       R14 R13 K35 ["MinContentSize"]
      129 NEWTABLE                         R14 0 1
      131 DUPTABLE                         R15 K52 [{["Key"] = True, ["Text"], ["Style"] = "RoundPrimary"}]
      132 GETTABLEKS                       R16 R1 K7 ["Localization"]
      134 LOADK                            R18 K53 ["Common"]
      135 LOADK                            R19 K54 ["OK"]
      136 NAMECALL                         R16 R16 K10 ["getText"]
      138 CALL                             R16 3 1
      139 SETTABLEKS                       R16 R15 K49 ["Text"]
      141 SETLIST                          R14 R15 1 [1]
      143 SETTABLEKS                       R14 R13 K36 ["Buttons"]
      145 SETTABLEKS                       R2 R13 K37 ["OnButtonPressed"]
      147 SETTABLEKS                       R2 R13 K1 ["OnClose"]
      149 SETTABLEKS                       R10 R13 K38 ["MigrateToStudioFoundation"]
      151 DUPTABLE                         R14 K58 [{"UIListLayout", "Header", "Details", "Balance"}]
      152 GETUPVAL                         R15 5
      153 GETTABLEKS                       R15 R15 K32 ["createElement"]
      155 LOADK                            R16 K55 ["UIListLayout"]
      156 DUPTABLE                         R17 K61 [{"FillDirection", "SortOrder"}]
      157 GETIMPORT                        R18 K63 [Enum.FillDirection.Vertical]
      159 SETTABLEKS                       R18 R17 K59 ["FillDirection"]
      161 GETIMPORT                        R18 K65 [Enum.SortOrder.LayoutOrder]
      163 SETTABLEKS                       R18 R17 K60 ["SortOrder"]
      165 CALL                             R15 2 1
      166 SETTABLEKS                       R15 R14 K55 ["UIListLayout"]
      168 GETUPVAL                         R15 5
      169 GETTABLEKS                       R15 R15 K32 ["createElement"]
      171 LOADK                            R16 K66 ["TextLabel"]
      172 DUPTABLE                         R17 K74 [{["AutomaticSize"], ["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1, ["Text"], ["TextSize"], ["Font"], ["TextXAlignment"], ["TextColor3"]}]
      173 GETIMPORT                        R18 K42 [Enum.AutomaticSize.Y]
      175 SETTABLEKS                       R18 R17 K33 ["AutomaticSize"]
      177 GETUPVAL                         R18 7
      178 GETTABLEKS                       R18 R18 K75 ["HEADER_SIZE"]
      180 SETTABLEKS                       R18 R17 K67 ["Size"]
      182 SETTABLEKS                       R9 R17 K49 ["Text"]
      184 GETUPVAL                         R18 1
      185 GETTABLEKS                       R18 R18 K76 ["FONT_SIZE_TITLE"]
      187 SETTABLEKS                       R18 R17 K70 ["TextSize"]
      189 GETUPVAL                         R18 1
      190 GETTABLEKS                       R18 R18 K77 ["FONT_BOLD"]
      192 SETTABLEKS                       R18 R17 K71 ["Font"]
      194 GETIMPORT                        R18 K79 [Enum.TextXAlignment.Left]
      196 SETTABLEKS                       R18 R17 K72 ["TextXAlignment"]
      198 GETTABLEKS                       R18 R6 K80 ["purchaseDialog"]
      200 GETTABLEKS                       R18 R18 K81 ["promptText"]
      202 SETTABLEKS                       R18 R17 K73 ["TextColor3"]
      204 CALL                             R15 2 1
      205 SETTABLEKS                       R15 R14 K56 ["Header"]
      207 GETUPVAL                         R15 5
      208 GETTABLEKS                       R15 R15 K32 ["createElement"]
      210 LOADK                            R16 K66 ["TextLabel"]
      211 DUPTABLE                         R17 K87 [{["AutomaticSize"], ["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["Text"], ["TextSize"], ["Font"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"], ["TextWrapped"] = True}]
      212 GETIMPORT                        R18 K42 [Enum.AutomaticSize.Y]
      214 SETTABLEKS                       R18 R17 K33 ["AutomaticSize"]
      216 GETUPVAL                         R18 7
      217 GETTABLEKS                       R18 R18 K45 ["DETAILS_SIZE"]
      219 SETTABLEKS                       R18 R17 K67 ["Size"]
      221 GETUPVAL                         R18 7
      222 GETTABLEKS                       R18 R18 K88 ["DETAILS_POSITION"]
      224 SETTABLEKS                       R18 R17 K82 ["Position"]
      226 GETIMPORT                        R18 K14 [Vector2.new]
      228 LOADN                            R19 0
      229 LOADK                            R20 K89 [0.5]
      230 CALL                             R18 2 1
      231 SETTABLEKS                       R18 R17 K83 ["AnchorPoint"]
      233 GETTABLEKS                       R18 R1 K7 ["Localization"]
      235 LOADK                            R20 K8 ["Purchase"]
      236 LOADK                            R21 K90 ["SuccessDetails"]
      237 DUPTABLE                         R22 K92 [{"name"}]
      238 SETTABLEKS                       R3 R22 K91 ["name"]
      240 NAMECALL                         R18 R18 K10 ["getText"]
      242 CALL                             R18 4 1
      243 SETTABLEKS                       R18 R17 K49 ["Text"]
      245 GETUPVAL                         R18 1
      246 GETTABLEKS                       R18 R18 K93 ["FONT_SIZE_LARGE"]
      248 SETTABLEKS                       R18 R17 K70 ["TextSize"]
      250 GETUPVAL                         R18 1
      251 GETTABLEKS                       R18 R18 K94 ["FONT"]
      253 SETTABLEKS                       R18 R17 K71 ["Font"]
      255 GETIMPORT                        R18 K79 [Enum.TextXAlignment.Left]
      257 SETTABLEKS                       R18 R17 K72 ["TextXAlignment"]
      259 GETIMPORT                        R18 K96 [Enum.TextYAlignment.Top]
      261 SETTABLEKS                       R18 R17 K85 ["TextYAlignment"]
      263 GETTABLEKS                       R18 R6 K80 ["purchaseDialog"]
      265 GETTABLEKS                       R18 R18 K81 ["promptText"]
      267 SETTABLEKS                       R18 R17 K73 ["TextColor3"]
      269 CALL                             R15 2 1
      270 SETTABLEKS                       R15 R14 K57 ["Details"]
      272 GETUPVAL                         R15 5
      273 GETTABLEKS                       R15 R15 K32 ["createElement"]
      275 LOADK                            R16 K97 ["Frame"]
      276 DUPTABLE                         R17 K99 [{["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 3}]
      277 GETUPVAL                         R18 7
      278 GETTABLEKS                       R18 R18 K46 ["BALANCE_SIZE"]
      280 SETTABLEKS                       R18 R17 K67 ["Size"]
      282 GETIMPORT                        R18 K101 [UDim2.new]
      284 LOADN                            R19 0
      285 LOADN                            R20 0
      286 LOADN                            R21 1
      287 LOADN                            R22 10
      288 CALL                             R18 4 1
      289 SETTABLEKS                       R18 R17 K82 ["Position"]
      291 GETIMPORT                        R18 K14 [Vector2.new]
      293 LOADN                            R19 0
      294 LOADN                            R20 1
      295 CALL                             R18 2 1
      296 SETTABLEKS                       R18 R17 K83 ["AnchorPoint"]
      298 DUPTABLE                         R18 K105 [{"Layout", "Text", "Icon", "Robux"}]
      299 GETUPVAL                         R19 5
      300 GETTABLEKS                       R19 R19 K32 ["createElement"]
      302 LOADK                            R20 K55 ["UIListLayout"]
      303 DUPTABLE                         R21 K108 [{"SortOrder", "FillDirection", "VerticalAlignment", "Padding"}]
      304 GETIMPORT                        R22 K65 [Enum.SortOrder.LayoutOrder]
      306 SETTABLEKS                       R22 R21 K60 ["SortOrder"]
      308 GETIMPORT                        R22 K110 [Enum.FillDirection.Horizontal]
      310 SETTABLEKS                       R22 R21 K59 ["FillDirection"]
      312 GETIMPORT                        R22 K112 [Enum.VerticalAlignment.Center]
      314 SETTABLEKS                       R22 R21 K106 ["VerticalAlignment"]
      316 GETUPVAL                         R22 7
      317 GETTABLEKS                       R22 R22 K113 ["BALANCE_PADDING"]
      319 SETTABLEKS                       R22 R21 K107 ["Padding"]
      321 CALL                             R19 2 1
      322 SETTABLEKS                       R19 R18 K102 ["Layout"]
      324 GETUPVAL                         R19 5
      325 GETTABLEKS                       R19 R19 K32 ["createElement"]
      327 LOADK                            R20 K66 ["TextLabel"]
      328 DUPTABLE                         R21 K114 [{["LayoutOrder"] = 1, ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextSize"], ["Font"], ["TextColor3"]}]
      329 GETIMPORT                        R22 K101 [UDim2.new]
      331 LOADN                            R23 0
      332 MOVE                             R24 R7
      333 LOADN                            R25 1
      334 LOADN                            R26 0
      335 CALL                             R22 4 1
      336 SETTABLEKS                       R22 R21 K67 ["Size"]
      338 GETTABLEKS                       R22 R1 K7 ["Localization"]
      340 LOADK                            R24 K8 ["Purchase"]
      341 LOADK                            R25 K9 ["RobuxBalance"]
      342 NAMECALL                         R22 R22 K10 ["getText"]
      344 CALL                             R22 3 1
      345 SETTABLEKS                       R22 R21 K49 ["Text"]
      347 GETUPVAL                         R22 1
      348 GETTABLEKS                       R22 R22 K11 ["FONT_SIZE_MEDIUM"]
      350 SETTABLEKS                       R22 R21 K70 ["TextSize"]
      352 GETUPVAL                         R22 1
      353 GETTABLEKS                       R22 R22 K94 ["FONT"]
      355 SETTABLEKS                       R22 R21 K71 ["Font"]
      357 GETTABLEKS                       R22 R6 K80 ["purchaseDialog"]
      359 GETTABLEKS                       R22 R22 K115 ["balanceText"]
      361 SETTABLEKS                       R22 R21 K73 ["TextColor3"]
      363 CALL                             R19 2 1
      364 SETTABLEKS                       R19 R18 K49 ["Text"]
      366 GETUPVAL                         R19 5
      367 GETTABLEKS                       R19 R19 K32 ["createElement"]
      369 LOADK                            R20 K116 ["ImageLabel"]
      370 DUPTABLE                         R21 K119 [{["LayoutOrder"] = 2, ["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"]}]
      371 GETUPVAL                         R22 7
      372 GETTABLEKS                       R22 R22 K120 ["ROBUX_SIZE"]
      374 SETTABLEKS                       R22 R21 K67 ["Size"]
      376 GETUPVAL                         R22 8
      377 GETTABLEKS                       R22 R22 K121 ["ROBUX_SMALL"]
      379 SETTABLEKS                       R22 R21 K117 ["Image"]
      381 GETTABLEKS                       R22 R6 K80 ["purchaseDialog"]
      383 GETTABLEKS                       R22 R22 K115 ["balanceText"]
      385 SETTABLEKS                       R22 R21 K118 ["ImageColor3"]
      387 CALL                             R19 2 1
      388 SETTABLEKS                       R19 R18 K103 ["Icon"]
      390 GETUPVAL                         R19 5
      391 GETTABLEKS                       R19 R19 K32 ["createElement"]
      393 LOADK                            R20 K66 ["TextLabel"]
      394 DUPTABLE                         R21 K122 [{["LayoutOrder"] = 3, ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextSize"], ["Font"], ["TextXAlignment"], ["TextColor3"]}]
      395 GETIMPORT                        R22 K124 [UDim2.fromScale]
      397 LOADN                            R23 1
      398 LOADN                            R24 1
      399 CALL                             R22 2 1
      400 SETTABLEKS                       R22 R21 K67 ["Size"]
      402 SETTABLEKS                       R4 R21 K49 ["Text"]
      404 GETUPVAL                         R22 1
      405 GETTABLEKS                       R22 R22 K11 ["FONT_SIZE_MEDIUM"]
      407 SETTABLEKS                       R22 R21 K70 ["TextSize"]
      409 GETUPVAL                         R22 1
      410 GETTABLEKS                       R22 R22 K94 ["FONT"]
      412 SETTABLEKS                       R22 R21 K71 ["Font"]
      414 GETIMPORT                        R22 K79 [Enum.TextXAlignment.Left]
      416 SETTABLEKS                       R22 R21 K72 ["TextXAlignment"]
      418 GETTABLEKS                       R22 R6 K80 ["purchaseDialog"]
      420 GETTABLEKS                       R22 R22 K115 ["balanceText"]
      422 SETTABLEKS                       R22 R21 K73 ["TextColor3"]
      424 CALL                             R19 2 1
      425 SETTABLEKS                       R19 R18 K104 ["Robux"]
      427 CALL                             R15 3 1
      428 SETTABLEKS                       R15 R14 K4 ["Balance"]
      430 CALL                             R11 3 -1
      431 RETURN                           R11 -1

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
       25 GETTABLEKS                       R5 R1 K8 ["StudioFoundation"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R3 K9 ["ContextServices"]
       30 GETTABLEKS                       R6 R5 K10 ["withContext"]
       32 GETIMPORT                        R7 K5 [require]
       34 GETTABLEKS                       R8 R0 K11 ["Src"]
       36 GETTABLEKS                       R8 R8 K12 ["Components"]
       38 GETTABLEKS                       R8 R8 K13 ["ToolboxStyledDialog"]
       40 CALL                             R7 1 1
       41 GETTABLEKS                       R8 R4 K12 ["Components"]
       43 GETTABLEKS                       R8 R8 K14 ["Dialog"]
       45 GETTABLEKS                       R9 R4 K15 ["Util"]
       47 GETTABLEKS                       R9 R9 K16 ["StudioUri"]
       49 GETTABLEKS                       R10 R3 K15 ["Util"]
       51 GETTABLEKS                       R10 R10 K17 ["GetTextSize"]
       53 GETIMPORT                        R11 K5 [require]
       55 GETTABLEKS                       R12 R0 K11 ["Src"]
       57 GETTABLEKS                       R12 R12 K15 ["Util"]
       59 GETTABLEKS                       R12 R12 K18 ["Images"]
       61 CALL                             R11 1 1
       62 GETIMPORT                        R12 K5 [require]
       64 GETTABLEKS                       R13 R0 K11 ["Src"]
       66 GETTABLEKS                       R13 R13 K15 ["Util"]
       68 GETTABLEKS                       R13 R13 K19 ["Constants"]
       70 CALL                             R12 1 1
       71 GETTABLEKS                       R13 R12 K14 ["Dialog"]
       73 GETIMPORT                        R14 K5 [require]
       75 GETTABLEKS                       R15 R0 K11 ["Src"]
       77 GETTABLEKS                       R15 R15 K20 ["Flags"]
       79 GETTABLEKS                       R15 R15 K21 ["getFFlagToolboxMigrateStyledDialog"]
       81 CALL                             R14 1 1
       82 GETTABLEKS                       R15 R2 K22 ["PureComponent"]
       84 LOADK                            R17 K23 ["PurchaseDialog"]
       85 NAMECALL                         R15 R15 K24 ["extend"]
       87 CALL                             R15 2 1
       88 DUPCLOSURE                       R16 K25 [PROTO_0]
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R12
       91 CAPTURE                          VAL R14
       92 CAPTURE                          VAL R8
       93 CAPTURE                          VAL R9
       94 CAPTURE                          VAL R2
       95 CAPTURE                          VAL R7
       96 CAPTURE                          VAL R13
       97 CAPTURE                          VAL R11
       98 SETTABLEKS                       R16 R15 K26 ["render"]
      100 MOVE                             R16 R6
      101 DUPTABLE                         R17 K30 [{"Localization", "Stylizer", "Plugin"}]
      102 GETTABLEKS                       R18 R5 K27 ["Localization"]
      104 SETTABLEKS                       R18 R17 K27 ["Localization"]
      106 GETTABLEKS                       R18 R5 K28 ["Stylizer"]
      108 SETTABLEKS                       R18 R17 K28 ["Stylizer"]
      110 GETTABLEKS                       R18 R5 K29 ["Plugin"]
      112 SETTABLEKS                       R18 R17 K29 ["Plugin"]
      114 CALL                             R16 1 1
      115 MOVE                             R17 R15
      116 CALL                             R16 1 1
      117 MOVE                             R15 R16
      118 RETURN                           R15 1
