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
      150 NEWCLOSURE                       R26 P5
      151 CAPTURE                          VAL R0
      152 CAPTURE                          UPVAL U21
      153 CAPTURE                          VAL R6
      154 CAPTURE                          UPVAL U8
      155 CAPTURE                          VAL R7
      156 GETUPVAL                         R27 22
      157 CALL                             R27 0 1
      158 NEWTABLE                         R28 0 2
      160 GETUPVAL                         R29 7
      161 GETTABLEKS                       R29 R29 K23 ["createElement"]
      163 GETUPVAL                         R30 23
      164 GETTABLEKS                       R30 R30 K24 ["Provider"]
      166 DUPTABLE                         R31 K26 [{"value"}]
      167 SETTABLEKS                       R25 R31 K25 ["value"]
      169 CALL                             R29 2 1
      170 GETUPVAL                         R30 7
      171 GETTABLEKS                       R30 R30 K23 ["createElement"]
      173 GETUPVAL                         R31 24
      174 GETTABLEKS                       R31 R31 K24 ["Provider"]
      176 DUPTABLE                         R32 K26 [{"value"}]
      177 DUPTABLE                         R33 K29 [{"selectedCreator", "setSelectedCreator"}]
      178 SETTABLEKS                       R10 R33 K27 ["selectedCreator"]
      180 SETTABLEKS                       R12 R33 K28 ["setSelectedCreator"]
      182 SETTABLEKS                       R33 R32 K25 ["value"]
      184 CALL                             R30 2 -1
      185 SETLIST                          R28 R29 -1 [1]
      187 GETUPVAL                         R29 7
      188 GETTABLEKS                       R29 R29 K23 ["createElement"]
      190 GETUPVAL                         R30 25
      191 DUPTABLE                         R31 K31 [{"providers"}]
      192 SETTABLEKS                       R28 R31 K30 ["providers"]
      194 DUPTABLE                         R32 K40 [{"Wrapper", "PlacesDialog", "TutorialPopup", "TrustedConnectionRequestSnackbar", "TrustedConnectionLinkCopiedSnackbar", "SaveAsCopySuccessSnackbar", "SaveAsCopyFailureSnackbar", "SaveAsCopyPartialFailureSnackbar"}]
      195 GETUPVAL                         R33 7
      196 GETTABLEKS                       R33 R33 K23 ["createElement"]
      198 GETUPVAL                         R34 26
      199 DUPTABLE                         R35 K44 [{["LayoutOrder"], ["tag"] = "row size-full bg-surface-0"}]
      200 MOVE                             R36 R27
      201 CALL                             R36 0 1
      202 SETTABLEKS                       R36 R35 K41 ["LayoutOrder"]
      204 DUPTABLE                         R36 K48 [{"Menu", "Separator", "Page"}]
      205 GETUPVAL                         R37 7
      206 GETTABLEKS                       R37 R37 K23 ["createElement"]
      208 GETUPVAL                         R39 27
      209 JUMPIFNOT                        R39 ; [+2]
      210 GETUPVAL                         R38 28
      211 JUMP                             ; [+1]
      212 GETUPVAL                         R38 29
      213 DUPTABLE                         R39 K54 [{"LayoutOrder", "pages", "selectedPage", "onPageSwap", "isCollapsed", "toggleIsCollapsed"}]
      214 MOVE                             R40 R27
      215 CALL                             R40 0 1
      216 SETTABLEKS                       R40 R39 K41 ["LayoutOrder"]
      218 GETUPVAL                         R40 30
      219 SETTABLEKS                       R40 R39 K49 ["pages"]
      221 SETTABLEKS                       R6 R39 K50 ["selectedPage"]
      223 SETTABLEKS                       R26 R39 K51 ["onPageSwap"]
      225 SETTABLEKS                       R14 R39 K52 ["isCollapsed"]
      227 SETTABLEKS                       R16 R39 K53 ["toggleIsCollapsed"]
      229 CALL                             R37 2 1
      230 SETTABLEKS                       R37 R36 K45 ["Menu"]
      232 GETUPVAL                         R38 27
      233 JUMPIFNOT                        R38 ; [+2]
      234 LOADNIL                          R37
      235 JUMP                             ; [+10]
      236 GETUPVAL                         R37 7
      237 GETTABLEKS                       R37 R37 K23 ["createElement"]
      239 GETUPVAL                         R38 31
      240 DUPTABLE                         R39 K57 [{["isVertical"] = True, ["LayoutOrder"]}]
      241 MOVE                             R40 R27
      242 CALL                             R40 0 1
      243 SETTABLEKS                       R40 R39 K41 ["LayoutOrder"]
      245 CALL                             R37 2 1
      246 SETTABLEKS                       R37 R36 K46 ["Separator"]
      248 GETUPVAL                         R37 7
      249 GETTABLEKS                       R37 R37 K23 ["createElement"]
      251 GETUPVAL                         R38 26
      252 DUPTABLE                         R39 K59 [{["LayoutOrder"], ["tag"] = "align-x-center align-y-center fill size-full"}]
      253 MOVE                             R40 R27
      254 CALL                             R40 0 1
      255 SETTABLEKS                       R40 R39 K41 ["LayoutOrder"]
      257 GETUPVAL                         R40 7
      258 GETTABLEKS                       R40 R40 K23 ["createElement"]
      260 GETTABLEKS                       R41 R6 K60 ["PageComponent"]
      262 DUPTABLE                         R42 K61 [{"onPageSwap"}]
      263 NEWCLOSURE                       R43 P6
      264 CAPTURE                          UPVAL U8
      265 CAPTURE                          VAL R7
      266 CAPTURE                          UPVAL U32
      267 CAPTURE                          UPVAL U33
      268 CAPTURE                          UPVAL U12
      269 SETTABLEKS                       R43 R42 K51 ["onPageSwap"]
      271 CALL                             R40 2 -1
      272 CALL                             R37 -1 1
      273 SETTABLEKS                       R37 R36 K47 ["Page"]
      275 CALL                             R33 3 1
      276 SETTABLEKS                       R33 R32 K32 ["Wrapper"]
      278 GETUPVAL                         R34 20
      279 JUMPIFNOT                        R34 ; [+15]
      280 JUMPIFEQKNIL                     R23 ; [+14]
      282 GETUPVAL                         R33 7
      283 GETTABLEKS                       R33 R33 K23 ["createElement"]
      285 GETUPVAL                         R34 34
      286 DUPTABLE                         R35 K64 [{"cell", "onClose"}]
      287 SETTABLEKS                       R23 R35 K62 ["cell"]
      289 NEWCLOSURE                       R36 P7
      290 CAPTURE                          REF R24
      291 SETTABLEKS                       R36 R35 K63 ["onClose"]
      293 CALL                             R33 2 1
      294 JUMP                             ; [+1]
      295 LOADNIL                          R33
      296 SETTABLEKS                       R33 R32 K33 ["PlacesDialog"]
      298 JUMPIFNOT                        R4 ; [+24]
      299 GETUPVAL                         R34 35
      300 NAMECALL                         R34 R34 K65 ["getDaysSinceFirstUserLogin"]
      302 CALL                             R34 1 1
      303 LOADN                            R35 1
      304 JUMPIFNOTLE                      R34 R35 ; [+18]
      306 GETUPVAL                         R34 35
      307 NAMECALL                         R34 R34 K66 ["isTutorialPopupClosed"]
      309 CALL                             R34 1 1
      310 JUMPIF                           R34 ; [+12]
      311 GETUPVAL                         R33 7
      312 GETTABLEKS                       R33 R33 K23 ["createElement"]
      314 GETUPVAL                         R34 36
      315 DUPTABLE                         R35 K67 [{"onClose"}]
      316 NEWCLOSURE                       R36 P8
      317 CAPTURE                          VAL R5
      318 CAPTURE                          UPVAL U35
      319 SETTABLEKS                       R36 R35 K63 ["onClose"]
      321 CALL                             R33 2 1
      322 JUMP                             ; [+1]
      323 LOADNIL                          R33
      324 SETTABLEKS                       R33 R32 K34 ["TutorialPopup"]
      326 LOADK                            R36 K35 ["TrustedConnectionRequestSnackbar"]
      327 LOADK                            R37 K68 ["Message"]
      328 NAMECALL                         R34 R1 K69 ["getText"]
      330 CALL                             R34 3 1
      331 GETUPVAL                         R35 7
      332 GETTABLEKS                       R35 R35 K23 ["createElement"]
      334 GETUPVAL                         R36 37
      335 DUPTABLE                         R37 K77 [{["cpcChannel"] = "StartPageTeamCreateCollaborators", ["cpcEvent"] = "TrustedConnectionRequestSent", ["message"], ["dismissAfterSeconds"] = 1}]
      336 SETTABLEKS                       R34 R37 K74 ["message"]
      338 CALL                             R35 2 1
      339 MOVE                             R33 R35
      340 SETTABLEKS                       R33 R32 K35 ["TrustedConnectionRequestSnackbar"]
      342 LOADK                            R36 K36 ["TrustedConnectionLinkCopiedSnackbar"]
      343 LOADK                            R37 K68 ["Message"]
      344 NAMECALL                         R34 R1 K69 ["getText"]
      346 CALL                             R34 3 1
      347 GETUPVAL                         R35 7
      348 GETTABLEKS                       R35 R35 K23 ["createElement"]
      350 GETUPVAL                         R36 37
      351 DUPTABLE                         R37 K79 [{["cpcChannel"] = "StartPageTeamCreateCollaborators", ["cpcEvent"] = "TrustedConnectionLinkCopied", ["message"], ["dismissAfterSeconds"] = 1}]
      352 SETTABLEKS                       R34 R37 K74 ["message"]
      354 CALL                             R35 2 1
      355 MOVE                             R33 R35
      356 SETTABLEKS                       R33 R32 K36 ["TrustedConnectionLinkCopiedSnackbar"]
      358 LOADK                            R36 K37 ["SaveAsCopySuccessSnackbar"]
      359 LOADK                            R37 K68 ["Message"]
      360 NAMECALL                         R34 R1 K69 ["getText"]
      362 CALL                             R34 3 1
      363 GETUPVAL                         R35 7
      364 GETTABLEKS                       R35 R35 K23 ["createElement"]
      366 GETUPVAL                         R36 37
      367 DUPTABLE                         R37 K83 [{["cpcChannel"] = "StartPageSaveAsCopy", ["cpcEvent"] = "SaveAsCopySuccess", ["message"], ["dismissAfterSeconds"] = 3}]
      368 SETTABLEKS                       R34 R37 K74 ["message"]
      370 CALL                             R35 2 1
      371 MOVE                             R33 R35
      372 SETTABLEKS                       R33 R32 K37 ["SaveAsCopySuccessSnackbar"]
      374 LOADK                            R36 K38 ["SaveAsCopyFailureSnackbar"]
      375 LOADK                            R37 K68 ["Message"]
      376 NAMECALL                         R34 R1 K69 ["getText"]
      378 CALL                             R34 3 1
      379 GETUPVAL                         R35 7
      380 GETTABLEKS                       R35 R35 K23 ["createElement"]
      382 GETUPVAL                         R36 37
      383 DUPTABLE                         R37 K85 [{["cpcChannel"] = "StartPageSaveAsCopy", ["cpcEvent"] = "SaveAsCopyFailure", ["message"], ["dismissAfterSeconds"] = 3}]
      384 SETTABLEKS                       R34 R37 K74 ["message"]
      386 CALL                             R35 2 1
      387 MOVE                             R33 R35
      388 SETTABLEKS                       R33 R32 K38 ["SaveAsCopyFailureSnackbar"]
      390 LOADK                            R36 K39 ["SaveAsCopyPartialFailureSnackbar"]
      391 LOADK                            R37 K68 ["Message"]
      392 NAMECALL                         R34 R1 K69 ["getText"]
      394 CALL                             R34 3 1
      395 GETUPVAL                         R35 7
      396 GETTABLEKS                       R35 R35 K23 ["createElement"]
      398 GETUPVAL                         R36 37
      399 DUPTABLE                         R37 K87 [{["cpcChannel"] = "StartPageSaveAsCopy", ["cpcEvent"] = "SaveAsCopyPartialFailure", ["message"], ["dismissAfterSeconds"] = 3}]
      400 SETTABLEKS                       R34 R37 K74 ["message"]
      402 CALL                             R35 2 1
      403 MOVE                             R33 R35
      404 SETTABLEKS                       R33 R32 K39 ["SaveAsCopyPartialFailureSnackbar"]
      406 CALL                             R29 3 -1
      407 CLOSEUPVALS                      R24
      408 RETURN                           R29 -1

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
      143 GETTABLEKS                       R25 R25 K35 ["PageMenu"]
      145 GETTABLEKS                       R25 R25 K36 ["PageNavigationRail"]
      147 CALL                             R24 1 1
      148 GETIMPORT                        R25 K5 [require]
      150 GETTABLEKS                       R26 R0 K22 ["Src"]
      152 GETTABLEKS                       R26 R26 K23 ["Foundation"]
      154 GETTABLEKS                       R26 R26 K30 ["Components"]
      156 GETTABLEKS                       R26 R26 K37 ["Pages"]
      158 CALL                             R25 1 1
      159 GETIMPORT                        R26 K5 [require]
      161 GETTABLEKS                       R27 R0 K22 ["Src"]
      163 GETTABLEKS                       R27 R27 K23 ["Foundation"]
      165 GETTABLEKS                       R27 R27 K30 ["Components"]
      167 GETTABLEKS                       R27 R27 K38 ["Separator"]
      169 CALL                             R26 1 1
      170 GETIMPORT                        R27 K5 [require]
      172 GETTABLEKS                       R28 R0 K22 ["Src"]
      174 GETTABLEKS                       R28 R28 K23 ["Foundation"]
      176 GETTABLEKS                       R28 R28 K30 ["Components"]
      178 GETTABLEKS                       R28 R28 K39 ["TutorialPopup"]
      180 CALL                             R27 1 1
      181 GETIMPORT                        R28 K5 [require]
      183 GETTABLEKS                       R29 R0 K22 ["Src"]
      185 GETTABLEKS                       R29 R29 K23 ["Foundation"]
      187 GETTABLEKS                       R29 R29 K30 ["Components"]
      189 GETTABLEKS                       R29 R29 K40 ["PlacesDialog"]
      191 CALL                             R28 1 1
      192 GETIMPORT                        R29 K5 [require]
      194 GETTABLEKS                       R30 R0 K22 ["Src"]
      196 GETTABLEKS                       R30 R30 K30 ["Components"]
      198 GETTABLEKS                       R30 R30 K41 ["Shimmer"]
      200 CALL                             R29 1 1
      201 GETIMPORT                        R30 K5 [require]
      203 GETTABLEKS                       R31 R0 K22 ["Src"]
      205 GETTABLEKS                       R31 R31 K30 ["Components"]
      207 GETTABLEKS                       R31 R31 K42 ["EphemeralSnackbar"]
      209 CALL                             R30 1 1
      210 GETIMPORT                        R31 K5 [require]
      212 GETTABLEKS                       R32 R0 K22 ["Src"]
      214 GETTABLEKS                       R32 R32 K43 ["Types"]
      216 CALL                             R31 1 1
      217 GETIMPORT                        R32 K5 [require]
      219 GETTABLEKS                       R33 R0 K22 ["Src"]
      221 GETTABLEKS                       R33 R33 K44 ["Contexts"]
      223 GETTABLEKS                       R33 R33 K45 ["SelectedCreator"]
      225 CALL                             R32 1 1
      226 GETIMPORT                        R33 K5 [require]
      228 GETTABLEKS                       R34 R0 K22 ["Src"]
      230 GETTABLEKS                       R34 R34 K17 ["Hooks"]
      232 GETTABLEKS                       R34 R34 K46 ["useUsername"]
      234 CALL                             R33 1 1
      235 GETIMPORT                        R34 K5 [require]
      237 GETTABLEKS                       R35 R0 K22 ["Src"]
      239 GETTABLEKS                       R35 R35 K47 ["SharedFlags"]
      241 GETTABLEKS                       R35 R35 K48 ["getFFlagLuaStartPageViewPlacesDialog"]
      243 CALL                             R34 1 1
      244 CALL                             R34 0 1
      245 GETIMPORT                        R35 K5 [require]
      247 GETTABLEKS                       R36 R0 K22 ["Src"]
      249 GETTABLEKS                       R36 R36 K47 ["SharedFlags"]
      251 GETTABLEKS                       R36 R36 K49 ["getFFlagLuaStartPageRefreshRecentsOnRegistryUpdate"]
      253 CALL                             R35 1 1
      254 CALL                             R35 0 1
      255 GETIMPORT                        R36 K5 [require]
      257 GETTABLEKS                       R37 R0 K22 ["Src"]
      259 GETTABLEKS                       R37 R37 K47 ["SharedFlags"]
      261 GETTABLEKS                       R37 R37 K50 ["getFFlagLuaStartPageNavigationRail"]
      263 CALL                             R36 1 1
      264 CALL                             R36 0 1
      265 GETTABLEN                        R37 R25 1
      266 GETTABLEN                        R38 R25 2
      267 GETTABLEN                        R39 R25 3
      268 GETTABLEN                        R40 R25 4
      269 GETIMPORT                        R41 K5 [require]
      271 GETTABLEKS                       R42 R0 K22 ["Src"]
      273 GETTABLEKS                       R42 R42 K51 ["Network"]
      275 GETTABLEKS                       R42 R42 K52 ["GameCache"]
      277 CALL                             R41 1 1
      278 GETIMPORT                        R42 K5 [require]
      280 GETTABLEKS                       R43 R0 K22 ["Src"]
      282 GETTABLEKS                       R43 R43 K14 ["Util"]
      284 GETTABLEKS                       R43 R43 K53 ["Dialogs"]
      286 CALL                             R42 1 1
      287 GETIMPORT                        R43 K5 [require]
      289 GETTABLEKS                       R44 R0 K22 ["Src"]
      291 GETTABLEKS                       R44 R44 K14 ["Util"]
      293 GETTABLEKS                       R44 R44 K54 ["Services"]
      295 CALL                             R43 1 1
      296 GETTABLEKS                       R44 R43 K55 ["StartPageManager"]
      298 GETTABLEKS                       R45 R43 K56 ["StudioService"]
      300 DUPCLOSURE                       R46 K57 [PROTO_0]
      301 CAPTURE                          VAL R1
      302 CAPTURE                          VAL R30
      303 DUPCLOSURE                       R47 K58 [PROTO_11]
      304 CAPTURE                          VAL R15
      305 CAPTURE                          VAL R11
      306 CAPTURE                          VAL R12
      307 CAPTURE                          VAL R33
      308 CAPTURE                          VAL R2
      309 CAPTURE                          VAL R38
      310 CAPTURE                          VAL R45
      311 CAPTURE                          VAL R1
      312 CAPTURE                          VAL R29
      313 CAPTURE                          VAL R4
      314 CAPTURE                          VAL R3
      315 CAPTURE                          VAL R35
      316 CAPTURE                          VAL R37
      317 CAPTURE                          VAL R41
      318 CAPTURE                          VAL R18
      319 CAPTURE                          VAL R19
      320 CAPTURE                          VAL R20
      321 CAPTURE                          VAL R22
      322 CAPTURE                          VAL R10
      323 CAPTURE                          VAL R21
      324 CAPTURE                          VAL R34
      325 CAPTURE                          VAL R16
      326 CAPTURE                          VAL R8
      327 CAPTURE                          VAL R42
      328 CAPTURE                          VAL R32
      329 CAPTURE                          VAL R6
      330 CAPTURE                          VAL R14
      331 CAPTURE                          VAL R36
      332 CAPTURE                          VAL R24
      333 CAPTURE                          VAL R23
      334 CAPTURE                          VAL R25
      335 CAPTURE                          VAL R26
      336 CAPTURE                          VAL R39
      337 CAPTURE                          VAL R40
      338 CAPTURE                          VAL R28
      339 CAPTURE                          VAL R44
      340 CAPTURE                          VAL R27
      341 CAPTURE                          VAL R30
      342 RETURN                           R47 1
