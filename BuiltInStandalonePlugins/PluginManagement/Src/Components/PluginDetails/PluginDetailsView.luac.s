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
       31 GETTABLEKS                       R7 R7 K7 ["pluginData"]
       33 GETTABLEKS                       R8 R0 K0 ["props"]
       35 GETTABLEKS                       R8 R8 K8 ["Stylizer"]
       37 LOADN                            R10 40
       38 GETUPVAL                         R11 1
       39 GETTABLEKS                       R11 R11 K9 ["DETAILS_THUMBNAIL_SIZE"]
       41 ADD                              R9 R10 R11
       42 GETUPVAL                         R10 2
       43 GETTABLEKS                       R10 R10 K10 ["createElement"]
       45 LOADK                            R11 K11 ["Frame"]
       46 DUPTABLE                         R12 K15 [{["BackgroundColor3"], ["BorderSizePixel"] = 0, ["Size"]}]
       47 GETTABLEKS                       R13 R8 K16 ["BackgroundColor"]
       49 SETTABLEKS                       R13 R12 K12 ["BackgroundColor3"]
       51 SETTABLEKS                       R2 R12 K2 ["Size"]
       53 DUPTABLE                         R13 K21 [{"Padding", "Layout", "PlugnEntryContainer", "ScrollingFrame"}]
       54 GETUPVAL                         R14 2
       55 GETTABLEKS                       R14 R14 K10 ["createElement"]
       57 LOADK                            R15 K22 ["UIPadding"]
       58 DUPTABLE                         R16 K26 [{"PaddingBottom", "PaddingLeft", "PaddingRight"}]
       59 GETIMPORT                        R17 K29 [UDim.new]
       61 LOADN                            R18 0
       62 LOADN                            R19 40
       63 CALL                             R17 2 1
       64 SETTABLEKS                       R17 R16 K23 ["PaddingBottom"]
       66 GETIMPORT                        R17 K29 [UDim.new]
       68 LOADN                            R18 0
       69 LOADN                            R19 40
       70 CALL                             R17 2 1
       71 SETTABLEKS                       R17 R16 K24 ["PaddingLeft"]
       73 GETIMPORT                        R17 K29 [UDim.new]
       75 LOADN                            R18 0
       76 LOADN                            R19 40
       77 CALL                             R17 2 1
       78 SETTABLEKS                       R17 R16 K25 ["PaddingRight"]
       80 CALL                             R14 2 1
       81 SETTABLEKS                       R14 R13 K17 ["Padding"]
       83 GETUPVAL                         R14 2
       84 GETTABLEKS                       R14 R14 K10 ["createElement"]
       86 LOADK                            R15 K30 ["UIListLayout"]
       87 DUPTABLE                         R16 K34 [{"HorizontalAlignment", "Padding", "SortOrder", "VerticalAlignment"}]
       88 GETIMPORT                        R17 K37 [Enum.HorizontalAlignment.Left]
       90 SETTABLEKS                       R17 R16 K31 ["HorizontalAlignment"]
       92 GETIMPORT                        R17 K29 [UDim.new]
       94 LOADN                            R18 0
       95 LOADN                            R19 20
       96 CALL                             R17 2 1
       97 SETTABLEKS                       R17 R16 K17 ["Padding"]
       99 GETIMPORT                        R17 K39 [Enum.SortOrder.LayoutOrder]
      101 SETTABLEKS                       R17 R16 K32 ["SortOrder"]
      103 GETIMPORT                        R17 K41 [Enum.VerticalAlignment.Top]
      105 SETTABLEKS                       R17 R16 K33 ["VerticalAlignment"]
      107 CALL                             R14 2 1
      108 SETTABLEKS                       R14 R13 K18 ["Layout"]
      110 GETUPVAL                         R14 2
      111 GETTABLEKS                       R14 R14 K10 ["createElement"]
      113 GETUPVAL                         R15 3
      114 DUPTABLE                         R16 K46 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["width"]}]
      115 GETIMPORT                        R17 K29 [UDim.new]
      117 LOADN                            R18 1
      118 LOADN                            R19 0
      119 CALL                             R17 2 1
      120 SETTABLEKS                       R17 R16 K45 ["width"]
      122 DUPTABLE                         R17 K49 [{"DetailsTopBar", "Border"}]
      123 GETUPVAL                         R18 2
      124 GETTABLEKS                       R18 R18 K10 ["createElement"]
      126 GETUPVAL                         R19 4
      127 DUPTABLE                         R20 K51 [{["assetId"], ["name"], ["LayoutOrder"] = 1}]
      128 SETTABLEKS                       R1 R20 K1 ["assetId"]
      130 GETTABLEKS                       R21 R7 K50 ["name"]
      132 SETTABLEKS                       R21 R20 K50 ["name"]
      134 CALL                             R18 2 1
      135 SETTABLEKS                       R18 R17 K47 ["DetailsTopBar"]
      137 GETUPVAL                         R18 2
      138 GETTABLEKS                       R18 R18 K10 ["createElement"]
      140 LOADK                            R19 K11 ["Frame"]
      141 DUPTABLE                         R20 K52 [{["LayoutOrder"] = 2, ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["Size"]}]
      142 GETTABLEKS                       R21 R8 K53 ["BorderColor"]
      144 SETTABLEKS                       R21 R20 K12 ["BackgroundColor3"]
      146 GETIMPORT                        R21 K55 [UDim2.new]
      148 LOADN                            R22 1
      149 LOADN                            R23 0
      150 LOADN                            R24 0
      151 LOADN                            R25 1
      152 CALL                             R21 4 1
      153 SETTABLEKS                       R21 R20 K2 ["Size"]
      155 CALL                             R18 2 1
      156 SETTABLEKS                       R18 R17 K48 ["Border"]
      158 CALL                             R14 3 1
      159 SETTABLEKS                       R14 R13 K19 ["PlugnEntryContainer"]
      161 GETUPVAL                         R14 2
      162 GETTABLEKS                       R14 R14 K10 ["createElement"]
      164 LOADK                            R15 K20 ["ScrollingFrame"]
      165 NEWTABLE                         R16 16 0
      167 LOADN                            R17 1
      168 SETTABLEKS                       R17 R16 K42 ["BackgroundTransparency"]
      170 LOADN                            R17 3
      171 SETTABLEKS                       R17 R16 K38 ["LayoutOrder"]
      173 GETIMPORT                        R17 K57 [UDim2.fromScale]
      175 LOADN                            R18 1
      176 LOADN                            R19 0
      177 CALL                             R17 2 1
      178 SETTABLEKS                       R17 R16 K58 ["CanvasSize"]
      180 GETIMPORT                        R17 K60 [UDim2.fromOffset]
      182 LOADN                            R18 200
      183 LOADN                            R19 0
      184 CALL                             R17 2 1
      185 SETTABLEKS                       R17 R16 K61 ["Position"]
      187 LOADK                            R17 K62 ["rbxasset://textures/StudioToolbox/ScrollBarTop.png"]
      188 SETTABLEKS                       R17 R16 K63 ["TopImage"]
      190 LOADK                            R17 K64 ["rbxasset://textures/StudioToolbox/ScrollBarMiddle.png"]
      191 SETTABLEKS                       R17 R16 K65 ["MidImage"]
      193 LOADK                            R17 K66 ["rbxasset://textures/StudioToolbox/ScrollBarBottom.png"]
      194 SETTABLEKS                       R17 R16 K67 ["BottomImage"]
      196 GETTABLEKS                       R17 R8 K68 ["ScrollbarColor"]
      198 SETTABLEKS                       R17 R16 K69 ["ScrollBarImageColor3"]
      200 GETTABLEKS                       R17 R8 K70 ["ScrollbarSize"]
      202 SETTABLEKS                       R17 R16 K71 ["ScrollBarThickness"]
      204 GETTABLEKS                       R17 R8 K72 ["ScrollbarTransparency"]
      206 SETTABLEKS                       R17 R16 K73 ["ScrollBarImageTransparency"]
      208 GETIMPORT                        R17 K55 [UDim2.new]
      210 LOADN                            R18 1
      211 LOADN                            R19 0
      212 LOADN                            R20 1
      213 MINUS                            R21 R9
      214 CALL                             R17 4 1
      215 SETTABLEKS                       R17 R16 K2 ["Size"]
      217 GETUPVAL                         R17 2
      218 GETTABLEKS                       R17 R17 K74 ["Ref"]
      220 GETTABLEKS                       R18 R0 K75 ["scrollRef"]
      222 SETTABLE                         R18 R16 R17
      223 DUPTABLE                         R17 K77 [{"Layout", "Content"}]
      224 GETUPVAL                         R18 2
      225 GETTABLEKS                       R18 R18 K10 ["createElement"]
      227 LOADK                            R19 K30 ["UIListLayout"]
      228 NEWTABLE                         R20 8 0
      230 GETIMPORT                        R21 K79 [Enum.HorizontalAlignment.Center]
      232 SETTABLEKS                       R21 R20 K31 ["HorizontalAlignment"]
      234 GETIMPORT                        R21 K39 [Enum.SortOrder.LayoutOrder]
      236 SETTABLEKS                       R21 R20 K32 ["SortOrder"]
      238 GETIMPORT                        R21 K41 [Enum.VerticalAlignment.Top]
      240 SETTABLEKS                       R21 R20 K33 ["VerticalAlignment"]
      242 GETUPVAL                         R21 2
      243 GETTABLEKS                       R21 R21 K80 ["Change"]
      245 GETTABLEKS                       R21 R21 K81 ["AbsoluteContentSize"]
      247 GETTABLEKS                       R22 R0 K82 ["resizeScrollingFrameCanvas"]
      249 SETTABLE                         R22 R20 R21
      250 GETUPVAL                         R21 2
      251 GETTABLEKS                       R21 R21 K74 ["Ref"]
      253 GETTABLEKS                       R22 R0 K83 ["scrollLayoutRef"]
      255 SETTABLE                         R22 R20 R21
      256 CALL                             R18 2 1
      257 SETTABLEKS                       R18 R17 K18 ["Layout"]
      259 GETUPVAL                         R18 2
      260 GETTABLEKS                       R18 R18 K10 ["createElement"]
      262 GETUPVAL                         R19 3
      263 DUPTABLE                         R20 K85 [{["BackgroundTransparency"] = 1, ["contentPadding"], ["width"]}]
      264 GETIMPORT                        R21 K29 [UDim.new]
      266 LOADN                            R22 0
      267 LOADN                            R23 20
      268 CALL                             R21 2 1
      269 SETTABLEKS                       R21 R20 K84 ["contentPadding"]
      271 GETIMPORT                        R21 K29 [UDim.new]
      273 LOADN                            R22 1
      274 LOADN                            R23 0
      275 CALL                             R21 2 1
      276 SETTABLEKS                       R21 R20 K45 ["width"]
      278 DUPTABLE                         R21 K89 [{"HttpRequestPermissionContainer", "ScriptInjectionPermissionContainer", "FileAccessPermissionContainer"}]
      279 GETIMPORT                        R22 K91 [next]
      281 MOVE                             R23 R5
      282 CALL                             R22 1 1
      283 JUMPIFNOT                        R22 ; [+22]
      284 GETUPVAL                         R22 2
      285 GETTABLEKS                       R22 R22 K10 ["createElement"]
      287 GETUPVAL                         R23 5
      288 DUPTABLE                         R24 K96 [{["LayoutOrder"] = 3, ["renderContent"], ["theme"], ["title"]}]
      289 NEWCLOSURE                       R25 P0
      290 CAPTURE                          UPVAL U2
      291 CAPTURE                          UPVAL U6
      292 CAPTURE                          VAL R1
      293 CAPTURE                          VAL R5
      294 SETTABLEKS                       R25 R24 K93 ["renderContent"]
      296 SETTABLEKS                       R8 R24 K94 ["theme"]
      298 LOADK                            R27 K97 ["Details"]
      299 LOADK                            R28 K98 ["HttpRequests"]
      300 NAMECALL                         R25 R3 K99 ["getText"]
      302 CALL                             R25 3 1
      303 SETTABLEKS                       R25 R24 K95 ["title"]
      305 CALL                             R22 2 1
      306 SETTABLEKS                       R22 R21 K86 ["HttpRequestPermissionContainer"]
      308 GETIMPORT                        R22 K91 [next]
      310 MOVE                             R23 R6
      311 CALL                             R22 1 1
      312 JUMPIFNOT                        R22 ; [+22]
      313 GETUPVAL                         R22 2
      314 GETTABLEKS                       R22 R22 K10 ["createElement"]
      316 GETUPVAL                         R23 5
      317 DUPTABLE                         R24 K101 [{["LayoutOrder"] = 4, ["renderContent"], ["theme"], ["title"]}]
      318 NEWCLOSURE                       R25 P1
      319 CAPTURE                          UPVAL U2
      320 CAPTURE                          UPVAL U7
      321 CAPTURE                          VAL R1
      322 CAPTURE                          VAL R6
      323 SETTABLEKS                       R25 R24 K93 ["renderContent"]
      325 SETTABLEKS                       R8 R24 K94 ["theme"]
      327 LOADK                            R27 K97 ["Details"]
      328 LOADK                            R28 K102 ["ScriptInjection"]
      329 NAMECALL                         R25 R3 K99 ["getText"]
      331 CALL                             R25 3 1
      332 SETTABLEKS                       R25 R24 K95 ["title"]
      334 CALL                             R22 2 1
      335 SETTABLEKS                       R22 R21 K87 ["ScriptInjectionPermissionContainer"]
      337 GETUPVAL                         R22 0
      338 JUMPIFNOT                        R22 ; [+27]
      339 GETIMPORT                        R22 K91 [next]
      341 MOVE                             R23 R4
      342 CALL                             R22 1 1
      343 JUMPIFNOT                        R22 ; [+22]
      344 GETUPVAL                         R22 2
      345 GETTABLEKS                       R22 R22 K10 ["createElement"]
      347 GETUPVAL                         R23 5
      348 DUPTABLE                         R24 K104 [{["LayoutOrder"] = 5, ["renderContent"], ["theme"], ["title"]}]
      349 NEWCLOSURE                       R25 P2
      350 CAPTURE                          UPVAL U2
      351 CAPTURE                          UPVAL U8
      352 CAPTURE                          VAL R1
      353 CAPTURE                          VAL R4
      354 SETTABLEKS                       R25 R24 K93 ["renderContent"]
      356 SETTABLEKS                       R8 R24 K94 ["theme"]
      358 LOADK                            R27 K97 ["Details"]
      359 LOADK                            R28 K105 ["FileAccess"]
      360 NAMECALL                         R25 R3 K99 ["getText"]
      362 CALL                             R25 3 1
      363 SETTABLEKS                       R25 R24 K95 ["title"]
      365 CALL                             R22 2 1
      366 SETTABLEKS                       R22 R21 K88 ["FileAccessPermissionContainer"]
      368 CALL                             R18 3 1
      369 SETTABLEKS                       R18 R17 K76 ["Content"]
      371 CALL                             R14 3 1
      372 SETTABLEKS                       R14 R13 K20 ["ScrollingFrame"]
      374 CALL                             R10 3 -1
      375 RETURN                           R10 -1

PROTO_7:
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
       64 DUPTABLE                         R6 K16 [{"fileAccessGrants", "pluginData", "httpPermissions", "scriptInjectionPermissions"}]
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
       85 RETURN                           R6 1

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
       60 GETTABLEKS                       R8 R8 K16 ["Components"]
       62 GETTABLEKS                       R8 R8 K17 ["PluginDetails"]
       64 GETTABLEKS                       R8 R8 K18 ["DetailsTopBar"]
       66 CALL                             R7 1 1
       67 GETIMPORT                        R8 K6 [require]
       69 GETTABLEKS                       R9 R0 K11 ["Src"]
       71 GETTABLEKS                       R9 R9 K16 ["Components"]
       73 GETTABLEKS                       R9 R9 K17 ["PluginDetails"]
       75 GETTABLEKS                       R9 R9 K19 ["HttpRequestHolder"]
       77 CALL                             R8 1 1
       78 GETIMPORT                        R9 K6 [require]
       80 GETTABLEKS                       R10 R0 K11 ["Src"]
       82 GETTABLEKS                       R10 R10 K16 ["Components"]
       84 GETTABLEKS                       R10 R10 K17 ["PluginDetails"]
       86 GETTABLEKS                       R10 R10 K20 ["ScriptInjectionHolder"]
       88 CALL                             R9 1 1
       89 GETIMPORT                        R10 K6 [require]
       91 GETTABLEKS                       R11 R0 K11 ["Src"]
       93 GETTABLEKS                       R11 R11 K16 ["Components"]
       95 GETTABLEKS                       R11 R11 K17 ["PluginDetails"]
       97 GETTABLEKS                       R11 R11 K21 ["ListItem"]
       99 CALL                             R10 1 1
      100 GETIMPORT                        R11 K6 [require]
      102 GETTABLEKS                       R12 R0 K7 ["Packages"]
      104 GETTABLEKS                       R12 R12 K22 ["Framework"]
      106 CALL                             R11 1 1
      107 GETTABLEKS                       R11 R11 K23 ["ContextServices"]
      109 GETTABLEKS                       R12 R11 K24 ["withContext"]
      111 GETTABLEKS                       R13 R4 K25 ["FitFrameVertical"]
      113 GETTABLEKS                       R14 R2 K26 ["Component"]
      115 LOADK                            R16 K27 ["PluginDetailsView"]
      116 NAMECALL                         R14 R14 K28 ["extend"]
      118 CALL                             R14 2 1
      119 MOVE                             R15 R6
      120 CALL                             R15 0 1
      121 JUMPIFNOT                        R15 ; [+10]
      122 GETIMPORT                        R16 K6 [require]
      124 GETTABLEKS                       R17 R0 K11 ["Src"]
      126 GETTABLEKS                       R17 R17 K12 ["Util"]
      128 GETTABLEKS                       R17 R17 K29 ["getLocalPluginPath"]
      130 CALL                             R16 1 1
      131 JUMP                             ; [+1]
      132 LOADNIL                          R16
      133 JUMPIFNOT                        R15 ; [+12]
      134 GETIMPORT                        R17 K6 [require]
      136 GETTABLEKS                       R18 R0 K11 ["Src"]
      138 GETTABLEKS                       R18 R18 K16 ["Components"]
      140 GETTABLEKS                       R18 R18 K17 ["PluginDetails"]
      142 GETTABLEKS                       R18 R18 K30 ["FileAccessHolder"]
      144 CALL                             R17 1 1
      145 JUMP                             ; [+1]
      146 LOADNIL                          R17
      147 DUPTABLE                         R18 K32 [{"Size"}]
      148 GETIMPORT                        R19 K35 [UDim2.fromScale]
      150 LOADN                            R20 1
      151 LOADN                            R21 1
      152 CALL                             R19 2 1
      153 SETTABLEKS                       R19 R18 K31 ["Size"]
      155 SETTABLEKS                       R18 R14 K36 ["defaultProps"]
      157 DUPCLOSURE                       R18 K37 [PROTO_1]
      158 CAPTURE                          VAL R2
      159 SETTABLEKS                       R18 R14 K38 ["init"]
      161 DUPCLOSURE                       R18 K39 [PROTO_2]
      162 SETTABLEKS                       R18 R14 K40 ["didMount"]
      164 DUPCLOSURE                       R18 K41 [PROTO_6]
      165 CAPTURE                          VAL R15
      166 CAPTURE                          VAL R5
      167 CAPTURE                          VAL R2
      168 CAPTURE                          VAL R13
      169 CAPTURE                          VAL R7
      170 CAPTURE                          VAL R10
      171 CAPTURE                          VAL R8
      172 CAPTURE                          VAL R9
      173 CAPTURE                          VAL R17
      174 SETTABLEKS                       R18 R14 K42 ["render"]
      176 MOVE                             R18 R12
      177 DUPTABLE                         R19 K45 [{"Localization", "Stylizer"}]
      178 GETTABLEKS                       R20 R11 K43 ["Localization"]
      180 SETTABLEKS                       R20 R19 K43 ["Localization"]
      182 GETTABLEKS                       R20 R11 K44 ["Stylizer"]
      184 SETTABLEKS                       R20 R19 K44 ["Stylizer"]
      186 CALL                             R18 1 1
      187 MOVE                             R19 R14
      188 CALL                             R18 1 1
      189 MOVE                             R14 R18
      190 DUPCLOSURE                       R18 K46 [PROTO_7]
      191 CAPTURE                          VAL R15
      192 CAPTURE                          VAL R16
      193 GETTABLEKS                       R19 R3 K47 ["connect"]
      195 MOVE                             R20 R18
      196 LOADNIL                          R21
      197 CALL                             R19 2 1
      198 MOVE                             R20 R14
      199 CALL                             R19 1 -1
      200 RETURN                           R19 -1
