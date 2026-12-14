PROTO_0:
        0 JUMPIFNOT                        R0 ; [+4]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["Hover"]
        4 RETURN                           R3 1
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["Error"]
        9 RETURN                           R3 1
       10 MOVE                             R3 R2
       11 JUMPIF                           R3 ; [+3]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K2 ["None"]
       15 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K2 [{"isHovered", "StyleModifier"}]
        2 SETTABLEKS                       R0 R3 K0 ["isHovered"]
        4 GETUPVAL                         R5 1
        5 JUMPIFNOT                        R5 ; [+2]
        6 LOADNIL                          R4
        7 JUMP                             ; [+12]
        8 GETUPVAL                         R4 2
        9 MOVE                             R5 R0
       10 GETUPVAL                         R7 0
       11 GETTABLEKS                       R7 R7 K3 ["props"]
       13 GETTABLEKS                       R7 R7 K4 ["ErrorText"]
       15 JUMPIFNOTEQKNIL                  R7 ; [+2]
       17 LOADB                            R6 0 +1
       18 LOADB                            R6 1
       19 CALL                             R4 2 1
       20 SETTABLEKS                       R4 R3 K1 ["StyleModifier"]
       22 NAMECALL                         R1 R1 K5 ["setState"]
       24 CALL                             R1 2 0
       25 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K3 [{[1] = True, ["StyleModifier"]}]
        2 GETUPVAL                         R4 1
        3 JUMPIFNOT                        R4 ; [+2]
        4 LOADNIL                          R3
        5 JUMP                             ; [+12]
        6 GETUPVAL                         R3 2
        7 LOADB                            R4 1
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K4 ["props"]
       11 GETTABLEKS                       R6 R6 K5 ["ErrorText"]
       13 JUMPIFNOTEQKNIL                  R6 ; [+2]
       15 LOADB                            R5 0 +1
       16 LOADB                            R5 1
       17 CALL                             R3 2 1
       18 SETTABLEKS                       R3 R2 K2 ["StyleModifier"]
       20 NAMECALL                         R0 R0 K6 ["setState"]
       22 CALL                             R0 2 0
       23 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K3 [{[1] = False, ["StyleModifier"]}]
        2 GETUPVAL                         R4 1
        3 JUMPIFNOT                        R4 ; [+2]
        4 LOADNIL                          R3
        5 JUMP                             ; [+12]
        6 GETUPVAL                         R3 2
        7 LOADB                            R4 0
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K4 ["props"]
       11 GETTABLEKS                       R6 R6 K5 ["ErrorText"]
       13 JUMPIFNOTEQKNIL                  R6 ; [+2]
       15 LOADB                            R5 0 +1
       16 LOADB                            R5 1
       17 CALL                             R3 2 1
       18 SETTABLEKS                       R3 R2 K2 ["StyleModifier"]
       20 NAMECALL                         R0 R0 K6 ["setState"]
       22 CALL                             R0 2 0
       23 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+12]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["props"]
        7 GETTABLEKS                       R3 R3 K1 ["Enabled"]
        9 JUMPIFNOTEQKB                    R3 TRUE ; [+6]
       11 GETUPVAL                         R3 1
       12 DUPTABLE                         R5 K4 [{["isOpen"] = True}]
       13 NAMECALL                         R3 R3 K5 ["setState"]
       15 CALL                             R3 2 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 JUMPIFNOTEQKB                    R0 TRUE ; [+6]
        7 GETUPVAL                         R0 0
        8 DUPTABLE                         R2 K4 [{["isOpen"] = False}]
        9 NAMECALL                         R0 R0 K5 ["setState"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_6:
        0 DUPTABLE                         R1 K3 [{[1] = False, ["isHovered"] = False}]
        1 SETTABLEKS                       R1 R0 K4 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 GETUPVAL                         R2 0
        8 JUMPIF                           R2 ; [+12]
        9 NEWCLOSURE                       R2 P1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U1
       13 SETTABLEKS                       R2 R0 K5 ["mouseEnter"]
       15 NEWCLOSURE                       R2 P2
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          UPVAL U1
       19 SETTABLEKS                       R2 R0 K6 ["mouseLeave"]
       21 NEWCLOSURE                       R2 P3
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R2 R0 K7 ["onInputBegan"]
       26 NEWCLOSURE                       R2 P4
       27 CAPTURE                          VAL R0
       28 SETTABLEKS                       R2 R0 K8 ["focusLost"]
       30 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R1 K0 ["isHovered"]
        3 GETTABLEKS                       R5 R0 K1 ["ErrorText"]
        5 JUMPIFNOTEQKNIL                  R5 ; [+2]
        7 LOADB                            R4 0 +1
        8 LOADB                            R4 1
        9 GETTABLEKS                       R5 R0 K2 ["StyleModifier"]
       11 CALL                             R2 3 1
       12 GETTABLEKS                       R4 R1 K3 ["styleModifier"]
       14 JUMPIFNOTEQ                      R2 R4 ; [+3]
       16 LOADNIL                          R3
       17 RETURN                           R3 1
       18 DUPTABLE                         R3 K4 [{"StyleModifier"}]
       19 SETTABLEKS                       R2 R3 K2 ["StyleModifier"]
       21 RETURN                           R3 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETUPVAL                         R4 0
        5 JUMPIFNOT                        R4 ; [+6]
        6 GETTABLEKS                       R3 R1 K2 ["Style"]
        8 JUMPIF                           R3 ; [+5]
        9 NEWTABLE                         R3 0 0
       11 JUMP                             ; [+2]
       12 GETTABLEKS                       R3 R1 K3 ["Stylizer"]
       14 GETTABLEKS                       R4 R1 K4 ["Items"]
       16 GETTABLEKS                       R5 R1 K5 ["Icons"]
       18 GETTABLEKS                       R6 R1 K6 ["TextWrapped"]
       20 GETTABLEKS                       R7 R1 K7 ["TextTruncate"]
       22 GETTABLEKS                       R9 R1 K8 ["Variant"]
       24 JUMPIFEQKS                       R9 K9 ["modern"] ; [+2]
       26 LOADB                            R8 0 +1
       27 LOADB                            R8 1
       28 GETTABLEKS                       R9 R2 K10 ["isOpen"]
       30 GETUPVAL                         R11 0
       31 JUMPIFNOT                        R11 ; [+13]
       32 LOADB                            R10 1
       33 GETTABLEKS                       R11 R1 K11 ["ErrorText"]
       35 JUMPIFNOTEQKNIL                  R11 ; [+15]
       37 GETUPVAL                         R10 1
       38 GETUPVAL                         R12 2
       39 GETTABLEKS                       R12 R12 K12 ["Tag"]
       41 GETTABLE                         R11 R1 R12
       42 LOADK                            R12 K13 ["Error"]
       43 CALL                             R10 2 1
       44 JUMP                             ; [+6]
       45 GETTABLEKS                       R11 R1 K11 ["ErrorText"]
       47 JUMPIFNOTEQKNIL                  R11 ; [+2]
       49 LOADB                            R10 0 +1
       50 LOADB                            R10 1
       51 GETUPVAL                         R12 0
       52 JUMPIFNOT                        R12 ; [+3]
       53 GETTABLEKS                       R11 R1 K14 ["Size"]
       55 JUMP                             ; [+11]
       56 GETUPVAL                         R11 3
       57 GETTABLEKS                       R12 R1 K14 ["Size"]
       59 GETTABLEKS                       R13 R3 K14 ["Size"]
       61 GETIMPORT                        R14 K17 [UDim2.fromScale]
       63 LOADN                            R15 1
       64 LOADN                            R16 1
       65 CALL                             R14 2 -1
       66 CALL                             R11 -1 1
       67 GETTABLEKS                       R12 R1 K18 ["Width"]
       69 JUMPIFNOT                        R12 ; [+46]
       70 GETUPVAL                         R12 0
       71 JUMPIFNOT                        R12 ; [+29]
       72 JUMPIFNOT                        R11 ; [+16]
       73 GETIMPORT                        R12 K20 [UDim2.new]
       75 LOADN                            R13 0
       76 GETTABLEKS                       R14 R1 K18 ["Width"]
       78 GETTABLEKS                       R15 R11 K21 ["Y"]
       80 GETTABLEKS                       R15 R15 K22 ["Scale"]
       82 GETTABLEKS                       R16 R11 K21 ["Y"]
       84 GETTABLEKS                       R16 R16 K23 ["Offset"]
       86 CALL                             R12 4 1
       87 MOVE                             R11 R12
       88 JUMP                             ; [+27]
       89 GETIMPORT                        R12 K25 [UDim2.fromOffset]
       91 GETTABLEKS                       R13 R1 K18 ["Width"]
       93 GETUPVAL                         R14 4
       94 LOADK                            R16 K26 ["Height"]
       95 NAMECALL                         R14 R14 K27 ["GetAttribute"]
       97 CALL                             R14 2 -1
       98 CALL                             R12 -1 1
       99 MOVE                             R11 R12
      100 JUMP                             ; [+15]
      101 GETIMPORT                        R12 K20 [UDim2.new]
      103 LOADN                            R13 0
      104 GETTABLEKS                       R14 R1 K18 ["Width"]
      106 GETTABLEKS                       R15 R11 K21 ["Y"]
      108 GETTABLEKS                       R15 R15 K22 ["Scale"]
      110 GETTABLEKS                       R16 R11 K21 ["Y"]
      112 GETTABLEKS                       R16 R16 K23 ["Offset"]
      114 CALL                             R12 4 1
      115 MOVE                             R11 R12
      116 GETTABLEKS                       R12 R1 K28 ["SelectedIndex"]
      118 GETTABLEKS                       R13 R1 K29 ["SelectedId"]
      120 JUMPIFEQKNIL                     R13 ; [+23]
      122 GETIMPORT                        R13 K31 [ipairs]
      124 MOVE                             R14 R4
      125 CALL                             R13 1 3
      126 FORGPREP_INEXT                   R13
      127 FASTCALL1                        TYPEOF R17 ; [+3]
      128 MOVE                             R19 R17
      129 GETIMPORT                        R18 K33 [typeof]
      131 CALL                             R18 1 1
      132 JUMPIFNOTEQKS                    R18 K34 ["table"] ; [+9]
      134 GETTABLEKS                       R18 R17 K35 ["Id"]
      136 GETTABLEKS                       R19 R1 K29 ["SelectedId"]
      138 JUMPIFNOTEQ                      R18 R19 ; [+3]
      140 MOVE                             R12 R16
      141 JUMP                             ; [+2]
      142 FORGLOOP                         R13 2 [inext] ; [-16]
      144 GETTABLEKS                       R13 R1 K36 ["HideIcon"]
      146 LOADNIL                          R14
      147 JUMPIF                           R13 ; [+8]
      148 JUMPIFNOT                        R5 ; [+7]
      149 JUMPIFNOT                        R12 ; [+5]
      150 GETTABLE                         R15 R5 R12
      151 JUMPIFEQKS                       R15 K37 [""] ; [+3]
      153 GETTABLE                         R14 R5 R12
      154 JUMP                             ; [+1]
      155 LOADNIL                          R14
      156 JUMPIF                           R14 ; [+10]
      157 GETUPVAL                         R16 0
      158 JUMPIFNOT                        R16 ; [+58]
      159 GETUPVAL                         R16 1
      160 GETUPVAL                         R18 2
      161 GETTABLEKS                       R18 R18 K12 ["Tag"]
      163 GETTABLE                         R17 R1 R18
      164 LOADK                            R18 K38 ["HasIcon"]
      165 CALL                             R16 2 1
      166 JUMPIFNOT                        R16 ; [+50]
      167 GETUPVAL                         R15 5
      168 GETTABLEKS                       R15 R15 K39 ["createElement"]
      170 GETUPVAL                         R17 0
      171 JUMPIFNOT                        R17 ; [+2]
      172 GETUPVAL                         R16 6
      173 JUMP                             ; [+1]
      174 LOADK                            R16 K40 ["ImageLabel"]
      175 GETUPVAL                         R18 0
      176 JUMPIFNOT                        R18 ; [+10]
      177 NEWTABLE                         R17 2 0
      179 SETTABLEKS                       R14 R17 K41 ["Image"]
      181 GETUPVAL                         R18 2
      182 GETTABLEKS                       R18 R18 K12 ["Tag"]
      184 LOADK                            R19 K42 ["Icon16 Primary"]
      185 SETTABLE                         R19 R17 R18
      186 JUMP                             ; [+28]
      187 DUPTABLE                         R17 K48 [{["AnchorPoint"], ["Position"], ["Size"], ["Image"], ["ImageColor3"], ["BackgroundTransparency"] = 1}]
      188 GETIMPORT                        R18 K50 [Vector2.new]
      190 LOADN                            R19 0
      191 LOADK                            R20 K51 [0.5]
      192 CALL                             R18 2 1
      193 SETTABLEKS                       R18 R17 K43 ["AnchorPoint"]
      195 GETIMPORT                        R18 K20 [UDim2.new]
      197 LOADN                            R19 0
      198 GETTABLEKS                       R20 R3 K52 ["IconOffset"]
      200 LOADK                            R21 K51 [0.5]
      201 LOADN                            R22 0
      202 CALL                             R18 4 1
      203 SETTABLEKS                       R18 R17 K44 ["Position"]
      205 GETTABLEKS                       R18 R3 K53 ["IconSize"]
      207 SETTABLEKS                       R18 R17 K14 ["Size"]
      209 SETTABLEKS                       R14 R17 K41 ["Image"]
      211 GETTABLEKS                       R18 R3 K54 ["ArrowColor"]
      213 SETTABLEKS                       R18 R17 K45 ["ImageColor3"]
      215 CALL                             R15 2 1
      216 JUMP                             ; [+1]
      217 LOADNIL                          R15
      218 GETTABLEKS                       R16 R1 K55 ["HideText"]
      220 GETTABLEKS                       R17 R3 K56 ["BackgroundStyle"]
      222 LOADNIL                          R18
      223 JUMPIF                           R16 ; [+19]
      224 JUMPIFNOT                        R12 ; [+2]
      225 GETTABLE                         R19 R4 R12
      226 JUMP                             ; [+1]
      227 LOADNIL                          R19
      228 JUMPIFNOT                        R19 ; [+12]
      229 FASTCALL1                        TYPE R19 ; [+3]
      230 MOVE                             R21 R19
      231 GETIMPORT                        R20 K58 [type]
      233 CALL                             R20 1 1
      234 JUMPIFNOTEQKS                    R20 K34 ["table"] ; [+4]
      236 GETTABLEKS                       R18 R19 K59 ["Label"]
      238 JUMP                             ; [+4]
      239 MOVE                             R18 R19
      240 JUMP                             ; [+2]
      241 GETTABLEKS                       R18 R1 K60 ["PlaceholderText"]
      243 GETUPVAL                         R20 0
      244 JUMPIFNOT                        R20 ; [+6]
      245 GETUPVAL                         R19 4
      246 LOADK                            R21 K61 ["ArrowOffset"]
      247 NAMECALL                         R19 R19 K27 ["GetAttribute"]
      249 CALL                             R19 2 1
      250 JUMP                             ; [+9]
      251 GETTABLEKS                       R20 R3 K61 ["ArrowOffset"]
      253 GETTABLEKS                       R21 R3 K62 ["ArrowSize"]
      255 GETTABLEKS                       R21 R21 K63 ["X"]
      257 GETTABLEKS                       R21 R21 K23 ["Offset"]
      259 ADD                              R19 R20 R21
      260 JUMPIFNOT                        R14 ; [+18]
      261 GETUPVAL                         R21 0
      262 JUMPIFNOT                        R21 ; [+6]
      263 GETUPVAL                         R20 4
      264 LOADK                            R22 K52 ["IconOffset"]
      265 NAMECALL                         R20 R20 K27 ["GetAttribute"]
      267 CALL                             R20 2 1
      268 JUMP                             ; [+11]
      269 GETTABLEKS                       R21 R3 K52 ["IconOffset"]
      271 GETTABLEKS                       R22 R3 K53 ["IconSize"]
      273 GETTABLEKS                       R22 R22 K63 ["X"]
      275 GETTABLEKS                       R22 R22 K23 ["Offset"]
      277 ADD                              R20 R21 R22
      278 JUMP                             ; [+1]
      279 LOADN                            R20 0
      280 GETUPVAL                         R22 0
      281 JUMPIFNOT                        R22 ; [+7]
      282 GETUPVAL                         R22 4
      283 LOADK                            R24 K65 ["Padding"]
      284 NAMECALL                         R22 R22 K27 ["GetAttribute"]
      286 CALL                             R22 2 1
      287 ORK                              R21 R22 K64 [0]
      288 JUMP                             ; [+2]
      289 GETTABLEKS                       R21 R3 K65 ["Padding"]
      291 GETIMPORT                        R22 K20 [UDim2.new]
      293 LOADN                            R23 1
      294 ADD                              R26 R20 R19
      295 ADD                              R25 R26 R21
      296 MINUS                            R24 R25
      297 LOADN                            R25 1
      298 LOADN                            R26 -2
      299 CALL                             R22 4 1
      300 GETIMPORT                        R23 K25 [UDim2.fromOffset]
      302 ADD                              R24 R21 R20
      303 LOADN                            R25 0
      304 CALL                             R23 2 1
      305 JUMPIFNOT                        R18 ; [+50]
      306 GETUPVAL                         R24 5
      307 GETTABLEKS                       R24 R24 K39 ["createElement"]
      309 GETUPVAL                         R25 7
      310 GETUPVAL                         R27 0
      311 JUMPIFNOT                        R27 ; [+20]
      312 NEWTABLE                         R26 4 0
      314 SETTABLEKS                       R18 R26 K66 ["Text"]
      316 SETTABLEKS                       R6 R26 K6 ["TextWrapped"]
      318 SETTABLEKS                       R7 R26 K7 ["TextTruncate"]
      320 GETUPVAL                         R27 2
      321 GETTABLEKS                       R27 R27 K12 ["Tag"]
      323 GETUPVAL                         R28 8
      324 LOADK                            R29 K67 ["Left"]
      325 JUMPIFNOT                        R8 ; [+2]
      326 LOADK                            R30 K68 ["Muted"]
      327 JUMP                             ; [+1]
      328 LOADK                            R30 K37 [""]
      329 CALL                             R28 2 1
      330 SETTABLE                         R28 R26 R27
      331 JUMP                             ; [+22]
      332 DUPTABLE                         R26 K71 [{"Position", "Size", "Text", "TextColor", "TextTruncate", "TextWrapped", "TextXAlignment"}]
      333 SETTABLEKS                       R23 R26 K44 ["Position"]
      335 SETTABLEKS                       R22 R26 K14 ["Size"]
      337 SETTABLEKS                       R18 R26 K66 ["Text"]
      339 JUMPIF                           R12 ; [+3]
      340 GETTABLEKS                       R27 R3 K72 ["PlaceholderTextColor"]
      342 JUMPIF                           R27 ; [+1]
      343 LOADNIL                          R27
      344 SETTABLEKS                       R27 R26 K69 ["TextColor"]
      346 SETTABLEKS                       R7 R26 K7 ["TextTruncate"]
      348 SETTABLEKS                       R6 R26 K6 ["TextWrapped"]
      350 GETIMPORT                        R27 K74 [Enum.TextXAlignment.Left]
      352 SETTABLEKS                       R27 R26 K70 ["TextXAlignment"]
      354 CALL                             R24 2 1
      355 JUMP                             ; [+1]
      356 LOADNIL                          R24
      357 GETUPVAL                         R25 5
      358 GETTABLEKS                       R25 R25 K39 ["createElement"]
      360 GETUPVAL                         R27 0
      361 JUMPIFNOT                        R27 ; [+2]
      362 GETUPVAL                         R26 6
      363 JUMP                             ; [+1]
      364 LOADK                            R26 K40 ["ImageLabel"]
      365 GETUPVAL                         R28 0
      366 JUMPIFNOT                        R28 ; [+12]
      367 NEWTABLE                         R27 2 0
      369 GETTABLEKS                       R28 R1 K75 ["ExpandIcon"]
      371 SETTABLEKS                       R28 R27 K41 ["Image"]
      373 GETUPVAL                         R28 2
      374 GETTABLEKS                       R28 R28 K12 ["Tag"]
      376 LOADK                            R29 K76 ["ArrowIcon Primary"]
      377 SETTABLE                         R29 R27 R28
      378 JUMP                             ; [+34]
      379 DUPTABLE                         R27 K77 [{["AnchorPoint"], ["Size"], ["Position"], ["Image"], ["ImageColor3"], ["BackgroundTransparency"] = 1}]
      380 GETIMPORT                        R28 K50 [Vector2.new]
      382 LOADN                            R29 1
      383 LOADK                            R30 K51 [0.5]
      384 CALL                             R28 2 1
      385 SETTABLEKS                       R28 R27 K43 ["AnchorPoint"]
      387 GETTABLEKS                       R28 R3 K62 ["ArrowSize"]
      389 SETTABLEKS                       R28 R27 K14 ["Size"]
      391 GETIMPORT                        R28 K20 [UDim2.new]
      393 LOADN                            R29 1
      394 GETTABLEKS                       R31 R3 K61 ["ArrowOffset"]
      396 MINUS                            R30 R31
      397 LOADK                            R31 K51 [0.5]
      398 LOADN                            R32 0
      399 CALL                             R28 4 1
      400 SETTABLEKS                       R28 R27 K44 ["Position"]
      402 GETTABLEKS                       R28 R1 K75 ["ExpandIcon"]
      404 JUMPIF                           R28 ; [+2]
      405 GETTABLEKS                       R28 R3 K78 ["ArrowImage"]
      407 SETTABLEKS                       R28 R27 K41 ["Image"]
      409 GETTABLEKS                       R28 R3 K54 ["ArrowColor"]
      411 SETTABLEKS                       R28 R27 K45 ["ImageColor3"]
      413 CALL                             R25 2 1
      414 GETUPVAL                         R26 5
      415 GETTABLEKS                       R26 R26 K39 ["createElement"]
      417 GETUPVAL                         R27 9
      418 DUPTABLE                         R28 K87 [{"Width", "UseAutoWidth", "Hide", "Icons", "ItemHeight", "Items", "OnFocusLost", "OnItemActivated", "OnRenderItem", "OnMouseEnter", "OnMouseLeave", "Style", "TextWrapped", "Variant"}]
      419 GETTABLEKS                       R29 R1 K18 ["Width"]
      421 SETTABLEKS                       R29 R28 K18 ["Width"]
      423 GETTABLEKS                       R29 R1 K79 ["UseAutoWidth"]
      425 SETTABLEKS                       R29 R28 K79 ["UseAutoWidth"]
      427 NOT                              R29 R9
      428 SETTABLEKS                       R29 R28 K80 ["Hide"]
      430 SETTABLEKS                       R5 R28 K5 ["Icons"]
      432 GETTABLEKS                       R29 R1 K81 ["ItemHeight"]
      434 SETTABLEKS                       R29 R28 K81 ["ItemHeight"]
      436 SETTABLEKS                       R4 R28 K4 ["Items"]
      438 GETTABLEKS                       R29 R0 K88 ["focusLost"]
      440 SETTABLEKS                       R29 R28 K82 ["OnFocusLost"]
      442 GETTABLEKS                       R29 R1 K83 ["OnItemActivated"]
      444 SETTABLEKS                       R29 R28 K83 ["OnItemActivated"]
      446 GETTABLEKS                       R29 R1 K84 ["OnRenderItem"]
      448 SETTABLEKS                       R29 R28 K84 ["OnRenderItem"]
      450 GETTABLEKS                       R29 R1 K85 ["OnMouseEnter"]
      452 SETTABLEKS                       R29 R28 K85 ["OnMouseEnter"]
      454 GETTABLEKS                       R29 R1 K86 ["OnMouseLeave"]
      456 SETTABLEKS                       R29 R28 K86 ["OnMouseLeave"]
      458 JUMPIFNOT                        R8 ; [+2]
      459 LOADK                            R29 K89 ["Modern"]
      460 JUMP                             ; [+2]
      461 GETTABLEKS                       R29 R3 K90 ["DropdownMenu"]
      463 SETTABLEKS                       R29 R28 K2 ["Style"]
      465 SETTABLEKS                       R6 R28 K6 ["TextWrapped"]
      467 JUMPIFNOT                        R8 ; [+2]
      468 LOADK                            R29 K9 ["modern"]
      469 JUMP                             ; [+1]
      470 LOADNIL                          R29
      471 SETTABLEKS                       R29 R28 K8 ["Variant"]
      473 CALL                             R26 2 1
      474 NEWTABLE                         R27 8 0
      476 GETUPVAL                         R29 0
      477 JUMPIFNOT                        R29 ; [+2]
      478 LOADNIL                          R28
      479 JUMP                             ; [+1]
      480 LOADN                            R28 1
      481 SETTABLEKS                       R28 R27 K46 ["BackgroundTransparency"]
      483 GETUPVAL                         R29 0
      484 JUMPIFNOT                        R29 ; [+3]
      485 GETTABLEKS                       R28 R1 K14 ["Size"]
      487 JUMP                             ; [+5]
      488 GETIMPORT                        R28 K17 [UDim2.fromScale]
      490 LOADN                            R29 1
      491 LOADN                            R30 1
      492 CALL                             R28 2 1
      493 SETTABLEKS                       R28 R27 K14 ["Size"]
      495 GETUPVAL                         R28 5
      496 GETTABLEKS                       R28 R28 K91 ["Event"]
      498 GETTABLEKS                       R28 R28 K92 ["InputBegan"]
      500 GETTABLEKS                       R29 R0 K93 ["onInputBegan"]
      502 SETTABLE                         R29 R27 R28
      503 GETUPVAL                         R28 5
      504 GETTABLEKS                       R28 R28 K91 ["Event"]
      506 GETTABLEKS                       R28 R28 K94 ["MouseEnter"]
      508 GETTABLEKS                       R29 R0 K95 ["mouseEnter"]
      510 SETTABLE                         R29 R27 R28
      511 GETUPVAL                         R28 5
      512 GETTABLEKS                       R28 R28 K91 ["Event"]
      514 GETTABLEKS                       R28 R28 K96 ["MouseLeave"]
      516 GETTABLEKS                       R29 R0 K97 ["mouseLeave"]
      518 SETTABLE                         R29 R27 R28
      519 LOADNIL                          R28
      520 GETTABLEKS                       R29 R1 K98 ["ShowSelection"]
      522 JUMPIFNOT                        R29 ; [+76]
      523 LOADK                            R29 K37 [""]
      524 SETTABLEKS                       R29 R27 K66 ["Text"]
      526 LOADB                            R29 0
      527 SETTABLEKS                       R29 R27 K99 ["AutoButtonColor"]
      529 GETUPVAL                         R29 0
      530 JUMPIFNOT                        R29 ; [+37]
      531 GETUPVAL                         R29 2
      532 GETTABLEKS                       R29 R29 K12 ["Tag"]
      534 GETUPVAL                         R30 8
      535 JUMPIFNOT                        R14 ; [+2]
      536 LOADK                            R31 K38 ["HasIcon"]
      537 JUMP                             ; [+1]
      538 LOADNIL                          R31
      539 JUMPIF                           R12 ; [+2]
      540 LOADK                            R32 K100 ["Placeholder"]
      541 JUMP                             ; [+1]
      542 LOADNIL                          R32
      543 JUMPIFNOT                        R8 ; [+2]
      544 LOADK                            R33 K101 ["Component-SelectInput-Selection Row"]
      545 JUMP                             ; [+1]
      546 LOADK                            R33 K102 ["X-Input Row"]
      547 GETUPVAL                         R35 2
      548 GETTABLEKS                       R35 R35 K12 ["Tag"]
      550 GETTABLE                         R34 R1 R35
      551 JUMPIFNOT                        R9 ; [+2]
      552 LOADK                            R35 K103 ["X-Focus"]
      553 JUMP                             ; [+1]
      554 LOADNIL                          R35
      555 CALL                             R30 5 1
      556 SETTABLE                         R30 R27 R29
      557 DUPTABLE                         R29 K108 [{"SelectedItemIcon", "SelectedItemText", "SelectArrow", "Menu"}]
      558 SETTABLEKS                       R15 R29 K104 ["SelectedItemIcon"]
      560 SETTABLEKS                       R24 R29 K105 ["SelectedItemText"]
      562 SETTABLEKS                       R25 R29 K106 ["SelectArrow"]
      564 SETTABLEKS                       R26 R29 K107 ["Menu"]
      566 MOVE                             R28 R29
      567 JUMP                             ; [+47]
      568 DUPTABLE                         R29 K110 [{"Input", "Menu"}]
      569 GETUPVAL                         R30 5
      570 GETTABLEKS                       R30 R30 K39 ["createElement"]
      572 GETUPVAL                         R31 10
      573 DUPTABLE                         R32 K113 [{"Background", "BackgroundStyle", "BackgroundStyleModifier"}]
      574 GETUPVAL                         R33 11
      575 SETTABLEKS                       R33 R32 K111 ["Background"]
      577 SETTABLEKS                       R17 R32 K56 ["BackgroundStyle"]
      579 GETTABLEKS                       R33 R0 K1 ["state"]
      581 GETTABLEKS                       R33 R33 K114 ["StyleModifier"]
      583 SETTABLEKS                       R33 R32 K112 ["BackgroundStyleModifier"]
      585 DUPTABLE                         R33 K115 [{"SelectedItemIcon", "SelectedItemText", "SelectArrow"}]
      586 SETTABLEKS                       R15 R33 K104 ["SelectedItemIcon"]
      588 SETTABLEKS                       R24 R33 K105 ["SelectedItemText"]
      590 SETTABLEKS                       R25 R33 K106 ["SelectArrow"]
      592 CALL                             R30 3 1
      593 SETTABLEKS                       R30 R29 K109 ["Input"]
      595 SETTABLEKS                       R26 R29 K107 ["Menu"]
      597 MOVE                             R28 R29
      598 JUMP                             ; [+16]
      599 DUPTABLE                         R29 K116 [{"Menu"}]
      600 SETTABLEKS                       R26 R29 K107 ["Menu"]
      602 MOVE                             R28 R29
      603 GETUPVAL                         R30 0
      604 JUMPIFNOT                        R30 ; [+3]
      605 GETTABLEKS                       R29 R1 K75 ["ExpandIcon"]
      607 JUMP                             ; [+5]
      608 GETTABLEKS                       R29 R1 K75 ["ExpandIcon"]
      610 JUMPIF                           R29 ; [+2]
      611 GETTABLEKS                       R29 R3 K78 ["ArrowImage"]
      613 SETTABLEKS                       R29 R27 K41 ["Image"]
      615 GETTABLEKS                       R30 R1 K117 ["Tooltip"]
      617 JUMPIFNOT                        R30 ; [+11]
      618 GETUPVAL                         R29 5
      619 GETTABLEKS                       R29 R29 K39 ["createElement"]
      621 GETUPVAL                         R30 12
      622 DUPTABLE                         R31 K118 [{"Text"}]
      623 GETTABLEKS                       R32 R1 K117 ["Tooltip"]
      625 SETTABLEKS                       R32 R31 K66 ["Text"]
      627 CALL                             R29 2 1
      628 JUMP                             ; [+1]
      629 LOADNIL                          R29
      630 SETTABLEKS                       R29 R28 K117 ["Tooltip"]
      632 GETTABLEKS                       R30 R1 K98 ["ShowSelection"]
      634 JUMPIFNOT                        R30 ; [+2]
      635 LOADK                            R29 K119 ["TextButton"]
      636 JUMP                             ; [+1]
      637 LOADK                            R29 K120 ["ImageButton"]
      638 DUPTABLE                         R30 K122 [{"SelectInput"}]
      639 GETUPVAL                         R31 5
      640 GETTABLEKS                       R31 R31 K39 ["createElement"]
      642 MOVE                             R32 R29
      643 MOVE                             R33 R27
      644 MOVE                             R34 R28
      645 CALL                             R31 3 1
      646 SETTABLEKS                       R31 R30 K121 ["SelectInput"]
      648 GETUPVAL                         R32 0
      649 JUMPIFNOT                        R32 ; [+6]
      650 GETUPVAL                         R31 4
      651 LOADK                            R33 K123 ["ErrorHeight"]
      652 NAMECALL                         R31 R31 K27 ["GetAttribute"]
      654 CALL                             R31 2 1
      655 JUMP                             ; [+4]
      656 GETTABLEKS                       R31 R3 K124 ["ErrorTextStyle"]
      658 GETTABLEKS                       R31 R31 K125 ["TextSize"]
      660 GETTABLEKS                       R32 R1 K11 ["ErrorText"]
      662 JUMPIFEQKNIL                     R32 ; [+95]
      664 GETUPVAL                         R32 0
      665 JUMPIFNOT                        R32 ; [+22]
      666 GETUPVAL                         R32 5
      667 GETTABLEKS                       R32 R32 K39 ["createElement"]
      669 GETUPVAL                         R33 7
      670 NEWTABLE                         R34 4 0
      672 LOADN                            R35 2
      673 SETTABLEKS                       R35 R34 K126 ["LayoutOrder"]
      675 GETTABLEKS                       R35 R1 K11 ["ErrorText"]
      677 SETTABLEKS                       R35 R34 K66 ["Text"]
      679 GETUPVAL                         R35 2
      680 GETTABLEKS                       R35 R35 K12 ["Tag"]
      682 LOADK                            R36 K127 ["Wrap Error X-Fit"]
      683 SETTABLE                         R36 R34 R35
      684 CALL                             R32 2 1
      685 SETTABLEKS                       R32 R30 K11 ["ErrorText"]
      687 JUMP                             ; [+70]
      688 DUPTABLE                         R32 K130 [{"UIListLayout", "Contents", "ErrorText"}]
      689 GETUPVAL                         R33 5
      690 GETTABLEKS                       R33 R33 K39 ["createElement"]
      692 LOADK                            R34 K128 ["UIListLayout"]
      693 DUPTABLE                         R35 K135 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder"}]
      694 GETIMPORT                        R36 K137 [Enum.FillDirection.Vertical]
      696 SETTABLEKS                       R36 R35 K131 ["FillDirection"]
      698 GETIMPORT                        R36 K138 [Enum.HorizontalAlignment.Left]
      700 SETTABLEKS                       R36 R35 K132 ["HorizontalAlignment"]
      702 GETIMPORT                        R36 K140 [Enum.VerticalAlignment.Top]
      704 SETTABLEKS                       R36 R35 K133 ["VerticalAlignment"]
      706 GETIMPORT                        R36 K141 [Enum.SortOrder.LayoutOrder]
      708 SETTABLEKS                       R36 R35 K134 ["SortOrder"]
      710 CALL                             R33 2 1
      711 SETTABLEKS                       R33 R32 K128 ["UIListLayout"]
      713 GETUPVAL                         R33 5
      714 GETTABLEKS                       R33 R33 K39 ["createElement"]
      716 LOADK                            R34 K142 ["Frame"]
      717 DUPTABLE                         R35 K143 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1, ["Size"]}]
      718 GETIMPORT                        R36 K20 [UDim2.new]
      720 LOADN                            R37 1
      721 LOADN                            R38 0
      722 LOADN                            R39 1
      723 MINUS                            R40 R31
      724 CALL                             R36 4 1
      725 SETTABLEKS                       R36 R35 K14 ["Size"]
      727 MOVE                             R36 R30
      728 CALL                             R33 3 1
      729 SETTABLEKS                       R33 R32 K129 ["Contents"]
      731 GETUPVAL                         R33 5
      732 GETTABLEKS                       R33 R33 K39 ["createElement"]
      734 GETUPVAL                         R34 7
      735 DUPTABLE                         R35 K147 [{["AutomaticSize"], ["LayoutOrder"] = 2, ["Style"], ["Text"], ["TextWrapped"] = True}]
      736 GETIMPORT                        R36 K149 [Enum.AutomaticSize.XY]
      738 SETTABLEKS                       R36 R35 K144 ["AutomaticSize"]
      740 GETTABLEKS                       R36 R3 K124 ["ErrorTextStyle"]
      742 SETTABLEKS                       R36 R35 K2 ["Style"]
      744 GETTABLEKS                       R36 R1 K11 ["ErrorText"]
      746 SETTABLEKS                       R36 R35 K66 ["Text"]
      748 CALL                             R33 2 1
      749 SETTABLEKS                       R33 R32 K11 ["ErrorText"]
      751 MOVE                             R30 R32
      752 GETIMPORT                        R32 K25 [UDim2.fromOffset]
      754 LOADN                            R33 0
      755 MOVE                             R34 R31
      756 CALL                             R32 2 1
      757 ADD                              R11 R11 R32
      758 GETUPVAL                         R32 5
      759 GETTABLEKS                       R32 R32 K39 ["createElement"]
      761 GETUPVAL                         R34 0
      762 JUMPIFNOT                        R34 ; [+2]
      763 GETUPVAL                         R33 13
      764 JUMP                             ; [+1]
      765 LOADK                            R33 K142 ["Frame"]
      766 GETUPVAL                         R34 14
      767 DUPTABLE                         R35 K150 [{["AnchorPoint"], ["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Position"], ["Size"]}]
      768 GETTABLEKS                       R36 R1 K43 ["AnchorPoint"]
      770 SETTABLEKS                       R36 R35 K43 ["AnchorPoint"]
      772 GETTABLEKS                       R36 R1 K126 ["LayoutOrder"]
      774 SETTABLEKS                       R36 R35 K126 ["LayoutOrder"]
      776 GETTABLEKS                       R36 R1 K44 ["Position"]
      778 SETTABLEKS                       R36 R35 K44 ["Position"]
      780 SETTABLEKS                       R11 R35 K14 ["Size"]
      782 GETUPVAL                         R37 0
      783 JUMPIFNOT                        R37 ; [+18]
      784 NEWTABLE                         R36 1 0
      786 GETUPVAL                         R37 2
      787 GETTABLEKS                       R37 R37 K12 ["Tag"]
      789 GETUPVAL                         R38 8
      790 LOADK                            R39 K151 ["Component-SelectInput X-ColumnM"]
      791 JUMPIFNOT                        R10 ; [+2]
      792 LOADK                            R40 K152 ["HasError"]
      793 JUMP                             ; [+1]
      794 LOADNIL                          R40
      795 JUMPIFNOT                        R8 ; [+2]
      796 LOADK                            R41 K9 ["modern"]
      797 JUMP                             ; [+1]
      798 LOADNIL                          R41
      799 CALL                             R38 3 1
      800 SETTABLE                         R38 R36 R37
      801 JUMP                             ; [+1]
      802 LOADNIL                          R36
      803 CALL                             R34 2 1
      804 MOVE                             R35 R30
      805 CALL                             R32 3 -1
      806 RETURN                           R32 -1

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
       18 GETTABLEKS                       R3 R0 K2 ["UI"]
       20 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K9 ["withContext"]
       25 GETIMPORT                        R4 K6 [require]
       27 GETTABLEKS                       R5 R0 K4 ["Parent"]
       29 GETTABLEKS                       R5 R5 K10 ["Dash"]
       31 CALL                             R4 1 1
       32 GETTABLEKS                       R5 R4 K11 ["join"]
       34 GETTABLEKS                       R7 R0 K4 ["Parent"]
       36 LOADK                            R9 K12 ["React"]
       37 NAMECALL                         R7 R7 K13 ["FindFirstChild"]
       39 CALL                             R7 2 1
       40 JUMPIFNOT                        R7 ; [+8]
       41 GETIMPORT                        R6 K6 [require]
       43 GETTABLEKS                       R7 R0 K4 ["Parent"]
       45 GETTABLEKS                       R7 R7 K12 ["React"]
       47 CALL                             R6 1 1
       48 JUMP                             ; [+1]
       49 LOADNIL                          R6
       50 GETIMPORT                        R7 K6 [require]
       52 GETTABLEKS                       R8 R0 K14 ["Styling"]
       54 GETTABLEKS                       R8 R8 K15 ["supportsStyleSheets"]
       56 CALL                             R7 1 1
       57 GETTABLEKS                       R8 R0 K2 ["UI"]
       59 GETIMPORT                        R9 K6 [require]
       61 GETTABLEKS                       R10 R8 K16 ["Components"]
       63 GETTABLEKS                       R10 R10 K17 ["Container"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K6 [require]
       68 GETTABLEKS                       R11 R8 K16 ["Components"]
       70 GETTABLEKS                       R11 R11 K18 ["DropdownMenu"]
       72 CALL                             R10 1 1
       73 GETIMPORT                        R11 K6 [require]
       75 GETTABLEKS                       R12 R8 K16 ["Components"]
       77 GETTABLEKS                       R12 R12 K19 ["Image"]
       79 CALL                             R11 1 1
       80 GETIMPORT                        R12 K6 [require]
       82 GETTABLEKS                       R13 R8 K16 ["Components"]
       84 GETTABLEKS                       R13 R13 K20 ["Pane"]
       86 CALL                             R12 1 1
       87 GETIMPORT                        R13 K6 [require]
       89 GETTABLEKS                       R14 R8 K16 ["Components"]
       91 GETTABLEKS                       R14 R14 K21 ["RoundBox"]
       93 CALL                             R13 1 1
       94 GETIMPORT                        R14 K6 [require]
       96 GETTABLEKS                       R15 R8 K16 ["Components"]
       98 GETTABLEKS                       R15 R15 K22 ["TextLabel"]
      100 CALL                             R14 1 1
      101 GETIMPORT                        R15 K6 [require]
      103 GETTABLEKS                       R16 R8 K16 ["Components"]
      105 GETTABLEKS                       R16 R16 K23 ["Tooltip"]
      107 CALL                             R15 1 1
      108 GETIMPORT                        R16 K6 [require]
      110 GETTABLEKS                       R17 R0 K14 ["Styling"]
      112 GETTABLEKS                       R17 R17 K24 ["hasTag"]
      114 CALL                             R16 1 1
      115 GETIMPORT                        R17 K6 [require]
      117 GETTABLEKS                       R18 R0 K14 ["Styling"]
      119 GETTABLEKS                       R18 R18 K25 ["joinTags"]
      121 CALL                             R17 1 1
      122 GETIMPORT                        R18 K6 [require]
      124 GETTABLEKS                       R19 R0 K26 ["Util"]
      126 CALL                             R18 1 1
      127 GETTABLEKS                       R19 R18 K27 ["prioritize"]
      129 GETIMPORT                        R20 K6 [require]
      131 GETTABLEKS                       R21 R0 K26 ["Util"]
      133 GETTABLEKS                       R21 R21 K28 ["StyleModifier"]
      135 CALL                             R20 1 1
      136 GETIMPORT                        R21 K6 [require]
      138 GETTABLEKS                       R22 R0 K26 ["Util"]
      140 GETTABLEKS                       R22 R22 K29 ["Typecheck"]
      142 CALL                             R21 1 1
      143 GETIMPORT                        R22 K6 [require]
      145 GETIMPORT                        R23 K1 [script]
      147 GETTABLEKS                       R23 R23 K30 ["styles"]
      149 CALL                             R22 1 1
      150 GETTABLEKS                       R23 R1 K31 ["PureComponent"]
      152 LOADK                            R25 K32 ["SelectInput"]
      153 NAMECALL                         R23 R23 K33 ["extend"]
      155 CALL                             R23 2 1
      156 GETTABLEKS                       R24 R21 K34 ["wrap"]
      158 MOVE                             R25 R23
      159 GETIMPORT                        R26 K1 [script]
      161 CALL                             R24 2 0
      162 GETTABLEKS                       R24 R18 K35 ["isInputMainPress"]
      164 DUPTABLE                         R25 K39 [{["Enabled"] = True, ["ShowSelection"] = True}]
      165 SETTABLEKS                       R25 R23 K40 ["defaultProps"]
      167 LOADNIL                          R25
      168 JUMPIF                           R7 ; [+3]
      169 DUPCLOSURE                       R25 K41 [PROTO_0]
      170 CAPTURE                          VAL R20
      171 CAPTURE                          VAL R1
      172 NEWCLOSURE                       R26 P1
      173 CAPTURE                          VAL R7
      174 CAPTURE                          REF R25
      175 CAPTURE                          VAL R24
      176 SETTABLEKS                       R26 R23 K42 ["init"]
      178 JUMPIF                           R7 ; [+4]
      179 NEWCLOSURE                       R26 P2
      180 CAPTURE                          REF R25
      181 SETTABLEKS                       R26 R23 K43 ["getDerivedStateFromProps"]
      183 DUPCLOSURE                       R26 K44 [PROTO_8]
      184 CAPTURE                          VAL R7
      185 CAPTURE                          VAL R16
      186 CAPTURE                          VAL R6
      187 CAPTURE                          VAL R19
      188 CAPTURE                          VAL R22
      189 CAPTURE                          VAL R1
      190 CAPTURE                          VAL R11
      191 CAPTURE                          VAL R14
      192 CAPTURE                          VAL R17
      193 CAPTURE                          VAL R10
      194 CAPTURE                          VAL R9
      195 CAPTURE                          VAL R13
      196 CAPTURE                          VAL R15
      197 CAPTURE                          VAL R12
      198 CAPTURE                          VAL R5
      199 SETTABLEKS                       R26 R23 K45 ["render"]
      201 MOVE                             R26 R3
      202 DUPTABLE                         R27 K48 [{"Focus", "Stylizer"}]
      203 GETTABLEKS                       R28 R2 K46 ["Focus"]
      205 SETTABLEKS                       R28 R27 K46 ["Focus"]
      207 JUMPIFNOT                        R7 ; [+2]
      208 LOADNIL                          R28
      209 JUMP                             ; [+2]
      210 GETTABLEKS                       R28 R2 K47 ["Stylizer"]
      212 SETTABLEKS                       R28 R27 K47 ["Stylizer"]
      214 CALL                             R26 1 1
      215 MOVE                             R27 R23
      216 CALL                             R26 1 1
      217 MOVE                             R23 R26
      218 CLOSEUPVALS                      R25
      219 RETURN                           R23 1
