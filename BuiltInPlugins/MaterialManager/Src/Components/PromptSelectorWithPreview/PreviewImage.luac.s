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
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["onPromptSelectionHover"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["onPromptSelectionHoverEnd"]
       11 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R2 K2 ["PromptSelectorWithPreview"]
        6 GETTABLEKS                       R3 R1 K3 ["Localization"]
        8 GETTABLEKS                       R4 R0 K4 ["state"]
       10 GETTABLEKS                       R5 R1 K5 ["ImageId"]
       12 JUMPIFNOT                        R5 ; [+6]
       13 GETTABLEKS                       R6 R1 K5 ["ImageId"]
       15 JUMPIFNOTEQKS                    R6 K6 [""] ; [+2]
       17 LOADB                            R5 0 +1
       18 LOADB                            R5 1
       19 JUMPIFNOT                        R5 ; [+5]
       20 GETTABLEKS                       R7 R4 K7 ["promptSelectionHovered"]
       22 JUMPIFNOT                        R7 ; [+2]
       23 LOADB                            R6 1
       24 JUMP                             ; [+1]
       25 LOADB                            R6 0
       26 GETUPVAL                         R7 0
       27 GETTABLEKS                       R7 R7 K8 ["createElement"]
       29 LOADK                            R8 K9 ["ImageLabel"]
       30 NEWTABLE                         R9 8 0
       32 LOADN                            R10 1
       33 SETTABLEKS                       R10 R9 K10 ["ZIndex"]
       35 GETIMPORT                        R10 K13 [UDim2.fromOffset]
       37 GETTABLEKS                       R11 R2 K14 ["PreviewSize"]
       39 GETTABLEKS                       R12 R2 K14 ["PreviewSize"]
       41 CALL                             R10 2 1
       42 SETTABLEKS                       R10 R9 K15 ["Size"]
       44 LOADK                            R10 K6 [""]
       45 SETTABLEKS                       R10 R9 K16 ["Image"]
       47 GETUPVAL                         R10 0
       48 GETTABLEKS                       R10 R10 K17 ["Event"]
       50 GETTABLEKS                       R10 R10 K18 ["MouseEnter"]
       52 GETTABLEKS                       R11 R0 K19 ["onPromptSelectionHover"]
       54 SETTABLE                         R11 R9 R10
       55 GETUPVAL                         R10 0
       56 GETTABLEKS                       R10 R10 K17 ["Event"]
       58 GETTABLEKS                       R10 R10 K20 ["MouseLeave"]
       60 GETTABLEKS                       R11 R0 K21 ["onPromptSelectionHoverEnd"]
       62 SETTABLE                         R11 R9 R10
       63 DUPTABLE                         R10 K25 [{"PreviewNoImageSign", "PreviewContentContainer", "Toolbar"}]
       64 NOT                              R11 R5
       65 JUMPIFNOT                        R11 ; [+52]
       66 GETUPVAL                         R11 0
       67 GETTABLEKS                       R11 R11 K8 ["createElement"]
       69 LOADK                            R12 K26 ["Frame"]
       70 DUPTABLE                         R13 K29 [{["ZIndex"] = 2, ["Size"], ["BackgroundColor3"]}]
       71 GETIMPORT                        R14 K31 [UDim2.fromScale]
       73 LOADN                            R15 1
       74 LOADN                            R16 1
       75 CALL                             R14 2 1
       76 SETTABLEKS                       R14 R13 K15 ["Size"]
       78 GETTABLEKS                       R14 R2 K32 ["ImportImageBackground"]
       80 SETTABLEKS                       R14 R13 K28 ["BackgroundColor3"]
       82 DUPTABLE                         R14 K34 [{"NoImageText"}]
       83 GETUPVAL                         R15 0
       84 GETTABLEKS                       R15 R15 K8 ["createElement"]
       86 GETUPVAL                         R16 1
       87 DUPTABLE                         R17 K41 [{["Size"], ["TextXAlignment"], ["TextSize"], ["Text"], ["TextWrapped"] = True, ["TextColor"]}]
       88 GETIMPORT                        R18 K31 [UDim2.fromScale]
       90 LOADN                            R19 1
       91 LOADN                            R20 1
       92 CALL                             R18 2 1
       93 SETTABLEKS                       R18 R17 K15 ["Size"]
       95 GETIMPORT                        R18 K44 [Enum.TextXAlignment.Center]
       97 SETTABLEKS                       R18 R17 K35 ["TextXAlignment"]
       99 GETTABLEKS                       R18 R2 K45 ["TextHeight"]
      101 SETTABLEKS                       R18 R17 K36 ["TextSize"]
      103 LOADK                            R20 K46 ["CreateDialog"]
      104 LOADK                            R21 K47 ["NoImageSelected"]
      105 NAMECALL                         R18 R3 K48 ["getText"]
      107 CALL                             R18 3 1
      108 SETTABLEKS                       R18 R17 K37 ["Text"]
      110 GETTABLEKS                       R18 R2 K49 ["ButtonIconColor"]
      112 SETTABLEKS                       R18 R17 K40 ["TextColor"]
      114 CALL                             R15 2 1
      115 SETTABLEKS                       R15 R14 K33 ["NoImageText"]
      117 CALL                             R11 3 1
      118 SETTABLEKS                       R11 R10 K22 ["PreviewNoImageSign"]
      120 MOVE                             R11 R5
      121 JUMPIFNOT                        R11 ; [+59]
      122 GETUPVAL                         R11 0
      123 GETTABLEKS                       R11 R11 K8 ["createElement"]
      125 LOADK                            R12 K26 ["Frame"]
      126 DUPTABLE                         R13 K50 [{["ZIndex"] = 2, ["Size"]}]
      127 GETIMPORT                        R14 K31 [UDim2.fromScale]
      129 LOADN                            R15 1
      130 LOADN                            R16 1
      131 CALL                             R14 2 1
      132 SETTABLEKS                       R14 R13 K15 ["Size"]
      134 DUPTABLE                         R14 K52 [{"PreviewContent"}]
      135 GETTABLEKS                       R16 R1 K53 ["IsTempId"]
      137 JUMPIFNOTEQKB                    R16 TRUE ; [+23]
      139 GETUPVAL                         R15 0
      140 GETTABLEKS                       R15 R15 K8 ["createElement"]
      142 GETUPVAL                         R16 2
      143 DUPTABLE                         R17 K57 [{["BackgroundTransparency"] = 1, ["Size"], ["Image"], ["ScaleType"]}]
      144 GETIMPORT                        R18 K31 [UDim2.fromScale]
      146 LOADN                            R19 1
      147 LOADN                            R20 1
      148 CALL                             R18 2 1
      149 SETTABLEKS                       R18 R17 K15 ["Size"]
      151 GETTABLEKS                       R18 R1 K5 ["ImageId"]
      153 SETTABLEKS                       R18 R17 K16 ["Image"]
      155 GETIMPORT                        R18 K59 [Enum.ScaleType.Fit]
      157 SETTABLEKS                       R18 R17 K56 ["ScaleType"]
      159 CALL                             R15 2 1
      160 JUMP                             ; [+17]
      161 GETUPVAL                         R15 0
      162 GETTABLEKS                       R15 R15 K8 ["createElement"]
      164 GETUPVAL                         R16 3
      165 DUPTABLE                         R17 K60 [{"Size", "Image"}]
      166 GETIMPORT                        R18 K31 [UDim2.fromScale]
      168 LOADN                            R19 1
      169 LOADN                            R20 1
      170 CALL                             R18 2 1
      171 SETTABLEKS                       R18 R17 K15 ["Size"]
      173 GETTABLEKS                       R18 R1 K5 ["ImageId"]
      175 SETTABLEKS                       R18 R17 K16 ["Image"]
      177 CALL                             R15 2 1
      178 SETTABLEKS                       R15 R14 K51 ["PreviewContent"]
      180 CALL                             R11 3 1
      181 SETTABLEKS                       R11 R10 K23 ["PreviewContentContainer"]
      183 GETTABLEKS                       R12 R1 K53 ["IsTempId"]
      185 JUMPIFNOTEQKB                    R12 FALSE ; [+99]
      187 GETUPVAL                         R11 0
      188 GETTABLEKS                       R11 R11 K8 ["createElement"]
      190 LOADK                            R12 K26 ["Frame"]
      191 DUPTABLE                         R13 K67 [{["ZIndex"] = 3, ["AnchorPoint"], ["Position"], ["Size"], ["Visible"], ["BackgroundTransparency"], ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
      192 GETIMPORT                        R14 K70 [Vector2.new]
      194 LOADN                            R15 0
      195 LOADN                            R16 1
      196 CALL                             R14 2 1
      197 SETTABLEKS                       R14 R13 K62 ["AnchorPoint"]
      199 GETIMPORT                        R14 K31 [UDim2.fromScale]
      201 LOADN                            R15 0
      202 LOADN                            R16 1
      203 CALL                             R14 2 1
      204 SETTABLEKS                       R14 R13 K63 ["Position"]
      206 GETIMPORT                        R14 K71 [UDim2.new]
      208 LOADN                            R15 1
      209 LOADN                            R16 0
      210 LOADN                            R17 0
      211 GETTABLEKS                       R18 R2 K72 ["ToolbarHeight"]
      213 CALL                             R14 4 1
      214 SETTABLEKS                       R14 R13 K15 ["Size"]
      216 SETTABLEKS                       R6 R13 K64 ["Visible"]
      218 GETTABLEKS                       R14 R2 K73 ["ToolbarTransparency"]
      220 SETTABLEKS                       R14 R13 K54 ["BackgroundTransparency"]
      222 GETTABLEKS                       R14 R2 K74 ["ToolbarBackgroundColor"]
      224 SETTABLEKS                       R14 R13 K28 ["BackgroundColor3"]
      226 DUPTABLE                         R14 K77 [{"ExpandPreview", "ClearButton"}]
      227 GETUPVAL                         R15 0
      228 GETTABLEKS                       R15 R15 K8 ["createElement"]
      230 GETUPVAL                         R16 4
      231 NEWTABLE                         R17 2 0
      233 GETTABLEKS                       R18 R2 K78 ["ExpandIcon"]
      235 SETTABLEKS                       R18 R17 K79 ["Icon"]
      237 GETUPVAL                         R18 0
      238 GETTABLEKS                       R18 R18 K17 ["Event"]
      240 GETTABLEKS                       R18 R18 K80 ["Activated"]
      242 GETTABLEKS                       R19 R1 K81 ["OpenExpandedPreview"]
      244 SETTABLE                         R19 R17 R18
      245 CALL                             R15 2 1
      246 SETTABLEKS                       R15 R14 K75 ["ExpandPreview"]
      248 GETUPVAL                         R15 0
      249 GETTABLEKS                       R15 R15 K8 ["createElement"]
      251 GETUPVAL                         R16 4
      252 NEWTABLE                         R17 4 0
      254 GETIMPORT                        R18 K70 [Vector2.new]
      256 LOADN                            R19 1
      257 LOADN                            R20 0
      258 CALL                             R18 2 1
      259 SETTABLEKS                       R18 R17 K62 ["AnchorPoint"]
      261 GETIMPORT                        R18 K31 [UDim2.fromScale]
      263 LOADN                            R19 1
      264 LOADN                            R20 0
      265 CALL                             R18 2 1
      266 SETTABLEKS                       R18 R17 K63 ["Position"]
      268 GETTABLEKS                       R18 R2 K82 ["ClearIcon"]
      270 SETTABLEKS                       R18 R17 K79 ["Icon"]
      272 GETUPVAL                         R18 0
      273 GETTABLEKS                       R18 R18 K17 ["Event"]
      275 GETTABLEKS                       R18 R18 K80 ["Activated"]
      277 GETTABLEKS                       R19 R1 K83 ["ClearSelection"]
      279 SETTABLE                         R19 R17 R18
      280 CALL                             R15 2 1
      281 SETTABLEKS                       R15 R14 K76 ["ClearButton"]
      283 CALL                             R11 3 1
      284 JUMP                             ; [+1]
      285 LOADNIL                          R11
      286 SETTABLEKS                       R11 R10 K24 ["Toolbar"]
      288 CALL                             R7 3 -1
      289 RETURN                           R7 -1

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
       25 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       27 GETTABLEKS                       R4 R3 K9 ["Localization"]
       29 GETTABLEKS                       R5 R3 K10 ["withContext"]
       31 GETTABLEKS                       R6 R2 K11 ["Style"]
       33 GETTABLEKS                       R6 R6 K12 ["Stylizer"]
       35 GETTABLEKS                       R7 R2 K13 ["UI"]
       37 GETTABLEKS                       R8 R7 K14 ["Image"]
       39 GETTABLEKS                       R9 R7 K15 ["TextLabel"]
       41 GETTABLEKS                       R10 R0 K16 ["Src"]
       43 GETTABLEKS                       R10 R10 K17 ["Components"]
       45 GETIMPORT                        R11 K4 [require]
       47 GETTABLEKS                       R12 R10 K18 ["PromptSelectorWithPreview"]
       49 GETTABLEKS                       R12 R12 K19 ["PreviewToolbarButton"]
       51 CALL                             R11 1 1
       52 GETIMPORT                        R12 K4 [require]
       54 GETTABLEKS                       R13 R0 K16 ["Src"]
       56 GETTABLEKS                       R13 R13 K17 ["Components"]
       58 GETTABLEKS                       R13 R13 K20 ["LoadingImage"]
       60 CALL                             R12 1 1
       61 GETTABLEKS                       R13 R1 K21 ["PureComponent"]
       63 LOADK                            R15 K22 ["PreviewImage"]
       64 NAMECALL                         R13 R13 K23 ["extend"]
       66 CALL                             R13 2 1
       67 DUPCLOSURE                       R14 K24 [PROTO_2]
       68 SETTABLEKS                       R14 R13 K25 ["init"]
       70 DUPCLOSURE                       R14 K26 [PROTO_3]
       71 CAPTURE                          VAL R1
       72 CAPTURE                          VAL R9
       73 CAPTURE                          VAL R12
       74 CAPTURE                          VAL R8
       75 CAPTURE                          VAL R11
       76 SETTABLEKS                       R14 R13 K27 ["render"]
       78 MOVE                             R14 R5
       79 DUPTABLE                         R15 K28 [{"Stylizer", "Localization"}]
       80 SETTABLEKS                       R6 R15 K12 ["Stylizer"]
       82 SETTABLEKS                       R4 R15 K9 ["Localization"]
       84 CALL                             R14 1 1
       85 MOVE                             R15 R13
       86 CALL                             R14 1 1
       87 MOVE                             R13 R14
       88 RETURN                           R13 1
