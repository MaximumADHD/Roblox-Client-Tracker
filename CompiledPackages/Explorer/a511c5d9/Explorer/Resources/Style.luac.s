MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["Constants"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Util"]
       25 GETTABLEKS                       R4 R4 K10 ["ImageUrl"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Flags"]
       32 GETTABLEKS                       R5 R5 K12 ["getFFlagExplorerFixBlurryTextHopefully"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Flags"]
       39 GETTABLEKS                       R6 R6 K13 ["getFFlagExplorerFoundation"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K11 ["Flags"]
       46 GETTABLEKS                       R7 R7 K14 ["getFFlagExplorerUseBuilderSans"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K11 ["Flags"]
       53 GETTABLEKS                       R8 R8 K15 ["getFFlagLuaExplorerUseRDLColors"]
       55 CALL                             R7 1 1
       56 GETTABLEKS                       R8 R2 K16 ["Styling"]
       58 GETTABLEKS                       R8 R8 K17 ["createStyleRule"]
       60 DUPTABLE                         R9 K21 [{"Base", "Dark", "Light"}]
       61 GETTABLEKS                       R10 R2 K16 ["Styling"]
       63 GETTABLEKS                       R10 R10 K22 ["createStyleSheet"]
       65 LOADK                            R11 K2 ["Explorer"]
       66 NEWTABLE                         R12 0 35
       68 MOVE                             R13 R8
       69 LOADK                            R14 K23 [".Explorer-BG-Surface0"]
       70 DUPTABLE                         R15 K28 [{["BackgroundColor3"] = "$RDLSemanticColorSurface0", ["BackgroundTransparency"] = 0}]
       71 CALL                             R13 2 1
       72 MOVE                             R14 R8
       73 LOADK                            R15 K29 [".Explorer-BG-Surface100"]
       74 DUPTABLE                         R16 K30 [{["BackgroundColor3"], ["BackgroundTransparency"] = 0}]
       75 MOVE                             R18 R7
       76 CALL                             R18 0 1
       77 JUMPIFNOT                        R18 ; [+2]
       78 LOADK                            R17 K31 ["$RDLSemanticColorSurface100"]
       79 JUMP                             ; [+1]
       80 LOADK                            R17 K32 ["$LegacyMainBackground"]
       81 SETTABLEKS                       R17 R16 K24 ["BackgroundColor3"]
       83 CALL                             R14 2 1
       84 MOVE                             R15 R8
       85 LOADK                            R16 K33 [".Explorer-BG-Shift300"]
       86 DUPTABLE                         R17 K36 [{["BackgroundColor3"] = "$RDLSemanticColorShift300", ["BackgroundTransparency"] = "$RDLSemanticColorShift300Transparency"}]
       87 CALL                             R15 2 1
       88 MOVE                             R16 R8
       89 LOADK                            R17 K37 [".Explorer-BG-Action-Soft-Emphasis"]
       90 DUPTABLE                         R18 K40 [{["BackgroundColor3"] = "$RDLSemanticColorSystemEmphasis", ["BackgroundTransparency"] = 0.6}]
       91 CALL                             R16 2 1
       92 MOVE                             R17 R8
       93 LOADK                            R18 K41 [".Explorer-BG-SystemEmphasis"]
       94 DUPTABLE                         R19 K42 [{["BackgroundColor3"] = "$RDLSemanticColorSystemEmphasis", ["BackgroundTransparency"] = 0}]
       95 CALL                             R17 2 1
       96 MOVE                             R18 R8
       97 LOADK                            R19 K43 [".Explorer-BG-Input"]
       98 DUPTABLE                         R20 K46 [{["BackgroundColor3"] = "$RDLSemanticColorComponentInputFill", ["BackgroundTransparency"] = "$RDLSemanticColorComponentInputFillTransparency"}]
       99 CALL                             R18 2 1
      100 MOVE                             R19 R8
      101 LOADK                            R20 K47 [".Explorer-BG-Hover"]
      102 DUPTABLE                         R21 K50 [{["BackgroundColor3"] = "$RDLSemanticColorStatesHover", ["BackgroundTransparency"] = "$RDLSemanticColorStatesHoverTransparency"}]
      103 CALL                             R19 2 1
      104 MOVE                             R20 R8
      105 LOADK                            R21 K51 [".Explorer-Border-SystemEmphasis"]
      106 DUPTABLE                         R22 K53 [{["BorderColor3"] = "$RDLSemanticColorSystemEmphasis"}]
      107 CALL                             R20 2 1
      108 MOVE                             R21 R8
      109 LOADK                            R22 K54 [".Explorer-Button"]
      110 DUPTABLE                         R23 K60 [{["AutoButtonColor"] = False, ["BackgroundTransparency"] = 1, ["Text"] = ""}]
      111 CALL                             R21 2 1
      112 MOVE                             R22 R8
      113 LOADK                            R23 K61 [".Explorer-GrowX"]
      114 DUPTABLE                         R24 K63 [{"Size"}]
      115 GETIMPORT                        R25 K66 [UDim2.fromScale]
      117 LOADN                            R26 0
      118 LOADN                            R27 1
      119 CALL                             R25 2 1
      120 SETTABLEKS                       R25 R24 K62 ["Size"]
      122 NEWTABLE                         R25 0 1
      124 MOVE                             R26 R8
      125 LOADK                            R27 K67 ["::UIFlexItem"]
      126 DUPTABLE                         R28 K69 [{"FlexMode"}]
      127 GETIMPORT                        R29 K73 [Enum.UIFlexMode.Grow]
      129 SETTABLEKS                       R29 R28 K68 ["FlexMode"]
      131 CALL                             R26 2 -1
      132 SETLIST                          R25 R26 -1 [1]
      134 CALL                             R22 3 1
      135 MOVE                             R23 R8
      136 LOADK                            R24 K74 [".Explorer-ShrinkX"]
      137 DUPTABLE                         R25 K76 [{"AutomaticSize"}]
      138 GETIMPORT                        R26 K78 [Enum.AutomaticSize.X]
      140 SETTABLEKS                       R26 R25 K75 ["AutomaticSize"]
      142 NEWTABLE                         R26 0 1
      144 MOVE                             R27 R8
      145 LOADK                            R28 K67 ["::UIFlexItem"]
      146 DUPTABLE                         R29 K69 [{"FlexMode"}]
      147 GETIMPORT                        R30 K80 [Enum.UIFlexMode.Shrink]
      149 SETTABLEKS                       R30 R29 K68 ["FlexMode"]
      151 CALL                             R27 2 -1
      152 SETLIST                          R26 R27 -1 [1]
      154 CALL                             R23 3 1
      155 MOVE                             R24 R8
      156 LOADK                            R25 K81 [".Explorer-FillX"]
      157 DUPTABLE                         R26 K63 [{"Size"}]
      158 GETIMPORT                        R27 K66 [UDim2.fromScale]
      160 LOADN                            R28 0
      161 LOADN                            R29 1
      162 CALL                             R27 2 1
      163 SETTABLEKS                       R27 R26 K62 ["Size"]
      165 NEWTABLE                         R27 0 1
      167 MOVE                             R28 R8
      168 LOADK                            R29 K67 ["::UIFlexItem"]
      169 DUPTABLE                         R30 K69 [{"FlexMode"}]
      170 GETIMPORT                        R31 K83 [Enum.UIFlexMode.Fill]
      172 SETTABLEKS                       R31 R30 K68 ["FlexMode"]
      174 CALL                             R28 2 -1
      175 SETLIST                          R27 R28 -1 [1]
      177 CALL                             R24 3 1
      178 MOVE                             R25 R8
      179 LOADK                            R26 K84 [".Explorer-SidePadS ::UIPadding"]
      180 DUPTABLE                         R27 K87 [{"PaddingLeft", "PaddingRight"}]
      181 GETIMPORT                        R28 K90 [UDim.new]
      183 LOADN                            R29 0
      184 LOADN                            R30 5
      185 CALL                             R28 2 1
      186 SETTABLEKS                       R28 R27 K85 ["PaddingLeft"]
      188 GETIMPORT                        R28 K90 [UDim.new]
      190 LOADN                            R29 0
      191 LOADN                            R30 5
      192 CALL                             R28 2 1
      193 SETTABLEKS                       R28 R27 K86 ["PaddingRight"]
      195 CALL                             R25 2 1
      196 MOVE                             R26 R8
      197 LOADK                            R27 K91 [".Explorer-Content-Default"]
      198 DUPTABLE                         R28 K95 [{["ImageColor3"] = "$ExplorerContentDefault", ["TextColor3"] = "$ExplorerContentDefault"}]
      199 CALL                             R26 2 1
      200 MOVE                             R27 R8
      201 LOADK                            R28 K96 [".Explorer-Content-Disabled"]
      202 DUPTABLE                         R29 K100 [{["ImageTransparency"] = 0.62, ["TextColor3"] = "$RDLSemanticColorContentDisabled"}]
      203 CALL                             R27 2 1
      204 MOVE                             R28 R8
      205 LOADK                            R29 K101 [".Explorer-Content-Emphasis"]
      206 DUPTABLE                         R30 K103 [{["ImageColor3"] = "$ExplorerContentEmphasis", ["TextColor3"] = "$ExplorerContentEmphasis"}]
      207 CALL                             R28 2 1
      208 SETLIST                          R12 R13 16 [1]
      210 MOVE                             R13 R8
      211 LOADK                            R14 K104 [".Explorer-Content-Muted"]
      212 DUPTABLE                         R15 K106 [{["ImageColor3"] = "$RDLSemanticColorContentMuted", ["TextColor3"] = "$RDLSemanticColorContentMuted"}]
      213 CALL                             R13 2 1
      214 MOVE                             R14 R8
      215 LOADK                            R15 K107 [".Explorer-BG-PrimaryBrandFill"]
      216 DUPTABLE                         R16 K109 [{["BackgroundColor3"] = "$RDLSemanticColorActionPrimaryBrandFill"}]
      217 CALL                             R14 2 1
      218 MOVE                             R15 R8
      219 LOADK                            R16 K110 [".Explorer-Content-PrimaryBrandFill"]
      220 DUPTABLE                         R17 K111 [{["ImageColor3"] = "$RDLSemanticColorActionPrimaryBrandFill", ["TextColor3"] = "$RDLSemanticColorActionPrimaryBrandFill"}]
      221 CALL                             R15 2 1
      222 MOVE                             R16 R8
      223 LOADK                            R17 K112 [".Explorer-Content-Standard"]
      224 DUPTABLE                         R18 K114 [{["ImageColor3"] = "$RDLSemanticColorContentStandard", ["TextColor3"] = "$RDLSemanticColorContentStandard"}]
      225 CALL                             R16 2 1
      226 MOVE                             R17 R8
      227 LOADK                            R18 K115 [".Explorer-Content-Surface-Outline"]
      228 DUPTABLE                         R19 K118 [{["ImageColor3"] = "$RDLSemanticColorSurfaceOutline", ["ImageTransparency"] = "$RDLSemanticColorSurfaceOutlineTransparency"}]
      229 CALL                             R17 2 1
      230 MOVE                             R18 R8
      231 LOADK                            R19 K119 [".DEPRECATED_Explorer-Text-Size-14"]
      232 DUPTABLE                         R20 K121 [{"TextSize"}]
      233 MOVE                             R22 R4
      234 CALL                             R22 0 1
      235 JUMPIFNOT                        R22 ; [+2]
      236 LOADN                            R21 17
      237 JUMP                             ; [+1]
      238 LOADK                            R21 K122 [17.598]
      239 SETTABLEKS                       R21 R20 K120 ["TextSize"]
      241 CALL                             R18 2 1
      242 MOVE                             R19 R8
      243 LOADK                            R20 K123 [".Explorer-View"]
      244 DUPTABLE                         R21 K124 [{["BackgroundTransparency"] = 1, ["Size"]}]
      245 GETIMPORT                        R22 K66 [UDim2.fromScale]
      247 LOADN                            R23 1
      248 LOADN                            R24 1
      249 CALL                             R22 2 1
      250 SETTABLEKS                       R22 R21 K62 ["Size"]
      252 CALL                             R19 2 1
      253 MOVE                             R20 R8
      254 LOADK                            R21 K125 [".Explorer-ScrollingFrame"]
      255 DUPTABLE                         R22 K132 [{["BorderColor3"], ["BottomImage"], ["MidImage"], ["TopImage"], ["ScrollBarImageColor3"] = "$ExplorerScrollBar", ["ScrollBarImageTransparency"] = 0}]
      256 MOVE                             R24 R7
      257 CALL                             R24 0 1
      258 JUMPIFNOT                        R24 ; [+2]
      259 LOADK                            R23 K31 ["$RDLSemanticColorSurface100"]
      260 JUMP                             ; [+1]
      261 LOADK                            R23 K32 ["$LegacyMainBackground"]
      262 SETTABLEKS                       R23 R22 K52 ["BorderColor3"]
      264 GETTABLEKS                       R23 R3 K133 ["standard"]
      266 LOADK                            R24 K134 ["scrollBottom"]
      267 CALL                             R23 1 1
      268 SETTABLEKS                       R23 R22 K126 ["BottomImage"]
      270 GETTABLEKS                       R23 R3 K133 ["standard"]
      272 LOADK                            R24 K135 ["scrollMid"]
      273 CALL                             R23 1 1
      274 SETTABLEKS                       R23 R22 K127 ["MidImage"]
      276 GETTABLEKS                       R23 R3 K133 ["standard"]
      278 LOADK                            R24 K136 ["scrollTop"]
      279 CALL                             R23 1 1
      280 SETTABLEKS                       R23 R22 K128 ["TopImage"]
      282 CALL                             R20 2 1
      283 MOVE                             R21 R8
      284 LOADK                            R22 K137 [".Explorer-Square ::UIAspectRatioConstraint"]
      285 DUPTABLE                         R23 K139 [{["AspectRatio"] = 1}]
      286 CALL                             R21 2 1
      287 MOVE                             R22 R8
      288 LOADK                            R23 K140 [".Explorer-Icon"]
      289 DUPTABLE                         R24 K124 [{["BackgroundTransparency"] = 1, ["Size"]}]
      290 GETIMPORT                        R25 K142 [UDim2.fromOffset]
      292 LOADN                            R26 16
      293 LOADN                            R27 16
      294 CALL                             R25 2 1
      295 SETTABLEKS                       R25 R24 K62 ["Size"]
      297 CALL                             R22 2 1
      298 MOVE                             R23 R8
      299 LOADK                            R24 K143 [".Explorer-Radius-Small ::UICorner"]
      300 DUPTABLE                         R25 K145 [{"CornerRadius"}]
      301 GETIMPORT                        R26 K90 [UDim.new]
      303 LOADN                            R27 0
      304 LOADN                            R28 4
      305 CALL                             R26 2 1
      306 SETTABLEKS                       R26 R25 K144 ["CornerRadius"]
      308 CALL                             R23 2 1
      309 MOVE                             R24 R8
      310 LOADK                            R25 K146 [">> .DEPRECATED_Explorer-StandardText"]
      311 DUPTABLE                         R26 K148 [{["Font"], ["TextColor3"] = "$RDLSemanticColorContentStandard", ["TextSize"]}]
      312 GETTABLEKS                       R27 R1 K149 ["defaultFont"]
      314 SETTABLEKS                       R27 R26 K147 ["Font"]
      316 GETTABLEKS                       R27 R1 K150 ["standardTextSize"]
      318 SETTABLEKS                       R27 R26 K120 ["TextSize"]
      320 CALL                             R24 2 1
      321 MOVE                             R25 R8
      322 LOADK                            R26 K151 [".Explorer-Stroke-Standard"]
      323 DUPTABLE                         R27 K153 [{["BorderSizePixel"] = 0}]
      324 NEWTABLE                         R28 0 1
      326 MOVE                             R29 R8
      327 LOADK                            R30 K154 ["::UIStroke"]
      328 DUPTABLE                         R31 K156 [{["Thickness"] = 1}]
      329 CALL                             R29 2 -1
      330 SETLIST                          R28 R29 -1 [1]
      332 CALL                             R25 3 1
      333 MOVE                             R26 R8
      334 LOADK                            R27 K157 [".Explorer-Stroke-Thick"]
      335 DUPTABLE                         R28 K153 [{["BorderSizePixel"] = 0}]
      336 NEWTABLE                         R29 0 1
      338 MOVE                             R30 R8
      339 LOADK                            R31 K154 ["::UIStroke"]
      340 DUPTABLE                         R32 K159 [{["Thickness"] = 1.5}]
      341 CALL                             R30 2 -1
      342 SETLIST                          R29 R30 -1 [1]
      344 CALL                             R26 3 1
      345 MOVE                             R27 R8
      346 LOADK                            R28 K160 [".Explorer-Stroke-Emphasis ::UIStroke"]
      347 DUPTABLE                         R29 K165 [{["Color"] = "$RDLSemanticColorStrokeEmphasis", ["Transparency"] = "$RDLSemanticColorStrokeEmphasisTransparency"}]
      348 CALL                             R27 2 1
      349 MOVE                             R28 R8
      350 LOADK                            R29 K166 [".Explorer-Stroke-System-Emphasis ::UIStroke"]
      351 DUPTABLE                         R30 K167 [{["Color"] = "$RDLSemanticColorSystemEmphasis"}]
      352 CALL                             R28 2 1
      353 SETLIST                          R12 R13 16 [17]
      355 MOVE                             R13 R8
      356 LOADK                            R14 K168 [".Explorer-Selection-Background"]
      357 DUPTABLE                         R15 K169 [{["BackgroundTransparency"] = 1}]
      358 NEWTABLE                         R16 0 3
      360 MOVE                             R17 R8
      361 LOADK                            R18 K170 [".Explorer-HoveredKind-Hovered"]
      362 DUPTABLE                         R19 K50 [{["BackgroundColor3"] = "$RDLSemanticColorStatesHover", ["BackgroundTransparency"] = "$RDLSemanticColorStatesHoverTransparency"}]
      363 CALL                             R17 2 1
      364 MOVE                             R18 R8
      365 LOADK                            R19 K171 [".Explorer-SelectionKind-Selected"]
      366 DUPTABLE                         R20 K173 [{["BackgroundColor3"] = "$ExplorerSelected", ["BackgroundTransparency"] = 0}]
      367 CALL                             R18 2 1
      368 MOVE                             R19 R8
      369 LOADK                            R20 K174 [".Explorer-SelectionKind-ParentSelected"]
      370 DUPTABLE                         R21 K176 [{["BackgroundColor3"] = "$ExplorerSelected", ["BackgroundTransparency"] = 0.8}]
      371 CALL                             R19 2 -1
      372 SETLIST                          R16 R17 -1 [1]
      374 CALL                             R13 3 1
      375 MOVE                             R14 R8
      376 LOADK                            R15 K177 ["TextLabel"]
      377 DUPTABLE                         R16 K178 [{"Font", "TextSize"}]
      378 MOVE                             R18 R6
      379 CALL                             R18 0 1
      380 JUMPIFNOT                        R18 ; [+3]
      381 GETTABLEKS                       R17 R1 K149 ["defaultFont"]
      383 JUMP                             ; [+2]
      384 GETIMPORT                        R17 K180 [Enum.Font.SourceSans]
      386 SETTABLEKS                       R17 R16 K147 ["Font"]
      388 MOVE                             R18 R6
      389 CALL                             R18 0 1
      390 JUMPIFNOT                        R18 ; [+3]
      391 GETTABLEKS                       R17 R1 K150 ["standardTextSize"]
      393 JUMP                             ; [+1]
      394 LOADNIL                          R17
      395 SETTABLEKS                       R17 R16 K120 ["TextSize"]
      397 CALL                             R14 2 1
      398 MOVE                             R15 R8
      399 LOADK                            R16 K181 ["TextBox"]
      400 DUPTABLE                         R17 K178 [{"Font", "TextSize"}]
      401 MOVE                             R19 R6
      402 CALL                             R19 0 1
      403 JUMPIFNOT                        R19 ; [+3]
      404 GETTABLEKS                       R18 R1 K149 ["defaultFont"]
      406 JUMP                             ; [+1]
      407 LOADNIL                          R18
      408 SETTABLEKS                       R18 R17 K147 ["Font"]
      410 MOVE                             R19 R6
      411 CALL                             R19 0 1
      412 JUMPIFNOT                        R19 ; [+3]
      413 GETTABLEKS                       R18 R1 K150 ["standardTextSize"]
      415 JUMP                             ; [+1]
      416 LOADNIL                          R18
      417 SETTABLEKS                       R18 R17 K120 ["TextSize"]
      419 CALL                             R15 2 -1
      420 SETLIST                          R12 R13 -1 [33]
      422 NEWTABLE                         R13 0 0
      424 CALL                             R10 3 1
      425 SETTABLEKS                       R10 R9 K18 ["Base"]
      427 MOVE                             R11 R5
      428 CALL                             R11 0 1
      429 JUMPIFNOT                        R11 ; [+2]
      430 LOADNIL                          R10
      431 JUMP                             ; [+129]
      432 GETTABLEKS                       R10 R2 K16 ["Styling"]
      434 GETTABLEKS                       R10 R10 K22 ["createStyleSheet"]
      436 LOADK                            R11 K182 ["ExplorerDark"]
      437 NEWTABLE                         R12 0 0
      439 DUPTABLE                         R13 K212 [{["LegacyMainBackground"], ["ExplorerContentDefault"], ["ExplorerContentEmphasis"], ["ExplorerScrollBar"], ["ExplorerSelected"], ["RDLSemanticColorActionPrimaryBrandFill"], ["RDLSemanticColorActionSecondary"], ["RDLSemanticColorActionSecondaryTransparency"] = 0.88, ["RDLSemanticColorComponentInputFill"], ["RDLSemanticColorComponentInputFillTransparency"] = 0.88, ["RDLSemanticColorContentDefault"], ["RDLSemanticColorContentDisabled"], ["RDLSemanticColorContentEmphasis"], ["RDLSemanticColorContentMuted"], ["RDLSemanticColorContentStandard"], ["RDLSemanticColorShift300"], ["RDLSemanticColorShift300Transparency"] = 0.88, ["RDLSemanticColorStatesHover"], ["RDLSemanticColorStatesHoverTransparency"] = 0.92, ["RDLSemanticColorStrokeEmphasis"], ["RDLSemanticColorStrokeEmphasisTransparency"] = 0.84, ["RDLSemanticColorSurface0"], ["RDLSemanticColorSurface100"], ["RDLSemanticColorSurfaceOutline"], ["RDLSemanticColorSurfaceOutlineTransparency"] = 0.88, ["RDLSemanticColorSystemEmphasis"]}]
      440 GETIMPORT                        R14 K215 [Color3.fromHex]
      442 LOADK                            R15 K216 ["#2E2E2E"]
      443 CALL                             R14 1 1
      444 SETTABLEKS                       R14 R13 K183 ["LegacyMainBackground"]
      446 GETIMPORT                        R14 K215 [Color3.fromHex]
      448 LOADK                            R15 K217 ["#D5D7DD"]
      449 CALL                             R14 1 1
      450 SETTABLEKS                       R14 R13 K184 ["ExplorerContentDefault"]
      452 GETIMPORT                        R14 K215 [Color3.fromHex]
      454 LOADK                            R15 K218 ["#EEEFF1"]
      455 CALL                             R14 1 1
      456 SETTABLEKS                       R14 R13 K185 ["ExplorerContentEmphasis"]
      458 GETIMPORT                        R14 K215 [Color3.fromHex]
      460 LOADK                            R15 K219 ["#747476"]
      461 CALL                             R14 1 1
      462 SETTABLEKS                       R14 R13 K186 ["ExplorerScrollBar"]
      464 GETIMPORT                        R14 K215 [Color3.fromHex]
      466 LOADK                            R15 K220 ["#005CB5"]
      467 CALL                             R14 1 1
      468 SETTABLEKS                       R14 R13 K187 ["ExplorerSelected"]
      470 GETIMPORT                        R14 K215 [Color3.fromHex]
      472 LOADK                            R15 K221 ["#3C64FA"]
      473 CALL                             R14 1 1
      474 SETTABLEKS                       R14 R13 K188 ["RDLSemanticColorActionPrimaryBrandFill"]
      476 GETIMPORT                        R14 K215 [Color3.fromHex]
      478 LOADK                            R15 K222 ["#BBC2D1"]
      479 CALL                             R14 1 1
      480 SETTABLEKS                       R14 R13 K189 ["RDLSemanticColorActionSecondary"]
      482 GETIMPORT                        R14 K215 [Color3.fromHex]
      484 LOADK                            R15 K222 ["#BBC2D1"]
      485 CALL                             R14 1 1
      486 SETTABLEKS                       R14 R13 K192 ["RDLSemanticColorComponentInputFill"]
      488 GETIMPORT                        R14 K215 [Color3.fromHex]
      490 LOADK                            R15 K217 ["#D5D7DD"]
      491 CALL                             R14 1 1
      492 SETTABLEKS                       R14 R13 K194 ["RDLSemanticColorContentDefault"]
      494 GETIMPORT                        R14 K215 [Color3.fromHex]
      496 LOADK                            R15 K223 ["#696A6D"]
      497 CALL                             R14 1 1
      498 SETTABLEKS                       R14 R13 K195 ["RDLSemanticColorContentDisabled"]
      500 GETIMPORT                        R14 K215 [Color3.fromHex]
      502 LOADK                            R15 K218 ["#EEEFF1"]
      503 CALL                             R14 1 1
      504 SETTABLEKS                       R14 R13 K196 ["RDLSemanticColorContentEmphasis"]
      506 GETIMPORT                        R14 K215 [Color3.fromHex]
      508 LOADK                            R15 K224 ["#BBBCBE"]
      509 CALL                             R14 1 1
      510 SETTABLEKS                       R14 R13 K197 ["RDLSemanticColorContentMuted"]
      512 GETIMPORT                        R14 K215 [Color3.fromHex]
      514 LOADK                            R15 K225 ["#F9F9F9"]
      515 CALL                             R14 1 1
      516 SETTABLEKS                       R14 R13 K198 ["RDLSemanticColorContentStandard"]
      518 GETIMPORT                        R14 K215 [Color3.fromHex]
      520 LOADK                            R15 K226 ["#D0D9FB"]
      521 CALL                             R14 1 1
      522 SETTABLEKS                       R14 R13 K199 ["RDLSemanticColorShift300"]
      524 GETIMPORT                        R14 K215 [Color3.fromHex]
      526 LOADK                            R15 K222 ["#BBC2D1"]
      527 CALL                             R14 1 1
      528 SETTABLEKS                       R14 R13 K201 ["RDLSemanticColorStatesHover"]
      530 GETIMPORT                        R14 K215 [Color3.fromHex]
      532 LOADK                            R15 K226 ["#D0D9FB"]
      533 CALL                             R14 1 1
      534 SETTABLEKS                       R14 R13 K204 ["RDLSemanticColorStrokeEmphasis"]
      536 GETIMPORT                        R14 K215 [Color3.fromHex]
      538 LOADK                            R15 K227 ["#111216"]
      539 CALL                             R14 1 1
      540 SETTABLEKS                       R14 R13 K207 ["RDLSemanticColorSurface0"]
      542 GETIMPORT                        R14 K215 [Color3.fromHex]
      544 LOADK                            R15 K228 ["#1F2024"]
      545 CALL                             R14 1 1
      546 SETTABLEKS                       R14 R13 K208 ["RDLSemanticColorSurface100"]
      548 GETIMPORT                        R14 K215 [Color3.fromHex]
      550 LOADK                            R15 K229 ["#FFFFFF"]
      551 CALL                             R14 1 1
      552 SETTABLEKS                       R14 R13 K209 ["RDLSemanticColorSurfaceOutline"]
      554 GETIMPORT                        R14 K215 [Color3.fromHex]
      556 LOADK                            R15 K230 ["#335FFF"]
      557 CALL                             R14 1 1
      558 SETTABLEKS                       R14 R13 K211 ["RDLSemanticColorSystemEmphasis"]
      560 CALL                             R10 3 1
      561 SETTABLEKS                       R10 R9 K19 ["Dark"]
      563 MOVE                             R11 R5
      564 CALL                             R11 0 1
      565 JUMPIFNOT                        R11 ; [+2]
      566 LOADNIL                          R10
      567 JUMP                             ; [+129]
      568 GETTABLEKS                       R10 R2 K16 ["Styling"]
      570 GETTABLEKS                       R10 R10 K22 ["createStyleSheet"]
      572 LOADK                            R11 K231 ["ExplorerLight"]
      573 NEWTABLE                         R12 0 0
      575 DUPTABLE                         R13 K232 [{["LegacyMainBackground"], ["ExplorerContentDefault"], ["ExplorerContentEmphasis"], ["ExplorerScrollBar"], ["ExplorerSelected"], ["RDLSemanticColorActionPrimaryBrandFill"], ["RDLSemanticColorActionSecondary"], ["RDLSemanticColorActionSecondaryTransparency"] = 0.92, ["RDLSemanticColorComponentInputFill"], ["RDLSemanticColorComponentInputFillTransparency"] = 0.92, ["RDLSemanticColorContentDefault"], ["RDLSemanticColorContentDisabled"], ["RDLSemanticColorContentEmphasis"], ["RDLSemanticColorContentMuted"], ["RDLSemanticColorContentStandard"], ["RDLSemanticColorShift300"], ["RDLSemanticColorShift300Transparency"] = 0.88, ["RDLSemanticColorStatesHover"], ["RDLSemanticColorStatesHoverTransparency"] = 0.92, ["RDLSemanticColorStrokeEmphasis"], ["RDLSemanticColorStrokeEmphasisTransparency"] = 0.84, ["RDLSemanticColorSurface0"], ["RDLSemanticColorSurface100"], ["RDLSemanticColorSurfaceOutline"], ["RDLSemanticColorSurfaceOutlineTransparency"] = 0.88, ["RDLSemanticColorSystemEmphasis"]}]
      576 GETIMPORT                        R14 K215 [Color3.fromHex]
      578 LOADK                            R15 K229 ["#FFFFFF"]
      579 CALL                             R14 1 1
      580 SETTABLEKS                       R14 R13 K183 ["LegacyMainBackground"]
      582 GETIMPORT                        R14 K215 [Color3.fromHex]
      584 LOADK                            R15 K233 ["#000000"]
      585 CALL                             R14 1 1
      586 SETTABLEKS                       R14 R13 K184 ["ExplorerContentDefault"]
      588 GETIMPORT                        R14 K215 [Color3.fromHex]
      590 LOADK                            R15 K229 ["#FFFFFF"]
      591 CALL                             R14 1 1
      592 SETTABLEKS                       R14 R13 K185 ["ExplorerContentEmphasis"]
      594 GETIMPORT                        R14 K215 [Color3.fromHex]
      596 LOADK                            R15 K234 ["#949496"]
      597 CALL                             R14 1 1
      598 SETTABLEKS                       R14 R13 K186 ["ExplorerScrollBar"]
      600 GETIMPORT                        R14 K215 [Color3.fromHex]
      602 LOADK                            R15 K235 ["#5A95DF"]
      603 CALL                             R14 1 1
      604 SETTABLEKS                       R14 R13 K187 ["ExplorerSelected"]
      606 GETIMPORT                        R14 K215 [Color3.fromHex]
      608 LOADK                            R15 K221 ["#3C64FA"]
      609 CALL                             R14 1 1
      610 SETTABLEKS                       R14 R13 K188 ["RDLSemanticColorActionPrimaryBrandFill"]
      612 GETIMPORT                        R14 K215 [Color3.fromHex]
      614 LOADK                            R15 K236 ["#333B4C"]
      615 CALL                             R14 1 1
      616 SETTABLEKS                       R14 R13 K189 ["RDLSemanticColorActionSecondary"]
      618 GETIMPORT                        R14 K215 [Color3.fromHex]
      620 LOADK                            R15 K236 ["#333B4C"]
      621 CALL                             R14 1 1
      622 SETTABLEKS                       R14 R13 K192 ["RDLSemanticColorComponentInputFill"]
      624 GETIMPORT                        R14 K215 [Color3.fromHex]
      626 LOADK                            R15 K237 ["#494D5A"]
      627 CALL                             R14 1 1
      628 SETTABLEKS                       R14 R13 K194 ["RDLSemanticColorContentDefault"]
      630 GETIMPORT                        R14 K215 [Color3.fromHex]
      632 LOADK                            R15 K224 ["#BBBCBE"]
      633 CALL                             R14 1 1
      634 SETTABLEKS                       R14 R13 K195 ["RDLSemanticColorContentDisabled"]
      636 GETIMPORT                        R14 K215 [Color3.fromHex]
      638 LOADK                            R15 K238 ["#202227"]
      639 CALL                             R14 1 1
      640 SETTABLEKS                       R14 R13 K196 ["RDLSemanticColorContentEmphasis"]
      642 GETIMPORT                        R14 K215 [Color3.fromHex]
      644 LOADK                            R15 K223 ["#696A6D"]
      645 CALL                             R14 1 1
      646 SETTABLEKS                       R14 R13 K197 ["RDLSemanticColorContentMuted"]
      648 GETIMPORT                        R14 K215 [Color3.fromHex]
      650 LOADK                            R15 K227 ["#111216"]
      651 CALL                             R14 1 1
      652 SETTABLEKS                       R14 R13 K198 ["RDLSemanticColorContentStandard"]
      654 GETIMPORT                        R14 K215 [Color3.fromHex]
      656 LOADK                            R15 K239 ["#1B254B"]
      657 CALL                             R14 1 1
      658 SETTABLEKS                       R14 R13 K199 ["RDLSemanticColorShift300"]
      660 GETIMPORT                        R14 K215 [Color3.fromHex]
      662 LOADK                            R15 K236 ["#333B4C"]
      663 CALL                             R14 1 1
      664 SETTABLEKS                       R14 R13 K201 ["RDLSemanticColorStatesHover"]
      666 GETIMPORT                        R14 K215 [Color3.fromHex]
      668 LOADK                            R15 K239 ["#1B254B"]
      669 CALL                             R14 1 1
      670 SETTABLEKS                       R14 R13 K204 ["RDLSemanticColorStrokeEmphasis"]
      672 GETIMPORT                        R14 K215 [Color3.fromHex]
      674 LOADK                            R15 K240 ["#F2F2F3"]
      675 CALL                             R14 1 1
      676 SETTABLEKS                       R14 R13 K207 ["RDLSemanticColorSurface0"]
      678 GETIMPORT                        R14 K215 [Color3.fromHex]
      680 LOADK                            R15 K229 ["#FFFFFF"]
      681 CALL                             R14 1 1
      682 SETTABLEKS                       R14 R13 K208 ["RDLSemanticColorSurface100"]
      684 GETIMPORT                        R14 K215 [Color3.fromHex]
      686 LOADK                            R15 K233 ["#000000"]
      687 CALL                             R14 1 1
      688 SETTABLEKS                       R14 R13 K209 ["RDLSemanticColorSurfaceOutline"]
      690 GETIMPORT                        R14 K215 [Color3.fromHex]
      692 LOADK                            R15 K230 ["#335FFF"]
      693 CALL                             R14 1 1
      694 SETTABLEKS                       R14 R13 K211 ["RDLSemanticColorSystemEmphasis"]
      696 CALL                             R10 3 1
      697 SETTABLEKS                       R10 R9 K20 ["Light"]
      699 RETURN                           R9 1
