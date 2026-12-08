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
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 GETUPVAL                         R4 4
        5 GETUPVAL                         R5 5
        6 CALL                             R0 5 0
        7 RETURN                           R0 0

PROTO_10:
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
       25 GETUPVAL                         R3 8
       26 GETUPVAL                         R4 5
       27 GETUPVAL                         R5 10
       28 GETTABLEKS                       R5 R5 K5 ["AssetIdPaths"]
       30 NEWCLOSURE                       R6 P1
       31 CAPTURE                          UPVAL U12
       32 CAPTURE                          UPVAL U13
       33 CAPTURE                          UPVAL U8
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          VAL R0
       36 CAPTURE                          VAL R1
       37 CALL                             R2 4 0
       38 GETUPVAL                         R2 3
       39 LOADB                            R3 1
       40 CALL                             R2 1 0
       41 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_12:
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
      114 CAPTURE                          UPVAL U13
      115 CAPTURE                          VAL R1
      116 GETUPVAL                         R20 14
      117 GETTABLEKS                       R20 R20 K10 ["new"]
      119 CALL                             R20 0 1
      120 GETUPVAL                         R21 6
      121 GETTABLEKS                       R21 R21 K11 ["createElement"]
      123 GETUPVAL                         R22 15
      124 GETTABLEKS                       R22 R22 K12 ["View"]
      126 DUPTABLE                         R23 K15 [{["tag"] = "col gap-medium size-full padding-medium"}]
      127 DUPTABLE                         R24 K21 [{"WarningBanner", "Header", "TabButtons", "TabContent", "Footer"}]
      128 GETUPVAL                         R26 7
      129 CALL                             R26 0 1
      130 JUMPIF                           R26 ; [+22]
      131 GETTABLEKS                       R27 R0 K2 ["ErrorAssetIds"]
      133 LENGTH                           R26 R27
      134 LOADN                            R27 0
      135 JUMPIFNOTLT                      R27 R26 ; [+17]
      137 GETUPVAL                         R25 6
      138 GETTABLEKS                       R25 R25 K11 ["createElement"]
      140 GETUPVAL                         R26 16
      141 DUPTABLE                         R27 K24 [{"LayoutOrder", "OnViewErrors"}]
      142 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      144 CALL                             R28 1 1
      145 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      147 GETTABLEKS                       R28 R0 K23 ["OnViewErrors"]
      149 SETTABLEKS                       R28 R27 K23 ["OnViewErrors"]
      151 CALL                             R25 2 1
      152 JUMP                             ; [+1]
      153 LOADNIL                          R25
      154 SETTABLEKS                       R25 R24 K16 ["WarningBanner"]
      156 GETUPVAL                         R25 6
      157 GETTABLEKS                       R25 R25 K11 ["createElement"]
      159 GETUPVAL                         R26 15
      160 GETTABLEKS                       R26 R26 K12 ["View"]
      162 DUPTABLE                         R27 K27 [{["LayoutOrder"], ["tag"] = "col gap-xsmall size-full-0 auto-y"}]
      163 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      165 CALL                             R28 1 1
      166 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      168 DUPTABLE                         R28 K30 [{"Title", "Description"}]
      169 GETUPVAL                         R29 6
      170 GETTABLEKS                       R29 R29 K11 ["createElement"]
      172 GETUPVAL                         R30 15
      173 GETTABLEKS                       R30 R30 K31 ["Text"]
      175 DUPTABLE                         R31 K36 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "size-full-0 auto-y text-title-medium text-align-x-left text-align-y-top", ["testId"] = "shareview-title"}]
      176 LOADK                            R34 K37 ["QuickShare"]
      177 LENGTH                           R36 R7
      178 JUMPIFNOTEQKN                    R36 K32 [1] ; [+3]
      180 LOADK                            R35 K38 ["SharingOne"]
      181 JUMP                             ; [+1]
      182 LOADK                            R35 K39 ["SharingMultiple"]
      183 DUPTABLE                         R36 K41 [{"count"}]
      184 LENGTH                           R38 R7
      185 FASTCALL1                        TOSTRING R38 ; [+2]
      186 GETIMPORT                        R37 K43 [tostring]
      188 CALL                             R37 1 1
      189 SETTABLEKS                       R37 R36 K40 ["count"]
      191 NAMECALL                         R32 R2 K44 ["getText"]
      193 CALL                             R32 4 1
      194 SETTABLEKS                       R32 R31 K31 ["Text"]
      196 CALL                             R29 2 1
      197 SETTABLEKS                       R29 R28 K28 ["Title"]
      199 GETUPVAL                         R29 6
      200 GETTABLEKS                       R29 R29 K11 ["createElement"]
      202 GETUPVAL                         R30 15
      203 GETTABLEKS                       R30 R30 K31 ["Text"]
      205 DUPTABLE                         R31 K47 [{["LayoutOrder"] = 2, ["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-align-x-left"}]
      206 LOADK                            R34 K37 ["QuickShare"]
      207 LOADK                            R35 K48 ["DialogDescription"]
      208 NAMECALL                         R32 R2 K44 ["getText"]
      210 CALL                             R32 3 1
      211 SETTABLEKS                       R32 R31 K31 ["Text"]
      213 CALL                             R29 2 1
      214 SETTABLEKS                       R29 R28 K29 ["Description"]
      216 CALL                             R25 3 1
      217 SETTABLEKS                       R25 R24 K17 ["Header"]
      219 GETUPVAL                         R25 6
      220 GETTABLEKS                       R25 R25 K11 ["createElement"]
      222 GETUPVAL                         R26 15
      223 GETTABLEKS                       R26 R26 K12 ["View"]
      225 DUPTABLE                         R27 K50 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y"}]
      226 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      228 CALL                             R28 1 1
      229 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      231 GETUPVAL                         R28 6
      232 GETTABLEKS                       R28 R28 K11 ["createElement"]
      234 GETUPVAL                         R29 15
      235 GETTABLEKS                       R29 R29 K51 ["Tabs"]
      237 DUPTABLE                         R30 K59 [{["activeTabId"], ["onActivated"], ["tabs"], ["defaultActiveTabId"], ["size"], ["fillBehavior"], ["testId"] = "quickshare-tabs"}]
      238 SETTABLEKS                       R11 R30 K52 ["activeTabId"]
      240 SETTABLEKS                       R12 R30 K53 ["onActivated"]
      242 NEWTABLE                         R31 0 2
      244 DUPTABLE                         R32 K62 [{["id"] = 1, ["text"]}]
      245 LOADK                            R35 K37 ["QuickShare"]
      246 LOADK                            R36 K63 ["CollaboratorsTab"]
      247 NAMECALL                         R33 R2 K44 ["getText"]
      249 CALL                             R33 3 1
      250 SETTABLEKS                       R33 R32 K61 ["text"]
      252 DUPTABLE                         R33 K64 [{["id"] = 2, ["text"]}]
      253 LOADK                            R36 K37 ["QuickShare"]
      254 LOADK                            R37 K65 ["ExperiencesTab"]
      255 NAMECALL                         R34 R2 K44 ["getText"]
      257 CALL                             R34 3 1
      258 SETTABLEKS                       R34 R33 K61 ["text"]
      260 SETLIST                          R31 R32 2 [1]
      262 SETTABLEKS                       R31 R30 K54 ["tabs"]
      264 SETTABLEKS                       R10 R30 K55 ["defaultActiveTabId"]
      266 GETUPVAL                         R31 15
      267 GETTABLEKS                       R31 R31 K66 ["Enums"]
      269 GETTABLEKS                       R31 R31 K67 ["InputSize"]
      271 GETTABLEKS                       R31 R31 K68 ["Small"]
      273 SETTABLEKS                       R31 R30 K56 ["size"]
      275 GETUPVAL                         R31 15
      276 GETTABLEKS                       R31 R31 K66 ["Enums"]
      278 GETTABLEKS                       R31 R31 K69 ["FillBehavior"]
      280 GETTABLEKS                       R31 R31 K70 ["Fill"]
      282 SETTABLEKS                       R31 R30 K57 ["fillBehavior"]
      284 CALL                             R28 2 -1
      285 CALL                             R25 -1 1
      286 SETTABLEKS                       R25 R24 K18 ["TabButtons"]
      288 GETUPVAL                         R25 6
      289 GETTABLEKS                       R25 R25 K11 ["createElement"]
      291 GETUPVAL                         R26 15
      292 GETTABLEKS                       R26 R26 K12 ["View"]
      294 DUPTABLE                         R27 K72 [{["LayoutOrder"], ["tag"] = "fill size-full-0"}]
      295 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      297 CALL                             R28 1 1
      298 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      300 NEWTABLE                         R28 0 1
      302 JUMPIFNOTEQKN                    R11 K32 [1] ; [+38]
      304 GETUPVAL                         R29 6
      305 GETTABLEKS                       R29 R29 K11 ["createElement"]
      307 GETUPVAL                         R30 17
      308 DUPTABLE                         R31 K77 [{"MaxCount", "CanAddEditors", "HasNonEditTypes", "HasPermissionErrors", "OnViewErrors"}]
      309 SETTABLEKS                       R16 R31 K73 ["MaxCount"]
      311 SETTABLEKS                       R8 R31 K74 ["CanAddEditors"]
      313 SETTABLEKS                       R9 R31 K75 ["HasNonEditTypes"]
      315 GETUPVAL                         R33 7
      316 CALL                             R33 0 1
      317 JUMPIFNOT                        R33 ; [+9]
      318 GETTABLEKS                       R34 R0 K2 ["ErrorAssetIds"]
      320 LENGTH                           R33 R34
      321 LOADN                            R34 0
      322 JUMPIFLT                         R34 R33 ; [+2]
      324 LOADB                            R32 0 +1
      325 LOADB                            R32 1
      326 JUMP                             ; [+1]
      327 LOADNIL                          R32
      328 SETTABLEKS                       R32 R31 K76 ["HasPermissionErrors"]
      330 GETUPVAL                         R33 7
      331 CALL                             R33 0 1
      332 JUMPIFNOT                        R33 ; [+3]
      333 GETTABLEKS                       R32 R0 K23 ["OnViewErrors"]
      335 JUMP                             ; [+1]
      336 LOADNIL                          R32
      337 SETTABLEKS                       R32 R31 K23 ["OnViewErrors"]
      339 CALL                             R29 2 1
      340 JUMP                             ; [+8]
      341 GETUPVAL                         R29 6
      342 GETTABLEKS                       R29 R29 K11 ["createElement"]
      344 GETUPVAL                         R30 18
      345 DUPTABLE                         R31 K78 [{"MaxCount"}]
      346 SETTABLEKS                       R16 R31 K73 ["MaxCount"]
      348 CALL                             R29 2 1
      349 SETLIST                          R28 R29 1 [1]
      351 CALL                             R25 3 1
      352 SETTABLEKS                       R25 R24 K19 ["TabContent"]
      354 GETUPVAL                         R25 6
      355 GETTABLEKS                       R25 R25 K11 ["createElement"]
      357 GETUPVAL                         R26 15
      358 GETTABLEKS                       R26 R26 K12 ["View"]
      360 DUPTABLE                         R27 K80 [{["LayoutOrder"], ["tag"] = "row align-x-right gap-small size-full-0 auto-y"}]
      361 NAMECALL                         R28 R20 K25 ["getNextOrder"]
      363 CALL                             R28 1 1
      364 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      366 DUPTABLE                         R28 K83 [{"CancelButton", "ShareButton"}]
      367 GETUPVAL                         R29 6
      368 GETTABLEKS                       R29 R29 K11 ["createElement"]
      370 GETUPVAL                         R30 15
      371 GETTABLEKS                       R30 R30 K84 ["Button"]
      373 DUPTABLE                         R31 K88 [{["LayoutOrder"] = 1, ["text"], ["isDisabled"], ["onActivated"], ["variant"], ["size"], ["testId"] = "shareview-cancel-button"}]
      374 LOADK                            R34 K37 ["QuickShare"]
      375 LOADK                            R35 K81 ["CancelButton"]
      376 NAMECALL                         R32 R2 K44 ["getText"]
      378 CALL                             R32 3 1
      379 SETTABLEKS                       R32 R31 K61 ["text"]
      381 SETTABLEKS                       R17 R31 K85 ["isDisabled"]
      383 NEWCLOSURE                       R32 P3
      384 CAPTURE                          VAL R0
      385 SETTABLEKS                       R32 R31 K53 ["onActivated"]
      387 GETUPVAL                         R32 15
      388 GETTABLEKS                       R32 R32 K66 ["Enums"]
      390 GETTABLEKS                       R32 R32 K89 ["ButtonVariant"]
      392 GETTABLEKS                       R32 R32 K90 ["Standard"]
      394 SETTABLEKS                       R32 R31 K86 ["variant"]
      396 GETUPVAL                         R32 15
      397 GETTABLEKS                       R32 R32 K66 ["Enums"]
      399 GETTABLEKS                       R32 R32 K67 ["InputSize"]
      401 GETTABLEKS                       R32 R32 K68 ["Small"]
      403 SETTABLEKS                       R32 R31 K56 ["size"]
      405 CALL                             R29 2 1
      406 SETTABLEKS                       R29 R28 K81 ["CancelButton"]
      408 GETUPVAL                         R29 6
      409 GETTABLEKS                       R29 R29 K11 ["createElement"]
      411 GETUPVAL                         R30 15
      412 GETTABLEKS                       R30 R30 K84 ["Button"]
      414 DUPTABLE                         R31 K93 [{["LayoutOrder"] = 2, ["text"], ["isLoading"], ["isDisabled"], ["onActivated"], ["variant"], ["size"], ["testId"] = "shareview-share-button"}]
      415 LOADK                            R34 K37 ["QuickShare"]
      416 LOADK                            R35 K82 ["ShareButton"]
      417 NAMECALL                         R32 R2 K44 ["getText"]
      419 CALL                             R32 3 1
      420 SETTABLEKS                       R32 R31 K61 ["text"]
      422 SETTABLEKS                       R17 R31 K91 ["isLoading"]
      424 LOADB                            R32 1
      425 LENGTH                           R33 R7
      426 JUMPIFEQKN                       R33 K94 [0] ; [+2]
      428 NOT                              R32 R15
      429 SETTABLEKS                       R32 R31 K85 ["isDisabled"]
      431 SETTABLEKS                       R19 R31 K53 ["onActivated"]
      433 GETUPVAL                         R32 15
      434 GETTABLEKS                       R32 R32 K66 ["Enums"]
      436 GETTABLEKS                       R32 R32 K89 ["ButtonVariant"]
      438 GETTABLEKS                       R32 R32 K95 ["Emphasis"]
      440 SETTABLEKS                       R32 R31 K86 ["variant"]
      442 GETUPVAL                         R32 15
      443 GETTABLEKS                       R32 R32 K66 ["Enums"]
      445 GETTABLEKS                       R32 R32 K67 ["InputSize"]
      447 GETTABLEKS                       R32 R32 K68 ["Small"]
      449 SETTABLEKS                       R32 R31 K56 ["size"]
      451 CALL                             R29 2 1
      452 SETTABLEKS                       R29 R28 K82 ["ShareButton"]
      454 CALL                             R25 3 1
      455 SETTABLEKS                       R25 R24 K20 ["Footer"]
      457 CALL                             R21 3 -1
      458 RETURN                           R21 -1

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
      152 GETIMPORT                        R22 K5 [require]
      154 GETTABLEKS                       R23 R0 K15 ["Src"]
      156 GETTABLEKS                       R23 R23 K11 ["Util"]
      158 GETTABLEKS                       R23 R23 K33 ["publishDraftsBeforeShare"]
      160 CALL                             R22 1 1
      161 DUPTABLE                         R23 K38 [{["Collaborators"] = 1, ["Experiences"] = 2}]
      162 DUPCLOSURE                       R24 K39 [PROTO_12]
      163 CAPTURE                          VAL R11
      164 CAPTURE                          VAL R7
      165 CAPTURE                          VAL R12
      166 CAPTURE                          VAL R13
      167 CAPTURE                          VAL R14
      168 CAPTURE                          VAL R15
      169 CAPTURE                          VAL R1
      170 CAPTURE                          VAL R19
      171 CAPTURE                          VAL R2
      172 CAPTURE                          VAL R10
      173 CAPTURE                          VAL R20
      174 CAPTURE                          VAL R8
      175 CAPTURE                          VAL R22
      176 CAPTURE                          VAL R21
      177 CAPTURE                          VAL R5
      178 CAPTURE                          VAL R3
      179 CAPTURE                          VAL R18
      180 CAPTURE                          VAL R16
      181 CAPTURE                          VAL R17
      182 RETURN                           R24 1
