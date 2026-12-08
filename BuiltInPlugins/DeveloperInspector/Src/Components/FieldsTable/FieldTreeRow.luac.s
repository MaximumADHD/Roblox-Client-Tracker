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
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFNOTEQ                      R2 R3 ; [+12]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["props"]
        9 GETTABLEKS                       R2 R2 K5 ["OnSelect"]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K4 ["props"]
       14 GETTABLEKS                       R3 R3 K6 ["Index"]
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
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["onMouseEnter"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["onMouseLeave"]
       11 NEWCLOSURE                       R1 P2
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R1 R0 K6 ["onInputBegan"]
       15 NEWCLOSURE                       R1 P3
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R1 R0 K7 ["onToggle"]
       19 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Style"]
        6 GETTABLEKS                       R4 R1 K3 ["IsSelected"]
        8 GETTABLEKS                       R5 R1 K4 ["IsExpanded"]
       10 GETTABLEKS                       R6 R2 K5 ["isHovering"]
       12 GETTABLEKS                       R7 R1 K6 ["Row"]
       14 GETTABLEKS                       R8 R7 K7 ["item"]
       16 GETTABLEKS                       R9 R8 K8 ["Children"]
       18 JUMPIFNOT                        R9 ; [+4]
       19 GETUPVAL                         R9 0
       20 GETTABLEKS                       R10 R8 K8 ["Children"]
       22 CALL                             R9 1 1
       23 GETTABLEKS                       R10 R8 K9 ["IsHeading"]
       25 JUMPIFNOT                        R10 ; [+3]
       26 GETTABLEKS                       R11 R3 K10 ["HeadingColor"]
       28 JUMPIF                           R11 ; [+10]
       29 JUMPIFNOT                        R4 ; [+3]
       30 GETTABLEKS                       R11 R3 K11 ["SelectedColor"]
       32 JUMPIF                           R11 ; [+6]
       33 JUMPIFNOT                        R6 ; [+3]
       34 GETTABLEKS                       R11 R3 K12 ["HoverColor"]
       36 JUMPIF                           R11 ; [+2]
       37 GETTABLEKS                       R11 R3 K13 ["BackgroundColor"]
       39 JUMPIFNOT                        R10 ; [+2]
       40 LOADN                            R12 0
       41 JUMP                             ; [+5]
       42 GETTABLEKS                       R13 R7 K14 ["depth"]
       44 GETTABLEKS                       R14 R3 K15 ["Indent"]
       46 MUL                              R12 R13 R14
       47 JUMPIFNOT                        R10 ; [+6]
       48 GETIMPORT                        R13 K18 [UDim2.fromScale]
       50 LOADN                            R14 1
       51 LOADN                            R15 1
       52 CALL                             R13 2 1
       53 JUMPIF                           R13 ; [+5]
       54 GETIMPORT                        R13 K18 [UDim2.fromScale]
       56 LOADK                            R14 K19 [0.35]
       57 LOADN                            R15 1
       58 CALL                             R13 2 1
       59 GETTABLEKS                       R14 R3 K20 ["Arrow"]
       61 GETTABLEKS                       R14 R14 K21 ["Size"]
       63 LOADN                            R17 5
       64 ADD                              R16 R17 R12
       65 JUMPIFNOT                        R9 ; [+2]
       66 ADDK                             R17 R14 K22 [5]
       67 JUMPIF                           R17 ; [+1]
       68 LOADN                            R17 0
       69 ADD                              R15 R16 R17
       70 GETUPVAL                         R16 1
       71 GETTABLEKS                       R16 R16 K23 ["createElement"]
       73 LOADK                            R17 K24 ["Frame"]
       74 NEWTABLE                         R18 8 0
       76 GETUPVAL                         R19 1
       77 GETTABLEKS                       R19 R19 K25 ["Event"]
       79 GETTABLEKS                       R19 R19 K26 ["MouseEnter"]
       81 GETTABLEKS                       R20 R0 K27 ["onMouseEnter"]
       83 SETTABLE                         R20 R18 R19
       84 GETUPVAL                         R19 1
       85 GETTABLEKS                       R19 R19 K25 ["Event"]
       87 GETTABLEKS                       R19 R19 K28 ["MouseLeave"]
       89 GETTABLEKS                       R20 R0 K29 ["onMouseLeave"]
       91 SETTABLE                         R20 R18 R19
       92 GETUPVAL                         R19 1
       93 GETTABLEKS                       R19 R19 K25 ["Event"]
       95 GETTABLEKS                       R19 R19 K30 ["InputBegan"]
       97 GETTABLEKS                       R20 R0 K31 ["onInputBegan"]
       99 SETTABLE                         R20 R18 R19
      100 GETTABLEKS                       R19 R1 K32 ["Index"]
      102 SETTABLEKS                       R19 R18 K33 ["LayoutOrder"]
      104 LOADN                            R19 1
      105 SETTABLEKS                       R19 R18 K34 ["BackgroundTransparency"]
      107 GETTABLEKS                       R19 R1 K35 ["Position"]
      109 SETTABLEKS                       R19 R18 K35 ["Position"]
      111 GETTABLEKS                       R19 R1 K21 ["Size"]
      113 SETTABLEKS                       R19 R18 K21 ["Size"]
      115 DUPTABLE                         R19 K38 [{"NameCell", "SummaryCell"}]
      116 GETUPVAL                         R20 1
      117 GETTABLEKS                       R20 R20 K23 ["createElement"]
      119 LOADK                            R21 K24 ["Frame"]
      120 DUPTABLE                         R22 K41 [{"Size", "BackgroundColor3", "BorderColor3"}]
      121 SETTABLEKS                       R13 R22 K21 ["Size"]
      123 SETTABLEKS                       R11 R22 K39 ["BackgroundColor3"]
      125 GETTABLEKS                       R23 R3 K42 ["BorderColor"]
      127 SETTABLEKS                       R23 R22 K40 ["BorderColor3"]
      129 DUPTABLE                         R23 K45 [{"Toggle", "NameLabel"}]
      130 JUMPIFNOT                        R9 ; [+73]
      131 GETUPVAL                         R24 1
      132 GETTABLEKS                       R24 R24 K23 ["createElement"]
      134 LOADK                            R25 K46 ["ImageButton"]
      135 NEWTABLE                         R26 16 0
      137 GETIMPORT                        R27 K48 [UDim2.new]
      139 LOADN                            R28 0
      140 ADDK                             R29 R12 K22 [5]
      141 LOADK                            R30 K49 [0.5]
      142 LOADN                            R31 0
      143 CALL                             R27 4 1
      144 SETTABLEKS                       R27 R26 K35 ["Position"]
      146 GETIMPORT                        R27 K51 [Vector2.new]
      148 LOADN                            R28 0
      149 LOADK                            R29 K49 [0.5]
      150 CALL                             R27 2 1
      151 SETTABLEKS                       R27 R26 K52 ["AnchorPoint"]
      153 GETIMPORT                        R27 K54 [UDim2.fromOffset]
      155 MOVE                             R28 R14
      156 MOVE                             R29 R14
      157 CALL                             R27 2 1
      158 SETTABLEKS                       R27 R26 K21 ["Size"]
      160 LOADN                            R27 1
      161 SETTABLEKS                       R27 R26 K34 ["BackgroundTransparency"]
      163 GETTABLEKS                       R27 R3 K20 ["Arrow"]
      165 GETTABLEKS                       R27 R27 K55 ["Image"]
      167 SETTABLEKS                       R27 R26 K55 ["Image"]
      169 GETTABLEKS                       R27 R3 K20 ["Arrow"]
      171 GETTABLEKS                       R27 R27 K56 ["Color"]
      173 SETTABLEKS                       R27 R26 K57 ["ImageColor3"]
      175 GETIMPORT                        R27 K51 [Vector2.new]
      177 MOVE                             R28 R14
      178 MOVE                             R29 R14
      179 CALL                             R27 2 1
      180 SETTABLEKS                       R27 R26 K58 ["ImageRectSize"]
      182 JUMPIFNOT                        R5 ; [+5]
      183 GETTABLEKS                       R27 R3 K20 ["Arrow"]
      185 GETTABLEKS                       R27 R27 K59 ["ExpandedOffset"]
      187 JUMPIF                           R27 ; [+4]
      188 GETTABLEKS                       R27 R3 K20 ["Arrow"]
      190 GETTABLEKS                       R27 R27 K60 ["CollapsedOffset"]
      192 SETTABLEKS                       R27 R26 K61 ["ImageRectOffset"]
      194 GETUPVAL                         R27 1
      195 GETTABLEKS                       R27 R27 K25 ["Event"]
      197 GETTABLEKS                       R27 R27 K62 ["Activated"]
      199 GETTABLEKS                       R28 R0 K63 ["onToggle"]
      201 SETTABLE                         R28 R26 R27
      202 CALL                             R24 2 1
      203 JUMPIF                           R24 ; [+1]
      204 LOADNIL                          R24
      205 SETTABLEKS                       R24 R23 K43 ["Toggle"]
      207 GETUPVAL                         R24 1
      208 GETTABLEKS                       R24 R24 K23 ["createElement"]
      210 GETUPVAL                         R25 2
      211 DUPTABLE                         R26 K68 [{"Text", "Font", "TextXAlignment", "Position", "Size", "TextTruncate"}]
      212 GETTABLEKS                       R28 R8 K69 ["Name"]
      214 FASTCALL1                        TOSTRING R28 ; [+2]
      215 GETIMPORT                        R27 K71 [tostring]
      217 CALL                             R27 1 1
      218 SETTABLEKS                       R27 R26 K64 ["Text"]
      220 JUMPIFNOT                        R10 ; [+3]
      221 GETIMPORT                        R27 K74 [Enum.Font.SourceSansBold]
      223 JUMPIF                           R27 ; [+1]
      224 LOADNIL                          R27
      225 SETTABLEKS                       R27 R26 K65 ["Font"]
      227 GETIMPORT                        R27 K76 [Enum.TextXAlignment.Left]
      229 SETTABLEKS                       R27 R26 K66 ["TextXAlignment"]
      231 GETIMPORT                        R27 K54 [UDim2.fromOffset]
      233 MOVE                             R28 R15
      234 LOADN                            R29 2
      235 CALL                             R27 2 1
      236 SETTABLEKS                       R27 R26 K35 ["Position"]
      238 GETIMPORT                        R27 K48 [UDim2.new]
      240 LOADN                            R28 1
      241 SUBRK                            R29 K77 [-5] R15
      242 LOADN                            R30 1
      243 LOADN                            R31 -4
      244 CALL                             R27 4 1
      245 SETTABLEKS                       R27 R26 K21 ["Size"]
      247 GETIMPORT                        R27 K79 [Enum.TextTruncate.AtEnd]
      249 SETTABLEKS                       R27 R26 K67 ["TextTruncate"]
      251 CALL                             R24 2 1
      252 SETTABLEKS                       R24 R23 K44 ["NameLabel"]
      254 CALL                             R20 3 1
      255 SETTABLEKS                       R20 R19 K36 ["NameCell"]
      257 NOT                              R20 R10
      258 JUMPIFNOT                        R20 ; [+74]
      259 GETUPVAL                         R20 1
      260 GETTABLEKS                       R20 R20 K23 ["createElement"]
      262 LOADK                            R21 K24 ["Frame"]
      263 DUPTABLE                         R22 K80 [{"Size", "Position", "BackgroundColor3", "BorderColor3"}]
      264 GETIMPORT                        R23 K18 [UDim2.fromScale]
      266 LOADK                            R24 K81 [0.65]
      267 LOADN                            R25 1
      268 CALL                             R23 2 1
      269 SETTABLEKS                       R23 R22 K21 ["Size"]
      271 GETIMPORT                        R23 K18 [UDim2.fromScale]
      273 LOADK                            R24 K19 [0.35]
      274 LOADN                            R25 0
      275 CALL                             R23 2 1
      276 SETTABLEKS                       R23 R22 K35 ["Position"]
      278 SETTABLEKS                       R11 R22 K39 ["BackgroundColor3"]
      280 GETTABLEKS                       R23 R3 K42 ["BorderColor"]
      282 SETTABLEKS                       R23 R22 K40 ["BorderColor3"]
      284 DUPTABLE                         R23 K83 [{"SummaryLabel"}]
      285 GETUPVAL                         R24 1
      286 GETTABLEKS                       R24 R24 K23 ["createElement"]
      288 GETUPVAL                         R25 2
      289 DUPTABLE                         R26 K68 [{"Text", "Font", "TextXAlignment", "Position", "Size", "TextTruncate"}]
      290 GETTABLEKS                       R28 R8 K84 ["Summary"]
      292 FASTCALL1                        TOSTRING R28 ; [+2]
      293 GETIMPORT                        R27 K71 [tostring]
      295 CALL                             R27 1 1
      296 SETTABLEKS                       R27 R26 K64 ["Text"]
      298 JUMPIFNOT                        R10 ; [+3]
      299 GETIMPORT                        R27 K74 [Enum.Font.SourceSansBold]
      301 JUMPIF                           R27 ; [+1]
      302 LOADNIL                          R27
      303 SETTABLEKS                       R27 R26 K65 ["Font"]
      305 GETIMPORT                        R27 K76 [Enum.TextXAlignment.Left]
      307 SETTABLEKS                       R27 R26 K66 ["TextXAlignment"]
      309 GETIMPORT                        R27 K54 [UDim2.fromOffset]
      311 LOADN                            R28 5
      312 LOADN                            R29 2
      313 CALL                             R27 2 1
      314 SETTABLEKS                       R27 R26 K35 ["Position"]
      316 GETIMPORT                        R27 K48 [UDim2.new]
      318 LOADN                            R28 1
      319 LOADN                            R29 -10
      320 LOADN                            R30 1
      321 LOADN                            R31 -4
      322 CALL                             R27 4 1
      323 SETTABLEKS                       R27 R26 K21 ["Size"]
      325 GETIMPORT                        R27 K79 [Enum.TextTruncate.AtEnd]
      327 SETTABLEKS                       R27 R26 K67 ["TextTruncate"]
      329 CALL                             R24 2 1
      330 SETTABLEKS                       R24 R23 K82 ["SummaryLabel"]
      332 CALL                             R20 3 1
      333 SETTABLEKS                       R20 R19 K37 ["SummaryCell"]
      335 CALL                             R16 3 -1
      336 RETURN                           R16 -1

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
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K8 ["Dash"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R3 K9 ["mapOne"]
       34 GETTABLEKS                       R5 R2 K10 ["PureComponent"]
       36 LOADK                            R7 K11 ["FieldTreeRow"]
       37 NAMECALL                         R5 R5 K12 ["extend"]
       39 CALL                             R5 2 1
       40 GETTABLEKS                       R6 R1 K13 ["UI"]
       42 GETTABLEKS                       R7 R6 K14 ["TextLabel"]
       44 DUPCLOSURE                       R8 K15 [PROTO_4]
       45 SETTABLEKS                       R8 R5 K16 ["init"]
       47 DUPCLOSURE                       R8 K17 [PROTO_5]
       48 CAPTURE                          VAL R4
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R7
       51 SETTABLEKS                       R8 R5 K18 ["render"]
       53 RETURN                           R5 1
