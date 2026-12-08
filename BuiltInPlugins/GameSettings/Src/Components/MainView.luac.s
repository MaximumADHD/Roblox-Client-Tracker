PROTO_0:
        0 LOADNIL                          R1
        1 GETTABLEKS                       R2 R0 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["FirstSelectedId"]
        5 GETUPVAL                         R3 0
        6 JUMPIFNOT                        R3 ; [+3]
        7 JUMPIFNOTEQKS                    R2 K2 ["BasicInfo"] ; [+2]
        9 LOADK                            R2 K3 ["GameDetails"]
       10 JUMPIFNOT                        R2 ; [+27]
       11 JUMPIFEQKS                       R2 K4 [""] ; [+26]
       13 GETIMPORT                        R3 K6 [ipairs]
       15 GETUPVAL                         R4 1
       16 CALL                             R3 1 3
       17 FORGPREP_INEXT                   R3
       18 JUMPIFNOT                        R7 ; [+6]
       19 GETTABLEKS                       R8 R7 K7 ["LocalizationId"]
       21 JUMPIFNOTEQ                      R8 R2 ; [+3]
       23 MOVE                             R1 R6
       24 JUMP                             ; [+2]
       25 FORGLOOP                         R3 2 [inext] ; [-8]
       27 LOADK                            R6 K8 ["There are no pages in PageManifest with LocalizationId \""]
       28 MOVE                             R7 R2
       29 LOADK                            R8 K9 ["\""]
       30 CONCAT                           R5 R6 R8
       31 FASTCALL2                        ASSERT R1 R5 ; [+4]
       33 MOVE                             R4 R1
       34 GETIMPORT                        R3 K11 [assert]
       36 CALL                             R3 2 0
       37 JUMP                             ; [+19]
       38 LOADNIL                          R3
       39 GETIMPORT                        R4 K6 [ipairs]
       41 GETUPVAL                         R5 1
       42 CALL                             R4 1 3
       43 FORGPREP_INEXT                   R4
       44 JUMPIFNOT                        R8 ; [+2]
       45 MOVE                             R3 R7
       46 JUMP                             ; [+2]
       47 FORGLOOP                         R4 2 [inext] ; [-4]
       49 FASTCALL2K                       ASSERT R3 K12 ; [+5]
       51 MOVE                             R5 R3
       52 LOADK                            R6 K12 ["There are no valid pages in PageManifest"]
       53 GETIMPORT                        R4 K11 [assert]
       55 CALL                             R4 2 0
       56 MOVE                             R1 R3
       57 DUPTABLE                         R3 K18 [{["Selected"], ["VisitedPages"], ["PageContentOffset"] = 0, ["BannerHeight"] = 0}]
       58 SETTABLEKS                       R1 R3 K13 ["Selected"]
       60 NEWTABLE                         R4 1 0
       62 LOADB                            R5 1
       63 SETTABLE                         R5 R4 R1
       64 SETTABLEKS                       R4 R3 K14 ["VisitedPages"]
       66 SETTABLEKS                       R3 R0 K19 ["state"]
       68 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R0 K0 ["state"]
        3 GETTABLEKS                       R4 R4 K1 ["Selected"]
        5 GETTABLE                         R2 R3 R4
        6 GETTABLEKS                       R2 R2 K2 ["LocalizationId"]
        8 GETUPVAL                         R4 0
        9 GETTABLE                         R3 R4 R1
       10 GETTABLEKS                       R3 R3 K2 ["LocalizationId"]
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K3 ["onTabChangeEvent"]
       15 MOVE                             R5 R2
       16 MOVE                             R6 R3
       17 CALL                             R4 2 0
       18 DUPTABLE                         R6 K5 [{"Selected", "VisitedPages"}]
       19 SETTABLEKS                       R1 R6 K1 ["Selected"]
       21 GETUPVAL                         R7 2
       22 GETTABLEKS                       R7 R7 K6 ["Dictionary"]
       24 GETTABLEKS                       R7 R7 K7 ["join"]
       26 GETTABLEKS                       R8 R0 K0 ["state"]
       28 GETTABLEKS                       R8 R8 K4 ["VisitedPages"]
       30 NEWTABLE                         R9 1 0
       32 LOADB                            R10 1
       33 SETTABLE                         R10 R9 R1
       34 CALL                             R7 2 1
       35 SETTABLEKS                       R7 R6 K4 ["VisitedPages"]
       37 NAMECALL                         R4 R0 K8 ["setState"]
       39 CALL                             R4 2 0
       40 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 LOADB                            R3 0
        3 GETIMPORT                        R4 K3 [Enum.StudioCloseMode.None]
        5 NAMECALL                         R0 R0 K4 ["ShowSaveOrPublishPlaceToRoblox"]
        7 CALL                             R0 4 0
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K5 ["props"]
       11 GETTABLEKS                       R0 R0 K6 ["OnClose"]
       13 LOADB                            R1 0
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"BannerHeight"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K3 ["Y"]
        6 SETTABLEKS                       R4 R3 K0 ["BannerHeight"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["pageSelected"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["Parent"]
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R3 R0 K1 ["AbsolutePosition"]
        6 GETTABLEKS                       R4 R1 K1 ["AbsolutePosition"]
        8 SUB                              R2 R3 R4
        9 GETUPVAL                         R3 0
       10 DUPTABLE                         R5 K3 [{"PageContentOffset"}]
       11 GETTABLEKS                       R6 R2 K4 ["X"]
       13 SETTABLEKS                       R6 R5 K2 ["PageContentOffset"]
       15 NAMECALL                         R3 R3 K5 ["setState"]
       17 CALL                             R3 2 0
       18 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["OnClose"]
        5 MOVE                             R3 R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R2 R2 K2 ["Selected"]
        6 GETTABLEKS                       R3 R1 K3 ["Stylizer"]
        8 GETTABLEKS                       R4 R1 K4 ["Localization"]
       10 GETTABLEKS                       R6 R1 K5 ["GameId"]
       12 JUMPIFNOTEQKN                    R6 K6 [0] ; [+2]
       14 LOADB                            R5 0 +1
       15 LOADB                            R5 1
       16 GETTABLEKS                       R6 R1 K7 ["PageLoadStates"]
       18 GETUPVAL                         R8 0
       19 GETTABLE                         R7 R8 R2
       20 LOADB                            R8 0
       21 JUMPIFEQKNIL                     R7 ; [+7]
       23 GETTABLEKS                       R9 R7 K8 ["HideFooter"]
       25 JUMPIFEQKB                       R9 TRUE ; [+2]
       27 LOADB                            R8 0 +1
       28 LOADB                            R8 1
       29 JUMPIFNOT                        R8 ; [+2]
       30 LOADN                            R9 0
       31 JUMP                             ; [+4]
       32 GETTABLEKS                       R9 R3 K9 ["footer"]
       34 GETTABLEKS                       R9 R9 K10 ["height"]
       36 NEWTABLE                         R10 0 0
       38 NEWTABLE                         R11 0 0
       40 NEWTABLE                         R12 0 0
       42 NEWTABLE                         R13 0 0
       44 JUMPIFNOT                        R5 ; [+110]
       45 GETIMPORT                        R14 K12 [ipairs]
       47 GETUPVAL                         R15 0
       48 CALL                             R14 1 3
       49 FORGPREP_INEXT                   R14
       50 JUMPIFNOT                        R18 ; [+102]
       51 GETTABLEKS                       R20 R18 K13 ["LocalizationId"]
       53 GETTABLE                         R19 R6 R20
       54 GETTABLEKS                       R20 R18 K13 ["LocalizationId"]
       56 SETTABLE                         R20 R11 R17
       57 GETTABLEKS                       R20 R18 K14 ["MenuTitleLocalizationId"]
       59 JUMPIF                           R20 ; [+2]
       60 GETTABLEKS                       R20 R18 K13 ["LocalizationId"]
       62 SETTABLE                         R20 R12 R17
       63 GETTABLEKS                       R20 R18 K15 ["MenuTitleFallback"]
       65 SETTABLE                         R20 R13 R17
       66 LOADB                            R20 1
       67 GETTABLEKS                       R21 R18 K16 ["KeepMounted"]
       69 JUMPIFEQKB                       R21 TRUE ; [+12]
       71 LOADB                            R20 1
       72 GETTABLEKS                       R21 R18 K13 ["LocalizationId"]
       74 JUMPIFEQKS                       R21 K17 ["GameDetails"] ; [+7]
       76 GETTABLEKS                       R21 R18 K13 ["LocalizationId"]
       78 JUMPIFEQKS                       R21 K18 ["Collaboration"] ; [+2]
       80 LOADB                            R20 0 +1
       81 LOADB                            R20 1
       82 FASTCALL1                        TOSTRING R18 ; [+3]
       83 MOVE                             R22 R18
       84 GETIMPORT                        R21 K20 [tostring]
       86 CALL                             R21 1 1
       87 JUMPIFEQ                         R17 R2 ; [+11]
       89 JUMPIFNOTEQKNIL                  R19 ; [+9]
       91 MOVE                             R22 R20
       92 JUMPIFNOT                        R22 ; [+59]
       93 GETTABLEKS                       R23 R0 K1 ["state"]
       95 GETTABLEKS                       R23 R23 K21 ["VisitedPages"]
       97 GETTABLE                         R22 R23 R17
       98 JUMPIFNOT                        R22 ; [+53]
       99 GETUPVAL                         R22 1
      100 GETTABLEKS                       R22 R22 K22 ["createElement"]
      102 LOADK                            R23 K23 ["Frame"]
      103 DUPTABLE                         R24 K28 [{["BackgroundTransparency"] = 1, ["Size"], ["Visible"]}]
      104 GETIMPORT                        R25 K31 [UDim2.fromScale]
      106 LOADN                            R26 1
      107 LOADN                            R27 1
      108 CALL                             R25 2 1
      109 SETTABLEKS                       R25 R24 K26 ["Size"]
      111 JUMPIFEQ                         R17 R2 ; [+2]
      113 LOADB                            R25 0 +1
      114 LOADB                            R25 1
      115 SETTABLEKS                       R25 R24 K27 ["Visible"]
      117 DUPTABLE                         R25 K33 [{"PageContents"}]
      118 GETUPVAL                         R26 1
      119 GETTABLEKS                       R26 R26 K22 ["createElement"]
      121 MOVE                             R27 R18
      122 GETTABLEKS                       R29 R18 K34 ["UsesGameId"]
      124 JUMPIFNOT                        R29 ; [+22]
      125 DUPTABLE                         R28 K40 [{"UniverseId", "HasOtherUnsavedChanges", "IsEditorOpen", "BlockForTeamCreate", "UnblockForTeamCreate"}]
      126 GETTABLEKS                       R29 R1 K5 ["GameId"]
      128 SETTABLEKS                       R29 R28 K35 ["UniverseId"]
      130 GETTABLEKS                       R29 R1 K36 ["HasOtherUnsavedChanges"]
      132 SETTABLEKS                       R29 R28 K36 ["HasOtherUnsavedChanges"]
      134 GETTABLEKS                       R29 R1 K37 ["IsEditorOpen"]
      136 SETTABLEKS                       R29 R28 K37 ["IsEditorOpen"]
      138 GETTABLEKS                       R29 R1 K38 ["BlockForTeamCreate"]
      140 SETTABLEKS                       R29 R28 K38 ["BlockForTeamCreate"]
      142 GETTABLEKS                       R29 R1 K39 ["UnblockForTeamCreate"]
      144 SETTABLEKS                       R29 R28 K39 ["UnblockForTeamCreate"]
      146 JUMP                             ; [+1]
      147 LOADNIL                          R28
      148 CALL                             R26 2 1
      149 SETTABLEKS                       R26 R25 K32 ["PageContents"]
      151 CALL                             R22 3 1
      152 SETTABLE                         R22 R10 R21
      153 FORGLOOP                         R14 2 [inext] ; [-104]
      155 LOADK                            R16 K41 ["General"]
      156 LOADK                            R17 K42 ["PublishText"]
      157 NAMECALL                         R14 R4 K43 ["getText"]
      159 CALL                             R14 3 1
      160 LOADK                            R17 K41 ["General"]
      161 LOADK                            R18 K44 ["ButtonPublish"]
      162 NAMECALL                         R15 R4 K43 ["getText"]
      164 CALL                             R15 3 1
      165 GETUPVAL                         R16 2
      166 JUMPIFNOT                        R16 ; [+7]
      167 LOADK                            R18 K41 ["General"]
      168 LOADK                            R19 K45 ["SaveTextExp"]
      169 NAMECALL                         R16 R4 K43 ["getText"]
      171 CALL                             R16 3 1
      172 MOVE                             R14 R16
      173 JUMP                             ; [+6]
      174 LOADK                            R18 K41 ["General"]
      175 LOADK                            R19 K46 ["SaveText"]
      176 NAMECALL                         R16 R4 K43 ["getText"]
      178 CALL                             R16 3 1
      179 MOVE                             R14 R16
      180 LOADK                            R18 K41 ["General"]
      181 LOADK                            R19 K47 ["ButtonSaveToRoblox"]
      182 NAMECALL                         R16 R4 K43 ["getText"]
      184 CALL                             R16 3 1
      185 MOVE                             R15 R16
      186 GETUPVAL                         R16 3
      187 MOVE                             R18 R15
      188 GETTABLEKS                       R19 R3 K48 ["fontStyle"]
      190 GETTABLEKS                       R19 R19 K49 ["Normal"]
      192 GETTABLEKS                       R19 R19 K50 ["TextSize"]
      194 GETTABLEKS                       R20 R3 K48 ["fontStyle"]
      196 GETTABLEKS                       R20 R20 K49 ["Normal"]
      198 GETTABLEKS                       R20 R20 K51 ["Font"]
      200 GETIMPORT                        R21 K54 [Vector2.new]
      202 LOADK                            R22 K55 [Infinity]
      203 LOADK                            R23 K55 [Infinity]
      204 CALL                             R21 2 -1
      205 NAMECALL                         R16 R16 K56 ["GetTextSize"]
      207 CALL                             R16 -1 1
      208 GETUPVAL                         R17 1
      209 GETTABLEKS                       R17 R17 K22 ["createElement"]
      211 LOADK                            R18 K23 ["Frame"]
      212 DUPTABLE                         R19 K57 [{["Size"], ["BackgroundTransparency"] = 1, ["Visible"]}]
      213 GETIMPORT                        R20 K31 [UDim2.fromScale]
      215 LOADN                            R21 1
      216 LOADN                            R22 1
      217 CALL                             R20 2 1
      218 SETTABLEKS                       R20 R19 K26 ["Size"]
      220 GETTABLEKS                       R21 R1 K58 ["ChangingTeamCreate"]
      222 NOT                              R20 R21
      223 SETTABLEKS                       R20 R19 K27 ["Visible"]
      225 JUMPIF                           R5 ; [+120]
      226 DUPTABLE                         R20 K61 [{"UseText", "PublishButton"}]
      227 GETUPVAL                         R21 1
      228 GETTABLEKS                       R21 R21 K22 ["createElement"]
      230 GETUPVAL                         R22 4
      231 GETUPVAL                         R23 5
      232 GETTABLEKS                       R23 R23 K62 ["Dictionary"]
      234 GETTABLEKS                       R23 R23 K63 ["join"]
      236 GETTABLEKS                       R24 R3 K48 ["fontStyle"]
      238 GETTABLEKS                       R24 R24 K49 ["Normal"]
      240 DUPTABLE                         R25 K68 [{["Position"], ["AnchorPoint"], ["Text"], ["BackgroundTransparency"] = 1, ["width"]}]
      241 GETIMPORT                        R26 K69 [UDim2.new]
      243 LOADK                            R27 K70 [0.5]
      244 LOADN                            R28 0
      245 LOADN                            R29 0
      246 GETTABLEKS                       R30 R3 K71 ["mainView"]
      248 GETTABLEKS                       R30 R30 K72 ["publishText"]
      250 GETTABLEKS                       R30 R30 K73 ["offset"]
      252 CALL                             R26 4 1
      253 SETTABLEKS                       R26 R25 K64 ["Position"]
      255 GETIMPORT                        R26 K54 [Vector2.new]
      257 LOADK                            R27 K70 [0.5]
      258 LOADK                            R28 K70 [0.5]
      259 CALL                             R26 2 1
      260 SETTABLEKS                       R26 R25 K65 ["AnchorPoint"]
      262 SETTABLEKS                       R14 R25 K66 ["Text"]
      264 GETTABLEKS                       R26 R3 K71 ["mainView"]
      266 GETTABLEKS                       R26 R26 K72 ["publishText"]
      268 GETTABLEKS                       R26 R26 K67 ["width"]
      270 SETTABLEKS                       R26 R25 K67 ["width"]
      272 CALL                             R23 2 -1
      273 CALL                             R21 -1 1
      274 SETTABLEKS                       R21 R20 K59 ["UseText"]
      276 GETUPVAL                         R21 1
      277 GETTABLEKS                       R21 R21 K22 ["createElement"]
      279 GETUPVAL                         R22 6
      280 DUPTABLE                         R23 K77 [{["Style"] = "GameSettingsPrimaryButton", ["Text"], ["Size"], ["Position"], ["AnchorPoint"], ["OnClick"]}]
      281 SETTABLEKS                       R15 R23 K66 ["Text"]
      283 GETIMPORT                        R24 K79 [UDim2.fromOffset]
      285 GETTABLEKS                       R26 R16 K80 ["X"]
      287 GETTABLEKS                       R27 R3 K71 ["mainView"]
      289 GETTABLEKS                       R27 R27 K81 ["publishButton"]
      291 GETTABLEKS                       R27 R27 K82 ["paddingX"]
      293 ADD                              R25 R26 R27
      294 GETTABLEKS                       R27 R16 K83 ["Y"]
      296 GETTABLEKS                       R28 R3 K71 ["mainView"]
      298 GETTABLEKS                       R28 R28 K81 ["publishButton"]
      300 GETTABLEKS                       R28 R28 K84 ["paddingY"]
      302 ADD                              R26 R27 R28
      303 CALL                             R24 2 1
      304 SETTABLEKS                       R24 R23 K26 ["Size"]
      306 GETIMPORT                        R24 K69 [UDim2.new]
      308 LOADK                            R25 K70 [0.5]
      309 LOADN                            R26 0
      310 LOADN                            R27 0
      311 GETTABLEKS                       R28 R3 K71 ["mainView"]
      313 GETTABLEKS                       R28 R28 K81 ["publishButton"]
      315 GETTABLEKS                       R28 R28 K73 ["offset"]
      317 CALL                             R24 4 1
      318 SETTABLEKS                       R24 R23 K64 ["Position"]
      320 GETIMPORT                        R24 K54 [Vector2.new]
      322 LOADK                            R25 K70 [0.5]
      323 LOADK                            R26 K70 [0.5]
      324 CALL                             R24 2 1
      325 SETTABLEKS                       R24 R23 K65 ["AnchorPoint"]
      327 NEWCLOSURE                       R24 P0
      328 CAPTURE                          UPVAL U7
      329 CAPTURE                          VAL R0
      330 SETTABLEKS                       R24 R23 K76 ["OnClick"]
      332 NEWTABLE                         R24 0 1
      334 GETUPVAL                         R25 1
      335 GETTABLEKS                       R25 R25 K22 ["createElement"]
      337 GETUPVAL                         R26 8
      338 DUPTABLE                         R27 K87 [{["Cursor"] = "PointingHand"}]
      339 CALL                             R25 2 -1
      340 SETLIST                          R24 R25 -1 [1]
      342 CALL                             R21 3 1
      343 SETTABLEKS                       R21 R20 K60 ["PublishButton"]
      345 JUMPIF                           R20 ; [+274]
      346 DUPTABLE                         R20 K93 [{"Padding", "Layout", "PermissionsBanner", "CenterContent", "FooterContent"}]
      347 GETUPVAL                         R22 9
      348 JUMPIFNOT                        R22 ; [+2]
      349 LOADNIL                          R21
      350 JUMP                             ; [+13]
      351 GETUPVAL                         R21 1
      352 GETTABLEKS                       R21 R21 K22 ["createElement"]
      354 LOADK                            R22 K94 ["UIPadding"]
      355 DUPTABLE                         R23 K96 [{"PaddingTop"}]
      356 GETIMPORT                        R24 K98 [UDim.new]
      358 LOADN                            R25 0
      359 LOADN                            R26 5
      360 CALL                             R24 2 1
      361 SETTABLEKS                       R24 R23 K95 ["PaddingTop"]
      363 CALL                             R21 2 1
      364 SETTABLEKS                       R21 R20 K88 ["Padding"]
      366 GETUPVAL                         R21 1
      367 GETTABLEKS                       R21 R21 K22 ["createElement"]
      369 LOADK                            R22 K99 ["UIListLayout"]
      370 DUPTABLE                         R23 K102 [{"FillDirection", "SortOrder"}]
      371 GETIMPORT                        R24 K105 [Enum.FillDirection.Vertical]
      373 SETTABLEKS                       R24 R23 K100 ["FillDirection"]
      375 GETIMPORT                        R24 K107 [Enum.SortOrder.LayoutOrder]
      377 SETTABLEKS                       R24 R23 K101 ["SortOrder"]
      379 CALL                             R21 2 1
      380 SETTABLEKS                       R21 R20 K89 ["Layout"]
      382 GETUPVAL                         R22 10
      383 JUMPIFNOT                        R22 ; [+2]
      384 LOADNIL                          R21
      385 JUMP                             ; [+52]
      386 GETUPVAL                         R21 1
      387 GETTABLEKS                       R21 R21 K22 ["createElement"]
      389 LOADK                            R22 K23 ["Frame"]
      390 NEWTABLE                         R23 8 0
      392 GETIMPORT                        R24 K31 [UDim2.fromScale]
      394 LOADN                            R25 1
      395 LOADN                            R26 0
      396 CALL                             R24 2 1
      397 SETTABLEKS                       R24 R23 K26 ["Size"]
      399 GETIMPORT                        R24 K109 [Enum.AutomaticSize.Y]
      401 SETTABLEKS                       R24 R23 K108 ["AutomaticSize"]
      403 LOADN                            R24 1
      404 SETTABLEKS                       R24 R23 K24 ["BackgroundTransparency"]
      406 LOADN                            R24 0
      407 SETTABLEKS                       R24 R23 K106 ["LayoutOrder"]
      409 GETUPVAL                         R24 1
      410 GETTABLEKS                       R24 R24 K110 ["Change"]
      412 GETTABLEKS                       R24 R24 K111 ["AbsoluteSize"]
      414 NEWCLOSURE                       R25 P1
      415 CAPTURE                          VAL R0
      416 SETTABLE                         R25 R23 R24
      417 DUPTABLE                         R24 K113 [{"Banner"}]
      418 GETUPVAL                         R25 1
      419 GETTABLEKS                       R25 R25 K22 ["createElement"]
      421 GETUPVAL                         R26 11
      422 DUPTABLE                         R27 K115 [{"GameId", "BannerText"}]
      423 GETTABLEKS                       R28 R1 K5 ["GameId"]
      425 SETTABLEKS                       R28 R27 K5 ["GameId"]
      427 LOADK                            R30 K41 ["General"]
      428 LOADK                            R31 K116 ["PermissionsBannerText"]
      429 NAMECALL                         R28 R4 K43 ["getText"]
      431 CALL                             R28 3 1
      432 SETTABLEKS                       R28 R27 K114 ["BannerText"]
      434 CALL                             R25 2 1
      435 SETTABLEKS                       R25 R24 K112 ["Banner"]
      437 CALL                             R21 3 1
      438 SETTABLEKS                       R21 R20 K90 ["PermissionsBanner"]
      440 GETUPVAL                         R21 1
      441 GETTABLEKS                       R21 R21 K22 ["createElement"]
      443 GETUPVAL                         R22 12
      444 DUPTABLE                         R23 K117 [{["LayoutOrder"] = 1, ["Size"]}]
      445 GETIMPORT                        R24 K69 [UDim2.new]
      447 LOADN                            R25 1
      448 LOADN                            R26 0
      449 LOADN                            R27 1
      450 GETTABLEKS                       R30 R0 K1 ["state"]
      452 GETTABLEKS                       R30 R30 K118 ["BannerHeight"]
      454 ADD                              R29 R9 R30
      455 MINUS                            R28 R29
      456 CALL                             R24 4 1
      457 SETTABLEKS                       R24 R23 K26 ["Size"]
      459 DUPTABLE                         R24 K122 [{"Layout", "MenuBar", "Separator", "PageContent"}]
      460 GETUPVAL                         R25 1
      461 GETTABLEKS                       R25 R25 K22 ["createElement"]
      463 LOADK                            R26 K99 ["UIListLayout"]
      464 DUPTABLE                         R27 K102 [{"FillDirection", "SortOrder"}]
      465 GETIMPORT                        R28 K124 [Enum.FillDirection.Horizontal]
      467 SETTABLEKS                       R28 R27 K100 ["FillDirection"]
      469 GETIMPORT                        R28 K107 [Enum.SortOrder.LayoutOrder]
      471 SETTABLEKS                       R28 R27 K101 ["SortOrder"]
      473 CALL                             R25 2 1
      474 SETTABLEKS                       R25 R24 K89 ["Layout"]
      476 GETUPVAL                         R25 1
      477 GETTABLEKS                       R25 R25 K22 ["createElement"]
      479 GETUPVAL                         R26 13
      480 DUPTABLE                         R27 K129 [{["LayoutOrder"] = 1, ["Entries"], ["TitleLocalizationIds"], ["TitleFallbacks"], ["Selected"], ["SelectionChanged"]}]
      481 SETTABLEKS                       R11 R27 K125 ["Entries"]
      483 SETTABLEKS                       R12 R27 K126 ["TitleLocalizationIds"]
      485 SETTABLEKS                       R13 R27 K127 ["TitleFallbacks"]
      487 SETTABLEKS                       R2 R27 K2 ["Selected"]
      489 NEWCLOSURE                       R28 P2
      490 CAPTURE                          VAL R0
      491 SETTABLEKS                       R28 R27 K128 ["SelectionChanged"]
      493 CALL                             R25 2 1
      494 SETTABLEKS                       R25 R24 K119 ["MenuBar"]
      496 GETUPVAL                         R25 1
      497 GETTABLEKS                       R25 R25 K22 ["createElement"]
      499 GETUPVAL                         R26 14
      500 DUPTABLE                         R27 K131 [{["LayoutOrder"] = 2, ["Size"], ["Position"]}]
      501 GETIMPORT                        R28 K69 [UDim2.new]
      503 LOADN                            R29 0
      504 LOADN                            R30 3
      505 LOADN                            R31 1
      506 LOADN                            R32 0
      507 CALL                             R28 4 1
      508 SETTABLEKS                       R28 R27 K26 ["Size"]
      510 GETIMPORT                        R28 K79 [UDim2.fromOffset]
      512 GETUPVAL                         R29 15
      513 GETTABLEKS                       R29 R29 K132 ["MENU_BAR_WIDTH"]
      515 LOADN                            R30 0
      516 CALL                             R28 2 1
      517 SETTABLEKS                       R28 R27 K64 ["Position"]
      519 CALL                             R25 2 1
      520 SETTABLEKS                       R25 R24 K120 ["Separator"]
      522 GETUPVAL                         R25 1
      523 GETTABLEKS                       R25 R25 K22 ["createElement"]
      525 LOADK                            R26 K23 ["Frame"]
      526 NEWTABLE                         R27 4 0
      528 LOADN                            R28 3
      529 SETTABLEKS                       R28 R27 K106 ["LayoutOrder"]
      531 GETIMPORT                        R28 K69 [UDim2.new]
      533 LOADN                            R29 1
      534 GETTABLEKS                       R31 R0 K1 ["state"]
      536 GETTABLEKS                       R31 R31 K133 ["PageContentOffset"]
      538 MINUS                            R30 R31
      539 LOADN                            R31 1
      540 LOADN                            R32 0
      541 CALL                             R28 4 1
      542 SETTABLEKS                       R28 R27 K26 ["Size"]
      544 LOADN                            R28 1
      545 SETTABLEKS                       R28 R27 K24 ["BackgroundTransparency"]
      547 GETUPVAL                         R28 1
      548 GETTABLEKS                       R28 R28 K110 ["Change"]
      550 GETTABLEKS                       R28 R28 K134 ["AbsolutePosition"]
      552 NEWCLOSURE                       R29 P3
      553 CAPTURE                          VAL R0
      554 SETTABLE                         R29 R27 R28
      555 GETUPVAL                         R28 5
      556 GETTABLEKS                       R28 R28 K62 ["Dictionary"]
      558 GETTABLEKS                       R28 R28 K63 ["join"]
      560 MOVE                             R29 R10
      561 DUPTABLE                         R30 K135 [{"UIPadding"}]
      562 GETUPVAL                         R31 1
      563 GETTABLEKS                       R31 R31 K22 ["createElement"]
      565 LOADK                            R32 K94 ["UIPadding"]
      566 DUPTABLE                         R33 K96 [{"PaddingTop"}]
      567 GETIMPORT                        R34 K98 [UDim.new]
      569 LOADN                            R35 0
      570 LOADN                            R36 12
      571 CALL                             R34 2 1
      572 SETTABLEKS                       R34 R33 K95 ["PaddingTop"]
      574 CALL                             R31 2 1
      575 SETTABLEKS                       R31 R30 K94 ["UIPadding"]
      577 CALL                             R28 2 -1
      578 CALL                             R25 -1 1
      579 SETTABLEKS                       R25 R24 K121 ["PageContent"]
      581 CALL                             R21 3 1
      582 SETTABLEKS                       R21 R20 K91 ["CenterContent"]
      584 JUMPIFNOT                        R8 ; [+2]
      585 LOADNIL                          R21
      586 JUMP                             ; [+31]
      587 GETUPVAL                         R21 1
      588 GETTABLEKS                       R21 R21 K22 ["createElement"]
      590 GETUPVAL                         R22 12
      591 DUPTABLE                         R23 K136 [{["Size"], ["LayoutOrder"] = 2}]
      592 GETIMPORT                        R24 K69 [UDim2.new]
      594 LOADN                            R25 1
      595 LOADN                            R26 0
      596 LOADN                            R27 0
      597 GETTABLEKS                       R28 R3 K9 ["footer"]
      599 GETTABLEKS                       R28 R28 K10 ["height"]
      601 CALL                             R24 4 1
      602 SETTABLEKS                       R24 R23 K26 ["Size"]
      604 DUPTABLE                         R24 K138 [{"Footer"}]
      605 GETUPVAL                         R25 1
      606 GETTABLEKS                       R25 R25 K22 ["createElement"]
      608 GETUPVAL                         R26 16
      609 DUPTABLE                         R27 K140 [{"OnClose"}]
      610 NEWCLOSURE                       R28 P4
      611 CAPTURE                          VAL R0
      612 SETTABLEKS                       R28 R27 K139 ["OnClose"]
      614 CALL                             R25 2 1
      615 SETTABLEKS                       R25 R24 K137 ["Footer"]
      617 CALL                             R21 3 1
      618 SETTABLEKS                       R21 R20 K92 ["FooterContent"]
      620 CALL                             R17 3 1
      621 GETUPVAL                         R18 1
      622 GETTABLEKS                       R18 R18 K22 ["createElement"]
      624 LOADK                            R19 K23 ["Frame"]
      625 DUPTABLE                         R20 K142 [{"Size", "BackgroundColor3"}]
      626 GETIMPORT                        R21 K31 [UDim2.fromScale]
      628 LOADN                            R22 1
      629 LOADN                            R23 1
      630 CALL                             R21 2 1
      631 SETTABLEKS                       R21 R20 K26 ["Size"]
      633 GETTABLEKS                       R21 R3 K143 ["backgroundColor"]
      635 SETTABLEKS                       R21 R20 K141 ["BackgroundColor3"]
      637 DUPTABLE                         R21 K146 [{"Contents", "RestartPending"}]
      638 SETTABLEKS                       R17 R21 K144 ["Contents"]
      640 GETTABLEKS                       R22 R1 K58 ["ChangingTeamCreate"]
      642 JUMPIFNOT                        R22 ; [+22]
      643 GETUPVAL                         R22 1
      644 GETTABLEKS                       R22 R22 K22 ["createElement"]
      646 GETUPVAL                         R23 17
      647 GETTABLEKS                       R23 R23 K147 ["LoadingIndicator"]
      649 DUPTABLE                         R24 K148 [{"AnchorPoint", "Position"}]
      650 GETIMPORT                        R25 K54 [Vector2.new]
      652 LOADK                            R26 K70 [0.5]
      653 LOADK                            R27 K70 [0.5]
      654 CALL                             R25 2 1
      655 SETTABLEKS                       R25 R24 K65 ["AnchorPoint"]
      657 GETIMPORT                        R25 K31 [UDim2.fromScale]
      659 LOADK                            R26 K70 [0.5]
      660 LOADK                            R27 K70 [0.5]
      661 CALL                             R25 2 1
      662 SETTABLEKS                       R25 R24 K64 ["Position"]
      664 CALL                             R22 2 1
      665 SETTABLEKS                       R22 R21 K145 ["RestartPending"]
      667 CALL                             R18 3 -1
      668 RETURN                           R18 -1

PROTO_8:
        0 DUPTABLE                         R2 K3 [{"GameId", "PageLoadStates", "ChangingTeamCreate"}]
        1 GETTABLEKS                       R3 R0 K4 ["Metadata"]
        3 GETTABLEKS                       R3 R3 K5 ["gameId"]
        5 SETTABLEKS                       R3 R2 K0 ["GameId"]
        7 GETTABLEKS                       R3 R0 K6 ["PageLoadState"]
        9 SETTABLEKS                       R3 R2 K1 ["PageLoadStates"]
       11 GETTABLEKS                       R4 R0 K7 ["Status"]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K2 ["ChangingTeamCreate"]
       16 JUMPIFEQ                         R4 R5 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 SETTABLEKS                       R3 R2 K2 ["ChangingTeamCreate"]
       22 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Flags"]
       15 GETTABLEKS                       R2 R2 K7 ["getFFlagGameSettingsFixMoreLayoutIssues"]
       17 CALL                             R1 1 1
       18 CALL                             R1 0 1
       19 GETIMPORT                        R2 K4 [require]
       21 GETTABLEKS                       R3 R0 K5 ["Src"]
       23 GETTABLEKS                       R3 R3 K6 ["Flags"]
       25 GETTABLEKS                       R3 R3 K8 ["getFFlagGameSettingsGameToExperience"]
       27 CALL                             R2 1 1
       28 CALL                             R2 0 1
       29 GETIMPORT                        R3 K4 [require]
       31 GETTABLEKS                       R4 R0 K5 ["Src"]
       33 GETTABLEKS                       R4 R4 K6 ["Flags"]
       35 GETTABLEKS                       R4 R4 K9 ["getFFlagGameSettingsSduiGameDetails"]
       37 CALL                             R3 1 1
       38 CALL                             R3 0 1
       39 GETIMPORT                        R4 K11 [game]
       41 LOADK                            R6 K12 ["RemoveGameSettingsPermissionsBanner"]
       42 NAMECALL                         R4 R4 K13 ["GetFastFlag"]
       44 CALL                             R4 2 1
       45 GETIMPORT                        R5 K4 [require]
       47 GETTABLEKS                       R6 R0 K14 ["Packages"]
       49 GETTABLEKS                       R6 R6 K15 ["FitFrame"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K4 [require]
       54 GETTABLEKS                       R7 R0 K14 ["Packages"]
       56 GETTABLEKS                       R7 R7 K16 ["Roact"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K4 [require]
       61 GETTABLEKS                       R8 R0 K14 ["Packages"]
       63 GETTABLEKS                       R8 R8 K17 ["RoactRodux"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K4 [require]
       68 GETTABLEKS                       R9 R0 K14 ["Packages"]
       70 GETTABLEKS                       R9 R9 K18 ["Cryo"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K4 [require]
       75 GETTABLEKS                       R10 R0 K5 ["Src"]
       77 GETTABLEKS                       R10 R10 K19 ["Util"]
       79 GETTABLEKS                       R10 R10 K20 ["DEPRECATED_Constants"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K4 [require]
       84 GETTABLEKS                       R11 R0 K14 ["Packages"]
       86 GETTABLEKS                       R11 R11 K21 ["Framework"]
       88 CALL                             R10 1 1
       89 GETTABLEKS                       R11 R10 K22 ["ContextServices"]
       91 GETTABLEKS                       R12 R11 K23 ["withContext"]
       93 GETTABLEKS                       R13 R10 K24 ["UI"]
       95 GETTABLEKS                       R14 R13 K25 ["Button"]
       97 GETTABLEKS                       R15 R13 K26 ["Container"]
       99 GETTABLEKS                       R16 R13 K27 ["HoverArea"]
      101 GETTABLEKS                       R17 R5 K28 ["FitTextLabel"]
      103 GETIMPORT                        R18 K4 [require]
      105 GETTABLEKS                       R19 R0 K5 ["Src"]
      107 GETTABLEKS                       R19 R19 K29 ["Components"]
      109 GETTABLEKS                       R19 R19 K30 ["MenuBar"]
      111 CALL                             R18 1 1
      112 GETIMPORT                        R19 K4 [require]
      114 GETTABLEKS                       R20 R0 K5 ["Src"]
      116 GETTABLEKS                       R20 R20 K29 ["Components"]
      118 GETTABLEKS                       R20 R20 K31 ["Separator"]
      120 CALL                             R19 1 1
      121 GETIMPORT                        R20 K4 [require]
      123 GETTABLEKS                       R21 R0 K5 ["Src"]
      125 GETTABLEKS                       R21 R21 K29 ["Components"]
      127 GETTABLEKS                       R21 R21 K32 ["Footer"]
      129 CALL                             R20 1 1
      130 GETIMPORT                        R21 K4 [require]
      132 GETTABLEKS                       R22 R0 K5 ["Src"]
      134 GETTABLEKS                       R22 R22 K29 ["Components"]
      136 GETTABLEKS                       R22 R22 K33 ["PermissionsBanner"]
      138 CALL                             R21 1 1
      139 GETIMPORT                        R22 K4 [require]
      141 GETTABLEKS                       R23 R0 K34 ["Pages"]
      143 GETTABLEKS                       R23 R23 K35 ["PageManifest"]
      145 CALL                             R22 1 1
      146 GETIMPORT                        R23 K4 [require]
      148 GETTABLEKS                       R24 R0 K5 ["Src"]
      150 GETTABLEKS                       R24 R24 K19 ["Util"]
      152 GETTABLEKS                       R24 R24 K36 ["Analytics"]
      154 CALL                             R23 1 1
      155 GETIMPORT                        R24 K4 [require]
      157 GETTABLEKS                       R25 R0 K5 ["Src"]
      159 GETTABLEKS                       R25 R25 K19 ["Util"]
      161 GETTABLEKS                       R25 R25 K37 ["CurrentStatus"]
      163 CALL                             R24 1 1
      164 GETIMPORT                        R25 K11 [game]
      166 LOADK                            R27 K38 ["TextService"]
      167 NAMECALL                         R25 R25 K39 ["GetService"]
      169 CALL                             R25 2 1
      170 GETTABLEKS                       R26 R6 K40 ["PureComponent"]
      172 LOADK                            R28 K41 ["MainView"]
      173 NAMECALL                         R26 R26 K42 ["extend"]
      175 CALL                             R26 2 1
      176 GETIMPORT                        R27 K11 [game]
      178 LOADK                            R29 K43 ["StudioPublishService"]
      179 NAMECALL                         R27 R27 K39 ["GetService"]
      181 CALL                             R27 2 1
      182 DUPCLOSURE                       R28 K44 [PROTO_0]
      183 CAPTURE                          VAL R3
      184 CAPTURE                          VAL R22
      185 SETTABLEKS                       R28 R26 K45 ["init"]
      187 DUPCLOSURE                       R28 K46 [PROTO_1]
      188 CAPTURE                          VAL R22
      189 CAPTURE                          VAL R23
      190 CAPTURE                          VAL R8
      191 SETTABLEKS                       R28 R26 K47 ["pageSelected"]
      193 DUPCLOSURE                       R28 K48 [PROTO_7]
      194 CAPTURE                          VAL R22
      195 CAPTURE                          VAL R6
      196 CAPTURE                          VAL R2
      197 CAPTURE                          VAL R25
      198 CAPTURE                          VAL R17
      199 CAPTURE                          VAL R8
      200 CAPTURE                          VAL R14
      201 CAPTURE                          VAL R27
      202 CAPTURE                          VAL R16
      203 CAPTURE                          VAL R1
      204 CAPTURE                          VAL R4
      205 CAPTURE                          VAL R21
      206 CAPTURE                          VAL R15
      207 CAPTURE                          VAL R18
      208 CAPTURE                          VAL R19
      209 CAPTURE                          VAL R9
      210 CAPTURE                          VAL R20
      211 CAPTURE                          VAL R13
      212 SETTABLEKS                       R28 R26 K49 ["render"]
      214 MOVE                             R28 R12
      215 DUPTABLE                         R29 K52 [{"Localization", "Stylizer"}]
      216 GETTABLEKS                       R30 R11 K50 ["Localization"]
      218 SETTABLEKS                       R30 R29 K50 ["Localization"]
      220 GETTABLEKS                       R30 R11 K51 ["Stylizer"]
      222 SETTABLEKS                       R30 R29 K51 ["Stylizer"]
      224 CALL                             R28 1 1
      225 MOVE                             R29 R26
      226 CALL                             R28 1 1
      227 MOVE                             R26 R28
      228 GETTABLEKS                       R28 R7 K53 ["connect"]
      230 DUPCLOSURE                       R29 K54 [PROTO_8]
      231 CAPTURE                          VAL R24
      232 CALL                             R28 1 1
      233 MOVE                             R29 R26
      234 CALL                             R28 1 1
      235 MOVE                             R26 R28
      236 RETURN                           R26 1
