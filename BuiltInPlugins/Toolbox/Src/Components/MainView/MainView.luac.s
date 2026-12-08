PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Network"]
        5 GETTABLEKS                       R0 R0 K2 ["networkInterface"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["props"]
       10 GETTABLEKS                       R1 R1 K3 ["Settings"]
       12 LOADK                            R3 K4 ["Plugin"]
       13 NAMECALL                         R1 R1 K5 ["get"]
       15 CALL                             R1 2 1
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K0 ["props"]
       19 GETTABLEKS                       R2 R2 K6 ["nextPage"]
       21 MOVE                             R3 R0
       22 MOVE                             R4 R1
       23 CALL                             R2 2 0
       24 RETURN                           R0 0

PROTO_1:
        0 LOADN                            R2 0
        1 SETTABLEKS                       R2 R0 K0 ["headerHeight"]
        3 LOADN                            R2 0
        4 SETTABLEKS                       R2 R0 K1 ["containerWidth"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["createRef"]
        9 CALL                             R2 0 1
       10 SETTABLEKS                       R2 R0 K3 ["scrollingFrameRef"]
       12 NEWCLOSURE                       R2 P0
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R2 R0 K4 ["requestNextPage"]
       16 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Position"]
        4 JUMPIF                           R2 ; [+7]
        5 GETIMPORT                        R2 K4 [UDim2.new]
        7 LOADN                            R3 0
        8 LOADN                            R4 0
        9 LOADN                            R5 0
       10 LOADN                            R6 0
       11 CALL                             R2 4 1
       12 GETTABLEKS                       R3 R1 K5 ["Size"]
       14 JUMPIF                           R3 ; [+5]
       15 GETIMPORT                        R3 K7 [UDim2.fromScale]
       17 LOADN                            R4 1
       18 LOADN                            R5 1
       19 CALL                             R3 2 1
       20 GETTABLEKS                       R4 R1 K8 ["categoryName"]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K9 ["categoryIsFont"]
       25 MOVE                             R6 R4
       26 CALL                             R5 1 1
       27 GETTABLEKS                       R7 R1 K11 ["isLoading"]
       29 ORK                              R6 R7 K10 [False]
       30 GETTABLEKS                       R8 R1 K13 ["maxWidth"]
       32 ORK                              R7 R8 K12 [0]
       33 GETTABLEKS                       R8 R1 K14 ["networkErrors"]
       35 JUMPIF                           R8 ; [+2]
       36 NEWTABLE                         R8 0 0
       38 LENGTH                           R10 R8
       39 GETTABLE                         R9 R8 R10
       40 GETTABLEKS                       R10 R1 K15 ["includeUnverifiedCreators"]
       42 LOADN                            R14 2
       43 GETUPVAL                         R15 1
       44 GETTABLEKS                       R15 R15 K16 ["MAIN_VIEW_PADDING"]
       46 MUL                              R13 R14 R15
       47 SUB                              R12 R7 R13
       48 GETUPVAL                         R13 1
       49 GETTABLEKS                       R13 R13 K17 ["SCROLLBAR_PADDING"]
       51 SUB                              R11 R12 R13
       52 GETTABLEKS                       R12 R1 K18 ["creator"]
       54 JUMPIFNOT                        R12 ; [+4]
       55 GETTABLEKS                       R12 R1 K18 ["creator"]
       57 GETTABLEKS                       R12 R12 K19 ["Name"]
       59 GETTABLEKS                       R13 R1 K20 ["searchTerm"]
       61 LOADB                            R14 0
       62 LOADNIL                          R15
       63 LOADNIL                          R16
       64 LOADNIL                          R17
       65 LOADB                            R18 1
       66 JUMPIFEQKB                       R10 TRUE ; [+42]
       68 LOADB                            R18 1
       69 JUMPIFNOTEQKNIL                  R12 ; [+39]
       71 GETUPVAL                         R19 2
       72 CALL                             R19 0 1
       73 JUMPIFNOT                        R19 ; [+8]
       74 LOADB                            R18 1
       75 GETIMPORT                        R19 K22 [next]
       77 GETTABLEKS                       R20 R1 K23 ["creatorTargetIds"]
       79 CALL                             R19 1 1
       80 JUMPIFNOTEQKNIL                  R19 ; [+28]
       82 GETUPVAL                         R19 2
       83 CALL                             R19 0 1
       84 JUMPIFNOT                        R19 ; [+8]
       85 LOADB                            R18 1
       86 GETIMPORT                        R19 K22 [next]
       88 GETTABLEKS                       R20 R1 K24 ["groupTargetIds"]
       90 CALL                             R19 1 1
       91 JUMPIFNOTEQKNIL                  R19 ; [+17]
       93 LOADB                            R18 1
       94 GETTABLEKS                       R19 R1 K25 ["audioSearchInfo"]
       96 JUMPIFNOTEQKNIL                  R19 ; [+12]
       98 LOADB                            R18 1
       99 GETTABLEKS                       R19 R1 K26 ["additionalAudioSearchInfo"]
      101 JUMPIFNOTEQKNIL                  R19 ; [+7]
      103 GETTABLEKS                       R19 R1 K27 ["uiSortIntent"]
      105 JUMPIFNOTEQKNIL                  R19 ; [+2]
      107 LOADB                            R18 0 +1
      108 LOADB                            R18 1
      109 MOVE                             R17 R18
      110 LENGTH                           R18 R13
      111 LOADN                            R19 0
      112 JUMPIFLT                         R19 R18 ; [+2]
      114 LOADB                            R14 0 +1
      115 LOADB                            R14 1
      116 LOADB                            R18 0
      117 GETTABLEKS                       R19 R1 K28 ["correctionState"]
      119 GETUPVAL                         R20 3
      120 GETTABLEKS                       R20 R20 K29 ["AutocorrectResponseState"]
      122 GETTABLEKS                       R20 R20 K30 ["CorrectionAvailable"]
      124 JUMPIFNOTEQ                      R19 R20 ; [+7]
      126 GETTABLEKS                       R19 R1 K31 ["correctedQuery"]
      128 JUMPIFNOTEQKS                    R19 K32 [""] ; [+2]
      130 LOADB                            R18 0 +1
      131 LOADB                            R18 1
      132 LOADB                            R19 0
      133 GETTABLEKS                       R20 R1 K28 ["correctionState"]
      135 GETUPVAL                         R21 3
      136 GETTABLEKS                       R21 R21 K29 ["AutocorrectResponseState"]
      138 GETTABLEKS                       R21 R21 K33 ["CorrectionAccepted"]
      140 JUMPIFNOTEQ                      R20 R21 ; [+7]
      142 GETTABLEKS                       R20 R1 K34 ["userQuery"]
      144 JUMPIFNOTEQKS                    R20 K32 [""] ; [+2]
      146 LOADB                            R19 0 +1
      147 LOADB                            R19 1
      148 OR                               R20 R18 R19
      149 GETUPVAL                         R21 4
      150 GETTABLEKS                       R21 R21 K35 ["calculateMainViewHeaderHeight"]
      152 MOVE                             R22 R17
      153 LOADNIL                          R23
      154 LOADNIL                          R24
      155 LOADNIL                          R25
      156 MOVE                             R26 R14
      157 MOVE                             R27 R20
      158 CALL                             R21 6 2
      159 MOVE                             R15 R21
      160 MOVE                             R16 R22
      161 GETTABLEKS                       R21 R1 K36 ["tryOpenAssetConfig"]
      163 SETTABLEKS                       R11 R0 K37 ["containerWidth"]
      165 SETTABLEKS                       R15 R0 K38 ["headerHeight"]
      167 GETUPVAL                         R22 5
      168 GETTABLEKS                       R22 R22 K39 ["join"]
      170 DUPTABLE                         R23 K43 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      171 SETTABLEKS                       R2 R23 K1 ["Position"]
      173 SETTABLEKS                       R3 R23 K5 ["Size"]
      175 GETTABLEKS                       R24 R1 K44 ["WrapperProps"]
      177 CALL                             R22 2 1
      178 GETUPVAL                         R23 6
      179 GETTABLEKS                       R23 R23 K45 ["createElement"]
      181 GETUPVAL                         R24 7
      182 MOVE                             R25 R22
      183 DUPTABLE                         R26 K50 [{["ScrollingFrame"], ["AssetGridContainerNew"], ["LoadingIndicator"], ["NetworkError"] = False}]
      184 GETUPVAL                         R27 6
      185 GETTABLEKS                       R27 R27 K45 ["createElement"]
      187 LOADK                            R28 K51 ["Frame"]
      188 DUPTABLE                         R29 K52 [{["BackgroundTransparency"] = 1, ["Size"]}]
      189 GETIMPORT                        R30 K7 [UDim2.fromScale]
      191 LOADN                            R31 1
      192 LOADN                            R32 1
      193 CALL                             R30 2 1
      194 SETTABLEKS                       R30 R29 K5 ["Size"]
      196 DUPTABLE                         R30 K55 [{"UIPadding", "Header"}]
      197 GETUPVAL                         R31 6
      198 GETTABLEKS                       R31 R31 K45 ["createElement"]
      200 LOADK                            R32 K53 ["UIPadding"]
      201 DUPTABLE                         R33 K60 [{"PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop"}]
      202 GETIMPORT                        R34 K62 [UDim.new]
      204 LOADN                            R35 0
      205 GETUPVAL                         R36 1
      206 GETTABLEKS                       R36 R36 K16 ["MAIN_VIEW_PADDING"]
      208 CALL                             R34 2 1
      209 SETTABLEKS                       R34 R33 K56 ["PaddingBottom"]
      211 GETIMPORT                        R34 K62 [UDim.new]
      213 LOADN                            R35 0
      214 GETUPVAL                         R36 1
      215 GETTABLEKS                       R36 R36 K16 ["MAIN_VIEW_PADDING"]
      217 CALL                             R34 2 1
      218 SETTABLEKS                       R34 R33 K57 ["PaddingLeft"]
      220 GETIMPORT                        R34 K62 [UDim.new]
      222 LOADN                            R35 0
      223 GETUPVAL                         R36 1
      224 GETTABLEKS                       R36 R36 K16 ["MAIN_VIEW_PADDING"]
      226 CALL                             R34 2 1
      227 SETTABLEKS                       R34 R33 K58 ["PaddingRight"]
      229 GETIMPORT                        R34 K62 [UDim.new]
      231 LOADN                            R35 0
      232 GETUPVAL                         R36 1
      233 GETTABLEKS                       R36 R36 K16 ["MAIN_VIEW_PADDING"]
      235 CALL                             R34 2 1
      236 SETTABLEKS                       R34 R33 K59 ["PaddingTop"]
      238 CALL                             R31 2 1
      239 SETTABLEKS                       R31 R30 K53 ["UIPadding"]
      241 GETUPVAL                         R31 6
      242 GETTABLEKS                       R31 R31 K45 ["createElement"]
      244 GETUPVAL                         R32 8
      245 DUPTABLE                         R33 K65 [{"containerWidth", "showTags", "onBackToHome", "headerHeight"}]
      246 SETTABLEKS                       R11 R33 K37 ["containerWidth"]
      248 OR                               R34 R17 R14
      249 SETTABLEKS                       R34 R33 K63 ["showTags"]
      251 GETTABLEKS                       R34 R1 K64 ["onBackToHome"]
      253 SETTABLEKS                       R34 R33 K64 ["onBackToHome"]
      255 SETTABLEKS                       R15 R33 K38 ["headerHeight"]
      257 CALL                             R31 2 1
      258 SETTABLEKS                       R31 R30 K54 ["Header"]
      260 CALL                             R27 3 1
      261 SETTABLEKS                       R27 R26 K46 ["ScrollingFrame"]
      263 JUMPIFNOT                        R5 ; [+44]
      264 GETUPVAL                         R27 6
      265 GETTABLEKS                       R27 R27 K45 ["createElement"]
      267 GETUPVAL                         R28 9
      268 DUPTABLE                         R29 K70 [{"CategoryName", "IncludeUnverifiedCreators", "NoResultsPosition", "Position", "Size", "TryOpenAssetConfig"}]
      269 SETTABLEKS                       R4 R29 K66 ["CategoryName"]
      271 SETTABLEKS                       R10 R29 K67 ["IncludeUnverifiedCreators"]
      273 GETIMPORT                        R30 K72 [UDim2.fromOffset]
      275 LOADN                            R31 0
      276 GETUPVAL                         R33 2
      277 CALL                             R33 0 1
      278 JUMPIFNOT                        R33 ; [+4]
      279 LOADN                            R34 16
      280 ADD                              R33 R34 R15
      281 ADD                              R32 R33 R16
      282 JUMP                             ; [+2]
      283 LOADN                            R33 16
      284 ADD                              R32 R33 R15
      285 CALL                             R30 2 1
      286 SETTABLEKS                       R30 R29 K68 ["NoResultsPosition"]
      288 GETIMPORT                        R30 K72 [UDim2.fromOffset]
      290 LOADN                            R31 0
      291 ADD                              R32 R15 R16
      292 CALL                             R30 2 1
      293 SETTABLEKS                       R30 R29 K1 ["Position"]
      295 GETIMPORT                        R30 K4 [UDim2.new]
      297 LOADN                            R31 1
      298 LOADN                            R32 0
      299 LOADN                            R33 1
      300 SUB                              R34 R15 R16
      301 CALL                             R30 4 1
      302 SETTABLEKS                       R30 R29 K5 ["Size"]
      304 SETTABLEKS                       R21 R29 K69 ["TryOpenAssetConfig"]
      306 CALL                             R27 2 1
      307 JUMP                             ; [+57]
      308 GETUPVAL                         R27 6
      309 GETTABLEKS                       R27 R27 K45 ["createElement"]
      311 GETUPVAL                         R28 10
      312 DUPTABLE                         R29 K76 [{"NoResultsPosition", "OnSearchByCreator", "ParentAbsoluteSize", "ParentAbsolutePosition", "Position", "Size", "TryOpenAssetConfig"}]
      313 GETIMPORT                        R30 K72 [UDim2.fromOffset]
      315 LOADN                            R31 0
      316 GETUPVAL                         R33 2
      317 CALL                             R33 0 1
      318 JUMPIFNOT                        R33 ; [+4]
      319 LOADN                            R34 16
      320 ADD                              R33 R34 R15
      321 ADD                              R32 R33 R16
      322 JUMP                             ; [+2]
      323 LOADN                            R33 16
      324 ADD                              R32 R33 R15
      325 CALL                             R30 2 1
      326 SETTABLEKS                       R30 R29 K68 ["NoResultsPosition"]
      328 GETUPVAL                         R31 11
      329 CALL                             R31 0 1
      330 JUMPIFNOT                        R31 ; [+3]
      331 GETTABLEKS                       R30 R1 K73 ["OnSearchByCreator"]
      333 JUMP                             ; [+1]
      334 LOADNIL                          R30
      335 SETTABLEKS                       R30 R29 K73 ["OnSearchByCreator"]
      337 GETTABLEKS                       R30 R1 K77 ["AbsoluteSize"]
      339 SETTABLEKS                       R30 R29 K74 ["ParentAbsoluteSize"]
      341 GETTABLEKS                       R30 R1 K78 ["AbsolutePosition"]
      343 SETTABLEKS                       R30 R29 K75 ["ParentAbsolutePosition"]
      345 GETIMPORT                        R30 K72 [UDim2.fromOffset]
      347 LOADN                            R31 0
      348 ADD                              R32 R15 R16
      349 CALL                             R30 2 1
      350 SETTABLEKS                       R30 R29 K1 ["Position"]
      352 GETIMPORT                        R30 K4 [UDim2.new]
      354 LOADN                            R31 1
      355 LOADN                            R32 0
      356 LOADN                            R33 1
      357 MINUS                            R35 R15
      358 SUB                              R34 R35 R16
      359 CALL                             R30 4 1
      360 SETTABLEKS                       R30 R29 K5 ["Size"]
      362 SETTABLEKS                       R21 R29 K69 ["TryOpenAssetConfig"]
      364 CALL                             R27 2 1
      365 SETTABLEKS                       R27 R26 K47 ["AssetGridContainerNew"]
      367 MOVE                             R27 R6
      368 JUMPIFNOT                        R27 ; [+31]
      369 NOT                              R27 R5
      370 JUMPIFNOT                        R27 ; [+29]
      371 GETUPVAL                         R27 6
      372 GETTABLEKS                       R27 R27 K45 ["createElement"]
      374 GETUPVAL                         R28 12
      375 DUPTABLE                         R29 K82 [{["AnchorPoint"], ["Position"], ["Size"], ["ZIndex"] = 3}]
      376 GETIMPORT                        R30 K84 [Vector2.new]
      378 LOADK                            R31 K85 [0.5]
      379 LOADN                            R32 1
      380 CALL                             R30 2 1
      381 SETTABLEKS                       R30 R29 K79 ["AnchorPoint"]
      383 GETIMPORT                        R30 K4 [UDim2.new]
      385 LOADK                            R31 K85 [0.5]
      386 LOADN                            R32 0
      387 LOADN                            R33 1
      388 LOADN                            R34 -16
      389 CALL                             R30 4 1
      390 SETTABLEKS                       R30 R29 K1 ["Position"]
      392 GETIMPORT                        R30 K72 [UDim2.fromOffset]
      394 LOADN                            R31 92
      395 LOADN                            R32 24
      396 CALL                             R30 2 1
      397 SETTABLEKS                       R30 R29 K5 ["Size"]
      399 CALL                             R27 2 1
      400 SETTABLEKS                       R27 R26 K48 ["LoadingIndicator"]
      402 CALL                             R23 3 -1
      403 RETURN                           R23 -1

PROTO_3:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 GETTABLEKS                       R2 R0 K0 ["assets"]
        7 JUMPIF                           R2 ; [+2]
        8 NEWTABLE                         R2 0 0
       10 GETTABLEKS                       R3 R0 K1 ["pageInfo"]
       12 JUMPIF                           R3 ; [+2]
       13 NEWTABLE                         R3 0 0
       15 DUPTABLE                         R4 K14 [{"isLoading", "networkErrors", "audioSearchInfo", "additionalAudioSearchInfo", "categoryName", "searchTerm", "creator", "creatorTargetIds", "groupTargetIds", "includeUnverifiedCreators", "uiSortIntent", "correctionState"}]
       16 GETTABLEKS                       R6 R2 K2 ["isLoading"]
       18 ORK                              R5 R6 K15 [False]
       19 SETTABLEKS                       R5 R4 K2 ["isLoading"]
       21 GETTABLEKS                       R5 R0 K3 ["networkErrors"]
       23 JUMPIF                           R5 ; [+2]
       24 NEWTABLE                         R5 0 0
       26 SETTABLEKS                       R5 R4 K3 ["networkErrors"]
       28 GETTABLEKS                       R5 R3 K4 ["audioSearchInfo"]
       30 SETTABLEKS                       R5 R4 K4 ["audioSearchInfo"]
       32 GETTABLEKS                       R5 R3 K5 ["additionalAudioSearchInfo"]
       34 SETTABLEKS                       R5 R4 K5 ["additionalAudioSearchInfo"]
       36 GETTABLEKS                       R5 R3 K6 ["categoryName"]
       38 JUMPIF                           R5 ; [+5]
       39 GETUPVAL                         R5 0
       40 GETTABLEKS                       R5 R5 K16 ["DEFAULT"]
       42 GETTABLEKS                       R5 R5 K17 ["name"]
       44 SETTABLEKS                       R5 R4 K6 ["categoryName"]
       46 GETTABLEKS                       R6 R3 K7 ["searchTerm"]
       48 ORK                              R5 R6 K18 [""]
       49 SETTABLEKS                       R5 R4 K7 ["searchTerm"]
       51 GETTABLEKS                       R5 R3 K8 ["creator"]
       53 SETTABLEKS                       R5 R4 K8 ["creator"]
       55 GETUPVAL                         R6 1
       56 CALL                             R6 0 1
       57 JUMPIFNOT                        R6 ; [+13]
       58 GETTABLEKS                       R6 R3 K9 ["creatorTargetIds"]
       60 JUMPIFNOT                        R6 ; [+10]
       61 GETTABLEKS                       R6 R3 K9 ["creatorTargetIds"]
       63 GETUPVAL                         R7 2
       64 GETTABLEKS                       R7 R7 K19 ["None"]
       66 JUMPIFEQ                         R6 R7 ; [+4]
       68 GETTABLEKS                       R5 R3 K9 ["creatorTargetIds"]
       70 JUMP                             ; [+2]
       71 NEWTABLE                         R5 0 0
       73 SETTABLEKS                       R5 R4 K9 ["creatorTargetIds"]
       75 GETUPVAL                         R6 1
       76 CALL                             R6 0 1
       77 JUMPIFNOT                        R6 ; [+13]
       78 GETTABLEKS                       R6 R3 K10 ["groupTargetIds"]
       80 JUMPIFNOT                        R6 ; [+10]
       81 GETTABLEKS                       R6 R3 K10 ["groupTargetIds"]
       83 GETUPVAL                         R7 2
       84 GETTABLEKS                       R7 R7 K19 ["None"]
       86 JUMPIFEQ                         R6 R7 ; [+4]
       88 GETTABLEKS                       R5 R3 K10 ["groupTargetIds"]
       90 JUMP                             ; [+2]
       91 NEWTABLE                         R5 0 0
       93 SETTABLEKS                       R5 R4 K10 ["groupTargetIds"]
       95 GETTABLEKS                       R5 R3 K11 ["includeUnverifiedCreators"]
       97 SETTABLEKS                       R5 R4 K11 ["includeUnverifiedCreators"]
       99 GETTABLEKS                       R5 R3 K12 ["uiSortIntent"]
      101 SETTABLEKS                       R5 R4 K12 ["uiSortIntent"]
      103 GETTABLEKS                       R5 R3 K13 ["correctionState"]
      105 SETTABLEKS                       R5 R4 K13 ["correctionState"]
      107 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K1 [{"nextPage"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["nextPage"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["GuiService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETTABLEKS                       R1 R1 K6 ["Parent"]
       15 GETTABLEKS                       R1 R1 K6 ["Parent"]
       17 GETTABLEKS                       R2 R1 K7 ["Packages"]
       19 GETIMPORT                        R3 K9 [require]
       21 GETTABLEKS                       R4 R2 K10 ["Roact"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K9 [require]
       26 GETTABLEKS                       R5 R2 K11 ["RoactRodux"]
       28 CALL                             R4 1 1
       29 GETIMPORT                        R5 K9 [require]
       31 GETTABLEKS                       R6 R2 K12 ["Cryo"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K9 [require]
       36 GETTABLEKS                       R7 R2 K13 ["Framework"]
       38 CALL                             R6 1 1
       39 GETIMPORT                        R7 K9 [require]
       41 GETTABLEKS                       R8 R1 K14 ["Src"]
       43 GETTABLEKS                       R8 R8 K15 ["Util"]
       45 GETTABLEKS                       R8 R8 K16 ["Constants"]
       47 CALL                             R7 1 1
       48 GETIMPORT                        R8 K9 [require]
       50 GETTABLEKS                       R9 R1 K14 ["Src"]
       52 GETTABLEKS                       R9 R9 K15 ["Util"]
       54 GETTABLEKS                       R9 R9 K17 ["Layouter"]
       56 CALL                             R8 1 1
       57 GETIMPORT                        R9 K9 [require]
       59 GETTABLEKS                       R10 R1 K14 ["Src"]
       61 GETTABLEKS                       R10 R10 K18 ["Types"]
       63 GETTABLEKS                       R10 R10 K19 ["Category"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K9 [require]
       68 GETTABLEKS                       R11 R2 K13 ["Framework"]
       70 CALL                             R10 1 1
       71 GETTABLEKS                       R10 R10 K20 ["ContextServices"]
       73 GETTABLEKS                       R11 R10 K21 ["withContext"]
       75 GETIMPORT                        R12 K9 [require]
       77 GETTABLEKS                       R13 R1 K14 ["Src"]
       79 GETTABLEKS                       R13 R13 K20 ["ContextServices"]
       81 GETTABLEKS                       R13 R13 K22 ["Settings"]
       83 CALL                             R12 1 1
       84 GETIMPORT                        R13 K9 [require]
       86 GETTABLEKS                       R14 R1 K14 ["Src"]
       88 GETTABLEKS                       R14 R14 K20 ["ContextServices"]
       90 GETTABLEKS                       R14 R14 K23 ["NetworkContext"]
       92 CALL                             R13 1 1
       93 GETIMPORT                        R14 K9 [require]
       95 GETTABLEKS                       R15 R1 K14 ["Src"]
       97 GETTABLEKS                       R15 R15 K24 ["Components"]
       99 GETTABLEKS                       R15 R15 K25 ["AssetGridContainer"]
      101 CALL                             R14 1 1
      102 GETIMPORT                        R15 K9 [require]
      104 GETTABLEKS                       R16 R1 K14 ["Src"]
      106 GETTABLEKS                       R16 R16 K24 ["Components"]
      108 GETTABLEKS                       R16 R16 K26 ["InfoBanner"]
      110 CALL                             R15 1 1
      111 GETIMPORT                        R16 K9 [require]
      113 GETTABLEKS                       R17 R1 K14 ["Src"]
      115 GETTABLEKS                       R17 R17 K24 ["Components"]
      117 GETTABLEKS                       R17 R17 K27 ["NoResultsDetail"]
      119 CALL                             R16 1 1
      120 GETIMPORT                        R17 K9 [require]
      122 GETTABLEKS                       R18 R2 K28 ["Dash"]
      124 CALL                             R17 1 1
      125 GETTABLEKS                       R18 R6 K29 ["UI"]
      127 GETTABLEKS                       R18 R18 K30 ["LoadingIndicator"]
      129 GETTABLEKS                       R19 R6 K29 ["UI"]
      131 GETTABLEKS                       R19 R19 K31 ["Pane"]
      133 GETTABLEKS                       R20 R6 K32 ["Wrappers"]
      135 GETTABLEKS                       R20 R20 K33 ["withAbsoluteSizeAndPosition"]
      137 GETIMPORT                        R21 K9 [require]
      139 GETTABLEKS                       R22 R1 K14 ["Src"]
      141 GETTABLEKS                       R22 R22 K24 ["Components"]
      143 GETTABLEKS                       R22 R22 K34 ["MainView"]
      145 GETTABLEKS                       R22 R22 K35 ["MainViewHeader"]
      147 CALL                             R21 1 1
      148 GETIMPORT                        R22 K9 [require]
      150 GETTABLEKS                       R23 R1 K14 ["Src"]
      152 GETTABLEKS                       R23 R23 K24 ["Components"]
      154 GETTABLEKS                       R23 R23 K36 ["Toast"]
      156 CALL                             R22 1 1
      157 GETIMPORT                        R23 K9 [require]
      159 GETTABLEKS                       R24 R1 K14 ["Src"]
      161 GETTABLEKS                       R24 R24 K37 ["Networking"]
      163 GETTABLEKS                       R24 R24 K38 ["Requests"]
      165 GETTABLEKS                       R24 R24 K39 ["NextPageRequest"]
      167 CALL                             R23 1 1
      168 GETIMPORT                        R24 K9 [require]
      170 GETTABLEKS                       R25 R1 K14 ["Src"]
      172 GETTABLEKS                       R25 R25 K18 ["Types"]
      174 GETTABLEKS                       R25 R25 K40 ["AutocorrectTypes"]
      176 CALL                             R24 1 1
      177 GETIMPORT                        R25 K9 [require]
      179 GETTABLEKS                       R26 R1 K14 ["Src"]
      181 GETTABLEKS                       R26 R26 K24 ["Components"]
      183 GETTABLEKS                       R26 R26 K41 ["Font"]
      185 GETTABLEKS                       R26 R26 K42 ["FontView"]
      187 CALL                             R25 1 1
      188 GETIMPORT                        R26 K9 [require]
      190 GETTABLEKS                       R27 R1 K14 ["Src"]
      192 GETTABLEKS                       R27 R27 K15 ["Util"]
      194 GETTABLEKS                       R27 R27 K43 ["SharedFlags"]
      196 GETTABLEKS                       R27 R27 K44 ["getFFlagToolboxEnableSearchOptionsRefactor"]
      198 CALL                             R26 1 1
      199 GETIMPORT                        R27 K9 [require]
      201 GETTABLEKS                       R28 R1 K14 ["Src"]
      203 GETTABLEKS                       R28 R28 K15 ["Util"]
      205 GETTABLEKS                       R28 R28 K43 ["SharedFlags"]
      207 GETTABLEKS                       R28 R28 K45 ["getFFlagToolboxFixInventoryGridSearch"]
      209 CALL                             R27 1 1
      210 GETTABLEKS                       R28 R3 K46 ["PureComponent"]
      212 LOADK                            R30 K34 ["MainView"]
      213 NAMECALL                         R28 R28 K47 ["extend"]
      215 CALL                             R28 2 1
      216 DUPCLOSURE                       R29 K48 [PROTO_1]
      217 CAPTURE                          VAL R3
      218 SETTABLEKS                       R29 R28 K49 ["init"]
      220 DUPCLOSURE                       R29 K50 [PROTO_2]
      221 CAPTURE                          VAL R9
      222 CAPTURE                          VAL R7
      223 CAPTURE                          VAL R26
      224 CAPTURE                          VAL R24
      225 CAPTURE                          VAL R8
      226 CAPTURE                          VAL R17
      227 CAPTURE                          VAL R3
      228 CAPTURE                          VAL R19
      229 CAPTURE                          VAL R21
      230 CAPTURE                          VAL R25
      231 CAPTURE                          VAL R14
      232 CAPTURE                          VAL R27
      233 CAPTURE                          VAL R18
      234 SETTABLEKS                       R29 R28 K51 ["render"]
      236 MOVE                             R29 R11
      237 DUPTABLE                         R30 K54 [{"Settings", "Localization", "Network"}]
      238 SETTABLEKS                       R12 R30 K22 ["Settings"]
      240 GETTABLEKS                       R31 R10 K52 ["Localization"]
      242 SETTABLEKS                       R31 R30 K52 ["Localization"]
      244 SETTABLEKS                       R13 R30 K53 ["Network"]
      246 CALL                             R29 1 1
      247 MOVE                             R30 R28
      248 CALL                             R29 1 1
      249 MOVE                             R28 R29
      250 DUPCLOSURE                       R29 K55 [PROTO_3]
      251 CAPTURE                          VAL R9
      252 CAPTURE                          VAL R26
      253 CAPTURE                          VAL R5
      254 DUPCLOSURE                       R30 K56 [PROTO_5]
      255 CAPTURE                          VAL R23
      256 GETTABLEKS                       R31 R4 K57 ["connect"]
      258 MOVE                             R32 R29
      259 MOVE                             R33 R30
      260 CALL                             R31 2 1
      261 MOVE                             R32 R28
      262 CALL                             R31 1 1
      263 MOVE                             R28 R31
      264 MOVE                             R31 R20
      265 MOVE                             R32 R28
      266 CALL                             R31 1 -1
      267 RETURN                           R31 -1
