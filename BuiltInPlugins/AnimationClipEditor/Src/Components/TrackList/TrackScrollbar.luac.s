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
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["scrollArea"]
        6 GETTABLEKS                       R2 R2 K2 ["current"]
        8 GETTABLEKS                       R3 R2 K3 ["AbsolutePosition"]
       10 GETTABLEKS                       R4 R2 K4 ["AbsoluteSize"]
       12 GETTABLEKS                       R6 R0 K5 ["Position"]
       14 GETTABLEKS                       R6 R6 K6 ["Y"]
       16 GETTABLEKS                       R7 R3 K6 ["Y"]
       18 SUB                              R5 R6 R7
       19 GETTABLEKS                       R7 R4 K6 ["Y"]
       21 DIV                              R6 R5 R7
       22 GETTABLEKS                       R8 R1 K7 ["NumTracks"]
       24 MUL                              R7 R6 R8
       25 GETTABLEKS                       R8 R1 K8 ["SetTopTrackIndex"]
       27 ADDK                             R10 R7 K9 [0.5]
       28 FASTCALL1                        MATH_FLOOR R10 ; [+2]
       29 GETIMPORT                        R9 K12 [math.floor]
       31 CALL                             R9 1 1
       32 CALL                             R8 1 0
       33 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["scrollArea"]
        6 DUPTABLE                         R1 K5 [{["dragging"] = False, ["hovering"] = False}]
        7 SETTABLEKS                       R1 R0 K6 ["state"]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K7 ["onDragStarted"]
       13 NEWCLOSURE                       R1 P1
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R1 R0 K8 ["onDragEnded"]
       17 NEWCLOSURE                       R1 P2
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R1 R0 K9 ["mouseEnter"]
       21 NEWCLOSURE                       R1 P3
       22 CAPTURE                          VAL R0
       23 SETTABLEKS                       R1 R0 K10 ["mouseLeave"]
       25 NEWCLOSURE                       R1 P4
       26 CAPTURE                          VAL R0
       27 SETTABLEKS                       R1 R0 K11 ["scroll"]
       29 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFNOTEQ                      R2 R3 ; [+6]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["scroll"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["OnWheelTick"]
        3 GETIMPORT                        R4 K3 [Vector2.new]
        5 MOVE                             R5 R1
        6 MOVE                             R6 R2
        7 CALL                             R4 2 1
        8 LOADK                            R5 K4 ["forward"]
        9 CALL                             R3 2 0
       10 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["OnWheelTick"]
        3 GETIMPORT                        R4 K3 [Vector2.new]
        5 MOVE                             R5 R1
        6 MOVE                             R6 R2
        7 CALL                             R4 2 1
        8 LOADK                            R5 K4 ["backward"]
        9 CALL                             R3 2 0
       10 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFNOTEQ                      R2 R3 ; [+5]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["onDragStarted"]
        9 CALL                             R2 0 0
       10 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["SetTopTrackIndex"]
        3 GETUPVAL                         R2 1
        4 SUBK                             R1 R2 K1 [1]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["SetTopTrackIndex"]
        3 GETUPVAL                         R2 1
        4 ADDK                             R1 R2 K1 [1]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R0 K2 ["state"]
        6 GETTABLEKS                       R4 R1 K3 ["Size"]
        8 GETTABLEKS                       R5 R1 K4 ["AnchorPoint"]
       10 GETTABLEKS                       R6 R1 K5 ["Position"]
       12 GETTABLEKS                       R7 R1 K6 ["TopTrackIndex"]
       14 GETTABLEKS                       R8 R1 K7 ["NumTracks"]
       16 GETTABLEKS                       R9 R3 K8 ["dragging"]
       18 GETTABLEKS                       R10 R3 K9 ["hovering"]
       20 GETTABLEKS                       R11 R2 K10 ["scrollBarTheme"]
       22 MOVE                             R12 R7
       23 JUMPIFNOT                        R12 ; [+5]
       24 LOADN                            R13 1
       25 JUMPIFLT                         R13 R8 ; [+2]
       27 LOADB                            R12 0 +1
       28 LOADB                            R12 1
       29 LOADNIL                          R13
       30 JUMPIFNOT                        R9 ; [+3]
       31 GETTABLEKS                       R13 R11 K11 ["pressedColor"]
       33 JUMP                             ; [+6]
       34 JUMPIFNOT                        R10 ; [+3]
       35 GETTABLEKS                       R13 R11 K12 ["hoverColor"]
       37 JUMP                             ; [+2]
       38 GETTABLEKS                       R13 R11 K13 ["controlColor"]
       40 GETUPVAL                         R14 0
       41 GETTABLEKS                       R14 R14 K14 ["createElement"]
       43 LOADK                            R15 K15 ["Frame"]
       44 DUPTABLE                         R16 K18 [{"Size", "Position", "AnchorPoint", "BackgroundColor3", "BorderColor3"}]
       45 SETTABLEKS                       R4 R16 K3 ["Size"]
       47 SETTABLEKS                       R6 R16 K5 ["Position"]
       49 SETTABLEKS                       R5 R16 K4 ["AnchorPoint"]
       51 GETTABLEKS                       R17 R11 K19 ["backgroundColor"]
       53 SETTABLEKS                       R17 R16 K16 ["BackgroundColor3"]
       55 GETTABLEKS                       R17 R11 K20 ["borderColor"]
       57 SETTABLEKS                       R17 R16 K17 ["BorderColor3"]
       59 DUPTABLE                         R17 K25 [{"ScrollArea", "UpButton", "DownButton", "DragTarget"}]
       60 GETUPVAL                         R18 0
       61 GETTABLEKS                       R18 R18 K14 ["createElement"]
       63 LOADK                            R19 K15 ["Frame"]
       64 NEWTABLE                         R20 16 0
       66 GETIMPORT                        R21 K28 [UDim2.fromScale]
       68 LOADN                            R22 0
       69 LOADK                            R23 K29 [0.5]
       70 CALL                             R21 2 1
       71 SETTABLEKS                       R21 R20 K5 ["Position"]
       73 GETIMPORT                        R21 K32 [Vector2.new]
       75 LOADN                            R22 0
       76 LOADK                            R23 K29 [0.5]
       77 CALL                             R21 2 1
       78 SETTABLEKS                       R21 R20 K4 ["AnchorPoint"]
       80 GETIMPORT                        R21 K33 [UDim2.new]
       82 LOADN                            R22 1
       83 LOADN                            R23 0
       84 LOADN                            R24 1
       85 GETUPVAL                         R28 1
       86 GETTABLEKS                       R28 R28 K35 ["SCROLL_BAR_SIZE"]
       88 MINUS                            R27 R28
       89 MULK                             R26 R27 K34 [2]
       90 GETUPVAL                         R27 1
       91 GETTABLEKS                       R27 R27 K36 ["SCROLL_BAR_PADDING"]
       93 SUB                              R25 R26 R27
       94 CALL                             R21 4 1
       95 SETTABLEKS                       R21 R20 K3 ["Size"]
       97 LOADN                            R21 1
       98 SETTABLEKS                       R21 R20 K37 ["BackgroundTransparency"]
      100 GETUPVAL                         R21 0
      101 GETTABLEKS                       R21 R21 K38 ["Change"]
      103 GETTABLEKS                       R21 R21 K39 ["AbsoluteSize"]
      105 GETTABLEKS                       R22 R0 K40 ["recalculateExtents"]
      107 SETTABLE                         R22 R20 R21
      108 GETUPVAL                         R21 0
      109 GETTABLEKS                       R21 R21 K41 ["Ref"]
      111 GETTABLEKS                       R22 R0 K42 ["scrollArea"]
      113 SETTABLE                         R22 R20 R21
      114 GETUPVAL                         R21 0
      115 GETTABLEKS                       R21 R21 K43 ["Event"]
      117 GETTABLEKS                       R21 R21 K44 ["InputBegan"]
      119 NEWCLOSURE                       R22 P0
      120 CAPTURE                          VAL R0
      121 SETTABLE                         R22 R20 R21
      122 GETUPVAL                         R21 0
      123 GETTABLEKS                       R21 R21 K43 ["Event"]
      125 GETTABLEKS                       R21 R21 K45 ["MouseWheelForward"]
      127 NEWCLOSURE                       R22 P1
      128 CAPTURE                          VAL R1
      129 SETTABLE                         R22 R20 R21
      130 GETUPVAL                         R21 0
      131 GETTABLEKS                       R21 R21 K43 ["Event"]
      133 GETTABLEKS                       R21 R21 K46 ["MouseWheelBackward"]
      135 NEWCLOSURE                       R22 P2
      136 CAPTURE                          VAL R1
      137 SETTABLE                         R22 R20 R21
      138 DUPTABLE                         R21 K48 [{"ScrollBar"}]
      139 MOVE                             R22 R12
      140 JUMPIFNOT                        R22 ; [+55]
      141 GETUPVAL                         R22 0
      142 GETTABLEKS                       R22 R22 K14 ["createElement"]
      144 LOADK                            R23 K15 ["Frame"]
      145 NEWTABLE                         R24 8 0
      147 GETIMPORT                        R25 K28 [UDim2.fromScale]
      149 LOADN                            R26 1
      150 DIVRK                            R27 K49 [1] R8
      151 CALL                             R25 2 1
      152 SETTABLEKS                       R25 R24 K3 ["Size"]
      154 GETIMPORT                        R25 K28 [UDim2.fromScale]
      156 LOADN                            R26 0
      157 SUBK                             R28 R7 K49 [1]
      158 DIV                              R27 R28 R8
      159 CALL                             R25 2 1
      160 SETTABLEKS                       R25 R24 K5 ["Position"]
      162 LOADN                            R25 1
      163 SETTABLEKS                       R25 R24 K50 ["BorderSizePixel"]
      165 GETTABLEKS                       R25 R11 K20 ["borderColor"]
      167 SETTABLEKS                       R25 R24 K17 ["BorderColor3"]
      169 SETTABLEKS                       R13 R24 K16 ["BackgroundColor3"]
      171 GETUPVAL                         R25 0
      172 GETTABLEKS                       R25 R25 K43 ["Event"]
      174 GETTABLEKS                       R25 R25 K51 ["MouseEnter"]
      176 GETTABLEKS                       R26 R0 K52 ["mouseEnter"]
      178 SETTABLE                         R26 R24 R25
      179 GETUPVAL                         R25 0
      180 GETTABLEKS                       R25 R25 K43 ["Event"]
      182 GETTABLEKS                       R25 R25 K53 ["mouseLeave"]
      184 GETTABLEKS                       R26 R0 K53 ["mouseLeave"]
      186 SETTABLE                         R26 R24 R25
      187 GETUPVAL                         R25 0
      188 GETTABLEKS                       R25 R25 K43 ["Event"]
      190 GETTABLEKS                       R25 R25 K44 ["InputBegan"]
      192 NEWCLOSURE                       R26 P3
      193 CAPTURE                          VAL R0
      194 SETTABLE                         R26 R24 R25
      195 CALL                             R22 2 1
      196 SETTABLEKS                       R22 R21 K47 ["ScrollBar"]
      198 CALL                             R18 3 1
      199 SETTABLEKS                       R18 R17 K21 ["ScrollArea"]
      201 MOVE                             R18 R12
      202 JUMPIFNOT                        R18 ; [+11]
      203 GETUPVAL                         R18 0
      204 GETTABLEKS                       R18 R18 K14 ["createElement"]
      206 GETUPVAL                         R19 2
      207 DUPTABLE                         R20 K57 [{["Rotation"] = 0, ["OnActivated"]}]
      208 NEWCLOSURE                       R21 P4
      209 CAPTURE                          VAL R1
      210 CAPTURE                          VAL R7
      211 SETTABLEKS                       R21 R20 K56 ["OnActivated"]
      213 CALL                             R18 2 1
      214 SETTABLEKS                       R18 R17 K22 ["UpButton"]
      216 MOVE                             R18 R12
      217 JUMPIFNOT                        R18 ; [+25]
      218 GETUPVAL                         R18 0
      219 GETTABLEKS                       R18 R18 K14 ["createElement"]
      221 GETUPVAL                         R19 2
      222 DUPTABLE                         R20 K59 [{["Rotation"] = 180, ["Position"], ["AnchorPoint"], ["OnActivated"]}]
      223 GETIMPORT                        R21 K28 [UDim2.fromScale]
      225 LOADN                            R22 0
      226 LOADN                            R23 1
      227 CALL                             R21 2 1
      228 SETTABLEKS                       R21 R20 K5 ["Position"]
      230 GETIMPORT                        R21 K32 [Vector2.new]
      232 LOADN                            R22 0
      233 LOADN                            R23 1
      234 CALL                             R21 2 1
      235 SETTABLEKS                       R21 R20 K4 ["AnchorPoint"]
      237 NEWCLOSURE                       R21 P5
      238 CAPTURE                          VAL R1
      239 CAPTURE                          VAL R7
      240 SETTABLEKS                       R21 R20 K56 ["OnActivated"]
      242 CALL                             R18 2 1
      243 SETTABLEKS                       R18 R17 K23 ["DownButton"]
      245 MOVE                             R18 R9
      246 JUMPIFNOT                        R18 ; [+14]
      247 GETUPVAL                         R18 0
      248 GETTABLEKS                       R18 R18 K14 ["createElement"]
      250 GETUPVAL                         R19 3
      251 DUPTABLE                         R20 K62 [{"OnDragMoved", "OnDragEnded"}]
      252 GETTABLEKS                       R21 R0 K63 ["scroll"]
      254 SETTABLEKS                       R21 R20 K60 ["OnDragMoved"]
      256 GETTABLEKS                       R21 R0 K64 ["onDragEnded"]
      258 SETTABLEKS                       R21 R20 K61 ["OnDragEnded"]
      260 CALL                             R18 2 1
      261 SETTABLEKS                       R18 R17 K24 ["DragTarget"]
      263 CALL                             R14 3 -1
      264 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Constants"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Packages"]
       27 GETTABLEKS                       R4 R4 K11 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K12 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K13 ["withContext"]
       34 GETTABLEKS                       R6 R3 K14 ["UI"]
       36 GETTABLEKS                       R6 R6 K15 ["DragListener"]
       38 GETIMPORT                        R7 K5 [require]
       40 GETTABLEKS                       R8 R0 K8 ["Src"]
       42 GETTABLEKS                       R8 R8 K16 ["Components"]
       44 GETTABLEKS                       R8 R8 K17 ["ArrowButton"]
       46 CALL                             R7 1 1
       47 GETTABLEKS                       R8 R1 K18 ["PureComponent"]
       49 LOADK                            R10 K19 ["TrackScrollbar"]
       50 NAMECALL                         R8 R8 K20 ["extend"]
       52 CALL                             R8 2 1
       53 DUPCLOSURE                       R9 K21 [PROTO_5]
       54 CAPTURE                          VAL R1
       55 SETTABLEKS                       R9 R8 K22 ["init"]
       57 DUPCLOSURE                       R9 K23 [PROTO_12]
       58 CAPTURE                          VAL R1
       59 CAPTURE                          VAL R2
       60 CAPTURE                          VAL R7
       61 CAPTURE                          VAL R6
       62 SETTABLEKS                       R9 R8 K24 ["render"]
       64 MOVE                             R9 R5
       65 DUPTABLE                         R10 K26 [{"Stylizer"}]
       66 GETTABLEKS                       R11 R4 K25 ["Stylizer"]
       68 SETTABLEKS                       R11 R10 K25 ["Stylizer"]
       70 CALL                             R9 1 1
       71 MOVE                             R10 R8
       72 CALL                             R9 1 1
       73 MOVE                             R8 R9
       74 RETURN                           R8 1
