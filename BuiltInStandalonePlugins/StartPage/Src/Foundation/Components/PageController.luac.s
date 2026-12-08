PROTO_0:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["createElement"]
        3 GETUPVAL                         R5 1
        4 DUPTABLE                         R6 K5 [{"cpcChannel", "cpcEvent", "message", "dismissAfterSeconds"}]
        5 SETTABLEKS                       R0 R6 K1 ["cpcChannel"]
        7 SETTABLEKS                       R1 R6 K2 ["cpcEvent"]
        9 SETTABLEKS                       R2 R6 K3 ["message"]
       11 SETTABLEKS                       R3 R6 K4 ["dismissAfterSeconds"]
       13 CALL                             R4 2 -1
       14 RETURN                           R4 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["restartAnimation"]
        6 CALL                             R1 0 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+5]
        4 GETUPVAL                         R0 0
        5 LOADB                            R1 1
        6 SETTABLEKS                       R1 R0 K0 ["current"]
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 1
       10 JUMPIFNOT                        R0 ; [+12]
       11 GETUPVAL                         R0 2
       12 GETUPVAL                         R1 3
       13 JUMPIFEQ                         R0 R1 ; [+5]
       15 GETUPVAL                         R0 2
       16 GETUPVAL                         R1 4
       17 JUMPIFNOTEQ                      R0 R1 ; [+5]
       19 GETUPVAL                         R0 5
       20 NAMECALL                         R0 R0 K1 ["refreshRecentsLists"]
       22 CALL                             R0 1 0
       23 RETURN                           R0 0

PROTO_3:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_3]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R0 K2 [{"DialogComponent", "DialogUri"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["DialogComponent"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["join"]
        7 GETUPVAL                         R2 2
        8 NAMECALL                         R2 R2 K4 ["GetUri"]
       10 CALL                             R2 1 1
       11 DUPTABLE                         R3 K9 [{["Category"] = "Widget", ["ItemId"] = "Dialog/VerifyAge"}]
       12 CALL                             R1 2 1
       13 SETTABLEKS                       R1 R0 K1 ["DialogUri"]
       15 RETURN                           R0 1

PROTO_6:
        0 DUPTABLE                         R0 K2 [{"DialogComponent", "DialogUri"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["DialogComponent"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["join"]
        7 GETUPVAL                         R2 2
        8 NAMECALL                         R2 R2 K4 ["GetUri"]
       10 CALL                             R2 1 1
       11 DUPTABLE                         R3 K9 [{["Category"] = "Widget", ["ItemId"] = "Dialog/AgeRestricted"}]
       12 CALL                             R1 2 1
       13 SETTABLEKS                       R1 R0 K1 ["DialogUri"]
       15 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K8 [{[1] = "navigation", ["telemetrySubtype"] = "page", ["context"] = "menu", ["from"], ["to"]}]
        3 GETIMPORT                        R5 K11 [string.match]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K12 ["TextKey"]
        8 LOADK                            R7 K13 ["%w+$"]
        9 CALL                             R5 2 1
       10 SETTABLEKS                       R5 R4 K6 ["from"]
       12 GETIMPORT                        R5 K11 [string.match]
       14 GETTABLEKS                       R6 R0 K12 ["TextKey"]
       16 LOADK                            R7 K13 ["%w+$"]
       17 CALL                             R5 2 1
       18 SETTABLEKS                       R5 R4 K7 ["to"]
       20 NAMECALL                         R1 R1 K14 ["log"]
       22 CALL                             R1 3 0
       23 GETUPVAL                         R1 3
       24 GETTABLEKS                       R1 R1 K15 ["restartAnimation"]
       26 CALL                             R1 0 0
       27 GETUPVAL                         R1 4
       28 MOVE                             R2 R0
       29 CALL                             R1 1 0
       30 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["restartAnimation"]
        3 CALL                             R1 0 0
        4 JUMPIFNOTEQKS                    R0 K1 ["Experiences"] ; [+5]
        6 GETUPVAL                         R1 1
        7 GETUPVAL                         R2 2
        8 CALL                             R1 1 0
        9 RETURN                           R0 0
       10 JUMPIFNOTEQKS                    R0 K2 ["Templates"] ; [+5]
       12 GETUPVAL                         R1 1
       13 GETUPVAL                         R2 3
       14 CALL                             R1 1 0
       15 RETURN                           R0 0
       16 JUMPIFNOTEQKS                    R0 K3 ["Recents"] ; [+4]
       18 GETUPVAL                         R1 1
       19 GETUPVAL                         R2 4
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADB                            R2 1
        5 NAMECALL                         R0 R0 K0 ["setTutorialPopupClosed"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["use"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 NAMECALL                         R1 R1 K0 ["use"]
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 2
        9 NAMECALL                         R2 R2 K0 ["use"]
       11 CALL                             R2 1 1
       12 NAMECALL                         R2 R2 K1 ["get"]
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 3
       16 CALL                             R3 0 1
       17 GETUPVAL                         R4 4
       18 LOADB                            R5 1
       19 CALL                             R4 1 2
       20 GETUPVAL                         R6 4
       21 GETUPVAL                         R7 5
       22 CALL                             R6 1 2
       23 GETUPVAL                         R8 6
       24 NAMECALL                         R8 R8 K2 ["GetUserId"]
       26 CALL                             R8 1 1
       27 FASTCALL1                        TYPEOF R8 ; [+3]
       28 MOVE                             R11 R8
       29 GETIMPORT                        R10 K4 [typeof]
       31 CALL                             R10 1 1
       32 JUMPIFNOTEQKS                    R10 K5 ["number"] ; [+3]
       34 MOVE                             R9 R8
       35 JUMP                             ; [+1]
       36 LOADN                            R9 0
       37 GETUPVAL                         R10 4
       38 DUPTABLE                         R11 K9 [{"creatorType", "id", "name"}]
       39 GETIMPORT                        R12 K13 [Enum.CreatorType.User]
       41 SETTABLEKS                       R12 R11 K6 ["creatorType"]
       43 SETTABLEKS                       R9 R11 K7 ["id"]
       45 ORK                              R12 R3 K14 [""]
       46 SETTABLEKS                       R12 R11 K8 ["name"]
       48 CALL                             R10 1 2
       49 GETUPVAL                         R12 7
       50 GETTABLEKS                       R12 R12 K15 ["useCallback"]
       52 NEWCLOSURE                       R13 P0
       53 CAPTURE                          VAL R11
       54 CAPTURE                          UPVAL U8
       55 NEWTABLE                         R14 0 0
       57 CALL                             R12 2 1
       58 GETUPVAL                         R13 9
       59 LOADB                            R14 0
       60 CALL                             R13 1 1
       61 GETUPVAL                         R14 10
       62 NEWCLOSURE                       R15 P1
       63 CAPTURE                          VAL R13
       64 CAPTURE                          UPVAL U11
       65 CAPTURE                          VAL R6
       66 CAPTURE                          UPVAL U5
       67 CAPTURE                          UPVAL U12
       68 CAPTURE                          UPVAL U13
       69 NEWTABLE                         R16 0 1
       71 MOVE                             R17 R6
       72 SETLIST                          R16 R17 1 [1]
       74 CALL                             R14 2 0
       75 GETUPVAL                         R14 14
       76 LOADK                            R15 K16 ["LuaStartPageIsPageMenuCollapsed"]
       77 LOADB                            R16 0
       78 CALL                             R14 2 2
       79 GETUPVAL                         R16 7
       80 GETTABLEKS                       R16 R16 K15 ["useCallback"]
       82 NEWCLOSURE                       R17 P2
       83 CAPTURE                          VAL R15
       84 NEWTABLE                         R18 0 1
       86 MOVE                             R19 R15
       87 SETLIST                          R18 R19 1 [1]
       89 CALL                             R16 2 1
       90 GETUPVAL                         R17 7
       91 GETTABLEKS                       R17 R17 K17 ["useMemo"]
       93 NEWCLOSURE                       R18 P3
       94 CAPTURE                          UPVAL U15
       95 CAPTURE                          UPVAL U16
       96 CAPTURE                          VAL R2
       97 NEWTABLE                         R19 0 1
       99 MOVE                             R20 R2
      100 SETLIST                          R19 R20 1 [1]
      102 CALL                             R17 2 1
      103 GETUPVAL                         R18 7
      104 GETTABLEKS                       R18 R18 K17 ["useMemo"]
      106 NEWCLOSURE                       R19 P4
      107 CAPTURE                          UPVAL U15
      108 CAPTURE                          UPVAL U16
      109 CAPTURE                          VAL R2
      110 NEWTABLE                         R20 0 1
      112 MOVE                             R21 R2
      113 SETLIST                          R20 R21 1 [1]
      115 CALL                             R18 2 1
      116 GETUPVAL                         R19 17
      117 GETTABLEKS                       R19 R19 K1 ["get"]
      119 CALL                             R19 0 1
      120 SETTABLEKS                       R17 R19 K18 ["MigrateToStudioFoundation"]
      122 GETUPVAL                         R20 18
      123 MOVE                             R21 R19
      124 CALL                             R20 1 1
      125 GETUPVAL                         R21 19
      126 GETTABLEKS                       R21 R21 K1 ["get"]
      128 CALL                             R21 0 1
      129 SETTABLEKS                       R18 R21 K18 ["MigrateToStudioFoundation"]
      131 GETUPVAL                         R22 18
      132 MOVE                             R23 R21
      133 CALL                             R22 1 1
      134 LOADNIL                          R23
      135 LOADNIL                          R24
      136 GETUPVAL                         R25 20
      137 JUMPIFNOT                        R25 ; [+5]
      138 GETUPVAL                         R25 4
      139 LOADNIL                          R26
      140 CALL                             R25 1 2
      141 MOVE                             R23 R25
      142 MOVE                             R24 R26
      143 DUPTABLE                         R25 K22 [{"showVerifyAge", "showAgeRestricted", "showPlaces"}]
      144 SETTABLEKS                       R20 R25 K19 ["showVerifyAge"]
      146 SETTABLEKS                       R22 R25 K20 ["showAgeRestricted"]
      148 SETTABLEKS                       R24 R25 K21 ["showPlaces"]
      150 GETUPVAL                         R26 21
      151 CALL                             R26 0 1
      152 NEWTABLE                         R27 0 2
      154 GETUPVAL                         R28 7
      155 GETTABLEKS                       R28 R28 K23 ["createElement"]
      157 GETUPVAL                         R29 22
      158 GETTABLEKS                       R29 R29 K24 ["Provider"]
      160 DUPTABLE                         R30 K26 [{"value"}]
      161 SETTABLEKS                       R25 R30 K25 ["value"]
      163 CALL                             R28 2 1
      164 GETUPVAL                         R29 7
      165 GETTABLEKS                       R29 R29 K23 ["createElement"]
      167 GETUPVAL                         R30 23
      168 GETTABLEKS                       R30 R30 K24 ["Provider"]
      170 DUPTABLE                         R31 K26 [{"value"}]
      171 DUPTABLE                         R32 K29 [{"selectedCreator", "setSelectedCreator"}]
      172 SETTABLEKS                       R10 R32 K27 ["selectedCreator"]
      174 SETTABLEKS                       R12 R32 K28 ["setSelectedCreator"]
      176 SETTABLEKS                       R32 R31 K25 ["value"]
      178 CALL                             R29 2 -1
      179 SETLIST                          R27 R28 -1 [1]
      181 GETUPVAL                         R28 7
      182 GETTABLEKS                       R28 R28 K23 ["createElement"]
      184 GETUPVAL                         R29 24
      185 DUPTABLE                         R30 K31 [{"providers"}]
      186 SETTABLEKS                       R27 R30 K30 ["providers"]
      188 DUPTABLE                         R31 K40 [{"Wrapper", "PlacesDialog", "TutorialPopup", "TrustedConnectionRequestSnackbar", "TrustedConnectionLinkCopiedSnackbar", "SaveAsCopySuccessSnackbar", "SaveAsCopyFailureSnackbar", "SaveAsCopyPartialFailureSnackbar"}]
      189 GETUPVAL                         R32 7
      190 GETTABLEKS                       R32 R32 K23 ["createElement"]
      192 GETUPVAL                         R33 25
      193 DUPTABLE                         R34 K44 [{["LayoutOrder"], ["tag"] = "row size-full bg-surface-0"}]
      194 MOVE                             R35 R26
      195 CALL                             R35 0 1
      196 SETTABLEKS                       R35 R34 K41 ["LayoutOrder"]
      198 DUPTABLE                         R35 K48 [{"Menu", "Separator", "Page"}]
      199 GETUPVAL                         R36 7
      200 GETTABLEKS                       R36 R36 K23 ["createElement"]
      202 GETUPVAL                         R37 26
      203 DUPTABLE                         R38 K54 [{"LayoutOrder", "pages", "selectedPage", "onPageSwap", "isCollapsed", "toggleIsCollapsed"}]
      204 MOVE                             R39 R26
      205 CALL                             R39 0 1
      206 SETTABLEKS                       R39 R38 K41 ["LayoutOrder"]
      208 GETUPVAL                         R39 27
      209 SETTABLEKS                       R39 R38 K49 ["pages"]
      211 SETTABLEKS                       R6 R38 K50 ["selectedPage"]
      213 NEWCLOSURE                       R39 P5
      214 CAPTURE                          VAL R0
      215 CAPTURE                          UPVAL U28
      216 CAPTURE                          VAL R6
      217 CAPTURE                          UPVAL U8
      218 CAPTURE                          VAL R7
      219 SETTABLEKS                       R39 R38 K51 ["onPageSwap"]
      221 SETTABLEKS                       R14 R38 K52 ["isCollapsed"]
      223 SETTABLEKS                       R16 R38 K53 ["toggleIsCollapsed"]
      225 CALL                             R36 2 1
      226 SETTABLEKS                       R36 R35 K45 ["Menu"]
      228 GETUPVAL                         R36 7
      229 GETTABLEKS                       R36 R36 K23 ["createElement"]
      231 GETUPVAL                         R37 29
      232 DUPTABLE                         R38 K57 [{["isVertical"] = True, ["LayoutOrder"]}]
      233 MOVE                             R39 R26
      234 CALL                             R39 0 1
      235 SETTABLEKS                       R39 R38 K41 ["LayoutOrder"]
      237 CALL                             R36 2 1
      238 SETTABLEKS                       R36 R35 K46 ["Separator"]
      240 GETUPVAL                         R36 7
      241 GETTABLEKS                       R36 R36 K23 ["createElement"]
      243 GETUPVAL                         R37 25
      244 DUPTABLE                         R38 K59 [{["LayoutOrder"], ["tag"] = "align-x-center align-y-center fill size-full"}]
      245 MOVE                             R39 R26
      246 CALL                             R39 0 1
      247 SETTABLEKS                       R39 R38 K41 ["LayoutOrder"]
      249 GETUPVAL                         R39 7
      250 GETTABLEKS                       R39 R39 K23 ["createElement"]
      252 GETTABLEKS                       R40 R6 K60 ["PageComponent"]
      254 DUPTABLE                         R41 K61 [{"onPageSwap"}]
      255 NEWCLOSURE                       R42 P6
      256 CAPTURE                          UPVAL U8
      257 CAPTURE                          VAL R7
      258 CAPTURE                          UPVAL U30
      259 CAPTURE                          UPVAL U31
      260 CAPTURE                          UPVAL U12
      261 SETTABLEKS                       R42 R41 K51 ["onPageSwap"]
      263 CALL                             R39 2 -1
      264 CALL                             R36 -1 1
      265 SETTABLEKS                       R36 R35 K47 ["Page"]
      267 CALL                             R32 3 1
      268 SETTABLEKS                       R32 R31 K32 ["Wrapper"]
      270 GETUPVAL                         R33 20
      271 JUMPIFNOT                        R33 ; [+15]
      272 JUMPIFEQKNIL                     R23 ; [+14]
      274 GETUPVAL                         R32 7
      275 GETTABLEKS                       R32 R32 K23 ["createElement"]
      277 GETUPVAL                         R33 32
      278 DUPTABLE                         R34 K64 [{"cell", "onClose"}]
      279 SETTABLEKS                       R23 R34 K62 ["cell"]
      281 NEWCLOSURE                       R35 P7
      282 CAPTURE                          REF R24
      283 SETTABLEKS                       R35 R34 K63 ["onClose"]
      285 CALL                             R32 2 1
      286 JUMP                             ; [+1]
      287 LOADNIL                          R32
      288 SETTABLEKS                       R32 R31 K33 ["PlacesDialog"]
      290 JUMPIFNOT                        R4 ; [+24]
      291 GETUPVAL                         R33 33
      292 NAMECALL                         R33 R33 K65 ["getDaysSinceFirstUserLogin"]
      294 CALL                             R33 1 1
      295 LOADN                            R34 1
      296 JUMPIFNOTLE                      R33 R34 ; [+18]
      298 GETUPVAL                         R33 33
      299 NAMECALL                         R33 R33 K66 ["isTutorialPopupClosed"]
      301 CALL                             R33 1 1
      302 JUMPIF                           R33 ; [+12]
      303 GETUPVAL                         R32 7
      304 GETTABLEKS                       R32 R32 K23 ["createElement"]
      306 GETUPVAL                         R33 34
      307 DUPTABLE                         R34 K67 [{"onClose"}]
      308 NEWCLOSURE                       R35 P8
      309 CAPTURE                          VAL R5
      310 CAPTURE                          UPVAL U33
      311 SETTABLEKS                       R35 R34 K63 ["onClose"]
      313 CALL                             R32 2 1
      314 JUMP                             ; [+1]
      315 LOADNIL                          R32
      316 SETTABLEKS                       R32 R31 K34 ["TutorialPopup"]
      318 LOADK                            R35 K35 ["TrustedConnectionRequestSnackbar"]
      319 LOADK                            R36 K68 ["Message"]
      320 NAMECALL                         R33 R1 K69 ["getText"]
      322 CALL                             R33 3 1
      323 GETUPVAL                         R34 7
      324 GETTABLEKS                       R34 R34 K23 ["createElement"]
      326 GETUPVAL                         R35 35
      327 DUPTABLE                         R36 K77 [{["cpcChannel"] = "StartPageTeamCreateCollaborators", ["cpcEvent"] = "TrustedConnectionRequestSent", ["message"], ["dismissAfterSeconds"] = 1}]
      328 SETTABLEKS                       R33 R36 K74 ["message"]
      330 CALL                             R34 2 1
      331 MOVE                             R32 R34
      332 SETTABLEKS                       R32 R31 K35 ["TrustedConnectionRequestSnackbar"]
      334 LOADK                            R35 K36 ["TrustedConnectionLinkCopiedSnackbar"]
      335 LOADK                            R36 K68 ["Message"]
      336 NAMECALL                         R33 R1 K69 ["getText"]
      338 CALL                             R33 3 1
      339 GETUPVAL                         R34 7
      340 GETTABLEKS                       R34 R34 K23 ["createElement"]
      342 GETUPVAL                         R35 35
      343 DUPTABLE                         R36 K79 [{["cpcChannel"] = "StartPageTeamCreateCollaborators", ["cpcEvent"] = "TrustedConnectionLinkCopied", ["message"], ["dismissAfterSeconds"] = 1}]
      344 SETTABLEKS                       R33 R36 K74 ["message"]
      346 CALL                             R34 2 1
      347 MOVE                             R32 R34
      348 SETTABLEKS                       R32 R31 K36 ["TrustedConnectionLinkCopiedSnackbar"]
      350 LOADK                            R35 K37 ["SaveAsCopySuccessSnackbar"]
      351 LOADK                            R36 K68 ["Message"]
      352 NAMECALL                         R33 R1 K69 ["getText"]
      354 CALL                             R33 3 1
      355 GETUPVAL                         R34 7
      356 GETTABLEKS                       R34 R34 K23 ["createElement"]
      358 GETUPVAL                         R35 35
      359 DUPTABLE                         R36 K83 [{["cpcChannel"] = "StartPageSaveAsCopy", ["cpcEvent"] = "SaveAsCopySuccess", ["message"], ["dismissAfterSeconds"] = 3}]
      360 SETTABLEKS                       R33 R36 K74 ["message"]
      362 CALL                             R34 2 1
      363 MOVE                             R32 R34
      364 SETTABLEKS                       R32 R31 K37 ["SaveAsCopySuccessSnackbar"]
      366 LOADK                            R35 K38 ["SaveAsCopyFailureSnackbar"]
      367 LOADK                            R36 K68 ["Message"]
      368 NAMECALL                         R33 R1 K69 ["getText"]
      370 CALL                             R33 3 1
      371 GETUPVAL                         R34 7
      372 GETTABLEKS                       R34 R34 K23 ["createElement"]
      374 GETUPVAL                         R35 35
      375 DUPTABLE                         R36 K85 [{["cpcChannel"] = "StartPageSaveAsCopy", ["cpcEvent"] = "SaveAsCopyFailure", ["message"], ["dismissAfterSeconds"] = 3}]
      376 SETTABLEKS                       R33 R36 K74 ["message"]
      378 CALL                             R34 2 1
      379 MOVE                             R32 R34
      380 SETTABLEKS                       R32 R31 K38 ["SaveAsCopyFailureSnackbar"]
      382 LOADK                            R35 K39 ["SaveAsCopyPartialFailureSnackbar"]
      383 LOADK                            R36 K68 ["Message"]
      384 NAMECALL                         R33 R1 K69 ["getText"]
      386 CALL                             R33 3 1
      387 GETUPVAL                         R34 7
      388 GETTABLEKS                       R34 R34 K23 ["createElement"]
      390 GETUPVAL                         R35 35
      391 DUPTABLE                         R36 K87 [{["cpcChannel"] = "StartPageSaveAsCopy", ["cpcEvent"] = "SaveAsCopyPartialFailure", ["message"], ["dismissAfterSeconds"] = 3}]
      392 SETTABLEKS                       R33 R36 K74 ["message"]
      394 CALL                             R34 2 1
      395 MOVE                             R32 R34
      396 SETTABLEKS                       R32 R31 K39 ["SaveAsCopyPartialFailureSnackbar"]
      398 CALL                             R28 3 -1
      399 CLOSEUPVALS                      R24
      400 RETURN                           R28 -1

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
       18 GETTABLEKS                       R4 R1 K10 ["useRef"]
       20 GETIMPORT                        R5 K5 [require]
       22 GETTABLEKS                       R6 R0 K6 ["Packages"]
       24 GETTABLEKS                       R6 R6 K11 ["ReactUtils"]
       26 CALL                             R5 1 1
       27 GETTABLEKS                       R6 R5 K12 ["ContextStack"]
       29 GETIMPORT                        R7 K5 [require]
       31 GETTABLEKS                       R8 R0 K6 ["Packages"]
       33 GETTABLEKS                       R8 R8 K13 ["Framework"]
       35 CALL                             R7 1 1
       36 GETTABLEKS                       R8 R7 K14 ["Util"]
       38 GETTABLEKS                       R8 R8 K15 ["counter"]
       40 GETTABLEKS                       R9 R7 K16 ["UI"]
       42 GETTABLEKS                       R9 R9 K17 ["Hooks"]
       44 GETTABLEKS                       R10 R9 K18 ["RESTRICTED_useDialog"]
       46 GETTABLEKS                       R11 R7 K19 ["ContextServices"]
       48 GETTABLEKS                       R11 R11 K20 ["Localization"]
       50 GETTABLEKS                       R12 R7 K19 ["ContextServices"]
       52 GETTABLEKS                       R12 R12 K21 ["Plugin"]
       54 GETIMPORT                        R13 K5 [require]
       56 GETTABLEKS                       R14 R0 K22 ["Src"]
       58 GETTABLEKS                       R14 R14 K14 ["Util"]
       60 GETTABLEKS                       R14 R14 K23 ["Foundation"]
       62 CALL                             R13 1 1
       63 GETTABLEKS                       R14 R13 K24 ["View"]
       65 GETIMPORT                        R15 K5 [require]
       67 GETTABLEKS                       R16 R0 K22 ["Src"]
       69 GETTABLEKS                       R16 R16 K14 ["Util"]
       71 GETTABLEKS                       R16 R16 K25 ["Telemetry"]
       73 GETTABLEKS                       R16 R16 K26 ["TelemetryContext"]
       75 CALL                             R15 1 1
       76 GETIMPORT                        R16 K5 [require]
       78 GETTABLEKS                       R17 R0 K22 ["Src"]
       80 GETTABLEKS                       R17 R17 K14 ["Util"]
       82 GETTABLEKS                       R17 R17 K25 ["Telemetry"]
       84 GETTABLEKS                       R17 R17 K27 ["StartPageTelemetryEvent"]
       86 CALL                             R16 1 1
       87 GETIMPORT                        R17 K5 [require]
       89 GETTABLEKS                       R18 R0 K6 ["Packages"]
       91 GETTABLEKS                       R18 R18 K28 ["StudioFoundation"]
       93 CALL                             R17 1 1
       94 GETTABLEKS                       R18 R17 K17 ["Hooks"]
       96 GETTABLEKS                       R18 R18 K29 ["usePluginSetting"]
       98 GETTABLEKS                       R19 R17 K30 ["Components"]
      100 GETTABLEKS                       R19 R19 K31 ["Dialog"]
      102 GETTABLEKS                       R20 R17 K14 ["Util"]
      104 GETTABLEKS                       R20 R20 K32 ["StudioUri"]
      106 GETIMPORT                        R21 K5 [require]
      108 GETTABLEKS                       R22 R0 K22 ["Src"]
      110 GETTABLEKS                       R22 R22 K14 ["Util"]
      112 GETTABLEKS                       R22 R22 K33 ["AgeRestrictedDialog"]
      114 CALL                             R21 1 1
      115 GETIMPORT                        R22 K5 [require]
      117 GETTABLEKS                       R23 R0 K22 ["Src"]
      119 GETTABLEKS                       R23 R23 K14 ["Util"]
      121 GETTABLEKS                       R23 R23 K34 ["VerifyAgeDialog"]
      123 CALL                             R22 1 1
      124 GETIMPORT                        R23 K5 [require]
      126 GETTABLEKS                       R24 R0 K22 ["Src"]
      128 GETTABLEKS                       R24 R24 K23 ["Foundation"]
      130 GETTABLEKS                       R24 R24 K30 ["Components"]
      132 GETTABLEKS                       R24 R24 K35 ["PageMenu"]
      134 CALL                             R23 1 1
      135 GETIMPORT                        R24 K5 [require]
      137 GETTABLEKS                       R25 R0 K22 ["Src"]
      139 GETTABLEKS                       R25 R25 K23 ["Foundation"]
      141 GETTABLEKS                       R25 R25 K30 ["Components"]
      143 GETTABLEKS                       R25 R25 K36 ["Pages"]
      145 CALL                             R24 1 1
      146 GETIMPORT                        R25 K5 [require]
      148 GETTABLEKS                       R26 R0 K22 ["Src"]
      150 GETTABLEKS                       R26 R26 K23 ["Foundation"]
      152 GETTABLEKS                       R26 R26 K30 ["Components"]
      154 GETTABLEKS                       R26 R26 K37 ["Separator"]
      156 CALL                             R25 1 1
      157 GETIMPORT                        R26 K5 [require]
      159 GETTABLEKS                       R27 R0 K22 ["Src"]
      161 GETTABLEKS                       R27 R27 K23 ["Foundation"]
      163 GETTABLEKS                       R27 R27 K30 ["Components"]
      165 GETTABLEKS                       R27 R27 K38 ["TutorialPopup"]
      167 CALL                             R26 1 1
      168 GETIMPORT                        R27 K5 [require]
      170 GETTABLEKS                       R28 R0 K22 ["Src"]
      172 GETTABLEKS                       R28 R28 K23 ["Foundation"]
      174 GETTABLEKS                       R28 R28 K30 ["Components"]
      176 GETTABLEKS                       R28 R28 K39 ["PlacesDialog"]
      178 CALL                             R27 1 1
      179 GETIMPORT                        R28 K5 [require]
      181 GETTABLEKS                       R29 R0 K22 ["Src"]
      183 GETTABLEKS                       R29 R29 K30 ["Components"]
      185 GETTABLEKS                       R29 R29 K40 ["Shimmer"]
      187 CALL                             R28 1 1
      188 GETIMPORT                        R29 K5 [require]
      190 GETTABLEKS                       R30 R0 K22 ["Src"]
      192 GETTABLEKS                       R30 R30 K30 ["Components"]
      194 GETTABLEKS                       R30 R30 K41 ["EphemeralSnackbar"]
      196 CALL                             R29 1 1
      197 GETIMPORT                        R30 K5 [require]
      199 GETTABLEKS                       R31 R0 K22 ["Src"]
      201 GETTABLEKS                       R31 R31 K42 ["Types"]
      203 CALL                             R30 1 1
      204 GETIMPORT                        R31 K5 [require]
      206 GETTABLEKS                       R32 R0 K22 ["Src"]
      208 GETTABLEKS                       R32 R32 K43 ["Contexts"]
      210 GETTABLEKS                       R32 R32 K44 ["SelectedCreator"]
      212 CALL                             R31 1 1
      213 GETIMPORT                        R32 K5 [require]
      215 GETTABLEKS                       R33 R0 K22 ["Src"]
      217 GETTABLEKS                       R33 R33 K17 ["Hooks"]
      219 GETTABLEKS                       R33 R33 K45 ["useUsername"]
      221 CALL                             R32 1 1
      222 GETIMPORT                        R33 K5 [require]
      224 GETTABLEKS                       R34 R0 K22 ["Src"]
      226 GETTABLEKS                       R34 R34 K46 ["SharedFlags"]
      228 GETTABLEKS                       R34 R34 K47 ["getFFlagLuaStartPageViewPlacesDialog"]
      230 CALL                             R33 1 1
      231 CALL                             R33 0 1
      232 GETIMPORT                        R34 K5 [require]
      234 GETTABLEKS                       R35 R0 K22 ["Src"]
      236 GETTABLEKS                       R35 R35 K46 ["SharedFlags"]
      238 GETTABLEKS                       R35 R35 K48 ["getFFlagLuaStartPageRefreshRecentsOnRegistryUpdate"]
      240 CALL                             R34 1 1
      241 CALL                             R34 0 1
      242 GETTABLEN                        R35 R24 1
      243 GETTABLEN                        R36 R24 2
      244 GETTABLEN                        R37 R24 3
      245 GETTABLEN                        R38 R24 4
      246 GETIMPORT                        R39 K5 [require]
      248 GETTABLEKS                       R40 R0 K22 ["Src"]
      250 GETTABLEKS                       R40 R40 K49 ["Network"]
      252 GETTABLEKS                       R40 R40 K50 ["GameCache"]
      254 CALL                             R39 1 1
      255 GETIMPORT                        R40 K5 [require]
      257 GETTABLEKS                       R41 R0 K22 ["Src"]
      259 GETTABLEKS                       R41 R41 K14 ["Util"]
      261 GETTABLEKS                       R41 R41 K51 ["Dialogs"]
      263 CALL                             R40 1 1
      264 GETIMPORT                        R41 K5 [require]
      266 GETTABLEKS                       R42 R0 K22 ["Src"]
      268 GETTABLEKS                       R42 R42 K14 ["Util"]
      270 GETTABLEKS                       R42 R42 K52 ["Services"]
      272 CALL                             R41 1 1
      273 GETTABLEKS                       R42 R41 K53 ["StartPageManager"]
      275 GETTABLEKS                       R43 R41 K54 ["StudioService"]
      277 DUPCLOSURE                       R44 K55 [PROTO_0]
      278 CAPTURE                          VAL R1
      279 CAPTURE                          VAL R29
      280 DUPCLOSURE                       R45 K56 [PROTO_11]
      281 CAPTURE                          VAL R15
      282 CAPTURE                          VAL R11
      283 CAPTURE                          VAL R12
      284 CAPTURE                          VAL R32
      285 CAPTURE                          VAL R2
      286 CAPTURE                          VAL R36
      287 CAPTURE                          VAL R43
      288 CAPTURE                          VAL R1
      289 CAPTURE                          VAL R28
      290 CAPTURE                          VAL R4
      291 CAPTURE                          VAL R3
      292 CAPTURE                          VAL R34
      293 CAPTURE                          VAL R35
      294 CAPTURE                          VAL R39
      295 CAPTURE                          VAL R18
      296 CAPTURE                          VAL R19
      297 CAPTURE                          VAL R20
      298 CAPTURE                          VAL R22
      299 CAPTURE                          VAL R10
      300 CAPTURE                          VAL R21
      301 CAPTURE                          VAL R33
      302 CAPTURE                          VAL R8
      303 CAPTURE                          VAL R40
      304 CAPTURE                          VAL R31
      305 CAPTURE                          VAL R6
      306 CAPTURE                          VAL R14
      307 CAPTURE                          VAL R23
      308 CAPTURE                          VAL R24
      309 CAPTURE                          VAL R16
      310 CAPTURE                          VAL R25
      311 CAPTURE                          VAL R37
      312 CAPTURE                          VAL R38
      313 CAPTURE                          VAL R27
      314 CAPTURE                          VAL R42
      315 CAPTURE                          VAL R26
      316 CAPTURE                          VAL R29
      317 RETURN                           R45 1
