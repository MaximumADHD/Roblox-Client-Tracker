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
       46 GETTABLEKS                       R7 R7 K14 ["getFFlagExplorerStreaming"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K11 ["Flags"]
       53 GETTABLEKS                       R8 R8 K15 ["getFFlagExplorerUseBuilderSans"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K11 ["Flags"]
       60 GETTABLEKS                       R9 R9 K16 ["getFFlagLuaExplorerUseRDLColors"]
       62 CALL                             R8 1 1
       63 GETTABLEKS                       R9 R2 K17 ["Styling"]
       65 GETTABLEKS                       R9 R9 K18 ["createStyleRule"]
       67 DUPTABLE                         R10 K22 [{"Base", "Dark", "Light"}]
       68 GETTABLEKS                       R11 R2 K17 ["Styling"]
       70 GETTABLEKS                       R11 R11 K23 ["createStyleSheet"]
       72 LOADK                            R12 K2 ["Explorer"]
       73 NEWTABLE                         R13 0 35
       75 MOVE                             R14 R9
       76 LOADK                            R15 K24 [".Explorer-BG-Surface0"]
       77 DUPTABLE                         R16 K29 [{["BackgroundColor3"] = "$RDLSemanticColorSurface0", ["BackgroundTransparency"] = 0}]
       78 CALL                             R14 2 1
       79 MOVE                             R15 R9
       80 LOADK                            R16 K30 [".Explorer-BG-Surface100"]
       81 DUPTABLE                         R17 K31 [{["BackgroundColor3"], ["BackgroundTransparency"] = 0}]
       82 MOVE                             R19 R8
       83 CALL                             R19 0 1
       84 JUMPIFNOT                        R19 ; [+2]
       85 LOADK                            R18 K32 ["$RDLSemanticColorSurface100"]
       86 JUMP                             ; [+1]
       87 LOADK                            R18 K33 ["$LegacyMainBackground"]
       88 SETTABLEKS                       R18 R17 K25 ["BackgroundColor3"]
       90 CALL                             R15 2 1
       91 MOVE                             R16 R9
       92 LOADK                            R17 K34 [".Explorer-BG-Shift300"]
       93 DUPTABLE                         R18 K37 [{["BackgroundColor3"] = "$RDLSemanticColorShift300", ["BackgroundTransparency"] = "$RDLSemanticColorShift300Transparency"}]
       94 CALL                             R16 2 1
       95 MOVE                             R17 R9
       96 LOADK                            R18 K38 [".Explorer-BG-Action-Soft-Emphasis"]
       97 DUPTABLE                         R19 K41 [{["BackgroundColor3"] = "$RDLSemanticColorSystemEmphasis", ["BackgroundTransparency"] = 0.6}]
       98 CALL                             R17 2 1
       99 MOVE                             R18 R9
      100 LOADK                            R19 K42 [".Explorer-BG-SystemEmphasis"]
      101 DUPTABLE                         R20 K43 [{["BackgroundColor3"] = "$RDLSemanticColorSystemEmphasis", ["BackgroundTransparency"] = 0}]
      102 CALL                             R18 2 1
      103 MOVE                             R19 R9
      104 LOADK                            R20 K44 [".Explorer-BG-Input"]
      105 DUPTABLE                         R21 K47 [{["BackgroundColor3"] = "$RDLSemanticColorComponentInputFill", ["BackgroundTransparency"] = "$RDLSemanticColorComponentInputFillTransparency"}]
      106 CALL                             R19 2 1
      107 MOVE                             R20 R9
      108 LOADK                            R21 K48 [".Explorer-BG-Hover"]
      109 DUPTABLE                         R22 K51 [{["BackgroundColor3"] = "$RDLSemanticColorStatesHover", ["BackgroundTransparency"] = "$RDLSemanticColorStatesHoverTransparency"}]
      110 CALL                             R20 2 1
      111 MOVE                             R21 R9
      112 LOADK                            R22 K52 [".Explorer-Border-SystemEmphasis"]
      113 DUPTABLE                         R23 K54 [{["BorderColor3"] = "$RDLSemanticColorSystemEmphasis"}]
      114 CALL                             R21 2 1
      115 MOVE                             R22 R9
      116 LOADK                            R23 K55 [".Explorer-Button"]
      117 DUPTABLE                         R24 K61 [{["AutoButtonColor"] = False, ["BackgroundTransparency"] = 1, ["Text"] = ""}]
      118 CALL                             R22 2 1
      119 MOVE                             R23 R9
      120 LOADK                            R24 K62 [".Explorer-GrowX"]
      121 DUPTABLE                         R25 K64 [{"Size"}]
      122 GETIMPORT                        R26 K67 [UDim2.fromScale]
      124 LOADN                            R27 0
      125 LOADN                            R28 1
      126 CALL                             R26 2 1
      127 SETTABLEKS                       R26 R25 K63 ["Size"]
      129 NEWTABLE                         R26 0 1
      131 MOVE                             R27 R9
      132 LOADK                            R28 K68 ["::UIFlexItem"]
      133 DUPTABLE                         R29 K70 [{"FlexMode"}]
      134 GETIMPORT                        R30 K74 [Enum.UIFlexMode.Grow]
      136 SETTABLEKS                       R30 R29 K69 ["FlexMode"]
      138 CALL                             R27 2 -1
      139 SETLIST                          R26 R27 -1 [1]
      141 CALL                             R23 3 1
      142 MOVE                             R24 R9
      143 LOADK                            R25 K75 [".Explorer-ShrinkX"]
      144 DUPTABLE                         R26 K77 [{"AutomaticSize"}]
      145 GETIMPORT                        R27 K79 [Enum.AutomaticSize.X]
      147 SETTABLEKS                       R27 R26 K76 ["AutomaticSize"]
      149 NEWTABLE                         R27 0 1
      151 MOVE                             R28 R9
      152 LOADK                            R29 K68 ["::UIFlexItem"]
      153 DUPTABLE                         R30 K70 [{"FlexMode"}]
      154 GETIMPORT                        R31 K81 [Enum.UIFlexMode.Shrink]
      156 SETTABLEKS                       R31 R30 K69 ["FlexMode"]
      158 CALL                             R28 2 -1
      159 SETLIST                          R27 R28 -1 [1]
      161 CALL                             R24 3 1
      162 MOVE                             R25 R9
      163 LOADK                            R26 K82 [".Explorer-FillX"]
      164 DUPTABLE                         R27 K64 [{"Size"}]
      165 GETIMPORT                        R28 K67 [UDim2.fromScale]
      167 LOADN                            R29 0
      168 LOADN                            R30 1
      169 CALL                             R28 2 1
      170 SETTABLEKS                       R28 R27 K63 ["Size"]
      172 NEWTABLE                         R28 0 1
      174 MOVE                             R29 R9
      175 LOADK                            R30 K68 ["::UIFlexItem"]
      176 DUPTABLE                         R31 K70 [{"FlexMode"}]
      177 GETIMPORT                        R32 K84 [Enum.UIFlexMode.Fill]
      179 SETTABLEKS                       R32 R31 K69 ["FlexMode"]
      181 CALL                             R29 2 -1
      182 SETLIST                          R28 R29 -1 [1]
      184 CALL                             R25 3 1
      185 MOVE                             R26 R9
      186 LOADK                            R27 K85 [".Explorer-SidePadS ::UIPadding"]
      187 DUPTABLE                         R28 K88 [{"PaddingLeft", "PaddingRight"}]
      188 GETIMPORT                        R29 K91 [UDim.new]
      190 LOADN                            R30 0
      191 LOADN                            R31 5
      192 CALL                             R29 2 1
      193 SETTABLEKS                       R29 R28 K86 ["PaddingLeft"]
      195 GETIMPORT                        R29 K91 [UDim.new]
      197 LOADN                            R30 0
      198 LOADN                            R31 5
      199 CALL                             R29 2 1
      200 SETTABLEKS                       R29 R28 K87 ["PaddingRight"]
      202 CALL                             R26 2 1
      203 MOVE                             R27 R9
      204 LOADK                            R28 K92 [".Explorer-Content-Default"]
      205 DUPTABLE                         R29 K96 [{["ImageColor3"] = "$ExplorerContentDefault", ["TextColor3"] = "$ExplorerContentDefault"}]
      206 CALL                             R27 2 1
      207 MOVE                             R28 R9
      208 LOADK                            R29 K97 [".Explorer-Content-Disabled"]
      209 DUPTABLE                         R30 K101 [{["ImageTransparency"] = 0.62, ["TextColor3"] = "$RDLSemanticColorContentDisabled"}]
      210 CALL                             R28 2 1
      211 MOVE                             R29 R9
      212 LOADK                            R30 K102 [".Explorer-Content-Emphasis"]
      213 DUPTABLE                         R31 K104 [{["ImageColor3"] = "$ExplorerContentEmphasis", ["TextColor3"] = "$ExplorerContentEmphasis"}]
      214 CALL                             R29 2 1
      215 SETLIST                          R13 R14 16 [1]
      217 MOVE                             R14 R9
      218 LOADK                            R15 K105 [".Explorer-Content-Muted"]
      219 DUPTABLE                         R16 K107 [{["ImageColor3"] = "$RDLSemanticColorContentMuted", ["TextColor3"] = "$RDLSemanticColorContentMuted"}]
      220 CALL                             R14 2 1
      221 MOVE                             R15 R9
      222 LOADK                            R16 K108 [".Explorer-BG-PrimaryBrandFill"]
      223 DUPTABLE                         R17 K110 [{["BackgroundColor3"] = "$RDLSemanticColorActionPrimaryBrandFill"}]
      224 CALL                             R15 2 1
      225 MOVE                             R16 R9
      226 LOADK                            R17 K111 [".Explorer-Content-PrimaryBrandFill"]
      227 DUPTABLE                         R18 K112 [{["ImageColor3"] = "$RDLSemanticColorActionPrimaryBrandFill", ["TextColor3"] = "$RDLSemanticColorActionPrimaryBrandFill"}]
      228 CALL                             R16 2 1
      229 MOVE                             R17 R9
      230 LOADK                            R18 K113 [".Explorer-Content-Standard"]
      231 DUPTABLE                         R19 K115 [{["ImageColor3"] = "$RDLSemanticColorContentStandard", ["TextColor3"] = "$RDLSemanticColorContentStandard"}]
      232 CALL                             R17 2 1
      233 MOVE                             R18 R9
      234 LOADK                            R19 K116 [".Explorer-Content-Surface-Outline"]
      235 DUPTABLE                         R20 K119 [{["ImageColor3"] = "$RDLSemanticColorSurfaceOutline", ["ImageTransparency"] = "$RDLSemanticColorSurfaceOutlineTransparency"}]
      236 CALL                             R18 2 1
      237 MOVE                             R19 R9
      238 LOADK                            R20 K120 [".DEPRECATED_Explorer-Text-Size-14"]
      239 DUPTABLE                         R21 K122 [{"TextSize"}]
      240 MOVE                             R23 R4
      241 CALL                             R23 0 1
      242 JUMPIFNOT                        R23 ; [+2]
      243 LOADN                            R22 17
      244 JUMP                             ; [+1]
      245 LOADK                            R22 K123 [17.598]
      246 SETTABLEKS                       R22 R21 K121 ["TextSize"]
      248 CALL                             R19 2 1
      249 MOVE                             R20 R9
      250 LOADK                            R21 K124 [".Explorer-View"]
      251 DUPTABLE                         R22 K125 [{["BackgroundTransparency"] = 1, ["Size"]}]
      252 GETIMPORT                        R23 K67 [UDim2.fromScale]
      254 LOADN                            R24 1
      255 LOADN                            R25 1
      256 CALL                             R23 2 1
      257 SETTABLEKS                       R23 R22 K63 ["Size"]
      259 CALL                             R20 2 1
      260 MOVE                             R21 R9
      261 LOADK                            R22 K126 [".Explorer-ScrollingFrame"]
      262 DUPTABLE                         R23 K133 [{["BorderColor3"], ["BottomImage"], ["MidImage"], ["TopImage"], ["ScrollBarImageColor3"] = "$ExplorerScrollBar", ["ScrollBarImageTransparency"] = 0}]
      263 MOVE                             R25 R8
      264 CALL                             R25 0 1
      265 JUMPIFNOT                        R25 ; [+2]
      266 LOADK                            R24 K32 ["$RDLSemanticColorSurface100"]
      267 JUMP                             ; [+1]
      268 LOADK                            R24 K33 ["$LegacyMainBackground"]
      269 SETTABLEKS                       R24 R23 K53 ["BorderColor3"]
      271 GETTABLEKS                       R24 R3 K134 ["standard"]
      273 LOADK                            R25 K135 ["scrollBottom"]
      274 CALL                             R24 1 1
      275 SETTABLEKS                       R24 R23 K127 ["BottomImage"]
      277 GETTABLEKS                       R24 R3 K134 ["standard"]
      279 LOADK                            R25 K136 ["scrollMid"]
      280 CALL                             R24 1 1
      281 SETTABLEKS                       R24 R23 K128 ["MidImage"]
      283 GETTABLEKS                       R24 R3 K134 ["standard"]
      285 LOADK                            R25 K137 ["scrollTop"]
      286 CALL                             R24 1 1
      287 SETTABLEKS                       R24 R23 K129 ["TopImage"]
      289 CALL                             R21 2 1
      290 MOVE                             R22 R9
      291 LOADK                            R23 K138 [".Explorer-Square ::UIAspectRatioConstraint"]
      292 DUPTABLE                         R24 K140 [{["AspectRatio"] = 1}]
      293 CALL                             R22 2 1
      294 MOVE                             R23 R9
      295 LOADK                            R24 K141 [".Explorer-Icon"]
      296 DUPTABLE                         R25 K125 [{["BackgroundTransparency"] = 1, ["Size"]}]
      297 GETIMPORT                        R26 K143 [UDim2.fromOffset]
      299 LOADN                            R27 16
      300 LOADN                            R28 16
      301 CALL                             R26 2 1
      302 SETTABLEKS                       R26 R25 K63 ["Size"]
      304 CALL                             R23 2 1
      305 MOVE                             R24 R9
      306 LOADK                            R25 K144 [".Explorer-Radius-Small ::UICorner"]
      307 DUPTABLE                         R26 K146 [{"CornerRadius"}]
      308 GETIMPORT                        R27 K91 [UDim.new]
      310 LOADN                            R28 0
      311 LOADN                            R29 4
      312 CALL                             R27 2 1
      313 SETTABLEKS                       R27 R26 K145 ["CornerRadius"]
      315 CALL                             R24 2 1
      316 MOVE                             R25 R9
      317 LOADK                            R26 K147 [">> .DEPRECATED_Explorer-StandardText"]
      318 DUPTABLE                         R27 K149 [{["Font"], ["TextColor3"] = "$RDLSemanticColorContentStandard", ["TextSize"]}]
      319 GETTABLEKS                       R28 R1 K150 ["defaultFont"]
      321 SETTABLEKS                       R28 R27 K148 ["Font"]
      323 GETTABLEKS                       R28 R1 K151 ["standardTextSize"]
      325 SETTABLEKS                       R28 R27 K121 ["TextSize"]
      327 CALL                             R25 2 1
      328 MOVE                             R26 R9
      329 LOADK                            R27 K152 [".Explorer-Stroke-Standard"]
      330 DUPTABLE                         R28 K154 [{["BorderSizePixel"] = 0}]
      331 NEWTABLE                         R29 0 1
      333 MOVE                             R30 R9
      334 LOADK                            R31 K155 ["::UIStroke"]
      335 DUPTABLE                         R32 K157 [{["Thickness"] = 1}]
      336 CALL                             R30 2 -1
      337 SETLIST                          R29 R30 -1 [1]
      339 CALL                             R26 3 1
      340 MOVE                             R27 R9
      341 LOADK                            R28 K158 [".Explorer-Stroke-Thick"]
      342 DUPTABLE                         R29 K154 [{["BorderSizePixel"] = 0}]
      343 NEWTABLE                         R30 0 1
      345 MOVE                             R31 R9
      346 LOADK                            R32 K155 ["::UIStroke"]
      347 DUPTABLE                         R33 K160 [{["Thickness"] = 1.5}]
      348 CALL                             R31 2 -1
      349 SETLIST                          R30 R31 -1 [1]
      351 CALL                             R27 3 1
      352 MOVE                             R28 R9
      353 LOADK                            R29 K161 [".Explorer-Stroke-Emphasis ::UIStroke"]
      354 DUPTABLE                         R30 K166 [{["Color"] = "$RDLSemanticColorStrokeEmphasis", ["Transparency"] = "$RDLSemanticColorStrokeEmphasisTransparency"}]
      355 CALL                             R28 2 1
      356 MOVE                             R29 R9
      357 LOADK                            R30 K167 [".Explorer-Stroke-System-Emphasis ::UIStroke"]
      358 DUPTABLE                         R31 K168 [{["Color"] = "$RDLSemanticColorSystemEmphasis"}]
      359 CALL                             R29 2 1
      360 SETLIST                          R13 R14 16 [17]
      362 MOVE                             R15 R6
      363 CALL                             R15 0 1
      364 JUMPIFNOT                        R15 ; [+21]
      365 MOVE                             R14 R9
      366 LOADK                            R15 K169 [".Explorer-Selection-Background"]
      367 DUPTABLE                         R16 K170 [{["BackgroundTransparency"] = 1}]
      368 NEWTABLE                         R17 0 3
      370 MOVE                             R18 R9
      371 LOADK                            R19 K171 [".Explorer-HoveredKind-Hovered"]
      372 DUPTABLE                         R20 K51 [{["BackgroundColor3"] = "$RDLSemanticColorStatesHover", ["BackgroundTransparency"] = "$RDLSemanticColorStatesHoverTransparency"}]
      373 CALL                             R18 2 1
      374 MOVE                             R19 R9
      375 LOADK                            R20 K172 [".Explorer-SelectionKind-Selected"]
      376 DUPTABLE                         R21 K174 [{["BackgroundColor3"] = "$ExplorerSelected", ["BackgroundTransparency"] = 0}]
      377 CALL                             R19 2 1
      378 MOVE                             R20 R9
      379 LOADK                            R21 K175 [".Explorer-SelectionKind-ParentSelected"]
      380 DUPTABLE                         R22 K177 [{["BackgroundColor3"] = "$ExplorerSelected", ["BackgroundTransparency"] = 0.8}]
      381 CALL                             R20 2 -1
      382 SETLIST                          R17 R18 -1 [1]
      384 CALL                             R14 3 1
      385 JUMP                             ; [+1]
      386 LOADNIL                          R14
      387 MOVE                             R15 R9
      388 LOADK                            R16 K178 ["TextLabel"]
      389 DUPTABLE                         R17 K179 [{"Font", "TextSize"}]
      390 MOVE                             R19 R7
      391 CALL                             R19 0 1
      392 JUMPIFNOT                        R19 ; [+3]
      393 GETTABLEKS                       R18 R1 K150 ["defaultFont"]
      395 JUMP                             ; [+2]
      396 GETIMPORT                        R18 K181 [Enum.Font.SourceSans]
      398 SETTABLEKS                       R18 R17 K148 ["Font"]
      400 MOVE                             R19 R7
      401 CALL                             R19 0 1
      402 JUMPIFNOT                        R19 ; [+3]
      403 GETTABLEKS                       R18 R1 K151 ["standardTextSize"]
      405 JUMP                             ; [+1]
      406 LOADNIL                          R18
      407 SETTABLEKS                       R18 R17 K121 ["TextSize"]
      409 CALL                             R15 2 1
      410 MOVE                             R16 R9
      411 LOADK                            R17 K182 ["TextBox"]
      412 DUPTABLE                         R18 K179 [{"Font", "TextSize"}]
      413 MOVE                             R20 R7
      414 CALL                             R20 0 1
      415 JUMPIFNOT                        R20 ; [+3]
      416 GETTABLEKS                       R19 R1 K150 ["defaultFont"]
      418 JUMP                             ; [+1]
      419 LOADNIL                          R19
      420 SETTABLEKS                       R19 R18 K148 ["Font"]
      422 MOVE                             R20 R7
      423 CALL                             R20 0 1
      424 JUMPIFNOT                        R20 ; [+3]
      425 GETTABLEKS                       R19 R1 K151 ["standardTextSize"]
      427 JUMP                             ; [+1]
      428 LOADNIL                          R19
      429 SETTABLEKS                       R19 R18 K121 ["TextSize"]
      431 CALL                             R16 2 -1
      432 SETLIST                          R13 R14 -1 [33]
      434 NEWTABLE                         R14 0 0
      436 CALL                             R11 3 1
      437 SETTABLEKS                       R11 R10 K19 ["Base"]
      439 MOVE                             R12 R5
      440 CALL                             R12 0 1
      441 JUMPIFNOT                        R12 ; [+2]
      442 LOADNIL                          R11
      443 JUMP                             ; [+129]
      444 GETTABLEKS                       R11 R2 K17 ["Styling"]
      446 GETTABLEKS                       R11 R11 K23 ["createStyleSheet"]
      448 LOADK                            R12 K183 ["ExplorerDark"]
      449 NEWTABLE                         R13 0 0
      451 DUPTABLE                         R14 K213 [{["LegacyMainBackground"], ["ExplorerContentDefault"], ["ExplorerContentEmphasis"], ["ExplorerScrollBar"], ["ExplorerSelected"], ["RDLSemanticColorActionPrimaryBrandFill"], ["RDLSemanticColorActionSecondary"], ["RDLSemanticColorActionSecondaryTransparency"] = 0.88, ["RDLSemanticColorComponentInputFill"], ["RDLSemanticColorComponentInputFillTransparency"] = 0.88, ["RDLSemanticColorContentDefault"], ["RDLSemanticColorContentDisabled"], ["RDLSemanticColorContentEmphasis"], ["RDLSemanticColorContentMuted"], ["RDLSemanticColorContentStandard"], ["RDLSemanticColorShift300"], ["RDLSemanticColorShift300Transparency"] = 0.88, ["RDLSemanticColorStatesHover"], ["RDLSemanticColorStatesHoverTransparency"] = 0.92, ["RDLSemanticColorStrokeEmphasis"], ["RDLSemanticColorStrokeEmphasisTransparency"] = 0.84, ["RDLSemanticColorSurface0"], ["RDLSemanticColorSurface100"], ["RDLSemanticColorSurfaceOutline"], ["RDLSemanticColorSurfaceOutlineTransparency"] = 0.88, ["RDLSemanticColorSystemEmphasis"]}]
      452 GETIMPORT                        R15 K216 [Color3.fromHex]
      454 LOADK                            R16 K217 ["#2E2E2E"]
      455 CALL                             R15 1 1
      456 SETTABLEKS                       R15 R14 K184 ["LegacyMainBackground"]
      458 GETIMPORT                        R15 K216 [Color3.fromHex]
      460 LOADK                            R16 K218 ["#D5D7DD"]
      461 CALL                             R15 1 1
      462 SETTABLEKS                       R15 R14 K185 ["ExplorerContentDefault"]
      464 GETIMPORT                        R15 K216 [Color3.fromHex]
      466 LOADK                            R16 K219 ["#EEEFF1"]
      467 CALL                             R15 1 1
      468 SETTABLEKS                       R15 R14 K186 ["ExplorerContentEmphasis"]
      470 GETIMPORT                        R15 K216 [Color3.fromHex]
      472 LOADK                            R16 K220 ["#747476"]
      473 CALL                             R15 1 1
      474 SETTABLEKS                       R15 R14 K187 ["ExplorerScrollBar"]
      476 GETIMPORT                        R15 K216 [Color3.fromHex]
      478 LOADK                            R16 K221 ["#005CB5"]
      479 CALL                             R15 1 1
      480 SETTABLEKS                       R15 R14 K188 ["ExplorerSelected"]
      482 GETIMPORT                        R15 K216 [Color3.fromHex]
      484 LOADK                            R16 K222 ["#3C64FA"]
      485 CALL                             R15 1 1
      486 SETTABLEKS                       R15 R14 K189 ["RDLSemanticColorActionPrimaryBrandFill"]
      488 GETIMPORT                        R15 K216 [Color3.fromHex]
      490 LOADK                            R16 K223 ["#BBC2D1"]
      491 CALL                             R15 1 1
      492 SETTABLEKS                       R15 R14 K190 ["RDLSemanticColorActionSecondary"]
      494 GETIMPORT                        R15 K216 [Color3.fromHex]
      496 LOADK                            R16 K223 ["#BBC2D1"]
      497 CALL                             R15 1 1
      498 SETTABLEKS                       R15 R14 K193 ["RDLSemanticColorComponentInputFill"]
      500 GETIMPORT                        R15 K216 [Color3.fromHex]
      502 LOADK                            R16 K218 ["#D5D7DD"]
      503 CALL                             R15 1 1
      504 SETTABLEKS                       R15 R14 K195 ["RDLSemanticColorContentDefault"]
      506 GETIMPORT                        R15 K216 [Color3.fromHex]
      508 LOADK                            R16 K224 ["#696A6D"]
      509 CALL                             R15 1 1
      510 SETTABLEKS                       R15 R14 K196 ["RDLSemanticColorContentDisabled"]
      512 GETIMPORT                        R15 K216 [Color3.fromHex]
      514 LOADK                            R16 K219 ["#EEEFF1"]
      515 CALL                             R15 1 1
      516 SETTABLEKS                       R15 R14 K197 ["RDLSemanticColorContentEmphasis"]
      518 GETIMPORT                        R15 K216 [Color3.fromHex]
      520 LOADK                            R16 K225 ["#BBBCBE"]
      521 CALL                             R15 1 1
      522 SETTABLEKS                       R15 R14 K198 ["RDLSemanticColorContentMuted"]
      524 GETIMPORT                        R15 K216 [Color3.fromHex]
      526 LOADK                            R16 K226 ["#F9F9F9"]
      527 CALL                             R15 1 1
      528 SETTABLEKS                       R15 R14 K199 ["RDLSemanticColorContentStandard"]
      530 GETIMPORT                        R15 K216 [Color3.fromHex]
      532 LOADK                            R16 K227 ["#D0D9FB"]
      533 CALL                             R15 1 1
      534 SETTABLEKS                       R15 R14 K200 ["RDLSemanticColorShift300"]
      536 GETIMPORT                        R15 K216 [Color3.fromHex]
      538 LOADK                            R16 K223 ["#BBC2D1"]
      539 CALL                             R15 1 1
      540 SETTABLEKS                       R15 R14 K202 ["RDLSemanticColorStatesHover"]
      542 GETIMPORT                        R15 K216 [Color3.fromHex]
      544 LOADK                            R16 K227 ["#D0D9FB"]
      545 CALL                             R15 1 1
      546 SETTABLEKS                       R15 R14 K205 ["RDLSemanticColorStrokeEmphasis"]
      548 GETIMPORT                        R15 K216 [Color3.fromHex]
      550 LOADK                            R16 K228 ["#111216"]
      551 CALL                             R15 1 1
      552 SETTABLEKS                       R15 R14 K208 ["RDLSemanticColorSurface0"]
      554 GETIMPORT                        R15 K216 [Color3.fromHex]
      556 LOADK                            R16 K229 ["#1F2024"]
      557 CALL                             R15 1 1
      558 SETTABLEKS                       R15 R14 K209 ["RDLSemanticColorSurface100"]
      560 GETIMPORT                        R15 K216 [Color3.fromHex]
      562 LOADK                            R16 K230 ["#FFFFFF"]
      563 CALL                             R15 1 1
      564 SETTABLEKS                       R15 R14 K210 ["RDLSemanticColorSurfaceOutline"]
      566 GETIMPORT                        R15 K216 [Color3.fromHex]
      568 LOADK                            R16 K231 ["#335FFF"]
      569 CALL                             R15 1 1
      570 SETTABLEKS                       R15 R14 K212 ["RDLSemanticColorSystemEmphasis"]
      572 CALL                             R11 3 1
      573 SETTABLEKS                       R11 R10 K20 ["Dark"]
      575 MOVE                             R12 R5
      576 CALL                             R12 0 1
      577 JUMPIFNOT                        R12 ; [+2]
      578 LOADNIL                          R11
      579 JUMP                             ; [+129]
      580 GETTABLEKS                       R11 R2 K17 ["Styling"]
      582 GETTABLEKS                       R11 R11 K23 ["createStyleSheet"]
      584 LOADK                            R12 K232 ["ExplorerLight"]
      585 NEWTABLE                         R13 0 0
      587 DUPTABLE                         R14 K233 [{["LegacyMainBackground"], ["ExplorerContentDefault"], ["ExplorerContentEmphasis"], ["ExplorerScrollBar"], ["ExplorerSelected"], ["RDLSemanticColorActionPrimaryBrandFill"], ["RDLSemanticColorActionSecondary"], ["RDLSemanticColorActionSecondaryTransparency"] = 0.92, ["RDLSemanticColorComponentInputFill"], ["RDLSemanticColorComponentInputFillTransparency"] = 0.92, ["RDLSemanticColorContentDefault"], ["RDLSemanticColorContentDisabled"], ["RDLSemanticColorContentEmphasis"], ["RDLSemanticColorContentMuted"], ["RDLSemanticColorContentStandard"], ["RDLSemanticColorShift300"], ["RDLSemanticColorShift300Transparency"] = 0.88, ["RDLSemanticColorStatesHover"], ["RDLSemanticColorStatesHoverTransparency"] = 0.92, ["RDLSemanticColorStrokeEmphasis"], ["RDLSemanticColorStrokeEmphasisTransparency"] = 0.84, ["RDLSemanticColorSurface0"], ["RDLSemanticColorSurface100"], ["RDLSemanticColorSurfaceOutline"], ["RDLSemanticColorSurfaceOutlineTransparency"] = 0.88, ["RDLSemanticColorSystemEmphasis"]}]
      588 GETIMPORT                        R15 K216 [Color3.fromHex]
      590 LOADK                            R16 K230 ["#FFFFFF"]
      591 CALL                             R15 1 1
      592 SETTABLEKS                       R15 R14 K184 ["LegacyMainBackground"]
      594 GETIMPORT                        R15 K216 [Color3.fromHex]
      596 LOADK                            R16 K234 ["#000000"]
      597 CALL                             R15 1 1
      598 SETTABLEKS                       R15 R14 K185 ["ExplorerContentDefault"]
      600 GETIMPORT                        R15 K216 [Color3.fromHex]
      602 LOADK                            R16 K230 ["#FFFFFF"]
      603 CALL                             R15 1 1
      604 SETTABLEKS                       R15 R14 K186 ["ExplorerContentEmphasis"]
      606 GETIMPORT                        R15 K216 [Color3.fromHex]
      608 LOADK                            R16 K235 ["#949496"]
      609 CALL                             R15 1 1
      610 SETTABLEKS                       R15 R14 K187 ["ExplorerScrollBar"]
      612 GETIMPORT                        R15 K216 [Color3.fromHex]
      614 LOADK                            R16 K236 ["#5A95DF"]
      615 CALL                             R15 1 1
      616 SETTABLEKS                       R15 R14 K188 ["ExplorerSelected"]
      618 GETIMPORT                        R15 K216 [Color3.fromHex]
      620 LOADK                            R16 K222 ["#3C64FA"]
      621 CALL                             R15 1 1
      622 SETTABLEKS                       R15 R14 K189 ["RDLSemanticColorActionPrimaryBrandFill"]
      624 GETIMPORT                        R15 K216 [Color3.fromHex]
      626 LOADK                            R16 K237 ["#333B4C"]
      627 CALL                             R15 1 1
      628 SETTABLEKS                       R15 R14 K190 ["RDLSemanticColorActionSecondary"]
      630 GETIMPORT                        R15 K216 [Color3.fromHex]
      632 LOADK                            R16 K237 ["#333B4C"]
      633 CALL                             R15 1 1
      634 SETTABLEKS                       R15 R14 K193 ["RDLSemanticColorComponentInputFill"]
      636 GETIMPORT                        R15 K216 [Color3.fromHex]
      638 LOADK                            R16 K238 ["#494D5A"]
      639 CALL                             R15 1 1
      640 SETTABLEKS                       R15 R14 K195 ["RDLSemanticColorContentDefault"]
      642 GETIMPORT                        R15 K216 [Color3.fromHex]
      644 LOADK                            R16 K225 ["#BBBCBE"]
      645 CALL                             R15 1 1
      646 SETTABLEKS                       R15 R14 K196 ["RDLSemanticColorContentDisabled"]
      648 GETIMPORT                        R15 K216 [Color3.fromHex]
      650 LOADK                            R16 K239 ["#202227"]
      651 CALL                             R15 1 1
      652 SETTABLEKS                       R15 R14 K197 ["RDLSemanticColorContentEmphasis"]
      654 GETIMPORT                        R15 K216 [Color3.fromHex]
      656 LOADK                            R16 K224 ["#696A6D"]
      657 CALL                             R15 1 1
      658 SETTABLEKS                       R15 R14 K198 ["RDLSemanticColorContentMuted"]
      660 GETIMPORT                        R15 K216 [Color3.fromHex]
      662 LOADK                            R16 K228 ["#111216"]
      663 CALL                             R15 1 1
      664 SETTABLEKS                       R15 R14 K199 ["RDLSemanticColorContentStandard"]
      666 GETIMPORT                        R15 K216 [Color3.fromHex]
      668 LOADK                            R16 K240 ["#1B254B"]
      669 CALL                             R15 1 1
      670 SETTABLEKS                       R15 R14 K200 ["RDLSemanticColorShift300"]
      672 GETIMPORT                        R15 K216 [Color3.fromHex]
      674 LOADK                            R16 K237 ["#333B4C"]
      675 CALL                             R15 1 1
      676 SETTABLEKS                       R15 R14 K202 ["RDLSemanticColorStatesHover"]
      678 GETIMPORT                        R15 K216 [Color3.fromHex]
      680 LOADK                            R16 K240 ["#1B254B"]
      681 CALL                             R15 1 1
      682 SETTABLEKS                       R15 R14 K205 ["RDLSemanticColorStrokeEmphasis"]
      684 GETIMPORT                        R15 K216 [Color3.fromHex]
      686 LOADK                            R16 K241 ["#F2F2F3"]
      687 CALL                             R15 1 1
      688 SETTABLEKS                       R15 R14 K208 ["RDLSemanticColorSurface0"]
      690 GETIMPORT                        R15 K216 [Color3.fromHex]
      692 LOADK                            R16 K230 ["#FFFFFF"]
      693 CALL                             R15 1 1
      694 SETTABLEKS                       R15 R14 K209 ["RDLSemanticColorSurface100"]
      696 GETIMPORT                        R15 K216 [Color3.fromHex]
      698 LOADK                            R16 K234 ["#000000"]
      699 CALL                             R15 1 1
      700 SETTABLEKS                       R15 R14 K210 ["RDLSemanticColorSurfaceOutline"]
      702 GETIMPORT                        R15 K216 [Color3.fromHex]
      704 LOADK                            R16 K231 ["#335FFF"]
      705 CALL                             R15 1 1
      706 SETTABLEKS                       R15 R14 K212 ["RDLSemanticColorSystemEmphasis"]
      708 CALL                             R11 3 1
      709 SETTABLEKS                       R11 R10 K21 ["Light"]
      711 RETURN                           R10 1
