PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 JUMPIFNOT                        R0 ; [+5]
        6 GETUPVAL                         R0 0
        7 LOADB                            R2 1
        8 NAMECALL                         R0 R0 K2 ["mouseHoverChanged"]
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 JUMPIFNOT                        R0 ; [+10]
        6 GETUPVAL                         R0 0
        7 LOADB                            R2 0
        8 NAMECALL                         R0 R0 K2 ["mouseHoverChanged"]
       10 CALL                             R0 2 0
       11 GETUPVAL                         R0 0
       12 DUPTABLE                         R2 K5 [{["Pressed"] = False}]
       13 NAMECALL                         R0 R0 K6 ["setState"]
       15 CALL                             R0 2 0
       16 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R1 K3 [{[1] = False, ["Pressed"] = False}]
        1 SETTABLEKS                       R1 R0 K4 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K5 ["mouseEnter"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K6 ["mouseLeave"]
       11 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOT                        R1 ; [+9]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["onEnter"]
        4 GETTABLEKS                       R3 R0 K1 ["props"]
        6 GETTABLEKS                       R3 R3 K2 ["Mouse"]
        8 CALL                             R2 1 0
        9 JUMP                             ; [+8]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K3 ["onLeave"]
       13 GETTABLEKS                       R3 R0 K1 ["props"]
       15 GETTABLEKS                       R3 R3 K2 ["Mouse"]
       17 CALL                             R2 1 0
       18 GETTABLEKS                       R2 R0 K1 ["props"]
       20 GETTABLEKS                       R2 R2 K4 ["OnHoverChanged"]
       22 JUMPIFEQKNIL                     R2 ; [+11]
       24 GETTABLEKS                       R2 R0 K1 ["props"]
       26 GETTABLEKS                       R2 R2 K4 ["OnHoverChanged"]
       28 GETTABLEKS                       R3 R0 K1 ["props"]
       30 GETTABLEKS                       R3 R3 K5 ["Value"]
       32 MOVE                             R4 R1
       33 CALL                             R2 2 0
       34 DUPTABLE                         R4 K7 [{"Hovering"}]
       35 SETTABLEKS                       R1 R4 K6 ["Hovering"]
       37 NAMECALL                         R2 R0 K8 ["setState"]
       39 CALL                             R2 2 0
       40 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+11]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["props"]
        5 GETTABLEKS                       R0 R0 K1 ["OnClicked"]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K0 ["props"]
       10 GETTABLEKS                       R1 R1 K2 ["Value"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+11]
        2 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        4 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        6 JUMPIFNOTEQ                      R2 R3 ; [+6]
        8 GETUPVAL                         R2 1
        9 DUPTABLE                         R4 K6 [{["Pressed"] = True}]
       10 NAMECALL                         R2 R2 K7 ["setState"]
       12 CALL                             R2 2 0
       13 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+11]
        2 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        4 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        6 JUMPIFNOTEQ                      R2 R3 ; [+6]
        8 GETUPVAL                         R2 1
        9 DUPTABLE                         R4 K6 [{["Pressed"] = False}]
       10 NAMECALL                         R2 R2 K7 ["setState"]
       12 CALL                             R2 2 0
       13 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K2 ["state"]
        8 GETTABLEKS                       R1 R1 K3 ["Hovering"]
       10 GETUPVAL                         R2 1
       11 GETUPVAL                         R3 0
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K0 ["props"]
       16 GETTABLEKS                       R3 R3 K4 ["BorderMatchesBackground"]
       18 NEWTABLE                         R4 16 0
       20 LOADN                            R5 1
       21 SETTABLEKS                       R5 R4 K5 ["BackgroundTransparency"]
       23 GETUPVAL                         R5 2
       24 GETTABLEKS                       R5 R5 K6 ["ROUNDED_BACKGROUND_IMAGE"]
       26 SETTABLEKS                       R5 R4 K7 ["Image"]
       28 LOADN                            R5 0
       29 SETTABLEKS                       R5 R4 K8 ["ImageTransparency"]
       31 GETIMPORT                        R5 K12 [Enum.ScaleType.Slice]
       33 SETTABLEKS                       R5 R4 K10 ["ScaleType"]
       35 GETUPVAL                         R5 2
       36 GETTABLEKS                       R5 R5 K13 ["ROUNDED_FRAME_SLICE"]
       38 SETTABLEKS                       R5 R4 K14 ["SliceCenter"]
       40 GETIMPORT                        R5 K17 [UDim2.new]
       42 LOADN                            R6 0
       43 LOADN                            R7 0
       44 LOADN                            R8 0
       45 LOADN                            R9 0
       46 CALL                             R5 4 1
       47 SETTABLEKS                       R5 R4 K18 ["Position"]
       49 GETUPVAL                         R5 0
       50 GETTABLEKS                       R5 R5 K0 ["props"]
       52 GETTABLEKS                       R5 R5 K19 ["Size"]
       54 JUMPIF                           R5 ; [+9]
       55 GETIMPORT                        R5 K21 [UDim2.fromOffset]
       57 GETUPVAL                         R6 2
       58 GETTABLEKS                       R6 R6 K22 ["BUTTON_WIDTH"]
       60 GETUPVAL                         R7 2
       61 GETTABLEKS                       R7 R7 K23 ["BUTTON_HEIGHT"]
       63 CALL                             R5 2 1
       64 SETTABLEKS                       R5 R4 K19 ["Size"]
       66 GETUPVAL                         R6 0
       67 GETTABLEKS                       R6 R6 K0 ["props"]
       69 GETTABLEKS                       R6 R6 K25 ["LayoutOrder"]
       71 ORK                              R5 R6 K24 [1]
       72 SETTABLEKS                       R5 R4 K25 ["LayoutOrder"]
       74 GETUPVAL                         R6 0
       75 GETTABLEKS                       R6 R6 K0 ["props"]
       77 GETTABLEKS                       R6 R6 K26 ["ZIndex"]
       79 ORK                              R5 R6 K24 [1]
       80 SETTABLEKS                       R5 R4 K26 ["ZIndex"]
       82 GETUPVAL                         R5 3
       83 GETTABLEKS                       R5 R5 K27 ["Event"]
       85 GETTABLEKS                       R5 R5 K28 ["MouseEnter"]
       87 GETUPVAL                         R6 0
       88 GETTABLEKS                       R6 R6 K29 ["mouseEnter"]
       90 SETTABLE                         R6 R4 R5
       91 GETUPVAL                         R5 3
       92 GETTABLEKS                       R5 R5 K27 ["Event"]
       94 GETTABLEKS                       R5 R5 K30 ["MouseLeave"]
       96 GETUPVAL                         R6 0
       97 GETTABLEKS                       R6 R6 K31 ["mouseLeave"]
       99 SETTABLE                         R6 R4 R5
      100 GETUPVAL                         R5 3
      101 GETTABLEKS                       R5 R5 K27 ["Event"]
      103 GETTABLEKS                       R5 R5 K32 ["Activated"]
      105 NEWCLOSURE                       R6 P0
      106 CAPTURE                          VAL R0
      107 CAPTURE                          UPVAL U0
      108 SETTABLE                         R6 R4 R5
      109 GETUPVAL                         R5 3
      110 GETTABLEKS                       R5 R5 K27 ["Event"]
      112 GETTABLEKS                       R5 R5 K33 ["InputBegan"]
      114 NEWCLOSURE                       R6 P1
      115 CAPTURE                          VAL R0
      116 CAPTURE                          UPVAL U0
      117 SETTABLE                         R6 R4 R5
      118 GETUPVAL                         R5 3
      119 GETTABLEKS                       R5 R5 K27 ["Event"]
      121 GETTABLEKS                       R5 R5 K34 ["InputEnded"]
      123 NEWCLOSURE                       R6 P2
      124 CAPTURE                          VAL R0
      125 CAPTURE                          UPVAL U0
      126 SETTABLE                         R6 R4 R5
      127 JUMPIFNOT                        R0 ; [+26]
      128 GETUPVAL                         R5 0
      129 GETTABLEKS                       R5 R5 K0 ["props"]
      131 GETTABLEKS                       R5 R5 K35 ["ShowPressed"]
      133 JUMPIFNOT                        R5 ; [+11]
      134 GETUPVAL                         R5 0
      135 GETTABLEKS                       R5 R5 K2 ["state"]
      137 GETTABLEKS                       R5 R5 K36 ["Pressed"]
      139 JUMPIFNOT                        R5 ; [+5]
      140 GETTABLEKS                       R5 R2 K37 ["ButtonPressedColor"]
      142 SETTABLEKS                       R5 R4 K38 ["ImageColor3"]
      144 JUMP                             ; [+13]
      145 JUMPIFNOT                        R1 ; [+3]
      146 GETTABLEKS                       R5 R2 K39 ["ButtonHoverColor"]
      148 JUMPIF                           R5 ; [+2]
      149 GETTABLEKS                       R5 R2 K40 ["ButtonColor"]
      151 SETTABLEKS                       R5 R4 K38 ["ImageColor3"]
      153 JUMP                             ; [+4]
      154 GETTABLEKS                       R5 R2 K41 ["ButtonDisabledColor"]
      156 SETTABLEKS                       R5 R4 K38 ["ImageColor3"]
      158 GETUPVAL                         R5 3
      159 GETTABLEKS                       R5 R5 K42 ["createElement"]
      161 LOADK                            R6 K43 ["ImageButton"]
      162 MOVE                             R7 R4
      163 DUPTABLE                         R8 K46 [{"Border", "Text"}]
      164 GETUPVAL                         R9 3
      165 GETTABLEKS                       R9 R9 K42 ["createElement"]
      167 LOADK                            R10 K47 ["ImageLabel"]
      168 DUPTABLE                         R11 K48 [{["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["ScaleType"], ["SliceCenter"], ["ZIndex"]}]
      169 GETIMPORT                        R12 K50 [UDim2.fromScale]
      171 LOADN                            R13 1
      172 LOADN                            R14 1
      173 CALL                             R12 2 1
      174 SETTABLEKS                       R12 R11 K19 ["Size"]
      176 GETUPVAL                         R12 2
      177 GETTABLEKS                       R12 R12 K51 ["ROUNDED_BORDER_IMAGE"]
      179 SETTABLEKS                       R12 R11 K7 ["Image"]
      181 JUMPIFNOT                        R3 ; [+3]
      182 GETTABLEKS                       R12 R4 K38 ["ImageColor3"]
      184 JUMPIF                           R12 ; [+2]
      185 GETTABLEKS                       R12 R2 K52 ["BorderColor"]
      187 SETTABLEKS                       R12 R11 K38 ["ImageColor3"]
      189 GETIMPORT                        R12 K12 [Enum.ScaleType.Slice]
      191 SETTABLEKS                       R12 R11 K10 ["ScaleType"]
      193 GETUPVAL                         R12 2
      194 GETTABLEKS                       R12 R12 K13 ["ROUNDED_FRAME_SLICE"]
      196 SETTABLEKS                       R12 R11 K14 ["SliceCenter"]
      198 GETUPVAL                         R13 0
      199 GETTABLEKS                       R13 R13 K0 ["props"]
      201 GETTABLEKS                       R13 R13 K26 ["ZIndex"]
      203 ORK                              R12 R13 K24 [1]
      204 SETTABLEKS                       R12 R11 K26 ["ZIndex"]
      206 CALL                             R9 2 1
      207 SETTABLEKS                       R9 R8 K44 ["Border"]
      209 GETUPVAL                         R9 3
      210 GETTABLEKS                       R9 R9 K42 ["createElement"]
      212 LOADK                            R10 K53 ["TextLabel"]
      213 DUPTABLE                         R11 K60 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Font"], ["TextColor3"], ["TextSize"] = 22, ["Text"], ["ZIndex"]}]
      214 GETIMPORT                        R12 K50 [UDim2.fromScale]
      216 LOADN                            R13 1
      217 LOADN                            R14 1
      218 CALL                             R12 2 1
      219 SETTABLEKS                       R12 R11 K19 ["Size"]
      221 GETIMPORT                        R12 K62 [Enum.Font.SourceSans]
      223 SETTABLEKS                       R12 R11 K56 ["Font"]
      225 JUMPIFNOT                        R0 ; [+3]
      226 GETTABLEKS                       R12 R2 K63 ["TextColor"]
      228 JUMPIF                           R12 ; [+2]
      229 GETTABLEKS                       R12 R2 K64 ["TextDisabledColor"]
      231 SETTABLEKS                       R12 R11 K57 ["TextColor3"]
      233 GETUPVAL                         R12 0
      234 GETTABLEKS                       R12 R12 K0 ["props"]
      236 GETTABLEKS                       R12 R12 K65 ["Name"]
      238 SETTABLEKS                       R12 R11 K45 ["Text"]
      240 GETUPVAL                         R13 0
      241 GETTABLEKS                       R13 R13 K0 ["props"]
      243 GETTABLEKS                       R13 R13 K26 ["ZIndex"]
      245 ORK                              R12 R13 K24 [1]
      246 SETTABLEKS                       R12 R11 K26 ["ZIndex"]
      248 CALL                             R9 2 1
      249 SETTABLEKS                       R9 R8 K45 ["Text"]
      251 CALL                             R5 3 -1
      252 RETURN                           R5 -1

PROTO_8:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K0 ["createElement"]
        8 GETUPVAL                         R3 3
        9 DUPTABLE                         R4 K2 [{"render"}]
       10 SETTABLEKS                       R1 R4 K1 ["render"]
       12 CALL                             R2 2 -1
       13 RETURN                           R2 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getDefaultButtonProps"]
        3 CALL                             R1 0 1
        4 NEWTABLE                         R2 0 0
        6 GETIMPORT                        R3 K2 [pairs]
        8 MOVE                             R4 R1
        9 CALL                             R3 1 3
       10 FORGPREP_NEXT                    R3
       11 GETTABLEKS                       R9 R0 K3 ["props"]
       13 GETTABLEKS                       R9 R9 K4 ["Style"]
       15 JUMPIFNOT                        R9 ; [+6]
       16 GETTABLEKS                       R9 R0 K3 ["props"]
       18 GETTABLEKS                       R9 R9 K4 ["Style"]
       20 GETTABLE                         R8 R9 R6
       21 JUMPIF                           R8 ; [+1]
       22 MOVE                             R8 R7
       23 SETTABLE                         R8 R2 R6
       24 FORGLOOP                         R3 2 ; [-14]
       26 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["Internal"]
        9 GETTABLEKS                       R1 R1 K6 ["RequireRoact"]
       11 CALL                             R0 1 1
       12 GETIMPORT                        R1 K1 [require]
       14 GETIMPORT                        R2 K3 [script]
       16 GETTABLEKS                       R2 R2 K4 ["Parent"]
       18 GETTABLEKS                       R2 R2 K5 ["Internal"]
       20 GETTABLEKS                       R2 R2 K7 ["Constants"]
       22 CALL                             R1 1 1
       23 GETIMPORT                        R2 K1 [require]
       25 GETIMPORT                        R3 K3 [script]
       27 GETTABLEKS                       R3 R3 K4 ["Parent"]
       29 GETTABLEKS                       R3 R3 K5 ["Internal"]
       31 GETTABLEKS                       R3 R3 K8 ["Mouse"]
       33 CALL                             R2 1 1
       34 GETIMPORT                        R3 K1 [require]
       36 GETIMPORT                        R4 K3 [script]
       38 GETTABLEKS                       R4 R4 K4 ["Parent"]
       40 GETTABLEKS                       R4 R4 K5 ["Internal"]
       42 GETTABLEKS                       R4 R4 K9 ["ThemeChangeListener"]
       44 CALL                             R3 1 1
       45 GETIMPORT                        R4 K1 [require]
       47 GETIMPORT                        R5 K3 [script]
       49 GETTABLEKS                       R5 R5 K4 ["Parent"]
       51 GETTABLEKS                       R5 R5 K5 ["Internal"]
       53 GETTABLEKS                       R5 R5 K10 ["Theme"]
       55 CALL                             R4 1 1
       56 LOADNIL                          R5
       57 GETTABLEKS                       R6 R0 K11 ["PureComponent"]
       59 LOADK                            R8 K12 ["RoundTextButton"]
       60 NAMECALL                         R6 R6 K13 ["extend"]
       62 CALL                             R6 2 1
       63 DUPCLOSURE                       R7 K14 [PROTO_2]
       64 SETTABLEKS                       R7 R6 K15 ["init"]
       66 DUPCLOSURE                       R7 K16 [PROTO_3]
       67 CAPTURE                          VAL R2
       68 SETTABLEKS                       R7 R6 K17 ["mouseHoverChanged"]
       70 NEWCLOSURE                       R7 P2
       71 CAPTURE                          REF R5
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R0
       74 CAPTURE                          VAL R3
       75 SETTABLEKS                       R7 R6 K18 ["render"]
       77 DUPCLOSURE                       R5 K19 [PROTO_9]
       78 CAPTURE                          VAL R4
       79 CLOSEUPVALS                      R5
       80 RETURN                           R6 1
