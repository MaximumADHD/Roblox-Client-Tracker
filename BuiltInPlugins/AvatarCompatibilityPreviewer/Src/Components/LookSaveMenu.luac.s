PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onClose"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["onSaveToRoblox"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onClose"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["openAvatarLookComposer"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onClose"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["openMakeupLookComposer"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 NAMECALL                         R3 R3 K1 ["use"]
        9 CALL                             R3 1 1
       10 GETUPVAL                         R5 3
       11 CALL                             R5 0 1
       12 JUMPIFNOT                        R5 ; [+8]
       13 GETUPVAL                         R4 4
       14 GETTABLEKS                       R4 R4 K2 ["useContext"]
       16 GETUPVAL                         R5 5
       17 GETTABLEKS                       R5 R5 K3 ["Context"]
       19 CALL                             R4 1 1
       20 JUMP                             ; [+1]
       21 LOADNIL                          R4
       22 GETUPVAL                         R6 3
       23 CALL                             R6 0 1
       24 JUMPIF                           R6 ; [+3]
       25 GETUPVAL                         R5 6
       26 CALL                             R5 0 1
       27 JUMP                             ; [+1]
       28 LOADNIL                          R5
       29 GETUPVAL                         R7 3
       30 CALL                             R7 0 1
       31 JUMPIFNOT                        R7 ; [+3]
       32 GETTABLEKS                       R6 R4 K4 ["canCreateMakeupLook"]
       34 JUMP                             ; [+5]
       35 LOADB                            R6 0
       36 JUMPIFEQKNIL                     R5 ; [+3]
       38 GETTABLEKS                       R6 R5 K4 ["canCreateMakeupLook"]
       40 GETUPVAL                         R8 3
       41 CALL                             R8 0 1
       42 JUMPIFNOT                        R8 ; [+3]
       43 GETTABLEKS                       R7 R4 K5 ["showCreateMakeupLook"]
       45 JUMP                             ; [+1]
       46 LOADB                            R7 1
       47 GETUPVAL                         R8 4
       48 GETTABLEKS                       R8 R8 K6 ["createElement"]
       50 GETUPVAL                         R9 7
       51 GETTABLEKS                       R9 R9 K7 ["Popover"]
       53 GETTABLEKS                       R9 R9 K8 ["Root"]
       55 DUPTABLE                         R10 K11 [{"LayoutOrder", "isOpen"}]
       56 GETTABLEKS                       R11 R0 K9 ["LayoutOrder"]
       58 SETTABLEKS                       R11 R10 K9 ["LayoutOrder"]
       60 GETTABLEKS                       R11 R0 K10 ["isOpen"]
       62 SETTABLEKS                       R11 R10 K10 ["isOpen"]
       64 DUPTABLE                         R11 K14 [{"Anchor", "Content"}]
       65 GETUPVAL                         R12 4
       66 GETTABLEKS                       R12 R12 K6 ["createElement"]
       68 GETUPVAL                         R13 7
       69 GETTABLEKS                       R13 R13 K7 ["Popover"]
       71 GETTABLEKS                       R13 R13 K12 ["Anchor"]
       73 DUPTABLE                         R14 K15 [{"LayoutOrder"}]
       74 GETTABLEKS                       R15 R0 K9 ["LayoutOrder"]
       76 SETTABLEKS                       R15 R14 K9 ["LayoutOrder"]
       78 DUPTABLE                         R15 K17 [{"AnchorContent"}]
       79 GETTABLEKS                       R16 R0 K18 ["anchor"]
       81 SETTABLEKS                       R16 R15 K16 ["AnchorContent"]
       83 CALL                             R12 3 1
       84 SETTABLEKS                       R12 R11 K12 ["Anchor"]
       86 GETUPVAL                         R12 4
       87 GETTABLEKS                       R12 R12 K6 ["createElement"]
       89 GETUPVAL                         R13 7
       90 GETTABLEKS                       R13 R13 K7 ["Popover"]
       92 GETTABLEKS                       R13 R13 K13 ["Content"]
       94 DUPTABLE                         R14 K23 [{["onPressedOutside"], ["align"], ["hasArrow"] = False}]
       95 GETTABLEKS                       R15 R0 K24 ["onClose"]
       97 SETTABLEKS                       R15 R14 K19 ["onPressedOutside"]
       99 DUPTABLE                         R15 K28 [{["position"], ["offset"] = 50}]
      100 GETUPVAL                         R16 7
      101 GETTABLEKS                       R16 R16 K29 ["Enums"]
      103 GETTABLEKS                       R16 R16 K30 ["PopoverAlign"]
      105 GETTABLEKS                       R16 R16 K31 ["Start"]
      107 SETTABLEKS                       R16 R15 K25 ["position"]
      109 SETTABLEKS                       R15 R14 K20 ["align"]
      111 DUPTABLE                         R15 K33 [{"Menu"}]
      112 GETUPVAL                         R16 4
      113 GETTABLEKS                       R16 R16 K6 ["createElement"]
      115 GETUPVAL                         R17 7
      116 GETTABLEKS                       R17 R17 K34 ["View"]
      118 DUPTABLE                         R18 K38 [{["Size"], ["tag"] = "col auto-y padding-xsmall stroke-default radius-medium bg-surface-300"}]
      119 GETIMPORT                        R19 K41 [UDim2.fromOffset]
      121 LOADN                            R20 260
      122 LOADN                            R21 0
      123 CALL                             R19 2 1
      124 SETTABLEKS                       R19 R18 K35 ["Size"]
      126 DUPTABLE                         R19 K49 [{"Title", "Gap1", "SaveToRoblox", "Gap2", "CreateAvatarLook", "Gap3", "CreateMakeupLook"}]
      127 GETUPVAL                         R20 4
      128 GETTABLEKS                       R20 R20 K6 ["createElement"]
      130 GETUPVAL                         R21 7
      131 GETTABLEKS                       R21 R21 K50 ["Text"]
      133 DUPTABLE                         R22 K52 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-xy padding-small text-caption-small content-muted"}]
      134 NAMECALL                         R23 R1 K53 ["getNextOrder"]
      136 CALL                             R23 1 1
      137 SETTABLEKS                       R23 R22 K9 ["LayoutOrder"]
      139 LOADK                            R25 K54 ["LookSaveMenu"]
      140 LOADK                            R26 K55 ["Save"]
      141 NAMECALL                         R23 R3 K56 ["getText"]
      143 CALL                             R23 3 1
      144 SETTABLEKS                       R23 R22 K50 ["Text"]
      146 CALL                             R20 2 1
      147 SETTABLEKS                       R20 R19 K42 ["Title"]
      149 GETUPVAL                         R20 4
      150 GETTABLEKS                       R20 R20 K6 ["createElement"]
      152 GETUPVAL                         R21 7
      153 GETTABLEKS                       R21 R21 K34 ["View"]
      155 DUPTABLE                         R22 K57 [{"LayoutOrder", "Size"}]
      156 NAMECALL                         R23 R1 K53 ["getNextOrder"]
      158 CALL                             R23 1 1
      159 SETTABLEKS                       R23 R22 K9 ["LayoutOrder"]
      161 GETIMPORT                        R23 K41 [UDim2.fromOffset]
      163 LOADN                            R24 0
      164 GETTABLEKS                       R25 R2 K58 ["Gap"]
      166 GETTABLEKS                       R25 R25 K59 ["XXSmall"]
      168 CALL                             R23 2 1
      169 SETTABLEKS                       R23 R22 K35 ["Size"]
      171 CALL                             R20 2 1
      172 SETTABLEKS                       R20 R19 K43 ["Gap1"]
      174 GETUPVAL                         R20 4
      175 GETTABLEKS                       R20 R20 K6 ["createElement"]
      177 GETUPVAL                         R21 7
      178 GETTABLEKS                       R21 R21 K60 ["Tooltip"]
      180 DUPTABLE                         R22 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      181 NAMECALL                         R23 R1 K53 ["getNextOrder"]
      183 CALL                             R23 1 1
      184 SETTABLEKS                       R23 R22 K9 ["LayoutOrder"]
      186 LOADK                            R25 K54 ["LookSaveMenu"]
      187 LOADK                            R26 K44 ["SaveToRoblox"]
      188 NAMECALL                         R23 R3 K56 ["getText"]
      190 CALL                             R23 3 1
      191 SETTABLEKS                       R23 R22 K61 ["title"]
      193 LOADK                            R25 K54 ["LookSaveMenu"]
      194 LOADK                            R26 K65 ["TooltipSaveToRobloxDescription"]
      195 NAMECALL                         R23 R3 K56 ["getText"]
      197 CALL                             R23 3 1
      198 SETTABLEKS                       R23 R22 K62 ["text"]
      200 GETUPVAL                         R23 7
      201 GETTABLEKS                       R23 R23 K29 ["Enums"]
      203 GETTABLEKS                       R23 R23 K66 ["PopoverSide"]
      205 GETTABLEKS                       R23 R23 K67 ["Right"]
      207 SETTABLEKS                       R23 R22 K63 ["side"]
      209 GETUPVAL                         R23 7
      210 GETTABLEKS                       R23 R23 K29 ["Enums"]
      212 GETTABLEKS                       R23 R23 K30 ["PopoverAlign"]
      214 GETTABLEKS                       R23 R23 K31 ["Start"]
      216 SETTABLEKS                       R23 R22 K20 ["align"]
      218 GETUPVAL                         R23 4
      219 GETTABLEKS                       R23 R23 K6 ["createElement"]
      221 GETUPVAL                         R24 7
      222 GETTABLEKS                       R24 R24 K50 ["Text"]
      224 DUPTABLE                         R25 K70 [{["Text"], ["Size"], ["tag"] = "auto-y padding-small text-body-small text-align-x-left content-system-contrast", ["onActivated"]}]
      225 LOADK                            R28 K54 ["LookSaveMenu"]
      226 LOADK                            R29 K44 ["SaveToRoblox"]
      227 NAMECALL                         R26 R3 K56 ["getText"]
      229 CALL                             R26 3 1
      230 SETTABLEKS                       R26 R25 K50 ["Text"]
      232 GETIMPORT                        R26 K41 [UDim2.fromOffset]
      234 LOADN                            R27 250
      235 LOADN                            R28 0
      236 CALL                             R26 2 1
      237 SETTABLEKS                       R26 R25 K35 ["Size"]
      239 NEWCLOSURE                       R26 P0
      240 CAPTURE                          VAL R0
      241 SETTABLEKS                       R26 R25 K69 ["onActivated"]
      243 CALL                             R23 2 -1
      244 CALL                             R20 -1 1
      245 SETTABLEKS                       R20 R19 K44 ["SaveToRoblox"]
      247 GETUPVAL                         R20 3
      248 CALL                             R20 0 1
      249 JUMPIFNOT                        R20 ; [+26]
      250 GETTABLEKS                       R20 R4 K71 ["showCreateAvatarLook"]
      252 JUMPIFNOT                        R20 ; [+23]
      253 GETUPVAL                         R20 4
      254 GETTABLEKS                       R20 R20 K6 ["createElement"]
      256 GETUPVAL                         R21 7
      257 GETTABLEKS                       R21 R21 K34 ["View"]
      259 DUPTABLE                         R22 K57 [{"LayoutOrder", "Size"}]
      260 NAMECALL                         R23 R1 K53 ["getNextOrder"]
      262 CALL                             R23 1 1
      263 SETTABLEKS                       R23 R22 K9 ["LayoutOrder"]
      265 GETIMPORT                        R23 K41 [UDim2.fromOffset]
      267 LOADN                            R24 0
      268 GETTABLEKS                       R25 R2 K58 ["Gap"]
      270 GETTABLEKS                       R25 R25 K59 ["XXSmall"]
      272 CALL                             R23 2 1
      273 SETTABLEKS                       R23 R22 K35 ["Size"]
      275 CALL                             R20 2 1
      276 SETTABLEKS                       R20 R19 K45 ["Gap2"]
      278 GETUPVAL                         R20 3
      279 CALL                             R20 0 1
      280 JUMPIFNOT                        R20 ; [+87]
      281 GETTABLEKS                       R20 R4 K71 ["showCreateAvatarLook"]
      283 JUMPIFNOT                        R20 ; [+84]
      284 GETUPVAL                         R20 4
      285 GETTABLEKS                       R20 R20 K6 ["createElement"]
      287 GETUPVAL                         R21 7
      288 GETTABLEKS                       R21 R21 K60 ["Tooltip"]
      290 DUPTABLE                         R22 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      291 NAMECALL                         R23 R1 K53 ["getNextOrder"]
      293 CALL                             R23 1 1
      294 SETTABLEKS                       R23 R22 K9 ["LayoutOrder"]
      296 LOADK                            R25 K54 ["LookSaveMenu"]
      297 LOADK                            R26 K46 ["CreateAvatarLook"]
      298 NAMECALL                         R23 R3 K56 ["getText"]
      300 CALL                             R23 3 1
      301 SETTABLEKS                       R23 R22 K61 ["title"]
      303 LOADK                            R25 K54 ["LookSaveMenu"]
      304 LOADK                            R26 K72 ["TooltipCreateAvatarLookDescription"]
      305 NAMECALL                         R23 R3 K56 ["getText"]
      307 CALL                             R23 3 1
      308 SETTABLEKS                       R23 R22 K62 ["text"]
      310 GETUPVAL                         R23 7
      311 GETTABLEKS                       R23 R23 K29 ["Enums"]
      313 GETTABLEKS                       R23 R23 K66 ["PopoverSide"]
      315 GETTABLEKS                       R23 R23 K67 ["Right"]
      317 SETTABLEKS                       R23 R22 K63 ["side"]
      319 GETUPVAL                         R23 7
      320 GETTABLEKS                       R23 R23 K29 ["Enums"]
      322 GETTABLEKS                       R23 R23 K30 ["PopoverAlign"]
      324 GETTABLEKS                       R23 R23 K31 ["Start"]
      326 SETTABLEKS                       R23 R22 K20 ["align"]
      328 GETUPVAL                         R23 4
      329 GETTABLEKS                       R23 R23 K6 ["createElement"]
      331 GETUPVAL                         R24 7
      332 GETTABLEKS                       R24 R24 K50 ["Text"]
      334 DUPTABLE                         R25 K73 [{"Text", "Size", "tag", "onActivated"}]
      335 LOADK                            R28 K54 ["LookSaveMenu"]
      336 LOADK                            R29 K46 ["CreateAvatarLook"]
      337 NAMECALL                         R26 R3 K56 ["getText"]
      339 CALL                             R26 3 1
      340 SETTABLEKS                       R26 R25 K50 ["Text"]
      342 GETIMPORT                        R26 K41 [UDim2.fromOffset]
      344 LOADN                            R27 250
      345 LOADN                            R28 0
      346 CALL                             R26 2 1
      347 SETTABLEKS                       R26 R25 K35 ["Size"]
      349 GETTABLEKS                       R27 R4 K74 ["canCreateAvatarLook"]
      351 JUMPIFNOT                        R27 ; [+2]
      352 LOADK                            R26 K68 ["auto-y padding-small text-body-small text-align-x-left content-system-contrast"]
      353 JUMP                             ; [+1]
      354 LOADK                            R26 K75 ["auto-y padding-small text-body-small text-align-x-left content-muted"]
      355 SETTABLEKS                       R26 R25 K36 ["tag"]
      357 GETTABLEKS                       R27 R4 K74 ["canCreateAvatarLook"]
      359 JUMPIFNOT                        R27 ; [+3]
      360 NEWCLOSURE                       R26 P1
      361 CAPTURE                          VAL R0
      362 JUMP                             ; [+1]
      363 LOADNIL                          R26
      364 SETTABLEKS                       R26 R25 K69 ["onActivated"]
      366 CALL                             R23 2 -1
      367 CALL                             R20 -1 1
      368 SETTABLEKS                       R20 R19 K46 ["CreateAvatarLook"]
      370 MOVE                             R20 R7
      371 JUMPIFNOT                        R20 ; [+23]
      372 GETUPVAL                         R20 4
      373 GETTABLEKS                       R20 R20 K6 ["createElement"]
      375 GETUPVAL                         R21 7
      376 GETTABLEKS                       R21 R21 K34 ["View"]
      378 DUPTABLE                         R22 K57 [{"LayoutOrder", "Size"}]
      379 NAMECALL                         R23 R1 K53 ["getNextOrder"]
      381 CALL                             R23 1 1
      382 SETTABLEKS                       R23 R22 K9 ["LayoutOrder"]
      384 GETIMPORT                        R23 K41 [UDim2.fromOffset]
      386 LOADN                            R24 0
      387 GETTABLEKS                       R25 R2 K58 ["Gap"]
      389 GETTABLEKS                       R25 R25 K59 ["XXSmall"]
      391 CALL                             R23 2 1
      392 SETTABLEKS                       R23 R22 K35 ["Size"]
      394 CALL                             R20 2 1
      395 SETTABLEKS                       R20 R19 K47 ["Gap3"]
      397 MOVE                             R20 R7
      398 JUMPIFNOT                        R20 ; [+80]
      399 GETUPVAL                         R20 4
      400 GETTABLEKS                       R20 R20 K6 ["createElement"]
      402 GETUPVAL                         R21 7
      403 GETTABLEKS                       R21 R21 K60 ["Tooltip"]
      405 DUPTABLE                         R22 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      406 NAMECALL                         R23 R1 K53 ["getNextOrder"]
      408 CALL                             R23 1 1
      409 SETTABLEKS                       R23 R22 K9 ["LayoutOrder"]
      411 LOADK                            R25 K54 ["LookSaveMenu"]
      412 LOADK                            R26 K48 ["CreateMakeupLook"]
      413 NAMECALL                         R23 R3 K56 ["getText"]
      415 CALL                             R23 3 1
      416 SETTABLEKS                       R23 R22 K61 ["title"]
      418 LOADK                            R25 K54 ["LookSaveMenu"]
      419 LOADK                            R26 K76 ["TooltipCreateMakeupLookDescription"]
      420 NAMECALL                         R23 R3 K56 ["getText"]
      422 CALL                             R23 3 1
      423 SETTABLEKS                       R23 R22 K62 ["text"]
      425 GETUPVAL                         R23 7
      426 GETTABLEKS                       R23 R23 K29 ["Enums"]
      428 GETTABLEKS                       R23 R23 K66 ["PopoverSide"]
      430 GETTABLEKS                       R23 R23 K67 ["Right"]
      432 SETTABLEKS                       R23 R22 K63 ["side"]
      434 GETUPVAL                         R23 7
      435 GETTABLEKS                       R23 R23 K29 ["Enums"]
      437 GETTABLEKS                       R23 R23 K30 ["PopoverAlign"]
      439 GETTABLEKS                       R23 R23 K31 ["Start"]
      441 SETTABLEKS                       R23 R22 K20 ["align"]
      443 GETUPVAL                         R23 4
      444 GETTABLEKS                       R23 R23 K6 ["createElement"]
      446 GETUPVAL                         R24 7
      447 GETTABLEKS                       R24 R24 K50 ["Text"]
      449 DUPTABLE                         R25 K73 [{"Text", "Size", "tag", "onActivated"}]
      450 LOADK                            R28 K54 ["LookSaveMenu"]
      451 LOADK                            R29 K48 ["CreateMakeupLook"]
      452 NAMECALL                         R26 R3 K56 ["getText"]
      454 CALL                             R26 3 1
      455 SETTABLEKS                       R26 R25 K50 ["Text"]
      457 GETIMPORT                        R26 K41 [UDim2.fromOffset]
      459 LOADN                            R27 250
      460 LOADN                            R28 0
      461 CALL                             R26 2 1
      462 SETTABLEKS                       R26 R25 K35 ["Size"]
      464 JUMPIFNOT                        R6 ; [+2]
      465 LOADK                            R26 K68 ["auto-y padding-small text-body-small text-align-x-left content-system-contrast"]
      466 JUMP                             ; [+1]
      467 LOADK                            R26 K75 ["auto-y padding-small text-body-small text-align-x-left content-muted"]
      468 SETTABLEKS                       R26 R25 K36 ["tag"]
      470 JUMPIFNOT                        R6 ; [+3]
      471 NEWCLOSURE                       R26 P2
      472 CAPTURE                          VAL R0
      473 JUMP                             ; [+1]
      474 LOADNIL                          R26
      475 SETTABLEKS                       R26 R25 K69 ["onActivated"]
      477 CALL                             R23 2 -1
      478 CALL                             R20 -1 1
      479 SETTABLEKS                       R20 R19 K48 ["CreateMakeupLook"]
      481 CALL                             R16 3 1
      482 SETTABLEKS                       R16 R15 K32 ["Menu"]
      484 CALL                             R12 3 1
      485 SETTABLEKS                       R12 R11 K13 ["Content"]
      487 CALL                             R8 3 -1
      488 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["ContextServices"]
       30 GETTABLEKS                       R4 R4 K11 ["Localization"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Src"]
       36 GETTABLEKS                       R6 R6 K13 ["Flags"]
       38 GETTABLEKS                       R6 R6 K14 ["getFFlagAvatarPreviewerAvatarLooksEnabled"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K12 ["Src"]
       45 GETTABLEKS                       R7 R7 K15 ["Components"]
       47 GETTABLEKS                       R7 R7 K16 ["LookContext"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K12 ["Src"]
       54 GETTABLEKS                       R8 R8 K17 ["Hooks"]
       56 GETTABLEKS                       R8 R8 K18 ["useCheckLookEquippedItems"]
       58 CALL                             R7 1 1
       59 GETTABLEKS                       R8 R1 K17 ["Hooks"]
       61 GETTABLEKS                       R8 R8 K19 ["useTokens"]
       63 GETTABLEKS                       R9 R3 K20 ["Util"]
       65 GETTABLEKS                       R9 R9 K21 ["LayoutOrderIterator"]
       67 DUPCLOSURE                       R10 K22 [PROTO_3]
       68 CAPTURE                          VAL R9
       69 CAPTURE                          VAL R8
       70 CAPTURE                          VAL R4
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R6
       74 CAPTURE                          VAL R7
       75 CAPTURE                          VAL R1
       76 RETURN                           R10 1
