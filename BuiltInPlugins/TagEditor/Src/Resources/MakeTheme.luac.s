PROTO_0:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 GETUPVAL                         R3 1
        3 DUPTABLE                         R4 K4 [{[1] = "rbxasset://textures/TagEditor/VisibilityOnDarkTheme.png", ["VisibleOffIcon"] = "rbxasset://textures/TagEditor/VisibilityOffDarkTheme.png"}]
        4 CALL                             R2 2 1
        5 GETUPVAL                         R3 0
        6 GETUPVAL                         R4 2
        7 DUPTABLE                         R5 K7 [{[1] = "rbxasset://textures/TagEditor/VisibilityOnLightTheme.png", ["VisibleOffIcon"] = "rbxasset://textures/TagEditor/VisibilityOffLightTheme.png"}]
        8 CALL                             R3 2 1
        9 JUMPIFNOT                        R0 ; [+8]
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K8 ["mock"]
       13 MOVE                             R5 R2
       14 MOVE                             R6 R3
       15 CALL                             R4 2 1
       16 MOVE                             R1 R4
       17 JUMP                             ; [+7]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K9 ["new"]
       21 MOVE                             R5 R2
       22 MOVE                             R6 R3
       23 CALL                             R4 2 1
       24 MOVE                             R1 R4
       25 GETUPVAL                         R6 4
       26 NAMECALL                         R4 R1 K10 ["extend"]
       28 CALL                             R4 2 -1
       29 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Dash"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["join"]
       25 GETTABLEKS                       R4 R1 K9 ["Style"]
       27 GETTABLEKS                       R5 R4 K10 ["Themes"]
       29 GETTABLEKS                       R5 R5 K11 ["StudioTheme"]
       31 GETTABLEKS                       R6 R4 K10 ["Themes"]
       33 GETTABLEKS                       R6 R6 K12 ["DarkTheme"]
       35 GETTABLEKS                       R7 R4 K10 ["Themes"]
       37 GETTABLEKS                       R7 R7 K13 ["LightTheme"]
       39 GETTABLEKS                       R8 R4 K10 ["Themes"]
       41 GETTABLEKS                       R8 R8 K14 ["BaseTheme"]
       43 GETTABLEKS                       R9 R4 K15 ["StyleKey"]
       45 GETTABLEKS                       R10 R4 K16 ["ComponentSymbols"]
       47 LOADK                            R13 K17 ["Icon"]
       48 NAMECALL                         R11 R10 K18 ["add"]
       50 CALL                             R11 2 0
       51 NEWTABLE                         R11 32 0
       53 GETTABLEKS                       R12 R10 K19 ["Checkbox"]
       55 MOVE                             R13 R3
       56 GETTABLEKS                       R15 R10 K19 ["Checkbox"]
       58 GETTABLE                         R14 R8 R15
       59 DUPTABLE                         R15 K22 [{["Spacing"] = 8}]
       60 CALL                             R13 2 1
       61 SETTABLE                         R13 R11 R12
       62 GETTABLEKS                       R12 R10 K23 ["IconButton"]
       64 MOVE                             R13 R3
       65 GETTABLEKS                       R15 R10 K23 ["IconButton"]
       67 GETTABLE                         R14 R8 R15
       68 NEWTABLE                         R15 8 0
       70 GETTABLEKS                       R16 R9 K24 ["TextPrimary"]
       72 SETTABLEKS                       R16 R15 K25 ["IconColor"]
       74 GETTABLEKS                       R16 R9 K26 ["ForegroundMain"]
       76 SETTABLEKS                       R16 R15 K27 ["Background"]
       78 GETIMPORT                        R16 K30 [UDim2.fromOffset]
       80 LOADN                            R17 24
       81 LOADN                            R18 24
       82 CALL                             R16 2 1
       83 SETTABLEKS                       R16 R15 K31 ["Size"]
       85 MOVE                             R16 R3
       86 GETTABLEKS                       R18 R10 K23 ["IconButton"]
       88 GETTABLE                         R17 R8 R18
       89 DUPTABLE                         R18 K34 [{["IconColor"], ["BackgroundStyle"] = "None", ["Size"]}]
       90 GETTABLEKS                       R19 R9 K35 ["ButtonDisabled"]
       92 SETTABLEKS                       R19 R18 K25 ["IconColor"]
       94 GETIMPORT                        R19 K30 [UDim2.fromOffset]
       96 LOADN                            R20 24
       97 LOADN                            R21 24
       98 CALL                             R19 2 1
       99 SETTABLEKS                       R19 R18 K31 ["Size"]
      101 CALL                             R16 2 1
      102 SETTABLEKS                       R16 R15 K36 ["&Disabled"]
      104 MOVE                             R16 R3
      105 GETTABLEKS                       R18 R10 K23 ["IconButton"]
      107 GETTABLE                         R17 R8 R18
      108 DUPTABLE                         R18 K38 [{"TextColor", "IconColor", "Size"}]
      109 GETTABLEKS                       R19 R9 K39 ["DimmedText"]
      111 SETTABLEKS                       R19 R18 K37 ["TextColor"]
      113 GETTABLEKS                       R19 R9 K24 ["TextPrimary"]
      115 SETTABLEKS                       R19 R18 K25 ["IconColor"]
      117 GETIMPORT                        R19 K30 [UDim2.fromOffset]
      119 LOADN                            R20 24
      120 LOADN                            R21 24
      121 CALL                             R19 2 1
      122 SETTABLEKS                       R19 R18 K31 ["Size"]
      124 CALL                             R16 2 1
      125 SETTABLEKS                       R16 R15 K40 ["&ToggledOff"]
      127 CALL                             R13 2 1
      128 SETTABLE                         R13 R11 R12
      129 GETTABLEKS                       R12 R10 K41 ["Pane"]
      131 MOVE                             R13 R3
      132 GETTABLEKS                       R15 R10 K41 ["Pane"]
      134 GETTABLE                         R14 R8 R15
      135 NEWTABLE                         R15 8 0
      137 MOVE                             R16 R3
      138 GETTABLEKS                       R19 R10 K41 ["Pane"]
      140 GETTABLE                         R18 R8 R19
      141 GETTABLEKS                       R17 R18 K42 ["&BorderBox"]
      143 CALL                             R16 1 1
      144 SETTABLEKS                       R16 R15 K43 ["&ColorTextInput"]
      146 MOVE                             R16 R3
      147 GETTABLEKS                       R19 R10 K41 ["Pane"]
      149 GETTABLE                         R18 R8 R19
      150 GETTABLEKS                       R17 R18 K42 ["&BorderBox"]
      152 DUPTABLE                         R18 K45 [{"Background", "Border"}]
      153 GETTABLEKS                       R19 R9 K46 ["SubBackground"]
      155 SETTABLEKS                       R19 R18 K27 ["Background"]
      157 DUPTABLE                         R19 K48 [{"Color"}]
      158 GETTABLEKS                       R20 R9 K46 ["SubBackground"]
      160 SETTABLEKS                       R20 R19 K47 ["Color"]
      162 SETTABLEKS                       R19 R18 K44 ["Border"]
      164 CALL                             R16 2 1
      165 SETTABLEKS                       R16 R15 K49 ["&WStyle"]
      167 MOVE                             R16 R3
      168 GETTABLEKS                       R18 R10 K41 ["Pane"]
      170 GETTABLE                         R17 R8 R18
      171 DUPTABLE                         R18 K50 [{"Background"}]
      172 GETTABLEKS                       R19 R9 K46 ["SubBackground"]
      174 SETTABLEKS                       R19 R18 K27 ["Background"]
      176 CALL                             R16 2 1
      177 SETTABLEKS                       R16 R15 K51 ["&PaneHover"]
      179 MOVE                             R16 R3
      180 GETTABLEKS                       R18 R10 K41 ["Pane"]
      182 GETTABLE                         R17 R8 R18
      183 DUPTABLE                         R18 K50 [{"Background"}]
      184 GETTABLEKS                       R19 R9 K52 ["ActionSelected"]
      186 SETTABLEKS                       R19 R18 K27 ["Background"]
      188 CALL                             R16 2 1
      189 SETTABLEKS                       R16 R15 K53 ["&SelectedTag"]
      191 MOVE                             R16 R3
      192 GETTABLEKS                       R18 R10 K41 ["Pane"]
      194 GETTABLE                         R17 R8 R18
      195 DUPTABLE                         R18 K50 [{"Background"}]
      196 GETTABLEKS                       R19 R9 K54 ["ButtonHover"]
      198 SETTABLEKS                       R19 R18 K27 ["Background"]
      200 CALL                             R16 2 1
      201 SETTABLEKS                       R16 R15 K55 ["&ButtonHover"]
      203 CALL                             R13 2 1
      204 SETTABLE                         R13 R11 R12
      205 GETTABLEKS                       R12 R10 K56 ["SearchBar"]
      207 MOVE                             R13 R3
      208 GETTABLEKS                       R15 R10 K56 ["SearchBar"]
      210 GETTABLE                         R14 R8 R15
      211 NEWTABLE                         R15 1 0
      213 DUPTABLE                         R16 K58 [{"Padding"}]
      214 DUPTABLE                         R17 K65 [{["Top"] = -1, ["Left"] = 5, ["Bottom"] = -1, ["Right"] = 5}]
      215 SETTABLEKS                       R17 R16 K57 ["Padding"]
      217 SETTABLEKS                       R16 R15 K66 ["&\t"]
      219 CALL                             R13 2 1
      220 SETTABLE                         R13 R11 R12
      221 GETTABLEKS                       R12 R10 K67 ["SimpleTab"]
      223 MOVE                             R13 R3
      224 GETTABLEKS                       R15 R10 K67 ["SimpleTab"]
      226 GETTABLE                         R14 R8 R15
      227 DUPTABLE                         R15 K58 [{"Padding"}]
      228 DUPTABLE                         R16 K71 [{["Left"] = 12, ["Top"] = 4, ["Bottom"] = 0, ["Right"] = 12}]
      229 SETTABLEKS                       R16 R15 K57 ["Padding"]
      231 CALL                             R13 2 1
      232 SETTABLE                         R13 R11 R12
      233 GETTABLEKS                       R12 R10 K72 ["TextInput"]
      235 MOVE                             R13 R3
      236 GETTABLEKS                       R15 R10 K72 ["TextInput"]
      238 GETTABLE                         R14 R8 R15
      239 NEWTABLE                         R15 1 0
      241 MOVE                             R16 R3
      242 GETTABLEKS                       R18 R10 K72 ["TextInput"]
      244 GETTABLE                         R17 R8 R18
      245 DUPTABLE                         R18 K75 [{["BottomTextSpacing"] = -2}]
      246 CALL                             R16 2 1
      247 SETTABLEKS                       R16 R15 K43 ["&ColorTextInput"]
      249 CALL                             R13 2 1
      250 SETTABLE                         R13 R11 R12
      251 GETTABLEKS                       R12 R10 K76 ["TextLabel"]
      253 MOVE                             R13 R3
      254 GETTABLEKS                       R15 R10 K76 ["TextLabel"]
      256 GETTABLE                         R14 R8 R15
      257 NEWTABLE                         R15 2 0
      259 MOVE                             R16 R3
      260 GETTABLEKS                       R18 R10 K76 ["TextLabel"]
      262 GETTABLE                         R17 R8 R18
      263 DUPTABLE                         R18 K77 [{"TextColor"}]
      264 GETTABLEKS                       R19 R9 K78 ["TextSecondary"]
      266 SETTABLEKS                       R19 R18 K37 ["TextColor"]
      268 CALL                             R16 2 1
      269 SETTABLEKS                       R16 R15 K79 ["&ButtonText"]
      271 MOVE                             R16 R3
      272 GETTABLEKS                       R18 R10 K76 ["TextLabel"]
      274 GETTABLE                         R17 R8 R18
      275 DUPTABLE                         R18 K77 [{"TextColor"}]
      276 GETTABLEKS                       R19 R9 K24 ["TextPrimary"]
      278 SETTABLEKS                       R19 R18 K37 ["TextColor"]
      280 CALL                             R16 2 1
      281 SETTABLEKS                       R16 R15 K80 ["&ButtonTextHover"]
      283 CALL                             R13 2 1
      284 SETTABLE                         R13 R11 R12
      285 GETTABLEKS                       R12 R10 K81 ["Tooltip"]
      287 MOVE                             R13 R3
      288 GETTABLEKS                       R15 R10 K81 ["Tooltip"]
      290 GETTABLE                         R14 R8 R15
      291 DUPTABLE                         R15 K84 [{["ShowDelay"] = 0.7}]
      292 CALL                             R13 2 1
      293 SETTABLE                         R13 R11 R12
      294 DUPTABLE                         R12 K89 [{["Padding"] = 10, ["Spacing"] = 8, ["BodySize"], ["BodySpacing"] = 8, ["PickerSize"]}]
      295 GETIMPORT                        R13 K91 [UDim2.new]
      297 LOADN                            R14 1
      298 LOADN                            R15 0
      299 LOADN                            R16 1
      300 LOADN                            R17 -80
      301 CALL                             R13 4 1
      302 SETTABLEKS                       R13 R12 K86 ["BodySize"]
      304 GETIMPORT                        R13 K93 [UDim2.fromScale]
      306 LOADK                            R14 K94 [0.5]
      307 LOADN                            R15 1
      308 CALL                             R13 2 1
      309 SETTABLEKS                       R13 R12 K88 ["PickerSize"]
      311 SETTABLEKS                       R12 R11 K95 ["ColorPicker"]
      313 DUPTABLE                         R12 K98 [{["Size"], ["Spacing"] = 7, ["TextInputSize"]}]
      314 GETIMPORT                        R13 K91 [UDim2.new]
      316 LOADK                            R14 K94 [0.5]
      317 LOADN                            R15 0
      318 LOADN                            R16 0
      319 LOADN                            R17 96
      320 CALL                             R13 4 1
      321 SETTABLEKS                       R13 R12 K31 ["Size"]
      323 GETIMPORT                        R13 K91 [UDim2.new]
      325 LOADN                            R14 1
      326 LOADN                            R15 0
      327 LOADN                            R16 0
      328 LOADN                            R17 24
      329 CALL                             R13 4 1
      330 SETTABLEKS                       R13 R12 K97 ["TextInputSize"]
      332 SETTABLEKS                       R12 R11 K99 ["ColorPropertiesPanel"]
      334 DUPTABLE                         R12 K112 [{["Size"], ["Spacing"] = 5, ["TitleTextSize"], ["ButtonsPaneSize"], ["ButtonsPaneSpacing"] = 10, ["ButtonsPanePadding"] = 8, ["CancelButtonSize"], ["SubmitButtonSize"], ["ColorPaneSize"], ["ColorPaneSpacing"] = 10, ["ColorPanePadding"] = 2, ["ColorPreviewSize"], ["PreviewTitleSize"]}]
      335 GETIMPORT                        R13 K91 [UDim2.new]
      337 LOADN                            R14 1
      338 LOADN                            R15 0
      339 LOADN                            R16 0
      340 LOADN                            R17 72
      341 CALL                             R13 4 1
      342 SETTABLEKS                       R13 R12 K31 ["Size"]
      344 GETIMPORT                        R13 K91 [UDim2.new]
      346 LOADN                            R14 1
      347 LOADN                            R15 -48
      348 LOADN                            R16 0
      349 LOADN                            R17 24
      350 CALL                             R13 4 1
      351 SETTABLEKS                       R13 R12 K100 ["TitleTextSize"]
      353 GETIMPORT                        R13 K91 [UDim2.new]
      355 LOADN                            R14 1
      356 LOADN                            R15 0
      357 LOADN                            R16 0
      358 LOADN                            R17 24
      359 CALL                             R13 4 1
      360 SETTABLEKS                       R13 R12 K101 ["ButtonsPaneSize"]
      362 GETIMPORT                        R13 K91 [UDim2.new]
      364 LOADK                            R14 K94 [0.5]
      365 LOADN                            R15 0
      366 LOADN                            R16 0
      367 LOADN                            R17 24
      368 CALL                             R13 4 1
      369 SETTABLEKS                       R13 R12 K104 ["CancelButtonSize"]
      371 GETIMPORT                        R13 K91 [UDim2.new]
      373 LOADK                            R14 K94 [0.5]
      374 LOADN                            R15 0
      375 LOADN                            R16 0
      376 LOADN                            R17 24
      377 CALL                             R13 4 1
      378 SETTABLEKS                       R13 R12 K105 ["SubmitButtonSize"]
      380 GETIMPORT                        R13 K91 [UDim2.new]
      382 LOADN                            R14 1
      383 LOADN                            R15 0
      384 LOADN                            R16 0
      385 LOADN                            R17 26
      386 CALL                             R13 4 1
      387 SETTABLEKS                       R13 R12 K106 ["ColorPaneSize"]
      389 GETIMPORT                        R13 K91 [UDim2.new]
      391 LOADK                            R14 K94 [0.5]
      392 LOADN                            R15 0
      393 LOADN                            R16 0
      394 LOADN                            R17 24
      395 CALL                             R13 4 1
      396 SETTABLEKS                       R13 R12 K110 ["ColorPreviewSize"]
      398 GETIMPORT                        R13 K91 [UDim2.new]
      400 LOADK                            R14 K94 [0.5]
      401 LOADN                            R15 0
      402 LOADN                            R16 0
      403 LOADN                            R17 24
      404 CALL                             R13 4 1
      405 SETTABLEKS                       R13 R12 K111 ["PreviewTitleSize"]
      407 SETTABLEKS                       R12 R11 K113 ["ColorPickerTopControls"]
      409 DUPTABLE                         R12 K122 [{["Size"], ["Black"], ["White"], ["GradientImage"] = "rbxasset://textures/TagEditor/lineargradient.png", ["PositionIndicatorSize"], ["PositionIndicatorAnchor"], ["PositionIndicatorImage"] = "rbxasset://textures/TagEditor/trianglesmall.png"}]
      410 GETIMPORT                        R13 K91 [UDim2.new]
      412 LOADN                            R14 1
      413 LOADN                            R15 -4
      414 LOADN                            R16 0
      415 LOADN                            R17 25
      416 CALL                             R13 4 1
      417 SETTABLEKS                       R13 R12 K31 ["Size"]
      419 GETIMPORT                        R13 K125 [Color3.fromRGB]
      421 LOADN                            R14 0
      422 LOADN                            R15 0
      423 LOADN                            R16 0
      424 CALL                             R13 3 1
      425 SETTABLEKS                       R13 R12 K114 ["Black"]
      427 GETIMPORT                        R13 K125 [Color3.fromRGB]
      429 LOADN                            R14 1
      430 LOADN                            R15 1
      431 LOADN                            R16 1
      432 CALL                             R13 3 1
      433 SETTABLEKS                       R13 R12 K115 ["White"]
      435 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      437 LOADN                            R14 8
      438 LOADN                            R15 5
      439 CALL                             R13 2 1
      440 SETTABLEKS                       R13 R12 K118 ["PositionIndicatorSize"]
      442 GETIMPORT                        R13 K127 [Vector2.new]
      444 LOADK                            R14 K94 [0.5]
      445 LOADN                            R15 0
      446 CALL                             R13 2 1
      447 SETTABLEKS                       R13 R12 K119 ["PositionIndicatorAnchor"]
      449 SETTABLEKS                       R12 R11 K128 ["ColorValueSlider"]
      451 DUPTABLE                         R12 K134 [{["Padding"] = 2, ["SkinToneModifierPaneSize"], ["SkinToneModifierButtonSize"], ["GridSize"], ["GridPosition"], ["GridCellSize"]}]
      452 GETIMPORT                        R13 K91 [UDim2.new]
      454 LOADN                            R14 1
      455 LOADN                            R15 -8
      456 LOADN                            R16 0
      457 LOADN                            R17 24
      458 CALL                             R13 4 1
      459 SETTABLEKS                       R13 R12 K129 ["SkinToneModifierPaneSize"]
      461 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      463 LOADN                            R14 24
      464 LOADN                            R15 24
      465 CALL                             R13 2 1
      466 SETTABLEKS                       R13 R12 K130 ["SkinToneModifierButtonSize"]
      468 GETIMPORT                        R13 K91 [UDim2.new]
      470 LOADN                            R14 1
      471 LOADN                            R15 0
      472 LOADN                            R16 1
      473 LOADN                            R17 -32
      474 CALL                             R13 4 1
      475 SETTABLEKS                       R13 R12 K131 ["GridSize"]
      477 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      479 LOADN                            R14 0
      480 LOADN                            R15 32
      481 CALL                             R13 2 1
      482 SETTABLEKS                       R13 R12 K132 ["GridPosition"]
      484 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      486 LOADN                            R14 28
      487 LOADN                            R15 28
      488 CALL                             R13 2 1
      489 SETTABLEKS                       R13 R12 K133 ["GridCellSize"]
      491 SETTABLEKS                       R12 R11 K135 ["EmojiPage"]
      493 DUPTABLE                         R12 K137 [{["Size"], ["Black"], ["GradientImage"] = "rbxasset://textures/TagEditor/huesatgradient.png", ["PositionIndicatorSize"], ["PositionIndicatorAnchor"], ["PositionIndicatorImage"] = "rbxasset://textures/TagEditor/trianglesmall.png"}]
      494 GETIMPORT                        R13 K91 [UDim2.new]
      496 LOADN                            R14 1
      497 LOADN                            R15 -4
      498 LOADN                            R16 1
      499 LOADN                            R17 -50
      500 CALL                             R13 4 1
      501 SETTABLEKS                       R13 R12 K31 ["Size"]
      503 GETIMPORT                        R13 K125 [Color3.fromRGB]
      505 LOADN                            R14 1
      506 LOADN                            R15 1
      507 LOADN                            R16 1
      508 CALL                             R13 3 1
      509 SETTABLEKS                       R13 R12 K114 ["Black"]
      511 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      513 LOADN                            R14 8
      514 LOADN                            R15 5
      515 CALL                             R13 2 1
      516 SETTABLEKS                       R13 R12 K118 ["PositionIndicatorSize"]
      518 GETIMPORT                        R13 K127 [Vector2.new]
      520 LOADK                            R14 K94 [0.5]
      521 LOADN                            R15 1
      522 CALL                             R13 2 1
      523 SETTABLEKS                       R13 R12 K119 ["PositionIndicatorAnchor"]
      525 SETTABLEKS                       R12 R11 K138 ["HueSaturationPicker"]
      527 GETTABLEKS                       R12 R10 K17 ["Icon"]
      529 NEWTABLE                         R13 8 0
      531 GETIMPORT                        R14 K30 [UDim2.fromOffset]
      533 LOADN                            R15 16
      534 LOADN                            R16 16
      535 CALL                             R14 2 1
      536 SETTABLEKS                       R14 R13 K31 ["Size"]
      538 LOADN                            R14 20
      539 SETTABLEKS                       R14 R13 K139 ["TextSize"]
      541 GETTABLEKS                       R14 R9 K24 ["TextPrimary"]
      543 SETTABLEKS                       R14 R13 K25 ["IconColor"]
      545 DUPTABLE                         R14 K141 [{["IconColor"], ["Size"], ["Padding"] = 2, ["TextSize"] = 30}]
      546 GETTABLEKS                       R15 R9 K24 ["TextPrimary"]
      548 SETTABLEKS                       R15 R14 K25 ["IconColor"]
      550 GETIMPORT                        R15 K30 [UDim2.fromOffset]
      552 LOADN                            R16 32
      553 LOADN                            R17 32
      554 CALL                             R15 2 1
      555 SETTABLEKS                       R15 R14 K31 ["Size"]
      557 SETTABLEKS                       R14 R13 K142 ["&WorldView"]
      559 DUPTABLE                         R14 K144 [{["IconColor"], ["Size"], ["Padding"] = 2, ["TextSize"] = 28}]
      560 GETTABLEKS                       R15 R9 K24 ["TextPrimary"]
      562 SETTABLEKS                       R15 R14 K25 ["IconColor"]
      564 GETIMPORT                        R15 K30 [UDim2.fromOffset]
      566 LOADN                            R16 28
      567 LOADN                            R17 28
      568 CALL                             R15 2 1
      569 SETTABLEKS                       R15 R14 K31 ["Size"]
      571 SETTABLEKS                       R14 R13 K145 ["&Preview"]
      573 SETTABLE                         R13 R11 R12
      574 DUPTABLE                         R12 K155 [{["TopPaneSize"], ["TopPaneSpacing"] = 2, ["CancelButtonSize"], ["TitleTextSize"], ["MiddlePaneSize"], ["PreviewIconSize"], ["SearchBarPaneSize"], ["SearchBarSize"], ["IconNameTextSize"], ["TabsPaneSize"], ["SelectedPageSize"]}]
      575 GETIMPORT                        R13 K91 [UDim2.new]
      577 LOADN                            R14 1
      578 LOADN                            R15 0
      579 LOADN                            R16 0
      580 LOADN                            R17 144
      581 CALL                             R13 4 1
      582 SETTABLEKS                       R13 R12 K146 ["TopPaneSize"]
      584 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      586 LOADN                            R14 65
      587 LOADN                            R15 24
      588 CALL                             R13 2 1
      589 SETTABLEKS                       R13 R12 K104 ["CancelButtonSize"]
      591 GETIMPORT                        R13 K91 [UDim2.new]
      593 LOADN                            R14 1
      594 LOADN                            R15 0
      595 LOADN                            R16 0
      596 LOADN                            R17 24
      597 CALL                             R13 4 1
      598 SETTABLEKS                       R13 R12 K100 ["TitleTextSize"]
      600 GETIMPORT                        R13 K91 [UDim2.new]
      602 LOADN                            R14 1
      603 LOADN                            R15 0
      604 LOADN                            R16 0
      605 LOADN                            R17 48
      606 CALL                             R13 4 1
      607 SETTABLEKS                       R13 R12 K148 ["MiddlePaneSize"]
      609 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      611 LOADN                            R14 40
      612 LOADN                            R15 40
      613 CALL                             R13 2 1
      614 SETTABLEKS                       R13 R12 K149 ["PreviewIconSize"]
      616 GETIMPORT                        R13 K91 [UDim2.new]
      618 LOADN                            R14 1
      619 LOADN                            R15 -44
      620 LOADN                            R16 0
      621 LOADN                            R17 48
      622 CALL                             R13 4 1
      623 SETTABLEKS                       R13 R12 K150 ["SearchBarPaneSize"]
      625 GETIMPORT                        R13 K91 [UDim2.new]
      627 LOADN                            R14 1
      628 LOADN                            R15 0
      629 LOADN                            R16 0
      630 LOADN                            R17 24
      631 CALL                             R13 4 1
      632 SETTABLEKS                       R13 R12 K151 ["SearchBarSize"]
      634 GETIMPORT                        R13 K91 [UDim2.new]
      636 LOADN                            R14 1
      637 LOADN                            R15 0
      638 LOADN                            R16 0
      639 LOADN                            R17 20
      640 CALL                             R13 4 1
      641 SETTABLEKS                       R13 R12 K152 ["IconNameTextSize"]
      643 GETIMPORT                        R13 K91 [UDim2.new]
      645 LOADN                            R14 1
      646 LOADN                            R15 0
      647 LOADN                            R16 0
      648 LOADN                            R17 36
      649 CALL                             R13 4 1
      650 SETTABLEKS                       R13 R12 K153 ["TabsPaneSize"]
      652 GETIMPORT                        R13 K91 [UDim2.new]
      654 LOADN                            R14 1
      655 LOADN                            R15 0
      656 LOADN                            R16 1
      657 LOADN                            R17 -144
      658 CALL                             R13 4 1
      659 SETTABLEKS                       R13 R12 K154 ["SelectedPageSize"]
      661 SETTABLEKS                       R12 R11 K156 ["IconPicker"]
      663 DUPTABLE                         R12 K158 [{"GridCellSize", "GridCellPadding"}]
      664 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      666 LOADN                            R14 24
      667 LOADN                            R15 24
      668 CALL                             R13 2 1
      669 SETTABLEKS                       R13 R12 K133 ["GridCellSize"]
      671 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      673 LOADN                            R14 4
      674 LOADN                            R15 4
      675 CALL                             R13 2 1
      676 SETTABLEKS                       R13 R12 K157 ["GridCellPadding"]
      678 SETTABLEKS                       R12 R11 K159 ["IconsPage"]
      680 DUPTABLE                         R12 K163 [{"SplitPaneMinsizes", "SplitPaneInitialSizes", "SoloTopPaneSize"}]
      681 NEWTABLE                         R13 0 2
      683 GETIMPORT                        R14 K165 [UDim.new]
      685 LOADN                            R15 0
      686 LOADN                            R16 100
      687 CALL                             R14 2 1
      688 GETIMPORT                        R15 K165 [UDim.new]
      690 LOADN                            R16 0
      691 LOADN                            R17 60
      692 CALL                             R15 2 -1
      693 SETLIST                          R13 R14 -1 [1]
      695 SETTABLEKS                       R13 R12 K160 ["SplitPaneMinsizes"]
      697 NEWTABLE                         R13 0 2
      699 GETIMPORT                        R14 K165 [UDim.new]
      701 LOADK                            R15 K94 [0.5]
      702 LOADN                            R16 0
      703 CALL                             R14 2 1
      704 GETIMPORT                        R15 K165 [UDim.new]
      706 LOADK                            R16 K94 [0.5]
      707 LOADN                            R17 0
      708 CALL                             R15 2 -1
      709 SETLIST                          R13 R14 -1 [1]
      711 SETTABLEKS                       R13 R12 K161 ["SplitPaneInitialSizes"]
      713 GETIMPORT                        R13 K91 [UDim2.new]
      715 LOADN                            R14 1
      716 LOADN                            R15 0
      717 LOADN                            R16 1
      718 LOADN                            R17 -35
      719 CALL                             R13 4 1
      720 SETTABLEKS                       R13 R12 K162 ["SoloTopPaneSize"]
      722 SETTABLEKS                       R12 R11 K166 ["MainGui"]
      724 DUPTABLE                         R12 K172 [{["Height"] = 30, ["EditingSize"], ["TextInputSize"], ["Spacing"] = 9, ["IconColorHover"], ["IconColor"], ["IconSize"]}]
      725 GETIMPORT                        R13 K91 [UDim2.new]
      727 LOADN                            R14 1
      728 LOADN                            R15 0
      729 LOADN                            R16 0
      730 LOADN                            R17 30
      731 CALL                             R13 4 1
      732 SETTABLEKS                       R13 R12 K168 ["EditingSize"]
      734 GETIMPORT                        R13 K91 [UDim2.new]
      736 LOADN                            R14 1
      737 LOADN                            R15 -30
      738 LOADN                            R16 0
      739 LOADN                            R17 30
      740 CALL                             R13 4 1
      741 SETTABLEKS                       R13 R12 K97 ["TextInputSize"]
      743 GETTABLEKS                       R13 R9 K173 ["ActionEnabled"]
      745 SETTABLEKS                       R13 R12 K170 ["IconColorHover"]
      747 GETTABLEKS                       R13 R9 K173 ["ActionEnabled"]
      749 SETTABLEKS                       R13 R12 K25 ["IconColor"]
      751 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      753 LOADN                            R14 16
      754 LOADN                            R15 16
      755 CALL                             R13 2 1
      756 SETTABLEKS                       R13 R12 K171 ["IconSize"]
      758 SETTABLEKS                       R12 R11 K174 ["NewTagTextInput"]
      760 DUPTABLE                         R12 K183 [{["SearchBarPaneSize"], ["SearchBarSize"], ["NewTagRowSize"], ["WorldViewButtonSize"], ["ButtonSize"], ["Padding"], ["RowSpacing"] = 9, ["NewGroupIcon"] = "rbxasset://textures/TagEditor/Folder.png", ["DeleteIcon"] = "rbxasset://textures/TagEditor/Trash.png"}]
      761 GETIMPORT                        R13 K91 [UDim2.new]
      763 LOADN                            R14 1
      764 LOADN                            R15 -8
      765 LOADN                            R16 0
      766 LOADN                            R17 30
      767 CALL                             R13 4 1
      768 SETTABLEKS                       R13 R12 K150 ["SearchBarPaneSize"]
      770 GETIMPORT                        R13 K91 [UDim2.new]
      772 LOADN                            R14 1
      773 LOADN                            R15 -60
      774 LOADN                            R16 0
      775 LOADN                            R17 30
      776 CALL                             R13 4 1
      777 SETTABLEKS                       R13 R12 K151 ["SearchBarSize"]
      779 GETIMPORT                        R13 K91 [UDim2.new]
      781 LOADN                            R14 1
      782 LOADN                            R15 -8
      783 LOADN                            R16 0
      784 LOADN                            R17 30
      785 CALL                             R13 4 1
      786 SETTABLEKS                       R13 R12 K175 ["NewTagRowSize"]
      788 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      790 LOADN                            R14 98
      791 LOADN                            R15 30
      792 CALL                             R13 2 1
      793 SETTABLEKS                       R13 R12 K176 ["WorldViewButtonSize"]
      795 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      797 LOADN                            R14 24
      798 LOADN                            R15 24
      799 CALL                             R13 2 1
      800 SETTABLEKS                       R13 R12 K177 ["ButtonSize"]
      802 DUPTABLE                         R13 K184 [{["Top"] = 5, ["Bottom"] = 5, ["Left"] = 0, ["Right"] = 0}]
      803 SETTABLEKS                       R13 R12 K57 ["Padding"]
      805 SETTABLEKS                       R12 R11 K185 ["TagTopPane"]
      807 DUPTABLE                         R12 K188 [{["Size"], ["Spacing"], ["CanvasYPadding"] = 14}]
      808 GETIMPORT                        R13 K91 [UDim2.new]
      810 LOADN                            R14 1
      811 LOADN                            R15 0
      812 LOADN                            R16 1
      813 LOADN                            R17 -60
      814 CALL                             R13 4 1
      815 SETTABLEKS                       R13 R12 K31 ["Size"]
      817 GETIMPORT                        R13 K165 [UDim.new]
      819 LOADN                            R14 0
      820 LOADN                            R15 1
      821 CALL                             R13 2 1
      822 SETTABLEKS                       R13 R12 K20 ["Spacing"]
      824 SETTABLEKS                       R12 R11 K189 ["TagListView"]
      826 DUPTABLE                         R12 K209 [{["CheckboxSize"], ["Size"], ["Spacing"] = 9, ["TextSize"], ["GroupTextSize"], ["AssignIcon"] = "rbxasset://textures/TagEditor/Add.png", ["AssignIconColor"], ["UnassignIcon"] = "rbxasset://textures/TagEditor/Remove.png", ["UnassignIconColor"], ["PaddingIndented"], ["PaddingUnindented"] = 0, ["EditAssignmentsIcon"] = "rbxasset://textures/TagEditor/Compose.png", ["StopAssigningIcon"] = "rbxasset://textures/TagEditor/Close.png", ["ArrowColor"], ["ClosedArrowImage"] = "rbxassetid://2606412312", ["OpenArrowImage"] = "rbxasset://textures/StudioToolbox/ArrowDownIconWhite.png"}]
      827 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      829 LOADN                            R14 24
      830 LOADN                            R15 24
      831 CALL                             R13 2 1
      832 SETTABLEKS                       R13 R12 K190 ["CheckboxSize"]
      834 GETIMPORT                        R13 K91 [UDim2.new]
      836 LOADN                            R14 1
      837 LOADN                            R15 0
      838 LOADN                            R16 0
      839 LOADN                            R17 24
      840 CALL                             R13 4 1
      841 SETTABLEKS                       R13 R12 K31 ["Size"]
      843 GETIMPORT                        R13 K91 [UDim2.new]
      845 LOADN                            R14 1
      846 LOADN                            R15 -100
      847 LOADN                            R16 0
      848 LOADN                            R17 24
      849 CALL                             R13 4 1
      850 SETTABLEKS                       R13 R12 K139 ["TextSize"]
      852 GETIMPORT                        R13 K91 [UDim2.new]
      854 LOADN                            R14 1
      855 LOADN                            R15 -108
      856 LOADN                            R16 0
      857 LOADN                            R17 24
      858 CALL                             R13 4 1
      859 SETTABLEKS                       R13 R12 K191 ["GroupTextSize"]
      861 GETTABLEKS                       R13 R9 K210 ["PrimaryMain"]
      863 SETTABLEKS                       R13 R12 K194 ["AssignIconColor"]
      865 GETTABLEKS                       R13 R9 K211 ["ErrorMain"]
      867 SETTABLEKS                       R13 R12 K197 ["UnassignIconColor"]
      869 DUPTABLE                         R13 K212 [{["Top"] = 0, ["Bottom"] = 0, ["Left"] = 14, ["Right"] = 0}]
      870 SETTABLEKS                       R13 R12 K198 ["PaddingIndented"]
      872 GETTABLEKS                       R13 R9 K24 ["TextPrimary"]
      874 SETTABLEKS                       R13 R12 K204 ["ArrowColor"]
      876 SETTABLEKS                       R12 R11 K213 ["TagListRow"]
      878 DUPTABLE                         R12 K218 [{["Size"], ["Spacing"] = 9, ["SpacerSize"], ["TextSize"], ["IconColorActive"], ["IconColorInactive"], ["EditAssignmentsIcon"] = "rbxasset://textures/TagEditor/Compose.png", ["StopAssigningIcon"] = "rbxasset://textures/TagEditor/Close.png", ["ArrowColor"], ["ClosedArrowImage"] = "rbxasset://textures/TagEditor/rightarrow.png", ["OpenArrowImage"] = "rbxasset://textures/StudioToolbox/ArrowDownIconWhite.png"}]
      879 GETIMPORT                        R13 K91 [UDim2.new]
      881 LOADN                            R14 1
      882 LOADN                            R15 0
      883 LOADN                            R16 0
      884 LOADN                            R17 24
      885 CALL                             R13 4 1
      886 SETTABLEKS                       R13 R12 K31 ["Size"]
      888 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      890 LOADN                            R14 24
      891 LOADN                            R15 24
      892 CALL                             R13 2 1
      893 SETTABLEKS                       R13 R12 K214 ["SpacerSize"]
      895 GETIMPORT                        R13 K91 [UDim2.new]
      897 LOADN                            R14 1
      898 LOADN                            R15 -108
      899 LOADN                            R16 0
      900 LOADN                            R17 24
      901 CALL                             R13 4 1
      902 SETTABLEKS                       R13 R12 K139 ["TextSize"]
      904 GETTABLEKS                       R13 R9 K219 ["TextContrast"]
      906 SETTABLEKS                       R13 R12 K215 ["IconColorActive"]
      908 GETTABLEKS                       R13 R9 K173 ["ActionEnabled"]
      910 SETTABLEKS                       R13 R12 K216 ["IconColorInactive"]
      912 GETTABLEKS                       R13 R9 K24 ["TextPrimary"]
      914 SETTABLEKS                       R13 R12 K204 ["ArrowColor"]
      916 SETTABLEKS                       R12 R11 K220 ["TagListGroupRow"]
      918 DUPTABLE                         R12 K221 [{["CheckboxSize"], ["Size"], ["TextSize"], ["AssignIcon"] = "rbxasset://textures/TagEditor/Add.png", ["AssignIconColor"], ["Spacing"] = 9, ["PaddingIndented"]}]
      919 GETIMPORT                        R13 K30 [UDim2.fromOffset]
      921 LOADN                            R14 24
      922 LOADN                            R15 24
      923 CALL                             R13 2 1
      924 SETTABLEKS                       R13 R12 K190 ["CheckboxSize"]
      926 GETIMPORT                        R13 K91 [UDim2.new]
      928 LOADN                            R14 1
      929 LOADN                            R15 0
      930 LOADN                            R16 0
      931 LOADN                            R17 24
      932 CALL                             R13 4 1
      933 SETTABLEKS                       R13 R12 K31 ["Size"]
      935 GETIMPORT                        R13 K91 [UDim2.new]
      937 LOADN                            R14 1
      938 LOADN                            R15 -100
      939 LOADN                            R16 0
      940 LOADN                            R17 24
      941 CALL                             R13 4 1
      942 SETTABLEKS                       R13 R12 K139 ["TextSize"]
      944 GETTABLEKS                       R13 R9 K210 ["PrimaryMain"]
      946 SETTABLEKS                       R13 R12 K194 ["AssignIconColor"]
      948 DUPTABLE                         R13 K212 [{["Top"] = 0, ["Bottom"] = 0, ["Left"] = 14, ["Right"] = 0}]
      949 SETTABLEKS                       R13 R12 K198 ["PaddingIndented"]
      951 SETTABLEKS                       R12 R11 K222 ["TagListUnknownRow"]
      953 NEWTABLE                         R12 0 0
      955 SETTABLEKS                       R12 R11 K223 ["TagSettingsPane"]
      957 DUPTABLE                         R12 K232 [{["Size"], ["CanvasSize"], ["Padding"] = 4, ["Spacing"], ["GroupRow"], ["VisualizeAsRow"], ["TaggedInstancesRow"], ["ShowTextRow"], ["AlwaysOnTopRow"], ["IconRow"], ["ColorRow"]}]
      958 GETIMPORT                        R13 K91 [UDim2.new]
      960 LOADN                            R14 1
      961 LOADN                            R15 0
      962 LOADN                            R16 1
      963 LOADN                            R17 -30
      964 CALL                             R13 4 1
      965 SETTABLEKS                       R13 R12 K31 ["Size"]
      967 GETIMPORT                        R13 K91 [UDim2.new]
      969 LOADN                            R14 1
      970 LOADN                            R15 0
      971 LOADN                            R16 0
      972 LOADN                            R17 164
      973 CALL                             R13 4 1
      974 SETTABLEKS                       R13 R12 K224 ["CanvasSize"]
      976 GETIMPORT                        R13 K165 [UDim.new]
      978 LOADN                            R14 0
      979 LOADN                            R15 2
      980 CALL                             R13 2 1
      981 SETTABLEKS                       R13 R12 K20 ["Spacing"]
      983 DUPTABLE                         R13 K238 [{["Size"], ["Icon"] = "rbxasset://textures/TagEditor/rightarrow.png", ["UnassignIcon"] = "rbxasset://textures/TagEditor/Remove.png", ["NewGroupIcon"] = "rbxasset://textures/TagEditor/Add.png", ["DropDownWidth"] = 170, ["ItemHeight"] = 30, ["MaxHeight"] = 150}]
      984 GETIMPORT                        R14 K30 [UDim2.fromOffset]
      986 LOADN                            R15 24
      987 LOADN                            R16 24
      988 CALL                             R14 2 1
      989 SETTABLEKS                       R14 R13 K31 ["Size"]
      991 SETTABLEKS                       R13 R12 K225 ["GroupRow"]
      993 DUPTABLE                         R13 K240 [{["Size"], ["Icon"] = "rbxasset://textures/StudioToolbox/ArrowDownIconWhite.png", ["DropDownWidth"] = 120, ["ItemHeight"] = 30, ["MaxHeight"] = 150}]
      994 GETIMPORT                        R14 K30 [UDim2.fromOffset]
      996 LOADN                            R15 90
      997 LOADN                            R16 24
      998 CALL                             R14 2 1
      999 SETTABLEKS                       R14 R13 K31 ["Size"]
     1001 SETTABLEKS                       R13 R12 K226 ["VisualizeAsRow"]
     1003 DUPTABLE                         R13 K241 [{["Icon"] = "rbxasset://textures/TagEditor/rightarrow.png", ["Size"]}]
     1004 GETIMPORT                        R14 K30 [UDim2.fromOffset]
     1006 LOADN                            R15 24
     1007 LOADN                            R16 24
     1008 CALL                             R14 2 1
     1009 SETTABLEKS                       R14 R13 K31 ["Size"]
     1011 SETTABLEKS                       R13 R12 K227 ["TaggedInstancesRow"]
     1013 DUPTABLE                         R13 K242 [{"Size"}]
     1014 GETIMPORT                        R14 K30 [UDim2.fromOffset]
     1016 LOADN                            R15 16
     1017 LOADN                            R16 16
     1018 CALL                             R14 2 1
     1019 SETTABLEKS                       R14 R13 K31 ["Size"]
     1021 SETTABLEKS                       R13 R12 K228 ["ShowTextRow"]
     1023 DUPTABLE                         R13 K242 [{"Size"}]
     1024 GETIMPORT                        R14 K30 [UDim2.fromOffset]
     1026 LOADN                            R15 16
     1027 LOADN                            R16 16
     1028 CALL                             R14 2 1
     1029 SETTABLEKS                       R14 R13 K31 ["Size"]
     1031 SETTABLEKS                       R13 R12 K229 ["AlwaysOnTopRow"]
     1033 DUPTABLE                         R13 K242 [{"Size"}]
     1034 GETIMPORT                        R14 K30 [UDim2.fromOffset]
     1036 LOADN                            R15 18
     1037 LOADN                            R16 16
     1038 CALL                             R14 2 1
     1039 SETTABLEKS                       R14 R13 K31 ["Size"]
     1041 SETTABLEKS                       R13 R12 K230 ["IconRow"]
     1043 DUPTABLE                         R13 K244 [{["Size"], ["Icon"] = "rbxasset://textures/ui/InGameMenu/WhiteSquare.png"}]
     1044 GETIMPORT                        R14 K30 [UDim2.fromOffset]
     1046 LOADN                            R15 24
     1047 LOADN                            R16 24
     1048 CALL                             R14 2 1
     1049 SETTABLEKS                       R14 R13 K31 ["Size"]
     1051 SETTABLEKS                       R13 R12 K231 ["ColorRow"]
     1053 SETTABLEKS                       R12 R11 K245 ["TagSettingsListView"]
     1055 DUPTABLE                         R12 K246 [{["Size"], ["TextSize"], ["Spacing"] = 10}]
     1056 GETIMPORT                        R13 K91 [UDim2.new]
     1058 LOADN                            R14 1
     1059 LOADN                            R15 0
     1060 LOADN                            R16 0
     1061 LOADN                            R17 24
     1062 CALL                             R13 4 1
     1063 SETTABLEKS                       R13 R12 K31 ["Size"]
     1065 GETIMPORT                        R13 K91 [UDim2.new]
     1067 LOADN                            R14 1
     1068 LOADN                            R15 -40
     1069 LOADN                            R16 0
     1070 LOADN                            R17 24
     1071 CALL                             R13 4 1
     1072 SETTABLEKS                       R13 R12 K139 ["TextSize"]
     1074 SETTABLEKS                       R12 R11 K247 ["TagSettingRow"]
     1076 DUPTABLE                         R12 K248 [{["ClosedArrowImage"] = "rbxasset://textures/TagEditor/rightarrow.png", ["OpenArrowImage"] = "rbxasset://textures/StudioToolbox/ArrowDownIconWhite.png", ["Size"], ["Spacing"] = 10}]
     1077 GETIMPORT                        R13 K91 [UDim2.new]
     1079 LOADN                            R14 1
     1080 LOADN                            R15 0
     1081 LOADN                            R16 0
     1082 LOADN                            R17 30
     1083 CALL                             R13 4 1
     1084 SETTABLEKS                       R13 R12 K31 ["Size"]
     1086 SETTABLEKS                       R12 R11 K249 ["TagSettingsToggleButton"]
     1088 DUPCLOSURE                       R12 K250 [PROTO_0]
     1089 CAPTURE                          VAL R3
     1090 CAPTURE                          VAL R6
     1091 CAPTURE                          VAL R7
     1092 CAPTURE                          VAL R5
     1093 CAPTURE                          VAL R11
     1094 RETURN                           R12 1
