PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["pluginList"]
        5 JUMPIFNOT                        R0 ; [+26]
        6 GETIMPORT                        R0 K3 [pairs]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K0 ["props"]
       11 GETTABLEKS                       R1 R1 K1 ["pluginList"]
       13 CALL                             R0 1 3
       14 FORGPREP_NEXT                    R0
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K0 ["props"]
       18 GETTABLEKS                       R5 R5 K4 ["PluginManagementApi"]
       20 GETTABLEKS                       R7 R4 K5 ["assetId"]
       22 GETTABLEKS                       R8 R4 K6 ["latestVersion"]
       24 NAMECALL                         R5 R5 K7 ["IsPluginUpToDate"]
       26 CALL                             R5 3 1
       27 JUMPIF                           R5 ; [+2]
       28 LOADB                            R5 1
       29 RETURN                           R5 1
       30 FORGLOOP                         R0 2 ; [-16]
       32 LOADB                            R0 0
       33 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["PluginManagementApi"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["props"]
        8 GETTABLEKS                       R1 R1 K2 ["API"]
       10 NAMECALL                         R1 R1 K3 ["get"]
       12 CALL                             R1 1 1
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K0 ["props"]
       16 GETTABLEKS                       R2 R2 K4 ["dispatchRefreshPlugins"]
       18 MOVE                             R3 R2
       19 MOVE                             R4 R0
       20 MOVE                             R5 R1
       21 CALL                             R3 2 0
       22 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mounted"]
        3 JUMPIFNOT                        R0 ; [+9]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["refreshPlugins"]
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 0
        9 DUPTABLE                         R2 K4 [{["updating"] = False}]
       10 NAMECALL                         R0 R0 K5 ["setState"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["props"]
        8 GETTABLEKS                       R1 R0 K5 ["PluginManagementApi"]
       10 GETTABLEKS                       R2 R0 K6 ["Analytics"]
       12 LOADK                            R4 K7 ["TryUpdateAllPlugins"]
       13 NAMECALL                         R2 R2 K8 ["report"]
       15 CALL                             R2 2 0
       16 GETTABLEKS                       R2 R0 K9 ["UpdateAllPlugins"]
       18 MOVE                             R3 R1
       19 GETTABLEKS                       R4 R0 K6 ["Analytics"]
       21 CALL                             R2 2 0
       22 GETIMPORT                        R2 K11 [spawn]
       24 NEWCLOSURE                       R3 P0
       25 CAPTURE                          UPVAL U0
       26 CALL                             R2 1 0
       27 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["isPlaceOpen"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+8]
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["SHOW_TOOLBOX_PLUGINS_EVENT"]
        9 NAMECALL                         R0 R0 K2 ["Fire"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0
       13 GETIMPORT                        R0 K4 [warn]
       15 LOADK                            R1 K5 ["findPlugins not supported when no place is open"]
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 SETTABLEKS                       R1 R0 K0 ["tokens"]
        4 DUPTABLE                         R1 K3 [{["updating"] = False}]
        5 SETTABLEKS                       R1 R0 K4 ["state"]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["anyUpdateNeeded"]
       11 NEWCLOSURE                       R1 P1
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R1 R0 K6 ["refreshPlugins"]
       15 NEWCLOSURE                       R1 P2
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R1 R0 K7 ["updateAllPlugins"]
       19 NEWCLOSURE                       R1 P3
       20 CAPTURE                          VAL R0
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          UPVAL U1
       23 SETTABLEKS                       R1 R0 K8 ["findPlugins"]
       25 GETTABLEKS                       R1 R0 K9 ["props"]
       27 GETTABLEKS                       R1 R1 K10 ["PluginManagementApi"]
       29 GETTABLEKS                       R1 R1 K11 ["OnPluginInstalledFromToolbox"]
       31 GETTABLEKS                       R3 R0 K6 ["refreshPlugins"]
       33 NAMECALL                         R1 R1 K12 ["Connect"]
       35 CALL                             R1 2 1
       36 GETTABLEKS                       R3 R0 K0 ["tokens"]
       38 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       40 MOVE                             R4 R1
       41 GETIMPORT                        R2 K15 [table.insert]
       43 CALL                             R2 2 0
       44 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Plugin"]
        4 NAMECALL                         R1 R1 K2 ["get"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K3 ["MultipleDocumentInterfaceInstance"]
        9 GETTABLEKS                       R1 R1 K4 ["FocusedDataModelSession"]
       11 RETURN                           R1 1

PROTO_7:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["mounted"]
        3 GETTABLEKS                       R1 R0 K1 ["refreshPlugins"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_8:
        0 LOADB                            R1 0
        1 SETTABLEKS                       R1 R0 K0 ["mounted"]
        3 GETIMPORT                        R1 K2 [ipairs]
        5 GETTABLEKS                       R2 R0 K3 ["tokens"]
        7 CALL                             R1 1 3
        8 FORGPREP_INEXT                   R1
        9 NAMECALL                         R6 R5 K4 ["Disconnect"]
       11 CALL                             R6 1 0
       12 FORGLOOP                         R1 2 [inext] ; [-4]
       14 NEWTABLE                         R1 0 0
       16 SETTABLEKS                       R1 R0 K3 ["tokens"]
       18 RETURN                           R0 0

PROTO_9:
        0 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["localPluginList"]
        6 GETTABLEKS                       R4 R1 K3 ["pluginList"]
        8 GETTABLEKS                       R5 R2 K4 ["updating"]
       10 GETTABLEKS                       R6 R1 K5 ["Localization"]
       12 GETTABLEKS                       R7 R0 K0 ["props"]
       14 GETTABLEKS                       R7 R7 K6 ["Stylizer"]
       16 GETTABLEKS                       R8 R0 K7 ["anyUpdateNeeded"]
       18 CALL                             R8 0 1
       19 NOT                              R10 R8
       20 OR                               R9 R10 R5
       21 GETUPVAL                         R10 0
       22 CALL                             R10 0 1
       23 LOADB                            R11 1
       24 JUMPIFEQKNIL                     R4 ; [+7]
       26 MOVE                             R11 R10
       27 JUMPIFNOT                        R11 ; [+4]
       28 JUMPIFEQKNIL                     R3 ; [+2]
       30 LOADB                            R11 0 +1
       31 LOADB                            R11 1
       32 MOVE                             R12 R10
       33 JUMPIFNOT                        R12 ; [+11]
       34 LOADB                            R12 0
       35 JUMPIFEQKNIL                     R3 ; [+9]
       37 GETIMPORT                        R13 K9 [next]
       39 MOVE                             R14 R3
       40 CALL                             R13 1 1
       41 JUMPIFNOTEQKNIL                  R13 ; [+2]
       43 LOADB                            R12 0 +1
       44 LOADB                            R12 1
       45 NOT                              R13 R11
       46 JUMPIFNOT                        R13 ; [+8]
       47 LOADB                            R13 1
       48 GETIMPORT                        R14 K9 [next]
       50 MOVE                             R15 R4
       51 CALL                             R14 1 1
       52 JUMPIFNOTEQKNIL                  R14 ; [+2]
       54 MOVE                             R13 R12
       55 NOT                              R14 R13
       56 JUMPIFNOT                        R14 ; [+1]
       57 NOT                              R14 R11
       58 LOADNIL                          R15
       59 NAMECALL                         R16 R0 K10 ["isPlaceOpen"]
       61 CALL                             R16 1 1
       62 JUMPIFNOT                        R16 ; [+7]
       63 LOADK                            R19 K11 ["Main"]
       64 LOADK                            R20 K12 ["FindPluginsWithButtonMessage"]
       65 NAMECALL                         R17 R6 K13 ["getText"]
       67 CALL                             R17 3 1
       68 MOVE                             R15 R17
       69 JUMP                             ; [+6]
       70 LOADK                            R19 K11 ["Main"]
       71 LOADK                            R20 K14 ["FindPluginsMessage"]
       72 NAMECALL                         R17 R6 K13 ["getText"]
       74 CALL                             R17 3 1
       75 MOVE                             R15 R17
       76 GETUPVAL                         R17 1
       77 GETTABLEKS                       R17 R17 K15 ["createElement"]
       79 LOADK                            R18 K16 ["Frame"]
       80 DUPTABLE                         R19 K19 [{"Size", "BackgroundColor3"}]
       81 GETIMPORT                        R20 K22 [UDim2.fromScale]
       83 LOADN                            R21 1
       84 LOADN                            R22 1
       85 CALL                             R20 2 1
       86 SETTABLEKS                       R20 R19 K17 ["Size"]
       88 GETTABLEKS                       R20 R7 K23 ["BackgroundColor"]
       90 SETTABLEKS                       R20 R19 K18 ["BackgroundColor3"]
       92 DUPTABLE                         R20 K30 [{"PluginLabel", "UpdateAllButton", "FindPluginsButton", "NoPluginsMessage", "FindPluginsMessage", "ScrollablePluginList", "Indicator"}]
       93 GETUPVAL                         R21 1
       94 GETTABLEKS                       R21 R21 K15 ["createElement"]
       96 LOADK                            R22 K31 ["TextLabel"]
       97 DUPTABLE                         R23 K41 [{["Size"], ["Position"], ["Text"], ["TextSize"] = 24, ["TextColor3"], ["Font"], ["BackgroundTransparency"] = 1, ["TextXAlignment"]}]
       98 GETIMPORT                        R24 K43 [UDim2.fromOffset]
      100 GETUPVAL                         R25 2
      101 GETTABLEKS                       R25 R25 K44 ["HEADER_TITLE_WIDTH"]
      103 GETUPVAL                         R26 2
      104 GETTABLEKS                       R26 R26 K45 ["HEADER_BUTTON_SIZE"]
      106 CALL                             R24 2 1
      107 SETTABLEKS                       R24 R23 K17 ["Size"]
      109 GETIMPORT                        R24 K43 [UDim2.fromOffset]
      111 GETUPVAL                         R25 2
      112 GETTABLEKS                       R25 R25 K46 ["HEADER_LEFT_PADDING"]
      114 GETUPVAL                         R26 2
      115 GETTABLEKS                       R26 R26 K47 ["HEADER_TOP_PADDING"]
      117 CALL                             R24 2 1
      118 SETTABLEKS                       R24 R23 K32 ["Position"]
      120 LOADK                            R26 K11 ["Main"]
      121 LOADK                            R27 K48 ["Title"]
      122 NAMECALL                         R24 R6 K13 ["getText"]
      124 CALL                             R24 3 1
      125 SETTABLEKS                       R24 R23 K33 ["Text"]
      127 GETTABLEKS                       R24 R7 K49 ["TextColor"]
      129 SETTABLEKS                       R24 R23 K36 ["TextColor3"]
      131 GETIMPORT                        R24 K52 [Enum.Font.SourceSansSemibold]
      133 SETTABLEKS                       R24 R23 K37 ["Font"]
      135 GETIMPORT                        R24 K54 [Enum.TextXAlignment.Left]
      137 GETTABLEKS                       R24 R24 K55 ["Value"]
      139 SETTABLEKS                       R24 R23 K40 ["TextXAlignment"]
      141 CALL                             R21 2 1
      142 SETTABLEKS                       R21 R20 K24 ["PluginLabel"]
      144 MOVE                             R21 R8
      145 JUMPIFNOT                        R21 ; [+89]
      146 GETUPVAL                         R21 1
      147 GETTABLEKS                       R21 R21 K15 ["createElement"]
      149 GETUPVAL                         R22 3
      150 DUPTABLE                         R23 K60 [{["Size"], ["Position"], ["Style"] = "Round", ["StyleModifier"], ["OnClick"]}]
      151 GETIMPORT                        R24 K43 [UDim2.fromOffset]
      153 GETUPVAL                         R25 2
      154 GETTABLEKS                       R25 R25 K61 ["HEADER_UPDATE_WIDTH"]
      156 GETUPVAL                         R26 2
      157 GETTABLEKS                       R26 R26 K45 ["HEADER_BUTTON_SIZE"]
      159 CALL                             R24 2 1
      160 SETTABLEKS                       R24 R23 K17 ["Size"]
      162 GETIMPORT                        R24 K63 [UDim2.new]
      164 LOADN                            R25 1
      165 GETUPVAL                         R29 2
      166 GETTABLEKS                       R29 R29 K65 ["HEADER_RIGHT_PADDING"]
      168 MULK                             R28 R29 K64 [2]
      169 GETUPVAL                         R29 2
      170 GETTABLEKS                       R29 R29 K61 ["HEADER_UPDATE_WIDTH"]
      172 SUB                              R27 R28 R29
      173 GETUPVAL                         R28 2
      174 GETTABLEKS                       R28 R28 K45 ["HEADER_BUTTON_SIZE"]
      176 SUB                              R26 R27 R28
      177 LOADN                            R27 0
      178 GETUPVAL                         R28 2
      179 GETTABLEKS                       R28 R28 K47 ["HEADER_TOP_PADDING"]
      181 CALL                             R24 4 1
      182 SETTABLEKS                       R24 R23 K32 ["Position"]
      184 JUMPIFNOT                        R9 ; [+4]
      185 GETUPVAL                         R24 4
      186 GETTABLEKS                       R24 R24 K66 ["Disabled"]
      188 JUMPIF                           R24 ; [+1]
      189 LOADNIL                          R24
      190 SETTABLEKS                       R24 R23 K58 ["StyleModifier"]
      192 JUMPIF                           R9 ; [+3]
      193 GETTABLEKS                       R24 R0 K67 ["updateAllPlugins"]
      195 JUMPIF                           R24 ; [+1]
      196 DUPCLOSURE                       R24 K68 [PROTO_9]
      197 SETTABLEKS                       R24 R23 K59 ["OnClick"]
      199 DUPTABLE                         R24 K70 [{"Label"}]
      200 GETUPVAL                         R25 1
      201 GETTABLEKS                       R25 R25 K15 ["createElement"]
      203 LOADK                            R26 K31 ["TextLabel"]
      204 DUPTABLE                         R27 K72 [{["Size"], ["Text"], ["TextColor3"], ["Font"], ["TextSize"] = 18, ["BackgroundTransparency"] = 1}]
      205 GETIMPORT                        R28 K22 [UDim2.fromScale]
      207 LOADN                            R29 1
      208 LOADN                            R30 1
      209 CALL                             R28 2 1
      210 SETTABLEKS                       R28 R27 K17 ["Size"]
      212 LOADK                            R30 K11 ["Main"]
      213 LOADK                            R31 K25 ["UpdateAllButton"]
      214 NAMECALL                         R28 R6 K13 ["getText"]
      216 CALL                             R28 3 1
      217 SETTABLEKS                       R28 R27 K33 ["Text"]
      219 JUMPIFNOT                        R9 ; [+3]
      220 GETTABLEKS                       R28 R7 K73 ["DisabledColor"]
      222 JUMPIF                           R28 ; [+2]
      223 GETTABLEKS                       R28 R7 K49 ["TextColor"]
      225 SETTABLEKS                       R28 R27 K36 ["TextColor3"]
      227 GETIMPORT                        R28 K75 [Enum.Font.SourceSans]
      229 SETTABLEKS                       R28 R27 K37 ["Font"]
      231 CALL                             R25 2 1
      232 SETTABLEKS                       R25 R24 K69 ["Label"]
      234 CALL                             R21 3 1
      235 SETTABLEKS                       R21 R20 K25 ["UpdateAllButton"]
      237 JUMPIFNOT                        R16 ; [+75]
      238 GETUPVAL                         R21 1
      239 GETTABLEKS                       R21 R21 K15 ["createElement"]
      241 GETUPVAL                         R22 3
      242 DUPTABLE                         R23 K78 [{["Size"], ["Position"], ["AnchorPoint"], ["Style"] = "RoundPrimary", ["BackgroundTransparency"] = 1, ["OnClick"]}]
      243 GETIMPORT                        R24 K43 [UDim2.fromOffset]
      245 GETUPVAL                         R25 2
      246 GETTABLEKS                       R25 R25 K45 ["HEADER_BUTTON_SIZE"]
      248 GETUPVAL                         R26 2
      249 GETTABLEKS                       R26 R26 K45 ["HEADER_BUTTON_SIZE"]
      251 CALL                             R24 2 1
      252 SETTABLEKS                       R24 R23 K17 ["Size"]
      254 GETIMPORT                        R24 K63 [UDim2.new]
      256 LOADN                            R25 1
      257 GETUPVAL                         R26 2
      258 GETTABLEKS                       R26 R26 K65 ["HEADER_RIGHT_PADDING"]
      260 LOADN                            R27 0
      261 GETUPVAL                         R28 2
      262 GETTABLEKS                       R28 R28 K47 ["HEADER_TOP_PADDING"]
      264 CALL                             R24 4 1
      265 SETTABLEKS                       R24 R23 K32 ["Position"]
      267 GETIMPORT                        R24 K80 [Vector2.new]
      269 LOADN                            R25 1
      270 LOADN                            R26 0
      271 CALL                             R24 2 1
      272 SETTABLEKS                       R24 R23 K76 ["AnchorPoint"]
      274 GETTABLEKS                       R24 R0 K81 ["findPlugins"]
      276 SETTABLEKS                       R24 R23 K59 ["OnClick"]
      278 DUPTABLE                         R24 K83 [{"Dots"}]
      279 GETUPVAL                         R25 1
      280 GETTABLEKS                       R25 R25 K15 ["createElement"]
      282 LOADK                            R26 K31 ["TextLabel"]
      283 DUPTABLE                         R27 K85 [{["Position"], ["Size"], ["Text"] = "+", ["TextColor3"], ["Font"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1}]
      284 GETIMPORT                        R28 K63 [UDim2.new]
      286 LOADN                            R29 0
      287 LOADN                            R30 0
      288 LOADN                            R31 0
      289 LOADN                            R32 0
      290 CALL                             R28 4 1
      291 SETTABLEKS                       R28 R27 K32 ["Position"]
      293 GETIMPORT                        R28 K22 [UDim2.fromScale]
      295 LOADN                            R29 1
      296 LOADN                            R30 1
      297 CALL                             R28 2 1
      298 SETTABLEKS                       R28 R27 K17 ["Size"]
      300 GETTABLEKS                       R28 R7 K86 ["White"]
      302 SETTABLEKS                       R28 R27 K36 ["TextColor3"]
      304 GETIMPORT                        R28 K88 [Enum.Font.SourceSansBold]
      306 SETTABLEKS                       R28 R27 K37 ["Font"]
      308 CALL                             R25 2 1
      309 SETTABLEKS                       R25 R24 K82 ["Dots"]
      311 CALL                             R21 3 1
      312 JUMPIF                           R21 ; [+1]
      313 LOADNIL                          R21
      314 SETTABLEKS                       R21 R20 K26 ["FindPluginsButton"]
      316 MOVE                             R21 R14
      317 JUMPIFNOT                        R21 ; [+58]
      318 GETUPVAL                         R21 1
      319 GETTABLEKS                       R21 R21 K15 ["createElement"]
      321 LOADK                            R22 K31 ["TextLabel"]
      322 DUPTABLE                         R23 K91 [{["Position"], ["Size"], ["Text"], ["TextSize"] = 17, ["TextColor3"], ["Font"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"]}]
      323 GETIMPORT                        R24 K43 [UDim2.fromOffset]
      325 GETUPVAL                         R25 2
      326 GETTABLEKS                       R25 R25 K46 ["HEADER_LEFT_PADDING"]
      328 GETUPVAL                         R26 2
      329 GETTABLEKS                       R26 R26 K92 ["HEADER_HEIGHT"]
      331 CALL                             R24 2 1
      332 SETTABLEKS                       R24 R23 K32 ["Position"]
      334 GETIMPORT                        R24 K63 [UDim2.new]
      336 LOADN                            R25 1
      337 GETUPVAL                         R27 2
      338 GETTABLEKS                       R27 R27 K46 ["HEADER_LEFT_PADDING"]
      340 MINUS                            R26 R27
      341 LOADN                            R27 0
      342 GETUPVAL                         R28 2
      343 GETTABLEKS                       R28 R28 K93 ["HEADER_MESSAGE_LINE_HEIGHT"]
      345 CALL                             R24 4 1
      346 SETTABLEKS                       R24 R23 K17 ["Size"]
      348 LOADK                            R26 K11 ["Main"]
      349 LOADK                            R27 K27 ["NoPluginsMessage"]
      350 NAMECALL                         R24 R6 K13 ["getText"]
      352 CALL                             R24 3 1
      353 SETTABLEKS                       R24 R23 K33 ["Text"]
      355 GETTABLEKS                       R24 R7 K49 ["TextColor"]
      357 SETTABLEKS                       R24 R23 K36 ["TextColor3"]
      359 GETIMPORT                        R24 K75 [Enum.Font.SourceSans]
      361 SETTABLEKS                       R24 R23 K37 ["Font"]
      363 GETIMPORT                        R24 K54 [Enum.TextXAlignment.Left]
      365 GETTABLEKS                       R24 R24 K55 ["Value"]
      367 SETTABLEKS                       R24 R23 K40 ["TextXAlignment"]
      369 GETIMPORT                        R24 K95 [Enum.TextYAlignment.Top]
      371 GETTABLEKS                       R24 R24 K55 ["Value"]
      373 SETTABLEKS                       R24 R23 K90 ["TextYAlignment"]
      375 CALL                             R21 2 1
      376 SETTABLEKS                       R21 R20 K27 ["NoPluginsMessage"]
      378 MOVE                             R21 R14
      379 JUMPIFNOT                        R21 ; [+57]
      380 GETUPVAL                         R21 1
      381 GETTABLEKS                       R21 R21 K15 ["createElement"]
      383 LOADK                            R22 K31 ["TextLabel"]
      384 DUPTABLE                         R23 K91 [{["Position"], ["Size"], ["Text"], ["TextSize"] = 17, ["TextColor3"], ["Font"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"]}]
      385 GETIMPORT                        R24 K43 [UDim2.fromOffset]
      387 GETUPVAL                         R25 2
      388 GETTABLEKS                       R25 R25 K46 ["HEADER_LEFT_PADDING"]
      390 GETUPVAL                         R27 2
      391 GETTABLEKS                       R27 R27 K92 ["HEADER_HEIGHT"]
      393 GETUPVAL                         R28 2
      394 GETTABLEKS                       R28 R28 K93 ["HEADER_MESSAGE_LINE_HEIGHT"]
      396 ADD                              R26 R27 R28
      397 CALL                             R24 2 1
      398 SETTABLEKS                       R24 R23 K32 ["Position"]
      400 GETIMPORT                        R24 K63 [UDim2.new]
      402 LOADN                            R25 1
      403 GETUPVAL                         R27 2
      404 GETTABLEKS                       R27 R27 K46 ["HEADER_LEFT_PADDING"]
      406 MINUS                            R26 R27
      407 LOADN                            R27 0
      408 GETUPVAL                         R28 2
      409 GETTABLEKS                       R28 R28 K93 ["HEADER_MESSAGE_LINE_HEIGHT"]
      411 CALL                             R24 4 1
      412 SETTABLEKS                       R24 R23 K17 ["Size"]
      414 SETTABLEKS                       R15 R23 K33 ["Text"]
      416 GETTABLEKS                       R24 R7 K49 ["TextColor"]
      418 SETTABLEKS                       R24 R23 K36 ["TextColor3"]
      420 GETIMPORT                        R24 K75 [Enum.Font.SourceSans]
      422 SETTABLEKS                       R24 R23 K37 ["Font"]
      424 GETIMPORT                        R24 K54 [Enum.TextXAlignment.Left]
      426 GETTABLEKS                       R24 R24 K55 ["Value"]
      428 SETTABLEKS                       R24 R23 K40 ["TextXAlignment"]
      430 GETIMPORT                        R24 K95 [Enum.TextYAlignment.Top]
      432 GETTABLEKS                       R24 R24 K55 ["Value"]
      434 SETTABLEKS                       R24 R23 K90 ["TextYAlignment"]
      436 CALL                             R21 2 1
      437 SETTABLEKS                       R21 R20 K14 ["FindPluginsMessage"]
      439 MOVE                             R21 R13
      440 JUMPIFNOT                        R21 ; [+41]
      441 GETUPVAL                         R21 1
      442 GETTABLEKS                       R21 R21 K15 ["createElement"]
      444 GETUPVAL                         R22 5
      445 DUPTABLE                         R23 K100 [{"position", "size", "anchorPoint", "localPluginList", "pluginList", "onPluginUninstalled"}]
      446 GETIMPORT                        R24 K22 [UDim2.fromScale]
      448 LOADN                            R25 0
      449 LOADN                            R26 1
      450 CALL                             R24 2 1
      451 SETTABLEKS                       R24 R23 K96 ["position"]
      453 GETIMPORT                        R24 K63 [UDim2.new]
      455 LOADN                            R25 1
      456 LOADN                            R26 0
      457 LOADN                            R27 1
      458 LOADN                            R29 -1
      459 GETUPVAL                         R30 2
      460 GETTABLEKS                       R30 R30 K92 ["HEADER_HEIGHT"]
      462 MUL                              R28 R29 R30
      463 CALL                             R24 4 1
      464 SETTABLEKS                       R24 R23 K97 ["size"]
      466 GETIMPORT                        R24 K80 [Vector2.new]
      468 LOADN                            R25 0
      469 LOADN                            R26 1
      470 CALL                             R24 2 1
      471 SETTABLEKS                       R24 R23 K98 ["anchorPoint"]
      473 SETTABLEKS                       R3 R23 K2 ["localPluginList"]
      475 SETTABLEKS                       R4 R23 K3 ["pluginList"]
      477 GETTABLEKS                       R24 R0 K101 ["refreshPlugins"]
      479 SETTABLEKS                       R24 R23 K99 ["onPluginUninstalled"]
      481 CALL                             R21 2 1
      482 SETTABLEKS                       R21 R20 K28 ["ScrollablePluginList"]
      484 MOVE                             R21 R11
      485 JUMPIFNOT                        R21 ; [+27]
      486 GETUPVAL                         R21 1
      487 GETTABLEKS                       R21 R21 K15 ["createElement"]
      489 GETUPVAL                         R22 6
      490 DUPTABLE                         R23 K102 [{"AnchorPoint", "Position", "Size"}]
      491 GETIMPORT                        R24 K80 [Vector2.new]
      493 LOADK                            R25 K103 [0.5]
      494 LOADK                            R26 K103 [0.5]
      495 CALL                             R24 2 1
      496 SETTABLEKS                       R24 R23 K76 ["AnchorPoint"]
      498 GETIMPORT                        R24 K22 [UDim2.fromScale]
      500 LOADK                            R25 K103 [0.5]
      501 LOADK                            R26 K103 [0.5]
      502 CALL                             R24 2 1
      503 SETTABLEKS                       R24 R23 K32 ["Position"]
      505 GETIMPORT                        R24 K43 [UDim2.fromOffset]
      507 LOADN                            R25 92
      508 LOADN                            R26 24
      509 CALL                             R24 2 1
      510 SETTABLEKS                       R24 R23 K17 ["Size"]
      512 CALL                             R21 2 1
      513 SETTABLEKS                       R21 R20 K29 ["Indicator"]
      515 CALL                             R17 3 -1
      516 RETURN                           R17 -1

PROTO_11:
        0 DUPTABLE                         R2 K2 [{"localPluginList", "pluginList"}]
        1 GETUPVAL                         R4 0
        2 CALL                             R4 0 1
        3 JUMPIFNOT                        R4 ; [+5]
        4 GETTABLEKS                       R3 R0 K3 ["Management"]
        6 GETTABLEKS                       R3 R3 K4 ["localPlugins"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R3
       10 SETTABLEKS                       R3 R2 K0 ["localPluginList"]
       12 GETTABLEKS                       R3 R0 K3 ["Management"]
       14 GETTABLEKS                       R3 R3 K5 ["plugins"]
       16 SETTABLEKS                       R3 R2 K1 ["pluginList"]
       18 RETURN                           R2 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_14:
        0 DUPTABLE                         R1 K2 [{"UpdateAllPlugins", "dispatchRefreshPlugins"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["UpdateAllPlugins"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["dispatchRefreshPlugins"]
       11 RETURN                           R1 1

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
       15 GETIMPORT                        R2 K6 [game]
       17 LOADK                            R4 K7 ["MemStorageService"]
       18 NAMECALL                         R2 R2 K8 ["GetService"]
       20 CALL                             R2 2 1
       21 GETIMPORT                        R3 K10 [require]
       23 GETTABLEKS                       R4 R1 K11 ["Src"]
       25 GETTABLEKS                       R4 R4 K12 ["Flags"]
       27 GETTABLEKS                       R4 R4 K13 ["getFFlagVirtualFileSystem"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K10 [require]
       32 GETTABLEKS                       R5 R0 K14 ["Packages"]
       34 GETTABLEKS                       R5 R5 K15 ["Roact"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K10 [require]
       39 GETTABLEKS                       R6 R0 K14 ["Packages"]
       41 GETTABLEKS                       R6 R6 K16 ["RoactRodux"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K10 [require]
       46 GETTABLEKS                       R7 R0 K11 ["Src"]
       48 GETTABLEKS                       R7 R7 K17 ["Components"]
       50 GETTABLEKS                       R7 R7 K18 ["PluginHolder"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K10 [require]
       55 GETTABLEKS                       R8 R0 K11 ["Src"]
       57 GETTABLEKS                       R8 R8 K19 ["Util"]
       59 GETTABLEKS                       R8 R8 K20 ["Constants"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K10 [require]
       64 GETTABLEKS                       R9 R0 K14 ["Packages"]
       66 GETTABLEKS                       R9 R9 K21 ["Framework"]
       68 CALL                             R8 1 1
       69 GETTABLEKS                       R8 R8 K22 ["ContextServices"]
       71 GETTABLEKS                       R9 R8 K23 ["withContext"]
       73 GETIMPORT                        R10 K10 [require]
       75 GETTABLEKS                       R11 R0 K14 ["Packages"]
       77 GETTABLEKS                       R11 R11 K21 ["Framework"]
       79 CALL                             R10 1 1
       80 GETTABLEKS                       R10 R10 K24 ["UI"]
       82 GETIMPORT                        R11 K10 [require]
       84 GETTABLEKS                       R12 R0 K14 ["Packages"]
       86 GETTABLEKS                       R12 R12 K21 ["Framework"]
       88 CALL                             R11 1 1
       89 GETTABLEKS                       R11 R11 K19 ["Util"]
       91 GETIMPORT                        R12 K10 [require]
       93 GETTABLEKS                       R13 R0 K11 ["Src"]
       95 GETTABLEKS                       R13 R13 K25 ["Thunks"]
       97 GETTABLEKS                       R13 R13 K26 ["UpdateAllPlugins"]
       99 CALL                             R12 1 1
      100 GETIMPORT                        R13 K10 [require]
      102 GETTABLEKS                       R14 R0 K11 ["Src"]
      104 GETTABLEKS                       R14 R14 K25 ["Thunks"]
      106 GETTABLEKS                       R14 R14 K27 ["RefreshPlugins"]
      108 CALL                             R13 1 1
      109 GETTABLEKS                       R14 R10 K28 ["Button"]
      111 GETTABLEKS                       R15 R11 K29 ["StyleModifier"]
      113 GETTABLEKS                       R16 R10 K30 ["LoadingIndicator"]
      115 GETIMPORT                        R17 K10 [require]
      117 GETTABLEKS                       R18 R0 K11 ["Src"]
      119 GETTABLEKS                       R18 R18 K19 ["Util"]
      121 GETTABLEKS                       R18 R18 K31 ["PluginManagementApi"]
      123 CALL                             R17 1 1
      124 GETIMPORT                        R18 K10 [require]
      126 GETTABLEKS                       R19 R0 K14 ["Packages"]
      128 GETTABLEKS                       R19 R19 K32 ["SharedPluginConstants"]
      130 CALL                             R18 1 1
      131 GETTABLEKS                       R19 R4 K33 ["Component"]
      133 LOADK                            R21 K34 ["ManagementMainView"]
      134 NAMECALL                         R19 R19 K35 ["extend"]
      136 CALL                             R19 2 1
      137 DUPCLOSURE                       R20 K36 [PROTO_5]
      138 CAPTURE                          VAL R2
      139 CAPTURE                          VAL R18
      140 SETTABLEKS                       R20 R19 K37 ["init"]
      142 DUPCLOSURE                       R20 K38 [PROTO_6]
      143 SETTABLEKS                       R20 R19 K39 ["isPlaceOpen"]
      145 DUPCLOSURE                       R20 K40 [PROTO_7]
      146 SETTABLEKS                       R20 R19 K41 ["didMount"]
      148 DUPCLOSURE                       R20 K42 [PROTO_8]
      149 SETTABLEKS                       R20 R19 K43 ["willUnmount"]
      151 DUPCLOSURE                       R20 K44 [PROTO_10]
      152 CAPTURE                          VAL R3
      153 CAPTURE                          VAL R4
      154 CAPTURE                          VAL R7
      155 CAPTURE                          VAL R14
      156 CAPTURE                          VAL R15
      157 CAPTURE                          VAL R6
      158 CAPTURE                          VAL R16
      159 SETTABLEKS                       R20 R19 K45 ["render"]
      161 MOVE                             R20 R9
      162 DUPTABLE                         R21 K51 [{"Plugin", "Localization", "Stylizer", "API", "Analytics", "PluginManagementApi"}]
      163 GETTABLEKS                       R22 R8 K46 ["Plugin"]
      165 SETTABLEKS                       R22 R21 K46 ["Plugin"]
      167 GETTABLEKS                       R22 R8 K47 ["Localization"]
      169 SETTABLEKS                       R22 R21 K47 ["Localization"]
      171 GETTABLEKS                       R22 R8 K48 ["Stylizer"]
      173 SETTABLEKS                       R22 R21 K48 ["Stylizer"]
      175 GETTABLEKS                       R22 R8 K49 ["API"]
      177 SETTABLEKS                       R22 R21 K49 ["API"]
      179 GETTABLEKS                       R22 R8 K50 ["Analytics"]
      181 SETTABLEKS                       R22 R21 K50 ["Analytics"]
      183 SETTABLEKS                       R17 R21 K31 ["PluginManagementApi"]
      185 CALL                             R20 1 1
      186 MOVE                             R21 R19
      187 CALL                             R20 1 1
      188 MOVE                             R19 R20
      189 DUPCLOSURE                       R20 K52 [PROTO_11]
      190 CAPTURE                          VAL R3
      191 DUPCLOSURE                       R21 K53 [PROTO_14]
      192 CAPTURE                          VAL R12
      193 CAPTURE                          VAL R13
      194 GETTABLEKS                       R22 R5 K54 ["connect"]
      196 MOVE                             R23 R20
      197 MOVE                             R24 R21
      198 CALL                             R22 2 1
      199 MOVE                             R23 R19
      200 CALL                             R22 1 -1
      201 RETURN                           R22 -1
