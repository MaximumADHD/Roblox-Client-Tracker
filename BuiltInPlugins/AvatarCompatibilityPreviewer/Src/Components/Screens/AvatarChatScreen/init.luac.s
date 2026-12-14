PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+5]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 JUMPIFNOT                        R0 ; [+2]
        6 LOADK                            R0 K0 ["platform"]
        7 RETURN                           R0 1
        8 GETUPVAL                         R1 2
        9 CALL                             R1 0 1
       10 JUMPIFNOT                        R1 ; [+2]
       11 LOADK                            R0 K1 ["modesty"]
       12 RETURN                           R0 1
       13 LOADK                            R0 K2 ["npc"]
       14 RETURN                           R0 1

PROTO_1:
        0 DUPTABLE                         R2 K1 [{"pipeline"}]
        1 GETUPVAL                         R3 0
        2 SETTABLEKS                       R3 R2 K0 ["pipeline"]
        4 GETUPVAL                         R3 1
        5 CALL                             R3 0 1
        6 JUMPIF                           R3 ; [+6]
        7 GETUPVAL                         R3 2
        8 CALL                             R3 0 1
        9 JUMPIFNOT                        R3 ; [+3]
       10 GETUPVAL                         R3 3
       11 SETTABLEKS                       R3 R2 K2 ["effort"]
       13 GETUPVAL                         R3 4
       14 CALL                             R3 0 1
       15 JUMPIFNOT                        R3 ; [+3]
       16 GETUPVAL                         R3 5
       17 SETTABLEKS                       R3 R2 K3 ["dynamicHead"]
       19 GETUPVAL                         R3 6
       20 CALL                             R3 0 1
       21 JUMPIFNOT                        R3 ; [+3]
       22 GETUPVAL                         R3 7
       23 SETTABLEKS                       R3 R2 K4 ["r15Plus"]
       25 GETUPVAL                         R3 8
       26 GETTABLEKS                       R3 R3 K5 ["avatarCreation"]
       28 GETTABLEKS                       R3 R3 K6 ["submitPrompt"]
       30 MOVE                             R4 R0
       31 MOVE                             R5 R2
       32 MOVE                             R6 R1
       33 CALL                             R3 3 0
       34 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["id"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["confirmedTurnId"]
        5 JUMPIFEQ                         R2 R3 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["status"]
        2 JUMPIFEQKS                       R2 K1 ["generating"] ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createNextOrder"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["useState"]
       11 GETUPVAL                         R4 3
       12 CALL                             R3 1 2
       13 GETUPVAL                         R5 2
       14 GETTABLEKS                       R5 R5 K2 ["useState"]
       16 LOADK                            R6 K3 ["balanced"]
       17 CALL                             R5 1 2
       18 GETUPVAL                         R7 2
       19 GETTABLEKS                       R7 R7 K2 ["useState"]
       21 GETUPVAL                         R9 4
       22 CALL                             R9 0 1
       23 NOT                              R8 R9
       24 CALL                             R7 1 2
       25 GETUPVAL                         R9 2
       26 GETTABLEKS                       R9 R9 K2 ["useState"]
       28 GETUPVAL                         R10 5
       29 CALL                             R10 0 -1
       30 CALL                             R9 -1 2
       31 GETUPVAL                         R11 6
       32 LOADB                            R12 0
       33 CALL                             R11 1 1
       34 GETTABLEKS                       R12 R0 K4 ["avatarCreation"]
       36 GETTABLEKS                       R12 R12 K5 ["state"]
       38 GETUPVAL                         R13 1
       39 GETTABLEKS                       R13 R13 K6 ["useEventCallback"]
       41 NEWCLOSURE                       R14 P0
       42 CAPTURE                          VAL R3
       43 CAPTURE                          UPVAL U7
       44 CAPTURE                          UPVAL U8
       45 CAPTURE                          VAL R5
       46 CAPTURE                          UPVAL U9
       47 CAPTURE                          VAL R7
       48 CAPTURE                          UPVAL U10
       49 CAPTURE                          VAL R9
       50 CAPTURE                          VAL R0
       51 CALL                             R13 1 1
       52 GETUPVAL                         R14 1
       53 GETTABLEKS                       R14 R14 K6 ["useEventCallback"]
       55 NEWCLOSURE                       R15 P1
       56 CAPTURE                          VAL R6
       57 CALL                             R14 1 1
       58 GETTABLEKS                       R15 R12 K7 ["type"]
       60 JUMPIFNOTEQKS                    R15 K8 ["inactive"] ; [+3]
       62 LOADNIL                          R15
       63 RETURN                           R15 1
       64 GETTABLEKS                       R15 R12 K7 ["type"]
       66 JUMPIFNOTEQKS                    R15 K9 ["generating3D"] ; [+58]
       68 GETUPVAL                         R15 11
       69 GETTABLEKS                       R15 R15 K10 ["find"]
       71 GETTABLEKS                       R16 R12 K11 ["turns"]
       73 NEWCLOSURE                       R17 P2
       74 CAPTURE                          VAL R12
       75 CALL                             R15 2 1
       76 GETUPVAL                         R16 2
       77 GETTABLEKS                       R16 R16 K12 ["createElement"]
       79 GETUPVAL                         R17 12
       80 DUPTABLE                         R18 K25 [{["phase"] = "generating3D", ["progress"], ["progressUpper"], ["planPending"], ["previewModel"], ["previewImage"], ["step"], ["nodes"], ["thoughtByNode"], ["onCancel"], ["testId"] = "avatar-chat-generating"}]
       81 GETTABLEKS                       R19 R12 K14 ["progress"]
       83 SETTABLEKS                       R19 R18 K14 ["progress"]
       85 GETTABLEKS                       R19 R12 K15 ["progressUpper"]
       87 SETTABLEKS                       R19 R18 K15 ["progressUpper"]
       89 GETTABLEKS                       R19 R12 K16 ["planPending"]
       91 SETTABLEKS                       R19 R18 K16 ["planPending"]
       93 GETTABLEKS                       R19 R12 K17 ["previewModel"]
       95 SETTABLEKS                       R19 R18 K17 ["previewModel"]
       97 JUMPIFEQKNIL                     R15 ; [+4]
       99 GETTABLEKS                       R19 R15 K18 ["previewImage"]
      101 JUMP                             ; [+1]
      102 LOADNIL                          R19
      103 SETTABLEKS                       R19 R18 K18 ["previewImage"]
      105 GETTABLEKS                       R19 R12 K19 ["step"]
      107 SETTABLEKS                       R19 R18 K19 ["step"]
      109 GETTABLEKS                       R19 R12 K20 ["nodes"]
      111 SETTABLEKS                       R19 R18 K20 ["nodes"]
      113 GETTABLEKS                       R19 R12 K21 ["thoughtByNode"]
      115 SETTABLEKS                       R19 R18 K21 ["thoughtByNode"]
      117 GETTABLEKS                       R19 R0 K4 ["avatarCreation"]
      119 GETTABLEKS                       R19 R19 K26 ["cancelGeneration"]
      121 SETTABLEKS                       R19 R18 K22 ["onCancel"]
      123 CALL                             R16 2 -1
      124 RETURN                           R16 -1
      125 GETTABLEKS                       R15 R12 K7 ["type"]
      127 JUMPIFNOTEQKS                    R15 K27 ["failed"] ; [+18]
      129 GETUPVAL                         R15 2
      130 GETTABLEKS                       R15 R15 K12 ["createElement"]
      132 GETUPVAL                         R16 12
      133 DUPTABLE                         R17 K30 [{["phase"] = "failed", ["errorCode"], ["onCancel"], ["testId"] = "avatar-chat-failed"}]
      134 GETTABLEKS                       R18 R12 K28 ["errorCode"]
      136 SETTABLEKS                       R18 R17 K28 ["errorCode"]
      138 GETTABLEKS                       R18 R0 K4 ["avatarCreation"]
      140 GETTABLEKS                       R18 R18 K26 ["cancelGeneration"]
      142 SETTABLEKS                       R18 R17 K22 ["onCancel"]
      144 CALL                             R15 2 -1
      145 RETURN                           R15 -1
      146 GETUPVAL                         R15 11
      147 GETTABLEKS                       R15 R15 K31 ["some"]
      149 GETTABLEKS                       R16 R12 K11 ["turns"]
      151 DUPCLOSURE                       R17 K32 [PROTO_4]
      152 CALL                             R15 2 1
      153 GETUPVAL                         R16 2
      154 GETTABLEKS                       R16 R16 K12 ["createElement"]
      156 GETUPVAL                         R17 13
      157 DUPTABLE                         R18 K36 [{["tag"] = "col gap-small size-full padding-small", ["testId"] = "avatar-chat-screen"}]
      158 DUPTABLE                         R19 K40 [{"Header", "History", "Input"}]
      159 GETUPVAL                         R20 2
      160 GETTABLEKS                       R20 R20 K12 ["createElement"]
      162 GETUPVAL                         R21 13
      163 DUPTABLE                         R22 K43 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      164 MOVE                             R23 R2
      165 CALL                             R23 0 1
      166 SETTABLEKS                       R23 R22 K42 ["LayoutOrder"]
      168 DUPTABLE                         R23 K46 [{"BackButton", "Title"}]
      169 GETUPVAL                         R24 2
      170 GETTABLEKS                       R24 R24 K12 ["createElement"]
      172 GETUPVAL                         R25 14
      173 DUPTABLE                         R26 K52 [{["LayoutOrder"], ["icon"], ["size"], ["variant"], ["onActivated"], ["testId"] = "avatar-chat-back"}]
      174 MOVE                             R27 R2
      175 CALL                             R27 0 1
      176 SETTABLEKS                       R27 R26 K42 ["LayoutOrder"]
      178 GETUPVAL                         R27 15
      179 GETTABLEKS                       R27 R27 K53 ["ChevronLargeLeft"]
      181 SETTABLEKS                       R27 R26 K47 ["icon"]
      183 GETUPVAL                         R27 16
      184 GETTABLEKS                       R27 R27 K54 ["Small"]
      186 SETTABLEKS                       R27 R26 K48 ["size"]
      188 GETUPVAL                         R27 17
      189 GETTABLEKS                       R27 R27 K55 ["Utility"]
      191 SETTABLEKS                       R27 R26 K49 ["variant"]
      193 GETTABLEKS                       R27 R0 K4 ["avatarCreation"]
      195 GETTABLEKS                       R27 R27 K56 ["resetGeneration"]
      197 SETTABLEKS                       R27 R26 K50 ["onActivated"]
      199 CALL                             R24 2 1
      200 SETTABLEKS                       R24 R23 K44 ["BackButton"]
      202 GETUPVAL                         R24 2
      203 GETTABLEKS                       R24 R24 K12 ["createElement"]
      205 GETUPVAL                         R25 18
      206 DUPTABLE                         R26 K59 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-xy text-title-small content-default"}]
      207 MOVE                             R27 R2
      208 CALL                             R27 0 1
      209 SETTABLEKS                       R27 R26 K42 ["LayoutOrder"]
      211 LOADK                            R29 K60 ["AvatarChatScreen"]
      212 LOADK                            R30 K45 ["Title"]
      213 NAMECALL                         R27 R1 K61 ["getText"]
      215 CALL                             R27 3 1
      216 SETTABLEKS                       R27 R26 K57 ["Text"]
      218 CALL                             R24 2 1
      219 SETTABLEKS                       R24 R23 K45 ["Title"]
      221 CALL                             R20 3 1
      222 SETTABLEKS                       R20 R19 K37 ["Header"]
      224 GETUPVAL                         R21 7
      225 CALL                             R21 0 1
      226 JUMPIFNOT                        R21 ; [+121]
      227 GETTABLEKS                       R22 R12 K11 ["turns"]
      229 LENGTH                           R21 R22
      230 JUMPIFNOTEQKN                    R21 K62 [0] ; [+117]
      232 GETUPVAL                         R20 2
      233 GETTABLEKS                       R20 R20 K12 ["createElement"]
      235 GETUPVAL                         R21 19
      236 DUPTABLE                         R22 K65 [{["tag"] = "grow size-full-0", ["scroll"], ["LayoutOrder"]}]
      237 DUPTABLE                         R23 K69 [{"ScrollingDirection", "AutomaticCanvasSize", "CanvasSize"}]
      238 GETIMPORT                        R24 K72 [Enum.ScrollingDirection.Y]
      240 SETTABLEKS                       R24 R23 K66 ["ScrollingDirection"]
      242 GETIMPORT                        R24 K74 [Enum.AutomaticSize.Y]
      244 SETTABLEKS                       R24 R23 K67 ["AutomaticCanvasSize"]
      246 GETIMPORT                        R24 K77 [UDim2.fromScale]
      248 LOADN                            R25 0
      249 LOADN                            R26 1
      250 CALL                             R24 2 1
      251 SETTABLEKS                       R24 R23 K68 ["CanvasSize"]
      253 SETTABLEKS                       R23 R22 K64 ["scroll"]
      255 MOVE                             R23 R2
      256 CALL                             R23 0 1
      257 SETTABLEKS                       R23 R22 K42 ["LayoutOrder"]
      259 DUPTABLE                         R23 K79 [{"Content"}]
      260 GETUPVAL                         R24 2
      261 GETTABLEKS                       R24 R24 K12 ["createElement"]
      263 GETUPVAL                         R25 13
      264 DUPTABLE                         R26 K81 [{["tag"] = "col gap-small size-full auto-y"}]
      265 DUPTABLE                         R27 K85 [{"Hint", "Spacer", "Options"}]
      266 GETUPVAL                         R28 2
      267 GETTABLEKS                       R28 R28 K12 ["createElement"]
      269 GETUPVAL                         R29 13
      270 DUPTABLE                         R30 K87 [{["tag"] = "size-full-0 auto-y padding-small", ["LayoutOrder"]}]
      271 MOVE                             R31 R2
      272 CALL                             R31 0 1
      273 SETTABLEKS                       R31 R30 K42 ["LayoutOrder"]
      275 DUPTABLE                         R31 K88 [{"Text"}]
      276 GETUPVAL                         R32 2
      277 GETTABLEKS                       R32 R32 K12 ["createElement"]
      279 GETUPVAL                         R33 18
      280 DUPTABLE                         R34 K91 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted", ["testId"] = "avatar-chat-empty"}]
      281 LOADK                            R37 K60 ["AvatarChatScreen"]
      282 LOADK                            R38 K92 ["EmptyHint"]
      283 NAMECALL                         R35 R1 K61 ["getText"]
      285 CALL                             R35 3 1
      286 SETTABLEKS                       R35 R34 K57 ["Text"]
      288 CALL                             R32 2 1
      289 SETTABLEKS                       R32 R31 K57 ["Text"]
      291 CALL                             R28 3 1
      292 SETTABLEKS                       R28 R27 K82 ["Hint"]
      294 GETUPVAL                         R28 2
      295 GETTABLEKS                       R28 R28 K12 ["createElement"]
      297 GETUPVAL                         R29 13
      298 DUPTABLE                         R30 K93 [{["tag"] = "grow size-full-0", ["LayoutOrder"]}]
      299 MOVE                             R31 R2
      300 CALL                             R31 0 1
      301 SETTABLEKS                       R31 R30 K42 ["LayoutOrder"]
      303 CALL                             R28 2 1
      304 SETTABLEKS                       R28 R27 K83 ["Spacer"]
      306 GETTABLEKS                       R29 R11 K94 ["enabled"]
      308 JUMPIF                           R29 ; [+31]
      309 GETUPVAL                         R28 2
      310 GETTABLEKS                       R28 R28 K12 ["createElement"]
      312 GETUPVAL                         R29 20
      313 DUPTABLE                         R30 K104 [{"LayoutOrder", "pipeline", "effort", "dynamicHead", "r15Plus", "setPipeline", "setEffort", "setDynamicHead", "setR15Plus", "onDismiss"}]
      314 MOVE                             R31 R2
      315 CALL                             R31 0 1
      316 SETTABLEKS                       R31 R30 K42 ["LayoutOrder"]
      318 SETTABLEKS                       R3 R30 K95 ["pipeline"]
      320 SETTABLEKS                       R5 R30 K96 ["effort"]
      322 SETTABLEKS                       R7 R30 K97 ["dynamicHead"]
      324 SETTABLEKS                       R9 R30 K98 ["r15Plus"]
      326 SETTABLEKS                       R4 R30 K99 ["setPipeline"]
      328 SETTABLEKS                       R14 R30 K100 ["setEffort"]
      330 SETTABLEKS                       R8 R30 K101 ["setDynamicHead"]
      332 SETTABLEKS                       R10 R30 K102 ["setR15Plus"]
      334 GETTABLEKS                       R31 R11 K105 ["enable"]
      336 SETTABLEKS                       R31 R30 K103 ["onDismiss"]
      338 CALL                             R28 2 1
      339 JUMP                             ; [+1]
      340 LOADNIL                          R28
      341 SETTABLEKS                       R28 R27 K84 ["Options"]
      343 CALL                             R24 3 1
      344 SETTABLEKS                       R24 R23 K78 ["Content"]
      346 CALL                             R20 3 1
      347 JUMP                             ; [+64]
      348 GETUPVAL                         R20 2
      349 GETTABLEKS                       R20 R20 K12 ["createElement"]
      351 GETUPVAL                         R21 13
      352 DUPTABLE                         R22 K107 [{["tag"] = "col grow gap-small size-full-0 padding-small", ["LayoutOrder"]}]
      353 MOVE                             R23 R2
      354 CALL                             R23 0 1
      355 SETTABLEKS                       R23 R22 K42 ["LayoutOrder"]
      357 DUPTABLE                         R23 K79 [{"Content"}]
      358 GETTABLEKS                       R26 R12 K11 ["turns"]
      360 LENGTH                           R25 R26
      361 JUMPIFNOTEQKN                    R25 K62 [0] ; [+19]
      363 GETUPVAL                         R24 2
      364 GETTABLEKS                       R24 R24 K12 ["createElement"]
      366 GETUPVAL                         R25 18
      367 DUPTABLE                         R26 K108 [{["LayoutOrder"], ["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted", ["testId"] = "avatar-chat-empty"}]
      368 MOVE                             R27 R2
      369 CALL                             R27 0 1
      370 SETTABLEKS                       R27 R26 K42 ["LayoutOrder"]
      372 LOADK                            R29 K60 ["AvatarChatScreen"]
      373 LOADK                            R30 K92 ["EmptyHint"]
      374 NAMECALL                         R27 R1 K61 ["getText"]
      376 CALL                             R27 3 1
      377 SETTABLEKS                       R27 R26 K57 ["Text"]
      379 CALL                             R24 2 1
      380 JUMP                             ; [+28]
      381 GETUPVAL                         R24 2
      382 GETTABLEKS                       R24 R24 K12 ["createElement"]
      384 GETUPVAL                         R25 21
      385 DUPTABLE                         R26 K111 [{"turns", "onRegenerate", "onConfirm", "onCancel"}]
      386 GETTABLEKS                       R27 R12 K11 ["turns"]
      388 SETTABLEKS                       R27 R26 K11 ["turns"]
      390 GETTABLEKS                       R27 R0 K4 ["avatarCreation"]
      392 GETTABLEKS                       R27 R27 K112 ["regenerate"]
      394 SETTABLEKS                       R27 R26 K109 ["onRegenerate"]
      396 GETTABLEKS                       R27 R0 K4 ["avatarCreation"]
      398 GETTABLEKS                       R27 R27 K113 ["generate3D"]
      400 SETTABLEKS                       R27 R26 K110 ["onConfirm"]
      402 GETTABLEKS                       R27 R0 K4 ["avatarCreation"]
      404 GETTABLEKS                       R27 R27 K26 ["cancelGeneration"]
      406 SETTABLEKS                       R27 R26 K22 ["onCancel"]
      408 CALL                             R24 2 1
      409 SETTABLEKS                       R24 R23 K78 ["Content"]
      411 CALL                             R20 3 1
      412 SETTABLEKS                       R20 R19 K38 ["History"]
      414 GETUPVAL                         R20 2
      415 GETTABLEKS                       R20 R20 K12 ["createElement"]
      417 GETUPVAL                         R21 13
      418 DUPTABLE                         R22 K115 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      419 MOVE                             R23 R2
      420 CALL                             R23 0 1
      421 SETTABLEKS                       R23 R22 K42 ["LayoutOrder"]
      423 DUPTABLE                         R23 K117 [{"Options", "Prompt"}]
      424 GETUPVAL                         R25 7
      425 CALL                             R25 0 1
      426 JUMPIF                           R25 ; [+39]
      427 GETTABLEKS                       R26 R12 K11 ["turns"]
      429 LENGTH                           R25 R26
      430 JUMPIFNOTEQKN                    R25 K62 [0] ; [+35]
      432 GETTABLEKS                       R25 R11 K94 ["enabled"]
      434 JUMPIF                           R25 ; [+31]
      435 GETUPVAL                         R24 2
      436 GETTABLEKS                       R24 R24 K12 ["createElement"]
      438 GETUPVAL                         R25 20
      439 DUPTABLE                         R26 K104 [{"LayoutOrder", "pipeline", "effort", "dynamicHead", "r15Plus", "setPipeline", "setEffort", "setDynamicHead", "setR15Plus", "onDismiss"}]
      440 MOVE                             R27 R2
      441 CALL                             R27 0 1
      442 SETTABLEKS                       R27 R26 K42 ["LayoutOrder"]
      444 SETTABLEKS                       R3 R26 K95 ["pipeline"]
      446 SETTABLEKS                       R5 R26 K96 ["effort"]
      448 SETTABLEKS                       R7 R26 K97 ["dynamicHead"]
      450 SETTABLEKS                       R9 R26 K98 ["r15Plus"]
      452 SETTABLEKS                       R4 R26 K99 ["setPipeline"]
      454 SETTABLEKS                       R14 R26 K100 ["setEffort"]
      456 SETTABLEKS                       R8 R26 K101 ["setDynamicHead"]
      458 SETTABLEKS                       R10 R26 K102 ["setR15Plus"]
      460 GETTABLEKS                       R27 R11 K105 ["enable"]
      462 SETTABLEKS                       R27 R26 K103 ["onDismiss"]
      464 CALL                             R24 2 1
      465 JUMP                             ; [+1]
      466 LOADNIL                          R24
      467 SETTABLEKS                       R24 R23 K84 ["Options"]
      469 GETUPVAL                         R24 2
      470 GETTABLEKS                       R24 R24 K12 ["createElement"]
      472 GETUPVAL                         R25 22
      473 DUPTABLE                         R26 K120 [{"LayoutOrder", "isGenerating", "onSubmit", "onCancel"}]
      474 MOVE                             R27 R2
      475 CALL                             R27 0 1
      476 SETTABLEKS                       R27 R26 K42 ["LayoutOrder"]
      478 SETTABLEKS                       R15 R26 K118 ["isGenerating"]
      480 SETTABLEKS                       R13 R26 K119 ["onSubmit"]
      482 GETTABLEKS                       R27 R0 K4 ["avatarCreation"]
      484 GETTABLEKS                       R27 R27 K26 ["cancelGeneration"]
      486 SETTABLEKS                       R27 R26 K22 ["onCancel"]
      488 CALL                             R24 2 1
      489 SETTABLEKS                       R24 R23 K116 ["Prompt"]
      491 CALL                             R20 3 1
      492 SETTABLEKS                       R20 R19 K39 ["Input"]
      494 CALL                             R16 3 -1
      495 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["ReactUtils"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["Foundation"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R5 K12 ["Enums"]
       44 GETTABLEKS                       R6 R6 K13 ["ButtonVariant"]
       46 GETTABLEKS                       R7 R5 K12 ["Enums"]
       48 GETTABLEKS                       R7 R7 K14 ["IconName"]
       50 GETTABLEKS                       R8 R5 K12 ["Enums"]
       52 GETTABLEKS                       R8 R8 K15 ["InputSize"]
       54 GETTABLEKS                       R9 R5 K16 ["IconButton"]
       56 GETTABLEKS                       R10 R5 K17 ["ScrollView"]
       58 GETTABLEKS                       R11 R5 K18 ["Text"]
       60 GETTABLEKS                       R12 R5 K19 ["View"]
       62 GETIMPORT                        R13 K5 [require]
       64 GETTABLEKS                       R14 R0 K20 ["Src"]
       66 GETTABLEKS                       R14 R14 K21 ["Components"]
       68 GETTABLEKS                       R14 R14 K22 ["Screens"]
       70 GETTABLEKS                       R14 R14 K23 ["AvatarChatScreen"]
       72 GETTABLEKS                       R14 R14 K24 ["AvatarChatProgressOverlay"]
       74 CALL                             R13 1 1
       75 GETIMPORT                        R14 K5 [require]
       77 GETTABLEKS                       R15 R0 K20 ["Src"]
       79 GETTABLEKS                       R15 R15 K21 ["Components"]
       81 GETTABLEKS                       R15 R15 K22 ["Screens"]
       83 GETTABLEKS                       R15 R15 K23 ["AvatarChatScreen"]
       85 GETTABLEKS                       R15 R15 K25 ["ChatHistory"]
       87 CALL                             R14 1 1
       88 GETIMPORT                        R15 K5 [require]
       90 GETTABLEKS                       R16 R0 K20 ["Src"]
       92 GETTABLEKS                       R16 R16 K21 ["Components"]
       94 GETTABLEKS                       R16 R16 K22 ["Screens"]
       96 GETTABLEKS                       R16 R16 K23 ["AvatarChatScreen"]
       98 GETTABLEKS                       R16 R16 K26 ["ChatInput"]
      100 CALL                             R15 1 1
      101 GETIMPORT                        R16 K5 [require]
      103 GETTABLEKS                       R17 R0 K20 ["Src"]
      105 GETTABLEKS                       R17 R17 K21 ["Components"]
      107 GETTABLEKS                       R17 R17 K22 ["Screens"]
      109 GETTABLEKS                       R17 R17 K23 ["AvatarChatScreen"]
      111 GETTABLEKS                       R17 R17 K27 ["GenerationOptionsCard"]
      113 CALL                             R16 1 1
      114 GETIMPORT                        R17 K5 [require]
      116 GETTABLEKS                       R18 R0 K20 ["Src"]
      118 GETTABLEKS                       R18 R18 K28 ["Flags"]
      120 GETTABLEKS                       R18 R18 K29 ["getFFlagAvatarPreviewerAvatarCreationDefaultBodyOnly"]
      122 CALL                             R17 1 1
      123 GETIMPORT                        R18 K5 [require]
      125 GETTABLEKS                       R19 R0 K20 ["Src"]
      127 GETTABLEKS                       R19 R19 K28 ["Flags"]
      129 GETTABLEKS                       R19 R19 K30 ["getFFlagAvatarPreviewerAvatarCreationDefaultPlatform"]
      131 CALL                             R18 1 1
      132 GETIMPORT                        R19 K5 [require]
      134 GETTABLEKS                       R20 R0 K20 ["Src"]
      136 GETTABLEKS                       R20 R20 K28 ["Flags"]
      138 GETTABLEKS                       R20 R20 K31 ["getFFlagAvatarPreviewerAvatarCreationDynamicHeadOff"]
      140 CALL                             R19 1 1
      141 GETIMPORT                        R20 K5 [require]
      143 GETTABLEKS                       R21 R0 K20 ["Src"]
      145 GETTABLEKS                       R21 R21 K28 ["Flags"]
      147 GETTABLEKS                       R21 R21 K32 ["getFFlagAvatarPreviewerAvatarCreationDynamicHeadOption"]
      149 CALL                             R20 1 1
      150 GETIMPORT                        R21 K5 [require]
      152 GETTABLEKS                       R22 R0 K20 ["Src"]
      154 GETTABLEKS                       R22 R22 K28 ["Flags"]
      156 GETTABLEKS                       R22 R22 K33 ["getFFlagAvatarPreviewerAvatarCreationOptionsRedesign"]
      158 CALL                             R21 1 1
      159 GETIMPORT                        R22 K5 [require]
      161 GETTABLEKS                       R23 R0 K20 ["Src"]
      163 GETTABLEKS                       R23 R23 K28 ["Flags"]
      165 GETTABLEKS                       R23 R23 K34 ["getFFlagAvatarPreviewerAvatarCreationPipelineOptions"]
      167 CALL                             R22 1 1
      168 GETIMPORT                        R23 K5 [require]
      170 GETTABLEKS                       R24 R0 K20 ["Src"]
      172 GETTABLEKS                       R24 R24 K28 ["Flags"]
      174 GETTABLEKS                       R24 R24 K35 ["getFFlagAvatarPreviewerAvatarCreationPlatformOption"]
      176 CALL                             R23 1 1
      177 GETIMPORT                        R24 K5 [require]
      179 GETTABLEKS                       R25 R0 K20 ["Src"]
      181 GETTABLEKS                       R25 R25 K28 ["Flags"]
      183 GETTABLEKS                       R25 R25 K36 ["getFFlagAvatarPreviewerAvatarCreationR15PlusOn"]
      185 CALL                             R24 1 1
      186 GETIMPORT                        R25 K5 [require]
      188 GETTABLEKS                       R26 R0 K20 ["Src"]
      190 GETTABLEKS                       R26 R26 K28 ["Flags"]
      192 GETTABLEKS                       R26 R26 K37 ["getFFlagAvatarPreviewerAvatarCreationR15PlusOption"]
      194 CALL                             R25 1 1
      195 GETIMPORT                        R26 K5 [require]
      197 GETTABLEKS                       R27 R0 K20 ["Src"]
      199 GETTABLEKS                       R27 R27 K38 ["Hooks"]
      201 GETTABLEKS                       R27 R27 K39 ["useAvatarCreationState"]
      203 CALL                             R26 1 1
      204 GETIMPORT                        R27 K5 [require]
      206 GETTABLEKS                       R28 R0 K20 ["Src"]
      208 GETTABLEKS                       R28 R28 K38 ["Hooks"]
      210 GETTABLEKS                       R28 R28 K40 ["useToggleState"]
      212 CALL                             R27 1 1
      213 GETTABLEKS                       R28 R2 K41 ["ContextServices"]
      215 GETTABLEKS                       R28 R28 K42 ["Localization"]
      217 GETIMPORT                        R29 K5 [require]
      219 GETTABLEKS                       R30 R0 K20 ["Src"]
      221 GETTABLEKS                       R30 R30 K43 ["Types"]
      223 CALL                             R29 1 1
      224 DUPCLOSURE                       R30 K44 [PROTO_0]
      225 CAPTURE                          VAL R23
      226 CAPTURE                          VAL R18
      227 CAPTURE                          VAL R17
      228 DUPCLOSURE                       R31 K45 [PROTO_5]
      229 CAPTURE                          VAL R28
      230 CAPTURE                          VAL R4
      231 CAPTURE                          VAL R3
      232 CAPTURE                          VAL R30
      233 CAPTURE                          VAL R19
      234 CAPTURE                          VAL R24
      235 CAPTURE                          VAL R27
      236 CAPTURE                          VAL R21
      237 CAPTURE                          VAL R22
      238 CAPTURE                          VAL R20
      239 CAPTURE                          VAL R25
      240 CAPTURE                          VAL R1
      241 CAPTURE                          VAL R13
      242 CAPTURE                          VAL R12
      243 CAPTURE                          VAL R9
      244 CAPTURE                          VAL R7
      245 CAPTURE                          VAL R8
      246 CAPTURE                          VAL R6
      247 CAPTURE                          VAL R11
      248 CAPTURE                          VAL R10
      249 CAPTURE                          VAL R16
      250 CAPTURE                          VAL R14
      251 CAPTURE                          VAL R15
      252 RETURN                           R31 1
