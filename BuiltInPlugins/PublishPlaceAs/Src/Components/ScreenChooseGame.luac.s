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
        0 DUPTABLE                         R1 K2 [{[1] = ""}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 GETTABLEKS                       R1 R0 K4 ["props"]
        5 GETTABLEKS                       R1 R1 K5 ["DispatchLoadExistingGames"]
        7 GETUPVAL                         R2 0
        8 GETUPVAL                         R3 1
        9 LOADNIL                          R4
       10 GETTABLEKS                       R5 R0 K4 ["props"]
       12 GETTABLEKS                       R5 R5 K6 ["IsPublish"]
       14 CALL                             R1 4 0
       15 GETTABLEKS                       R1 R0 K4 ["props"]
       17 GETTABLEKS                       R1 R1 K7 ["DispatchLoadGroups"]
       19 GETTABLEKS                       R2 R0 K4 ["props"]
       21 GETTABLEKS                       R2 R2 K6 ["IsPublish"]
       23 CALL                             R1 1 0
       24 DUPCLOSURE                       R1 K8 [PROTO_0]
       25 SETTABLEKS                       R1 R0 K9 ["createContentForSelectInput"]
       27 NEWCLOSURE                       R1 P1
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U0
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R1 R0 K10 ["onItemActivated"]
       34 NEWCLOSURE                       R1 P2
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R1 R0 K11 ["OnSearchRequested"]
       38 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_5:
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

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 LOADNIL                          R3
        4 GETUPVAL                         R4 3
        5 GETTABLEKS                       R4 R4 K0 ["IsPublish"]
        7 CALL                             R0 4 0
        8 RETURN                           R0 0

PROTO_7:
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

PROTO_8:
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

PROTO_9:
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

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 LOADB                            R4 0
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 MOVE                             R7 R1
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 CALL                             R5 4 -1
        7 CALL                             R4 -1 0
        8 RETURN                           R0 0

PROTO_12:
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

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_14:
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
      205 NEWCLOSURE                       R35 P0
      206 CAPTURE                          REF R28
      207 CAPTURE                          REF R27
      208 CAPTURE                          REF R29
      209 SETTABLEKS                       R35 R26 K50 ["init"]
      211 NEWCLOSURE                       R35 P1
      212 CAPTURE                          VAL R31
      213 CAPTURE                          VAL R32
      214 CAPTURE                          VAL R3
      215 CAPTURE                          REF R29
      216 CAPTURE                          VAL R1
      217 CAPTURE                          VAL R17
      218 CAPTURE                          VAL R33
      219 CAPTURE                          VAL R34
      220 CAPTURE                          REF R28
      221 CAPTURE                          REF R27
      222 CAPTURE                          VAL R30
      223 CAPTURE                          VAL R24
      224 CAPTURE                          VAL R25
      225 CAPTURE                          VAL R22
      226 CAPTURE                          VAL R23
      227 CAPTURE                          VAL R8
      228 CAPTURE                          VAL R21
      229 CAPTURE                          VAL R20
      230 CAPTURE                          VAL R19
      231 CAPTURE                          VAL R16
      232 SETTABLEKS                       R35 R26 K51 ["render"]
      234 DUPCLOSURE                       R35 K52 [PROTO_8]
      235 SETTABLEKS                       R35 R26 K53 ["willUnmount"]
      237 MOVE                             R35 R6
      238 DUPTABLE                         R36 K57 [{"Stylizer", "Localization", "API"}]
      239 GETTABLEKS                       R37 R5 K54 ["Stylizer"]
      241 SETTABLEKS                       R37 R36 K54 ["Stylizer"]
      243 GETTABLEKS                       R37 R5 K55 ["Localization"]
      245 SETTABLEKS                       R37 R36 K55 ["Localization"]
      247 GETTABLEKS                       R37 R5 K56 ["API"]
      249 SETTABLEKS                       R37 R36 K56 ["API"]
      251 CALL                             R35 1 1
      252 MOVE                             R36 R26
      253 CALL                             R35 1 1
      254 MOVE                             R26 R35
      255 DUPCLOSURE                       R35 K58 [PROTO_9]
      256 DUPCLOSURE                       R36 K59 [PROTO_14]
      257 CAPTURE                          VAL R12
      258 CAPTURE                          VAL R10
      259 CAPTURE                          VAL R11
      260 CAPTURE                          VAL R14
      261 CAPTURE                          VAL R31
      262 CAPTURE                          VAL R15
      263 GETTABLEKS                       R37 R2 K60 ["connect"]
      265 MOVE                             R38 R35
      266 MOVE                             R39 R36
      267 CALL                             R37 2 1
      268 MOVE                             R38 R26
      269 CALL                             R37 1 -1
      270 CLOSEUPVALS                      R27
      271 RETURN                           R37 -1
