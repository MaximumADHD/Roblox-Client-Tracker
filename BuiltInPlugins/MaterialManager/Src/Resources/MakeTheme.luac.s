PROTO_0:
        0 GETIMPORT                        R0 K3 [Enum.Font.SourceSansBold]
        2 GETIMPORT                        R1 K3 [Enum.Font.SourceSansBold]
        4 GETIMPORT                        R2 K6 [UDim2.fromOffset]
        6 LOADN                            R3 20
        7 LOADN                            R4 20
        8 CALL                             R2 2 1
        9 GETIMPORT                        R3 K6 [UDim2.fromOffset]
       11 LOADN                            R4 5
       12 LOADN                            R5 5
       13 CALL                             R3 2 1
       14 GETIMPORT                        R4 K6 [UDim2.fromOffset]
       16 LOADN                            R5 20
       17 LOADN                            R6 20
       18 CALL                             R4 2 1
       19 GETIMPORT                        R5 K9 [UDim.new]
       21 LOADN                            R6 0
       22 LOADN                            R7 108
       23 CALL                             R5 2 1
       24 GETIMPORT                        R6 K9 [UDim.new]
       26 LOADN                            R7 0
       27 LOADN                            R8 89
       28 CALL                             R6 2 1
       29 GETIMPORT                        R7 K10 [UDim2.new]
       31 LOADN                            R8 1
       32 LOADN                            R9 -30
       33 LOADN                            R10 0
       34 LOADN                            R11 5
       35 CALL                             R7 4 1
       36 GETIMPORT                        R8 K6 [UDim2.fromOffset]
       38 LOADN                            R9 30
       39 LOADN                            R10 30
       40 CALL                             R8 2 1
       41 GETIMPORT                        R9 K10 [UDim2.new]
       43 LOADN                            R10 1
       44 LOADN                            R11 0
       45 LOADN                            R12 0
       46 LOADN                            R13 30
       47 CALL                             R9 4 1
       48 DUPTABLE                         R10 K34 [{"MaterialBrowser", "MaterialPreview", "GeneralSettings", "TextureSettings", "PhysicalSettings", "LabeledElement", "CustomSelectInput", "CustomExpandablePane", "MaterialGrid", "MaterialListItem", "MaterialTileItem", "MaterialHeader", "MaterialInformation", "MaterialOverrides", "OverrideSettings", "TerrainDetailsEditor", "TerrainDetailsSettings", "TilingSettings", "StatusIcon", "TopBar", "PromptSelectorWithPreview", "ViewTypeButton", "ActionButton"}]
       49 DUPTABLE                         R11 K53 [{["BackgroundColor"], ["GridBackgroundColor"], ["HideIcon"] = "rbxasset://textures/MaterialManager/chevrons-left.png", ["IconColor"], ["IconSize"], ["MainViewSize"], ["MaterialEditorSize"], ["MaterialEditorWidth"] = 315, ["MaterialGridSize"], ["MaterialTileWidth"] = 200, ["MinSideBarWidth"] = 120, ["Padding"] = 10, ["TopBarSize"]}]
       50 GETUPVAL                         R12 0
       51 GETTABLEKS                       R12 R12 K54 ["MainBackground"]
       53 SETTABLEKS                       R12 R11 K35 ["BackgroundColor"]
       55 GETUPVAL                         R12 0
       56 GETTABLEKS                       R12 R12 K55 ["ScrollingFrameBackgroundColor"]
       58 SETTABLEKS                       R12 R11 K36 ["GridBackgroundColor"]
       60 GETUPVAL                         R12 0
       61 GETTABLEKS                       R12 R12 K56 ["ButtonText"]
       63 SETTABLEKS                       R12 R11 K39 ["IconColor"]
       65 SETTABLEKS                       R2 R11 K40 ["IconSize"]
       67 GETIMPORT                        R12 K10 [UDim2.new]
       69 LOADN                            R13 1
       70 LOADN                            R14 0
       71 LOADN                            R15 1
       72 LOADN                            R16 -36
       73 CALL                             R12 4 1
       74 SETTABLEKS                       R12 R11 K41 ["MainViewSize"]
       76 GETIMPORT                        R12 K10 [UDim2.new]
       78 LOADN                            R13 0
       79 LOADN                            R14 315
       80 LOADN                            R15 1
       81 LOADN                            R16 0
       82 CALL                             R12 4 1
       83 SETTABLEKS                       R12 R11 K42 ["MaterialEditorSize"]
       85 GETIMPORT                        R12 K10 [UDim2.new]
       87 LOADN                            R13 1
       88 LOADN                            R14 -315
       89 LOADN                            R15 1
       90 LOADN                            R16 0
       91 CALL                             R12 4 1
       92 SETTABLEKS                       R12 R11 K45 ["MaterialGridSize"]
       94 GETIMPORT                        R12 K10 [UDim2.new]
       96 LOADN                            R13 1
       97 LOADN                            R14 0
       98 LOADN                            R15 0
       99 LOADN                            R16 36
      100 CALL                             R12 4 1
      101 SETTABLEKS                       R12 R11 K52 ["TopBarSize"]
      103 SETTABLEKS                       R11 R10 K11 ["MaterialBrowser"]
      105 DUPTABLE                         R11 K62 [{["Ambient"], ["BackgroundColor"], ["BackgroundColorHover"], ["LightColor"], ["LightDirection"] = {-10, -10, 5}}]
      106 GETUPVAL                         R13 1
      107 CALL                             R13 0 1
      108 JUMPIFNOT                        R13 ; [+7]
      109 GETIMPORT                        R12 K65 [Color3.fromRGB]
      111 LOADN                            R13 120
      112 LOADN                            R14 120
      113 LOADN                            R15 135
      114 CALL                             R12 3 1
      115 JUMP                             ; [+6]
      116 GETIMPORT                        R12 K66 [Color3.new]
      118 LOADK                            R13 K67 [0.274]
      119 LOADK                            R14 K67 [0.274]
      120 LOADK                            R15 K67 [0.274]
      121 CALL                             R12 3 1
      122 SETTABLEKS                       R12 R11 K57 ["Ambient"]
      124 GETUPVAL                         R12 0
      125 GETTABLEKS                       R12 R12 K68 ["Button"]
      127 SETTABLEKS                       R12 R11 K35 ["BackgroundColor"]
      129 GETUPVAL                         R12 0
      130 GETTABLEKS                       R12 R12 K69 ["ButtonHover"]
      132 SETTABLEKS                       R12 R11 K58 ["BackgroundColorHover"]
      134 GETUPVAL                         R13 1
      135 CALL                             R13 0 1
      136 JUMPIFNOT                        R13 ; [+7]
      137 GETIMPORT                        R12 K65 [Color3.fromRGB]
      139 LOADN                            R13 316
      140 LOADN                            R14 316
      141 LOADN                            R15 331
      142 CALL                             R12 3 1
      143 JUMP                             ; [+6]
      144 GETIMPORT                        R12 K66 [Color3.new]
      146 LOADN                            R13 1
      147 LOADN                            R14 1
      148 LOADN                            R15 1
      149 CALL                             R12 3 1
      150 SETTABLEKS                       R12 R11 K59 ["LightColor"]
      152 SETTABLEKS                       R11 R10 K12 ["MaterialPreview"]
      154 DUPTABLE                         R11 K76 [{["DialogColumnSize"], ["LabelColumnWidth"], ["ItemSpacing"] = 3, ["ContentPadding"] = 5}]
      155 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      157 LOADN                            R13 145
      158 LOADN                            R14 25
      159 CALL                             R12 2 1
      160 SETTABLEKS                       R12 R11 K70 ["DialogColumnSize"]
      162 SETTABLEKS                       R5 R11 K71 ["LabelColumnWidth"]
      164 SETTABLEKS                       R11 R10 K13 ["GeneralSettings"]
      166 DUPTABLE                         R11 K80 [{["ColumnWidth"] = 145, ["ContentPadding"] = 5, ["ItemSpacing"] = 3, ["LabelColumnWidth"], ["LabelWidth"]}]
      167 SETTABLEKS                       R5 R11 K71 ["LabelColumnWidth"]
      169 SETTABLEKS                       R6 R11 K79 ["LabelWidth"]
      171 SETTABLEKS                       R11 R10 K14 ["TextureSettings"]
      173 DUPTABLE                         R11 K84 [{["ButtonPadding"] = 18, ["ButtonSize"], ["DialogColumnSize"], ["LabelColumnWidth"], ["ItemSpacing"] = 3, ["ContentPadding"] = 5}]
      174 GETIMPORT                        R12 K10 [UDim2.new]
      176 LOADN                            R13 1
      177 LOADN                            R14 -6
      178 LOADN                            R15 0
      179 LOADN                            R16 25
      180 CALL                             R12 4 1
      181 SETTABLEKS                       R12 R11 K83 ["ButtonSize"]
      183 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      185 LOADN                            R13 145
      186 LOADN                            R14 25
      187 CALL                             R12 2 1
      188 SETTABLEKS                       R12 R11 K70 ["DialogColumnSize"]
      190 SETTABLEKS                       R5 R11 K71 ["LabelColumnWidth"]
      192 SETTABLEKS                       R11 R10 K15 ["PhysicalSettings"]
      194 DUPTABLE                         R11 K89 [{"FillDirection", "ImageSize", "LabelYSize", "TextXAlignment"}]
      195 GETIMPORT                        R12 K91 [Enum.FillDirection.Horizontal]
      197 SETTABLEKS                       R12 R11 K85 ["FillDirection"]
      199 SETTABLEKS                       R4 R11 K86 ["ImageSize"]
      201 GETIMPORT                        R12 K9 [UDim.new]
      203 LOADN                            R13 0
      204 LOADN                            R14 24
      205 CALL                             R12 2 1
      206 SETTABLEKS                       R12 R11 K87 ["LabelYSize"]
      208 GETIMPORT                        R12 K93 [Enum.TextXAlignment.Left]
      210 SETTABLEKS                       R12 R11 K88 ["TextXAlignment"]
      212 SETTABLEKS                       R11 R10 K16 ["LabeledElement"]
      214 GETUPVAL                         R11 2
      215 GETUPVAL                         R12 3
      216 DUPTABLE                         R13 K96 [{"PlaceholderTextColor", "BackgroundStyle"}]
      217 GETUPVAL                         R14 0
      218 GETTABLEKS                       R14 R14 K56 ["ButtonText"]
      220 SETTABLEKS                       R14 R13 K94 ["PlaceholderTextColor"]
      222 GETUPVAL                         R14 2
      223 GETUPVAL                         R15 4
      224 DUPTABLE                         R16 K98 [{"Color"}]
      225 GETUPVAL                         R17 0
      226 GETTABLEKS                       R17 R17 K99 ["SelectInputBackgroundColor"]
      228 SETTABLEKS                       R17 R16 K97 ["Color"]
      230 CALL                             R14 2 1
      231 SETTABLEKS                       R14 R13 K95 ["BackgroundStyle"]
      233 CALL                             R11 2 1
      234 SETTABLEKS                       R11 R10 K17 ["CustomSelectInput"]
      236 GETUPVAL                         R11 5
      237 GETTABLEKS                       R11 R11 K100 ["joinDeep"]
      239 GETUPVAL                         R12 6
      240 DUPTABLE                         R13 K102 [{"Header"}]
      241 DUPTABLE                         R14 K105 [{"Background", "Text"}]
      242 GETUPVAL                         R15 0
      243 GETTABLEKS                       R15 R15 K106 ["Titlebar"]
      245 SETTABLEKS                       R15 R14 K103 ["Background"]
      247 DUPTABLE                         R15 K108 [{["Font"], ["TextSize"] = 18}]
      248 SETTABLEKS                       R0 R15 K1 ["Font"]
      250 SETTABLEKS                       R15 R14 K104 ["Text"]
      252 SETTABLEKS                       R14 R13 K101 ["Header"]
      254 CALL                             R11 2 1
      255 SETTABLEKS                       R11 R10 K18 ["CustomExpandablePane"]
      257 DUPTABLE                         R11 K118 [{["BackgroundColor"], ["ChevronRight"] = "rbxasset://textures/MaterialManager/chevrons-right.png", ["GridPadding"] = 4, ["IconColor"], ["IconSize"], ["ListHeight"] = 40, ["ListPadding"] = 2, ["Padding"] = 5, ["ShowIcon"] = "rbxasset://textures/MaterialManager/chevrons-right.png"}]
      258 GETUPVAL                         R12 0
      259 GETTABLEKS                       R12 R12 K55 ["ScrollingFrameBackgroundColor"]
      261 SETTABLEKS                       R12 R11 K35 ["BackgroundColor"]
      263 GETUPVAL                         R12 0
      264 GETTABLEKS                       R12 R12 K56 ["ButtonText"]
      266 SETTABLEKS                       R12 R11 K39 ["IconColor"]
      268 SETTABLEKS                       R2 R11 K40 ["IconSize"]
      270 SETTABLEKS                       R11 R10 K19 ["MaterialGrid"]
      272 DUPTABLE                         R11 K125 [{["ApplyIcon"], ["ApplyIconPosition"], ["ButtonSize"], ["Height"] = 40, ["IconSize"], ["MaterialVariantIcon"], ["Spacing"] = 4, ["TextSize"] = 20}]
      273 DUPTABLE                         R12 K128 [{["Image"] = "rbxasset://textures/MaterialManager/Apply_To_Selection.png", ["Color"]}]
      274 GETUPVAL                         R13 0
      275 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      277 SETTABLEKS                       R13 R12 K97 ["Color"]
      279 SETTABLEKS                       R12 R11 K119 ["ApplyIcon"]
      281 GETIMPORT                        R12 K10 [UDim2.new]
      283 LOADN                            R13 1
      284 LOADN                            R14 -4
      285 LOADN                            R15 0
      286 LOADN                            R16 4
      287 CALL                             R12 4 1
      288 SETTABLEKS                       R12 R11 K120 ["ApplyIconPosition"]
      290 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      292 LOADN                            R13 28
      293 LOADN                            R14 28
      294 CALL                             R12 2 1
      295 SETTABLEKS                       R12 R11 K83 ["ButtonSize"]
      297 SETTABLEKS                       R2 R11 K40 ["IconSize"]
      299 DUPTABLE                         R12 K131 [{["Image"] = "rbxasset://textures/MaterialManager/Material_Variant.png"}]
      300 SETTABLEKS                       R12 R11 K122 ["MaterialVariantIcon"]
      302 SETTABLEKS                       R11 R10 K20 ["MaterialListItem"]
      304 DUPTABLE                         R11 K141 [{["ApplyIcon"], ["ApplyIconPosition"], ["ApplyIconAnchorPoint"], ["ButtonSize"], ["Gradient"], ["GradientHover"], ["GradientPosition"], ["GradientSize"], ["IconSize"], ["MaterialVariantIcon"], ["MaterialVariantIconAnchorPoint"], ["MaterialVariantIconPosition"], ["Padding"] = 6, ["StatusIconPosition"], ["TextSize"] = 20}]
      305 DUPTABLE                         R12 K128 [{["Image"] = "rbxasset://textures/MaterialManager/Apply_To_Selection.png", ["Color"]}]
      306 GETUPVAL                         R13 0
      307 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      309 SETTABLEKS                       R13 R12 K97 ["Color"]
      311 SETTABLEKS                       R12 R11 K119 ["ApplyIcon"]
      313 GETIMPORT                        R12 K10 [UDim2.new]
      315 LOADN                            R13 1
      316 LOADN                            R14 -4
      317 LOADN                            R15 0
      318 LOADN                            R16 4
      319 CALL                             R12 4 1
      320 SETTABLEKS                       R12 R11 K120 ["ApplyIconPosition"]
      322 GETIMPORT                        R12 K143 [Vector2.new]
      324 LOADN                            R13 1
      325 LOADN                            R14 0
      326 CALL                             R12 2 1
      327 SETTABLEKS                       R12 R11 K132 ["ApplyIconAnchorPoint"]
      329 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      331 LOADN                            R13 28
      332 LOADN                            R14 28
      333 CALL                             R12 2 1
      334 SETTABLEKS                       R12 R11 K83 ["ButtonSize"]
      336 GETUPVAL                         R12 0
      337 GETTABLEKS                       R12 R12 K133 ["Gradient"]
      339 SETTABLEKS                       R12 R11 K133 ["Gradient"]
      341 GETUPVAL                         R12 0
      342 GETTABLEKS                       R12 R12 K134 ["GradientHover"]
      344 SETTABLEKS                       R12 R11 K134 ["GradientHover"]
      346 GETIMPORT                        R12 K10 [UDim2.new]
      348 LOADK                            R13 K144 [0.5]
      349 LOADN                            R14 0
      350 LOADN                            R15 1
      351 LOADN                            R16 -2
      352 CALL                             R12 4 1
      353 SETTABLEKS                       R12 R11 K135 ["GradientPosition"]
      355 GETIMPORT                        R12 K10 [UDim2.new]
      357 LOADN                            R13 1
      358 LOADN                            R14 -8
      359 LOADN                            R15 0
      360 LOADN                            R16 24
      361 CALL                             R12 4 1
      362 SETTABLEKS                       R12 R11 K136 ["GradientSize"]
      364 SETTABLEKS                       R2 R11 K40 ["IconSize"]
      366 DUPTABLE                         R12 K131 [{["Image"] = "rbxasset://textures/MaterialManager/Material_Variant.png"}]
      367 SETTABLEKS                       R12 R11 K122 ["MaterialVariantIcon"]
      369 GETIMPORT                        R12 K143 [Vector2.new]
      371 LOADN                            R13 1
      372 LOADN                            R14 1
      373 CALL                             R12 2 1
      374 SETTABLEKS                       R12 R11 K137 ["MaterialVariantIconAnchorPoint"]
      376 GETIMPORT                        R12 K10 [UDim2.new]
      378 LOADN                            R13 1
      379 LOADN                            R14 -4
      380 LOADN                            R15 1
      381 LOADN                            R16 -4
      382 CALL                             R12 4 1
      383 SETTABLEKS                       R12 R11 K138 ["MaterialVariantIconPosition"]
      385 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      387 LOADN                            R13 10
      388 LOADN                            R14 10
      389 CALL                             R12 2 1
      390 SETTABLEKS                       R12 R11 K140 ["StatusIconPosition"]
      392 SETTABLEKS                       R11 R10 K21 ["MaterialTileItem"]
      394 DUPTABLE                         R11 K152 [{["ButtonPosition"], ["ButtonSize"], ["ButtonStyle"] = "RoundSubtle", ["Close"], ["HeaderBackground"], ["HeaderSize"], ["ImagePosition"], ["ImageSize"]}]
      395 SETTABLEKS                       R7 R11 K145 ["ButtonPosition"]
      397 SETTABLEKS                       R8 R11 K83 ["ButtonSize"]
      399 DUPTABLE                         R12 K154 [{["Image"] = "rbxasset://textures/ui/TopBar/close.png", ["Color"]}]
      400 GETUPVAL                         R13 0
      401 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      403 SETTABLEKS                       R13 R12 K97 ["Color"]
      405 SETTABLEKS                       R12 R11 K148 ["Close"]
      407 GETUPVAL                         R12 0
      408 GETTABLEKS                       R12 R12 K55 ["ScrollingFrameBackgroundColor"]
      410 SETTABLEKS                       R12 R11 K149 ["HeaderBackground"]
      412 GETIMPORT                        R12 K10 [UDim2.new]
      414 LOADN                            R13 1
      415 LOADN                            R14 0
      416 LOADN                            R15 0
      417 LOADN                            R16 300
      418 CALL                             R12 4 1
      419 SETTABLEKS                       R12 R11 K150 ["HeaderSize"]
      421 SETTABLEKS                       R3 R11 K151 ["ImagePosition"]
      423 SETTABLEKS                       R4 R11 K86 ["ImageSize"]
      425 SETTABLEKS                       R11 R10 K22 ["MaterialHeader"]
      427 DUPTABLE                         R11 K162 [{["ApplyToSelection"], ["ButtonPosition"], ["ButtonSize"], ["ButtonStyle"] = "RoundSubtle", ["CreateVariant"], ["Delete"], ["HeaderFont"], ["ImagePosition"], ["ImageSize"], ["LabelRowSize"], ["Padding"] = 10, ["TitleTextSize"] = 22}]
      428 DUPTABLE                         R12 K128 [{["Image"] = "rbxasset://textures/MaterialManager/Apply_To_Selection.png", ["Color"]}]
      429 GETUPVAL                         R13 0
      430 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      432 SETTABLEKS                       R13 R12 K97 ["Color"]
      434 SETTABLEKS                       R12 R11 K155 ["ApplyToSelection"]
      436 SETTABLEKS                       R7 R11 K145 ["ButtonPosition"]
      438 SETTABLEKS                       R8 R11 K83 ["ButtonSize"]
      440 DUPTABLE                         R12 K164 [{["Image"] = "rbxasset://textures/MaterialManager/Create_New_Variant.png", ["Color"]}]
      441 GETUPVAL                         R13 0
      442 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      444 SETTABLEKS                       R13 R12 K97 ["Color"]
      446 SETTABLEKS                       R12 R11 K156 ["CreateVariant"]
      448 DUPTABLE                         R12 K166 [{["Image"] = "rbxasset://textures/MaterialManager/Delete.png", ["Color"]}]
      449 GETUPVAL                         R13 0
      450 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      452 SETTABLEKS                       R13 R12 K97 ["Color"]
      454 SETTABLEKS                       R12 R11 K157 ["Delete"]
      456 SETTABLEKS                       R1 R11 K158 ["HeaderFont"]
      458 SETTABLEKS                       R3 R11 K151 ["ImagePosition"]
      460 SETTABLEKS                       R4 R11 K86 ["ImageSize"]
      462 SETTABLEKS                       R9 R11 K159 ["LabelRowSize"]
      464 SETTABLEKS                       R11 R10 K23 ["MaterialInformation"]
      466 DUPTABLE                         R11 K169 [{["HeaderFont"], ["ImageSize"], ["LabelRowSize"], ["OverrideSize"], ["Padding"] = 10, ["SectionHeaderTextSize"] = 18, ["Spacing"] = 20}]
      467 SETTABLEKS                       R1 R11 K158 ["HeaderFont"]
      469 SETTABLEKS                       R4 R11 K86 ["ImageSize"]
      471 SETTABLEKS                       R9 R11 K159 ["LabelRowSize"]
      473 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      475 LOADN                            R13 140
      476 LOADN                            R14 20
      477 CALL                             R12 2 1
      478 SETTABLEKS                       R12 R11 K167 ["OverrideSize"]
      480 SETTABLEKS                       R11 R10 K24 ["MaterialOverrides"]
      482 DUPTABLE                         R11 K170 [{["ContentPadding"] = 5, ["ItemSpacing"] = 3, ["LabelColumnWidth"]}]
      483 SETTABLEKS                       R5 R11 K71 ["LabelColumnWidth"]
      485 SETTABLEKS                       R11 R10 K25 ["OverrideSettings"]
      487 DUPTABLE                         R11 K172 [{["ButtonSize"], ["ButtonStyle"] = "RoundSubtle", ["Delete"], ["DialogColumnSize"], ["ImagePosition"], ["ImageSize"], ["LabelColumnWidth"], ["NameLabelSize"]}]
      488 SETTABLEKS                       R8 R11 K83 ["ButtonSize"]
      490 DUPTABLE                         R12 K166 [{["Image"] = "rbxasset://textures/MaterialManager/Delete.png", ["Color"]}]
      491 GETUPVAL                         R13 0
      492 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      494 SETTABLEKS                       R13 R12 K97 ["Color"]
      496 SETTABLEKS                       R12 R11 K157 ["Delete"]
      498 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      500 LOADN                            R13 145
      501 LOADN                            R14 25
      502 CALL                             R12 2 1
      503 SETTABLEKS                       R12 R11 K70 ["DialogColumnSize"]
      505 SETTABLEKS                       R3 R11 K151 ["ImagePosition"]
      507 SETTABLEKS                       R4 R11 K86 ["ImageSize"]
      509 SETTABLEKS                       R5 R11 K71 ["LabelColumnWidth"]
      511 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      513 LOADN                            R13 110
      514 LOADN                            R14 20
      515 CALL                             R12 2 1
      516 SETTABLEKS                       R12 R11 K171 ["NameLabelSize"]
      518 SETTABLEKS                       R11 R10 K26 ["TerrainDetailsEditor"]
      520 DUPTABLE                         R11 K173 [{["ContentPadding"] = 5, ["DialogColumnSize"], ["ItemSpacing"] = 3, ["LabelColumnWidth"]}]
      521 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      523 LOADN                            R13 145
      524 LOADN                            R14 25
      525 CALL                             R12 2 1
      526 SETTABLEKS                       R12 R11 K70 ["DialogColumnSize"]
      528 SETTABLEKS                       R5 R11 K71 ["LabelColumnWidth"]
      530 SETTABLEKS                       R11 R10 K27 ["TerrainDetailsSettings"]
      532 DUPTABLE                         R11 K173 [{["ContentPadding"] = 5, ["DialogColumnSize"], ["ItemSpacing"] = 3, ["LabelColumnWidth"]}]
      533 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      535 LOADN                            R13 145
      536 LOADN                            R14 25
      537 CALL                             R12 2 1
      538 SETTABLEKS                       R12 R11 K70 ["DialogColumnSize"]
      540 SETTABLEKS                       R5 R11 K71 ["LabelColumnWidth"]
      542 SETTABLEKS                       R11 R10 K28 ["TilingSettings"]
      544 DUPTABLE                         R11 K176 [{"Error", "Warning"}]
      545 DUPTABLE                         R12 K178 [{["Image"] = "rbxasset://textures/StudioSharedUI/alert_error@2x.png"}]
      546 SETTABLEKS                       R12 R11 K174 ["Error"]
      548 DUPTABLE                         R12 K180 [{["Image"] = "rbxasset://textures/StudioSharedUI/alert_warning@2x.png"}]
      549 SETTABLEKS                       R12 R11 K175 ["Warning"]
      551 SETTABLEKS                       R11 R10 K29 ["StatusIcon"]
      553 DUPTABLE                         R11 K191 [{["CreateNewVariant"], ["ShowInExplorer"], ["TopBarButtonWidth"] = 28, ["BackgroundColor"], ["ViewTypeBackground"], ["ButtonSize"], ["Padding"] = 4, ["SearchBarMaxWidth"] = 600, ["SpacerWidth"] = 12, ["ViewTypeSize"]}]
      554 DUPTABLE                         R12 K194 [{["Image"] = "rbxasset://textures/MaterialManager/Create_New_Variant.png", ["Color"], ["Position"], ["Size"]}]
      555 GETUPVAL                         R13 0
      556 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      558 SETTABLEKS                       R13 R12 K97 ["Color"]
      560 GETIMPORT                        R13 K6 [UDim2.fromOffset]
      562 LOADN                            R14 6
      563 LOADN                            R15 6
      564 CALL                             R13 2 1
      565 SETTABLEKS                       R13 R12 K192 ["Position"]
      567 GETIMPORT                        R13 K6 [UDim2.fromOffset]
      569 LOADN                            R14 16
      570 LOADN                            R15 16
      571 CALL                             R13 2 1
      572 SETTABLEKS                       R13 R12 K193 ["Size"]
      574 SETTABLEKS                       R12 R11 K181 ["CreateNewVariant"]
      576 NEWTABLE                         R12 8 0
      578 LOADK                            R13 K195 ["rbxasset://textures/MaterialManager/Show_In_Explorer.png"]
      579 SETTABLEKS                       R13 R12 K126 ["Image"]
      581 GETUPVAL                         R13 0
      582 GETTABLEKS                       R13 R13 K129 ["BrightText"]
      584 SETTABLEKS                       R13 R12 K97 ["Color"]
      586 GETIMPORT                        R13 K6 [UDim2.fromOffset]
      588 LOADN                            R14 6
      589 LOADN                            R15 6
      590 CALL                             R13 2 1
      591 SETTABLEKS                       R13 R12 K192 ["Position"]
      593 GETIMPORT                        R13 K6 [UDim2.fromOffset]
      595 LOADN                            R14 16
      596 LOADN                            R15 16
      597 CALL                             R13 2 1
      598 SETTABLEKS                       R13 R12 K193 ["Size"]
      600 GETUPVAL                         R13 7
      601 GETTABLEKS                       R13 R13 K196 ["Disabled"]
      603 DUPTABLE                         R14 K198 [{["Transparency"] = 0.5}]
      604 SETTABLE                         R14 R12 R13
      605 SETTABLEKS                       R12 R11 K182 ["ShowInExplorer"]
      607 GETUPVAL                         R12 0
      608 GETTABLEKS                       R12 R12 K106 ["Titlebar"]
      610 SETTABLEKS                       R12 R11 K35 ["BackgroundColor"]
      612 GETUPVAL                         R12 0
      613 GETTABLEKS                       R12 R12 K68 ["Button"]
      615 SETTABLEKS                       R12 R11 K185 ["ViewTypeBackground"]
      617 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      619 LOADN                            R13 28
      620 LOADN                            R14 28
      621 CALL                             R12 2 1
      622 SETTABLEKS                       R12 R11 K83 ["ButtonSize"]
      624 GETIMPORT                        R12 K10 [UDim2.new]
      626 LOADN                            R13 0
      627 LOADN                            R14 50
      628 LOADN                            R15 1
      629 LOADN                            R16 0
      630 CALL                             R12 4 1
      631 SETTABLEKS                       R12 R11 K190 ["ViewTypeSize"]
      633 SETTABLEKS                       R11 R10 K30 ["TopBar"]
      635 DUPTABLE                         R11 K230 [{["ExpandIcon"] = "rbxasset://textures/StudioSharedUI/preview_expand.png", ["ClearIcon"] = "rbxasset://textures/StudioSharedUI/preview_clear.png", ["ImportIcon"] = "rbxasset://textures/StudioSharedUI/import@2x.png", ["PreviewBackgroundColor"], ["PreviewBorderColor"], ["ImportIconColor"], ["ImportImageBackground"], ["ButtonColor"], ["ButtonHeight"] = 24, ["ButtonIconColor"], ["ButtonIconHoveredColor"], ["ToolbarTransparency"] = 0.4, ["ToolbarBackgroundColor"], ["ToolbarButtonBackgroundColor"], ["ToolbarHeight"] = 32, ["ColumnWidth"] = 145, ["LabelColumnWidth"], ["PreviewSize"] = 74, ["PaddingVertical"] = 4, ["PaddingHorizontal"] = 21, ["TextHeight"] = 16, ["ExpandedPreviewDefaultSize"], ["ExpandedPreviewMinSize"], ["ExpandedPreviewPadding"]}]
      636 GETUPVAL                         R12 0
      637 GETTABLEKS                       R12 R12 K55 ["ScrollingFrameBackgroundColor"]
      639 SETTABLEKS                       R12 R11 K205 ["PreviewBackgroundColor"]
      641 GETUPVAL                         R12 0
      642 GETTABLEKS                       R12 R12 K231 ["Border"]
      644 SETTABLEKS                       R12 R11 K206 ["PreviewBorderColor"]
      646 GETUPVAL                         R12 0
      647 GETTABLEKS                       R12 R12 K56 ["ButtonText"]
      649 SETTABLEKS                       R12 R11 K207 ["ImportIconColor"]
      651 GETUPVAL                         R12 0
      652 GETTABLEKS                       R12 R12 K208 ["ImportImageBackground"]
      654 SETTABLEKS                       R12 R11 K208 ["ImportImageBackground"]
      656 GETUPVAL                         R12 0
      657 GETTABLEKS                       R12 R12 K68 ["Button"]
      659 SETTABLEKS                       R12 R11 K209 ["ButtonColor"]
      661 GETUPVAL                         R12 0
      662 GETTABLEKS                       R12 R12 K232 ["Icon"]
      664 SETTABLEKS                       R12 R11 K212 ["ButtonIconColor"]
      666 GETIMPORT                        R12 K65 [Color3.fromRGB]
      668 LOADN                            R13 255
      669 LOADN                            R14 255
      670 LOADN                            R15 255
      671 CALL                             R12 3 1
      672 SETTABLEKS                       R12 R11 K213 ["ButtonIconHoveredColor"]
      674 GETUPVAL                         R12 0
      675 GETTABLEKS                       R12 R12 K216 ["ToolbarBackgroundColor"]
      677 SETTABLEKS                       R12 R11 K216 ["ToolbarBackgroundColor"]
      679 GETUPVAL                         R12 0
      680 GETTABLEKS                       R12 R12 K217 ["ToolbarButtonBackgroundColor"]
      682 SETTABLEKS                       R12 R11 K217 ["ToolbarButtonBackgroundColor"]
      684 SETTABLEKS                       R5 R11 K71 ["LabelColumnWidth"]
      686 GETIMPORT                        R12 K143 [Vector2.new]
      688 LOADN                            R13 400
      689 LOADN                            R14 400
      690 CALL                             R12 2 1
      691 SETTABLEKS                       R12 R11 K227 ["ExpandedPreviewDefaultSize"]
      693 GETIMPORT                        R12 K143 [Vector2.new]
      695 LOADN                            R13 100
      696 LOADN                            R14 100
      697 CALL                             R12 2 1
      698 SETTABLEKS                       R12 R11 K228 ["ExpandedPreviewMinSize"]
      700 GETIMPORT                        R12 K9 [UDim.new]
      702 LOADN                            R13 0
      703 LOADN                            R14 16
      704 CALL                             R12 2 1
      705 SETTABLEKS                       R12 R11 K229 ["ExpandedPreviewPadding"]
      707 SETTABLEKS                       R11 R10 K31 ["PromptSelectorWithPreview"]
      709 DUPTABLE                         R11 K235 [{"Grid", "List", "ViewTypeBackground", "ViewTypeSize"}]
      710 GETUPVAL                         R12 0
      711 GETTABLEKS                       R12 R12 K236 ["GridIcon"]
      713 SETTABLEKS                       R12 R11 K233 ["Grid"]
      715 GETUPVAL                         R12 0
      716 GETTABLEKS                       R12 R12 K237 ["ListIcon"]
      718 SETTABLEKS                       R12 R11 K234 ["List"]
      720 GETUPVAL                         R12 0
      721 GETTABLEKS                       R12 R12 K68 ["Button"]
      723 SETTABLEKS                       R12 R11 K185 ["ViewTypeBackground"]
      725 GETIMPORT                        R12 K10 [UDim2.new]
      727 LOADN                            R13 0
      728 LOADN                            R14 50
      729 LOADN                            R15 1
      730 LOADN                            R16 0
      731 CALL                             R12 4 1
      732 SETTABLEKS                       R12 R11 K190 ["ViewTypeSize"]
      734 SETTABLEKS                       R11 R10 K32 ["ViewTypeButton"]
      736 DUPTABLE                         R11 K238 [{"ButtonSize"}]
      737 GETIMPORT                        R12 K6 [UDim2.fromOffset]
      739 LOADN                            R13 28
      740 LOADN                            R14 28
      741 CALL                             R12 2 1
      742 SETTABLEKS                       R12 R11 K83 ["ButtonSize"]
      744 SETTABLEKS                       R11 R10 K33 ["ActionButton"]
      746 RETURN                           R10 1

PROTO_1:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 GETUPVAL                         R3 1
        3 NEWTABLE                         R4 8 0
        5 GETUPVAL                         R5 2
        6 GETTABLEKS                       R5 R5 K0 ["ScrollingFrameBackgroundColor"]
        8 GETIMPORT                        R6 K3 [Color3.fromRGB]
       10 LOADN                            R7 41
       11 LOADN                            R8 41
       12 LOADN                            R9 41
       13 CALL                             R6 3 1
       14 SETTABLE                         R6 R4 R5
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K4 ["SelectInputBackgroundColor"]
       18 GETIMPORT                        R6 K3 [Color3.fromRGB]
       20 LOADN                            R7 60
       21 LOADN                            R8 60
       22 LOADN                            R9 60
       23 CALL                             R6 3 1
       24 SETTABLE                         R6 R4 R5
       25 GETUPVAL                         R5 2
       26 GETTABLEKS                       R5 R5 K5 ["ImportImageBackground"]
       28 GETIMPORT                        R6 K3 [Color3.fromRGB]
       30 LOADN                            R7 34
       31 LOADN                            R8 34
       32 LOADN                            R9 34
       33 CALL                             R6 3 1
       34 SETTABLE                         R6 R4 R5
       35 GETUPVAL                         R5 2
       36 GETTABLEKS                       R5 R5 K6 ["GridIcon"]
       38 LOADK                            R6 K7 ["rbxasset://textures/MaterialManager/Grid_DT.png"]
       39 SETTABLE                         R6 R4 R5
       40 GETUPVAL                         R5 2
       41 GETTABLEKS                       R5 R5 K8 ["ListIcon"]
       43 LOADK                            R6 K9 ["rbxasset://textures/MaterialManager/List_DT.png"]
       44 SETTABLE                         R6 R4 R5
       45 GETUPVAL                         R5 2
       46 GETTABLEKS                       R5 R5 K10 ["Gradient"]
       48 LOADK                            R6 K11 ["rbxasset://textures/MaterialManager/Gradient_DT.png"]
       49 SETTABLE                         R6 R4 R5
       50 GETUPVAL                         R5 2
       51 GETTABLEKS                       R5 R5 K12 ["GradientHover"]
       53 LOADK                            R6 K13 ["rbxasset://textures/MaterialManager/Gradient_Hover_DT.png"]
       54 SETTABLE                         R6 R4 R5
       55 GETUPVAL                         R5 2
       56 GETTABLEKS                       R5 R5 K14 ["FillBucket"]
       58 LOADK                            R6 K15 ["rbxasset://textures/MaterialManager/Fill.png"]
       59 SETTABLE                         R6 R4 R5
       60 CALL                             R2 2 1
       61 GETUPVAL                         R3 0
       62 GETUPVAL                         R4 3
       63 NEWTABLE                         R5 8 0
       65 GETUPVAL                         R6 2
       66 GETTABLEKS                       R6 R6 K0 ["ScrollingFrameBackgroundColor"]
       68 GETIMPORT                        R7 K3 [Color3.fromRGB]
       70 LOADN                            R8 245
       71 LOADN                            R9 245
       72 LOADN                            R10 245
       73 CALL                             R7 3 1
       74 SETTABLE                         R7 R5 R6
       75 GETUPVAL                         R6 2
       76 GETTABLEKS                       R6 R6 K4 ["SelectInputBackgroundColor"]
       78 GETIMPORT                        R7 K3 [Color3.fromRGB]
       80 LOADN                            R8 255
       81 LOADN                            R9 255
       82 LOADN                            R10 255
       83 CALL                             R7 3 1
       84 SETTABLE                         R7 R5 R6
       85 GETUPVAL                         R6 2
       86 GETTABLEKS                       R6 R6 K5 ["ImportImageBackground"]
       88 GETIMPORT                        R7 K3 [Color3.fromRGB]
       90 LOADN                            R8 255
       91 LOADN                            R9 255
       92 LOADN                            R10 255
       93 CALL                             R7 3 1
       94 SETTABLE                         R7 R5 R6
       95 GETUPVAL                         R6 2
       96 GETTABLEKS                       R6 R6 K6 ["GridIcon"]
       98 LOADK                            R7 K16 ["rbxasset://textures/MaterialManager/Grid_LT.png"]
       99 SETTABLE                         R7 R5 R6
      100 GETUPVAL                         R6 2
      101 GETTABLEKS                       R6 R6 K8 ["ListIcon"]
      103 LOADK                            R7 K17 ["rbxasset://textures/MaterialManager/List_LT.png"]
      104 SETTABLE                         R7 R5 R6
      105 GETUPVAL                         R6 2
      106 GETTABLEKS                       R6 R6 K10 ["Gradient"]
      108 LOADK                            R7 K18 ["rbxasset://textures/MaterialManager/Gradient_LT.png"]
      109 SETTABLE                         R7 R5 R6
      110 GETUPVAL                         R6 2
      111 GETTABLEKS                       R6 R6 K12 ["GradientHover"]
      113 LOADK                            R7 K19 ["rbxasset://textures/MaterialManager/Gradient_Hover_LT.png"]
      114 SETTABLE                         R7 R5 R6
      115 GETUPVAL                         R6 2
      116 GETTABLEKS                       R6 R6 K14 ["FillBucket"]
      118 LOADK                            R7 K20 ["rbxasset://textures/MaterialManager/Fill-lighttheme.png"]
      119 SETTABLE                         R7 R5 R6
      120 CALL                             R3 2 1
      121 JUMPIFNOT                        R0 ; [+8]
      122 GETUPVAL                         R4 4
      123 GETTABLEKS                       R4 R4 K21 ["mock"]
      125 MOVE                             R5 R2
      126 MOVE                             R6 R3
      127 CALL                             R4 2 1
      128 MOVE                             R1 R4
      129 JUMP                             ; [+7]
      130 GETUPVAL                         R4 4
      131 GETTABLEKS                       R4 R4 K22 ["new"]
      133 MOVE                             R5 R2
      134 MOVE                             R6 R3
      135 CALL                             R4 2 1
      136 MOVE                             R1 R4
      137 GETUPVAL                         R6 5
      138 CALL                             R6 0 1
      139 NAMECALL                         R4 R1 K23 ["extend"]
      141 CALL                             R4 2 -1
      142 RETURN                           R4 -1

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
       16 GETTABLEKS                       R2 R1 K7 ["Style"]
       18 GETTABLEKS                       R3 R2 K8 ["getRawComponentStyle"]
       20 GETIMPORT                        R4 K4 [require]
       22 GETTABLEKS                       R5 R0 K9 ["Src"]
       24 GETTABLEKS                       R5 R5 K10 ["Flags"]
       26 CALL                             R4 1 1
       27 GETTABLEKS                       R5 R4 K11 ["getFFlagBetterMaterialManagerPreviews"]
       29 GETTABLEKS                       R6 R1 K12 ["Dash"]
       31 GETTABLEKS                       R7 R1 K12 ["Dash"]
       33 GETTABLEKS                       R7 R7 K13 ["join"]
       35 GETTABLEKS                       R8 R1 K14 ["Util"]
       37 GETTABLEKS                       R9 R8 K15 ["StyleModifier"]
       39 GETTABLEKS                       R10 R8 K16 ["deepCopy"]
       41 GETTABLEKS                       R11 R1 K7 ["Style"]
       43 GETTABLEKS                       R12 R11 K17 ["Themes"]
       45 GETTABLEKS                       R12 R12 K18 ["StudioTheme"]
       47 GETTABLEKS                       R13 R11 K17 ["Themes"]
       49 GETTABLEKS                       R13 R13 K19 ["DarkTheme"]
       51 GETTABLEKS                       R14 R11 K17 ["Themes"]
       53 GETTABLEKS                       R14 R14 K20 ["LightTheme"]
       55 GETTABLEKS                       R15 R11 K21 ["StyleKey"]
       57 MOVE                             R16 R3
       58 LOADK                            R17 K22 ["RoundBox"]
       59 CALL                             R16 1 1
       60 MOVE                             R17 R3
       61 LOADK                            R18 K23 ["SelectInput"]
       62 CALL                             R17 1 1
       63 MOVE                             R18 R3
       64 LOADK                            R19 K24 ["ExpandablePane"]
       65 CALL                             R18 1 1
       66 MOVE                             R19 R10
       67 MOVE                             R20 R16
       68 CALL                             R19 1 1
       69 MOVE                             R20 R10
       70 MOVE                             R21 R17
       71 CALL                             R20 1 1
       72 MOVE                             R21 R10
       73 MOVE                             R22 R18
       74 CALL                             R21 1 1
       75 DUPCLOSURE                       R22 K25 [PROTO_0]
       76 CAPTURE                          VAL R15
       77 CAPTURE                          VAL R5
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R20
       80 CAPTURE                          VAL R19
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R21
       83 CAPTURE                          VAL R9
       84 DUPCLOSURE                       R23 K26 [PROTO_1]
       85 CAPTURE                          VAL R7
       86 CAPTURE                          VAL R13
       87 CAPTURE                          VAL R15
       88 CAPTURE                          VAL R14
       89 CAPTURE                          VAL R12
       90 CAPTURE                          VAL R22
       91 RETURN                           R23 1
