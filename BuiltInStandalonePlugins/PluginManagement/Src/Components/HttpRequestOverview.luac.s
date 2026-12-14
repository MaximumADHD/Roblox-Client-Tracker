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
       21 CAPTURE                          UPVAL U3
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
       39 GETTABLEKS                       R9 R0 K0 ["props"]
       41 GETTABLEKS                       R9 R9 K5 ["allowedAssetCreateUpdate"]
       43 GETUPVAL                         R10 1
       44 CALL                             R10 0 1
       45 JUMPIFNOT                        R10 ; [+4]
       46 JUMPIFNOTEQKNIL                  R9 ; [+2]
       48 LOADB                            R10 0 +1
       49 LOADB                            R10 1
       50 MOVE                             R11 R6
       51 JUMPIF                           R11 ; [+5]
       52 MOVE                             R11 R7
       53 JUMPIF                           R11 ; [+3]
       54 MOVE                             R11 R8
       55 JUMPIF                           R11 ; [+1]
       56 MOVE                             R11 R10
       57 GETTABLEKS                       R12 R0 K0 ["props"]
       59 GETTABLEKS                       R12 R12 K6 ["LayoutOrder"]
       61 GETTABLEKS                       R13 R0 K0 ["props"]
       63 GETTABLEKS                       R13 R13 K7 ["Localization"]
       65 GETTABLEKS                       R14 R0 K0 ["props"]
       67 GETTABLEKS                       R14 R14 K8 ["Stylizer"]
       69 GETUPVAL                         R15 2
       70 GETTABLEKS                       R15 R15 K9 ["new"]
       72 CALL                             R15 0 1
       73 GETUPVAL                         R16 3
       74 CALL                             R16 0 1
       75 JUMPIFNOT                        R16 ; [+5]
       76 GETTABLEKS                       R17 R0 K10 ["state"]
       78 GETTABLEKS                       R17 R17 K11 ["overviewHeight"]
       80 JUMP                             ; [+3]
       81 GETUPVAL                         R17 4
       82 GETTABLEKS                       R17 R17 K12 ["PLUGIN_HTTP_REQUEST_OVERVIEW_HEIGHT"]
       84 GETUPVAL                         R18 5
       85 GETTABLEKS                       R18 R18 K13 ["createElement"]
       87 LOADK                            R19 K14 ["TextButton"]
       88 NEWTABLE                         R20 8 0
       90 LOADN                            R21 1
       91 SETTABLEKS                       R21 R20 K15 ["BackgroundTransparency"]
       93 SETTABLEKS                       R12 R20 K6 ["LayoutOrder"]
       95 GETIMPORT                        R21 K17 [UDim2.new]
       97 LOADN                            R22 1
       98 LOADN                            R23 0
       99 LOADN                            R24 0
      100 MOVE                             R25 R17
      101 CALL                             R21 4 1
      102 SETTABLEKS                       R21 R20 K18 ["Size"]
      104 LOADK                            R21 K19 [""]
      105 SETTABLEKS                       R21 R20 K20 ["Text"]
      107 GETUPVAL                         R21 5
      108 GETTABLEKS                       R21 R21 K21 ["Event"]
      110 GETTABLEKS                       R21 R21 K22 ["Activated"]
      112 GETTABLEKS                       R22 R0 K23 ["openPluginDetails"]
      114 SETTABLE                         R22 R20 R21
      115 DUPTABLE                         R21 K37 [{"Layout", "NoPermissionsRequested", "Label", "Allowed", "Denied", "Border", "ScriptInjection", "Border2", "FileAccesses", "Border3", "AssetCreateUpdate", "Border4", "EditButton"}]
      116 GETUPVAL                         R22 5
      117 GETTABLEKS                       R22 R22 K13 ["createElement"]
      119 LOADK                            R23 K38 ["UIListLayout"]
      120 NEWTABLE                         R24 8 0
      122 GETIMPORT                        R25 K42 [Enum.FillDirection.Horizontal]
      124 SETTABLEKS                       R25 R24 K40 ["FillDirection"]
      126 GETIMPORT                        R25 K44 [UDim.new]
      128 LOADN                            R26 0
      129 LOADN                            R27 8
      130 CALL                             R25 2 1
      131 SETTABLEKS                       R25 R24 K45 ["Padding"]
      133 GETIMPORT                        R25 K47 [Enum.SortOrder.LayoutOrder]
      135 SETTABLEKS                       R25 R24 K46 ["SortOrder"]
      137 GETIMPORT                        R25 K50 [Enum.VerticalAlignment.Top]
      139 SETTABLEKS                       R25 R24 K48 ["VerticalAlignment"]
      141 JUMPIFNOT                        R16 ; [+2]
      142 LOADB                            R25 1
      143 JUMP                             ; [+1]
      144 LOADNIL                          R25
      145 SETTABLEKS                       R25 R24 K51 ["Wraps"]
      147 GETUPVAL                         R25 5
      148 GETTABLEKS                       R25 R25 K52 ["Change"]
      150 GETTABLEKS                       R25 R25 K53 ["AbsoluteContentSize"]
      152 JUMPIFNOT                        R16 ; [+3]
      153 GETTABLEKS                       R26 R0 K54 ["updateOverviewHeight"]
      155 JUMP                             ; [+1]
      156 LOADNIL                          R26
      157 SETTABLE                         R26 R24 R25
      158 GETUPVAL                         R25 5
      159 GETTABLEKS                       R25 R25 K55 ["Ref"]
      161 JUMPIFNOT                        R16 ; [+3]
      162 GETTABLEKS                       R26 R0 K56 ["layoutRef"]
      164 JUMP                             ; [+1]
      165 LOADNIL                          R26
      166 SETTABLE                         R26 R24 R25
      167 CALL                             R22 2 1
      168 SETTABLEKS                       R22 R21 K24 ["Layout"]
      170 NOT                              R22 R11
      171 JUMPIFNOT                        R22 ; [+46]
      172 GETUPVAL                         R22 5
      173 GETTABLEKS                       R22 R22 K13 ["createElement"]
      175 GETUPVAL                         R23 6
      176 DUPTABLE                         R24 K64 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      177 GETTABLEKS                       R25 R14 K58 ["Font"]
      179 SETTABLEKS                       R25 R24 K58 ["Font"]
      181 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      183 CALL                             R25 1 1
      184 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      186 GETIMPORT                        R25 K17 [UDim2.new]
      188 LOADN                            R26 1
      189 LOADN                            R27 0
      190 LOADN                            R28 0
      191 LOADN                            R29 16
      192 CALL                             R25 4 1
      193 SETTABLEKS                       R25 R24 K18 ["Size"]
      195 LOADK                            R27 K66 ["PluginEntry"]
      196 LOADK                            R28 K25 ["NoPermissionsRequested"]
      197 NAMECALL                         R25 R13 K67 ["getText"]
      199 CALL                             R25 3 1
      200 SETTABLEKS                       R25 R24 K20 ["Text"]
      202 GETIMPORT                        R25 K69 [Enum.TextXAlignment.Left]
      204 SETTABLEKS                       R25 R24 K61 ["TextXAlignment"]
      206 GETTABLEKS                       R25 R14 K70 ["HttpOverviewTextColor"]
      208 SETTABLEKS                       R25 R24 K62 ["TextColor3"]
      210 GETUPVAL                         R25 6
      211 GETTABLEKS                       R25 R25 K71 ["Width"]
      213 GETTABLEKS                       R25 R25 K72 ["FitToText"]
      215 SETTABLEKS                       R25 R24 K63 ["width"]
      217 CALL                             R22 2 1
      218 SETTABLEKS                       R22 R21 K25 ["NoPermissionsRequested"]
      220 MOVE                             R22 R6
      221 JUMPIFNOT                        R22 ; [+46]
      222 GETUPVAL                         R22 5
      223 GETTABLEKS                       R22 R22 K13 ["createElement"]
      225 GETUPVAL                         R23 6
      226 DUPTABLE                         R24 K64 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      227 GETTABLEKS                       R25 R14 K58 ["Font"]
      229 SETTABLEKS                       R25 R24 K58 ["Font"]
      231 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      233 CALL                             R25 1 1
      234 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      236 GETIMPORT                        R25 K17 [UDim2.new]
      238 LOADN                            R26 1
      239 LOADN                            R27 0
      240 LOADN                            R28 0
      241 LOADN                            R29 16
      242 CALL                             R25 4 1
      243 SETTABLEKS                       R25 R24 K18 ["Size"]
      245 LOADK                            R27 K66 ["PluginEntry"]
      246 LOADK                            R28 K73 ["HttpRequest"]
      247 NAMECALL                         R25 R13 K67 ["getText"]
      249 CALL                             R25 3 1
      250 SETTABLEKS                       R25 R24 K20 ["Text"]
      252 GETIMPORT                        R25 K69 [Enum.TextXAlignment.Left]
      254 SETTABLEKS                       R25 R24 K61 ["TextXAlignment"]
      256 GETTABLEKS                       R25 R14 K70 ["HttpOverviewTextColor"]
      258 SETTABLEKS                       R25 R24 K62 ["TextColor3"]
      260 GETUPVAL                         R25 6
      261 GETTABLEKS                       R25 R25 K71 ["Width"]
      263 GETTABLEKS                       R25 R25 K72 ["FitToText"]
      265 SETTABLEKS                       R25 R24 K63 ["width"]
      267 CALL                             R22 2 1
      268 SETTABLEKS                       R22 R21 K26 ["Label"]
      270 LOADB                            R22 0
      271 LOADN                            R23 0
      272 JUMPIFNOTLT                      R23 R1 ; [+23]
      274 GETUPVAL                         R22 5
      275 GETTABLEKS                       R22 R22 K13 ["createElement"]
      277 GETUPVAL                         R23 7
      278 DUPTABLE                         R24 K78 [{["Image"] = "rbxasset://textures/PluginManagement/allowed.png", ["imageSize"], ["imageTopPadding"] = 1, ["LayoutOrder"], ["Text"], ["TextColor3"], ["TextSize"] = 16}]
      279 GETUPVAL                         R25 4
      280 GETTABLEKS                       R25 R25 K79 ["HTTP_OVERVIEW_ICON_SIZE"]
      282 SETTABLEKS                       R25 R24 K76 ["imageSize"]
      284 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      286 CALL                             R25 1 1
      287 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      289 SETTABLEKS                       R1 R24 K20 ["Text"]
      291 GETTABLEKS                       R25 R14 K70 ["HttpOverviewTextColor"]
      293 SETTABLEKS                       R25 R24 K62 ["TextColor3"]
      295 CALL                             R22 2 1
      296 SETTABLEKS                       R22 R21 K27 ["Allowed"]
      298 LOADB                            R22 0
      299 LOADN                            R23 0
      300 JUMPIFNOTLT                      R23 R2 ; [+23]
      302 GETUPVAL                         R22 5
      303 GETTABLEKS                       R22 R22 K13 ["createElement"]
      305 GETUPVAL                         R23 7
      306 DUPTABLE                         R24 K81 [{["Image"] = "rbxasset://textures/PluginManagement/declined.png", ["imageSize"], ["imageTopPadding"] = 1, ["LayoutOrder"], ["Text"], ["TextColor3"], ["TextSize"] = 16}]
      307 GETUPVAL                         R25 4
      308 GETTABLEKS                       R25 R25 K79 ["HTTP_OVERVIEW_ICON_SIZE"]
      310 SETTABLEKS                       R25 R24 K76 ["imageSize"]
      312 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      314 CALL                             R25 1 1
      315 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      317 SETTABLEKS                       R2 R24 K20 ["Text"]
      319 GETTABLEKS                       R25 R14 K70 ["HttpOverviewTextColor"]
      321 SETTABLEKS                       R25 R24 K62 ["TextColor3"]
      323 CALL                             R22 2 1
      324 SETTABLEKS                       R22 R21 K28 ["Denied"]
      326 MOVE                             R22 R6
      327 JUMPIFNOT                        R22 ; [+24]
      328 GETUPVAL                         R22 5
      329 GETTABLEKS                       R22 R22 K13 ["createElement"]
      331 LOADK                            R23 K82 ["Frame"]
      332 DUPTABLE                         R24 K86 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["LayoutOrder"], ["Size"]}]
      333 GETTABLEKS                       R25 R14 K87 ["BorderColor"]
      335 SETTABLEKS                       R25 R24 K85 ["BackgroundColor3"]
      337 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      339 CALL                             R25 1 1
      340 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      342 GETIMPORT                        R25 K89 [UDim2.fromOffset]
      344 LOADN                            R26 1
      345 GETUPVAL                         R27 4
      346 GETTABLEKS                       R27 R27 K79 ["HTTP_OVERVIEW_ICON_SIZE"]
      348 CALL                             R25 2 1
      349 SETTABLEKS                       R25 R24 K18 ["Size"]
      351 CALL                             R22 2 1
      352 SETTABLEKS                       R22 R21 K29 ["Border"]
      354 MOVE                             R22 R8
      355 JUMPIFNOT                        R22 ; [+49]
      356 GETUPVAL                         R22 5
      357 GETTABLEKS                       R22 R22 K13 ["createElement"]
      359 GETUPVAL                         R23 6
      360 DUPTABLE                         R24 K64 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      361 GETTABLEKS                       R25 R14 K58 ["Font"]
      363 SETTABLEKS                       R25 R24 K58 ["Font"]
      365 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      367 CALL                             R25 1 1
      368 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      370 GETIMPORT                        R25 K17 [UDim2.new]
      372 LOADN                            R26 1
      373 LOADN                            R27 0
      374 LOADN                            R28 0
      375 LOADN                            R29 16
      376 CALL                             R25 4 1
      377 SETTABLEKS                       R25 R24 K18 ["Size"]
      379 LOADK                            R27 K66 ["PluginEntry"]
      380 JUMPIFNOT                        R5 ; [+2]
      381 LOADK                            R28 K90 ["ScriptInjectionAllowed"]
      382 JUMP                             ; [+1]
      383 LOADK                            R28 K91 ["ScriptInjectionDenied"]
      384 NAMECALL                         R25 R13 K67 ["getText"]
      386 CALL                             R25 3 1
      387 SETTABLEKS                       R25 R24 K20 ["Text"]
      389 GETIMPORT                        R25 K69 [Enum.TextXAlignment.Left]
      391 SETTABLEKS                       R25 R24 K61 ["TextXAlignment"]
      393 GETTABLEKS                       R25 R14 K70 ["HttpOverviewTextColor"]
      395 SETTABLEKS                       R25 R24 K62 ["TextColor3"]
      397 GETUPVAL                         R25 6
      398 GETTABLEKS                       R25 R25 K71 ["Width"]
      400 GETTABLEKS                       R25 R25 K72 ["FitToText"]
      402 SETTABLEKS                       R25 R24 K63 ["width"]
      404 CALL                             R22 2 1
      405 SETTABLEKS                       R22 R21 K30 ["ScriptInjection"]
      407 MOVE                             R22 R8
      408 JUMPIFNOT                        R22 ; [+24]
      409 GETUPVAL                         R22 5
      410 GETTABLEKS                       R22 R22 K13 ["createElement"]
      412 LOADK                            R23 K82 ["Frame"]
      413 DUPTABLE                         R24 K86 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["LayoutOrder"], ["Size"]}]
      414 GETTABLEKS                       R25 R14 K87 ["BorderColor"]
      416 SETTABLEKS                       R25 R24 K85 ["BackgroundColor3"]
      418 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      420 CALL                             R25 1 1
      421 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      423 GETIMPORT                        R25 K89 [UDim2.fromOffset]
      425 LOADN                            R26 1
      426 GETUPVAL                         R27 4
      427 GETTABLEKS                       R27 R27 K79 ["HTTP_OVERVIEW_ICON_SIZE"]
      429 CALL                             R25 2 1
      430 SETTABLEKS                       R25 R24 K18 ["Size"]
      432 CALL                             R22 2 1
      433 SETTABLEKS                       R22 R21 K31 ["Border2"]
      435 MOVE                             R22 R7
      436 JUMPIFNOT                        R22 ; [+49]
      437 GETUPVAL                         R22 5
      438 GETTABLEKS                       R22 R22 K13 ["createElement"]
      440 GETUPVAL                         R23 6
      441 DUPTABLE                         R24 K64 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      442 GETTABLEKS                       R25 R14 K58 ["Font"]
      444 SETTABLEKS                       R25 R24 K58 ["Font"]
      446 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      448 CALL                             R25 1 1
      449 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      451 GETIMPORT                        R25 K17 [UDim2.new]
      453 LOADN                            R26 1
      454 LOADN                            R27 0
      455 LOADN                            R28 0
      456 LOADN                            R29 16
      457 CALL                             R25 4 1
      458 SETTABLEKS                       R25 R24 K18 ["Size"]
      460 LOADK                            R27 K66 ["PluginEntry"]
      461 LOADK                            R28 K32 ["FileAccesses"]
      462 DUPTABLE                         R29 K93 [{"count"}]
      463 SETTABLEKS                       R4 R29 K92 ["count"]
      465 NAMECALL                         R25 R13 K67 ["getText"]
      467 CALL                             R25 4 1
      468 SETTABLEKS                       R25 R24 K20 ["Text"]
      470 GETIMPORT                        R25 K69 [Enum.TextXAlignment.Left]
      472 SETTABLEKS                       R25 R24 K61 ["TextXAlignment"]
      474 GETTABLEKS                       R25 R14 K70 ["HttpOverviewTextColor"]
      476 SETTABLEKS                       R25 R24 K62 ["TextColor3"]
      478 GETUPVAL                         R25 6
      479 GETTABLEKS                       R25 R25 K71 ["Width"]
      481 GETTABLEKS                       R25 R25 K72 ["FitToText"]
      483 SETTABLEKS                       R25 R24 K63 ["width"]
      485 CALL                             R22 2 1
      486 SETTABLEKS                       R22 R21 K32 ["FileAccesses"]
      488 MOVE                             R22 R7
      489 JUMPIFNOT                        R22 ; [+26]
      490 GETUPVAL                         R22 5
      491 GETTABLEKS                       R22 R22 K13 ["createElement"]
      493 LOADK                            R23 K82 ["Frame"]
      494 DUPTABLE                         R24 K86 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["LayoutOrder"], ["Size"]}]
      495 GETTABLEKS                       R25 R14 K87 ["BorderColor"]
      497 SETTABLEKS                       R25 R24 K85 ["BackgroundColor3"]
      499 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      501 CALL                             R25 1 1
      502 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      504 GETIMPORT                        R25 K17 [UDim2.new]
      506 LOADN                            R26 0
      507 LOADN                            R27 1
      508 LOADN                            R28 0
      509 GETUPVAL                         R29 4
      510 GETTABLEKS                       R29 R29 K79 ["HTTP_OVERVIEW_ICON_SIZE"]
      512 CALL                             R25 4 1
      513 SETTABLEKS                       R25 R24 K18 ["Size"]
      515 CALL                             R22 2 1
      516 SETTABLEKS                       R22 R21 K33 ["Border3"]
      518 MOVE                             R22 R10
      519 JUMPIFNOT                        R22 ; [+49]
      520 GETUPVAL                         R22 5
      521 GETTABLEKS                       R22 R22 K13 ["createElement"]
      523 GETUPVAL                         R23 6
      524 DUPTABLE                         R24 K64 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Size"], ["TextSize"] = 16, ["Text"], ["TextXAlignment"], ["TextColor3"], ["width"]}]
      525 GETTABLEKS                       R25 R14 K58 ["Font"]
      527 SETTABLEKS                       R25 R24 K58 ["Font"]
      529 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      531 CALL                             R25 1 1
      532 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      534 GETIMPORT                        R25 K17 [UDim2.new]
      536 LOADN                            R26 1
      537 LOADN                            R27 0
      538 LOADN                            R28 0
      539 LOADN                            R29 16
      540 CALL                             R25 4 1
      541 SETTABLEKS                       R25 R24 K18 ["Size"]
      543 LOADK                            R27 K66 ["PluginEntry"]
      544 JUMPIFNOT                        R9 ; [+2]
      545 LOADK                            R28 K94 ["AssetCreateUpdateAllowed"]
      546 JUMP                             ; [+1]
      547 LOADK                            R28 K95 ["AssetCreateUpdateDenied"]
      548 NAMECALL                         R25 R13 K67 ["getText"]
      550 CALL                             R25 3 1
      551 SETTABLEKS                       R25 R24 K20 ["Text"]
      553 GETIMPORT                        R25 K69 [Enum.TextXAlignment.Left]
      555 SETTABLEKS                       R25 R24 K61 ["TextXAlignment"]
      557 GETTABLEKS                       R25 R14 K70 ["HttpOverviewTextColor"]
      559 SETTABLEKS                       R25 R24 K62 ["TextColor3"]
      561 GETUPVAL                         R25 6
      562 GETTABLEKS                       R25 R25 K71 ["Width"]
      564 GETTABLEKS                       R25 R25 K72 ["FitToText"]
      566 SETTABLEKS                       R25 R24 K63 ["width"]
      568 CALL                             R22 2 1
      569 SETTABLEKS                       R22 R21 K34 ["AssetCreateUpdate"]
      571 MOVE                             R22 R10
      572 JUMPIFNOT                        R22 ; [+24]
      573 GETUPVAL                         R22 5
      574 GETTABLEKS                       R22 R22 K13 ["createElement"]
      576 LOADK                            R23 K82 ["Frame"]
      577 DUPTABLE                         R24 K86 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["LayoutOrder"], ["Size"]}]
      578 GETTABLEKS                       R25 R14 K87 ["BorderColor"]
      580 SETTABLEKS                       R25 R24 K85 ["BackgroundColor3"]
      582 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      584 CALL                             R25 1 1
      585 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      587 GETIMPORT                        R25 K89 [UDim2.fromOffset]
      589 LOADN                            R26 1
      590 GETUPVAL                         R27 4
      591 GETTABLEKS                       R27 R27 K79 ["HTTP_OVERVIEW_ICON_SIZE"]
      593 CALL                             R25 2 1
      594 SETTABLEKS                       R25 R24 K18 ["Size"]
      596 CALL                             R22 2 1
      597 SETTABLEKS                       R22 R21 K35 ["Border4"]
      599 MOVE                             R22 R11
      600 JUMPIFNOT                        R22 ; [+26]
      601 GETUPVAL                         R22 5
      602 GETTABLEKS                       R22 R22 K13 ["createElement"]
      604 LOADK                            R23 K96 ["ImageLabel"]
      605 DUPTABLE                         R24 K99 [{["BackgroundTransparency"] = 1, ["Image"] = "rbxasset://textures/PluginManagement/edit.png", ["ImageColor3"], ["LayoutOrder"], ["Size"]}]
      606 GETTABLEKS                       R25 R14 K70 ["HttpOverviewTextColor"]
      608 SETTABLEKS                       R25 R24 K98 ["ImageColor3"]
      610 NAMECALL                         R25 R15 K65 ["getNextOrder"]
      612 CALL                             R25 1 1
      613 SETTABLEKS                       R25 R24 K6 ["LayoutOrder"]
      615 GETIMPORT                        R25 K89 [UDim2.fromOffset]
      617 GETUPVAL                         R26 4
      618 GETTABLEKS                       R26 R26 K79 ["HTTP_OVERVIEW_ICON_SIZE"]
      620 GETUPVAL                         R27 4
      621 GETTABLEKS                       R27 R27 K79 ["HTTP_OVERVIEW_ICON_SIZE"]
      623 CALL                             R25 2 1
      624 SETTABLEKS                       R25 R24 K18 ["Size"]
      626 CALL                             R22 2 1
      627 SETTABLEKS                       R22 R21 K36 ["EditButton"]
      629 CALL                             R18 3 -1
      630 RETURN                           R18 -1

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
       23 DUPTABLE                         R6 K9 [{"acceptedRequestsCount", "deniedRequestsCount", "fileAccessCount", "allowedScriptInjection", "allowedAssetCreateUpdate"}]
       24 JUMPIFNOT                        R4 ; [+3]
       25 GETTABLEKS                       R7 R4 K10 ["allowedHttpCount"]
       27 JUMPIF                           R7 ; [+1]
       28 LOADN                            R7 0
       29 SETTABLEKS                       R7 R6 K4 ["acceptedRequestsCount"]
       31 JUMPIFNOT                        R4 ; [+3]
       32 GETTABLEKS                       R7 R4 K11 ["deniedHttpCount"]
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
       50 MOVE                             R7 R4
       51 JUMPIFNOT                        R7 ; [+2]
       52 GETTABLEKS                       R7 R4 K8 ["allowedAssetCreateUpdate"]
       54 SETTABLEKS                       R7 R6 K8 ["allowedAssetCreateUpdate"]
       56 RETURN                           R6 1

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
       87 GETTABLEKS                       R12 R0 K16 ["Src"]
       89 GETTABLEKS                       R12 R12 K14 ["Util"]
       91 GETTABLEKS                       R12 R12 K21 ["shouldWrapPermissionOverview"]
       93 CALL                             R11 1 1
       94 GETIMPORT                        R12 K6 [require]
       96 GETTABLEKS                       R13 R0 K16 ["Src"]
       98 GETTABLEKS                       R13 R13 K22 ["Flags"]
      100 GETTABLEKS                       R13 R13 K23 ["getFFlagEnableCreateAssetAsyncPluginPermissions"]
      102 CALL                             R12 1 1
      103 GETIMPORT                        R13 K6 [require]
      105 GETTABLEKS                       R14 R1 K16 ["Src"]
      107 GETTABLEKS                       R14 R14 K22 ["Flags"]
      109 GETTABLEKS                       R14 R14 K24 ["getFFlagVirtualFileSystem"]
      111 CALL                             R13 1 1
      112 GETTABLEKS                       R14 R4 K25 ["FitTextLabel"]
      114 GETTABLEKS                       R15 R2 K26 ["PureComponent"]
      116 LOADK                            R17 K27 ["HttpRequestOverview"]
      117 NAMECALL                         R15 R15 K28 ["extend"]
      119 CALL                             R15 2 1
      120 DUPTABLE                         R16 K35 [{["assetId"] = , ["pluginId"] = , ["LayoutOrder"] = 1, ["navigation"] = }]
      121 SETTABLEKS                       R16 R15 K36 ["defaultProps"]
      123 DUPCLOSURE                       R16 K37 [PROTO_2]
      124 CAPTURE                          VAL R2
      125 CAPTURE                          VAL R8
      126 CAPTURE                          VAL R13
      127 CAPTURE                          VAL R11
      128 SETTABLEKS                       R16 R15 K38 ["init"]
      130 DUPCLOSURE                       R16 K39 [PROTO_3]
      131 SETTABLEKS                       R16 R15 K40 ["didMount"]
      133 DUPCLOSURE                       R16 K41 [PROTO_4]
      134 CAPTURE                          VAL R13
      135 CAPTURE                          VAL R12
      136 CAPTURE                          VAL R7
      137 CAPTURE                          VAL R11
      138 CAPTURE                          VAL R8
      139 CAPTURE                          VAL R2
      140 CAPTURE                          VAL R14
      141 CAPTURE                          VAL R10
      142 SETTABLEKS                       R16 R15 K42 ["render"]
      144 DUPCLOSURE                       R16 K43 [PROTO_5]
      145 CAPTURE                          VAL R13
      146 MOVE                             R17 R6
      147 DUPTABLE                         R18 K46 [{"Navigation", "Localization", "Stylizer"}]
      148 SETTABLEKS                       R9 R18 K18 ["Navigation"]
      150 GETTABLEKS                       R19 R5 K44 ["Localization"]
      152 SETTABLEKS                       R19 R18 K44 ["Localization"]
      154 GETTABLEKS                       R19 R5 K45 ["Stylizer"]
      156 SETTABLEKS                       R19 R18 K45 ["Stylizer"]
      158 CALL                             R17 1 1
      159 MOVE                             R18 R15
      160 CALL                             R17 1 1
      161 MOVE                             R15 R17
      162 GETTABLEKS                       R17 R3 K47 ["connect"]
      164 MOVE                             R18 R16
      165 LOADNIL                          R19
      166 CALL                             R17 2 1
      167 MOVE                             R18 R15
      168 CALL                             R17 1 -1
      169 RETURN                           R17 -1
