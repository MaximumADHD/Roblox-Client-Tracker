PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Value"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Value"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["HorizontalAlignment"]
        8 GETTABLEKS                       R5 R1 K4 ["Buttons"]
       10 GETTABLEKS                       R6 R1 K5 ["buttonActivated"]
       12 GETTABLEKS                       R7 R1 K6 ["ZIndex"]
       14 GETTABLEKS                       R9 R1 K8 ["LocalizationNamespace"]
       16 ORK                              R8 R9 K7 ["FooterButton"]
       17 GETTABLEKS                       R10 R1 K9 ["AutoWidth"]
       19 JUMPIFEQKB                       R10 TRUE ; [+2]
       21 LOADB                            R9 0 +1
       22 LOADB                            R9 1
       23 GETTABLEKS                       R11 R1 K11 ["ButtonPaddingX"]
       25 ORK                              R10 R11 K10 [32]
       26 GETTABLEKS                       R12 R1 K13 ["MinButtonWidth"]
       28 ORK                              R11 R12 K12 [90]
       29 GETTABLEKS                       R13 R1 K15 ["Spacing"]
       31 ORK                              R12 R13 K14 [25]
       32 GETTABLEKS                       R14 R1 K17 ["LayoutOrder"]
       34 ORK                              R13 R14 K16 [1]
       35 GETTABLEKS                       R14 R1 K18 ["AnchorPoint"]
       37 JUMPIF                           R14 ; [+5]
       38 GETIMPORT                        R14 K21 [Vector2.new]
       40 LOADN                            R15 0
       41 LOADK                            R16 K22 [0.5]
       42 CALL                             R14 2 1
       43 GETTABLEKS                       R15 R1 K23 ["Position"]
       45 JUMPIF                           R15 ; [+5]
       46 GETIMPORT                        R15 K26 [UDim2.fromScale]
       48 LOADN                            R16 0
       49 LOADK                            R17 K22 [0.5]
       50 CALL                             R15 2 1
       51 GETUPVAL                         R17 0
       52 GETTABLEKS                       R17 R17 K27 ["Children"]
       54 GETTABLE                         R16 R1 R17
       55 FASTCALL1                        TYPE R5 ; [+3]
       56 MOVE                             R20 R5
       57 GETIMPORT                        R19 K29 [type]
       59 CALL                             R19 1 1
       60 JUMPIFEQKS                       R19 K30 ["table"] ; [+2]
       62 LOADB                            R18 0 +1
       63 LOADB                            R18 1
       64 FASTCALL2K                       ASSERT R18 K31 ; [+4]
       66 LOADK                            R19 K31 ["ButtonBar.Buttons must be a table"]
       67 GETIMPORT                        R17 K33 [assert]
       69 CALL                             R17 2 0
       70 DUPTABLE                         R17 K35 [{"Layout"}]
       71 GETUPVAL                         R18 0
       72 GETTABLEKS                       R18 R18 K36 ["createElement"]
       74 LOADK                            R19 K37 ["UIListLayout"]
       75 DUPTABLE                         R20 K41 [{"Padding", "HorizontalAlignment", "SortOrder", "FillDirection"}]
       76 GETIMPORT                        R21 K43 [UDim.new]
       78 LOADN                            R22 0
       79 MOVE                             R23 R12
       80 CALL                             R21 2 1
       81 SETTABLEKS                       R21 R20 K38 ["Padding"]
       83 SETTABLEKS                       R4 R20 K3 ["HorizontalAlignment"]
       85 GETIMPORT                        R21 K45 [Enum.SortOrder.LayoutOrder]
       87 SETTABLEKS                       R21 R20 K39 ["SortOrder"]
       89 GETIMPORT                        R21 K47 [Enum.FillDirection.Horizontal]
       91 SETTABLEKS                       R21 R20 K40 ["FillDirection"]
       93 MOVE                             R21 R16
       94 CALL                             R18 3 1
       95 SETTABLEKS                       R18 R17 K34 ["Layout"]
       97 GETIMPORT                        R18 K49 [Enum.HorizontalAlignment.Center]
       99 JUMPIFEQ                         R4 R18 ; [+19]
      101 MOVE                             R19 R17
      102 GETUPVAL                         R20 0
      103 GETTABLEKS                       R20 R20 K36 ["createElement"]
      105 LOADK                            R21 K50 ["UIPadding"]
      106 DUPTABLE                         R22 K52 [{"PaddingRight"}]
      107 GETIMPORT                        R23 K43 [UDim.new]
      109 LOADN                            R24 0
      110 LOADN                            R25 35
      111 CALL                             R23 2 1
      112 SETTABLEKS                       R23 R22 K51 ["PaddingRight"]
      114 CALL                             R20 2 -1
      115 FASTCALL                         TABLE_INSERT ; [+2]
      116 GETIMPORT                        R18 K54 [table.insert]
      118 CALL                             R18 -1 0
      119 GETTABLEKS                       R19 R2 K55 ["fontStyle"]
      121 JUMPIFNOT                        R19 ; [+12]
      122 GETTABLEKS                       R19 R2 K55 ["fontStyle"]
      124 GETTABLEKS                       R19 R19 K56 ["Subtext"]
      126 JUMPIFNOT                        R19 ; [+7]
      127 GETTABLEKS                       R18 R2 K55 ["fontStyle"]
      129 GETTABLEKS                       R18 R18 K56 ["Subtext"]
      131 GETTABLEKS                       R18 R18 K57 ["TextSize"]
      133 JUMPIF                           R18 ; [+1]
      134 LOADN                            R18 22
      135 GETTABLEKS                       R20 R2 K58 ["footer"]
      137 JUMPIFNOT                        R20 ; [+12]
      138 GETTABLEKS                       R20 R2 K58 ["footer"]
      140 GETTABLEKS                       R20 R20 K59 ["textbutton"]
      142 JUMPIFNOT                        R20 ; [+7]
      143 GETTABLEKS                       R19 R2 K58 ["footer"]
      145 GETTABLEKS                       R19 R19 K59 ["textbutton"]
      147 GETTABLEKS                       R19 R19 K60 ["font"]
      149 JUMPIF                           R19 ; [+5]
      150 GETTABLEKS                       R19 R2 K60 ["font"]
      152 JUMPIF                           R19 ; [+2]
      153 GETIMPORT                        R19 K63 [Enum.Font.SourceSans]
      155 GETIMPORT                        R20 K65 [ipairs]
      157 MOVE                             R21 R5
      158 CALL                             R20 1 3
      159 FORGPREP_INEXT                   R20
      160 MOVE                             R27 R8
      161 GETTABLEKS                       R28 R24 K66 ["Name"]
      163 NAMECALL                         R25 R3 K67 ["getText"]
      165 CALL                             R25 3 1
      166 LOADN                            R26 125
      167 JUMPIFNOT                        R9 ; [+55]
      168 GETUPVAL                         R27 1
      169 MOVE                             R29 R25
      170 MOVE                             R30 R18
      171 MOVE                             R31 R19
      172 GETIMPORT                        R32 K21 [Vector2.new]
      174 LOADK                            R33 K68 [Infinity]
      175 LOADN                            R34 35
      176 CALL                             R32 2 -1
      177 NAMECALL                         R27 R27 K69 ["GetTextSize"]
      179 CALL                             R27 -1 1
      180 LOADN                            R28 0
      181 GETTABLEKS                       R29 R24 K70 ["LeftIcon"]
      183 JUMPIFNOT                        R29 ; [+24]
      184 GETTABLEKS                       R30 R24 K70 ["LeftIcon"]
      186 FASTCALL1                        TYPEOF R30 ; [+2]
      187 GETIMPORT                        R29 K72 [typeof]
      189 CALL                             R29 1 1
      190 JUMPIFNOTEQKS                    R29 K30 ["table"] ; [+16]
      192 GETTABLEKS                       R30 R24 K70 ["LeftIcon"]
      194 GETTABLEKS                       R30 R30 K73 ["ImageRectSize"]
      196 JUMPIFNOT                        R30 ; [+7]
      197 GETTABLEKS                       R29 R24 K70 ["LeftIcon"]
      199 GETTABLEKS                       R29 R29 K73 ["ImageRectSize"]
      201 GETTABLEKS                       R29 R29 K74 ["X"]
      203 JUMPIF                           R29 ; [+1]
      204 LOADN                            R29 16
      205 MOVE                             R28 R29
      206 JUMP                             ; [+1]
      207 LOADN                            R28 16
      208 GETTABLEKS                       R34 R27 K74 ["X"]
      210 ADD                              R33 R34 R10
      211 ADD                              R32 R33 R28
      212 FASTCALL1                        MATH_FLOOR R32 ; [+2]
      213 GETIMPORT                        R31 K77 [math.floor]
      215 CALL                             R31 1 1
      216 FASTCALL2                        MATH_MAX R11 R31 ; [+4]
      218 MOVE                             R30 R11
      219 GETIMPORT                        R29 K79 [math.max]
      221 CALL                             R29 2 1
      222 MOVE                             R26 R29
      223 LOADB                            R27 1
      224 GETTABLEKS                       R28 R24 K70 ["LeftIcon"]
      226 JUMPIFNOTEQKNIL                  R28 ; [+7]
      228 GETTABLEKS                       R28 R24 K80 ["RightIcon"]
      230 JUMPIFNOTEQKNIL                  R28 ; [+2]
      232 LOADB                            R27 0 +1
      233 LOADB                            R27 1
      234 DUPTABLE                         R28 K86 [{"OnClick", "LayoutOrder", "Size", "Style", "StyleModifier", "Text", "ZIndex"}]
      235 NEWCLOSURE                       R29 P0
      236 CAPTURE                          VAL R6
      237 CAPTURE                          VAL R24
      238 SETTABLEKS                       R29 R28 K81 ["OnClick"]
      240 SETTABLEKS                       R23 R28 K17 ["LayoutOrder"]
      242 GETIMPORT                        R29 K87 [UDim2.new]
      244 LOADN                            R30 0
      245 MOVE                             R31 R26
      246 LOADN                            R32 1
      247 LOADN                            R33 0
      248 CALL                             R29 4 1
      249 SETTABLEKS                       R29 R28 K82 ["Size"]
      251 GETTABLEKS                       R30 R24 K88 ["Default"]
      253 JUMPIFNOT                        R30 ; [+2]
      254 LOADK                            R29 K89 ["RoundPrimary"]
      255 JUMP                             ; [+1]
      256 LOADK                            R29 K90 ["Round"]
      257 SETTABLEKS                       R29 R28 K83 ["Style"]
      259 GETTABLEKS                       R30 R24 K91 ["Active"]
      261 JUMPIFNOTEQKB                    R30 FALSE ; [+5]
      263 GETUPVAL                         R29 2
      264 GETTABLEKS                       R29 R29 K92 ["Disabled"]
      266 JUMP                             ; [+1]
      267 LOADNIL                          R29
      268 SETTABLEKS                       R29 R28 K84 ["StyleModifier"]
      270 SETTABLEKS                       R25 R28 K85 ["Text"]
      272 ORK                              R29 R7 K16 [1]
      273 SETTABLEKS                       R29 R28 K6 ["ZIndex"]
      275 DUPTABLE                         R29 K94 [{"OnClick", "LayoutOrder", "Size", "Text", "ZIndex", "LeftIcon", "IsPrimary"}]
      276 NEWCLOSURE                       R30 P1
      277 CAPTURE                          VAL R6
      278 CAPTURE                          VAL R24
      279 SETTABLEKS                       R30 R29 K81 ["OnClick"]
      281 SETTABLEKS                       R23 R29 K17 ["LayoutOrder"]
      283 GETIMPORT                        R30 K87 [UDim2.new]
      285 LOADN                            R31 0
      286 MOVE                             R32 R26
      287 LOADN                            R33 1
      288 LOADN                            R34 0
      289 CALL                             R30 4 1
      290 SETTABLEKS                       R30 R29 K82 ["Size"]
      292 SETTABLEKS                       R25 R29 K85 ["Text"]
      294 ORK                              R30 R7 K16 [1]
      295 SETTABLEKS                       R30 R29 K6 ["ZIndex"]
      297 GETTABLEKS                       R30 R24 K70 ["LeftIcon"]
      299 SETTABLEKS                       R30 R29 K70 ["LeftIcon"]
      301 GETTABLEKS                       R31 R24 K88 ["Default"]
      303 JUMPIFEQKB                       R31 TRUE ; [+2]
      305 LOADB                            R30 0 +1
      306 LOADB                            R30 1
      307 SETTABLEKS                       R30 R29 K93 ["IsPrimary"]
      309 JUMPIFNOT                        R27 ; [+12]
      310 MOVE                             R31 R17
      311 GETUPVAL                         R32 0
      312 GETTABLEKS                       R32 R32 K36 ["createElement"]
      314 GETUPVAL                         R33 3
      315 MOVE                             R34 R29
      316 CALL                             R32 2 -1
      317 FASTCALL                         TABLE_INSERT ; [+2]
      318 GETIMPORT                        R30 K54 [table.insert]
      320 CALL                             R30 -1 0
      321 JUMP                             ; [+11]
      322 MOVE                             R31 R17
      323 GETUPVAL                         R32 0
      324 GETTABLEKS                       R32 R32 K36 ["createElement"]
      326 GETUPVAL                         R33 4
      327 MOVE                             R34 R28
      328 CALL                             R32 2 -1
      329 FASTCALL                         TABLE_INSERT ; [+2]
      330 GETIMPORT                        R30 K54 [table.insert]
      332 CALL                             R30 -1 0
      333 FORGLOOP                         R20 2 [inext] ; [-174]
      335 GETUPVAL                         R20 0
      336 GETTABLEKS                       R20 R20 K36 ["createElement"]
      338 LOADK                            R21 K95 ["Frame"]
      339 DUPTABLE                         R22 K97 [{["Size"], ["LayoutOrder"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
      340 GETIMPORT                        R23 K87 [UDim2.new]
      342 LOADN                            R24 1
      343 LOADN                            R25 0
      344 LOADN                            R26 0
      345 LOADN                            R27 35
      346 CALL                             R23 4 1
      347 SETTABLEKS                       R23 R22 K82 ["Size"]
      349 SETTABLEKS                       R13 R22 K17 ["LayoutOrder"]
      351 SETTABLEKS                       R14 R22 K18 ["AnchorPoint"]
      353 SETTABLEKS                       R15 R22 K23 ["Position"]
      355 MOVE                             R23 R17
      356 CALL                             R20 3 -1
      357 RETURN                           R20 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Roact"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K9 [game]
       25 LOADK                            R5 K10 ["TextService"]
       26 NAMECALL                         R3 R3 K11 ["GetService"]
       28 CALL                             R3 2 1
       29 GETTABLEKS                       R4 R1 K12 ["UI"]
       31 GETTABLEKS                       R5 R4 K13 ["Button"]
       33 GETIMPORT                        R6 K4 [require]
       35 GETTABLEKS                       R7 R0 K14 ["Src"]
       37 GETTABLEKS                       R7 R7 K15 ["Components"]
       39 GETTABLEKS                       R7 R7 K16 ["IconTextButton"]
       41 CALL                             R6 1 1
       42 GETTABLEKS                       R7 R1 K17 ["Util"]
       44 GETTABLEKS                       R7 R7 K18 ["StyleModifier"]
       46 GETIMPORT                        R8 K4 [require]
       48 GETTABLEKS                       R9 R0 K5 ["Packages"]
       50 GETTABLEKS                       R9 R9 K6 ["Framework"]
       52 CALL                             R8 1 1
       53 GETTABLEKS                       R9 R8 K19 ["ContextServices"]
       55 GETTABLEKS                       R10 R9 K20 ["withContext"]
       57 GETTABLEKS                       R11 R2 K21 ["PureComponent"]
       59 LOADK                            R13 K22 ["ButtonBar"]
       60 NAMECALL                         R11 R11 K23 ["extend"]
       62 CALL                             R11 2 1
       63 DUPCLOSURE                       R12 K24 [PROTO_2]
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R7
       67 CAPTURE                          VAL R6
       68 CAPTURE                          VAL R5
       69 SETTABLEKS                       R12 R11 K25 ["render"]
       71 MOVE                             R12 R10
       72 DUPTABLE                         R13 K28 [{"Stylizer", "Localization"}]
       73 GETTABLEKS                       R14 R9 K26 ["Stylizer"]
       75 SETTABLEKS                       R14 R13 K26 ["Stylizer"]
       77 GETTABLEKS                       R14 R9 K27 ["Localization"]
       79 SETTABLEKS                       R14 R13 K27 ["Localization"]
       81 CALL                             R12 1 1
       82 MOVE                             R13 R11
       83 CALL                             R12 1 1
       84 MOVE                             R11 R12
       85 RETURN                           R11 1
