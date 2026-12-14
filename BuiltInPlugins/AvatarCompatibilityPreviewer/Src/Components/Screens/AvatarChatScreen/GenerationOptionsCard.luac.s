PROTO_0:
        0 JUMPIFNOTEQKS                    R0 K0 ["efficient"] ; [+3]
        2 LOADN                            R1 1
        3 RETURN                           R1 1
        4 JUMPIFNOTEQKS                    R0 K1 ["quality"] ; [+3]
        6 LOADN                            R1 3
        7 RETURN                           R1 1
        8 LOADN                            R1 2
        9 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setEffort"]
        3 GETUPVAL                         R3 1
        4 GETTABLE                         R2 R3 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["setPipeline"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["value"]
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createNextOrder"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R4 2
        9 CALL                             R4 0 1
       10 JUMPIFNOT                        R4 ; [+2]
       11 GETUPVAL                         R3 3
       12 JUMP                             ; [+1]
       13 GETUPVAL                         R3 4
       14 NEWTABLE                         R4 0 0
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K2 ["useEventCallback"]
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          VAL R0
       21 CAPTURE                          UPVAL U5
       22 CALL                             R5 1 1
       23 GETUPVAL                         R6 6
       24 CALL                             R6 0 1
       25 JUMPIFNOT                        R6 ; [+365]
       26 NEWTABLE                         R6 0 0
       28 GETUPVAL                         R8 7
       29 CALL                             R8 0 1
       30 JUMPIFNOT                        R8 ; [+11]
       31 NEWTABLE                         R7 0 2
       33 GETUPVAL                         R8 8
       34 GETUPVAL                         R10 9
       35 FASTCALL1                        TABLE_UNPACK R10 ; [+2]
       36 GETIMPORT                        R9 K5 [table.unpack]
       38 CALL                             R9 1 -1
       39 SETLIST                          R7 R8 -1 [1]
       41 JUMP                             ; [+1]
       42 GETUPVAL                         R7 9
       43 MOVE                             R8 R7
       44 LOADNIL                          R9
       45 LOADNIL                          R10
       46 FORGPREP                         R8
       47 GETTABLEKS                       R14 R0 K6 ["pipeline"]
       49 GETTABLEKS                       R15 R12 K7 ["value"]
       51 JUMPIFEQ                         R14 R15 ; [+2]
       53 LOADB                            R13 0 +1
       54 LOADB                            R13 1
       55 LOADK                            R14 K8 ["%*Divider"]
       56 GETTABLEKS                       R16 R12 K7 ["value"]
       58 NAMECALL                         R14 R14 K9 ["format"]
       60 CALL                             R14 2 1
       61 GETUPVAL                         R15 10
       62 GETTABLEKS                       R15 R15 K10 ["createElement"]
       64 GETUPVAL                         R16 11
       65 DUPTABLE                         R17 K12 [{"LayoutOrder"}]
       66 MOVE                             R18 R2
       67 CALL                             R18 0 1
       68 SETTABLEKS                       R18 R17 K11 ["LayoutOrder"]
       70 CALL                             R15 2 1
       71 SETTABLE                         R15 R6 R14
       72 GETTABLEKS                       R14 R12 K7 ["value"]
       74 GETUPVAL                         R15 10
       75 GETTABLEKS                       R15 R15 K10 ["createElement"]
       77 GETUPVAL                         R16 12
       78 DUPTABLE                         R17 K15 [{["tag"] = "col size-full-0 auto-y padding-x-medium padding-y-small", ["LayoutOrder"]}]
       79 MOVE                             R18 R2
       80 CALL                             R18 0 1
       81 SETTABLEKS                       R18 R17 K11 ["LayoutOrder"]
       83 DUPTABLE                         R18 K17 [{"Row"}]
       84 GETUPVAL                         R19 10
       85 GETTABLEKS                       R19 R19 K10 ["createElement"]
       87 GETUPVAL                         R20 13
       88 DUPTABLE                         R21 K23 [{"LayoutOrder", "isChecked", "setChecked", "label", "description", "testId"}]
       89 MOVE                             R22 R2
       90 CALL                             R22 0 1
       91 SETTABLEKS                       R22 R21 K11 ["LayoutOrder"]
       93 SETTABLEKS                       R13 R21 K18 ["isChecked"]
       95 NEWCLOSURE                       R22 P1
       96 CAPTURE                          VAL R0
       97 CAPTURE                          VAL R12
       98 SETTABLEKS                       R22 R21 K19 ["setChecked"]
      100 LOADK                            R24 K24 ["AvatarChatScreen"]
      101 GETTABLEKS                       R25 R12 K25 ["titleKey"]
      103 NAMECALL                         R22 R1 K26 ["getText"]
      105 CALL                             R22 3 1
      106 SETTABLEKS                       R22 R21 K20 ["label"]
      108 LOADK                            R24 K24 ["AvatarChatScreen"]
      109 GETTABLEKS                       R25 R12 K27 ["detailKey"]
      111 NAMECALL                         R22 R1 K26 ["getText"]
      113 CALL                             R22 3 1
      114 SETTABLEKS                       R22 R21 K21 ["description"]
      116 JUMPIFNOT                        R13 ; [+7]
      117 LOADK                            R22 K28 ["avatar-chat-pipeline--item-%*--selected"]
      118 GETTABLEKS                       R24 R12 K7 ["value"]
      120 NAMECALL                         R22 R22 K9 ["format"]
      122 CALL                             R22 2 1
      123 JUMP                             ; [+6]
      124 LOADK                            R22 K29 ["avatar-chat-pipeline--item-%*"]
      125 GETTABLEKS                       R24 R12 K7 ["value"]
      127 NAMECALL                         R22 R22 K9 ["format"]
      129 CALL                             R22 2 1
      130 SETTABLEKS                       R22 R21 K22 ["testId"]
      132 CALL                             R19 2 1
      133 SETTABLEKS                       R19 R18 K16 ["Row"]
      135 CALL                             R15 3 1
      136 SETTABLE                         R15 R6 R14
      137 FORGLOOP                         R8 2 ; [-91]
      139 GETUPVAL                         R8 10
      140 GETTABLEKS                       R8 R8 K10 ["createElement"]
      142 GETUPVAL                         R9 12
      143 DUPTABLE                         R10 K32 [{["tag"] = "col gap-none size-full-0 auto-y stroke-default radius-large clip", ["LayoutOrder"], ["testId"] = "avatar-chat-generation-options"}]
      144 GETTABLEKS                       R11 R0 K11 ["LayoutOrder"]
      146 SETTABLEKS                       R11 R10 K11 ["LayoutOrder"]
      148 DUPTABLE                         R11 K36 [{"Header", "Clothing", "Additions"}]
      149 GETUPVAL                         R12 10
      150 GETTABLEKS                       R12 R12 K10 ["createElement"]
      152 GETUPVAL                         R13 12
      153 DUPTABLE                         R14 K38 [{["tag"] = "row align-y-center size-full-0 auto-y padding-y-small padding-left-large padding-right-small", ["LayoutOrder"]}]
      154 MOVE                             R15 R2
      155 CALL                             R15 0 1
      156 SETTABLEKS                       R15 R14 K11 ["LayoutOrder"]
      158 DUPTABLE                         R15 K41 [{"Title", "Dismiss"}]
      159 GETUPVAL                         R16 10
      160 GETTABLEKS                       R16 R16 K10 ["createElement"]
      162 GETUPVAL                         R17 14
      163 DUPTABLE                         R18 K44 [{["tag"] = "fill auto-xy text-title-small text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"]}]
      164 LOADK                            R21 K24 ["AvatarChatScreen"]
      165 LOADK                            R22 K45 ["ClothingSetup"]
      166 NAMECALL                         R19 R1 K26 ["getText"]
      168 CALL                             R19 3 1
      169 SETTABLEKS                       R19 R18 K43 ["Text"]
      171 MOVE                             R19 R2
      172 CALL                             R19 0 1
      173 SETTABLEKS                       R19 R18 K11 ["LayoutOrder"]
      175 CALL                             R16 2 1
      176 SETTABLEKS                       R16 R15 K39 ["Title"]
      178 GETUPVAL                         R16 10
      179 GETTABLEKS                       R16 R16 K10 ["createElement"]
      181 GETUPVAL                         R17 15
      182 DUPTABLE                         R18 K51 [{["icon"], ["size"], ["variant"], ["onActivated"], ["LayoutOrder"], ["testId"] = "avatar-chat-generation-options-dismiss"}]
      183 GETUPVAL                         R19 16
      184 GETTABLEKS                       R19 R19 K52 ["X"]
      186 SETTABLEKS                       R19 R18 K46 ["icon"]
      188 GETUPVAL                         R19 17
      189 GETTABLEKS                       R19 R19 K53 ["XSmall"]
      191 SETTABLEKS                       R19 R18 K47 ["size"]
      193 GETUPVAL                         R19 18
      194 GETTABLEKS                       R19 R19 K54 ["Utility"]
      196 SETTABLEKS                       R19 R18 K48 ["variant"]
      198 GETTABLEKS                       R19 R0 K55 ["onDismiss"]
      200 SETTABLEKS                       R19 R18 K49 ["onActivated"]
      202 MOVE                             R19 R2
      203 CALL                             R19 0 1
      204 SETTABLEKS                       R19 R18 K11 ["LayoutOrder"]
      206 CALL                             R16 2 1
      207 SETTABLEKS                       R16 R15 K40 ["Dismiss"]
      209 CALL                             R12 3 1
      210 SETTABLEKS                       R12 R11 K33 ["Header"]
      212 GETUPVAL                         R12 10
      213 GETTABLEKS                       R12 R12 K10 ["createElement"]
      215 GETUPVAL                         R13 12
      216 DUPTABLE                         R14 K57 [{["tag"] = "col size-full-0 auto-y", ["LayoutOrder"]}]
      217 MOVE                             R15 R2
      218 CALL                             R15 0 1
      219 SETTABLEKS                       R15 R14 K11 ["LayoutOrder"]
      221 MOVE                             R15 R6
      222 CALL                             R12 3 1
      223 SETTABLEKS                       R12 R11 K34 ["Clothing"]
      225 GETUPVAL                         R13 19
      226 CALL                             R13 0 1
      227 JUMPIF                           R13 ; [+5]
      228 GETUPVAL                         R13 20
      229 CALL                             R13 0 1
      230 JUMPIF                           R13 ; [+2]
      231 LOADNIL                          R12
      232 JUMP                             ; [+154]
      233 GETUPVAL                         R12 10
      234 GETTABLEKS                       R12 R12 K10 ["createElement"]
      236 GETUPVAL                         R13 12
      237 DUPTABLE                         R14 K57 [{["tag"] = "col size-full-0 auto-y", ["LayoutOrder"]}]
      238 MOVE                             R15 R2
      239 CALL                             R15 0 1
      240 SETTABLEKS                       R15 R14 K11 ["LayoutOrder"]
      242 DUPTABLE                         R15 K61 [{"Divider", "Header", "HeaderDivider", "Checkboxes"}]
      243 GETUPVAL                         R16 10
      244 GETTABLEKS                       R16 R16 K10 ["createElement"]
      246 GETUPVAL                         R17 11
      247 DUPTABLE                         R18 K12 [{"LayoutOrder"}]
      248 MOVE                             R19 R2
      249 CALL                             R19 0 1
      250 SETTABLEKS                       R19 R18 K11 ["LayoutOrder"]
      252 CALL                             R16 2 1
      253 SETTABLEKS                       R16 R15 K58 ["Divider"]
      255 GETUPVAL                         R16 10
      256 GETTABLEKS                       R16 R16 K10 ["createElement"]
      258 GETUPVAL                         R17 12
      259 DUPTABLE                         R18 K63 [{["tag"] = "row size-full-0 auto-y padding-x-large padding-y-medium", ["LayoutOrder"]}]
      260 MOVE                             R19 R2
      261 CALL                             R19 0 1
      262 SETTABLEKS                       R19 R18 K11 ["LayoutOrder"]
      264 DUPTABLE                         R19 K64 [{"Title"}]
      265 GETUPVAL                         R20 10
      266 GETTABLEKS                       R20 R20 K10 ["createElement"]
      268 GETUPVAL                         R21 14
      269 DUPTABLE                         R22 K65 [{["tag"] = "fill auto-xy text-title-small text-align-x-left content-emphasis", ["Text"]}]
      270 LOADK                            R25 K24 ["AvatarChatScreen"]
      271 LOADK                            R26 K66 ["SetupAdditions"]
      272 NAMECALL                         R23 R1 K26 ["getText"]
      274 CALL                             R23 3 1
      275 SETTABLEKS                       R23 R22 K43 ["Text"]
      277 CALL                             R20 2 1
      278 SETTABLEKS                       R20 R19 K39 ["Title"]
      280 CALL                             R16 3 1
      281 SETTABLEKS                       R16 R15 K33 ["Header"]
      283 GETUPVAL                         R16 10
      284 GETTABLEKS                       R16 R16 K10 ["createElement"]
      286 GETUPVAL                         R17 11
      287 DUPTABLE                         R18 K12 [{"LayoutOrder"}]
      288 MOVE                             R19 R2
      289 CALL                             R19 0 1
      290 SETTABLEKS                       R19 R18 K11 ["LayoutOrder"]
      292 CALL                             R16 2 1
      293 SETTABLEKS                       R16 R15 K59 ["HeaderDivider"]
      295 GETUPVAL                         R16 10
      296 GETTABLEKS                       R16 R16 K10 ["createElement"]
      298 GETUPVAL                         R17 12
      299 DUPTABLE                         R18 K15 [{["tag"] = "col size-full-0 auto-y padding-x-medium padding-y-small", ["LayoutOrder"]}]
      300 MOVE                             R19 R2
      301 CALL                             R19 0 1
      302 SETTABLEKS                       R19 R18 K11 ["LayoutOrder"]
      304 DUPTABLE                         R19 K69 [{"R15Plus", "DynamicHead"}]
      305 GETUPVAL                         R21 20
      306 CALL                             R21 0 1
      307 JUMPIF                           R21 ; [+2]
      308 LOADNIL                          R20
      309 JUMP                             ; [+32]
      310 GETUPVAL                         R20 10
      311 GETTABLEKS                       R20 R20 K10 ["createElement"]
      313 GETUPVAL                         R21 13
      314 DUPTABLE                         R22 K71 [{["LayoutOrder"], ["isChecked"], ["setChecked"], ["label"], ["description"], ["testId"] = "avatar-chat-r15-plus"}]
      315 MOVE                             R23 R2
      316 CALL                             R23 0 1
      317 SETTABLEKS                       R23 R22 K11 ["LayoutOrder"]
      319 GETTABLEKS                       R23 R0 K72 ["r15Plus"]
      321 SETTABLEKS                       R23 R22 K18 ["isChecked"]
      323 GETTABLEKS                       R23 R0 K73 ["setR15Plus"]
      325 SETTABLEKS                       R23 R22 K19 ["setChecked"]
      327 LOADK                            R25 K24 ["AvatarChatScreen"]
      328 LOADK                            R26 K74 ["AdvancedBodyMovement"]
      329 NAMECALL                         R23 R1 K26 ["getText"]
      331 CALL                             R23 3 1
      332 SETTABLEKS                       R23 R22 K20 ["label"]
      334 LOADK                            R25 K24 ["AvatarChatScreen"]
      335 LOADK                            R26 K75 ["AdvancedBodyMovementDetail"]
      336 NAMECALL                         R23 R1 K26 ["getText"]
      338 CALL                             R23 3 1
      339 SETTABLEKS                       R23 R22 K21 ["description"]
      341 CALL                             R20 2 1
      342 SETTABLEKS                       R20 R19 K67 ["R15Plus"]
      344 GETUPVAL                         R21 19
      345 CALL                             R21 0 1
      346 JUMPIF                           R21 ; [+2]
      347 LOADNIL                          R20
      348 JUMP                             ; [+32]
      349 GETUPVAL                         R20 10
      350 GETTABLEKS                       R20 R20 K10 ["createElement"]
      352 GETUPVAL                         R21 13
      353 DUPTABLE                         R22 K77 [{["LayoutOrder"], ["isChecked"], ["setChecked"], ["label"], ["description"], ["testId"] = "avatar-chat-dynamic-head"}]
      354 MOVE                             R23 R2
      355 CALL                             R23 0 1
      356 SETTABLEKS                       R23 R22 K11 ["LayoutOrder"]
      358 GETTABLEKS                       R23 R0 K78 ["dynamicHead"]
      360 SETTABLEKS                       R23 R22 K18 ["isChecked"]
      362 GETTABLEKS                       R23 R0 K79 ["setDynamicHead"]
      364 SETTABLEKS                       R23 R22 K19 ["setChecked"]
      366 LOADK                            R25 K24 ["AvatarChatScreen"]
      367 LOADK                            R26 K80 ["ExpressiveFace"]
      368 NAMECALL                         R23 R1 K26 ["getText"]
      370 CALL                             R23 3 1
      371 SETTABLEKS                       R23 R22 K20 ["label"]
      373 LOADK                            R25 K24 ["AvatarChatScreen"]
      374 LOADK                            R26 K81 ["ExpressiveFaceDetail"]
      375 NAMECALL                         R23 R1 K26 ["getText"]
      377 CALL                             R23 3 1
      378 SETTABLEKS                       R23 R22 K21 ["description"]
      380 CALL                             R20 2 1
      381 SETTABLEKS                       R20 R19 K68 ["DynamicHead"]
      383 CALL                             R16 3 1
      384 SETTABLEKS                       R16 R15 K60 ["Checkboxes"]
      386 CALL                             R12 3 1
      387 SETTABLEKS                       R12 R11 K35 ["Additions"]
      389 CALL                             R8 3 -1
      390 RETURN                           R8 -1
      391 MOVE                             R6 R3
      392 LOADNIL                          R7
      393 LOADNIL                          R8
      394 FORGPREP                         R6
      395 LOADK                            R11 K82 ["option-%*"]
      396 MOVE                             R13 R9
      397 NAMECALL                         R11 R11 K9 ["format"]
      399 CALL                             R11 2 1
      400 GETUPVAL                         R12 10
      401 GETTABLEKS                       R12 R12 K10 ["createElement"]
      403 GETUPVAL                         R13 21
      404 DUPTABLE                         R14 K86 [{"option", "order", "pipeline", "setPipeline"}]
      405 SETTABLEKS                       R10 R14 K83 ["option"]
      407 SETTABLEKS                       R9 R14 K84 ["order"]
      409 GETTABLEKS                       R15 R0 K6 ["pipeline"]
      411 SETTABLEKS                       R15 R14 K6 ["pipeline"]
      413 GETTABLEKS                       R15 R0 K85 ["setPipeline"]
      415 SETTABLEKS                       R15 R14 K85 ["setPipeline"]
      417 CALL                             R12 2 1
      418 SETTABLE                         R12 R4 R11
      419 FORGLOOP                         R6 2 ; [-25]
      421 GETUPVAL                         R6 10
      422 GETTABLEKS                       R6 R6 K10 ["createElement"]
      424 GETUPVAL                         R7 12
      425 DUPTABLE                         R8 K32 [{["tag"] = "col gap-none size-full-0 auto-y stroke-default radius-large clip", ["LayoutOrder"], ["testId"] = "avatar-chat-generation-options"}]
      426 GETTABLEKS                       R9 R0 K11 ["LayoutOrder"]
      428 SETTABLEKS                       R9 R8 K11 ["LayoutOrder"]
      430 DUPTABLE                         R9 K91 [{"Header", "Divider", "Choices", "CheckboxDivider", "Checkboxes", "EffortDivider", "Effort"}]
      431 GETUPVAL                         R10 10
      432 GETTABLEKS                       R10 R10 K10 ["createElement"]
      434 GETUPVAL                         R11 12
      435 DUPTABLE                         R12 K38 [{["tag"] = "row align-y-center size-full-0 auto-y padding-y-small padding-left-large padding-right-small", ["LayoutOrder"]}]
      436 MOVE                             R13 R2
      437 CALL                             R13 0 1
      438 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
      440 DUPTABLE                         R13 K41 [{"Title", "Dismiss"}]
      441 GETUPVAL                         R14 10
      442 GETTABLEKS                       R14 R14 K10 ["createElement"]
      444 GETUPVAL                         R15 14
      445 DUPTABLE                         R16 K44 [{["tag"] = "fill auto-xy text-title-small text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"]}]
      446 LOADK                            R19 K24 ["AvatarChatScreen"]
      447 LOADK                            R20 K92 ["GenerateWhat"]
      448 NAMECALL                         R17 R1 K26 ["getText"]
      450 CALL                             R17 3 1
      451 SETTABLEKS                       R17 R16 K43 ["Text"]
      453 MOVE                             R17 R2
      454 CALL                             R17 0 1
      455 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
      457 CALL                             R14 2 1
      458 SETTABLEKS                       R14 R13 K39 ["Title"]
      460 GETUPVAL                         R14 10
      461 GETTABLEKS                       R14 R14 K10 ["createElement"]
      463 GETUPVAL                         R15 15
      464 DUPTABLE                         R16 K51 [{["icon"], ["size"], ["variant"], ["onActivated"], ["LayoutOrder"], ["testId"] = "avatar-chat-generation-options-dismiss"}]
      465 GETUPVAL                         R17 16
      466 GETTABLEKS                       R17 R17 K52 ["X"]
      468 SETTABLEKS                       R17 R16 K46 ["icon"]
      470 GETUPVAL                         R17 17
      471 GETTABLEKS                       R17 R17 K53 ["XSmall"]
      473 SETTABLEKS                       R17 R16 K47 ["size"]
      475 GETUPVAL                         R17 18
      476 GETTABLEKS                       R17 R17 K54 ["Utility"]
      478 SETTABLEKS                       R17 R16 K48 ["variant"]
      480 GETTABLEKS                       R17 R0 K55 ["onDismiss"]
      482 SETTABLEKS                       R17 R16 K49 ["onActivated"]
      484 MOVE                             R17 R2
      485 CALL                             R17 0 1
      486 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
      488 CALL                             R14 2 1
      489 SETTABLEKS                       R14 R13 K40 ["Dismiss"]
      491 CALL                             R10 3 1
      492 SETTABLEKS                       R10 R9 K33 ["Header"]
      494 GETUPVAL                         R10 10
      495 GETTABLEKS                       R10 R10 K10 ["createElement"]
      497 GETUPVAL                         R11 11
      498 DUPTABLE                         R12 K12 [{"LayoutOrder"}]
      499 MOVE                             R13 R2
      500 CALL                             R13 0 1
      501 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
      503 CALL                             R10 2 1
      504 SETTABLEKS                       R10 R9 K58 ["Divider"]
      506 GETUPVAL                         R10 10
      507 GETTABLEKS                       R10 R10 K10 ["createElement"]
      509 GETUPVAL                         R11 12
      510 DUPTABLE                         R12 K94 [{["tag"] = "col gap-xsmall size-full-0 auto-y padding-x-medium padding-y-small", ["LayoutOrder"]}]
      511 MOVE                             R13 R2
      512 CALL                             R13 0 1
      513 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
      515 MOVE                             R13 R4
      516 CALL                             R10 3 1
      517 SETTABLEKS                       R10 R9 K87 ["Choices"]
      519 GETUPVAL                         R11 19
      520 CALL                             R11 0 1
      521 JUMPIF                           R11 ; [+5]
      522 GETUPVAL                         R11 20
      523 CALL                             R11 0 1
      524 JUMPIF                           R11 ; [+2]
      525 LOADNIL                          R10
      526 JUMP                             ; [+10]
      527 GETUPVAL                         R10 10
      528 GETTABLEKS                       R10 R10 K10 ["createElement"]
      530 GETUPVAL                         R11 11
      531 DUPTABLE                         R12 K12 [{"LayoutOrder"}]
      532 MOVE                             R13 R2
      533 CALL                             R13 0 1
      534 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
      536 CALL                             R10 2 1
      537 SETTABLEKS                       R10 R9 K88 ["CheckboxDivider"]
      539 GETUPVAL                         R11 19
      540 CALL                             R11 0 1
      541 JUMPIF                           R11 ; [+5]
      542 GETUPVAL                         R11 20
      543 CALL                             R11 0 1
      544 JUMPIF                           R11 ; [+2]
      545 LOADNIL                          R10
      546 JUMP                             ; [+89]
      547 GETUPVAL                         R10 10
      548 GETTABLEKS                       R10 R10 K10 ["createElement"]
      550 GETUPVAL                         R11 12
      551 DUPTABLE                         R12 K15 [{["tag"] = "col size-full-0 auto-y padding-x-medium padding-y-small", ["LayoutOrder"]}]
      552 MOVE                             R13 R2
      553 CALL                             R13 0 1
      554 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
      556 DUPTABLE                         R13 K95 [{"DynamicHead", "R15Plus"}]
      557 GETUPVAL                         R15 19
      558 CALL                             R15 0 1
      559 JUMPIF                           R15 ; [+2]
      560 LOADNIL                          R14
      561 JUMP                             ; [+32]
      562 GETUPVAL                         R14 10
      563 GETTABLEKS                       R14 R14 K10 ["createElement"]
      565 GETUPVAL                         R15 13
      566 DUPTABLE                         R16 K77 [{["LayoutOrder"], ["isChecked"], ["setChecked"], ["label"], ["description"], ["testId"] = "avatar-chat-dynamic-head"}]
      567 MOVE                             R17 R2
      568 CALL                             R17 0 1
      569 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
      571 GETTABLEKS                       R17 R0 K78 ["dynamicHead"]
      573 SETTABLEKS                       R17 R16 K18 ["isChecked"]
      575 GETTABLEKS                       R17 R0 K79 ["setDynamicHead"]
      577 SETTABLEKS                       R17 R16 K19 ["setChecked"]
      579 LOADK                            R19 K24 ["AvatarChatScreen"]
      580 LOADK                            R20 K96 ["GenerateDynamicHead"]
      581 NAMECALL                         R17 R1 K26 ["getText"]
      583 CALL                             R17 3 1
      584 SETTABLEKS                       R17 R16 K20 ["label"]
      586 LOADK                            R19 K24 ["AvatarChatScreen"]
      587 LOADK                            R20 K97 ["GenerateDynamicHeadDetail"]
      588 NAMECALL                         R17 R1 K26 ["getText"]
      590 CALL                             R17 3 1
      591 SETTABLEKS                       R17 R16 K21 ["description"]
      593 CALL                             R14 2 1
      594 SETTABLEKS                       R14 R13 K68 ["DynamicHead"]
      596 GETUPVAL                         R15 20
      597 CALL                             R15 0 1
      598 JUMPIF                           R15 ; [+2]
      599 LOADNIL                          R14
      600 JUMP                             ; [+32]
      601 GETUPVAL                         R14 10
      602 GETTABLEKS                       R14 R14 K10 ["createElement"]
      604 GETUPVAL                         R15 13
      605 DUPTABLE                         R16 K71 [{["LayoutOrder"], ["isChecked"], ["setChecked"], ["label"], ["description"], ["testId"] = "avatar-chat-r15-plus"}]
      606 MOVE                             R17 R2
      607 CALL                             R17 0 1
      608 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
      610 GETTABLEKS                       R17 R0 K72 ["r15Plus"]
      612 SETTABLEKS                       R17 R16 K18 ["isChecked"]
      614 GETTABLEKS                       R17 R0 K73 ["setR15Plus"]
      616 SETTABLEKS                       R17 R16 K19 ["setChecked"]
      618 LOADK                            R19 K98 ["AutoSetupOptions"]
      619 LOADK                            R20 K99 ["CustomHumanoid"]
      620 NAMECALL                         R17 R1 K26 ["getText"]
      622 CALL                             R17 3 1
      623 SETTABLEKS                       R17 R16 K20 ["label"]
      625 LOADK                            R19 K98 ["AutoSetupOptions"]
      626 LOADK                            R20 K100 ["CustomHumanoidDescription"]
      627 NAMECALL                         R17 R1 K26 ["getText"]
      629 CALL                             R17 3 1
      630 SETTABLEKS                       R17 R16 K21 ["description"]
      632 CALL                             R14 2 1
      633 SETTABLEKS                       R14 R13 K67 ["R15Plus"]
      635 CALL                             R10 3 1
      636 SETTABLEKS                       R10 R9 K60 ["Checkboxes"]
      638 GETUPVAL                         R11 2
      639 CALL                             R11 0 1
      640 JUMPIF                           R11 ; [+2]
      641 LOADNIL                          R10
      642 JUMP                             ; [+10]
      643 GETUPVAL                         R10 10
      644 GETTABLEKS                       R10 R10 K10 ["createElement"]
      646 GETUPVAL                         R11 11
      647 DUPTABLE                         R12 K12 [{"LayoutOrder"}]
      648 MOVE                             R13 R2
      649 CALL                             R13 0 1
      650 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
      652 CALL                             R10 2 1
      653 SETTABLEKS                       R10 R9 K89 ["EffortDivider"]
      655 GETUPVAL                         R11 2
      656 CALL                             R11 0 1
      657 JUMPIF                           R11 ; [+2]
      658 LOADNIL                          R10
      659 JUMP                             ; [+139]
      660 GETUPVAL                         R10 10
      661 GETTABLEKS                       R10 R10 K10 ["createElement"]
      663 GETUPVAL                         R11 12
      664 DUPTABLE                         R12 K102 [{["tag"] = "col gap-xsmall size-full-0 auto-y padding-x-large padding-y-medium", ["LayoutOrder"]}]
      665 MOVE                             R13 R2
      666 CALL                             R13 0 1
      667 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
      669 DUPTABLE                         R13 K106 [{"Label", "Slider", "Ticks"}]
      670 GETUPVAL                         R14 10
      671 GETTABLEKS                       R14 R14 K10 ["createElement"]
      673 GETUPVAL                         R15 14
      674 DUPTABLE                         R16 K108 [{["tag"] = "auto-xy text-label-small text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"]}]
      675 LOADK                            R19 K24 ["AvatarChatScreen"]
      676 LOADK                            R20 K109 ["EffortLevel"]
      677 NAMECALL                         R17 R1 K26 ["getText"]
      679 CALL                             R17 3 1
      680 SETTABLEKS                       R17 R16 K43 ["Text"]
      682 MOVE                             R17 R2
      683 CALL                             R17 0 1
      684 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
      686 CALL                             R14 2 1
      687 SETTABLEKS                       R14 R13 K103 ["Label"]
      689 GETUPVAL                         R14 10
      690 GETTABLEKS                       R14 R14 K10 ["createElement"]
      692 GETUPVAL                         R15 22
      693 DUPTABLE                         R16 K115 [{["value"], ["range"], ["step"] = 1, ["size"], ["onValueChanged"], ["LayoutOrder"], ["testId"] = "avatar-chat-effort"}]
      694 GETTABLEKS                       R18 R0 K116 ["effort"]
      696 JUMPIFNOTEQKS                    R18 K117 ["efficient"] ; [+3]
      698 LOADN                            R17 1
      699 JUMP                             ; [+5]
      700 JUMPIFNOTEQKS                    R18 K118 ["quality"] ; [+3]
      702 LOADN                            R17 3
      703 JUMP                             ; [+1]
      704 LOADN                            R17 2
      705 SETTABLEKS                       R17 R16 K7 ["value"]
      707 GETIMPORT                        R17 K121 [NumberRange.new]
      709 LOADN                            R18 1
      710 LOADN                            R19 3
      711 CALL                             R17 2 1
      712 SETTABLEKS                       R17 R16 K110 ["range"]
      714 GETUPVAL                         R17 17
      715 GETTABLEKS                       R17 R17 K122 ["Small"]
      717 SETTABLEKS                       R17 R16 K47 ["size"]
      719 SETTABLEKS                       R5 R16 K113 ["onValueChanged"]
      721 MOVE                             R17 R2
      722 CALL                             R17 0 1
      723 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
      725 CALL                             R14 2 1
      726 SETTABLEKS                       R14 R13 K104 ["Slider"]
      728 GETUPVAL                         R14 10
      729 GETTABLEKS                       R14 R14 K10 ["createElement"]
      731 GETUPVAL                         R15 12
      732 DUPTABLE                         R16 K124 [{["tag"] = "row align-x-center size-full-0 auto-y", ["LayoutOrder"]}]
      733 MOVE                             R17 R2
      734 CALL                             R17 0 1
      735 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
      737 DUPTABLE                         R17 K128 [{"Efficient", "Balanced", "Quality"}]
      738 GETUPVAL                         R18 10
      739 GETTABLEKS                       R18 R18 K10 ["createElement"]
      741 GETUPVAL                         R19 14
      742 DUPTABLE                         R20 K130 [{["tag"] = "grow auto-y text-body-small text-align-x-left content-default", ["Text"], ["LayoutOrder"]}]
      743 LOADK                            R23 K24 ["AvatarChatScreen"]
      744 LOADK                            R24 K131 ["EffortEfficient"]
      745 NAMECALL                         R21 R1 K26 ["getText"]
      747 CALL                             R21 3 1
      748 SETTABLEKS                       R21 R20 K43 ["Text"]
      750 MOVE                             R21 R2
      751 CALL                             R21 0 1
      752 SETTABLEKS                       R21 R20 K11 ["LayoutOrder"]
      754 CALL                             R18 2 1
      755 SETTABLEKS                       R18 R17 K125 ["Efficient"]
      757 GETUPVAL                         R18 10
      758 GETTABLEKS                       R18 R18 K10 ["createElement"]
      760 GETUPVAL                         R19 14
      761 DUPTABLE                         R20 K133 [{["tag"] = "grow auto-y text-body-small text-align-x-center content-default", ["Text"], ["LayoutOrder"]}]
      762 LOADK                            R23 K24 ["AvatarChatScreen"]
      763 LOADK                            R24 K134 ["EffortBalanced"]
      764 NAMECALL                         R21 R1 K26 ["getText"]
      766 CALL                             R21 3 1
      767 SETTABLEKS                       R21 R20 K43 ["Text"]
      769 MOVE                             R21 R2
      770 CALL                             R21 0 1
      771 SETTABLEKS                       R21 R20 K11 ["LayoutOrder"]
      773 CALL                             R18 2 1
      774 SETTABLEKS                       R18 R17 K126 ["Balanced"]
      776 GETUPVAL                         R18 10
      777 GETTABLEKS                       R18 R18 K10 ["createElement"]
      779 GETUPVAL                         R19 14
      780 DUPTABLE                         R20 K136 [{["tag"] = "grow auto-y text-body-small text-align-x-right content-default", ["Text"], ["LayoutOrder"]}]
      781 LOADK                            R23 K24 ["AvatarChatScreen"]
      782 LOADK                            R24 K137 ["EffortQuality"]
      783 NAMECALL                         R21 R1 K26 ["getText"]
      785 CALL                             R21 3 1
      786 SETTABLEKS                       R21 R20 K43 ["Text"]
      788 MOVE                             R21 R2
      789 CALL                             R21 0 1
      790 SETTABLEKS                       R21 R20 K11 ["LayoutOrder"]
      792 CALL                             R18 2 1
      793 SETTABLEKS                       R18 R17 K127 ["Quality"]
      795 CALL                             R14 3 1
      796 SETTABLEKS                       R14 R13 K105 ["Ticks"]
      798 CALL                             R10 3 1
      799 SETTABLEKS                       R10 R9 K90 ["Effort"]
      801 CALL                             R6 3 -1
      802 RETURN                           R6 -1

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
       47 GETTABLEKS                       R8 R4 K15 ["Divider"]
       49 GETTABLEKS                       R9 R4 K16 ["IconButton"]
       51 GETTABLEKS                       R10 R4 K17 ["Slider"]
       53 GETTABLEKS                       R11 R4 K18 ["Text"]
       55 GETTABLEKS                       R12 R4 K19 ["View"]
       57 GETIMPORT                        R13 K5 [require]
       59 GETTABLEKS                       R14 R0 K20 ["Src"]
       61 GETTABLEKS                       R14 R14 K21 ["Components"]
       63 GETTABLEKS                       R14 R14 K22 ["Screens"]
       65 GETTABLEKS                       R14 R14 K23 ["AvatarChatScreen"]
       67 GETTABLEKS                       R14 R14 K24 ["CheckboxOptionRow"]
       69 CALL                             R13 1 1
       70 GETTABLEKS                       R14 R1 K25 ["ContextServices"]
       72 GETTABLEKS                       R14 R14 K26 ["Localization"]
       74 GETIMPORT                        R15 K5 [require]
       76 GETTABLEKS                       R16 R0 K20 ["Src"]
       78 GETTABLEKS                       R16 R16 K21 ["Components"]
       80 GETTABLEKS                       R16 R16 K22 ["Screens"]
       82 GETTABLEKS                       R16 R16 K23 ["AvatarChatScreen"]
       84 GETTABLEKS                       R16 R16 K27 ["PipelineOptionRow"]
       86 CALL                             R15 1 1
       87 GETIMPORT                        R16 K5 [require]
       89 GETTABLEKS                       R17 R0 K20 ["Src"]
       91 GETTABLEKS                       R17 R17 K28 ["Types"]
       93 CALL                             R16 1 1
       94 GETIMPORT                        R17 K5 [require]
       96 GETTABLEKS                       R18 R0 K20 ["Src"]
       98 GETTABLEKS                       R18 R18 K29 ["Flags"]
      100 GETTABLEKS                       R18 R18 K30 ["getFFlagAvatarPreviewerAvatarCreationDynamicHeadOption"]
      102 CALL                             R17 1 1
      103 GETIMPORT                        R18 K5 [require]
      105 GETTABLEKS                       R19 R0 K20 ["Src"]
      107 GETTABLEKS                       R19 R19 K29 ["Flags"]
      109 GETTABLEKS                       R19 R19 K31 ["getFFlagAvatarPreviewerAvatarCreationOptionsRedesign"]
      111 CALL                             R18 1 1
      112 GETIMPORT                        R19 K5 [require]
      114 GETTABLEKS                       R20 R0 K20 ["Src"]
      116 GETTABLEKS                       R20 R20 K29 ["Flags"]
      118 GETTABLEKS                       R20 R20 K32 ["getFFlagAvatarPreviewerAvatarCreationPipelineOptions"]
      120 CALL                             R19 1 1
      121 GETIMPORT                        R20 K5 [require]
      123 GETTABLEKS                       R21 R0 K20 ["Src"]
      125 GETTABLEKS                       R21 R21 K29 ["Flags"]
      127 GETTABLEKS                       R21 R21 K33 ["getFFlagAvatarPreviewerAvatarCreationPlatformOption"]
      129 CALL                             R20 1 1
      130 GETIMPORT                        R21 K5 [require]
      132 GETTABLEKS                       R22 R0 K20 ["Src"]
      134 GETTABLEKS                       R22 R22 K29 ["Flags"]
      136 GETTABLEKS                       R22 R22 K34 ["getFFlagAvatarPreviewerAvatarCreationR15PlusOption"]
      138 CALL                             R21 1 1
      139 NEWTABLE                         R22 0 3
      141 DUPTABLE                         R23 K41 [{["value"] = "npc", ["titleKey"] = "NpcAvatar", ["detailKey"] = "NpcAvatarDetail"}]
      142 DUPTABLE                         R24 K45 [{["value"] = "modesty", ["titleKey"] = "BodyOnly", ["detailKey"] = "BodyOnlyDetail"}]
      143 DUPTABLE                         R25 K49 [{["value"] = , ["titleKey"] = "FullAvatarComingSoon", ["detailKey"] = "FullAvatarDetail"}]
      144 SETLIST                          R22 R23 3 [1]
      146 NEWTABLE                         R23 0 3
      148 DUPTABLE                         R24 K52 [{["value"] = "platform", ["titleKey"] = "FullAvatar", ["detailKey"] = "FullAvatarDetail"}]
      149 DUPTABLE                         R25 K41 [{["value"] = "npc", ["titleKey"] = "NpcAvatar", ["detailKey"] = "NpcAvatarDetail"}]
      150 DUPTABLE                         R26 K45 [{["value"] = "modesty", ["titleKey"] = "BodyOnly", ["detailKey"] = "BodyOnlyDetail"}]
      151 SETLIST                          R23 R24 3 [1]
      153 DUPTABLE                         R24 K55 [{["value"] = "platform", ["titleKey"] = "LayeredClothing", ["detailKey"] = "LayeredClothingDetail"}]
      154 NEWTABLE                         R25 0 2
      156 DUPTABLE                         R26 K58 [{["value"] = "npc", ["titleKey"] = "BakedInClothing", ["detailKey"] = "BakedInClothingDetail"}]
      157 DUPTABLE                         R27 K61 [{["value"] = "modesty", ["titleKey"] = "AvatarBodyOnly", ["detailKey"] = "AvatarBodyOnlyDetail"}]
      158 SETLIST                          R25 R26 2 [1]
      160 NEWTABLE                         R26 0 3
      162 LOADK                            R27 K62 ["efficient"]
      163 LOADK                            R28 K63 ["balanced"]
      164 LOADK                            R29 K64 ["quality"]
      165 SETLIST                          R26 R27 3 [1]
      167 DUPCLOSURE                       R27 K65 [PROTO_0]
      168 DUPCLOSURE                       R28 K66 [PROTO_3]
      169 CAPTURE                          VAL R14
      170 CAPTURE                          VAL R3
      171 CAPTURE                          VAL R19
      172 CAPTURE                          VAL R23
      173 CAPTURE                          VAL R22
      174 CAPTURE                          VAL R26
      175 CAPTURE                          VAL R18
      176 CAPTURE                          VAL R20
      177 CAPTURE                          VAL R24
      178 CAPTURE                          VAL R25
      179 CAPTURE                          VAL R2
      180 CAPTURE                          VAL R8
      181 CAPTURE                          VAL R12
      182 CAPTURE                          VAL R13
      183 CAPTURE                          VAL R11
      184 CAPTURE                          VAL R9
      185 CAPTURE                          VAL R6
      186 CAPTURE                          VAL R7
      187 CAPTURE                          VAL R5
      188 CAPTURE                          VAL R17
      189 CAPTURE                          VAL R21
      190 CAPTURE                          VAL R15
      191 CAPTURE                          VAL R10
      192 RETURN                           R28 1
