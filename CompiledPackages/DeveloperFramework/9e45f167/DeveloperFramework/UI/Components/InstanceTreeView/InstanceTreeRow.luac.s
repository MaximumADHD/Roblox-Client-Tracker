PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Folder"]
        2 NAMECALL                         R0 R0 K1 ["GetClassIcon"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+2]
        2 GETUPVAL                         R1 1
        3 RETURN                           R1 1
        4 GETTABLEKS                       R1 R0 K0 ["ClassName"]
        6 GETTABLEKS                       R2 R0 K1 ["IsA"]
        8 JUMPIFNOT                        R2 ; [+15]
        9 LOADK                            R4 K2 ["JointInstance"]
       10 NAMECALL                         R2 R0 K1 ["IsA"]
       12 CALL                             R2 2 1
       13 JUMPIFNOT                        R2 ; [+2]
       14 JUMPIFEQKS                       R1 K3 ["ManualWeld"] ; [+3]
       16 JUMPIFNOTEQKS                    R1 K4 ["ManualGlue"] ; [+7]
       18 GETUPVAL                         R2 2
       19 LOADK                            R4 K2 ["JointInstance"]
       20 NAMECALL                         R2 R2 K5 ["GetClassIcon"]
       22 CALL                             R2 2 -1
       23 RETURN                           R2 -1
       24 GETUPVAL                         R2 2
       25 MOVE                             R4 R1
       26 NAMECALL                         R2 R2 K5 ["GetClassIcon"]
       28 CALL                             R2 2 -1
       29 RETURN                           R2 -1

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
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+11]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["props"]
        7 GETTABLEKS                       R3 R3 K1 ["onSelected"]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K0 ["props"]
       12 GETTABLEKS                       R4 R4 K2 ["row"]
       14 CALL                             R3 1 0
       15 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["onMouseEnter"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["onMouseLeave"]
       11 NEWCLOSURE                       R1 P2
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R1 R0 K6 ["onInputBegan"]
       16 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["row"]
        4 GETTABLEKS                       R3 R2 K2 ["item"]
        6 GETTABLEKS                       R4 R1 K3 ["style"]
        8 GETTABLEKS                       R5 R1 K4 ["isSelected"]
       10 GETTABLEKS                       R6 R1 K5 ["isExpanded"]
       12 NAMECALL                         R9 R3 K6 ["GetChildren"]
       14 CALL                             R9 1 1
       15 LENGTH                           R8 R9
       16 LOADN                            R9 0
       17 JUMPIFLT                         R9 R8 ; [+2]
       19 LOADB                            R7 0 +1
       20 LOADB                            R7 1
       21 GETTABLEKS                       R8 R1 K7 ["onToggled"]
       23 GETTABLEKS                       R10 R2 K8 ["depth"]
       25 GETTABLEKS                       R11 R4 K9 ["Indent"]
       27 MUL                              R9 R10 R11
       28 GETTABLEKS                       R10 R4 K10 ["Arrow"]
       30 GETTABLEKS                       R10 R10 K11 ["Size"]
       32 GETTABLEKS                       R11 R4 K12 ["IconPadding"]
       34 GETUPVAL                         R13 0
       35 JUMPIF                           R13 ; [+2]
       36 GETUPVAL                         R12 1
       37 JUMP                             ; [+27]
       38 GETTABLEKS                       R13 R3 K13 ["ClassName"]
       40 GETTABLEKS                       R14 R3 K14 ["IsA"]
       42 JUMPIFNOT                        R14 ; [+16]
       43 LOADK                            R16 K15 ["JointInstance"]
       44 NAMECALL                         R14 R3 K14 ["IsA"]
       46 CALL                             R14 2 1
       47 JUMPIFNOT                        R14 ; [+2]
       48 JUMPIFEQKS                       R13 K16 ["ManualWeld"] ; [+3]
       50 JUMPIFNOTEQKS                    R13 K17 ["ManualGlue"] ; [+8]
       52 GETUPVAL                         R14 2
       53 LOADK                            R16 K15 ["JointInstance"]
       54 NAMECALL                         R14 R14 K18 ["GetClassIcon"]
       56 CALL                             R14 2 1
       57 MOVE                             R12 R14
       58 JUMP                             ; [+6]
       59 GETUPVAL                         R14 2
       60 MOVE                             R16 R13
       61 NAMECALL                         R14 R14 K18 ["GetClassIcon"]
       63 CALL                             R14 2 1
       64 MOVE                             R12 R14
       65 GETTABLEKS                       R13 R12 K19 ["ImageRectSize"]
       67 JUMPIF                           R13 ; [+3]
       68 GETIMPORT                        R13 K22 [Vector2.new]
       70 CALL                             R13 0 1
       71 ADD                              R15 R9 R10
       72 LOADN                            R17 2
       73 MUL                              R16 R17 R11
       74 ADD                              R14 R15 R16
       75 GETTABLEKS                       R16 R13 K23 ["X"]
       77 LOADN                            R18 3
       78 MUL                              R17 R18 R11
       79 ADD                              R15 R16 R17
       80 GETUPVAL                         R16 3
       81 GETTABLEKS                       R16 R16 K24 ["createElement"]
       83 GETUPVAL                         R17 4
       84 DUPTABLE                         R18 K27 [{"Padding", "Position", "Size"}]
       85 DUPTABLE                         R19 K29 [{"Left"}]
       86 SETTABLEKS                       R9 R19 K28 ["Left"]
       88 SETTABLEKS                       R19 R18 K25 ["Padding"]
       90 GETTABLEKS                       R19 R1 K26 ["Position"]
       92 SETTABLEKS                       R19 R18 K26 ["Position"]
       94 GETTABLEKS                       R19 R1 K11 ["Size"]
       96 SETTABLEKS                       R19 R18 K11 ["Size"]
       98 DUPTABLE                         R19 K32 [{"Toggle", "Label"}]
       99 JUMPIFNOT                        R7 ; [+74]
      100 GETUPVAL                         R20 3
      101 GETTABLEKS                       R20 R20 K24 ["createElement"]
      103 LOADK                            R21 K33 ["ImageButton"]
      104 NEWTABLE                         R22 16 0
      106 GETIMPORT                        R23 K35 [UDim2.new]
      108 LOADN                            R24 0
      109 ADD                              R25 R9 R11
      110 LOADK                            R26 K36 [0.5]
      111 LOADN                            R27 0
      112 CALL                             R23 4 1
      113 SETTABLEKS                       R23 R22 K26 ["Position"]
      115 GETIMPORT                        R23 K22 [Vector2.new]
      117 LOADN                            R24 0
      118 LOADK                            R25 K36 [0.5]
      119 CALL                             R23 2 1
      120 SETTABLEKS                       R23 R22 K37 ["AnchorPoint"]
      122 GETIMPORT                        R23 K39 [UDim2.fromOffset]
      124 MOVE                             R24 R10
      125 MOVE                             R25 R10
      126 CALL                             R23 2 1
      127 SETTABLEKS                       R23 R22 K11 ["Size"]
      129 LOADN                            R23 1
      130 SETTABLEKS                       R23 R22 K40 ["BackgroundTransparency"]
      132 GETTABLEKS                       R23 R4 K10 ["Arrow"]
      134 GETTABLEKS                       R23 R23 K41 ["Image"]
      136 SETTABLEKS                       R23 R22 K41 ["Image"]
      138 GETTABLEKS                       R23 R4 K10 ["Arrow"]
      140 GETTABLEKS                       R23 R23 K42 ["Color"]
      142 SETTABLEKS                       R23 R22 K43 ["ImageColor3"]
      144 GETIMPORT                        R23 K22 [Vector2.new]
      146 MOVE                             R24 R10
      147 MOVE                             R25 R10
      148 CALL                             R23 2 1
      149 SETTABLEKS                       R23 R22 K19 ["ImageRectSize"]
      151 JUMPIFNOT                        R6 ; [+5]
      152 GETTABLEKS                       R23 R4 K10 ["Arrow"]
      154 GETTABLEKS                       R23 R23 K44 ["ExpandedOffset"]
      156 JUMPIF                           R23 ; [+4]
      157 GETTABLEKS                       R23 R4 K10 ["Arrow"]
      159 GETTABLEKS                       R23 R23 K45 ["CollapsedOffset"]
      161 SETTABLEKS                       R23 R22 K46 ["ImageRectOffset"]
      163 GETUPVAL                         R23 3
      164 GETTABLEKS                       R23 R23 K47 ["Event"]
      166 GETTABLEKS                       R23 R23 K48 ["Activated"]
      168 NEWCLOSURE                       R24 P0
      169 CAPTURE                          VAL R8
      170 CAPTURE                          VAL R2
      171 SETTABLE                         R24 R22 R23
      172 CALL                             R20 2 1
      173 JUMPIF                           R20 ; [+1]
      174 LOADNIL                          R20
      175 SETTABLEKS                       R20 R19 K30 ["Toggle"]
      177 GETUPVAL                         R20 3
      178 GETTABLEKS                       R20 R20 K24 ["createElement"]
      180 LOADK                            R21 K49 ["TextButton"]
      181 NEWTABLE                         R22 16 0
      183 GETUPVAL                         R23 3
      184 GETTABLEKS                       R23 R23 K47 ["Event"]
      186 GETTABLEKS                       R23 R23 K50 ["MouseEnter"]
      188 GETTABLEKS                       R24 R0 K51 ["onMouseEnter"]
      190 SETTABLE                         R24 R22 R23
      191 GETUPVAL                         R23 3
      192 GETTABLEKS                       R23 R23 K47 ["Event"]
      194 GETTABLEKS                       R23 R23 K52 ["MouseLeave"]
      196 GETTABLEKS                       R24 R0 K53 ["onMouseLeave"]
      198 SETTABLE                         R24 R22 R23
      199 GETUPVAL                         R23 3
      200 GETTABLEKS                       R23 R23 K47 ["Event"]
      202 GETTABLEKS                       R23 R23 K54 ["InputBegan"]
      204 GETTABLEKS                       R24 R0 K55 ["onInputBegan"]
      206 SETTABLE                         R24 R22 R23
      207 GETTABLEKS                       R24 R0 K56 ["state"]
      209 GETTABLEKS                       R24 R24 K57 ["isHovering"]
      211 JUMPIF                           R24 ; [+1]
      212 JUMPIFNOT                        R5 ; [+2]
      213 LOADN                            R23 0
      214 JUMP                             ; [+1]
      215 LOADN                            R23 1
      216 SETTABLEKS                       R23 R22 K40 ["BackgroundTransparency"]
      218 LOADN                            R23 0
      219 SETTABLEKS                       R23 R22 K58 ["BorderSizePixel"]
      221 JUMPIFNOT                        R5 ; [+3]
      222 GETTABLEKS                       R23 R4 K59 ["SelectedColor"]
      224 JUMPIF                           R23 ; [+2]
      225 GETTABLEKS                       R23 R4 K60 ["HoverColor"]
      227 SETTABLEKS                       R23 R22 K61 ["BackgroundColor3"]
      229 GETIMPORT                        R23 K39 [UDim2.fromOffset]
      231 MOVE                             R24 R14
      232 LOADN                            R25 0
      233 CALL                             R23 2 1
      234 SETTABLEKS                       R23 R22 K26 ["Position"]
      236 GETIMPORT                        R23 K35 [UDim2.new]
      238 LOADN                            R24 1
      239 MINUS                            R25 R10
      240 LOADN                            R26 1
      241 LOADN                            R27 0
      242 CALL                             R23 4 1
      243 SETTABLEKS                       R23 R22 K11 ["Size"]
      245 LOADK                            R23 K62 [""]
      246 SETTABLEKS                       R23 R22 K63 ["Text"]
      248 LOADB                            R23 0
      249 SETTABLEKS                       R23 R22 K64 ["AutoButtonColor"]
      251 DUPTABLE                         R23 K66 [{"Icon", "Text"}]
      252 GETUPVAL                         R24 3
      253 GETTABLEKS                       R24 R24 K24 ["createElement"]
      255 LOADK                            R25 K67 ["ImageLabel"]
      256 DUPTABLE                         R26 K69 [{["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageRectSize"], ["ImageRectOffset"], ["Position"], ["AnchorPoint"]}]
      257 GETIMPORT                        R27 K39 [UDim2.fromOffset]
      259 GETTABLEKS                       R28 R13 K23 ["X"]
      261 GETTABLEKS                       R29 R13 K70 ["Y"]
      263 CALL                             R27 2 1
      264 SETTABLEKS                       R27 R26 K11 ["Size"]
      266 GETTABLEKS                       R27 R12 K41 ["Image"]
      268 SETTABLEKS                       R27 R26 K41 ["Image"]
      270 SETTABLEKS                       R13 R26 K19 ["ImageRectSize"]
      272 GETTABLEKS                       R27 R12 K46 ["ImageRectOffset"]
      274 SETTABLEKS                       R27 R26 K46 ["ImageRectOffset"]
      276 GETIMPORT                        R27 K35 [UDim2.new]
      278 LOADN                            R28 0
      279 MOVE                             R29 R11
      280 LOADK                            R30 K36 [0.5]
      281 LOADN                            R31 0
      282 CALL                             R27 4 1
      283 SETTABLEKS                       R27 R26 K26 ["Position"]
      285 GETIMPORT                        R27 K22 [Vector2.new]
      287 LOADN                            R28 0
      288 LOADK                            R29 K36 [0.5]
      289 CALL                             R27 2 1
      290 SETTABLEKS                       R27 R26 K37 ["AnchorPoint"]
      292 CALL                             R24 2 1
      293 SETTABLEKS                       R24 R23 K65 ["Icon"]
      295 GETUPVAL                         R24 3
      296 GETTABLEKS                       R24 R24 K24 ["createElement"]
      298 GETUPVAL                         R25 5
      299 DUPTABLE                         R26 K75 [{"Style", "Text", "TextColor", "Size", "Position", "TextXAlignment", "TextYAlignment"}]
      300 GETTABLEKS                       R27 R4 K63 ["Text"]
      302 SETTABLEKS                       R27 R26 K71 ["Style"]
      304 GETTABLEKS                       R27 R3 K76 ["Name"]
      306 SETTABLEKS                       R27 R26 K63 ["Text"]
      308 JUMPIFNOT                        R5 ; [+3]
      309 GETTABLEKS                       R27 R4 K77 ["SelectedTextColor"]
      311 JUMPIF                           R27 ; [+1]
      312 LOADNIL                          R27
      313 SETTABLEKS                       R27 R26 K72 ["TextColor"]
      315 GETIMPORT                        R27 K35 [UDim2.new]
      317 LOADN                            R28 1
      318 MINUS                            R29 R15
      319 LOADN                            R30 1
      320 LOADN                            R31 0
      321 CALL                             R27 4 1
      322 SETTABLEKS                       R27 R26 K11 ["Size"]
      324 GETIMPORT                        R27 K39 [UDim2.fromOffset]
      326 MOVE                             R28 R15
      327 LOADN                            R29 0
      328 CALL                             R27 2 1
      329 SETTABLEKS                       R27 R26 K26 ["Position"]
      331 GETIMPORT                        R27 K79 [Enum.TextXAlignment.Left]
      333 SETTABLEKS                       R27 R26 K73 ["TextXAlignment"]
      335 GETIMPORT                        R27 K81 [Enum.TextYAlignment.Center]
      337 SETTABLEKS                       R27 R26 K74 ["TextYAlignment"]
      339 CALL                             R24 2 1
      340 SETTABLEKS                       R24 R23 K63 ["Text"]
      342 CALL                             R20 3 1
      343 SETTABLEKS                       R20 R19 K31 ["Label"]
      345 CALL                             R16 3 -1
      346 RETURN                           R16 -1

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
       18 GETTABLEKS                       R3 R0 K8 ["Util"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K6 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Util"]
       25 GETTABLEKS                       R4 R4 K9 ["Typecheck"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["isInputMainPress"]
       30 GETTABLEKS                       R5 R0 K2 ["UI"]
       32 GETIMPORT                        R6 K6 [require]
       34 GETTABLEKS                       R7 R5 K11 ["Components"]
       36 GETTABLEKS                       R7 R7 K12 ["Pane"]
       38 CALL                             R6 1 1
       39 GETIMPORT                        R7 K6 [require]
       41 GETTABLEKS                       R8 R5 K11 ["Components"]
       43 GETTABLEKS                       R8 R8 K13 ["TextLabel"]
       45 CALL                             R7 1 1
       46 GETTABLEKS                       R8 R1 K14 ["PureComponent"]
       48 LOADK                            R10 K15 ["InstanceTreeRow"]
       49 NAMECALL                         R8 R8 K16 ["extend"]
       51 CALL                             R8 2 1
       52 GETTABLEKS                       R9 R3 K17 ["wrap"]
       54 MOVE                             R10 R8
       55 GETIMPORT                        R11 K1 [script]
       57 CALL                             R9 2 0
       58 DUPTABLE                         R9 K22 [{["Image"] = "rbxasset://textures/ClassImages.png", ["ImageRectOffset"], ["ImageRectSize"]}]
       59 GETIMPORT                        R10 K25 [Vector2.new]
       61 LOADN                            R11 736
       62 LOADN                            R12 0
       63 CALL                             R10 2 1
       64 SETTABLEKS                       R10 R9 K20 ["ImageRectOffset"]
       66 GETIMPORT                        R10 K25 [Vector2.new]
       68 LOADN                            R11 16
       69 LOADN                            R12 16
       70 CALL                             R10 2 1
       71 SETTABLEKS                       R10 R9 K21 ["ImageRectSize"]
       73 GETIMPORT                        R10 K27 [game]
       75 LOADK                            R12 K28 ["StudioService"]
       76 NAMECALL                         R10 R10 K29 ["GetService"]
       78 CALL                             R10 2 1
       79 DUPCLOSURE                       R12 K30 [PROTO_0]
       80 CAPTURE                          VAL R10
       81 FASTPCALL                        pcall 1 ; [+2]
       82 GETIMPORT                        R11 K32 [pcall]
       84 CALL                             R11 1 1
       85 DUPCLOSURE                       R12 K33 [PROTO_1]
       86 CAPTURE                          VAL R11
       87 CAPTURE                          VAL R9
       88 CAPTURE                          VAL R10
       89 DUPCLOSURE                       R13 K34 [PROTO_5]
       90 CAPTURE                          VAL R4
       91 SETTABLEKS                       R13 R8 K35 ["init"]
       93 DUPCLOSURE                       R13 K36 [PROTO_7]
       94 CAPTURE                          VAL R11
       95 CAPTURE                          VAL R9
       96 CAPTURE                          VAL R10
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R6
       99 CAPTURE                          VAL R7
      100 SETTABLEKS                       R13 R8 K37 ["render"]
      102 RETURN                           R8 1
