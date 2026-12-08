PROTO_0:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETTABLEKS                       R3 R2 K1 ["Mouse"]
        5 LOADK                            R5 K2 ["SizeAll"]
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
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["DragMove"]
        8 DUPTABLE                         R1 K4 [{"index", "thumbnailId"}]
        9 GETUPVAL                         R2 2
       10 SETTABLEKS                       R2 R1 K2 ["index"]
       12 GETUPVAL                         R2 3
       13 SETTABLEKS                       R2 R1 K3 ["thumbnailId"]
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["StartDragging"]
        3 DUPTABLE                         R1 K3 [{"index", "thumbnailId"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["index"]
        7 GETUPVAL                         R2 2
        8 SETTABLEKS                       R2 R1 K2 ["thumbnailId"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PromptPreviewThumbnail"]
        3 DUPTABLE                         R1 K5 [{"index", "thumbnailId", "videoHash", "image"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["index"]
        7 GETUPVAL                         R2 2
        8 SETTABLEKS                       R2 R1 K2 ["thumbnailId"]
       10 GETUPVAL                         R2 3
       11 SETTABLEKS                       R2 R1 K3 ["videoHash"]
       13 GETUPVAL                         R2 4
       14 SETTABLEKS                       R2 R1 K4 ["image"]
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PromptDeleteThumbnail"]
        3 DUPTABLE                         R1 K2 [{"thumbnailId"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["thumbnailId"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Theme"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["VideoHash"]
        8 GETTABLEKS                       R5 R1 K4 ["VideoTitle"]
       10 GETTABLEKS                       R7 R1 K6 ["InReview"]
       12 ORK                              R6 R7 K5 [False]
       13 GETTABLEKS                       R8 R1 K7 ["IsModerated"]
       15 ORK                              R7 R8 K5 [False]
       16 GETTABLEKS                       R9 R1 K8 ["Preview"]
       18 ORK                              R8 R9 K5 [False]
       19 GETTABLEKS                       R9 R0 K9 ["state"]
       21 GETTABLEKS                       R9 R9 K10 ["Hovering"]
       23 GETTABLEKS                       R11 R1 K12 ["LayoutOrder"]
       25 ORK                              R10 R11 K11 [1]
       26 GETTABLEKS                       R11 R1 K13 ["Id"]
       28 GETTABLEKS                       R12 R1 K14 ["HoverBarEnabled"]
       30 JUMPIFNOT                        R7 ; [+3]
       31 GETTABLEKS                       R13 R2 K15 ["ModeratedImage"]
       33 JUMP                             ; [+7]
       34 JUMPIFEQKNIL                     R4 ; [+4]
       36 GETTABLEKS                       R13 R2 K16 ["VideoPlaceholder"]
       38 JUMP                             ; [+2]
       39 GETTABLEKS                       R13 R1 K17 ["Image"]
       41 JUMPIFNOT                        R7 ; [+7]
       42 GETUPVAL                         R16 0
       43 LOADK                            R17 K18 ["MultiImagePicker"]
       44 LOADK                            R18 K19 ["ImageModerated"]
       45 NAMECALL                         R14 R3 K20 ["getProjectText"]
       47 CALL                             R14 4 1
       48 JUMP                             ; [+17]
       49 JUMPIFNOT                        R8 ; [+7]
       50 GETUPVAL                         R16 0
       51 LOADK                            R17 K18 ["MultiImagePicker"]
       52 LOADK                            R18 K21 ["ImagePreview"]
       53 NAMECALL                         R14 R3 K20 ["getProjectText"]
       55 CALL                             R14 4 1
       56 JUMP                             ; [+9]
       57 JUMPIFNOT                        R6 ; [+7]
       58 GETUPVAL                         R16 0
       59 LOADK                            R17 K18 ["MultiImagePicker"]
       60 LOADK                            R18 K22 ["ImageReview"]
       61 NAMECALL                         R14 R3 K20 ["getProjectText"]
       63 CALL                             R14 4 1
       64 JUMP                             ; [+1]
       65 LOADNIL                          R14
       66 GETUPVAL                         R15 1
       67 GETTABLEKS                       R15 R15 K23 ["createElement"]
       69 LOADK                            R16 K24 ["ImageButton"]
       70 NEWTABLE                         R17 16 0
       72 GETIMPORT                        R18 K27 [UDim2.fromScale]
       74 LOADN                            R19 1
       75 LOADN                            R20 1
       76 CALL                             R18 2 1
       77 SETTABLEKS                       R18 R17 K28 ["Size"]
       79 LOADN                            R18 1
       80 SETTABLEKS                       R18 R17 K29 ["BackgroundTransparency"]
       82 SETTABLEKS                       R10 R17 K12 ["LayoutOrder"]
       84 SETTABLEKS                       R13 R17 K17 ["Image"]
       86 JUMPIFEQKNIL                     R4 ; [+6]
       88 GETTABLEKS                       R18 R2 K30 ["Thumbnail"]
       90 GETTABLEKS                       R18 R18 K31 ["Background"]
       92 JUMPIF                           R18 ; [+1]
       93 LOADNIL                          R18
       94 SETTABLEKS                       R18 R17 K32 ["ImageColor3"]
       96 GETIMPORT                        R18 K36 [Enum.ScaleType.Fit]
       98 SETTABLEKS                       R18 R17 K34 ["ScaleType"]
      100 GETUPVAL                         R18 1
      101 GETTABLEKS                       R18 R18 K37 ["Ref"]
      103 GETTABLEKS                       R19 R0 K38 ["buttonRef"]
      105 SETTABLE                         R19 R17 R18
      106 GETUPVAL                         R18 1
      107 GETTABLEKS                       R18 R18 K39 ["Event"]
      109 GETTABLEKS                       R18 R18 K40 ["MouseEnter"]
      111 NEWCLOSURE                       R19 P0
      112 CAPTURE                          VAL R0
      113 CAPTURE                          VAL R1
      114 CAPTURE                          VAL R10
      115 CAPTURE                          VAL R11
      116 SETTABLE                         R19 R17 R18
      117 GETUPVAL                         R18 1
      118 GETTABLEKS                       R18 R18 K39 ["Event"]
      120 GETTABLEKS                       R18 R18 K41 ["MouseLeave"]
      122 NEWCLOSURE                       R19 P1
      123 CAPTURE                          VAL R0
      124 SETTABLE                         R19 R17 R18
      125 GETUPVAL                         R18 1
      126 GETTABLEKS                       R18 R18 K39 ["Event"]
      128 GETTABLEKS                       R18 R18 K42 ["MouseButton1Down"]
      130 NEWCLOSURE                       R19 P2
      131 CAPTURE                          VAL R1
      132 CAPTURE                          VAL R10
      133 CAPTURE                          VAL R11
      134 SETTABLE                         R19 R17 R18
      135 DUPTABLE                         R18 K46 [{"InfoText", "TitleFrame", "HoverBar"}]
      136 GETUPVAL                         R19 1
      137 GETTABLEKS                       R19 R19 K23 ["createElement"]
      139 LOADK                            R20 K47 ["TextLabel"]
      140 GETUPVAL                         R21 2
      141 GETTABLEKS                       R21 R21 K48 ["Dictionary"]
      143 GETTABLEKS                       R21 R21 K49 ["join"]
      145 GETTABLEKS                       R22 R2 K50 ["FontStyle"]
      147 GETTABLEKS                       R22 R22 K51 ["Normal"]
      149 DUPTABLE                         R23 K61 [{["Visible"], ["BackgroundTransparency"] = 0.3, ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["TextColor3"], ["Size"], ["Position"], ["AnchorPoint"], ["Text"]}]
      150 LOADB                            R24 0
      151 JUMPIFEQKNIL                     R14 ; [+3]
      153 AND                              R25 R12 R9
      154 NOT                              R24 R25
      155 SETTABLEKS                       R24 R23 K52 ["Visible"]
      157 GETTABLEKS                       R24 R2 K62 ["Colors"]
      159 GETTABLEKS                       R24 R24 K63 ["Black"]
      161 SETTABLEKS                       R24 R23 K56 ["BackgroundColor3"]
      163 GETTABLEKS                       R24 R2 K62 ["Colors"]
      165 GETTABLEKS                       R24 R24 K64 ["White"]
      167 SETTABLEKS                       R24 R23 K57 ["TextColor3"]
      169 GETIMPORT                        R24 K66 [UDim2.new]
      171 LOADN                            R25 1
      172 LOADN                            R26 0
      173 LOADN                            R27 0
      174 LOADN                            R28 30
      175 CALL                             R24 4 1
      176 SETTABLEKS                       R24 R23 K28 ["Size"]
      178 GETIMPORT                        R24 K27 [UDim2.fromScale]
      180 LOADN                            R25 0
      181 LOADN                            R26 1
      182 CALL                             R24 2 1
      183 SETTABLEKS                       R24 R23 K58 ["Position"]
      185 GETIMPORT                        R24 K68 [Vector2.new]
      187 LOADN                            R25 0
      188 LOADN                            R26 1
      189 CALL                             R24 2 1
      190 SETTABLEKS                       R24 R23 K59 ["AnchorPoint"]
      192 SETTABLEKS                       R14 R23 K60 ["Text"]
      194 CALL                             R21 2 -1
      195 CALL                             R19 -1 1
      196 SETTABLEKS                       R19 R18 K43 ["InfoText"]
      198 GETUPVAL                         R19 1
      199 GETTABLEKS                       R19 R19 K23 ["createElement"]
      201 LOADK                            R20 K69 ["Frame"]
      202 DUPTABLE                         R21 K70 [{["Visible"], ["BackgroundTransparency"] = 0.3, ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["Size"]}]
      203 JUMPIFNOTEQKNIL                  R5 ; [+2]
      205 LOADB                            R22 0 +1
      206 LOADB                            R22 1
      207 SETTABLEKS                       R22 R21 K52 ["Visible"]
      209 GETTABLEKS                       R22 R2 K62 ["Colors"]
      211 GETTABLEKS                       R22 R22 K63 ["Black"]
      213 SETTABLEKS                       R22 R21 K56 ["BackgroundColor3"]
      215 GETIMPORT                        R22 K66 [UDim2.new]
      217 LOADN                            R23 1
      218 LOADN                            R24 0
      219 LOADN                            R25 0
      220 LOADN                            R26 30
      221 CALL                             R22 4 1
      222 SETTABLEKS                       R22 R21 K28 ["Size"]
      224 DUPTABLE                         R22 K72 [{"TitleText"}]
      225 GETUPVAL                         R23 1
      226 GETTABLEKS                       R23 R23 K23 ["createElement"]
      228 LOADK                            R24 K47 ["TextLabel"]
      229 GETUPVAL                         R25 2
      230 GETTABLEKS                       R25 R25 K48 ["Dictionary"]
      232 GETTABLEKS                       R25 R25 K49 ["join"]
      234 GETTABLEKS                       R26 R2 K50 ["FontStyle"]
      236 GETTABLEKS                       R26 R26 K51 ["Normal"]
      238 DUPTABLE                         R27 K75 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["AnchorPoint"], ["Text"], ["TextTruncate"], ["TextXAlignment"]}]
      239 GETIMPORT                        R28 K66 [UDim2.new]
      241 LOADN                            R29 1
      242 LOADN                            R30 -20
      243 LOADN                            R31 1
      244 LOADN                            R32 0
      245 CALL                             R28 4 1
      246 SETTABLEKS                       R28 R27 K28 ["Size"]
      248 GETIMPORT                        R28 K27 [UDim2.fromScale]
      250 LOADK                            R29 K76 [0.5]
      251 LOADN                            R30 0
      252 CALL                             R28 2 1
      253 SETTABLEKS                       R28 R27 K58 ["Position"]
      255 GETIMPORT                        R28 K68 [Vector2.new]
      257 LOADK                            R29 K76 [0.5]
      258 LOADN                            R30 0
      259 CALL                             R28 2 1
      260 SETTABLEKS                       R28 R27 K59 ["AnchorPoint"]
      262 SETTABLEKS                       R5 R27 K60 ["Text"]
      264 GETIMPORT                        R28 K78 [Enum.TextTruncate.AtEnd]
      266 SETTABLEKS                       R28 R27 K73 ["TextTruncate"]
      268 GETIMPORT                        R28 K80 [Enum.TextXAlignment.Left]
      270 SETTABLEKS                       R28 R27 K74 ["TextXAlignment"]
      272 CALL                             R25 2 -1
      273 CALL                             R23 -1 1
      274 SETTABLEKS                       R23 R22 K71 ["TitleText"]
      276 CALL                             R19 3 1
      277 SETTABLEKS                       R19 R18 K44 ["TitleFrame"]
      279 GETUPVAL                         R19 1
      280 GETTABLEKS                       R19 R19 K23 ["createElement"]
      282 GETUPVAL                         R20 3
      283 DUPTABLE                         R21 K84 [{"Enabled", "PromptPreviewThumbnail", "PromptDeleteThumbnail", "Theme"}]
      284 AND                              R22 R12 R9
      285 SETTABLEKS                       R22 R21 K81 ["Enabled"]
      287 NEWCLOSURE                       R22 P3
      288 CAPTURE                          VAL R1
      289 CAPTURE                          VAL R10
      290 CAPTURE                          VAL R11
      291 CAPTURE                          VAL R4
      292 CAPTURE                          VAL R13
      293 SETTABLEKS                       R22 R21 K82 ["PromptPreviewThumbnail"]
      295 NEWCLOSURE                       R22 P4
      296 CAPTURE                          VAL R1
      297 CAPTURE                          VAL R11
      298 SETTABLEKS                       R22 R21 K83 ["PromptDeleteThumbnail"]
      300 SETTABLEKS                       R2 R21 K1 ["Theme"]
      302 CALL                             R19 2 1
      303 SETTABLEKS                       R19 R18 K45 ["HoverBar"]
      305 CALL                             R15 3 -1
      306 RETURN                           R15 -1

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
       18 GETTABLEKS                       R3 R0 K4 ["Parent"]
       20 GETTABLEKS                       R3 R3 K8 ["Cryo"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K6 [require]
       25 GETTABLEKS                       R4 R0 K9 ["ContextServices"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["withContext"]
       30 GETIMPORT                        R5 K6 [require]
       32 GETTABLEKS                       R6 R0 K11 ["Resources"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETIMPORT                        R7 K1 [script]
       39 GETTABLEKS                       R7 R7 K4 ["Parent"]
       41 GETTABLEKS                       R7 R7 K12 ["ThumbnailHoverBar"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K6 [require]
       46 GETIMPORT                        R8 K1 [script]
       48 GETTABLEKS                       R8 R8 K4 ["Parent"]
       50 GETTABLEKS                       R8 R8 K13 ["types"]
       52 CALL                             R7 1 1
       53 GETTABLEKS                       R8 R5 K14 ["LOCALIZATION_PROJECT_NAME"]
       55 GETTABLEKS                       R9 R1 K15 ["PureComponent"]
       57 LOADK                            R11 K16 ["Thumbnail"]
       58 NAMECALL                         R9 R9 K17 ["extend"]
       60 CALL                             R9 2 1
       61 DUPCLOSURE                       R10 K18 [PROTO_0]
       62 SETTABLEKS                       R10 R9 K19 ["init"]
       64 DUPCLOSURE                       R10 K20 [PROTO_1]
       65 SETTABLEKS                       R10 R9 K21 ["mouseHoverChanged"]
       67 DUPCLOSURE                       R10 K22 [PROTO_7]
       68 CAPTURE                          VAL R8
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R2
       71 CAPTURE                          VAL R6
       72 SETTABLEKS                       R10 R9 K23 ["render"]
       74 MOVE                             R10 R4
       75 DUPTABLE                         R11 K26 [{"Localization", "Mouse"}]
       76 GETTABLEKS                       R12 R3 K24 ["Localization"]
       78 SETTABLEKS                       R12 R11 K24 ["Localization"]
       80 GETTABLEKS                       R12 R3 K25 ["Mouse"]
       82 SETTABLEKS                       R12 R11 K25 ["Mouse"]
       84 CALL                             R10 1 1
       85 MOVE                             R11 R9
       86 CALL                             R10 1 1
       87 MOVE                             R9 R10
       88 RETURN                           R9 1
