PROTO_0:
        0 LOADNIL                          R1
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["mock"]
        5 CALL                             R2 0 1
        6 MOVE                             R1 R2
        7 JUMP                             ; [+7]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K1 ["new"]
       11 GETUPVAL                         R3 1
       12 GETUPVAL                         R4 2
       13 CALL                             R2 2 1
       14 MOVE                             R1 R2
       15 GETUPVAL                         R4 3
       16 NAMECALL                         R2 R1 K2 ["extend"]
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Dash"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["Style"]
       25 GETTABLEKS                       R4 R3 K9 ["Colors"]
       27 GETTABLEKS                       R5 R3 K10 ["Themes"]
       29 GETTABLEKS                       R5 R5 K11 ["StudioTheme"]
       31 GETTABLEKS                       R6 R3 K12 ["StyleKey"]
       33 GETTABLEKS                       R7 R3 K13 ["ComponentSymbols"]
       35 GETTABLEKS                       R8 R3 K14 ["getRawComponentStyle"]
       37 GETTABLEKS                       R9 R2 K15 ["Util"]
       39 GETTABLEKS                       R10 R9 K16 ["StyleModifier"]
       41 GETIMPORT                        R11 K4 [require]
       43 GETTABLEKS                       R12 R0 K17 ["Src"]
       45 GETTABLEKS                       R12 R12 K18 ["Utility"]
       47 GETTABLEKS                       R12 R12 K19 ["AlignmentMode"]
       49 CALL                             R11 1 1
       50 GETTABLEKS                       R12 R1 K20 ["join"]
       52 GETIMPORT                        R13 K23 [string.format]
       54 LOADK                            R14 K24 ["rbxasset://studio_svg_textures/Lua/AlignTool/%s/Large/"]
       55 LOADK                            R15 K25 ["Light"]
       56 CALL                             R13 2 1
       57 GETIMPORT                        R14 K23 [string.format]
       59 LOADK                            R15 K24 ["rbxasset://studio_svg_textures/Lua/AlignTool/%s/Large/"]
       60 LOADK                            R16 K26 ["Dark"]
       61 CALL                             R14 2 1
       62 GETIMPORT                        R15 K23 [string.format]
       64 LOADK                            R16 K27 ["rbxasset://studio_svg_textures/Shared/Navigation/%s/Standard/"]
       65 LOADK                            R17 K25 ["Light"]
       66 CALL                             R15 2 1
       67 GETIMPORT                        R16 K23 [string.format]
       69 LOADK                            R17 K27 ["rbxasset://studio_svg_textures/Shared/Navigation/%s/Standard/"]
       70 LOADK                            R18 K26 ["Dark"]
       71 CALL                             R16 2 1
       72 NEWTABLE                         R17 8 0
       74 GETTABLEKS                       R18 R6 K28 ["HelpIconColor"]
       76 GETTABLEKS                       R19 R4 K29 ["Gray_Light"]
       78 SETTABLE                         R19 R17 R18
       79 GETTABLEKS                       R18 R6 K30 ["SelectableButtonBorderColor"]
       81 GETTABLEKS                       R19 R4 K31 ["Gray"]
       83 SETTABLE                         R19 R17 R18
       84 GETTABLEKS                       R18 R6 K32 ["SelectableButtonSelectedColor"]
       86 GETTABLEKS                       R19 R4 K33 ["Gray_Mid"]
       88 SETTABLE                         R19 R17 R18
       89 GETTABLEKS                       R18 R6 K34 ["ModeButtonMin"]
       91 MOVE                             R20 R14
       92 LOADK                            R21 K35 ["AlignMin.png"]
       93 CONCAT                           R19 R20 R21
       94 SETTABLE                         R19 R17 R18
       95 GETTABLEKS                       R18 R6 K36 ["ModeButtonCenter"]
       97 MOVE                             R20 R14
       98 LOADK                            R21 K37 ["AlignCenter.png"]
       99 CONCAT                           R19 R20 R21
      100 SETTABLE                         R19 R17 R18
      101 GETTABLEKS                       R18 R6 K38 ["ModeButtonMax"]
      103 MOVE                             R20 R14
      104 LOADK                            R21 K39 ["AlignMax.png"]
      105 CONCAT                           R19 R20 R21
      106 SETTABLE                         R19 R17 R18
      107 GETTABLEKS                       R18 R6 K40 ["Help"]
      109 MOVE                             R20 R16
      110 LOADK                            R21 K41 ["Help.png"]
      111 CONCAT                           R19 R20 R21
      112 SETTABLE                         R19 R17 R18
      113 NEWTABLE                         R18 8 0
      115 GETTABLEKS                       R19 R6 K28 ["HelpIconColor"]
      117 GETIMPORT                        R20 K44 [Color3.fromRGB]
      119 LOADN                            R21 184
      120 LOADN                            R22 184
      121 LOADN                            R23 184
      122 CALL                             R20 3 1
      123 SETTABLE                         R20 R18 R19
      124 GETTABLEKS                       R19 R6 K30 ["SelectableButtonBorderColor"]
      126 GETTABLEKS                       R20 R4 K29 ["Gray_Light"]
      128 SETTABLE                         R20 R18 R19
      129 GETTABLEKS                       R19 R6 K32 ["SelectableButtonSelectedColor"]
      131 GETTABLEKS                       R20 R4 K45 ["Gray_Lighter"]
      133 SETTABLE                         R20 R18 R19
      134 GETTABLEKS                       R19 R6 K34 ["ModeButtonMin"]
      136 MOVE                             R21 R13
      137 LOADK                            R22 K35 ["AlignMin.png"]
      138 CONCAT                           R20 R21 R22
      139 SETTABLE                         R20 R18 R19
      140 GETTABLEKS                       R19 R6 K36 ["ModeButtonCenter"]
      142 MOVE                             R21 R13
      143 LOADK                            R22 K37 ["AlignCenter.png"]
      144 CONCAT                           R20 R21 R22
      145 SETTABLE                         R20 R18 R19
      146 GETTABLEKS                       R19 R6 K38 ["ModeButtonMax"]
      148 MOVE                             R21 R13
      149 LOADK                            R22 K39 ["AlignMax.png"]
      150 CONCAT                           R20 R21 R22
      151 SETTABLE                         R20 R18 R19
      152 GETTABLEKS                       R19 R6 K40 ["Help"]
      154 MOVE                             R21 R15
      155 LOADK                            R22 K41 ["Help.png"]
      156 CONCAT                           R20 R21 R22
      157 SETTABLE                         R20 R18 R19
      158 NEWTABLE                         R19 16 0
      160 GETIMPORT                        R20 K48 [UDim.new]
      162 LOADN                            R21 0
      163 LOADN                            R22 15
      164 CALL                             R20 2 1
      165 SETTABLEKS                       R20 R19 K49 ["SectionPadding"]
      167 GETIMPORT                        R20 K48 [UDim.new]
      169 LOADN                            R21 0
      170 LOADN                            R22 10
      171 CALL                             R20 2 1
      172 SETTABLEKS                       R20 R19 K50 ["SectionContentPadding"]
      174 GETIMPORT                        R20 K48 [UDim.new]
      176 LOADN                            R21 0
      177 LOADN                            R22 6
      178 CALL                             R20 2 1
      179 SETTABLEKS                       R20 R19 K51 ["SectionContentPaddingCompact"]
      181 NEWTABLE                         R20 0 3
      183 DUPTABLE                         R21 K54 [{"Image", "Mode"}]
      184 GETTABLEKS                       R22 R6 K34 ["ModeButtonMin"]
      186 SETTABLEKS                       R22 R21 K52 ["Image"]
      188 GETTABLEKS                       R22 R11 K55 ["Min"]
      190 SETTABLEKS                       R22 R21 K53 ["Mode"]
      192 SETTABLEN                        R21 R20 1
      193 DUPTABLE                         R21 K54 [{"Image", "Mode"}]
      194 GETTABLEKS                       R22 R6 K36 ["ModeButtonCenter"]
      196 SETTABLEKS                       R22 R21 K52 ["Image"]
      198 GETTABLEKS                       R22 R11 K56 ["Center"]
      200 SETTABLEKS                       R22 R21 K53 ["Mode"]
      202 SETTABLEN                        R21 R20 2
      203 DUPTABLE                         R21 K54 [{"Image", "Mode"}]
      204 GETTABLEKS                       R22 R6 K38 ["ModeButtonMax"]
      206 SETTABLEKS                       R22 R21 K52 ["Image"]
      208 GETTABLEKS                       R22 R11 K57 ["Max"]
      210 SETTABLEKS                       R22 R21 K53 ["Mode"]
      212 SETTABLEN                        R21 R20 3
      213 SETTABLEKS                       R20 R19 K58 ["ModeButtons"]
      215 DUPTABLE                         R20 K62 [{"ErrorTextColor", "WarningTextColor", "InfoTextColor"}]
      216 GETTABLEKS                       R21 R6 K63 ["ErrorText"]
      218 SETTABLEKS                       R21 R20 K59 ["ErrorTextColor"]
      220 GETTABLEKS                       R21 R6 K64 ["WarningText"]
      222 SETTABLEKS                       R21 R20 K60 ["WarningTextColor"]
      224 GETTABLEKS                       R21 R6 K65 ["MainText"]
      226 SETTABLEKS                       R21 R20 K61 ["InfoTextColor"]
      228 SETTABLEKS                       R20 R19 K66 ["InfoLabel"]
      230 DUPTABLE                         R20 K71 [{["ListItemPadding"], ["Padding"] = 10, ["PrimaryButtonSize"]}]
      231 GETIMPORT                        R21 K48 [UDim.new]
      233 LOADN                            R22 0
      234 LOADN                            R23 10
      235 CALL                             R21 2 1
      236 SETTABLEKS                       R21 R20 K67 ["ListItemPadding"]
      238 GETIMPORT                        R21 K74 [UDim2.fromOffset]
      240 LOADN                            R22 160
      241 LOADN                            R23 32
      242 CALL                             R21 2 1
      243 SETTABLEKS                       R21 R20 K70 ["PrimaryButtonSize"]
      245 SETTABLEKS                       R20 R19 K75 ["MainView"]
      247 DUPTABLE                         R20 K77 [{"HelpIconPadding"}]
      248 GETIMPORT                        R21 K48 [UDim.new]
      250 LOADN                            R22 0
      251 LOADN                            R23 2
      252 CALL                             R21 2 1
      253 SETTABLEKS                       R21 R20 K76 ["HelpIconPadding"]
      255 SETTABLEKS                       R20 R19 K78 ["RelativeToSetting"]
      257 DUPTABLE                         R20 K84 [{["ItemContentPadding"], ["ItemPaddingHorizontal"], ["ItemPaddingVertical"], ["MaximumLabelWidth"] = 100, ["SectionPadding"]}]
      258 GETIMPORT                        R21 K48 [UDim.new]
      260 LOADN                            R22 0
      261 LOADN                            R23 10
      262 CALL                             R21 2 1
      263 SETTABLEKS                       R21 R20 K79 ["ItemContentPadding"]
      265 GETIMPORT                        R21 K48 [UDim.new]
      267 LOADN                            R22 0
      268 LOADN                            R23 15
      269 CALL                             R21 2 1
      270 SETTABLEKS                       R21 R20 K80 ["ItemPaddingHorizontal"]
      272 GETIMPORT                        R21 K48 [UDim.new]
      274 LOADN                            R22 0
      275 LOADN                            R23 8
      276 CALL                             R21 2 1
      277 SETTABLEKS                       R21 R20 K81 ["ItemPaddingVertical"]
      279 GETIMPORT                        R21 K48 [UDim.new]
      281 LOADN                            R22 0
      282 LOADN                            R23 15
      283 CALL                             R21 2 1
      284 SETTABLEKS                       R21 R20 K49 ["SectionPadding"]
      286 SETTABLEKS                       R20 R19 K85 ["LabeledElementList"]
      288 GETTABLEKS                       R20 R7 K86 ["Button"]
      290 MOVE                             R21 R12
      291 MOVE                             R22 R8
      292 LOADK                            R23 K86 ["Button"]
      293 CALL                             R22 1 1
      294 NEWTABLE                         R23 1 0
      296 NEWTABLE                         R24 4 0
      298 DUPTABLE                         R25 K90 [{["BorderSize"] = 1, ["Transparency"] = 1}]
      299 SETTABLEKS                       R25 R24 K91 ["BackgroundStyle"]
      301 GETTABLEKS                       R25 R10 K92 ["Hover"]
      303 DUPTABLE                         R26 K93 [{"BackgroundStyle"}]
      304 DUPTABLE                         R27 K97 [{["BorderColor"], ["BorderSize"] = 1, ["Color"], ["Transparency"] = 0}]
      305 GETTABLEKS                       R28 R6 K30 ["SelectableButtonBorderColor"]
      307 SETTABLEKS                       R28 R27 K94 ["BorderColor"]
      309 GETTABLEKS                       R28 R6 K98 ["ButtonHover"]
      311 SETTABLEKS                       R28 R27 K95 ["Color"]
      313 SETTABLEKS                       R27 R26 K91 ["BackgroundStyle"]
      315 SETTABLE                         R26 R24 R25
      316 GETTABLEKS                       R25 R10 K99 ["Selected"]
      318 DUPTABLE                         R26 K93 [{"BackgroundStyle"}]
      319 DUPTABLE                         R27 K97 [{["BorderColor"], ["BorderSize"] = 1, ["Color"], ["Transparency"] = 0}]
      320 GETTABLEKS                       R28 R6 K30 ["SelectableButtonBorderColor"]
      322 SETTABLEKS                       R28 R27 K94 ["BorderColor"]
      324 GETTABLEKS                       R28 R6 K32 ["SelectableButtonSelectedColor"]
      326 SETTABLEKS                       R28 R27 K95 ["Color"]
      328 SETTABLEKS                       R27 R26 K91 ["BackgroundStyle"]
      330 SETTABLE                         R26 R24 R25
      331 SETTABLEKS                       R24 R23 K100 ["&Selectable"]
      333 CALL                             R21 2 1
      334 SETTABLE                         R21 R19 R20
      335 GETTABLEKS                       R20 R7 K52 ["Image"]
      337 MOVE                             R21 R12
      338 MOVE                             R22 R8
      339 LOADK                            R23 K52 ["Image"]
      340 CALL                             R22 1 1
      341 NEWTABLE                         R23 1 0
      343 NEWTABLE                         R24 8 0
      345 GETIMPORT                        R25 K102 [Vector2.new]
      347 LOADK                            R26 K103 [0.5]
      348 LOADK                            R27 K103 [0.5]
      349 CALL                             R25 2 1
      350 SETTABLEKS                       R25 R24 K104 ["AnchorPoint"]
      352 GETTABLEKS                       R25 R6 K28 ["HelpIconColor"]
      354 SETTABLEKS                       R25 R24 K95 ["Color"]
      356 GETTABLEKS                       R25 R6 K40 ["Help"]
      358 SETTABLEKS                       R25 R24 K52 ["Image"]
      360 GETIMPORT                        R25 K106 [UDim2.fromScale]
      362 LOADK                            R26 K103 [0.5]
      363 LOADK                            R27 K103 [0.5]
      364 CALL                             R25 2 1
      365 SETTABLEKS                       R25 R24 K107 ["Position"]
      367 GETIMPORT                        R25 K74 [UDim2.fromOffset]
      369 LOADN                            R26 14
      370 LOADN                            R27 14
      371 CALL                             R25 2 1
      372 SETTABLEKS                       R25 R24 K108 ["Size"]
      374 GETTABLEKS                       R25 R10 K109 ["Disabled"]
      376 DUPTABLE                         R26 K110 [{["Transparency"] = 0.5}]
      377 SETTABLE                         R26 R24 R25
      378 SETTABLEKS                       R24 R23 K111 ["&HelpIcon"]
      380 CALL                             R21 2 1
      381 SETTABLE                         R21 R19 R20
      382 DUPCLOSURE                       R20 K112 [PROTO_0]
      383 CAPTURE                          VAL R5
      384 CAPTURE                          VAL R17
      385 CAPTURE                          VAL R18
      386 CAPTURE                          VAL R19
      387 RETURN                           R20 1
