PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["Order"]
        5 GETTABLEKS                       R2 R0 K2 ["StartThumbnailInfo"]
        7 JUMPIF                           R2 ; [+2]
        8 NEWTABLE                         R2 0 0
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K3 ["List"]
       13 GETTABLEKS                       R3 R3 K4 ["find"]
       15 MOVE                             R4 R1
       16 GETTABLEKS                       R5 R2 K5 ["thumbnailId"]
       18 CALL                             R3 2 1
       19 JUMPIFNOTEQKNIL                  R3 ; [+3]
       21 LOADNIL                          R4
       22 RETURN                           R4 1
       23 GETUPVAL                         R4 0
       24 GETTABLEKS                       R4 R4 K6 ["state"]
       26 GETTABLEKS                       R4 R4 K7 ["IndexOffset"]
       28 ADD                              R8 R3 R4
       29 SUBK                             R7 R8 K8 [1]
       30 LENGTH                           R8 R1
       31 MOD                              R6 R7 R8
       32 ADDK                             R5 R6 K8 [1]
       33 RETURN                           R5 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["IndexOffset"]
        5 GETUPVAL                         R1 0
        6 DUPTABLE                         R3 K2 [{"IndexOffset"}]
        7 SUBK                             R4 R0 K3 [1]
        8 SETTABLEKS                       R4 R3 K1 ["IndexOffset"]
       10 NAMECALL                         R1 R1 K4 ["setState"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["IndexOffset"]
        5 GETUPVAL                         R1 0
        6 DUPTABLE                         R3 K2 [{"IndexOffset"}]
        7 ADDK                             R4 R0 K3 [1]
        8 SETTABLEKS                       R4 R3 K1 ["IndexOffset"]
       10 NAMECALL                         R1 R1 K4 ["setState"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R3 R2 K1 ["Thumbnails"]
        5 GETTABLEKS                       R4 R2 K2 ["Theme"]
        7 GETTABLEKS                       R4 R4 K3 ["PreviewThumbnailDialog"]
        9 GETTABLEKS                       R4 R4 K4 ["MaxAltTextLength"]
       11 GETTABLE                         R5 R3 R0
       12 GETUPVAL                         R6 0
       13 DUPTABLE                         R8 K7 [{"AltTexts", "Disabled"}]
       14 GETUPVAL                         R9 1
       15 GETUPVAL                         R10 0
       16 GETTABLEKS                       R10 R10 K8 ["state"]
       18 GETTABLEKS                       R10 R10 K5 ["AltTexts"]
       20 NEWTABLE                         R11 1 0
       22 GETTABLEKS                       R13 R5 K9 ["altText"]
       24 JUMPIFEQ                         R13 R1 ; [+3]
       26 MOVE                             R12 R1
       27 JUMP                             ; [+3]
       28 GETUPVAL                         R12 2
       29 GETTABLEKS                       R12 R12 K10 ["None"]
       31 SETTABLE                         R12 R11 R0
       32 CALL                             R9 2 1
       33 SETTABLEKS                       R9 R8 K5 ["AltTexts"]
       35 LENGTH                           R10 R1
       36 JUMPIFLT                         R4 R10 ; [+2]
       38 LOADB                            R9 0 +1
       39 LOADB                            R9 1
       40 SETTABLEKS                       R9 R8 K6 ["Disabled"]
       42 NAMECALL                         R6 R6 K11 ["setState"]
       44 CALL                             R6 2 0
       45 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["StyleModifier"]
        5 JUMPIFNOTEQKNIL                  R0 ; [+11]
        7 GETUPVAL                         R0 0
        8 DUPTABLE                         R2 K2 [{"StyleModifier"}]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K3 ["Hover"]
       12 SETTABLEKS                       R3 R2 K1 ["StyleModifier"]
       14 NAMECALL                         R0 R0 K4 ["setState"]
       16 CALL                             R0 2 0
       17 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["StyleModifier"]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K2 ["Hover"]
        8 JUMPIFNOTEQ                      R0 R1 ; [+11]
       10 GETUPVAL                         R0 0
       11 DUPTABLE                         R2 K3 [{"StyleModifier"}]
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K4 ["None"]
       15 SETTABLEKS                       R3 R2 K1 ["StyleModifier"]
       17 NAMECALL                         R0 R0 K5 ["setState"]
       19 CALL                             R0 2 0
       20 RETURN                           R0 0

PROTO_6:
        0 DUPTABLE                         R1 K7 [{[1] = , ["IndexOffset"] = 0, ["Hovering"] = False, ["AltTexts"]}]
        1 NEWTABLE                         R2 0 0
        3 SETTABLEKS                       R2 R1 K6 ["AltTexts"]
        5 SETTABLEKS                       R1 R0 K8 ["state"]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U0
       10 SETTABLEKS                       R1 R0 K9 ["getCurrentIndex"]
       12 NEWCLOSURE                       R1 P1
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R1 R0 K10 ["moveLeft"]
       16 NEWCLOSURE                       R1 P2
       17 CAPTURE                          VAL R0
       18 SETTABLEKS                       R1 R0 K11 ["moveRight"]
       20 NEWCLOSURE                       R1 P3
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          UPVAL U0
       24 SETTABLEKS                       R1 R0 K12 ["altTextChanged"]
       26 NEWCLOSURE                       R1 P4
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U2
       29 SETTABLEKS                       R1 R0 K13 ["onMouseEnter"]
       31 NEWCLOSURE                       R1 P5
       32 CAPTURE                          VAL R0
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U3
       35 SETTABLEKS                       R1 R0 K14 ["onMouseLeave"]
       37 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R4 K1 [{"Hovering"}]
        1 SETTABLEKS                       R1 R4 K0 ["Hovering"]
        3 NAMECALL                         R2 R0 K2 ["setState"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R1 K1 ["StartThumbnailInfo"]
        4 JUMPIFEQKNIL                     R3 ; [+13]
        6 GETTABLEKS                       R3 R2 K1 ["StartThumbnailInfo"]
        8 JUMPIFNOTEQKNIL                  R3 ; [+9]
       10 DUPTABLE                         R5 K5 [{["IndexOffset"] = 0, ["AltTexts"]}]
       11 NEWTABLE                         R6 0 0
       13 SETTABLEKS                       R6 R5 K4 ["AltTexts"]
       15 NAMECALL                         R3 R0 K6 ["setState"]
       17 CALL                             R3 2 0
       18 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 1
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getYoutubeWatchUrl"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["open"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["altTextChanged"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["UpdateAltTexts"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K1 ["OnClose"]
        8 CALL                             R0 0 0
        9 RETURN                           R0 0

PROTO_14:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["UpdateAltTexts"]
        4 GETUPVAL                         R2 1
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["OnClose"]
        9 CALL                             R1 0 0
       10 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Thumbnails"]
        4 GETTABLEKS                       R3 R1 K2 ["Order"]
        6 GETTABLEKS                       R4 R1 K3 ["IsVideoAllowed"]
        8 GETTABLEKS                       R5 R1 K4 ["AltTextError"]
       10 JUMPIF                           R5 ; [+2]
       11 NEWTABLE                         R5 0 0
       13 GETTABLEKS                       R6 R0 K5 ["state"]
       15 GETTABLEKS                       R6 R6 K6 ["AltTexts"]
       17 GETTABLEKS                       R7 R0 K5 ["state"]
       19 GETTABLEKS                       R7 R7 K7 ["Hovering"]
       21 GETTABLEKS                       R8 R0 K5 ["state"]
       23 GETTABLEKS                       R8 R8 K8 ["Disabled"]
       25 GETTABLEKS                       R9 R0 K9 ["getCurrentIndex"]
       27 CALL                             R9 0 1
       28 JUMPIFNOTEQKNIL                  R9 ; [+3]
       30 LOADNIL                          R10
       31 RETURN                           R10 1
       32 GETTABLE                         R10 R3 R9
       33 GETTABLE                         R11 R2 R10
       34 GETTABLEKS                       R12 R11 K10 ["videoHash"]
       36 GETTABLEKS                       R13 R11 K11 ["videoTitle"]
       38 GETTABLEKS                       R14 R11 K12 ["imageId"]
       40 GETTABLEKS                       R15 R11 K13 ["tempId"]
       42 GETTABLE                         R16 R6 R10
       43 JUMPIFEQKNIL                     R16 ; [+3]
       45 MOVE                             R17 R16
       46 JUMP                             ; [+3]
       47 GETTABLEKS                       R18 R11 K15 ["altText"]
       49 ORK                              R17 R18 K14 [""]
       50 GETTABLEKS                       R19 R5 K16 ["ThumbnailId"]
       52 JUMPIFNOTEQ                      R19 R10 ; [+4]
       54 GETTABLEKS                       R18 R5 K17 ["ErrorMessage"]
       56 JUMP                             ; [+1]
       57 LOADNIL                          R18
       58 MOVE                             R19 R7
       59 JUMPIFNOT                        R19 ; [+6]
       60 LENGTH                           R20 R3
       61 LOADN                            R21 1
       62 JUMPIFLT                         R21 R20 ; [+2]
       64 LOADB                            R19 0 +1
       65 LOADB                            R19 1
       66 LOADNIL                          R20
       67 JUMPIFNOT                        R15 ; [+2]
       68 MOVE                             R20 R15
       69 JUMP                             ; [+4]
       70 JUMPIFNOT                        R14 ; [+3]
       71 LOADK                            R21 K18 ["rbxassetid://"]
       72 MOVE                             R22 R14
       73 CONCAT                           R20 R21 R22
       74 GETTABLEKS                       R21 R1 K19 ["Theme"]
       76 GETTABLEKS                       R23 R11 K20 ["isModerated"]
       78 JUMPIFNOT                        R23 ; [+3]
       79 GETTABLEKS                       R22 R21 K21 ["ModeratedImage"]
       81 JUMP                             ; [+6]
       82 JUMPIFEQKNIL                     R12 ; [+4]
       84 GETTABLEKS                       R22 R21 K22 ["VideoPlaceholder"]
       86 JUMP                             ; [+1]
       87 MOVE                             R22 R20
       88 GETTABLEKS                       R23 R21 K23 ["PreviewThumbnailDialog"]
       90 GETTABLEKS                       R24 R23 K24 ["TooltipIcon"]
       92 GETTABLEKS                       R25 R1 K25 ["Localization"]
       94 GETTABLEKS                       R29 R23 K26 ["Height"]
       96 GETTABLEKS                       R30 R23 K27 ["Size"]
       98 GETTABLEKS                       R30 R30 K28 ["Y"]
      100 GETTABLEKS                       R30 R30 K29 ["Offset"]
      102 SUB                              R28 R29 R30
      103 GETTABLEKS                       R29 R21 K30 ["FontStyle"]
      105 GETTABLEKS                       R29 R29 K31 ["Normal"]
      107 GETTABLEKS                       R29 R29 K32 ["TextSize"]
      109 SUB                              R27 R28 R29
      110 GETTABLEKS                       R28 R23 K33 ["AltTextInputHeight"]
      112 SUB                              R26 R27 R28
      113 GETTABLEKS                       R27 R23 K34 ["ButtonPadding"]
      115 GETTABLEKS                       R28 R23 K35 ["ImagePadding"]
      117 GETUPVAL                         R29 0
      118 GETTABLEKS                       R29 R29 K36 ["createElement"]
      120 LOADK                            R30 K37 ["ImageLabel"]
      121 NEWTABLE                         R31 8 0
      123 GETTABLEKS                       R32 R23 K27 ["Size"]
      125 SETTABLEKS                       R32 R31 K27 ["Size"]
      127 LOADN                            R32 1
      128 SETTABLEKS                       R32 R31 K38 ["BackgroundTransparency"]
      130 SETTABLEKS                       R22 R31 K39 ["Image"]
      132 JUMPIFEQKNIL                     R12 ; [+6]
      134 GETTABLEKS                       R32 R21 K40 ["Thumbnail"]
      136 GETTABLEKS                       R32 R32 K41 ["Background"]
      138 JUMPIF                           R32 ; [+1]
      139 LOADNIL                          R32
      140 SETTABLEKS                       R32 R31 K42 ["ImageColor3"]
      142 GETIMPORT                        R32 K46 [Enum.ScaleType.Fit]
      144 SETTABLEKS                       R32 R31 K44 ["ScaleType"]
      146 LOADN                            R32 1
      147 SETTABLEKS                       R32 R31 K47 ["LayoutOrder"]
      149 GETUPVAL                         R32 0
      150 GETTABLEKS                       R32 R32 K48 ["Event"]
      152 GETTABLEKS                       R32 R32 K49 ["MouseEnter"]
      154 NEWCLOSURE                       R33 P0
      155 CAPTURE                          VAL R0
      156 SETTABLE                         R33 R31 R32
      157 GETUPVAL                         R32 0
      158 GETTABLEKS                       R32 R32 K48 ["Event"]
      160 GETTABLEKS                       R32 R32 K50 ["MouseLeave"]
      162 NEWCLOSURE                       R33 P1
      163 CAPTURE                          VAL R0
      164 SETTABLE                         R33 R31 R32
      165 DUPTABLE                         R32 K56 [{"Padding", "LeftButton", "RightButton", "TitleFrame", "VideoWarning"}]
      166 GETUPVAL                         R33 0
      167 GETTABLEKS                       R33 R33 K36 ["createElement"]
      169 LOADK                            R34 K57 ["UIPadding"]
      170 DUPTABLE                         R35 K62 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      171 SETTABLEKS                       R27 R35 K58 ["PaddingTop"]
      173 SETTABLEKS                       R27 R35 K59 ["PaddingBottom"]
      175 SETTABLEKS                       R27 R35 K60 ["PaddingLeft"]
      177 SETTABLEKS                       R27 R35 K61 ["PaddingRight"]
      179 CALL                             R33 2 1
      180 SETTABLEKS                       R33 R32 K51 ["Padding"]
      182 MOVE                             R33 R19
      183 JUMPIFNOT                        R33 ; [+28]
      184 GETUPVAL                         R33 0
      185 GETTABLEKS                       R33 R33 K36 ["createElement"]
      187 GETUPVAL                         R34 1
      188 DUPTABLE                         R35 K68 [{["AnchorPoint"], ["Disabled"], ["Flipped"] = True, ["OnClick"], ["Position"], ["Theme"]}]
      189 GETIMPORT                        R36 K71 [Vector2.new]
      191 LOADN                            R37 0
      192 LOADK                            R38 K72 [0.5]
      193 CALL                             R36 2 1
      194 SETTABLEKS                       R36 R35 K63 ["AnchorPoint"]
      196 SETTABLEKS                       R8 R35 K8 ["Disabled"]
      198 GETTABLEKS                       R36 R0 K73 ["moveLeft"]
      200 SETTABLEKS                       R36 R35 K66 ["OnClick"]
      202 GETIMPORT                        R36 K76 [UDim2.fromScale]
      204 LOADN                            R37 0
      205 LOADK                            R38 K72 [0.5]
      206 CALL                             R36 2 1
      207 SETTABLEKS                       R36 R35 K67 ["Position"]
      209 SETTABLEKS                       R21 R35 K19 ["Theme"]
      211 CALL                             R33 2 1
      212 SETTABLEKS                       R33 R32 K52 ["LeftButton"]
      214 MOVE                             R33 R19
      215 JUMPIFNOT                        R33 ; [+28]
      216 GETUPVAL                         R33 0
      217 GETTABLEKS                       R33 R33 K36 ["createElement"]
      219 GETUPVAL                         R34 1
      220 DUPTABLE                         R35 K77 [{"AnchorPoint", "Disabled", "OnClick", "Position", "Theme"}]
      221 GETIMPORT                        R36 K71 [Vector2.new]
      223 LOADN                            R37 1
      224 LOADK                            R38 K72 [0.5]
      225 CALL                             R36 2 1
      226 SETTABLEKS                       R36 R35 K63 ["AnchorPoint"]
      228 SETTABLEKS                       R8 R35 K8 ["Disabled"]
      230 GETTABLEKS                       R36 R0 K78 ["moveRight"]
      232 SETTABLEKS                       R36 R35 K66 ["OnClick"]
      234 GETIMPORT                        R36 K76 [UDim2.fromScale]
      236 LOADN                            R37 1
      237 LOADK                            R38 K72 [0.5]
      238 CALL                             R36 2 1
      239 SETTABLEKS                       R36 R35 K67 ["Position"]
      241 SETTABLEKS                       R21 R35 K19 ["Theme"]
      243 CALL                             R33 2 1
      244 SETTABLEKS                       R33 R32 K53 ["RightButton"]
      246 GETUPVAL                         R33 0
      247 GETTABLEKS                       R33 R33 K36 ["createElement"]
      249 LOADK                            R34 K79 ["Frame"]
      250 DUPTABLE                         R35 K85 [{["Visible"], ["BackgroundTransparency"] = 0.3, ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["Size"]}]
      251 JUMPIFNOTEQKNIL                  R13 ; [+2]
      253 LOADB                            R36 0 +1
      254 LOADB                            R36 1
      255 SETTABLEKS                       R36 R35 K80 ["Visible"]
      257 GETTABLEKS                       R36 R21 K86 ["Colors"]
      259 GETTABLEKS                       R36 R36 K87 ["Black"]
      261 SETTABLEKS                       R36 R35 K84 ["BackgroundColor3"]
      263 GETIMPORT                        R36 K88 [UDim2.new]
      265 LOADN                            R37 1
      266 LOADN                            R38 0
      267 LOADN                            R39 0
      268 LOADN                            R40 30
      269 CALL                             R36 4 1
      270 SETTABLEKS                       R36 R35 K27 ["Size"]
      272 DUPTABLE                         R36 K90 [{"TitleText"}]
      273 GETUPVAL                         R37 0
      274 GETTABLEKS                       R37 R37 K36 ["createElement"]
      276 LOADK                            R38 K91 ["TextLabel"]
      277 GETUPVAL                         R39 2
      278 GETTABLEKS                       R40 R21 K30 ["FontStyle"]
      280 GETTABLEKS                       R40 R40 K31 ["Normal"]
      282 DUPTABLE                         R41 K96 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["AnchorPoint"], ["Text"], ["TextTruncate"], ["TextXAlignment"]}]
      283 GETIMPORT                        R42 K88 [UDim2.new]
      285 LOADN                            R43 1
      286 LOADN                            R44 -20
      287 LOADN                            R45 1
      288 LOADN                            R46 0
      289 CALL                             R42 4 1
      290 SETTABLEKS                       R42 R41 K27 ["Size"]
      292 GETIMPORT                        R42 K76 [UDim2.fromScale]
      294 LOADK                            R43 K72 [0.5]
      295 LOADN                            R44 0
      296 CALL                             R42 2 1
      297 SETTABLEKS                       R42 R41 K67 ["Position"]
      299 GETIMPORT                        R42 K71 [Vector2.new]
      301 LOADK                            R43 K72 [0.5]
      302 LOADN                            R44 0
      303 CALL                             R42 2 1
      304 SETTABLEKS                       R42 R41 K63 ["AnchorPoint"]
      306 SETTABLEKS                       R13 R41 K93 ["Text"]
      308 GETIMPORT                        R42 K98 [Enum.TextTruncate.AtEnd]
      310 SETTABLEKS                       R42 R41 K94 ["TextTruncate"]
      312 GETIMPORT                        R42 K100 [Enum.TextXAlignment.Left]
      314 SETTABLEKS                       R42 R41 K95 ["TextXAlignment"]
      316 CALL                             R39 2 -1
      317 CALL                             R37 -1 1
      318 SETTABLEKS                       R37 R36 K89 ["TitleText"]
      320 CALL                             R33 3 1
      321 SETTABLEKS                       R33 R32 K54 ["TitleFrame"]
      323 GETUPVAL                         R33 0
      324 GETTABLEKS                       R33 R33 K36 ["createElement"]
      326 LOADK                            R34 K79 ["Frame"]
      327 DUPTABLE                         R35 K101 [{["Visible"], ["BackgroundTransparency"] = 0.3, ["BorderSizePixel"] = 0, ["Size"], ["Position"], ["AnchorPoint"], ["BackgroundColor3"]}]
      328 JUMPIFNOTEQKNIL                  R12 ; [+2]
      330 LOADB                            R36 0 +1
      331 LOADB                            R36 1
      332 SETTABLEKS                       R36 R35 K80 ["Visible"]
      334 GETIMPORT                        R36 K103 [UDim2.fromOffset]
      336 LOADN                            R37 400
      337 LOADN                            R38 120
      338 CALL                             R36 2 1
      339 SETTABLEKS                       R36 R35 K27 ["Size"]
      341 GETIMPORT                        R36 K76 [UDim2.fromScale]
      343 LOADK                            R37 K72 [0.5]
      344 LOADK                            R38 K72 [0.5]
      345 CALL                             R36 2 1
      346 SETTABLEKS                       R36 R35 K67 ["Position"]
      348 GETIMPORT                        R36 K71 [Vector2.new]
      350 LOADK                            R37 K72 [0.5]
      351 LOADK                            R38 K72 [0.5]
      352 CALL                             R36 2 1
      353 SETTABLEKS                       R36 R35 K63 ["AnchorPoint"]
      355 GETTABLEKS                       R36 R21 K86 ["Colors"]
      357 GETTABLEKS                       R36 R36 K87 ["Black"]
      359 SETTABLEKS                       R36 R35 K84 ["BackgroundColor3"]
      361 DUPTABLE                         R36 K106 [{"Message", "Link"}]
      362 GETUPVAL                         R37 0
      363 GETTABLEKS                       R37 R37 K36 ["createElement"]
      365 LOADK                            R38 K91 ["TextLabel"]
      366 GETUPVAL                         R39 2
      367 GETTABLEKS                       R40 R21 K30 ["FontStyle"]
      369 GETTABLEKS                       R40 R40 K31 ["Normal"]
      371 DUPTABLE                         R41 K107 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"]}]
      372 GETIMPORT                        R42 K76 [UDim2.fromScale]
      374 LOADN                            R43 1
      375 JUMPIFNOT                        R4 ; [+2]
      376 LOADK                            R44 K72 [0.5]
      377 JUMP                             ; [+1]
      378 LOADN                            R44 1
      379 CALL                             R42 2 1
      380 SETTABLEKS                       R42 R41 K27 ["Size"]
      382 GETUPVAL                         R44 3
      383 LOADK                            R45 K108 ["MultiImagePicker"]
      384 LOADK                            R46 K109 ["PreviewDialogBody"]
      385 NAMECALL                         R42 R25 K110 ["getProjectText"]
      387 CALL                             R42 4 1
      388 SETTABLEKS                       R42 R41 K93 ["Text"]
      390 CALL                             R39 2 -1
      391 CALL                             R37 -1 1
      392 SETTABLEKS                       R37 R36 K104 ["Message"]
      394 JUMPIFNOT                        R4 ; [+62]
      395 GETUPVAL                         R37 0
      396 GETTABLEKS                       R37 R37 K36 ["createElement"]
      398 LOADK                            R38 K111 ["TextButton"]
      399 GETUPVAL                         R39 2
      400 GETTABLEKS                       R40 R21 K30 ["FontStyle"]
      402 GETTABLEKS                       R40 R40 K31 ["Normal"]
      404 NEWTABLE                         R41 8 0
      406 GETIMPORT                        R42 K76 [UDim2.fromScale]
      408 LOADN                            R43 1
      409 LOADK                            R44 K72 [0.5]
      410 CALL                             R42 2 1
      411 SETTABLEKS                       R42 R41 K27 ["Size"]
      413 GETIMPORT                        R42 K76 [UDim2.fromScale]
      415 LOADN                            R43 0
      416 LOADK                            R44 K72 [0.5]
      417 CALL                             R42 2 1
      418 SETTABLEKS                       R42 R41 K67 ["Position"]
      420 LOADN                            R42 1
      421 SETTABLEKS                       R42 R41 K38 ["BackgroundTransparency"]
      423 GETUPVAL                         R44 3
      424 LOADK                            R45 K108 ["MultiImagePicker"]
      425 LOADK                            R46 K112 ["PreviewDialogLink"]
      426 NAMECALL                         R42 R25 K110 ["getProjectText"]
      428 CALL                             R42 4 1
      429 SETTABLEKS                       R42 R41 K93 ["Text"]
      431 GETTABLEKS                       R42 R21 K113 ["Hyperlink"]
      433 SETTABLEKS                       R42 R41 K114 ["TextColor3"]
      435 GETUPVAL                         R42 0
      436 GETTABLEKS                       R42 R42 K48 ["Event"]
      438 GETTABLEKS                       R42 R42 K115 ["Activated"]
      440 NEWCLOSURE                       R43 P2
      441 CAPTURE                          UPVAL U4
      442 CAPTURE                          VAL R12
      443 SETTABLE                         R43 R41 R42
      444 CALL                             R39 2 1
      445 NEWTABLE                         R40 0 1
      447 GETUPVAL                         R41 0
      448 GETTABLEKS                       R41 R41 K36 ["createElement"]
      450 GETUPVAL                         R42 5
      451 DUPTABLE                         R43 K118 [{["Cursor"] = "PointingHand"}]
      452 CALL                             R41 2 -1
      453 SETLIST                          R40 R41 -1 [1]
      455 CALL                             R37 3 1
      456 JUMP                             ; [+1]
      457 LOADNIL                          R37
      458 SETTABLEKS                       R37 R36 K105 ["Link"]
      460 CALL                             R33 3 1
      461 SETTABLEKS                       R33 R32 K55 ["VideoWarning"]
      463 CALL                             R29 3 1
      464 GETUPVAL                         R32 3
      465 LOADK                            R33 K108 ["MultiImagePicker"]
      466 LOADK                            R34 K119 ["PreviewDialogHeader"]
      467 NAMECALL                         R30 R25 K110 ["getProjectText"]
      469 CALL                             R30 4 1
      470 GETUPVAL                         R33 3
      471 LOADK                            R34 K108 ["MultiImagePicker"]
      472 LOADK                            R35 K120 ["ButtonSave"]
      473 NAMECALL                         R31 R25 K110 ["getProjectText"]
      475 CALL                             R31 4 1
      476 GETUPVAL                         R32 0
      477 GETTABLEKS                       R32 R32 K36 ["createElement"]
      479 GETUPVAL                         R33 6
      480 DUPTABLE                         R34 K123 [{"Padding", "Size", "Layout", "VerticalAlignment"}]
      481 SETTABLEKS                       R28 R34 K51 ["Padding"]
      483 GETUPVAL                         R36 7
      484 JUMPIFNOT                        R36 ; [+9]
      485 GETIMPORT                        R35 K88 [UDim2.new]
      487 LOADN                            R36 1
      488 LOADN                            R37 0
      489 LOADN                            R38 0
      490 GETTABLEKS                       R39 R23 K26 ["Height"]
      492 CALL                             R35 4 1
      493 JUMP                             ; [+5]
      494 GETIMPORT                        R35 K76 [UDim2.fromScale]
      496 LOADN                            R36 1
      497 LOADN                            R37 1
      498 CALL                             R35 2 1
      499 SETTABLEKS                       R35 R34 K27 ["Size"]
      501 GETIMPORT                        R35 K126 [Enum.FillDirection.Vertical]
      503 SETTABLEKS                       R35 R34 K121 ["Layout"]
      505 GETIMPORT                        R35 K128 [Enum.VerticalAlignment.Center]
      507 SETTABLEKS                       R35 R34 K122 ["VerticalAlignment"]
      509 DUPTABLE                         R35 K131 [{"Preview", "AltText"}]
      510 SETTABLEKS                       R29 R35 K129 ["Preview"]
      512 GETTABLEKS                       R37 R1 K132 ["ShowAltText"]
      514 JUMPIFNOT                        R37 ; [+189]
      515 GETUPVAL                         R36 0
      516 GETTABLEKS                       R36 R36 K36 ["createElement"]
      518 GETUPVAL                         R37 6
      519 DUPTABLE                         R38 K136 [{["Size"], ["AutomaticSize"], ["Layout"], ["HorizontalAlignment"], ["VerticalAlignment"], ["LayoutOrder"] = 2}]
      520 GETIMPORT                        R39 K88 [UDim2.new]
      522 LOADN                            R40 1
      523 LOADN                            R41 0
      524 LOADN                            R42 0
      525 MOVE                             R43 R26
      526 CALL                             R39 4 1
      527 SETTABLEKS                       R39 R38 K27 ["Size"]
      529 GETIMPORT                        R39 K138 [Enum.AutomaticSize.XY]
      531 SETTABLEKS                       R39 R38 K133 ["AutomaticSize"]
      533 GETIMPORT                        R39 K126 [Enum.FillDirection.Vertical]
      535 SETTABLEKS                       R39 R38 K121 ["Layout"]
      537 GETIMPORT                        R39 K139 [Enum.HorizontalAlignment.Left]
      539 SETTABLEKS                       R39 R38 K134 ["HorizontalAlignment"]
      541 GETIMPORT                        R39 K141 [Enum.VerticalAlignment.Top]
      543 SETTABLEKS                       R39 R38 K122 ["VerticalAlignment"]
      545 DUPTABLE                         R39 K144 [{"Title", "TextBox"}]
      546 GETUPVAL                         R40 0
      547 GETTABLEKS                       R40 R40 K36 ["createElement"]
      549 GETUPVAL                         R41 8
      550 DUPTABLE                         R42 K147 [{["Style"] = "SubText", ["Text"], ["AutomaticSize"], ["Size"], ["TextXAlignment"]}]
      551 GETUPVAL                         R45 3
      552 LOADK                            R46 K108 ["MultiImagePicker"]
      553 LOADK                            R47 K148 ["TitleAltText"]
      554 NAMECALL                         R43 R25 K110 ["getProjectText"]
      556 CALL                             R43 4 1
      557 SETTABLEKS                       R43 R42 K93 ["Text"]
      559 GETIMPORT                        R43 K150 [Enum.AutomaticSize.X]
      561 SETTABLEKS                       R43 R42 K133 ["AutomaticSize"]
      563 GETIMPORT                        R43 K103 [UDim2.fromOffset]
      565 LOADN                            R44 0
      566 GETTABLEKS                       R45 R21 K30 ["FontStyle"]
      568 GETTABLEKS                       R45 R45 K31 ["Normal"]
      570 GETTABLEKS                       R45 R45 K32 ["TextSize"]
      572 CALL                             R43 2 1
      573 SETTABLEKS                       R43 R42 K27 ["Size"]
      575 GETIMPORT                        R43 K100 [Enum.TextXAlignment.Left]
      577 SETTABLEKS                       R43 R42 K95 ["TextXAlignment"]
      579 DUPTABLE                         R43 K152 [{"Tooltip"}]
      580 GETUPVAL                         R44 0
      581 GETTABLEKS                       R44 R44 K36 ["createElement"]
      583 GETUPVAL                         R45 9
      584 DUPTABLE                         R46 K155 [{"Size", "Position", "StyleModifier", "Image", "Color", "Style"}]
      585 GETIMPORT                        R47 K103 [UDim2.fromOffset]
      587 GETTABLEKS                       R48 R24 K27 ["Size"]
      589 GETTABLEKS                       R49 R24 K27 ["Size"]
      591 CALL                             R47 2 1
      592 SETTABLEKS                       R47 R46 K27 ["Size"]
      594 GETIMPORT                        R47 K88 [UDim2.new]
      596 LOADN                            R48 1
      597 GETTABLEKS                       R49 R24 K156 ["PaddingX"]
      599 LOADN                            R50 0
      600 LOADN                            R51 0
      601 CALL                             R47 4 1
      602 SETTABLEKS                       R47 R46 K67 ["Position"]
      604 GETTABLEKS                       R47 R0 K5 ["state"]
      606 GETTABLEKS                       R47 R47 K153 ["StyleModifier"]
      608 SETTABLEKS                       R47 R46 K153 ["StyleModifier"]
      610 GETTABLEKS                       R47 R24 K39 ["Image"]
      612 SETTABLEKS                       R47 R46 K39 ["Image"]
      614 GETTABLEKS                       R47 R24 K154 ["Color"]
      616 SETTABLEKS                       R47 R46 K154 ["Color"]
      618 NEWTABLE                         R47 1 0
      620 GETUPVAL                         R48 10
      621 GETTABLEKS                       R48 R48 K157 ["Hover"]
      623 DUPTABLE                         R49 K158 [{"Color"}]
      624 GETTABLEKS                       R50 R24 K159 ["HoverColor"]
      626 SETTABLEKS                       R50 R49 K154 ["Color"]
      628 SETTABLE                         R49 R47 R48
      629 SETTABLEKS                       R47 R46 K145 ["Style"]
      631 NEWTABLE                         R47 0 2
      633 GETUPVAL                         R48 0
      634 GETTABLEKS                       R48 R48 K36 ["createElement"]
      636 GETUPVAL                         R49 11
      637 DUPTABLE                         R50 K160 [{"Text"}]
      638 GETUPVAL                         R53 3
      639 LOADK                            R54 K108 ["MultiImagePicker"]
      640 LOADK                            R55 K161 ["DescriptionAltText"]
      641 NAMECALL                         R51 R25 K110 ["getProjectText"]
      643 CALL                             R51 4 1
      644 SETTABLEKS                       R51 R50 K93 ["Text"]
      646 CALL                             R48 2 1
      647 GETUPVAL                         R49 0
      648 GETTABLEKS                       R49 R49 K36 ["createElement"]
      650 GETUPVAL                         R50 5
      651 DUPTABLE                         R51 K162 [{["Cursor"] = "PointingHand", ["MouseEnter"], ["MouseLeave"]}]
      652 GETTABLEKS                       R52 R0 K163 ["onMouseEnter"]
      654 SETTABLEKS                       R52 R51 K49 ["MouseEnter"]
      656 GETTABLEKS                       R52 R0 K164 ["onMouseLeave"]
      658 SETTABLEKS                       R52 R51 K50 ["MouseLeave"]
      660 CALL                             R49 2 -1
      661 SETLIST                          R47 R48 -1 [1]
      663 CALL                             R44 3 1
      664 SETTABLEKS                       R44 R43 K151 ["Tooltip"]
      666 CALL                             R40 3 1
      667 SETTABLEKS                       R40 R39 K142 ["Title"]
      669 GETUPVAL                         R40 0
      670 GETTABLEKS                       R40 R40 K36 ["createElement"]
      672 GETUPVAL                         R41 12
      673 DUPTABLE                         R42 K169 [{["Height"], ["MultiLine"] = True, ["MaxLength"], ["Text"], ["TextSize"], ["LayoutOrder"] = 2, ["ErrorText"], ["OnTextChanged"]}]
      674 GETTABLEKS                       R43 R23 K33 ["AltTextInputHeight"]
      676 SETTABLEKS                       R43 R42 K26 ["Height"]
      678 GETTABLEKS                       R43 R23 K170 ["MaxAltTextLength"]
      680 SETTABLEKS                       R43 R42 K166 ["MaxLength"]
      682 SETTABLEKS                       R17 R42 K93 ["Text"]
      684 GETTABLEKS                       R43 R21 K30 ["FontStyle"]
      686 GETTABLEKS                       R43 R43 K31 ["Normal"]
      688 GETTABLEKS                       R43 R43 K32 ["TextSize"]
      690 SETTABLEKS                       R43 R42 K32 ["TextSize"]
      692 SETTABLEKS                       R18 R42 K167 ["ErrorText"]
      694 NEWCLOSURE                       R43 P3
      695 CAPTURE                          VAL R0
      696 CAPTURE                          VAL R10
      697 SETTABLEKS                       R43 R42 K168 ["OnTextChanged"]
      699 CALL                             R40 2 1
      700 SETTABLEKS                       R40 R39 K143 ["TextBox"]
      702 CALL                             R36 3 1
      703 JUMP                             ; [+1]
      704 LOADNIL                          R36
      705 SETTABLEKS                       R36 R35 K130 ["AltText"]
      707 CALL                             R32 3 1
      708 GETUPVAL                         R33 7
      709 JUMPIFNOT                        R33 ; [+67]
      710 GETTABLEKS                       R33 R1 K171 ["Enabled"]
      712 JUMPIF                           R33 ; [+2]
      713 LOADNIL                          R33
      714 RETURN                           R33 1
      715 GETUPVAL                         R33 13
      716 GETTABLEKS                       R33 R33 K172 ["join"]
      718 GETTABLEKS                       R34 R1 K173 ["Plugin"]
      720 NAMECALL                         R34 R34 K174 ["get"]
      722 CALL                             R34 1 1
      723 NAMECALL                         R34 R34 K175 ["GetUri"]
      725 CALL                             R34 1 1
      726 DUPTABLE                         R35 K180 [{["Category"] = "Widget", ["ItemId"] = "Dialog/PreviewThumbnail"}]
      727 CALL                             R33 2 1
      728 GETUPVAL                         R34 0
      729 GETTABLEKS                       R34 R34 K36 ["createElement"]
      731 GETUPVAL                         R35 14
      732 DUPTABLE                         R36 K190 [{["uri"], ["type"] = "Default", ["windowTitle"], ["modal"] = True, ["width"] = 660, ["primaryAction"], ["escapeAction"]}]
      733 SETTABLEKS                       R33 R36 K181 ["uri"]
      735 SETTABLEKS                       R30 R36 K184 ["windowTitle"]
      737 DUPTABLE                         R37 K194 [{"uri", "text", "disabled", "onActivated"}]
      738 GETUPVAL                         R38 13
      739 GETTABLEKS                       R38 R38 K195 ["child"]
      741 MOVE                             R39 R33
      742 LOADK                            R40 K196 ["Save"]
      743 CALL                             R38 2 1
      744 SETTABLEKS                       R38 R37 K181 ["uri"]
      746 SETTABLEKS                       R31 R37 K191 ["text"]
      748 SETTABLEKS                       R8 R37 K192 ["disabled"]
      750 NEWCLOSURE                       R38 P4
      751 CAPTURE                          VAL R1
      752 CAPTURE                          VAL R6
      753 SETTABLEKS                       R38 R37 K193 ["onActivated"]
      755 SETTABLEKS                       R37 R36 K188 ["primaryAction"]
      757 DUPTABLE                         R37 K198 [{"uri", "onClose"}]
      758 GETUPVAL                         R38 13
      759 GETTABLEKS                       R38 R38 K195 ["child"]
      761 MOVE                             R39 R33
      762 LOADK                            R40 K199 ["Escape"]
      763 CALL                             R38 2 1
      764 SETTABLEKS                       R38 R37 K181 ["uri"]
      766 GETTABLEKS                       R38 R1 K200 ["OnClose"]
      768 SETTABLEKS                       R38 R37 K197 ["onClose"]
      770 SETTABLEKS                       R37 R36 K189 ["escapeAction"]
      772 DUPTABLE                         R37 K202 [{"Contents"}]
      773 SETTABLEKS                       R32 R37 K201 ["Contents"]
      775 CALL                             R34 3 -1
      776 RETURN                           R34 -1
      777 GETUPVAL                         R33 0
      778 GETTABLEKS                       R33 R33 K36 ["createElement"]
      780 GETUPVAL                         R34 15
      781 DUPTABLE                         R35 K208 [{["Style"] = "Alert", ["Enabled"], ["Title"], ["MinContentSize"], ["ButtonHorizontalAlignment"], ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
      782 GETTABLEKS                       R36 R1 K171 ["Enabled"]
      784 SETTABLEKS                       R36 R35 K171 ["Enabled"]
      786 SETTABLEKS                       R30 R35 K142 ["Title"]
      788 GETIMPORT                        R36 K71 [Vector2.new]
      790 LOADN                            R37 660
      791 GETTABLEKS                       R38 R23 K26 ["Height"]
      793 CALL                             R36 2 1
      794 SETTABLEKS                       R36 R35 K204 ["MinContentSize"]
      796 GETIMPORT                        R36 K210 [Enum.HorizontalAlignment.Right]
      798 SETTABLEKS                       R36 R35 K205 ["ButtonHorizontalAlignment"]
      800 NEWTABLE                         R36 0 1
      802 DUPTABLE                         R37 K213 [{["Key"] = True, ["Text"], ["Style"] = "RoundLargeTextPrimary", ["StyleModifier"]}]
      803 SETTABLEKS                       R31 R37 K93 ["Text"]
      805 JUMPIFNOT                        R8 ; [+4]
      806 GETUPVAL                         R38 10
      807 GETTABLEKS                       R38 R38 K8 ["Disabled"]
      809 JUMP                             ; [+1]
      810 LOADNIL                          R38
      811 SETTABLEKS                       R38 R37 K153 ["StyleModifier"]
      813 SETLIST                          R36 R37 1 [1]
      815 SETTABLEKS                       R36 R35 K206 ["Buttons"]
      817 NEWCLOSURE                       R36 P5
      818 CAPTURE                          VAL R1
      819 CAPTURE                          VAL R6
      820 SETTABLEKS                       R36 R35 K207 ["OnButtonPressed"]
      822 NEWCLOSURE                       R36 P6
      823 CAPTURE                          VAL R1
      824 SETTABLEKS                       R36 R35 K200 ["OnClose"]
      826 NEWTABLE                         R36 0 1
      828 MOVE                             R37 R32
      829 SETLIST                          R36 R37 1 [1]
      831 CALL                             R33 3 -1
      832 RETURN                           R33 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Cryo"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R1 K10 ["StudioFoundation"]
       28 CALL                             R5 1 1
       29 GETTABLEKS                       R6 R2 K11 ["ContextServices"]
       31 GETTABLEKS                       R7 R6 K12 ["withContext"]
       33 GETTABLEKS                       R8 R2 K13 ["UI"]
       35 GETTABLEKS                       R9 R8 K14 ["HoverArea"]
       37 GETTABLEKS                       R10 R8 K15 ["Pane"]
       39 GETTABLEKS                       R11 R8 K16 ["TextInput"]
       41 GETTABLEKS                       R12 R8 K17 ["TextLabel"]
       43 GETTABLEKS                       R13 R8 K18 ["StyledDialog"]
       45 GETTABLEKS                       R14 R8 K19 ["Tooltip"]
       47 GETTABLEKS                       R15 R8 K20 ["Image"]
       49 GETTABLEKS                       R16 R2 K21 ["Util"]
       51 GETTABLEKS                       R17 R16 K22 ["StyleModifier"]
       53 GETTABLEKS                       R18 R16 K23 ["openVideoFromUrl"]
       55 GETIMPORT                        R19 K6 [require]
       57 GETTABLEKS                       R20 R1 K24 ["Dash"]
       59 CALL                             R19 1 1
       60 GETTABLEKS                       R20 R19 K25 ["join"]
       62 GETTABLEKS                       R21 R2 K26 ["Resources"]
       64 GETTABLEKS                       R22 R5 K27 ["Components"]
       66 GETTABLEKS                       R22 R22 K28 ["Dialog"]
       68 GETTABLEKS                       R23 R5 K21 ["Util"]
       70 GETTABLEKS                       R23 R23 K29 ["StudioUri"]
       72 GETIMPORT                        R24 K6 [require]
       74 GETIMPORT                        R25 K1 [script]
       76 GETTABLEKS                       R25 R25 K30 ["Parent"]
       78 GETTABLEKS                       R25 R25 K31 ["RoundArrowButton"]
       80 CALL                             R24 1 1
       81 GETIMPORT                        R25 K6 [require]
       83 GETIMPORT                        R26 K1 [script]
       85 GETTABLEKS                       R26 R26 K30 ["Parent"]
       87 GETTABLEKS                       R26 R26 K32 ["types"]
       89 CALL                             R25 1 1
       90 GETIMPORT                        R26 K6 [require]
       92 GETTABLEKS                       R27 R0 K33 ["Src"]
       94 GETTABLEKS                       R27 R27 K34 ["Flags"]
       96 GETTABLEKS                       R27 R27 K35 ["getFFlagToolboxMigrateStyledDialog"]
       98 CALL                             R26 1 1
       99 CALL                             R26 0 1
      100 GETTABLEKS                       R27 R21 K36 ["LOCALIZATION_PROJECT_NAME"]
      102 GETTABLEKS                       R28 R3 K37 ["Component"]
      104 LOADK                            R30 K38 ["PreviewThumbnailDialog"]
      105 NAMECALL                         R28 R28 K39 ["extend"]
      107 CALL                             R28 2 1
      108 DUPCLOSURE                       R29 K40 [PROTO_6]
      109 CAPTURE                          VAL R4
      110 CAPTURE                          VAL R20
      111 CAPTURE                          VAL R17
      112 CAPTURE                          VAL R3
      113 SETTABLEKS                       R29 R28 K41 ["init"]
      115 DUPCLOSURE                       R29 K42 [PROTO_7]
      116 SETTABLEKS                       R29 R28 K43 ["mouseHoverChanged"]
      118 DUPCLOSURE                       R29 K44 [PROTO_8]
      119 SETTABLEKS                       R29 R28 K45 ["didUpdate"]
      121 DUPCLOSURE                       R29 K46 [PROTO_16]
      122 CAPTURE                          VAL R3
      123 CAPTURE                          VAL R24
      124 CAPTURE                          VAL R20
      125 CAPTURE                          VAL R27
      126 CAPTURE                          VAL R18
      127 CAPTURE                          VAL R9
      128 CAPTURE                          VAL R10
      129 CAPTURE                          VAL R26
      130 CAPTURE                          VAL R12
      131 CAPTURE                          VAL R15
      132 CAPTURE                          VAL R17
      133 CAPTURE                          VAL R14
      134 CAPTURE                          VAL R11
      135 CAPTURE                          VAL R23
      136 CAPTURE                          VAL R22
      137 CAPTURE                          VAL R13
      138 SETTABLEKS                       R29 R28 K47 ["render"]
      140 MOVE                             R29 R7
      141 DUPTABLE                         R30 K50 [{"Localization", "Plugin"}]
      142 GETTABLEKS                       R31 R6 K48 ["Localization"]
      144 SETTABLEKS                       R31 R30 K48 ["Localization"]
      146 GETTABLEKS                       R31 R6 K49 ["Plugin"]
      148 SETTABLEKS                       R31 R30 K49 ["Plugin"]
      150 CALL                             R29 1 1
      151 MOVE                             R30 R28
      152 CALL                             R29 1 1
      153 MOVE                             R28 R29
      154 RETURN                           R28 1
