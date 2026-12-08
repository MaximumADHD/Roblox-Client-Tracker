PROTO_0:
        0 ORK                              R0 R0 K0 [""]
        1 ORK                              R1 R1 K0 [""]
        2 ORK                              R2 R2 K0 [""]
        3 GETUPVAL                         R4 0
        4 MOVE                             R5 R0
        5 GETUPVAL                         R6 1
        6 GETTABLEKS                       R6 R6 K1 ["FONT_SIZE_SMALL"]
        8 GETUPVAL                         R7 1
        9 GETTABLEKS                       R7 R7 K2 ["FONT_BOLD"]
       11 CALL                             R4 3 1
       12 GETUPVAL                         R5 0
       13 MOVE                             R6 R1
       14 GETUPVAL                         R7 1
       15 GETTABLEKS                       R7 R7 K1 ["FONT_SIZE_SMALL"]
       17 GETUPVAL                         R8 1
       18 GETTABLEKS                       R8 R8 K3 ["FONT"]
       20 CALL                             R5 3 1
       21 GETUPVAL                         R6 0
       22 MOVE                             R7 R2
       23 GETUPVAL                         R8 1
       24 GETTABLEKS                       R8 R8 K1 ["FONT_SIZE_SMALL"]
       26 GETUPVAL                         R9 1
       27 GETTABLEKS                       R9 R9 K3 ["FONT"]
       29 CALL                             R6 3 -1
       30 FASTCALL                         MATH_MAX ; [+2]
       31 GETIMPORT                        R3 K6 [math.max]
       33 CALL                             R3 -1 1
       34 LOADN                            R4 0
       35 JUMPIFEQKS                       R0 K0 [""] ; [+2]
       37 ADDK                             R4 R4 K7 [1]
       38 JUMPIFEQKS                       R1 K0 [""] ; [+2]
       40 ADDK                             R4 R4 K7 [1]
       41 JUMPIFEQKS                       R2 K0 [""] ; [+2]
       43 ADDK                             R4 R4 K7 [1]
       44 ADDK                             R5 R3 K8 [10]
       45 MULK                             R8 R4 K10 [14]
       46 ADDK                             R7 R8 K9 [5]
       47 ADDK                             R6 R7 K9 [5]
       48 GETIMPORT                        R7 K13 [UDim2.fromOffset]
       50 MOVE                             R8 R5
       51 MOVE                             R9 R6
       52 CALL                             R7 2 -1
       53 RETURN                           R7 -1

PROTO_1:
        0 DUPTABLE                         R1 K3 [{[1] = False, ["down"] = False}]
        1 SETTABLEKS                       R1 R0 K4 ["state"]
        3 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R1 R1 K1 ["down"]
        4 JUMPIFNOT                        R1 ; [+11]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K2 ["Theme"]
        8 GETIMPORT                        R3 K6 [Enum.StudioStyleGuideColor.Button]
       10 GETIMPORT                        R4 K9 [Enum.StudioStyleGuideModifier.Pressed]
       12 NAMECALL                         R1 R1 K10 ["GetColor"]
       14 CALL                             R1 3 -1
       15 RETURN                           R1 -1
       16 GETTABLEKS                       R1 R0 K0 ["state"]
       18 GETTABLEKS                       R1 R1 K11 ["hover"]
       20 JUMPIFNOT                        R1 ; [+11]
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K2 ["Theme"]
       24 GETIMPORT                        R3 K6 [Enum.StudioStyleGuideColor.Button]
       26 GETIMPORT                        R4 K13 [Enum.StudioStyleGuideModifier.Hover]
       28 NAMECALL                         R1 R1 K10 ["GetColor"]
       30 CALL                             R1 3 -1
       31 RETURN                           R1 -1
       32 GETUPVAL                         R1 0
       33 GETTABLEKS                       R1 R1 K2 ["Theme"]
       35 GETIMPORT                        R3 K6 [Enum.StudioStyleGuideColor.Button]
       37 GETIMPORT                        R4 K15 [Enum.StudioStyleGuideModifier.Default]
       39 NAMECALL                         R1 R1 K10 ["GetColor"]
       41 CALL                             R1 3 -1
       42 RETURN                           R1 -1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["props"]
        4 GETTABLEKS                       R2 R2 K1 ["contextInfo"]
        6 GETTABLEKS                       R2 R2 K2 ["title"]
        8 JUMPIFNOT                        R2 ; [+9]
        9 LENGTH                           R3 R1
       10 ADDK                             R2 R3 K3 [1]
       11 GETTABLEKS                       R3 R0 K0 ["props"]
       13 GETTABLEKS                       R3 R3 K1 ["contextInfo"]
       15 GETTABLEKS                       R3 R3 K2 ["title"]
       17 SETTABLE                         R3 R1 R2
       18 GETTABLEKS                       R2 R0 K0 ["props"]
       20 GETTABLEKS                       R2 R2 K1 ["contextInfo"]
       22 GETTABLEKS                       R2 R2 K4 ["height"]
       24 JUMPIFNOT                        R2 ; [+17]
       25 LENGTH                           R3 R1
       26 ADDK                             R2 R3 K3 [1]
       27 GETIMPORT                        R3 K7 [string.format]
       29 LOADK                            R4 K8 ["Ideal height: %s studs"]
       30 GETTABLEKS                       R6 R0 K0 ["props"]
       32 GETTABLEKS                       R6 R6 K1 ["contextInfo"]
       34 GETTABLEKS                       R6 R6 K4 ["height"]
       36 FASTCALL1                        TOSTRING R6 ; [+2]
       37 GETIMPORT                        R5 K10 [tostring]
       39 CALL                             R5 1 1
       40 CALL                             R3 2 1
       41 SETTABLE                         R3 R1 R2
       42 GETTABLEKS                       R2 R0 K0 ["props"]
       44 GETTABLEKS                       R2 R2 K1 ["contextInfo"]
       46 GETTABLEKS                       R2 R2 K11 ["description"]
       48 JUMPIFNOT                        R2 ; [+9]
       49 LENGTH                           R3 R1
       50 ADDK                             R2 R3 K3 [1]
       51 GETTABLEKS                       R3 R0 K0 ["props"]
       53 GETTABLEKS                       R3 R3 K1 ["contextInfo"]
       55 GETTABLEKS                       R3 R3 K11 ["description"]
       57 SETTABLE                         R3 R1 R2
       58 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["AVATAR_TYPE"]
        3 GETTABLEKS                       R2 R2 K1 ["CUSTOM"]
        5 JUMPIFNOTEQ                      R0 R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 JUMPIFNOT                        R1 ; [+12]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["props"]
       13 GETTABLEKS                       R2 R2 K3 ["doImport"]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K2 ["props"]
       18 GETTABLEKS                       R3 R3 K4 ["avatarType"]
       20 CALL                             R2 1 0
       21 RETURN                           R0 0
       22 GETUPVAL                         R2 1
       23 GETTABLEKS                       R2 R2 K2 ["props"]
       25 GETTABLEKS                       R2 R2 K5 ["detectTypeWithOrigAvatarType"]
       27 MOVE                             R3 R0
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R2 R3 ; [+12]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["state"]
        9 GETTABLEKS                       R2 R2 K5 ["hover"]
       11 JUMPIF                           R2 ; [+5]
       12 GETUPVAL                         R2 0
       13 DUPTABLE                         R4 K7 [{["hover"] = True}]
       14 NAMECALL                         R2 R2 K8 ["setState"]
       16 CALL                             R2 2 0
       17 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R2 R3 ; [+12]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["state"]
        9 GETTABLEKS                       R2 R2 K5 ["hover"]
       11 JUMPIF                           R2 ; [+5]
       12 GETUPVAL                         R2 0
       13 DUPTABLE                         R4 K7 [{["hover"] = True}]
       14 NAMECALL                         R2 R2 K8 ["setState"]
       16 CALL                             R2 2 0
       17 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R2 R3 ; [+18]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["state"]
        9 GETTABLEKS                       R2 R2 K5 ["hover"]
       11 JUMPIF                           R2 ; [+6]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K4 ["state"]
       15 GETTABLEKS                       R2 R2 K6 ["down"]
       17 JUMPIFNOT                        R2 ; [+5]
       18 GETUPVAL                         R2 0
       19 DUPTABLE                         R4 K8 [{["hover"] = False, ["down"] = False}]
       20 NAMECALL                         R2 R2 K9 ["setState"]
       22 CALL                             R2 2 0
       23 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["avatarType"]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K2 ["AVATAR_TYPE"]
        8 GETTABLEKS                       R1 R1 K3 ["CUSTOM"]
       10 JUMPIFNOTEQ                      R0 R1 ; [+36]
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K0 ["props"]
       15 GETTABLEKS                       R0 R0 K1 ["avatarType"]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K2 ["AVATAR_TYPE"]
       20 GETTABLEKS                       R2 R2 K3 ["CUSTOM"]
       22 JUMPIFNOTEQ                      R0 R2 ; [+2]
       24 LOADB                            R1 0 +1
       25 LOADB                            R1 1
       26 JUMPIFNOT                        R1 ; [+12]
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K0 ["props"]
       30 GETTABLEKS                       R2 R2 K4 ["doImport"]
       32 GETUPVAL                         R3 0
       33 GETTABLEKS                       R3 R3 K0 ["props"]
       35 GETTABLEKS                       R3 R3 K1 ["avatarType"]
       37 CALL                             R2 1 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R2 0
       40 GETTABLEKS                       R2 R2 K0 ["props"]
       42 GETTABLEKS                       R2 R2 K5 ["detectTypeWithOrigAvatarType"]
       44 MOVE                             R3 R0
       45 CALL                             R2 1 0
       46 RETURN                           R0 0
       47 GETUPVAL                         R0 0
       48 GETTABLEKS                       R0 R0 K0 ["props"]
       50 GETTABLEKS                       R0 R0 K1 ["avatarType"]
       52 GETUPVAL                         R1 1
       53 GETTABLEKS                       R1 R1 K2 ["AVATAR_TYPE"]
       55 GETTABLEKS                       R1 R1 K3 ["CUSTOM"]
       57 JUMPIFEQ                         R0 R1 ; [+13]
       59 GETUPVAL                         R0 0
       60 GETTABLEKS                       R0 R0 K0 ["props"]
       62 GETTABLEKS                       R0 R0 K5 ["detectTypeWithOrigAvatarType"]
       64 GETUPVAL                         R1 0
       65 GETTABLEKS                       R1 R1 K0 ["props"]
       67 GETTABLEKS                       R1 R1 K1 ["avatarType"]
       69 CALL                             R0 1 0
       70 RETURN                           R0 0
       71 GETUPVAL                         R0 0
       72 GETTABLEKS                       R0 R0 K0 ["props"]
       74 GETTABLEKS                       R0 R0 K4 ["doImport"]
       76 GETUPVAL                         R1 0
       77 GETTABLEKS                       R1 R1 K0 ["props"]
       79 GETTABLEKS                       R1 R1 K1 ["avatarType"]
       81 CALL                             R0 1 0
       82 RETURN                           R0 0

PROTO_11:
        0 NAMECALL                         R1 R0 K0 ["getTooltipFields"]
        2 CALL                             R1 1 1
        3 GETTABLEN                        R2 R1 1
        4 GETTABLEN                        R3 R1 2
        5 GETTABLEN                        R4 R1 3
        6 NEWCLOSURE                       R5 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          VAL R0
        9 GETUPVAL                         R6 1
       10 GETTABLEKS                       R6 R6 K1 ["createElement"]
       12 LOADK                            R7 K2 ["ImageButton"]
       13 NEWTABLE                         R8 16 0
       15 LOADN                            R9 1
       16 SETTABLEKS                       R9 R8 K3 ["BackgroundTransparency"]
       18 GETUPVAL                         R9 2
       19 GETTABLEKS                       R9 R9 K4 ["BUTTON_AVATAR_TYPE"]
       21 SETTABLEKS                       R9 R8 K5 ["Image"]
       23 GETTABLEKS                       R9 R0 K6 ["props"]
       25 GETTABLEKS                       R9 R9 K7 ["layoutOrder"]
       27 SETTABLEKS                       R9 R8 K8 ["LayoutOrder"]
       29 GETIMPORT                        R9 K12 [Enum.ScaleType.Slice]
       31 SETTABLEKS                       R9 R8 K10 ["ScaleType"]
       33 GETIMPORT                        R9 K15 [UDim2.fromOffset]
       35 GETUPVAL                         R10 0
       36 GETTABLEKS                       R10 R10 K16 ["BUTTON_WIDTH"]
       38 GETUPVAL                         R11 0
       39 GETTABLEKS                       R11 R11 K17 ["BUTTON_HEIGHT"]
       41 CALL                             R9 2 1
       42 SETTABLEKS                       R9 R8 K18 ["Size"]
       44 GETIMPORT                        R9 K21 [Rect.new]
       46 LOADN                            R10 4
       47 LOADN                            R11 4
       48 LOADN                            R12 5
       49 LOADN                            R13 5
       50 CALL                             R9 4 1
       51 SETTABLEKS                       R9 R8 K22 ["SliceCenter"]
       53 NAMECALL                         R9 R0 K23 ["getColor"]
       55 CALL                             R9 1 1
       56 SETTABLEKS                       R9 R8 K24 ["ImageColor3"]
       58 GETUPVAL                         R9 1
       59 GETTABLEKS                       R9 R9 K25 ["Event"]
       61 GETTABLEKS                       R9 R9 K26 ["InputBegan"]
       63 NEWCLOSURE                       R10 P1
       64 CAPTURE                          VAL R0
       65 SETTABLE                         R10 R8 R9
       66 GETUPVAL                         R9 1
       67 GETTABLEKS                       R9 R9 K25 ["Event"]
       69 GETTABLEKS                       R9 R9 K27 ["InputChanged"]
       71 NEWCLOSURE                       R10 P2
       72 CAPTURE                          VAL R0
       73 SETTABLE                         R10 R8 R9
       74 GETUPVAL                         R9 1
       75 GETTABLEKS                       R9 R9 K25 ["Event"]
       77 GETTABLEKS                       R9 R9 K28 ["InputEnded"]
       79 NEWCLOSURE                       R10 P3
       80 CAPTURE                          VAL R0
       81 SETTABLE                         R10 R8 R9
       82 GETUPVAL                         R9 1
       83 GETTABLEKS                       R9 R9 K25 ["Event"]
       85 GETTABLEKS                       R9 R9 K29 ["MouseButton1Down"]
       87 NEWCLOSURE                       R10 P4
       88 CAPTURE                          VAL R0
       89 SETTABLE                         R10 R8 R9
       90 GETUPVAL                         R9 1
       91 GETTABLEKS                       R9 R9 K25 ["Event"]
       93 GETTABLEKS                       R9 R9 K30 ["MouseButton1Up"]
       95 NEWCLOSURE                       R10 P5
       96 CAPTURE                          VAL R0
       97 SETTABLE                         R10 R8 R9
       98 GETUPVAL                         R9 1
       99 GETTABLEKS                       R9 R9 K25 ["Event"]
      101 GETTABLEKS                       R9 R9 K31 ["Activated"]
      103 NEWCLOSURE                       R10 P6
      104 CAPTURE                          VAL R0
      105 CAPTURE                          UPVAL U0
      106 SETTABLE                         R10 R8 R9
      107 DUPTABLE                         R9 K36 [{"tooltip", "border", "icon", "title"}]
      108 GETUPVAL                         R10 1
      109 GETTABLEKS                       R10 R10 K1 ["createElement"]
      111 GETUPVAL                         R11 3
      112 DUPTABLE                         R12 K37 [{"Size"}]
      113 GETUPVAL                         R13 4
      114 MOVE                             R14 R2
      115 MOVE                             R15 R3
      116 MOVE                             R16 R4
      117 CALL                             R13 3 1
      118 SETTABLEKS                       R13 R12 K18 ["Size"]
      120 DUPTABLE                         R13 K43 [{"UIListLayout", "UIPadding", "Title", "Top", "Bottom"}]
      121 GETUPVAL                         R14 1
      122 GETTABLEKS                       R14 R14 K1 ["createElement"]
      124 LOADK                            R15 K38 ["UIListLayout"]
      125 DUPTABLE                         R16 K45 [{"SortOrder"}]
      126 GETIMPORT                        R17 K46 [Enum.SortOrder.LayoutOrder]
      128 SETTABLEKS                       R17 R16 K44 ["SortOrder"]
      130 CALL                             R14 2 1
      131 SETTABLEKS                       R14 R13 K38 ["UIListLayout"]
      133 GETUPVAL                         R14 1
      134 GETTABLEKS                       R14 R14 K1 ["createElement"]
      136 LOADK                            R15 K39 ["UIPadding"]
      137 DUPTABLE                         R16 K49 [{"PaddingLeft", "PaddingTop"}]
      138 GETIMPORT                        R17 K51 [UDim.new]
      140 LOADN                            R18 0
      141 LOADN                            R19 5
      142 CALL                             R17 2 1
      143 SETTABLEKS                       R17 R16 K47 ["PaddingLeft"]
      145 GETIMPORT                        R17 K51 [UDim.new]
      147 LOADN                            R18 0
      148 LOADN                            R19 5
      149 CALL                             R17 2 1
      150 SETTABLEKS                       R17 R16 K48 ["PaddingTop"]
      152 CALL                             R14 2 1
      153 SETTABLEKS                       R14 R13 K39 ["UIPadding"]
      155 MOVE                             R14 R2
      156 JUMPIFNOT                        R14 ; [+49]
      157 GETUPVAL                         R14 1
      158 GETTABLEKS                       R14 R14 K1 ["createElement"]
      160 LOADK                            R15 K52 ["TextLabel"]
      161 DUPTABLE                         R16 K63 [{["ZIndex"] = 10, ["LayoutOrder"] = 0, ["BackgroundTransparency"] = 1, ["Font"], ["Size"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"], ["Text"]}]
      162 GETUPVAL                         R17 0
      163 GETTABLEKS                       R17 R17 K64 ["FONT_BOLD"]
      165 SETTABLEKS                       R17 R16 K57 ["Font"]
      167 GETIMPORT                        R17 K65 [UDim2.new]
      169 LOADN                            R18 1
      170 LOADN                            R19 0
      171 LOADN                            R20 0
      172 GETUPVAL                         R21 0
      173 GETTABLEKS                       R21 R21 K66 ["FONT_SIZE_SMALL"]
      175 CALL                             R17 4 1
      176 SETTABLEKS                       R17 R16 K18 ["Size"]
      178 GETUPVAL                         R17 0
      179 GETTABLEKS                       R17 R17 K66 ["FONT_SIZE_SMALL"]
      181 SETTABLEKS                       R17 R16 K58 ["TextSize"]
      183 GETIMPORT                        R17 K68 [Enum.TextXAlignment.Left]
      185 SETTABLEKS                       R17 R16 K59 ["TextXAlignment"]
      187 GETIMPORT                        R17 K69 [Enum.TextYAlignment.Top]
      189 SETTABLEKS                       R17 R16 K60 ["TextYAlignment"]
      191 GETUPVAL                         R17 5
      192 GETTABLEKS                       R17 R17 K70 ["Theme"]
      194 GETIMPORT                        R19 K73 [Enum.StudioStyleGuideColor.MainText]
      196 GETIMPORT                        R20 K76 [Enum.StudioStyleGuideModifier.Default]
      198 NAMECALL                         R17 R17 K77 ["GetColor"]
      200 CALL                             R17 3 1
      201 SETTABLEKS                       R17 R16 K61 ["TextColor3"]
      203 SETTABLEKS                       R2 R16 K62 ["Text"]
      205 CALL                             R14 2 1
      206 SETTABLEKS                       R14 R13 K40 ["Title"]
      208 MOVE                             R14 R3
      209 JUMPIFNOT                        R14 ; [+49]
      210 GETUPVAL                         R14 1
      211 GETTABLEKS                       R14 R14 K1 ["createElement"]
      213 LOADK                            R15 K52 ["TextLabel"]
      214 DUPTABLE                         R16 K78 [{["ZIndex"] = 10, ["LayoutOrder"] = 1, ["BackgroundTransparency"] = 1, ["Font"], ["Size"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"], ["Text"]}]
      215 GETUPVAL                         R17 0
      216 GETTABLEKS                       R17 R17 K79 ["FONT"]
      218 SETTABLEKS                       R17 R16 K57 ["Font"]
      220 GETIMPORT                        R17 K65 [UDim2.new]
      222 LOADN                            R18 1
      223 LOADN                            R19 0
      224 LOADN                            R20 0
      225 GETUPVAL                         R21 0
      226 GETTABLEKS                       R21 R21 K66 ["FONT_SIZE_SMALL"]
      228 CALL                             R17 4 1
      229 SETTABLEKS                       R17 R16 K18 ["Size"]
      231 GETUPVAL                         R17 0
      232 GETTABLEKS                       R17 R17 K66 ["FONT_SIZE_SMALL"]
      234 SETTABLEKS                       R17 R16 K58 ["TextSize"]
      236 GETIMPORT                        R17 K68 [Enum.TextXAlignment.Left]
      238 SETTABLEKS                       R17 R16 K59 ["TextXAlignment"]
      240 GETIMPORT                        R17 K69 [Enum.TextYAlignment.Top]
      242 SETTABLEKS                       R17 R16 K60 ["TextYAlignment"]
      244 GETUPVAL                         R17 5
      245 GETTABLEKS                       R17 R17 K70 ["Theme"]
      247 GETIMPORT                        R19 K73 [Enum.StudioStyleGuideColor.MainText]
      249 GETIMPORT                        R20 K76 [Enum.StudioStyleGuideModifier.Default]
      251 NAMECALL                         R17 R17 K77 ["GetColor"]
      253 CALL                             R17 3 1
      254 SETTABLEKS                       R17 R16 K61 ["TextColor3"]
      256 SETTABLEKS                       R3 R16 K62 ["Text"]
      258 CALL                             R14 2 1
      259 SETTABLEKS                       R14 R13 K41 ["Top"]
      261 MOVE                             R14 R4
      262 JUMPIFNOT                        R14 ; [+49]
      263 GETUPVAL                         R14 1
      264 GETTABLEKS                       R14 R14 K1 ["createElement"]
      266 LOADK                            R15 K52 ["TextLabel"]
      267 DUPTABLE                         R16 K81 [{["ZIndex"] = 10, ["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1, ["Font"], ["Size"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"], ["Text"]}]
      268 GETUPVAL                         R17 0
      269 GETTABLEKS                       R17 R17 K79 ["FONT"]
      271 SETTABLEKS                       R17 R16 K57 ["Font"]
      273 GETIMPORT                        R17 K65 [UDim2.new]
      275 LOADN                            R18 1
      276 LOADN                            R19 0
      277 LOADN                            R20 0
      278 GETUPVAL                         R21 0
      279 GETTABLEKS                       R21 R21 K66 ["FONT_SIZE_SMALL"]
      281 CALL                             R17 4 1
      282 SETTABLEKS                       R17 R16 K18 ["Size"]
      284 GETUPVAL                         R17 0
      285 GETTABLEKS                       R17 R17 K66 ["FONT_SIZE_SMALL"]
      287 SETTABLEKS                       R17 R16 K58 ["TextSize"]
      289 GETIMPORT                        R17 K68 [Enum.TextXAlignment.Left]
      291 SETTABLEKS                       R17 R16 K59 ["TextXAlignment"]
      293 GETIMPORT                        R17 K69 [Enum.TextYAlignment.Top]
      295 SETTABLEKS                       R17 R16 K60 ["TextYAlignment"]
      297 GETUPVAL                         R17 5
      298 GETTABLEKS                       R17 R17 K70 ["Theme"]
      300 GETIMPORT                        R19 K73 [Enum.StudioStyleGuideColor.MainText]
      302 GETIMPORT                        R20 K76 [Enum.StudioStyleGuideModifier.Default]
      304 NAMECALL                         R17 R17 K77 ["GetColor"]
      306 CALL                             R17 3 1
      307 SETTABLEKS                       R17 R16 K61 ["TextColor3"]
      309 SETTABLEKS                       R4 R16 K62 ["Text"]
      311 CALL                             R14 2 1
      312 SETTABLEKS                       R14 R13 K42 ["Bottom"]
      314 CALL                             R10 3 1
      315 SETTABLEKS                       R10 R9 K32 ["tooltip"]
      317 GETUPVAL                         R10 1
      318 GETTABLEKS                       R10 R10 K1 ["createElement"]
      320 LOADK                            R11 K82 ["ImageLabel"]
      321 DUPTABLE                         R12 K83 [{["BackgroundTransparency"] = 1, ["Image"], ["ScaleType"], ["Size"], ["SliceCenter"], ["ImageColor3"]}]
      322 GETUPVAL                         R13 2
      323 GETTABLEKS                       R13 R13 K84 ["BUTTON_AVATAR_TYPE_BORDER"]
      325 SETTABLEKS                       R13 R12 K5 ["Image"]
      327 GETIMPORT                        R13 K12 [Enum.ScaleType.Slice]
      329 SETTABLEKS                       R13 R12 K10 ["ScaleType"]
      331 GETIMPORT                        R13 K86 [UDim2.fromScale]
      333 LOADN                            R14 1
      334 LOADN                            R15 1
      335 CALL                             R13 2 1
      336 SETTABLEKS                       R13 R12 K18 ["Size"]
      338 GETIMPORT                        R13 K21 [Rect.new]
      340 LOADN                            R14 4
      341 LOADN                            R15 4
      342 LOADN                            R16 5
      343 LOADN                            R17 5
      344 CALL                             R13 4 1
      345 SETTABLEKS                       R13 R12 K22 ["SliceCenter"]
      347 GETUPVAL                         R13 6
      348 DUPTABLE                         R14 K89 [{"Light", "Dark"}]
      349 GETIMPORT                        R15 K92 [Color3.fromRGB]
      351 LOADN                            R16 184
      352 LOADN                            R17 184
      353 LOADN                            R18 184
      354 CALL                             R15 3 1
      355 SETTABLEKS                       R15 R14 K87 ["Light"]
      357 GETIMPORT                        R15 K92 [Color3.fromRGB]
      359 LOADN                            R16 60
      360 LOADN                            R17 60
      361 LOADN                            R18 60
      362 CALL                             R15 3 1
      363 SETTABLEKS                       R15 R14 K88 ["Dark"]
      365 CALL                             R13 1 1
      366 SETTABLEKS                       R13 R12 K24 ["ImageColor3"]
      368 CALL                             R10 2 1
      369 SETTABLEKS                       R10 R9 K33 ["border"]
      371 GETUPVAL                         R10 1
      372 GETTABLEKS                       R10 R10 K1 ["createElement"]
      374 LOADK                            R11 K82 ["ImageLabel"]
      375 DUPTABLE                         R12 K94 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"], ["Image"]}]
      376 GETIMPORT                        R13 K15 [UDim2.fromOffset]
      378 LOADN                            R14 28
      379 LOADN                            R15 17
      380 CALL                             R13 2 1
      381 SETTABLEKS                       R13 R12 K93 ["Position"]
      383 GETIMPORT                        R13 K15 [UDim2.fromOffset]
      385 LOADN                            R14 91
      386 LOADN                            R15 160
      387 CALL                             R13 2 1
      388 SETTABLEKS                       R13 R12 K18 ["Size"]
      390 GETUPVAL                         R13 6
      391 GETTABLEKS                       R14 R0 K6 ["props"]
      393 GETTABLEKS                       R14 R14 K95 ["iconOptions"]
      395 CALL                             R13 1 1
      396 SETTABLEKS                       R13 R12 K5 ["Image"]
      398 CALL                             R10 2 1
      399 SETTABLEKS                       R10 R9 K34 ["icon"]
      401 GETUPVAL                         R10 1
      402 GETTABLEKS                       R10 R10 K1 ["createElement"]
      404 LOADK                            R11 K52 ["TextLabel"]
      405 DUPTABLE                         R12 K96 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"]}]
      406 GETUPVAL                         R13 0
      407 GETTABLEKS                       R13 R13 K97 ["FONT_SEMIBOLD"]
      409 SETTABLEKS                       R13 R12 K57 ["Font"]
      411 GETIMPORT                        R13 K15 [UDim2.fromOffset]
      413 LOADN                            R14 0
      414 LOADN                            R15 188
      415 CALL                             R13 2 1
      416 SETTABLEKS                       R13 R12 K93 ["Position"]
      418 GETIMPORT                        R13 K65 [UDim2.new]
      420 LOADN                            R14 1
      421 LOADN                            R15 0
      422 LOADN                            R16 0
      423 GETUPVAL                         R17 0
      424 GETTABLEKS                       R17 R17 K98 ["FONT_SIZE_TITLE"]
      426 CALL                             R13 4 1
      427 SETTABLEKS                       R13 R12 K18 ["Size"]
      429 GETTABLEKS                       R13 R0 K6 ["props"]
      431 GETTABLEKS                       R13 R13 K99 ["name"]
      433 SETTABLEKS                       R13 R12 K62 ["Text"]
      435 GETUPVAL                         R13 0
      436 GETTABLEKS                       R13 R13 K98 ["FONT_SIZE_TITLE"]
      438 SETTABLEKS                       R13 R12 K58 ["TextSize"]
      440 GETIMPORT                        R13 K101 [Enum.TextXAlignment.Center]
      442 SETTABLEKS                       R13 R12 K59 ["TextXAlignment"]
      444 GETIMPORT                        R13 K69 [Enum.TextYAlignment.Top]
      446 SETTABLEKS                       R13 R12 K60 ["TextYAlignment"]
      448 GETUPVAL                         R13 6
      449 DUPTABLE                         R14 K89 [{"Light", "Dark"}]
      450 GETIMPORT                        R15 K92 [Color3.fromRGB]
      452 LOADN                            R16 0
      453 LOADN                            R17 162
      454 LOADN                            R18 255
      455 CALL                             R15 3 1
      456 SETTABLEKS                       R15 R14 K87 ["Light"]
      458 GETIMPORT                        R15 K92 [Color3.fromRGB]
      460 LOADN                            R16 204
      461 LOADN                            R17 204
      462 LOADN                            R18 204
      463 CALL                             R15 3 1
      464 SETTABLEKS                       R15 R14 K88 ["Dark"]
      466 CALL                             R13 1 1
      467 SETTABLEKS                       R13 R12 K61 ["TextColor3"]
      469 CALL                             R10 2 1
      470 SETTABLEKS                       R10 R9 K35 ["title"]
      472 CALL                             R6 3 -1
      473 RETURN                           R6 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_15:
        0 DUPTABLE                         R1 K3 [{"doImport", "detectType", "detectTypeWithOrigAvatarType"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["doImport"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["detectType"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R2 R1 K2 ["detectTypeWithOrigAvatarType"]
       16 RETURN                           R1 1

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
       20 GETTABLEKS                       R3 R3 K7 ["RoactRodux"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K8 ["src"]
       27 GETTABLEKS                       R4 R4 K9 ["Assets"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K4 [require]
       32 GETTABLEKS                       R5 R0 K8 ["src"]
       34 GETTABLEKS                       R5 R5 K10 ["utils"]
       36 GETTABLEKS                       R5 R5 K11 ["themeConfig"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K4 [require]
       41 GETTABLEKS                       R6 R0 K8 ["src"]
       43 GETTABLEKS                       R6 R6 K10 ["utils"]
       45 GETTABLEKS                       R6 R6 K12 ["getTextWidth"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K4 [require]
       50 GETTABLEKS                       R7 R0 K8 ["src"]
       52 GETTABLEKS                       R7 R7 K13 ["components"]
       54 GETTABLEKS                       R7 R7 K14 ["Tooltip"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K4 [require]
       59 GETTABLEKS                       R8 R0 K8 ["src"]
       61 GETTABLEKS                       R8 R8 K15 ["thunks"]
       63 GETTABLEKS                       R8 R8 K16 ["Import"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K4 [require]
       68 GETTABLEKS                       R9 R0 K8 ["src"]
       70 GETTABLEKS                       R9 R9 K15 ["thunks"]
       72 GETTABLEKS                       R9 R9 K17 ["DetectType"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K4 [require]
       77 GETTABLEKS                       R10 R0 K8 ["src"]
       79 GETTABLEKS                       R10 R10 K15 ["thunks"]
       81 GETTABLEKS                       R10 R10 K18 ["DetectTypeWithOrigAvatarType"]
       83 CALL                             R9 1 1
       84 GETIMPORT                        R10 K4 [require]
       86 GETTABLEKS                       R11 R0 K8 ["src"]
       88 GETTABLEKS                       R11 R11 K19 ["Constants"]
       90 CALL                             R10 1 1
       91 GETIMPORT                        R11 K21 [settings]
       93 CALL                             R11 0 1
       94 GETTABLEKS                       R11 R11 K22 ["Studio"]
       96 DUPCLOSURE                       R12 K23 [PROTO_0]
       97 CAPTURE                          VAL R5
       98 CAPTURE                          VAL R10
       99 GETTABLEKS                       R13 R1 K24 ["Component"]
      101 LOADK                            R15 K25 ["AvatarButton"]
      102 NAMECALL                         R13 R13 K26 ["extend"]
      104 CALL                             R13 2 1
      105 DUPCLOSURE                       R14 K27 [PROTO_1]
      106 SETTABLEKS                       R14 R13 K28 ["init"]
      108 DUPCLOSURE                       R14 K29 [PROTO_2]
      109 CAPTURE                          VAL R11
      110 SETTABLEKS                       R14 R13 K30 ["getColor"]
      112 DUPCLOSURE                       R14 K31 [PROTO_3]
      113 SETTABLEKS                       R14 R13 K32 ["getTooltipFields"]
      115 DUPCLOSURE                       R14 K33 [PROTO_11]
      116 CAPTURE                          VAL R10
      117 CAPTURE                          VAL R1
      118 CAPTURE                          VAL R3
      119 CAPTURE                          VAL R6
      120 CAPTURE                          VAL R12
      121 CAPTURE                          VAL R11
      122 CAPTURE                          VAL R4
      123 SETTABLEKS                       R14 R13 K34 ["render"]
      125 DUPCLOSURE                       R14 K35 [PROTO_15]
      126 CAPTURE                          VAL R7
      127 CAPTURE                          VAL R8
      128 CAPTURE                          VAL R9
      129 GETTABLEKS                       R15 R2 K36 ["connect"]
      131 LOADNIL                          R16
      132 MOVE                             R17 R14
      133 CALL                             R15 2 1
      134 MOVE                             R16 R13
      135 CALL                             R15 1 -1
      136 RETURN                           R15 -1
