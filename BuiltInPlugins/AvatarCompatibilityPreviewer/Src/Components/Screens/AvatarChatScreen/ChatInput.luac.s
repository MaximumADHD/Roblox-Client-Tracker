PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isGenerating"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["trimSpaces"]
        8 GETUPVAL                         R1 2
        9 CALL                             R0 1 1
       10 LENGTH                           R1 R0
       11 JUMPIFNOTEQKN                    R1 K2 [0] ; [+5]
       13 GETUPVAL                         R1 3
       14 JUMPIFNOTEQKNIL                  R1 ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 4
       18 LOADK                            R2 K3 [""]
       19 CALL                             R1 1 0
       20 GETUPVAL                         R1 5
       21 LOADNIL                          R2
       22 CALL                             R1 1 0
       23 GETUPVAL                         R1 0
       24 GETTABLEKS                       R1 R1 K4 ["onSubmit"]
       26 MOVE                             R2 R0
       27 GETUPVAL                         R3 3
       28 CALL                             R1 2 0
       29 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pickReferenceImageAsync"]
        3 CALL                             R0 0 1
        4 JUMPIFEQKNIL                     R0 ; [+4]
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useContext"]
        7 GETUPVAL                         R3 2
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 3
       10 GETTABLEKS                       R3 R3 K2 ["createNextOrder"]
       12 CALL                             R3 0 1
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K3 ["useState"]
       16 LOADK                            R5 K4 [""]
       17 CALL                             R4 1 2
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K3 ["useState"]
       21 LOADNIL                          R7
       22 CALL                             R6 1 2
       23 GETUPVAL                         R8 3
       24 GETTABLEKS                       R8 R8 K5 ["useEventCallback"]
       26 NEWCLOSURE                       R9 P0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          VAL R4
       30 CAPTURE                          VAL R6
       31 CAPTURE                          VAL R5
       32 CAPTURE                          VAL R7
       33 CALL                             R8 1 1
       34 GETUPVAL                         R9 3
       35 GETTABLEKS                       R9 R9 K5 ["useEventCallback"]
       37 NEWCLOSURE                       R10 P1
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R7
       40 CALL                             R9 1 1
       41 GETUPVAL                         R10 3
       42 GETTABLEKS                       R10 R10 K5 ["useEventCallback"]
       44 NEWCLOSURE                       R11 P2
       45 CAPTURE                          VAL R7
       46 CALL                             R10 1 1
       47 LENGTH                           R12 R4
       48 LOADN                            R13 0
       49 JUMPIFLT                         R13 R12 ; [+4]
       51 LOADB                            R11 0
       52 JUMPIFEQKNIL                     R6 ; [+4]
       54 GETTABLEKS                       R12 R0 K6 ["isGenerating"]
       56 NOT                              R11 R12
       57 GETUPVAL                         R12 5
       58 CALL                             R12 0 1
       59 JUMPIF                           R12 ; [+138]
       60 GETUPVAL                         R12 1
       61 GETTABLEKS                       R12 R12 K7 ["createElement"]
       63 GETUPVAL                         R13 6
       64 DUPTABLE                         R14 K11 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y padding-y-small padding-left-large padding-right-small stroke-emphasis radius-large", ["LayoutOrder"]}]
       65 GETTABLEKS                       R15 R0 K10 ["LayoutOrder"]
       67 SETTABLEKS                       R15 R14 K10 ["LayoutOrder"]
       69 DUPTABLE                         R15 K14 [{"InputWrap", "Action"}]
       70 GETUPVAL                         R16 1
       71 GETTABLEKS                       R16 R16 K7 ["createElement"]
       73 GETUPVAL                         R17 6
       74 DUPTABLE                         R18 K16 [{["tag"] = "grow auto-y", ["LayoutOrder"]}]
       75 MOVE                             R19 R3
       76 CALL                             R19 0 1
       77 SETTABLEKS                       R19 R18 K10 ["LayoutOrder"]
       79 DUPTABLE                         R19 K18 [{"Input"}]
       80 GETUPVAL                         R20 1
       81 GETTABLEKS                       R20 R20 K7 ["createElement"]
       83 GETUPVAL                         R21 7
       84 DUPTABLE                         R22 K23 [{"text", "placeholder", "onChanged", "onReturnPressed"}]
       85 SETTABLEKS                       R4 R22 K19 ["text"]
       87 GETTABLEKS                       R24 R0 K6 ["isGenerating"]
       89 JUMPIFNOT                        R24 ; [+6]
       90 LOADK                            R25 K24 ["AvatarChatScreen"]
       91 LOADK                            R26 K25 ["InputPlaceholderGenerating"]
       92 NAMECALL                         R23 R1 K26 ["getText"]
       94 CALL                             R23 3 1
       95 JUMP                             ; [+5]
       96 LOADK                            R25 K24 ["AvatarChatScreen"]
       97 LOADK                            R26 K27 ["InputPlaceholder"]
       98 NAMECALL                         R23 R1 K26 ["getText"]
      100 CALL                             R23 3 1
      101 SETTABLEKS                       R23 R22 K20 ["placeholder"]
      103 SETTABLEKS                       R5 R22 K21 ["onChanged"]
      105 SETTABLEKS                       R8 R22 K22 ["onReturnPressed"]
      107 CALL                             R20 2 1
      108 SETTABLEKS                       R20 R19 K17 ["Input"]
      110 CALL                             R16 3 1
      111 SETTABLEKS                       R16 R15 K12 ["InputWrap"]
      113 GETTABLEKS                       R17 R0 K6 ["isGenerating"]
      115 JUMPIFNOT                        R17 ; [+30]
      116 GETUPVAL                         R16 1
      117 GETTABLEKS                       R16 R16 K7 ["createElement"]
      119 GETUPVAL                         R17 8
      120 DUPTABLE                         R18 K34 [{["LayoutOrder"], ["icon"], ["isCircular"] = True, ["size"], ["variant"], ["onActivated"]}]
      121 MOVE                             R19 R3
      122 CALL                             R19 0 1
      123 SETTABLEKS                       R19 R18 K10 ["LayoutOrder"]
      125 GETUPVAL                         R19 9
      126 GETTABLEKS                       R19 R19 K35 ["StopSmall"]
      128 SETTABLEKS                       R19 R18 K28 ["icon"]
      130 GETUPVAL                         R19 10
      131 GETTABLEKS                       R19 R19 K36 ["XSmall"]
      133 SETTABLEKS                       R19 R18 K31 ["size"]
      135 GETUPVAL                         R19 11
      136 GETTABLEKS                       R19 R19 K37 ["Standard"]
      138 SETTABLEKS                       R19 R18 K32 ["variant"]
      140 GETTABLEKS                       R19 R0 K38 ["onCancel"]
      142 SETTABLEKS                       R19 R18 K33 ["onActivated"]
      144 CALL                             R16 2 1
      145 JUMP                             ; [+48]
      146 GETUPVAL                         R16 1
      147 GETTABLEKS                       R16 R16 K7 ["createElement"]
      149 GETUPVAL                         R17 6
      150 DUPTABLE                         R18 K40 [{["LayoutOrder"], ["tag"] = "auto-xy"}]
      151 MOVE                             R19 R3
      152 CALL                             R19 0 1
      153 SETTABLEKS                       R19 R18 K10 ["LayoutOrder"]
      155 DUPTABLE                         R19 K42 [{"Rotated"}]
      156 GETUPVAL                         R20 1
      157 GETTABLEKS                       R20 R20 K7 ["createElement"]
      159 GETUPVAL                         R21 6
      160 DUPTABLE                         R22 K45 [{["tag"] = "auto-xy", ["Rotation"] = -90}]
      161 DUPTABLE                         R23 K47 [{"Submit"}]
      162 GETUPVAL                         R24 1
      163 GETTABLEKS                       R24 R24 K7 ["createElement"]
      165 GETUPVAL                         R25 8
      166 DUPTABLE                         R26 K52 [{["icon"] = "icons/navigation/seeAllArrow_small", ["isCircular"] = True, ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["testId"] = "avatar-chat-send"}]
      167 GETUPVAL                         R27 10
      168 GETTABLEKS                       R27 R27 K36 ["XSmall"]
      170 SETTABLEKS                       R27 R26 K31 ["size"]
      172 JUMPIFNOT                        R11 ; [+4]
      173 GETUPVAL                         R27 11
      174 GETTABLEKS                       R27 R27 K53 ["Emphasis"]
      176 JUMP                             ; [+3]
      177 GETUPVAL                         R27 11
      178 GETTABLEKS                       R27 R27 K37 ["Standard"]
      180 SETTABLEKS                       R27 R26 K32 ["variant"]
      182 NOT                              R27 R11
      183 SETTABLEKS                       R27 R26 K49 ["isDisabled"]
      185 SETTABLEKS                       R8 R26 K33 ["onActivated"]
      187 CALL                             R24 2 1
      188 SETTABLEKS                       R24 R23 K46 ["Submit"]
      190 CALL                             R20 3 1
      191 SETTABLEKS                       R20 R19 K41 ["Rotated"]
      193 CALL                             R16 3 1
      194 SETTABLEKS                       R16 R15 K13 ["Action"]
      196 CALL                             R12 3 -1
      197 RETURN                           R12 -1
      198 GETUPVAL                         R12 1
      199 GETTABLEKS                       R12 R12 K7 ["createElement"]
      201 GETUPVAL                         R13 6
      202 DUPTABLE                         R14 K55 [{["tag"] = "col gap-small size-full-0 auto-y padding-medium stroke-emphasis radius-large", ["LayoutOrder"]}]
      203 GETTABLEKS                       R15 R0 K10 ["LayoutOrder"]
      205 SETTABLEKS                       R15 R14 K10 ["LayoutOrder"]
      207 DUPTABLE                         R15 K58 [{"ReferenceImage", "Input", "Actions"}]
      208 JUMPIFEQKNIL                     R6 ; [+25]
      210 GETUPVAL                         R16 1
      211 GETTABLEKS                       R16 R16 K7 ["createElement"]
      213 GETUPVAL                         R17 6
      214 DUPTABLE                         R18 K60 [{["LayoutOrder"], ["tag"] = "auto-xy", ["testId"] = "avatar-chat-input-reference-image"}]
      215 MOVE                             R19 R3
      216 CALL                             R19 0 1
      217 SETTABLEKS                       R19 R18 K10 ["LayoutOrder"]
      219 DUPTABLE                         R19 K62 [{"Thumbnail"}]
      220 GETUPVAL                         R20 1
      221 GETTABLEKS                       R20 R20 K7 ["createElement"]
      223 GETUPVAL                         R21 12
      224 DUPTABLE                         R22 K65 [{"image", "onRemove"}]
      225 SETTABLEKS                       R6 R22 K63 ["image"]
      227 SETTABLEKS                       R10 R22 K64 ["onRemove"]
      229 CALL                             R20 2 1
      230 SETTABLEKS                       R20 R19 K61 ["Thumbnail"]
      232 CALL                             R16 3 1
      233 JUMP                             ; [+1]
      234 LOADNIL                          R16
      235 SETTABLEKS                       R16 R15 K56 ["ReferenceImage"]
      237 GETUPVAL                         R16 1
      238 GETTABLEKS                       R16 R16 K7 ["createElement"]
      240 GETUPVAL                         R17 7
      241 DUPTABLE                         R18 K66 [{"LayoutOrder", "text", "placeholder", "onChanged", "onReturnPressed"}]
      242 MOVE                             R19 R3
      243 CALL                             R19 0 1
      244 SETTABLEKS                       R19 R18 K10 ["LayoutOrder"]
      246 SETTABLEKS                       R4 R18 K19 ["text"]
      248 GETTABLEKS                       R20 R0 K6 ["isGenerating"]
      250 JUMPIFNOT                        R20 ; [+6]
      251 LOADK                            R21 K24 ["AvatarChatScreen"]
      252 LOADK                            R22 K25 ["InputPlaceholderGenerating"]
      253 NAMECALL                         R19 R1 K26 ["getText"]
      255 CALL                             R19 3 1
      256 JUMP                             ; [+5]
      257 LOADK                            R21 K24 ["AvatarChatScreen"]
      258 LOADK                            R22 K27 ["InputPlaceholder"]
      259 NAMECALL                         R19 R1 K26 ["getText"]
      261 CALL                             R19 3 1
      262 SETTABLEKS                       R19 R18 K20 ["placeholder"]
      264 SETTABLEKS                       R5 R18 K21 ["onChanged"]
      266 SETTABLEKS                       R8 R18 K22 ["onReturnPressed"]
      268 CALL                             R16 2 1
      269 SETTABLEKS                       R16 R15 K17 ["Input"]
      271 GETUPVAL                         R16 1
      272 GETTABLEKS                       R16 R16 K7 ["createElement"]
      274 GETUPVAL                         R17 6
      275 DUPTABLE                         R18 K68 [{["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y", ["LayoutOrder"]}]
      276 MOVE                             R19 R3
      277 CALL                             R19 0 1
      278 SETTABLEKS                       R19 R18 K10 ["LayoutOrder"]
      280 DUPTABLE                         R19 K71 [{"Attach", "Spacer", "Action"}]
      281 GETUPVAL                         R20 1
      282 GETTABLEKS                       R20 R20 K7 ["createElement"]
      284 GETUPVAL                         R21 8
      285 DUPTABLE                         R22 K73 [{["LayoutOrder"], ["icon"], ["isCircular"] = True, ["size"], ["variant"], ["onActivated"], ["testId"] = "avatar-chat-attach-reference-image"}]
      286 MOVE                             R23 R3
      287 CALL                             R23 0 1
      288 SETTABLEKS                       R23 R22 K10 ["LayoutOrder"]
      290 GETUPVAL                         R23 9
      291 GETTABLEKS                       R23 R23 K74 ["PlusLarge"]
      293 SETTABLEKS                       R23 R22 K28 ["icon"]
      295 GETUPVAL                         R23 10
      296 GETTABLEKS                       R23 R23 K36 ["XSmall"]
      298 SETTABLEKS                       R23 R22 K31 ["size"]
      300 GETUPVAL                         R23 11
      301 GETTABLEKS                       R23 R23 K37 ["Standard"]
      303 SETTABLEKS                       R23 R22 K32 ["variant"]
      305 SETTABLEKS                       R9 R22 K33 ["onActivated"]
      307 CALL                             R20 2 1
      308 SETTABLEKS                       R20 R19 K69 ["Attach"]
      310 GETUPVAL                         R20 1
      311 GETTABLEKS                       R20 R20 K7 ["createElement"]
      313 GETUPVAL                         R21 6
      314 DUPTABLE                         R22 K76 [{["tag"] = "fill", ["LayoutOrder"]}]
      315 MOVE                             R23 R3
      316 CALL                             R23 0 1
      317 SETTABLEKS                       R23 R22 K10 ["LayoutOrder"]
      319 CALL                             R20 2 1
      320 SETTABLEKS                       R20 R19 K70 ["Spacer"]
      322 GETTABLEKS                       R21 R0 K6 ["isGenerating"]
      324 JUMPIFNOT                        R21 ; [+30]
      325 GETUPVAL                         R20 1
      326 GETTABLEKS                       R20 R20 K7 ["createElement"]
      328 GETUPVAL                         R21 8
      329 DUPTABLE                         R22 K34 [{["LayoutOrder"], ["icon"], ["isCircular"] = True, ["size"], ["variant"], ["onActivated"]}]
      330 MOVE                             R23 R3
      331 CALL                             R23 0 1
      332 SETTABLEKS                       R23 R22 K10 ["LayoutOrder"]
      334 GETUPVAL                         R23 9
      335 GETTABLEKS                       R23 R23 K35 ["StopSmall"]
      337 SETTABLEKS                       R23 R22 K28 ["icon"]
      339 GETUPVAL                         R23 10
      340 GETTABLEKS                       R23 R23 K36 ["XSmall"]
      342 SETTABLEKS                       R23 R22 K31 ["size"]
      344 GETUPVAL                         R23 11
      345 GETTABLEKS                       R23 R23 K37 ["Standard"]
      347 SETTABLEKS                       R23 R22 K32 ["variant"]
      349 GETTABLEKS                       R23 R0 K38 ["onCancel"]
      351 SETTABLEKS                       R23 R22 K33 ["onActivated"]
      353 CALL                             R20 2 1
      354 JUMP                             ; [+48]
      355 GETUPVAL                         R20 1
      356 GETTABLEKS                       R20 R20 K7 ["createElement"]
      358 GETUPVAL                         R21 6
      359 DUPTABLE                         R22 K40 [{["LayoutOrder"], ["tag"] = "auto-xy"}]
      360 MOVE                             R23 R3
      361 CALL                             R23 0 1
      362 SETTABLEKS                       R23 R22 K10 ["LayoutOrder"]
      364 DUPTABLE                         R23 K42 [{"Rotated"}]
      365 GETUPVAL                         R24 1
      366 GETTABLEKS                       R24 R24 K7 ["createElement"]
      368 GETUPVAL                         R25 6
      369 DUPTABLE                         R26 K45 [{["tag"] = "auto-xy", ["Rotation"] = -90}]
      370 DUPTABLE                         R27 K47 [{"Submit"}]
      371 GETUPVAL                         R28 1
      372 GETTABLEKS                       R28 R28 K7 ["createElement"]
      374 GETUPVAL                         R29 8
      375 DUPTABLE                         R30 K52 [{["icon"] = "icons/navigation/seeAllArrow_small", ["isCircular"] = True, ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["testId"] = "avatar-chat-send"}]
      376 GETUPVAL                         R31 10
      377 GETTABLEKS                       R31 R31 K36 ["XSmall"]
      379 SETTABLEKS                       R31 R30 K31 ["size"]
      381 JUMPIFNOT                        R11 ; [+4]
      382 GETUPVAL                         R31 11
      383 GETTABLEKS                       R31 R31 K53 ["Emphasis"]
      385 JUMP                             ; [+3]
      386 GETUPVAL                         R31 11
      387 GETTABLEKS                       R31 R31 K37 ["Standard"]
      389 SETTABLEKS                       R31 R30 K32 ["variant"]
      391 NOT                              R31 R11
      392 SETTABLEKS                       R31 R30 K49 ["isDisabled"]
      394 SETTABLEKS                       R8 R30 K33 ["onActivated"]
      396 CALL                             R28 2 1
      397 SETTABLEKS                       R28 R27 K46 ["Submit"]
      399 CALL                             R24 3 1
      400 SETTABLEKS                       R24 R23 K41 ["Rotated"]
      402 CALL                             R20 3 1
      403 SETTABLEKS                       R20 R19 K13 ["Action"]
      405 CALL                             R16 3 1
      406 SETTABLEKS                       R16 R15 K57 ["Actions"]
      408 CALL                             R12 3 -1
      409 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["Foundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R4 K11 ["Enums"]
       37 GETTABLEKS                       R5 R5 K12 ["ButtonVariant"]
       39 GETTABLEKS                       R6 R4 K11 ["Enums"]
       41 GETTABLEKS                       R6 R6 K13 ["IconName"]
       43 GETTABLEKS                       R7 R4 K11 ["Enums"]
       45 GETTABLEKS                       R7 R7 K14 ["InputSize"]
       47 GETTABLEKS                       R8 R4 K15 ["IconButton"]
       49 GETTABLEKS                       R9 R4 K16 ["View"]
       51 GETIMPORT                        R10 K5 [require]
       53 GETTABLEKS                       R11 R0 K17 ["Src"]
       55 GETTABLEKS                       R11 R11 K18 ["Components"]
       57 GETTABLEKS                       R11 R11 K19 ["Screens"]
       59 GETTABLEKS                       R11 R11 K20 ["AvatarChatScreen"]
       61 GETTABLEKS                       R11 R11 K21 ["ReferenceImageThumbnail"]
       63 CALL                             R10 1 1
       64 GETIMPORT                        R11 K5 [require]
       66 GETTABLEKS                       R12 R0 K17 ["Src"]
       68 GETTABLEKS                       R12 R12 K18 ["Components"]
       70 GETTABLEKS                       R12 R12 K22 ["AvatarCreationContext"]
       72 CALL                             R11 1 1
       73 GETIMPORT                        R12 K5 [require]
       75 GETTABLEKS                       R13 R0 K17 ["Src"]
       77 GETTABLEKS                       R13 R13 K18 ["Components"]
       79 GETTABLEKS                       R13 R13 K19 ["Screens"]
       81 GETTABLEKS                       R13 R13 K20 ["AvatarChatScreen"]
       83 GETTABLEKS                       R13 R13 K23 ["ExpandingTextBox"]
       85 CALL                             R12 1 1
       86 GETIMPORT                        R13 K5 [require]
       88 GETTABLEKS                       R14 R0 K17 ["Src"]
       90 GETTABLEKS                       R14 R14 K24 ["Util"]
       92 GETTABLEKS                       R14 R14 K25 ["StringUtil"]
       94 CALL                             R13 1 1
       95 GETIMPORT                        R14 K5 [require]
       97 GETTABLEKS                       R15 R0 K17 ["Src"]
       99 GETTABLEKS                       R15 R15 K26 ["Flags"]
      101 GETTABLEKS                       R15 R15 K27 ["getFFlagAvatarPreviewerAvatarCreationReferenceImage"]
      103 CALL                             R14 1 1
      104 GETTABLEKS                       R15 R1 K28 ["ContextServices"]
      106 GETTABLEKS                       R15 R15 K29 ["Localization"]
      108 DUPCLOSURE                       R16 K30 [PROTO_4]
      109 CAPTURE                          VAL R15
      110 CAPTURE                          VAL R2
      111 CAPTURE                          VAL R11
      112 CAPTURE                          VAL R3
      113 CAPTURE                          VAL R13
      114 CAPTURE                          VAL R14
      115 CAPTURE                          VAL R9
      116 CAPTURE                          VAL R12
      117 CAPTURE                          VAL R8
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R7
      120 CAPTURE                          VAL R5
      121 CAPTURE                          VAL R10
      122 RETURN                           R16 1
