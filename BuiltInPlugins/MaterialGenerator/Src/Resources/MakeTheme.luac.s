PROTO_0:
        0 LOADNIL                          R1
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["mock"]
        5 CALL                             R2 0 1
        6 MOVE                             R1 R2
        7 JUMP                             ; [+5]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K1 ["new"]
       11 CALL                             R2 0 1
       12 MOVE                             R1 R2
       13 GETUPVAL                         R4 1
       14 NAMECALL                         R2 R1 K2 ["extend"]
       16 CALL                             R2 2 -1
       17 RETURN                           R2 -1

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
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["MaterialFramework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R2 K9 ["Style"]
       32 GETTABLEKS                       R5 R4 K10 ["StyleKey"]
       34 GETTABLEKS                       R6 R4 K11 ["getRawComponentStyle"]
       36 GETTABLEKS                       R7 R4 K12 ["ComponentSymbols"]
       38 GETTABLEKS                       R8 R2 K13 ["UI"]
       40 GETTABLEKS                       R9 R8 K14 ["Image"]
       42 GETIMPORT                        R10 K4 [require]
       44 GETTABLEKS                       R11 R0 K15 ["Src"]
       46 GETTABLEKS                       R11 R11 K16 ["Flags"]
       48 GETTABLEKS                       R11 R11 K17 ["getFFlagMaterialGeneratorSupportVariations2"]
       50 CALL                             R10 1 1
       51 GETTABLEKS                       R11 R2 K18 ["Util"]
       53 GETTABLEKS                       R11 R11 K19 ["StyleModifier"]
       55 GETTABLEKS                       R12 R3 K20 ["Resources"]
       57 GETTABLEKS                       R12 R12 K21 ["Theme"]
       59 GETIMPORT                        R13 K4 [require]
       61 GETTABLEKS                       R14 R0 K15 ["Src"]
       63 GETTABLEKS                       R14 R14 K20 ["Resources"]
       65 GETTABLEKS                       R14 R14 K21 ["Theme"]
       67 CALL                             R13 1 1
       68 DUPTABLE                         R14 K25 [{["Image"] = "rbxasset://textures/DevConsole/Close.png", ["Color"], ["Size"]}]
       69 GETTABLEKS                       R15 R5 K26 ["ErrorText"]
       71 SETTABLEKS                       R15 R14 K23 ["Color"]
       73 GETIMPORT                        R15 K29 [UDim2.fromScale]
       75 LOADN                            R16 1
       76 LOADN                            R17 1
       77 CALL                             R15 2 1
       78 SETTABLEKS                       R15 R14 K24 ["Size"]
       80 NEWTABLE                         R15 16 0
       82 DUPTABLE                         R16 K55 [{["GenerateButtonSize"], ["UploadButtonSize"], ["MultiLinePrompt"] = True, ["Padding"] = 10, ["PromptHeight"], ["RowHeight"] = 32, ["Size"], ["VerticalSpacing"] = 6, ["ErrorPadding"] = 32, ["ErrorSpacing"] = 32, ["ErrorLabelSpacing"] = 8, ["RetryButtonSize"], ["ErrorMessageTextColor"], ["AddImageButtonIconColor"], ["AddImageButtonIconColorNoImage"], ["ImagePadding"] = 5, ["ImageCornerRadius"], ["ImageBackgroundColor3"], ["ImageColor3"], ["ImageBorderColor"]}]
       83 GETIMPORT                        R17 K57 [UDim2.fromOffset]
       85 LOADN                            R18 80
       86 LOADN                            R19 32
       87 CALL                             R17 2 1
       88 SETTABLEKS                       R17 R16 K30 ["GenerateButtonSize"]
       90 GETIMPORT                        R17 K57 [UDim2.fromOffset]
       92 LOADN                            R18 32
       93 LOADN                            R19 32
       94 CALL                             R17 2 1
       95 SETTABLEKS                       R17 R16 K31 ["UploadButtonSize"]
       97 MOVE                             R18 R10
       98 CALL                             R18 0 1
       99 JUMPIFNOT                        R18 ; [+2]
      100 LOADN                            R17 88
      101 JUMP                             ; [+1]
      102 LOADN                            R17 64
      103 SETTABLEKS                       R17 R16 K36 ["PromptHeight"]
      105 GETIMPORT                        R17 K59 [UDim2.new]
      107 LOADN                            R18 1
      108 LOADN                            R19 0
      109 LOADN                            R20 0
      110 LOADN                            R21 102
      111 CALL                             R17 4 1
      112 SETTABLEKS                       R17 R16 K24 ["Size"]
      114 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      116 LOADN                            R18 150
      117 LOADN                            R19 44
      118 CALL                             R17 2 1
      119 SETTABLEKS                       R17 R16 K45 ["RetryButtonSize"]
      121 GETTABLEKS                       R17 R5 K60 ["TextSecondary"]
      123 SETTABLEKS                       R17 R16 K46 ["ErrorMessageTextColor"]
      125 GETTABLEKS                       R17 R5 K61 ["MainText"]
      127 SETTABLEKS                       R17 R16 K47 ["AddImageButtonIconColor"]
      129 GETTABLEKS                       R17 R5 K61 ["MainText"]
      131 SETTABLEKS                       R17 R16 K48 ["AddImageButtonIconColorNoImage"]
      133 GETIMPORT                        R17 K63 [UDim.new]
      135 LOADN                            R18 0
      136 LOADN                            R19 8
      137 CALL                             R17 2 1
      138 SETTABLEKS                       R17 R16 K51 ["ImageCornerRadius"]
      140 GETTABLEKS                       R17 R5 K64 ["InputFieldBackground"]
      142 SETTABLEKS                       R17 R16 K52 ["ImageBackgroundColor3"]
      144 GETIMPORT                        R17 K66 [Color3.new]
      146 LOADN                            R18 1
      147 LOADN                            R19 1
      148 LOADN                            R20 1
      149 CALL                             R17 3 1
      150 SETTABLEKS                       R17 R16 K53 ["ImageColor3"]
      152 GETTABLEKS                       R17 R5 K67 ["InputFieldBorder"]
      154 SETTABLEKS                       R17 R16 K54 ["ImageBorderColor"]
      156 SETTABLEKS                       R16 R15 K68 ["Header"]
      158 GETTABLEKS                       R16 R11 K69 ["Selected"]
      160 DUPTABLE                         R17 K70 [{"Header"}]
      161 DUPTABLE                         R18 K71 [{"ImageColor3", "ImageBorderColor", "AddImageButtonIconColor"}]
      162 GETIMPORT                        R19 K66 [Color3.new]
      164 LOADK                            R20 K72 [0.5]
      165 LOADK                            R21 K72 [0.5]
      166 LOADK                            R22 K72 [0.5]
      167 CALL                             R19 3 1
      168 SETTABLEKS                       R19 R18 K53 ["ImageColor3"]
      170 GETTABLEKS                       R19 R5 K73 ["InputFieldBorderSelected"]
      172 SETTABLEKS                       R19 R18 K54 ["ImageBorderColor"]
      174 GETIMPORT                        R19 K66 [Color3.new]
      176 LOADN                            R20 1
      177 LOADN                            R21 1
      178 LOADN                            R22 1
      179 CALL                             R19 3 1
      180 SETTABLEKS                       R19 R18 K47 ["AddImageButtonIconColor"]
      182 SETTABLEKS                       R18 R17 K68 ["Header"]
      184 SETTABLE                         R17 R15 R16
      185 GETTABLEKS                       R16 R11 K74 ["Hover"]
      187 DUPTABLE                         R17 K76 [{"Header", "TextureItem"}]
      188 DUPTABLE                         R18 K71 [{"ImageColor3", "ImageBorderColor", "AddImageButtonIconColor"}]
      189 GETIMPORT                        R19 K66 [Color3.new]
      191 LOADK                            R20 K72 [0.5]
      192 LOADK                            R21 K72 [0.5]
      193 LOADK                            R22 K72 [0.5]
      194 CALL                             R19 3 1
      195 SETTABLEKS                       R19 R18 K53 ["ImageColor3"]
      197 GETTABLEKS                       R19 R5 K77 ["InputFieldBorderHover"]
      199 SETTABLEKS                       R19 R18 K54 ["ImageBorderColor"]
      201 GETIMPORT                        R19 K66 [Color3.new]
      203 LOADN                            R20 1
      204 LOADN                            R21 1
      205 LOADN                            R22 1
      206 CALL                             R19 3 1
      207 SETTABLEKS                       R19 R18 K47 ["AddImageButtonIconColor"]
      209 SETTABLEKS                       R18 R17 K68 ["Header"]
      211 DUPTABLE                         R18 K78 [{"ImageColor3"}]
      212 GETIMPORT                        R19 K66 [Color3.new]
      214 LOADK                            R20 K79 [0.9]
      215 LOADK                            R21 K79 [0.9]
      216 LOADK                            R22 K79 [0.9]
      217 CALL                             R19 3 1
      218 SETTABLEKS                       R19 R18 K53 ["ImageColor3"]
      220 SETTABLEKS                       R18 R17 K75 ["TextureItem"]
      222 SETTABLE                         R17 R15 R16
      223 DUPTABLE                         R16 K88 [{["Padding"] = 32, ["MaxWidth"] = 400, ["PrimaryColor"], ["CornerRadius"] = 8, ["CloseButtonPosition"], ["CloseButtonSize"], ["RightPadding"] = 15}]
      224 GETTABLEKS                       R17 R5 K26 ["ErrorText"]
      226 SETTABLEKS                       R17 R16 K82 ["PrimaryColor"]
      228 GETIMPORT                        R17 K59 [UDim2.new]
      230 LOADN                            R18 1
      231 LOADN                            R19 19
      232 LOADK                            R20 K72 [0.5]
      233 LOADN                            R21 0
      234 CALL                             R17 4 1
      235 SETTABLEKS                       R17 R16 K84 ["CloseButtonPosition"]
      237 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      239 LOADN                            R18 13
      240 LOADN                            R19 13
      241 CALL                             R17 2 1
      242 SETTABLEKS                       R17 R16 K85 ["CloseButtonSize"]
      244 SETTABLEKS                       R16 R15 K89 ["ErrorBox"]
      246 DUPTABLE                         R16 K94 [{["ErrorPadding"] = 8, ["ErrorInnerPadding"] = 12, ["ErrorMaxWidth"] = Infinity}]
      247 SETTABLEKS                       R16 R15 K95 ["MainView"]
      249 DUPTABLE                         R16 K108 [{["LabelWidth"] = 100, ["Padding"] = 8, ["PreviewHeight"] = 192, ["PreviewTileSize"], ["PrimarySettingsGroupBackgroundColor"], ["SaveAndApplyButtonSize"], ["ApplyButtonSize"], ["SettingsGroupPadding"], ["SettingsGroupSpacing"] = 10, ["SettingSpacing"] = 6, ["StudsPerTileSettingSize"], ["VerticalSpacing"] = 6}]
      250 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      252 LOADN                            R18 192
      253 LOADN                            R19 192
      254 CALL                             R17 2 1
      255 SETTABLEKS                       R17 R16 K100 ["PreviewTileSize"]
      257 GETTABLEKS                       R17 R5 K109 ["ForegroundContrast"]
      259 SETTABLEKS                       R17 R16 K101 ["PrimarySettingsGroupBackgroundColor"]
      261 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      263 LOADN                            R18 220
      264 LOADN                            R19 32
      265 CALL                             R17 2 1
      266 SETTABLEKS                       R17 R16 K102 ["SaveAndApplyButtonSize"]
      268 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      270 LOADN                            R18 120
      271 LOADN                            R19 32
      272 CALL                             R17 2 1
      273 SETTABLEKS                       R17 R16 K103 ["ApplyButtonSize"]
      275 DUPTABLE                         R17 K112 [{["Left"] = 6, ["Right"] = 6}]
      276 SETTABLEKS                       R17 R16 K104 ["SettingsGroupPadding"]
      278 GETIMPORT                        R17 K59 [UDim2.new]
      280 LOADN                            R18 1
      281 LOADN                            R19 0
      282 LOADN                            R20 0
      283 LOADN                            R21 32
      284 CALL                             R17 4 1
      285 SETTABLEKS                       R17 R16 K107 ["StudsPerTileSettingSize"]
      287 SETTABLEKS                       R16 R15 K113 ["MaterialView"]
      289 DUPTABLE                         R16 K116 [{["CloseButtonSize"], ["ContentSize"], ["Transparency"] = 0.5}]
      290 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      292 LOADN                            R18 24
      293 LOADN                            R19 24
      294 CALL                             R17 2 1
      295 SETTABLEKS                       R17 R16 K85 ["CloseButtonSize"]
      297 GETIMPORT                        R17 K59 [UDim2.new]
      299 LOADN                            R18 1
      300 LOADN                            R19 -30
      301 LOADN                            R20 1
      302 LOADN                            R21 -30
      303 CALL                             R17 4 1
      304 SETTABLEKS                       R17 R16 K114 ["ContentSize"]
      306 SETTABLEKS                       R16 R15 K117 ["ModalView"]
      308 DUPTABLE                         R16 K122 [{["HorizontalSpacing"] = 16, ["Size"], ["ValueLabelWidth"] = 30}]
      309 GETIMPORT                        R17 K59 [UDim2.new]
      311 LOADN                            R18 1
      312 LOADN                            R19 0
      313 LOADN                            R20 0
      314 LOADN                            R21 30
      315 CALL                             R17 4 1
      316 SETTABLEKS                       R17 R16 K24 ["Size"]
      318 SETTABLEKS                       R16 R15 K123 ["Setting"]
      320 DUPTABLE                         R16 K126 [{"CellPadding", "CellSize", "Padding"}]
      321 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      323 LOADN                            R18 6
      324 LOADN                            R19 6
      325 CALL                             R17 2 1
      326 SETTABLEKS                       R17 R16 K124 ["CellPadding"]
      328 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      330 LOADN                            R18 128
      331 LOADN                            R19 128
      332 CALL                             R17 2 1
      333 SETTABLEKS                       R17 R16 K125 ["CellSize"]
      335 DUPTABLE                         R17 K129 [{["Top"] = 4, ["Left"] = 10, ["Right"] = 10}]
      336 SETTABLEKS                       R17 R16 K34 ["Padding"]
      338 SETTABLEKS                       R16 R15 K130 ["TextureBrowser"]
      340 DUPTABLE                         R16 K136 [{["BackgroundColor"], ["BorderColor"], ["CornerRadius"], ["ImageColor3"], ["BorderThickness"] = 2, ["SelectedBorderColor"], ["Size"]}]
      341 GETTABLEKS                       R17 R5 K137 ["ForegroundMain"]
      343 SETTABLEKS                       R17 R16 K131 ["BackgroundColor"]
      345 GETTABLEKS                       R17 R5 K109 ["ForegroundContrast"]
      347 SETTABLEKS                       R17 R16 K132 ["BorderColor"]
      349 GETIMPORT                        R17 K63 [UDim.new]
      351 LOADN                            R18 0
      352 LOADN                            R19 6
      353 CALL                             R17 2 1
      354 SETTABLEKS                       R17 R16 K83 ["CornerRadius"]
      356 GETIMPORT                        R17 K66 [Color3.new]
      358 LOADN                            R18 1
      359 LOADN                            R19 1
      360 LOADN                            R20 1
      361 CALL                             R17 3 1
      362 SETTABLEKS                       R17 R16 K53 ["ImageColor3"]
      364 GETTABLEKS                       R17 R5 K138 ["ActionSelected"]
      366 SETTABLEKS                       R17 R16 K135 ["SelectedBorderColor"]
      368 GETIMPORT                        R17 K57 [UDim2.fromOffset]
      370 LOADN                            R18 128
      371 LOADN                            R19 128
      372 CALL                             R17 2 1
      373 SETTABLEKS                       R17 R16 K24 ["Size"]
      375 SETTABLEKS                       R16 R15 K75 ["TextureItem"]
      377 GETTABLEKS                       R16 R7 K139 ["Button"]
      379 GETTABLEKS                       R17 R1 K140 ["join"]
      381 MOVE                             R18 R6
      382 LOADK                            R19 K139 ["Button"]
      383 CALL                             R18 1 1
      384 NEWTABLE                         R19 2 0
      386 NEWTABLE                         R20 4 0
      388 SETTABLEKS                       R9 R20 K141 ["Background"]
      390 DUPTABLE                         R21 K145 [{["AnchorPoint"], ["Image"] = "rbxasset://textures/ui/TopBar/close.png", ["Color"], ["Position"], ["Size"]}]
      391 GETIMPORT                        R22 K147 [Vector2.new]
      393 LOADK                            R23 K72 [0.5]
      394 LOADK                            R24 K72 [0.5]
      395 CALL                             R22 2 1
      396 SETTABLEKS                       R22 R21 K142 ["AnchorPoint"]
      398 GETTABLEKS                       R22 R5 K148 ["ButtonText"]
      400 SETTABLEKS                       R22 R21 K23 ["Color"]
      402 GETIMPORT                        R22 K29 [UDim2.fromScale]
      404 LOADK                            R23 K72 [0.5]
      405 LOADK                            R24 K72 [0.5]
      406 CALL                             R22 2 1
      407 SETTABLEKS                       R22 R21 K144 ["Position"]
      409 GETIMPORT                        R22 K57 [UDim2.fromOffset]
      411 LOADN                            R23 18
      412 LOADN                            R24 18
      413 CALL                             R22 2 1
      414 SETTABLEKS                       R22 R21 K24 ["Size"]
      416 SETTABLEKS                       R21 R20 K149 ["BackgroundStyle"]
      418 GETTABLEKS                       R21 R11 K74 ["Hover"]
      420 DUPTABLE                         R22 K150 [{"BackgroundStyle"}]
      421 DUPTABLE                         R23 K145 [{["AnchorPoint"], ["Image"] = "rbxasset://textures/ui/TopBar/close.png", ["Color"], ["Position"], ["Size"]}]
      422 GETIMPORT                        R24 K147 [Vector2.new]
      424 LOADK                            R25 K72 [0.5]
      425 LOADK                            R26 K72 [0.5]
      426 CALL                             R24 2 1
      427 SETTABLEKS                       R24 R23 K142 ["AnchorPoint"]
      429 GETTABLEKS                       R24 R5 K151 ["BrightText"]
      431 SETTABLEKS                       R24 R23 K23 ["Color"]
      433 GETIMPORT                        R24 K29 [UDim2.fromScale]
      435 LOADK                            R25 K72 [0.5]
      436 LOADK                            R26 K72 [0.5]
      437 CALL                             R24 2 1
      438 SETTABLEKS                       R24 R23 K144 ["Position"]
      440 GETIMPORT                        R24 K57 [UDim2.fromOffset]
      442 LOADN                            R25 18
      443 LOADN                            R26 18
      444 CALL                             R24 2 1
      445 SETTABLEKS                       R24 R23 K24 ["Size"]
      447 SETTABLEKS                       R23 R22 K149 ["BackgroundStyle"]
      449 SETTABLE                         R22 R20 R21
      450 SETTABLEKS                       R20 R19 K152 ["&Close"]
      452 NEWTABLE                         R20 4 0
      454 SETTABLEKS                       R9 R20 K141 ["Background"]
      456 SETTABLEKS                       R14 R20 K149 ["BackgroundStyle"]
      458 GETTABLEKS                       R21 R11 K74 ["Hover"]
      460 DUPTABLE                         R22 K150 [{"BackgroundStyle"}]
      461 SETTABLEKS                       R14 R22 K149 ["BackgroundStyle"]
      463 SETTABLE                         R22 R20 R21
      464 SETTABLEKS                       R20 R19 K153 ["&ErrorClose"]
      466 CALL                             R17 2 1
      467 SETTABLE                         R17 R15 R16
      468 DUPCLOSURE                       R16 K154 [PROTO_0]
      469 CAPTURE                          VAL R12
      470 CAPTURE                          VAL R13
      471 RETURN                           R16 1
