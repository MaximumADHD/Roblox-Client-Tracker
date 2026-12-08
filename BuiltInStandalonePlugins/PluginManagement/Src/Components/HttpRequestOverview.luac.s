PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Navigation"]
        5 NAMECALL                         R0 R0 K2 ["get"]
        7 CALL                             R0 1 1
        8 DUPTABLE                         R1 K4 [{"assetId"}]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["props"]
       12 GETTABLEKS                       R2 R2 K3 ["assetId"]
       14 SETTABLEKS                       R2 R1 K3 ["assetId"]
       16 GETUPVAL                         R2 1
       17 CALL                             R2 0 1
       18 JUMPIFNOT                        R2 ; [+7]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K0 ["props"]
       22 GETTABLEKS                       R2 R2 K5 ["pluginId"]
       24 SETTABLEKS                       R2 R1 K5 ["pluginId"]
       26 GETTABLEKS                       R2 R0 K6 ["navigation"]
       28 GETTABLEKS                       R2 R2 K7 ["navigate"]
       30 DUPTABLE                         R3 K10 [{"routeName", "params"}]
       31 GETUPVAL                         R4 2
       32 GETTABLEKS                       R4 R4 K11 ["APP_PAGE"]
       34 GETTABLEKS                       R4 R4 K12 ["Detail"]
       36 SETTABLEKS                       R4 R3 K8 ["routeName"]
       38 SETTABLEKS                       R1 R3 K9 ["params"]
       40 CALL                             R2 1 0
       41 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+1]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R2 R0 K0 ["AbsoluteContentSize"]
        7 GETTABLEKS                       R2 R2 K1 ["Y"]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K2 ["PLUGIN_HTTP_REQUEST_OVERVIEW_HEIGHT"]
       12 FASTCALL2                        MATH_MAX R2 R3 ; [+3]
       14 GETIMPORT                        R1 K5 [math.max]
       16 CALL                             R1 2 1
       17 GETUPVAL                         R2 2
       18 GETTABLEKS                       R2 R2 K6 ["state"]
       20 GETTABLEKS                       R2 R2 K7 ["overviewHeight"]
       22 JUMPIFEQ                         R2 R1 ; [+8]
       24 GETUPVAL                         R2 2
       25 DUPTABLE                         R4 K8 [{"overviewHeight"}]
       26 SETTABLEKS                       R1 R4 K7 ["overviewHeight"]
       28 NAMECALL                         R2 R2 K9 ["setState"]
       30 CALL                             R2 2 0
       31 GETUPVAL                         R2 2
       32 GETTABLEKS                       R2 R2 K10 ["props"]
       34 GETTABLEKS                       R2 R2 K11 ["onHeightChanged"]
       36 JUMPIFNOT                        R2 ; [+15]
       37 GETUPVAL                         R2 2
       38 GETTABLEKS                       R2 R2 K12 ["lastReportedOverviewHeight"]
       40 JUMPIFEQ                         R2 R1 ; [+11]
       42 GETUPVAL                         R2 2
       43 SETTABLEKS                       R1 R2 K12 ["lastReportedOverviewHeight"]
       45 GETUPVAL                         R2 2
       46 GETTABLEKS                       R2 R2 K10 ["props"]
       48 GETTABLEKS                       R2 R2 K11 ["onHeightChanged"]
       50 MOVE                             R3 R1
       51 CALL                             R2 1 0
       52 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["layoutRef"]
        6 DUPTABLE                         R1 K3 [{"overviewHeight"}]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K4 ["PLUGIN_HTTP_REQUEST_OVERVIEW_HEIGHT"]
       10 SETTABLEKS                       R2 R1 K2 ["overviewHeight"]
       12 SETTABLEKS                       R1 R0 K5 ["state"]
       14 NEWCLOSURE                       R1 P0
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          UPVAL U1
       18 SETTABLEKS                       R1 R0 K6 ["openPluginDetails"]
       20 NEWCLOSURE                       R1 P1
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R1 R0 K7 ["updateOverviewHeight"]
       26 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["updateOverviewHeight"]
        2 GETTABLEKS                       R2 R0 K1 ["layoutRef"]
        4 GETTABLEKS                       R2 R2 K2 ["current"]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["acceptedRequestsCount"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["deniedRequestsCount"]
        8 GETUPVAL                         R3 0
        9 CALL                             R3 0 1
       10 JUMPIFNOT                        R3 ; [+5]
       11 GETTABLEKS                       R4 R0 K0 ["props"]
       13 GETTABLEKS                       R4 R4 K3 ["fileAccessCount"]
       15 JUMP                             ; [+1]
       16 LOADN                            R4 0
       17 GETTABLEKS                       R5 R0 K0 ["props"]
       19 GETTABLEKS                       R5 R5 K4 ["allowedScriptInjection"]
       21 LOADB                            R6 1
       22 LOADN                            R7 0
       23 JUMPIFLT                         R7 R1 ; [+6]
       25 LOADN                            R7 0
       26 JUMPIFLT                         R7 R2 ; [+2]
       28 LOADB                            R6 0 +1
       29 LOADB                            R6 1
       30 LOADN                            R8 0
       31 JUMPIFLT                         R8 R4 ; [+2]
       33 LOADB                            R7 0 +1
       34 LOADB                            R7 1
       35 JUMPIFNOTEQKNIL                  R5 ; [+2]
       37 LOADB                            R8 0 +1
       38 LOADB                            R8 1
       39 MOVE                             R9 R6
       40 JUMPIF                           R9 ; [+3]
       41 MOVE                             R9 R7
       42 JUMPIF                           R9 ; [+1]
       43 MOVE                             R9 R8
       44 GETTABLEKS                       R10 R0 K0 ["props"]
       46 GETTABLEKS                       R10 R10 K5 ["LayoutOrder"]
       48 GETTABLEKS                       R11 R0 K0 ["props"]
       50 GETTABLEKS                       R11 R11 K6 ["Localization"]
       52 GETTABLEKS                       R12 R0 K0 ["props"]
       54 GETTABLEKS                       R12 R12 K7 ["Stylizer"]
       56 GETUPVAL                         R13 1
       57 GETTABLEKS                       R13 R13 K8 ["new"]
       59 CALL                             R13 0 1
       60 JUMPIFNOT                        R3 ; [+5]
       61 GETTABLEKS                       R14 R0 K9 ["state"]
       63 GETTABLEKS                       R14 R14 K10 ["overviewHeight"]
       65 JUMP                             ; [+3]
       66 GETUPVAL                         R14 2
       67 GETTABLEKS                       R14 R14 K11 ["PLUGIN_HTTP_REQUEST_OVERVIEW_HEIGHT"]
       69 GETUPVAL                         R15 3
       70 GETTABLEKS                       R15 R15 K12 ["createElement"]
       72 LOADK                            R16 K13 ["TextButton"]
       73 NEWTABLE                         R17 8 0
       75 LOADN                            R18 1
       76 SETTABLEKS                       R18 R17 K14 ["BackgroundTransparency"]
       78 SETTABLEKS                       R10 R17 K5 ["LayoutOrder"]
       80 GETIMPORT                        R18 K16 [UDim2.new]
       82 LOADN                            R19 1
       83 LOADN                            R20 0
       84 LOADN                            R21 0
       85 MOVE                             R22 R14
       86 CALL                             R18 4 1
       87 SETTABLEKS                       R18 R17 K17 ["Size"]
       89 LOADK                            R18 K18 [""]
       90 SETTABLEKS                       R18 R17 K19 ["Text"]
       92 GETUPVAL                         R18 3
       93 GETTABLEKS                       R18 R18 K20 ["Event"]
       95 GETTABLEKS                       R18 R18 K21 ["Activated"]
       97 GETTABLEKS                       R19 R0 K22 ["openPluginDetails"]
       99 SETTABLE                         R19 R17 R18
      100 DUPTABLE                         R18 K34 [{"Layout", "NoPermissionsRequested", "Label", "Allowed", "Denied", "Border", "ScriptInjection", "Border2", "FileAccesses", "Border3", "EditButton"}]
      101 GETUPVAL                         R19 3
      102 GETTABLEKS                       R19 R19 K12 ["createElement"]
      104 LOADK                            R20 K35 ["UIListLayout"]
      105 NEWTABLE                         R21 8 0
      107 GETIMPORT                        R22 K39 [Enum.FillDirection.Horizontal]
      109 SETTABLEKS                       R22 R21 K37 ["FillDirection"]
      111 GETIMPORT                        R22 K41 [UDim.new]
      113 LOADN                            R23 0
      114 LOADN                            R24 8
      115 CALL                             R22 2 1
      116 SETTABLEKS                       R22 R21 K42 ["Padding"]
      118 GETIMPORT                        R22 K44 [Enum.SortOrder.LayoutOrder]
      120 SETTABLEKS                       R22 R21 K43 ["SortOrder"]
      122 GETIMPORT                        R22 K47 [Enum.VerticalAlignment.Top]
      124 SETTABLEKS                       R22 R21 K45 ["VerticalAlignment"]
      126 JUMPIFNOT                        R3 ; [+2]
      127 LOADB                            R22 1
      128 JUMP                             ; [+1]
      129 LOADNIL                          R22
      130 SETTABLEKS                       R22 R21 K48 ["Wraps"]
      132 GETUPVAL                         R22 3
      133 GETTABLEKS                       R22 R22 K49 ["Change"]
      135 GETTABLEKS                       R22 R22 K50 ["AbsoluteContentSize"]
      137 JUMPIFNOT                        R3 ; [+3]
      138 GETTABLEKS                       R23 R0 K51 ["updateOverviewHeight"]
      140 JUMP                             ; [+1]
      141 LOADNIL                          R23
      142 SETTABLE                         R23 R21 R22
      143 GETUPVAL                         R22 3
      144 GETTABLEKS                       R22 R22 K52 ["Ref"]
      146 JUMPIFNOT                        R3 ; [+3]
      147 GETTABLEKS                       R23 R0 K53 ["layoutRef"]
      149 JUMP                             ; [+1]
      150 LOADNIL                          R23
      151 SETTABLE                         R23 R21 R22
      152 CALL                             R19 2 1
      153 SETTABLEKS                       R19 R18 K23 ["Layout"]
      155 NOT                              R19 R9
      156 JUMPIFNOT                        R19 ; [+46]
      157 GETUPVAL                         R19 3
      158 GETTABLEKS                       R19 R19 K12 ["createElement"]
      160 GETUPVAL                         R20 4
      161 DUPTABLE                         R21 K61 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      162 GETTABLEKS                       R22 R12 K55 ["Font"]
      164 SETTABLEKS                       R22 R21 K55 ["Font"]
      166 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      168 CALL                             R22 1 1
      169 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      171 GETIMPORT                        R22 K16 [UDim2.new]
      173 LOADN                            R23 1
      174 LOADN                            R24 0
      175 LOADN                            R25 0
      176 LOADN                            R26 16
      177 CALL                             R22 4 1
      178 SETTABLEKS                       R22 R21 K17 ["Size"]
      180 LOADK                            R24 K63 ["PluginEntry"]
      181 LOADK                            R25 K24 ["NoPermissionsRequested"]
      182 NAMECALL                         R22 R11 K64 ["getText"]
      184 CALL                             R22 3 1
      185 SETTABLEKS                       R22 R21 K19 ["Text"]
      187 GETIMPORT                        R22 K66 [Enum.TextXAlignment.Left]
      189 SETTABLEKS                       R22 R21 K58 ["TextXAlignment"]
      191 GETTABLEKS                       R22 R12 K67 ["HttpOverviewTextColor"]
      193 SETTABLEKS                       R22 R21 K59 ["TextColor3"]
      195 GETUPVAL                         R22 4
      196 GETTABLEKS                       R22 R22 K68 ["Width"]
      198 GETTABLEKS                       R22 R22 K69 ["FitToText"]
      200 SETTABLEKS                       R22 R21 K60 ["width"]
      202 CALL                             R19 2 1
      203 SETTABLEKS                       R19 R18 K24 ["NoPermissionsRequested"]
      205 MOVE                             R19 R6
      206 JUMPIFNOT                        R19 ; [+46]
      207 GETUPVAL                         R19 3
      208 GETTABLEKS                       R19 R19 K12 ["createElement"]
      210 GETUPVAL                         R20 4
      211 DUPTABLE                         R21 K61 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      212 GETTABLEKS                       R22 R12 K55 ["Font"]
      214 SETTABLEKS                       R22 R21 K55 ["Font"]
      216 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      218 CALL                             R22 1 1
      219 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      221 GETIMPORT                        R22 K16 [UDim2.new]
      223 LOADN                            R23 1
      224 LOADN                            R24 0
      225 LOADN                            R25 0
      226 LOADN                            R26 16
      227 CALL                             R22 4 1
      228 SETTABLEKS                       R22 R21 K17 ["Size"]
      230 LOADK                            R24 K63 ["PluginEntry"]
      231 LOADK                            R25 K70 ["HttpRequest"]
      232 NAMECALL                         R22 R11 K64 ["getText"]
      234 CALL                             R22 3 1
      235 SETTABLEKS                       R22 R21 K19 ["Text"]
      237 GETIMPORT                        R22 K66 [Enum.TextXAlignment.Left]
      239 SETTABLEKS                       R22 R21 K58 ["TextXAlignment"]
      241 GETTABLEKS                       R22 R12 K67 ["HttpOverviewTextColor"]
      243 SETTABLEKS                       R22 R21 K59 ["TextColor3"]
      245 GETUPVAL                         R22 4
      246 GETTABLEKS                       R22 R22 K68 ["Width"]
      248 GETTABLEKS                       R22 R22 K69 ["FitToText"]
      250 SETTABLEKS                       R22 R21 K60 ["width"]
      252 CALL                             R19 2 1
      253 SETTABLEKS                       R19 R18 K25 ["Label"]
      255 LOADB                            R19 0
      256 LOADN                            R20 0
      257 JUMPIFNOTLT                      R20 R1 ; [+23]
      259 GETUPVAL                         R19 3
      260 GETTABLEKS                       R19 R19 K12 ["createElement"]
      262 GETUPVAL                         R20 5
      263 DUPTABLE                         R21 K75 [{["Image"] = "rbxasset://textures/PluginManagement/allowed.png", ["imageSize"], ["imageTopPadding"] = 1, ["LayoutOrder"], ["Text"], ["TextColor3"], ["TextSize"] = 16}]
      264 GETUPVAL                         R22 2
      265 GETTABLEKS                       R22 R22 K76 ["HTTP_OVERVIEW_ICON_SIZE"]
      267 SETTABLEKS                       R22 R21 K73 ["imageSize"]
      269 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      271 CALL                             R22 1 1
      272 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      274 SETTABLEKS                       R1 R21 K19 ["Text"]
      276 GETTABLEKS                       R22 R12 K67 ["HttpOverviewTextColor"]
      278 SETTABLEKS                       R22 R21 K59 ["TextColor3"]
      280 CALL                             R19 2 1
      281 SETTABLEKS                       R19 R18 K26 ["Allowed"]
      283 LOADB                            R19 0
      284 LOADN                            R20 0
      285 JUMPIFNOTLT                      R20 R2 ; [+23]
      287 GETUPVAL                         R19 3
      288 GETTABLEKS                       R19 R19 K12 ["createElement"]
      290 GETUPVAL                         R20 5
      291 DUPTABLE                         R21 K78 [{["Image"] = "rbxasset://textures/PluginManagement/declined.png", ["imageSize"], ["imageTopPadding"] = 1, ["LayoutOrder"], ["Text"], ["TextColor3"], ["TextSize"] = 16}]
      292 GETUPVAL                         R22 2
      293 GETTABLEKS                       R22 R22 K76 ["HTTP_OVERVIEW_ICON_SIZE"]
      295 SETTABLEKS                       R22 R21 K73 ["imageSize"]
      297 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      299 CALL                             R22 1 1
      300 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      302 SETTABLEKS                       R2 R21 K19 ["Text"]
      304 GETTABLEKS                       R22 R12 K67 ["HttpOverviewTextColor"]
      306 SETTABLEKS                       R22 R21 K59 ["TextColor3"]
      308 CALL                             R19 2 1
      309 SETTABLEKS                       R19 R18 K27 ["Denied"]
      311 MOVE                             R19 R6
      312 JUMPIFNOT                        R19 ; [+24]
      313 GETUPVAL                         R19 3
      314 GETTABLEKS                       R19 R19 K12 ["createElement"]
      316 LOADK                            R20 K79 ["Frame"]
      317 DUPTABLE                         R21 K83 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["LayoutOrder"], ["Size"]}]
      318 GETTABLEKS                       R22 R12 K84 ["BorderColor"]
      320 SETTABLEKS                       R22 R21 K82 ["BackgroundColor3"]
      322 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      324 CALL                             R22 1 1
      325 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      327 GETIMPORT                        R22 K86 [UDim2.fromOffset]
      329 LOADN                            R23 1
      330 GETUPVAL                         R24 2
      331 GETTABLEKS                       R24 R24 K76 ["HTTP_OVERVIEW_ICON_SIZE"]
      333 CALL                             R22 2 1
      334 SETTABLEKS                       R22 R21 K17 ["Size"]
      336 CALL                             R19 2 1
      337 SETTABLEKS                       R19 R18 K28 ["Border"]
      339 MOVE                             R19 R8
      340 JUMPIFNOT                        R19 ; [+49]
      341 GETUPVAL                         R19 3
      342 GETTABLEKS                       R19 R19 K12 ["createElement"]
      344 GETUPVAL                         R20 4
      345 DUPTABLE                         R21 K61 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      346 GETTABLEKS                       R22 R12 K55 ["Font"]
      348 SETTABLEKS                       R22 R21 K55 ["Font"]
      350 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      352 CALL                             R22 1 1
      353 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      355 GETIMPORT                        R22 K16 [UDim2.new]
      357 LOADN                            R23 1
      358 LOADN                            R24 0
      359 LOADN                            R25 0
      360 LOADN                            R26 16
      361 CALL                             R22 4 1
      362 SETTABLEKS                       R22 R21 K17 ["Size"]
      364 LOADK                            R24 K63 ["PluginEntry"]
      365 JUMPIFNOT                        R5 ; [+2]
      366 LOADK                            R25 K87 ["ScriptInjectionAllowed"]
      367 JUMP                             ; [+1]
      368 LOADK                            R25 K88 ["ScriptInjectionDenied"]
      369 NAMECALL                         R22 R11 K64 ["getText"]
      371 CALL                             R22 3 1
      372 SETTABLEKS                       R22 R21 K19 ["Text"]
      374 GETIMPORT                        R22 K66 [Enum.TextXAlignment.Left]
      376 SETTABLEKS                       R22 R21 K58 ["TextXAlignment"]
      378 GETTABLEKS                       R22 R12 K67 ["HttpOverviewTextColor"]
      380 SETTABLEKS                       R22 R21 K59 ["TextColor3"]
      382 GETUPVAL                         R22 4
      383 GETTABLEKS                       R22 R22 K68 ["Width"]
      385 GETTABLEKS                       R22 R22 K69 ["FitToText"]
      387 SETTABLEKS                       R22 R21 K60 ["width"]
      389 CALL                             R19 2 1
      390 SETTABLEKS                       R19 R18 K29 ["ScriptInjection"]
      392 MOVE                             R19 R8
      393 JUMPIFNOT                        R19 ; [+24]
      394 GETUPVAL                         R19 3
      395 GETTABLEKS                       R19 R19 K12 ["createElement"]
      397 LOADK                            R20 K79 ["Frame"]
      398 DUPTABLE                         R21 K83 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["LayoutOrder"], ["Size"]}]
      399 GETTABLEKS                       R22 R12 K84 ["BorderColor"]
      401 SETTABLEKS                       R22 R21 K82 ["BackgroundColor3"]
      403 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      405 CALL                             R22 1 1
      406 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      408 GETIMPORT                        R22 K86 [UDim2.fromOffset]
      410 LOADN                            R23 1
      411 GETUPVAL                         R24 2
      412 GETTABLEKS                       R24 R24 K76 ["HTTP_OVERVIEW_ICON_SIZE"]
      414 CALL                             R22 2 1
      415 SETTABLEKS                       R22 R21 K17 ["Size"]
      417 CALL                             R19 2 1
      418 SETTABLEKS                       R19 R18 K30 ["Border2"]
      420 MOVE                             R19 R7
      421 JUMPIFNOT                        R19 ; [+49]
      422 GETUPVAL                         R19 3
      423 GETTABLEKS                       R19 R19 K12 ["createElement"]
      425 GETUPVAL                         R20 4
      426 DUPTABLE                         R21 K61 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      427 GETTABLEKS                       R22 R12 K55 ["Font"]
      429 SETTABLEKS                       R22 R21 K55 ["Font"]
      431 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      433 CALL                             R22 1 1
      434 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      436 GETIMPORT                        R22 K16 [UDim2.new]
      438 LOADN                            R23 1
      439 LOADN                            R24 0
      440 LOADN                            R25 0
      441 LOADN                            R26 16
      442 CALL                             R22 4 1
      443 SETTABLEKS                       R22 R21 K17 ["Size"]
      445 LOADK                            R24 K63 ["PluginEntry"]
      446 LOADK                            R25 K31 ["FileAccesses"]
      447 DUPTABLE                         R26 K90 [{"count"}]
      448 SETTABLEKS                       R4 R26 K89 ["count"]
      450 NAMECALL                         R22 R11 K64 ["getText"]
      452 CALL                             R22 4 1
      453 SETTABLEKS                       R22 R21 K19 ["Text"]
      455 GETIMPORT                        R22 K66 [Enum.TextXAlignment.Left]
      457 SETTABLEKS                       R22 R21 K58 ["TextXAlignment"]
      459 GETTABLEKS                       R22 R12 K67 ["HttpOverviewTextColor"]
      461 SETTABLEKS                       R22 R21 K59 ["TextColor3"]
      463 GETUPVAL                         R22 4
      464 GETTABLEKS                       R22 R22 K68 ["Width"]
      466 GETTABLEKS                       R22 R22 K69 ["FitToText"]
      468 SETTABLEKS                       R22 R21 K60 ["width"]
      470 CALL                             R19 2 1
      471 SETTABLEKS                       R19 R18 K31 ["FileAccesses"]
      473 MOVE                             R19 R7
      474 JUMPIFNOT                        R19 ; [+26]
      475 GETUPVAL                         R19 3
      476 GETTABLEKS                       R19 R19 K12 ["createElement"]
      478 LOADK                            R20 K79 ["Frame"]
      479 DUPTABLE                         R21 K83 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["LayoutOrder"], ["Size"]}]
      480 GETTABLEKS                       R22 R12 K84 ["BorderColor"]
      482 SETTABLEKS                       R22 R21 K82 ["BackgroundColor3"]
      484 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      486 CALL                             R22 1 1
      487 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      489 GETIMPORT                        R22 K16 [UDim2.new]
      491 LOADN                            R23 0
      492 LOADN                            R24 1
      493 LOADN                            R25 0
      494 GETUPVAL                         R26 2
      495 GETTABLEKS                       R26 R26 K76 ["HTTP_OVERVIEW_ICON_SIZE"]
      497 CALL                             R22 4 1
      498 SETTABLEKS                       R22 R21 K17 ["Size"]
      500 CALL                             R19 2 1
      501 SETTABLEKS                       R19 R18 K32 ["Border3"]
      503 MOVE                             R19 R9
      504 JUMPIFNOT                        R19 ; [+26]
      505 GETUPVAL                         R19 3
      506 GETTABLEKS                       R19 R19 K12 ["createElement"]
      508 LOADK                            R20 K91 ["ImageLabel"]
      509 DUPTABLE                         R21 K94 [{["BackgroundTransparency"] = 1, ["Image"] = "rbxasset://textures/PluginManagement/edit.png", ["ImageColor3"], ["LayoutOrder"], ["Size"]}]
      510 GETTABLEKS                       R22 R12 K67 ["HttpOverviewTextColor"]
      512 SETTABLEKS                       R22 R21 K93 ["ImageColor3"]
      514 NAMECALL                         R22 R13 K62 ["getNextOrder"]
      516 CALL                             R22 1 1
      517 SETTABLEKS                       R22 R21 K5 ["LayoutOrder"]
      519 GETIMPORT                        R22 K86 [UDim2.fromOffset]
      521 GETUPVAL                         R23 2
      522 GETTABLEKS                       R23 R23 K76 ["HTTP_OVERVIEW_ICON_SIZE"]
      524 GETUPVAL                         R24 2
      525 GETTABLEKS                       R24 R24 K76 ["HTTP_OVERVIEW_ICON_SIZE"]
      527 CALL                             R22 2 1
      528 SETTABLEKS                       R22 R21 K17 ["Size"]
      530 CALL                             R19 2 1
      531 SETTABLEKS                       R19 R18 K33 ["EditButton"]
      533 CALL                             R15 3 -1
      534 RETURN                           R15 -1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+6]
        3 GETTABLEKS                       R3 R1 K0 ["pluginId"]
        5 JUMPIF                           R3 ; [+5]
        6 GETTABLEKS                       R3 R1 K1 ["assetId"]
        8 JUMP                             ; [+2]
        9 GETTABLEKS                       R3 R1 K1 ["assetId"]
       11 GETTABLEKS                       R5 R0 K2 ["PluginPermissions"]
       13 GETTABLE                         R4 R5 R3
       14 JUMPIFNOT                        R2 ; [+7]
       15 GETTABLEKS                       R6 R0 K3 ["FileAccessGrants"]
       17 JUMPIFNOT                        R6 ; [+4]
       18 GETTABLEKS                       R6 R0 K3 ["FileAccessGrants"]
       20 GETTABLE                         R5 R6 R3
       21 JUMP                             ; [+1]
       22 LOADNIL                          R5
       23 DUPTABLE                         R6 K8 [{"acceptedRequestsCount", "deniedRequestsCount", "fileAccessCount", "allowedScriptInjection"}]
       24 JUMPIFNOT                        R4 ; [+3]
       25 GETTABLEKS                       R7 R4 K9 ["allowedHttpCount"]
       27 JUMPIF                           R7 ; [+1]
       28 LOADN                            R7 0
       29 SETTABLEKS                       R7 R6 K4 ["acceptedRequestsCount"]
       31 JUMPIFNOT                        R4 ; [+3]
       32 GETTABLEKS                       R7 R4 K10 ["deniedHttpCount"]
       34 JUMPIF                           R7 ; [+1]
       35 LOADN                            R7 0
       36 SETTABLEKS                       R7 R6 K5 ["deniedRequestsCount"]
       38 JUMPIFNOT                        R5 ; [+2]
       39 LENGTH                           R7 R5
       40 JUMPIF                           R7 ; [+1]
       41 LOADN                            R7 0
       42 SETTABLEKS                       R7 R6 K6 ["fileAccessCount"]
       44 MOVE                             R7 R4
       45 JUMPIFNOT                        R7 ; [+2]
       46 GETTABLEKS                       R7 R4 K7 ["allowedScriptInjection"]
       48 SETTABLEKS                       R7 R6 K7 ["allowedScriptInjection"]
       50 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K1 [script]
       11 LOADK                            R3 K3 ["PluginManagement"]
       12 NAMECALL                         R1 R1 K4 ["FindFirstAncestor"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K6 [require]
       17 GETTABLEKS                       R3 R0 K7 ["Packages"]
       19 GETTABLEKS                       R3 R3 K8 ["Roact"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K6 [require]
       24 GETTABLEKS                       R4 R0 K7 ["Packages"]
       26 GETTABLEKS                       R4 R4 K9 ["RoactRodux"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K6 [require]
       31 GETTABLEKS                       R5 R0 K7 ["Packages"]
       33 GETTABLEKS                       R5 R5 K10 ["FitFrame"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K6 [require]
       38 GETTABLEKS                       R6 R0 K7 ["Packages"]
       40 GETTABLEKS                       R6 R6 K11 ["Framework"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R5 R5 K12 ["ContextServices"]
       45 GETTABLEKS                       R6 R5 K13 ["withContext"]
       47 GETIMPORT                        R7 K6 [require]
       49 GETTABLEKS                       R8 R0 K7 ["Packages"]
       51 GETTABLEKS                       R8 R8 K11 ["Framework"]
       53 CALL                             R7 1 1
       54 GETTABLEKS                       R7 R7 K14 ["Util"]
       56 GETTABLEKS                       R7 R7 K15 ["LayoutOrderIterator"]
       58 GETIMPORT                        R8 K6 [require]
       60 GETTABLEKS                       R9 R0 K16 ["Src"]
       62 GETTABLEKS                       R9 R9 K14 ["Util"]
       64 GETTABLEKS                       R9 R9 K17 ["Constants"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K6 [require]
       69 GETTABLEKS                       R10 R0 K16 ["Src"]
       71 GETTABLEKS                       R10 R10 K12 ["ContextServices"]
       73 GETTABLEKS                       R10 R10 K18 ["Navigation"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K6 [require]
       78 GETTABLEKS                       R11 R0 K16 ["Src"]
       80 GETTABLEKS                       R11 R11 K19 ["Components"]
       82 GETTABLEKS                       R11 R11 K20 ["IconWithText"]
       84 CALL                             R10 1 1
       85 GETIMPORT                        R11 K6 [require]
       87 GETTABLEKS                       R12 R1 K16 ["Src"]
       89 GETTABLEKS                       R12 R12 K21 ["Flags"]
       91 GETTABLEKS                       R12 R12 K22 ["getFFlagVirtualFileSystem"]
       93 CALL                             R11 1 1
       94 GETTABLEKS                       R12 R4 K23 ["FitTextLabel"]
       96 GETTABLEKS                       R13 R2 K24 ["PureComponent"]
       98 LOADK                            R15 K25 ["HttpRequestOverview"]
       99 NAMECALL                         R13 R13 K26 ["extend"]
      101 CALL                             R13 2 1
      102 DUPTABLE                         R14 K33 [{["assetId"] = , ["pluginId"] = , ["LayoutOrder"] = 1, ["navigation"] = }]
      103 SETTABLEKS                       R14 R13 K34 ["defaultProps"]
      105 DUPCLOSURE                       R14 K35 [PROTO_2]
      106 CAPTURE                          VAL R2
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R11
      109 SETTABLEKS                       R14 R13 K36 ["init"]
      111 DUPCLOSURE                       R14 K37 [PROTO_3]
      112 SETTABLEKS                       R14 R13 K38 ["didMount"]
      114 DUPCLOSURE                       R14 K39 [PROTO_4]
      115 CAPTURE                          VAL R11
      116 CAPTURE                          VAL R7
      117 CAPTURE                          VAL R8
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R12
      120 CAPTURE                          VAL R10
      121 SETTABLEKS                       R14 R13 K40 ["render"]
      123 DUPCLOSURE                       R14 K41 [PROTO_5]
      124 CAPTURE                          VAL R11
      125 MOVE                             R15 R6
      126 DUPTABLE                         R16 K44 [{"Navigation", "Localization", "Stylizer"}]
      127 SETTABLEKS                       R9 R16 K18 ["Navigation"]
      129 GETTABLEKS                       R17 R5 K42 ["Localization"]
      131 SETTABLEKS                       R17 R16 K42 ["Localization"]
      133 GETTABLEKS                       R17 R5 K43 ["Stylizer"]
      135 SETTABLEKS                       R17 R16 K43 ["Stylizer"]
      137 CALL                             R15 1 1
      138 MOVE                             R16 R13
      139 CALL                             R15 1 1
      140 MOVE                             R13 R15
      141 GETTABLEKS                       R15 R3 K45 ["connect"]
      143 MOVE                             R16 R14
      144 LOADNIL                          R17
      145 CALL                             R15 2 1
      146 MOVE                             R16 R13
      147 CALL                             R15 1 -1
      148 RETURN                           R15 -1
