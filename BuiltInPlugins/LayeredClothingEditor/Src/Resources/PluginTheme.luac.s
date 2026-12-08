PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["rbxasset://textures/LayeredClothingEditor/Icon_Play_Dark.png"]
        2 SETTABLEKS                       R1 R0 K1 ["PlayImage"]
        4 GETUPVAL                         R0 0
        5 LOADK                            R1 K2 ["rbxasset://textures/LayeredClothingEditor/Icon_AddMore_Dark.png"]
        6 SETTABLEKS                       R1 R0 K3 ["AddMoreImage"]
        8 GETUPVAL                         R0 0
        9 LOADK                            R1 K4 ["rbxasset://textures/LayeredClothingEditor/Icon_MoreAction_Dark.png"]
       10 SETTABLEKS                       R1 R0 K5 ["MoreActionsImage"]
       12 GETUPVAL                         R0 0
       13 LOADK                            R1 K6 ["rbxasset://textures/LayeredClothingEditor/AddMore_Big_50X50_Dark.png"]
       14 SETTABLEKS                       R1 R0 K7 ["AddMoreBigImage"]
       16 RETURN                           R0 0

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+16]
        1 GETUPVAL                         R1 0
        2 LOADK                            R2 K0 ["rbxasset://textures/LayeredClothingEditor/Icon_Play_Dark.png"]
        3 SETTABLEKS                       R2 R1 K1 ["PlayImage"]
        5 GETUPVAL                         R1 0
        6 LOADK                            R2 K2 ["rbxasset://textures/LayeredClothingEditor/Icon_AddMore_Dark.png"]
        7 SETTABLEKS                       R2 R1 K3 ["AddMoreImage"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R2 K4 ["rbxasset://textures/LayeredClothingEditor/Icon_MoreAction_Dark.png"]
       11 SETTABLEKS                       R2 R1 K5 ["MoreActionsImage"]
       13 GETUPVAL                         R1 0
       14 LOADK                            R2 K6 ["rbxasset://textures/LayeredClothingEditor/AddMore_Big_50X50_Dark.png"]
       15 SETTABLEKS                       R2 R1 K7 ["AddMoreBigImage"]
       17 GETUPVAL                         R1 1
       18 LOADK                            R2 K8 ["rbxasset://textures/StudioSharedUI/arrowSpritesheet.png"]
       19 DUPTABLE                         R3 K13 [{["SpriteSize"] = 12, ["NumSprites"] = 4}]
       20 CALL                             R1 2 1
       21 GETTABLEN                        R2 R1 3
       22 GETUPVAL                         R3 2
       23 LOADK                            R4 K14 ["TextInput"]
       24 CALL                             R3 1 1
       25 GETUPVAL                         R4 3
       26 GETTABLEKS                       R4 R4 K15 ["Dictionary"]
       28 GETTABLEKS                       R4 R4 K16 ["join"]
       30 MOVE                             R5 R3
       31 NEWTABLE                         R6 4 0
       33 GETUPVAL                         R7 0
       34 GETTABLEKS                       R7 R7 K17 ["DimmedText"]
       36 SETTABLEKS                       R7 R6 K18 ["PlaceholderTextColor"]
       38 GETUPVAL                         R7 0
       39 GETTABLEKS                       R7 R7 K19 ["MainText"]
       41 SETTABLEKS                       R7 R6 K20 ["TextColor"]
       43 DUPTABLE                         R7 K23 [{"Padding", "BackgroundStyle"}]
       44 DUPTABLE                         R8 K30 [{["Left"] = 10, ["Top"] = 5, ["Right"] = 10, ["Bottom"] = 5}]
       45 SETTABLEKS                       R8 R7 K21 ["Padding"]
       47 DUPTABLE                         R8 K41 [{["Color"], ["BorderColor"], ["Transparency"] = 0, ["BorderTransparency"] = 0, ["BackgroundImage"] = "rbxasset://textures/StudioToolbox/RoundedBackground.png", ["BorderImage"] = "rbxasset://textures/StudioToolbox/RoundedBorder.png", ["SliceCenter"]}]
       48 GETUPVAL                         R9 0
       49 GETTABLEKS                       R9 R9 K42 ["RibbonTab"]
       51 SETTABLEKS                       R9 R8 K31 ["Color"]
       53 GETUPVAL                         R9 0
       54 GETTABLEKS                       R9 R9 K42 ["RibbonTab"]
       56 SETTABLEKS                       R9 R8 K32 ["BorderColor"]
       58 GETIMPORT                        R9 K45 [Rect.new]
       60 LOADN                            R10 3
       61 LOADN                            R11 3
       62 LOADN                            R12 13
       63 LOADN                            R13 13
       64 CALL                             R9 4 1
       65 SETTABLEKS                       R9 R8 K40 ["SliceCenter"]
       67 SETTABLEKS                       R8 R7 K22 ["BackgroundStyle"]
       69 SETTABLEKS                       R7 R6 K46 ["&RoundedBorder"]
       71 CALL                             R4 2 1
       72 DUPTABLE                         R5 K48 [{"Size"}]
       73 GETIMPORT                        R6 K51 [UDim2.fromOffset]
       75 LOADN                            R7 240
       76 LOADN                            R8 80
       77 CALL                             R6 2 1
       78 SETTABLEKS                       R6 R5 K47 ["Size"]
       80 DUPTABLE                         R6 K66 [{["Padding"] = 6, ["ButtonSize"] = 32, ["CageModeIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Cage Mode.png", ["InnerCageIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Inner Cage.png", ["OuterCageIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Outer Cage.png", ["AutoWeightIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Auto-Weight.png", ["OptionsIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Option Dots.png", ["ButtonStyle"]}]
       81 NEWTABLE                         R7 8 0
       83 LOADN                            R8 0
       84 SETTABLEKS                       R8 R7 K21 ["Padding"]
       86 GETUPVAL                         R8 4
       87 SETTABLEKS                       R8 R7 K67 ["Background"]
       89 GETUPVAL                         R8 3
       90 GETTABLEKS                       R8 R8 K15 ["Dictionary"]
       92 GETTABLEKS                       R8 R8 K16 ["join"]
       94 GETUPVAL                         R9 5
       95 DUPTABLE                         R10 K68 [{"Color"}]
       96 GETUPVAL                         R11 0
       97 GETTABLEKS                       R11 R11 K69 ["Button"]
       99 SETTABLEKS                       R11 R10 K31 ["Color"]
      101 CALL                             R8 2 1
      102 SETTABLEKS                       R8 R7 K22 ["BackgroundStyle"]
      104 GETUPVAL                         R8 6
      105 GETTABLEKS                       R8 R8 K70 ["Hover"]
      107 DUPTABLE                         R9 K71 [{"BackgroundStyle"}]
      108 GETUPVAL                         R10 3
      109 GETTABLEKS                       R10 R10 K15 ["Dictionary"]
      111 GETTABLEKS                       R10 R10 K16 ["join"]
      113 GETUPVAL                         R11 5
      114 DUPTABLE                         R12 K68 [{"Color"}]
      115 GETUPVAL                         R13 0
      116 GETTABLEKS                       R13 R13 K72 ["ButtonHover"]
      118 SETTABLEKS                       R13 R12 K31 ["Color"]
      120 CALL                             R10 2 1
      121 SETTABLEKS                       R10 R9 K22 ["BackgroundStyle"]
      123 SETTABLE                         R9 R7 R8
      124 GETUPVAL                         R8 6
      125 GETTABLEKS                       R8 R8 K73 ["Disabled"]
      127 DUPTABLE                         R9 K74 [{"BackgroundStyle", "TextColor"}]
      128 GETUPVAL                         R10 3
      129 GETTABLEKS                       R10 R10 K15 ["Dictionary"]
      131 GETTABLEKS                       R10 R10 K16 ["join"]
      133 GETUPVAL                         R11 5
      134 DUPTABLE                         R12 K68 [{"Color"}]
      135 GETUPVAL                         R13 0
      136 GETTABLEKS                       R13 R13 K75 ["ButtonDisabled"]
      138 SETTABLEKS                       R13 R12 K31 ["Color"]
      140 CALL                             R10 2 1
      141 SETTABLEKS                       R10 R9 K22 ["BackgroundStyle"]
      143 GETUPVAL                         R10 0
      144 GETTABLEKS                       R10 R10 K76 ["ButtonTextDisabled"]
      146 SETTABLEKS                       R10 R9 K20 ["TextColor"]
      148 SETTABLE                         R9 R7 R8
      149 GETUPVAL                         R8 6
      150 GETTABLEKS                       R8 R8 K77 ["Pressed"]
      152 DUPTABLE                         R9 K71 [{"BackgroundStyle"}]
      153 GETUPVAL                         R10 3
      154 GETTABLEKS                       R10 R10 K15 ["Dictionary"]
      156 GETTABLEKS                       R10 R10 K16 ["join"]
      158 GETUPVAL                         R11 5
      159 DUPTABLE                         R12 K68 [{"Color"}]
      160 GETUPVAL                         R13 0
      161 GETTABLEKS                       R13 R13 K78 ["DialogMainButton"]
      163 SETTABLEKS                       R13 R12 K31 ["Color"]
      165 CALL                             R10 2 1
      166 SETTABLEKS                       R10 R9 K22 ["BackgroundStyle"]
      168 SETTABLE                         R9 R7 R8
      169 SETTABLEKS                       R7 R6 K65 ["ButtonStyle"]
      171 DUPTABLE                         R7 K87 [{["Padding"] = 6, ["PaddingSmall"] = 2, ["ButtonSize"] = 32, ["CageVisibilityIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Cage Visibility.png", ["MeshPartVisibilityIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Mesh Visibility Icon.png", ["OptionsIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Option Dots.png", ["FocusMannequinIcon"] = "rbxasset://textures/LayeredClothingEditor/WorkspaceIcons/Center Camera to Mannequin.png"}]
      172 DUPTABLE                         R8 K92 [{["ButtonSize"] = 32, ["VisibilityControlsOffset"] = 128, ["PaneOffsetY"] = 20}]
      173 GETUPVAL                         R9 3
      174 GETTABLEKS                       R9 R9 K15 ["Dictionary"]
      176 GETTABLEKS                       R9 R9 K16 ["join"]
      178 MOVE                             R10 R2
      179 DUPTABLE                         R11 K104 [{["Size"], ["Color"], ["AnchorPoint"], ["Position"], ["Padding"] = 96, ["DropdownFramePadding"] = 12, ["ArrowSize"] = 24, ["DropdownFrameWidth"] = 216, ["Font"], ["TextSize"] = 18}]
      180 GETIMPORT                        R12 K51 [UDim2.fromOffset]
      182 LOADN                            R13 10
      183 LOADN                            R14 10
      184 CALL                             R12 2 1
      185 SETTABLEKS                       R12 R11 K47 ["Size"]
      187 GETUPVAL                         R12 0
      188 GETTABLEKS                       R12 R12 K19 ["MainText"]
      190 SETTABLEKS                       R12 R11 K31 ["Color"]
      192 GETIMPORT                        R12 K106 [Vector2.new]
      194 LOADN                            R13 1
      195 LOADK                            R14 K107 [0.5]
      196 CALL                             R12 2 1
      197 SETTABLEKS                       R12 R11 K93 ["AnchorPoint"]
      199 GETIMPORT                        R12 K108 [UDim2.new]
      201 LOADN                            R13 1
      202 LOADN                            R14 -6
      203 LOADK                            R15 K107 [0.5]
      204 LOADN                            R16 0
      205 CALL                             R12 4 1
      206 SETTABLEKS                       R12 R11 K94 ["Position"]
      208 GETIMPORT                        R12 K111 [Enum.Font.SourceSans]
      210 SETTABLEKS                       R12 R11 K101 ["Font"]
      212 CALL                             R9 2 1
      213 DUPTABLE                         R10 K116 [{["ContentHeight"] = 120, ["ContentSpacing"] = 16}]
      214 DUPTABLE                         R11 K121 [{["PreviewHeight"] = 350, ["GenerateHeight"] = 56}]
      215 DUPTABLE                         R12 K137 [{["GenerateDropdownButtonWidth"] = 228, ["GenerateButtonWidth"] = 150, ["BackButtonWidth"] = 96, ["GenerateDropdownButtonHeight"] = 36, ["ButtonHeight"] = 48, ["ArrowWidth"] = 24, ["WarningIcon"] = "rbxasset://textures/StudioSharedUI/statusWarning.png", ["IconSize"] = 16, ["DropdownItemHeight"] = 22}]
      216 DUPTABLE                         R13 K142 [{["TextBoxHeight"] = 24, ["LabelWidth"] = 64, ["RejectionReasonSpacing"] = 4}]
      217 DUPTABLE                         R14 K147 [{["UIPadding"] = 24, ["Height"] = 24, ["ButtonWidth"] = 64, ["LayoutPadding"] = 6}]
      218 DUPTABLE                         R15 K154 [{["DefaultPointSize"] = 0.015, ["DefaultColor"], ["HoveredColor"], ["SelectedColor"], ["SelectedColorNoWeight"]}]
      219 GETIMPORT                        R16 K156 [Color3.new]
      221 LOADN                            R17 0
      222 LOADN                            R18 1
      223 LOADN                            R19 1
      224 CALL                             R16 3 1
      225 SETTABLEKS                       R16 R15 K150 ["DefaultColor"]
      227 GETIMPORT                        R16 K156 [Color3.new]
      229 LOADN                            R17 1
      230 LOADN                            R18 1
      231 LOADN                            R19 0
      232 CALL                             R16 3 1
      233 SETTABLEKS                       R16 R15 K151 ["HoveredColor"]
      235 GETIMPORT                        R16 K156 [Color3.new]
      237 LOADN                            R17 1
      238 LOADN                            R18 1
      239 LOADN                            R19 0
      240 CALL                             R16 3 1
      241 SETTABLEKS                       R16 R15 K152 ["SelectedColor"]
      243 GETIMPORT                        R16 K156 [Color3.new]
      245 LOADN                            R17 1
      246 LOADN                            R18 0
      247 LOADN                            R19 0
      248 CALL                             R16 3 1
      249 SETTABLEKS                       R16 R15 K153 ["SelectedColorNoWeight"]
      251 DUPTABLE                         R16 K157 [{["DefaultPointSize"] = 0.015}]
      252 DUPTABLE                         R17 K161 [{["Transparency"] = 0.7, ["PointSize"] = 0.1, ["DefaultColor"], ["HoveredColor"], ["SelectedColor"]}]
      253 GETIMPORT                        R18 K156 [Color3.new]
      255 LOADN                            R19 0
      256 LOADN                            R20 0
      257 LOADN                            R21 1
      258 CALL                             R18 3 1
      259 SETTABLEKS                       R18 R17 K150 ["DefaultColor"]
      261 GETIMPORT                        R18 K156 [Color3.new]
      263 LOADN                            R19 1
      264 LOADN                            R20 1
      265 LOADN                            R21 0
      266 CALL                             R18 3 1
      267 SETTABLEKS                       R18 R17 K151 ["HoveredColor"]
      269 GETIMPORT                        R18 K156 [Color3.new]
      271 LOADN                            R19 1
      272 LOADN                            R20 0
      273 LOADN                            R21 0
      274 CALL                             R18 3 1
      275 SETTABLEKS                       R18 R17 K152 ["SelectedColor"]
      277 DUPTABLE                         R18 K163 [{["TitleHeight"] = 32}]
      278 DUPTABLE                         R19 K169 [{["PlayImage"], ["PauseImage"] = "rbxasset://textures/LayeredClothingEditor/Icon_Pause.png", ["PlayButtonWidth"] = 20, ["PlayTimeLabelWidth"] = 60, ["Padding"] = 24}]
      279 GETUPVAL                         R20 0
      280 GETTABLEKS                       R20 R20 K1 ["PlayImage"]
      282 SETTABLEKS                       R20 R19 K1 ["PlayImage"]
      284 DUPTABLE                         R20 K172 [{["HoverLineThickness"] = 0.02}]
      285 DUPTABLE                         R21 K177 [{["AddFromExploreButtonFrameHeight"] = 25, ["AddFromExploreButtonImage"], ["AddFromExploreButtonSize"]}]
      286 GETUPVAL                         R22 0
      287 GETTABLEKS                       R22 R22 K3 ["AddMoreImage"]
      289 SETTABLEKS                       R22 R21 K175 ["AddFromExploreButtonImage"]
      291 GETIMPORT                        R22 K51 [UDim2.fromOffset]
      293 LOADN                            R23 20
      294 LOADN                            R24 20
      295 CALL                             R22 2 1
      296 SETTABLEKS                       R22 R21 K176 ["AddFromExploreButtonSize"]
      298 DUPTABLE                         R22 K180 [{["CageRowTextLabelSize"] = 0.3}]
      299 DUPTABLE                         R23 K181 [{["AddFromExploreButtonFrameHeight"] = 25}]
      300 DUPTABLE                         R24 K183 [{"SelectItemListScrollingFrameStyle"}]
      301 DUPTABLE                         R25 K193 [{["BackgroundColor3"], ["ScrollBarThickness"] = 7, ["BorderSizePixel"] = 0, ["AutoSizeCanvas"] = True, ["AutoSizeLayoutElement"] = "UIListLayout", ["ScrollingDirection"]}]
      302 GETUPVAL                         R26 0
      303 GETTABLEKS                       R26 R26 K194 ["CategoryItem"]
      305 SETTABLEKS                       R26 R25 K184 ["BackgroundColor3"]
      307 GETIMPORT                        R26 K196 [Enum.ScrollingDirection.Y]
      309 SETTABLEKS                       R26 R25 K192 ["ScrollingDirection"]
      311 SETTABLEKS                       R25 R24 K182 ["SelectItemListScrollingFrameStyle"]
      313 DUPTABLE                         R25 K199 [{["MoreButtonSize"] = 20, ["SelectableRowStyle"]}]
      314 NEWTABLE                         R26 4 0
      316 GETUPVAL                         R27 7
      317 SETTABLEKS                       R27 R26 K67 ["Background"]
      319 DUPTABLE                         R27 K202 [{["BorderSize"] = 0, ["Transparency"] = 1}]
      320 SETTABLEKS                       R27 R26 K22 ["BackgroundStyle"]
      322 GETUPVAL                         R27 6
      323 GETTABLEKS                       R27 R27 K70 ["Hover"]
      325 DUPTABLE                         R28 K71 [{"BackgroundStyle"}]
      326 DUPTABLE                         R29 K203 [{["Color"], ["Transparency"] = 0}]
      327 GETUPVAL                         R30 0
      328 GETTABLEKS                       R30 R30 K72 ["ButtonHover"]
      330 SETTABLEKS                       R30 R29 K31 ["Color"]
      332 SETTABLEKS                       R29 R28 K22 ["BackgroundStyle"]
      334 SETTABLE                         R28 R26 R27
      335 GETUPVAL                         R27 6
      336 GETTABLEKS                       R27 R27 K204 ["Selected"]
      338 DUPTABLE                         R28 K71 [{"BackgroundStyle"}]
      339 DUPTABLE                         R29 K203 [{["Color"], ["Transparency"] = 0}]
      340 GETUPVAL                         R30 0
      341 GETTABLEKS                       R30 R30 K205 ["DialogMainButtonSelected"]
      343 SETTABLEKS                       R30 R29 K31 ["Color"]
      345 SETTABLEKS                       R29 R28 K22 ["BackgroundStyle"]
      347 SETTABLE                         R28 R26 R27
      348 SETTABLEKS                       R26 R25 K198 ["SelectableRowStyle"]
      350 DUPTABLE                         R26 K207 [{["MoreButtonImage"], ["MoreButtonSize"] = 20}]
      351 GETUPVAL                         R27 0
      352 GETTABLEKS                       R27 R27 K5 ["MoreActionsImage"]
      354 SETTABLEKS                       R27 R26 K206 ["MoreButtonImage"]
      356 DUPTABLE                         R27 K215 [{["TileSize"], ["TileInnerBorder"], ["ImageFrameSize"], ["ImageSize"], ["TextLabelSize"], ["ButtonBackgroundColor"], ["TextSize"] = 18, ["ImageBackgroundColor"]}]
      357 GETIMPORT                        R28 K51 [UDim2.fromOffset]
      359 LOADN                            R29 140
      360 LOADN                            R30 160
      361 CALL                             R28 2 1
      362 SETTABLEKS                       R28 R27 K208 ["TileSize"]
      364 GETIMPORT                        R28 K106 [Vector2.new]
      366 LOADN                            R29 10
      367 LOADN                            R30 10
      368 CALL                             R28 2 1
      369 SETTABLEKS                       R28 R27 K209 ["TileInnerBorder"]
      371 GETIMPORT                        R28 K51 [UDim2.fromOffset]
      373 LOADN                            R29 120
      374 LOADN                            R30 118
      375 CALL                             R28 2 1
      376 SETTABLEKS                       R28 R27 K210 ["ImageFrameSize"]
      378 GETIMPORT                        R28 K51 [UDim2.fromOffset]
      380 LOADN                            R29 100
      381 LOADN                            R30 98
      382 CALL                             R28 2 1
      383 SETTABLEKS                       R28 R27 K211 ["ImageSize"]
      385 GETIMPORT                        R28 K51 [UDim2.fromOffset]
      387 LOADN                            R29 120
      388 LOADN                            R30 22
      389 CALL                             R28 2 1
      390 SETTABLEKS                       R28 R27 K212 ["TextLabelSize"]
      392 GETUPVAL                         R28 0
      393 GETTABLEKS                       R28 R28 K216 ["ButtonPressed"]
      395 SETTABLEKS                       R28 R27 K213 ["ButtonBackgroundColor"]
      397 GETUPVAL                         R28 0
      398 GETTABLEKS                       R28 R28 K194 ["CategoryItem"]
      400 SETTABLEKS                       R28 R27 K214 ["ImageBackgroundColor"]
      402 DUPTABLE                         R28 K218 [{["Padding"] = 8}]
      403 DUPTABLE                         R29 K222 [{["Padding"] = 6, ["GridContainerSpacing"] = 4, ["GridContainerPadding"] = 8, ["Height"] = 350, ["GridContainerBackgroundColor"]}]
      404 GETUPVAL                         R30 0
      405 GETTABLEKS                       R30 R30 K223 ["SubBackground2"]
      407 SETTABLEKS                       R30 R29 K221 ["GridContainerBackgroundColor"]
      409 DUPTABLE                         R30 K228 [{["TileSize"], ["TilePadding"], ["TileInnerBorder"], ["ImageFrameSize"], ["ImageSize"], ["TextLabelSize"], ["ButtonBackgroundColor"], ["TextSize"] = 18, ["DefaultTileImages"], ["AddNewImage"], ["SmallImageSize"], ["ImageBackgroundColor"]}]
      410 GETIMPORT                        R31 K51 [UDim2.fromOffset]
      412 LOADN                            R32 120
      413 LOADN                            R33 120
      414 CALL                             R31 2 1
      415 SETTABLEKS                       R31 R30 K208 ["TileSize"]
      417 GETIMPORT                        R31 K51 [UDim2.fromOffset]
      419 LOADN                            R32 6
      420 LOADN                            R33 6
      421 CALL                             R31 2 1
      422 SETTABLEKS                       R31 R30 K224 ["TilePadding"]
      424 GETIMPORT                        R31 K106 [Vector2.new]
      426 LOADN                            R32 10
      427 LOADN                            R33 10
      428 CALL                             R31 2 1
      429 SETTABLEKS                       R31 R30 K209 ["TileInnerBorder"]
      431 GETIMPORT                        R31 K51 [UDim2.fromOffset]
      433 LOADN                            R32 120
      434 LOADN                            R33 118
      435 CALL                             R31 2 1
      436 SETTABLEKS                       R31 R30 K210 ["ImageFrameSize"]
      438 GETIMPORT                        R31 K51 [UDim2.fromOffset]
      440 LOADN                            R32 100
      441 LOADN                            R33 98
      442 CALL                             R31 2 1
      443 SETTABLEKS                       R31 R30 K211 ["ImageSize"]
      445 GETIMPORT                        R31 K51 [UDim2.fromOffset]
      447 LOADN                            R32 120
      448 LOADN                            R33 22
      449 CALL                             R31 2 1
      450 SETTABLEKS                       R31 R30 K212 ["TextLabelSize"]
      452 GETUPVAL                         R31 0
      453 GETTABLEKS                       R31 R31 K216 ["ButtonPressed"]
      455 SETTABLEKS                       R31 R30 K213 ["ButtonBackgroundColor"]
      457 NEWTABLE                         R31 4 0
      459 GETUPVAL                         R32 8
      460 GETTABLEKS                       R32 R32 K229 ["TABS_KEYS"]
      462 GETTABLEKS                       R32 R32 K230 ["Avatars"]
      464 LOADK                            R33 K231 ["rbxasset://textures/LayeredClothingEditor/Default_Preview_Avatars.png"]
      465 SETTABLE                         R33 R31 R32
      466 GETUPVAL                         R32 8
      467 GETTABLEKS                       R32 R32 K229 ["TABS_KEYS"]
      469 GETTABLEKS                       R32 R32 K232 ["Clothing"]
      471 LOADK                            R33 K233 ["rbxasset://textures/LayeredClothingEditor/Default_Preview_Clothing.png"]
      472 SETTABLE                         R33 R31 R32
      473 GETUPVAL                         R32 8
      474 GETTABLEKS                       R32 R32 K229 ["TABS_KEYS"]
      476 GETTABLEKS                       R32 R32 K234 ["Animations"]
      478 LOADK                            R33 K235 ["rbxasset://textures/LayeredClothingEditor/Default_Preview_Animation.png"]
      479 SETTABLE                         R33 R31 R32
      480 SETTABLEKS                       R31 R30 K225 ["DefaultTileImages"]
      482 GETUPVAL                         R31 0
      483 GETTABLEKS                       R31 R31 K7 ["AddMoreBigImage"]
      485 SETTABLEKS                       R31 R30 K226 ["AddNewImage"]
      487 GETIMPORT                        R31 K51 [UDim2.fromOffset]
      489 LOADN                            R32 46
      490 LOADN                            R33 42
      491 CALL                             R31 2 1
      492 SETTABLEKS                       R31 R30 K227 ["SmallImageSize"]
      494 GETUPVAL                         R31 0
      495 GETTABLEKS                       R31 R31 K194 ["CategoryItem"]
      497 SETTABLEKS                       R31 R30 K214 ["ImageBackgroundColor"]
      499 DUPTABLE                         R31 K237 [{"LinkColor"}]
      500 GETIMPORT                        R32 K156 [Color3.new]
      502 LOADN                            R33 0
      503 LOADN                            R34 0
      504 LOADN                            R35 0
      505 CALL                             R32 3 1
      506 SETTABLEKS                       R32 R31 K236 ["LinkColor"]
      508 DUPTABLE                         R32 K240 [{"WireColorInner", "WireColorOuter"}]
      509 GETIMPORT                        R33 K242 [Color3.fromRGB]
      511 LOADN                            R34 68
      512 LOADN                            R35 103
      513 LOADN                            R36 128
      514 CALL                             R33 3 1
      515 SETTABLEKS                       R33 R32 K238 ["WireColorInner"]
      517 GETIMPORT                        R33 K242 [Color3.fromRGB]
      519 LOADN                            R34 140
      520 LOADN                            R35 65
      521 LOADN                            R36 168
      522 CALL                             R33 3 1
      523 SETTABLEKS                       R33 R32 K239 ["WireColorOuter"]
      525 DUPTABLE                         R33 K243 [{["ButtonHeight"] = 36}]
      526 DUPTABLE                         R34 K243 [{["ButtonHeight"] = 36}]
      527 DUPTABLE                         R35 K249 [{["Transparency"] = 0.8, ["InBoundsColor"], ["OutBoundsColor"], ["LineThickness"] = 5, ["LineColor"]}]
      528 GETIMPORT                        R36 K156 [Color3.new]
      530 LOADN                            R37 0
      531 LOADN                            R38 0
      532 LOADN                            R39 1
      533 CALL                             R36 3 1
      534 SETTABLEKS                       R36 R35 K245 ["InBoundsColor"]
      536 GETIMPORT                        R36 K156 [Color3.new]
      538 LOADN                            R37 1
      539 LOADN                            R38 0
      540 LOADN                            R39 0
      541 CALL                             R36 3 1
      542 SETTABLEKS                       R36 R35 K246 ["OutBoundsColor"]
      544 GETIMPORT                        R36 K156 [Color3.new]
      546 LOADN                            R37 0
      547 LOADN                            R38 0
      548 LOADN                            R39 0
      549 CALL                             R36 3 1
      550 SETTABLEKS                       R36 R35 K248 ["LineColor"]
      552 DUPTABLE                         R36 K254 [{["DropdownHeight"] = 24, ["DropdownWidth"] = 160, ["Spacing"] = 6}]
      553 DUPTABLE                         R37 K279 [{["BackgroundColor"], ["ButtonColor"], ["RibbonTab"], ["ProgressBarColor"], ["ScrollBarColor"], ["HoverColor"], ["BorderColor"], ["SubTextColor"], ["InfoTextColor"], ["TitleTextColor"], ["TextColor"], ["TextDisabledColor"], ["ErrorColor"], ["LinkColor"], ["Green"], ["White"], ["DisabledColor"], ["ScrollbarTransparency"] = 0.7, ["ScrollbarSize"] = 7, ["TextSize"] = 18, ["RowHeight"] = 32, ["Font"], ["FontBold"], ["PopupMessageSize"], ["MainPadding"] = 20, ["HeaderPadding"] = 8, ["SliderHeight"] = 32, ["ScrollBarThickness"] = 8, ["TabHeight"] = 32, ["BorderSize"] = 1, ["PreviewViewportFrameHeight"] = 250}]
      554 GETUPVAL                         R38 0
      555 GETTABLEKS                       R38 R38 K280 ["MainBackground"]
      557 SETTABLEKS                       R38 R37 K255 ["BackgroundColor"]
      559 GETUPVAL                         R38 0
      560 GETTABLEKS                       R38 R38 K69 ["Button"]
      562 SETTABLEKS                       R38 R37 K256 ["ButtonColor"]
      564 GETUPVAL                         R38 0
      565 GETTABLEKS                       R38 R38 K42 ["RibbonTab"]
      567 SETTABLEKS                       R38 R37 K42 ["RibbonTab"]
      569 GETUPVAL                         R38 0
      570 GETTABLEKS                       R38 R38 K205 ["DialogMainButtonSelected"]
      572 SETTABLEKS                       R38 R37 K257 ["ProgressBarColor"]
      574 GETUPVAL                         R38 0
      575 GETTABLEKS                       R38 R38 K281 ["ScrollBar"]
      577 SETTABLEKS                       R38 R37 K258 ["ScrollBarColor"]
      579 GETUPVAL                         R38 0
      580 GETTABLEKS                       R38 R38 K72 ["ButtonHover"]
      582 SETTABLEKS                       R38 R37 K259 ["HoverColor"]
      584 GETUPVAL                         R38 0
      585 GETTABLEKS                       R38 R38 K282 ["Border"]
      587 SETTABLEKS                       R38 R37 K32 ["BorderColor"]
      589 GETUPVAL                         R38 0
      590 GETTABLEKS                       R38 R38 K283 ["SubText"]
      592 SETTABLEKS                       R38 R37 K260 ["SubTextColor"]
      594 GETUPVAL                         R38 0
      595 GETTABLEKS                       R38 R38 K17 ["DimmedText"]
      597 SETTABLEKS                       R38 R37 K261 ["InfoTextColor"]
      599 GETUPVAL                         R38 0
      600 GETTABLEKS                       R38 R38 K284 ["TitlebarText"]
      602 SETTABLEKS                       R38 R37 K262 ["TitleTextColor"]
      604 GETUPVAL                         R38 0
      605 GETTABLEKS                       R38 R38 K19 ["MainText"]
      607 SETTABLEKS                       R38 R37 K20 ["TextColor"]
      609 GETIMPORT                        R38 K242 [Color3.fromRGB]
      611 LOADN                            R39 148
      612 LOADN                            R40 148
      613 LOADN                            R41 148
      614 CALL                             R38 3 1
      615 SETTABLEKS                       R38 R37 K263 ["TextDisabledColor"]
      617 GETUPVAL                         R38 0
      618 GETTABLEKS                       R38 R38 K285 ["ErrorText"]
      620 SETTABLEKS                       R38 R37 K264 ["ErrorColor"]
      622 GETUPVAL                         R38 0
      623 GETTABLEKS                       R38 R38 K286 ["LinkText"]
      625 SETTABLEKS                       R38 R37 K236 ["LinkColor"]
      627 GETIMPORT                        R38 K242 [Color3.fromRGB]
      629 LOADN                            R39 64
      630 LOADN                            R40 166
      631 LOADN                            R41 81
      632 CALL                             R38 3 1
      633 SETTABLEKS                       R38 R37 K265 ["Green"]
      635 GETIMPORT                        R38 K242 [Color3.fromRGB]
      637 LOADN                            R39 255
      638 LOADN                            R40 255
      639 LOADN                            R41 255
      640 CALL                             R38 3 1
      641 SETTABLEKS                       R38 R37 K266 ["White"]
      643 GETUPVAL                         R38 0
      644 GETTABLEKS                       R38 R38 K287 ["MainTextDisabled"]
      646 SETTABLEKS                       R38 R37 K267 ["DisabledColor"]
      648 GETIMPORT                        R38 K111 [Enum.Font.SourceSans]
      650 SETTABLEKS                       R38 R37 K101 ["Font"]
      652 GETIMPORT                        R38 K289 [Enum.Font.SourceSansSemibold]
      654 SETTABLEKS                       R38 R37 K271 ["FontBold"]
      656 GETIMPORT                        R38 K106 [Vector2.new]
      658 LOADN                            R39 200
      659 LOADN                            R40 100
      660 CALL                             R38 2 1
      661 SETTABLEKS                       R38 R37 K272 ["PopupMessageSize"]
      663 NEWTABLE                         R38 64 0
      665 SETTABLEKS                       R10 R38 K290 ["AssetTypeScreen"]
      667 SETTABLEKS                       R6 R38 K291 ["CageControls"]
      669 SETTABLEKS                       R7 R38 K292 ["VisibilityControls"]
      671 SETTABLEKS                       R8 R38 K293 ["WorkspaceEditorControls"]
      673 SETTABLEKS                       R11 R38 K294 ["EditorScreen"]
      675 SETTABLEKS                       R12 R38 K295 ["GenerateScreen"]
      677 SETTABLEKS                       R29 R38 K296 ["PreviewFrame"]
      679 SETTABLEKS                       R9 R38 K297 ["DeformerDropdownMenu"]
      681 SETTABLEKS                       R14 R38 K298 ["LatticeToolSettings"]
      683 SETTABLEKS                       R21 R38 K299 ["AddItemFromExplorerButton"]
      685 SETTABLEKS                       R22 R38 K300 ["EditingModeFrame"]
      687 SETTABLEKS                       R28 R38 K301 ["EditingModeRadioButtonList"]
      689 SETTABLEKS                       R5 R38 K302 ["InExperiencePreviewerFrame"]
      691 SETTABLEKS                       R23 R38 K303 ["SelectItemFrame"]
      693 SETTABLEKS                       R24 R38 K304 ["SelectItemList"]
      695 SETTABLEKS                       R25 R38 K305 ["SelectItemListRow"]
      697 SETTABLEKS                       R26 R38 K306 ["SelectItemMoreButton"]
      699 SETTABLEKS                       R30 R38 K307 ["PreviewGrid"]
      701 SETTABLEKS                       R18 R38 K308 ["EditTransparencyView"]
      703 SETTABLEKS                       R19 R38 K309 ["AnimPlaybackSlider"]
      705 SETTABLEKS                       R36 R38 K310 ["ScaleTypeDropdown"]
      707 SETTABLEKS                       R27 R38 K311 ["Tile"]
      709 SETTABLEKS                       R13 R38 K312 ["SelectFrame"]
      711 SETTABLEKS                       R16 R38 K313 ["PointTool"]
      713 SETTABLEKS                       R15 R38 K314 ["Point"]
      715 SETTABLEKS                       R17 R38 K315 ["ControlPoint"]
      717 SETTABLEKS                       R31 R38 K316 ["Lattice"]
      719 SETTABLEKS                       R32 R38 K317 ["Wireframe"]
      721 SETTABLEKS                       R33 R38 K318 ["ResetSettings"]
      723 SETTABLEKS                       R34 R38 K319 ["PreviewToStarterCharacterButton"]
      725 SETTABLEKS                       R4 R38 K14 ["TextInput"]
      727 SETTABLEKS                       R20 R38 K320 ["InstanceSelector"]
      729 SETTABLEKS                       R35 R38 K321 ["MeshPartTool"]
      731 RETURN                           R37 2

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["SimpleTab"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Dictionary"]
        6 GETTABLEKS                       R2 R2 K2 ["join"]
        8 GETUPVAL                         R3 2
        9 LOADK                            R4 K0 ["SimpleTab"]
       10 CALL                             R3 1 1
       11 NEWTABLE                         R4 8 0
       13 GETUPVAL                         R5 3
       14 GETTABLEKS                       R5 R5 K3 ["ButtonText"]
       16 SETTABLEKS                       R5 R4 K4 ["Color"]
       18 GETUPVAL                         R5 3
       19 GETTABLEKS                       R5 R5 K5 ["MainBackground"]
       21 SETTABLEKS                       R5 R4 K6 ["BackgroundColor"]
       23 GETUPVAL                         R5 3
       24 GETTABLEKS                       R5 R5 K5 ["MainBackground"]
       26 SETTABLEKS                       R5 R4 K7 ["BorderColor"]
       28 GETUPVAL                         R5 3
       29 GETTABLEKS                       R5 R5 K8 ["DialogMainButton"]
       31 SETTABLEKS                       R5 R4 K9 ["TopLineColor"]
       33 GETUPVAL                         R5 3
       34 GETTABLEKS                       R5 R5 K10 ["Border"]
       36 SETTABLEKS                       R5 R4 K11 ["BottomLineColor"]
       38 GETUPVAL                         R5 4
       39 GETTABLEKS                       R5 R5 K12 ["Hover"]
       41 DUPTABLE                         R6 K13 [{"Color"}]
       42 GETUPVAL                         R7 3
       43 GETTABLEKS                       R7 R7 K8 ["DialogMainButton"]
       45 SETTABLEKS                       R7 R6 K4 ["Color"]
       47 SETTABLE                         R6 R4 R5
       48 GETUPVAL                         R5 4
       49 GETTABLEKS                       R5 R5 K14 ["Selected"]
       51 DUPTABLE                         R6 K15 [{"BottomLineColor", "BackgroundColor", "BorderColor"}]
       52 GETUPVAL                         R7 3
       53 GETTABLEKS                       R7 R7 K5 ["MainBackground"]
       55 SETTABLEKS                       R7 R6 K11 ["BottomLineColor"]
       57 GETUPVAL                         R7 3
       58 GETTABLEKS                       R7 R7 K5 ["MainBackground"]
       60 SETTABLEKS                       R7 R6 K6 ["BackgroundColor"]
       62 GETUPVAL                         R7 3
       63 GETTABLEKS                       R7 R7 K10 ["Border"]
       65 SETTABLEKS                       R7 R6 K7 ["BorderColor"]
       67 SETTABLE                         R6 R4 R5
       68 GETUPVAL                         R5 4
       69 GETTABLEKS                       R5 R5 K16 ["Disabled"]
       71 DUPTABLE                         R6 K13 [{"Color"}]
       72 GETUPVAL                         R7 3
       73 GETTABLEKS                       R7 R7 K17 ["ButtonTextDisabled"]
       75 SETTABLEKS                       R7 R6 K4 ["Color"]
       77 SETTABLE                         R6 R4 R5
       78 CALL                             R2 2 1
       79 SETTABLE                         R2 R0 R1
       80 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 2
        3 NEWTABLE                         R3 0 0
        5 GETIMPORT                        R4 K1 [pairs]
        7 MOVE                             R5 R2
        8 CALL                             R4 1 3
        9 FORGPREP_NEXT                    R4
       10 GETUPVAL                         R9 1
       11 MOVE                             R11 R7
       12 NAMECALL                         R9 R9 K2 ["add"]
       14 CALL                             R9 2 1
       15 SETTABLE                         R8 R3 R9
       16 FORGLOOP                         R4 2 ; [-7]
       18 GETUPVAL                         R4 2
       19 MOVE                             R5 R3
       20 CALL                             R4 1 0
       21 GETUPVAL                         R4 3
       22 GETTABLEKS                       R4 R4 K3 ["Dictionary"]
       24 GETTABLEKS                       R4 R4 K4 ["join"]
       26 MOVE                             R5 R1
       27 MOVE                             R6 R3
       28 CALL                             R4 2 -1
       29 RETURN                           R4 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 1
        6 GETUPVAL                         R1 3
        7 GETUPVAL                         R2 4
        8 GETTABLEKS                       R2 R2 K1 ["StyleRoot"]
       10 GETUPVAL                         R3 5
       11 CALL                             R3 0 1
       12 MOVE                             R4 R0
       13 CALL                             R1 3 1
       14 CALL                             R1 0 -1
       15 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mock"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 1
        6 GETUPVAL                         R1 3
        7 GETUPVAL                         R2 4
        8 GETTABLEKS                       R2 R2 K1 ["StyleRoot"]
       10 GETUPVAL                         R3 5
       11 LOADB                            R4 1
       12 CALL                             R3 1 1
       13 MOVE                             R4 R0
       14 CALL                             R1 3 1
       15 CALL                             R1 0 -1
       16 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["mock"]
        3 CALL                             R1 0 -1
        4 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Cryo"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["AvatarToolsShared"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["Util"]
       25 GETTABLEKS                       R3 R3 K9 ["AccessoryAndBodyToolShared"]
       27 GETTABLEKS                       R4 R3 K10 ["PreviewConstants"]
       29 GETIMPORT                        R5 K4 [require]
       31 GETTABLEKS                       R6 R0 K5 ["Packages"]
       33 GETTABLEKS                       R6 R6 K11 ["Framework"]
       35 CALL                             R5 1 1
       36 GETTABLEKS                       R6 R5 K8 ["Util"]
       38 GETTABLEKS                       R7 R6 K12 ["StyleModifier"]
       40 GETTABLEKS                       R8 R6 K13 ["deepCopy"]
       42 GETTABLEKS                       R9 R5 K14 ["UI"]
       44 GETTABLEKS                       R10 R5 K8 ["Util"]
       46 GETTABLEKS                       R10 R10 K15 ["Spritesheet"]
       48 GETTABLEKS                       R11 R5 K16 ["Style"]
       50 GETTABLEKS                       R12 R11 K17 ["makeTheme"]
       52 GETTABLEKS                       R13 R11 K18 ["Themes"]
       54 GETTABLEKS                       R13 R13 K19 ["StudioTheme"]
       56 GETTABLEKS                       R14 R11 K20 ["StyleKey"]
       58 GETTABLEKS                       R15 R11 K21 ["ComponentSymbols"]
       60 GETTABLEKS                       R16 R11 K22 ["getRawComponentStyle"]
       62 GETTABLEKS                       R17 R9 K23 ["Box"]
       64 GETTABLEKS                       R18 R9 K24 ["RoundBox"]
       66 MOVE                             R19 R16
       67 LOADK                            R20 K24 ["RoundBox"]
       68 CALL                             R19 1 1
       69 MOVE                             R20 R8
       70 MOVE                             R21 R19
       71 CALL                             R20 1 1
       72 GETTABLEKS                       R21 R11 K18 ["Themes"]
       74 GETTABLEKS                       R21 R21 K25 ["DarkTheme"]
       76 GETTABLEKS                       R22 R11 K18 ["Themes"]
       78 GETTABLEKS                       R22 R22 K26 ["LightTheme"]
       80 GETTABLEKS                       R23 R1 K27 ["Dictionary"]
       82 GETTABLEKS                       R23 R23 K28 ["join"]
       84 MOVE                             R24 R21
       85 NEWTABLE                         R25 4 0
       87 GETTABLEKS                       R26 R14 K29 ["PlayImage"]
       89 LOADK                            R27 K30 ["rbxasset://textures/LayeredClothingEditor/Icon_Play_Light.png"]
       90 SETTABLE                         R27 R25 R26
       91 GETTABLEKS                       R26 R14 K31 ["AddMoreImage"]
       93 LOADK                            R27 K32 ["rbxasset://textures/LayeredClothingEditor/Icon_AddMore_Light.png"]
       94 SETTABLE                         R27 R25 R26
       95 GETTABLEKS                       R26 R14 K33 ["MoreActionsImage"]
       97 LOADK                            R27 K34 ["rbxasset://textures/LayeredClothingEditor/Icon_MoreAction_Light.png"]
       98 SETTABLE                         R27 R25 R26
       99 GETTABLEKS                       R26 R14 K35 ["AddMoreBigImage"]
      101 LOADK                            R27 K36 ["rbxasset://textures/LayeredClothingEditor/AddMore_Big_50X50_Light.png"]
      102 SETTABLE                         R27 R25 R26
      103 CALL                             R23 2 1
      104 GETTABLEKS                       R24 R1 K27 ["Dictionary"]
      106 GETTABLEKS                       R24 R24 K28 ["join"]
      108 MOVE                             R25 R22
      109 NEWTABLE                         R26 4 0
      111 GETTABLEKS                       R27 R14 K29 ["PlayImage"]
      113 LOADK                            R28 K37 ["rbxasset://textures/LayeredClothingEditor/Icon_Play_Dark.png"]
      114 SETTABLE                         R28 R26 R27
      115 GETTABLEKS                       R27 R14 K31 ["AddMoreImage"]
      117 LOADK                            R28 K38 ["rbxasset://textures/LayeredClothingEditor/Icon_AddMore_Dark.png"]
      118 SETTABLE                         R28 R26 R27
      119 GETTABLEKS                       R27 R14 K33 ["MoreActionsImage"]
      121 LOADK                            R28 K39 ["rbxasset://textures/LayeredClothingEditor/Icon_MoreAction_Dark.png"]
      122 SETTABLE                         R28 R26 R27
      123 GETTABLEKS                       R27 R14 K35 ["AddMoreBigImage"]
      125 LOADK                            R28 K40 ["rbxasset://textures/LayeredClothingEditor/AddMore_Big_50X50_Dark.png"]
      126 SETTABLE                         R28 R26 R27
      127 CALL                             R24 2 1
      128 DUPCLOSURE                       R25 K41 [PROTO_0]
      129 CAPTURE                          VAL R14
      130 DUPCLOSURE                       R26 K42 [PROTO_1]
      131 CAPTURE                          VAL R14
      132 CAPTURE                          VAL R10
      133 CAPTURE                          VAL R16
      134 CAPTURE                          VAL R1
      135 CAPTURE                          VAL R18
      136 CAPTURE                          VAL R20
      137 CAPTURE                          VAL R7
      138 CAPTURE                          VAL R17
      139 CAPTURE                          VAL R4
      140 DUPCLOSURE                       R27 K43 [PROTO_2]
      141 CAPTURE                          VAL R15
      142 CAPTURE                          VAL R1
      143 CAPTURE                          VAL R16
      144 CAPTURE                          VAL R14
      145 CAPTURE                          VAL R7
      146 DUPCLOSURE                       R28 K44 [PROTO_3]
      147 CAPTURE                          VAL R26
      148 CAPTURE                          VAL R15
      149 CAPTURE                          VAL R27
      150 CAPTURE                          VAL R1
      151 NEWTABLE                         R29 4 0
      153 DUPCLOSURE                       R30 K45 [PROTO_4]
      154 CAPTURE                          VAL R13
      155 CAPTURE                          VAL R23
      156 CAPTURE                          VAL R24
      157 CAPTURE                          VAL R12
      158 CAPTURE                          VAL R2
      159 CAPTURE                          VAL R28
      160 SETTABLEKS                       R30 R29 K46 ["makePluginTheme"]
      162 DUPCLOSURE                       R30 K47 [PROTO_5]
      163 CAPTURE                          VAL R13
      164 CAPTURE                          VAL R23
      165 CAPTURE                          VAL R24
      166 CAPTURE                          VAL R12
      167 CAPTURE                          VAL R2
      168 CAPTURE                          VAL R28
      169 SETTABLEKS                       R30 R29 K48 ["mock"]
      171 DUPCLOSURE                       R30 K49 [PROTO_6]
      172 CAPTURE                          VAL R29
      173 SETTABLEKS                       R30 R29 K50 ["getMockTheme"]
      175 RETURN                           R29 1
