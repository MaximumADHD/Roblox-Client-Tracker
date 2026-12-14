PROTO_0:
        0 DUPTABLE                         R1 K5 [{"Id", "Key", "Label", "Text", "Type"}]
        1 GETTABLEKS                       R2 R0 K3 ["Text"]
        3 SETTABLEKS                       R2 R1 K0 ["Id"]
        5 GETTABLEKS                       R2 R0 K1 ["Key"]
        7 SETTABLEKS                       R2 R1 K1 ["Key"]
        9 GETTABLEKS                       R2 R0 K3 ["Text"]
       11 SETTABLEKS                       R2 R1 K2 ["Label"]
       13 GETTABLEKS                       R2 R0 K3 ["Text"]
       15 SETTABLEKS                       R2 R1 K3 ["Text"]
       17 GETTABLEKS                       R2 R0 K4 ["Type"]
       19 SETTABLEKS                       R2 R1 K4 ["Type"]
       21 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["Key"]
        2 GETUPVAL                         R3 0
        3 JUMPIFEQ                         R2 R3 ; [+34]
        5 GETTABLEKS                       R2 R0 K0 ["Key"]
        7 SETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R0 K1 ["Type"]
       10 SETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R0 K2 ["Text"]
       13 SETUPVAL                         R2 2
       14 GETUPVAL                         R2 3
       15 GETTABLEKS                       R2 R2 K3 ["props"]
       17 GETTABLEKS                       R2 R2 K4 ["DispatchLoadExistingGames"]
       19 GETTABLEKS                       R3 R0 K1 ["Type"]
       21 GETTABLEKS                       R4 R0 K0 ["Key"]
       23 LOADNIL                          R5
       24 GETUPVAL                         R6 3
       25 GETTABLEKS                       R6 R6 K3 ["props"]
       27 GETTABLEKS                       R6 R6 K5 ["IsPublish"]
       29 CALL                             R2 4 0
       30 GETUPVAL                         R2 3
       31 GETTABLEKS                       R2 R2 K3 ["props"]
       33 GETTABLEKS                       R2 R2 K6 ["DispatchSetSelectedGroup"]
       35 GETTABLEKS                       R3 R0 K0 ["Key"]
       37 CALL                             R2 1 0
       38 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"searchTerm"}]
        2 SETTABLEKS                       R0 R3 K0 ["searchTerm"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R1 K6 [{[1] = "", ["headerHeight"] = 100, ["controlsWidth"] = 0}]
        1 SETTABLEKS                       R1 R0 K7 ["state"]
        3 GETTABLEKS                       R1 R0 K8 ["props"]
        5 GETTABLEKS                       R1 R1 K9 ["DispatchLoadExistingGames"]
        7 GETUPVAL                         R2 0
        8 GETUPVAL                         R3 1
        9 LOADNIL                          R4
       10 GETTABLEKS                       R5 R0 K8 ["props"]
       12 GETTABLEKS                       R5 R5 K10 ["IsPublish"]
       14 CALL                             R1 4 0
       15 GETTABLEKS                       R1 R0 K8 ["props"]
       17 GETTABLEKS                       R1 R1 K11 ["DispatchLoadGroups"]
       19 GETTABLEKS                       R2 R0 K8 ["props"]
       21 GETTABLEKS                       R2 R2 K10 ["IsPublish"]
       23 CALL                             R1 1 0
       24 DUPCLOSURE                       R1 K12 [PROTO_0]
       25 SETTABLEKS                       R1 R0 K13 ["createContentForSelectInput"]
       27 NEWCLOSURE                       R1 P1
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U0
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R1 R0 K14 ["onItemActivated"]
       34 GETUPVAL                         R1 3
       35 GETTABLEKS                       R1 R1 K15 ["createRef"]
       37 CALL                             R1 0 1
       38 SETTABLEKS                       R1 R0 K16 ["headerRef"]
       40 GETUPVAL                         R1 3
       41 GETTABLEKS                       R1 R1 K15 ["createRef"]
       43 CALL                             R1 0 1
       44 SETTABLEKS                       R1 R0 K17 ["controlsRef"]
       46 NEWCLOSURE                       R1 P2
       47 CAPTURE                          VAL R0
       48 SETTABLEKS                       R1 R0 K18 ["OnSearchRequested"]
       50 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["headerRef"]
        2 NAMECALL                         R1 R1 K1 ["getValue"]
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R2 R0 K2 ["controlsRef"]
        7 NAMECALL                         R2 R2 K1 ["getValue"]
        9 CALL                             R2 1 1
       10 JUMPIFNOT                        R1 ; [+17]
       11 JUMPIFNOT                        R2 ; [+16]
       12 DUPTABLE                         R5 K5 [{"headerHeight", "controlsWidth"}]
       13 GETTABLEKS                       R6 R1 K6 ["AbsoluteSize"]
       15 GETTABLEKS                       R6 R6 K7 ["Y"]
       17 SETTABLEKS                       R6 R5 K3 ["headerHeight"]
       19 GETTABLEKS                       R6 R2 K6 ["AbsoluteSize"]
       21 GETTABLEKS                       R6 R6 K8 ["X"]
       23 SETTABLEKS                       R6 R5 K4 ["controlsWidth"]
       25 NAMECALL                         R3 R0 K9 ["setState"]
       27 CALL                             R3 2 0
       28 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+12]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETUPVAL                         R0 2
        5 JUMPIFNOT                        R0 ; [+8]
        6 GETUPVAL                         R0 3
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 2
        9 GETUPVAL                         R3 0
       10 GETUPVAL                         R4 4
       11 GETTABLEKS                       R4 R4 K0 ["IsPublish"]
       13 CALL                             R0 4 0
       14 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 LOADNIL                          R3
        4 GETUPVAL                         R4 3
        5 GETTABLEKS                       R4 R4 K0 ["IsPublish"]
        7 CALL                             R0 4 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["OnClose"]
        8 GETTABLEKS                       R5 R1 K4 ["Games"]
       10 GETTABLEKS                       R6 R1 K5 ["NextPageCursor"]
       12 GETTABLEKS                       R7 R1 K6 ["Groups"]
       14 GETTABLEKS                       R8 R1 K7 ["CurrentGameMinAge"]
       16 JUMPIFNOT                        R8 ; [+9]
       17 GETTABLEKS                       R9 R1 K7 ["CurrentGameMinAge"]
       19 GETUPVAL                         R10 0
       20 GETTABLEKS                       R10 R10 K8 ["MINIMUM_AGE"]
       22 JUMPIFLE                         R10 R9 ; [+2]
       24 LOADB                            R8 0 +1
       25 LOADB                            R8 1
       26 GETTABLEKS                       R9 R1 K9 ["DispatchLoadExistingGames"]
       28 GETTABLEKS                       R10 R1 K10 ["OpenChoosePlacePage"]
       30 GETUPVAL                         R12 1
       31 JUMPIFNOT                        R12 ; [+6]
       32 LOADK                            R13 K11 ["GroupDropdown"]
       33 LOADK                            R14 K12 ["MyExperiences"]
       34 NAMECALL                         R11 R3 K13 ["getText"]
       36 CALL                             R11 3 1
       37 JUMP                             ; [+5]
       38 LOADK                            R13 K11 ["GroupDropdown"]
       39 LOADK                            R14 K14 ["MyGames"]
       40 NAMECALL                         R11 R3 K13 ["getText"]
       42 CALL                             R11 3 1
       43 NEWTABLE                         R12 0 1
       45 DUPTABLE                         R13 K18 [{"Type", "Key", "Text"}]
       46 GETUPVAL                         R14 0
       47 GETTABLEKS                       R14 R14 K19 ["SUBJECT_TYPE"]
       49 GETTABLEKS                       R14 R14 K20 ["USER"]
       51 SETTABLEKS                       R14 R13 K15 ["Type"]
       53 GETUPVAL                         R14 2
       54 NAMECALL                         R14 R14 K21 ["GetUserId"]
       56 CALL                             R14 1 1
       57 SETTABLEKS                       R14 R13 K16 ["Key"]
       59 SETTABLEKS                       R11 R13 K17 ["Text"]
       61 SETLIST                          R12 R13 1 [1]
       63 JUMPIFNOT                        R7 ; [+35]
       64 GETIMPORT                        R13 K23 [next]
       66 MOVE                             R14 R7
       67 CALL                             R13 1 1
       68 JUMPIFEQKNIL                     R13 ; [+30]
       70 GETIMPORT                        R13 K25 [pairs]
       72 MOVE                             R14 R7
       73 CALL                             R13 1 3
       74 FORGPREP_NEXT                    R13
       75 DUPTABLE                         R20 K18 [{"Type", "Key", "Text"}]
       76 GETUPVAL                         R21 0
       77 GETTABLEKS                       R21 R21 K19 ["SUBJECT_TYPE"]
       79 GETTABLEKS                       R21 R21 K26 ["GROUP"]
       81 SETTABLEKS                       R21 R20 K15 ["Type"]
       83 GETTABLEKS                       R21 R17 K27 ["groupId"]
       85 SETTABLEKS                       R21 R20 K16 ["Key"]
       87 GETTABLEKS                       R21 R17 K28 ["name"]
       89 SETTABLEKS                       R21 R20 K17 ["Text"]
       91 FASTCALL2                        TABLE_INSERT R12 R20 ; [+4]
       93 MOVE                             R19 R12
       94 GETIMPORT                        R18 K31 [table.insert]
       96 CALL                             R18 2 0
       97 FORGLOOP                         R13 2 ; [-23]
       99 GETUPVAL                         R13 3
      100 JUMPIF                           R13 ; [+3]
      101 GETTABLEN                        R13 R12 1
      102 GETTABLEKS                       R13 R13 K17 ["Text"]
      104 NEWTABLE                         R14 0 1
      106 GETUPVAL                         R15 4
      107 GETTABLEKS                       R15 R15 K32 ["createElement"]
      109 LOADK                            R16 K33 ["UIGridLayout"]
      110 NEWTABLE                         R17 4 0
      112 GETIMPORT                        R18 K36 [UDim2.fromOffset]
      114 GETTABLEKS                       R19 R2 K37 ["SCREEN_CHOOSE_GAME"]
      116 GETTABLEKS                       R19 R19 K38 ["ICON_SIZE"]
      118 GETTABLEKS                       R20 R2 K37 ["SCREEN_CHOOSE_GAME"]
      120 GETTABLEKS                       R20 R20 K39 ["TILE_HEIGHT"]
      122 CALL                             R18 2 1
      123 SETTABLEKS                       R18 R17 K40 ["CellSize"]
      125 GETIMPORT                        R18 K36 [UDim2.fromOffset]
      127 GETTABLEKS                       R19 R2 K37 ["SCREEN_CHOOSE_GAME"]
      129 GETTABLEKS                       R19 R19 K41 ["CELL_PADDING_X"]
      131 GETTABLEKS                       R20 R2 K37 ["SCREEN_CHOOSE_GAME"]
      133 GETTABLEKS                       R20 R20 K42 ["CELL_PADDING_Y"]
      135 CALL                             R18 2 1
      136 SETTABLEKS                       R18 R17 K43 ["CellPadding"]
      138 GETIMPORT                        R18 K47 [Enum.SortOrder.LayoutOrder]
      140 SETTABLEKS                       R18 R17 K45 ["SortOrder"]
      142 GETUPVAL                         R18 4
      143 GETTABLEKS                       R18 R18 K48 ["Ref"]
      145 GETTABLEKS                       R19 R0 K49 ["layoutRef"]
      147 SETTABLE                         R19 R17 R18
      148 CALL                             R15 2 -1
      149 SETLIST                          R14 R15 -1 [1]
      151 LOADB                            R15 0
      152 GETTABLEKS                       R16 R1 K50 ["GamesQueryState"]
      154 GETUPVAL                         R17 0
      155 GETTABLEKS                       R17 R17 K51 ["QUERY_STATE"]
      157 GETTABLEKS                       R17 R17 K52 ["QUERY_STATE_SUCCESS"]
      159 JUMPIFNOTEQ                      R16 R17 ; [+95]
      161 GETIMPORT                        R16 K25 [pairs]
      163 MOVE                             R17 R5
      164 CALL                             R16 1 3
      165 FORGPREP_NEXT                    R16
      166 GETTABLEKS                       R23 R20 K53 ["isUserEligible"]
      168 JUMPIFNOTEQKNIL                  R23 ; [+2]
      170 LOADB                            R22 0 +1
      171 LOADB                            R22 1
      172 FASTCALL1                        ASSERT R22 ; [+2]
      173 GETIMPORT                        R21 K55 [assert]
      175 CALL                             R21 1 0
      176 GETTABLEKS                       R21 R1 K56 ["IsPublish"]
      178 JUMPIFNOT                        R21 ; [+3]
      179 GETTABLEKS                       R22 R20 K57 ["isPublishEligible"]
      181 NOT                              R21 R22
      182 JUMPIFNOT                        R21 ; [+1]
      183 LOADB                            R15 1
      184 GETIMPORT                        R22 K60 [string.find]
      186 GETTABLEKS                       R23 R20 K28 ["name"]
      188 NAMECALL                         R23 R23 K61 ["lower"]
      190 CALL                             R23 1 1
      191 GETTABLEKS                       R24 R0 K62 ["state"]
      193 GETTABLEKS                       R24 R24 K63 ["searchTerm"]
      195 NAMECALL                         R24 R24 K61 ["lower"]
      197 CALL                             R24 1 -1
      198 CALL                             R22 -1 1
      199 JUMPIFNOT                        R22 ; [+53]
      200 GETTABLEKS                       R22 R20 K53 ["isUserEligible"]
      202 JUMPIFNOT                        R22 ; [+50]
      203 LENGTH                           R23 R14
      204 ADDK                             R22 R23 K64 [1]
      205 GETUPVAL                         R23 4
      206 GETTABLEKS                       R23 R23 K32 ["createElement"]
      208 GETUPVAL                         R24 5
      209 DUPTABLE                         R25 K72 [{"Name", "Id", "PrivacyType", "Audiences", "MinimumAge", "Disabled", "LayoutOrder", "OnActivated"}]
      210 GETTABLEKS                       R26 R20 K28 ["name"]
      212 SETTABLEKS                       R26 R25 K65 ["Name"]
      214 GETTABLEKS                       R26 R20 K73 ["rootPlaceId"]
      216 SETTABLEKS                       R26 R25 K66 ["Id"]
      218 GETUPVAL                         R27 6
      219 CALL                             R27 0 1
      220 JUMPIFNOT                        R27 ; [+2]
      221 LOADNIL                          R26
      222 JUMP                             ; [+2]
      223 GETTABLEKS                       R26 R20 K74 ["privacyType"]
      225 SETTABLEKS                       R26 R25 K67 ["PrivacyType"]
      227 GETUPVAL                         R27 6
      228 CALL                             R27 0 1
      229 JUMPIFNOT                        R27 ; [+3]
      230 GETTABLEKS                       R26 R20 K75 ["audiences"]
      232 JUMP                             ; [+1]
      233 LOADNIL                          R26
      234 SETTABLEKS                       R26 R25 K68 ["Audiences"]
      236 GETTABLEKS                       R26 R20 K76 ["minimumAge"]
      238 SETTABLEKS                       R26 R25 K69 ["MinimumAge"]
      240 SETTABLEKS                       R21 R25 K70 ["Disabled"]
      242 LENGTH                           R27 R14
      243 ADDK                             R26 R27 K64 [1]
      244 SETTABLEKS                       R26 R25 K46 ["LayoutOrder"]
      246 NEWCLOSURE                       R26 P0
      247 CAPTURE                          VAL R10
      248 CAPTURE                          VAL R20
      249 SETTABLEKS                       R26 R25 K71 ["OnActivated"]
      251 CALL                             R23 2 1
      252 SETTABLE                         R23 R14 R22
      253 FORGLOOP                         R16 2 ; [-88]
      255 GETTABLEKS                       R18 R2 K37 ["SCREEN_CHOOSE_GAME"]
      257 GETTABLEKS                       R18 R18 K38 ["ICON_SIZE"]
      259 GETTABLEKS                       R19 R2 K37 ["SCREEN_CHOOSE_GAME"]
      261 GETTABLEKS                       R19 R19 K77 ["TILE_FOOTER_SIZE"]
      263 ADD                              R17 R18 R19
      264 GETTABLEKS                       R18 R2 K37 ["SCREEN_CHOOSE_GAME"]
      266 GETTABLEKS                       R18 R18 K42 ["CELL_PADDING_Y"]
      268 ADD                              R16 R17 R18
      269 LENGTH                           R21 R14
      270 SUBK                             R20 R21 K64 [1]
      271 DIVK                             R19 R20 K78 [5]
      272 FASTCALL1                        MATH_CEIL R19 ; [+2]
      273 GETIMPORT                        R18 K81 [math.ceil]
      275 CALL                             R18 1 1
      276 MUL                              R17 R18 R16
      277 LOADN                            R19 3
      278 MUL                              R18 R19 R16
      279 JUMPIFNOTLT                      R17 R18 ; [+42]
      281 GETUPVAL                         R19 7
      282 CALL                             R19 0 1
      283 JUMPIFNOT                        R19 ; [+25]
      284 MOVE                             R18 R6
      285 JUMPIFNOT                        R18 ; [+28]
      286 GETUPVAL                         R18 8
      287 JUMPIFNOT                        R18 ; [+26]
      288 GETUPVAL                         R18 9
      289 JUMPIFNOT                        R18 ; [+24]
      290 LOADB                            R18 0
      291 GETTABLEKS                       R19 R1 K50 ["GamesQueryState"]
      293 GETUPVAL                         R20 0
      294 GETTABLEKS                       R20 R20 K51 ["QUERY_STATE"]
      296 GETTABLEKS                       R20 R20 K52 ["QUERY_STATE_SUCCESS"]
      298 JUMPIFNOTEQ                      R19 R20 ; [+15]
      300 MOVE                             R18 R5
      301 JUMPIFNOT                        R18 ; [+12]
      302 LENGTH                           R19 R5
      303 LOADN                            R20 0
      304 JUMPIFLT                         R20 R19 ; [+2]
      306 LOADB                            R18 0 +1
      307 LOADB                            R18 1
      308 JUMP                             ; [+5]
      309 MOVE                             R18 R6
      310 JUMPIFNOT                        R18 ; [+3]
      311 GETUPVAL                         R18 8
      312 JUMPIFNOT                        R18 ; [+1]
      313 GETUPVAL                         R18 9
      314 JUMPIFNOT                        R18 ; [+7]
      315 MOVE                             R19 R9
      316 GETUPVAL                         R20 8
      317 GETUPVAL                         R21 9
      318 MOVE                             R22 R6
      319 GETTABLEKS                       R23 R1 K56 ["IsPublish"]
      321 CALL                             R19 4 0
      322 GETUPVAL                         R19 1
      323 JUMPIFNOT                        R19 ; [+6]
      324 LOADK                            R20 K82 ["ScreenHeader"]
      325 LOADK                            R21 K83 ["ChooseExperienceNew"]
      326 NAMECALL                         R18 R3 K13 ["getText"]
      328 CALL                             R18 3 1
      329 JUMP                             ; [+5]
      330 LOADK                            R20 K82 ["ScreenHeader"]
      331 LOADK                            R21 K84 ["ChooseGameNew"]
      332 NAMECALL                         R18 R3 K13 ["getText"]
      334 CALL                             R18 3 1
      335 JUMPIFNOT                        R8 ; [+8]
      336 MOVE                             R19 R18
      337 LOADK                            R20 K85 [" "]
      338 LOADK                            R23 K82 ["ScreenHeader"]
      339 LOADK                            R24 K86 ["RestrictedContentWarning"]
      340 NAMECALL                         R21 R3 K13 ["getText"]
      342 CALL                             R21 3 1
      343 CONCAT                           R18 R19 R21
      344 GETUPVAL                         R19 10
      345 MOVE                             R21 R18
      346 LOADN                            R22 18
      347 GETTABLEKS                       R23 R2 K87 ["header"]
      349 GETTABLEKS                       R23 R23 K88 ["font"]
      351 GETIMPORT                        R24 K91 [Vector2.new]
      353 LOADN                            R26 5
      354 MUL                              R25 R26 R16
      355 LOADK                            R26 K92 [Infinity]
      356 CALL                             R24 2 -1
      357 NAMECALL                         R19 R19 K93 ["GetTextSize"]
      359 CALL                             R19 -1 1
      360 GETTABLEKS                       R19 R19 K94 ["Y"]
      362 DIVK                             R22 R19 K95 [18]
      363 SUBK                             R21 R22 K64 [1]
      364 MULK                             R20 R21 K95 [18]
      365 JUMPIFNOT                        R15 ; [+2]
      366 LOADN                            R21 60
      367 JUMP                             ; [+1]
      368 LOADN                            R21 0
      369 GETUPVAL                         R22 4
      370 GETTABLEKS                       R22 R22 K32 ["createElement"]
      372 LOADK                            R23 K96 ["Frame"]
      373 DUPTABLE                         R24 K99 [{"Size", "BackgroundColor3"}]
      374 GETIMPORT                        R25 K101 [UDim2.fromScale]
      376 LOADN                            R26 1
      377 LOADN                            R27 1
      378 CALL                             R25 2 1
      379 SETTABLEKS                       R25 R24 K97 ["Size"]
      381 GETTABLEKS                       R25 R2 K102 ["backgroundColor"]
      383 SETTABLEKS                       R25 R24 K98 ["BackgroundColor3"]
      385 DUPTABLE                         R25 K112 [{"ChooseGameText", "Sep1", "EligibilityBanner", "SearchBar", "GroupDropdownMenu", "MainContentsSuccess", "MainContentsQuerying", "MainContentsFailed", "Footer"}]
      386 GETUPVAL                         R26 4
      387 GETTABLEKS                       R26 R26 K32 ["createElement"]
      389 LOADK                            R27 K113 ["TextLabel"]
      390 DUPTABLE                         R28 K122 [{["Text"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["TextXAlignment"], ["Font"], ["TextSize"] = 18, ["TextWrapped"] = True}]
      391 SETTABLEKS                       R18 R28 K17 ["Text"]
      393 GETIMPORT                        R29 K36 [UDim2.fromOffset]
      395 LOADN                            R30 30
      396 LOADN                            R31 20
      397 CALL                             R29 2 1
      398 SETTABLEKS                       R29 R28 K114 ["Position"]
      400 GETIMPORT                        R29 K123 [UDim2.new]
      402 LOADK                            R30 K124 [0.95]
      403 LOADN                            R31 0
      404 LOADN                            R32 0
      405 MOVE                             R33 R19
      406 CALL                             R29 4 1
      407 SETTABLEKS                       R29 R28 K97 ["Size"]
      409 GETTABLEKS                       R29 R2 K87 ["header"]
      411 GETTABLEKS                       R29 R29 K125 ["text"]
      413 SETTABLEKS                       R29 R28 K116 ["TextColor3"]
      415 GETIMPORT                        R29 K127 [Enum.TextXAlignment.Left]
      417 SETTABLEKS                       R29 R28 K117 ["TextXAlignment"]
      419 GETTABLEKS                       R29 R2 K87 ["header"]
      421 GETTABLEKS                       R29 R29 K88 ["font"]
      423 SETTABLEKS                       R29 R28 K118 ["Font"]
      425 CALL                             R26 2 1
      426 SETTABLEKS                       R26 R25 K103 ["ChooseGameText"]
      428 GETUPVAL                         R26 4
      429 GETTABLEKS                       R26 R26 K32 ["createElement"]
      431 GETUPVAL                         R27 11
      432 DUPTABLE                         R28 K128 [{"Position"}]
      433 GETIMPORT                        R29 K123 [UDim2.new]
      435 LOADK                            R30 K129 [0.5]
      436 LOADN                            R31 0
      437 LOADN                            R32 0
      438 ADDK                             R33 R20 K130 [50]
      439 CALL                             R29 4 1
      440 SETTABLEKS                       R29 R28 K114 ["Position"]
      442 CALL                             R26 2 1
      443 SETTABLEKS                       R26 R25 K104 ["Sep1"]
      445 MOVE                             R26 R15
      446 JUMPIFNOT                        R26 ; [+67]
      447 GETUPVAL                         R26 4
      448 GETTABLEKS                       R26 R26 K32 ["createElement"]
      450 LOADK                            R27 K96 ["Frame"]
      451 DUPTABLE                         R28 K131 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      452 GETIMPORT                        R29 K36 [UDim2.fromOffset]
      454 LOADN                            R30 0
      455 ADDK                             R31 R20 K132 [60]
      456 CALL                             R29 2 1
      457 SETTABLEKS                       R29 R28 K114 ["Position"]
      459 GETIMPORT                        R29 K123 [UDim2.new]
      461 LOADN                            R30 1
      462 LOADN                            R31 0
      463 LOADN                            R32 0
      464 LOADN                            R33 60
      465 CALL                             R29 4 1
      466 SETTABLEKS                       R29 R28 K97 ["Size"]
      468 NEWTABLE                         R29 1 1
      470 GETUPVAL                         R31 4
      471 GETTABLEKS                       R31 R31 K32 ["createElement"]
      473 LOADK                            R32 K133 ["UIPadding"]
      474 DUPTABLE                         R33 K138 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      475 GETIMPORT                        R34 K140 [UDim.new]
      477 LOADN                            R35 0
      478 LOADN                            R36 6
      479 CALL                             R34 2 1
      480 SETTABLEKS                       R34 R33 K134 ["PaddingTop"]
      482 GETIMPORT                        R34 K140 [UDim.new]
      484 LOADN                            R35 0
      485 LOADN                            R36 6
      486 CALL                             R34 2 1
      487 SETTABLEKS                       R34 R33 K135 ["PaddingBottom"]
      489 GETIMPORT                        R34 K140 [UDim.new]
      491 LOADN                            R35 0
      492 LOADN                            R36 30
      493 CALL                             R34 2 1
      494 SETTABLEKS                       R34 R33 K136 ["PaddingLeft"]
      496 GETIMPORT                        R34 K140 [UDim.new]
      498 LOADN                            R35 0
      499 LOADN                            R36 30
      500 CALL                             R34 2 1
      501 SETTABLEKS                       R34 R33 K137 ["PaddingRight"]
      503 CALL                             R31 2 1
      504 SETTABLEKS                       R31 R29 K133 ["UIPadding"]
      506 GETUPVAL                         R30 4
      507 GETTABLEKS                       R30 R30 K32 ["createElement"]
      509 GETUPVAL                         R31 12
      510 CALL                             R30 1 -1
      511 SETLIST                          R29 R30 -1 [1]
      513 CALL                             R26 3 1
      514 SETTABLEKS                       R26 R25 K105 ["EligibilityBanner"]
      516 GETUPVAL                         R26 4
      517 GETTABLEKS                       R26 R26 K32 ["createElement"]
      519 LOADK                            R27 K96 ["Frame"]
      520 DUPTABLE                         R28 K131 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      521 GETIMPORT                        R29 K123 [UDim2.new]
      523 LOADK                            R30 K141 [0.6]
      524 LOADN                            R31 4
      525 LOADN                            R32 0
      526 ADDK                             R34 R20 K142 [70]
      527 ADD                              R33 R34 R21
      528 CALL                             R29 4 1
      529 SETTABLEKS                       R29 R28 K114 ["Position"]
      531 GETIMPORT                        R29 K36 [UDim2.fromOffset]
      533 GETTABLEKS                       R31 R2 K144 ["DROPDOWN_WIDTH"]
      535 SUBK                             R30 R31 K143 [10]
      536 GETTABLEKS                       R31 R2 K145 ["DROPDOWN_HEIGHT"]
      538 CALL                             R29 2 1
      539 SETTABLEKS                       R29 R28 K97 ["Size"]
      541 NEWTABLE                         R29 0 1
      543 GETUPVAL                         R30 4
      544 GETTABLEKS                       R30 R30 K32 ["createElement"]
      546 GETUPVAL                         R31 13
      547 DUPTABLE                         R32 K151 [{["Size"], ["ShowSearchIcon"] = True, ["ShowSearchButton"] = False, ["IncrementalTextSearch"] = True, ["OnSearchRequested"]}]
      548 GETIMPORT                        R33 K101 [UDim2.fromScale]
      550 LOADN                            R34 1
      551 LOADN                            R35 1
      552 CALL                             R33 2 1
      553 SETTABLEKS                       R33 R32 K97 ["Size"]
      555 GETTABLEKS                       R33 R0 K150 ["OnSearchRequested"]
      557 SETTABLEKS                       R33 R32 K150 ["OnSearchRequested"]
      559 CALL                             R30 2 -1
      560 SETLIST                          R29 R30 -1 [1]
      562 CALL                             R26 3 1
      563 SETTABLEKS                       R26 R25 K106 ["SearchBar"]
      565 GETUPVAL                         R26 4
      566 GETTABLEKS                       R26 R26 K32 ["createElement"]
      568 GETUPVAL                         R27 14
      569 DUPTABLE                         R28 K157 [{"Items", "OnItemActivated", "PlaceholderText", "Position", "SelectedIndex", "Size", "Width"}]
      570 GETUPVAL                         R29 15
      571 MOVE                             R30 R12
      572 GETTABLEKS                       R31 R0 K158 ["createContentForSelectInput"]
      574 CALL                             R29 2 1
      575 SETTABLEKS                       R29 R28 K152 ["Items"]
      577 GETTABLEKS                       R29 R0 K159 ["onItemActivated"]
      579 SETTABLEKS                       R29 R28 K153 ["OnItemActivated"]
      581 SETTABLEKS                       R13 R28 K154 ["PlaceholderText"]
      583 GETIMPORT                        R29 K36 [UDim2.fromOffset]
      585 LOADN                            R30 30
      586 ADDK                             R32 R20 K142 [70]
      587 ADD                              R31 R32 R21
      588 CALL                             R29 2 1
      589 SETTABLEKS                       R29 R28 K114 ["Position"]
      591 GETUPVAL                         R29 9
      592 SETTABLEKS                       R29 R28 K155 ["SelectedIndex"]
      594 GETIMPORT                        R29 K36 [UDim2.fromOffset]
      596 GETTABLEKS                       R30 R2 K160 ["selectInput"]
      598 GETTABLEKS                       R30 R30 K161 ["width"]
      600 GETTABLEKS                       R30 R30 K162 ["creator"]
      602 GETTABLEKS                       R31 R2 K160 ["selectInput"]
      604 GETTABLEKS                       R31 R31 K163 ["button"]
      606 GETTABLEKS                       R31 R31 K164 ["height"]
      608 CALL                             R29 2 1
      609 SETTABLEKS                       R29 R28 K97 ["Size"]
      611 GETTABLEKS                       R29 R2 K160 ["selectInput"]
      613 GETTABLEKS                       R29 R29 K161 ["width"]
      615 GETTABLEKS                       R29 R29 K162 ["creator"]
      617 SETTABLEKS                       R29 R28 K156 ["Width"]
      619 CALL                             R26 2 1
      620 SETTABLEKS                       R26 R25 K107 ["GroupDropdownMenu"]
      622 LOADB                            R26 0
      623 GETTABLEKS                       R27 R1 K50 ["GamesQueryState"]
      625 GETUPVAL                         R28 0
      626 GETTABLEKS                       R28 R28 K51 ["QUERY_STATE"]
      628 GETTABLEKS                       R28 R28 K52 ["QUERY_STATE_SUCCESS"]
      630 JUMPIFNOTEQ                      R27 R28 ; [+35]
      632 GETUPVAL                         R26 4
      633 GETTABLEKS                       R26 R26 K32 ["createElement"]
      635 GETUPVAL                         R27 16
      636 DUPTABLE                         R28 K169 [{["AutomaticCanvasSize"], ["Position"], ["Size"], ["NextPageRequestDistance"] = 100, ["NextPageFunc"]}]
      637 GETIMPORT                        R29 K171 [Enum.AutomaticSize.Y]
      639 SETTABLEKS                       R29 R28 K165 ["AutomaticCanvasSize"]
      641 GETIMPORT                        R29 K36 [UDim2.fromOffset]
      643 LOADN                            R30 30
      644 ADDK                             R32 R20 K172 [115]
      645 ADD                              R31 R32 R21
      646 CALL                             R29 2 1
      647 SETTABLEKS                       R29 R28 K114 ["Position"]
      649 GETIMPORT                        R29 K101 [UDim2.fromScale]
      651 LOADK                            R30 K124 [0.95]
      652 LOADK                            R31 K173 [0.7]
      653 CALL                             R29 2 1
      654 SETTABLEKS                       R29 R28 K97 ["Size"]
      656 NEWCLOSURE                       R29 P1
      657 CAPTURE                          VAL R6
      658 CAPTURE                          UPVAL U8
      659 CAPTURE                          UPVAL U9
      660 CAPTURE                          VAL R9
      661 CAPTURE                          VAL R1
      662 SETTABLEKS                       R29 R28 K168 ["NextPageFunc"]
      664 MOVE                             R29 R14
      665 CALL                             R26 3 1
      666 SETTABLEKS                       R26 R25 K108 ["MainContentsSuccess"]
      668 LOADB                            R26 0
      669 GETTABLEKS                       R27 R1 K50 ["GamesQueryState"]
      671 GETUPVAL                         R28 0
      672 GETTABLEKS                       R28 R28 K51 ["QUERY_STATE"]
      674 GETTABLEKS                       R28 R28 K174 ["QUERY_STATE_QUERYING"]
      676 JUMPIFNOTEQ                      R27 R28 ; [+52]
      678 GETUPVAL                         R26 4
      679 GETTABLEKS                       R26 R26 K32 ["createElement"]
      681 LOADK                            R27 K96 ["Frame"]
      682 DUPTABLE                         R28 K175 [{"Position", "Size", "BackgroundColor3"}]
      683 GETIMPORT                        R29 K36 [UDim2.fromOffset]
      685 LOADN                            R30 30
      686 ADDK                             R32 R20 K172 [115]
      687 ADD                              R31 R32 R21
      688 CALL                             R29 2 1
      689 SETTABLEKS                       R29 R28 K114 ["Position"]
      691 GETIMPORT                        R29 K101 [UDim2.fromScale]
      693 LOADK                            R30 K124 [0.95]
      694 LOADK                            R31 K173 [0.7]
      695 CALL                             R29 2 1
      696 SETTABLEKS                       R29 R28 K97 ["Size"]
      698 GETTABLEKS                       R29 R2 K102 ["backgroundColor"]
      700 SETTABLEKS                       R29 R28 K98 ["BackgroundColor3"]
      702 NEWTABLE                         R29 0 1
      704 GETUPVAL                         R30 4
      705 GETTABLEKS                       R30 R30 K32 ["createElement"]
      707 GETUPVAL                         R31 17
      708 DUPTABLE                         R32 K176 [{"Position", "Size"}]
      709 GETIMPORT                        R33 K123 [UDim2.new]
      711 LOADK                            R34 K129 [0.5]
      712 LOADN                            R35 -100
      713 LOADN                            R36 0
      714 LOADN                            R37 115
      715 CALL                             R33 4 1
      716 SETTABLEKS                       R33 R32 K114 ["Position"]
      718 GETIMPORT                        R33 K36 [UDim2.fromOffset]
      720 LOADN                            R34 200
      721 LOADN                            R35 50
      722 CALL                             R33 2 1
      723 SETTABLEKS                       R33 R32 K97 ["Size"]
      725 CALL                             R30 2 -1
      726 SETLIST                          R29 R30 -1 [1]
      728 CALL                             R26 3 1
      729 SETTABLEKS                       R26 R25 K109 ["MainContentsQuerying"]
      731 LOADB                            R26 0
      732 GETTABLEKS                       R27 R1 K50 ["GamesQueryState"]
      734 GETUPVAL                         R28 0
      735 GETTABLEKS                       R28 R28 K51 ["QUERY_STATE"]
      737 GETTABLEKS                       R28 R28 K177 ["QUERY_STATE_FAILED"]
      739 JUMPIFNOTEQ                      R27 R28 ; [+111]
      741 GETUPVAL                         R26 4
      742 GETTABLEKS                       R26 R26 K32 ["createElement"]
      744 LOADK                            R27 K96 ["Frame"]
      745 DUPTABLE                         R28 K175 [{"Position", "Size", "BackgroundColor3"}]
      746 GETIMPORT                        R29 K36 [UDim2.fromOffset]
      748 LOADN                            R30 30
      749 ADDK                             R32 R20 K172 [115]
      750 ADD                              R31 R32 R21
      751 CALL                             R29 2 1
      752 SETTABLEKS                       R29 R28 K114 ["Position"]
      754 GETIMPORT                        R29 K101 [UDim2.fromScale]
      756 LOADK                            R30 K124 [0.95]
      757 LOADK                            R31 K173 [0.7]
      758 CALL                             R29 2 1
      759 SETTABLEKS                       R29 R28 K97 ["Size"]
      761 GETTABLEKS                       R29 R2 K102 ["backgroundColor"]
      763 SETTABLEKS                       R29 R28 K98 ["BackgroundColor3"]
      765 NEWTABLE                         R29 0 2
      767 GETUPVAL                         R30 4
      768 GETTABLEKS                       R30 R30 K32 ["createElement"]
      770 LOADK                            R31 K113 ["TextLabel"]
      771 DUPTABLE                         R32 K179 [{["Text"], ["Position"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
      772 LOADK                            R35 K180 ["General"]
      773 LOADK                            R36 K181 ["FetchFailed"]
      774 NAMECALL                         R33 R3 K13 ["getText"]
      776 CALL                             R33 3 1
      777 SETTABLEKS                       R33 R32 K17 ["Text"]
      779 GETIMPORT                        R33 K123 [UDim2.new]
      781 LOADK                            R34 K129 [0.5]
      782 LOADN                            R35 0
      783 LOADN                            R36 0
      784 LOADN                            R37 50
      785 CALL                             R33 4 1
      786 SETTABLEKS                       R33 R32 K114 ["Position"]
      788 GETIMPORT                        R33 K183 [Enum.TextXAlignment.Center]
      790 SETTABLEKS                       R33 R32 K117 ["TextXAlignment"]
      792 GETTABLEKS                       R33 R2 K184 ["failText"]
      794 GETTABLEKS                       R33 R33 K125 ["text"]
      796 SETTABLEKS                       R33 R32 K116 ["TextColor3"]
      798 GETTABLEKS                       R33 R2 K184 ["failText"]
      800 GETTABLEKS                       R33 R33 K88 ["font"]
      802 SETTABLEKS                       R33 R32 K118 ["Font"]
      804 CALL                             R30 2 1
      805 GETUPVAL                         R31 4
      806 GETTABLEKS                       R31 R31 K32 ["createElement"]
      808 GETUPVAL                         R32 18
      809 DUPTABLE                         R33 K189 [{["AnchorPoint"], ["Position"], ["Size"], ["Style"] = "Round", ["Text"], ["OnClick"]}]
      810 GETIMPORT                        R34 K91 [Vector2.new]
      812 LOADK                            R35 K129 [0.5]
      813 LOADK                            R36 K129 [0.5]
      814 CALL                             R34 2 1
      815 SETTABLEKS                       R34 R33 K185 ["AnchorPoint"]
      817 GETIMPORT                        R34 K123 [UDim2.new]
      819 LOADK                            R35 K129 [0.5]
      820 LOADN                            R36 0
      821 LOADN                            R37 0
      822 LOADN                            R38 100
      823 CALL                             R34 4 1
      824 SETTABLEKS                       R34 R33 K114 ["Position"]
      826 GETIMPORT                        R34 K36 [UDim2.fromOffset]
      828 LOADN                            R35 150
      829 LOADN                            R36 75
      830 CALL                             R34 2 1
      831 SETTABLEKS                       R34 R33 K97 ["Size"]
      833 LOADK                            R36 K190 ["Button"]
      834 LOADK                            R37 K191 ["Retry"]
      835 NAMECALL                         R34 R3 K13 ["getText"]
      837 CALL                             R34 3 1
      838 SETTABLEKS                       R34 R33 K17 ["Text"]
      840 NEWCLOSURE                       R34 P2
      841 CAPTURE                          VAL R9
      842 CAPTURE                          UPVAL U8
      843 CAPTURE                          UPVAL U9
      844 CAPTURE                          VAL R1
      845 SETTABLEKS                       R34 R33 K188 ["OnClick"]
      847 CALL                             R31 2 -1
      848 SETLIST                          R29 R30 -1 [1]
      850 CALL                             R26 3 1
      851 SETTABLEKS                       R26 R25 K110 ["MainContentsFailed"]
      853 GETUPVAL                         R26 4
      854 GETTABLEKS                       R26 R26 K32 ["createElement"]
      856 GETUPVAL                         R27 19
      857 DUPTABLE                         R28 K195 [{"MainButton", "OnClose", "NextScreen", "NextScreenText"}]
      858 DUPTABLE                         R29 K198 [{["Name"] = "Create", ["Active"] = False}]
      859 SETTABLEKS                       R29 R28 K192 ["MainButton"]
      861 SETTABLEKS                       R4 R28 K3 ["OnClose"]
      863 GETUPVAL                         R29 0
      864 GETTABLEKS                       R29 R29 K199 ["SCREENS"]
      866 GETTABLEKS                       R29 R29 K200 ["CREATE_NEW_GAME"]
      868 SETTABLEKS                       R29 R28 K193 ["NextScreen"]
      870 GETUPVAL                         R30 1
      871 JUMPIFNOT                        R30 ; [+2]
      872 LOADK                            R29 K201 ["CreateNewExperience"]
      873 JUMP                             ; [+1]
      874 LOADK                            R29 K202 ["CreateNewGame"]
      875 SETTABLEKS                       R29 R28 K194 ["NextScreenText"]
      877 CALL                             R26 2 1
      878 SETTABLEKS                       R26 R25 K111 ["Footer"]
      880 CALL                             R22 3 -1
      881 RETURN                           R22 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"headerHeight"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K3 ["Y"]
        6 SETTABLEKS                       R4 R3 K0 ["headerHeight"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"controlsWidth"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K3 ["X"]
        6 SETTABLEKS                       R4 R3 K0 ["controlsWidth"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+12]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETUPVAL                         R0 2
        5 JUMPIFNOT                        R0 ; [+8]
        6 GETUPVAL                         R0 3
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 2
        9 GETUPVAL                         R3 0
       10 GETUPVAL                         R4 4
       11 GETTABLEKS                       R4 R4 K0 ["IsPublish"]
       13 CALL                             R0 4 0
       14 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 LOADNIL                          R3
        4 GETUPVAL                         R4 3
        5 GETTABLEKS                       R4 R4 K0 ["IsPublish"]
        7 CALL                             R0 4 0
        8 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+4]
        3 NAMECALL                         R1 R0 K0 ["renderLegacy"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETTABLEKS                       R1 R0 K1 ["props"]
        9 GETTABLEKS                       R2 R1 K2 ["Stylizer"]
       11 GETTABLEKS                       R3 R1 K3 ["Localization"]
       13 GETTABLEKS                       R4 R1 K4 ["OnClose"]
       15 GETTABLEKS                       R5 R1 K5 ["Games"]
       17 GETTABLEKS                       R6 R1 K6 ["NextPageCursor"]
       19 GETTABLEKS                       R7 R1 K7 ["Groups"]
       21 GETTABLEKS                       R8 R1 K8 ["CurrentGameMinAge"]
       23 JUMPIFNOT                        R8 ; [+9]
       24 GETTABLEKS                       R9 R1 K8 ["CurrentGameMinAge"]
       26 GETUPVAL                         R10 1
       27 GETTABLEKS                       R10 R10 K9 ["MINIMUM_AGE"]
       29 JUMPIFLE                         R10 R9 ; [+2]
       31 LOADB                            R8 0 +1
       32 LOADB                            R8 1
       33 GETTABLEKS                       R9 R1 K10 ["DispatchLoadExistingGames"]
       35 GETTABLEKS                       R10 R1 K11 ["OpenChoosePlacePage"]
       37 GETUPVAL                         R12 2
       38 JUMPIFNOT                        R12 ; [+6]
       39 LOADK                            R13 K12 ["GroupDropdown"]
       40 LOADK                            R14 K13 ["MyExperiences"]
       41 NAMECALL                         R11 R3 K14 ["getText"]
       43 CALL                             R11 3 1
       44 JUMP                             ; [+5]
       45 LOADK                            R13 K12 ["GroupDropdown"]
       46 LOADK                            R14 K15 ["MyGames"]
       47 NAMECALL                         R11 R3 K14 ["getText"]
       49 CALL                             R11 3 1
       50 NEWTABLE                         R12 0 1
       52 DUPTABLE                         R13 K19 [{"Type", "Key", "Text"}]
       53 GETUPVAL                         R14 1
       54 GETTABLEKS                       R14 R14 K20 ["SUBJECT_TYPE"]
       56 GETTABLEKS                       R14 R14 K21 ["USER"]
       58 SETTABLEKS                       R14 R13 K16 ["Type"]
       60 GETUPVAL                         R14 3
       61 NAMECALL                         R14 R14 K22 ["GetUserId"]
       63 CALL                             R14 1 1
       64 SETTABLEKS                       R14 R13 K17 ["Key"]
       66 SETTABLEKS                       R11 R13 K18 ["Text"]
       68 SETLIST                          R12 R13 1 [1]
       70 JUMPIFNOT                        R7 ; [+35]
       71 GETIMPORT                        R13 K24 [next]
       73 MOVE                             R14 R7
       74 CALL                             R13 1 1
       75 JUMPIFEQKNIL                     R13 ; [+30]
       77 GETIMPORT                        R13 K26 [pairs]
       79 MOVE                             R14 R7
       80 CALL                             R13 1 3
       81 FORGPREP_NEXT                    R13
       82 DUPTABLE                         R20 K19 [{"Type", "Key", "Text"}]
       83 GETUPVAL                         R21 1
       84 GETTABLEKS                       R21 R21 K20 ["SUBJECT_TYPE"]
       86 GETTABLEKS                       R21 R21 K27 ["GROUP"]
       88 SETTABLEKS                       R21 R20 K16 ["Type"]
       90 GETTABLEKS                       R21 R17 K28 ["groupId"]
       92 SETTABLEKS                       R21 R20 K17 ["Key"]
       94 GETTABLEKS                       R21 R17 K29 ["name"]
       96 SETTABLEKS                       R21 R20 K18 ["Text"]
       98 FASTCALL2                        TABLE_INSERT R12 R20 ; [+4]
      100 MOVE                             R19 R12
      101 GETIMPORT                        R18 K32 [table.insert]
      103 CALL                             R18 2 0
      104 FORGLOOP                         R13 2 ; [-23]
      106 GETUPVAL                         R13 4
      107 JUMPIF                           R13 ; [+3]
      108 GETTABLEN                        R13 R12 1
      109 GETTABLEKS                       R13 R13 K18 ["Text"]
      111 NEWTABLE                         R14 0 1
      113 GETUPVAL                         R15 5
      114 GETTABLEKS                       R15 R15 K33 ["createElement"]
      116 LOADK                            R16 K34 ["UIGridLayout"]
      117 NEWTABLE                         R17 4 0
      119 GETIMPORT                        R18 K37 [UDim2.fromOffset]
      121 GETTABLEKS                       R19 R2 K38 ["SCREEN_CHOOSE_GAME"]
      123 GETTABLEKS                       R19 R19 K39 ["ICON_SIZE"]
      125 GETTABLEKS                       R20 R2 K38 ["SCREEN_CHOOSE_GAME"]
      127 GETTABLEKS                       R20 R20 K40 ["TILE_HEIGHT"]
      129 CALL                             R18 2 1
      130 SETTABLEKS                       R18 R17 K41 ["CellSize"]
      132 GETIMPORT                        R18 K37 [UDim2.fromOffset]
      134 GETTABLEKS                       R19 R2 K38 ["SCREEN_CHOOSE_GAME"]
      136 GETTABLEKS                       R19 R19 K42 ["CELL_PADDING_X"]
      138 GETTABLEKS                       R20 R2 K38 ["SCREEN_CHOOSE_GAME"]
      140 GETTABLEKS                       R20 R20 K43 ["CELL_PADDING_Y"]
      142 CALL                             R18 2 1
      143 SETTABLEKS                       R18 R17 K44 ["CellPadding"]
      145 GETIMPORT                        R18 K48 [Enum.SortOrder.LayoutOrder]
      147 SETTABLEKS                       R18 R17 K46 ["SortOrder"]
      149 GETUPVAL                         R18 5
      150 GETTABLEKS                       R18 R18 K49 ["Ref"]
      152 GETTABLEKS                       R19 R0 K50 ["layoutRef"]
      154 SETTABLE                         R19 R17 R18
      155 CALL                             R15 2 -1
      156 SETLIST                          R14 R15 -1 [1]
      158 LOADB                            R15 0
      159 GETTABLEKS                       R16 R1 K51 ["GamesQueryState"]
      161 GETUPVAL                         R17 1
      162 GETTABLEKS                       R17 R17 K52 ["QUERY_STATE"]
      164 GETTABLEKS                       R17 R17 K53 ["QUERY_STATE_SUCCESS"]
      166 JUMPIFNOTEQ                      R16 R17 ; [+97]
      168 GETIMPORT                        R16 K26 [pairs]
      170 MOVE                             R17 R5
      171 CALL                             R16 1 3
      172 FORGPREP_NEXT                    R16
      173 GETTABLEKS                       R23 R20 K54 ["isUserEligible"]
      175 JUMPIFNOTEQKNIL                  R23 ; [+2]
      177 LOADB                            R22 0 +1
      178 LOADB                            R22 1
      179 FASTCALL1                        ASSERT R22 ; [+2]
      180 GETIMPORT                        R21 K56 [assert]
      182 CALL                             R21 1 0
      183 GETTABLEKS                       R21 R1 K57 ["IsPublish"]
      185 JUMPIFNOT                        R21 ; [+3]
      186 GETTABLEKS                       R22 R20 K58 ["isPublishEligible"]
      188 NOT                              R21 R22
      189 JUMPIFNOT                        R21 ; [+1]
      190 LOADB                            R15 1
      191 GETIMPORT                        R22 K61 [string.find]
      193 GETTABLEKS                       R23 R20 K29 ["name"]
      195 NAMECALL                         R23 R23 K62 ["lower"]
      197 CALL                             R23 1 1
      198 GETTABLEKS                       R24 R0 K63 ["state"]
      200 GETTABLEKS                       R24 R24 K64 ["searchTerm"]
      202 NAMECALL                         R24 R24 K62 ["lower"]
      204 CALL                             R24 1 1
      205 LOADN                            R25 1
      206 LOADB                            R26 1
      207 CALL                             R22 4 1
      208 JUMPIFNOT                        R22 ; [+53]
      209 GETTABLEKS                       R22 R20 K54 ["isUserEligible"]
      211 JUMPIFNOT                        R22 ; [+50]
      212 LENGTH                           R23 R14
      213 ADDK                             R22 R23 K65 [1]
      214 GETUPVAL                         R23 5
      215 GETTABLEKS                       R23 R23 K33 ["createElement"]
      217 GETUPVAL                         R24 6
      218 DUPTABLE                         R25 K73 [{"Name", "Id", "PrivacyType", "Audiences", "MinimumAge", "Disabled", "LayoutOrder", "OnActivated"}]
      219 GETTABLEKS                       R26 R20 K29 ["name"]
      221 SETTABLEKS                       R26 R25 K66 ["Name"]
      223 GETTABLEKS                       R26 R20 K74 ["rootPlaceId"]
      225 SETTABLEKS                       R26 R25 K67 ["Id"]
      227 GETUPVAL                         R27 7
      228 CALL                             R27 0 1
      229 JUMPIFNOT                        R27 ; [+2]
      230 LOADNIL                          R26
      231 JUMP                             ; [+2]
      232 GETTABLEKS                       R26 R20 K75 ["privacyType"]
      234 SETTABLEKS                       R26 R25 K68 ["PrivacyType"]
      236 GETUPVAL                         R27 7
      237 CALL                             R27 0 1
      238 JUMPIFNOT                        R27 ; [+3]
      239 GETTABLEKS                       R26 R20 K76 ["audiences"]
      241 JUMP                             ; [+1]
      242 LOADNIL                          R26
      243 SETTABLEKS                       R26 R25 K69 ["Audiences"]
      245 GETTABLEKS                       R26 R20 K77 ["minimumAge"]
      247 SETTABLEKS                       R26 R25 K70 ["MinimumAge"]
      249 SETTABLEKS                       R21 R25 K71 ["Disabled"]
      251 LENGTH                           R27 R14
      252 ADDK                             R26 R27 K65 [1]
      253 SETTABLEKS                       R26 R25 K47 ["LayoutOrder"]
      255 NEWCLOSURE                       R26 P0
      256 CAPTURE                          VAL R10
      257 CAPTURE                          VAL R20
      258 SETTABLEKS                       R26 R25 K72 ["OnActivated"]
      260 CALL                             R23 2 1
      261 SETTABLE                         R23 R14 R22
      262 FORGLOOP                         R16 2 ; [-90]
      264 GETTABLEKS                       R18 R2 K38 ["SCREEN_CHOOSE_GAME"]
      266 GETTABLEKS                       R18 R18 K39 ["ICON_SIZE"]
      268 GETTABLEKS                       R19 R2 K38 ["SCREEN_CHOOSE_GAME"]
      270 GETTABLEKS                       R19 R19 K78 ["TILE_FOOTER_SIZE"]
      272 ADD                              R17 R18 R19
      273 GETTABLEKS                       R18 R2 K38 ["SCREEN_CHOOSE_GAME"]
      275 GETTABLEKS                       R18 R18 K43 ["CELL_PADDING_Y"]
      277 ADD                              R16 R17 R18
      278 LENGTH                           R21 R14
      279 SUBK                             R20 R21 K65 [1]
      280 DIVK                             R19 R20 K79 [5]
      281 FASTCALL1                        MATH_CEIL R19 ; [+2]
      282 GETIMPORT                        R18 K82 [math.ceil]
      284 CALL                             R18 1 1
      285 MUL                              R17 R18 R16
      286 LOADN                            R19 3
      287 MUL                              R18 R19 R16
      288 JUMPIFNOTLT                      R17 R18 ; [+42]
      290 GETUPVAL                         R19 8
      291 CALL                             R19 0 1
      292 JUMPIFNOT                        R19 ; [+25]
      293 MOVE                             R18 R6
      294 JUMPIFNOT                        R18 ; [+28]
      295 GETUPVAL                         R18 9
      296 JUMPIFNOT                        R18 ; [+26]
      297 GETUPVAL                         R18 10
      298 JUMPIFNOT                        R18 ; [+24]
      299 LOADB                            R18 0
      300 GETTABLEKS                       R19 R1 K51 ["GamesQueryState"]
      302 GETUPVAL                         R20 1
      303 GETTABLEKS                       R20 R20 K52 ["QUERY_STATE"]
      305 GETTABLEKS                       R20 R20 K53 ["QUERY_STATE_SUCCESS"]
      307 JUMPIFNOTEQ                      R19 R20 ; [+15]
      309 MOVE                             R18 R5
      310 JUMPIFNOT                        R18 ; [+12]
      311 LENGTH                           R19 R5
      312 LOADN                            R20 0
      313 JUMPIFLT                         R20 R19 ; [+2]
      315 LOADB                            R18 0 +1
      316 LOADB                            R18 1
      317 JUMP                             ; [+5]
      318 MOVE                             R18 R6
      319 JUMPIFNOT                        R18 ; [+3]
      320 GETUPVAL                         R18 9
      321 JUMPIFNOT                        R18 ; [+1]
      322 GETUPVAL                         R18 10
      323 JUMPIFNOT                        R18 ; [+7]
      324 MOVE                             R19 R9
      325 GETUPVAL                         R20 9
      326 GETUPVAL                         R21 10
      327 MOVE                             R22 R6
      328 GETTABLEKS                       R23 R1 K57 ["IsPublish"]
      330 CALL                             R19 4 0
      331 GETUPVAL                         R19 2
      332 JUMPIFNOT                        R19 ; [+6]
      333 LOADK                            R20 K83 ["ScreenHeader"]
      334 LOADK                            R21 K84 ["ChooseExperienceNew"]
      335 NAMECALL                         R18 R3 K14 ["getText"]
      337 CALL                             R18 3 1
      338 JUMP                             ; [+5]
      339 LOADK                            R20 K83 ["ScreenHeader"]
      340 LOADK                            R21 K85 ["ChooseGameNew"]
      341 NAMECALL                         R18 R3 K14 ["getText"]
      343 CALL                             R18 3 1
      344 JUMPIFNOT                        R8 ; [+8]
      345 MOVE                             R19 R18
      346 LOADK                            R20 K86 [" "]
      347 LOADK                            R23 K83 ["ScreenHeader"]
      348 LOADK                            R24 K87 ["RestrictedContentWarning"]
      349 NAMECALL                         R21 R3 K14 ["getText"]
      351 CALL                             R21 3 1
      352 CONCAT                           R18 R19 R21
      353 LOADN                            R21 20
      354 GETTABLEKS                       R22 R0 K63 ["state"]
      356 GETTABLEKS                       R22 R22 K89 ["headerHeight"]
      358 ADD                              R20 R21 R22
      359 ADDK                             R19 R20 K88 [16]
      360 GETUPVAL                         R20 5
      361 GETTABLEKS                       R20 R20 K33 ["createElement"]
      363 LOADK                            R21 K90 ["Frame"]
      364 DUPTABLE                         R22 K93 [{"Size", "BackgroundColor3"}]
      365 GETIMPORT                        R23 K95 [UDim2.fromScale]
      367 LOADN                            R24 1
      368 LOADN                            R25 1
      369 CALL                             R23 2 1
      370 SETTABLEKS                       R23 R22 K91 ["Size"]
      372 GETTABLEKS                       R23 R2 K96 ["backgroundColor"]
      374 SETTABLEKS                       R23 R22 K92 ["BackgroundColor3"]
      376 DUPTABLE                         R23 K102 [{"Header", "MainContentsSuccess", "MainContentsQuerying", "MainContentsFailed", "Footer"}]
      377 GETUPVAL                         R24 5
      378 GETTABLEKS                       R24 R24 K33 ["createElement"]
      380 LOADK                            R25 K90 ["Frame"]
      381 NEWTABLE                         R26 8 0
      383 GETIMPORT                        R27 K37 [UDim2.fromOffset]
      385 LOADN                            R28 30
      386 LOADN                            R29 20
      387 CALL                             R27 2 1
      388 SETTABLEKS                       R27 R26 K103 ["Position"]
      390 GETIMPORT                        R27 K105 [UDim2.new]
      392 LOADN                            R28 1
      393 LOADN                            R29 -60
      394 LOADN                            R30 0
      395 LOADN                            R31 0
      396 CALL                             R27 4 1
      397 SETTABLEKS                       R27 R26 K91 ["Size"]
      399 GETIMPORT                        R27 K108 [Enum.AutomaticSize.Y]
      401 SETTABLEKS                       R27 R26 K106 ["AutomaticSize"]
      403 LOADN                            R27 1
      404 SETTABLEKS                       R27 R26 K109 ["BackgroundTransparency"]
      406 GETUPVAL                         R27 5
      407 GETTABLEKS                       R27 R27 K49 ["Ref"]
      409 GETTABLEKS                       R28 R0 K110 ["headerRef"]
      411 SETTABLE                         R28 R26 R27
      412 GETUPVAL                         R27 5
      413 GETTABLEKS                       R27 R27 K111 ["Change"]
      415 GETTABLEKS                       R27 R27 K112 ["AbsoluteSize"]
      417 NEWCLOSURE                       R28 P1
      418 CAPTURE                          VAL R0
      419 SETTABLE                         R28 R26 R27
      420 DUPTABLE                         R27 K118 [{"Layout", "ChooseGameText", "Separator", "EligibilityBanner", "Controls"}]
      421 GETUPVAL                         R28 5
      422 GETTABLEKS                       R28 R28 K33 ["createElement"]
      424 LOADK                            R29 K119 ["UIListLayout"]
      425 DUPTABLE                         R30 K121 [{"SortOrder", "Padding"}]
      426 GETIMPORT                        R31 K48 [Enum.SortOrder.LayoutOrder]
      428 SETTABLEKS                       R31 R30 K46 ["SortOrder"]
      430 GETIMPORT                        R31 K123 [UDim.new]
      432 LOADN                            R32 0
      433 LOADN                            R33 12
      434 CALL                             R31 2 1
      435 SETTABLEKS                       R31 R30 K120 ["Padding"]
      437 CALL                             R28 2 1
      438 SETTABLEKS                       R28 R27 K113 ["Layout"]
      440 GETUPVAL                         R28 5
      441 GETTABLEKS                       R28 R28 K33 ["createElement"]
      443 LOADK                            R29 K124 ["TextLabel"]
      444 DUPTABLE                         R30 K132 [{["LayoutOrder"] = 1, ["Text"], ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["TextColor3"], ["TextXAlignment"], ["Font"], ["TextSize"] = 18, ["TextWrapped"] = True}]
      445 SETTABLEKS                       R18 R30 K18 ["Text"]
      447 GETIMPORT                        R31 K95 [UDim2.fromScale]
      449 LOADN                            R32 1
      450 LOADN                            R33 0
      451 CALL                             R31 2 1
      452 SETTABLEKS                       R31 R30 K91 ["Size"]
      454 GETIMPORT                        R31 K108 [Enum.AutomaticSize.Y]
      456 SETTABLEKS                       R31 R30 K106 ["AutomaticSize"]
      458 GETTABLEKS                       R31 R2 K133 ["header"]
      460 GETTABLEKS                       R31 R31 K134 ["text"]
      462 SETTABLEKS                       R31 R30 K125 ["TextColor3"]
      464 GETIMPORT                        R31 K136 [Enum.TextXAlignment.Left]
      466 SETTABLEKS                       R31 R30 K126 ["TextXAlignment"]
      468 GETTABLEKS                       R31 R2 K133 ["header"]
      470 GETTABLEKS                       R31 R31 K137 ["font"]
      472 SETTABLEKS                       R31 R30 K127 ["Font"]
      474 CALL                             R28 2 1
      475 SETTABLEKS                       R28 R27 K114 ["ChooseGameText"]
      477 GETUPVAL                         R28 5
      478 GETTABLEKS                       R28 R28 K33 ["createElement"]
      480 GETUPVAL                         R29 11
      481 DUPTABLE                         R30 K139 [{["LayoutOrder"] = 2, ["Size"]}]
      482 GETIMPORT                        R31 K95 [UDim2.fromScale]
      484 LOADN                            R32 1
      485 LOADN                            R33 0
      486 CALL                             R31 2 1
      487 SETTABLEKS                       R31 R30 K91 ["Size"]
      489 CALL                             R28 2 1
      490 SETTABLEKS                       R28 R27 K115 ["Separator"]
      492 MOVE                             R28 R15
      493 JUMPIFNOT                        R28 ; [+6]
      494 GETUPVAL                         R28 5
      495 GETTABLEKS                       R28 R28 K33 ["createElement"]
      497 GETUPVAL                         R29 12
      498 DUPTABLE                         R30 K141 [{["LayoutOrder"] = 3}]
      499 CALL                             R28 2 1
      500 SETTABLEKS                       R28 R27 K116 ["EligibilityBanner"]
      502 GETUPVAL                         R28 5
      503 GETTABLEKS                       R28 R28 K33 ["createElement"]
      505 LOADK                            R29 K90 ["Frame"]
      506 NEWTABLE                         R30 8 0
      508 LOADN                            R31 4
      509 SETTABLEKS                       R31 R30 K47 ["LayoutOrder"]
      511 GETIMPORT                        R31 K105 [UDim2.new]
      513 LOADN                            R32 1
      514 LOADN                            R33 0
      515 LOADN                            R34 0
      516 GETTABLEKS                       R35 R2 K142 ["DROPDOWN_HEIGHT"]
      518 CALL                             R31 4 1
      519 SETTABLEKS                       R31 R30 K91 ["Size"]
      521 LOADN                            R31 1
      522 SETTABLEKS                       R31 R30 K109 ["BackgroundTransparency"]
      524 GETUPVAL                         R31 5
      525 GETTABLEKS                       R31 R31 K49 ["Ref"]
      527 GETTABLEKS                       R32 R0 K143 ["controlsRef"]
      529 SETTABLE                         R32 R30 R31
      530 GETUPVAL                         R31 5
      531 GETTABLEKS                       R31 R31 K111 ["Change"]
      533 GETTABLEKS                       R31 R31 K112 ["AbsoluteSize"]
      535 NEWCLOSURE                       R32 P2
      536 CAPTURE                          VAL R0
      537 SETTABLE                         R32 R30 R31
      538 DUPTABLE                         R31 K146 [{"SearchBar", "Creator"}]
      539 GETUPVAL                         R32 5
      540 GETTABLEKS                       R32 R32 K33 ["createElement"]
      542 GETUPVAL                         R33 13
      543 DUPTABLE                         R34 K152 [{["Position"], ["Size"], ["ShowSearchIcon"] = True, ["ShowSearchButton"] = False, ["IncrementalTextSearch"] = True, ["OnSearchRequested"]}]
      544 GETIMPORT                        R35 K105 [UDim2.new]
      546 LOADK                            R36 K153 [0.5]
      547 LOADN                            R37 12
      548 LOADN                            R38 0
      549 LOADN                            R39 0
      550 CALL                             R35 4 1
      551 SETTABLEKS                       R35 R34 K103 ["Position"]
      553 GETIMPORT                        R35 K105 [UDim2.new]
      555 LOADK                            R36 K153 [0.5]
      556 LOADN                            R37 -12
      557 LOADN                            R38 1
      558 LOADN                            R39 0
      559 CALL                             R35 4 1
      560 SETTABLEKS                       R35 R34 K91 ["Size"]
      562 GETTABLEKS                       R35 R0 K151 ["OnSearchRequested"]
      564 SETTABLEKS                       R35 R34 K151 ["OnSearchRequested"]
      566 CALL                             R32 2 1
      567 SETTABLEKS                       R32 R31 K144 ["SearchBar"]
      569 GETUPVAL                         R32 5
      570 GETTABLEKS                       R32 R32 K33 ["createElement"]
      572 GETUPVAL                         R33 14
      573 DUPTABLE                         R34 K159 [{"Items", "OnItemActivated", "PlaceholderText", "SelectedIndex", "Size", "Width"}]
      574 GETUPVAL                         R35 15
      575 MOVE                             R36 R12
      576 GETTABLEKS                       R37 R0 K160 ["createContentForSelectInput"]
      578 CALL                             R35 2 1
      579 SETTABLEKS                       R35 R34 K154 ["Items"]
      581 GETTABLEKS                       R35 R0 K161 ["onItemActivated"]
      583 SETTABLEKS                       R35 R34 K155 ["OnItemActivated"]
      585 SETTABLEKS                       R13 R34 K156 ["PlaceholderText"]
      587 GETUPVAL                         R35 10
      588 SETTABLEKS                       R35 R34 K157 ["SelectedIndex"]
      590 GETIMPORT                        R35 K105 [UDim2.new]
      592 LOADK                            R36 K153 [0.5]
      593 LOADN                            R37 -12
      594 LOADN                            R38 1
      595 LOADN                            R39 0
      596 CALL                             R35 4 1
      597 SETTABLEKS                       R35 R34 K91 ["Size"]
      599 GETTABLEKS                       R36 R0 K63 ["state"]
      601 GETTABLEKS                       R36 R36 K162 ["controlsWidth"]
      603 LOADN                            R37 0
      604 JUMPIFNOTLT                      R37 R36 ; [+12]
      606 GETTABLEKS                       R38 R0 K63 ["state"]
      608 GETTABLEKS                       R38 R38 K162 ["controlsWidth"]
      610 DIVK                             R37 R38 K138 [2]
      611 FASTCALL1                        MATH_FLOOR R37 ; [+2]
      612 GETIMPORT                        R36 K165 [math.floor]
      614 CALL                             R36 1 1
      615 SUBK                             R35 R36 K163 [12]
      616 JUMP                             ; [+1]
      617 LOADNIL                          R35
      618 SETTABLEKS                       R35 R34 K158 ["Width"]
      620 CALL                             R32 2 1
      621 SETTABLEKS                       R32 R31 K145 ["Creator"]
      623 CALL                             R28 3 1
      624 SETTABLEKS                       R28 R27 K117 ["Controls"]
      626 CALL                             R24 3 1
      627 SETTABLEKS                       R24 R23 K97 ["Header"]
      629 LOADB                            R24 0
      630 GETTABLEKS                       R25 R1 K51 ["GamesQueryState"]
      632 GETUPVAL                         R26 1
      633 GETTABLEKS                       R26 R26 K52 ["QUERY_STATE"]
      635 GETTABLEKS                       R26 R26 K53 ["QUERY_STATE_SUCCESS"]
      637 JUMPIFNOTEQ                      R25 R26 ; [+40]
      639 GETUPVAL                         R24 5
      640 GETTABLEKS                       R24 R24 K33 ["createElement"]
      642 GETUPVAL                         R25 16
      643 DUPTABLE                         R26 K170 [{["AutomaticCanvasSize"], ["Position"], ["Size"], ["NextPageRequestDistance"] = 100, ["NextPageFunc"]}]
      644 GETIMPORT                        R27 K108 [Enum.AutomaticSize.Y]
      646 SETTABLEKS                       R27 R26 K166 ["AutomaticCanvasSize"]
      648 GETIMPORT                        R27 K37 [UDim2.fromOffset]
      650 LOADN                            R28 30
      651 MOVE                             R29 R19
      652 CALL                             R27 2 1
      653 SETTABLEKS                       R27 R26 K103 ["Position"]
      655 GETIMPORT                        R27 K105 [UDim2.new]
      657 LOADN                            R28 1
      658 LOADN                            R29 -60
      659 LOADN                            R30 1
      660 MINUS                            R33 R19
      661 GETTABLEKS                       R34 R2 K171 ["FOOTER_HEIGHT"]
      663 SUB                              R32 R33 R34
      664 SUBK                             R31 R32 K88 [16]
      665 CALL                             R27 4 1
      666 SETTABLEKS                       R27 R26 K91 ["Size"]
      668 NEWCLOSURE                       R27 P3
      669 CAPTURE                          VAL R6
      670 CAPTURE                          UPVAL U9
      671 CAPTURE                          UPVAL U10
      672 CAPTURE                          VAL R9
      673 CAPTURE                          VAL R1
      674 SETTABLEKS                       R27 R26 K169 ["NextPageFunc"]
      676 MOVE                             R27 R14
      677 CALL                             R24 3 1
      678 SETTABLEKS                       R24 R23 K98 ["MainContentsSuccess"]
      680 LOADB                            R24 0
      681 GETTABLEKS                       R25 R1 K51 ["GamesQueryState"]
      683 GETUPVAL                         R26 1
      684 GETTABLEKS                       R26 R26 K52 ["QUERY_STATE"]
      686 GETTABLEKS                       R26 R26 K172 ["QUERY_STATE_QUERYING"]
      688 JUMPIFNOTEQ                      R25 R26 ; [+64]
      690 GETUPVAL                         R24 5
      691 GETTABLEKS                       R24 R24 K33 ["createElement"]
      693 LOADK                            R25 K90 ["Frame"]
      694 DUPTABLE                         R26 K173 [{"Position", "Size", "BackgroundColor3"}]
      695 GETIMPORT                        R27 K37 [UDim2.fromOffset]
      697 LOADN                            R28 30
      698 MOVE                             R29 R19
      699 CALL                             R27 2 1
      700 SETTABLEKS                       R27 R26 K103 ["Position"]
      702 GETIMPORT                        R27 K105 [UDim2.new]
      704 LOADN                            R28 1
      705 LOADN                            R29 -60
      706 LOADN                            R30 1
      707 MINUS                            R33 R19
      708 GETTABLEKS                       R34 R2 K171 ["FOOTER_HEIGHT"]
      710 SUB                              R32 R33 R34
      711 SUBK                             R31 R32 K88 [16]
      712 CALL                             R27 4 1
      713 SETTABLEKS                       R27 R26 K91 ["Size"]
      715 GETTABLEKS                       R27 R2 K96 ["backgroundColor"]
      717 SETTABLEKS                       R27 R26 K92 ["BackgroundColor3"]
      719 NEWTABLE                         R27 0 1
      721 GETUPVAL                         R28 5
      722 GETTABLEKS                       R28 R28 K33 ["createElement"]
      724 GETUPVAL                         R29 17
      725 DUPTABLE                         R30 K175 [{"Position", "AnchorPoint", "Size"}]
      726 GETIMPORT                        R31 K95 [UDim2.fromScale]
      728 LOADK                            R32 K153 [0.5]
      729 LOADK                            R33 K153 [0.5]
      730 CALL                             R31 2 1
      731 SETTABLEKS                       R31 R30 K103 ["Position"]
      733 GETIMPORT                        R31 K177 [Vector2.new]
      735 LOADK                            R32 K153 [0.5]
      736 LOADK                            R33 K153 [0.5]
      737 CALL                             R31 2 1
      738 SETTABLEKS                       R31 R30 K174 ["AnchorPoint"]
      740 GETIMPORT                        R31 K105 [UDim2.new]
      742 LOADN                            R32 0
      743 LOADN                            R33 200
      744 LOADN                            R34 0
      745 LOADN                            R35 50
      746 CALL                             R31 4 1
      747 SETTABLEKS                       R31 R30 K91 ["Size"]
      749 CALL                             R28 2 -1
      750 SETLIST                          R27 R28 -1 [1]
      752 CALL                             R24 3 1
      753 SETTABLEKS                       R24 R23 K99 ["MainContentsQuerying"]
      755 LOADB                            R24 0
      756 GETTABLEKS                       R25 R1 K51 ["GamesQueryState"]
      758 GETUPVAL                         R26 1
      759 GETTABLEKS                       R26 R26 K52 ["QUERY_STATE"]
      761 GETTABLEKS                       R26 R26 K178 ["QUERY_STATE_FAILED"]
      763 JUMPIFNOTEQ                      R25 R26 ; [+132]
      765 GETUPVAL                         R24 5
      766 GETTABLEKS                       R24 R24 K33 ["createElement"]
      768 GETUPVAL                         R25 16
      769 DUPTABLE                         R26 K180 [{"CanvasSize", "AutomaticCanvasSize", "Position", "Size", "BackgroundColor3"}]
      770 GETIMPORT                        R27 K105 [UDim2.new]
      772 CALL                             R27 0 1
      773 SETTABLEKS                       R27 R26 K179 ["CanvasSize"]
      775 GETIMPORT                        R27 K108 [Enum.AutomaticSize.Y]
      777 SETTABLEKS                       R27 R26 K166 ["AutomaticCanvasSize"]
      779 GETIMPORT                        R27 K37 [UDim2.fromOffset]
      781 LOADN                            R28 30
      782 MOVE                             R29 R19
      783 CALL                             R27 2 1
      784 SETTABLEKS                       R27 R26 K103 ["Position"]
      786 GETIMPORT                        R27 K105 [UDim2.new]
      788 LOADN                            R28 1
      789 LOADN                            R29 -60
      790 LOADN                            R30 1
      791 MINUS                            R33 R19
      792 GETTABLEKS                       R34 R2 K171 ["FOOTER_HEIGHT"]
      794 SUB                              R32 R33 R34
      795 SUBK                             R31 R32 K88 [16]
      796 CALL                             R27 4 1
      797 SETTABLEKS                       R27 R26 K91 ["Size"]
      799 GETTABLEKS                       R27 R2 K96 ["backgroundColor"]
      801 SETTABLEKS                       R27 R26 K92 ["BackgroundColor3"]
      803 NEWTABLE                         R27 0 3
      805 GETUPVAL                         R28 5
      806 GETTABLEKS                       R28 R28 K33 ["createElement"]
      808 LOADK                            R29 K119 ["UIListLayout"]
      809 DUPTABLE                         R30 K182 [{"SortOrder", "HorizontalAlignment", "Padding"}]
      810 GETIMPORT                        R31 K48 [Enum.SortOrder.LayoutOrder]
      812 SETTABLEKS                       R31 R30 K46 ["SortOrder"]
      814 GETIMPORT                        R31 K184 [Enum.HorizontalAlignment.Center]
      816 SETTABLEKS                       R31 R30 K181 ["HorizontalAlignment"]
      818 GETIMPORT                        R31 K123 [UDim.new]
      820 LOADN                            R32 0
      821 LOADN                            R33 16
      822 CALL                             R31 2 1
      823 SETTABLEKS                       R31 R30 K120 ["Padding"]
      825 CALL                             R28 2 1
      826 GETUPVAL                         R29 5
      827 GETTABLEKS                       R29 R29 K33 ["createElement"]
      829 LOADK                            R30 K124 ["TextLabel"]
      830 DUPTABLE                         R31 K186 [{["LayoutOrder"] = 1, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
      831 LOADK                            R34 K187 ["General"]
      832 LOADK                            R35 K188 ["FetchFailed"]
      833 NAMECALL                         R32 R3 K14 ["getText"]
      835 CALL                             R32 3 1
      836 SETTABLEKS                       R32 R31 K18 ["Text"]
      838 GETIMPORT                        R32 K95 [UDim2.fromScale]
      840 LOADN                            R33 1
      841 LOADN                            R34 0
      842 CALL                             R32 2 1
      843 SETTABLEKS                       R32 R31 K91 ["Size"]
      845 GETIMPORT                        R32 K108 [Enum.AutomaticSize.Y]
      847 SETTABLEKS                       R32 R31 K106 ["AutomaticSize"]
      849 GETIMPORT                        R32 K189 [Enum.TextXAlignment.Center]
      851 SETTABLEKS                       R32 R31 K126 ["TextXAlignment"]
      853 GETTABLEKS                       R32 R2 K190 ["failText"]
      855 GETTABLEKS                       R32 R32 K134 ["text"]
      857 SETTABLEKS                       R32 R31 K125 ["TextColor3"]
      859 GETTABLEKS                       R32 R2 K190 ["failText"]
      861 GETTABLEKS                       R32 R32 K137 ["font"]
      863 SETTABLEKS                       R32 R31 K127 ["Font"]
      865 CALL                             R29 2 1
      866 GETUPVAL                         R30 5
      867 GETTABLEKS                       R30 R30 K33 ["createElement"]
      869 GETUPVAL                         R31 18
      870 DUPTABLE                         R32 K194 [{["LayoutOrder"] = 2, ["Size"], ["Style"] = "Round", ["Text"], ["OnClick"]}]
      871 GETIMPORT                        R33 K37 [UDim2.fromOffset]
      873 LOADN                            R34 150
      874 LOADN                            R35 35
      875 CALL                             R33 2 1
      876 SETTABLEKS                       R33 R32 K91 ["Size"]
      878 LOADK                            R35 K195 ["Button"]
      879 LOADK                            R36 K196 ["Retry"]
      880 NAMECALL                         R33 R3 K14 ["getText"]
      882 CALL                             R33 3 1
      883 SETTABLEKS                       R33 R32 K18 ["Text"]
      885 NEWCLOSURE                       R33 P4
      886 CAPTURE                          VAL R9
      887 CAPTURE                          UPVAL U9
      888 CAPTURE                          UPVAL U10
      889 CAPTURE                          VAL R1
      890 SETTABLEKS                       R33 R32 K193 ["OnClick"]
      892 CALL                             R30 2 -1
      893 SETLIST                          R27 R28 -1 [1]
      895 CALL                             R24 3 1
      896 SETTABLEKS                       R24 R23 K100 ["MainContentsFailed"]
      898 GETUPVAL                         R24 5
      899 GETTABLEKS                       R24 R24 K33 ["createElement"]
      901 GETUPVAL                         R25 19
      902 DUPTABLE                         R26 K200 [{"MainButton", "OnClose", "NextScreen", "NextScreenText"}]
      903 DUPTABLE                         R27 K203 [{["Name"] = "Create", ["Active"] = False}]
      904 SETTABLEKS                       R27 R26 K197 ["MainButton"]
      906 SETTABLEKS                       R4 R26 K4 ["OnClose"]
      908 GETUPVAL                         R27 1
      909 GETTABLEKS                       R27 R27 K204 ["SCREENS"]
      911 GETTABLEKS                       R27 R27 K205 ["CREATE_NEW_GAME"]
      913 SETTABLEKS                       R27 R26 K198 ["NextScreen"]
      915 GETUPVAL                         R28 2
      916 JUMPIFNOT                        R28 ; [+2]
      917 LOADK                            R27 K206 ["CreateNewExperience"]
      918 JUMP                             ; [+1]
      919 LOADK                            R27 K207 ["CreateNewGame"]
      920 SETTABLEKS                       R27 R26 K199 ["NextScreenText"]
      922 CALL                             R24 2 1
      923 SETTABLEKS                       R24 R23 K101 ["Footer"]
      925 CALL                             R20 3 -1
      926 RETURN                           R20 -1

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Games"]
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 GETTABLEKS                       R6 R0 K0 ["props"]
        9 GETTABLEKS                       R6 R6 K1 ["Games"]
       11 LOADNIL                          R7
       12 SETTABLE                         R7 R6 R4
       13 FORGLOOP                         R1 2 ; [-7]
       15 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R2 R0 K0 ["ExistingGame"]
        2 GETTABLEKS                       R2 R2 K1 ["gameInfo"]
        4 GETTABLEKS                       R3 R0 K2 ["GroupsHavePermission"]
        6 GETTABLEKS                       R3 R3 K3 ["groupInfo"]
        8 DUPTABLE                         R4 K9 [{"NextPageCursor", "Games", "Groups", "GamesQueryState", "CurrentGameMinAge"}]
        9 GETTABLEKS                       R5 R2 K10 ["nextPageCursor"]
       11 SETTABLEKS                       R5 R4 K4 ["NextPageCursor"]
       13 GETTABLEKS                       R5 R2 K11 ["games"]
       15 SETTABLEKS                       R5 R4 K5 ["Games"]
       17 GETTABLEKS                       R5 R3 K12 ["groups"]
       19 SETTABLEKS                       R5 R4 K6 ["Groups"]
       21 GETTABLEKS                       R5 R2 K13 ["queryState"]
       23 SETTABLEKS                       R5 R4 K7 ["GamesQueryState"]
       25 GETTABLEKS                       R5 R2 K14 ["minimumAge"]
       27 SETTABLEKS                       R5 R4 K8 ["CurrentGameMinAge"]
       29 RETURN                           R4 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 LOADB                            R4 0
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 CALL                             R3 1 -1
        4 CALL                             R2 -1 0
        5 GETUPVAL                         R2 0
        6 GETUPVAL                         R3 2
        7 GETUPVAL                         R4 3
        8 GETTABLEKS                       R4 R4 K0 ["SCREENS"]
       10 GETTABLEKS                       R4 R4 K1 ["CHOOSE_PLACE"]
       12 CALL                             R3 1 -1
       13 CALL                             R2 -1 0
       14 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_21:
        0 DUPTABLE                         R1 K4 [{"DispatchLoadGroups", "DispatchLoadExistingGames", "OpenChoosePlacePage", "DispatchSetSelectedGroup"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["DispatchLoadGroups"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["DispatchLoadExistingGames"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 SETTABLEKS                       R2 R1 K2 ["OpenChoosePlacePage"]
       18 NEWCLOSURE                       R2 P3
       19 CAPTURE                          VAL R0
       20 CAPTURE                          UPVAL U5
       21 SETTABLEKS                       R2 R1 K3 ["DispatchSetSelectedGroup"]
       23 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["RoactRodux"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K9 [game]
       25 LOADK                            R5 K10 ["StudioService"]
       26 NAMECALL                         R3 R3 K11 ["GetService"]
       28 CALL                             R3 2 1
       29 GETIMPORT                        R4 K4 [require]
       31 GETTABLEKS                       R5 R0 K5 ["Packages"]
       33 GETTABLEKS                       R5 R5 K12 ["Framework"]
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R5 R4 K13 ["ContextServices"]
       38 GETTABLEKS                       R6 R5 K14 ["withContext"]
       40 GETTABLEKS                       R7 R4 K15 ["Dash"]
       42 GETTABLEKS                       R8 R7 K16 ["map"]
       44 GETIMPORT                        R9 K4 [require]
       46 GETTABLEKS                       R10 R0 K17 ["Src"]
       48 GETTABLEKS                       R10 R10 K18 ["Resources"]
       50 GETTABLEKS                       R10 R10 K19 ["Constants"]
       52 CALL                             R9 1 1
       53 GETIMPORT                        R10 K4 [require]
       55 GETTABLEKS                       R11 R0 K17 ["Src"]
       57 GETTABLEKS                       R11 R11 K20 ["Thunks"]
       59 GETTABLEKS                       R11 R11 K21 ["LoadExistingGames"]
       61 CALL                             R10 1 1
       62 GETIMPORT                        R11 K4 [require]
       64 GETTABLEKS                       R12 R0 K17 ["Src"]
       66 GETTABLEKS                       R12 R12 K20 ["Thunks"]
       68 GETTABLEKS                       R12 R12 K22 ["LoadExistingPlaces"]
       70 CALL                             R11 1 1
       71 GETIMPORT                        R12 K4 [require]
       73 GETTABLEKS                       R13 R0 K17 ["Src"]
       75 GETTABLEKS                       R13 R13 K20 ["Thunks"]
       77 GETTABLEKS                       R13 R13 K23 ["LoadGroups"]
       79 CALL                             R12 1 1
       80 GETIMPORT                        R13 K4 [require]
       82 GETTABLEKS                       R14 R0 K17 ["Src"]
       84 GETTABLEKS                       R14 R14 K20 ["Thunks"]
       86 GETTABLEKS                       R14 R14 K24 ["LoadGameConfiguration"]
       88 CALL                             R13 1 1
       89 GETIMPORT                        R14 K4 [require]
       91 GETTABLEKS                       R15 R0 K17 ["Src"]
       93 GETTABLEKS                       R15 R15 K25 ["Actions"]
       95 GETTABLEKS                       R15 R15 K26 ["SetScreen"]
       97 CALL                             R14 1 1
       98 GETIMPORT                        R15 K4 [require]
      100 GETTABLEKS                       R16 R0 K17 ["Src"]
      102 GETTABLEKS                       R16 R16 K25 ["Actions"]
      104 GETTABLEKS                       R16 R16 K27 ["SetSelectedGroup"]
      106 CALL                             R15 1 1
      107 GETIMPORT                        R16 K4 [require]
      109 GETTABLEKS                       R17 R0 K17 ["Src"]
      111 GETTABLEKS                       R17 R17 K28 ["Components"]
      113 GETTABLEKS                       R17 R17 K29 ["Footer"]
      115 CALL                             R16 1 1
      116 GETIMPORT                        R17 K4 [require]
      118 GETTABLEKS                       R18 R0 K17 ["Src"]
      120 GETTABLEKS                       R18 R18 K28 ["Components"]
      122 GETTABLEKS                       R18 R18 K30 ["TileGame"]
      124 CALL                             R17 1 1
      125 GETTABLEKS                       R18 R4 K31 ["UI"]
      127 GETTABLEKS                       R19 R18 K32 ["Button"]
      129 GETTABLEKS                       R20 R18 K33 ["LoadingIndicator"]
      131 GETTABLEKS                       R21 R18 K34 ["ScrollingFrame"]
      133 GETTABLEKS                       R22 R18 K35 ["SearchBar"]
      135 GETTABLEKS                       R23 R18 K36 ["SelectInput"]
      137 GETTABLEKS                       R24 R18 K37 ["Separator"]
      139 GETIMPORT                        R25 K4 [require]
      141 GETTABLEKS                       R26 R0 K17 ["Src"]
      143 GETTABLEKS                       R26 R26 K28 ["Components"]
      145 GETTABLEKS                       R26 R26 K38 ["EligibilityBanner"]
      147 CALL                             R25 1 1
      148 GETTABLEKS                       R26 R1 K39 ["PureComponent"]
      150 LOADK                            R28 K40 ["ScreenChooseGame"]
      151 NAMECALL                         R26 R26 K41 ["extend"]
      153 CALL                             R26 2 1
      154 NAMECALL                         R27 R3 K42 ["GetUserId"]
      156 CALL                             R27 1 1
      157 GETTABLEKS                       R28 R9 K43 ["SUBJECT_TYPE"]
      159 GETTABLEKS                       R28 R28 K44 ["USER"]
      161 LOADNIL                          R29
      162 GETIMPORT                        R30 K9 [game]
      164 LOADK                            R32 K45 ["TextService"]
      165 NAMECALL                         R30 R30 K11 ["GetService"]
      167 CALL                             R30 2 1
      168 GETIMPORT                        R31 K4 [require]
      170 GETTABLEKS                       R32 R0 K17 ["Src"]
      172 GETTABLEKS                       R32 R32 K18 ["Resources"]
      174 GETTABLEKS                       R32 R32 K19 ["Constants"]
      176 CALL                             R31 1 1
      177 GETIMPORT                        R32 K4 [require]
      179 GETTABLEKS                       R33 R0 K17 ["Src"]
      181 GETTABLEKS                       R33 R33 K46 ["Flags"]
      183 GETTABLEKS                       R33 R33 K47 ["getFFlagPublishPlaceAsGameToExperience"]
      185 CALL                             R32 1 1
      186 CALL                             R32 0 1
      187 GETIMPORT                        R33 K4 [require]
      189 GETTABLEKS                       R34 R0 K17 ["Src"]
      191 GETTABLEKS                       R34 R34 K46 ["Flags"]
      193 GETTABLEKS                       R34 R34 K48 ["getFFlagPublishPlaceAsAudiencesReplacement"]
      195 CALL                             R33 1 1
      196 GETIMPORT                        R34 K4 [require]
      198 GETTABLEKS                       R35 R0 K17 ["Src"]
      200 GETTABLEKS                       R35 R35 K46 ["Flags"]
      202 GETTABLEKS                       R35 R35 K49 ["getFFlagCOLLAB6755TimingBug2"]
      204 CALL                             R34 1 1
      205 GETIMPORT                        R35 K4 [require]
      207 GETTABLEKS                       R36 R0 K17 ["Src"]
      209 GETTABLEKS                       R36 R36 K46 ["Flags"]
      211 GETTABLEKS                       R36 R36 K50 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
      213 CALL                             R35 1 1
      214 NEWCLOSURE                       R36 P0
      215 CAPTURE                          REF R28
      216 CAPTURE                          REF R27
      217 CAPTURE                          REF R29
      218 CAPTURE                          VAL R1
      219 SETTABLEKS                       R36 R26 K51 ["init"]
      221 DUPCLOSURE                       R36 K52 [PROTO_4]
      222 SETTABLEKS                       R36 R26 K53 ["didMount"]
      224 NEWCLOSURE                       R36 P2
      225 CAPTURE                          VAL R31
      226 CAPTURE                          VAL R32
      227 CAPTURE                          VAL R3
      228 CAPTURE                          REF R29
      229 CAPTURE                          VAL R1
      230 CAPTURE                          VAL R17
      231 CAPTURE                          VAL R33
      232 CAPTURE                          VAL R34
      233 CAPTURE                          REF R28
      234 CAPTURE                          REF R27
      235 CAPTURE                          VAL R30
      236 CAPTURE                          VAL R24
      237 CAPTURE                          VAL R25
      238 CAPTURE                          VAL R22
      239 CAPTURE                          VAL R23
      240 CAPTURE                          VAL R8
      241 CAPTURE                          VAL R21
      242 CAPTURE                          VAL R20
      243 CAPTURE                          VAL R19
      244 CAPTURE                          VAL R16
      245 SETTABLEKS                       R36 R26 K54 ["renderLegacy"]
      247 NEWCLOSURE                       R36 P3
      248 CAPTURE                          VAL R35
      249 CAPTURE                          VAL R31
      250 CAPTURE                          VAL R32
      251 CAPTURE                          VAL R3
      252 CAPTURE                          REF R29
      253 CAPTURE                          VAL R1
      254 CAPTURE                          VAL R17
      255 CAPTURE                          VAL R33
      256 CAPTURE                          VAL R34
      257 CAPTURE                          REF R28
      258 CAPTURE                          REF R27
      259 CAPTURE                          VAL R24
      260 CAPTURE                          VAL R25
      261 CAPTURE                          VAL R22
      262 CAPTURE                          VAL R23
      263 CAPTURE                          VAL R8
      264 CAPTURE                          VAL R21
      265 CAPTURE                          VAL R20
      266 CAPTURE                          VAL R19
      267 CAPTURE                          VAL R16
      268 SETTABLEKS                       R36 R26 K55 ["render"]
      270 DUPCLOSURE                       R36 K56 [PROTO_15]
      271 SETTABLEKS                       R36 R26 K57 ["willUnmount"]
      273 MOVE                             R36 R6
      274 DUPTABLE                         R37 K61 [{"Stylizer", "Localization", "API"}]
      275 GETTABLEKS                       R38 R5 K58 ["Stylizer"]
      277 SETTABLEKS                       R38 R37 K58 ["Stylizer"]
      279 GETTABLEKS                       R38 R5 K59 ["Localization"]
      281 SETTABLEKS                       R38 R37 K59 ["Localization"]
      283 GETTABLEKS                       R38 R5 K60 ["API"]
      285 SETTABLEKS                       R38 R37 K60 ["API"]
      287 CALL                             R36 1 1
      288 MOVE                             R37 R26
      289 CALL                             R36 1 1
      290 MOVE                             R26 R36
      291 DUPCLOSURE                       R36 K62 [PROTO_16]
      292 DUPCLOSURE                       R37 K63 [PROTO_21]
      293 CAPTURE                          VAL R12
      294 CAPTURE                          VAL R10
      295 CAPTURE                          VAL R11
      296 CAPTURE                          VAL R14
      297 CAPTURE                          VAL R31
      298 CAPTURE                          VAL R15
      299 GETTABLEKS                       R38 R2 K64 ["connect"]
      301 MOVE                             R39 R36
      302 MOVE                             R40 R37
      303 CALL                             R38 2 1
      304 MOVE                             R39 R26
      305 CALL                             R38 1 -1
      306 CLOSEUPVALS                      R27
      307 RETURN                           R38 -1
