PROTO_0:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+5]
        3 JUMPIFNOTEQKS                    R0 K0 [""] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_0]
        2 NAMECALL                         R0 R0 K1 ["map"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_2]
        2 NAMECALL                         R0 R0 K1 ["map"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 MOVE                             R1 R0
        3 RETURN                           R1 1
        4 LOADB                            R1 0
        5 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_4]
        2 NAMECALL                         R0 R0 K1 ["map"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 GETIMPORT                        R1 K2 [UDim.new]
        2 LOADN                            R2 0
        3 JUMPIFNOT                        R0 ; [+2]
        4 GETUPVAL                         R3 0
        5 JUMP                             ; [+1]
        6 LOADN                            R3 0
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Size"]
        3 GETTABLEKS                       R1 R1 K1 ["Size_400"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["Gap"]
        8 GETTABLEKS                       R2 R2 K3 ["Small"]
       10 ADD                              R0 R1 R2
       11 GETIMPORT                        R1 K6 [UDim2.fromOffset]
       13 MINUS                            R2 R0
       14 LOADN                            R3 0
       15 CALL                             R1 2 1
       16 GETUPVAL                         R2 1
       17 NEWCLOSURE                       R4 P0
       18 CAPTURE                          VAL R0
       19 NAMECALL                         R2 R2 K7 ["map"]
       21 CALL                             R2 2 1
       22 RETURN                           R1 2

PROTO_8:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+5]
        3 JUMPIFNOTEQKS                    R0 K0 [""] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_8]
        2 NAMECALL                         R0 R0 K1 ["map"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_10:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+5]
        3 JUMPIFNOTEQKS                    R0 K0 [""] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_10]
        2 NAMECALL                         R0 R0 K1 ["map"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_12:
        0 JUMPIFNOT                        R0 ; [+6]
        1 GETIMPORT                        R1 K2 [UDim.new]
        3 LOADN                            R2 0
        4 LOADN                            R3 24
        5 CALL                             R1 2 1
        6 RETURN                           R1 1
        7 GETIMPORT                        R1 K2 [UDim.new]
        9 LOADN                            R2 0
       10 LOADN                            R3 0
       11 CALL                             R1 2 1
       12 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["Hooks"]
        5 GETTABLEKS                       R2 R2 K1 ["useTokens"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 MOVE                             R4 R2
       10 GETTABLEKS                       R5 R0 K2 ["type"]
       12 CALL                             R3 2 1
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R5 R0 K3 ["image"]
       16 CALL                             R4 1 1
       17 GETUPVAL                         R5 4
       18 GETTABLEKS                       R5 R5 K4 ["useMemo"]
       20 NEWCLOSURE                       R6 P0
       21 CAPTURE                          VAL R4
       22 NEWTABLE                         R7 0 1
       24 MOVE                             R8 R4
       25 SETLIST                          R7 R8 1 [1]
       27 CALL                             R5 2 1
       28 GETUPVAL                         R6 4
       29 GETTABLEKS                       R6 R6 K4 ["useMemo"]
       31 NEWCLOSURE                       R7 P1
       32 CAPTURE                          VAL R5
       33 NEWTABLE                         R8 0 1
       35 MOVE                             R9 R5
       36 SETLIST                          R8 R9 1 [1]
       38 CALL                             R6 2 1
       39 GETUPVAL                         R7 3
       40 GETTABLEKS                       R8 R0 K5 ["showIndeterminateProgressIndicator"]
       42 CALL                             R7 1 1
       43 LOADNIL                          R8
       44 LOADNIL                          R9
       45 GETUPVAL                         R10 5
       46 CALL                             R10 0 1
       47 JUMPIFNOT                        R10 ; [+27]
       48 GETUPVAL                         R10 4
       49 GETTABLEKS                       R10 R10 K4 ["useMemo"]
       51 NEWCLOSURE                       R11 P2
       52 CAPTURE                          REF R7
       53 NEWTABLE                         R12 0 1
       55 MOVE                             R13 R7
       56 SETLIST                          R12 R13 1 [1]
       58 CALL                             R10 2 1
       59 MOVE                             R7 R10
       60 GETUPVAL                         R10 4
       61 GETTABLEKS                       R10 R10 K4 ["useMemo"]
       63 NEWCLOSURE                       R11 P3
       64 CAPTURE                          VAL R2
       65 CAPTURE                          REF R7
       66 NEWTABLE                         R12 0 2
       68 MOVE                             R13 R2
       69 MOVE                             R14 R7
       70 SETLIST                          R12 R13 2 [1]
       72 CALL                             R10 2 2
       73 MOVE                             R8 R10
       74 MOVE                             R9 R11
       75 GETUPVAL                         R10 3
       76 GETTABLEKS                       R11 R0 K6 ["title"]
       78 CALL                             R10 1 1
       79 GETUPVAL                         R11 4
       80 GETTABLEKS                       R11 R11 K4 ["useMemo"]
       82 NEWCLOSURE                       R12 P4
       83 CAPTURE                          VAL R10
       84 NEWTABLE                         R13 0 1
       86 MOVE                             R14 R10
       87 SETLIST                          R13 R14 1 [1]
       89 CALL                             R11 2 1
       90 GETUPVAL                         R12 3
       91 GETTABLEKS                       R13 R0 K7 ["description"]
       93 CALL                             R12 1 1
       94 GETUPVAL                         R13 4
       95 GETTABLEKS                       R13 R13 K4 ["useMemo"]
       97 NEWCLOSURE                       R14 P5
       98 CAPTURE                          VAL R12
       99 NEWTABLE                         R15 0 1
      101 MOVE                             R16 R12
      102 SETLIST                          R15 R16 1 [1]
      104 CALL                             R13 2 1
      105 GETUPVAL                         R14 6
      106 GETUPVAL                         R15 1
      107 GETTABLEKS                       R15 R15 K8 ["View"]
      109 DUPTABLE                         R16 K14 [{["tag"], ["onAbsoluteSizeChanged"], ["testId"] = "--dialog", ["Size"]}]
      110 NEWTABLE                         R17 4 0
      112 LOADB                            R18 1
      113 SETTABLEKS                       R18 R17 K15 ["component-dialog-view col flex-y-between bg-surface-200"]
      115 GETTABLEKS                       R19 R0 K16 ["resizable"]
      117 NOT                              R18 R19
      118 SETTABLEKS                       R18 R17 K17 ["auto-y"]
      120 GETTABLEKS                       R19 R0 K18 ["isContentFullBleed"]
      122 NOT                              R18 R19
      123 SETTABLEKS                       R18 R17 K19 ["gap-small padding-x-large padding-y-medium"]
      125 SETTABLEKS                       R17 R16 K9 ["tag"]
      127 GETTABLEKS                       R17 R0 K10 ["onAbsoluteSizeChanged"]
      129 SETTABLEKS                       R17 R16 K10 ["onAbsoluteSizeChanged"]
      131 GETTABLEKS                       R18 R0 K16 ["resizable"]
      133 JUMPIFNOT                        R18 ; [+6]
      134 GETIMPORT                        R17 K22 [UDim2.fromScale]
      136 LOADN                            R18 1
      137 LOADN                            R19 1
      138 CALL                             R17 2 1
      139 JUMP                             ; [+7]
      140 GETIMPORT                        R17 K24 [UDim2.fromOffset]
      142 GETTABLEKS                       R19 R0 K26 ["width"]
      144 ORK                              R18 R19 K25 [350]
      145 LOADN                            R19 0
      146 CALL                             R17 2 1
      147 SETTABLEKS                       R17 R16 K13 ["Size"]
      149 DUPTABLE                         R17 K29 [{"IconAndTextRow", "ButtonGroup"}]
      150 GETUPVAL                         R18 6
      151 GETUPVAL                         R19 1
      152 GETTABLEKS                       R19 R19 K8 ["View"]
      154 DUPTABLE                         R20 K31 [{"tag", "LayoutOrder"}]
      155 NEWTABLE                         R21 4 0
      157 LOADB                            R22 1
      158 SETTABLEKS                       R22 R21 K32 ["row flex-x-between items-start gap-medium size-full-0"]
      160 GETTABLEKS                       R23 R0 K16 ["resizable"]
      162 NOT                              R22 R23
      163 SETTABLEKS                       R22 R21 K17 ["auto-y"]
      165 GETTABLEKS                       R23 R0 K16 ["resizable"]
      167 JUMPIFEQKB                       R23 TRUE ; [+2]
      169 LOADB                            R22 0 +1
      170 LOADB                            R22 1
      171 SETTABLEKS                       R22 R21 K33 ["grow"]
      173 GETTABLEKS                       R23 R0 K18 ["isContentFullBleed"]
      175 NOT                              R22 R23
      176 SETTABLEKS                       R22 R21 K34 ["padding-bottom-medium"]
      178 SETTABLEKS                       R21 R20 K9 ["tag"]
      180 MOVE                             R21 R1
      181 CALL                             R21 0 1
      182 SETTABLEKS                       R21 R20 K30 ["LayoutOrder"]
      184 DUPTABLE                         R21 K38 [{"Image", "Icon", "TextColumn"}]
      185 GETUPVAL                         R22 6
      186 GETUPVAL                         R23 1
      187 GETTABLEKS                       R23 R23 K35 ["Image"]
      189 DUPTABLE                         R24 K41 [{["tag"], ["Image"], ["Visible"], ["Size"], ["LayoutOrder"], ["testId"] = "--dialog-thumbnail"}]
      190 GETUPVAL                         R26 5
      191 CALL                             R26 0 1
      192 JUMPIFNOT                        R26 ; [+2]
      193 LOADK                            R25 K42 ["radius-small size-900-900"]
      194 JUMP                             ; [+1]
      195 LOADNIL                          R25
      196 SETTABLEKS                       R25 R24 K9 ["tag"]
      198 SETTABLEKS                       R4 R24 K35 ["Image"]
      200 SETTABLEKS                       R5 R24 K39 ["Visible"]
      202 GETUPVAL                         R26 5
      203 CALL                             R26 0 1
      204 JUMPIF                           R26 ; [+6]
      205 GETIMPORT                        R25 K24 [UDim2.fromOffset]
      207 LOADN                            R26 36
      208 LOADN                            R27 36
      209 CALL                             R25 2 1
      210 JUMP                             ; [+1]
      211 LOADNIL                          R25
      212 SETTABLEKS                       R25 R24 K13 ["Size"]
      214 MOVE                             R25 R1
      215 CALL                             R25 0 1
      216 SETTABLEKS                       R25 R24 K30 ["LayoutOrder"]
      218 GETUPVAL                         R26 5
      219 CALL                             R26 0 1
      220 JUMPIF                           R26 ; [+15]
      221 DUPTABLE                         R25 K44 [{"UICorner"}]
      222 GETUPVAL                         R26 6
      223 LOADK                            R27 K43 ["UICorner"]
      224 DUPTABLE                         R28 K46 [{"CornerRadius"}]
      225 GETIMPORT                        R29 K49 [UDim.new]
      227 LOADN                            R30 0
      228 LOADN                            R31 4
      229 CALL                             R29 2 1
      230 SETTABLEKS                       R29 R28 K45 ["CornerRadius"]
      232 CALL                             R26 2 1
      233 SETTABLEKS                       R26 R25 K43 ["UICorner"]
      235 JUMP                             ; [+1]
      236 LOADNIL                          R25
      237 CALL                             R22 3 1
      238 SETTABLEKS                       R22 R21 K35 ["Image"]
      240 JUMPIFNOT                        R3 ; [+39]
      241 GETUPVAL                         R22 6
      242 GETUPVAL                         R23 1
      243 GETTABLEKS                       R23 R23 K36 ["Icon"]
      245 DUPTABLE                         R24 K55 [{["name"], ["size"], ["style"], ["variant"], ["Visible"], ["LayoutOrder"], ["testId"] = "--dialog-icon"}]
      246 GETTABLEKS                       R25 R3 K56 ["icon"]
      248 SETTABLEKS                       R25 R24 K50 ["name"]
      250 GETUPVAL                         R25 1
      251 GETTABLEKS                       R25 R25 K57 ["Enums"]
      253 GETTABLEKS                       R25 R25 K58 ["IconSize"]
      255 GETTABLEKS                       R25 R25 K59 ["Large"]
      257 SETTABLEKS                       R25 R24 K51 ["size"]
      259 GETTABLEKS                       R25 R3 K60 ["color"]
      261 SETTABLEKS                       R25 R24 K52 ["style"]
      263 GETUPVAL                         R25 1
      264 GETTABLEKS                       R25 R25 K57 ["Enums"]
      266 GETTABLEKS                       R25 R25 K61 ["IconVariant"]
      268 GETTABLEKS                       R25 R25 K62 ["Filled"]
      270 SETTABLEKS                       R25 R24 K53 ["variant"]
      272 SETTABLEKS                       R6 R24 K39 ["Visible"]
      274 MOVE                             R25 R1
      275 CALL                             R25 0 1
      276 SETTABLEKS                       R25 R24 K30 ["LayoutOrder"]
      278 CALL                             R22 2 1
      279 JUMP                             ; [+1]
      280 LOADNIL                          R22
      281 SETTABLEKS                       R22 R21 K36 ["Icon"]
      283 GETUPVAL                         R22 6
      284 GETUPVAL                         R23 1
      285 GETTABLEKS                       R23 R23 K8 ["View"]
      287 DUPTABLE                         R24 K64 [{["tag"] = "col fill gap-medium auto-y", ["LayoutOrder"]}]
      288 MOVE                             R25 R1
      289 CALL                             R25 0 1
      290 SETTABLEKS                       R25 R24 K30 ["LayoutOrder"]
      292 DUPTABLE                         R25 K68 [{"Title", "Description", "Children"}]
      293 GETUPVAL                         R26 6
      294 GETUPVAL                         R27 1
      295 GETTABLEKS                       R27 R27 K69 ["Text"]
      297 DUPTABLE                         R28 K72 [{["tag"] = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left text-align-y-center", ["Text"], ["Visible"], ["LayoutOrder"], ["testId"] = "--dialog-title"}]
      298 SETTABLEKS                       R10 R28 K69 ["Text"]
      300 SETTABLEKS                       R11 R28 K39 ["Visible"]
      302 MOVE                             R29 R1
      303 CALL                             R29 0 1
      304 SETTABLEKS                       R29 R28 K30 ["LayoutOrder"]
      306 CALL                             R26 2 1
      307 SETTABLEKS                       R26 R25 K65 ["Title"]
      309 GETUPVAL                         R26 6
      310 GETUPVAL                         R27 1
      311 GETTABLEKS                       R27 R27 K69 ["Text"]
      313 DUPTABLE                         R28 K75 [{["tag"] = "grow size-full-0 auto-y text-body-small text-wrap text-align-x-left text-align-y-top", ["Text"], ["Visible"], ["LayoutOrder"], ["testId"] = "--dialog-description"}]
      314 SETTABLEKS                       R12 R28 K69 ["Text"]
      316 SETTABLEKS                       R13 R28 K39 ["Visible"]
      318 MOVE                             R29 R1
      319 CALL                             R29 0 1
      320 SETTABLEKS                       R29 R28 K30 ["LayoutOrder"]
      322 DUPTABLE                         R29 K78 [{"ProgressSpinner", "SpinnerPadding"}]
      323 GETUPVAL                         R30 6
      324 GETUPVAL                         R31 1
      325 GETTABLEKS                       R31 R31 K79 ["Progress"]
      327 DUPTABLE                         R32 K83 [{["shape"], ["size"], ["Visible"], ["Position"], ["testId"] = "--dialog-progress"}]
      328 GETUPVAL                         R33 1
      329 GETTABLEKS                       R33 R33 K57 ["Enums"]
      331 GETTABLEKS                       R33 R33 K84 ["ProgressShape"]
      333 GETTABLEKS                       R33 R33 K85 ["Circle"]
      335 SETTABLEKS                       R33 R32 K80 ["shape"]
      337 GETUPVAL                         R33 1
      338 GETTABLEKS                       R33 R33 K57 ["Enums"]
      340 GETTABLEKS                       R33 R33 K86 ["ProgressSize"]
      342 GETTABLEKS                       R33 R33 K87 ["Small"]
      344 SETTABLEKS                       R33 R32 K51 ["size"]
      346 SETTABLEKS                       R7 R32 K39 ["Visible"]
      348 GETUPVAL                         R34 5
      349 CALL                             R34 0 1
      350 JUMPIFNOT                        R34 ; [+2]
      351 MOVE                             R33 R8
      352 JUMP                             ; [+5]
      353 GETIMPORT                        R33 K24 [UDim2.fromOffset]
      355 LOADN                            R34 -24
      356 LOADN                            R35 1
      357 CALL                             R33 2 1
      358 SETTABLEKS                       R33 R32 K81 ["Position"]
      360 CALL                             R30 2 1
      361 SETTABLEKS                       R30 R29 K76 ["ProgressSpinner"]
      363 GETUPVAL                         R30 6
      364 LOADK                            R31 K88 ["UIPadding"]
      365 DUPTABLE                         R32 K90 [{"PaddingLeft"}]
      366 GETUPVAL                         R34 5
      367 CALL                             R34 0 1
      368 JUMPIFNOT                        R34 ; [+2]
      369 MOVE                             R33 R9
      370 JUMP                             ; [+4]
      371 DUPCLOSURE                       R35 K91 [PROTO_12]
      372 NAMECALL                         R33 R7 K92 ["map"]
      374 CALL                             R33 2 1
      375 SETTABLEKS                       R33 R32 K89 ["PaddingLeft"]
      377 CALL                             R30 2 1
      378 SETTABLEKS                       R30 R29 K77 ["SpinnerPadding"]
      380 CALL                             R26 3 1
      381 SETTABLEKS                       R26 R25 K66 ["Description"]
      383 GETUPVAL                         R27 4
      384 GETTABLEKS                       R27 R27 K67 ["Children"]
      386 GETTABLEKS                       R27 R27 K93 ["count"]
      388 GETTABLEKS                       R28 R0 K94 ["children"]
      390 CALL                             R27 1 1
      391 LOADN                            R28 0
      392 JUMPIFNOTLT                      R28 R27 ; [+43]
      394 GETUPVAL                         R26 6
      395 GETUPVAL                         R27 1
      396 GETTABLEKS                       R27 R27 K8 ["View"]
      398 DUPTABLE                         R28 K96 [{["tag"], ["Size"], ["LayoutOrder"], ["testId"] = "--dialog-children"}]
      399 NEWTABLE                         R29 4 0
      401 LOADB                            R30 1
      402 SETTABLEKS                       R30 R29 K97 ["col gap-medium"]
      404 GETTABLEKS                       R31 R0 K16 ["resizable"]
      406 NOT                              R30 R31
      407 SETTABLEKS                       R30 R29 K98 ["size-full-0 auto-y"]
      409 GETTABLEKS                       R31 R0 K18 ["isContentFullBleed"]
      411 NOT                              R30 R31
      412 SETTABLEKS                       R30 R29 K99 ["padding-right-small"]
      414 SETTABLEKS                       R29 R28 K9 ["tag"]
      416 GETTABLEKS                       R30 R0 K16 ["resizable"]
      418 JUMPIFNOT                        R30 ; [+6]
      419 GETIMPORT                        R29 K22 [UDim2.fromScale]
      421 LOADN                            R30 1
      422 LOADN                            R31 1
      423 CALL                             R29 2 1
      424 JUMP                             ; [+1]
      425 LOADNIL                          R29
      426 SETTABLEKS                       R29 R28 K13 ["Size"]
      428 MOVE                             R29 R1
      429 CALL                             R29 0 1
      430 SETTABLEKS                       R29 R28 K30 ["LayoutOrder"]
      432 GETTABLEKS                       R29 R0 K94 ["children"]
      434 CALL                             R26 3 1
      435 JUMP                             ; [+1]
      436 LOADNIL                          R26
      437 SETTABLEKS                       R26 R25 K67 ["Children"]
      439 CALL                             R22 3 1
      440 SETTABLEKS                       R22 R21 K37 ["TextColumn"]
      442 CALL                             R18 3 1
      443 SETTABLEKS                       R18 R17 K27 ["IconAndTextRow"]
      445 GETTABLEKS                       R19 R0 K18 ["isContentFullBleed"]
      447 JUMPIFNOT                        R19 ; [+67]
      448 GETUPVAL                         R18 6
      449 GETUPVAL                         R19 1
      450 GETTABLEKS                       R19 R19 K8 ["View"]
      452 DUPTABLE                         R20 K101 [{["LayoutOrder"], ["tag"] = "col size-full-0 auto-y"}]
      453 MOVE                             R21 R1
      454 CALL                             R21 0 1
      455 SETTABLEKS                       R21 R20 K30 ["LayoutOrder"]
      457 DUPTABLE                         R21 K104 [{"Divider", "Padding"}]
      458 GETUPVAL                         R22 6
      459 GETUPVAL                         R23 1
      460 GETTABLEKS                       R23 R23 K102 ["Divider"]
      462 DUPTABLE                         R24 K105 [{"LayoutOrder"}]
      463 MOVE                             R25 R1
      464 CALL                             R25 0 1
      465 SETTABLEKS                       R25 R24 K30 ["LayoutOrder"]
      467 CALL                             R22 2 1
      468 SETTABLEKS                       R22 R21 K102 ["Divider"]
      470 GETUPVAL                         R22 6
      471 GETUPVAL                         R23 1
      472 GETTABLEKS                       R23 R23 K8 ["View"]
      474 DUPTABLE                         R24 K107 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y padding-x-large padding-y-large"}]
      475 MOVE                             R25 R1
      476 CALL                             R25 0 1
      477 SETTABLEKS                       R25 R24 K30 ["LayoutOrder"]
      479 DUPTABLE                         R25 K109 [{"Actions"}]
      480 GETUPVAL                         R26 6
      481 GETUPVAL                         R27 7
      482 DUPTABLE                         R28 K115 [{"primaryAction", "secondaryAction", "tertiaryAction", "tertiaryActionVariant", "footerContent"}]
      483 GETTABLEKS                       R29 R0 K110 ["primaryAction"]
      485 SETTABLEKS                       R29 R28 K110 ["primaryAction"]
      487 GETTABLEKS                       R29 R0 K111 ["secondaryAction"]
      489 SETTABLEKS                       R29 R28 K111 ["secondaryAction"]
      491 GETTABLEKS                       R29 R0 K112 ["tertiaryAction"]
      493 SETTABLEKS                       R29 R28 K112 ["tertiaryAction"]
      495 GETTABLEKS                       R29 R0 K113 ["tertiaryActionVariant"]
      497 SETTABLEKS                       R29 R28 K113 ["tertiaryActionVariant"]
      499 GETUPVAL                         R30 8
      500 JUMPIFNOT                        R30 ; [+3]
      501 GETTABLEKS                       R29 R0 K114 ["footerContent"]
      503 JUMP                             ; [+1]
      504 LOADNIL                          R29
      505 SETTABLEKS                       R29 R28 K114 ["footerContent"]
      507 CALL                             R26 2 1
      508 SETTABLEKS                       R26 R25 K108 ["Actions"]
      510 CALL                             R22 3 1
      511 SETTABLEKS                       R22 R21 K103 ["Padding"]
      513 CALL                             R18 3 1
      514 JUMP                             ; [+32]
      515 GETUPVAL                         R18 6
      516 GETUPVAL                         R19 7
      517 DUPTABLE                         R20 K116 [{"LayoutOrder", "primaryAction", "secondaryAction", "tertiaryAction", "tertiaryActionVariant", "footerContent"}]
      518 MOVE                             R21 R1
      519 CALL                             R21 0 1
      520 SETTABLEKS                       R21 R20 K30 ["LayoutOrder"]
      522 GETTABLEKS                       R21 R0 K110 ["primaryAction"]
      524 SETTABLEKS                       R21 R20 K110 ["primaryAction"]
      526 GETTABLEKS                       R21 R0 K111 ["secondaryAction"]
      528 SETTABLEKS                       R21 R20 K111 ["secondaryAction"]
      530 GETTABLEKS                       R21 R0 K112 ["tertiaryAction"]
      532 SETTABLEKS                       R21 R20 K112 ["tertiaryAction"]
      534 GETTABLEKS                       R21 R0 K113 ["tertiaryActionVariant"]
      536 SETTABLEKS                       R21 R20 K113 ["tertiaryActionVariant"]
      538 GETUPVAL                         R22 8
      539 JUMPIFNOT                        R22 ; [+3]
      540 GETTABLEKS                       R21 R0 K114 ["footerContent"]
      542 JUMP                             ; [+1]
      543 LOADNIL                          R21
      544 SETTABLEKS                       R21 R20 K114 ["footerContent"]
      546 CALL                             R18 2 1
      547 SETTABLEKS                       R18 R17 K28 ["ButtonGroup"]
      549 CALL                             R14 3 -1
      550 CLOSEUPVALS                      R7
      551 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StudioFoundation"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R0 K7 ["Components"]
       13 GETTABLEKS                       R3 R3 K8 ["Dialog"]
       15 GETTABLEKS                       R3 R3 K9 ["DialogButtonGroup"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K6 [require]
       20 GETTABLEKS                       R4 R1 K10 ["Foundation"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R1 K11 ["Framework"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R1 K12 ["React"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K6 [require]
       35 GETTABLEKS                       R7 R0 K13 ["Types"]
       37 CALL                             R6 1 1
       38 GETIMPORT                        R7 K6 [require]
       40 GETTABLEKS                       R8 R0 K14 ["SharedFlags"]
       42 GETTABLEKS                       R8 R8 K15 ["getFFlagStudioFoundationOpenPlaceDialogFixes"]
       44 CALL                             R7 1 1
       45 GETIMPORT                        R8 K6 [require]
       47 GETTABLEKS                       R9 R0 K16 ["Hooks"]
       49 GETTABLEKS                       R9 R9 K17 ["useBindable"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K6 [require]
       54 GETTABLEKS                       R10 R0 K7 ["Components"]
       56 GETTABLEKS                       R10 R10 K8 ["Dialog"]
       58 GETTABLEKS                       R10 R10 K18 ["useDialogIconProps"]
       60 CALL                             R9 1 1
       61 GETIMPORT                        R10 K6 [require]
       63 GETTABLEKS                       R11 R0 K14 ["SharedFlags"]
       65 GETTABLEKS                       R11 R11 K19 ["getFFlagStudioFoundationDialogFooterContent"]
       67 CALL                             R10 1 1
       68 CALL                             R10 0 1
       69 GETTABLEKS                       R11 R4 K20 ["Util"]
       71 GETTABLEKS                       R11 R11 K21 ["counter"]
       73 GETTABLEKS                       R12 R5 K22 ["createElement"]
       75 DUPCLOSURE                       R13 K23 [PROTO_13]
       76 CAPTURE                          VAL R11
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R9
       79 CAPTURE                          VAL R8
       80 CAPTURE                          VAL R5
       81 CAPTURE                          VAL R7
       82 CAPTURE                          VAL R12
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R10
       85 GETTABLEKS                       R14 R5 K24 ["memo"]
       87 MOVE                             R15 R13
       88 CALL                             R14 1 -1
       89 RETURN                           R14 -1
