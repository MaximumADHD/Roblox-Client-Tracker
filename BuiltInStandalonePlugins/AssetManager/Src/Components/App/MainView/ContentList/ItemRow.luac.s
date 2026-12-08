PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["use"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["AssetInfoField"]
        7 GETTABLEKS                       R3 R3 K2 ["Creator"]
        9 JUMPIFNOTEQ                      R1 R3 ; [+11]
       11 GETTABLEKS                       R4 R0 K3 ["Name"]
       13 JUMPIFEQKS                       R4 K4 [""] ; [+4]
       15 GETTABLEKS                       R3 R0 K3 ["Name"]
       17 RETURN                           R3 1
       18 GETTABLEKS                       R3 R0 K5 ["Id"]
       20 RETURN                           R3 1
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K1 ["AssetInfoField"]
       24 GETTABLEKS                       R3 R3 K6 ["Modified"]
       26 JUMPIFEQ                         R1 R3 ; [+8]
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K1 ["AssetInfoField"]
       31 GETTABLEKS                       R3 R3 K7 ["Created"]
       33 JUMPIFNOTEQ                      R1 R3 ; [+19]
       35 JUMPIFNOTEQKN                    R0 K8 [0] ; [+7]
       37 GETUPVAL                         R3 2
       38 GETTABLEKS                       R3 R3 K9 ["Constants"]
       40 GETTABLEKS                       R3 R3 K10 ["PlaceholderText"]
       42 RETURN                           R3 1
       43 GETUPVAL                         R3 3
       44 GETIMPORT                        R4 K13 [DateTime.fromUnixTimestampMillis]
       46 MOVE                             R5 R0
       47 CALL                             R4 1 1
       48 NAMECALL                         R5 R2 K14 ["getLocale"]
       50 CALL                             R5 1 -1
       51 CALL                             R3 -1 -1
       52 RETURN                           R3 -1
       53 GETUPVAL                         R3 1
       54 GETTABLEKS                       R3 R3 K1 ["AssetInfoField"]
       56 GETTABLEKS                       R3 R3 K15 ["AssetType"]
       58 JUMPIFNOTEQ                      R1 R3 ; [+7]
       60 LOADK                            R5 K15 ["AssetType"]
       61 MOVE                             R6 R0
       62 NAMECALL                         R3 R2 K16 ["getText"]
       64 CALL                             R3 3 -1
       65 RETURN                           R3 -1
       66 GETUPVAL                         R3 1
       67 GETTABLEKS                       R3 R3 K1 ["AssetInfoField"]
       69 GETTABLEKS                       R3 R3 K17 ["Source"]
       71 JUMPIFNOTEQ                      R1 R3 ; [+7]
       73 LOADK                            R5 K18 ["AssetSource"]
       74 MOVE                             R6 R0
       75 NAMECALL                         R3 R2 K16 ["getText"]
       77 CALL                             R3 3 -1
       78 RETURN                           R3 -1
       79 GETUPVAL                         R3 1
       80 GETTABLEKS                       R3 R3 K1 ["AssetInfoField"]
       82 GETTABLEKS                       R3 R3 K19 ["AssetId"]
       84 JUMPIFNOTEQ                      R1 R3 ; [+9]
       86 JUMPIFNOTEQKN                    R0 K8 [0] ; [+7]
       88 GETUPVAL                         R3 2
       89 GETTABLEKS                       R3 R3 K9 ["Constants"]
       91 GETTABLEKS                       R3 R3 K10 ["PlaceholderText"]
       93 RETURN                           R3 1
       94 FASTCALL1                        TOSTRING R0 ; [+3]
       95 MOVE                             R4 R0
       96 GETIMPORT                        R3 K21 [tostring]
       98 CALL                             R3 1 1
       99 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 1
        3 GETUPVAL                         R2 1
        4 SETLIST                          R1 R2 1 [1]
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K0 ["sendItemInteractionEvent"]
       10 DUPTABLE                         R1 K4 [{"itemId", "itemType", "interaction"}]
       11 GETUPVAL                         R2 3
       12 SETTABLEKS                       R2 R1 K1 ["itemId"]
       14 GETUPVAL                         R2 4
       15 SETTABLEKS                       R2 R1 K2 ["itemType"]
       17 GETUPVAL                         R2 5
       18 GETTABLEKS                       R2 R2 K5 ["ItemInteraction"]
       20 GETTABLEKS                       R2 R2 K6 ["CopyAssetId"]
       22 SETTABLEKS                       R2 R1 K3 ["interaction"]
       24 GETUPVAL                         R2 6
       25 CALL                             R0 2 0
       26 RETURN                           R0 0

PROTO_2:
        0 NEWTABLE                         R6 0 0
        2 GETUPVAL                         R7 0
        3 GETTABLEKS                       R7 R7 K0 ["use"]
        5 CALL                             R7 0 1
        6 GETUPVAL                         R8 1
        7 CALL                             R8 0 2
        8 GETUPVAL                         R10 2
        9 CALL                             R10 0 1
       10 GETUPVAL                         R11 3
       11 GETTABLEKS                       R11 R11 K1 ["useRef"]
       13 LOADNIL                          R12
       14 CALL                             R11 1 1
       15 GETUPVAL                         R12 4
       16 MOVE                             R13 R11
       17 CALL                             R12 1 1
       18 GETUPVAL                         R13 3
       19 GETTABLEKS                       R13 R13 K1 ["useRef"]
       21 LOADNIL                          R14
       22 CALL                             R13 1 1
       23 GETUPVAL                         R14 4
       24 MOVE                             R15 R13
       25 CALL                             R14 1 1
       26 GETTABLEKS                       R15 R0 K2 ["ParentScope"]
       28 GETTABLEKS                       R15 R15 K3 ["Uid"]
       30 GETTABLEKS                       R16 R0 K4 ["ItemPath"]
       32 GETTABLEKS                       R19 R10 K5 ["ListRowHeight"]
       34 GETUPVAL                         R20 5
       35 GETTABLEKS                       R20 R20 K6 ["ListThumbnailContainerScale"]
       37 MUL                              R18 R19 R20
       38 FASTCALL1                        MATH_FLOOR R18 ; [+2]
       39 GETIMPORT                        R17 K9 [math.floor]
       41 CALL                             R17 1 1
       42 MOVE                             R18 R8
       43 LOADNIL                          R19
       44 LOADNIL                          R20
       45 FORGPREP                         R18
       46 MOVE                             R25 R15
       47 MOVE                             R26 R16
       48 MOVE                             R27 R22
       49 NAMECALL                         R23 R1 K10 ["getItemField"]
       51 CALL                             R23 4 1
       52 JUMPIFNOT                        R23 ; [+5]
       53 GETUPVAL                         R24 6
       54 MOVE                             R25 R23
       55 MOVE                             R26 R22
       56 CALL                             R24 2 1
       57 JUMP                             ; [+5]
       58 GETUPVAL                         R24 7
       59 GETTABLEKS                       R24 R24 K11 ["Constants"]
       61 GETTABLEKS                       R24 R24 K12 ["PlaceholderText"]
       63 GETTABLE                         R25 R9 R21
       64 GETTABLEKS                       R25 R25 K13 ["Offset"]
       66 GETUPVAL                         R27 8
       67 CALL                             R27 0 1
       68 JUMPIFNOT                        R27 ; [+2]
       69 GETUPVAL                         R26 9
       70 JUMP                             ; [+3]
       71 GETUPVAL                         R26 10
       72 GETTABLEKS                       R26 R26 K14 ["Text"]
       74 GETUPVAL                         R28 8
       75 CALL                             R28 0 1
       76 NOT                              R27 R28
       77 JUMPIFNOT                        R27 ; [+16]
       78 GETUPVAL                         R28 11
       79 MOVE                             R29 R24
       80 CALL                             R28 1 1
       81 GETTABLEKS                       R28 R28 K15 ["X"]
       83 GETUPVAL                         R31 12
       84 LOADK                            R33 K17 ["CellContentPadding"]
       85 NAMECALL                         R31 R31 K18 ["GetAttribute"]
       87 CALL                             R31 2 1
       88 MULK                             R30 R31 K16 [2]
       89 SUB                              R29 R25 R30
       90 JUMPIFLT                         R29 R28 ; [+2]
       92 LOADB                            R27 0 +1
       93 LOADB                            R27 1
       94 MOVE                             R30 R15
       95 MOVE                             R31 R16
       96 GETUPVAL                         R32 13
       97 GETTABLEKS                       R32 R32 K19 ["AssetInfoField"]
       99 GETTABLEKS                       R32 R32 K20 ["AssetType"]
      101 NAMECALL                         R28 R1 K10 ["getItemField"]
      103 CALL                             R28 4 1
      104 MOVE                             R31 R15
      105 MOVE                             R32 R16
      106 GETUPVAL                         R33 13
      107 GETTABLEKS                       R33 R33 K19 ["AssetInfoField"]
      109 GETTABLEKS                       R33 R33 K21 ["AssetId"]
      111 NAMECALL                         R29 R1 K10 ["getItemField"]
      113 CALL                             R29 4 1
      114 JUMPIFNOTEQKN                    R21 K22 [1] ; [+256]
      116 MOVE                             R32 R15
      117 MOVE                             R33 R16
      118 GETUPVAL                         R34 13
      119 GETTABLEKS                       R34 R34 K19 ["AssetInfoField"]
      121 GETTABLEKS                       R34 R34 K23 ["IsPackage"]
      123 NAMECALL                         R30 R1 K10 ["getItemField"]
      125 CALL                             R30 4 1
      126 MOVE                             R33 R15
      127 MOVE                             R34 R16
      128 GETUPVAL                         R35 13
      129 GETTABLEKS                       R35 R35 K19 ["AssetInfoField"]
      131 GETTABLEKS                       R35 R35 K24 ["ModerationStatus"]
      133 NAMECALL                         R31 R1 K10 ["getItemField"]
      135 CALL                             R31 4 1
      136 GETUPVAL                         R33 14
      137 CALL                             R33 0 1
      138 JUMPIFNOT                        R33 ; [+11]
      139 MOVE                             R34 R15
      140 MOVE                             R35 R16
      141 GETUPVAL                         R36 13
      142 GETTABLEKS                       R36 R36 K19 ["AssetInfoField"]
      144 GETTABLEKS                       R36 R36 K25 ["DraftStatus"]
      146 NAMECALL                         R32 R1 K10 ["getItemField"]
      148 CALL                             R32 4 1
      149 JUMP                             ; [+1]
      150 LOADNIL                          R32
      151 SUB                              R34 R25 R17
      152 GETUPVAL                         R35 12
      153 LOADK                            R37 K17 ["CellContentPadding"]
      154 NAMECALL                         R35 R35 K18 ["GetAttribute"]
      156 CALL                             R35 2 1
      157 SUB                              R33 R34 R35
      158 GETUPVAL                         R35 13
      159 GETTABLEKS                       R35 R35 K24 ["ModerationStatus"]
      161 GETTABLEKS                       R35 R35 K26 ["Rejected"]
      163 JUMPIFEQ                         R31 R35 ; [+2]
      165 LOADB                            R34 0 +1
      166 LOADB                            R34 1
      167 GETUPVAL                         R36 13
      168 GETTABLEKS                       R36 R36 K25 ["DraftStatus"]
      170 GETTABLEKS                       R36 R36 K27 ["Draft"]
      172 JUMPIFEQ                         R32 R36 ; [+2]
      174 LOADB                            R35 0 +1
      175 LOADB                            R35 1
      176 LOADNIL                          R36
      177 MOVE                             R37 R33
      178 JUMPIF                           R34 ; [+1]
      179 JUMPIFNOT                        R35 ; [+19]
      180 GETUPVAL                         R38 3
      181 GETTABLEKS                       R38 R38 K28 ["createElement"]
      183 GETUPVAL                         R39 15
      184 DUPTABLE                         R40 K33 [{["LayoutOrder"] = 2, ["AssetId"], ["AssetPath"], ["IsModerated"], ["IsDraft"]}]
      185 SETTABLEKS                       R29 R40 K21 ["AssetId"]
      187 SETTABLEKS                       R16 R40 K30 ["AssetPath"]
      189 SETTABLEKS                       R34 R40 K31 ["IsModerated"]
      191 SETTABLEKS                       R35 R40 K32 ["IsDraft"]
      193 CALL                             R38 2 1
      194 MOVE                             R36 R38
      195 GETUPVAL                         R38 5
      196 GETTABLEKS                       R38 R38 K34 ["IconWidth"]
      198 SUB                              R37 R37 R38
      199 GETUPVAL                         R38 3
      200 GETTABLEKS                       R38 R38 K28 ["createElement"]
      202 MOVE                             R39 R26
      203 DUPTABLE                         R40 K39 [{["LayoutOrder"] = 1, ["Text"], ["Size"], ["ref"], ["tag"] = "auto-y padding-x-small text-body-small text-align-x-left text-truncate-end"}]
      204 SETTABLEKS                       R24 R40 K14 ["Text"]
      206 GETIMPORT                        R41 K42 [UDim2.fromOffset]
      208 MOVE                             R42 R37
      209 LOADN                            R43 0
      210 CALL                             R41 2 1
      211 SETTABLEKS                       R41 R40 K35 ["Size"]
      213 SETTABLEKS                       R4 R40 K36 ["ref"]
      215 CALL                             R38 2 1
      216 GETUPVAL                         R39 3
      217 GETTABLEKS                       R39 R39 K28 ["createElement"]
      219 GETUPVAL                         R40 10
      220 GETTABLEKS                       R40 R40 K43 ["View"]
      222 DUPTABLE                         R41 K45 [{["LayoutOrder"], ["Size"], ["tag"] = "row align-x-left align-y-center padding-left-small"}]
      223 SETTABLEKS                       R21 R41 K29 ["LayoutOrder"]
      225 GETIMPORT                        R42 K47 [UDim2.new]
      227 LOADN                            R43 0
      228 MOVE                             R44 R25
      229 LOADN                            R45 1
      230 LOADN                            R46 0
      231 CALL                             R42 4 1
      232 SETTABLEKS                       R42 R41 K35 ["Size"]
      234 DUPTABLE                         R42 K50 [{"ThumbnailContainer", "AssetName"}]
      235 GETUPVAL                         R43 3
      236 GETTABLEKS                       R43 R43 K28 ["createElement"]
      238 GETUPVAL                         R44 10
      239 GETTABLEKS                       R44 R44 K43 ["View"]
      241 DUPTABLE                         R45 K52 [{["LayoutOrder"] = 1, ["Size"], ["ref"], ["tag"] = "bg-foreground-contrast radius-small"}]
      242 GETIMPORT                        R46 K42 [UDim2.fromOffset]
      244 MOVE                             R47 R17
      245 MOVE                             R48 R17
      246 CALL                             R46 2 1
      247 SETTABLEKS                       R46 R45 K35 ["Size"]
      249 SETTABLEKS                       R11 R45 K36 ["ref"]
      251 DUPTABLE                         R46 K56 [{"Thumbnail", "AudioOverlay", "PackageLinkIcon"}]
      252 GETUPVAL                         R47 3
      253 GETTABLEKS                       R47 R47 K28 ["createElement"]
      255 GETUPVAL                         R48 16
      256 DUPTABLE                         R49 K57 [{"AssetId", "AssetType"}]
      257 SETTABLEKS                       R29 R49 K21 ["AssetId"]
      259 SETTABLEKS                       R28 R49 K20 ["AssetType"]
      261 CALL                             R47 2 1
      262 SETTABLEKS                       R47 R46 K53 ["Thumbnail"]
      264 GETUPVAL                         R48 17
      265 MOVE                             R49 R28
      266 MOVE                             R50 R31
      267 CALL                             R48 2 1
      268 JUMPIFNOT                        R48 ; [+13]
      269 GETUPVAL                         R47 3
      270 GETTABLEKS                       R47 R47 K28 ["createElement"]
      272 GETUPVAL                         R48 18
      273 DUPTABLE                         R49 K60 [{"AssetId", "IsHovered", "OnRightClick"}]
      274 SETTABLEKS                       R29 R49 K21 ["AssetId"]
      276 SETTABLEKS                       R12 R49 K58 ["IsHovered"]
      278 SETTABLEKS                       R3 R49 K59 ["OnRightClick"]
      280 CALL                             R47 2 1
      281 JUMP                             ; [+1]
      282 LOADNIL                          R47
      283 SETTABLEKS                       R47 R46 K54 ["AudioOverlay"]
      285 JUMPIFNOT                        R30 ; [+6]
      286 GETUPVAL                         R47 3
      287 GETTABLEKS                       R47 R47 K28 ["createElement"]
      289 GETUPVAL                         R48 19
      290 CALL                             R47 1 1
      291 JUMP                             ; [+1]
      292 LOADNIL                          R47
      293 SETTABLEKS                       R47 R46 K55 ["PackageLinkIcon"]
      295 CALL                             R43 3 1
      296 SETTABLEKS                       R43 R42 K48 ["ThumbnailContainer"]
      298 GETUPVAL                         R43 3
      299 GETTABLEKS                       R43 R43 K28 ["createElement"]
      301 GETUPVAL                         R44 10
      302 GETTABLEKS                       R44 R44 K43 ["View"]
      304 DUPTABLE                         R45 K62 [{["LayoutOrder"] = 2, ["tag"] = "row align-x-left align-y-center", ["Size"]}]
      305 GETIMPORT                        R46 K47 [UDim2.new]
      307 LOADN                            R47 0
      308 MOVE                             R48 R33
      309 LOADN                            R49 1
      310 LOADN                            R50 0
      311 CALL                             R46 4 1
      312 SETTABLEKS                       R46 R45 K35 ["Size"]
      314 DUPTABLE                         R46 K65 [{"Name", "State"}]
      315 JUMPIFNOT                        R2 ; [+22]
      316 GETUPVAL                         R47 3
      317 GETTABLEKS                       R47 R47 K28 ["createElement"]
      319 GETUPVAL                         R48 20
      320 DUPTABLE                         R49 K68 [{["LayoutOrder"] = 1, ["InitialText"], ["ItemType"], ["ItemPath"], ["Size"]}]
      321 SETTABLEKS                       R24 R49 K66 ["InitialText"]
      323 SETTABLEKS                       R28 R49 K67 ["ItemType"]
      325 SETTABLEKS                       R16 R49 K4 ["ItemPath"]
      327 GETIMPORT                        R50 K47 [UDim2.new]
      329 LOADN                            R51 0
      330 MOVE                             R52 R37
      331 LOADN                            R53 1
      332 LOADN                            R54 0
      333 CALL                             R50 4 1
      334 SETTABLEKS                       R50 R49 K35 ["Size"]
      336 CALL                             R47 2 1
      337 JUMP                             ; [+23]
      338 JUMPIFNOT                        R27 ; [+21]
      339 GETUPVAL                         R47 3
      340 GETTABLEKS                       R47 R47 K28 ["createElement"]
      342 GETUPVAL                         R48 10
      343 GETTABLEKS                       R48 R48 K69 ["Tooltip"]
      345 DUPTABLE                         R49 K72 [{["LayoutOrder"] = 1, ["title"], ["side"]}]
      346 SETTABLEKS                       R24 R49 K70 ["title"]
      348 GETUPVAL                         R50 10
      349 GETTABLEKS                       R50 R50 K73 ["Enums"]
      351 GETTABLEKS                       R50 R50 K74 ["PopoverSide"]
      353 GETTABLEKS                       R50 R50 K75 ["Bottom"]
      355 SETTABLEKS                       R50 R49 K71 ["side"]
      357 MOVE                             R50 R38
      358 CALL                             R47 3 1
      359 JUMP                             ; [+1]
      360 MOVE                             R47 R38
      361 SETTABLEKS                       R47 R46 K63 ["Name"]
      363 SETTABLEKS                       R36 R46 K64 ["State"]
      365 CALL                             R43 3 1
      366 SETTABLEKS                       R43 R42 K49 ["AssetName"]
      368 CALL                             R39 3 1
      369 SETTABLE                         R39 R6 R21
      370 JUMP                             ; [+190]
      371 GETUPVAL                         R30 13
      372 GETTABLEKS                       R30 R30 K19 ["AssetInfoField"]
      374 GETTABLEKS                       R30 R30 K21 ["AssetId"]
      376 JUMPIFNOTEQ                      R22 R30 ; [+120]
      378 MOVE                             R30 R14
      379 JUMPIFNOT                        R30 ; [+7]
      380 LOADB                            R30 0
      381 JUMPIFEQKNIL                     R23 ; [+5]
      383 JUMPIFNOTEQKN                    R23 K76 [0] ; [+2]
      385 LOADB                            R30 0 +1
      386 LOADB                            R30 1
      387 GETUPVAL                         R31 3
      388 GETTABLEKS                       R31 R31 K28 ["createElement"]
      390 GETUPVAL                         R32 10
      391 GETTABLEKS                       R32 R32 K43 ["View"]
      393 DUPTABLE                         R33 K78 [{["LayoutOrder"], ["Size"], ["ref"], ["tag"] = "row align-x-left align-y-center gap-xsmall"}]
      394 SETTABLEKS                       R21 R33 K29 ["LayoutOrder"]
      396 GETIMPORT                        R34 K47 [UDim2.new]
      398 LOADN                            R35 0
      399 MOVE                             R36 R25
      400 LOADN                            R37 1
      401 LOADN                            R38 0
      402 CALL                             R34 4 1
      403 SETTABLEKS                       R34 R33 K35 ["Size"]
      405 SETTABLEKS                       R13 R33 K36 ["ref"]
      407 DUPTABLE                         R34 K80 [{"Text", "CopyIdButton"}]
      408 GETUPVAL                         R35 3
      409 GETTABLEKS                       R35 R35 K28 ["createElement"]
      411 GETUPVAL                         R36 10
      412 GETTABLEKS                       R36 R36 K14 ["Text"]
      414 DUPTABLE                         R37 K82 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "auto-x size-0-full shrink padding-left-small text-body-small text-align-x-left text-truncate-end"}]
      415 SETTABLEKS                       R24 R37 K14 ["Text"]
      417 CALL                             R35 2 1
      418 SETTABLEKS                       R35 R34 K14 ["Text"]
      420 JUMPIFNOT                        R30 ; [+70]
      421 GETUPVAL                         R35 3
      422 GETTABLEKS                       R35 R35 K28 ["createElement"]
      424 GETUPVAL                         R36 10
      425 GETTABLEKS                       R36 R36 K69 ["Tooltip"]
      427 DUPTABLE                         R37 K83 [{["LayoutOrder"] = 2, ["title"], ["side"]}]
      428 LOADK                            R40 K84 ["ContextMenu"]
      429 LOADK                            R41 K85 ["CopyIdToClipboard"]
      430 NAMECALL                         R38 R7 K86 ["getText"]
      432 CALL                             R38 3 1
      433 SETTABLEKS                       R38 R37 K70 ["title"]
      435 GETUPVAL                         R38 10
      436 GETTABLEKS                       R38 R38 K73 ["Enums"]
      438 GETTABLEKS                       R38 R38 K74 ["PopoverSide"]
      440 GETTABLEKS                       R38 R38 K75 ["Bottom"]
      442 SETTABLEKS                       R38 R37 K71 ["side"]
      444 GETUPVAL                         R38 3
      445 GETTABLEKS                       R38 R38 K28 ["createElement"]
      447 GETUPVAL                         R39 10
      448 GETTABLEKS                       R39 R39 K87 ["IconButton"]
      450 DUPTABLE                         R40 K94 [{["icon"], ["size"], ["variant"], ["onActivated"], ["testId"] = "copy-asset-id-button"}]
      451 GETUPVAL                         R41 10
      452 GETTABLEKS                       R41 R41 K73 ["Enums"]
      454 GETTABLEKS                       R41 R41 K95 ["IconName"]
      456 GETTABLEKS                       R41 R41 K96 ["TwoStackedSquares"]
      458 SETTABLEKS                       R41 R40 K88 ["icon"]
      460 GETUPVAL                         R41 10
      461 GETTABLEKS                       R41 R41 K73 ["Enums"]
      463 GETTABLEKS                       R41 R41 K97 ["InputSize"]
      465 GETTABLEKS                       R41 R41 K98 ["XSmall"]
      467 SETTABLEKS                       R41 R40 K89 ["size"]
      469 GETUPVAL                         R41 10
      470 GETTABLEKS                       R41 R41 K73 ["Enums"]
      472 GETTABLEKS                       R41 R41 K99 ["ButtonVariant"]
      474 GETTABLEKS                       R41 R41 K100 ["Utility"]
      476 SETTABLEKS                       R41 R40 K90 ["variant"]
      478 NEWCLOSURE                       R41 P0
      479 CAPTURE                          UPVAL U21
      480 CAPTURE                          VAL R23
      481 CAPTURE                          UPVAL U22
      482 CAPTURE                          VAL R29
      483 CAPTURE                          VAL R28
      484 CAPTURE                          UPVAL U23
      485 CAPTURE                          VAL R5
      486 SETTABLEKS                       R41 R40 K91 ["onActivated"]
      488 CALL                             R38 2 -1
      489 CALL                             R35 -1 1
      490 JUMP                             ; [+1]
      491 LOADNIL                          R35
      492 SETTABLEKS                       R35 R34 K79 ["CopyIdButton"]
      494 CALL                             R31 3 1
      495 SETTABLE                         R31 R6 R21
      496 JUMP                             ; [+64]
      497 JUMPIFNOT                        R27 ; [+43]
      498 GETUPVAL                         R30 3
      499 GETTABLEKS                       R30 R30 K28 ["createElement"]
      501 GETUPVAL                         R31 10
      502 GETTABLEKS                       R31 R31 K69 ["Tooltip"]
      504 DUPTABLE                         R32 K101 [{"LayoutOrder", "title", "side"}]
      505 SETTABLEKS                       R21 R32 K29 ["LayoutOrder"]
      507 SETTABLEKS                       R24 R32 K70 ["title"]
      509 GETUPVAL                         R33 10
      510 GETTABLEKS                       R33 R33 K73 ["Enums"]
      512 GETTABLEKS                       R33 R33 K74 ["PopoverSide"]
      514 GETTABLEKS                       R33 R33 K75 ["Bottom"]
      516 SETTABLEKS                       R33 R32 K71 ["side"]
      518 GETUPVAL                         R33 3
      519 GETTABLEKS                       R33 R33 K28 ["createElement"]
      521 GETUPVAL                         R34 10
      522 GETTABLEKS                       R34 R34 K14 ["Text"]
      524 DUPTABLE                         R35 K103 [{["LayoutOrder"], ["Text"], ["Size"], ["tag"] = "padding-x-small text-body-small text-align-x-left text-truncate-end"}]
      525 SETTABLEKS                       R21 R35 K29 ["LayoutOrder"]
      527 SETTABLEKS                       R24 R35 K14 ["Text"]
      529 GETIMPORT                        R36 K47 [UDim2.new]
      531 LOADN                            R37 0
      532 MOVE                             R38 R25
      533 LOADN                            R39 1
      534 LOADN                            R40 0
      535 CALL                             R36 4 1
      536 SETTABLEKS                       R36 R35 K35 ["Size"]
      538 CALL                             R33 2 -1
      539 CALL                             R30 -1 1
      540 JUMP                             ; [+19]
      541 GETUPVAL                         R30 3
      542 GETTABLEKS                       R30 R30 K28 ["createElement"]
      544 MOVE                             R31 R26
      545 DUPTABLE                         R32 K103 [{["LayoutOrder"], ["Text"], ["Size"], ["tag"] = "padding-x-small text-body-small text-align-x-left text-truncate-end"}]
      546 SETTABLEKS                       R21 R32 K29 ["LayoutOrder"]
      548 SETTABLEKS                       R24 R32 K14 ["Text"]
      550 GETIMPORT                        R33 K47 [UDim2.new]
      552 LOADN                            R34 0
      553 MOVE                             R35 R25
      554 LOADN                            R36 1
      555 LOADN                            R37 0
      556 CALL                             R33 4 1
      557 SETTABLEKS                       R33 R32 K35 ["Size"]
      559 CALL                             R30 2 1
      560 SETTABLE                         R30 R6 R21
      561 FORGLOOP                         R18 2 ; [-516]
      563 RETURN                           R6 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ItemPath"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["UiZone"]
        7 GETTABLEKS                       R3 R3 K2 ["Browser"]
        9 MOVE                             R4 R0
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K3 ["Key"]
       13 GETUPVAL                         R6 3
       14 NAMECALL                         R1 R1 K4 ["handleMouse2Click"]
       16 CALL                             R1 5 0
       17 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R5 1
        2 GETTABLEKS                       R5 R5 K0 ["UiZone"]
        4 GETTABLEKS                       R5 R5 K1 ["Browser"]
        6 GETUPVAL                         R6 2
        7 GETTABLEKS                       R6 R6 K2 ["Key"]
        9 NAMECALL                         R3 R3 K3 ["handleMouse1Down"]
       11 CALL                             R3 3 0
       12 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R5 1
        2 GETTABLEKS                       R5 R5 K0 ["UiZone"]
        4 GETTABLEKS                       R5 R5 K1 ["Browser"]
        6 GETUPVAL                         R6 2
        7 GETTABLEKS                       R6 R6 K2 ["Key"]
        9 NAMECALL                         R3 R3 K3 ["handleMouse1Up"]
       11 CALL                             R3 3 0
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["use"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K0 ["use"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K0 ["use"]
       15 CALL                             R4 0 1
       16 GETUPVAL                         R5 4
       17 GETTABLEKS                       R5 R5 K0 ["use"]
       19 CALL                             R5 0 1
       20 GETUPVAL                         R6 5
       21 CALL                             R6 0 1
       22 GETUPVAL                         R7 6
       23 GETTABLEKS                       R8 R0 K1 ["ItemPath"]
       25 CALL                             R7 1 1
       26 GETUPVAL                         R8 7
       27 CALL                             R8 0 1
       28 GETUPVAL                         R9 8
       29 GETTABLEKS                       R9 R9 K2 ["useRef"]
       31 LOADNIL                          R10
       32 CALL                             R9 1 1
       33 GETUPVAL                         R10 8
       34 GETTABLEKS                       R10 R10 K3 ["useState"]
       36 LOADNIL                          R11
       37 CALL                             R10 1 2
       38 GETUPVAL                         R12 9
       39 MOVE                             R13 R9
       40 CALL                             R12 1 1
       41 GETUPVAL                         R13 10
       42 MOVE                             R14 R12
       43 GETTABLEKS                       R15 R0 K1 ["ItemPath"]
       45 CALL                             R13 2 1
       46 GETUPVAL                         R14 11
       47 LOADK                            R15 K4 ["gui-object-defaults row align-x-left align-y-center"]
       48 CALL                             R14 1 1
       49 GETUPVAL                         R15 12
       50 GETUPVAL                         R16 13
       51 GETTABLEKS                       R16 R16 K5 ["MenuContext"]
       53 GETTABLEKS                       R16 R16 K6 ["Asset"]
       55 DUPTABLE                         R17 K9 [{"Path", "Index"}]
       56 GETTABLEKS                       R18 R0 K1 ["ItemPath"]
       58 SETTABLEKS                       R18 R17 K7 ["Path"]
       60 GETTABLEKS                       R18 R0 K10 ["Key"]
       62 SETTABLEKS                       R18 R17 K8 ["Index"]
       64 CALL                             R15 2 1
       65 NEWCLOSURE                       R16 P0
       66 CAPTURE                          VAL R0
       67 CAPTURE                          VAL R1
       68 CAPTURE                          UPVAL U13
       69 CAPTURE                          VAL R15
       70 GETUPVAL                         R18 14
       71 CALL                             R18 0 1
       72 JUMPIFNOT                        R18 ; [+4]
       73 GETTABLEKS                       R18 R0 K10 ["Key"]
       75 JUMPIFNOTEQKN                    R18 K11 [1] ; [+3]
       77 MOVE                             R17 R11
       78 JUMP                             ; [+1]
       79 LOADNIL                          R17
       80 GETUPVAL                         R18 15
       81 MOVE                             R19 R0
       82 NAMECALL                         R20 R2 K12 ["getItemsCache"]
       84 CALL                             R20 1 1
       85 MOVE                             R21 R7
       86 MOVE                             R22 R16
       87 MOVE                             R23 R17
       88 DUPTABLE                         R24 K17 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
       89 SETTABLEKS                       R3 R24 K13 ["ExplorerController"]
       91 SETTABLEKS                       R4 R24 K14 ["LayoutController"]
       93 SETTABLEKS                       R2 R24 K15 ["ItemsController"]
       95 SETTABLEKS                       R5 R24 K16 ["SearchController"]
       97 CALL                             R18 6 1
       98 GETTABLEKS                       R20 R0 K1 ["ItemPath"]
      100 GETTABLE                         R19 R6 R20
      101 GETUPVAL                         R20 8
      102 GETTABLEKS                       R20 R20 K18 ["createElement"]
      104 GETUPVAL                         R21 16
      105 GETTABLEKS                       R21 R21 K19 ["View"]
      107 DUPTABLE                         R22 K25 [{"LayoutOrder", "Position", "Size", "ref", "tag"}]
      108 GETTABLEKS                       R23 R0 K10 ["Key"]
      110 SETTABLEKS                       R23 R22 K20 ["LayoutOrder"]
      112 GETTABLEKS                       R23 R0 K21 ["Position"]
      114 SETTABLEKS                       R23 R22 K21 ["Position"]
      116 GETIMPORT                        R23 K28 [UDim2.new]
      118 LOADN                            R24 1
      119 LOADN                            R25 0
      120 LOADN                            R26 0
      121 GETTABLEKS                       R27 R8 K29 ["ListRowHeight"]
      123 CALL                             R23 4 1
      124 SETTABLEKS                       R23 R22 K22 ["Size"]
      126 SETTABLEKS                       R9 R22 K23 ["ref"]
      128 NEWTABLE                         R23 8 0
      130 LOADB                            R24 1
      131 SETTABLEKS                       R24 R23 K30 ["auto-x"]
      133 SETTABLEKS                       R19 R23 K31 ["bg-action-soft-emphasis"]
      135 NOT                              R25 R19
      136 AND                              R24 R25 R12
      137 SETTABLEKS                       R24 R23 K32 ["bg-shift-200"]
      139 NOT                              R24 R13
      140 SETTABLEKS                       R24 R23 K33 ["stroke-thin stroke-default"]
      142 SETTABLEKS                       R13 R23 K34 ["stroke-standard stroke-position-inner stroke-system-emphasis"]
      144 SETTABLEKS                       R23 R22 K24 ["tag"]
      146 DUPTABLE                         R23 K37 [{"InputHandler", "InsertOrImportTutorialTooltip"}]
      147 GETUPVAL                         R24 8
      148 GETTABLEKS                       R24 R24 K18 ["createElement"]
      150 LOADK                            R25 K38 ["ImageButton"]
      151 NEWTABLE                         R26 8 0
      153 GETUPVAL                         R27 8
      154 GETTABLEKS                       R27 R27 K39 ["Event"]
      156 GETTABLEKS                       R27 R27 K40 ["MouseButton2Click"]
      158 SETTABLE                         R16 R26 R27
      159 GETUPVAL                         R27 8
      160 GETTABLEKS                       R27 R27 K39 ["Event"]
      162 GETTABLEKS                       R27 R27 K41 ["MouseButton1Down"]
      164 NEWCLOSURE                       R28 P1
      165 CAPTURE                          VAL R1
      166 CAPTURE                          UPVAL U13
      167 CAPTURE                          VAL R0
      168 SETTABLE                         R28 R26 R27
      169 GETUPVAL                         R27 8
      170 GETTABLEKS                       R27 R27 K39 ["Event"]
      172 GETTABLEKS                       R27 R27 K42 ["MouseButton1Up"]
      174 NEWCLOSURE                       R28 P2
      175 CAPTURE                          VAL R1
      176 CAPTURE                          UPVAL U13
      177 CAPTURE                          VAL R0
      178 SETTABLE                         R28 R26 R27
      179 GETIMPORT                        R27 K28 [UDim2.new]
      181 LOADN                            R28 1
      182 LOADN                            R29 0
      183 LOADN                            R30 0
      184 GETTABLEKS                       R31 R8 K29 ["ListRowHeight"]
      186 CALL                             R27 4 1
      187 SETTABLEKS                       R27 R26 K22 ["Size"]
      189 GETUPVAL                         R27 8
      190 GETTABLEKS                       R27 R27 K43 ["Tag"]
      192 SETTABLE                         R14 R26 R27
      193 MOVE                             R27 R18
      194 CALL                             R24 3 1
      195 SETTABLEKS                       R24 R23 K35 ["InputHandler"]
      197 GETTABLEKS                       R25 R0 K10 ["Key"]
      199 JUMPIFNOTEQKN                    R25 K11 [1] ; [+42]
      201 GETUPVAL                         R24 8
      202 GETTABLEKS                       R24 R24 K18 ["createElement"]
      204 GETUPVAL                         R25 17
      205 DUPTABLE                         R26 K49 [{"tutorialId", "stepId", "anchorInstance", "side", "align"}]
      206 GETUPVAL                         R27 13
      207 GETTABLEKS                       R27 R27 K50 ["TutorialId"]
      209 GETTABLEKS                       R27 R27 K51 ["Intro"]
      211 SETTABLEKS                       R27 R26 K44 ["tutorialId"]
      213 GETUPVAL                         R27 13
      214 GETTABLEKS                       R27 R27 K52 ["TutorialStepId"]
      216 GETTABLEKS                       R27 R27 K53 ["InsertOrImport"]
      218 SETTABLEKS                       R27 R26 K45 ["stepId"]
      220 SETTABLEKS                       R10 R26 K46 ["anchorInstance"]
      222 GETUPVAL                         R27 16
      223 GETTABLEKS                       R27 R27 K54 ["Enums"]
      225 GETTABLEKS                       R27 R27 K55 ["PopoverSide"]
      227 GETTABLEKS                       R27 R27 K56 ["Bottom"]
      229 SETTABLEKS                       R27 R26 K47 ["side"]
      231 GETUPVAL                         R27 16
      232 GETTABLEKS                       R27 R27 K54 ["Enums"]
      234 GETTABLEKS                       R27 R27 K57 ["PopoverAlign"]
      236 GETTABLEKS                       R27 R27 K58 ["Center"]
      238 SETTABLEKS                       R27 R26 K48 ["align"]
      240 CALL                             R24 2 1
      241 JUMP                             ; [+1]
      242 LOADNIL                          R24
      243 SETTABLEKS                       R24 R23 K36 ["InsertOrImportTutorialTooltip"]
      245 CALL                             R20 3 -1
      246 RETURN                           R20 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["ContextServices"]
       30 GETTABLEKS                       R5 R4 K11 ["Localization"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K12 ["Src"]
       36 GETTABLEKS                       R7 R7 K13 ["Components"]
       38 GETTABLEKS                       R7 R7 K14 ["Shared"]
       40 GETTABLEKS                       R7 R7 K15 ["AudioPreviewOverlay"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K5 [require]
       45 GETTABLEKS                       R8 R0 K12 ["Src"]
       47 GETTABLEKS                       R8 R8 K13 ["Components"]
       49 GETTABLEKS                       R8 R8 K14 ["Shared"]
       51 GETTABLEKS                       R8 R8 K16 ["EditNameInput"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K12 ["Src"]
       58 GETTABLEKS                       R9 R9 K13 ["Components"]
       60 GETTABLEKS                       R9 R9 K14 ["Shared"]
       62 GETTABLEKS                       R9 R9 K17 ["ItemThumbnail"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETTABLEKS                       R10 R0 K12 ["Src"]
       69 GETTABLEKS                       R10 R10 K13 ["Components"]
       71 GETTABLEKS                       R10 R10 K14 ["Shared"]
       73 GETTABLEKS                       R10 R10 K18 ["PackageLinkIcon"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K12 ["Src"]
       80 GETTABLEKS                       R11 R11 K13 ["Components"]
       82 GETTABLEKS                       R11 R11 K14 ["Shared"]
       84 GETTABLEKS                       R11 R11 K19 ["AssetStatus"]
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
      131 GETTABLEKS                       R16 R16 K22 ["Controllers"]
      133 GETTABLEKS                       R16 R16 K25 ["ExplorerController"]
      135 CALL                             R15 1 1
      136 GETIMPORT                        R16 K5 [require]
      138 GETTABLEKS                       R17 R0 K12 ["Src"]
      140 GETTABLEKS                       R17 R17 K22 ["Controllers"]
      142 GETTABLEKS                       R17 R17 K26 ["LayoutController"]
      144 CALL                             R16 1 1
      145 GETIMPORT                        R17 K5 [require]
      147 GETTABLEKS                       R18 R0 K12 ["Src"]
      149 GETTABLEKS                       R18 R18 K22 ["Controllers"]
      151 GETTABLEKS                       R18 R18 K27 ["SearchController"]
      153 CALL                             R17 1 1
      154 GETTABLEKS                       R18 R2 K28 ["Hooks"]
      156 GETTABLEKS                       R18 R18 K29 ["useStyleTags"]
      158 GETIMPORT                        R19 K5 [require]
      160 GETTABLEKS                       R20 R0 K12 ["Src"]
      162 GETTABLEKS                       R20 R20 K28 ["Hooks"]
      164 GETTABLEKS                       R20 R20 K30 ["useColumns"]
      166 CALL                             R19 1 1
      167 GETIMPORT                        R20 K5 [require]
      169 GETTABLEKS                       R21 R0 K12 ["Src"]
      171 GETTABLEKS                       R21 R21 K28 ["Hooks"]
      173 GETTABLEKS                       R21 R21 K31 ["useContextMenu"]
      175 CALL                             R20 1 1
      176 GETIMPORT                        R21 K5 [require]
      178 GETTABLEKS                       R22 R0 K12 ["Src"]
      180 GETTABLEKS                       R22 R22 K28 ["Hooks"]
      182 GETTABLEKS                       R22 R22 K32 ["useIsEditItem"]
      184 CALL                             R21 1 1
      185 GETIMPORT                        R22 K5 [require]
      187 GETTABLEKS                       R23 R0 K12 ["Src"]
      189 GETTABLEKS                       R23 R23 K28 ["Hooks"]
      191 GETTABLEKS                       R23 R23 K33 ["useItemHovered"]
      193 CALL                             R22 1 1
      194 GETIMPORT                        R23 K5 [require]
      196 GETTABLEKS                       R24 R0 K12 ["Src"]
      198 GETTABLEKS                       R24 R24 K28 ["Hooks"]
      200 GETTABLEKS                       R24 R24 K34 ["useItemDragHovered"]
      202 CALL                             R23 1 1
      203 GETIMPORT                        R24 K5 [require]
      205 GETTABLEKS                       R25 R0 K12 ["Src"]
      207 GETTABLEKS                       R25 R25 K28 ["Hooks"]
      209 GETTABLEKS                       R25 R25 K35 ["useItemSelection"]
      211 CALL                             R24 1 1
      212 GETIMPORT                        R25 K5 [require]
      214 GETTABLEKS                       R26 R0 K12 ["Src"]
      216 GETTABLEKS                       R26 R26 K28 ["Hooks"]
      218 GETTABLEKS                       R26 R26 K36 ["useLayoutInfo"]
      220 CALL                             R25 1 1
      221 GETIMPORT                        R26 K5 [require]
      223 GETTABLEKS                       R27 R0 K12 ["Src"]
      225 GETTABLEKS                       R27 R27 K37 ["Util"]
      227 GETTABLEKS                       R27 R27 K38 ["copyAssetId"]
      229 CALL                             R26 1 1
      230 GETIMPORT                        R27 K5 [require]
      232 GETTABLEKS                       R28 R0 K12 ["Src"]
      234 GETTABLEKS                       R28 R28 K37 ["Util"]
      236 GETTABLEKS                       R28 R28 K39 ["isAudioPreviewable"]
      238 CALL                             R27 1 1
      239 GETIMPORT                        R28 K5 [require]
      241 GETTABLEKS                       R29 R0 K12 ["Src"]
      243 GETTABLEKS                       R29 R29 K40 ["Types"]
      245 CALL                             R28 1 1
      246 GETIMPORT                        R29 K5 [require]
      248 GETTABLEKS                       R30 R0 K6 ["Packages"]
      250 GETTABLEKS                       R30 R30 K41 ["AssetManagement"]
      252 CALL                             R29 1 1
      253 GETTABLEKS                       R30 R29 K42 ["Utils"]
      255 GETTABLEKS                       R30 R30 K43 ["formatDateTime"]
      257 GETIMPORT                        R31 K5 [require]
      259 GETTABLEKS                       R32 R0 K12 ["Src"]
      261 GETTABLEKS                       R32 R32 K44 ["Analytics"]
      263 CALL                             R31 1 1
      264 GETIMPORT                        R32 K5 [require]
      266 GETTABLEKS                       R33 R0 K12 ["Src"]
      268 GETTABLEKS                       R33 R33 K44 ["Analytics"]
      270 GETTABLEKS                       R33 R33 K40 ["Types"]
      272 CALL                             R32 1 1
      273 GETIMPORT                        R33 K5 [require]
      275 GETTABLEKS                       R34 R0 K12 ["Src"]
      277 GETTABLEKS                       R34 R34 K45 ["Resources"]
      279 GETTABLEKS                       R34 R34 K46 ["StyleConstants"]
      281 CALL                             R33 1 1
      282 GETTABLEKS                       R34 R3 K37 ["Util"]
      284 GETTABLEKS                       R34 R34 K47 ["GetTextSize"]
      286 GETIMPORT                        R35 K5 [require]
      288 GETTABLEKS                       R36 R0 K12 ["Src"]
      290 GETTABLEKS                       R36 R36 K45 ["Resources"]
      292 GETTABLEKS                       R36 R36 K48 ["PluginStyles"]
      294 CALL                             R35 1 1
      295 GETIMPORT                        R36 K5 [require]
      297 GETTABLEKS                       R37 R0 K12 ["Src"]
      299 GETTABLEKS                       R37 R37 K49 ["Flags"]
      301 GETTABLEKS                       R37 R37 K50 ["getFFlagAmrAvoidCommitStateUpdates"]
      303 CALL                             R36 1 1
      304 GETIMPORT                        R37 K5 [require]
      306 GETTABLEKS                       R38 R0 K12 ["Src"]
      308 GETTABLEKS                       R38 R38 K49 ["Flags"]
      310 GETTABLEKS                       R38 R38 K51 ["getFFlagAmrEnableDraftStatus"]
      312 CALL                             R37 1 1
      313 GETIMPORT                        R38 K5 [require]
      315 GETTABLEKS                       R39 R0 K12 ["Src"]
      317 GETTABLEKS                       R39 R39 K49 ["Flags"]
      319 GETTABLEKS                       R39 R39 K52 ["getFFlagAmrTextFitsTruncationTooltips"]
      321 CALL                             R38 1 1
      322 DUPCLOSURE                       R39 K53 [PROTO_0]
      323 CAPTURE                          VAL R5
      324 CAPTURE                          VAL R28
      325 CAPTURE                          VAL R29
      326 CAPTURE                          VAL R30
      327 DUPCLOSURE                       R40 K54 [PROTO_2]
      328 CAPTURE                          VAL R5
      329 CAPTURE                          VAL R19
      330 CAPTURE                          VAL R25
      331 CAPTURE                          VAL R1
      332 CAPTURE                          VAL R22
      333 CAPTURE                          VAL R33
      334 CAPTURE                          VAL R39
      335 CAPTURE                          VAL R29
      336 CAPTURE                          VAL R38
      337 CAPTURE                          VAL R11
      338 CAPTURE                          VAL R2
      339 CAPTURE                          VAL R34
      340 CAPTURE                          VAL R35
      341 CAPTURE                          VAL R28
      342 CAPTURE                          VAL R37
      343 CAPTURE                          VAL R10
      344 CAPTURE                          VAL R8
      345 CAPTURE                          VAL R27
      346 CAPTURE                          VAL R6
      347 CAPTURE                          VAL R9
      348 CAPTURE                          VAL R7
      349 CAPTURE                          VAL R26
      350 CAPTURE                          VAL R31
      351 CAPTURE                          VAL R32
      352 DUPCLOSURE                       R41 K55 [PROTO_6]
      353 CAPTURE                          VAL R13
      354 CAPTURE                          VAL R14
      355 CAPTURE                          VAL R15
      356 CAPTURE                          VAL R16
      357 CAPTURE                          VAL R17
      358 CAPTURE                          VAL R24
      359 CAPTURE                          VAL R21
      360 CAPTURE                          VAL R25
      361 CAPTURE                          VAL R1
      362 CAPTURE                          VAL R22
      363 CAPTURE                          VAL R23
      364 CAPTURE                          VAL R18
      365 CAPTURE                          VAL R20
      366 CAPTURE                          VAL R28
      367 CAPTURE                          VAL R36
      368 CAPTURE                          VAL R40
      369 CAPTURE                          VAL R2
      370 CAPTURE                          VAL R12
      371 RETURN                           R41 1
