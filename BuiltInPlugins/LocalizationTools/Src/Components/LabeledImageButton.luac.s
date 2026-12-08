PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["Active"]
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 0
        8 DUPTABLE                         R4 K4 [{["hovered"] = True}]
        9 NAMECALL                         R2 R2 K5 ["setState"]
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["Active"]
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 0
        8 DUPTABLE                         R4 K4 [{["hovered"] = False}]
        9 NAMECALL                         R2 R2 K5 ["setState"]
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["onMouseEnter"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["onMouseLeave"]
       11 RETURN                           R0 0

PROTO_3:
        0 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R1 K3 ["LayoutOrder"]
        8 GETTABLEKS                       R5 R1 K4 ["LabelText"]
       10 GETTABLEKS                       R6 R1 K5 ["ButtonText"]
       12 GETTABLEKS                       R7 R1 K6 ["ButtonImage"]
       14 GETTABLEKS                       R8 R1 K7 ["Active"]
       16 JUMPIFNOT                        R8 ; [+3]
       17 GETTABLEKS                       R9 R1 K8 ["OnButtonClick"]
       19 JUMPIF                           R9 ; [+1]
       20 DUPCLOSURE                       R9 K9 [PROTO_3]
       21 GETTABLEKS                       R10 R2 K10 ["hovered"]
       23 GETUPVAL                         R11 0
       24 GETTABLEKS                       R11 R11 K11 ["createElement"]
       26 LOADK                            R12 K12 ["Frame"]
       27 DUPTABLE                         R13 K17 [{["AutomaticSize"], ["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
       28 GETUPVAL                         R15 1
       29 JUMPIFNOT                        R15 ; [+3]
       30 GETIMPORT                        R14 K20 [Enum.AutomaticSize.XY]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R14
       34 SETTABLEKS                       R14 R13 K13 ["AutomaticSize"]
       36 GETIMPORT                        R14 K23 [UDim2.new]
       38 LOADN                            R15 1
       39 LOADN                            R16 0
       40 LOADN                            R17 0
       41 GETTABLEKS                       R18 R3 K24 ["Height"]
       43 CALL                             R14 4 1
       44 SETTABLEKS                       R14 R13 K14 ["Size"]
       46 SETTABLEKS                       R4 R13 K3 ["LayoutOrder"]
       48 DUPTABLE                         R14 K28 [{"Layout", "Label", "Button"}]
       49 GETUPVAL                         R15 0
       50 GETTABLEKS                       R15 R15 K11 ["createElement"]
       52 LOADK                            R16 K29 ["UIListLayout"]
       53 DUPTABLE                         R17 K32 [{"SortOrder", "FillDirection"}]
       54 GETIMPORT                        R18 K33 [Enum.SortOrder.LayoutOrder]
       56 SETTABLEKS                       R18 R17 K30 ["SortOrder"]
       58 GETIMPORT                        R18 K35 [Enum.FillDirection.Horizontal]
       60 SETTABLEKS                       R18 R17 K31 ["FillDirection"]
       62 CALL                             R15 2 1
       63 SETTABLEKS                       R15 R14 K25 ["Layout"]
       65 GETUPVAL                         R15 0
       66 GETTABLEKS                       R15 R15 K11 ["createElement"]
       68 GETUPVAL                         R16 2
       69 DUPTABLE                         R17 K41 [{["AutomaticSize"], ["LayoutOrder"] = 1, ["Size"], ["Text"], ["StyleModifier"], ["TextWrapped"] = True, ["TextXAlignment"]}]
       70 GETUPVAL                         R19 1
       71 JUMPIFNOT                        R19 ; [+3]
       72 GETIMPORT                        R18 K43 [Enum.AutomaticSize.Y]
       74 JUMP                             ; [+1]
       75 LOADNIL                          R18
       76 SETTABLEKS                       R18 R17 K13 ["AutomaticSize"]
       78 GETUPVAL                         R19 1
       79 JUMPIFNOT                        R19 ; [+7]
       80 GETIMPORT                        R18 K45 [UDim2.fromOffset]
       82 GETTABLEKS                       R19 R3 K46 ["LabelWidth"]
       84 LOADN                            R20 0
       85 CALL                             R18 2 1
       86 JUMP                             ; [+8]
       87 GETIMPORT                        R18 K23 [UDim2.new]
       89 LOADN                            R19 0
       90 GETTABLEKS                       R20 R3 K46 ["LabelWidth"]
       92 LOADN                            R21 1
       93 LOADN                            R22 0
       94 CALL                             R18 4 1
       95 SETTABLEKS                       R18 R17 K14 ["Size"]
       97 SETTABLEKS                       R5 R17 K36 ["Text"]
       99 JUMPIFNOT                        R8 ; [+2]
      100 LOADNIL                          R18
      101 JUMP                             ; [+3]
      102 GETUPVAL                         R18 3
      103 GETTABLEKS                       R18 R18 K47 ["Disabled"]
      105 SETTABLEKS                       R18 R17 K37 ["StyleModifier"]
      107 GETIMPORT                        R18 K49 [Enum.TextXAlignment.Left]
      109 SETTABLEKS                       R18 R17 K40 ["TextXAlignment"]
      111 CALL                             R15 2 1
      112 SETTABLEKS                       R15 R14 K26 ["Label"]
      114 GETUPVAL                         R15 0
      115 GETTABLEKS                       R15 R15 K11 ["createElement"]
      117 LOADK                            R16 K50 ["ImageButton"]
      118 NEWTABLE                         R17 16 0
      120 LOADB                            R18 0
      121 SETTABLEKS                       R18 R17 K51 ["AutoButtonColor"]
      123 GETUPVAL                         R19 1
      124 JUMPIFNOT                        R19 ; [+3]
      125 GETIMPORT                        R18 K20 [Enum.AutomaticSize.XY]
      127 JUMP                             ; [+1]
      128 LOADNIL                          R18
      129 SETTABLEKS                       R18 R17 K13 ["AutomaticSize"]
      131 JUMPIFNOT                        R10 ; [+3]
      132 GETTABLEKS                       R18 R3 K52 ["BackgroundColorHovered"]
      134 JUMPIF                           R18 ; [+2]
      135 GETTABLEKS                       R18 R3 K53 ["BackgroundColor"]
      137 SETTABLEKS                       R18 R17 K54 ["BackgroundColor3"]
      139 LOADN                            R18 0
      140 SETTABLEKS                       R18 R17 K55 ["BorderSizePixel"]
      142 LOADN                            R18 2
      143 SETTABLEKS                       R18 R17 K3 ["LayoutOrder"]
      145 GETUPVAL                         R19 1
      146 JUMPIFNOT                        R19 ; [+7]
      147 GETIMPORT                        R18 K45 [UDim2.fromOffset]
      149 GETTABLEKS                       R19 R3 K56 ["ImageButtonSize"]
      151 LOADN                            R20 0
      152 CALL                             R18 2 1
      153 JUMP                             ; [+7]
      154 GETIMPORT                        R18 K45 [UDim2.fromOffset]
      156 GETTABLEKS                       R19 R3 K56 ["ImageButtonSize"]
      158 GETTABLEKS                       R20 R3 K56 ["ImageButtonSize"]
      160 CALL                             R18 2 1
      161 SETTABLEKS                       R18 R17 K14 ["Size"]
      163 GETUPVAL                         R18 0
      164 GETTABLEKS                       R18 R18 K57 ["Event"]
      166 GETTABLEKS                       R18 R18 K58 ["Activated"]
      168 SETTABLE                         R9 R17 R18
      169 GETUPVAL                         R18 0
      170 GETTABLEKS                       R18 R18 K57 ["Event"]
      172 GETTABLEKS                       R18 R18 K59 ["MouseEnter"]
      174 GETTABLEKS                       R19 R0 K60 ["onMouseEnter"]
      176 SETTABLE                         R19 R17 R18
      177 GETUPVAL                         R18 0
      178 GETTABLEKS                       R18 R18 K57 ["Event"]
      180 GETTABLEKS                       R18 R18 K61 ["MouseLeave"]
      182 GETTABLEKS                       R19 R0 K62 ["onMouseLeave"]
      184 SETTABLE                         R19 R17 R18
      185 NEWTABLE                         R18 4 1
      187 GETUPVAL                         R21 1
      188 JUMPIFNOT                        R21 ; [+19]
      189 GETUPVAL                         R20 0
      190 GETTABLEKS                       R20 R20 K11 ["createElement"]
      192 LOADK                            R21 K29 ["UIListLayout"]
      193 DUPTABLE                         R22 K64 [{"SortOrder", "FillDirection", "HorizontalAlignment"}]
      194 GETIMPORT                        R23 K33 [Enum.SortOrder.LayoutOrder]
      196 SETTABLEKS                       R23 R22 K30 ["SortOrder"]
      198 GETIMPORT                        R23 K66 [Enum.FillDirection.Vertical]
      200 SETTABLEKS                       R23 R22 K31 ["FillDirection"]
      202 GETIMPORT                        R23 K68 [Enum.HorizontalAlignment.Center]
      204 SETTABLEKS                       R23 R22 K63 ["HorizontalAlignment"]
      206 CALL                             R20 2 1
      207 JUMP                             ; [+1]
      208 LOADNIL                          R20
      209 SETTABLEKS                       R20 R18 K25 ["Layout"]
      211 GETUPVAL                         R20 0
      212 GETTABLEKS                       R20 R20 K11 ["createElement"]
      214 LOADK                            R21 K69 ["ImageLabel"]
      215 DUPTABLE                         R22 K73 [{["Position"], ["AnchorPoint"], ["Size"], ["Image"], ["BackgroundTransparency"] = 1}]
      216 GETUPVAL                         R24 1
      217 JUMPIFNOT                        R24 ; [+2]
      218 LOADNIL                          R23
      219 JUMP                             ; [+9]
      220 GETIMPORT                        R23 K23 [UDim2.new]
      222 LOADK                            R24 K74 [0.5]
      223 LOADN                            R25 0
      224 LOADN                            R26 0
      225 GETTABLEKS                       R28 R3 K76 ["ImageLabelSize"]
      227 DIVK                             R27 R28 K75 [2]
      228 CALL                             R23 4 1
      229 SETTABLEKS                       R23 R22 K70 ["Position"]
      231 GETUPVAL                         R24 1
      232 JUMPIFNOT                        R24 ; [+2]
      233 LOADNIL                          R23
      234 JUMP                             ; [+5]
      235 GETIMPORT                        R23 K78 [Vector2.new]
      237 LOADK                            R24 K74 [0.5]
      238 LOADK                            R25 K74 [0.5]
      239 CALL                             R23 2 1
      240 SETTABLEKS                       R23 R22 K71 ["AnchorPoint"]
      242 GETIMPORT                        R23 K45 [UDim2.fromOffset]
      244 GETTABLEKS                       R24 R3 K76 ["ImageLabelSize"]
      246 GETTABLEKS                       R25 R3 K76 ["ImageLabelSize"]
      248 CALL                             R23 2 1
      249 SETTABLEKS                       R23 R22 K14 ["Size"]
      251 SETTABLEKS                       R7 R22 K72 ["Image"]
      253 CALL                             R20 2 1
      254 SETTABLEKS                       R20 R18 K69 ["ImageLabel"]
      256 GETUPVAL                         R20 0
      257 GETTABLEKS                       R20 R20 K11 ["createElement"]
      259 GETUPVAL                         R21 2
      260 DUPTABLE                         R22 K80 [{["AutomaticSize"], ["Position"], ["AnchorPoint"], ["Size"], ["LayoutOrder"], ["Text"], ["StyleModifier"], ["Style"] = "Label", ["TextWrapped"] = True}]
      261 GETUPVAL                         R24 1
      262 JUMPIFNOT                        R24 ; [+3]
      263 GETIMPORT                        R23 K43 [Enum.AutomaticSize.Y]
      265 JUMP                             ; [+1]
      266 LOADNIL                          R23
      267 SETTABLEKS                       R23 R22 K13 ["AutomaticSize"]
      269 GETUPVAL                         R24 1
      270 JUMPIFNOT                        R24 ; [+2]
      271 LOADNIL                          R23
      272 JUMP                             ; [+10]
      273 GETIMPORT                        R23 K23 [UDim2.new]
      275 LOADK                            R24 K74 [0.5]
      276 LOADN                            R25 0
      277 LOADN                            R26 1
      278 GETTABLEKS                       R29 R3 K81 ["TextLabelSize"]
      280 MINUS                            R28 R29
      281 DIVK                             R27 R28 K75 [2]
      282 CALL                             R23 4 1
      283 SETTABLEKS                       R23 R22 K70 ["Position"]
      285 GETUPVAL                         R24 1
      286 JUMPIFNOT                        R24 ; [+2]
      287 LOADNIL                          R23
      288 JUMP                             ; [+5]
      289 GETIMPORT                        R23 K78 [Vector2.new]
      291 LOADK                            R24 K74 [0.5]
      292 LOADK                            R25 K74 [0.5]
      293 CALL                             R23 2 1
      294 SETTABLEKS                       R23 R22 K71 ["AnchorPoint"]
      296 GETUPVAL                         R24 1
      297 JUMPIFNOT                        R24 ; [+7]
      298 GETIMPORT                        R23 K45 [UDim2.fromOffset]
      300 GETTABLEKS                       R24 R3 K56 ["ImageButtonSize"]
      302 LOADN                            R25 0
      303 CALL                             R23 2 1
      304 JUMP                             ; [+8]
      305 GETIMPORT                        R23 K23 [UDim2.new]
      307 LOADN                            R24 1
      308 LOADN                            R25 0
      309 LOADN                            R26 0
      310 GETTABLEKS                       R27 R3 K81 ["TextLabelSize"]
      312 CALL                             R23 4 1
      313 SETTABLEKS                       R23 R22 K14 ["Size"]
      315 GETUPVAL                         R24 1
      316 JUMPIFNOT                        R24 ; [+2]
      317 LOADN                            R23 2
      318 JUMP                             ; [+1]
      319 LOADNIL                          R23
      320 SETTABLEKS                       R23 R22 K3 ["LayoutOrder"]
      322 SETTABLEKS                       R6 R22 K36 ["Text"]
      324 JUMPIFNOT                        R8 ; [+2]
      325 LOADNIL                          R23
      326 JUMP                             ; [+3]
      327 GETUPVAL                         R23 3
      328 GETTABLEKS                       R23 R23 K47 ["Disabled"]
      330 SETTABLEKS                       R23 R22 K37 ["StyleModifier"]
      332 CALL                             R20 2 1
      333 SETTABLEKS                       R20 R18 K82 ["TextLabel"]
      335 GETUPVAL                         R20 1
      336 JUMPIFNOT                        R20 ; [+2]
      337 LOADNIL                          R19
      338 JUMP                             ; [+6]
      339 GETUPVAL                         R19 0
      340 GETTABLEKS                       R19 R19 K11 ["createElement"]
      342 GETUPVAL                         R20 4
      343 DUPTABLE                         R21 K85 [{["Cursor"] = "PointingHand"}]
      344 CALL                             R19 2 1
      345 SETLIST                          R18 R19 1 [1]
      347 CALL                             R15 3 1
      348 SETTABLEKS                       R15 R14 K27 ["Button"]
      350 CALL                             R11 3 -1
      351 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K9 [game]
       25 LOADK                            R5 K10 ["LocalizationToolsFixLabeledImageButton"]
       26 LOADB                            R6 0
       27 NAMECALL                         R3 R3 K11 ["DefineFastFlag"]
       29 CALL                             R3 3 1
       30 GETTABLEKS                       R4 R2 K12 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K13 ["withContext"]
       34 GETTABLEKS                       R6 R2 K14 ["UI"]
       36 GETTABLEKS                       R7 R6 K15 ["HoverArea"]
       38 GETTABLEKS                       R8 R6 K16 ["TextLabel"]
       40 GETTABLEKS                       R9 R2 K17 ["Util"]
       42 GETTABLEKS                       R9 R9 K18 ["StyleModifier"]
       44 GETTABLEKS                       R10 R1 K19 ["PureComponent"]
       46 LOADK                            R12 K20 ["LabeledImageButton"]
       47 NAMECALL                         R10 R10 K21 ["extend"]
       49 CALL                             R10 2 1
       50 DUPCLOSURE                       R11 K22 [PROTO_2]
       51 SETTABLEKS                       R11 R10 K23 ["init"]
       53 DUPCLOSURE                       R11 K24 [PROTO_4]
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R3
       56 CAPTURE                          VAL R8
       57 CAPTURE                          VAL R9
       58 CAPTURE                          VAL R7
       59 SETTABLEKS                       R11 R10 K25 ["render"]
       61 MOVE                             R11 R5
       62 DUPTABLE                         R12 K27 [{"Stylizer"}]
       63 GETTABLEKS                       R13 R4 K26 ["Stylizer"]
       65 SETTABLEKS                       R13 R12 K26 ["Stylizer"]
       67 CALL                             R11 1 1
       68 MOVE                             R12 R10
       69 CALL                             R11 1 1
       70 MOVE                             R10 R11
       71 RETURN                           R10 1
