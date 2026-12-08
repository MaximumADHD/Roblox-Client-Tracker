PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ButtonClicked"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Value"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["HorizontalAlignment"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["Buttons"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K3 ["ZIndex"]
        9 ORK                              R2 R3 K2 [1]
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K4 ["Title"]
       13 JUMPIFEQKNIL                     R4 ; [+3]
       15 ADDK                             R3 R2 K2 [1]
       16 JUMPIF                           R3 ; [+1]
       17 MOVE                             R3 R2
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K5 ["FillDirection"]
       21 JUMPIFNOTEQKNIL                  R5 ; [+4]
       23 GETIMPORT                        R4 K8 [Enum.FillDirection.Horizontal]
       25 JUMPIF                           R4 ; [+3]
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K5 ["FillDirection"]
       29 DUPTABLE                         R5 K10 [{"Layout"}]
       30 GETUPVAL                         R6 1
       31 GETTABLEKS                       R6 R6 K11 ["createElement"]
       33 LOADK                            R7 K12 ["UIListLayout"]
       34 DUPTABLE                         R8 K15 [{"Padding", "HorizontalAlignment", "SortOrder", "FillDirection"}]
       35 GETIMPORT                        R9 K18 [UDim.new]
       37 LOADN                            R10 0
       38 GETUPVAL                         R12 0
       39 GETTABLEKS                       R12 R12 K13 ["Padding"]
       41 ORK                              R11 R12 K19 [25]
       42 CALL                             R9 2 1
       43 SETTABLEKS                       R9 R8 K13 ["Padding"]
       45 SETTABLEKS                       R0 R8 K0 ["HorizontalAlignment"]
       47 GETIMPORT                        R9 K21 [Enum.SortOrder.LayoutOrder]
       49 SETTABLEKS                       R9 R8 K14 ["SortOrder"]
       51 SETTABLEKS                       R4 R8 K5 ["FillDirection"]
       53 CALL                             R6 2 1
       54 SETTABLEKS                       R6 R5 K9 ["Layout"]
       56 GETIMPORT                        R6 K23 [Enum.HorizontalAlignment.Center]
       58 JUMPIFEQ                         R0 R6 ; [+19]
       60 MOVE                             R7 R5
       61 GETUPVAL                         R8 1
       62 GETTABLEKS                       R8 R8 K11 ["createElement"]
       64 LOADK                            R9 K24 ["UIPadding"]
       65 DUPTABLE                         R10 K26 [{"PaddingRight"}]
       66 GETIMPORT                        R11 K18 [UDim.new]
       68 LOADN                            R12 0
       69 LOADN                            R13 35
       70 CALL                             R11 2 1
       71 SETTABLEKS                       R11 R10 K25 ["PaddingRight"]
       73 CALL                             R8 2 -1
       74 FASTCALL                         TABLE_INSERT ; [+2]
       75 GETIMPORT                        R6 K29 [table.insert]
       77 CALL                             R6 -1 0
       78 GETUPVAL                         R6 2
       79 GETUPVAL                         R7 0
       80 CALL                             R6 1 1
       81 GETIMPORT                        R7 K31 [ipairs]
       83 MOVE                             R8 R1
       84 CALL                             R7 1 3
       85 FORGPREP_INEXT                   R7
       86 MOVE                             R13 R5
       87 GETUPVAL                         R14 1
       88 GETTABLEKS                       R14 R14 K11 ["createElement"]
       90 GETUPVAL                         R15 3
       91 DUPTABLE                         R16 K38 [{"LayoutOrder", "OnClick", "Size", "Style", "StyleModifier", "Text", "Tooltip", "ZIndex"}]
       92 SETTABLEKS                       R10 R16 K20 ["LayoutOrder"]
       94 NEWCLOSURE                       R17 P0
       95 CAPTURE                          UPVAL U0
       96 CAPTURE                          VAL R11
       97 SETTABLEKS                       R17 R16 K32 ["OnClick"]
       99 GETUPVAL                         R18 0
      100 GETTABLEKS                       R18 R18 K4 ["Title"]
      102 JUMPIFEQKNIL                     R18 ; [+11]
      104 GETIMPORT                        R17 K41 [UDim2.fromOffset]
      106 GETUPVAL                         R18 4
      107 GETTABLEKS                       R18 R18 K42 ["BUTTON_WIDTH"]
      109 GETUPVAL                         R19 4
      110 GETTABLEKS                       R19 R19 K43 ["BUTTON_HEIGHT"]
      112 CALL                             R17 2 1
      113 JUMP                             ; [+9]
      114 GETIMPORT                        R17 K44 [UDim2.new]
      116 LOADN                            R18 0
      117 GETUPVAL                         R19 4
      118 GETTABLEKS                       R19 R19 K42 ["BUTTON_WIDTH"]
      120 LOADN                            R20 1
      121 LOADN                            R21 0
      122 CALL                             R17 4 1
      123 SETTABLEKS                       R17 R16 K33 ["Size"]
      125 GETTABLEKS                       R18 R11 K45 ["Default"]
      127 JUMPIFNOT                        R18 ; [+2]
      128 LOADK                            R17 K46 ["RoundPrimary"]
      129 JUMP                             ; [+1]
      130 LOADK                            R17 K47 ["Round"]
      131 SETTABLEKS                       R17 R16 K34 ["Style"]
      133 GETTABLEKS                       R18 R11 K48 ["Enabled"]
      135 JUMPIFNOTEQKB                    R18 FALSE ; [+5]
      137 GETUPVAL                         R17 5
      138 GETTABLEKS                       R17 R17 K49 ["Disabled"]
      140 JUMP                             ; [+1]
      141 LOADNIL                          R17
      142 SETTABLEKS                       R17 R16 K35 ["StyleModifier"]
      144 GETTABLEKS                       R17 R11 K50 ["Name"]
      146 SETTABLEKS                       R17 R16 K36 ["Text"]
      148 GETTABLEKS                       R19 R11 K51 ["Value"]
      150 FASTCALL1                        TYPEOF R19 ; [+2]
      151 GETIMPORT                        R18 K53 [typeof]
      153 CALL                             R18 1 1
      154 JUMPIFNOTEQKS                    R18 K27 ["table"] ; [+6]
      156 GETTABLEKS                       R17 R11 K51 ["Value"]
      158 GETTABLEKS                       R17 R17 K54 ["ToolTip"]
      160 JUMP                             ; [+1]
      161 LOADNIL                          R17
      162 SETTABLEKS                       R17 R16 K37 ["Tooltip"]
      164 SETTABLEKS                       R3 R16 K3 ["ZIndex"]
      166 CALL                             R14 2 -1
      167 FASTCALL                         TABLE_INSERT ; [+2]
      168 GETIMPORT                        R12 K29 [table.insert]
      170 CALL                             R12 -1 0
      171 FORGLOOP                         R7 2 [inext] ; [-86]
      173 GETUPVAL                         R7 0
      174 GETTABLEKS                       R7 R7 K4 ["Title"]
      176 JUMPIFEQKNIL                     R7 ; [+232]
      178 LOADNIL                          R7
      179 LOADNIL                          R8
      180 GETIMPORT                        R9 K56 [Enum.FillDirection.Vertical]
      182 JUMPIFNOTEQ                      R9 R4 ; [+32]
      184 LENGTH                           R10 R1
      185 GETUPVAL                         R11 4
      186 GETTABLEKS                       R11 R11 K43 ["BUTTON_HEIGHT"]
      188 MUL                              R9 R10 R11
      189 LENGTH                           R13 R1
      190 SUBK                             R12 R13 K2 [1]
      191 FASTCALL2K                       MATH_MAX R12 K57 ; [+4]
      193 LOADK                            R13 K57 [0]
      194 GETIMPORT                        R11 K60 [math.max]
      196 CALL                             R11 2 1
      197 GETUPVAL                         R13 0
      198 GETTABLEKS                       R13 R13 K13 ["Padding"]
      200 ORK                              R12 R13 K19 [25]
      201 MUL                              R10 R11 R12
      202 GETUPVAL                         R11 4
      203 GETTABLEKS                       R11 R11 K42 ["BUTTON_WIDTH"]
      205 GETUPVAL                         R12 6
      206 GETTABLEKS                       R12 R12 K61 ["X"]
      208 ADD                              R7 R11 R12
      209 GETUPVAL                         R12 6
      210 GETTABLEKS                       R12 R12 K62 ["Y"]
      212 ADD                              R11 R12 R9
      213 ADD                              R8 R11 R10
      214 JUMP                             ; [+30]
      215 LENGTH                           R10 R1
      216 GETUPVAL                         R11 4
      217 GETTABLEKS                       R11 R11 K42 ["BUTTON_WIDTH"]
      219 MUL                              R9 R10 R11
      220 LENGTH                           R13 R1
      221 SUBK                             R12 R13 K2 [1]
      222 FASTCALL2K                       MATH_MAX R12 K57 ; [+4]
      224 LOADK                            R13 K57 [0]
      225 GETIMPORT                        R11 K60 [math.max]
      227 CALL                             R11 2 1
      228 GETUPVAL                         R13 0
      229 GETTABLEKS                       R13 R13 K13 ["Padding"]
      231 ORK                              R12 R13 K19 [25]
      232 MUL                              R10 R11 R12
      233 GETUPVAL                         R12 6
      234 GETTABLEKS                       R12 R12 K61 ["X"]
      236 ADD                              R11 R12 R9
      237 ADD                              R7 R11 R10
      238 GETUPVAL                         R11 4
      239 GETTABLEKS                       R11 R11 K43 ["BUTTON_HEIGHT"]
      241 GETUPVAL                         R12 6
      242 GETTABLEKS                       R12 R12 K62 ["Y"]
      244 ADD                              R8 R11 R12
      245 GETUPVAL                         R10 7
      246 GETTABLEKS                       R10 R10 K63 ["calculateTextSize"]
      248 GETUPVAL                         R11 0
      249 GETTABLEKS                       R11 R11 K4 ["Title"]
      251 LOADN                            R12 22
      252 GETIMPORT                        R13 K66 [Enum.Font.SourceSans]
      254 CALL                             R10 3 1
      255 GETUPVAL                         R11 8
      256 ADD                              R9 R10 R11
      257 GETUPVAL                         R10 1
      258 GETTABLEKS                       R10 R10 K11 ["createElement"]
      260 LOADK                            R11 K67 ["Frame"]
      261 DUPTABLE                         R12 K69 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
      262 GETUPVAL                         R14 0
      263 GETTABLEKS                       R14 R14 K20 ["LayoutOrder"]
      265 ORK                              R13 R14 K2 [1]
      266 SETTABLEKS                       R13 R12 K20 ["LayoutOrder"]
      268 GETIMPORT                        R13 K44 [UDim2.new]
      270 LOADN                            R14 1
      271 LOADN                            R15 0
      272 LOADN                            R16 0
      273 MOVE                             R17 R8
      274 CALL                             R13 4 1
      275 SETTABLEKS                       R13 R12 K33 ["Size"]
      277 DUPTABLE                         R13 K71 [{"Border"}]
      278 GETUPVAL                         R14 1
      279 GETTABLEKS                       R14 R14 K11 ["createElement"]
      281 LOADK                            R15 K72 ["ImageLabel"]
      282 DUPTABLE                         R16 K77 [{["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["ScaleType"], ["SliceCenter"], ["ZIndex"]}]
      283 GETIMPORT                        R17 K44 [UDim2.new]
      285 LOADN                            R18 0
      286 MOVE                             R19 R7
      287 LOADN                            R20 1
      288 LOADN                            R21 0
      289 CALL                             R17 4 1
      290 SETTABLEKS                       R17 R16 K33 ["Size"]
      292 GETUPVAL                         R17 4
      293 GETTABLEKS                       R17 R17 K78 ["ROUNDED_BORDER_IMAGE"]
      295 SETTABLEKS                       R17 R16 K73 ["Image"]
      297 GETTABLEKS                       R17 R6 K79 ["BorderDefaultColor"]
      299 SETTABLEKS                       R17 R16 K74 ["ImageColor3"]
      301 GETIMPORT                        R17 K81 [Enum.ScaleType.Slice]
      303 SETTABLEKS                       R17 R16 K75 ["ScaleType"]
      305 GETUPVAL                         R17 4
      306 GETTABLEKS                       R17 R17 K82 ["ROUNDED_FRAME_SLICE"]
      308 SETTABLEKS                       R17 R16 K76 ["SliceCenter"]
      310 SETTABLEKS                       R2 R16 K3 ["ZIndex"]
      312 NEWTABLE                         R17 1 1
      314 GETUPVAL                         R19 1
      315 GETTABLEKS                       R19 R19 K11 ["createElement"]
      317 LOADK                            R20 K83 ["TextLabel"]
      318 DUPTABLE                         R21 K93 [{["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["Size"], ["TextColor3"], ["Font"], ["TextSize"] = 22, ["TextXAlignment"], ["TextYAlignment"], ["Text"], ["ZIndex"]}]
      319 GETIMPORT                        R22 K95 [Vector2.new]
      321 LOADN                            R23 0
      322 LOADK                            R24 K96 [0.5]
      323 CALL                             R22 2 1
      324 SETTABLEKS                       R22 R21 K84 ["AnchorPoint"]
      326 GETIMPORT                        R22 K41 [UDim2.fromOffset]
      328 GETUPVAL                         R24 6
      329 GETTABLEKS                       R24 R24 K61 ["X"]
      331 DIVK                             R23 R24 K97 [2]
      332 LOADN                            R24 0
      333 CALL                             R22 2 1
      334 SETTABLEKS                       R22 R21 K85 ["Position"]
      336 GETTABLEKS                       R22 R6 K98 ["BackgroundColor"]
      338 SETTABLEKS                       R22 R21 K86 ["BackgroundColor3"]
      340 GETIMPORT                        R22 K41 [UDim2.fromOffset]
      342 GETTABLEKS                       R23 R9 K61 ["X"]
      344 GETTABLEKS                       R24 R9 K62 ["Y"]
      346 CALL                             R22 2 1
      347 SETTABLEKS                       R22 R21 K33 ["Size"]
      349 GETTABLEKS                       R22 R6 K99 ["TextColor"]
      351 SETTABLEKS                       R22 R21 K88 ["TextColor3"]
      353 GETIMPORT                        R22 K66 [Enum.Font.SourceSans]
      355 SETTABLEKS                       R22 R21 K64 ["Font"]
      357 GETIMPORT                        R22 K100 [Enum.TextXAlignment.Center]
      359 SETTABLEKS                       R22 R21 K91 ["TextXAlignment"]
      361 GETIMPORT                        R22 K101 [Enum.TextYAlignment.Center]
      363 SETTABLEKS                       R22 R21 K92 ["TextYAlignment"]
      365 GETUPVAL                         R22 0
      366 GETTABLEKS                       R22 R22 K4 ["Title"]
      368 SETTABLEKS                       R22 R21 K36 ["Text"]
      370 SETTABLEKS                       R3 R21 K3 ["ZIndex"]
      372 CALL                             R19 2 1
      373 SETTABLEKS                       R19 R17 K4 ["Title"]
      375 GETUPVAL                         R18 1
      376 GETTABLEKS                       R18 R18 K11 ["createElement"]
      378 LOADK                            R19 K67 ["Frame"]
      379 DUPTABLE                         R20 K102 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      380 GETIMPORT                        R21 K41 [UDim2.fromOffset]
      382 GETUPVAL                         R23 6
      383 GETTABLEKS                       R23 R23 K61 ["X"]
      385 DIVK                             R22 R23 K97 [2]
      386 GETUPVAL                         R24 6
      387 GETTABLEKS                       R24 R24 K62 ["Y"]
      389 DIVK                             R23 R24 K97 [2]
      390 CALL                             R21 2 1
      391 SETTABLEKS                       R21 R20 K85 ["Position"]
      393 GETIMPORT                        R21 K104 [UDim2.fromScale]
      395 LOADN                            R22 1
      396 LOADN                            R23 1
      397 CALL                             R21 2 1
      398 SETTABLEKS                       R21 R20 K33 ["Size"]
      400 MOVE                             R21 R5
      401 CALL                             R18 3 -1
      402 SETLIST                          R17 R18 -1 [1]
      404 CALL                             R14 3 1
      405 SETTABLEKS                       R14 R13 K70 ["Border"]
      407 CALL                             R10 3 -1
      408 RETURN                           R10 -1
      409 GETUPVAL                         R7 1
      410 GETTABLEKS                       R7 R7 K11 ["createElement"]
      412 LOADK                            R8 K67 ["Frame"]
      413 DUPTABLE                         R9 K105 [{["LayoutOrder"], ["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
      414 GETUPVAL                         R11 0
      415 GETTABLEKS                       R11 R11 K20 ["LayoutOrder"]
      417 ORK                              R10 R11 K2 [1]
      418 SETTABLEKS                       R10 R9 K20 ["LayoutOrder"]
      420 GETIMPORT                        R10 K44 [UDim2.new]
      422 LOADN                            R11 1
      423 LOADN                            R12 0
      424 LOADN                            R13 0
      425 GETUPVAL                         R14 4
      426 GETTABLEKS                       R14 R14 K43 ["BUTTON_HEIGHT"]
      428 CALL                             R10 4 1
      429 SETTABLEKS                       R10 R9 K33 ["Size"]
      431 GETUPVAL                         R10 0
      432 GETTABLEKS                       R10 R10 K84 ["AnchorPoint"]
      434 JUMPIF                           R10 ; [+5]
      435 GETIMPORT                        R10 K95 [Vector2.new]
      437 LOADN                            R11 0
      438 LOADK                            R12 K96 [0.5]
      439 CALL                             R10 2 1
      440 SETTABLEKS                       R10 R9 K84 ["AnchorPoint"]
      442 GETUPVAL                         R10 0
      443 GETTABLEKS                       R10 R10 K85 ["Position"]
      445 JUMPIF                           R10 ; [+5]
      446 GETIMPORT                        R10 K104 [UDim2.fromScale]
      448 LOADN                            R11 0
      449 LOADK                            R12 K96 [0.5]
      450 CALL                             R10 2 1
      451 SETTABLEKS                       R10 R9 K85 ["Position"]
      453 MOVE                             R10 R5
      454 CALL                             R7 3 -1
      455 RETURN                           R7 -1

PROTO_2:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CAPTURE                          UPVAL U6
        9 CAPTURE                          UPVAL U7
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K0 ["createElement"]
       13 GETUPVAL                         R3 8
       14 DUPTABLE                         R4 K2 [{"render"}]
       15 SETTABLEKS                       R1 R4 K1 ["render"]
       17 CALL                             R2 2 -1
       18 RETURN                           R2 -1

PROTO_3:
        0 NEWTABLE                         R1 4 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["getBorderDefaultColor"]
        5 CALL                             R2 0 1
        6 SETTABLEKS                       R2 R1 K1 ["BorderDefaultColor"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K2 ["getMainBackgroundColor"]
       11 CALL                             R2 0 1
       12 SETTABLEKS                       R2 R1 K3 ["BackgroundColor"]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K4 ["getTitleTextColor"]
       17 CALL                             R2 0 1
       18 SETTABLEKS                       R2 R1 K5 ["TextColor"]
       20 NEWTABLE                         R2 0 0
       22 GETIMPORT                        R3 K7 [pairs]
       24 MOVE                             R4 R1
       25 CALL                             R3 1 3
       26 FORGPREP_NEXT                    R3
       27 GETTABLEKS                       R9 R0 K8 ["Style"]
       29 JUMPIFNOT                        R9 ; [+4]
       30 GETTABLEKS                       R9 R0 K8 ["Style"]
       32 GETTABLE                         R8 R9 R6
       33 JUMPIF                           R8 ; [+1]
       34 MOVE                             R8 R7
       35 SETTABLE                         R8 R2 R6
       36 FORGLOOP                         R3 2 ; [-10]
       38 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K4 ["Parent"]
        9 GETTABLEKS                       R1 R1 K5 ["Packages"]
       11 GETTABLEKS                       R1 R1 K6 ["Framework"]
       13 CALL                             R0 1 1
       14 GETIMPORT                        R1 K9 [Vector2.new]
       16 LOADN                            R2 30
       17 LOADN                            R3 40
       18 CALL                             R1 2 1
       19 GETIMPORT                        R2 K9 [Vector2.new]
       21 LOADN                            R3 8
       22 LOADN                            R4 0
       23 CALL                             R2 2 1
       24 GETIMPORT                        R3 K1 [require]
       26 GETIMPORT                        R4 K3 [script]
       28 GETTABLEKS                       R4 R4 K4 ["Parent"]
       30 GETTABLEKS                       R4 R4 K10 ["Internal"]
       32 GETTABLEKS                       R4 R4 K11 ["RequireRoact"]
       34 CALL                             R3 1 1
       35 GETIMPORT                        R4 K1 [require]
       37 GETIMPORT                        R5 K3 [script]
       39 GETTABLEKS                       R5 R5 K4 ["Parent"]
       41 GETTABLEKS                       R5 R5 K10 ["Internal"]
       43 GETTABLEKS                       R5 R5 K12 ["Constants"]
       45 CALL                             R4 1 1
       46 GETIMPORT                        R5 K1 [require]
       48 GETIMPORT                        R6 K3 [script]
       50 GETTABLEKS                       R6 R6 K4 ["Parent"]
       52 GETTABLEKS                       R6 R6 K10 ["Internal"]
       54 GETTABLEKS                       R6 R6 K13 ["ThemeChangeListener"]
       56 CALL                             R5 1 1
       57 GETIMPORT                        R6 K1 [require]
       59 GETIMPORT                        R7 K3 [script]
       61 GETTABLEKS                       R7 R7 K4 ["Parent"]
       63 GETTABLEKS                       R7 R7 K10 ["Internal"]
       65 GETTABLEKS                       R7 R7 K14 ["Theme"]
       67 CALL                             R6 1 1
       68 GETIMPORT                        R7 K1 [require]
       70 GETIMPORT                        R8 K3 [script]
       72 GETTABLEKS                       R8 R8 K4 ["Parent"]
       74 GETTABLEKS                       R8 R8 K10 ["Internal"]
       76 GETTABLEKS                       R8 R8 K15 ["Text"]
       78 CALL                             R7 1 1
       79 GETTABLEKS                       R8 R0 K16 ["UI"]
       81 GETTABLEKS                       R9 R8 K17 ["Button"]
       83 GETTABLEKS                       R10 R0 K18 ["Util"]
       85 GETTABLEKS                       R10 R10 K19 ["StyleModifier"]
       87 LOADNIL                          R11
       88 NEWCLOSURE                       R12 P0
       89 CAPTURE                          VAL R3
       90 CAPTURE                          REF R11
       91 CAPTURE                          VAL R9
       92 CAPTURE                          VAL R4
       93 CAPTURE                          VAL R10
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R7
       96 CAPTURE                          VAL R2
       97 CAPTURE                          VAL R5
       98 DUPCLOSURE                       R11 K20 [PROTO_3]
       99 CAPTURE                          VAL R6
      100 CLOSEUPVALS                      R11
      101 RETURN                           R12 1
