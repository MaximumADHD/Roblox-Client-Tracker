PROTO_0:
        0 DUPTABLE                         R1 K3 [{"id", "text", "query"}]
        1 GETTABLEKS                       R2 R0 K4 ["Key"]
        3 SETTABLEKS                       R2 R1 K0 ["id"]
        5 GETTABLEKS                       R2 R0 K5 ["DropdownLabel"]
        7 SETTABLEKS                       R2 R1 K1 ["text"]
        9 GETTABLEKS                       R2 R0 K6 ["Query"]
       11 SETTABLEKS                       R2 R1 K2 ["query"]
       13 RETURN                           R1 1

PROTO_1:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETUPVAL                         R1 0
        3 MOVE                             R2 R0
        4 DUPCLOSURE                       R3 K0 [PROTO_0]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_2:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["id"]
        6 JUMPIFNOTEQ                      R7 R1 ; [+2]
        8 RETURN                           R6 1
        9 FORGLOOP                         R2 2 ; [-6]
       11 LOADNIL                          R2
       12 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["LuaStartPageHasOSDeprecationAlertBeenClosed"]
        2 NAMECALL                         R0 R0 K1 ["GetSetting"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["shouldShowWinOSDeprecationWarning"]
        4 CALL                             R1 1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["shouldShowMacOSDeprecationWarning"]
        4 CALL                             R1 1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["LuaStartPageIsOnGridView"]
        2 NAMECALL                         R0 R0 K1 ["GetSetting"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["CanSwapBetweenViews"]
        8 JUMPIF                           R2 ; [+4]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["IsDefaultGridView"]
       12 JUMPIF                           R1 ; [+4]
       13 LOADB                            R1 1
       14 JUMPIFEQKNIL                     R0 ; [+2]
       16 MOVE                             R1 R0
       17 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["LuaStartPageHasOSDeprecationAlertBeenClosed"]
        2 LOADB                            R3 1
        3 NAMECALL                         R0 R0 K1 ["SetSetting"]
        5 CALL                             R0 3 0
        6 GETUPVAL                         R0 1
        7 LOADB                            R1 1
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["openLink"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R0 R1 ; [+36]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R3 2
        5 DUPTABLE                         R4 K7 [{[1] = "navigation", ["telemetrySubtype"] = "tab", ["context"], ["from"], ["to"]}]
        6 GETUPVAL                         R5 3
        7 GETTABLEKS                       R5 R5 K8 ["PageName"]
        9 SETTABLEKS                       R5 R4 K4 ["context"]
       11 GETUPVAL                         R6 3
       12 GETTABLEKS                       R6 R6 K9 ["Tabs"]
       14 GETUPVAL                         R7 0
       15 GETTABLE                         R5 R6 R7
       16 GETTABLEKS                       R5 R5 K10 ["Key"]
       18 SETTABLEKS                       R5 R4 K5 ["from"]
       20 GETUPVAL                         R6 3
       21 GETTABLEKS                       R6 R6 K9 ["Tabs"]
       23 GETTABLE                         R5 R6 R0
       24 GETTABLEKS                       R5 R5 K10 ["Key"]
       26 SETTABLEKS                       R5 R4 K6 ["to"]
       28 NAMECALL                         R1 R1 K11 ["log"]
       30 CALL                             R1 3 0
       31 GETUPVAL                         R1 4
       32 GETTABLEKS                       R1 R1 K12 ["restartAnimation"]
       34 CALL                             R1 0 0
       35 GETUPVAL                         R1 5
       36 MOVE                             R2 R0
       37 CALL                             R1 1 0
       38 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQ                         R0 R1 ; [+8]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["restartAnimation"]
        6 CALL                             R1 0 0
        7 GETUPVAL                         R1 2
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["LuaStartPageIsOnGridView"]
        2 GETUPVAL                         R5 1
        3 NOT                              R4 R5
        4 NAMECALL                         R1 R1 K1 ["SetSetting"]
        6 CALL                             R1 3 0
        7 GETUPVAL                         R1 2
        8 JUMPIFEQKS                       R0 K2 ["grid"] ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 DUPTABLE                         R5 K2 [{"title"}]
        7 GETUPVAL                         R7 3
        8 JUMPIFEQKS                       R7 K3 [""] ; [+8]
       10 GETUPVAL                         R6 4
       11 LOADK                            R8 K4 ["Plugin"]
       12 LOADK                            R9 K5 ["NoSearchResultsToDisplay"]
       13 NAMECALL                         R6 R6 K6 ["getText"]
       15 CALL                             R6 3 1
       16 JUMP                             ; [+7]
       17 GETUPVAL                         R7 5
       18 GETTABLEKS                       R7 R7 K7 ["Tabs"]
       20 GETUPVAL                         R8 6
       21 GETTABLE                         R6 R7 R8
       22 GETTABLEKS                       R6 R6 K8 ["FailedTitle"]
       24 SETTABLEKS                       R6 R5 K1 ["title"]
       26 CALL                             R3 2 -1
       27 CALL                             R1 -1 -1
       28 RETURN                           R1 -1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_14:
        0 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Plugin"]
        3 NAMECALL                         R1 R1 K1 ["use"]
        5 CALL                             R1 1 1
        6 NAMECALL                         R1 R1 K2 ["get"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 1
       10 NAMECALL                         R2 R2 K1 ["use"]
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 2
       14 NAMECALL                         R3 R3 K1 ["use"]
       16 CALL                             R3 1 1
       17 GETUPVAL                         R4 3
       18 LOADN                            R5 1
       19 CALL                             R4 1 2
       20 GETUPVAL                         R6 3
       21 NEWTABLE                         R7 0 0
       23 CALL                             R6 1 2
       24 GETUPVAL                         R8 3
       25 LOADK                            R9 K3 [""]
       26 CALL                             R8 1 2
       27 GETUPVAL                         R10 3
       28 NEWCLOSURE                       R11 P0
       29 CAPTURE                          VAL R1
       30 CALL                             R10 1 2
       31 GETUPVAL                         R12 3
       32 LOADB                            R13 0
       33 CALL                             R12 1 2
       34 GETUPVAL                         R14 4
       35 NEWCLOSURE                       R15 P1
       36 CAPTURE                          VAL R13
       37 CAPTURE                          UPVAL U5
       38 NEWTABLE                         R16 0 0
       40 CALL                             R14 2 0
       41 GETUPVAL                         R14 3
       42 LOADB                            R15 0
       43 CALL                             R14 1 2
       44 GETUPVAL                         R16 4
       45 NEWCLOSURE                       R17 P2
       46 CAPTURE                          VAL R15
       47 CAPTURE                          UPVAL U5
       48 NEWTABLE                         R18 0 0
       50 CALL                             R16 2 0
       51 GETUPVAL                         R16 3
       52 NEWCLOSURE                       R17 P3
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R0
       55 CALL                             R16 1 2
       56 GETUPVAL                         R18 6
       57 CALL                             R18 0 1
       58 GETTABLEKS                       R20 R0 K4 ["Tabs"]
       60 GETTABLE                         R19 R20 R4
       61 GETTABLEKS                       R19 R19 K5 ["Dropdowns"]
       63 LOADNIL                          R20
       64 JUMPIFNOT                        R19 ; [+16]
       65 JUMPIF                           R16 ; [+3]
       66 GETUPVAL                         R21 7
       67 JUMPIFNOT                        R21 ; [+12]
       68 JUMPIF                           R16 ; [+11]
       69 GETTABLEKS                       R21 R19 K6 ["SortDropdown"]
       71 JUMPIF                           R21 ; [+2]
       72 LOADNIL                          R20
       73 JUMP                             ; [+7]
       74 GETUPVAL                         R22 8
       75 MOVE                             R23 R21
       76 DUPCLOSURE                       R24 K7 [PROTO_0]
       77 CALL                             R22 2 1
       78 MOVE                             R20 R22
       79 JUMP                             ; [+1]
       80 LOADNIL                          R20
       81 GETUPVAL                         R21 3
       82 JUMPIFNOT                        R20 ; [+15]
       83 LENGTH                           R23 R20
       84 LOADN                            R24 0
       85 JUMPIFNOTLT                      R24 R23 ; [+12]
       87 GETTABLEKS                       R24 R19 K8 ["DefaultSortIndex"]
       89 JUMPIFNOT                        R24 ; [+3]
       90 GETTABLEKS                       R23 R19 K8 ["DefaultSortIndex"]
       92 JUMP                             ; [+1]
       93 LOADN                            R23 1
       94 GETTABLE                         R22 R20 R23
       95 GETTABLEKS                       R22 R22 K9 ["id"]
       97 JUMP                             ; [+1]
       98 LOADNIL                          R22
       99 CALL                             R21 1 2
      100 NEWTABLE                         R23 1 0
      102 JUMPIFNOT                        R19 ; [+26]
      103 JUMPIFNOT                        R20 ; [+25]
      104 LENGTH                           R24 R20
      105 LOADN                            R25 0
      106 JUMPIFNOTLT                      R25 R24 ; [+22]
      108 JUMPIFNOT                        R21 ; [+20]
      109 MOVE                             R26 R20
      110 LOADNIL                          R27
      111 LOADNIL                          R28
      112 FORGPREP                         R26
      113 GETTABLEKS                       R31 R30 K9 ["id"]
      115 JUMPIFNOTEQ                      R31 R21 ; [+3]
      117 MOVE                             R24 R30
      118 JUMP                             ; [+3]
      119 FORGLOOP                         R26 2 ; [-7]
      121 LOADNIL                          R24
      122 JUMPIFNOT                        R24 ; [+6]
      123 GETUPVAL                         R25 9
      124 MOVE                             R26 R23
      125 GETTABLEKS                       R27 R24 K10 ["query"]
      127 CALL                             R25 2 1
      128 MOVE                             R23 R25
      129 JUMPIFNOT                        R8 ; [+2]
      130 SETTABLEKS                       R8 R23 K11 ["search"]
      132 JUMPIFNOT                        R6 ; [+5]
      133 GETUPVAL                         R24 9
      134 MOVE                             R25 R23
      135 MOVE                             R26 R6
      136 CALL                             R24 2 1
      137 MOVE                             R23 R24
      138 GETUPVAL                         R24 10
      139 CALL                             R24 0 1
      140 GETUPVAL                         R25 11
      141 GETTABLEKS                       R25 R25 K12 ["createElement"]
      143 GETUPVAL                         R26 12
      144 DUPTABLE                         R27 K15 [{["tag"] = "col size-full"}]
      145 DUPTABLE                         R28 K18 [{"OSDeprecationBanner", "Content"}]
      146 JUMPIF                           R10 ; [+59]
      147 JUMPIF                           R12 ; [+1]
      148 JUMPIFNOT                        R14 ; [+57]
      149 GETUPVAL                         R29 11
      150 GETTABLEKS                       R29 R29 K12 ["createElement"]
      152 GETUPVAL                         R30 13
      153 DUPTABLE                         R31 K24 [{"title", "body", "onClose", "inlineAction", "LayoutOrder"}]
      154 JUMPIFNOT                        R12 ; [+6]
      155 LOADK                            R34 K0 ["Plugin"]
      156 LOADK                            R35 K25 ["OSDeprecationBanner.TitleWin"]
      157 NAMECALL                         R32 R3 K26 ["getText"]
      159 CALL                             R32 3 1
      160 JUMP                             ; [+5]
      161 LOADK                            R34 K0 ["Plugin"]
      162 LOADK                            R35 K27 ["OSDeprecationBanner.TitleMac"]
      163 NAMECALL                         R32 R3 K26 ["getText"]
      165 CALL                             R32 3 1
      166 SETTABLEKS                       R32 R31 K19 ["title"]
      168 LOADK                            R34 K0 ["Plugin"]
      169 LOADK                            R35 K28 ["OSDeprecationBanner.Body"]
      170 NAMECALL                         R32 R3 K26 ["getText"]
      172 CALL                             R32 3 1
      173 SETTABLEKS                       R32 R31 K20 ["body"]
      175 NEWCLOSURE                       R32 P5
      176 CAPTURE                          VAL R1
      177 CAPTURE                          VAL R11
      178 SETTABLEKS                       R32 R31 K21 ["onClose"]
      180 GETUPVAL                         R33 14
      181 CALL                             R33 0 1
      182 JUMPIFNOT                        R33 ; [+2]
      183 LOADNIL                          R32
      184 JUMP                             ; [+13]
      185 DUPTABLE                         R32 K31 [{"text", "onClick"}]
      186 LOADK                            R35 K0 ["Plugin"]
      187 LOADK                            R36 K32 ["OSDeprecationBanner.Action"]
      188 NAMECALL                         R33 R3 K26 ["getText"]
      190 CALL                             R33 3 1
      191 SETTABLEKS                       R33 R32 K29 ["text"]
      193 DUPCLOSURE                       R33 K33 [PROTO_8]
      194 CAPTURE                          UPVAL U5
      195 CAPTURE                          UPVAL U15
      196 SETTABLEKS                       R33 R32 K30 ["onClick"]
      198 SETTABLEKS                       R32 R31 K22 ["inlineAction"]
      200 MOVE                             R32 R24
      201 CALL                             R32 0 1
      202 SETTABLEKS                       R32 R31 K23 ["LayoutOrder"]
      204 CALL                             R29 2 1
      205 JUMP                             ; [+1]
      206 LOADNIL                          R29
      207 SETTABLEKS                       R29 R28 K16 ["OSDeprecationBanner"]
      209 GETUPVAL                         R29 11
      210 GETTABLEKS                       R29 R29 K12 ["createElement"]
      212 GETUPVAL                         R30 12
      213 DUPTABLE                         R31 K35 [{["tag"] = "col gap-xlarge size-full-0 auto-y padding-x-xxlarge padding-top-small", ["LayoutOrder"]}]
      214 MOVE                             R32 R24
      215 CALL                             R32 0 1
      216 SETTABLEKS                       R32 R31 K23 ["LayoutOrder"]
      218 DUPTABLE                         R32 K39 [{"Header", "Controls", "PageComponent"}]
      219 GETUPVAL                         R33 11
      220 GETTABLEKS                       R33 R33 K12 ["createElement"]
      222 GETUPVAL                         R34 16
      223 DUPTABLE                         R35 K42 [{"title", "trailing", "searchBar", "LayoutOrder"}]
      224 GETTABLEKS                       R37 R0 K4 ["Tabs"]
      226 GETTABLE                         R36 R37 R4
      227 GETTABLEKS                       R36 R36 K43 ["Title"]
      229 SETTABLEKS                       R36 R35 K19 ["title"]
      231 SETTABLEKS                       R18 R35 K40 ["trailing"]
      233 GETTABLEKS                       R37 R0 K44 ["HasSearchBar"]
      235 JUMPIFNOT                        R37 ; [+20]
      236 DUPTABLE                         R36 K49 [{"calculatedQuery", "setSearchQuery", "resultComponent", "type"}]
      237 SETTABLEKS                       R23 R36 K45 ["calculatedQuery"]
      239 SETTABLEKS                       R9 R36 K46 ["setSearchQuery"]
      241 GETTABLEKS                       R38 R0 K4 ["Tabs"]
      243 GETTABLE                         R37 R38 R4
      244 GETTABLEKS                       R37 R37 K38 ["PageComponent"]
      246 SETTABLEKS                       R37 R36 K47 ["resultComponent"]
      248 GETTABLEKS                       R38 R0 K4 ["Tabs"]
      250 GETTABLE                         R37 R38 R4
      251 GETTABLEKS                       R37 R37 K43 ["Title"]
      253 SETTABLEKS                       R37 R36 K48 ["type"]
      255 JUMP                             ; [+1]
      256 LOADNIL                          R36
      257 SETTABLEKS                       R36 R35 K41 ["searchBar"]
      259 MOVE                             R36 R24
      260 CALL                             R36 0 1
      261 SETTABLEKS                       R36 R35 K23 ["LayoutOrder"]
      263 CALL                             R33 2 1
      264 SETTABLEKS                       R33 R32 K36 ["Header"]
      266 GETUPVAL                         R33 11
      267 GETTABLEKS                       R33 R33 K12 ["createElement"]
      269 GETUPVAL                         R34 12
      270 DUPTABLE                         R35 K51 [{["LayoutOrder"], ["tag"] = "row size-full-0 auto-y"}]
      271 MOVE                             R36 R24
      272 CALL                             R36 0 1
      273 SETTABLEKS                       R36 R35 K23 ["LayoutOrder"]
      275 DUPTABLE                         R36 K54 [{"Pills", "DropdownControls"}]
      276 GETTABLEKS                       R38 R0 K55 ["HideTabs"]
      278 JUMPIF                           R38 ; [+27]
      279 GETUPVAL                         R37 11
      280 GETTABLEKS                       R37 R37 K12 ["createElement"]
      282 GETUPVAL                         R38 17
      283 DUPTABLE                         R39 K59 [{"tabs", "defaultSelectedTab", "onTabSelected"}]
      284 GETTABLEKS                       R40 R0 K4 ["Tabs"]
      286 SETTABLEKS                       R40 R39 K56 ["tabs"]
      288 GETTABLEKS                       R41 R0 K4 ["Tabs"]
      290 GETTABLEN                        R40 R41 1
      291 GETTABLEKS                       R40 R40 K60 ["Key"]
      293 SETTABLEKS                       R40 R39 K57 ["defaultSelectedTab"]
      295 NEWCLOSURE                       R40 P7
      296 CAPTURE                          VAL R4
      297 CAPTURE                          VAL R2
      298 CAPTURE                          UPVAL U18
      299 CAPTURE                          VAL R0
      300 CAPTURE                          UPVAL U19
      301 CAPTURE                          VAL R5
      302 SETTABLEKS                       R40 R39 K58 ["onTabSelected"]
      304 CALL                             R37 2 1
      305 JUMP                             ; [+1]
      306 LOADNIL                          R37
      307 SETTABLEKS                       R37 R36 K52 ["Pills"]
      309 GETUPVAL                         R37 11
      310 GETTABLEKS                       R37 R37 K12 ["createElement"]
      312 GETUPVAL                         R38 12
      313 DUPTABLE                         R39 K62 [{["LayoutOrder"], ["tag"] = "row align-x-right grow gap-medium auto-xy"}]
      314 MOVE                             R40 R24
      315 CALL                             R40 0 1
      316 SETTABLEKS                       R40 R39 K23 ["LayoutOrder"]
      318 DUPTABLE                         R40 K64 [{"SortDropdown", "ToggleView"}]
      319 JUMPIFNOT                        R20 ; [+31]
      320 GETUPVAL                         R41 11
      321 GETTABLEKS                       R41 R41 K12 ["createElement"]
      323 GETUPVAL                         R42 20
      324 GETTABLEKS                       R42 R42 K65 ["Root"]
      326 GETUPVAL                         R43 21
      327 GETTABLEKS                       R43 R43 K66 ["join"]
      329 GETUPVAL                         R44 22
      330 DUPTABLE                         R45 K72 [{["LayoutOrder"] = 1, ["placeholder"], ["value"], ["items"], ["onItemChanged"]}]
      331 LOADK                            R48 K0 ["Plugin"]
      332 LOADK                            R49 K73 ["SortDropdown.Placeholder"]
      333 NAMECALL                         R46 R3 K26 ["getText"]
      335 CALL                             R46 3 1
      336 SETTABLEKS                       R46 R45 K68 ["placeholder"]
      338 SETTABLEKS                       R21 R45 K69 ["value"]
      340 SETTABLEKS                       R20 R45 K70 ["items"]
      342 NEWCLOSURE                       R46 P8
      343 CAPTURE                          VAL R21
      344 CAPTURE                          UPVAL U19
      345 CAPTURE                          VAL R22
      346 SETTABLEKS                       R46 R45 K71 ["onItemChanged"]
      348 CALL                             R43 2 -1
      349 CALL                             R41 -1 1
      350 JUMP                             ; [+1]
      351 LOADNIL                          R41
      352 SETTABLEKS                       R41 R40 K6 ["SortDropdown"]
      354 GETTABLEKS                       R42 R0 K74 ["CanSwapBetweenViews"]
      356 JUMPIFNOT                        R42 ; [+22]
      357 GETUPVAL                         R41 11
      358 GETTABLEKS                       R41 R41 K12 ["createElement"]
      360 GETUPVAL                         R42 23
      361 DUPTABLE                         R43 K78 [{["LayoutOrder"] = 2, ["id"], ["options"], ["onActivated"]}]
      362 JUMPIFNOT                        R16 ; [+2]
      363 LOADK                            R44 K79 ["grid"]
      364 JUMP                             ; [+1]
      365 LOADK                            R44 K80 ["list"]
      366 SETTABLEKS                       R44 R43 K9 ["id"]
      368 GETUPVAL                         R44 24
      369 SETTABLEKS                       R44 R43 K76 ["options"]
      371 NEWCLOSURE                       R44 P9
      372 CAPTURE                          VAL R1
      373 CAPTURE                          VAL R16
      374 CAPTURE                          VAL R17
      375 SETTABLEKS                       R44 R43 K77 ["onActivated"]
      377 CALL                             R41 2 1
      378 JUMP                             ; [+1]
      379 LOADNIL                          R41
      380 SETTABLEKS                       R41 R40 K63 ["ToggleView"]
      382 CALL                             R37 3 1
      383 SETTABLEKS                       R37 R36 K53 ["DropdownControls"]
      385 CALL                             R33 3 1
      386 SETTABLEKS                       R33 R32 K37 ["Controls"]
      388 GETUPVAL                         R33 11
      389 GETTABLEKS                       R33 R33 K12 ["createElement"]
      391 GETUPVAL                         R34 25
      392 DUPTABLE                         R35 K82 [{["LayoutOrder"], ["tag"] = "fill size-full"}]
      393 MOVE                             R36 R24
      394 CALL                             R36 0 1
      395 SETTABLEKS                       R36 R35 K23 ["LayoutOrder"]
      397 GETUPVAL                         R36 11
      398 GETTABLEKS                       R36 R36 K12 ["createElement"]
      400 GETTABLEKS                       R38 R0 K4 ["Tabs"]
      402 GETTABLE                         R37 R38 R4
      403 GETTABLEKS                       R37 R37 K38 ["PageComponent"]
      405 DUPTABLE                         R38 K91 [{"DisplayComponent", "Dropdowns", "NoContentDisplayComponent", "CanDisplayComponentAdjustQuery", "DisplayComponentHasAdjustedQuery", "InitialContentHasLoaded", "CellSize", "CellPadding", "BaseQuery"}]
      406 JUMPIFNOT                        R16 ; [+2]
      407 GETUPVAL                         R39 26
      408 JUMP                             ; [+5]
      409 GETUPVAL                         R40 7
      410 JUMPIFNOT                        R40 ; [+2]
      411 GETUPVAL                         R39 27
      412 JUMP                             ; [+1]
      413 GETUPVAL                         R39 28
      414 SETTABLEKS                       R39 R38 K83 ["DisplayComponent"]
      416 SETTABLEKS                       R19 R38 K5 ["Dropdowns"]
      418 NEWCLOSURE                       R39 P10
      419 CAPTURE                          UPVAL U11
      420 CAPTURE                          UPVAL U29
      421 CAPTURE                          UPVAL U9
      422 CAPTURE                          VAL R8
      423 CAPTURE                          VAL R3
      424 CAPTURE                          VAL R0
      425 CAPTURE                          VAL R4
      426 SETTABLEKS                       R39 R38 K84 ["NoContentDisplayComponent"]
      428 NOT                              R39 R16
      429 JUMPIFNOT                        R39 ; [+4]
      430 MOVE                             R39 R19
      431 JUMPIFNOT                        R39 ; [+2]
      432 GETTABLEKS                       R39 R19 K6 ["SortDropdown"]
      434 SETTABLEKS                       R39 R38 K85 ["CanDisplayComponentAdjustQuery"]
      436 JUMPIF                           R16 ; [+3]
      437 NEWCLOSURE                       R39 P11
      438 CAPTURE                          VAL R7
      439 JUMP                             ; [+1]
      440 LOADNIL                          R39
      441 SETTABLEKS                       R39 R38 K86 ["DisplayComponentHasAdjustedQuery"]
      443 DUPCLOSURE                       R39 K92 [PROTO_14]
      444 SETTABLEKS                       R39 R38 K87 ["InitialContentHasLoaded"]
      446 GETTABLEKS                       R39 R0 K88 ["CellSize"]
      448 SETTABLEKS                       R39 R38 K88 ["CellSize"]
      450 GETUPVAL                         R39 30
      451 SETTABLEKS                       R39 R38 K89 ["CellPadding"]
      453 SETTABLEKS                       R23 R38 K90 ["BaseQuery"]
      455 CALL                             R36 2 -1
      456 CALL                             R33 -1 1
      457 SETTABLEKS                       R33 R32 K38 ["PageComponent"]
      459 CALL                             R29 3 1
      460 SETTABLEKS                       R29 R28 K17 ["Content"]
      462 CALL                             R25 3 -1
      463 RETURN                           R25 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["useState"]
       16 GETTABLEKS                       R3 R1 K9 ["useEffect"]
       18 GETIMPORT                        R4 K5 [require]
       20 GETTABLEKS                       R5 R0 K10 ["Src"]
       22 GETTABLEKS                       R5 R5 K11 ["Util"]
       24 GETTABLEKS                       R5 R5 K12 ["Services"]
       26 CALL                             R4 1 1
       27 GETTABLEKS                       R5 R4 K13 ["StartPageManager"]
       29 GETIMPORT                        R6 K5 [require]
       31 GETTABLEKS                       R7 R0 K10 ["Src"]
       33 GETTABLEKS                       R7 R7 K11 ["Util"]
       35 GETTABLEKS                       R7 R7 K14 ["TypedDash"]
       37 CALL                             R6 1 1
       38 GETTABLEKS                       R7 R6 K15 ["map"]
       40 GETTABLEKS                       R8 R6 K16 ["join"]
       42 GETIMPORT                        R9 K5 [require]
       44 GETTABLEKS                       R10 R0 K6 ["Packages"]
       46 GETTABLEKS                       R10 R10 K17 ["Framework"]
       48 CALL                             R9 1 1
       49 GETTABLEKS                       R10 R9 K11 ["Util"]
       51 GETTABLEKS                       R10 R10 K18 ["counter"]
       53 GETTABLEKS                       R11 R9 K19 ["ContextServices"]
       55 GETTABLEKS                       R11 R11 K20 ["Localization"]
       57 GETTABLEKS                       R12 R9 K21 ["UI"]
       59 GETTABLEKS                       R13 R12 K22 ["Grid"]
       61 GETIMPORT                        R14 K5 [require]
       63 GETTABLEKS                       R15 R0 K10 ["Src"]
       65 GETTABLEKS                       R15 R15 K23 ["Foundation"]
       67 GETTABLEKS                       R15 R15 K24 ["Components"]
       69 GETTABLEKS                       R15 R15 K25 ["Alert"]
       71 CALL                             R14 1 1
       72 GETIMPORT                        R15 K5 [require]
       74 GETTABLEKS                       R16 R0 K10 ["Src"]
       76 GETTABLEKS                       R16 R16 K23 ["Foundation"]
       78 GETTABLEKS                       R16 R16 K24 ["Components"]
       80 GETTABLEKS                       R16 R16 K26 ["ToggleButton"]
       82 CALL                             R15 1 1
       83 GETIMPORT                        R16 K5 [require]
       85 GETTABLEKS                       R17 R0 K10 ["Src"]
       87 GETTABLEKS                       R17 R17 K23 ["Foundation"]
       89 GETTABLEKS                       R17 R17 K24 ["Components"]
       91 GETTABLEKS                       R17 R17 K27 ["PageHeader"]
       93 CALL                             R16 1 1
       94 GETIMPORT                        R17 K5 [require]
       96 GETTABLEKS                       R18 R0 K10 ["Src"]
       98 GETTABLEKS                       R18 R18 K23 ["Foundation"]
      100 GETTABLEKS                       R18 R18 K24 ["Components"]
      102 GETTABLEKS                       R18 R18 K28 ["Frame"]
      104 CALL                             R17 1 1
      105 GETIMPORT                        R18 K5 [require]
      107 GETTABLEKS                       R19 R0 K10 ["Src"]
      109 GETTABLEKS                       R19 R19 K11 ["Util"]
      111 GETTABLEKS                       R19 R19 K23 ["Foundation"]
      113 CALL                             R18 1 1
      114 GETTABLEKS                       R19 R18 K29 ["View"]
      116 GETTABLEKS                       R20 R18 K30 ["Dropdown"]
      118 GETTABLEKS                       R21 R18 K31 ["Enums"]
      120 GETTABLEKS                       R21 R21 K32 ["InputSize"]
      122 GETTABLEKS                       R22 R18 K31 ["Enums"]
      124 GETTABLEKS                       R22 R22 K33 ["IconName"]
      126 GETIMPORT                        R23 K5 [require]
      128 GETTABLEKS                       R24 R0 K10 ["Src"]
      130 GETTABLEKS                       R24 R24 K11 ["Util"]
      132 GETTABLEKS                       R24 R24 K34 ["Telemetry"]
      134 GETTABLEKS                       R24 R24 K35 ["TelemetryContext"]
      136 CALL                             R23 1 1
      137 GETIMPORT                        R24 K5 [require]
      139 GETTABLEKS                       R25 R0 K10 ["Src"]
      141 GETTABLEKS                       R25 R25 K11 ["Util"]
      143 GETTABLEKS                       R25 R25 K34 ["Telemetry"]
      145 GETTABLEKS                       R25 R25 K36 ["StartPageTelemetryEvent"]
      147 CALL                             R24 1 1
      148 GETIMPORT                        R25 K5 [require]
      150 GETTABLEKS                       R26 R0 K10 ["Src"]
      152 GETTABLEKS                       R26 R26 K24 ["Components"]
      154 GETTABLEKS                       R26 R26 K37 ["Shimmer"]
      156 CALL                             R25 1 1
      157 GETIMPORT                        R26 K5 [require]
      159 GETTABLEKS                       R27 R0 K10 ["Src"]
      161 GETTABLEKS                       R27 R27 K23 ["Foundation"]
      163 GETTABLEKS                       R27 R27 K24 ["Components"]
      165 GETTABLEKS                       R27 R27 K38 ["PillTabs"]
      167 CALL                             R26 1 1
      168 GETIMPORT                        R27 K5 [require]
      170 GETTABLEKS                       R28 R0 K10 ["Src"]
      172 GETTABLEKS                       R28 R28 K24 ["Components"]
      174 GETTABLEKS                       R28 R28 K39 ["DEPRECATED_ExperiencesTable"]
      176 CALL                             R27 1 1
      177 GETIMPORT                        R28 K5 [require]
      179 GETTABLEKS                       R29 R0 K10 ["Src"]
      181 GETTABLEKS                       R29 R29 K40 ["SharedFlags"]
      183 GETTABLEKS                       R29 R29 K41 ["getFFlagLuaStartPageNewListView"]
      185 CALL                             R28 1 1
      186 CALL                             R28 0 1
      187 JUMPIFNOT                        R28 ; [+10]
      188 GETIMPORT                        R29 K5 [require]
      190 GETTABLEKS                       R30 R0 K10 ["Src"]
      192 GETTABLEKS                       R30 R30 K24 ["Components"]
      194 GETTABLEKS                       R30 R30 K42 ["ExperiencesListView"]
      196 CALL                             R29 1 1
      197 JUMP                             ; [+1]
      198 LOADNIL                          R29
      199 GETIMPORT                        R30 K5 [require]
      201 GETTABLEKS                       R31 R0 K10 ["Src"]
      203 GETTABLEKS                       R31 R31 K23 ["Foundation"]
      205 GETTABLEKS                       R31 R31 K24 ["Components"]
      207 GETTABLEKS                       R31 R31 K43 ["NoResultsFound"]
      209 CALL                             R30 1 1
      210 GETIMPORT                        R31 K5 [require]
      212 GETTABLEKS                       R32 R0 K10 ["Src"]
      214 GETTABLEKS                       R32 R32 K44 ["Hooks"]
      216 GETTABLEKS                       R32 R32 K45 ["useChannelSwitcherDropdown"]
      218 CALL                             R31 1 1
      219 GETTABLEKS                       R32 R9 K19 ["ContextServices"]
      221 GETIMPORT                        R33 K5 [require]
      223 GETTABLEKS                       R34 R0 K10 ["Src"]
      225 GETTABLEKS                       R34 R34 K46 ["Types"]
      227 CALL                             R33 1 1
      228 GETIMPORT                        R34 K5 [require]
      230 GETTABLEKS                       R35 R0 K10 ["Src"]
      232 GETTABLEKS                       R35 R35 K40 ["SharedFlags"]
      234 GETTABLEKS                       R35 R35 K47 ["getFStringLuaStartPageOSDeprecationLink"]
      236 CALL                             R34 1 1
      237 CALL                             R34 0 1
      238 GETIMPORT                        R35 K5 [require]
      240 GETTABLEKS                       R36 R0 K10 ["Src"]
      242 GETTABLEKS                       R36 R36 K40 ["SharedFlags"]
      244 GETTABLEKS                       R36 R36 K48 ["getFFlagIsLuobuBuild"]
      246 CALL                             R35 1 1
      247 GETIMPORT                        R36 K51 [UDim2.fromOffset]
      249 LOADN                            R37 16
      250 LOADN                            R38 16
      251 CALL                             R36 2 1
      252 DUPTABLE                         R37 K58 [{["label"] = "", ["width"], ["size"], ["maxHeight"] = 300}]
      253 GETIMPORT                        R38 K61 [UDim.new]
      255 LOADN                            R39 0
      256 LOADN                            R40 186
      257 CALL                             R38 2 1
      258 SETTABLEKS                       R38 R37 K54 ["width"]
      260 GETTABLEKS                       R38 R21 K62 ["Small"]
      262 SETTABLEKS                       R38 R37 K55 ["size"]
      264 NEWTABLE                         R38 0 2
      266 DUPTABLE                         R39 K66 [{["id"] = "grid", ["name"]}]
      267 GETTABLEKS                       R40 R22 K22 ["Grid"]
      269 SETTABLEKS                       R40 R39 K65 ["name"]
      271 DUPTABLE                         R40 K68 [{["id"] = "list", ["name"]}]
      272 GETTABLEKS                       R41 R22 K69 ["ListBulleted"]
      274 SETTABLEKS                       R41 R40 K65 ["name"]
      276 SETLIST                          R38 R39 2 [1]
      278 DUPCLOSURE                       R39 K70 [PROTO_1]
      279 CAPTURE                          VAL R7
      280 DUPCLOSURE                       R40 K71 [PROTO_2]
      281 DUPCLOSURE                       R41 K72 [PROTO_15]
      282 CAPTURE                          VAL R32
      283 CAPTURE                          VAL R23
      284 CAPTURE                          VAL R11
      285 CAPTURE                          VAL R2
      286 CAPTURE                          VAL R3
      287 CAPTURE                          VAL R5
      288 CAPTURE                          VAL R31
      289 CAPTURE                          VAL R28
      290 CAPTURE                          VAL R7
      291 CAPTURE                          VAL R8
      292 CAPTURE                          VAL R10
      293 CAPTURE                          VAL R1
      294 CAPTURE                          VAL R19
      295 CAPTURE                          VAL R14
      296 CAPTURE                          VAL R35
      297 CAPTURE                          VAL R34
      298 CAPTURE                          VAL R16
      299 CAPTURE                          VAL R26
      300 CAPTURE                          VAL R24
      301 CAPTURE                          VAL R25
      302 CAPTURE                          VAL R20
      303 CAPTURE                          VAL R6
      304 CAPTURE                          VAL R37
      305 CAPTURE                          VAL R15
      306 CAPTURE                          VAL R38
      307 CAPTURE                          VAL R17
      308 CAPTURE                          VAL R13
      309 CAPTURE                          VAL R29
      310 CAPTURE                          VAL R27
      311 CAPTURE                          VAL R30
      312 CAPTURE                          VAL R36
      313 RETURN                           R41 1
