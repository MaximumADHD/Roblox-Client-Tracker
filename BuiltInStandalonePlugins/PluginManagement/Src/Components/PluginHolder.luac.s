PROTO_0:
        0 GETIMPORT                        R3 K2 [string.lower]
        2 GETTABLEKS                       R4 R0 K3 ["name"]
        4 CALL                             R3 1 1
        5 GETIMPORT                        R4 K2 [string.lower]
        7 GETTABLEKS                       R5 R1 K3 ["name"]
        9 CALL                             R4 1 1
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [table.sort]
        2 MOVE                             R2 R0
        3 DUPCLOSURE                       R3 K3 [PROTO_0]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"contentHeight"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteContentSize"]
        4 GETTABLEKS                       R4 R4 K3 ["Y"]
        6 SETTABLEKS                       R4 R3 K0 ["contentHeight"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Plugin"]
        5 NAMECALL                         R0 R0 K2 ["get"]
        7 CALL                             R0 1 1
        8 LOADK                            R2 K3 ["Actions"]
        9 NAMECALL                         R0 R0 K4 ["GetPluginComponent"]
       11 CALL                             R0 2 1
       12 GETUPVAL                         R3 1
       13 NAMECALL                         R1 R0 K5 ["ActivateAsync"]
       15 CALL                             R1 2 0
       16 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K2 [{[1] = 0}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["resizeContainer"]
        7 GETUPVAL                         R1 0
        8 JUMPIFNOT                        R1 ; [+5]
        9 NEWCLOSURE                       R1 P1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U1
       12 SETTABLEKS                       R1 R0 K5 ["openLocalPluginsFolder"]
       14 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["createElement"]
        3 LOADK                            R4 K1 ["TextLabel"]
        4 DUPTABLE                         R5 K14 [{["Font"], ["TextColor3"], ["TextTransparency"] = 0, ["Size"], ["TextSize"] = 20, ["TextXAlignment"], ["Text"], ["LayoutOrder"], ["BackgroundTransparency"] = 1}]
        5 GETIMPORT                        R6 K17 [Enum.Font.SourceSans]
        7 SETTABLEKS                       R6 R5 K2 ["Font"]
        9 GETTABLEKS                       R6 R1 K18 ["SubTitleTextColor"]
       11 SETTABLEKS                       R6 R5 K3 ["TextColor3"]
       13 GETIMPORT                        R6 K21 [UDim2.new]
       15 LOADN                            R7 1
       16 LOADN                            R8 0
       17 LOADN                            R9 0
       18 GETUPVAL                         R12 1
       19 GETTABLEKS                       R12 R12 K23 ["SUBTITLE_PADDING"]
       21 ADDK                             R11 R12 K22 [16]
       22 GETUPVAL                         R13 1
       23 GETTABLEKS                       R13 R13 K23 ["SUBTITLE_PADDING"]
       25 GETUPVAL                         R14 1
       26 GETTABLEKS                       R14 R14 K24 ["PLUGIN_ENTRY_PADDING"]
       28 SUB                              R12 R13 R14
       29 ADD                              R10 R11 R12
       30 CALL                             R6 4 1
       31 SETTABLEKS                       R6 R5 K6 ["Size"]
       33 GETIMPORT                        R6 K26 [Enum.TextXAlignment.Left]
       35 SETTABLEKS                       R6 R5 K9 ["TextXAlignment"]
       37 SETTABLEKS                       R2 R5 K10 ["Text"]
       39 GETTABLEKS                       R6 R0 K27 ["order"]
       41 NAMECALL                         R6 R6 K28 ["getNextOrder"]
       43 CALL                             R6 1 1
       44 SETTABLEKS                       R6 R5 K11 ["LayoutOrder"]
       46 DUPTABLE                         R6 K30 [{"Padding"}]
       47 GETUPVAL                         R7 0
       48 GETTABLEKS                       R7 R7 K0 ["createElement"]
       50 LOADK                            R8 K31 ["UIPadding"]
       51 DUPTABLE                         R9 K34 [{"PaddingLeft", "PaddingTop"}]
       52 GETIMPORT                        R10 K36 [UDim.new]
       54 LOADN                            R11 0
       55 GETUPVAL                         R12 1
       56 GETTABLEKS                       R12 R12 K37 ["HEADER_LEFT_PADDING"]
       58 CALL                             R10 2 1
       59 SETTABLEKS                       R10 R9 K32 ["PaddingLeft"]
       61 GETIMPORT                        R10 K36 [UDim.new]
       63 LOADN                            R11 0
       64 GETUPVAL                         R12 1
       65 GETTABLEKS                       R12 R12 K23 ["SUBTITLE_PADDING"]
       67 CALL                             R10 2 1
       68 SETTABLEKS                       R10 R9 K33 ["PaddingTop"]
       70 CALL                             R7 2 1
       71 SETTABLEKS                       R7 R6 K29 ["Padding"]
       73 CALL                             R3 3 -1
       74 RETURN                           R3 -1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["createElement"]
        3 LOADK                            R4 K1 ["Frame"]
        4 DUPTABLE                         R5 K6 [{["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Size"]}]
        5 GETTABLEKS                       R6 R0 K7 ["order"]
        7 NAMECALL                         R6 R6 K8 ["getNextOrder"]
        9 CALL                             R6 1 1
       10 SETTABLEKS                       R6 R5 K4 ["LayoutOrder"]
       12 GETIMPORT                        R6 K11 [UDim2.new]
       14 LOADN                            R7 1
       15 LOADN                            R8 0
       16 LOADN                            R9 0
       17 GETUPVAL                         R10 1
       18 GETTABLEKS                       R10 R10 K12 ["HEADER_HEIGHT"]
       20 CALL                             R6 4 1
       21 SETTABLEKS                       R6 R5 K5 ["Size"]
       23 DUPTABLE                         R6 K15 [{"Label", "OpenLocalPluginsFolderButton"}]
       24 GETUPVAL                         R7 0
       25 GETTABLEKS                       R7 R7 K0 ["createElement"]
       27 LOADK                            R8 K16 ["TextLabel"]
       28 DUPTABLE                         R9 K24 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextColor3"], ["TextSize"] = 24, ["TextXAlignment"]}]
       29 GETIMPORT                        R10 K27 [Enum.Font.SourceSansSemibold]
       31 SETTABLEKS                       R10 R9 K17 ["Font"]
       33 GETIMPORT                        R10 K11 [UDim2.new]
       35 LOADN                            R11 0
       36 GETUPVAL                         R12 1
       37 GETTABLEKS                       R12 R12 K28 ["HEADER_LEFT_PADDING"]
       39 LOADN                            R13 0
       40 GETUPVAL                         R14 1
       41 GETTABLEKS                       R14 R14 K29 ["HEADER_TOP_PADDING"]
       43 CALL                             R10 4 1
       44 SETTABLEKS                       R10 R9 K18 ["Position"]
       46 GETIMPORT                        R10 K11 [UDim2.new]
       48 LOADN                            R11 0
       49 GETUPVAL                         R12 1
       50 GETTABLEKS                       R12 R12 K30 ["HEADER_TITLE_WIDTH"]
       52 LOADN                            R13 0
       53 GETUPVAL                         R14 1
       54 GETTABLEKS                       R14 R14 K31 ["HEADER_BUTTON_SIZE"]
       56 CALL                             R10 4 1
       57 SETTABLEKS                       R10 R9 K5 ["Size"]
       59 SETTABLEKS                       R2 R9 K19 ["Text"]
       61 GETTABLEKS                       R10 R1 K32 ["TextColor"]
       63 SETTABLEKS                       R10 R9 K20 ["TextColor3"]
       65 GETIMPORT                        R10 K34 [Enum.TextXAlignment.Left]
       67 SETTABLEKS                       R10 R9 K23 ["TextXAlignment"]
       69 CALL                             R7 2 1
       70 SETTABLEKS                       R7 R6 K13 ["Label"]
       72 GETUPVAL                         R7 0
       73 GETTABLEKS                       R7 R7 K0 ["createElement"]
       75 GETUPVAL                         R8 2
       76 DUPTABLE                         R9 K39 [{["AnchorPoint"], ["OnClick"], ["Position"], ["Size"], ["Style"] = "RoundPrimary"}]
       77 GETIMPORT                        R10 K41 [Vector2.new]
       79 LOADN                            R11 1
       80 LOADN                            R12 0
       81 CALL                             R10 2 1
       82 SETTABLEKS                       R10 R9 K35 ["AnchorPoint"]
       84 GETTABLEKS                       R10 R0 K42 ["openLocalPluginsFolder"]
       86 SETTABLEKS                       R10 R9 K36 ["OnClick"]
       88 GETIMPORT                        R10 K11 [UDim2.new]
       90 LOADN                            R11 1
       91 GETUPVAL                         R12 1
       92 GETTABLEKS                       R12 R12 K43 ["HEADER_RIGHT_PADDING"]
       94 LOADN                            R13 0
       95 GETUPVAL                         R14 1
       96 GETTABLEKS                       R14 R14 K29 ["HEADER_TOP_PADDING"]
       98 CALL                             R10 4 1
       99 SETTABLEKS                       R10 R9 K18 ["Position"]
      101 GETIMPORT                        R10 K11 [UDim2.new]
      103 LOADN                            R11 0
      104 GETUPVAL                         R12 1
      105 GETTABLEKS                       R12 R12 K31 ["HEADER_BUTTON_SIZE"]
      107 LOADN                            R13 0
      108 GETUPVAL                         R14 1
      109 GETTABLEKS                       R14 R14 K31 ["HEADER_BUTTON_SIZE"]
      111 CALL                             R10 4 1
      112 SETTABLEKS                       R10 R9 K5 ["Size"]
      114 DUPTABLE                         R10 K45 [{"Icon"}]
      115 GETUPVAL                         R11 0
      116 GETTABLEKS                       R11 R11 K0 ["createElement"]
      118 LOADK                            R12 K46 ["ImageLabel"]
      119 DUPTABLE                         R13 K50 [{["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Image"] = "rbxasset://studio_svg_textures/Lua/FileSync/Dark/Standard/Open.png", ["ImageColor3"], ["Position"], ["Size"]}]
      120 GETIMPORT                        R14 K41 [Vector2.new]
      122 LOADK                            R15 K51 [0.5]
      123 LOADK                            R16 K51 [0.5]
      124 CALL                             R14 2 1
      125 SETTABLEKS                       R14 R13 K35 ["AnchorPoint"]
      127 GETTABLEKS                       R14 R1 K52 ["White"]
      129 SETTABLEKS                       R14 R13 K49 ["ImageColor3"]
      131 GETIMPORT                        R14 K54 [UDim2.fromScale]
      133 LOADK                            R15 K51 [0.5]
      134 LOADK                            R16 K51 [0.5]
      135 CALL                             R14 2 1
      136 SETTABLEKS                       R14 R13 K18 ["Position"]
      138 GETIMPORT                        R14 K56 [UDim2.fromOffset]
      140 LOADN                            R15 16
      141 LOADN                            R16 16
      142 CALL                             R14 2 1
      143 SETTABLEKS                       R14 R13 K5 ["Size"]
      145 CALL                             R11 2 1
      146 SETTABLEKS                       R11 R10 K44 ["Icon"]
      148 CALL                             R7 3 1
      149 SETTABLEKS                       R7 R6 K14 ["OpenLocalPluginsFolderButton"]
      151 CALL                             R3 3 -1
      152 RETURN                           R3 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["order"]
        6 GETTABLEKS                       R1 R0 K2 ["props"]
        8 GETTABLEKS                       R2 R0 K3 ["state"]
       10 GETTABLEKS                       R3 R1 K4 ["Localization"]
       12 GETTABLEKS                       R4 R1 K5 ["Stylizer"]
       14 GETTABLEKS                       R5 R2 K6 ["contentHeight"]
       16 GETUPVAL                         R7 1
       17 JUMPIFNOT                        R7 ; [+6]
       18 GETTABLEKS                       R6 R1 K7 ["localPluginList"]
       20 JUMPIF                           R6 ; [+5]
       21 NEWTABLE                         R6 0 0
       23 JUMP                             ; [+2]
       24 NEWTABLE                         R6 0 0
       26 GETTABLEKS                       R7 R1 K8 ["pluginList"]
       28 GETTABLEKS                       R8 R1 K9 ["position"]
       30 GETTABLEKS                       R9 R1 K10 ["size"]
       32 GETTABLEKS                       R10 R1 K11 ["anchorPoint"]
       34 GETTABLEKS                       R11 R1 K12 ["onPluginUninstalled"]
       36 LOADK                            R14 K13 ["Header"]
       37 LOADK                            R15 K14 ["PendingUpdates"]
       38 NAMECALL                         R12 R3 K15 ["getText"]
       40 CALL                             R12 3 1
       41 LOADK                            R15 K13 ["Header"]
       42 LOADK                            R16 K16 ["UpToDate"]
       43 NAMECALL                         R13 R3 K15 ["getText"]
       45 CALL                             R13 3 1
       46 GETUPVAL                         R15 1
       47 JUMPIFNOT                        R15 ; [+6]
       48 LOADK                            R16 K13 ["Header"]
       49 LOADK                            R17 K17 ["LocalPlugins"]
       50 NAMECALL                         R14 R3 K15 ["getText"]
       52 CALL                             R14 3 1
       53 JUMP                             ; [+1]
       54 LOADNIL                          R14
       55 DUPTABLE                         R15 K19 [{"Layout"}]
       56 GETUPVAL                         R16 2
       57 GETTABLEKS                       R16 R16 K20 ["createElement"]
       59 LOADK                            R17 K21 ["UIListLayout"]
       60 NEWTABLE                         R18 4 0
       62 GETIMPORT                        R19 K25 [Enum.SortOrder.LayoutOrder]
       64 SETTABLEKS                       R19 R18 K23 ["SortOrder"]
       66 GETIMPORT                        R19 K28 [Enum.HorizontalAlignment.Center]
       68 SETTABLEKS                       R19 R18 K26 ["HorizontalAlignment"]
       70 GETIMPORT                        R19 K31 [Enum.VerticalAlignment.Top]
       72 SETTABLEKS                       R19 R18 K29 ["VerticalAlignment"]
       74 GETUPVAL                         R19 2
       75 GETTABLEKS                       R19 R19 K32 ["Change"]
       77 GETTABLEKS                       R19 R19 K33 ["AbsoluteContentSize"]
       79 GETTABLEKS                       R20 R0 K34 ["resizeContainer"]
       81 SETTABLE                         R20 R18 R19
       82 CALL                             R16 2 1
       83 SETTABLEKS                       R16 R15 K18 ["Layout"]
       85 NEWTABLE                         R16 0 0
       87 NEWTABLE                         R17 0 0
       89 NEWTABLE                         R18 0 0
       91 GETIMPORT                        R19 K36 [pairs]
       93 MOVE                             R20 R7
       94 CALL                             R19 1 3
       95 FORGPREP_NEXT                    R19
       96 GETTABLEKS                       R24 R0 K2 ["props"]
       98 GETTABLEKS                       R24 R24 K37 ["PluginManagementApi"]
      100 MOVE                             R26 R22
      101 GETTABLEKS                       R27 R23 K38 ["latestVersion"]
      103 NAMECALL                         R24 R24 K39 ["IsPluginUpToDate"]
      105 CALL                             R24 3 1
      106 JUMPIFNOT                        R24 ; [+8]
      107 FASTCALL2                        TABLE_INSERT R17 R23 ; [+5]
      109 MOVE                             R26 R17
      110 MOVE                             R27 R23
      111 GETIMPORT                        R25 K42 [table.insert]
      113 CALL                             R25 2 0
      114 JUMP                             ; [+7]
      115 FASTCALL2                        TABLE_INSERT R16 R23 ; [+5]
      117 MOVE                             R26 R16
      118 MOVE                             R27 R23
      119 GETIMPORT                        R25 K42 [table.insert]
      121 CALL                             R25 2 0
      122 FORGLOOP                         R19 2 ; [-27]
      124 GETUPVAL                         R19 1
      125 JUMPIFNOT                        R19 ; [+14]
      126 GETIMPORT                        R19 K36 [pairs]
      128 MOVE                             R20 R6
      129 CALL                             R19 1 3
      130 FORGPREP_NEXT                    R19
      131 FASTCALL2                        TABLE_INSERT R18 R23 ; [+5]
      133 MOVE                             R25 R18
      134 MOVE                             R26 R23
      135 GETIMPORT                        R24 K42 [table.insert]
      137 CALL                             R24 2 0
      138 FORGLOOP                         R19 2 ; [-8]
      140 GETIMPORT                        R19 K44 [table.sort]
      142 MOVE                             R20 R17
      143 DUPCLOSURE                       R21 K45 [PROTO_0]
      144 CALL                             R19 2 0
      145 GETIMPORT                        R19 K44 [table.sort]
      147 MOVE                             R20 R16
      148 DUPCLOSURE                       R21 K45 [PROTO_0]
      149 CALL                             R19 2 0
      150 GETIMPORT                        R19 K44 [table.sort]
      152 MOVE                             R20 R18
      153 DUPCLOSURE                       R21 K45 [PROTO_0]
      154 CALL                             R19 2 0
      155 LOADB                            R19 0
      156 LENGTH                           R20 R17
      157 LOADN                            R21 0
      158 JUMPIFNOTLT                      R21 R20 ; [+7]
      160 LENGTH                           R20 R16
      161 LOADN                            R21 0
      162 JUMPIFLT                         R21 R20 ; [+2]
      164 LOADB                            R19 0 +1
      165 LOADB                            R19 1
      166 JUMPIFNOT                        R19 ; [+7]
      167 MOVE                             R22 R4
      168 MOVE                             R23 R12
      169 NAMECALL                         R20 R0 K46 ["createLabel"]
      171 CALL                             R20 3 1
      172 SETTABLEKS                       R20 R15 K14 ["PendingUpdates"]
      174 GETUPVAL                         R23 3
      175 GETTABLEKS                       R23 R23 K47 ["THUMBNAIL_SIZE"]
      177 MINUS                            R22 R23
      178 GETUPVAL                         R23 3
      179 GETTABLEKS                       R23 R23 K48 ["PLUGIN_HORIZONTAL_PADDING"]
      181 SUB                              R21 R22 R23
      182 GETUPVAL                         R23 3
      183 GETTABLEKS                       R23 R23 K50 ["HEADER_RIGHT_PADDING"]
      185 MULK                             R22 R23 K49 [2]
      186 ADD                              R20 R21 R22
      187 GETIMPORT                        R21 K52 [ipairs]
      189 MOVE                             R22 R16
      190 CALL                             R21 1 3
      191 FORGPREP_INEXT                   R21
      192 GETTABLEKS                       R27 R25 K53 ["assetId"]
      194 LOADK                            R28 K54 ["_Entry"]
      195 CONCAT                           R26 R27 R28
      196 GETUPVAL                         R27 2
      197 GETTABLEKS                       R27 R27 K20 ["createElement"]
      199 GETUPVAL                         R28 4
      200 DUPTABLE                         R29 K58 [{["LayoutOrder"], ["data"], ["isUpdated"] = False, ["onPluginUninstalled"]}]
      201 GETTABLEKS                       R30 R0 K1 ["order"]
      203 NAMECALL                         R30 R30 K59 ["getNextOrder"]
      205 CALL                             R30 1 1
      206 SETTABLEKS                       R30 R29 K24 ["LayoutOrder"]
      208 SETTABLEKS                       R25 R29 K55 ["data"]
      210 SETTABLEKS                       R11 R29 K12 ["onPluginUninstalled"]
      212 CALL                             R27 2 1
      213 SETTABLE                         R27 R15 R26
      214 GETTABLEKS                       R27 R25 K53 ["assetId"]
      216 LOADK                            R28 K60 ["_Border"]
      217 CONCAT                           R26 R27 R28
      218 GETUPVAL                         R27 2
      219 GETTABLEKS                       R27 R27 K20 ["createElement"]
      221 LOADK                            R28 K61 ["Frame"]
      222 DUPTABLE                         R29 K65 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
      223 GETTABLEKS                       R30 R0 K1 ["order"]
      225 NAMECALL                         R30 R30 K59 ["getNextOrder"]
      227 CALL                             R30 1 1
      228 SETTABLEKS                       R30 R29 K24 ["LayoutOrder"]
      230 GETIMPORT                        R30 K67 [UDim2.new]
      232 LOADN                            R31 1
      233 LOADN                            R32 0
      234 LOADN                            R33 0
      235 LOADN                            R34 1
      236 CALL                             R30 4 1
      237 SETTABLEKS                       R30 R29 K62 ["Size"]
      239 DUPTABLE                         R30 K69 [{"Border"}]
      240 GETUPVAL                         R31 2
      241 GETTABLEKS                       R31 R31 K20 ["createElement"]
      243 LOADK                            R32 K61 ["Frame"]
      244 DUPTABLE                         R33 K75 [{["AnchorPoint"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["Position"], ["Size"]}]
      245 GETIMPORT                        R34 K77 [Vector2.new]
      247 LOADN                            R35 1
      248 LOADK                            R36 K78 [0.5]
      249 CALL                             R34 2 1
      250 SETTABLEKS                       R34 R33 K70 ["AnchorPoint"]
      252 GETTABLEKS                       R34 R4 K79 ["BorderColor"]
      254 SETTABLEKS                       R34 R33 K71 ["BackgroundColor3"]
      256 GETIMPORT                        R34 K67 [UDim2.new]
      258 LOADN                            R35 1
      259 GETUPVAL                         R36 3
      260 GETTABLEKS                       R36 R36 K50 ["HEADER_RIGHT_PADDING"]
      262 LOADN                            R37 0
      263 LOADN                            R38 0
      264 CALL                             R34 4 1
      265 SETTABLEKS                       R34 R33 K74 ["Position"]
      267 GETIMPORT                        R34 K67 [UDim2.new]
      269 LOADN                            R35 1
      270 MOVE                             R36 R20
      271 LOADN                            R37 0
      272 LOADN                            R38 1
      273 CALL                             R34 4 1
      274 SETTABLEKS                       R34 R33 K62 ["Size"]
      276 CALL                             R31 2 1
      277 SETTABLEKS                       R31 R30 K68 ["Border"]
      279 CALL                             R27 3 1
      280 SETTABLE                         R27 R15 R26
      281 FORGLOOP                         R21 2 [inext] ; [-90]
      283 JUMPIFNOT                        R19 ; [+7]
      284 MOVE                             R23 R4
      285 MOVE                             R24 R13
      286 NAMECALL                         R21 R0 K46 ["createLabel"]
      288 CALL                             R21 3 1
      289 SETTABLEKS                       R21 R15 K16 ["UpToDate"]
      291 GETIMPORT                        R21 K52 [ipairs]
      293 MOVE                             R22 R17
      294 CALL                             R21 1 3
      295 FORGPREP_INEXT                   R21
      296 GETTABLEKS                       R27 R25 K53 ["assetId"]
      298 LOADK                            R28 K54 ["_Entry"]
      299 CONCAT                           R26 R27 R28
      300 GETUPVAL                         R27 2
      301 GETTABLEKS                       R27 R27 K20 ["createElement"]
      303 GETUPVAL                         R28 4
      304 DUPTABLE                         R29 K81 [{["LayoutOrder"], ["data"], ["isUpdated"] = True, ["onPluginUninstalled"]}]
      305 GETTABLEKS                       R30 R0 K1 ["order"]
      307 NAMECALL                         R30 R30 K59 ["getNextOrder"]
      309 CALL                             R30 1 1
      310 SETTABLEKS                       R30 R29 K24 ["LayoutOrder"]
      312 SETTABLEKS                       R25 R29 K55 ["data"]
      314 SETTABLEKS                       R11 R29 K12 ["onPluginUninstalled"]
      316 CALL                             R27 2 1
      317 SETTABLE                         R27 R15 R26
      318 GETTABLEKS                       R27 R25 K53 ["assetId"]
      320 LOADK                            R28 K60 ["_Border"]
      321 CONCAT                           R26 R27 R28
      322 GETUPVAL                         R27 2
      323 GETTABLEKS                       R27 R27 K20 ["createElement"]
      325 LOADK                            R28 K61 ["Frame"]
      326 DUPTABLE                         R29 K65 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
      327 GETTABLEKS                       R30 R0 K1 ["order"]
      329 NAMECALL                         R30 R30 K59 ["getNextOrder"]
      331 CALL                             R30 1 1
      332 SETTABLEKS                       R30 R29 K24 ["LayoutOrder"]
      334 GETIMPORT                        R30 K67 [UDim2.new]
      336 LOADN                            R31 1
      337 LOADN                            R32 0
      338 LOADN                            R33 0
      339 LOADN                            R34 1
      340 CALL                             R30 4 1
      341 SETTABLEKS                       R30 R29 K62 ["Size"]
      343 DUPTABLE                         R30 K69 [{"Border"}]
      344 GETUPVAL                         R31 2
      345 GETTABLEKS                       R31 R31 K20 ["createElement"]
      347 LOADK                            R32 K61 ["Frame"]
      348 DUPTABLE                         R33 K75 [{["AnchorPoint"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["Position"], ["Size"]}]
      349 GETIMPORT                        R34 K77 [Vector2.new]
      351 LOADN                            R35 1
      352 LOADK                            R36 K78 [0.5]
      353 CALL                             R34 2 1
      354 SETTABLEKS                       R34 R33 K70 ["AnchorPoint"]
      356 GETTABLEKS                       R34 R4 K79 ["BorderColor"]
      358 SETTABLEKS                       R34 R33 K71 ["BackgroundColor3"]
      360 GETIMPORT                        R34 K67 [UDim2.new]
      362 LOADN                            R35 1
      363 GETUPVAL                         R36 3
      364 GETTABLEKS                       R36 R36 K50 ["HEADER_RIGHT_PADDING"]
      366 LOADN                            R37 0
      367 LOADN                            R38 0
      368 CALL                             R34 4 1
      369 SETTABLEKS                       R34 R33 K74 ["Position"]
      371 GETIMPORT                        R34 K67 [UDim2.new]
      373 LOADN                            R35 1
      374 MOVE                             R36 R20
      375 LOADN                            R37 0
      376 LOADN                            R38 1
      377 CALL                             R34 4 1
      378 SETTABLEKS                       R34 R33 K62 ["Size"]
      380 CALL                             R31 2 1
      381 SETTABLEKS                       R31 R30 K68 ["Border"]
      383 CALL                             R27 3 1
      384 SETTABLE                         R27 R15 R26
      385 FORGLOOP                         R21 2 [inext] ; [-90]
      387 LENGTH                           R21 R18
      388 LOADN                            R22 0
      389 JUMPIFNOTLT                      R22 R21 ; [+8]
      391 MOVE                             R23 R4
      392 MOVE                             R24 R14
      393 NAMECALL                         R21 R0 K82 ["createLocalPluginsHeader"]
      395 CALL                             R21 3 1
      396 SETTABLEKS                       R21 R15 K17 ["LocalPlugins"]
      398 GETIMPORT                        R21 K52 [ipairs]
      400 MOVE                             R22 R18
      401 CALL                             R21 1 3
      402 FORGPREP_INEXT                   R21
      403 GETTABLEKS                       R27 R25 K83 ["pluginId"]
      405 LOADK                            R28 K54 ["_Entry"]
      406 CONCAT                           R26 R27 R28
      407 GETUPVAL                         R27 2
      408 GETTABLEKS                       R27 R27 K20 ["createElement"]
      410 GETUPVAL                         R28 5
      411 DUPTABLE                         R29 K84 [{"LayoutOrder", "data"}]
      412 GETTABLEKS                       R30 R0 K1 ["order"]
      414 NAMECALL                         R30 R30 K59 ["getNextOrder"]
      416 CALL                             R30 1 1
      417 SETTABLEKS                       R30 R29 K24 ["LayoutOrder"]
      419 SETTABLEKS                       R25 R29 K55 ["data"]
      421 CALL                             R27 2 1
      422 SETTABLE                         R27 R15 R26
      423 GETTABLEKS                       R27 R25 K83 ["pluginId"]
      425 LOADK                            R28 K60 ["_Border"]
      426 CONCAT                           R26 R27 R28
      427 GETUPVAL                         R27 2
      428 GETTABLEKS                       R27 R27 K20 ["createElement"]
      430 LOADK                            R28 K61 ["Frame"]
      431 DUPTABLE                         R29 K65 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
      432 GETTABLEKS                       R30 R0 K1 ["order"]
      434 NAMECALL                         R30 R30 K59 ["getNextOrder"]
      436 CALL                             R30 1 1
      437 SETTABLEKS                       R30 R29 K24 ["LayoutOrder"]
      439 GETIMPORT                        R30 K67 [UDim2.new]
      441 LOADN                            R31 1
      442 LOADN                            R32 0
      443 LOADN                            R33 0
      444 LOADN                            R34 1
      445 CALL                             R30 4 1
      446 SETTABLEKS                       R30 R29 K62 ["Size"]
      448 DUPTABLE                         R30 K69 [{"Border"}]
      449 GETUPVAL                         R31 2
      450 GETTABLEKS                       R31 R31 K20 ["createElement"]
      452 LOADK                            R32 K61 ["Frame"]
      453 DUPTABLE                         R33 K75 [{["AnchorPoint"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["Position"], ["Size"]}]
      454 GETIMPORT                        R34 K77 [Vector2.new]
      456 LOADN                            R35 1
      457 LOADK                            R36 K78 [0.5]
      458 CALL                             R34 2 1
      459 SETTABLEKS                       R34 R33 K70 ["AnchorPoint"]
      461 GETTABLEKS                       R34 R4 K79 ["BorderColor"]
      463 SETTABLEKS                       R34 R33 K71 ["BackgroundColor3"]
      465 GETIMPORT                        R34 K67 [UDim2.new]
      467 LOADN                            R35 1
      468 GETUPVAL                         R36 3
      469 GETTABLEKS                       R36 R36 K50 ["HEADER_RIGHT_PADDING"]
      471 LOADN                            R37 0
      472 LOADN                            R38 0
      473 CALL                             R34 4 1
      474 SETTABLEKS                       R34 R33 K74 ["Position"]
      476 GETIMPORT                        R34 K67 [UDim2.new]
      478 LOADN                            R35 1
      479 GETUPVAL                         R37 3
      480 GETTABLEKS                       R37 R37 K50 ["HEADER_RIGHT_PADDING"]
      482 MULK                             R36 R37 K49 [2]
      483 LOADN                            R37 0
      484 LOADN                            R38 1
      485 CALL                             R34 4 1
      486 SETTABLEKS                       R34 R33 K62 ["Size"]
      488 CALL                             R31 2 1
      489 SETTABLEKS                       R31 R30 K68 ["Border"]
      491 CALL                             R27 3 1
      492 SETTABLE                         R27 R15 R26
      493 FORGLOOP                         R21 2 [inext] ; [-91]
      495 GETUPVAL                         R21 2
      496 GETTABLEKS                       R21 R21 K20 ["createElement"]
      498 LOADK                            R22 K85 ["ScrollingFrame"]
      499 DUPTABLE                         R23 K96 [{["Size"], ["CanvasSize"], ["Position"], ["AnchorPoint"], ["BackgroundColor3"], ["TopImage"] = "rbxasset://textures/StudioToolbox/ScrollBarTop.png", ["MidImage"] = "rbxasset://textures/StudioToolbox/ScrollBarMiddle.png", ["BottomImage"] = "rbxasset://textures/StudioToolbox/ScrollBarBottom.png", ["BorderSizePixel"] = 0, ["ScrollBarImageColor3"], ["ScrollBarThickness"], ["ScrollBarImageTransparency"]}]
      500 SETTABLEKS                       R9 R23 K62 ["Size"]
      502 GETIMPORT                        R24 K98 [UDim2.fromOffset]
      504 LOADN                            R25 0
      505 MOVE                             R26 R5
      506 CALL                             R24 2 1
      507 SETTABLEKS                       R24 R23 K86 ["CanvasSize"]
      509 SETTABLEKS                       R8 R23 K74 ["Position"]
      511 SETTABLEKS                       R10 R23 K70 ["AnchorPoint"]
      513 GETTABLEKS                       R24 R4 K99 ["BackgroundColor"]
      515 SETTABLEKS                       R24 R23 K71 ["BackgroundColor3"]
      517 GETTABLEKS                       R24 R4 K100 ["ScrollbarColor"]
      519 SETTABLEKS                       R24 R23 K93 ["ScrollBarImageColor3"]
      521 GETTABLEKS                       R24 R4 K101 ["ScrollbarSize"]
      523 SETTABLEKS                       R24 R23 K94 ["ScrollBarThickness"]
      525 GETTABLEKS                       R24 R4 K102 ["ScrollbarTransparency"]
      527 SETTABLEKS                       R24 R23 K95 ["ScrollBarImageTransparency"]
      529 MOVE                             R24 R15
      530 CALL                             R21 3 -1
      531 RETURN                           R21 -1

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
       26 GETTABLEKS                       R4 R4 K9 ["Framework"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R3 K10 ["Util"]
       31 GETIMPORT                        R5 K6 [require]
       33 GETTABLEKS                       R6 R0 K11 ["Src"]
       35 GETTABLEKS                       R6 R6 K12 ["Components"]
       37 GETTABLEKS                       R6 R6 K13 ["PluginEntry"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K6 [require]
       42 GETTABLEKS                       R7 R0 K11 ["Src"]
       44 GETTABLEKS                       R7 R7 K10 ["Util"]
       46 GETTABLEKS                       R7 R7 K14 ["Constants"]
       48 CALL                             R6 1 1
       49 GETTABLEKS                       R7 R4 K15 ["LayoutOrderIterator"]
       51 GETIMPORT                        R8 K6 [require]
       53 GETTABLEKS                       R9 R0 K7 ["Packages"]
       55 GETTABLEKS                       R9 R9 K9 ["Framework"]
       57 CALL                             R8 1 1
       58 GETTABLEKS                       R8 R8 K16 ["ContextServices"]
       60 GETTABLEKS                       R9 R8 K17 ["withContext"]
       62 GETIMPORT                        R10 K6 [require]
       64 GETTABLEKS                       R11 R1 K11 ["Src"]
       66 GETTABLEKS                       R11 R11 K18 ["Flags"]
       68 GETTABLEKS                       R11 R11 K19 ["getFFlagVirtualFileSystem"]
       70 CALL                             R10 1 1
       71 GETIMPORT                        R11 K6 [require]
       73 GETTABLEKS                       R12 R0 K11 ["Src"]
       75 GETTABLEKS                       R12 R12 K10 ["Util"]
       77 GETTABLEKS                       R12 R12 K20 ["PluginManagementApi"]
       79 CALL                             R11 1 1
       80 GETTABLEKS                       R12 R2 K21 ["Component"]
       82 LOADK                            R14 K22 ["PluginHolder"]
       83 NAMECALL                         R12 R12 K23 ["extend"]
       85 CALL                             R12 2 1
       86 MOVE                             R13 R10
       87 CALL                             R13 0 1
       88 JUMPIFNOT                        R13 ; [+5]
       89 GETTABLEKS                       R14 R3 K24 ["UI"]
       91 GETTABLEKS                       R14 R14 K25 ["Button"]
       93 JUMP                             ; [+1]
       94 LOADNIL                          R14
       95 JUMPIFNOT                        R13 ; [+10]
       96 GETIMPORT                        R15 K6 [require]
       98 GETTABLEKS                       R16 R0 K11 ["Src"]
      100 GETTABLEKS                       R16 R16 K12 ["Components"]
      102 GETTABLEKS                       R16 R16 K26 ["LocalPluginEntry"]
      104 CALL                             R15 1 1
      105 JUMP                             ; [+1]
      106 LOADNIL                          R15
      107 JUMPIFNOT                        R13 ; [+8]
      108 GETTABLEKS                       R16 R4 K27 ["StudioUri"]
      110 GETTABLEKS                       R16 R16 K28 ["fromAction"]
      112 LOADK                            R17 K3 ["PluginManagement"]
      113 LOADK                            R18 K29 ["OpenLocalPluginsFolder"]
      114 CALL                             R16 2 1
      115 JUMP                             ; [+1]
      116 LOADNIL                          R16
      117 DUPCLOSURE                       R17 K30 [PROTO_1]
      118 DUPCLOSURE                       R18 K31 [PROTO_4]
      119 CAPTURE                          VAL R13
      120 CAPTURE                          VAL R16
      121 SETTABLEKS                       R18 R12 K32 ["init"]
      123 DUPCLOSURE                       R18 K33 [PROTO_5]
      124 CAPTURE                          VAL R2
      125 CAPTURE                          VAL R6
      126 SETTABLEKS                       R18 R12 K34 ["createLabel"]
      128 DUPCLOSURE                       R18 K35 [PROTO_6]
      129 CAPTURE                          VAL R2
      130 CAPTURE                          VAL R6
      131 CAPTURE                          VAL R14
      132 SETTABLEKS                       R18 R12 K36 ["createLocalPluginsHeader"]
      134 DUPCLOSURE                       R18 K37 [PROTO_7]
      135 CAPTURE                          VAL R7
      136 CAPTURE                          VAL R13
      137 CAPTURE                          VAL R2
      138 CAPTURE                          VAL R6
      139 CAPTURE                          VAL R5
      140 CAPTURE                          VAL R15
      141 SETTABLEKS                       R18 R12 K38 ["render"]
      143 MOVE                             R18 R9
      144 DUPTABLE                         R19 K42 [{"Localization", "Plugin", "Stylizer", "PluginManagementApi"}]
      145 GETTABLEKS                       R20 R8 K39 ["Localization"]
      147 SETTABLEKS                       R20 R19 K39 ["Localization"]
      149 GETTABLEKS                       R20 R8 K40 ["Plugin"]
      151 SETTABLEKS                       R20 R19 K40 ["Plugin"]
      153 GETTABLEKS                       R20 R8 K41 ["Stylizer"]
      155 SETTABLEKS                       R20 R19 K41 ["Stylizer"]
      157 SETTABLEKS                       R11 R19 K20 ["PluginManagementApi"]
      159 CALL                             R18 1 1
      160 MOVE                             R19 R12
      161 CALL                             R18 1 1
      162 MOVE                             R12 R18
      163 RETURN                           R12 1
