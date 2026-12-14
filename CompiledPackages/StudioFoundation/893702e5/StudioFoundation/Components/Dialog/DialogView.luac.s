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
       43 GETUPVAL                         R8 4
       44 GETTABLEKS                       R8 R8 K4 ["useMemo"]
       46 NEWCLOSURE                       R9 P2
       47 CAPTURE                          VAL R7
       48 NEWTABLE                         R10 0 1
       50 MOVE                             R11 R7
       51 SETLIST                          R10 R11 1 [1]
       53 CALL                             R8 2 1
       54 GETUPVAL                         R9 4
       55 GETTABLEKS                       R9 R9 K4 ["useMemo"]
       57 NEWCLOSURE                       R10 P3
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R8
       60 NEWTABLE                         R11 0 2
       62 MOVE                             R12 R2
       63 MOVE                             R13 R8
       64 SETLIST                          R11 R12 2 [1]
       66 CALL                             R9 2 2
       67 GETUPVAL                         R11 3
       68 GETTABLEKS                       R12 R0 K6 ["title"]
       70 CALL                             R11 1 1
       71 GETUPVAL                         R12 4
       72 GETTABLEKS                       R12 R12 K4 ["useMemo"]
       74 NEWCLOSURE                       R13 P4
       75 CAPTURE                          VAL R11
       76 NEWTABLE                         R14 0 1
       78 MOVE                             R15 R11
       79 SETLIST                          R14 R15 1 [1]
       81 CALL                             R12 2 1
       82 GETUPVAL                         R13 3
       83 GETTABLEKS                       R14 R0 K7 ["description"]
       85 CALL                             R13 1 1
       86 GETUPVAL                         R14 4
       87 GETTABLEKS                       R14 R14 K4 ["useMemo"]
       89 NEWCLOSURE                       R15 P5
       90 CAPTURE                          VAL R13
       91 NEWTABLE                         R16 0 1
       93 MOVE                             R17 R13
       94 SETLIST                          R16 R17 1 [1]
       96 CALL                             R14 2 1
       97 GETUPVAL                         R15 5
       98 GETUPVAL                         R16 1
       99 GETTABLEKS                       R16 R16 K8 ["View"]
      101 DUPTABLE                         R17 K14 [{["tag"], ["onAbsoluteSizeChanged"], ["testId"] = "--dialog", ["Size"]}]
      102 NEWTABLE                         R18 4 0
      104 LOADB                            R19 1
      105 SETTABLEKS                       R19 R18 K15 ["component-dialog-view col flex-y-between bg-surface-200"]
      107 GETTABLEKS                       R20 R0 K16 ["resizable"]
      109 NOT                              R19 R20
      110 SETTABLEKS                       R19 R18 K17 ["auto-y"]
      112 GETTABLEKS                       R20 R0 K18 ["isContentFullBleed"]
      114 NOT                              R19 R20
      115 SETTABLEKS                       R19 R18 K19 ["gap-small padding-x-large padding-y-medium"]
      117 SETTABLEKS                       R18 R17 K9 ["tag"]
      119 GETTABLEKS                       R18 R0 K10 ["onAbsoluteSizeChanged"]
      121 SETTABLEKS                       R18 R17 K10 ["onAbsoluteSizeChanged"]
      123 GETTABLEKS                       R19 R0 K16 ["resizable"]
      125 JUMPIFNOT                        R19 ; [+6]
      126 GETIMPORT                        R18 K22 [UDim2.fromScale]
      128 LOADN                            R19 1
      129 LOADN                            R20 1
      130 CALL                             R18 2 1
      131 JUMP                             ; [+7]
      132 GETIMPORT                        R18 K24 [UDim2.fromOffset]
      134 GETTABLEKS                       R20 R0 K26 ["width"]
      136 ORK                              R19 R20 K25 [350]
      137 LOADN                            R20 0
      138 CALL                             R18 2 1
      139 SETTABLEKS                       R18 R17 K13 ["Size"]
      141 DUPTABLE                         R18 K29 [{"IconAndTextRow", "ButtonGroup"}]
      142 GETUPVAL                         R19 5
      143 GETUPVAL                         R20 1
      144 GETTABLEKS                       R20 R20 K8 ["View"]
      146 DUPTABLE                         R21 K31 [{"tag", "LayoutOrder"}]
      147 NEWTABLE                         R22 4 0
      149 LOADB                            R23 1
      150 SETTABLEKS                       R23 R22 K32 ["row flex-x-between items-start gap-medium size-full-0"]
      152 GETTABLEKS                       R24 R0 K16 ["resizable"]
      154 NOT                              R23 R24
      155 SETTABLEKS                       R23 R22 K17 ["auto-y"]
      157 GETTABLEKS                       R24 R0 K16 ["resizable"]
      159 JUMPIFEQKB                       R24 TRUE ; [+2]
      161 LOADB                            R23 0 +1
      162 LOADB                            R23 1
      163 SETTABLEKS                       R23 R22 K33 ["grow"]
      165 GETTABLEKS                       R24 R0 K18 ["isContentFullBleed"]
      167 NOT                              R23 R24
      168 SETTABLEKS                       R23 R22 K34 ["padding-bottom-medium"]
      170 SETTABLEKS                       R22 R21 K9 ["tag"]
      172 MOVE                             R22 R1
      173 CALL                             R22 0 1
      174 SETTABLEKS                       R22 R21 K30 ["LayoutOrder"]
      176 DUPTABLE                         R22 K38 [{"Image", "Icon", "TextColumn"}]
      177 GETUPVAL                         R23 5
      178 GETUPVAL                         R24 1
      179 GETTABLEKS                       R24 R24 K35 ["Image"]
      181 DUPTABLE                         R25 K42 [{["tag"] = "size-900-900 radius-small", ["Image"], ["Visible"], ["LayoutOrder"], ["testId"] = "--dialog-thumbnail"}]
      182 SETTABLEKS                       R4 R25 K35 ["Image"]
      184 SETTABLEKS                       R5 R25 K40 ["Visible"]
      186 MOVE                             R26 R1
      187 CALL                             R26 0 1
      188 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      190 CALL                             R23 2 1
      191 SETTABLEKS                       R23 R22 K35 ["Image"]
      193 JUMPIFNOT                        R3 ; [+39]
      194 GETUPVAL                         R23 5
      195 GETUPVAL                         R24 1
      196 GETTABLEKS                       R24 R24 K36 ["Icon"]
      198 DUPTABLE                         R25 K48 [{["name"], ["size"], ["style"], ["variant"], ["Visible"], ["LayoutOrder"], ["testId"] = "--dialog-icon"}]
      199 GETTABLEKS                       R26 R3 K49 ["icon"]
      201 SETTABLEKS                       R26 R25 K43 ["name"]
      203 GETUPVAL                         R26 1
      204 GETTABLEKS                       R26 R26 K50 ["Enums"]
      206 GETTABLEKS                       R26 R26 K51 ["IconSize"]
      208 GETTABLEKS                       R26 R26 K52 ["Large"]
      210 SETTABLEKS                       R26 R25 K44 ["size"]
      212 GETTABLEKS                       R26 R3 K53 ["color"]
      214 SETTABLEKS                       R26 R25 K45 ["style"]
      216 GETUPVAL                         R26 1
      217 GETTABLEKS                       R26 R26 K50 ["Enums"]
      219 GETTABLEKS                       R26 R26 K54 ["IconVariant"]
      221 GETTABLEKS                       R26 R26 K55 ["Filled"]
      223 SETTABLEKS                       R26 R25 K46 ["variant"]
      225 SETTABLEKS                       R6 R25 K40 ["Visible"]
      227 MOVE                             R26 R1
      228 CALL                             R26 0 1
      229 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      231 CALL                             R23 2 1
      232 JUMP                             ; [+1]
      233 LOADNIL                          R23
      234 SETTABLEKS                       R23 R22 K36 ["Icon"]
      236 GETUPVAL                         R23 5
      237 GETUPVAL                         R24 1
      238 GETTABLEKS                       R24 R24 K8 ["View"]
      240 DUPTABLE                         R25 K56 [{"tag", "Size", "LayoutOrder"}]
      241 NEWTABLE                         R26 2 0
      243 LOADB                            R27 1
      244 SETTABLEKS                       R27 R26 K57 ["col fill gap-medium"]
      246 GETTABLEKS                       R28 R0 K16 ["resizable"]
      248 NOT                              R27 R28
      249 SETTABLEKS                       R27 R26 K17 ["auto-y"]
      251 SETTABLEKS                       R26 R25 K9 ["tag"]
      253 GETTABLEKS                       R27 R0 K16 ["resizable"]
      255 JUMPIFNOT                        R27 ; [+6]
      256 GETIMPORT                        R26 K22 [UDim2.fromScale]
      258 LOADN                            R27 0
      259 LOADN                            R28 1
      260 CALL                             R26 2 1
      261 JUMP                             ; [+1]
      262 LOADNIL                          R26
      263 SETTABLEKS                       R26 R25 K13 ["Size"]
      265 MOVE                             R26 R1
      266 CALL                             R26 0 1
      267 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      269 DUPTABLE                         R26 K61 [{"Title", "Description", "Children"}]
      270 GETUPVAL                         R27 5
      271 GETUPVAL                         R28 1
      272 GETTABLEKS                       R28 R28 K62 ["Text"]
      274 DUPTABLE                         R29 K65 [{["tag"] = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left text-align-y-center", ["Text"], ["Visible"], ["LayoutOrder"], ["testId"] = "--dialog-title"}]
      275 SETTABLEKS                       R11 R29 K62 ["Text"]
      277 SETTABLEKS                       R12 R29 K40 ["Visible"]
      279 MOVE                             R30 R1
      280 CALL                             R30 0 1
      281 SETTABLEKS                       R30 R29 K30 ["LayoutOrder"]
      283 CALL                             R27 2 1
      284 SETTABLEKS                       R27 R26 K58 ["Title"]
      286 GETUPVAL                         R27 5
      287 GETUPVAL                         R28 1
      288 GETTABLEKS                       R28 R28 K62 ["Text"]
      290 DUPTABLE                         R29 K69 [{["tag"] = "grow size-full-0 auto-y text-body-small text-wrap text-align-x-left text-align-y-top", ["Text"], ["Visible"], ["padding"], ["LayoutOrder"], ["testId"] = "--dialog-description"}]
      291 SETTABLEKS                       R13 R29 K62 ["Text"]
      293 SETTABLEKS                       R14 R29 K40 ["Visible"]
      295 DUPTABLE                         R30 K71 [{"left"}]
      296 SETTABLEKS                       R10 R30 K70 ["left"]
      298 SETTABLEKS                       R30 R29 K67 ["padding"]
      300 MOVE                             R30 R1
      301 CALL                             R30 0 1
      302 SETTABLEKS                       R30 R29 K30 ["LayoutOrder"]
      304 DUPTABLE                         R30 K73 [{"ProgressSpinner"}]
      305 GETUPVAL                         R31 5
      306 GETUPVAL                         R32 1
      307 GETTABLEKS                       R32 R32 K74 ["Progress"]
      309 DUPTABLE                         R33 K78 [{["shape"], ["size"], ["Visible"], ["Position"], ["testId"] = "--dialog-progress"}]
      310 GETUPVAL                         R34 1
      311 GETTABLEKS                       R34 R34 K50 ["Enums"]
      313 GETTABLEKS                       R34 R34 K79 ["ProgressShape"]
      315 GETTABLEKS                       R34 R34 K80 ["Circle"]
      317 SETTABLEKS                       R34 R33 K75 ["shape"]
      319 GETUPVAL                         R34 1
      320 GETTABLEKS                       R34 R34 K50 ["Enums"]
      322 GETTABLEKS                       R34 R34 K81 ["ProgressSize"]
      324 GETTABLEKS                       R34 R34 K82 ["Small"]
      326 SETTABLEKS                       R34 R33 K44 ["size"]
      328 SETTABLEKS                       R8 R33 K40 ["Visible"]
      330 SETTABLEKS                       R9 R33 K76 ["Position"]
      332 CALL                             R31 2 1
      333 SETTABLEKS                       R31 R30 K72 ["ProgressSpinner"]
      335 CALL                             R27 3 1
      336 SETTABLEKS                       R27 R26 K59 ["Description"]
      338 GETUPVAL                         R28 4
      339 GETTABLEKS                       R28 R28 K60 ["Children"]
      341 GETTABLEKS                       R28 R28 K83 ["count"]
      343 GETTABLEKS                       R29 R0 K84 ["children"]
      345 CALL                             R28 1 1
      346 LOADN                            R29 0
      347 JUMPIFNOTLT                      R29 R28 ; [+39]
      349 GETUPVAL                         R27 5
      350 GETUPVAL                         R28 1
      351 GETTABLEKS                       R28 R28 K8 ["View"]
      353 DUPTABLE                         R29 K86 [{["tag"], ["LayoutOrder"], ["testId"] = "--dialog-children"}]
      354 NEWTABLE                         R30 4 0
      356 LOADB                            R31 1
      357 SETTABLEKS                       R31 R30 K87 ["col gap-medium size-full-0"]
      359 GETTABLEKS                       R32 R0 K16 ["resizable"]
      361 NOT                              R31 R32
      362 SETTABLEKS                       R31 R30 K17 ["auto-y"]
      364 GETTABLEKS                       R32 R0 K16 ["resizable"]
      366 JUMPIFEQKB                       R32 TRUE ; [+2]
      368 LOADB                            R31 0 +1
      369 LOADB                            R31 1
      370 SETTABLEKS                       R31 R30 K33 ["grow"]
      372 GETTABLEKS                       R32 R0 K18 ["isContentFullBleed"]
      374 NOT                              R31 R32
      375 SETTABLEKS                       R31 R30 K88 ["padding-right-small"]
      377 SETTABLEKS                       R30 R29 K9 ["tag"]
      379 MOVE                             R30 R1
      380 CALL                             R30 0 1
      381 SETTABLEKS                       R30 R29 K30 ["LayoutOrder"]
      383 GETTABLEKS                       R30 R0 K84 ["children"]
      385 CALL                             R27 3 1
      386 JUMP                             ; [+1]
      387 LOADNIL                          R27
      388 SETTABLEKS                       R27 R26 K60 ["Children"]
      390 CALL                             R23 3 1
      391 SETTABLEKS                       R23 R22 K37 ["TextColumn"]
      393 CALL                             R19 3 1
      394 SETTABLEKS                       R19 R18 K27 ["IconAndTextRow"]
      396 GETTABLEKS                       R20 R0 K18 ["isContentFullBleed"]
      398 JUMPIFNOT                        R20 ; [+67]
      399 GETUPVAL                         R19 5
      400 GETUPVAL                         R20 1
      401 GETTABLEKS                       R20 R20 K8 ["View"]
      403 DUPTABLE                         R21 K90 [{["LayoutOrder"], ["tag"] = "col size-full-0 auto-y"}]
      404 MOVE                             R22 R1
      405 CALL                             R22 0 1
      406 SETTABLEKS                       R22 R21 K30 ["LayoutOrder"]
      408 DUPTABLE                         R22 K93 [{"Divider", "Padding"}]
      409 GETUPVAL                         R23 5
      410 GETUPVAL                         R24 1
      411 GETTABLEKS                       R24 R24 K91 ["Divider"]
      413 DUPTABLE                         R25 K94 [{"LayoutOrder"}]
      414 MOVE                             R26 R1
      415 CALL                             R26 0 1
      416 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      418 CALL                             R23 2 1
      419 SETTABLEKS                       R23 R22 K91 ["Divider"]
      421 GETUPVAL                         R23 5
      422 GETUPVAL                         R24 1
      423 GETTABLEKS                       R24 R24 K8 ["View"]
      425 DUPTABLE                         R25 K96 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y padding-x-large padding-y-large"}]
      426 MOVE                             R26 R1
      427 CALL                             R26 0 1
      428 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      430 DUPTABLE                         R26 K98 [{"Actions"}]
      431 GETUPVAL                         R27 5
      432 GETUPVAL                         R28 6
      433 DUPTABLE                         R29 K104 [{"primaryAction", "secondaryAction", "tertiaryAction", "tertiaryActionVariant", "footerContent"}]
      434 GETTABLEKS                       R30 R0 K99 ["primaryAction"]
      436 SETTABLEKS                       R30 R29 K99 ["primaryAction"]
      438 GETTABLEKS                       R30 R0 K100 ["secondaryAction"]
      440 SETTABLEKS                       R30 R29 K100 ["secondaryAction"]
      442 GETTABLEKS                       R30 R0 K101 ["tertiaryAction"]
      444 SETTABLEKS                       R30 R29 K101 ["tertiaryAction"]
      446 GETTABLEKS                       R30 R0 K102 ["tertiaryActionVariant"]
      448 SETTABLEKS                       R30 R29 K102 ["tertiaryActionVariant"]
      450 GETUPVAL                         R31 7
      451 JUMPIFNOT                        R31 ; [+3]
      452 GETTABLEKS                       R30 R0 K103 ["footerContent"]
      454 JUMP                             ; [+1]
      455 LOADNIL                          R30
      456 SETTABLEKS                       R30 R29 K103 ["footerContent"]
      458 CALL                             R27 2 1
      459 SETTABLEKS                       R27 R26 K97 ["Actions"]
      461 CALL                             R23 3 1
      462 SETTABLEKS                       R23 R22 K92 ["Padding"]
      464 CALL                             R19 3 1
      465 JUMP                             ; [+32]
      466 GETUPVAL                         R19 5
      467 GETUPVAL                         R20 6
      468 DUPTABLE                         R21 K105 [{"LayoutOrder", "primaryAction", "secondaryAction", "tertiaryAction", "tertiaryActionVariant", "footerContent"}]
      469 MOVE                             R22 R1
      470 CALL                             R22 0 1
      471 SETTABLEKS                       R22 R21 K30 ["LayoutOrder"]
      473 GETTABLEKS                       R22 R0 K99 ["primaryAction"]
      475 SETTABLEKS                       R22 R21 K99 ["primaryAction"]
      477 GETTABLEKS                       R22 R0 K100 ["secondaryAction"]
      479 SETTABLEKS                       R22 R21 K100 ["secondaryAction"]
      481 GETTABLEKS                       R22 R0 K101 ["tertiaryAction"]
      483 SETTABLEKS                       R22 R21 K101 ["tertiaryAction"]
      485 GETTABLEKS                       R22 R0 K102 ["tertiaryActionVariant"]
      487 SETTABLEKS                       R22 R21 K102 ["tertiaryActionVariant"]
      489 GETUPVAL                         R23 7
      490 JUMPIFNOT                        R23 ; [+3]
      491 GETTABLEKS                       R22 R0 K103 ["footerContent"]
      493 JUMP                             ; [+1]
      494 LOADNIL                          R22
      495 SETTABLEKS                       R22 R21 K103 ["footerContent"]
      497 CALL                             R19 2 1
      498 SETTABLEKS                       R19 R18 K28 ["ButtonGroup"]
      500 CALL                             R15 3 -1
      501 RETURN                           R15 -1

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
       40 GETTABLEKS                       R8 R0 K14 ["Hooks"]
       42 GETTABLEKS                       R8 R8 K15 ["useBindable"]
       44 CALL                             R7 1 1
       45 GETIMPORT                        R8 K6 [require]
       47 GETTABLEKS                       R9 R0 K7 ["Components"]
       49 GETTABLEKS                       R9 R9 K8 ["Dialog"]
       51 GETTABLEKS                       R9 R9 K16 ["useDialogIconProps"]
       53 CALL                             R8 1 1
       54 GETIMPORT                        R9 K6 [require]
       56 GETTABLEKS                       R10 R0 K17 ["SharedFlags"]
       58 GETTABLEKS                       R10 R10 K18 ["getFFlagStudioFoundationDialogFooterContent"]
       60 CALL                             R9 1 1
       61 CALL                             R9 0 1
       62 GETTABLEKS                       R10 R4 K19 ["Util"]
       64 GETTABLEKS                       R10 R10 K20 ["counter"]
       66 GETTABLEKS                       R11 R5 K21 ["createElement"]
       68 DUPCLOSURE                       R12 K22 [PROTO_12]
       69 CAPTURE                          VAL R10
       70 CAPTURE                          VAL R3
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R7
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R11
       75 CAPTURE                          VAL R2
       76 CAPTURE                          VAL R9
       77 GETTABLEKS                       R13 R5 K23 ["memo"]
       79 MOVE                             R14 R12
       80 CALL                             R13 1 -1
       81 RETURN                           R13 -1
