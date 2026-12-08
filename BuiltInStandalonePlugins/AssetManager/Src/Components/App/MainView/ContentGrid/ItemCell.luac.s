PROTO_0:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+2]
        3 GETUPVAL                         R1 1
        4 JUMP                             ; [+3]
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K0 ["Text"]
        8 GETUPVAL                         R2 3
        9 GETTABLEKS                       R2 R2 K1 ["createElement"]
       11 MOVE                             R3 R1
       12 DUPTABLE                         R4 K10 [{["LayoutOrder"], [2], ["ref"], ["sizeConstraint"], ["fontStyle"], ["tag"] = "size-full-0 auto-y text-align-x-left text-align-y-top text-wrap text-truncate-end content-emphasis", ["testId"] = "grid-asset-name"}]
       13 GETTABLEKS                       R5 R0 K2 ["LayoutOrder"]
       15 SETTABLEKS                       R5 R4 K2 ["LayoutOrder"]
       17 GETTABLEKS                       R5 R0 K11 ["Name"]
       19 SETTABLEKS                       R5 R4 K0 ["Text"]
       21 GETTABLEKS                       R5 R0 K12 ["SetAnchorInstance"]
       23 SETTABLEKS                       R5 R4 K3 ["ref"]
       25 DUPTABLE                         R5 K14 [{"MaxSize"}]
       26 GETIMPORT                        R6 K17 [Vector2.new]
       28 LOADK                            R7 K18 [Infinity]
       29 GETTABLEKS                       R8 R0 K19 ["NameLabelHeight"]
       31 CALL                             R6 2 1
       32 SETTABLEKS                       R6 R5 K13 ["MaxSize"]
       34 SETTABLEKS                       R5 R4 K4 ["sizeConstraint"]
       36 DUPTABLE                         R5 K24 [{["Font"], ["FontSize"], ["LineHeight"] = 1}]
       37 GETTABLEKS                       R6 R0 K20 ["Font"]
       39 SETTABLEKS                       R6 R5 K20 ["Font"]
       41 GETTABLEKS                       R6 R0 K21 ["FontSize"]
       43 SETTABLEKS                       R6 R5 K21 ["FontSize"]
       45 SETTABLEKS                       R5 R4 K5 ["fontStyle"]
       47 CALL                             R2 2 -1
       48 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Tooltip"]
        6 DUPTABLE                         R3 K5 [{"LayoutOrder", "title", "side"}]
        7 GETTABLEKS                       R4 R0 K2 ["LayoutOrder"]
        9 SETTABLEKS                       R4 R3 K2 ["LayoutOrder"]
       11 GETTABLEKS                       R4 R0 K6 ["Name"]
       13 SETTABLEKS                       R4 R3 K3 ["title"]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K7 ["Enums"]
       18 GETTABLEKS                       R4 R4 K8 ["PopoverSide"]
       20 GETTABLEKS                       R4 R4 K9 ["Bottom"]
       22 SETTABLEKS                       R4 R3 K4 ["side"]
       24 DUPTABLE                         R4 K11 [{"NameContainer"}]
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K0 ["createElement"]
       28 GETUPVAL                         R6 1
       29 GETTABLEKS                       R6 R6 K12 ["View"]
       31 DUPTABLE                         R7 K18 [{["Size"], ["tag"] = "auto-y", ["testId"] = "grid-asset-name-container"}]
       32 GETIMPORT                        R8 K21 [UDim2.fromOffset]
       34 GETTABLEKS                       R9 R0 K22 ["TextHorizontalSize"]
       36 LOADN                            R10 0
       37 CALL                             R8 2 1
       38 SETTABLEKS                       R8 R7 K13 ["Size"]
       40 GETUPVAL                         R8 0
       41 GETTABLEKS                       R8 R8 K0 ["createElement"]
       43 GETUPVAL                         R9 2
       44 DUPTABLE                         R10 K27 [{"Name", "NameLabelHeight", "Font", "FontSize", "SetAnchorInstance"}]
       45 GETTABLEKS                       R11 R0 K6 ["Name"]
       47 SETTABLEKS                       R11 R10 K6 ["Name"]
       49 GETTABLEKS                       R11 R0 K23 ["NameLabelHeight"]
       51 SETTABLEKS                       R11 R10 K23 ["NameLabelHeight"]
       53 GETTABLEKS                       R11 R0 K24 ["Font"]
       55 SETTABLEKS                       R11 R10 K24 ["Font"]
       57 GETTABLEKS                       R11 R0 K25 ["FontSize"]
       59 SETTABLEKS                       R11 R10 K25 ["FontSize"]
       61 GETTABLEKS                       R11 R0 K26 ["SetAnchorInstance"]
       63 SETTABLEKS                       R11 R10 K26 ["SetAnchorInstance"]
       65 CALL                             R8 2 -1
       66 CALL                             R5 -1 1
       67 SETTABLEKS                       R5 R4 K10 ["NameContainer"]
       69 CALL                             R1 3 -1
       70 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["UiZone"]
        4 GETTABLEKS                       R2 R2 K1 ["Browser"]
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["Cell"]
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K3 ["Key"]
       12 GETUPVAL                         R5 3
       13 NAMECALL                         R0 R0 K4 ["handleMouse2Click"]
       15 CALL                             R0 5 0
       16 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R5 1
        2 GETTABLEKS                       R5 R5 K0 ["UiZone"]
        4 GETTABLEKS                       R5 R5 K1 ["Browser"]
        6 GETUPVAL                         R6 2
        7 GETTABLEKS                       R6 R6 K2 ["Key"]
        9 NAMECALL                         R3 R3 K3 ["handleMouse1Down"]
       11 CALL                             R3 3 0
       12 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R5 1
        2 GETTABLEKS                       R5 R5 K0 ["UiZone"]
        4 GETTABLEKS                       R5 R5 K1 ["Browser"]
        6 GETUPVAL                         R6 2
        7 GETTABLEKS                       R6 R6 K2 ["Key"]
        9 NAMECALL                         R3 R3 K3 ["handleMouse1Up"]
       11 CALL                             R3 3 0
       12 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["use"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["Hooks"]
       11 GETTABLEKS                       R3 R3 K3 ["useTokens"]
       13 CALL                             R3 0 1
       14 GETUPVAL                         R4 3
       15 GETTABLEKS                       R4 R4 K1 ["use"]
       17 CALL                             R4 0 1
       18 GETUPVAL                         R5 4
       19 GETTABLEKS                       R5 R5 K1 ["use"]
       21 CALL                             R5 0 1
       22 GETUPVAL                         R6 5
       23 GETTABLEKS                       R7 R0 K4 ["Cell"]
       25 CALL                             R6 1 1
       26 LOADN                            R7 0
       27 GETUPVAL                         R8 6
       28 GETTABLEKS                       R8 R8 K5 ["AssetType"]
       30 GETTABLEKS                       R8 R8 K6 ["Model"]
       32 LOADK                            R9 K7 [""]
       33 LOADNIL                          R10
       34 GETUPVAL                         R11 6
       35 GETTABLEKS                       R11 R11 K8 ["ModerationStatus"]
       37 GETTABLEKS                       R11 R11 K9 ["Placeholder"]
       39 GETUPVAL                         R12 6
       40 GETTABLEKS                       R12 R12 K10 ["DraftStatus"]
       42 GETTABLEKS                       R12 R12 K11 ["Unspecified"]
       44 NAMECALL                         R13 R5 K12 ["getItemsCache"]
       46 CALL                             R13 1 1
       47 GETTABLEKS                       R14 R0 K4 ["Cell"]
       49 GETUPVAL                         R15 7
       50 CALL                             R15 0 1
       51 LOADK                            R16 K7 [""]
       52 GETTABLEKS                       R18 R0 K4 ["Cell"]
       54 GETTABLE                         R17 R15 R18
       55 JUMPIFNOT                        R17 ; [+2]
       56 LOADK                            R16 K13 ["bg-shift-200"]
       57 JUMP                             ; [+1]
       58 LOADK                            R16 K14 ["bg-paper"]
       59 GETTABLEKS                       R18 R0 K15 ["Size"]
       61 GETTABLEKS                       R18 R18 K16 ["X"]
       63 GETTABLEKS                       R18 R18 K17 ["Offset"]
       65 GETUPVAL                         R20 8
       66 LOADK                            R22 K19 ["CellTagPadding"]
       67 NAMECALL                         R20 R20 K20 ["GetAttribute"]
       69 CALL                             R20 2 1
       70 MULK                             R19 R20 K18 [2]
       71 SUB                              R17 R18 R19
       72 GETUPVAL                         R18 9
       73 GETTABLEKS                       R18 R18 K21 ["useRef"]
       75 LOADNIL                          R19
       76 CALL                             R18 1 1
       77 GETUPVAL                         R19 9
       78 GETTABLEKS                       R19 R19 K21 ["useRef"]
       80 LOADNIL                          R20
       81 CALL                             R19 1 1
       82 GETUPVAL                         R20 9
       83 GETTABLEKS                       R20 R20 K22 ["useState"]
       85 LOADNIL                          R21
       86 CALL                             R20 1 2
       87 GETUPVAL                         R22 10
       88 MOVE                             R23 R18
       89 CALL                             R22 1 1
       90 GETUPVAL                         R23 10
       91 MOVE                             R24 R19
       92 CALL                             R23 1 1
       93 GETUPVAL                         R24 11
       94 MOVE                             R25 R22
       95 GETTABLEKS                       R26 R0 K4 ["Cell"]
       97 CALL                             R24 2 1
       98 GETUPVAL                         R25 12
       99 GETUPVAL                         R26 6
      100 GETTABLEKS                       R26 R26 K23 ["MenuContext"]
      102 GETTABLEKS                       R26 R26 K24 ["Asset"]
      104 DUPTABLE                         R27 K27 [{"Path", "Index"}]
      105 GETTABLEKS                       R28 R0 K4 ["Cell"]
      107 SETTABLEKS                       R28 R27 K25 ["Path"]
      109 GETTABLEKS                       R28 R0 K28 ["Key"]
      111 SETTABLEKS                       R28 R27 K26 ["Index"]
      113 CALL                             R25 2 1
      114 GETUPVAL                         R27 13
      115 CALL                             R27 0 1
      116 JUMPIFNOT                        R27 ; [+4]
      117 GETTABLEKS                       R27 R0 K28 ["Key"]
      119 JUMPIFNOTEQKN                    R27 K29 [1] ; [+3]
      121 MOVE                             R26 R21
      122 JUMP                             ; [+1]
      123 LOADNIL                          R26
      124 GETTABLEKS                       R27 R0 K30 ["ParentScope"]
      126 GETTABLEKS                       R30 R27 K31 ["Uid"]
      128 MOVE                             R31 R14
      129 GETUPVAL                         R32 6
      130 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      132 GETTABLEKS                       R32 R32 K5 ["AssetType"]
      134 NAMECALL                         R28 R13 K33 ["getItemField"]
      136 CALL                             R28 4 1
      137 MOVE                             R8 R28
      138 GETTABLEKS                       R30 R27 K31 ["Uid"]
      140 MOVE                             R31 R14
      141 GETUPVAL                         R32 6
      142 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      144 GETTABLEKS                       R32 R32 K34 ["DisplayName"]
      146 NAMECALL                         R28 R13 K33 ["getItemField"]
      148 CALL                             R28 4 1
      149 MOVE                             R9 R28
      150 GETTABLEKS                       R30 R27 K31 ["Uid"]
      152 MOVE                             R31 R14
      153 GETUPVAL                         R32 6
      154 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      156 GETTABLEKS                       R32 R32 K35 ["AssetId"]
      158 NAMECALL                         R28 R13 K33 ["getItemField"]
      160 CALL                             R28 4 1
      161 MOVE                             R7 R28
      162 JUMPIFNOT                        R7 ; [+2]
      163 JUMPIFNOT                        R8 ; [+1]
      164 JUMPIF                           R9 ; [+2]
      165 LOADNIL                          R28
      166 RETURN                           R28 1
      167 GETTABLEKS                       R30 R27 K31 ["Uid"]
      169 MOVE                             R31 R14
      170 GETUPVAL                         R32 6
      171 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      173 GETTABLEKS                       R32 R32 K36 ["IsPackage"]
      175 NAMECALL                         R28 R13 K33 ["getItemField"]
      177 CALL                             R28 4 1
      178 MOVE                             R10 R28
      179 GETTABLEKS                       R30 R27 K31 ["Uid"]
      181 MOVE                             R31 R14
      182 GETUPVAL                         R32 6
      183 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      185 GETTABLEKS                       R32 R32 K8 ["ModerationStatus"]
      187 NAMECALL                         R28 R13 K33 ["getItemField"]
      189 CALL                             R28 4 1
      190 MOVE                             R11 R28
      191 GETUPVAL                         R28 14
      192 CALL                             R28 0 1
      193 JUMPIFNOT                        R28 ; [+12]
      194 GETTABLEKS                       R30 R27 K31 ["Uid"]
      196 MOVE                             R31 R14
      197 GETUPVAL                         R32 6
      198 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      200 GETTABLEKS                       R32 R32 K10 ["DraftStatus"]
      202 NAMECALL                         R28 R13 K33 ["getItemField"]
      204 CALL                             R28 4 1
      205 MOVE                             R12 R28
      206 GETUPVAL                         R29 6
      207 GETTABLEKS                       R29 R29 K8 ["ModerationStatus"]
      209 GETTABLEKS                       R29 R29 K37 ["Rejected"]
      211 JUMPIFEQ                         R11 R29 ; [+2]
      213 LOADB                            R28 0 +1
      214 LOADB                            R28 1
      215 GETUPVAL                         R30 6
      216 GETTABLEKS                       R30 R30 K10 ["DraftStatus"]
      218 GETTABLEKS                       R30 R30 K38 ["Draft"]
      220 JUMPIFEQ                         R12 R30 ; [+2]
      222 LOADB                            R29 0 +1
      223 LOADB                            R29 1
      224 GETUPVAL                         R31 15
      225 CALL                             R31 0 1
      226 NOT                              R30 R31
      227 JUMPIFNOT                        R30 ; [+9]
      228 GETUPVAL                         R31 16
      229 MOVE                             R32 R9
      230 CALL                             R31 1 1
      231 GETTABLEKS                       R31 R31 K16 ["X"]
      233 JUMPIFLT                         R17 R31 ; [+2]
      235 LOADB                            R30 0 +1
      236 LOADB                            R30 1
      237 GETTABLEKS                       R32 R0 K4 ["Cell"]
      239 GETTABLE                         R31 R15 R32
      240 NEWCLOSURE                       R32 P0
      241 CAPTURE                          VAL R4
      242 CAPTURE                          UPVAL U6
      243 CAPTURE                          VAL R0
      244 CAPTURE                          VAL R25
      245 GETTABLEKS                       R35 R3 K39 ["Typography"]
      247 GETTABLEKS                       R35 R35 K40 ["BodySmall"]
      249 GETTABLEKS                       R35 R35 K41 ["FontSize"]
      251 GETTABLEKS                       R36 R3 K39 ["Typography"]
      253 GETTABLEKS                       R36 R36 K40 ["BodySmall"]
      255 GETTABLEKS                       R36 R36 K42 ["LineHeight"]
      257 MUL                              R34 R35 R36
      258 MULK                             R33 R34 K18 [2]
      259 LOADN                            R35 0
      260 GETTABLEKS                       R37 R0 K15 ["Size"]
      262 GETTABLEKS                       R37 R37 K16 ["X"]
      264 GETTABLEKS                       R37 R37 K17 ["Offset"]
      266 GETTABLEKS                       R39 R3 K43 ["Padding"]
      268 GETTABLEKS                       R39 R39 K44 ["XSmall"]
      270 MULK                             R38 R39 K18 [2]
      271 SUB                              R36 R37 R38
      272 FASTCALL2                        MATH_MAX R35 R36 ; [+3]
      274 GETIMPORT                        R34 K47 [math.max]
      276 CALL                             R34 2 1
      277 GETUPVAL                         R35 9
      278 GETTABLEKS                       R35 R35 K48 ["createElement"]
      280 GETUPVAL                         R36 2
      281 GETTABLEKS                       R36 R36 K49 ["View"]
      283 DUPTABLE                         R37 K54 [{"LayoutOrder", "Size", "Position", "ref", "tag"}]
      284 GETTABLEKS                       R38 R0 K28 ["Key"]
      286 SETTABLEKS                       R38 R37 K50 ["LayoutOrder"]
      288 GETTABLEKS                       R38 R0 K15 ["Size"]
      290 SETTABLEKS                       R38 R37 K15 ["Size"]
      292 GETTABLEKS                       R38 R0 K51 ["Position"]
      294 SETTABLEKS                       R38 R37 K51 ["Position"]
      296 SETTABLEKS                       R18 R37 K52 ["ref"]
      298 NEWTABLE                         R38 4 0
      300 LOADB                            R39 1
      301 SETTABLEKS                       R39 R38 K55 ["align-x-center align-y-top padding-xsmall radius-medium"]
      303 SETTABLEKS                       R31 R38 K56 ["bg-action-soft-emphasis"]
      305 NOT                              R40 R31
      306 AND                              R39 R40 R22
      307 SETTABLEKS                       R39 R38 K13 ["bg-shift-200"]
      309 SETTABLEKS                       R24 R38 K57 ["stroke-standard stroke-position-inner stroke-system-emphasis"]
      311 SETTABLEKS                       R38 R37 K53 ["tag"]
      313 DUPTABLE                         R38 K60 [{"InputHandler", "InsertOrImportTutorialTooltip"}]
      314 GETUPVAL                         R39 9
      315 GETTABLEKS                       R39 R39 K48 ["createElement"]
      317 LOADK                            R40 K61 ["ImageButton"]
      318 NEWTABLE                         R41 4 0
      320 GETUPVAL                         R42 9
      321 GETTABLEKS                       R42 R42 K62 ["Event"]
      323 GETTABLEKS                       R42 R42 K63 ["MouseButton2Click"]
      325 SETTABLE                         R32 R41 R42
      326 GETUPVAL                         R42 9
      327 GETTABLEKS                       R42 R42 K62 ["Event"]
      329 GETTABLEKS                       R42 R42 K64 ["MouseButton1Down"]
      331 NEWCLOSURE                       R43 P1
      332 CAPTURE                          VAL R4
      333 CAPTURE                          UPVAL U6
      334 CAPTURE                          VAL R0
      335 SETTABLE                         R43 R41 R42
      336 GETUPVAL                         R42 9
      337 GETTABLEKS                       R42 R42 K62 ["Event"]
      339 GETTABLEKS                       R42 R42 K65 ["MouseButton1Up"]
      341 NEWCLOSURE                       R43 P2
      342 CAPTURE                          VAL R4
      343 CAPTURE                          UPVAL U6
      344 CAPTURE                          VAL R0
      345 SETTABLE                         R43 R41 R42
      346 GETUPVAL                         R42 9
      347 GETTABLEKS                       R42 R42 K66 ["Tag"]
      349 LOADK                            R43 K67 ["gui-object-defaults size-full col gap-xsmall data-testid=item-cell-input"]
      350 SETTABLE                         R43 R41 R42
      351 DUPTABLE                         R42 K70 [{"ThumbnailContainer", "CellData"}]
      352 GETUPVAL                         R43 9
      353 GETTABLEKS                       R43 R43 K48 ["createElement"]
      355 GETUPVAL                         R44 2
      356 GETTABLEKS                       R44 R44 K49 ["View"]
      358 DUPTABLE                         R45 K73 [{["LayoutOrder"], ["Size"], ["ref"], ["tag"], ["testId"] = "grid-thumbnail-container"}]
      359 NAMECALL                         R46 R1 K74 ["getNextOrder"]
      361 CALL                             R46 1 1
      362 SETTABLEKS                       R46 R45 K50 ["LayoutOrder"]
      364 GETIMPORT                        R46 K77 [UDim2.fromOffset]
      366 MOVE                             R47 R34
      367 MOVE                             R48 R34
      368 CALL                             R46 2 1
      369 SETTABLEKS                       R46 R45 K15 ["Size"]
      371 SETTABLEKS                       R19 R45 K52 ["ref"]
      373 LOADK                            R46 K78 ["radius-small %*"]
      374 MOVE                             R48 R16
      375 NAMECALL                         R46 R46 K79 ["format"]
      377 CALL                             R46 2 1
      378 SETTABLEKS                       R46 R45 K53 ["tag"]
      380 DUPTABLE                         R46 K84 [{"Thumbnail", "PackageLinkIcon", "AssetStatus", "AudioOverlay"}]
      381 GETUPVAL                         R47 9
      382 GETTABLEKS                       R47 R47 K48 ["createElement"]
      384 GETUPVAL                         R48 17
      385 DUPTABLE                         R49 K85 [{"AssetId", "AssetType"}]
      386 SETTABLEKS                       R7 R49 K35 ["AssetId"]
      388 SETTABLEKS                       R8 R49 K5 ["AssetType"]
      390 CALL                             R47 2 1
      391 SETTABLEKS                       R47 R46 K80 ["Thumbnail"]
      393 JUMPIFNOT                        R10 ; [+7]
      394 GETUPVAL                         R47 9
      395 GETTABLEKS                       R47 R47 K48 ["createElement"]
      397 GETUPVAL                         R48 18
      398 DUPTABLE                         R49 K88 [{["IsGrid"] = True}]
      399 CALL                             R47 2 1
      400 JUMP                             ; [+1]
      401 LOADNIL                          R47
      402 SETTABLEKS                       R47 R46 K81 ["PackageLinkIcon"]
      404 JUMPIF                           R28 ; [+1]
      405 JUMPIFNOT                        R29 ; [+15]
      406 GETUPVAL                         R47 9
      407 GETTABLEKS                       R47 R47 K48 ["createElement"]
      409 GETUPVAL                         R48 19
      410 DUPTABLE                         R49 K92 [{["AssetId"], ["AssetPath"], ["IsModerated"], ["IsDraft"], ["IsGrid"] = True}]
      411 SETTABLEKS                       R7 R49 K35 ["AssetId"]
      413 SETTABLEKS                       R14 R49 K89 ["AssetPath"]
      415 SETTABLEKS                       R28 R49 K90 ["IsModerated"]
      417 SETTABLEKS                       R29 R49 K91 ["IsDraft"]
      419 CALL                             R47 2 1
      420 JUMP                             ; [+1]
      421 LOADNIL                          R47
      422 SETTABLEKS                       R47 R46 K82 ["AssetStatus"]
      424 GETUPVAL                         R48 20
      425 MOVE                             R49 R8
      426 MOVE                             R50 R11
      427 CALL                             R48 2 1
      428 JUMPIFNOT                        R48 ; [+13]
      429 GETUPVAL                         R47 9
      430 GETTABLEKS                       R47 R47 K48 ["createElement"]
      432 GETUPVAL                         R48 21
      433 DUPTABLE                         R49 K95 [{"AssetId", "IsHovered", "OnRightClick"}]
      434 SETTABLEKS                       R7 R49 K35 ["AssetId"]
      436 SETTABLEKS                       R23 R49 K93 ["IsHovered"]
      438 SETTABLEKS                       R32 R49 K94 ["OnRightClick"]
      440 CALL                             R47 2 1
      441 JUMP                             ; [+1]
      442 LOADNIL                          R47
      443 SETTABLEKS                       R47 R46 K83 ["AudioOverlay"]
      445 CALL                             R43 3 1
      446 SETTABLEKS                       R43 R42 K68 ["ThumbnailContainer"]
      448 GETUPVAL                         R43 9
      449 GETTABLEKS                       R43 R43 K48 ["createElement"]
      451 GETUPVAL                         R44 2
      452 GETTABLEKS                       R44 R44 K49 ["View"]
      454 DUPTABLE                         R45 K97 [{["LayoutOrder"], ["Size"], ["tag"] = "col align-x-left"}]
      455 NAMECALL                         R46 R1 K74 ["getNextOrder"]
      457 CALL                             R46 1 1
      458 SETTABLEKS                       R46 R45 K50 ["LayoutOrder"]
      460 GETIMPORT                        R46 K98 [UDim2.new]
      462 LOADN                            R47 1
      463 LOADN                            R48 0
      464 LOADN                            R49 0
      465 GETTABLEKS                       R51 R3 K39 ["Typography"]
      467 GETTABLEKS                       R51 R51 K99 ["CaptionSmall"]
      469 GETTABLEKS                       R51 R51 K41 ["FontSize"]
      471 ADD                              R50 R33 R51
      472 CALL                             R46 4 1
      473 SETTABLEKS                       R46 R45 K15 ["Size"]
      475 DUPTABLE                         R46 K102 [{"NameTag", "TypeTag"}]
      476 JUMPIFNOT                        R6 ; [+24]
      477 GETUPVAL                         R47 9
      478 GETTABLEKS                       R47 R47 K48 ["createElement"]
      480 GETUPVAL                         R48 22
      481 DUPTABLE                         R49 K106 [{"LayoutOrder", "InitialText", "ItemType", "ItemPath", "Size"}]
      482 NAMECALL                         R50 R1 K74 ["getNextOrder"]
      484 CALL                             R50 1 1
      485 SETTABLEKS                       R50 R49 K50 ["LayoutOrder"]
      487 SETTABLEKS                       R9 R49 K103 ["InitialText"]
      489 SETTABLEKS                       R8 R49 K104 ["ItemType"]
      491 GETTABLEKS                       R50 R0 K4 ["Cell"]
      493 SETTABLEKS                       R50 R49 K105 ["ItemPath"]
      495 GETTABLEKS                       R50 R0 K15 ["Size"]
      497 SETTABLEKS                       R50 R49 K15 ["Size"]
      499 CALL                             R47 2 1
      500 JUMP                             ; [+70]
      501 JUMPIFNOT                        R30 ; [+36]
      502 GETUPVAL                         R47 9
      503 GETTABLEKS                       R47 R47 K48 ["createElement"]
      505 GETUPVAL                         R48 23
      506 DUPTABLE                         R49 K112 [{"LayoutOrder", "Name", "NameLabelHeight", "Font", "FontSize", "SetAnchorInstance", "TextHorizontalSize"}]
      507 NAMECALL                         R50 R1 K74 ["getNextOrder"]
      509 CALL                             R50 1 1
      510 SETTABLEKS                       R50 R49 K50 ["LayoutOrder"]
      512 SETTABLEKS                       R9 R49 K107 ["Name"]
      514 SETTABLEKS                       R33 R49 K108 ["NameLabelHeight"]
      516 GETTABLEKS                       R50 R3 K39 ["Typography"]
      518 GETTABLEKS                       R50 R50 K40 ["BodySmall"]
      520 GETTABLEKS                       R50 R50 K109 ["Font"]
      522 SETTABLEKS                       R50 R49 K109 ["Font"]
      524 GETTABLEKS                       R50 R3 K39 ["Typography"]
      526 GETTABLEKS                       R50 R50 K40 ["BodySmall"]
      528 GETTABLEKS                       R50 R50 K41 ["FontSize"]
      530 SETTABLEKS                       R50 R49 K41 ["FontSize"]
      532 SETTABLEKS                       R26 R49 K110 ["SetAnchorInstance"]
      534 SETTABLEKS                       R17 R49 K111 ["TextHorizontalSize"]
      536 CALL                             R47 2 1
      537 JUMP                             ; [+33]
      538 GETUPVAL                         R47 9
      539 GETTABLEKS                       R47 R47 K48 ["createElement"]
      541 GETUPVAL                         R48 24
      542 DUPTABLE                         R49 K113 [{"LayoutOrder", "Name", "NameLabelHeight", "Font", "FontSize", "SetAnchorInstance"}]
      543 NAMECALL                         R50 R1 K74 ["getNextOrder"]
      545 CALL                             R50 1 1
      546 SETTABLEKS                       R50 R49 K50 ["LayoutOrder"]
      548 SETTABLEKS                       R9 R49 K107 ["Name"]
      550 SETTABLEKS                       R33 R49 K108 ["NameLabelHeight"]
      552 GETTABLEKS                       R50 R3 K39 ["Typography"]
      554 GETTABLEKS                       R50 R50 K40 ["BodySmall"]
      556 GETTABLEKS                       R50 R50 K109 ["Font"]
      558 SETTABLEKS                       R50 R49 K109 ["Font"]
      560 GETTABLEKS                       R50 R3 K39 ["Typography"]
      562 GETTABLEKS                       R50 R50 K40 ["BodySmall"]
      564 GETTABLEKS                       R50 R50 K41 ["FontSize"]
      566 SETTABLEKS                       R50 R49 K41 ["FontSize"]
      568 SETTABLEKS                       R26 R49 K110 ["SetAnchorInstance"]
      570 CALL                             R47 2 1
      571 SETTABLEKS                       R47 R46 K100 ["NameTag"]
      573 GETUPVAL                         R47 9
      574 GETTABLEKS                       R47 R47 K48 ["createElement"]
      576 GETUPVAL                         R48 2
      577 GETTABLEKS                       R48 R48 K114 ["Text"]
      579 DUPTABLE                         R49 K116 [{["LayoutOrder"], ["Text"], ["tag"] = "size-0 auto-xy text-caption-small text-truncate-end content-muted"}]
      580 NAMECALL                         R50 R1 K74 ["getNextOrder"]
      582 CALL                             R50 1 1
      583 SETTABLEKS                       R50 R49 K50 ["LayoutOrder"]
      585 LOADK                            R52 K5 ["AssetType"]
      586 MOVE                             R53 R8
      587 NAMECALL                         R50 R2 K117 ["getText"]
      589 CALL                             R50 3 1
      590 SETTABLEKS                       R50 R49 K114 ["Text"]
      592 CALL                             R47 2 1
      593 SETTABLEKS                       R47 R46 K101 ["TypeTag"]
      595 CALL                             R43 3 1
      596 SETTABLEKS                       R43 R42 K69 ["CellData"]
      598 CALL                             R39 3 1
      599 SETTABLEKS                       R39 R38 K58 ["InputHandler"]
      601 GETTABLEKS                       R40 R0 K28 ["Key"]
      603 JUMPIFNOTEQKN                    R40 K29 [1] ; [+42]
      605 GETUPVAL                         R39 9
      606 GETTABLEKS                       R39 R39 K48 ["createElement"]
      608 GETUPVAL                         R40 25
      609 DUPTABLE                         R41 K123 [{"tutorialId", "stepId", "anchorInstance", "side", "align"}]
      610 GETUPVAL                         R42 6
      611 GETTABLEKS                       R42 R42 K124 ["TutorialId"]
      613 GETTABLEKS                       R42 R42 K125 ["Intro"]
      615 SETTABLEKS                       R42 R41 K118 ["tutorialId"]
      617 GETUPVAL                         R42 6
      618 GETTABLEKS                       R42 R42 K126 ["TutorialStepId"]
      620 GETTABLEKS                       R42 R42 K127 ["InsertOrImport"]
      622 SETTABLEKS                       R42 R41 K119 ["stepId"]
      624 SETTABLEKS                       R20 R41 K120 ["anchorInstance"]
      626 GETUPVAL                         R42 2
      627 GETTABLEKS                       R42 R42 K128 ["Enums"]
      629 GETTABLEKS                       R42 R42 K129 ["PopoverSide"]
      631 GETTABLEKS                       R42 R42 K130 ["Bottom"]
      633 SETTABLEKS                       R42 R41 K121 ["side"]
      635 GETUPVAL                         R42 2
      636 GETTABLEKS                       R42 R42 K128 ["Enums"]
      638 GETTABLEKS                       R42 R42 K131 ["PopoverAlign"]
      640 GETTABLEKS                       R42 R42 K132 ["Center"]
      642 SETTABLEKS                       R42 R41 K122 ["align"]
      644 CALL                             R39 2 1
      645 JUMP                             ; [+1]
      646 LOADNIL                          R39
      647 SETTABLEKS                       R39 R38 K59 ["InsertOrImportTutorialTooltip"]
      649 CALL                             R35 3 -1
      650 RETURN                           R35 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["ContextServices"]
       30 GETTABLEKS                       R5 R4 K11 ["Localization"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K12 ["Src"]
       36 GETTABLEKS                       R7 R7 K13 ["Components"]
       38 GETTABLEKS                       R7 R7 K14 ["Shared"]
       40 GETTABLEKS                       R7 R7 K15 ["AssetStatus"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K5 [require]
       45 GETTABLEKS                       R8 R0 K12 ["Src"]
       47 GETTABLEKS                       R8 R8 K13 ["Components"]
       49 GETTABLEKS                       R8 R8 K14 ["Shared"]
       51 GETTABLEKS                       R8 R8 K16 ["AudioPreviewOverlay"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K12 ["Src"]
       58 GETTABLEKS                       R9 R9 K13 ["Components"]
       60 GETTABLEKS                       R9 R9 K14 ["Shared"]
       62 GETTABLEKS                       R9 R9 K17 ["EditNameInput"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETTABLEKS                       R10 R0 K12 ["Src"]
       69 GETTABLEKS                       R10 R10 K13 ["Components"]
       71 GETTABLEKS                       R10 R10 K14 ["Shared"]
       73 GETTABLEKS                       R10 R10 K18 ["ItemThumbnail"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K12 ["Src"]
       80 GETTABLEKS                       R11 R11 K13 ["Components"]
       82 GETTABLEKS                       R11 R11 K14 ["Shared"]
       84 GETTABLEKS                       R11 R11 K19 ["PackageLinkIcon"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K5 [require]
       89 GETTABLEKS                       R12 R0 K12 ["Src"]
       91 GETTABLEKS                       R12 R12 K13 ["Components"]
       93 GETTABLEKS                       R12 R12 K14 ["Shared"]
       95 GETTABLEKS                       R12 R12 K20 ["TruncatableText"]
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K5 [require]
      100 GETTABLEKS                       R13 R0 K12 ["Src"]
      102 GETTABLEKS                       R13 R13 K13 ["Components"]
      104 GETTABLEKS                       R13 R13 K14 ["Shared"]
      106 GETTABLEKS                       R13 R13 K21 ["TutorialTooltip"]
      108 CALL                             R12 1 1
      109 GETIMPORT                        R13 K5 [require]
      111 GETTABLEKS                       R14 R0 K12 ["Src"]
      113 GETTABLEKS                       R14 R14 K22 ["Controllers"]
      115 GETTABLEKS                       R14 R14 K23 ["Input"]
      117 CALL                             R13 1 1
      118 GETIMPORT                        R14 K5 [require]
      120 GETTABLEKS                       R15 R0 K12 ["Src"]
      122 GETTABLEKS                       R15 R15 K22 ["Controllers"]
      124 GETTABLEKS                       R15 R15 K24 ["ItemsController"]
      126 CALL                             R14 1 1
      127 GETIMPORT                        R15 K5 [require]
      129 GETTABLEKS                       R16 R0 K12 ["Src"]
      131 GETTABLEKS                       R16 R16 K25 ["Hooks"]
      133 GETTABLEKS                       R16 R16 K26 ["useContextMenu"]
      135 CALL                             R15 1 1
      136 GETIMPORT                        R16 K5 [require]
      138 GETTABLEKS                       R17 R0 K12 ["Src"]
      140 GETTABLEKS                       R17 R17 K25 ["Hooks"]
      142 GETTABLEKS                       R17 R17 K27 ["useIsEditItem"]
      144 CALL                             R16 1 1
      145 GETIMPORT                        R17 K5 [require]
      147 GETTABLEKS                       R18 R0 K12 ["Src"]
      149 GETTABLEKS                       R18 R18 K25 ["Hooks"]
      151 GETTABLEKS                       R18 R18 K28 ["useItemDragHovered"]
      153 CALL                             R17 1 1
      154 GETIMPORT                        R18 K5 [require]
      156 GETTABLEKS                       R19 R0 K12 ["Src"]
      158 GETTABLEKS                       R19 R19 K25 ["Hooks"]
      160 GETTABLEKS                       R19 R19 K29 ["useItemHovered"]
      162 CALL                             R18 1 1
      163 GETIMPORT                        R19 K5 [require]
      165 GETTABLEKS                       R20 R0 K12 ["Src"]
      167 GETTABLEKS                       R20 R20 K25 ["Hooks"]
      169 GETTABLEKS                       R20 R20 K30 ["useItemSelection"]
      171 CALL                             R19 1 1
      172 GETIMPORT                        R20 K5 [require]
      174 GETTABLEKS                       R21 R0 K12 ["Src"]
      176 GETTABLEKS                       R21 R21 K31 ["Types"]
      178 CALL                             R20 1 1
      179 GETIMPORT                        R21 K5 [require]
      181 GETTABLEKS                       R22 R0 K12 ["Src"]
      183 GETTABLEKS                       R22 R22 K32 ["Util"]
      185 GETTABLEKS                       R22 R22 K33 ["isAudioPreviewable"]
      187 CALL                             R21 1 1
      188 GETTABLEKS                       R22 R2 K32 ["Util"]
      190 GETTABLEKS                       R22 R22 K34 ["LayoutOrderIterator"]
      192 GETTABLEKS                       R23 R2 K32 ["Util"]
      194 GETTABLEKS                       R23 R23 K35 ["GetTextSize"]
      196 GETIMPORT                        R24 K5 [require]
      198 GETTABLEKS                       R25 R0 K12 ["Src"]
      200 GETTABLEKS                       R25 R25 K36 ["Resources"]
      202 GETTABLEKS                       R25 R25 K37 ["PluginStyles"]
      204 CALL                             R24 1 1
      205 GETIMPORT                        R25 K5 [require]
      207 GETTABLEKS                       R26 R0 K12 ["Src"]
      209 GETTABLEKS                       R26 R26 K38 ["Flags"]
      211 GETTABLEKS                       R26 R26 K39 ["getFFlagAmrAvoidCommitStateUpdates"]
      213 CALL                             R25 1 1
      214 GETIMPORT                        R26 K5 [require]
      216 GETTABLEKS                       R27 R0 K12 ["Src"]
      218 GETTABLEKS                       R27 R27 K38 ["Flags"]
      220 GETTABLEKS                       R27 R27 K40 ["getFFlagAmrEnableDraftStatus"]
      222 CALL                             R26 1 1
      223 GETIMPORT                        R27 K5 [require]
      225 GETTABLEKS                       R28 R0 K12 ["Src"]
      227 GETTABLEKS                       R28 R28 K38 ["Flags"]
      229 GETTABLEKS                       R28 R28 K41 ["getFFlagAmrTextFitsTruncationTooltips"]
      231 CALL                             R27 1 1
      232 DUPCLOSURE                       R28 K42 [PROTO_0]
      233 CAPTURE                          VAL R27
      234 CAPTURE                          VAL R11
      235 CAPTURE                          VAL R1
      236 CAPTURE                          VAL R3
      237 DUPCLOSURE                       R29 K43 [PROTO_1]
      238 CAPTURE                          VAL R3
      239 CAPTURE                          VAL R1
      240 CAPTURE                          VAL R28
      241 DUPCLOSURE                       R30 K44 [PROTO_5]
      242 CAPTURE                          VAL R22
      243 CAPTURE                          VAL R5
      244 CAPTURE                          VAL R1
      245 CAPTURE                          VAL R13
      246 CAPTURE                          VAL R14
      247 CAPTURE                          VAL R16
      248 CAPTURE                          VAL R20
      249 CAPTURE                          VAL R19
      250 CAPTURE                          VAL R24
      251 CAPTURE                          VAL R3
      252 CAPTURE                          VAL R18
      253 CAPTURE                          VAL R17
      254 CAPTURE                          VAL R15
      255 CAPTURE                          VAL R25
      256 CAPTURE                          VAL R26
      257 CAPTURE                          VAL R27
      258 CAPTURE                          VAL R23
      259 CAPTURE                          VAL R9
      260 CAPTURE                          VAL R10
      261 CAPTURE                          VAL R6
      262 CAPTURE                          VAL R21
      263 CAPTURE                          VAL R7
      264 CAPTURE                          VAL R8
      265 CAPTURE                          VAL R29
      266 CAPTURE                          VAL R28
      267 CAPTURE                          VAL R12
      268 RETURN                           R30 1
