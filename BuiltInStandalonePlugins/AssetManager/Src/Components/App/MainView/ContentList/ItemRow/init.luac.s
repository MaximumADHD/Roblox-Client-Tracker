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
        1 GETTABLEKS                       R0 R0 K0 ["ItemsController"]
        3 GETUPVAL                         R2 1
        4 NAMECALL                         R0 R0 K1 ["togglePlaceExpansion"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_2:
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

PROTO_3:
        0 NEWTABLE                         R6 0 0
        2 GETUPVAL                         R7 0
        3 GETTABLEKS                       R7 R7 K0 ["use"]
        5 CALL                             R7 0 1
        6 GETUPVAL                         R8 1
        7 CALL                             R8 0 2
        8 GETUPVAL                         R10 2
        9 CALL                             R10 0 1
       10 GETUPVAL                         R11 3
       11 GETTABLEKS                       R11 R11 K1 ["Hooks"]
       13 GETTABLEKS                       R11 R11 K2 ["useTokens"]
       15 CALL                             R11 0 1
       16 GETTABLEKS                       R12 R11 K3 ["Size"]
       18 GETTABLEKS                       R12 R12 K4 ["Size_600"]
       20 GETUPVAL                         R13 4
       21 GETTABLEKS                       R13 R13 K5 ["useRef"]
       23 LOADNIL                          R14
       24 CALL                             R13 1 1
       25 GETUPVAL                         R14 5
       26 MOVE                             R15 R13
       27 CALL                             R14 1 1
       28 GETUPVAL                         R15 4
       29 GETTABLEKS                       R15 R15 K5 ["useRef"]
       31 LOADNIL                          R16
       32 CALL                             R15 1 1
       33 GETUPVAL                         R16 5
       34 MOVE                             R17 R15
       35 CALL                             R16 1 1
       36 GETTABLEKS                       R17 R0 K6 ["ParentScope"]
       38 GETTABLEKS                       R17 R17 K7 ["Uid"]
       40 GETTABLEKS                       R18 R0 K8 ["ItemPath"]
       42 GETTABLEKS                       R21 R10 K9 ["ListRowHeight"]
       44 GETUPVAL                         R22 6
       45 GETTABLEKS                       R22 R22 K10 ["ListThumbnailContainerScale"]
       47 MUL                              R20 R21 R22
       48 FASTCALL1                        MATH_FLOOR R20 ; [+2]
       49 GETIMPORT                        R19 K13 [math.floor]
       51 CALL                             R19 1 1
       52 MOVE                             R20 R8
       53 LOADNIL                          R21
       54 LOADNIL                          R22
       55 FORGPREP                         R20
       56 MOVE                             R27 R17
       57 MOVE                             R28 R18
       58 MOVE                             R29 R24
       59 NAMECALL                         R25 R1 K14 ["getItemField"]
       61 CALL                             R25 4 1
       62 JUMPIFNOT                        R25 ; [+5]
       63 GETUPVAL                         R26 7
       64 MOVE                             R27 R25
       65 MOVE                             R28 R24
       66 CALL                             R26 2 1
       67 JUMP                             ; [+5]
       68 GETUPVAL                         R26 8
       69 GETTABLEKS                       R26 R26 K15 ["Constants"]
       71 GETTABLEKS                       R26 R26 K16 ["PlaceholderText"]
       73 GETTABLE                         R27 R9 R23
       74 GETTABLEKS                       R27 R27 K17 ["Offset"]
       76 GETUPVAL                         R29 9
       77 CALL                             R29 0 1
       78 JUMPIFNOT                        R29 ; [+2]
       79 GETUPVAL                         R28 10
       80 JUMP                             ; [+3]
       81 GETUPVAL                         R28 3
       82 GETTABLEKS                       R28 R28 K18 ["Text"]
       84 GETUPVAL                         R30 9
       85 CALL                             R30 0 1
       86 NOT                              R29 R30
       87 JUMPIFNOT                        R29 ; [+16]
       88 GETUPVAL                         R30 11
       89 MOVE                             R31 R26
       90 CALL                             R30 1 1
       91 GETTABLEKS                       R30 R30 K19 ["X"]
       93 GETUPVAL                         R33 12
       94 LOADK                            R35 K21 ["CellContentPadding"]
       95 NAMECALL                         R33 R33 K22 ["GetAttribute"]
       97 CALL                             R33 2 1
       98 MULK                             R32 R33 K20 [2]
       99 SUB                              R31 R27 R32
      100 JUMPIFLT                         R31 R30 ; [+2]
      102 LOADB                            R29 0 +1
      103 LOADB                            R29 1
      104 MOVE                             R32 R17
      105 MOVE                             R33 R18
      106 GETUPVAL                         R34 13
      107 GETTABLEKS                       R34 R34 K23 ["AssetInfoField"]
      109 GETTABLEKS                       R34 R34 K24 ["AssetType"]
      111 NAMECALL                         R30 R1 K14 ["getItemField"]
      113 CALL                             R30 4 1
      114 MOVE                             R33 R17
      115 MOVE                             R34 R18
      116 GETUPVAL                         R35 13
      117 GETTABLEKS                       R35 R35 K23 ["AssetInfoField"]
      119 GETTABLEKS                       R35 R35 K25 ["AssetId"]
      121 NAMECALL                         R31 R1 K14 ["getItemField"]
      123 CALL                             R31 4 1
      124 JUMPIFNOTEQKN                    R23 K26 [1] ; [+486]
      126 MOVE                             R34 R17
      127 MOVE                             R35 R18
      128 GETUPVAL                         R36 13
      129 GETTABLEKS                       R36 R36 K23 ["AssetInfoField"]
      131 GETTABLEKS                       R36 R36 K27 ["IsPackage"]
      133 NAMECALL                         R32 R1 K14 ["getItemField"]
      135 CALL                             R32 4 1
      136 MOVE                             R35 R17
      137 MOVE                             R36 R18
      138 GETUPVAL                         R37 13
      139 GETTABLEKS                       R37 R37 K23 ["AssetInfoField"]
      141 GETTABLEKS                       R37 R37 K28 ["ModerationStatus"]
      143 NAMECALL                         R33 R1 K14 ["getItemField"]
      145 CALL                             R33 4 1
      146 GETUPVAL                         R35 14
      147 CALL                             R35 0 1
      148 JUMPIFNOT                        R35 ; [+11]
      149 MOVE                             R36 R17
      150 MOVE                             R37 R18
      151 GETUPVAL                         R38 13
      152 GETTABLEKS                       R38 R38 K23 ["AssetInfoField"]
      154 GETTABLEKS                       R38 R38 K29 ["DraftStatus"]
      156 NAMECALL                         R34 R1 K14 ["getItemField"]
      158 CALL                             R34 4 1
      159 JUMP                             ; [+1]
      160 LOADNIL                          R34
      161 GETTABLEKS                       R35 R0 K30 ["PlaceTreeInfo"]
      163 JUMPIFEQKNIL                     R35 ; [+6]
      165 GETTABLEKS                       R36 R11 K3 ["Size"]
      167 GETTABLEKS                       R36 R36 K4 ["Size_600"]
      169 JUMP                             ; [+1]
      170 LOADN                            R36 0
      171 SUB                              R39 R27 R19
      172 GETUPVAL                         R40 12
      173 LOADK                            R42 K21 ["CellContentPadding"]
      174 NAMECALL                         R40 R40 K22 ["GetAttribute"]
      176 CALL                             R40 2 1
      177 SUB                              R38 R39 R40
      178 SUB                              R37 R38 R36
      179 GETUPVAL                         R39 13
      180 GETTABLEKS                       R39 R39 K28 ["ModerationStatus"]
      182 GETTABLEKS                       R39 R39 K31 ["Rejected"]
      184 JUMPIFEQ                         R33 R39 ; [+2]
      186 LOADB                            R38 0 +1
      187 LOADB                            R38 1
      188 LOADB                            R39 0
      189 GETUPVAL                         R40 13
      190 GETTABLEKS                       R40 R40 K29 ["DraftStatus"]
      192 GETTABLEKS                       R40 R40 K32 ["Draft"]
      194 JUMPIFNOTEQ                      R34 R40 ; [+4]
      196 GETUPVAL                         R40 15
      197 CALL                             R40 0 1
      198 NOT                              R39 R40
      199 LOADNIL                          R40
      200 MOVE                             R41 R37
      201 JUMPIF                           R38 ; [+1]
      202 JUMPIFNOT                        R39 ; [+19]
      203 GETUPVAL                         R42 4
      204 GETTABLEKS                       R42 R42 K33 ["createElement"]
      206 GETUPVAL                         R43 16
      207 DUPTABLE                         R44 K39 [{["LayoutOrder"] = 3, ["AssetId"], ["AssetPath"], ["IsModerated"], ["IsDraft"]}]
      208 SETTABLEKS                       R31 R44 K25 ["AssetId"]
      210 SETTABLEKS                       R18 R44 K36 ["AssetPath"]
      212 SETTABLEKS                       R38 R44 K37 ["IsModerated"]
      214 SETTABLEKS                       R39 R44 K38 ["IsDraft"]
      216 CALL                             R42 2 1
      217 MOVE                             R40 R42
      218 GETUPVAL                         R42 6
      219 GETTABLEKS                       R42 R42 K40 ["IconWidth"]
      221 SUB                              R41 R41 R42
      222 LOADB                            R42 0
      223 JUMPIFEQKNIL                     R35 ; [+12]
      225 GETTABLEKS                       R43 R35 K41 ["kind"]
      227 GETUPVAL                         R44 13
      228 GETTABLEKS                       R44 R44 K42 ["PlaceKind"]
      230 GETTABLEKS                       R44 R44 K43 ["Branch"]
      232 JUMPIFEQ                         R43 R44 ; [+2]
      234 LOADB                            R42 0 +1
      235 LOADB                            R42 1
      236 LOADB                            R43 0
      237 JUMPIFEQKNIL                     R35 ; [+12]
      239 GETTABLEKS                       R44 R35 K41 ["kind"]
      241 GETUPVAL                         R45 13
      242 GETTABLEKS                       R45 R45 K42 ["PlaceKind"]
      244 GETTABLEKS                       R45 R45 K44 ["Source"]
      246 JUMPIFEQ                         R44 R45 ; [+2]
      248 LOADB                            R43 0 +1
      249 LOADB                            R43 1
      250 JUMPIFNOT                        R42 ; [+1]
      251 SUB                              R41 R41 R12
      252 GETUPVAL                         R44 4
      253 GETTABLEKS                       R44 R44 K33 ["createElement"]
      255 MOVE                             R45 R28
      256 DUPTABLE                         R46 K47 [{["LayoutOrder"] = 2, ["Text"], ["Size"], ["ref"], ["tag"]}]
      257 SETTABLEKS                       R26 R46 K18 ["Text"]
      259 GETIMPORT                        R47 K50 [UDim2.fromOffset]
      261 MOVE                             R48 R41
      262 LOADN                            R49 0
      263 CALL                             R47 2 1
      264 SETTABLEKS                       R47 R46 K3 ["Size"]
      266 SETTABLEKS                       R4 R46 K45 ["ref"]
      268 JUMPIFNOT                        R42 ; [+2]
      269 LOADK                            R47 K51 ["auto-y padding-left-xsmall padding-right-small text-body-small text-align-x-left text-truncate-end"]
      270 JUMP                             ; [+1]
      271 LOADK                            R47 K52 ["auto-y padding-x-small text-body-small text-align-x-left text-truncate-end"]
      272 SETTABLEKS                       R47 R46 K46 ["tag"]
      274 CALL                             R44 2 1
      275 DUPTABLE                         R45 K56 [{"BranchIcon", "Name", "State"}]
      276 JUMPIFNOT                        R42 ; [+25]
      277 GETUPVAL                         R46 4
      278 GETTABLEKS                       R46 R46 K33 ["createElement"]
      280 GETUPVAL                         R47 3
      281 GETTABLEKS                       R47 R47 K57 ["View"]
      283 DUPTABLE                         R48 K59 [{["LayoutOrder"] = 1, ["Size"], ["tag"] = "row auto-y align-x-right align-y-center"}]
      284 GETIMPORT                        R49 K50 [UDim2.fromOffset]
      286 MOVE                             R50 R12
      287 LOADN                            R51 0
      288 CALL                             R49 2 1
      289 SETTABLEKS                       R49 R48 K3 ["Size"]
      291 DUPTABLE                         R49 K61 [{"Icon"}]
      292 GETUPVAL                         R50 4
      293 GETTABLEKS                       R50 R50 K33 ["createElement"]
      295 GETUPVAL                         R51 17
      296 DUPTABLE                         R52 K62 [{["LayoutOrder"] = 1}]
      297 CALL                             R50 2 1
      298 SETTABLEKS                       R50 R49 K60 ["Icon"]
      300 CALL                             R46 3 1
      301 JUMP                             ; [+1]
      302 LOADNIL                          R46
      303 SETTABLEKS                       R46 R45 K53 ["BranchIcon"]
      305 JUMPIFNOT                        R2 ; [+22]
      306 GETUPVAL                         R46 4
      307 GETTABLEKS                       R46 R46 K33 ["createElement"]
      309 GETUPVAL                         R47 18
      310 DUPTABLE                         R48 K65 [{["LayoutOrder"] = 2, ["InitialText"], ["ItemType"], ["ItemPath"], ["Size"]}]
      311 SETTABLEKS                       R26 R48 K63 ["InitialText"]
      313 SETTABLEKS                       R30 R48 K64 ["ItemType"]
      315 SETTABLEKS                       R18 R48 K8 ["ItemPath"]
      317 GETIMPORT                        R49 K67 [UDim2.new]
      319 LOADN                            R50 0
      320 MOVE                             R51 R41
      321 LOADN                            R52 1
      322 LOADN                            R53 0
      323 CALL                             R49 4 1
      324 SETTABLEKS                       R49 R48 K3 ["Size"]
      326 CALL                             R46 2 1
      327 JUMP                             ; [+23]
      328 JUMPIFNOT                        R29 ; [+21]
      329 GETUPVAL                         R46 4
      330 GETTABLEKS                       R46 R46 K33 ["createElement"]
      332 GETUPVAL                         R47 3
      333 GETTABLEKS                       R47 R47 K68 ["Tooltip"]
      335 DUPTABLE                         R48 K71 [{["LayoutOrder"] = 2, ["title"], ["side"]}]
      336 SETTABLEKS                       R26 R48 K69 ["title"]
      338 GETUPVAL                         R49 3
      339 GETTABLEKS                       R49 R49 K72 ["Enums"]
      341 GETTABLEKS                       R49 R49 K73 ["PopoverSide"]
      343 GETTABLEKS                       R49 R49 K74 ["Bottom"]
      345 SETTABLEKS                       R49 R48 K70 ["side"]
      347 MOVE                             R49 R44
      348 CALL                             R46 3 1
      349 JUMP                             ; [+1]
      350 MOVE                             R46 R44
      351 SETTABLEKS                       R46 R45 K54 ["Name"]
      353 SETTABLEKS                       R40 R45 K55 ["State"]
      355 GETUPVAL                         R46 4
      356 GETTABLEKS                       R46 R46 K33 ["createElement"]
      358 GETUPVAL                         R47 3
      359 GETTABLEKS                       R47 R47 K57 ["View"]
      361 DUPTABLE                         R48 K76 [{["LayoutOrder"], ["Size"], ["tag"] = "row align-x-left align-y-center padding-left-small"}]
      362 SETTABLEKS                       R23 R48 K34 ["LayoutOrder"]
      364 GETIMPORT                        R49 K67 [UDim2.new]
      366 LOADN                            R50 0
      367 MOVE                             R51 R27
      368 LOADN                            R52 1
      369 LOADN                            R53 0
      370 CALL                             R49 4 1
      371 SETTABLEKS                       R49 R48 K3 ["Size"]
      373 DUPTABLE                         R49 K81 [{"PlaceTreeGutter", "ThumbnailSpacer", "ThumbnailContainer", "AssetName"}]
      374 JUMPIFEQKNIL                     R35 ; [+78]
      376 GETUPVAL                         R50 4
      377 GETTABLEKS                       R50 R50 K33 ["createElement"]
      379 GETUPVAL                         R51 3
      380 GETTABLEKS                       R51 R51 K57 ["View"]
      382 DUPTABLE                         R52 K83 [{["LayoutOrder"] = 1, ["Size"], ["tag"] = "row align-x-left align-y-center"}]
      383 GETIMPORT                        R53 K67 [UDim2.new]
      385 LOADN                            R54 0
      386 MOVE                             R55 R36
      387 LOADN                            R56 1
      388 LOADN                            R57 0
      389 CALL                             R53 4 1
      390 SETTABLEKS                       R53 R52 K3 ["Size"]
      392 DUPTABLE                         R53 K85 [{"ExpandButton"}]
      393 GETTABLEKS                       R55 R35 K86 ["canExpand"]
      395 JUMPIFNOT                        R55 ; [+52]
      396 GETUPVAL                         R54 4
      397 GETTABLEKS                       R54 R54 K33 ["createElement"]
      399 GETUPVAL                         R55 3
      400 GETTABLEKS                       R55 R55 K87 ["IconButton"]
      402 DUPTABLE                         R56 K94 [{["icon"], ["size"], ["variant"], ["onActivated"], ["testId"] = "--asset-manager-PlaceExpandButton"}]
      403 GETTABLEKS                       R58 R35 K95 ["isExpanded"]
      405 JUMPIFNOT                        R58 ; [+8]
      406 GETUPVAL                         R57 3
      407 GETTABLEKS                       R57 R57 K72 ["Enums"]
      409 GETTABLEKS                       R57 R57 K96 ["IconName"]
      411 GETTABLEKS                       R57 R57 K97 ["ChevronSmallDown"]
      413 JUMP                             ; [+7]
      414 GETUPVAL                         R57 3
      415 GETTABLEKS                       R57 R57 K72 ["Enums"]
      417 GETTABLEKS                       R57 R57 K96 ["IconName"]
      419 GETTABLEKS                       R57 R57 K98 ["ChevronSmallRight"]
      421 SETTABLEKS                       R57 R56 K88 ["icon"]
      423 GETUPVAL                         R57 3
      424 GETTABLEKS                       R57 R57 K72 ["Enums"]
      426 GETTABLEKS                       R57 R57 K99 ["InputSize"]
      428 GETTABLEKS                       R57 R57 K100 ["XSmall"]
      430 SETTABLEKS                       R57 R56 K89 ["size"]
      432 GETUPVAL                         R57 3
      433 GETTABLEKS                       R57 R57 K72 ["Enums"]
      435 GETTABLEKS                       R57 R57 K101 ["ButtonVariant"]
      437 GETTABLEKS                       R57 R57 K102 ["Utility"]
      439 SETTABLEKS                       R57 R56 K90 ["variant"]
      441 NEWCLOSURE                       R57 P0
      442 CAPTURE                          VAL R5
      443 CAPTURE                          VAL R18
      444 SETTABLEKS                       R57 R56 K91 ["onActivated"]
      446 CALL                             R54 2 1
      447 JUMP                             ; [+1]
      448 LOADNIL                          R54
      449 SETTABLEKS                       R54 R53 K84 ["ExpandButton"]
      451 CALL                             R50 3 1
      452 JUMP                             ; [+1]
      453 LOADNIL                          R50
      454 SETTABLEKS                       R50 R49 K77 ["PlaceTreeGutter"]
      456 JUMPIFNOT                        R42 ; [+16]
      457 GETUPVAL                         R50 4
      458 GETTABLEKS                       R50 R50 K33 ["createElement"]
      460 GETUPVAL                         R51 3
      461 GETTABLEKS                       R51 R51 K57 ["View"]
      463 DUPTABLE                         R52 K103 [{["LayoutOrder"] = 2, ["Size"]}]
      464 GETIMPORT                        R53 K50 [UDim2.fromOffset]
      466 MOVE                             R54 R19
      467 MOVE                             R55 R19
      468 CALL                             R53 2 1
      469 SETTABLEKS                       R53 R52 K3 ["Size"]
      471 CALL                             R50 2 1
      472 JUMP                             ; [+1]
      473 LOADNIL                          R50
      474 SETTABLEKS                       R50 R49 K78 ["ThumbnailSpacer"]
      476 JUMPIFNOT                        R42 ; [+2]
      477 LOADNIL                          R50
      478 JUMP                             ; [+61]
      479 GETUPVAL                         R50 4
      480 GETTABLEKS                       R50 R50 K33 ["createElement"]
      482 GETUPVAL                         R51 3
      483 GETTABLEKS                       R51 R51 K57 ["View"]
      485 DUPTABLE                         R52 K105 [{["LayoutOrder"] = 2, ["Size"], ["ref"], ["tag"] = "bg-foreground-contrast radius-small"}]
      486 GETIMPORT                        R53 K50 [UDim2.fromOffset]
      488 MOVE                             R54 R19
      489 MOVE                             R55 R19
      490 CALL                             R53 2 1
      491 SETTABLEKS                       R53 R52 K3 ["Size"]
      493 SETTABLEKS                       R13 R52 K45 ["ref"]
      495 DUPTABLE                         R53 K109 [{"Thumbnail", "AudioOverlay", "PackageLinkIcon"}]
      496 GETUPVAL                         R54 4
      497 GETTABLEKS                       R54 R54 K33 ["createElement"]
      499 GETUPVAL                         R55 19
      500 DUPTABLE                         R56 K110 [{"AssetId", "AssetType"}]
      501 SETTABLEKS                       R31 R56 K25 ["AssetId"]
      503 SETTABLEKS                       R30 R56 K24 ["AssetType"]
      505 CALL                             R54 2 1
      506 SETTABLEKS                       R54 R53 K106 ["Thumbnail"]
      508 GETUPVAL                         R55 20
      509 MOVE                             R56 R30
      510 MOVE                             R57 R33
      511 CALL                             R55 2 1
      512 JUMPIFNOT                        R55 ; [+13]
      513 GETUPVAL                         R54 4
      514 GETTABLEKS                       R54 R54 K33 ["createElement"]
      516 GETUPVAL                         R55 21
      517 DUPTABLE                         R56 K113 [{"AssetId", "IsHovered", "OnRightClick"}]
      518 SETTABLEKS                       R31 R56 K25 ["AssetId"]
      520 SETTABLEKS                       R14 R56 K111 ["IsHovered"]
      522 SETTABLEKS                       R3 R56 K112 ["OnRightClick"]
      524 CALL                             R54 2 1
      525 JUMP                             ; [+1]
      526 LOADNIL                          R54
      527 SETTABLEKS                       R54 R53 K107 ["AudioOverlay"]
      529 JUMPIFNOT                        R32 ; [+6]
      530 GETUPVAL                         R54 4
      531 GETTABLEKS                       R54 R54 K33 ["createElement"]
      533 GETUPVAL                         R55 22
      534 CALL                             R54 1 1
      535 JUMP                             ; [+1]
      536 LOADNIL                          R54
      537 SETTABLEKS                       R54 R53 K108 ["PackageLinkIcon"]
      539 CALL                             R50 3 1
      540 SETTABLEKS                       R50 R49 K79 ["ThumbnailContainer"]
      542 JUMPIFNOT                        R43 ; [+45]
      543 GETUPVAL                         R50 4
      544 GETTABLEKS                       R50 R50 K33 ["createElement"]
      546 GETUPVAL                         R51 3
      547 GETTABLEKS                       R51 R51 K57 ["View"]
      549 DUPTABLE                         R52 K115 [{["LayoutOrder"] = 3, ["tag"] = "col align-x-left align-y-center", ["Size"]}]
      550 GETIMPORT                        R53 K67 [UDim2.new]
      552 LOADN                            R54 0
      553 MOVE                             R55 R37
      554 LOADN                            R56 1
      555 LOADN                            R57 0
      556 CALL                             R53 4 1
      557 SETTABLEKS                       R53 R52 K3 ["Size"]
      559 DUPTABLE                         R53 K118 [{"NameRow", "MainBranch"}]
      560 GETUPVAL                         R54 4
      561 GETTABLEKS                       R54 R54 K33 ["createElement"]
      563 GETUPVAL                         R55 3
      564 GETTABLEKS                       R55 R55 K57 ["View"]
      566 DUPTABLE                         R56 K120 [{["LayoutOrder"] = 1, ["tag"] = "row auto-y align-x-left align-y-center", ["Size"]}]
      567 GETIMPORT                        R57 K122 [UDim2.fromScale]
      569 LOADN                            R58 1
      570 LOADN                            R59 0
      571 CALL                             R57 2 1
      572 SETTABLEKS                       R57 R56 K3 ["Size"]
      574 MOVE                             R57 R45
      575 CALL                             R54 3 1
      576 SETTABLEKS                       R54 R53 K116 ["NameRow"]
      578 GETUPVAL                         R54 4
      579 GETTABLEKS                       R54 R54 K33 ["createElement"]
      581 GETUPVAL                         R55 23
      582 DUPTABLE                         R56 K123 [{["LayoutOrder"] = 2}]
      583 CALL                             R54 2 1
      584 SETTABLEKS                       R54 R53 K117 ["MainBranch"]
      586 CALL                             R50 3 1
      587 JUMP                             ; [+18]
      588 GETUPVAL                         R50 4
      589 GETTABLEKS                       R50 R50 K33 ["createElement"]
      591 GETUPVAL                         R51 3
      592 GETTABLEKS                       R51 R51 K57 ["View"]
      594 DUPTABLE                         R52 K124 [{["LayoutOrder"] = 3, ["tag"] = "row align-x-left align-y-center", ["Size"]}]
      595 GETIMPORT                        R53 K67 [UDim2.new]
      597 LOADN                            R54 0
      598 MOVE                             R55 R37
      599 LOADN                            R56 1
      600 LOADN                            R57 0
      601 CALL                             R53 4 1
      602 SETTABLEKS                       R53 R52 K3 ["Size"]
      604 MOVE                             R53 R45
      605 CALL                             R50 3 1
      606 SETTABLEKS                       R50 R49 K80 ["AssetName"]
      608 CALL                             R46 3 1
      609 SETTABLE                         R46 R6 R23
      610 JUMP                             ; [+253]
      611 GETUPVAL                         R32 15
      612 CALL                             R32 0 1
      613 JUMPIFNOT                        R32 ; [+60]
      614 GETUPVAL                         R32 13
      615 GETTABLEKS                       R32 R32 K23 ["AssetInfoField"]
      617 GETTABLEKS                       R32 R32 K125 ["VersionNumber"]
      619 JUMPIFNOTEQ                      R24 R32 ; [+54]
      621 MOVE                             R34 R17
      622 MOVE                             R35 R18
      623 GETUPVAL                         R36 13
      624 GETTABLEKS                       R36 R36 K23 ["AssetInfoField"]
      626 GETTABLEKS                       R36 R36 K29 ["DraftStatus"]
      628 NAMECALL                         R32 R1 K14 ["getItemField"]
      630 CALL                             R32 4 1
      631 GETUPVAL                         R33 4
      632 GETTABLEKS                       R33 R33 K33 ["createElement"]
      634 GETUPVAL                         R34 3
      635 GETTABLEKS                       R34 R34 K57 ["View"]
      637 DUPTABLE                         R35 K127 [{["LayoutOrder"], ["Size"], ["tag"] = "row align-x-left align-y-center padding-x-small"}]
      638 SETTABLEKS                       R23 R35 K34 ["LayoutOrder"]
      640 GETIMPORT                        R36 K67 [UDim2.new]
      642 LOADN                            R37 0
      643 MOVE                             R38 R27
      644 LOADN                            R39 1
      645 LOADN                            R40 0
      646 CALL                             R36 4 1
      647 SETTABLEKS                       R36 R35 K3 ["Size"]
      649 DUPTABLE                         R36 K129 [{"AssetVersion"}]
      650 GETUPVAL                         R37 4
      651 GETTABLEKS                       R37 R37 K33 ["createElement"]
      653 GETUPVAL                         R38 24
      654 DUPTABLE                         R39 K130 [{"VersionNumber", "IsDraft"}]
      655 SETTABLEKS                       R25 R39 K125 ["VersionNumber"]
      657 GETUPVAL                         R41 13
      658 GETTABLEKS                       R41 R41 K29 ["DraftStatus"]
      660 GETTABLEKS                       R41 R41 K32 ["Draft"]
      662 JUMPIFEQ                         R32 R41 ; [+2]
      664 LOADB                            R40 0 +1
      665 LOADB                            R40 1
      666 SETTABLEKS                       R40 R39 K38 ["IsDraft"]
      668 CALL                             R37 2 1
      669 SETTABLEKS                       R37 R36 K128 ["AssetVersion"]
      671 CALL                             R33 3 1
      672 SETTABLE                         R33 R6 R23
      673 JUMP                             ; [+190]
      674 GETUPVAL                         R32 13
      675 GETTABLEKS                       R32 R32 K23 ["AssetInfoField"]
      677 GETTABLEKS                       R32 R32 K25 ["AssetId"]
      679 JUMPIFNOTEQ                      R24 R32 ; [+120]
      681 MOVE                             R32 R16
      682 JUMPIFNOT                        R32 ; [+7]
      683 LOADB                            R32 0
      684 JUMPIFEQKNIL                     R25 ; [+5]
      686 JUMPIFNOTEQKN                    R25 K131 [0] ; [+2]
      688 LOADB                            R32 0 +1
      689 LOADB                            R32 1
      690 GETUPVAL                         R33 4
      691 GETTABLEKS                       R33 R33 K33 ["createElement"]
      693 GETUPVAL                         R34 3
      694 GETTABLEKS                       R34 R34 K57 ["View"]
      696 DUPTABLE                         R35 K133 [{["LayoutOrder"], ["Size"], ["ref"], ["tag"] = "row align-x-left align-y-center gap-xsmall"}]
      697 SETTABLEKS                       R23 R35 K34 ["LayoutOrder"]
      699 GETIMPORT                        R36 K67 [UDim2.new]
      701 LOADN                            R37 0
      702 MOVE                             R38 R27
      703 LOADN                            R39 1
      704 LOADN                            R40 0
      705 CALL                             R36 4 1
      706 SETTABLEKS                       R36 R35 K3 ["Size"]
      708 SETTABLEKS                       R15 R35 K45 ["ref"]
      710 DUPTABLE                         R36 K135 [{"Text", "CopyIdButton"}]
      711 GETUPVAL                         R37 4
      712 GETTABLEKS                       R37 R37 K33 ["createElement"]
      714 GETUPVAL                         R38 3
      715 GETTABLEKS                       R38 R38 K18 ["Text"]
      717 DUPTABLE                         R39 K137 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "auto-x size-0-full shrink padding-left-small text-body-small text-align-x-left text-truncate-end"}]
      718 SETTABLEKS                       R26 R39 K18 ["Text"]
      720 CALL                             R37 2 1
      721 SETTABLEKS                       R37 R36 K18 ["Text"]
      723 JUMPIFNOT                        R32 ; [+70]
      724 GETUPVAL                         R37 4
      725 GETTABLEKS                       R37 R37 K33 ["createElement"]
      727 GETUPVAL                         R38 3
      728 GETTABLEKS                       R38 R38 K68 ["Tooltip"]
      730 DUPTABLE                         R39 K71 [{["LayoutOrder"] = 2, ["title"], ["side"]}]
      731 LOADK                            R42 K138 ["ContextMenu"]
      732 LOADK                            R43 K139 ["CopyIdToClipboard"]
      733 NAMECALL                         R40 R7 K140 ["getText"]
      735 CALL                             R40 3 1
      736 SETTABLEKS                       R40 R39 K69 ["title"]
      738 GETUPVAL                         R40 3
      739 GETTABLEKS                       R40 R40 K72 ["Enums"]
      741 GETTABLEKS                       R40 R40 K73 ["PopoverSide"]
      743 GETTABLEKS                       R40 R40 K74 ["Bottom"]
      745 SETTABLEKS                       R40 R39 K70 ["side"]
      747 GETUPVAL                         R40 4
      748 GETTABLEKS                       R40 R40 K33 ["createElement"]
      750 GETUPVAL                         R41 3
      751 GETTABLEKS                       R41 R41 K87 ["IconButton"]
      753 DUPTABLE                         R42 K142 [{["icon"], ["size"], ["variant"], ["onActivated"], ["testId"] = "copy-asset-id-button"}]
      754 GETUPVAL                         R43 3
      755 GETTABLEKS                       R43 R43 K72 ["Enums"]
      757 GETTABLEKS                       R43 R43 K96 ["IconName"]
      759 GETTABLEKS                       R43 R43 K143 ["TwoStackedSquares"]
      761 SETTABLEKS                       R43 R42 K88 ["icon"]
      763 GETUPVAL                         R43 3
      764 GETTABLEKS                       R43 R43 K72 ["Enums"]
      766 GETTABLEKS                       R43 R43 K99 ["InputSize"]
      768 GETTABLEKS                       R43 R43 K100 ["XSmall"]
      770 SETTABLEKS                       R43 R42 K89 ["size"]
      772 GETUPVAL                         R43 3
      773 GETTABLEKS                       R43 R43 K72 ["Enums"]
      775 GETTABLEKS                       R43 R43 K101 ["ButtonVariant"]
      777 GETTABLEKS                       R43 R43 K102 ["Utility"]
      779 SETTABLEKS                       R43 R42 K90 ["variant"]
      781 NEWCLOSURE                       R43 P1
      782 CAPTURE                          UPVAL U25
      783 CAPTURE                          VAL R25
      784 CAPTURE                          UPVAL U26
      785 CAPTURE                          VAL R31
      786 CAPTURE                          VAL R30
      787 CAPTURE                          UPVAL U27
      788 CAPTURE                          VAL R5
      789 SETTABLEKS                       R43 R42 K91 ["onActivated"]
      791 CALL                             R40 2 -1
      792 CALL                             R37 -1 1
      793 JUMP                             ; [+1]
      794 LOADNIL                          R37
      795 SETTABLEKS                       R37 R36 K134 ["CopyIdButton"]
      797 CALL                             R33 3 1
      798 SETTABLE                         R33 R6 R23
      799 JUMP                             ; [+64]
      800 JUMPIFNOT                        R29 ; [+43]
      801 GETUPVAL                         R32 4
      802 GETTABLEKS                       R32 R32 K33 ["createElement"]
      804 GETUPVAL                         R33 3
      805 GETTABLEKS                       R33 R33 K68 ["Tooltip"]
      807 DUPTABLE                         R34 K144 [{"LayoutOrder", "title", "side"}]
      808 SETTABLEKS                       R23 R34 K34 ["LayoutOrder"]
      810 SETTABLEKS                       R26 R34 K69 ["title"]
      812 GETUPVAL                         R35 3
      813 GETTABLEKS                       R35 R35 K72 ["Enums"]
      815 GETTABLEKS                       R35 R35 K73 ["PopoverSide"]
      817 GETTABLEKS                       R35 R35 K74 ["Bottom"]
      819 SETTABLEKS                       R35 R34 K70 ["side"]
      821 GETUPVAL                         R35 4
      822 GETTABLEKS                       R35 R35 K33 ["createElement"]
      824 GETUPVAL                         R36 3
      825 GETTABLEKS                       R36 R36 K18 ["Text"]
      827 DUPTABLE                         R37 K146 [{["LayoutOrder"], ["Text"], ["Size"], ["tag"] = "padding-x-small text-body-small text-align-x-left text-truncate-end"}]
      828 SETTABLEKS                       R23 R37 K34 ["LayoutOrder"]
      830 SETTABLEKS                       R26 R37 K18 ["Text"]
      832 GETIMPORT                        R38 K67 [UDim2.new]
      834 LOADN                            R39 0
      835 MOVE                             R40 R27
      836 LOADN                            R41 1
      837 LOADN                            R42 0
      838 CALL                             R38 4 1
      839 SETTABLEKS                       R38 R37 K3 ["Size"]
      841 CALL                             R35 2 -1
      842 CALL                             R32 -1 1
      843 JUMP                             ; [+19]
      844 GETUPVAL                         R32 4
      845 GETTABLEKS                       R32 R32 K33 ["createElement"]
      847 MOVE                             R33 R28
      848 DUPTABLE                         R34 K146 [{["LayoutOrder"], ["Text"], ["Size"], ["tag"] = "padding-x-small text-body-small text-align-x-left text-truncate-end"}]
      849 SETTABLEKS                       R23 R34 K34 ["LayoutOrder"]
      851 SETTABLEKS                       R26 R34 K18 ["Text"]
      853 GETIMPORT                        R35 K67 [UDim2.new]
      855 LOADN                            R36 0
      856 MOVE                             R37 R27
      857 LOADN                            R38 1
      858 LOADN                            R39 0
      859 CALL                             R35 4 1
      860 SETTABLEKS                       R35 R34 K3 ["Size"]
      862 CALL                             R32 2 1
      863 SETTABLE                         R32 R6 R23
      864 FORGLOOP                         R20 2 ; [-809]
      866 RETURN                           R6 1

PROTO_4:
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

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R5 1
        2 GETTABLEKS                       R5 R5 K0 ["UiZone"]
        4 GETTABLEKS                       R5 R5 K1 ["Browser"]
        6 GETUPVAL                         R6 2
        7 GETTABLEKS                       R6 R6 K2 ["Key"]
        9 NAMECALL                         R3 R3 K3 ["handleMouse1Down"]
       11 CALL                             R3 3 0
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R5 1
        2 GETTABLEKS                       R5 R5 K0 ["UiZone"]
        4 GETTABLEKS                       R5 R5 K1 ["Browser"]
        6 GETUPVAL                         R6 2
        7 GETTABLEKS                       R6 R6 K2 ["Key"]
        9 NAMECALL                         R3 R3 K3 ["handleMouse1Up"]
       11 CALL                             R3 3 0
       12 RETURN                           R0 0

PROTO_7:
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
       28 JUMPIFNOT                        R8 ; [+8]
       29 GETUPVAL                         R8 8
       30 GETTABLEKS                       R9 R0 K2 ["ParentScope"]
       32 GETTABLEKS                       R9 R9 K3 ["Uid"]
       34 GETTABLEKS                       R10 R0 K1 ["ItemPath"]
       36 CALL                             R8 2 0
       37 GETUPVAL                         R8 9
       38 CALL                             R8 0 1
       39 GETUPVAL                         R9 10
       40 GETTABLEKS                       R9 R9 K4 ["useRef"]
       42 LOADNIL                          R10
       43 CALL                             R9 1 1
       44 GETUPVAL                         R10 10
       45 GETTABLEKS                       R10 R10 K5 ["useState"]
       47 LOADNIL                          R11
       48 CALL                             R10 1 2
       49 GETUPVAL                         R12 11
       50 MOVE                             R13 R9
       51 CALL                             R12 1 1
       52 GETUPVAL                         R13 12
       53 MOVE                             R14 R12
       54 GETTABLEKS                       R15 R0 K1 ["ItemPath"]
       56 CALL                             R13 2 1
       57 GETUPVAL                         R14 13
       58 LOADK                            R15 K6 ["gui-object-defaults row align-x-left align-y-center"]
       59 CALL                             R14 1 1
       60 GETUPVAL                         R15 14
       61 GETUPVAL                         R16 15
       62 GETTABLEKS                       R16 R16 K7 ["MenuContext"]
       64 GETTABLEKS                       R16 R16 K8 ["Asset"]
       66 DUPTABLE                         R17 K11 [{"Path", "Index"}]
       67 GETTABLEKS                       R18 R0 K1 ["ItemPath"]
       69 SETTABLEKS                       R18 R17 K9 ["Path"]
       71 GETTABLEKS                       R18 R0 K12 ["Key"]
       73 SETTABLEKS                       R18 R17 K10 ["Index"]
       75 CALL                             R15 2 1
       76 NEWCLOSURE                       R16 P0
       77 CAPTURE                          VAL R0
       78 CAPTURE                          VAL R1
       79 CAPTURE                          UPVAL U15
       80 CAPTURE                          VAL R15
       81 GETUPVAL                         R18 16
       82 CALL                             R18 0 1
       83 JUMPIFNOT                        R18 ; [+4]
       84 GETTABLEKS                       R18 R0 K12 ["Key"]
       86 JUMPIFNOTEQKN                    R18 K13 [1] ; [+3]
       88 MOVE                             R17 R11
       89 JUMP                             ; [+1]
       90 LOADNIL                          R17
       91 GETUPVAL                         R18 17
       92 MOVE                             R19 R0
       93 NAMECALL                         R20 R2 K14 ["getItemsCache"]
       95 CALL                             R20 1 1
       96 MOVE                             R21 R7
       97 MOVE                             R22 R16
       98 MOVE                             R23 R17
       99 DUPTABLE                         R24 K19 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
      100 SETTABLEKS                       R3 R24 K15 ["ExplorerController"]
      102 SETTABLEKS                       R4 R24 K16 ["LayoutController"]
      104 SETTABLEKS                       R2 R24 K17 ["ItemsController"]
      106 SETTABLEKS                       R5 R24 K18 ["SearchController"]
      108 CALL                             R18 6 1
      109 GETTABLEKS                       R20 R0 K1 ["ItemPath"]
      111 GETTABLE                         R19 R6 R20
      112 GETUPVAL                         R20 10
      113 GETTABLEKS                       R20 R20 K20 ["createElement"]
      115 GETUPVAL                         R21 18
      116 GETTABLEKS                       R21 R21 K21 ["View"]
      118 DUPTABLE                         R22 K27 [{"LayoutOrder", "Position", "Size", "ref", "tag"}]
      119 GETTABLEKS                       R23 R0 K12 ["Key"]
      121 SETTABLEKS                       R23 R22 K22 ["LayoutOrder"]
      123 GETTABLEKS                       R23 R0 K23 ["Position"]
      125 SETTABLEKS                       R23 R22 K23 ["Position"]
      127 GETIMPORT                        R23 K30 [UDim2.new]
      129 LOADN                            R24 1
      130 LOADN                            R25 0
      131 LOADN                            R26 0
      132 GETTABLEKS                       R27 R8 K31 ["ListRowHeight"]
      134 CALL                             R23 4 1
      135 SETTABLEKS                       R23 R22 K24 ["Size"]
      137 SETTABLEKS                       R9 R22 K25 ["ref"]
      139 NEWTABLE                         R23 8 0
      141 LOADB                            R24 1
      142 SETTABLEKS                       R24 R23 K32 ["auto-x"]
      144 SETTABLEKS                       R19 R23 K33 ["bg-action-soft-emphasis"]
      146 NOT                              R25 R19
      147 AND                              R24 R25 R12
      148 SETTABLEKS                       R24 R23 K34 ["bg-shift-200"]
      150 NOT                              R24 R13
      151 SETTABLEKS                       R24 R23 K35 ["stroke-thin stroke-default"]
      153 SETTABLEKS                       R13 R23 K36 ["stroke-standard stroke-position-inner stroke-system-emphasis"]
      155 SETTABLEKS                       R23 R22 K26 ["tag"]
      157 DUPTABLE                         R23 K39 [{"InputHandler", "InsertOrImportTutorialTooltip"}]
      158 GETUPVAL                         R24 10
      159 GETTABLEKS                       R24 R24 K20 ["createElement"]
      161 LOADK                            R25 K40 ["ImageButton"]
      162 NEWTABLE                         R26 8 0
      164 GETUPVAL                         R27 10
      165 GETTABLEKS                       R27 R27 K41 ["Event"]
      167 GETTABLEKS                       R27 R27 K42 ["MouseButton2Click"]
      169 SETTABLE                         R16 R26 R27
      170 GETUPVAL                         R27 10
      171 GETTABLEKS                       R27 R27 K41 ["Event"]
      173 GETTABLEKS                       R27 R27 K43 ["MouseButton1Down"]
      175 NEWCLOSURE                       R28 P1
      176 CAPTURE                          VAL R1
      177 CAPTURE                          UPVAL U15
      178 CAPTURE                          VAL R0
      179 SETTABLE                         R28 R26 R27
      180 GETUPVAL                         R27 10
      181 GETTABLEKS                       R27 R27 K41 ["Event"]
      183 GETTABLEKS                       R27 R27 K44 ["MouseButton1Up"]
      185 NEWCLOSURE                       R28 P2
      186 CAPTURE                          VAL R1
      187 CAPTURE                          UPVAL U15
      188 CAPTURE                          VAL R0
      189 SETTABLE                         R28 R26 R27
      190 GETIMPORT                        R27 K30 [UDim2.new]
      192 LOADN                            R28 1
      193 LOADN                            R29 0
      194 LOADN                            R30 0
      195 GETTABLEKS                       R31 R8 K31 ["ListRowHeight"]
      197 CALL                             R27 4 1
      198 SETTABLEKS                       R27 R26 K24 ["Size"]
      200 GETUPVAL                         R27 10
      201 GETTABLEKS                       R27 R27 K45 ["Tag"]
      203 SETTABLE                         R14 R26 R27
      204 MOVE                             R27 R18
      205 CALL                             R24 3 1
      206 SETTABLEKS                       R24 R23 K37 ["InputHandler"]
      208 GETTABLEKS                       R25 R0 K12 ["Key"]
      210 JUMPIFNOTEQKN                    R25 K13 [1] ; [+42]
      212 GETUPVAL                         R24 10
      213 GETTABLEKS                       R24 R24 K20 ["createElement"]
      215 GETUPVAL                         R25 19
      216 DUPTABLE                         R26 K51 [{"tutorialId", "stepId", "anchorInstance", "side", "align"}]
      217 GETUPVAL                         R27 15
      218 GETTABLEKS                       R27 R27 K52 ["TutorialId"]
      220 GETTABLEKS                       R27 R27 K53 ["Intro"]
      222 SETTABLEKS                       R27 R26 K46 ["tutorialId"]
      224 GETUPVAL                         R27 15
      225 GETTABLEKS                       R27 R27 K54 ["TutorialStepId"]
      227 GETTABLEKS                       R27 R27 K55 ["InsertOrImport"]
      229 SETTABLEKS                       R27 R26 K47 ["stepId"]
      231 SETTABLEKS                       R10 R26 K48 ["anchorInstance"]
      233 GETUPVAL                         R27 18
      234 GETTABLEKS                       R27 R27 K56 ["Enums"]
      236 GETTABLEKS                       R27 R27 K57 ["PopoverSide"]
      238 GETTABLEKS                       R27 R27 K58 ["Bottom"]
      240 SETTABLEKS                       R27 R26 K49 ["side"]
      242 GETUPVAL                         R27 18
      243 GETTABLEKS                       R27 R27 K56 ["Enums"]
      245 GETTABLEKS                       R27 R27 K59 ["PopoverAlign"]
      247 GETTABLEKS                       R27 R27 K60 ["Center"]
      249 SETTABLEKS                       R27 R26 K50 ["align"]
      251 CALL                             R24 2 1
      252 JUMP                             ; [+1]
      253 LOADNIL                          R24
      254 SETTABLEKS                       R24 R23 K38 ["InsertOrImportTutorialTooltip"]
      256 CALL                             R20 3 -1
      257 RETURN                           R20 -1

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
       51 GETTABLEKS                       R8 R8 K16 ["AssetVersion"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K12 ["Src"]
       58 GETTABLEKS                       R9 R9 K13 ["Components"]
       60 GETTABLEKS                       R9 R9 K14 ["Shared"]
       62 GETTABLEKS                       R9 R9 K17 ["AudioPreviewOverlay"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETIMPORT                        R10 K1 [script]
       69 GETTABLEKS                       R10 R10 K18 ["BranchIcon"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K5 [require]
       74 GETTABLEKS                       R11 R0 K12 ["Src"]
       76 GETTABLEKS                       R11 R11 K13 ["Components"]
       78 GETTABLEKS                       R11 R11 K14 ["Shared"]
       80 GETTABLEKS                       R11 R11 K19 ["EditNameInput"]
       82 CALL                             R10 1 1
       83 GETIMPORT                        R11 K5 [require]
       85 GETTABLEKS                       R12 R0 K12 ["Src"]
       87 GETTABLEKS                       R12 R12 K20 ["Controllers"]
       89 GETTABLEKS                       R12 R12 K21 ["ExplorerController"]
       91 CALL                             R11 1 1
       92 GETIMPORT                        R12 K5 [require]
       94 GETTABLEKS                       R13 R0 K12 ["Src"]
       96 GETTABLEKS                       R13 R13 K20 ["Controllers"]
       98 GETTABLEKS                       R13 R13 K22 ["Input"]
      100 CALL                             R12 1 1
      101 GETIMPORT                        R13 K5 [require]
      103 GETTABLEKS                       R14 R0 K12 ["Src"]
      105 GETTABLEKS                       R14 R14 K13 ["Components"]
      107 GETTABLEKS                       R14 R14 K14 ["Shared"]
      109 GETTABLEKS                       R14 R14 K23 ["ItemThumbnail"]
      111 CALL                             R13 1 1
      112 GETIMPORT                        R14 K5 [require]
      114 GETTABLEKS                       R15 R0 K12 ["Src"]
      116 GETTABLEKS                       R15 R15 K20 ["Controllers"]
      118 GETTABLEKS                       R15 R15 K24 ["ItemsController"]
      120 CALL                             R14 1 1
      121 GETIMPORT                        R15 K5 [require]
      123 GETTABLEKS                       R16 R0 K12 ["Src"]
      125 GETTABLEKS                       R16 R16 K20 ["Controllers"]
      127 GETTABLEKS                       R16 R16 K25 ["LayoutController"]
      129 CALL                             R15 1 1
      130 GETIMPORT                        R16 K5 [require]
      132 GETIMPORT                        R17 K1 [script]
      134 GETTABLEKS                       R17 R17 K26 ["MainBranchLabel"]
      136 CALL                             R16 1 1
      137 GETIMPORT                        R17 K5 [require]
      139 GETTABLEKS                       R18 R0 K12 ["Src"]
      141 GETTABLEKS                       R18 R18 K13 ["Components"]
      143 GETTABLEKS                       R18 R18 K14 ["Shared"]
      145 GETTABLEKS                       R18 R18 K27 ["PackageLinkIcon"]
      147 CALL                             R17 1 1
      148 GETIMPORT                        R18 K5 [require]
      150 GETTABLEKS                       R19 R0 K12 ["Src"]
      152 GETTABLEKS                       R19 R19 K20 ["Controllers"]
      154 GETTABLEKS                       R19 R19 K28 ["SearchController"]
      156 CALL                             R18 1 1
      157 GETIMPORT                        R19 K5 [require]
      159 GETTABLEKS                       R20 R0 K12 ["Src"]
      161 GETTABLEKS                       R20 R20 K13 ["Components"]
      163 GETTABLEKS                       R20 R20 K14 ["Shared"]
      165 GETTABLEKS                       R20 R20 K29 ["TruncatableText"]
      167 CALL                             R19 1 1
      168 GETIMPORT                        R20 K5 [require]
      170 GETTABLEKS                       R21 R0 K12 ["Src"]
      172 GETTABLEKS                       R21 R21 K13 ["Components"]
      174 GETTABLEKS                       R21 R21 K14 ["Shared"]
      176 GETTABLEKS                       R21 R21 K30 ["TutorialTooltip"]
      178 CALL                             R20 1 1
      179 GETTABLEKS                       R21 R1 K31 ["Hooks"]
      181 GETTABLEKS                       R21 R21 K32 ["useStyleTags"]
      183 GETIMPORT                        R22 K5 [require]
      185 GETTABLEKS                       R23 R0 K12 ["Src"]
      187 GETTABLEKS                       R23 R23 K31 ["Hooks"]
      189 GETTABLEKS                       R23 R23 K33 ["useColumns"]
      191 CALL                             R22 1 1
      192 GETIMPORT                        R23 K5 [require]
      194 GETTABLEKS                       R24 R0 K12 ["Src"]
      196 GETTABLEKS                       R24 R24 K31 ["Hooks"]
      198 GETTABLEKS                       R24 R24 K34 ["useContextMenu"]
      200 CALL                             R23 1 1
      201 GETIMPORT                        R24 K5 [require]
      203 GETTABLEKS                       R25 R0 K12 ["Src"]
      205 GETTABLEKS                       R25 R25 K31 ["Hooks"]
      207 GETTABLEKS                       R25 R25 K35 ["useIsEditItem"]
      209 CALL                             R24 1 1
      210 GETIMPORT                        R25 K5 [require]
      212 GETTABLEKS                       R26 R0 K12 ["Src"]
      214 GETTABLEKS                       R26 R26 K31 ["Hooks"]
      216 GETTABLEKS                       R26 R26 K36 ["useItemChangeSubscription"]
      218 CALL                             R25 1 1
      219 GETIMPORT                        R26 K5 [require]
      221 GETTABLEKS                       R27 R0 K12 ["Src"]
      223 GETTABLEKS                       R27 R27 K31 ["Hooks"]
      225 GETTABLEKS                       R27 R27 K37 ["useItemDragHovered"]
      227 CALL                             R26 1 1
      228 GETIMPORT                        R27 K5 [require]
      230 GETTABLEKS                       R28 R0 K12 ["Src"]
      232 GETTABLEKS                       R28 R28 K31 ["Hooks"]
      234 GETTABLEKS                       R28 R28 K38 ["useItemHovered"]
      236 CALL                             R27 1 1
      237 GETIMPORT                        R28 K5 [require]
      239 GETTABLEKS                       R29 R0 K12 ["Src"]
      241 GETTABLEKS                       R29 R29 K31 ["Hooks"]
      243 GETTABLEKS                       R29 R29 K39 ["useItemSelection"]
      245 CALL                             R28 1 1
      246 GETIMPORT                        R29 K5 [require]
      248 GETTABLEKS                       R30 R0 K12 ["Src"]
      250 GETTABLEKS                       R30 R30 K31 ["Hooks"]
      252 GETTABLEKS                       R30 R30 K40 ["useLayoutInfo"]
      254 CALL                             R29 1 1
      255 GETIMPORT                        R30 K5 [require]
      257 GETTABLEKS                       R31 R0 K6 ["Packages"]
      259 GETTABLEKS                       R31 R31 K41 ["AssetManagement"]
      261 CALL                             R30 1 1
      262 GETIMPORT                        R31 K5 [require]
      264 GETTABLEKS                       R32 R0 K12 ["Src"]
      266 GETTABLEKS                       R32 R32 K42 ["Types"]
      268 CALL                             R31 1 1
      269 GETIMPORT                        R32 K5 [require]
      271 GETTABLEKS                       R33 R0 K12 ["Src"]
      273 GETTABLEKS                       R33 R33 K43 ["Util"]
      275 GETTABLEKS                       R33 R33 K44 ["copyAssetId"]
      277 CALL                             R32 1 1
      278 GETIMPORT                        R33 K5 [require]
      280 GETTABLEKS                       R34 R0 K12 ["Src"]
      282 GETTABLEKS                       R34 R34 K43 ["Util"]
      284 GETTABLEKS                       R34 R34 K45 ["isAudioPreviewable"]
      286 CALL                             R33 1 1
      287 GETTABLEKS                       R34 R30 K46 ["Utils"]
      289 GETTABLEKS                       R34 R34 K47 ["formatDateTime"]
      291 GETIMPORT                        R35 K5 [require]
      293 GETTABLEKS                       R36 R0 K12 ["Src"]
      295 GETTABLEKS                       R36 R36 K48 ["Analytics"]
      297 CALL                             R35 1 1
      298 GETIMPORT                        R36 K5 [require]
      300 GETTABLEKS                       R37 R0 K12 ["Src"]
      302 GETTABLEKS                       R37 R37 K48 ["Analytics"]
      304 GETTABLEKS                       R37 R37 K42 ["Types"]
      306 CALL                             R36 1 1
      307 GETIMPORT                        R37 K5 [require]
      309 GETTABLEKS                       R38 R0 K12 ["Src"]
      311 GETTABLEKS                       R38 R38 K49 ["Resources"]
      313 GETTABLEKS                       R38 R38 K50 ["StyleConstants"]
      315 CALL                             R37 1 1
      316 GETTABLEKS                       R38 R2 K43 ["Util"]
      318 GETTABLEKS                       R38 R38 K51 ["GetTextSize"]
      320 GETIMPORT                        R39 K5 [require]
      322 GETTABLEKS                       R40 R0 K12 ["Src"]
      324 GETTABLEKS                       R40 R40 K52 ["Flags"]
      326 GETTABLEKS                       R40 R40 K53 ["getFFlagAmrAvoidCommitStateUpdates"]
      328 CALL                             R39 1 1
      329 GETIMPORT                        R40 K5 [require]
      331 GETTABLEKS                       R41 R0 K12 ["Src"]
      333 GETTABLEKS                       R41 R41 K52 ["Flags"]
      335 GETTABLEKS                       R41 R41 K54 ["getFFlagAmrEnableDraftStatus"]
      337 CALL                             R40 1 1
      338 GETIMPORT                        R41 K5 [require]
      340 GETTABLEKS                       R42 R0 K12 ["Src"]
      342 GETTABLEKS                       R42 R42 K52 ["Flags"]
      344 GETTABLEKS                       R42 R42 K55 ["getFFlagAmrMemoizeBrowserItems"]
      346 CALL                             R41 1 1
      347 GETIMPORT                        R42 K5 [require]
      349 GETTABLEKS                       R43 R0 K12 ["Src"]
      351 GETTABLEKS                       R43 R43 K52 ["Flags"]
      353 GETTABLEKS                       R43 R43 K56 ["getFFlagAmrTextFitsTruncationTooltips"]
      355 CALL                             R42 1 1
      356 GETIMPORT                        R43 K5 [require]
      358 GETTABLEKS                       R44 R0 K12 ["Src"]
      360 GETTABLEKS                       R44 R44 K52 ["Flags"]
      362 GETTABLEKS                       R44 R44 K57 ["getFFlagAmrUseNewDraftStatus"]
      364 CALL                             R43 1 1
      365 GETIMPORT                        R44 K5 [require]
      367 GETTABLEKS                       R45 R0 K12 ["Src"]
      369 GETTABLEKS                       R45 R45 K49 ["Resources"]
      371 GETTABLEKS                       R45 R45 K58 ["PluginStyles"]
      373 CALL                             R44 1 1
      374 DUPCLOSURE                       R45 K59 [PROTO_0]
      375 CAPTURE                          VAL R5
      376 CAPTURE                          VAL R31
      377 CAPTURE                          VAL R30
      378 CAPTURE                          VAL R34
      379 DUPCLOSURE                       R46 K60 [PROTO_3]
      380 CAPTURE                          VAL R5
      381 CAPTURE                          VAL R22
      382 CAPTURE                          VAL R29
      383 CAPTURE                          VAL R1
      384 CAPTURE                          VAL R3
      385 CAPTURE                          VAL R27
      386 CAPTURE                          VAL R37
      387 CAPTURE                          VAL R45
      388 CAPTURE                          VAL R30
      389 CAPTURE                          VAL R42
      390 CAPTURE                          VAL R19
      391 CAPTURE                          VAL R38
      392 CAPTURE                          VAL R44
      393 CAPTURE                          VAL R31
      394 CAPTURE                          VAL R40
      395 CAPTURE                          VAL R43
      396 CAPTURE                          VAL R6
      397 CAPTURE                          VAL R9
      398 CAPTURE                          VAL R10
      399 CAPTURE                          VAL R13
      400 CAPTURE                          VAL R33
      401 CAPTURE                          VAL R8
      402 CAPTURE                          VAL R17
      403 CAPTURE                          VAL R16
      404 CAPTURE                          VAL R7
      405 CAPTURE                          VAL R32
      406 CAPTURE                          VAL R35
      407 CAPTURE                          VAL R36
      408 DUPCLOSURE                       R47 K61 [PROTO_7]
      409 CAPTURE                          VAL R12
      410 CAPTURE                          VAL R14
      411 CAPTURE                          VAL R11
      412 CAPTURE                          VAL R15
      413 CAPTURE                          VAL R18
      414 CAPTURE                          VAL R28
      415 CAPTURE                          VAL R24
      416 CAPTURE                          VAL R41
      417 CAPTURE                          VAL R25
      418 CAPTURE                          VAL R29
      419 CAPTURE                          VAL R3
      420 CAPTURE                          VAL R27
      421 CAPTURE                          VAL R26
      422 CAPTURE                          VAL R21
      423 CAPTURE                          VAL R23
      424 CAPTURE                          VAL R31
      425 CAPTURE                          VAL R39
      426 CAPTURE                          VAL R46
      427 CAPTURE                          VAL R1
      428 CAPTURE                          VAL R20
      429 MOVE                             R49 R41
      430 CALL                             R49 0 1
      431 JUMPIFNOT                        R49 ; [+5]
      432 GETTABLEKS                       R48 R3 K62 ["memo"]
      434 MOVE                             R49 R47
      435 CALL                             R48 1 1
      436 RETURN                           R48 1
      437 MOVE                             R48 R47
      438 RETURN                           R48 1
