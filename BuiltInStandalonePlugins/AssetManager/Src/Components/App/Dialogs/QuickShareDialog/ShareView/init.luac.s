PROTO_0:
        0 MOVE                             R2 R1
        1 LOADB                            R3 1
        2 RETURN                           R2 2

PROTO_1:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 NOT                              R2 R3
        3 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+4]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["AssetIds"]
        6 RETURN                           R0 1
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["collect"]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K2 ["ErrorAssetIds"]
       13 DUPCLOSURE                       R2 K3 [PROTO_0]
       14 CALL                             R0 2 1
       15 GETUPVAL                         R1 2
       16 GETTABLEKS                       R1 R1 K4 ["filter"]
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K0 ["AssetIds"]
       21 NEWCLOSURE                       R3 P1
       22 CAPTURE                          VAL R0
       23 CALL                             R1 2 -1
       24 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["values"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["omit"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["AssetIdPaths"]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K3 ["ErrorAssetIds"]
       12 CALL                             R1 2 -1
       13 CALL                             R0 -1 1
       14 GETUPVAL                         R1 2
       15 MOVE                             R3 R0
       16 NAMECALL                         R1 R1 K4 ["getAssetTypes"]
       18 CALL                             R1 2 1
       19 GETUPVAL                         R3 3
       20 GETTABLEKS                       R3 R3 K5 ["Model"]
       22 GETTABLE                         R2 R1 R3
       23 GETUPVAL                         R4 0
       24 GETTABLEKS                       R4 R4 K6 ["count"]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K1 ["omit"]
       29 MOVE                             R6 R1
       30 NEWTABLE                         R7 0 1
       32 GETUPVAL                         R8 3
       33 GETTABLEKS                       R8 R8 K5 ["Model"]
       35 SETLIST                          R7 R8 1 [1]
       37 CALL                             R5 2 -1
       38 CALL                             R4 -1 1
       39 LOADN                            R5 0
       40 JUMPIFLT                         R5 R4 ; [+2]
       42 LOADB                            R3 0 +1
       43 LOADB                            R3 1
       44 RETURN                           R2 2

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["assetId"]
        3 LOADB                            R4 1
        4 SETTABLE                         R4 R2 R3
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["forEach"]
        3 MOVE                             R3 R0
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          UPVAL U1
        6 CALL                             R2 2 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["Id"]
        2 RETURN                           R1 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["Subject"]
        2 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 LOADB                            R3 0
        2 CALL                             R2 1 0
        3 NEWTABLE                         R2 0 0
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["forEach"]
        8 MOVE                             R4 R1
        9 NEWCLOSURE                       R5 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R2
       12 CALL                             R3 2 0
       13 NOT                              R3 R0
       14 JUMPIFNOT                        R3 ; [+9]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K1 ["count"]
       18 MOVE                             R5 R1
       19 CALL                             R4 1 1
       20 JUMPIFEQKN                       R4 K2 [0] ; [+2]
       22 LOADB                            R3 0 +1
       23 LOADB                            R3 1
       24 JUMPIF                           R3 ; [+46]
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K3 ["map"]
       28 GETUPVAL                         R5 2
       29 DUPCLOSURE                       R6 K4 [PROTO_6]
       30 CALL                             R4 2 1
       31 GETUPVAL                         R5 1
       32 GETTABLEKS                       R5 R5 K3 ["map"]
       34 GETUPVAL                         R6 2
       35 DUPCLOSURE                       R7 K5 [PROTO_7]
       36 CALL                             R5 2 1
       37 GETUPVAL                         R6 3
       38 GETTABLEKS                       R6 R6 K6 ["sendShareEvent"]
       40 DUPTABLE                         R7 K11 [{"shareType", "shareTargetIds", "shareTargetTypes", "assetIds"}]
       41 GETUPVAL                         R8 3
       42 GETTABLEKS                       R8 R8 K12 ["Types"]
       44 GETTABLEKS                       R8 R8 K13 ["ShareType"]
       46 GETTABLEKS                       R8 R8 K14 ["Collaborator"]
       48 SETTABLEKS                       R8 R7 K7 ["shareType"]
       50 SETTABLEKS                       R4 R7 K8 ["shareTargetIds"]
       52 SETTABLEKS                       R5 R7 K9 ["shareTargetTypes"]
       54 GETUPVAL                         R8 4
       55 SETTABLEKS                       R8 R7 K10 ["assetIds"]
       57 DUPTABLE                         R8 K19 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
       58 GETUPVAL                         R9 5
       59 SETTABLEKS                       R9 R8 K15 ["ExplorerController"]
       61 GETUPVAL                         R9 6
       62 SETTABLEKS                       R9 R8 K16 ["LayoutController"]
       64 GETUPVAL                         R9 7
       65 SETTABLEKS                       R9 R8 K17 ["ItemsController"]
       67 GETUPVAL                         R9 8
       68 SETTABLEKS                       R9 R8 K18 ["SearchController"]
       70 CALL                             R6 2 0
       71 GETUPVAL                         R4 9
       72 GETTABLEKS                       R4 R4 K20 ["OnDone"]
       74 JUMPIFNOT                        R3 ; [+2]
       75 LOADN                            R5 0
       76 JUMP                             ; [+2]
       77 GETUPVAL                         R6 4
       78 LENGTH                           R5 R6
       79 GETUPVAL                         R6 1
       80 GETTABLEKS                       R6 R6 K21 ["keys"]
       82 MOVE                             R7 R2
       83 CALL                             R6 1 -1
       84 CALL                             R4 -1 0
       85 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["append"]
        3 GETIMPORT                        R1 K3 [table.clone]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K4 ["Selection"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K4 ["Selection"]
       12 CALL                             R0 2 1
       13 NEWCLOSURE                       R1 P0
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U6
       20 CAPTURE                          UPVAL U7
       21 CAPTURE                          UPVAL U8
       22 CAPTURE                          UPVAL U9
       23 CAPTURE                          UPVAL U10
       24 GETUPVAL                         R2 11
       25 GETUPVAL                         R3 12
       26 GETUPVAL                         R4 8
       27 GETUPVAL                         R5 5
       28 MOVE                             R6 R0
       29 MOVE                             R7 R1
       30 CALL                             R2 5 0
       31 GETUPVAL                         R2 3
       32 LOADB                            R3 1
       33 CALL                             R2 1 0
       34 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_11:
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
       21 GETTABLEKS                       R6 R6 K0 ["use"]
       23 CALL                             R6 0 1
       24 GETUPVAL                         R7 6
       25 GETTABLEKS                       R7 R7 K1 ["useMemo"]
       27 NEWCLOSURE                       R8 P0
       28 CAPTURE                          UPVAL U7
       29 CAPTURE                          VAL R0
       30 CAPTURE                          UPVAL U8
       31 NEWTABLE                         R9 0 1
       33 GETTABLEKS                       R10 R0 K2 ["ErrorAssetIds"]
       35 SETLIST                          R9 R10 1 [1]
       37 CALL                             R7 2 1
       38 GETUPVAL                         R8 6
       39 GETTABLEKS                       R8 R8 K1 ["useMemo"]
       41 NEWCLOSURE                       R9 P1
       42 CAPTURE                          UPVAL U8
       43 CAPTURE                          VAL R0
       44 CAPTURE                          VAL R4
       45 CAPTURE                          UPVAL U9
       46 NEWTABLE                         R10 0 2
       48 MOVE                             R11 R7
       49 GETTABLEKS                       R12 R0 K2 ["ErrorAssetIds"]
       51 SETLIST                          R10 R11 2 [1]
       53 CALL                             R8 2 2
       54 GETTABLEKS                       R11 R0 K3 ["TestExperiences"]
       56 JUMPIFNOT                        R11 ; [+2]
       57 LOADN                            R10 2
       58 JUMP                             ; [+1]
       59 LOADN                            R10 1
       60 GETUPVAL                         R11 6
       61 GETTABLEKS                       R11 R11 K4 ["useState"]
       63 MOVE                             R12 R10
       64 CALL                             R11 1 2
       65 GETUPVAL                         R13 10
       66 CALL                             R13 0 2
       67 LOADB                            R15 1
       68 GETTABLEKS                       R17 R13 K5 ["Selection"]
       70 LENGTH                           R16 R17
       71 LOADN                            R17 0
       72 JUMPIFLT                         R17 R16 ; [+9]
       74 GETTABLEKS                       R17 R14 K5 ["Selection"]
       76 LENGTH                           R16 R17
       77 LOADN                            R17 0
       78 JUMPIFLT                         R17 R16 ; [+2]
       80 LOADB                            R15 0 +1
       81 LOADB                            R15 1
       82 LOADN                            R17 0
       83 GETTABLEKS                       R21 R13 K5 ["Selection"]
       85 LENGTH                           R20 R21
       86 GETTABLEKS                       R22 R14 K5 ["Selection"]
       88 LENGTH                           R21 R22
       89 ADD                              R19 R20 R21
       90 SUBRK                            R18 K6 [10] R19
       91 FASTCALL2                        MATH_MAX R17 R18 ; [+3]
       93 GETIMPORT                        R16 K9 [math.max]
       95 CALL                             R16 2 1
       96 GETUPVAL                         R17 6
       97 GETTABLEKS                       R17 R17 K4 ["useState"]
       99 LOADB                            R18 0
      100 CALL                             R17 1 2
      101 NEWCLOSURE                       R19 P2
      102 CAPTURE                          UPVAL U8
      103 CAPTURE                          VAL R13
      104 CAPTURE                          VAL R14
      105 CAPTURE                          VAL R18
      106 CAPTURE                          UPVAL U11
      107 CAPTURE                          VAL R7
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R5
      110 CAPTURE                          VAL R4
      111 CAPTURE                          VAL R6
      112 CAPTURE                          VAL R0
      113 CAPTURE                          UPVAL U12
      114 CAPTURE                          VAL R1
      115 GETUPVAL                         R20 13
      116 GETTABLEKS                       R20 R20 K10 ["new"]
      118 CALL                             R20 0 1
      119 GETUPVAL                         R21 6
      120 GETTABLEKS                       R21 R21 K11 ["createElement"]
      122 GETUPVAL                         R22 14
      123 GETTABLEKS                       R22 R22 K12 ["View"]
      125 DUPTABLE                         R23 K15 [{["tag"] = "col gap-medium size-full padding-medium"}]
      126 DUPTABLE                         R24 K21 [{"WarningBanner", "Header", "TabButtons", "TabContent", "Footer"}]
      127 GETUPVAL                         R26 7
      128 CALL                             R26 0 1
      129 JUMPIF                           R26 ; [+22]
      130 GETTABLEKS                       R27 R0 K2 ["ErrorAssetIds"]
      132 LENGTH                           R26 R27
      133 LOADN                            R27 0
      134 JUMPIFNOTLT                      R27 R26 ; [+17]
      136 GETUPVAL                         R25 6
      137 GETTABLEKS                       R25 R25 K11 ["createElement"]
      139 GETUPVAL                         R26 15
      140 DUPTABLE                         R27 K24 [{"LayoutOrder", "OnViewErrors"}]
      141 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      143 CALL                             R28 1 1
      144 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      146 GETTABLEKS                       R28 R0 K23 ["OnViewErrors"]
      148 SETTABLEKS                       R28 R27 K23 ["OnViewErrors"]
      150 CALL                             R25 2 1
      151 JUMP                             ; [+1]
      152 LOADNIL                          R25
      153 SETTABLEKS                       R25 R24 K16 ["WarningBanner"]
      155 GETUPVAL                         R25 6
      156 GETTABLEKS                       R25 R25 K11 ["createElement"]
      158 GETUPVAL                         R26 14
      159 GETTABLEKS                       R26 R26 K12 ["View"]
      161 DUPTABLE                         R27 K27 [{["LayoutOrder"], ["tag"] = "col gap-xsmall size-full-0 auto-y"}]
      162 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      164 CALL                             R28 1 1
      165 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      167 DUPTABLE                         R28 K30 [{"Title", "Description"}]
      168 GETUPVAL                         R29 6
      169 GETTABLEKS                       R29 R29 K11 ["createElement"]
      171 GETUPVAL                         R30 14
      172 GETTABLEKS                       R30 R30 K31 ["Text"]
      174 DUPTABLE                         R31 K36 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "size-full-0 auto-y text-title-medium text-align-x-left text-align-y-top", ["testId"] = "shareview-title"}]
      175 LOADK                            R34 K37 ["QuickShare"]
      176 LENGTH                           R36 R7
      177 JUMPIFNOTEQKN                    R36 K32 [1] ; [+3]
      179 LOADK                            R35 K38 ["SharingOne"]
      180 JUMP                             ; [+1]
      181 LOADK                            R35 K39 ["SharingMultiple"]
      182 DUPTABLE                         R36 K41 [{"count"}]
      183 LENGTH                           R38 R7
      184 FASTCALL1                        TOSTRING R38 ; [+2]
      185 GETIMPORT                        R37 K43 [tostring]
      187 CALL                             R37 1 1
      188 SETTABLEKS                       R37 R36 K40 ["count"]
      190 NAMECALL                         R32 R2 K44 ["getText"]
      192 CALL                             R32 4 1
      193 SETTABLEKS                       R32 R31 K31 ["Text"]
      195 CALL                             R29 2 1
      196 SETTABLEKS                       R29 R28 K28 ["Title"]
      198 GETUPVAL                         R29 6
      199 GETTABLEKS                       R29 R29 K11 ["createElement"]
      201 GETUPVAL                         R30 14
      202 GETTABLEKS                       R30 R30 K31 ["Text"]
      204 DUPTABLE                         R31 K47 [{["LayoutOrder"] = 2, ["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-align-x-left"}]
      205 LOADK                            R34 K37 ["QuickShare"]
      206 LOADK                            R35 K48 ["DialogDescription"]
      207 NAMECALL                         R32 R2 K44 ["getText"]
      209 CALL                             R32 3 1
      210 SETTABLEKS                       R32 R31 K31 ["Text"]
      212 CALL                             R29 2 1
      213 SETTABLEKS                       R29 R28 K29 ["Description"]
      215 CALL                             R25 3 1
      216 SETTABLEKS                       R25 R24 K17 ["Header"]
      218 GETUPVAL                         R25 6
      219 GETTABLEKS                       R25 R25 K11 ["createElement"]
      221 GETUPVAL                         R26 14
      222 GETTABLEKS                       R26 R26 K12 ["View"]
      224 DUPTABLE                         R27 K50 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y"}]
      225 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      227 CALL                             R28 1 1
      228 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      230 GETUPVAL                         R28 6
      231 GETTABLEKS                       R28 R28 K11 ["createElement"]
      233 GETUPVAL                         R29 14
      234 GETTABLEKS                       R29 R29 K51 ["Tabs"]
      236 DUPTABLE                         R30 K59 [{["activeTabId"], ["onActivated"], ["tabs"], ["defaultActiveTabId"], ["size"], ["fillBehavior"], ["testId"] = "quickshare-tabs"}]
      237 SETTABLEKS                       R11 R30 K52 ["activeTabId"]
      239 SETTABLEKS                       R12 R30 K53 ["onActivated"]
      241 NEWTABLE                         R31 0 2
      243 DUPTABLE                         R32 K62 [{["id"] = 1, ["text"]}]
      244 LOADK                            R35 K37 ["QuickShare"]
      245 LOADK                            R36 K63 ["CollaboratorsTab"]
      246 NAMECALL                         R33 R2 K44 ["getText"]
      248 CALL                             R33 3 1
      249 SETTABLEKS                       R33 R32 K61 ["text"]
      251 DUPTABLE                         R33 K64 [{["id"] = 2, ["text"]}]
      252 LOADK                            R36 K37 ["QuickShare"]
      253 LOADK                            R37 K65 ["ExperiencesTab"]
      254 NAMECALL                         R34 R2 K44 ["getText"]
      256 CALL                             R34 3 1
      257 SETTABLEKS                       R34 R33 K61 ["text"]
      259 SETLIST                          R31 R32 2 [1]
      261 SETTABLEKS                       R31 R30 K54 ["tabs"]
      263 SETTABLEKS                       R10 R30 K55 ["defaultActiveTabId"]
      265 GETUPVAL                         R31 14
      266 GETTABLEKS                       R31 R31 K66 ["Enums"]
      268 GETTABLEKS                       R31 R31 K67 ["InputSize"]
      270 GETTABLEKS                       R31 R31 K68 ["Small"]
      272 SETTABLEKS                       R31 R30 K56 ["size"]
      274 GETUPVAL                         R31 14
      275 GETTABLEKS                       R31 R31 K66 ["Enums"]
      277 GETTABLEKS                       R31 R31 K69 ["FillBehavior"]
      279 GETTABLEKS                       R31 R31 K70 ["Fill"]
      281 SETTABLEKS                       R31 R30 K57 ["fillBehavior"]
      283 CALL                             R28 2 -1
      284 CALL                             R25 -1 1
      285 SETTABLEKS                       R25 R24 K18 ["TabButtons"]
      287 GETUPVAL                         R25 6
      288 GETTABLEKS                       R25 R25 K11 ["createElement"]
      290 GETUPVAL                         R26 14
      291 GETTABLEKS                       R26 R26 K12 ["View"]
      293 DUPTABLE                         R27 K72 [{["LayoutOrder"], ["tag"] = "fill size-full-0"}]
      294 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      296 CALL                             R28 1 1
      297 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      299 NEWTABLE                         R28 0 1
      301 JUMPIFNOTEQKN                    R11 K32 [1] ; [+38]
      303 GETUPVAL                         R29 6
      304 GETTABLEKS                       R29 R29 K11 ["createElement"]
      306 GETUPVAL                         R30 16
      307 DUPTABLE                         R31 K77 [{"MaxCount", "CanAddEditors", "HasNonEditTypes", "HasPermissionErrors", "OnViewErrors"}]
      308 SETTABLEKS                       R16 R31 K73 ["MaxCount"]
      310 SETTABLEKS                       R8 R31 K74 ["CanAddEditors"]
      312 SETTABLEKS                       R9 R31 K75 ["HasNonEditTypes"]
      314 GETUPVAL                         R33 7
      315 CALL                             R33 0 1
      316 JUMPIFNOT                        R33 ; [+9]
      317 GETTABLEKS                       R34 R0 K2 ["ErrorAssetIds"]
      319 LENGTH                           R33 R34
      320 LOADN                            R34 0
      321 JUMPIFLT                         R34 R33 ; [+2]
      323 LOADB                            R32 0 +1
      324 LOADB                            R32 1
      325 JUMP                             ; [+1]
      326 LOADNIL                          R32
      327 SETTABLEKS                       R32 R31 K76 ["HasPermissionErrors"]
      329 GETUPVAL                         R33 7
      330 CALL                             R33 0 1
      331 JUMPIFNOT                        R33 ; [+3]
      332 GETTABLEKS                       R32 R0 K23 ["OnViewErrors"]
      334 JUMP                             ; [+1]
      335 LOADNIL                          R32
      336 SETTABLEKS                       R32 R31 K23 ["OnViewErrors"]
      338 CALL                             R29 2 1
      339 JUMP                             ; [+8]
      340 GETUPVAL                         R29 6
      341 GETTABLEKS                       R29 R29 K11 ["createElement"]
      343 GETUPVAL                         R30 17
      344 DUPTABLE                         R31 K78 [{"MaxCount"}]
      345 SETTABLEKS                       R16 R31 K73 ["MaxCount"]
      347 CALL                             R29 2 1
      348 SETLIST                          R28 R29 1 [1]
      350 CALL                             R25 3 1
      351 SETTABLEKS                       R25 R24 K19 ["TabContent"]
      353 GETUPVAL                         R25 6
      354 GETTABLEKS                       R25 R25 K11 ["createElement"]
      356 GETUPVAL                         R26 14
      357 GETTABLEKS                       R26 R26 K12 ["View"]
      359 DUPTABLE                         R27 K80 [{["LayoutOrder"], ["tag"] = "row align-x-right gap-small size-full-0 auto-y"}]
      360 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      362 CALL                             R28 1 1
      363 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      365 DUPTABLE                         R28 K83 [{"CancelButton", "ShareButton"}]
      366 GETUPVAL                         R29 6
      367 GETTABLEKS                       R29 R29 K11 ["createElement"]
      369 GETUPVAL                         R30 14
      370 GETTABLEKS                       R30 R30 K84 ["Button"]
      372 DUPTABLE                         R31 K88 [{["LayoutOrder"] = 1, ["text"], ["isDisabled"], ["onActivated"], ["variant"], ["size"], ["testId"] = "shareview-cancel-button"}]
      373 LOADK                            R34 K37 ["QuickShare"]
      374 LOADK                            R35 K81 ["CancelButton"]
      375 NAMECALL                         R32 R2 K44 ["getText"]
      377 CALL                             R32 3 1
      378 SETTABLEKS                       R32 R31 K61 ["text"]
      380 SETTABLEKS                       R17 R31 K85 ["isDisabled"]
      382 NEWCLOSURE                       R32 P3
      383 CAPTURE                          VAL R0
      384 SETTABLEKS                       R32 R31 K53 ["onActivated"]
      386 GETUPVAL                         R32 14
      387 GETTABLEKS                       R32 R32 K66 ["Enums"]
      389 GETTABLEKS                       R32 R32 K89 ["ButtonVariant"]
      391 GETTABLEKS                       R32 R32 K90 ["Standard"]
      393 SETTABLEKS                       R32 R31 K86 ["variant"]
      395 GETUPVAL                         R32 14
      396 GETTABLEKS                       R32 R32 K66 ["Enums"]
      398 GETTABLEKS                       R32 R32 K67 ["InputSize"]
      400 GETTABLEKS                       R32 R32 K68 ["Small"]
      402 SETTABLEKS                       R32 R31 K56 ["size"]
      404 CALL                             R29 2 1
      405 SETTABLEKS                       R29 R28 K81 ["CancelButton"]
      407 GETUPVAL                         R29 6
      408 GETTABLEKS                       R29 R29 K11 ["createElement"]
      410 GETUPVAL                         R30 14
      411 GETTABLEKS                       R30 R30 K84 ["Button"]
      413 DUPTABLE                         R31 K93 [{["LayoutOrder"] = 2, ["text"], ["isLoading"], ["isDisabled"], ["onActivated"], ["variant"], ["size"], ["testId"] = "shareview-share-button"}]
      414 LOADK                            R34 K37 ["QuickShare"]
      415 LOADK                            R35 K82 ["ShareButton"]
      416 NAMECALL                         R32 R2 K44 ["getText"]
      418 CALL                             R32 3 1
      419 SETTABLEKS                       R32 R31 K61 ["text"]
      421 SETTABLEKS                       R17 R31 K91 ["isLoading"]
      423 LOADB                            R32 1
      424 LENGTH                           R33 R7
      425 JUMPIFEQKN                       R33 K94 [0] ; [+2]
      427 NOT                              R32 R15
      428 SETTABLEKS                       R32 R31 K85 ["isDisabled"]
      430 SETTABLEKS                       R19 R31 K53 ["onActivated"]
      432 GETUPVAL                         R32 14
      433 GETTABLEKS                       R32 R32 K66 ["Enums"]
      435 GETTABLEKS                       R32 R32 K89 ["ButtonVariant"]
      437 GETTABLEKS                       R32 R32 K95 ["Emphasis"]
      439 SETTABLEKS                       R32 R31 K86 ["variant"]
      441 GETUPVAL                         R32 14
      442 GETTABLEKS                       R32 R32 K66 ["Enums"]
      444 GETTABLEKS                       R32 R32 K67 ["InputSize"]
      446 GETTABLEKS                       R32 R32 K68 ["Small"]
      448 SETTABLEKS                       R32 R31 K56 ["size"]
      450 CALL                             R29 2 1
      451 SETTABLEKS                       R29 R28 K82 ["ShareButton"]
      453 CALL                             R25 3 1
      454 SETTABLEKS                       R25 R24 K20 ["Footer"]
      456 CALL                             R21 3 -1
      457 RETURN                           R21 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["Dash"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["Framework"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R4 K11 ["Util"]
       37 GETTABLEKS                       R5 R5 K12 ["LayoutOrderIterator"]
       39 GETTABLEKS                       R6 R4 K13 ["ContextServices"]
       41 GETTABLEKS                       R7 R6 K14 ["Localization"]
       43 GETIMPORT                        R8 K5 [require]
       45 GETTABLEKS                       R9 R0 K15 ["Src"]
       47 GETTABLEKS                       R9 R9 K16 ["Analytics"]
       49 CALL                             R8 1 1
       50 GETIMPORT                        R9 K5 [require]
       52 GETTABLEKS                       R10 R0 K15 ["Src"]
       54 GETTABLEKS                       R10 R10 K17 ["Types"]
       56 CALL                             R9 1 1
       57 GETTABLEKS                       R10 R9 K18 ["AssetType"]
       59 GETIMPORT                        R11 K5 [require]
       61 GETTABLEKS                       R12 R0 K15 ["Src"]
       63 GETTABLEKS                       R12 R12 K19 ["Networking"]
       65 CALL                             R11 1 1
       66 GETIMPORT                        R12 K5 [require]
       68 GETTABLEKS                       R13 R0 K15 ["Src"]
       70 GETTABLEKS                       R13 R13 K20 ["Controllers"]
       72 GETTABLEKS                       R13 R13 K21 ["ExplorerController"]
       74 CALL                             R12 1 1
       75 GETIMPORT                        R13 K5 [require]
       77 GETTABLEKS                       R14 R0 K15 ["Src"]
       79 GETTABLEKS                       R14 R14 K20 ["Controllers"]
       81 GETTABLEKS                       R14 R14 K22 ["ItemsController"]
       83 CALL                             R13 1 1
       84 GETIMPORT                        R14 K5 [require]
       86 GETTABLEKS                       R15 R0 K15 ["Src"]
       88 GETTABLEKS                       R15 R15 K20 ["Controllers"]
       90 GETTABLEKS                       R15 R15 K23 ["LayoutController"]
       92 CALL                             R14 1 1
       93 GETIMPORT                        R15 K5 [require]
       95 GETTABLEKS                       R16 R0 K15 ["Src"]
       97 GETTABLEKS                       R16 R16 K20 ["Controllers"]
       99 GETTABLEKS                       R16 R16 K24 ["SearchController"]
      101 CALL                             R15 1 1
      102 GETIMPORT                        R16 K5 [require]
      104 GETIMPORT                        R17 K1 [script]
      106 GETTABLEKS                       R17 R17 K25 ["CollaboratorsTab"]
      108 CALL                             R16 1 1
      109 GETIMPORT                        R17 K5 [require]
      111 GETIMPORT                        R18 K1 [script]
      113 GETTABLEKS                       R18 R18 K26 ["ExperiencesTab"]
      115 CALL                             R17 1 1
      116 GETIMPORT                        R18 K5 [require]
      118 GETIMPORT                        R19 K1 [script]
      120 GETTABLEKS                       R19 R19 K27 ["WarningBanner"]
      122 CALL                             R18 1 1
      123 GETIMPORT                        R19 K5 [require]
      125 GETTABLEKS                       R20 R0 K15 ["Src"]
      127 GETTABLEKS                       R20 R20 K28 ["Flags"]
      129 GETTABLEKS                       R20 R20 K29 ["getFFlagAmrShareUseOnlyAssets"]
      131 CALL                             R19 1 1
      132 GETIMPORT                        R20 K5 [require]
      134 GETTABLEKS                       R21 R0 K15 ["Src"]
      136 GETTABLEKS                       R21 R21 K11 ["Util"]
      138 GETTABLEKS                       R21 R21 K30 ["Dialogs"]
      140 GETTABLEKS                       R21 R21 K31 ["useQuickShareState"]
      142 CALL                             R20 1 1
      143 GETIMPORT                        R21 K5 [require]
      145 GETTABLEKS                       R22 R0 K15 ["Src"]
      147 GETTABLEKS                       R22 R22 K11 ["Util"]
      149 GETTABLEKS                       R22 R22 K32 ["grantPermissionsAsync"]
      151 CALL                             R21 1 1
      152 DUPTABLE                         R22 K37 [{["Collaborators"] = 1, ["Experiences"] = 2}]
      153 DUPCLOSURE                       R23 K38 [PROTO_11]
      154 CAPTURE                          VAL R11
      155 CAPTURE                          VAL R7
      156 CAPTURE                          VAL R12
      157 CAPTURE                          VAL R13
      158 CAPTURE                          VAL R14
      159 CAPTURE                          VAL R15
      160 CAPTURE                          VAL R1
      161 CAPTURE                          VAL R19
      162 CAPTURE                          VAL R2
      163 CAPTURE                          VAL R10
      164 CAPTURE                          VAL R20
      165 CAPTURE                          VAL R8
      166 CAPTURE                          VAL R21
      167 CAPTURE                          VAL R5
      168 CAPTURE                          VAL R3
      169 CAPTURE                          VAL R18
      170 CAPTURE                          VAL R16
      171 CAPTURE                          VAL R17
      172 RETURN                           R23 1
