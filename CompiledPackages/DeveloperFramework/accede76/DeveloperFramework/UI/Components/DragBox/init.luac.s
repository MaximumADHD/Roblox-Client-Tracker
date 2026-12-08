PROTO_0:
        0 GETIMPORT                        R0 K2 [Vector2.new]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["props"]
        5 GETTABLEKS                       R2 R2 K4 ["MaxX"]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K3 ["props"]
       10 GETTABLEKS                       R3 R3 K5 ["MinX"]
       12 SUB                              R1 R2 R3
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K3 ["props"]
       16 GETTABLEKS                       R3 R3 K6 ["MaxY"]
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K3 ["props"]
       21 GETTABLEKS                       R4 R4 K7 ["MinY"]
       23 SUB                              R2 R3 R4
       24 CALL                             R0 2 1
       25 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["MinX"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["MaxX"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K0 ["props"]
       13 GETTABLEKS                       R3 R3 K3 ["MinY"]
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K0 ["props"]
       18 GETTABLEKS                       R4 R4 K4 ["MaxY"]
       20 GETIMPORT                        R5 K7 [Vector2.new]
       22 GETTABLEKS                       R7 R0 K8 ["X"]
       24 FASTCALL3                        MATH_CLAMP R7 R1 R2
       26 MOVE                             R8 R1
       27 MOVE                             R9 R2
       28 GETIMPORT                        R6 K11 [math.clamp]
       30 CALL                             R6 3 1
       31 GETTABLEKS                       R8 R0 K12 ["Y"]
       33 FASTCALL3                        MATH_CLAMP R8 R3 R4
       35 MOVE                             R9 R3
       36 MOVE                             R10 R4
       37 GETIMPORT                        R7 K11 [math.clamp]
       39 CALL                             R7 3 1
       40 CALL                             R5 2 -1
       41 RETURN                           R5 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["dragBoxFrameRef"]
        3 NAMECALL                         R1 R1 K1 ["getValue"]
        5 CALL                             R1 1 1
        6 LOADN                            R2 0
        7 LOADN                            R3 0
        8 GETIMPORT                        R4 K4 [Vector2.new]
       10 LOADN                            R5 0
       11 LOADN                            R6 0
       12 CALL                             R4 2 1
       13 GETTABLEKS                       R6 R0 K5 ["Position"]
       15 GETTABLEKS                       R6 R6 K6 ["X"]
       17 GETTABLEKS                       R7 R1 K7 ["AbsolutePosition"]
       19 GETTABLEKS                       R7 R7 K6 ["X"]
       21 SUB                              R5 R6 R7
       22 GETTABLEKS                       R7 R1 K8 ["AbsoluteSize"]
       24 GETTABLEKS                       R7 R7 K6 ["X"]
       26 DIV                              R6 R5 R7
       27 LOADN                            R9 0
       28 LOADN                            R10 1
       29 FASTCALL3                        MATH_CLAMP R6 R9 R10
       31 MOVE                             R8 R6
       32 GETIMPORT                        R7 K11 [math.clamp]
       34 CALL                             R7 3 1
       35 MOVE                             R6 R7
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K12 ["props"]
       39 GETTABLEKS                       R7 R7 K13 ["MinX"]
       41 GETUPVAL                         R9 0
       42 GETTABLEKS                       R9 R9 K14 ["getTotalRange"]
       44 CALL                             R9 0 1
       45 GETTABLEKS                       R9 R9 K6 ["X"]
       47 MUL                              R8 R6 R9
       48 ADD                              R2 R7 R8
       49 GETTABLEKS                       R8 R0 K5 ["Position"]
       51 GETTABLEKS                       R8 R8 K15 ["Y"]
       53 GETTABLEKS                       R9 R1 K7 ["AbsolutePosition"]
       55 GETTABLEKS                       R9 R9 K15 ["Y"]
       57 SUB                              R7 R8 R9
       58 GETTABLEKS                       R9 R1 K8 ["AbsoluteSize"]
       60 GETTABLEKS                       R9 R9 K15 ["Y"]
       62 DIV                              R8 R7 R9
       63 LOADN                            R11 0
       64 LOADN                            R12 1
       65 FASTCALL3                        MATH_CLAMP R8 R11 R12
       67 MOVE                             R10 R8
       68 GETIMPORT                        R9 K11 [math.clamp]
       70 CALL                             R9 3 1
       71 MOVE                             R8 R9
       72 GETUPVAL                         R9 0
       73 GETTABLEKS                       R9 R9 K12 ["props"]
       75 GETTABLEKS                       R9 R9 K16 ["MinY"]
       77 GETUPVAL                         R11 0
       78 GETTABLEKS                       R11 R11 K14 ["getTotalRange"]
       80 CALL                             R11 0 1
       81 GETTABLEKS                       R11 R11 K15 ["Y"]
       83 MUL                              R10 R8 R11
       84 ADD                              R3 R9 R10
       85 GETIMPORT                        R9 K4 [Vector2.new]
       87 MOVE                             R10 R2
       88 MOVE                             R11 R3
       89 CALL                             R9 2 1
       90 MOVE                             R4 R9
       91 GETUPVAL                         R9 0
       92 GETTABLEKS                       R9 R9 K17 ["getClampedValue"]
       94 MOVE                             R10 R4
       95 CALL                             R9 1 -1
       96 RETURN                           R9 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getMouseClickValue"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["OnValueChanged"]
       10 MOVE                             R3 R1
       11 CALL                             R2 1 0
       12 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K1 ["Disabled"]
        8 JUMPIFNOT                        R3 ; [+1]
        9 RETURN                           R0 0
       10 JUMPIFNOT                        R2 ; [+22]
       11 GETUPVAL                         R3 1
       12 DUPTABLE                         R5 K4 [{["pressed"] = True}]
       13 NAMECALL                         R3 R3 K5 ["setState"]
       15 CALL                             R3 2 0
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K0 ["props"]
       19 GETTABLEKS                       R3 R3 K6 ["OnChangeBegan"]
       21 JUMPIFNOT                        R3 ; [+6]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K0 ["props"]
       25 GETTABLEKS                       R3 R3 K6 ["OnChangeBegan"]
       27 CALL                             R3 0 0
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K7 ["setValuesFromInput"]
       31 MOVE                             R4 R1
       32 CALL                             R3 1 0
       33 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["Disabled"]
        5 JUMPIFNOT                        R2 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["state"]
       10 GETTABLEKS                       R2 R2 K3 ["pressed"]
       12 JUMPIFNOT                        R2 ; [+11]
       13 GETTABLEKS                       R2 R1 K4 ["UserInputType"]
       15 GETIMPORT                        R3 K7 [Enum.UserInputType.MouseMovement]
       17 JUMPIFNOTEQ                      R2 R3 ; [+6]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K8 ["setValuesFromInput"]
       22 MOVE                             R3 R1
       23 CALL                             R2 1 0
       24 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K1 ["Disabled"]
        8 JUMPIF                           R3 ; [+6]
        9 JUMPIFNOT                        R2 ; [+5]
       10 GETUPVAL                         R3 1
       11 DUPTABLE                         R5 K4 [{["pressed"] = False}]
       12 NAMECALL                         R3 R3 K5 ["setState"]
       14 CALL                             R3 2 0
       15 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["dragBoxFrameRef"]
        6 DUPTABLE                         R1 K4 [{["pressed"] = False}]
        7 SETTABLEKS                       R1 R0 K5 ["state"]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K6 ["getTotalRange"]
       13 NEWCLOSURE                       R1 P1
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R1 R0 K7 ["getClampedValue"]
       17 NEWCLOSURE                       R1 P2
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R1 R0 K8 ["getMouseClickValue"]
       21 NEWCLOSURE                       R1 P3
       22 CAPTURE                          VAL R0
       23 SETTABLEKS                       R1 R0 K9 ["setValuesFromInput"]
       25 NEWCLOSURE                       R1 P4
       26 CAPTURE                          UPVAL U1
       27 CAPTURE                          VAL R0
       28 SETTABLEKS                       R1 R0 K10 ["onInputBegan"]
       30 NEWCLOSURE                       R1 P5
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R1 R0 K11 ["onInputChanged"]
       34 NEWCLOSURE                       R1 P6
       35 CAPTURE                          UPVAL U1
       36 CAPTURE                          VAL R0
       37 SETTABLEKS                       R1 R0 K12 ["onInputEnded"]
       39 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R4 R1 K3 ["Tooltip"]
        6 ORK                              R3 R4 K2 []
        7 LOADB                            R4 0
        8 JUMPIFEQKNIL                     R3 ; [+5]
       10 JUMPIFNOTEQKS                    R3 K4 [""] ; [+2]
       12 LOADB                            R4 0 +1
       13 LOADB                            R4 1
       14 GETTABLEKS                       R5 R1 K5 ["AnchorPoint"]
       16 GETTABLEKS                       R6 R1 K6 ["Disabled"]
       18 GETTABLEKS                       R7 R1 K7 ["MinX"]
       20 GETTABLEKS                       R8 R1 K8 ["MinY"]
       22 GETTABLEKS                       R9 R1 K9 ["LayoutOrder"]
       24 GETTABLEKS                       R10 R1 K10 ["Position"]
       26 GETTABLEKS                       R11 R1 K11 ["Value"]
       28 GETUPVAL                         R12 0
       29 GETTABLEKS                       R13 R1 K12 ["Size"]
       31 GETTABLEKS                       R14 R2 K12 ["Size"]
       33 GETIMPORT                        R15 K15 [UDim2.fromScale]
       35 LOADN                            R16 1
       36 LOADN                            R17 1
       37 CALL                             R15 2 -1
       38 CALL                             R12 -1 1
       39 GETTABLEKS                       R13 R1 K16 ["HorizontalDragTolerance"]
       41 GETTABLEKS                       R14 R1 K17 ["VerticalDragTolerance"]
       43 GETTABLEKS                       R15 R2 K18 ["BackgroundStyle"]
       45 GETTABLEKS                       R16 R2 K19 ["OutlineStyle"]
       47 GETTABLEKS                       R17 R2 K20 ["KnobSize"]
       49 JUMPIF                           R17 ; [+3]
       50 GETIMPORT                        R17 K23 [Vector2.new]
       52 CALL                             R17 0 1
       53 GETTABLEKS                       R18 R2 K24 ["KnobBackground"]
       55 GETTABLEKS                       R19 R2 K25 ["KnobBackgroundStyle"]
       57 JUMPIF                           R19 ; [+2]
       58 NEWTABLE                         R19 0 0
       60 GETTABLEKS                       R20 R2 K25 ["KnobBackgroundStyle"]
       62 JUMPIF                           R20 ; [+2]
       63 NEWTABLE                         R20 0 0
       65 GETTABLEKS                       R23 R11 K26 ["X"]
       67 SUB                              R22 R23 R7
       68 GETTABLEKS                       R23 R0 K27 ["getTotalRange"]
       70 CALL                             R23 0 1
       71 GETTABLEKS                       R23 R23 K26 ["X"]
       73 DIV                              R21 R22 R23
       74 GETTABLEKS                       R24 R11 K28 ["Y"]
       76 SUB                              R23 R24 R8
       77 GETTABLEKS                       R24 R0 K27 ["getTotalRange"]
       79 CALL                             R24 0 1
       80 GETTABLEKS                       R24 R24 K28 ["Y"]
       82 DIV                              R22 R23 R24
       83 LOADNIL                          R23
       84 JUMPIFNOT                        R6 ; [+3]
       85 GETUPVAL                         R24 1
       86 GETTABLEKS                       R23 R24 K6 ["Disabled"]
       88 GETTABLEKS                       R24 R1 K29 ["OnRightClick"]
       90 GETTABLEKS                       R25 R2 K30 ["ForegroundStyle"]
       92 LOADB                            R26 0
       93 JUMPIFEQKNIL                     R25 ; [+8]
       95 LOADB                            R26 1
       96 JUMPIFNOTEQKN                    R21 K31 [0.5] ; [+5]
       98 JUMPIFNOTEQKN                    R22 K31 [0.5] ; [+2]
      100 LOADB                            R26 0 +1
      101 LOADB                            R26 1
      102 GETUPVAL                         R27 2
      103 GETTABLEKS                       R27 R27 K32 ["createElement"]
      105 LOADK                            R28 K33 ["Frame"]
      106 NEWTABLE                         R29 8 0
      108 SETTABLEKS                       R5 R29 K5 ["AnchorPoint"]
      110 LOADN                            R30 1
      111 SETTABLEKS                       R30 R29 K34 ["BackgroundTransparency"]
      113 SETTABLEKS                       R9 R29 K9 ["LayoutOrder"]
      115 SETTABLEKS                       R10 R29 K10 ["Position"]
      117 GETIMPORT                        R30 K35 [UDim2.new]
      119 GETIMPORT                        R31 K37 [UDim.new]
      121 GETTABLEKS                       R32 R12 K26 ["X"]
      123 GETTABLEKS                       R32 R32 K38 ["Scale"]
      125 GETTABLEKS                       R34 R12 K26 ["X"]
      127 GETTABLEKS                       R34 R34 K39 ["Offset"]
      129 GETTABLEKS                       R35 R17 K26 ["X"]
      131 SUB                              R33 R34 R35
      132 CALL                             R31 2 1
      133 GETTABLEKS                       R32 R12 K28 ["Y"]
      135 CALL                             R30 2 1
      136 SETTABLEKS                       R30 R29 K12 ["Size"]
      138 GETUPVAL                         R30 2
      139 GETTABLEKS                       R30 R30 K40 ["Ref"]
      141 GETTABLEKS                       R31 R0 K41 ["dragBoxFrameRef"]
      143 SETTABLE                         R31 R29 R30
      144 DUPTABLE                         R30 K47 [{"Border", "Background", "Knob", "Tooltip", "ClickHandler", "HoverArea"}]
      145 GETUPVAL                         R31 2
      146 GETTABLEKS                       R31 R31 K32 ["createElement"]
      148 LOADK                            R32 K48 ["UIStroke"]
      149 DUPTABLE                         R33 K51 [{"ApplyStrokeMode", "Color"}]
      150 GETIMPORT                        R34 K53 [Enum.ApplyStrokeMode.Border]
      152 SETTABLEKS                       R34 R33 K49 ["ApplyStrokeMode"]
      154 GETTABLEKS                       R34 R16 K50 ["Color"]
      156 SETTABLEKS                       R34 R33 K50 ["Color"]
      158 CALL                             R31 2 1
      159 SETTABLEKS                       R31 R30 K42 ["Border"]
      161 GETUPVAL                         R31 2
      162 GETTABLEKS                       R31 R31 K32 ["createElement"]
      164 GETUPVAL                         R32 3
      165 DUPTABLE                         R33 K56 [{"Style", "StyleModifier", "Size"}]
      166 SETTABLEKS                       R15 R33 K54 ["Style"]
      168 SETTABLEKS                       R23 R33 K55 ["StyleModifier"]
      170 GETIMPORT                        R34 K15 [UDim2.fromScale]
      172 LOADN                            R35 1
      173 LOADN                            R36 1
      174 CALL                             R34 2 1
      175 SETTABLEKS                       R34 R33 K12 ["Size"]
      177 CALL                             R31 2 1
      178 SETTABLEKS                       R31 R30 K43 ["Background"]
      180 GETUPVAL                         R31 2
      181 GETTABLEKS                       R31 R31 K32 ["createElement"]
      183 GETUPVAL                         R32 4
      184 DUPTABLE                         R33 K61 [{["Background"], ["BackgroundStyle"], ["BackgroundStyleModifier"], ["Position"], ["Size"], ["ZIndex"] = 3, ["ImageColor3"]}]
      185 SETTABLEKS                       R18 R33 K43 ["Background"]
      187 SETTABLEKS                       R19 R33 K18 ["BackgroundStyle"]
      189 SETTABLEKS                       R23 R33 K57 ["BackgroundStyleModifier"]
      191 GETIMPORT                        R34 K15 [UDim2.fromScale]
      193 MOVE                             R35 R21
      194 MOVE                             R36 R22
      195 CALL                             R34 2 1
      196 SETTABLEKS                       R34 R33 K10 ["Position"]
      198 GETIMPORT                        R34 K63 [UDim2.fromOffset]
      200 GETTABLEKS                       R35 R17 K26 ["X"]
      202 GETTABLEKS                       R36 R17 K28 ["Y"]
      204 CALL                             R34 2 1
      205 SETTABLEKS                       R34 R33 K12 ["Size"]
      207 JUMPIFNOT                        R26 ; [+3]
      208 GETTABLEKS                       R34 R25 K50 ["Color"]
      210 JUMP                             ; [+2]
      211 GETTABLEKS                       R34 R20 K50 ["Color"]
      213 SETTABLEKS                       R34 R33 K60 ["ImageColor3"]
      215 CALL                             R31 2 1
      216 SETTABLEKS                       R31 R30 K44 ["Knob"]
      218 MOVE                             R31 R4
      219 JUMPIFNOT                        R31 ; [+12]
      220 GETUPVAL                         R31 2
      221 GETTABLEKS                       R31 R31 K32 ["createElement"]
      223 GETUPVAL                         R32 5
      224 DUPTABLE                         R33 K69 [{["MaxWidth"] = 1000, ["Text"], ["TextXAlignment"], ["ZIndex"] = 5}]
      225 SETTABLEKS                       R3 R33 K66 ["Text"]
      227 GETIMPORT                        R34 K71 [Enum.TextXAlignment.Left]
      229 SETTABLEKS                       R34 R33 K67 ["TextXAlignment"]
      231 CALL                             R31 2 1
      232 SETTABLEKS                       R31 R30 K3 ["Tooltip"]
      234 NOT                              R31 R6
      235 JUMPIFNOT                        R31 ; [+81]
      236 GETUPVAL                         R31 2
      237 GETTABLEKS                       R31 R31 K32 ["createElement"]
      239 LOADK                            R32 K72 ["ImageButton"]
      240 NEWTABLE                         R33 16 0
      242 GETIMPORT                        R34 K23 [Vector2.new]
      244 LOADK                            R35 K31 [0.5]
      245 LOADK                            R36 K31 [0.5]
      246 CALL                             R34 2 1
      247 SETTABLEKS                       R34 R33 K5 ["AnchorPoint"]
      249 LOADN                            R34 1
      250 SETTABLEKS                       R34 R33 K34 ["BackgroundTransparency"]
      252 GETIMPORT                        R34 K15 [UDim2.fromScale]
      254 LOADK                            R35 K31 [0.5]
      255 LOADK                            R36 K31 [0.5]
      256 CALL                             R34 2 1
      257 SETTABLEKS                       R34 R33 K10 ["Position"]
      259 GETIMPORT                        R34 K35 [UDim2.new]
      261 LOADN                            R35 1
      262 GETTABLEKS                       R37 R0 K73 ["state"]
      264 GETTABLEKS                       R37 R37 K74 ["pressed"]
      266 JUMPIFNOT                        R37 ; [+2]
      267 MOVE                             R36 R13
      268 JUMPIF                           R36 ; [+2]
      269 GETTABLEKS                       R36 R17 K26 ["X"]
      271 LOADN                            R37 1
      272 GETTABLEKS                       R39 R0 K73 ["state"]
      274 GETTABLEKS                       R39 R39 K74 ["pressed"]
      276 JUMPIFNOT                        R39 ; [+2]
      277 MOVE                             R38 R14
      278 JUMPIF                           R38 ; [+1]
      279 LOADN                            R38 0
      280 CALL                             R34 4 1
      281 SETTABLEKS                       R34 R33 K12 ["Size"]
      283 LOADN                            R34 4
      284 SETTABLEKS                       R34 R33 K58 ["ZIndex"]
      286 GETUPVAL                         R34 2
      287 GETTABLEKS                       R34 R34 K75 ["Event"]
      289 GETTABLEKS                       R34 R34 K76 ["InputBegan"]
      291 GETTABLEKS                       R35 R0 K77 ["onInputBegan"]
      293 SETTABLE                         R35 R33 R34
      294 GETUPVAL                         R34 2
      295 GETTABLEKS                       R34 R34 K75 ["Event"]
      297 GETTABLEKS                       R34 R34 K78 ["InputChanged"]
      299 GETTABLEKS                       R35 R0 K79 ["onInputChanged"]
      301 SETTABLE                         R35 R33 R34
      302 GETUPVAL                         R34 2
      303 GETTABLEKS                       R34 R34 K75 ["Event"]
      305 GETTABLEKS                       R34 R34 K80 ["InputEnded"]
      307 GETTABLEKS                       R35 R0 K81 ["onInputEnded"]
      309 SETTABLE                         R35 R33 R34
      310 GETUPVAL                         R34 2
      311 GETTABLEKS                       R34 R34 K75 ["Event"]
      313 GETTABLEKS                       R34 R34 K82 ["MouseButton2Click"]
      315 SETTABLE                         R24 R33 R34
      316 CALL                             R31 2 1
      317 SETTABLEKS                       R31 R30 K45 ["ClickHandler"]
      319 NOT                              R31 R6
      320 JUMPIFNOT                        R31 ; [+6]
      321 GETUPVAL                         R31 2
      322 GETTABLEKS                       R31 R31 K32 ["createElement"]
      324 GETUPVAL                         R32 6
      325 DUPTABLE                         R33 K85 [{["Cursor"] = "PointingHand"}]
      326 CALL                             R31 2 1
      327 SETTABLEKS                       R31 R30 K46 ["HoverArea"]
      329 CALL                             R27 3 -1
      330 RETURN                           R27 -1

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
       27 GETTABLEKS                       R5 R0 K10 ["Util"]
       29 CALL                             R4 1 1
       30 GETIMPORT                        R5 K6 [require]
       32 GETTABLEKS                       R6 R0 K10 ["Util"]
       34 GETTABLEKS                       R6 R6 K11 ["Typecheck"]
       36 CALL                             R5 1 1
       37 GETTABLEKS                       R6 R4 K12 ["prioritize"]
       39 GETIMPORT                        R7 K6 [require]
       41 GETTABLEKS                       R8 R0 K10 ["Util"]
       43 GETTABLEKS                       R8 R8 K13 ["StyleModifier"]
       45 CALL                             R7 1 1
       46 GETTABLEKS                       R8 R0 K2 ["UI"]
       48 GETIMPORT                        R9 K6 [require]
       50 GETTABLEKS                       R10 R8 K14 ["Components"]
       52 GETTABLEKS                       R10 R10 K15 ["Container"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K6 [require]
       57 GETTABLEKS                       R11 R8 K14 ["Components"]
       59 GETTABLEKS                       R11 R11 K16 ["Pane"]
       61 CALL                             R10 1 1
       62 GETIMPORT                        R11 K6 [require]
       64 GETTABLEKS                       R12 R8 K14 ["Components"]
       66 GETTABLEKS                       R12 R12 K17 ["HoverArea"]
       68 CALL                             R11 1 1
       69 GETIMPORT                        R12 K6 [require]
       71 GETTABLEKS                       R13 R8 K14 ["Components"]
       73 GETTABLEKS                       R13 R13 K18 ["Tooltip"]
       75 CALL                             R12 1 1
       76 GETTABLEKS                       R13 R1 K19 ["PureComponent"]
       78 LOADK                            R15 K20 ["DragBox"]
       79 NAMECALL                         R13 R13 K21 ["extend"]
       81 CALL                             R13 2 1
       82 GETTABLEKS                       R14 R5 K22 ["wrap"]
       84 MOVE                             R15 R13
       85 GETIMPORT                        R16 K1 [script]
       87 CALL                             R14 2 0
       88 DUPTABLE                         R14 K34 [{["Disabled"] = False, ["MinX"] = -1, ["MinY"] = -1, ["MaxX"] = 1, ["MaxY"] = 1, ["HorizontalDragTolerance"] = 300, ["VerticalDragTolerance"] = 300}]
       89 SETTABLEKS                       R14 R13 K35 ["defaultProps"]
       91 GETTABLEKS                       R14 R4 K36 ["isInputMainPress"]
       93 DUPCLOSURE                       R15 K37 [PROTO_7]
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R14
       96 SETTABLEKS                       R15 R13 K38 ["init"]
       98 DUPCLOSURE                       R15 K39 [PROTO_8]
       99 CAPTURE                          VAL R6
      100 CAPTURE                          VAL R7
      101 CAPTURE                          VAL R1
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R9
      104 CAPTURE                          VAL R12
      105 CAPTURE                          VAL R11
      106 SETTABLEKS                       R15 R13 K40 ["render"]
      108 MOVE                             R15 R3
      109 DUPTABLE                         R16 K43 [{"Mouse", "Stylizer"}]
      110 GETTABLEKS                       R17 R2 K41 ["Mouse"]
      112 SETTABLEKS                       R17 R16 K41 ["Mouse"]
      114 GETTABLEKS                       R17 R2 K42 ["Stylizer"]
      116 SETTABLEKS                       R17 R16 K42 ["Stylizer"]
      118 CALL                             R15 1 1
      119 MOVE                             R16 R13
      120 CALL                             R15 1 1
      121 MOVE                             R13 R15
      122 RETURN                           R13 1
