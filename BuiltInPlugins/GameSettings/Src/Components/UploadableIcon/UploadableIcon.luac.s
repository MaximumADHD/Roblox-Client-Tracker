PROTO_0:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETTABLEKS                       R3 R2 K1 ["Mouse"]
        5 LOADK                            R5 K2 ["PointingHand"]
        6 NAMECALL                         R3 R3 K3 ["__pushCursor"]
        8 CALL                             R3 2 0
        9 JUMP                             ; [+5]
       10 GETTABLEKS                       R3 R2 K1 ["Mouse"]
       12 NAMECALL                         R3 R3 K4 ["__resetCursor"]
       14 CALL                             R3 1 0
       15 DUPTABLE                         R5 K6 [{"Hovering"}]
       16 SETTABLEKS                       R1 R5 K5 ["Hovering"]
       18 NAMECALL                         R3 R0 K7 ["setState"]
       20 CALL                             R3 2 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 1
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Image"]
        4 GETTABLEKS                       R3 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K3 ["Review"]
        8 ORK                              R2 R3 K2 [False]
        9 GETTABLEKS                       R4 R0 K0 ["props"]
       11 GETTABLEKS                       R4 R4 K4 ["Preview"]
       13 ORK                              R3 R4 K2 [False]
       14 GETTABLEKS                       R4 R0 K5 ["state"]
       16 GETTABLEKS                       R4 R4 K6 ["Hovering"]
       18 GETTABLEKS                       R5 R0 K0 ["props"]
       20 GETTABLEKS                       R5 R5 K7 ["Stylizer"]
       22 GETTABLEKS                       R6 R0 K0 ["props"]
       24 GETTABLEKS                       R6 R6 K8 ["Localization"]
       26 GETUPVAL                         R7 0
       27 GETTABLEKS                       R7 R7 K9 ["createElement"]
       29 LOADK                            R8 K10 ["ImageLabel"]
       30 NEWTABLE                         R9 8 0
       32 GETTABLEKS                       R10 R0 K0 ["props"]
       34 GETTABLEKS                       R10 R10 K11 ["Visible"]
       36 SETTABLEKS                       R10 R9 K11 ["Visible"]
       38 GETIMPORT                        R10 K14 [UDim2.fromOffset]
       40 LOADN                            R11 150
       41 LOADN                            R12 150
       42 CALL                             R10 2 1
       43 SETTABLEKS                       R10 R9 K15 ["Size"]
       45 LOADN                            R10 1
       46 SETTABLEKS                       R10 R9 K16 ["BackgroundTransparency"]
       48 LOADB                            R10 1
       49 SETTABLEKS                       R10 R9 K17 ["ClipsDescendants"]
       51 LOADK                            R10 K18 ["rbxasset://textures/GameSettings/ModeratedAsset.jpg"]
       52 SETTABLEKS                       R10 R9 K1 ["Image"]
       54 GETUPVAL                         R10 0
       55 GETTABLEKS                       R10 R10 K19 ["Ref"]
       57 GETTABLEKS                       R11 R0 K20 ["buttonRef"]
       59 SETTABLE                         R11 R9 R10
       60 GETUPVAL                         R10 0
       61 GETTABLEKS                       R10 R10 K21 ["Event"]
       63 GETTABLEKS                       R10 R10 K22 ["MouseEnter"]
       65 NEWCLOSURE                       R11 P0
       66 CAPTURE                          VAL R0
       67 SETTABLE                         R11 R9 R10
       68 GETUPVAL                         R10 0
       69 GETTABLEKS                       R10 R10 K21 ["Event"]
       71 GETTABLEKS                       R10 R10 K23 ["MouseLeave"]
       73 NEWCLOSURE                       R11 P1
       74 CAPTURE                          VAL R0
       75 SETTABLE                         R11 R9 R10
       76 DUPTABLE                         R10 K27 [{"Icon", "InfoText", "Change"}]
       77 GETUPVAL                         R11 0
       78 GETTABLEKS                       R11 R11 K9 ["createElement"]
       80 LOADK                            R12 K10 ["ImageLabel"]
       81 DUPTABLE                         R13 K30 [{["Visible"], ["BackgroundTransparency"] = 1, ["Image"], ["ScaleType"], ["Size"]}]
       82 GETTABLEKS                       R14 R0 K0 ["props"]
       84 GETTABLEKS                       R14 R14 K11 ["Visible"]
       86 SETTABLEKS                       R14 R13 K11 ["Visible"]
       88 SETTABLEKS                       R1 R13 K1 ["Image"]
       90 GETIMPORT                        R14 K33 [Enum.ScaleType.Crop]
       92 SETTABLEKS                       R14 R13 K29 ["ScaleType"]
       94 GETIMPORT                        R14 K35 [UDim2.fromScale]
       96 LOADN                            R15 1
       97 LOADN                            R16 1
       98 CALL                             R14 2 1
       99 SETTABLEKS                       R14 R13 K15 ["Size"]
      101 CALL                             R11 2 1
      102 SETTABLEKS                       R11 R10 K24 ["Icon"]
      104 GETUPVAL                         R11 0
      105 GETTABLEKS                       R11 R11 K9 ["createElement"]
      107 LOADK                            R12 K36 ["TextLabel"]
      108 GETUPVAL                         R13 1
      109 GETTABLEKS                       R13 R13 K37 ["Dictionary"]
      111 GETTABLEKS                       R13 R13 K38 ["join"]
      113 GETTABLEKS                       R14 R5 K39 ["fontStyle"]
      115 GETTABLEKS                       R14 R14 K40 ["Normal"]
      117 DUPTABLE                         R15 K51 [{["Visible"], ["BackgroundTransparency"] = 0.3, ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["TextColor3"], ["Size"], ["Position"], ["AnchorPoint"], ["ZIndex"] = 3, ["Text"]}]
      118 OR                               R16 R2 R3
      119 SETTABLEKS                       R16 R15 K11 ["Visible"]
      121 GETUPVAL                         R16 2
      122 GETTABLEKS                       R16 R16 K52 ["BLACK"]
      124 SETTABLEKS                       R16 R15 K44 ["BackgroundColor3"]
      126 GETUPVAL                         R16 2
      127 GETTABLEKS                       R16 R16 K53 ["WHITE"]
      129 SETTABLEKS                       R16 R15 K45 ["TextColor3"]
      131 GETIMPORT                        R16 K55 [UDim2.new]
      133 LOADN                            R17 1
      134 LOADN                            R18 0
      135 LOADN                            R19 0
      136 LOADN                            R20 30
      137 CALL                             R16 4 1
      138 SETTABLEKS                       R16 R15 K15 ["Size"]
      140 GETIMPORT                        R16 K35 [UDim2.fromScale]
      142 LOADN                            R17 0
      143 LOADN                            R18 1
      144 CALL                             R16 2 1
      145 SETTABLEKS                       R16 R15 K46 ["Position"]
      147 GETIMPORT                        R16 K57 [Vector2.new]
      149 LOADN                            R17 0
      150 LOADN                            R18 1
      151 CALL                             R16 2 1
      152 SETTABLEKS                       R16 R15 K47 ["AnchorPoint"]
      154 JUMPIFNOT                        R3 ; [+6]
      155 LOADK                            R18 K58 ["General"]
      156 LOADK                            R19 K59 ["ImagePreview"]
      157 NAMECALL                         R16 R6 K60 ["getText"]
      159 CALL                             R16 3 1
      160 JUMPIF                           R16 ; [+5]
      161 LOADK                            R18 K58 ["General"]
      162 LOADK                            R19 K61 ["ImageReview"]
      163 NAMECALL                         R16 R6 K60 ["getText"]
      165 CALL                             R16 3 1
      166 SETTABLEKS                       R16 R15 K50 ["Text"]
      168 CALL                             R13 2 -1
      169 CALL                             R11 -1 1
      170 SETTABLEKS                       R11 R10 K25 ["InfoText"]
      172 GETUPVAL                         R11 0
      173 GETTABLEKS                       R11 R11 K9 ["createElement"]
      175 LOADK                            R12 K62 ["ImageButton"]
      176 NEWTABLE                         R13 16 0
      178 MOVE                             R14 R4
      179 JUMPIFNOT                        R14 ; [+1]
      180 NOT                              R14 R2
      181 SETTABLEKS                       R14 R13 K11 ["Visible"]
      183 LOADN                            R14 1
      184 SETTABLEKS                       R14 R13 K16 ["BackgroundTransparency"]
      186 GETIMPORT                        R14 K35 [UDim2.fromScale]
      188 LOADN                            R15 1
      189 LOADK                            R16 K63 [1.5]
      190 CALL                             R14 2 1
      191 SETTABLEKS                       R14 R13 K15 ["Size"]
      193 GETIMPORT                        R14 K57 [Vector2.new]
      195 LOADN                            R15 0
      196 LOADN                            R16 1
      197 CALL                             R14 2 1
      198 SETTABLEKS                       R14 R13 K47 ["AnchorPoint"]
      200 GETIMPORT                        R14 K35 [UDim2.fromScale]
      202 LOADN                            R15 0
      203 LOADN                            R16 1
      204 CALL                             R14 2 1
      205 SETTABLEKS                       R14 R13 K46 ["Position"]
      207 GETUPVAL                         R14 2
      208 GETTABLEKS                       R14 R14 K64 ["GRADIENT_IMAGE"]
      210 SETTABLEKS                       R14 R13 K1 ["Image"]
      212 GETUPVAL                         R14 2
      213 GETTABLEKS                       R14 R14 K65 ["GRADIENT_RECT_SIZE"]
      215 SETTABLEKS                       R14 R13 K66 ["ImageRectSize"]
      217 GETUPVAL                         R14 2
      218 GETTABLEKS                       R14 R14 K52 ["BLACK"]
      220 SETTABLEKS                       R14 R13 K67 ["ImageColor3"]
      222 LOADN                            R14 4
      223 SETTABLEKS                       R14 R13 K48 ["ZIndex"]
      225 GETUPVAL                         R14 0
      226 GETTABLEKS                       R14 R14 K21 ["Event"]
      228 GETTABLEKS                       R14 R14 K68 ["Activated"]
      230 GETTABLEKS                       R15 R0 K0 ["props"]
      232 GETTABLEKS                       R15 R15 K69 ["OnClick"]
      234 SETTABLE                         R15 R13 R14
      235 DUPTABLE                         R14 K70 [{"Text"}]
      236 GETUPVAL                         R15 0
      237 GETTABLEKS                       R15 R15 K9 ["createElement"]
      239 LOADK                            R16 K36 ["TextLabel"]
      240 GETUPVAL                         R17 1
      241 GETTABLEKS                       R17 R17 K37 ["Dictionary"]
      243 GETTABLEKS                       R17 R17 K38 ["join"]
      245 GETTABLEKS                       R18 R5 K39 ["fontStyle"]
      247 GETTABLEKS                       R18 R18 K40 ["Normal"]
      249 DUPTABLE                         R19 K72 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["AnchorPoint"], ["Text"], ["TextColor3"], ["ZIndex"] = 5}]
      250 GETIMPORT                        R20 K55 [UDim2.new]
      252 LOADN                            R21 1
      253 LOADN                            R22 0
      254 LOADN                            R23 0
      255 LOADN                            R24 30
      256 CALL                             R20 4 1
      257 SETTABLEKS                       R20 R19 K15 ["Size"]
      259 GETIMPORT                        R20 K55 [UDim2.new]
      261 LOADN                            R21 0
      262 LOADN                            R22 0
      263 LOADN                            R23 1
      264 LOADN                            R24 -15
      265 CALL                             R20 4 1
      266 SETTABLEKS                       R20 R19 K46 ["Position"]
      268 GETIMPORT                        R20 K57 [Vector2.new]
      270 LOADN                            R21 0
      271 LOADN                            R22 1
      272 CALL                             R20 2 1
      273 SETTABLEKS                       R20 R19 K47 ["AnchorPoint"]
      275 LOADK                            R22 K58 ["General"]
      276 LOADK                            R23 K73 ["GameIconChange"]
      277 NAMECALL                         R20 R6 K60 ["getText"]
      279 CALL                             R20 3 1
      280 SETTABLEKS                       R20 R19 K50 ["Text"]
      282 GETUPVAL                         R21 3
      283 CALL                             R21 0 1
      284 JUMPIFNOT                        R21 ; [+4]
      285 GETUPVAL                         R20 2
      286 GETTABLEKS                       R20 R20 K53 ["WHITE"]
      288 JUMP                             ; [+1]
      289 LOADNIL                          R20
      290 SETTABLEKS                       R20 R19 K45 ["TextColor3"]
      292 CALL                             R17 2 -1
      293 CALL                             R15 -1 1
      294 SETTABLEKS                       R15 R14 K50 ["Text"]
      296 CALL                             R11 3 1
      297 SETTABLEKS                       R11 R10 K26 ["Change"]
      299 CALL                             R7 3 -1
      300 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Roact"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Framework"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K8 ["Cryo"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R2 K9 ["ContextServices"]
       34 GETTABLEKS                       R5 R4 K10 ["withContext"]
       36 GETIMPORT                        R6 K4 [require]
       38 GETTABLEKS                       R7 R0 K11 ["Src"]
       40 GETTABLEKS                       R7 R7 K12 ["Util"]
       42 GETTABLEKS                       R7 R7 K13 ["DEPRECATED_Constants"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K4 [require]
       47 GETTABLEKS                       R8 R0 K11 ["Src"]
       49 GETTABLEKS                       R8 R8 K14 ["Flags"]
       51 GETTABLEKS                       R8 R8 K15 ["getFFlagGameSettingsFixIconChangeTextContrast"]
       53 CALL                             R7 1 1
       54 GETTABLEKS                       R8 R1 K16 ["PureComponent"]
       56 LOADK                            R10 K17 ["UploadableIcon"]
       57 NAMECALL                         R8 R8 K18 ["extend"]
       59 CALL                             R8 2 1
       60 DUPCLOSURE                       R9 K19 [PROTO_0]
       61 SETTABLEKS                       R9 R8 K20 ["init"]
       63 DUPCLOSURE                       R9 K21 [PROTO_1]
       64 SETTABLEKS                       R9 R8 K22 ["mouseHoverChanged"]
       66 DUPCLOSURE                       R9 K23 [PROTO_4]
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R7
       71 SETTABLEKS                       R9 R8 K24 ["render"]
       73 MOVE                             R9 R5
       74 DUPTABLE                         R10 K28 [{"Stylizer", "Localization", "Mouse"}]
       75 GETTABLEKS                       R11 R4 K25 ["Stylizer"]
       77 SETTABLEKS                       R11 R10 K25 ["Stylizer"]
       79 GETTABLEKS                       R11 R4 K26 ["Localization"]
       81 SETTABLEKS                       R11 R10 K26 ["Localization"]
       83 GETTABLEKS                       R11 R4 K27 ["Mouse"]
       85 SETTABLEKS                       R11 R10 K27 ["Mouse"]
       87 CALL                             R9 1 1
       88 MOVE                             R10 R8
       89 CALL                             R9 1 1
       90 MOVE                             R8 R9
       91 RETURN                           R8 1
