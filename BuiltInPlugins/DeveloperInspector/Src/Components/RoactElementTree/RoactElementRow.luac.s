PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["props"]
        8 GETTABLEKS                       R0 R0 K5 ["OnEnterRow"]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K4 ["props"]
       13 GETTABLEKS                       R1 R1 K6 ["Row"]
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["props"]
        8 GETTABLEKS                       R0 R0 K5 ["OnLeaveRow"]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K4 ["props"]
       13 GETTABLEKS                       R1 R1 K6 ["Row"]
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFNOTEQ                      R2 R3 ; [+12]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["props"]
        9 GETTABLEKS                       R2 R2 K5 ["OnSelect"]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K4 ["props"]
       14 GETTABLEKS                       R3 R3 K6 ["Row"]
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnToggle"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["props"]
        8 GETTABLEKS                       R1 R1 K2 ["Row"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K4 ["createRef"]
        6 CALL                             R1 0 1
        7 SETTABLEKS                       R1 R0 K5 ["containerRef"]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K6 ["onMouseEnter"]
       13 NEWCLOSURE                       R1 P1
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R1 R0 K7 ["onMouseLeave"]
       17 NEWCLOSURE                       R1 P2
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R1 R0 K8 ["onInputBegan"]
       21 NEWCLOSURE                       R1 P3
       22 CAPTURE                          VAL R0
       23 SETTABLEKS                       R1 R0 K9 ["onToggle"]
       25 RETURN                           R0 0

PROTO_5:
        0 NAMECALL                         R1 R0 K0 ["isFlashing"]
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+9]
        4 GETTABLEKS                       R3 R0 K1 ["props"]
        6 GETTABLEKS                       R3 R3 K2 ["Flash"]
        8 GETTABLEKS                       R3 R3 K3 ["heat"]
       10 NAMECALL                         R1 R0 K4 ["flash"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Flash"]
        4 JUMPIFNOT                        R1 ; [+11]
        5 GETIMPORT                        R3 K4 [os.clock]
        7 CALL                             R3 0 1
        8 GETTABLEKS                       R4 R1 K5 ["time"]
       10 SUB                              R2 R3 R4
       11 LOADN                            R3 1
       12 JUMPIFNOTLT                      R2 R3 ; [+3]
       14 LOADB                            R3 1
       15 RETURN                           R3 1
       16 LOADB                            R2 0
       17 RETURN                           R2 1

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["containerRef"]
        2 NAMECALL                         R2 R2 K1 ["getValue"]
        4 CALL                             R2 1 1
        5 JUMPIF                           R2 ; [+1]
        6 RETURN                           R0 0
        7 GETTABLEKS                       R3 R0 K2 ["flashTween"]
        9 JUMPIFNOT                        R3 ; [+5]
       10 GETTABLEKS                       R3 R0 K2 ["flashTween"]
       12 NAMECALL                         R3 R3 K3 ["Cancel"]
       14 CALL                             R3 1 0
       15 GETIMPORT                        R3 K6 [TweenInfo.new]
       17 LOADN                            R4 1
       18 GETIMPORT                        R5 K10 [Enum.EasingStyle.Linear]
       20 CALL                             R3 2 1
       21 GETUPVAL                         R4 0
       22 MOVE                             R6 R2
       23 MOVE                             R7 R3
       24 DUPTABLE                         R8 K12 [{"BackgroundColor3"}]
       25 GETTABLEKS                       R9 R0 K13 ["props"]
       27 GETTABLEKS                       R9 R9 K14 ["Style"]
       29 GETTABLEKS                       R9 R9 K15 ["BackgroundColor"]
       31 SETTABLEKS                       R9 R8 K11 ["BackgroundColor3"]
       33 NAMECALL                         R4 R4 K16 ["Create"]
       35 CALL                             R4 4 1
       36 SETTABLEKS                       R4 R0 K2 ["flashTween"]
       38 LOADN                            R5 0
       39 MULK                             R7 R1 K18 [10]
       40 SUBRK                            R6 K17 [255] R7
       41 FASTCALL2                        MATH_MAX R5 R6 ; [+3]
       43 GETIMPORT                        R4 K21 [math.max]
       45 CALL                             R4 2 1
       46 GETIMPORT                        R5 K24 [Color3.fromRGB]
       48 LOADN                            R6 255
       49 MOVE                             R7 R4
       50 LOADN                            R8 100
       51 CALL                             R5 3 1
       52 SETTABLEKS                       R5 R2 K11 ["BackgroundColor3"]
       54 GETTABLEKS                       R5 R0 K2 ["flashTween"]
       56 NAMECALL                         R5 R5 K25 ["Play"]
       58 CALL                             R5 1 0
       59 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Style"]
        4 GETTABLEKS                       R3 R1 K2 ["IsExpanded"]
        6 GETTABLEKS                       R4 R1 K3 ["IsSelected"]
        8 GETTABLEKS                       R5 R1 K4 ["Row"]
       10 GETTABLEKS                       R6 R5 K5 ["item"]
       12 GETTABLEKS                       R7 R6 K6 ["Children"]
       14 JUMPIFNOT                        R7 ; [+8]
       15 GETUPVAL                         R8 0
       16 GETTABLEKS                       R9 R6 K6 ["Children"]
       18 CALL                             R8 1 1
       19 JUMPIFNOTEQKNIL                  R8 ; [+2]
       21 LOADB                            R7 0 +1
       22 LOADB                            R7 1
       23 GETTABLEKS                       R9 R5 K7 ["depth"]
       25 GETTABLEKS                       R10 R2 K8 ["Indent"]
       27 MUL                              R8 R9 R10
       28 GETTABLEKS                       R9 R2 K9 ["Arrow"]
       30 GETTABLEKS                       R9 R9 K10 ["Size"]
       32 GETTABLEKS                       R10 R2 K11 ["IconPadding"]
       34 GETUPVAL                         R11 1
       35 GETTABLEKS                       R12 R6 K12 ["Icon"]
       37 CALL                             R11 1 1
       38 GETTABLEKS                       R12 R11 K13 ["ImageRectSize"]
       40 JUMPIF                           R12 ; [+3]
       41 GETIMPORT                        R12 K16 [Vector2.new]
       43 CALL                             R12 0 1
       44 ADD                              R14 R8 R9
       45 LOADN                            R16 2
       46 MUL                              R15 R16 R10
       47 ADD                              R13 R14 R15
       48 GETTABLEKS                       R15 R12 K17 ["X"]
       50 LOADN                            R17 3
       51 MUL                              R16 R17 R10
       52 ADD                              R14 R15 R16
       53 GETUPVAL                         R15 2
       54 GETTABLEKS                       R15 R15 K18 ["createElement"]
       56 GETUPVAL                         R16 3
       57 NEWTABLE                         R17 8 0
       59 GETIMPORT                        R18 K21 [Enum.AutomaticSize.X]
       61 SETTABLEKS                       R18 R17 K20 ["AutomaticSize"]
       63 GETTABLEKS                       R18 R1 K22 ["Position"]
       65 SETTABLEKS                       R18 R17 K22 ["Position"]
       67 GETTABLEKS                       R18 R1 K10 ["Size"]
       69 SETTABLEKS                       R18 R17 K10 ["Size"]
       71 GETTABLEKS                       R18 R5 K23 ["index"]
       73 SETTABLEKS                       R18 R17 K24 ["LayoutOrder"]
       75 GETUPVAL                         R18 2
       76 GETTABLEKS                       R18 R18 K25 ["Ref"]
       78 GETTABLEKS                       R19 R0 K26 ["containerRef"]
       80 SETTABLE                         R19 R17 R18
       81 DUPTABLE                         R18 K29 [{"Toggle", "Label"}]
       82 JUMPIFNOT                        R7 ; [+73]
       83 GETUPVAL                         R19 2
       84 GETTABLEKS                       R19 R19 K18 ["createElement"]
       86 LOADK                            R20 K30 ["ImageButton"]
       87 NEWTABLE                         R21 16 0
       89 GETIMPORT                        R22 K32 [UDim2.new]
       91 LOADN                            R23 0
       92 ADD                              R24 R8 R10
       93 LOADK                            R25 K33 [0.5]
       94 LOADN                            R26 0
       95 CALL                             R22 4 1
       96 SETTABLEKS                       R22 R21 K22 ["Position"]
       98 GETIMPORT                        R22 K16 [Vector2.new]
      100 LOADN                            R23 0
      101 LOADK                            R24 K33 [0.5]
      102 CALL                             R22 2 1
      103 SETTABLEKS                       R22 R21 K34 ["AnchorPoint"]
      105 GETIMPORT                        R22 K36 [UDim2.fromOffset]
      107 MOVE                             R23 R9
      108 MOVE                             R24 R9
      109 CALL                             R22 2 1
      110 SETTABLEKS                       R22 R21 K10 ["Size"]
      112 LOADN                            R22 1
      113 SETTABLEKS                       R22 R21 K37 ["BackgroundTransparency"]
      115 GETTABLEKS                       R22 R2 K9 ["Arrow"]
      117 GETTABLEKS                       R22 R22 K38 ["Image"]
      119 SETTABLEKS                       R22 R21 K38 ["Image"]
      121 GETTABLEKS                       R22 R2 K9 ["Arrow"]
      123 GETTABLEKS                       R22 R22 K39 ["Color"]
      125 SETTABLEKS                       R22 R21 K40 ["ImageColor3"]
      127 GETIMPORT                        R22 K16 [Vector2.new]
      129 MOVE                             R23 R9
      130 MOVE                             R24 R9
      131 CALL                             R22 2 1
      132 SETTABLEKS                       R22 R21 K13 ["ImageRectSize"]
      134 JUMPIFNOT                        R3 ; [+5]
      135 GETTABLEKS                       R22 R2 K9 ["Arrow"]
      137 GETTABLEKS                       R22 R22 K41 ["ExpandedOffset"]
      139 JUMPIF                           R22 ; [+4]
      140 GETTABLEKS                       R22 R2 K9 ["Arrow"]
      142 GETTABLEKS                       R22 R22 K42 ["CollapsedOffset"]
      144 SETTABLEKS                       R22 R21 K43 ["ImageRectOffset"]
      146 GETUPVAL                         R22 2
      147 GETTABLEKS                       R22 R22 K44 ["Event"]
      149 GETTABLEKS                       R22 R22 K45 ["Activated"]
      151 GETTABLEKS                       R23 R0 K46 ["onToggle"]
      153 SETTABLE                         R23 R21 R22
      154 CALL                             R19 2 1
      155 JUMPIF                           R19 ; [+1]
      156 LOADNIL                          R19
      157 SETTABLEKS                       R19 R18 K27 ["Toggle"]
      159 GETUPVAL                         R19 2
      160 GETTABLEKS                       R19 R19 K18 ["createElement"]
      162 LOADK                            R20 K47 ["Frame"]
      163 NEWTABLE                         R21 16 0
      165 GETIMPORT                        R22 K21 [Enum.AutomaticSize.X]
      167 SETTABLEKS                       R22 R21 K20 ["AutomaticSize"]
      169 GETUPVAL                         R22 2
      170 GETTABLEKS                       R22 R22 K44 ["Event"]
      172 GETTABLEKS                       R22 R22 K48 ["MouseEnter"]
      174 GETTABLEKS                       R23 R0 K49 ["onMouseEnter"]
      176 SETTABLE                         R23 R21 R22
      177 GETUPVAL                         R22 2
      178 GETTABLEKS                       R22 R22 K44 ["Event"]
      180 GETTABLEKS                       R22 R22 K50 ["MouseLeave"]
      182 GETTABLEKS                       R23 R0 K51 ["onMouseLeave"]
      184 SETTABLE                         R23 R21 R22
      185 GETUPVAL                         R22 2
      186 GETTABLEKS                       R22 R22 K44 ["Event"]
      188 GETTABLEKS                       R22 R22 K52 ["InputBegan"]
      190 GETTABLEKS                       R23 R0 K53 ["onInputBegan"]
      192 SETTABLE                         R23 R21 R22
      193 GETTABLEKS                       R22 R0 K54 ["state"]
      195 GETTABLEKS                       R22 R22 K55 ["isHovering"]
      197 JUMPIF                           R22 ; [+4]
      198 JUMPIFNOT                        R4 ; [+2]
      199 LOADN                            R22 0
      200 JUMP                             ; [+1]
      201 LOADN                            R22 1
      202 SETTABLEKS                       R22 R21 K37 ["BackgroundTransparency"]
      204 LOADN                            R22 0
      205 SETTABLEKS                       R22 R21 K56 ["BorderSizePixel"]
      207 JUMPIFNOT                        R4 ; [+3]
      208 GETTABLEKS                       R22 R2 K57 ["SelectedColor"]
      210 JUMPIF                           R22 ; [+2]
      211 GETTABLEKS                       R22 R2 K58 ["HoverColor"]
      213 SETTABLEKS                       R22 R21 K59 ["BackgroundColor3"]
      215 GETIMPORT                        R22 K36 [UDim2.fromOffset]
      217 MOVE                             R23 R13
      218 LOADN                            R24 0
      219 CALL                             R22 2 1
      220 SETTABLEKS                       R22 R21 K22 ["Position"]
      222 GETIMPORT                        R22 K61 [UDim2.fromScale]
      224 LOADN                            R23 0
      225 LOADN                            R24 1
      226 CALL                             R22 2 1
      227 SETTABLEKS                       R22 R21 K10 ["Size"]
      229 DUPTABLE                         R22 K63 [{"Icon", "Text"}]
      230 GETUPVAL                         R23 2
      231 GETTABLEKS                       R23 R23 K18 ["createElement"]
      233 LOADK                            R24 K64 ["ImageLabel"]
      234 DUPTABLE                         R25 K66 [{["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageRectSize"], ["ImageRectOffset"], ["Position"], ["AnchorPoint"]}]
      235 GETIMPORT                        R26 K36 [UDim2.fromOffset]
      237 GETTABLEKS                       R27 R12 K17 ["X"]
      239 GETTABLEKS                       R28 R12 K67 ["Y"]
      241 CALL                             R26 2 1
      242 SETTABLEKS                       R26 R25 K10 ["Size"]
      244 GETTABLEKS                       R26 R11 K38 ["Image"]
      246 SETTABLEKS                       R26 R25 K38 ["Image"]
      248 SETTABLEKS                       R12 R25 K13 ["ImageRectSize"]
      250 GETTABLEKS                       R26 R11 K43 ["ImageRectOffset"]
      252 SETTABLEKS                       R26 R25 K43 ["ImageRectOffset"]
      254 GETIMPORT                        R26 K32 [UDim2.new]
      256 LOADN                            R27 0
      257 MOVE                             R28 R10
      258 LOADK                            R29 K33 [0.5]
      259 LOADN                            R30 0
      260 CALL                             R26 4 1
      261 SETTABLEKS                       R26 R25 K22 ["Position"]
      263 GETIMPORT                        R26 K16 [Vector2.new]
      265 LOADN                            R27 0
      266 LOADK                            R28 K33 [0.5]
      267 CALL                             R26 2 1
      268 SETTABLEKS                       R26 R25 K34 ["AnchorPoint"]
      270 CALL                             R23 2 1
      271 SETTABLEKS                       R23 R22 K12 ["Icon"]
      273 GETUPVAL                         R23 2
      274 GETTABLEKS                       R23 R23 K18 ["createElement"]
      276 GETUPVAL                         R24 4
      277 DUPTABLE                         R25 K71 [{"AutomaticSize", "Style", "Text", "TextColor", "Size", "Position", "TextXAlignment", "TextYAlignment"}]
      278 GETIMPORT                        R26 K21 [Enum.AutomaticSize.X]
      280 SETTABLEKS                       R26 R25 K20 ["AutomaticSize"]
      282 GETTABLEKS                       R26 R2 K62 ["Text"]
      284 SETTABLEKS                       R26 R25 K1 ["Style"]
      286 GETTABLEKS                       R27 R6 K72 ["Name"]
      288 FASTCALL1                        TOSTRING R27 ; [+2]
      289 GETIMPORT                        R26 K74 [tostring]
      291 CALL                             R26 1 1
      292 SETTABLEKS                       R26 R25 K62 ["Text"]
      294 JUMPIFNOT                        R4 ; [+3]
      295 GETTABLEKS                       R26 R2 K75 ["SelectedTextColor"]
      297 JUMPIF                           R26 ; [+1]
      298 LOADNIL                          R26
      299 SETTABLEKS                       R26 R25 K68 ["TextColor"]
      301 GETIMPORT                        R26 K61 [UDim2.fromScale]
      303 LOADN                            R27 0
      304 LOADN                            R28 1
      305 CALL                             R26 2 1
      306 SETTABLEKS                       R26 R25 K10 ["Size"]
      308 GETIMPORT                        R26 K36 [UDim2.fromOffset]
      310 MOVE                             R27 R14
      311 LOADN                            R28 0
      312 CALL                             R26 2 1
      313 SETTABLEKS                       R26 R25 K22 ["Position"]
      315 GETIMPORT                        R26 K77 [Enum.TextXAlignment.Left]
      317 SETTABLEKS                       R26 R25 K69 ["TextXAlignment"]
      319 GETIMPORT                        R26 K79 [Enum.TextYAlignment.Center]
      321 SETTABLEKS                       R26 R25 K70 ["TextYAlignment"]
      323 CALL                             R23 2 1
      324 SETTABLEKS                       R23 R22 K62 ["Text"]
      326 CALL                             R19 3 1
      327 SETTABLEKS                       R19 R18 K28 ["Label"]
      329 CALL                             R15 3 -1
      330 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Framework"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Roact"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K8 ["Src"]
       29 GETTABLEKS                       R4 R4 K9 ["Util"]
       31 GETTABLEKS                       R4 R4 K10 ["getInspectorIcon"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K12 [game]
       36 LOADK                            R6 K13 ["TweenService"]
       37 NAMECALL                         R4 R4 K14 ["GetService"]
       39 CALL                             R4 2 1
       40 GETIMPORT                        R5 K4 [require]
       42 GETTABLEKS                       R6 R0 K5 ["Packages"]
       44 GETTABLEKS                       R6 R6 K15 ["Dash"]
       46 CALL                             R5 1 1
       47 GETTABLEKS                       R6 R5 K16 ["mapOne"]
       49 GETTABLEKS                       R7 R2 K17 ["PureComponent"]
       51 LOADK                            R9 K18 ["RoactElementRow"]
       52 NAMECALL                         R7 R7 K19 ["extend"]
       54 CALL                             R7 2 1
       55 GETTABLEKS                       R8 R1 K20 ["UI"]
       57 GETTABLEKS                       R9 R8 K21 ["Pane"]
       59 GETTABLEKS                       R10 R8 K22 ["TextLabel"]
       61 DUPCLOSURE                       R11 K23 [PROTO_4]
       62 CAPTURE                          VAL R2
       63 SETTABLEKS                       R11 R7 K24 ["init"]
       65 DUPCLOSURE                       R11 K25 [PROTO_5]
       66 SETTABLEKS                       R11 R7 K26 ["didUpdate"]
       68 DUPCLOSURE                       R11 K27 [PROTO_6]
       69 SETTABLEKS                       R11 R7 K28 ["isFlashing"]
       71 DUPCLOSURE                       R11 K29 [PROTO_7]
       72 CAPTURE                          VAL R4
       73 SETTABLEKS                       R11 R7 K30 ["flash"]
       75 DUPCLOSURE                       R11 K31 [PROTO_8]
       76 CAPTURE                          VAL R6
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R2
       79 CAPTURE                          VAL R9
       80 CAPTURE                          VAL R10
       81 SETTABLEKS                       R11 R7 K32 ["render"]
       83 RETURN                           R7 1
