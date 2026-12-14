PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["scrollLayoutRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["scrollRef"]
        8 GETTABLEKS                       R2 R2 K1 ["current"]
       10 JUMPIFNOT                        R2 ; [+1]
       11 JUMPIF                           R1 ; [+1]
       12 RETURN                           R0 0
       13 GETIMPORT                        R3 K5 [UDim.new]
       15 LOADN                            R4 0
       16 GETTABLEKS                       R5 R1 K6 ["AbsoluteContentSize"]
       18 GETTABLEKS                       R5 R5 K7 ["Y"]
       20 CALL                             R3 2 1
       21 GETIMPORT                        R4 K9 [UDim2.new]
       23 GETTABLEKS                       R5 R2 K10 ["CanvasSize"]
       25 GETTABLEKS                       R5 R5 K11 ["X"]
       27 MOVE                             R6 R3
       28 CALL                             R4 2 1
       29 SETTABLEKS                       R4 R2 K10 ["CanvasSize"]
       31 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["scrollLayoutRef"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["createRef"]
        9 CALL                             R1 0 1
       10 SETTABLEKS                       R1 R0 K2 ["scrollRef"]
       12 NEWCLOSURE                       R1 P0
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R1 R0 K3 ["resizeScrollingFrameCanvas"]
       16 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["resizeScrollingFrameCanvas"]
        2 CALL                             R1 0 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K3 [{"assetId", "httpPermissions"}]
        5 GETUPVAL                         R3 2
        6 SETTABLEKS                       R3 R2 K1 ["assetId"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K2 ["httpPermissions"]
       11 CALL                             R0 2 -1
       12 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K3 [{"assetId", "scriptInjectionPermissions"}]
        5 GETUPVAL                         R3 2
        6 SETTABLEKS                       R3 R2 K1 ["assetId"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K2 ["scriptInjectionPermissions"]
       11 CALL                             R0 2 -1
       12 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K3 [{"assetId", "fileAccessGrants"}]
        5 GETUPVAL                         R3 2
        6 SETTABLEKS                       R3 R2 K1 ["assetId"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K2 ["fileAccessGrants"]
       11 CALL                             R0 2 -1
       12 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K4 [{"assetId", "scriptInjectionPermissions", "infoText"}]
        5 GETUPVAL                         R3 2
        6 SETTABLEKS                       R3 R2 K1 ["assetId"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K2 ["scriptInjectionPermissions"]
       11 GETUPVAL                         R3 4
       12 LOADK                            R5 K5 ["Details"]
       13 LOADK                            R6 K6 ["AssetCreateUpdateInfo"]
       14 NAMECALL                         R3 R3 K7 ["getText"]
       16 CALL                             R3 3 1
       17 SETTABLEKS                       R3 R2 K3 ["infoText"]
       19 CALL                             R0 2 -1
       20 RETURN                           R0 -1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["assetId"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Size"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["Localization"]
       12 GETUPVAL                         R5 0
       13 JUMPIFNOT                        R5 ; [+5]
       14 GETTABLEKS                       R4 R0 K0 ["props"]
       16 GETTABLEKS                       R4 R4 K4 ["fileAccessGrants"]
       18 JUMP                             ; [+2]
       19 NEWTABLE                         R4 0 0
       21 GETTABLEKS                       R5 R0 K0 ["props"]
       23 GETTABLEKS                       R5 R5 K5 ["httpPermissions"]
       25 GETTABLEKS                       R6 R0 K0 ["props"]
       27 GETTABLEKS                       R6 R6 K6 ["scriptInjectionPermissions"]
       29 GETTABLEKS                       R7 R0 K0 ["props"]
       31 GETTABLEKS                       R7 R7 K7 ["assetCreateUpdatePermissions"]
       33 GETTABLEKS                       R8 R0 K0 ["props"]
       35 GETTABLEKS                       R8 R8 K8 ["pluginData"]
       37 GETTABLEKS                       R9 R0 K0 ["props"]
       39 GETTABLEKS                       R9 R9 K9 ["Stylizer"]
       41 LOADN                            R11 40
       42 GETUPVAL                         R12 1
       43 GETTABLEKS                       R12 R12 K10 ["DETAILS_THUMBNAIL_SIZE"]
       45 ADD                              R10 R11 R12
       46 GETUPVAL                         R11 2
       47 GETTABLEKS                       R11 R11 K11 ["createElement"]
       49 LOADK                            R12 K12 ["Frame"]
       50 DUPTABLE                         R13 K16 [{["BackgroundColor3"], ["BorderSizePixel"] = 0, ["Size"]}]
       51 GETTABLEKS                       R14 R9 K17 ["BackgroundColor"]
       53 SETTABLEKS                       R14 R13 K13 ["BackgroundColor3"]
       55 SETTABLEKS                       R2 R13 K2 ["Size"]
       57 DUPTABLE                         R14 K22 [{"Padding", "Layout", "PlugnEntryContainer", "ScrollingFrame"}]
       58 GETUPVAL                         R15 2
       59 GETTABLEKS                       R15 R15 K11 ["createElement"]
       61 LOADK                            R16 K23 ["UIPadding"]
       62 DUPTABLE                         R17 K27 [{"PaddingBottom", "PaddingLeft", "PaddingRight"}]
       63 GETIMPORT                        R18 K30 [UDim.new]
       65 LOADN                            R19 0
       66 LOADN                            R20 40
       67 CALL                             R18 2 1
       68 SETTABLEKS                       R18 R17 K24 ["PaddingBottom"]
       70 GETIMPORT                        R18 K30 [UDim.new]
       72 LOADN                            R19 0
       73 LOADN                            R20 40
       74 CALL                             R18 2 1
       75 SETTABLEKS                       R18 R17 K25 ["PaddingLeft"]
       77 GETIMPORT                        R18 K30 [UDim.new]
       79 LOADN                            R19 0
       80 LOADN                            R20 40
       81 CALL                             R18 2 1
       82 SETTABLEKS                       R18 R17 K26 ["PaddingRight"]
       84 CALL                             R15 2 1
       85 SETTABLEKS                       R15 R14 K18 ["Padding"]
       87 GETUPVAL                         R15 2
       88 GETTABLEKS                       R15 R15 K11 ["createElement"]
       90 LOADK                            R16 K31 ["UIListLayout"]
       91 DUPTABLE                         R17 K35 [{"HorizontalAlignment", "Padding", "SortOrder", "VerticalAlignment"}]
       92 GETIMPORT                        R18 K38 [Enum.HorizontalAlignment.Left]
       94 SETTABLEKS                       R18 R17 K32 ["HorizontalAlignment"]
       96 GETIMPORT                        R18 K30 [UDim.new]
       98 LOADN                            R19 0
       99 LOADN                            R20 20
      100 CALL                             R18 2 1
      101 SETTABLEKS                       R18 R17 K18 ["Padding"]
      103 GETIMPORT                        R18 K40 [Enum.SortOrder.LayoutOrder]
      105 SETTABLEKS                       R18 R17 K33 ["SortOrder"]
      107 GETIMPORT                        R18 K42 [Enum.VerticalAlignment.Top]
      109 SETTABLEKS                       R18 R17 K34 ["VerticalAlignment"]
      111 CALL                             R15 2 1
      112 SETTABLEKS                       R15 R14 K19 ["Layout"]
      114 GETUPVAL                         R15 2
      115 GETTABLEKS                       R15 R15 K11 ["createElement"]
      117 GETUPVAL                         R16 3
      118 DUPTABLE                         R17 K47 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["width"]}]
      119 GETIMPORT                        R18 K30 [UDim.new]
      121 LOADN                            R19 1
      122 LOADN                            R20 0
      123 CALL                             R18 2 1
      124 SETTABLEKS                       R18 R17 K46 ["width"]
      126 DUPTABLE                         R18 K50 [{"DetailsTopBar", "Border"}]
      127 GETUPVAL                         R19 2
      128 GETTABLEKS                       R19 R19 K11 ["createElement"]
      130 GETUPVAL                         R20 4
      131 DUPTABLE                         R21 K52 [{["assetId"], ["name"], ["LayoutOrder"] = 1}]
      132 SETTABLEKS                       R1 R21 K1 ["assetId"]
      134 GETTABLEKS                       R22 R8 K51 ["name"]
      136 SETTABLEKS                       R22 R21 K51 ["name"]
      138 CALL                             R19 2 1
      139 SETTABLEKS                       R19 R18 K48 ["DetailsTopBar"]
      141 GETUPVAL                         R19 2
      142 GETTABLEKS                       R19 R19 K11 ["createElement"]
      144 LOADK                            R20 K12 ["Frame"]
      145 DUPTABLE                         R21 K53 [{["LayoutOrder"] = 2, ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["Size"]}]
      146 GETTABLEKS                       R22 R9 K54 ["BorderColor"]
      148 SETTABLEKS                       R22 R21 K13 ["BackgroundColor3"]
      150 GETIMPORT                        R22 K56 [UDim2.new]
      152 LOADN                            R23 1
      153 LOADN                            R24 0
      154 LOADN                            R25 0
      155 LOADN                            R26 1
      156 CALL                             R22 4 1
      157 SETTABLEKS                       R22 R21 K2 ["Size"]
      159 CALL                             R19 2 1
      160 SETTABLEKS                       R19 R18 K49 ["Border"]
      162 CALL                             R15 3 1
      163 SETTABLEKS                       R15 R14 K20 ["PlugnEntryContainer"]
      165 GETUPVAL                         R15 2
      166 GETTABLEKS                       R15 R15 K11 ["createElement"]
      168 LOADK                            R16 K21 ["ScrollingFrame"]
      169 NEWTABLE                         R17 16 0
      171 LOADN                            R18 1
      172 SETTABLEKS                       R18 R17 K43 ["BackgroundTransparency"]
      174 LOADN                            R18 3
      175 SETTABLEKS                       R18 R17 K39 ["LayoutOrder"]
      177 GETIMPORT                        R18 K58 [UDim2.fromScale]
      179 LOADN                            R19 1
      180 LOADN                            R20 0
      181 CALL                             R18 2 1
      182 SETTABLEKS                       R18 R17 K59 ["CanvasSize"]
      184 GETIMPORT                        R18 K61 [UDim2.fromOffset]
      186 LOADN                            R19 200
      187 LOADN                            R20 0
      188 CALL                             R18 2 1
      189 SETTABLEKS                       R18 R17 K62 ["Position"]
      191 LOADK                            R18 K63 ["rbxasset://textures/StudioToolbox/ScrollBarTop.png"]
      192 SETTABLEKS                       R18 R17 K64 ["TopImage"]
      194 LOADK                            R18 K65 ["rbxasset://textures/StudioToolbox/ScrollBarMiddle.png"]
      195 SETTABLEKS                       R18 R17 K66 ["MidImage"]
      197 LOADK                            R18 K67 ["rbxasset://textures/StudioToolbox/ScrollBarBottom.png"]
      198 SETTABLEKS                       R18 R17 K68 ["BottomImage"]
      200 GETTABLEKS                       R18 R9 K69 ["ScrollbarColor"]
      202 SETTABLEKS                       R18 R17 K70 ["ScrollBarImageColor3"]
      204 GETTABLEKS                       R18 R9 K71 ["ScrollbarSize"]
      206 SETTABLEKS                       R18 R17 K72 ["ScrollBarThickness"]
      208 GETTABLEKS                       R18 R9 K73 ["ScrollbarTransparency"]
      210 SETTABLEKS                       R18 R17 K74 ["ScrollBarImageTransparency"]
      212 GETIMPORT                        R18 K56 [UDim2.new]
      214 LOADN                            R19 1
      215 LOADN                            R20 0
      216 LOADN                            R21 1
      217 MINUS                            R22 R10
      218 CALL                             R18 4 1
      219 SETTABLEKS                       R18 R17 K2 ["Size"]
      221 GETUPVAL                         R18 2
      222 GETTABLEKS                       R18 R18 K75 ["Ref"]
      224 GETTABLEKS                       R19 R0 K76 ["scrollRef"]
      226 SETTABLE                         R19 R17 R18
      227 DUPTABLE                         R18 K78 [{"Layout", "Content"}]
      228 GETUPVAL                         R19 2
      229 GETTABLEKS                       R19 R19 K11 ["createElement"]
      231 LOADK                            R20 K31 ["UIListLayout"]
      232 NEWTABLE                         R21 8 0
      234 GETIMPORT                        R22 K80 [Enum.HorizontalAlignment.Center]
      236 SETTABLEKS                       R22 R21 K32 ["HorizontalAlignment"]
      238 GETIMPORT                        R22 K40 [Enum.SortOrder.LayoutOrder]
      240 SETTABLEKS                       R22 R21 K33 ["SortOrder"]
      242 GETIMPORT                        R22 K42 [Enum.VerticalAlignment.Top]
      244 SETTABLEKS                       R22 R21 K34 ["VerticalAlignment"]
      246 GETUPVAL                         R22 2
      247 GETTABLEKS                       R22 R22 K81 ["Change"]
      249 GETTABLEKS                       R22 R22 K82 ["AbsoluteContentSize"]
      251 GETTABLEKS                       R23 R0 K83 ["resizeScrollingFrameCanvas"]
      253 SETTABLE                         R23 R21 R22
      254 GETUPVAL                         R22 2
      255 GETTABLEKS                       R22 R22 K75 ["Ref"]
      257 GETTABLEKS                       R23 R0 K84 ["scrollLayoutRef"]
      259 SETTABLE                         R23 R21 R22
      260 CALL                             R19 2 1
      261 SETTABLEKS                       R19 R18 K19 ["Layout"]
      263 GETUPVAL                         R19 2
      264 GETTABLEKS                       R19 R19 K11 ["createElement"]
      266 GETUPVAL                         R20 3
      267 DUPTABLE                         R21 K86 [{["BackgroundTransparency"] = 1, ["contentPadding"], ["width"]}]
      268 GETIMPORT                        R22 K30 [UDim.new]
      270 LOADN                            R23 0
      271 LOADN                            R24 20
      272 CALL                             R22 2 1
      273 SETTABLEKS                       R22 R21 K85 ["contentPadding"]
      275 GETIMPORT                        R22 K30 [UDim.new]
      277 LOADN                            R23 1
      278 LOADN                            R24 0
      279 CALL                             R22 2 1
      280 SETTABLEKS                       R22 R21 K46 ["width"]
      282 DUPTABLE                         R22 K91 [{"HttpRequestPermissionContainer", "ScriptInjectionPermissionContainer", "FileAccessPermissionContainer", "AssetCreateUpdatePermissionContainer"}]
      283 GETIMPORT                        R23 K93 [next]
      285 MOVE                             R24 R5
      286 CALL                             R23 1 1
      287 JUMPIFNOT                        R23 ; [+22]
      288 GETUPVAL                         R23 2
      289 GETTABLEKS                       R23 R23 K11 ["createElement"]
      291 GETUPVAL                         R24 5
      292 DUPTABLE                         R25 K98 [{["LayoutOrder"] = 3, ["renderContent"], ["theme"], ["title"]}]
      293 NEWCLOSURE                       R26 P0
      294 CAPTURE                          UPVAL U2
      295 CAPTURE                          UPVAL U6
      296 CAPTURE                          VAL R1
      297 CAPTURE                          VAL R5
      298 SETTABLEKS                       R26 R25 K95 ["renderContent"]
      300 SETTABLEKS                       R9 R25 K96 ["theme"]
      302 LOADK                            R28 K99 ["Details"]
      303 LOADK                            R29 K100 ["HttpRequests"]
      304 NAMECALL                         R26 R3 K101 ["getText"]
      306 CALL                             R26 3 1
      307 SETTABLEKS                       R26 R25 K97 ["title"]
      309 CALL                             R23 2 1
      310 SETTABLEKS                       R23 R22 K87 ["HttpRequestPermissionContainer"]
      312 GETIMPORT                        R23 K93 [next]
      314 MOVE                             R24 R6
      315 CALL                             R23 1 1
      316 JUMPIFNOT                        R23 ; [+22]
      317 GETUPVAL                         R23 2
      318 GETTABLEKS                       R23 R23 K11 ["createElement"]
      320 GETUPVAL                         R24 5
      321 DUPTABLE                         R25 K103 [{["LayoutOrder"] = 4, ["renderContent"], ["theme"], ["title"]}]
      322 NEWCLOSURE                       R26 P1
      323 CAPTURE                          UPVAL U2
      324 CAPTURE                          UPVAL U7
      325 CAPTURE                          VAL R1
      326 CAPTURE                          VAL R6
      327 SETTABLEKS                       R26 R25 K95 ["renderContent"]
      329 SETTABLEKS                       R9 R25 K96 ["theme"]
      331 LOADK                            R28 K99 ["Details"]
      332 LOADK                            R29 K104 ["ScriptInjection"]
      333 NAMECALL                         R26 R3 K101 ["getText"]
      335 CALL                             R26 3 1
      336 SETTABLEKS                       R26 R25 K97 ["title"]
      338 CALL                             R23 2 1
      339 SETTABLEKS                       R23 R22 K88 ["ScriptInjectionPermissionContainer"]
      341 GETUPVAL                         R23 0
      342 JUMPIFNOT                        R23 ; [+27]
      343 GETIMPORT                        R23 K93 [next]
      345 MOVE                             R24 R4
      346 CALL                             R23 1 1
      347 JUMPIFNOT                        R23 ; [+22]
      348 GETUPVAL                         R23 2
      349 GETTABLEKS                       R23 R23 K11 ["createElement"]
      351 GETUPVAL                         R24 5
      352 DUPTABLE                         R25 K106 [{["LayoutOrder"] = 5, ["renderContent"], ["theme"], ["title"]}]
      353 NEWCLOSURE                       R26 P2
      354 CAPTURE                          UPVAL U2
      355 CAPTURE                          UPVAL U8
      356 CAPTURE                          VAL R1
      357 CAPTURE                          VAL R4
      358 SETTABLEKS                       R26 R25 K95 ["renderContent"]
      360 SETTABLEKS                       R9 R25 K96 ["theme"]
      362 LOADK                            R28 K99 ["Details"]
      363 LOADK                            R29 K107 ["FileAccess"]
      364 NAMECALL                         R26 R3 K101 ["getText"]
      366 CALL                             R26 3 1
      367 SETTABLEKS                       R26 R25 K97 ["title"]
      369 CALL                             R23 2 1
      370 SETTABLEKS                       R23 R22 K89 ["FileAccessPermissionContainer"]
      372 GETUPVAL                         R23 9
      373 CALL                             R23 0 1
      374 JUMPIFNOT                        R23 ; [+28]
      375 GETIMPORT                        R23 K93 [next]
      377 MOVE                             R24 R7
      378 CALL                             R23 1 1
      379 JUMPIFNOT                        R23 ; [+23]
      380 GETUPVAL                         R23 2
      381 GETTABLEKS                       R23 R23 K11 ["createElement"]
      383 GETUPVAL                         R24 5
      384 DUPTABLE                         R25 K109 [{["LayoutOrder"] = 6, ["renderContent"], ["theme"], ["title"]}]
      385 NEWCLOSURE                       R26 P3
      386 CAPTURE                          UPVAL U2
      387 CAPTURE                          UPVAL U7
      388 CAPTURE                          VAL R1
      389 CAPTURE                          VAL R7
      390 CAPTURE                          VAL R3
      391 SETTABLEKS                       R26 R25 K95 ["renderContent"]
      393 SETTABLEKS                       R9 R25 K96 ["theme"]
      395 LOADK                            R28 K99 ["Details"]
      396 LOADK                            R29 K110 ["AssetCreateUpdate"]
      397 NAMECALL                         R26 R3 K101 ["getText"]
      399 CALL                             R26 3 1
      400 SETTABLEKS                       R26 R25 K97 ["title"]
      402 CALL                             R23 2 1
      403 SETTABLEKS                       R23 R22 K90 ["AssetCreateUpdatePermissionContainer"]
      405 CALL                             R19 3 1
      406 SETTABLEKS                       R19 R18 K77 ["Content"]
      408 CALL                             R15 3 1
      409 SETTABLEKS                       R15 R14 K21 ["ScrollingFrame"]
      411 CALL                             R11 3 -1
      412 RETURN                           R11 -1

PROTO_8:
        0 GETTABLEKS                       R2 R0 K0 ["Management"]
        2 GETTABLEKS                       R2 R2 K1 ["plugins"]
        4 GETTABLEKS                       R4 R0 K2 ["PluginPermissions"]
        6 GETTABLEKS                       R5 R1 K3 ["assetId"]
        8 GETTABLE                         R3 R4 R5
        9 JUMPIFNOT                        R2 ; [+4]
       10 GETTABLEKS                       R5 R1 K3 ["assetId"]
       12 GETTABLE                         R4 R2 R5
       13 JUMPIF                           R4 ; [+1]
       14 LOADNIL                          R4
       15 NEWTABLE                         R5 0 0
       17 GETUPVAL                         R6 0
       18 JUMPIFNOT                        R6 ; [+28]
       19 GETTABLEKS                       R6 R1 K4 ["pluginId"]
       21 JUMPIFNOT                        R6 ; [+25]
       22 GETTABLEKS                       R6 R0 K0 ["Management"]
       24 GETTABLEKS                       R6 R6 K5 ["localPlugins"]
       26 MOVE                             R7 R6
       27 JUMPIFNOT                        R7 ; [+3]
       28 GETTABLEKS                       R8 R1 K4 ["pluginId"]
       30 GETTABLE                         R7 R6 R8
       31 MOVE                             R4 R7
       32 JUMPIF                           R4 ; [+14]
       33 DUPTABLE                         R7 K9 [{["pluginId"], ["name"], ["description"] = ""}]
       34 GETTABLEKS                       R8 R1 K4 ["pluginId"]
       36 SETTABLEKS                       R8 R7 K4 ["pluginId"]
       38 GETUPVAL                         R8 1
       39 GETTABLEKS                       R8 R8 K10 ["getName"]
       41 GETTABLEKS                       R9 R1 K4 ["pluginId"]
       43 CALL                             R8 1 1
       44 SETTABLEKS                       R8 R7 K6 ["name"]
       46 MOVE                             R4 R7
       47 GETUPVAL                         R6 0
       48 JUMPIFNOT                        R6 ; [+15]
       49 GETTABLEKS                       R6 R1 K4 ["pluginId"]
       51 JUMPIF                           R6 ; [+2]
       52 GETTABLEKS                       R6 R1 K3 ["assetId"]
       54 GETTABLEKS                       R8 R0 K11 ["FileAccessGrants"]
       56 JUMPIFNOT                        R8 ; [+4]
       57 GETTABLEKS                       R8 R0 K11 ["FileAccessGrants"]
       59 GETTABLE                         R7 R8 R6
       60 JUMPIF                           R7 ; [+2]
       61 NEWTABLE                         R7 0 0
       63 MOVE                             R5 R7
       64 DUPTABLE                         R6 K17 [{"fileAccessGrants", "pluginData", "httpPermissions", "scriptInjectionPermissions", "assetCreateUpdatePermissions"}]
       65 SETTABLEKS                       R5 R6 K12 ["fileAccessGrants"]
       67 SETTABLEKS                       R4 R6 K13 ["pluginData"]
       69 JUMPIFNOT                        R3 ; [+3]
       70 GETTABLEKS                       R7 R3 K14 ["httpPermissions"]
       72 JUMPIF                           R7 ; [+2]
       73 NEWTABLE                         R7 0 0
       75 SETTABLEKS                       R7 R6 K14 ["httpPermissions"]
       77 JUMPIFNOT                        R3 ; [+3]
       78 GETTABLEKS                       R7 R3 K15 ["scriptInjectionPermissions"]
       80 JUMPIF                           R7 ; [+2]
       81 NEWTABLE                         R7 0 0
       83 SETTABLEKS                       R7 R6 K15 ["scriptInjectionPermissions"]
       85 JUMPIFNOT                        R3 ; [+3]
       86 GETTABLEKS                       R7 R3 K16 ["assetCreateUpdatePermissions"]
       88 JUMPIF                           R7 ; [+2]
       89 NEWTABLE                         R7 0 0
       91 SETTABLEKS                       R7 R6 K16 ["assetCreateUpdatePermissions"]
       93 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K1 [script]
       13 LOADK                            R3 K3 ["PluginManagement"]
       14 NAMECALL                         R1 R1 K4 ["FindFirstAncestor"]
       16 CALL                             R1 2 1
       17 GETIMPORT                        R2 K6 [require]
       19 GETTABLEKS                       R3 R0 K7 ["Packages"]
       21 GETTABLEKS                       R3 R3 K8 ["Roact"]
       23 CALL                             R2 1 1
       24 GETIMPORT                        R3 K6 [require]
       26 GETTABLEKS                       R4 R0 K7 ["Packages"]
       28 GETTABLEKS                       R4 R4 K9 ["RoactRodux"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K6 [require]
       33 GETTABLEKS                       R5 R0 K7 ["Packages"]
       35 GETTABLEKS                       R5 R5 K10 ["FitFrame"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K6 [require]
       40 GETTABLEKS                       R6 R0 K11 ["Src"]
       42 GETTABLEKS                       R6 R6 K12 ["Util"]
       44 GETTABLEKS                       R6 R6 K13 ["Constants"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K6 [require]
       49 GETTABLEKS                       R7 R1 K11 ["Src"]
       51 GETTABLEKS                       R7 R7 K14 ["Flags"]
       53 GETTABLEKS                       R7 R7 K15 ["getFFlagVirtualFileSystem"]
       55 CALL                             R6 1 1
       56 GETIMPORT                        R7 K6 [require]
       58 GETTABLEKS                       R8 R0 K11 ["Src"]
       60 GETTABLEKS                       R8 R8 K14 ["Flags"]
       62 GETTABLEKS                       R8 R8 K16 ["getFFlagEnableCreateAssetAsyncPluginPermissions"]
       64 CALL                             R7 1 1
       65 GETIMPORT                        R8 K6 [require]
       67 GETTABLEKS                       R9 R0 K11 ["Src"]
       69 GETTABLEKS                       R9 R9 K17 ["Components"]
       71 GETTABLEKS                       R9 R9 K18 ["PluginDetails"]
       73 GETTABLEKS                       R9 R9 K19 ["DetailsTopBar"]
       75 CALL                             R8 1 1
       76 GETIMPORT                        R9 K6 [require]
       78 GETTABLEKS                       R10 R0 K11 ["Src"]
       80 GETTABLEKS                       R10 R10 K17 ["Components"]
       82 GETTABLEKS                       R10 R10 K18 ["PluginDetails"]
       84 GETTABLEKS                       R10 R10 K20 ["HttpRequestHolder"]
       86 CALL                             R9 1 1
       87 GETIMPORT                        R10 K6 [require]
       89 GETTABLEKS                       R11 R0 K11 ["Src"]
       91 GETTABLEKS                       R11 R11 K17 ["Components"]
       93 GETTABLEKS                       R11 R11 K18 ["PluginDetails"]
       95 GETTABLEKS                       R11 R11 K21 ["ScriptInjectionHolder"]
       97 CALL                             R10 1 1
       98 GETIMPORT                        R11 K6 [require]
      100 GETTABLEKS                       R12 R0 K11 ["Src"]
      102 GETTABLEKS                       R12 R12 K17 ["Components"]
      104 GETTABLEKS                       R12 R12 K18 ["PluginDetails"]
      106 GETTABLEKS                       R12 R12 K22 ["ListItem"]
      108 CALL                             R11 1 1
      109 GETIMPORT                        R12 K6 [require]
      111 GETTABLEKS                       R13 R0 K7 ["Packages"]
      113 GETTABLEKS                       R13 R13 K23 ["Framework"]
      115 CALL                             R12 1 1
      116 GETTABLEKS                       R12 R12 K24 ["ContextServices"]
      118 GETTABLEKS                       R13 R12 K25 ["withContext"]
      120 GETTABLEKS                       R14 R4 K26 ["FitFrameVertical"]
      122 GETTABLEKS                       R15 R2 K27 ["Component"]
      124 LOADK                            R17 K28 ["PluginDetailsView"]
      125 NAMECALL                         R15 R15 K29 ["extend"]
      127 CALL                             R15 2 1
      128 MOVE                             R16 R6
      129 CALL                             R16 0 1
      130 JUMPIFNOT                        R16 ; [+10]
      131 GETIMPORT                        R17 K6 [require]
      133 GETTABLEKS                       R18 R0 K11 ["Src"]
      135 GETTABLEKS                       R18 R18 K12 ["Util"]
      137 GETTABLEKS                       R18 R18 K30 ["getLocalPluginPath"]
      139 CALL                             R17 1 1
      140 JUMP                             ; [+1]
      141 LOADNIL                          R17
      142 JUMPIFNOT                        R16 ; [+12]
      143 GETIMPORT                        R18 K6 [require]
      145 GETTABLEKS                       R19 R0 K11 ["Src"]
      147 GETTABLEKS                       R19 R19 K17 ["Components"]
      149 GETTABLEKS                       R19 R19 K18 ["PluginDetails"]
      151 GETTABLEKS                       R19 R19 K31 ["FileAccessHolder"]
      153 CALL                             R18 1 1
      154 JUMP                             ; [+1]
      155 LOADNIL                          R18
      156 DUPTABLE                         R19 K33 [{"Size"}]
      157 GETIMPORT                        R20 K36 [UDim2.fromScale]
      159 LOADN                            R21 1
      160 LOADN                            R22 1
      161 CALL                             R20 2 1
      162 SETTABLEKS                       R20 R19 K32 ["Size"]
      164 SETTABLEKS                       R19 R15 K37 ["defaultProps"]
      166 DUPCLOSURE                       R19 K38 [PROTO_1]
      167 CAPTURE                          VAL R2
      168 SETTABLEKS                       R19 R15 K39 ["init"]
      170 DUPCLOSURE                       R19 K40 [PROTO_2]
      171 SETTABLEKS                       R19 R15 K41 ["didMount"]
      173 DUPCLOSURE                       R19 K42 [PROTO_7]
      174 CAPTURE                          VAL R16
      175 CAPTURE                          VAL R5
      176 CAPTURE                          VAL R2
      177 CAPTURE                          VAL R14
      178 CAPTURE                          VAL R8
      179 CAPTURE                          VAL R11
      180 CAPTURE                          VAL R9
      181 CAPTURE                          VAL R10
      182 CAPTURE                          VAL R18
      183 CAPTURE                          VAL R7
      184 SETTABLEKS                       R19 R15 K43 ["render"]
      186 MOVE                             R19 R13
      187 DUPTABLE                         R20 K46 [{"Localization", "Stylizer"}]
      188 GETTABLEKS                       R21 R12 K44 ["Localization"]
      190 SETTABLEKS                       R21 R20 K44 ["Localization"]
      192 GETTABLEKS                       R21 R12 K45 ["Stylizer"]
      194 SETTABLEKS                       R21 R20 K45 ["Stylizer"]
      196 CALL                             R19 1 1
      197 MOVE                             R20 R15
      198 CALL                             R19 1 1
      199 MOVE                             R15 R19
      200 DUPCLOSURE                       R19 K47 [PROTO_8]
      201 CAPTURE                          VAL R16
      202 CAPTURE                          VAL R17
      203 GETTABLEKS                       R20 R3 K48 ["connect"]
      205 MOVE                             R21 R19
      206 LOADNIL                          R22
      207 CALL                             R20 2 1
      208 MOVE                             R21 R15
      209 CALL                             R20 1 -1
      210 RETURN                           R20 -1
