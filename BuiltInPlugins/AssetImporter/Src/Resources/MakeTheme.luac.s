PROTO_0:
        0 LOADNIL                          R1
        1 JUMPIFNOT                        R0 ; [+8]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["mock"]
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R4 2
        7 CALL                             R2 2 1
        8 MOVE                             R1 R2
        9 JUMP                             ; [+7]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K1 ["new"]
       13 GETUPVAL                         R3 1
       14 GETUPVAL                         R4 2
       15 CALL                             R2 2 1
       16 MOVE                             R1 R2
       17 GETUPVAL                         R4 3
       18 NAMECALL                         R2 R1 K2 ["extend"]
       20 CALL                             R2 2 -1
       21 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Dash"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R1 K9 ["Style"]
       23 GETTABLEKS                       R4 R3 K10 ["StyleKey"]
       25 GETTABLEKS                       R5 R1 K11 ["Util"]
       27 GETTABLEKS                       R5 R5 K12 ["StyleModifier"]
       29 GETTABLEKS                       R6 R3 K13 ["Themes"]
       31 GETTABLEKS                       R6 R6 K14 ["BaseTheme"]
       33 GETTABLEKS                       R7 R3 K13 ["Themes"]
       35 GETTABLEKS                       R7 R7 K15 ["StudioTheme"]
       37 GETTABLEKS                       R8 R3 K16 ["ComponentSymbols"]
       39 GETTABLEKS                       R9 R1 K17 ["UIData"]
       41 GETIMPORT                        R10 K5 [require]
       43 GETTABLEKS                       R11 R9 K18 ["Button"]
       45 GETTABLEKS                       R11 R11 K19 ["style"]
       47 CALL                             R10 1 1
       48 GETIMPORT                        R11 K5 [require]
       50 GETTABLEKS                       R12 R9 K20 ["ExpandablePane"]
       52 GETTABLEKS                       R12 R12 K19 ["style"]
       54 CALL                             R11 1 1
       55 GETTABLEKS                       R12 R10 K21 ["&Round"]
       57 GETTABLEKS                       R13 R11 K22 ["&Section"]
       59 GETTABLEKS                       R14 R11 K23 ["Content"]
       61 GETTABLEKS                       R15 R2 K24 ["join"]
       63 NEWTABLE                         R16 32 0
       65 DUPTABLE                         R17 K31 [{["SmallLength"] = 16, ["LargeLength"] = 32, ["ErrorIconSolid"], ["SuccessIconSolid"]}]
       66 GETTABLEKS                       R18 R4 K29 ["ErrorIconSolid"]
       68 SETTABLEKS                       R18 R17 K29 ["ErrorIconSolid"]
       70 GETTABLEKS                       R18 R4 K30 ["SuccessIconSolid"]
       72 SETTABLEKS                       R18 R17 K30 ["SuccessIconSolid"]
       74 SETTABLEKS                       R17 R16 K32 ["Icons"]
       76 DUPTABLE                         R17 K42 [{["Arrow"], ["Background"], ["HorizontalAlignment"], ["Padding"], ["Size"], ["Spacing"] = 6, ["Text"], ["VerticalAlignment"]}]
       77 NEWTABLE                         R18 8 0
       79 GETTABLEKS                       R19 R4 K43 ["MainText"]
       81 SETTABLEKS                       R19 R18 K44 ["Color"]
       83 LOADK                            R19 K45 ["rbxasset://textures/StudioSharedUI/arrowSpritesheet.png"]
       84 SETTABLEKS                       R19 R18 K46 ["Image"]
       86 GETIMPORT                        R19 K49 [Vector2.new]
       88 LOADN                            R20 12
       89 LOADN                            R21 0
       90 CALL                             R19 2 1
       91 SETTABLEKS                       R19 R18 K50 ["ImageRectOffset"]
       93 GETIMPORT                        R19 K49 [Vector2.new]
       95 LOADN                            R20 12
       96 LOADN                            R21 12
       97 CALL                             R19 2 1
       98 SETTABLEKS                       R19 R18 K51 ["ImageRectSize"]
      100 GETIMPORT                        R19 K54 [UDim2.fromOffset]
      102 LOADN                            R20 12
      103 LOADN                            R21 12
      104 CALL                             R19 2 1
      105 SETTABLEKS                       R19 R18 K37 ["Size"]
      107 GETTABLEKS                       R19 R5 K55 ["Selected"]
      109 DUPTABLE                         R20 K56 [{"ImageRectOffset"}]
      110 GETIMPORT                        R21 K49 [Vector2.new]
      112 LOADN                            R22 24
      113 LOADN                            R23 0
      114 CALL                             R21 2 1
      115 SETTABLEKS                       R21 R20 K50 ["ImageRectOffset"]
      117 SETTABLE                         R20 R18 R19
      118 SETTABLEKS                       R18 R17 K33 ["Arrow"]
      120 GETTABLEKS                       R18 R4 K57 ["Titlebar"]
      122 SETTABLEKS                       R18 R17 K34 ["Background"]
      124 GETIMPORT                        R18 K60 [Enum.HorizontalAlignment.Left]
      126 SETTABLEKS                       R18 R17 K35 ["HorizontalAlignment"]
      128 DUPTABLE                         R18 K63 [{["Left"] = 10, ["Right"] = 10}]
      129 SETTABLEKS                       R18 R17 K36 ["Padding"]
      131 GETIMPORT                        R18 K64 [UDim2.new]
      133 LOADN                            R19 1
      134 LOADN                            R20 0
      135 LOADN                            R21 0
      136 LOADN                            R22 32
      137 CALL                             R18 4 1
      138 SETTABLEKS                       R18 R17 K37 ["Size"]
      140 DUPTABLE                         R18 K69 [{["Font"], ["TextColor"], ["TextSize"] = 18}]
      141 GETIMPORT                        R19 K71 [Enum.Font.SourceSansBold]
      143 SETTABLEKS                       R19 R18 K65 ["Font"]
      145 GETTABLEKS                       R19 R4 K72 ["TitlebarText"]
      147 SETTABLEKS                       R19 R18 K66 ["TextColor"]
      149 SETTABLEKS                       R18 R17 K40 ["Text"]
      151 GETIMPORT                        R18 K74 [Enum.VerticalAlignment.Center]
      153 SETTABLEKS                       R18 R17 K41 ["VerticalAlignment"]
      155 SETTABLEKS                       R17 R16 K75 ["PropertySectionHeader"]
      157 DUPTABLE                         R17 K86 [{["IconSize"] = 20, ["Spacing"] = 4, ["ScrollBarOffset"] = 10, ["Height"] = 28, ["EditorHeight"] = 24, ["IconSpacing"] = 10, ["FilePickerSize"] = 28}]
      158 SETTABLEKS                       R17 R16 K87 ["PropertyView"]
      160 DUPTABLE                         R17 K97 [{["DropdownHeight"] = 50, ["SubtextSize"] = 14, ["SubtextColor"], ["SubtextOffset"] = 3, ["DropdownScrollbarSize"] = 8}]
      161 GETTABLEKS                       R18 R4 K98 ["DimmedText"]
      163 SETTABLEKS                       R18 R17 K92 ["SubtextColor"]
      165 SETTABLEKS                       R17 R16 K99 ["SuggestionDropdown"]
      167 DUPTABLE                         R17 K105 [{["ButtonSize"], ["Padding"], ["Spacing"] = 6, ["TemplateDropDown"], ["MenuImage"], ["MenuButtonSize"], ["MenuItemSize"]}]
      168 GETIMPORT                        R18 K64 [UDim2.new]
      170 LOADN                            R19 0
      171 LOADN                            R20 80
      172 LOADN                            R21 1
      173 LOADN                            R22 0
      174 CALL                             R18 4 1
      175 SETTABLEKS                       R18 R17 K100 ["ButtonSize"]
      177 DUPTABLE                         R18 K109 [{["Left"] = 10, ["Top"] = 6, ["Right"] = 10, ["Bottom"] = 5}]
      178 SETTABLEKS                       R18 R17 K36 ["Padding"]
      180 GETIMPORT                        R18 K54 [UDim2.fromOffset]
      182 LOADN                            R19 175
      183 LOADN                            R20 32
      184 CALL                             R18 2 1
      185 SETTABLEKS                       R18 R17 K101 ["TemplateDropDown"]
      187 GETTABLEKS                       R18 R4 K102 ["MenuImage"]
      189 SETTABLEKS                       R18 R17 K102 ["MenuImage"]
      191 GETIMPORT                        R18 K54 [UDim2.fromOffset]
      193 LOADN                            R19 16
      194 LOADN                            R20 16
      195 CALL                             R18 2 1
      196 SETTABLEKS                       R18 R17 K103 ["MenuButtonSize"]
      198 GETIMPORT                        R18 K64 [UDim2.new]
      200 LOADN                            R19 1
      201 LOADN                            R20 0
      202 LOADN                            R21 0
      203 LOADN                            R22 40
      204 CALL                             R18 4 1
      205 SETTABLEKS                       R18 R17 K104 ["MenuItemSize"]
      207 SETTABLEKS                       R17 R16 K110 ["TopBar"]
      209 DUPTABLE                         R17 K115 [{["CreateMinContentSize"], ["RenameMinContentSize"], ["LabelSize"], ["Padding"] = 10, ["TextboxSize"]}]
      210 GETIMPORT                        R18 K49 [Vector2.new]
      212 LOADN                            R19 300
      213 LOADN                            R20 125
      214 CALL                             R18 2 1
      215 SETTABLEKS                       R18 R17 K111 ["CreateMinContentSize"]
      217 GETIMPORT                        R18 K49 [Vector2.new]
      219 LOADN                            R19 300
      220 LOADN                            R20 100
      221 CALL                             R18 2 1
      222 SETTABLEKS                       R18 R17 K112 ["RenameMinContentSize"]
      224 GETIMPORT                        R18 K54 [UDim2.fromOffset]
      226 LOADN                            R19 75
      227 LOADN                            R20 32
      228 CALL                             R18 2 1
      229 SETTABLEKS                       R18 R17 K113 ["LabelSize"]
      231 GETIMPORT                        R18 K54 [UDim2.fromOffset]
      233 LOADN                            R19 200
      234 LOADN                            R20 32
      235 CALL                             R18 2 1
      236 SETTABLEKS                       R18 R17 K114 ["TextboxSize"]
      238 SETTABLEKS                       R17 R16 K116 ["PresetNamePrompt"]
      240 DUPTABLE                         R17 K123 [{"ResetCameraImage", "ShowWorkspaceImage", "ShowRigVisualizationImage", "OptionIconSize", "PreviewButtonBar", "Lighting"}]
      241 GETTABLEKS                       R18 R4 K117 ["ResetCameraImage"]
      243 SETTABLEKS                       R18 R17 K117 ["ResetCameraImage"]
      245 GETTABLEKS                       R18 R4 K118 ["ShowWorkspaceImage"]
      247 SETTABLEKS                       R18 R17 K118 ["ShowWorkspaceImage"]
      249 GETTABLEKS                       R18 R4 K119 ["ShowRigVisualizationImage"]
      251 SETTABLEKS                       R18 R17 K119 ["ShowRigVisualizationImage"]
      253 GETIMPORT                        R18 K54 [UDim2.fromOffset]
      255 LOADN                            R19 28
      256 LOADN                            R20 28
      257 CALL                             R18 2 1
      258 SETTABLEKS                       R18 R17 K120 ["OptionIconSize"]
      260 DUPTABLE                         R18 K126 [{["Size"], ["Position"], ["Spacing"] = 2}]
      261 GETIMPORT                        R19 K64 [UDim2.new]
      263 LOADN                            R20 0
      264 LOADN                            R21 28
      265 LOADN                            R22 1
      266 LOADN                            R23 0
      267 CALL                             R19 4 1
      268 SETTABLEKS                       R19 R18 K37 ["Size"]
      270 GETIMPORT                        R19 K64 [UDim2.new]
      272 LOADN                            R20 1
      273 LOADN                            R21 -38
      274 LOADN                            R22 0
      275 LOADN                            R23 10
      276 CALL                             R19 4 1
      277 SETTABLEKS                       R19 R18 K124 ["Position"]
      279 SETTABLEKS                       R18 R17 K121 ["PreviewButtonBar"]
      281 DUPTABLE                         R18 K130 [{["Ambient"], ["Color"], ["Direction"] = {0.5, -1, 0.1}}]
      282 GETIMPORT                        R19 K133 [Color3.fromRGB]
      284 LOADN                            R20 170
      285 LOADN                            R21 185
      286 LOADN                            R22 200
      287 CALL                             R19 3 1
      288 SETTABLEKS                       R19 R18 K127 ["Ambient"]
      290 GETIMPORT                        R19 K133 [Color3.fromRGB]
      292 LOADN                            R20 242
      293 LOADN                            R21 236
      294 LOADN                            R22 227
      295 CALL                             R19 3 1
      296 SETTABLEKS                       R19 R18 K44 ["Color"]
      298 SETTABLEKS                       R18 R17 K122 ["Lighting"]
      300 SETTABLEKS                       R17 R16 K134 ["PreviewWindow"]
      302 DUPTABLE                         R17 K135 [{["Padding"], ["Spacing"] = 6}]
      303 DUPTABLE                         R18 K136 [{["Left"] = 6, ["Top"] = 4, ["Right"] = 6, ["Bottom"] = 3}]
      304 SETTABLEKS                       R18 R17 K36 ["Padding"]
      306 SETTABLEKS                       R17 R16 K137 ["TreeViewToolbar"]
      308 DUPTABLE                         R17 K148 [{["IndicatorOffset"] = 20, ["IndicatorSize"] = 100, ["PreviewRatio"] = 0.5, ["StatusMessagePadding"] = 24, ["ToolbarHeight"] = 30, ["TopBarHeight"] = 40}]
      309 SETTABLEKS                       R17 R16 K149 ["Sizes"]
      311 DUPTABLE                         R17 K166 [{["Width"] = 500, ["Height"] = 100, ["ExpandedWidth"] = 500, ["ExpandedHeight"] = 180, ["TextLabelSize"], ["BoldFont"], ["TextSize"] = 24, ["SubtextSize"] = 16, ["TextAlignment"], ["LoadingBarHeight"] = 12, ["LoadingBarContainerSize"], ["SuccessColor"], ["FailureColor"], ["TopPadding"], ["SuccessWidget"], ["FailureWidget"]}]
      312 GETIMPORT                        R18 K64 [UDim2.new]
      314 LOADN                            R19 1
      315 LOADN                            R20 -10
      316 LOADN                            R21 0
      317 LOADN                            R22 22
      318 CALL                             R18 4 1
      319 SETTABLEKS                       R18 R17 K155 ["TextLabelSize"]
      321 GETIMPORT                        R18 K71 [Enum.Font.SourceSansBold]
      323 SETTABLEKS                       R18 R17 K156 ["BoldFont"]
      325 GETIMPORT                        R18 K168 [Enum.TextXAlignment.Center]
      327 SETTABLEKS                       R18 R17 K157 ["TextAlignment"]
      329 GETIMPORT                        R18 K64 [UDim2.new]
      331 LOADK                            R19 K169 [0.8]
      332 LOADN                            R20 0
      333 LOADN                            R21 0
      334 LOADN                            R22 10
      335 CALL                             R18 4 1
      336 SETTABLEKS                       R18 R17 K160 ["LoadingBarContainerSize"]
      338 GETIMPORT                        R18 K133 [Color3.fromRGB]
      340 LOADN                            R19 2
      341 LOADN                            R20 183
      342 LOADN                            R21 87
      343 CALL                             R18 3 1
      344 SETTABLEKS                       R18 R17 K161 ["SuccessColor"]
      346 GETIMPORT                        R18 K133 [Color3.fromRGB]
      348 LOADN                            R19 255
      349 LOADN                            R20 85
      350 LOADN                            R21 85
      351 CALL                             R18 3 1
      352 SETTABLEKS                       R18 R17 K162 ["FailureColor"]
      354 DUPTABLE                         R18 K170 [{["Left"] = 10, ["Top"] = 20, ["Right"] = 10, ["Bottom"] = 10}]
      355 SETTABLEKS                       R18 R17 K163 ["TopPadding"]
      357 DUPTABLE                         R18 K172 [{"TextProps"}]
      358 DUPTABLE                         R19 K173 [{["Font"], ["TextSize"] = 16, ["TextXAlignment"]}]
      359 GETIMPORT                        R20 K175 [Enum.Font.SourceSans]
      361 SETTABLEKS                       R20 R19 K65 ["Font"]
      363 GETIMPORT                        R20 K168 [Enum.TextXAlignment.Center]
      365 SETTABLEKS                       R20 R19 K167 ["TextXAlignment"]
      367 SETTABLEKS                       R19 R18 K171 ["TextProps"]
      369 SETTABLEKS                       R18 R17 K164 ["SuccessWidget"]
      371 DUPTABLE                         R18 K176 [{"Padding"}]
      372 DUPTABLE                         R19 K177 [{["Left"] = 24, ["Top"] = 12, ["Right"] = 24, ["Bottom"] = 6}]
      373 SETTABLEKS                       R19 R18 K36 ["Padding"]
      375 SETTABLEKS                       R18 R17 K165 ["FailureWidget"]
      377 SETTABLEKS                       R17 R16 K178 ["UploadWidget"]
      379 DUPTABLE                         R17 K181 [{["Height"] = 100, ["IconSize"] = 48, ["IconSpacing"] = 16, ["SubtextSize"] = 18, ["TextSize"] = 24, ["Width"] = 500, ["Dropdown"]}]
      380 DUPTABLE                         R18 K183 [{"Header", "Content"}]
      381 DUPTABLE                         R19 K184 [{["Arrow"], ["Text"], ["Spacing"] = 6, ["Size"]}]
      382 NEWTABLE                         R20 8 0
      384 GETTABLEKS                       R21 R4 K43 ["MainText"]
      386 SETTABLEKS                       R21 R20 K44 ["Color"]
      388 LOADK                            R21 K45 ["rbxasset://textures/StudioSharedUI/arrowSpritesheet.png"]
      389 SETTABLEKS                       R21 R20 K46 ["Image"]
      391 GETIMPORT                        R21 K49 [Vector2.new]
      393 LOADN                            R22 12
      394 LOADN                            R23 0
      395 CALL                             R21 2 1
      396 SETTABLEKS                       R21 R20 K50 ["ImageRectOffset"]
      398 GETIMPORT                        R21 K49 [Vector2.new]
      400 LOADN                            R22 12
      401 LOADN                            R23 12
      402 CALL                             R21 2 1
      403 SETTABLEKS                       R21 R20 K51 ["ImageRectSize"]
      405 GETIMPORT                        R21 K54 [UDim2.fromOffset]
      407 LOADN                            R22 12
      408 LOADN                            R23 12
      409 CALL                             R21 2 1
      410 SETTABLEKS                       R21 R20 K37 ["Size"]
      412 GETTABLEKS                       R21 R5 K55 ["Selected"]
      414 DUPTABLE                         R22 K56 [{"ImageRectOffset"}]
      415 GETIMPORT                        R23 K49 [Vector2.new]
      417 LOADN                            R24 24
      418 LOADN                            R25 0
      419 CALL                             R23 2 1
      420 SETTABLEKS                       R23 R22 K50 ["ImageRectOffset"]
      422 SETTABLE                         R22 R20 R21
      423 SETTABLEKS                       R20 R19 K33 ["Arrow"]
      425 DUPTABLE                         R20 K185 [{["Font"], ["TextColor"], ["TextSize"] = 16, ["TextXAlignment"]}]
      426 GETIMPORT                        R21 K175 [Enum.Font.SourceSans]
      428 SETTABLEKS                       R21 R20 K65 ["Font"]
      430 GETTABLEKS                       R21 R4 K72 ["TitlebarText"]
      432 SETTABLEKS                       R21 R20 K66 ["TextColor"]
      434 GETIMPORT                        R21 K168 [Enum.TextXAlignment.Center]
      436 SETTABLEKS                       R21 R20 K167 ["TextXAlignment"]
      438 SETTABLEKS                       R20 R19 K40 ["Text"]
      440 GETIMPORT                        R20 K64 [UDim2.new]
      442 LOADN                            R21 1
      443 LOADN                            R22 0
      444 LOADN                            R23 0
      445 LOADN                            R24 16
      446 CALL                             R20 4 1
      447 SETTABLEKS                       R20 R19 K37 ["Size"]
      449 SETTABLEKS                       R19 R18 K182 ["Header"]
      451 DUPTABLE                         R19 K176 [{"Padding"}]
      452 DUPTABLE                         R20 K186 [{["Top"] = 6, ["Bottom"] = 6}]
      453 SETTABLEKS                       R20 R19 K36 ["Padding"]
      455 SETTABLEKS                       R19 R18 K23 ["Content"]
      457 SETTABLEKS                       R18 R17 K180 ["Dropdown"]
      459 SETTABLEKS                       R17 R16 K187 ["ErrorWidget"]
      461 DUPTABLE                         R17 K189 [{["Image"] = "rbxasset://textures/StudioSharedUI/alert_error@2x.png", ["Size"]}]
      462 GETIMPORT                        R18 K54 [UDim2.fromOffset]
      464 LOADN                            R19 20
      465 LOADN                            R20 20
      466 CALL                             R18 2 1
      467 SETTABLEKS                       R18 R17 K37 ["Size"]
      469 SETTABLEKS                       R17 R16 K190 ["ErrorIcon"]
      471 DUPTABLE                         R17 K192 [{["Image"] = "rbxasset://textures/StudioSharedUI/alert_warning@2x.png", ["Size"]}]
      472 GETIMPORT                        R18 K54 [UDim2.fromOffset]
      474 LOADN                            R19 20
      475 LOADN                            R20 20
      476 CALL                             R18 2 1
      477 SETTABLEKS                       R18 R17 K37 ["Size"]
      479 SETTABLEKS                       R17 R16 K193 ["WarningIcon"]
      481 DUPTABLE                         R17 K194 [{["TextColor"], ["TextXAlignment"], ["TextSize"] = 10}]
      482 GETIMPORT                        R18 K133 [Color3.fromRGB]
      484 LOADN                            R19 255
      485 LOADN                            R20 85
      486 LOADN                            R21 85
      487 CALL                             R18 3 1
      488 SETTABLEKS                       R18 R17 K66 ["TextColor"]
      490 GETIMPORT                        R18 K195 [Enum.TextXAlignment.Left]
      492 SETTABLEKS                       R18 R17 K167 ["TextXAlignment"]
      494 SETTABLEKS                       R17 R16 K196 ["ErrorStatus"]
      496 DUPTABLE                         R17 K194 [{["TextColor"], ["TextXAlignment"], ["TextSize"] = 10}]
      497 GETIMPORT                        R18 K133 [Color3.fromRGB]
      499 LOADN                            R19 255
      500 LOADN                            R20 170
      501 LOADN                            R21 33
      502 CALL                             R18 3 1
      503 SETTABLEKS                       R18 R17 K66 ["TextColor"]
      505 GETIMPORT                        R18 K195 [Enum.TextXAlignment.Left]
      507 SETTABLEKS                       R18 R17 K167 ["TextXAlignment"]
      509 SETTABLEKS                       R17 R16 K197 ["WarningStatus"]
      511 GETTABLEKS                       R17 R8 K20 ["ExpandablePane"]
      513 MOVE                             R18 R15
      514 GETTABLEKS                       R20 R8 K20 ["ExpandablePane"]
      516 GETTABLE                         R19 R6 R20
      517 NEWTABLE                         R20 1 0
      519 MOVE                             R21 R15
      520 MOVE                             R22 R13
      521 DUPTABLE                         R23 K198 [{"Content"}]
      522 MOVE                             R24 R15
      523 MOVE                             R25 R14
      524 DUPTABLE                         R26 K176 [{"Padding"}]
      525 DUPTABLE                         R27 K199 [{["Left"] = 4, ["Top"] = 10, ["Right"] = 4, ["Bottom"] = 10}]
      526 SETTABLEKS                       R27 R26 K36 ["Padding"]
      528 CALL                             R24 2 1
      529 SETTABLEKS                       R24 R23 K23 ["Content"]
      531 CALL                             R21 2 1
      532 SETTABLEKS                       R21 R20 K200 ["&ImportTree"]
      534 CALL                             R18 2 1
      535 SETTABLE                         R18 R16 R17
      536 GETTABLEKS                       R17 R8 K201 ["LinkText"]
      538 MOVE                             R18 R15
      539 GETTABLEKS                       R20 R8 K201 ["LinkText"]
      541 GETTABLE                         R19 R6 R20
      542 NEWTABLE                         R20 1 0
      544 DUPTABLE                         R21 K202 [{"TextColor"}]
      545 GETTABLEKS                       R22 R4 K203 ["ButtonTextDisabled"]
      547 SETTABLEKS                       R22 R21 K66 ["TextColor"]
      549 SETTABLEKS                       R21 R20 K204 ["&Disabled"]
      551 CALL                             R18 2 1
      552 SETTABLE                         R18 R16 R17
      553 GETTABLEKS                       R17 R8 K18 ["Button"]
      555 MOVE                             R18 R15
      556 GETTABLEKS                       R20 R8 K18 ["Button"]
      558 GETTABLE                         R19 R6 R20
      559 NEWTABLE                         R20 1 0
      561 MOVE                             R21 R15
      562 MOVE                             R22 R12
      563 DUPTABLE                         R23 K205 [{"Size"}]
      564 GETIMPORT                        R24 K54 [UDim2.fromOffset]
      566 LOADN                            R25 180
      567 LOADN                            R26 32
      568 CALL                             R24 2 1
      569 SETTABLEKS                       R24 R23 K37 ["Size"]
      571 CALL                             R21 2 1
      572 SETTABLEKS                       R21 R20 K206 ["&CopyMeshID"]
      574 CALL                             R18 2 1
      575 SETTABLE                         R18 R16 R17
      576 GETTABLEKS                       R17 R8 K207 ["StyledDialog"]
      578 MOVE                             R18 R15
      579 GETTABLEKS                       R20 R8 K207 ["StyledDialog"]
      581 GETTABLE                         R19 R6 R20
      582 NEWTABLE                         R20 1 0
      584 DUPTABLE                         R21 K211 [{["ButtonPadding"] = 12, ["ContentPadding"] = 0}]
      585 SETTABLEKS                       R21 R20 K212 ["&ImportDialog"]
      587 CALL                             R18 2 1
      588 SETTABLE                         R18 R16 R17
      589 NEWTABLE                         R17 16 0
      591 GETTABLEKS                       R18 R4 K213 ["RefreshImage"]
      593 LOADK                            R19 K214 ["rbxasset://textures/GameSettings/refresh_dark_theme.png"]
      594 SETTABLE                         R19 R17 R18
      595 GETTABLEKS                       R18 R4 K117 ["ResetCameraImage"]
      597 LOADK                            R19 K215 ["rbxasset://studio_svg_textures/Lua/ImportPreview/Dark/Large/CameraReset.png"]
      598 SETTABLE                         R19 R17 R18
      599 GETTABLEKS                       R18 R4 K119 ["ShowRigVisualizationImage"]
      601 LOADK                            R19 K216 ["rbxasset://studio_svg_textures/Lua/ImportPreview/Dark/Large/RigVisualization.png"]
      602 SETTABLE                         R19 R17 R18
      603 GETTABLEKS                       R18 R4 K118 ["ShowWorkspaceImage"]
      605 LOADK                            R19 K217 ["rbxasset://studio_svg_textures/Lua/ImportPreview/Dark/Large/WorkspacePreview.png"]
      606 SETTABLE                         R19 R17 R18
      607 GETTABLEKS                       R18 R4 K102 ["MenuImage"]
      609 LOADK                            R19 K218 ["rbxasset://studio_svg_textures/Lua/ImportPreview/Dark/Large/OptionsDots.png"]
      610 SETTABLE                         R19 R17 R18
      611 GETTABLEKS                       R18 R4 K219 ["OpenImage"]
      613 LOADK                            R19 K220 ["rbxasset://studio_svg_textures/Lua/FileSync/Dark/Standard/Open.png"]
      614 SETTABLE                         R19 R17 R18
      615 GETTABLEKS                       R18 R4 K221 ["CleanupImage"]
      617 LOADK                            R19 K222 ["rbxasset://studio_svg_textures/Shared/InsertableObjects/Dark/Standard/Cleanup.png"]
      618 SETTABLE                         R19 R17 R18
      619 GETTABLEKS                       R18 R4 K29 ["ErrorIconSolid"]
      621 LOADK                            R19 K223 ["rbxasset://studio_svg_textures/Shared/Alerts/Dark/Standard/Error.png"]
      622 SETTABLE                         R19 R17 R18
      623 GETTABLEKS                       R18 R4 K30 ["SuccessIconSolid"]
      625 LOADK                            R19 K224 ["rbxasset://studio_svg_textures/Shared/Alerts/Dark/Standard/Success.png"]
      626 SETTABLE                         R19 R17 R18
      627 GETTABLEKS                       R18 R4 K225 ["DefaultBackgroundOverride"]
      629 GETIMPORT                        R19 K227 [Color3.fromHex]
      631 LOADK                            R20 K228 ["#2C2C2C"]
      632 CALL                             R19 1 1
      633 SETTABLE                         R19 R17 R18
      634 GETTABLEKS                       R18 R4 K229 ["OnHoverBackgroundOverride"]
      636 GETIMPORT                        R19 K227 [Color3.fromHex]
      638 LOADK                            R20 K230 ["#565656"]
      639 CALL                             R19 1 1
      640 SETTABLE                         R19 R17 R18
      641 NEWTABLE                         R18 16 0
      643 GETTABLEKS                       R19 R4 K213 ["RefreshImage"]
      645 LOADK                            R20 K231 ["rbxasset://textures/GameSettings/refresh_light_theme.png"]
      646 SETTABLE                         R20 R18 R19
      647 GETTABLEKS                       R19 R4 K117 ["ResetCameraImage"]
      649 LOADK                            R20 K232 ["rbxasset://studio_svg_textures/Lua/ImportPreview/Light/Large/CameraReset.png"]
      650 SETTABLE                         R20 R18 R19
      651 GETTABLEKS                       R19 R4 K119 ["ShowRigVisualizationImage"]
      653 LOADK                            R20 K233 ["rbxasset://studio_svg_textures/Lua/ImportPreview/Light/Large/RigVisualization.png"]
      654 SETTABLE                         R20 R18 R19
      655 GETTABLEKS                       R19 R4 K118 ["ShowWorkspaceImage"]
      657 LOADK                            R20 K234 ["rbxasset://studio_svg_textures/Lua/ImportPreview/Light/Large/WorkspacePreview.png"]
      658 SETTABLE                         R20 R18 R19
      659 GETTABLEKS                       R19 R4 K102 ["MenuImage"]
      661 LOADK                            R20 K235 ["rbxasset://studio_svg_textures/Lua/ImportPreview/Light/Large/OptionsDots.png"]
      662 SETTABLE                         R20 R18 R19
      663 GETTABLEKS                       R19 R4 K219 ["OpenImage"]
      665 LOADK                            R20 K236 ["rbxasset://studio_svg_textures/Lua/FileSync/Light/Standard/Open.png"]
      666 SETTABLE                         R20 R18 R19
      667 GETTABLEKS                       R19 R4 K221 ["CleanupImage"]
      669 LOADK                            R20 K237 ["rbxasset://studio_svg_textures/Shared/InsertableObjects/Light/Standard/Cleanup.png"]
      670 SETTABLE                         R20 R18 R19
      671 GETTABLEKS                       R19 R4 K29 ["ErrorIconSolid"]
      673 LOADK                            R20 K238 ["rbxasset://studio_svg_textures/Shared/Alerts/Light/Standard/Error.png"]
      674 SETTABLE                         R20 R18 R19
      675 GETTABLEKS                       R19 R4 K30 ["SuccessIconSolid"]
      677 LOADK                            R20 K239 ["rbxasset://studio_svg_textures/Shared/Alerts/Light/Standard/Success.png"]
      678 SETTABLE                         R20 R18 R19
      679 GETTABLEKS                       R19 R4 K225 ["DefaultBackgroundOverride"]
      681 GETIMPORT                        R20 K227 [Color3.fromHex]
      683 LOADK                            R21 K240 ["#F6F6F6"]
      684 CALL                             R20 1 1
      685 SETTABLE                         R20 R18 R19
      686 GETTABLEKS                       R19 R4 K229 ["OnHoverBackgroundOverride"]
      688 GETIMPORT                        R20 K227 [Color3.fromHex]
      690 LOADK                            R21 K241 ["#E1E1E1"]
      691 CALL                             R20 1 1
      692 SETTABLE                         R20 R18 R19
      693 DUPCLOSURE                       R19 K242 [PROTO_0]
      694 CAPTURE                          VAL R7
      695 CAPTURE                          VAL R17
      696 CAPTURE                          VAL R18
      697 CAPTURE                          VAL R16
      698 RETURN                           R19 1
