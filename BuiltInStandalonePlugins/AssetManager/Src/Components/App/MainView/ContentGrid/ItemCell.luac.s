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
       26 GETTABLEKS                       R7 R0 K5 ["ParentScope"]
       28 GETUPVAL                         R8 6
       29 CALL                             R8 0 1
       30 JUMPIFNOT                        R8 ; [+6]
       31 GETUPVAL                         R8 7
       32 GETTABLEKS                       R9 R7 K6 ["Uid"]
       34 GETTABLEKS                       R10 R0 K4 ["Cell"]
       36 CALL                             R8 2 0
       37 LOADN                            R8 0
       38 GETUPVAL                         R9 8
       39 GETTABLEKS                       R9 R9 K7 ["AssetType"]
       41 GETTABLEKS                       R9 R9 K8 ["Model"]
       43 LOADK                            R10 K9 [""]
       44 LOADNIL                          R11
       45 GETUPVAL                         R12 8
       46 GETTABLEKS                       R12 R12 K10 ["ModerationStatus"]
       48 GETTABLEKS                       R12 R12 K11 ["Placeholder"]
       50 GETUPVAL                         R13 8
       51 GETTABLEKS                       R13 R13 K12 ["DraftStatus"]
       53 GETTABLEKS                       R13 R13 K13 ["Unspecified"]
       55 NAMECALL                         R14 R5 K14 ["getItemsCache"]
       57 CALL                             R14 1 1
       58 GETTABLEKS                       R15 R0 K4 ["Cell"]
       60 GETUPVAL                         R16 9
       61 CALL                             R16 0 1
       62 LOADK                            R17 K9 [""]
       63 GETTABLEKS                       R19 R0 K4 ["Cell"]
       65 GETTABLE                         R18 R16 R19
       66 JUMPIFNOT                        R18 ; [+2]
       67 LOADK                            R17 K15 ["bg-shift-200"]
       68 JUMP                             ; [+1]
       69 LOADK                            R17 K16 ["bg-paper"]
       70 GETTABLEKS                       R19 R0 K17 ["Size"]
       72 GETTABLEKS                       R19 R19 K18 ["X"]
       74 GETTABLEKS                       R19 R19 K19 ["Offset"]
       76 GETUPVAL                         R21 10
       77 LOADK                            R23 K21 ["CellTagPadding"]
       78 NAMECALL                         R21 R21 K22 ["GetAttribute"]
       80 CALL                             R21 2 1
       81 MULK                             R20 R21 K20 [2]
       82 SUB                              R18 R19 R20
       83 GETUPVAL                         R19 11
       84 GETTABLEKS                       R19 R19 K23 ["useRef"]
       86 LOADNIL                          R20
       87 CALL                             R19 1 1
       88 GETUPVAL                         R20 11
       89 GETTABLEKS                       R20 R20 K23 ["useRef"]
       91 LOADNIL                          R21
       92 CALL                             R20 1 1
       93 GETUPVAL                         R21 11
       94 GETTABLEKS                       R21 R21 K24 ["useState"]
       96 LOADNIL                          R22
       97 CALL                             R21 1 2
       98 GETUPVAL                         R23 12
       99 MOVE                             R24 R19
      100 CALL                             R23 1 1
      101 GETUPVAL                         R24 12
      102 MOVE                             R25 R20
      103 CALL                             R24 1 1
      104 GETUPVAL                         R25 13
      105 MOVE                             R26 R23
      106 GETTABLEKS                       R27 R0 K4 ["Cell"]
      108 CALL                             R25 2 1
      109 GETUPVAL                         R26 14
      110 GETUPVAL                         R27 8
      111 GETTABLEKS                       R27 R27 K25 ["MenuContext"]
      113 GETTABLEKS                       R27 R27 K26 ["Asset"]
      115 DUPTABLE                         R28 K29 [{"Path", "Index"}]
      116 GETTABLEKS                       R29 R0 K4 ["Cell"]
      118 SETTABLEKS                       R29 R28 K27 ["Path"]
      120 GETTABLEKS                       R29 R0 K30 ["Key"]
      122 SETTABLEKS                       R29 R28 K28 ["Index"]
      124 CALL                             R26 2 1
      125 GETUPVAL                         R28 15
      126 CALL                             R28 0 1
      127 JUMPIFNOT                        R28 ; [+4]
      128 GETTABLEKS                       R28 R0 K30 ["Key"]
      130 JUMPIFNOTEQKN                    R28 K31 [1] ; [+3]
      132 MOVE                             R27 R22
      133 JUMP                             ; [+1]
      134 LOADNIL                          R27
      135 GETTABLEKS                       R30 R7 K6 ["Uid"]
      137 MOVE                             R31 R15
      138 GETUPVAL                         R32 8
      139 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      141 GETTABLEKS                       R32 R32 K7 ["AssetType"]
      143 NAMECALL                         R28 R14 K33 ["getItemField"]
      145 CALL                             R28 4 1
      146 MOVE                             R9 R28
      147 GETTABLEKS                       R30 R7 K6 ["Uid"]
      149 MOVE                             R31 R15
      150 GETUPVAL                         R32 8
      151 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      153 GETTABLEKS                       R32 R32 K34 ["DisplayName"]
      155 NAMECALL                         R28 R14 K33 ["getItemField"]
      157 CALL                             R28 4 1
      158 MOVE                             R10 R28
      159 GETTABLEKS                       R30 R7 K6 ["Uid"]
      161 MOVE                             R31 R15
      162 GETUPVAL                         R32 8
      163 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      165 GETTABLEKS                       R32 R32 K35 ["AssetId"]
      167 NAMECALL                         R28 R14 K33 ["getItemField"]
      169 CALL                             R28 4 1
      170 MOVE                             R8 R28
      171 JUMPIFNOT                        R8 ; [+2]
      172 JUMPIFNOT                        R9 ; [+1]
      173 JUMPIF                           R10 ; [+2]
      174 LOADNIL                          R28
      175 RETURN                           R28 1
      176 GETTABLEKS                       R30 R7 K6 ["Uid"]
      178 MOVE                             R31 R15
      179 GETUPVAL                         R32 8
      180 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      182 GETTABLEKS                       R32 R32 K36 ["IsPackage"]
      184 NAMECALL                         R28 R14 K33 ["getItemField"]
      186 CALL                             R28 4 1
      187 MOVE                             R11 R28
      188 GETTABLEKS                       R30 R7 K6 ["Uid"]
      190 MOVE                             R31 R15
      191 GETUPVAL                         R32 8
      192 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      194 GETTABLEKS                       R32 R32 K10 ["ModerationStatus"]
      196 NAMECALL                         R28 R14 K33 ["getItemField"]
      198 CALL                             R28 4 1
      199 MOVE                             R12 R28
      200 GETUPVAL                         R28 16
      201 CALL                             R28 0 1
      202 JUMPIFNOT                        R28 ; [+12]
      203 GETTABLEKS                       R30 R7 K6 ["Uid"]
      205 MOVE                             R31 R15
      206 GETUPVAL                         R32 8
      207 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      209 GETTABLEKS                       R32 R32 K12 ["DraftStatus"]
      211 NAMECALL                         R28 R14 K33 ["getItemField"]
      213 CALL                             R28 4 1
      214 MOVE                             R13 R28
      215 GETUPVAL                         R29 17
      216 CALL                             R29 0 1
      217 JUMPIFNOT                        R29 ; [+12]
      218 GETTABLEKS                       R30 R7 K6 ["Uid"]
      220 MOVE                             R31 R15
      221 GETUPVAL                         R32 8
      222 GETTABLEKS                       R32 R32 K32 ["AssetInfoField"]
      224 GETTABLEKS                       R32 R32 K37 ["VersionNumber"]
      226 NAMECALL                         R28 R14 K33 ["getItemField"]
      228 CALL                             R28 4 1
      229 JUMP                             ; [+1]
      230 LOADNIL                          R28
      231 GETUPVAL                         R30 8
      232 GETTABLEKS                       R30 R30 K10 ["ModerationStatus"]
      234 GETTABLEKS                       R30 R30 K38 ["Rejected"]
      236 JUMPIFEQ                         R12 R30 ; [+2]
      238 LOADB                            R29 0 +1
      239 LOADB                            R29 1
      240 GETUPVAL                         R31 8
      241 GETTABLEKS                       R31 R31 K12 ["DraftStatus"]
      243 GETTABLEKS                       R31 R31 K39 ["Draft"]
      245 JUMPIFEQ                         R13 R31 ; [+2]
      247 LOADB                            R30 0 +1
      248 LOADB                            R30 1
      249 MOVE                             R31 R30
      250 JUMPIFNOT                        R31 ; [+3]
      251 GETUPVAL                         R32 17
      252 CALL                             R32 0 1
      253 NOT                              R31 R32
      254 GETUPVAL                         R32 17
      255 CALL                             R32 0 1
      256 JUMPIFNOT                        R32 ; [+13]
      257 GETTABLEKS                       R33 R0 K17 ["Size"]
      259 GETTABLEKS                       R33 R33 K18 ["X"]
      261 GETTABLEKS                       R33 R33 K19 ["Offset"]
      263 GETUPVAL                         R34 18
      264 GETTABLEKS                       R34 R34 K40 ["GridCellSizeMinForAssetVersion"]
      266 JUMPIFLE                         R34 R33 ; [+2]
      268 LOADB                            R32 0 +1
      269 LOADB                            R32 1
      270 GETUPVAL                         R34 19
      271 CALL                             R34 0 1
      272 NOT                              R33 R34
      273 JUMPIFNOT                        R33 ; [+9]
      274 GETUPVAL                         R34 20
      275 MOVE                             R35 R10
      276 CALL                             R34 1 1
      277 GETTABLEKS                       R34 R34 K18 ["X"]
      279 JUMPIFLT                         R18 R34 ; [+2]
      281 LOADB                            R33 0 +1
      282 LOADB                            R33 1
      283 GETTABLEKS                       R35 R0 K4 ["Cell"]
      285 GETTABLE                         R34 R16 R35
      286 NEWCLOSURE                       R35 P0
      287 CAPTURE                          VAL R4
      288 CAPTURE                          UPVAL U8
      289 CAPTURE                          VAL R0
      290 CAPTURE                          VAL R26
      291 GETTABLEKS                       R38 R3 K41 ["Typography"]
      293 GETTABLEKS                       R38 R38 K42 ["BodySmall"]
      295 GETTABLEKS                       R38 R38 K43 ["FontSize"]
      297 GETTABLEKS                       R39 R3 K41 ["Typography"]
      299 GETTABLEKS                       R39 R39 K42 ["BodySmall"]
      301 GETTABLEKS                       R39 R39 K44 ["LineHeight"]
      303 MUL                              R37 R38 R39
      304 MULK                             R36 R37 K20 [2]
      305 LOADN                            R38 0
      306 GETTABLEKS                       R40 R0 K17 ["Size"]
      308 GETTABLEKS                       R40 R40 K18 ["X"]
      310 GETTABLEKS                       R40 R40 K19 ["Offset"]
      312 GETTABLEKS                       R42 R3 K45 ["Padding"]
      314 GETTABLEKS                       R42 R42 K46 ["XSmall"]
      316 MULK                             R41 R42 K20 [2]
      317 SUB                              R39 R40 R41
      318 FASTCALL2                        MATH_MAX R38 R39 ; [+3]
      320 GETIMPORT                        R37 K49 [math.max]
      322 CALL                             R37 2 1
      323 GETUPVAL                         R38 11
      324 GETTABLEKS                       R38 R38 K50 ["createElement"]
      326 GETUPVAL                         R39 2
      327 GETTABLEKS                       R39 R39 K51 ["View"]
      329 DUPTABLE                         R40 K56 [{"LayoutOrder", "Size", "Position", "ref", "tag"}]
      330 GETTABLEKS                       R41 R0 K30 ["Key"]
      332 SETTABLEKS                       R41 R40 K52 ["LayoutOrder"]
      334 GETTABLEKS                       R41 R0 K17 ["Size"]
      336 SETTABLEKS                       R41 R40 K17 ["Size"]
      338 GETTABLEKS                       R41 R0 K53 ["Position"]
      340 SETTABLEKS                       R41 R40 K53 ["Position"]
      342 SETTABLEKS                       R19 R40 K54 ["ref"]
      344 NEWTABLE                         R41 4 0
      346 LOADB                            R42 1
      347 SETTABLEKS                       R42 R41 K57 ["align-x-center align-y-top padding-xsmall radius-medium"]
      349 SETTABLEKS                       R34 R41 K58 ["bg-action-soft-emphasis"]
      351 NOT                              R43 R34
      352 AND                              R42 R43 R23
      353 SETTABLEKS                       R42 R41 K15 ["bg-shift-200"]
      355 SETTABLEKS                       R25 R41 K59 ["stroke-standard stroke-position-inner stroke-system-emphasis"]
      357 SETTABLEKS                       R41 R40 K55 ["tag"]
      359 DUPTABLE                         R41 K62 [{"InputHandler", "InsertOrImportTutorialTooltip"}]
      360 GETUPVAL                         R42 11
      361 GETTABLEKS                       R42 R42 K50 ["createElement"]
      363 LOADK                            R43 K63 ["ImageButton"]
      364 NEWTABLE                         R44 4 0
      366 GETUPVAL                         R45 11
      367 GETTABLEKS                       R45 R45 K64 ["Event"]
      369 GETTABLEKS                       R45 R45 K65 ["MouseButton2Click"]
      371 SETTABLE                         R35 R44 R45
      372 GETUPVAL                         R45 11
      373 GETTABLEKS                       R45 R45 K64 ["Event"]
      375 GETTABLEKS                       R45 R45 K66 ["MouseButton1Down"]
      377 NEWCLOSURE                       R46 P1
      378 CAPTURE                          VAL R4
      379 CAPTURE                          UPVAL U8
      380 CAPTURE                          VAL R0
      381 SETTABLE                         R46 R44 R45
      382 GETUPVAL                         R45 11
      383 GETTABLEKS                       R45 R45 K64 ["Event"]
      385 GETTABLEKS                       R45 R45 K67 ["MouseButton1Up"]
      387 NEWCLOSURE                       R46 P2
      388 CAPTURE                          VAL R4
      389 CAPTURE                          UPVAL U8
      390 CAPTURE                          VAL R0
      391 SETTABLE                         R46 R44 R45
      392 GETUPVAL                         R45 11
      393 GETTABLEKS                       R45 R45 K68 ["Tag"]
      395 LOADK                            R46 K69 ["gui-object-defaults size-full col gap-xsmall data-testid=item-cell-input"]
      396 SETTABLE                         R46 R44 R45
      397 DUPTABLE                         R45 K72 [{"ThumbnailContainer", "CellData"}]
      398 GETUPVAL                         R46 11
      399 GETTABLEKS                       R46 R46 K50 ["createElement"]
      401 GETUPVAL                         R47 2
      402 GETTABLEKS                       R47 R47 K51 ["View"]
      404 DUPTABLE                         R48 K75 [{["LayoutOrder"], ["Size"], ["ref"], ["tag"], ["testId"] = "grid-thumbnail-container"}]
      405 NAMECALL                         R49 R1 K76 ["getNextOrder"]
      407 CALL                             R49 1 1
      408 SETTABLEKS                       R49 R48 K52 ["LayoutOrder"]
      410 GETIMPORT                        R49 K79 [UDim2.fromOffset]
      412 MOVE                             R50 R37
      413 MOVE                             R51 R37
      414 CALL                             R49 2 1
      415 SETTABLEKS                       R49 R48 K17 ["Size"]
      417 SETTABLEKS                       R20 R48 K54 ["ref"]
      419 LOADK                            R49 K80 ["radius-small %*"]
      420 MOVE                             R51 R17
      421 NAMECALL                         R49 R49 K81 ["format"]
      423 CALL                             R49 2 1
      424 SETTABLEKS                       R49 R48 K55 ["tag"]
      426 DUPTABLE                         R49 K86 [{"Thumbnail", "PackageLinkIcon", "AssetStatus", "AudioOverlay"}]
      427 GETUPVAL                         R50 11
      428 GETTABLEKS                       R50 R50 K50 ["createElement"]
      430 GETUPVAL                         R51 21
      431 DUPTABLE                         R52 K87 [{"AssetId", "AssetType"}]
      432 SETTABLEKS                       R8 R52 K35 ["AssetId"]
      434 SETTABLEKS                       R9 R52 K7 ["AssetType"]
      436 CALL                             R50 2 1
      437 SETTABLEKS                       R50 R49 K82 ["Thumbnail"]
      439 JUMPIFNOT                        R11 ; [+7]
      440 GETUPVAL                         R50 11
      441 GETTABLEKS                       R50 R50 K50 ["createElement"]
      443 GETUPVAL                         R51 22
      444 DUPTABLE                         R52 K90 [{["IsGrid"] = True}]
      445 CALL                             R50 2 1
      446 JUMP                             ; [+1]
      447 LOADNIL                          R50
      448 SETTABLEKS                       R50 R49 K83 ["PackageLinkIcon"]
      450 JUMPIF                           R29 ; [+1]
      451 JUMPIFNOT                        R31 ; [+15]
      452 GETUPVAL                         R50 11
      453 GETTABLEKS                       R50 R50 K50 ["createElement"]
      455 GETUPVAL                         R51 23
      456 DUPTABLE                         R52 K94 [{["AssetId"], ["AssetPath"], ["IsModerated"], ["IsDraft"], ["IsGrid"] = True}]
      457 SETTABLEKS                       R8 R52 K35 ["AssetId"]
      459 SETTABLEKS                       R15 R52 K91 ["AssetPath"]
      461 SETTABLEKS                       R29 R52 K92 ["IsModerated"]
      463 SETTABLEKS                       R31 R52 K93 ["IsDraft"]
      465 CALL                             R50 2 1
      466 JUMP                             ; [+1]
      467 LOADNIL                          R50
      468 SETTABLEKS                       R50 R49 K84 ["AssetStatus"]
      470 GETUPVAL                         R51 24
      471 MOVE                             R52 R9
      472 MOVE                             R53 R12
      473 CALL                             R51 2 1
      474 JUMPIFNOT                        R51 ; [+13]
      475 GETUPVAL                         R50 11
      476 GETTABLEKS                       R50 R50 K50 ["createElement"]
      478 GETUPVAL                         R51 25
      479 DUPTABLE                         R52 K97 [{"AssetId", "IsHovered", "OnRightClick"}]
      480 SETTABLEKS                       R8 R52 K35 ["AssetId"]
      482 SETTABLEKS                       R24 R52 K95 ["IsHovered"]
      484 SETTABLEKS                       R35 R52 K96 ["OnRightClick"]
      486 CALL                             R50 2 1
      487 JUMP                             ; [+1]
      488 LOADNIL                          R50
      489 SETTABLEKS                       R50 R49 K85 ["AudioOverlay"]
      491 CALL                             R46 3 1
      492 SETTABLEKS                       R46 R45 K70 ["ThumbnailContainer"]
      494 GETUPVAL                         R46 11
      495 GETTABLEKS                       R46 R46 K50 ["createElement"]
      497 GETUPVAL                         R47 2
      498 GETTABLEKS                       R47 R47 K51 ["View"]
      500 DUPTABLE                         R48 K99 [{["LayoutOrder"], ["Size"], ["tag"] = "col align-x-left"}]
      501 NAMECALL                         R49 R1 K76 ["getNextOrder"]
      503 CALL                             R49 1 1
      504 SETTABLEKS                       R49 R48 K52 ["LayoutOrder"]
      506 GETIMPORT                        R49 K100 [UDim2.new]
      508 LOADN                            R50 1
      509 LOADN                            R51 0
      510 LOADN                            R52 0
      511 GETTABLEKS                       R54 R3 K41 ["Typography"]
      513 GETTABLEKS                       R54 R54 K101 ["CaptionSmall"]
      515 GETTABLEKS                       R54 R54 K43 ["FontSize"]
      517 ADD                              R53 R36 R54
      518 CALL                             R49 4 1
      519 SETTABLEKS                       R49 R48 K17 ["Size"]
      521 DUPTABLE                         R49 K104 [{"NameTag", "TypeTag"}]
      522 JUMPIFNOT                        R6 ; [+24]
      523 GETUPVAL                         R50 11
      524 GETTABLEKS                       R50 R50 K50 ["createElement"]
      526 GETUPVAL                         R51 26
      527 DUPTABLE                         R52 K108 [{"LayoutOrder", "InitialText", "ItemType", "ItemPath", "Size"}]
      528 NAMECALL                         R53 R1 K76 ["getNextOrder"]
      530 CALL                             R53 1 1
      531 SETTABLEKS                       R53 R52 K52 ["LayoutOrder"]
      533 SETTABLEKS                       R10 R52 K105 ["InitialText"]
      535 SETTABLEKS                       R9 R52 K106 ["ItemType"]
      537 GETTABLEKS                       R53 R0 K4 ["Cell"]
      539 SETTABLEKS                       R53 R52 K107 ["ItemPath"]
      541 GETTABLEKS                       R53 R0 K17 ["Size"]
      543 SETTABLEKS                       R53 R52 K17 ["Size"]
      545 CALL                             R50 2 1
      546 JUMP                             ; [+70]
      547 JUMPIFNOT                        R33 ; [+36]
      548 GETUPVAL                         R50 11
      549 GETTABLEKS                       R50 R50 K50 ["createElement"]
      551 GETUPVAL                         R51 27
      552 DUPTABLE                         R52 K114 [{"LayoutOrder", "Name", "NameLabelHeight", "Font", "FontSize", "SetAnchorInstance", "TextHorizontalSize"}]
      553 NAMECALL                         R53 R1 K76 ["getNextOrder"]
      555 CALL                             R53 1 1
      556 SETTABLEKS                       R53 R52 K52 ["LayoutOrder"]
      558 SETTABLEKS                       R10 R52 K109 ["Name"]
      560 SETTABLEKS                       R36 R52 K110 ["NameLabelHeight"]
      562 GETTABLEKS                       R53 R3 K41 ["Typography"]
      564 GETTABLEKS                       R53 R53 K42 ["BodySmall"]
      566 GETTABLEKS                       R53 R53 K111 ["Font"]
      568 SETTABLEKS                       R53 R52 K111 ["Font"]
      570 GETTABLEKS                       R53 R3 K41 ["Typography"]
      572 GETTABLEKS                       R53 R53 K42 ["BodySmall"]
      574 GETTABLEKS                       R53 R53 K43 ["FontSize"]
      576 SETTABLEKS                       R53 R52 K43 ["FontSize"]
      578 SETTABLEKS                       R27 R52 K112 ["SetAnchorInstance"]
      580 SETTABLEKS                       R18 R52 K113 ["TextHorizontalSize"]
      582 CALL                             R50 2 1
      583 JUMP                             ; [+33]
      584 GETUPVAL                         R50 11
      585 GETTABLEKS                       R50 R50 K50 ["createElement"]
      587 GETUPVAL                         R51 28
      588 DUPTABLE                         R52 K115 [{"LayoutOrder", "Name", "NameLabelHeight", "Font", "FontSize", "SetAnchorInstance"}]
      589 NAMECALL                         R53 R1 K76 ["getNextOrder"]
      591 CALL                             R53 1 1
      592 SETTABLEKS                       R53 R52 K52 ["LayoutOrder"]
      594 SETTABLEKS                       R10 R52 K109 ["Name"]
      596 SETTABLEKS                       R36 R52 K110 ["NameLabelHeight"]
      598 GETTABLEKS                       R53 R3 K41 ["Typography"]
      600 GETTABLEKS                       R53 R53 K42 ["BodySmall"]
      602 GETTABLEKS                       R53 R53 K111 ["Font"]
      604 SETTABLEKS                       R53 R52 K111 ["Font"]
      606 GETTABLEKS                       R53 R3 K41 ["Typography"]
      608 GETTABLEKS                       R53 R53 K42 ["BodySmall"]
      610 GETTABLEKS                       R53 R53 K43 ["FontSize"]
      612 SETTABLEKS                       R53 R52 K43 ["FontSize"]
      614 SETTABLEKS                       R27 R52 K112 ["SetAnchorInstance"]
      616 CALL                             R50 2 1
      617 SETTABLEKS                       R50 R49 K102 ["NameTag"]
      619 GETUPVAL                         R51 17
      620 CALL                             R51 0 1
      621 JUMPIFNOT                        R51 ; [+47]
      622 GETUPVAL                         R50 11
      623 GETTABLEKS                       R50 R50 K50 ["createElement"]
      625 GETUPVAL                         R51 2
      626 GETTABLEKS                       R51 R51 K51 ["View"]
      628 DUPTABLE                         R52 K117 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y"}]
      629 NAMECALL                         R53 R1 K76 ["getNextOrder"]
      631 CALL                             R53 1 1
      632 SETTABLEKS                       R53 R52 K52 ["LayoutOrder"]
      634 DUPTABLE                         R53 K119 [{"AssetType", "AssetVersion"}]
      635 GETUPVAL                         R54 11
      636 GETTABLEKS                       R54 R54 K50 ["createElement"]
      638 GETUPVAL                         R55 2
      639 GETTABLEKS                       R55 R55 K120 ["Text"]
      641 DUPTABLE                         R56 K122 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "shrink size-0 auto-xy text-caption-small text-truncate-end content-muted"}]
      642 LOADK                            R59 K7 ["AssetType"]
      643 MOVE                             R60 R9
      644 NAMECALL                         R57 R2 K123 ["getText"]
      646 CALL                             R57 3 1
      647 SETTABLEKS                       R57 R56 K120 ["Text"]
      649 CALL                             R54 2 1
      650 SETTABLEKS                       R54 R53 K7 ["AssetType"]
      652 JUMPIFNOT                        R32 ; [+11]
      653 GETUPVAL                         R54 11
      654 GETTABLEKS                       R54 R54 K50 ["createElement"]
      656 GETUPVAL                         R55 29
      657 DUPTABLE                         R56 K124 [{["LayoutOrder"] = 2, ["VersionNumber"], ["IsDraft"], ["IsGrid"] = True}]
      658 SETTABLEKS                       R28 R56 K37 ["VersionNumber"]
      660 SETTABLEKS                       R30 R56 K93 ["IsDraft"]
      662 CALL                             R54 2 1
      663 JUMP                             ; [+1]
      664 LOADNIL                          R54
      665 SETTABLEKS                       R54 R53 K118 ["AssetVersion"]
      667 CALL                             R50 3 1
      668 JUMP                             ; [+20]
      669 GETUPVAL                         R50 11
      670 GETTABLEKS                       R50 R50 K50 ["createElement"]
      672 GETUPVAL                         R51 2
      673 GETTABLEKS                       R51 R51 K120 ["Text"]
      675 DUPTABLE                         R52 K126 [{["LayoutOrder"], ["Text"], ["tag"] = "size-0 auto-xy text-caption-small text-truncate-end content-muted"}]
      676 NAMECALL                         R53 R1 K76 ["getNextOrder"]
      678 CALL                             R53 1 1
      679 SETTABLEKS                       R53 R52 K52 ["LayoutOrder"]
      681 LOADK                            R55 K7 ["AssetType"]
      682 MOVE                             R56 R9
      683 NAMECALL                         R53 R2 K123 ["getText"]
      685 CALL                             R53 3 1
      686 SETTABLEKS                       R53 R52 K120 ["Text"]
      688 CALL                             R50 2 1
      689 SETTABLEKS                       R50 R49 K103 ["TypeTag"]
      691 CALL                             R46 3 1
      692 SETTABLEKS                       R46 R45 K71 ["CellData"]
      694 CALL                             R42 3 1
      695 SETTABLEKS                       R42 R41 K60 ["InputHandler"]
      697 GETTABLEKS                       R43 R0 K30 ["Key"]
      699 JUMPIFNOTEQKN                    R43 K31 [1] ; [+42]
      701 GETUPVAL                         R42 11
      702 GETTABLEKS                       R42 R42 K50 ["createElement"]
      704 GETUPVAL                         R43 30
      705 DUPTABLE                         R44 K132 [{"tutorialId", "stepId", "anchorInstance", "side", "align"}]
      706 GETUPVAL                         R45 8
      707 GETTABLEKS                       R45 R45 K133 ["TutorialId"]
      709 GETTABLEKS                       R45 R45 K134 ["Intro"]
      711 SETTABLEKS                       R45 R44 K127 ["tutorialId"]
      713 GETUPVAL                         R45 8
      714 GETTABLEKS                       R45 R45 K135 ["TutorialStepId"]
      716 GETTABLEKS                       R45 R45 K136 ["InsertOrImport"]
      718 SETTABLEKS                       R45 R44 K128 ["stepId"]
      720 SETTABLEKS                       R21 R44 K129 ["anchorInstance"]
      722 GETUPVAL                         R45 2
      723 GETTABLEKS                       R45 R45 K137 ["Enums"]
      725 GETTABLEKS                       R45 R45 K138 ["PopoverSide"]
      727 GETTABLEKS                       R45 R45 K139 ["Bottom"]
      729 SETTABLEKS                       R45 R44 K130 ["side"]
      731 GETUPVAL                         R45 2
      732 GETTABLEKS                       R45 R45 K137 ["Enums"]
      734 GETTABLEKS                       R45 R45 K140 ["PopoverAlign"]
      736 GETTABLEKS                       R45 R45 K141 ["Center"]
      738 SETTABLEKS                       R45 R44 K131 ["align"]
      740 CALL                             R42 2 1
      741 JUMP                             ; [+1]
      742 LOADNIL                          R42
      743 SETTABLEKS                       R42 R41 K61 ["InsertOrImportTutorialTooltip"]
      745 CALL                             R38 3 -1
      746 RETURN                           R38 -1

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
       67 GETTABLEKS                       R10 R0 K12 ["Src"]
       69 GETTABLEKS                       R10 R10 K13 ["Components"]
       71 GETTABLEKS                       R10 R10 K14 ["Shared"]
       73 GETTABLEKS                       R10 R10 K18 ["EditNameInput"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K12 ["Src"]
       80 GETTABLEKS                       R11 R11 K19 ["Controllers"]
       82 GETTABLEKS                       R11 R11 K20 ["Input"]
       84 CALL                             R10 1 1
       85 GETIMPORT                        R11 K5 [require]
       87 GETTABLEKS                       R12 R0 K12 ["Src"]
       89 GETTABLEKS                       R12 R12 K13 ["Components"]
       91 GETTABLEKS                       R12 R12 K14 ["Shared"]
       93 GETTABLEKS                       R12 R12 K21 ["ItemThumbnail"]
       95 CALL                             R11 1 1
       96 GETIMPORT                        R12 K5 [require]
       98 GETTABLEKS                       R13 R0 K12 ["Src"]
      100 GETTABLEKS                       R13 R13 K19 ["Controllers"]
      102 GETTABLEKS                       R13 R13 K22 ["ItemsController"]
      104 CALL                             R12 1 1
      105 GETIMPORT                        R13 K5 [require]
      107 GETTABLEKS                       R14 R0 K12 ["Src"]
      109 GETTABLEKS                       R14 R14 K13 ["Components"]
      111 GETTABLEKS                       R14 R14 K14 ["Shared"]
      113 GETTABLEKS                       R14 R14 K23 ["PackageLinkIcon"]
      115 CALL                             R13 1 1
      116 GETIMPORT                        R14 K5 [require]
      118 GETTABLEKS                       R15 R0 K12 ["Src"]
      120 GETTABLEKS                       R15 R15 K13 ["Components"]
      122 GETTABLEKS                       R15 R15 K14 ["Shared"]
      124 GETTABLEKS                       R15 R15 K24 ["TruncatableText"]
      126 CALL                             R14 1 1
      127 GETIMPORT                        R15 K5 [require]
      129 GETTABLEKS                       R16 R0 K12 ["Src"]
      131 GETTABLEKS                       R16 R16 K13 ["Components"]
      133 GETTABLEKS                       R16 R16 K14 ["Shared"]
      135 GETTABLEKS                       R16 R16 K25 ["TutorialTooltip"]
      137 CALL                             R15 1 1
      138 GETIMPORT                        R16 K5 [require]
      140 GETTABLEKS                       R17 R0 K12 ["Src"]
      142 GETTABLEKS                       R17 R17 K26 ["Types"]
      144 CALL                             R16 1 1
      145 GETIMPORT                        R17 K5 [require]
      147 GETTABLEKS                       R18 R0 K12 ["Src"]
      149 GETTABLEKS                       R18 R18 K27 ["Util"]
      151 GETTABLEKS                       R18 R18 K28 ["isAudioPreviewable"]
      153 CALL                             R17 1 1
      154 GETIMPORT                        R18 K5 [require]
      156 GETTABLEKS                       R19 R0 K12 ["Src"]
      158 GETTABLEKS                       R19 R19 K29 ["Hooks"]
      160 GETTABLEKS                       R19 R19 K30 ["useContextMenu"]
      162 CALL                             R18 1 1
      163 GETIMPORT                        R19 K5 [require]
      165 GETTABLEKS                       R20 R0 K12 ["Src"]
      167 GETTABLEKS                       R20 R20 K29 ["Hooks"]
      169 GETTABLEKS                       R20 R20 K31 ["useIsEditItem"]
      171 CALL                             R19 1 1
      172 GETIMPORT                        R20 K5 [require]
      174 GETTABLEKS                       R21 R0 K12 ["Src"]
      176 GETTABLEKS                       R21 R21 K29 ["Hooks"]
      178 GETTABLEKS                       R21 R21 K32 ["useItemChangeSubscription"]
      180 CALL                             R20 1 1
      181 GETIMPORT                        R21 K5 [require]
      183 GETTABLEKS                       R22 R0 K12 ["Src"]
      185 GETTABLEKS                       R22 R22 K29 ["Hooks"]
      187 GETTABLEKS                       R22 R22 K33 ["useItemDragHovered"]
      189 CALL                             R21 1 1
      190 GETIMPORT                        R22 K5 [require]
      192 GETTABLEKS                       R23 R0 K12 ["Src"]
      194 GETTABLEKS                       R23 R23 K29 ["Hooks"]
      196 GETTABLEKS                       R23 R23 K34 ["useItemHovered"]
      198 CALL                             R22 1 1
      199 GETIMPORT                        R23 K5 [require]
      201 GETTABLEKS                       R24 R0 K12 ["Src"]
      203 GETTABLEKS                       R24 R24 K29 ["Hooks"]
      205 GETTABLEKS                       R24 R24 K35 ["useItemSelection"]
      207 CALL                             R23 1 1
      208 GETTABLEKS                       R24 R2 K27 ["Util"]
      210 GETTABLEKS                       R24 R24 K36 ["LayoutOrderIterator"]
      212 GETTABLEKS                       R25 R2 K27 ["Util"]
      214 GETTABLEKS                       R25 R25 K37 ["GetTextSize"]
      216 GETIMPORT                        R26 K5 [require]
      218 GETTABLEKS                       R27 R0 K12 ["Src"]
      220 GETTABLEKS                       R27 R27 K38 ["Resources"]
      222 GETTABLEKS                       R27 R27 K39 ["StyleConstants"]
      224 CALL                             R26 1 1
      225 GETIMPORT                        R27 K5 [require]
      227 GETTABLEKS                       R28 R0 K12 ["Src"]
      229 GETTABLEKS                       R28 R28 K40 ["Flags"]
      231 GETTABLEKS                       R28 R28 K41 ["getFFlagAmrAvoidCommitStateUpdates"]
      233 CALL                             R27 1 1
      234 GETIMPORT                        R28 K5 [require]
      236 GETTABLEKS                       R29 R0 K12 ["Src"]
      238 GETTABLEKS                       R29 R29 K40 ["Flags"]
      240 GETTABLEKS                       R29 R29 K42 ["getFFlagAmrEnableDraftStatus"]
      242 CALL                             R28 1 1
      243 GETIMPORT                        R29 K5 [require]
      245 GETTABLEKS                       R30 R0 K12 ["Src"]
      247 GETTABLEKS                       R30 R30 K40 ["Flags"]
      249 GETTABLEKS                       R30 R30 K43 ["getFFlagAmrMemoizeBrowserItems"]
      251 CALL                             R29 1 1
      252 GETIMPORT                        R30 K5 [require]
      254 GETTABLEKS                       R31 R0 K12 ["Src"]
      256 GETTABLEKS                       R31 R31 K40 ["Flags"]
      258 GETTABLEKS                       R31 R31 K44 ["getFFlagAmrTextFitsTruncationTooltips"]
      260 CALL                             R30 1 1
      261 GETIMPORT                        R31 K5 [require]
      263 GETTABLEKS                       R32 R0 K12 ["Src"]
      265 GETTABLEKS                       R32 R32 K40 ["Flags"]
      267 GETTABLEKS                       R32 R32 K45 ["getFFlagAmrUseNewDraftStatus"]
      269 CALL                             R31 1 1
      270 GETIMPORT                        R32 K5 [require]
      272 GETTABLEKS                       R33 R0 K12 ["Src"]
      274 GETTABLEKS                       R33 R33 K38 ["Resources"]
      276 GETTABLEKS                       R33 R33 K46 ["PluginStyles"]
      278 CALL                             R32 1 1
      279 DUPCLOSURE                       R33 K47 [PROTO_0]
      280 CAPTURE                          VAL R30
      281 CAPTURE                          VAL R14
      282 CAPTURE                          VAL R1
      283 CAPTURE                          VAL R3
      284 DUPCLOSURE                       R34 K48 [PROTO_1]
      285 CAPTURE                          VAL R3
      286 CAPTURE                          VAL R1
      287 CAPTURE                          VAL R33
      288 DUPCLOSURE                       R35 K49 [PROTO_5]
      289 CAPTURE                          VAL R24
      290 CAPTURE                          VAL R5
      291 CAPTURE                          VAL R1
      292 CAPTURE                          VAL R10
      293 CAPTURE                          VAL R12
      294 CAPTURE                          VAL R19
      295 CAPTURE                          VAL R29
      296 CAPTURE                          VAL R20
      297 CAPTURE                          VAL R16
      298 CAPTURE                          VAL R23
      299 CAPTURE                          VAL R32
      300 CAPTURE                          VAL R3
      301 CAPTURE                          VAL R22
      302 CAPTURE                          VAL R21
      303 CAPTURE                          VAL R18
      304 CAPTURE                          VAL R27
      305 CAPTURE                          VAL R28
      306 CAPTURE                          VAL R31
      307 CAPTURE                          VAL R26
      308 CAPTURE                          VAL R30
      309 CAPTURE                          VAL R25
      310 CAPTURE                          VAL R11
      311 CAPTURE                          VAL R13
      312 CAPTURE                          VAL R6
      313 CAPTURE                          VAL R17
      314 CAPTURE                          VAL R8
      315 CAPTURE                          VAL R9
      316 CAPTURE                          VAL R34
      317 CAPTURE                          VAL R33
      318 CAPTURE                          VAL R7
      319 CAPTURE                          VAL R15
      320 MOVE                             R37 R29
      321 CALL                             R37 0 1
      322 JUMPIFNOT                        R37 ; [+5]
      323 GETTABLEKS                       R36 R3 K50 ["memo"]
      325 MOVE                             R37 R35
      326 CALL                             R36 1 1
      327 RETURN                           R36 1
      328 MOVE                             R36 R35
      329 RETURN                           R36 1
