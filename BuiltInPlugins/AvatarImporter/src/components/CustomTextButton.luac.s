PROTO_0:
        0 DUPTABLE                         R1 K3 [{[1] = False, ["pressed"] = False}]
        1 SETTABLEKS                       R1 R0 K4 ["state"]
        3 RETURN                           R0 0

PROTO_1:
        0 LOADNIL                          R1
        1 GETTABLEKS                       R2 R0 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["isMain"]
        5 JUMPIFNOT                        R2 ; [+18]
        6 GETTABLEKS                       R2 R0 K2 ["state"]
        8 GETTABLEKS                       R2 R2 K3 ["pressed"]
       10 JUMPIF                           R2 ; [+5]
       11 GETTABLEKS                       R2 R0 K2 ["state"]
       13 GETTABLEKS                       R2 R2 K4 ["hovered"]
       15 JUMPIFNOT                        R2 ; [+4]
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R1 R2 K5 ["Hover"]
       19 JUMP                             ; [+21]
       20 GETUPVAL                         R2 0
       21 GETTABLEKS                       R1 R2 K6 ["Default"]
       23 JUMP                             ; [+17]
       24 GETTABLEKS                       R2 R0 K2 ["state"]
       26 GETTABLEKS                       R2 R2 K3 ["pressed"]
       28 JUMPIF                           R2 ; [+5]
       29 GETTABLEKS                       R2 R0 K2 ["state"]
       31 GETTABLEKS                       R2 R2 K4 ["hovered"]
       33 JUMPIFNOT                        R2 ; [+4]
       34 GETUPVAL                         R2 1
       35 GETTABLEKS                       R1 R2 K5 ["Hover"]
       37 JUMP                             ; [+3]
       38 GETUPVAL                         R2 1
       39 GETTABLEKS                       R1 R2 K6 ["Default"]
       41 GETUPVAL                         R2 2
       42 MOVE                             R3 R1
       43 CALL                             R2 1 -1
       44 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["props"]
        3 GETTABLEKS                       R3 R3 K1 ["isMain"]
        5 JUMPIFNOT                        R3 ; [+2]
        6 GETUPVAL                         R2 1
        7 JUMPIF                           R2 ; [+1]
        8 GETUPVAL                         R2 2
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["props"]
        3 GETTABLEKS                       R3 R3 K1 ["isMain"]
        5 JUMPIFNOT                        R3 ; [+2]
        6 GETUPVAL                         R2 1
        7 JUMPIF                           R2 ; [+1]
        8 GETUPVAL                         R2 2
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1

PROTO_4:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R2 R3 ; [+6]
        6 GETUPVAL                         R2 0
        7 DUPTABLE                         R4 K6 [{["hovered"] = True}]
        8 NAMECALL                         R2 R2 K7 ["setState"]
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R2 R3 ; [+6]
        6 GETUPVAL                         R2 0
        7 DUPTABLE                         R4 K7 [{["hovered"] = False, ["pressed"] = False}]
        8 NAMECALL                         R2 R2 K8 ["setState"]
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 LOADK                            R2 K1 ["ImageButton"]
        4 NEWTABLE                         R3 16 0
        6 LOADN                            R4 1
        7 SETTABLEKS                       R4 R3 K2 ["BackgroundTransparency"]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K3 ["BUTTON_AVATAR_TYPE"]
       12 SETTABLEKS                       R4 R3 K4 ["Image"]
       14 GETIMPORT                        R4 K8 [Enum.ScaleType.Slice]
       16 SETTABLEKS                       R4 R3 K6 ["ScaleType"]
       18 GETTABLEKS                       R5 R0 K9 ["props"]
       20 GETTABLEKS                       R5 R5 K10 ["isLarge"]
       22 JUMPIFNOT                        R5 ; [+6]
       23 GETIMPORT                        R4 K13 [UDim2.fromOffset]
       25 LOADN                            R5 192
       26 LOADN                            R6 34
       27 CALL                             R4 2 1
       28 JUMPIF                           R4 ; [+5]
       29 GETIMPORT                        R4 K13 [UDim2.fromOffset]
       31 LOADN                            R5 102
       32 LOADN                            R6 34
       33 CALL                             R4 2 1
       34 SETTABLEKS                       R4 R3 K14 ["Size"]
       36 GETIMPORT                        R4 K17 [Rect.new]
       38 LOADN                            R5 4
       39 LOADN                            R6 4
       40 LOADN                            R7 5
       41 LOADN                            R8 5
       42 CALL                             R4 4 1
       43 SETTABLEKS                       R4 R3 K18 ["SliceCenter"]
       45 NAMECALL                         R4 R0 K19 ["getButtonThemeConfig"]
       47 CALL                             R4 1 1
       48 SETTABLEKS                       R4 R3 K20 ["ImageColor3"]
       50 GETTABLEKS                       R4 R0 K9 ["props"]
       52 GETTABLEKS                       R4 R4 K21 ["layoutOrder"]
       54 SETTABLEKS                       R4 R3 K22 ["LayoutOrder"]
       56 GETUPVAL                         R4 0
       57 GETTABLEKS                       R4 R4 K23 ["Event"]
       59 GETTABLEKS                       R4 R4 K24 ["InputBegan"]
       61 NEWCLOSURE                       R5 P0
       62 CAPTURE                          VAL R0
       63 SETTABLE                         R5 R3 R4
       64 GETUPVAL                         R4 0
       65 GETTABLEKS                       R4 R4 K23 ["Event"]
       67 GETTABLEKS                       R4 R4 K25 ["InputEnded"]
       69 NEWCLOSURE                       R5 P1
       70 CAPTURE                          VAL R0
       71 SETTABLE                         R5 R3 R4
       72 GETUPVAL                         R4 0
       73 GETTABLEKS                       R4 R4 K23 ["Event"]
       75 GETTABLEKS                       R4 R4 K26 ["MouseButton1Down"]
       77 NEWCLOSURE                       R5 P2
       78 CAPTURE                          VAL R0
       79 SETTABLE                         R5 R3 R4
       80 GETUPVAL                         R4 0
       81 GETTABLEKS                       R4 R4 K23 ["Event"]
       83 GETTABLEKS                       R4 R4 K27 ["MouseButton1Up"]
       85 NEWCLOSURE                       R5 P3
       86 CAPTURE                          VAL R0
       87 SETTABLE                         R5 R3 R4
       88 GETUPVAL                         R4 0
       89 GETTABLEKS                       R4 R4 K23 ["Event"]
       91 GETTABLEKS                       R4 R4 K28 ["MouseButton1Click"]
       93 GETTABLEKS                       R6 R0 K9 ["props"]
       95 GETUPVAL                         R7 0
       96 GETTABLEKS                       R7 R7 K23 ["Event"]
       98 GETTABLEKS                       R7 R7 K28 ["MouseButton1Click"]
      100 GETTABLE                         R5 R6 R7
      101 SETTABLE                         R5 R3 R4
      102 DUPTABLE                         R4 K31 [{"border", "label"}]
      103 GETUPVAL                         R5 0
      104 GETTABLEKS                       R5 R5 K0 ["createElement"]
      106 LOADK                            R6 K32 ["ImageLabel"]
      107 DUPTABLE                         R7 K34 [{["BackgroundTransparency"] = 1, ["Image"], ["ScaleType"], ["Size"], ["SliceCenter"], ["ImageColor3"]}]
      108 GETUPVAL                         R8 1
      109 GETTABLEKS                       R8 R8 K35 ["BUTTON_AVATAR_TYPE_BORDER"]
      111 SETTABLEKS                       R8 R7 K4 ["Image"]
      113 GETIMPORT                        R8 K8 [Enum.ScaleType.Slice]
      115 SETTABLEKS                       R8 R7 K6 ["ScaleType"]
      117 GETIMPORT                        R8 K37 [UDim2.fromScale]
      119 LOADN                            R9 1
      120 LOADN                            R10 1
      121 CALL                             R8 2 1
      122 SETTABLEKS                       R8 R7 K14 ["Size"]
      124 GETIMPORT                        R8 K17 [Rect.new]
      126 LOADN                            R9 4
      127 LOADN                            R10 4
      128 LOADN                            R11 5
      129 LOADN                            R12 5
      130 CALL                             R8 4 1
      131 SETTABLEKS                       R8 R7 K18 ["SliceCenter"]
      133 NAMECALL                         R8 R0 K38 ["getBorderThemeConfig"]
      135 CALL                             R8 1 1
      136 SETTABLEKS                       R8 R7 K20 ["ImageColor3"]
      138 CALL                             R5 2 1
      139 SETTABLEKS                       R5 R4 K29 ["border"]
      141 GETUPVAL                         R5 0
      142 GETTABLEKS                       R5 R5 K0 ["createElement"]
      144 LOADK                            R6 K39 ["TextLabel"]
      145 DUPTABLE                         R7 K44 [{["BackgroundTransparency"] = 1, ["Font"], ["Size"], ["TextSize"], ["Text"], ["TextColor3"]}]
      146 GETUPVAL                         R8 2
      147 GETTABLEKS                       R8 R8 K45 ["FONT"]
      149 SETTABLEKS                       R8 R7 K40 ["Font"]
      151 GETIMPORT                        R8 K37 [UDim2.fromScale]
      153 LOADN                            R9 1
      154 LOADN                            R10 1
      155 CALL                             R8 2 1
      156 SETTABLEKS                       R8 R7 K14 ["Size"]
      158 GETUPVAL                         R8 2
      159 GETTABLEKS                       R8 R8 K46 ["FONT_SIZE_TITLE"]
      161 SETTABLEKS                       R8 R7 K41 ["TextSize"]
      163 GETTABLEKS                       R8 R0 K9 ["props"]
      165 GETTABLEKS                       R8 R8 K47 ["labelText"]
      167 SETTABLEKS                       R8 R7 K42 ["Text"]
      169 NAMECALL                         R8 R0 K48 ["getLabelThemeConfig"]
      171 CALL                             R8 1 1
      172 SETTABLEKS                       R8 R7 K43 ["TextColor3"]
      174 CALL                             R5 2 1
      175 SETTABLEKS                       R5 R4 K30 ["label"]
      177 CALL                             R1 3 -1
      178 RETURN                           R1 -1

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
       18 GETTABLEKS                       R3 R0 K7 ["src"]
       20 GETTABLEKS                       R3 R3 K8 ["Assets"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K7 ["src"]
       27 GETTABLEKS                       R4 R4 K9 ["utils"]
       29 GETTABLEKS                       R4 R4 K10 ["themeConfig"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K7 ["src"]
       36 GETTABLEKS                       R5 R5 K11 ["Constants"]
       38 CALL                             R4 1 1
       39 DUPTABLE                         R5 K14 [{"Default", "Hover"}]
       40 DUPTABLE                         R6 K17 [{"Light", "Dark"}]
       41 GETIMPORT                        R7 K20 [Color3.fromRGB]
       43 LOADN                            R8 255
       44 LOADN                            R9 255
       45 LOADN                            R10 255
       46 CALL                             R7 3 1
       47 SETTABLEKS                       R7 R6 K15 ["Light"]
       49 GETIMPORT                        R7 K20 [Color3.fromRGB]
       51 LOADN                            R8 60
       52 LOADN                            R9 60
       53 LOADN                            R10 60
       54 CALL                             R7 3 1
       55 SETTABLEKS                       R7 R6 K16 ["Dark"]
       57 SETTABLEKS                       R6 R5 K12 ["Default"]
       59 DUPTABLE                         R6 K17 [{"Light", "Dark"}]
       60 GETIMPORT                        R7 K20 [Color3.fromRGB]
       62 LOADN                            R8 228
       63 LOADN                            R9 238
       64 LOADN                            R10 254
       65 CALL                             R7 3 1
       66 SETTABLEKS                       R7 R6 K15 ["Light"]
       68 GETIMPORT                        R7 K20 [Color3.fromRGB]
       70 LOADN                            R8 66
       71 LOADN                            R9 66
       72 LOADN                            R10 66
       73 CALL                             R7 3 1
       74 SETTABLEKS                       R7 R6 K16 ["Dark"]
       76 SETTABLEKS                       R6 R5 K13 ["Hover"]
       78 DUPTABLE                         R6 K14 [{"Default", "Hover"}]
       79 DUPTABLE                         R7 K17 [{"Light", "Dark"}]
       80 GETIMPORT                        R8 K20 [Color3.fromRGB]
       82 LOADN                            R9 0
       83 LOADN                            R10 162
       84 LOADN                            R11 255
       85 CALL                             R8 3 1
       86 SETTABLEKS                       R8 R7 K15 ["Light"]
       88 GETIMPORT                        R8 K20 [Color3.fromRGB]
       90 LOADN                            R9 0
       91 LOADN                            R10 162
       92 LOADN                            R11 255
       93 CALL                             R8 3 1
       94 SETTABLEKS                       R8 R7 K16 ["Dark"]
       96 SETTABLEKS                       R7 R6 K12 ["Default"]
       98 DUPTABLE                         R7 K17 [{"Light", "Dark"}]
       99 GETIMPORT                        R8 K20 [Color3.fromRGB]
      101 LOADN                            R9 50
      102 LOADN                            R10 181
      103 LOADN                            R11 255
      104 CALL                             R8 3 1
      105 SETTABLEKS                       R8 R7 K15 ["Light"]
      107 GETIMPORT                        R8 K20 [Color3.fromRGB]
      109 LOADN                            R9 50
      110 LOADN                            R10 181
      111 LOADN                            R11 255
      112 CALL                             R8 3 1
      113 SETTABLEKS                       R8 R7 K16 ["Dark"]
      115 SETTABLEKS                       R7 R6 K13 ["Hover"]
      117 DUPTABLE                         R7 K17 [{"Light", "Dark"}]
      118 GETIMPORT                        R8 K20 [Color3.fromRGB]
      120 LOADN                            R9 0
      121 LOADN                            R10 0
      122 LOADN                            R11 0
      123 CALL                             R8 3 1
      124 SETTABLEKS                       R8 R7 K15 ["Light"]
      126 GETIMPORT                        R8 K20 [Color3.fromRGB]
      128 LOADN                            R9 255
      129 LOADN                            R10 255
      130 LOADN                            R11 255
      131 CALL                             R8 3 1
      132 SETTABLEKS                       R8 R7 K16 ["Dark"]
      134 DUPTABLE                         R8 K17 [{"Light", "Dark"}]
      135 GETIMPORT                        R9 K20 [Color3.fromRGB]
      137 LOADN                            R10 255
      138 LOADN                            R11 255
      139 LOADN                            R12 255
      140 CALL                             R9 3 1
      141 SETTABLEKS                       R9 R8 K15 ["Light"]
      143 GETIMPORT                        R9 K20 [Color3.fromRGB]
      145 LOADN                            R10 255
      146 LOADN                            R11 255
      147 LOADN                            R12 255
      148 CALL                             R9 3 1
      149 SETTABLEKS                       R9 R8 K16 ["Dark"]
      151 DUPTABLE                         R9 K17 [{"Light", "Dark"}]
      152 GETIMPORT                        R10 K20 [Color3.fromRGB]
      154 LOADN                            R11 184
      155 LOADN                            R12 184
      156 LOADN                            R13 184
      157 CALL                             R10 3 1
      158 SETTABLEKS                       R10 R9 K15 ["Light"]
      160 GETIMPORT                        R10 K20 [Color3.fromRGB]
      162 LOADN                            R11 60
      163 LOADN                            R12 60
      164 LOADN                            R13 60
      165 CALL                             R10 3 1
      166 SETTABLEKS                       R10 R9 K16 ["Dark"]
      168 DUPTABLE                         R10 K17 [{"Light", "Dark"}]
      169 GETIMPORT                        R11 K20 [Color3.fromRGB]
      171 LOADN                            R12 0
      172 LOADN                            R13 162
      173 LOADN                            R14 255
      174 CALL                             R11 3 1
      175 SETTABLEKS                       R11 R10 K15 ["Light"]
      177 GETIMPORT                        R11 K20 [Color3.fromRGB]
      179 LOADN                            R12 0
      180 LOADN                            R13 162
      181 LOADN                            R14 255
      182 CALL                             R11 3 1
      183 SETTABLEKS                       R11 R10 K16 ["Dark"]
      185 GETTABLEKS                       R11 R1 K21 ["Component"]
      187 LOADK                            R13 K22 ["CustomTextButton"]
      188 NAMECALL                         R11 R11 K23 ["extend"]
      190 CALL                             R11 2 1
      191 DUPCLOSURE                       R12 K24 [PROTO_0]
      192 SETTABLEKS                       R12 R11 K25 ["init"]
      194 DUPCLOSURE                       R12 K26 [PROTO_1]
      195 CAPTURE                          VAL R6
      196 CAPTURE                          VAL R5
      197 CAPTURE                          VAL R3
      198 SETTABLEKS                       R12 R11 K27 ["getButtonThemeConfig"]
      200 DUPCLOSURE                       R12 K28 [PROTO_2]
      201 CAPTURE                          VAL R3
      202 CAPTURE                          VAL R8
      203 CAPTURE                          VAL R7
      204 SETTABLEKS                       R12 R11 K29 ["getLabelThemeConfig"]
      206 DUPCLOSURE                       R12 K30 [PROTO_3]
      207 CAPTURE                          VAL R3
      208 CAPTURE                          VAL R10
      209 CAPTURE                          VAL R9
      210 SETTABLEKS                       R12 R11 K31 ["getBorderThemeConfig"]
      212 DUPCLOSURE                       R12 K32 [PROTO_8]
      213 CAPTURE                          VAL R1
      214 CAPTURE                          VAL R2
      215 CAPTURE                          VAL R4
      216 SETTABLEKS                       R12 R11 K33 ["render"]
      218 RETURN                           R11 1
