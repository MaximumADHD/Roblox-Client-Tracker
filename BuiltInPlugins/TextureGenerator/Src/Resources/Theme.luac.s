MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TextureGenerator"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Cryo"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Style"]
       23 GETTABLEKS                       R4 R3 K10 ["StyleKey"]
       25 GETTABLEKS                       R5 R3 K11 ["ComponentSymbols"]
       27 GETTABLEKS                       R6 R2 K12 ["UIData"]
       29 GETIMPORT                        R7 K5 [require]
       31 GETTABLEKS                       R8 R6 K13 ["Alert"]
       33 GETTABLEKS                       R8 R8 K14 ["style"]
       35 CALL                             R7 1 1
       36 GETIMPORT                        R8 K5 [require]
       38 GETTABLEKS                       R9 R6 K15 ["IconButton"]
       40 GETTABLEKS                       R9 R9 K14 ["style"]
       42 CALL                             R8 1 1
       43 GETIMPORT                        R9 K5 [require]
       45 GETTABLEKS                       R10 R6 K16 ["Image"]
       47 GETTABLEKS                       R10 R10 K14 ["style"]
       49 CALL                             R9 1 1
       50 GETIMPORT                        R10 K5 [require]
       52 GETTABLEKS                       R11 R6 K17 ["Shimmer"]
       54 GETTABLEKS                       R11 R11 K14 ["style"]
       56 CALL                             R10 1 1
       57 GETIMPORT                        R11 K5 [require]
       59 GETTABLEKS                       R12 R0 K18 ["Src"]
       61 GETTABLEKS                       R12 R12 K19 ["Types"]
       63 CALL                             R11 1 1
       64 NEWTABLE                         R12 0 0
       66 LOADK                            R15 K20 ["TermsOfServiceScreen"]
       67 NAMECALL                         R13 R5 K21 ["add"]
       69 CALL                             R13 2 0
       70 GETTABLEKS                       R13 R5 K20 ["TermsOfServiceScreen"]
       72 DUPTABLE                         R14 K26 [{"AlertSize", "ButtonPaneSize", "ButtonAnchorPoint", "ButtonSize"}]
       73 GETIMPORT                        R15 K29 [UDim2.new]
       75 LOADK                            R16 K30 [0.95]
       76 LOADN                            R17 0
       77 LOADN                            R18 0
       78 LOADN                            R19 70
       79 CALL                             R15 4 1
       80 SETTABLEKS                       R15 R14 K22 ["AlertSize"]
       82 GETIMPORT                        R15 K29 [UDim2.new]
       84 LOADK                            R16 K30 [0.95]
       85 LOADN                            R17 0
       86 LOADN                            R18 0
       87 LOADN                            R19 300
       88 CALL                             R15 4 1
       89 SETTABLEKS                       R15 R14 K23 ["ButtonPaneSize"]
       91 GETIMPORT                        R15 K32 [Vector2.new]
       93 LOADK                            R16 K33 [0.5]
       94 LOADK                            R17 K33 [0.5]
       95 CALL                             R15 2 1
       96 SETTABLEKS                       R15 R14 K24 ["ButtonAnchorPoint"]
       98 GETIMPORT                        R15 K35 [UDim2.fromOffset]
      100 LOADN                            R16 75
      101 LOADN                            R17 30
      102 CALL                             R15 2 1
      103 SETTABLEKS                       R15 R14 K25 ["ButtonSize"]
      105 SETTABLE                         R14 R12 R13
      106 LOADK                            R15 K36 ["EntryArea"]
      107 NAMECALL                         R13 R5 K21 ["add"]
      109 CALL                             R13 2 0
      110 GETTABLEKS                       R13 R5 K36 ["EntryArea"]
      112 DUPTABLE                         R14 K38 [{"BackgroundColor"}]
      113 GETTABLEKS                       R15 R4 K39 ["MainBackground"]
      115 SETTABLEKS                       R15 R14 K37 ["BackgroundColor"]
      117 SETTABLE                         R14 R12 R13
      118 LOADK                            R15 K40 ["GenerationAngleHelp"]
      119 NAMECALL                         R13 R5 K21 ["add"]
      121 CALL                             R13 2 0
      122 GETTABLEKS                       R13 R5 K40 ["GenerationAngleHelp"]
      124 DUPTABLE                         R14 K51 [{["AnchorPoint"], ["HelpImage"], ["Padding"], ["Position"], ["Spacing"] = 8, ["TextStyle"] = "Label", ["ZIndex"] = 1}]
      125 GETIMPORT                        R15 K29 [UDim2.new]
      127 LOADN                            R16 0
      128 LOADN                            R17 0
      129 LOADN                            R18 0
      130 LOADN                            R19 0
      131 CALL                             R15 4 1
      132 SETTABLEKS                       R15 R14 K41 ["AnchorPoint"]
      134 DUPTABLE                         R15 K55 [{["Color"], ["Image"] = "rbxasset://textures/StudioSharedUI/Help.png", ["Size"]}]
      135 GETTABLEKS                       R16 R4 K56 ["TextSecondary"]
      137 SETTABLEKS                       R16 R15 K52 ["Color"]
      139 GETIMPORT                        R16 K35 [UDim2.fromOffset]
      141 LOADN                            R17 16
      142 LOADN                            R18 16
      143 CALL                             R16 2 1
      144 SETTABLEKS                       R16 R15 K54 ["Size"]
      146 SETTABLEKS                       R15 R14 K42 ["HelpImage"]
      148 DUPTABLE                         R15 K60 [{["Top"] = 8, ["Left"] = 8, ["Right"] = 8}]
      149 SETTABLEKS                       R15 R14 K43 ["Padding"]
      151 GETIMPORT                        R15 K32 [Vector2.new]
      153 LOADN                            R16 0
      154 LOADN                            R17 0
      155 CALL                             R15 2 1
      156 SETTABLEKS                       R15 R14 K44 ["Position"]
      158 SETTABLE                         R14 R12 R13
      159 LOADK                            R15 K61 ["PreviewArea"]
      160 NAMECALL                         R13 R5 K21 ["add"]
      162 CALL                             R13 2 0
      163 GETTABLEKS                       R13 R5 K61 ["PreviewArea"]
      165 DUPTABLE                         R14 K71 [{["GenerateButtonSize"], ["GenerateButtonStyle"] = "Primary", ["RerollIcon"], ["LeftIcon"], ["RightIcon"], ["Padding"] = 8, ["PreviewLabelSize"], ["PreviewLabelStyle"] = "Label", ["PromptLabelSize"], ["Size"]}]
      166 GETIMPORT                        R15 K35 [UDim2.fromOffset]
      168 LOADN                            R16 130
      169 LOADN                            R17 32
      170 CALL                             R15 2 1
      171 SETTABLEKS                       R15 R14 K62 ["GenerateButtonSize"]
      173 GETTABLEKS                       R15 R4 K72 ["Reroll"]
      175 SETTABLEKS                       R15 R14 K65 ["RerollIcon"]
      177 GETTABLEKS                       R15 R4 K73 ["PreviewAreaPrevious"]
      179 SETTABLEKS                       R15 R14 K66 ["LeftIcon"]
      181 GETTABLEKS                       R15 R4 K74 ["PreviewAreaNext"]
      183 SETTABLEKS                       R15 R14 K67 ["RightIcon"]
      185 GETIMPORT                        R15 K29 [UDim2.new]
      187 LOADN                            R16 1
      188 LOADN                            R17 0
      189 LOADN                            R18 0
      190 LOADN                            R19 24
      191 CALL                             R15 4 1
      192 SETTABLEKS                       R15 R14 K68 ["PreviewLabelSize"]
      194 GETIMPORT                        R15 K29 [UDim2.new]
      196 LOADN                            R16 1
      197 LOADN                            R17 0
      198 LOADN                            R18 0
      199 LOADN                            R19 80
      200 CALL                             R15 4 1
      201 SETTABLEKS                       R15 R14 K70 ["PromptLabelSize"]
      203 GETIMPORT                        R15 K29 [UDim2.new]
      205 LOADN                            R16 1
      206 LOADN                            R17 0
      207 LOADN                            R18 0
      208 LOADN                            R19 300
      209 CALL                             R15 4 1
      210 SETTABLEKS                       R15 R14 K54 ["Size"]
      212 SETTABLE                         R14 R12 R13
      213 GETIMPORT                        R13 K35 [UDim2.fromOffset]
      215 LOADN                            R14 75
      216 LOADN                            R15 32
      217 CALL                             R13 2 1
      218 GETIMPORT                        R14 K35 [UDim2.fromOffset]
      220 LOADN                            R15 42
      221 LOADN                            R16 42
      222 CALL                             R14 2 1
      223 GETIMPORT                        R15 K35 [UDim2.fromOffset]
      225 LOADN                            R16 32
      226 LOADN                            R17 32
      227 CALL                             R15 2 1
      228 DUPTABLE                         R16 K77 [{["Left"] = 0, ["Right"] = 2}]
      229 GETTABLEKS                       R18 R16 K58 ["Left"]
      231 GETTABLEKS                       R19 R16 K59 ["Right"]
      233 ADD                              R17 R18 R19
      234 GETIMPORT                        R18 K35 [UDim2.fromOffset]
      236 LOADN                            R19 42
      237 LOADN                            R20 42
      238 CALL                             R18 2 1
      239 GETTABLEKS                       R21 R14 K78 ["X"]
      241 GETTABLEKS                       R21 R21 K79 ["Offset"]
      243 GETTABLEKS                       R22 R13 K78 ["X"]
      245 GETTABLEKS                       R22 R22 K79 ["Offset"]
      247 ADD                              R20 R21 R22
      248 ADD                              R19 R20 R17
      249 GETTABLEKS                       R22 R14 K78 ["X"]
      251 GETTABLEKS                       R22 R22 K79 ["Offset"]
      253 GETTABLEKS                       R23 R15 K78 ["X"]
      255 GETTABLEKS                       R23 R23 K79 ["Offset"]
      257 ADD                              R21 R22 R23
      258 ADD                              R20 R21 R17
      259 GETTABLEKS                       R23 R14 K78 ["X"]
      261 GETTABLEKS                       R23 R23 K79 ["Offset"]
      263 GETTABLEKS                       R25 R15 K78 ["X"]
      265 GETTABLEKS                       R25 R25 K79 ["Offset"]
      267 MULK                             R24 R25 K80 [3]
      268 ADD                              R22 R23 R24
      269 MULK                             R23 R17 K80 [3]
      270 ADD                              R21 R22 R23
      271 LOADK                            R24 K81 ["GenerationCard"]
      272 NAMECALL                         R22 R5 K21 ["add"]
      274 CALL                             R22 2 0
      275 GETTABLEKS                       R22 R5 K81 ["GenerationCard"]
      277 DUPTABLE                         R23 K98 [{["BackgroundColor"], ["CancelButtonSize"], ["CancelButtonStyle"] = "Round", ["InstanceViewSize"], ["MenuButtonSize"], ["Padding"], ["PreviewImageSize"], ["ProgressBarWidth"], ["PromptLabelProgressSize"], ["PromptLabelSize"], ["PromptLabelCompletedSize"], ["StrokeColor"], ["SelectedStrokeColor"], ["ErrorStrokeColor"], ["ThumbsUpIcon"], ["ThumbsDownIcon"], ["ThumbsUpOutlineIcon"], ["ThumbsDownOutlineIcon"]}]
      278 GETTABLEKS                       R24 R4 K39 ["MainBackground"]
      280 SETTABLEKS                       R24 R23 K37 ["BackgroundColor"]
      282 SETTABLEKS                       R13 R23 K82 ["CancelButtonSize"]
      284 SETTABLEKS                       R14 R23 K85 ["InstanceViewSize"]
      286 SETTABLEKS                       R15 R23 K86 ["MenuButtonSize"]
      288 SETTABLEKS                       R16 R23 K43 ["Padding"]
      290 SETTABLEKS                       R18 R23 K87 ["PreviewImageSize"]
      292 GETIMPORT                        R24 K100 [UDim.new]
      294 LOADN                            R25 1
      295 MINUS                            R26 R19
      296 CALL                             R24 2 1
      297 SETTABLEKS                       R24 R23 K88 ["ProgressBarWidth"]
      299 GETIMPORT                        R24 K29 [UDim2.new]
      301 LOADN                            R25 1
      302 MINUS                            R26 R19
      303 LOADN                            R27 0
      304 LOADN                            R28 40
      305 CALL                             R24 4 1
      306 SETTABLEKS                       R24 R23 K89 ["PromptLabelProgressSize"]
      308 GETIMPORT                        R24 K29 [UDim2.new]
      310 LOADN                            R25 1
      311 MINUS                            R26 R20
      312 LOADN                            R27 0
      313 LOADN                            R28 40
      314 CALL                             R24 4 1
      315 SETTABLEKS                       R24 R23 K70 ["PromptLabelSize"]
      317 GETIMPORT                        R24 K29 [UDim2.new]
      319 LOADN                            R25 1
      320 MINUS                            R26 R21
      321 LOADN                            R27 0
      322 LOADN                            R28 40
      323 CALL                             R24 4 1
      324 SETTABLEKS                       R24 R23 K90 ["PromptLabelCompletedSize"]
      326 GETTABLEKS                       R24 R4 K101 ["Border"]
      328 SETTABLEKS                       R24 R23 K91 ["StrokeColor"]
      330 GETTABLEKS                       R24 R4 K102 ["DialogMainButton"]
      332 SETTABLEKS                       R24 R23 K92 ["SelectedStrokeColor"]
      334 GETTABLEKS                       R24 R4 K103 ["WarningMain"]
      336 SETTABLEKS                       R24 R23 K93 ["ErrorStrokeColor"]
      338 GETTABLEKS                       R24 R4 K104 ["ThumbsUp"]
      340 SETTABLEKS                       R24 R23 K94 ["ThumbsUpIcon"]
      342 GETTABLEKS                       R24 R4 K105 ["ThumbsDown"]
      344 SETTABLEKS                       R24 R23 K95 ["ThumbsDownIcon"]
      346 GETTABLEKS                       R24 R4 K106 ["ThumbsUpOutline"]
      348 SETTABLEKS                       R24 R23 K96 ["ThumbsUpOutlineIcon"]
      350 GETTABLEKS                       R24 R4 K107 ["ThumbsDownOutline"]
      352 SETTABLEKS                       R24 R23 K97 ["ThumbsDownOutlineIcon"]
      354 SETTABLE                         R23 R12 R22
      355 LOADK                            R24 K108 ["ViewSelector"]
      356 NAMECALL                         R22 R5 K21 ["add"]
      358 CALL                             R22 2 0
      359 GETTABLEKS                       R22 R5 K108 ["ViewSelector"]
      361 DUPTABLE                         R23 K118 [{["BackgroundColor"], ["DisablePan"] = True, ["DisableZoom"] = True, ["InitialFocusDirection"] = {0, 0, 1}, ["LightColor"], ["LightDirection"] = {-1, -1, -1}, ["Size"], ["TextColor"]}]
      362 GETTABLEKS                       R24 R4 K119 ["Titlebar"]
      364 SETTABLEKS                       R24 R23 K37 ["BackgroundColor"]
      366 GETIMPORT                        R24 K121 [Color3.new]
      368 LOADN                            R25 1
      369 LOADN                            R26 1
      370 LOADN                            R27 1
      371 CALL                             R24 3 1
      372 SETTABLEKS                       R24 R23 K114 ["LightColor"]
      374 GETIMPORT                        R24 K29 [UDim2.new]
      376 LOADN                            R25 1
      377 LOADN                            R26 0
      378 LOADN                            R27 0
      379 LOADN                            R28 300
      380 CALL                             R24 4 1
      381 SETTABLEKS                       R24 R23 K54 ["Size"]
      383 GETIMPORT                        R24 K121 [Color3.new]
      385 LOADN                            R25 1
      386 LOADN                            R26 1
      387 LOADN                            R27 1
      388 CALL                             R24 3 1
      389 SETTABLEKS                       R24 R23 K117 ["TextColor"]
      391 SETTABLE                         R23 R12 R22
      392 LOADK                            R24 K122 ["ArtStyle"]
      393 NAMECALL                         R22 R5 K21 ["add"]
      395 CALL                             R22 2 0
      396 GETTABLEKS                       R22 R5 K122 ["ArtStyle"]
      398 DUPTABLE                         R23 K132 [{["Padding"] = 10, ["Spacing"] = 10, ["StrengthLabelSize"] = 70, ["StrengthTextSize"] = 18, ["StrengthPaneContentSpacing"] = 30, ["StrengthPaneHeight"] = 32}]
      399 SETTABLE                         R23 R12 R22
      400 LOADK                            R24 K133 ["PromptSelectorWithPreview"]
      401 NAMECALL                         R22 R5 K21 ["add"]
      403 CALL                             R22 2 0
      404 GETTABLEKS                       R22 R5 K133 ["PromptSelectorWithPreview"]
      406 DUPTABLE                         R23 K162 [{["ClearIcon"] = "rbxasset://textures/StudioSharedUI/preview_clear.png", ["ImportIcon"] = "rbxasset://textures/StudioSharedUI/import@2x.png", ["PreviewBackgroundColor"], ["PreviewBorderColor"], ["ImportIconColor"], ["ImportImageBackground"], ["ButtonColor"], ["ButtonHeight"] = 24, ["ButtonIconColor"], ["ButtonIconHoveredColor"], ["ToolbarTransparency"] = 0.4, ["ToolbarBackgroundColor"], ["ToolbarButtonBackgroundColor"], ["ToolbarHeight"] = 32, ["ColumnWidth"], ["LabelColumnWidth"], ["PreviewSize"] = 74, ["PaddingVertical"] = 4, ["PaddingHorizontal"] = 21, ["TextHeight"] = 16}]
      407 GETTABLEKS                       R24 R4 K39 ["MainBackground"]
      409 SETTABLEKS                       R24 R23 K138 ["PreviewBackgroundColor"]
      411 GETTABLEKS                       R24 R4 K101 ["Border"]
      413 SETTABLEKS                       R24 R23 K139 ["PreviewBorderColor"]
      415 GETTABLEKS                       R24 R4 K163 ["ButtonText"]
      417 SETTABLEKS                       R24 R23 K140 ["ImportIconColor"]
      419 GETTABLEKS                       R24 R4 K164 ["InputFieldBackground"]
      421 SETTABLEKS                       R24 R23 K141 ["ImportImageBackground"]
      423 GETTABLEKS                       R24 R4 K165 ["Button"]
      425 SETTABLEKS                       R24 R23 K142 ["ButtonColor"]
      427 GETTABLEKS                       R24 R4 K166 ["Icon"]
      429 SETTABLEKS                       R24 R23 K145 ["ButtonIconColor"]
      431 GETIMPORT                        R24 K168 [Color3.fromRGB]
      433 LOADN                            R25 255
      434 LOADN                            R26 255
      435 LOADN                            R27 255
      436 CALL                             R24 3 1
      437 SETTABLEKS                       R24 R23 K146 ["ButtonIconHoveredColor"]
      439 GETTABLEKS                       R24 R4 K39 ["MainBackground"]
      441 SETTABLEKS                       R24 R23 K149 ["ToolbarBackgroundColor"]
      443 GETTABLEKS                       R24 R4 K39 ["MainBackground"]
      445 SETTABLEKS                       R24 R23 K150 ["ToolbarButtonBackgroundColor"]
      447 GETIMPORT                        R24 K100 [UDim.new]
      449 LOADN                            R25 1
      450 LOADN                            R26 0
      451 CALL                             R24 2 1
      452 SETTABLEKS                       R24 R23 K152 ["ColumnWidth"]
      454 GETIMPORT                        R24 K100 [UDim.new]
      456 LOADN                            R25 0
      457 LOADN                            R26 108
      458 CALL                             R24 2 1
      459 SETTABLEKS                       R24 R23 K153 ["LabelColumnWidth"]
      461 SETTABLE                         R23 R12 R22
      462 GETTABLEKS                       R22 R5 K13 ["Alert"]
      464 GETTABLEKS                       R23 R1 K169 ["Dictionary"]
      466 GETTABLEKS                       R23 R23 K170 ["join"]
      468 MOVE                             R24 R7
      469 NEWTABLE                         R25 1 0
      471 GETTABLEKS                       R26 R1 K169 ["Dictionary"]
      473 GETTABLEKS                       R26 R26 K170 ["join"]
      475 GETTABLEKS                       R27 R7 K171 ["&Error"]
      477 DUPTABLE                         R28 K173 [{"HorizontalPadding"}]
      478 GETIMPORT                        R29 K100 [UDim.new]
      480 LOADN                            R30 0
      481 LOADN                            R31 12
      482 CALL                             R29 2 1
      483 SETTABLEKS                       R29 R28 K172 ["HorizontalPadding"]
      485 CALL                             R26 2 1
      486 SETTABLEKS                       R26 R25 K174 ["&EntryError"]
      488 CALL                             R23 2 1
      489 SETTABLE                         R23 R12 R22
      490 GETTABLEKS                       R22 R5 K16 ["Image"]
      492 GETTABLEKS                       R23 R1 K169 ["Dictionary"]
      494 GETTABLEKS                       R23 R23 K170 ["join"]
      496 MOVE                             R24 R9
      497 NEWTABLE                         R25 4 0
      499 DUPTABLE                         R26 K175 [{"Color"}]
      500 GETTABLEKS                       R27 R4 K176 ["TextPrimary"]
      502 SETTABLEKS                       R27 R26 K52 ["Color"]
      504 SETTABLEKS                       R26 R25 K177 ["&Colored"]
      506 DUPTABLE                         R26 K175 [{"Color"}]
      507 GETTABLEKS                       R27 R4 K103 ["WarningMain"]
      509 SETTABLEKS                       R27 R26 K52 ["Color"]
      511 SETTABLEKS                       R26 R25 K178 ["&ColoredWarning"]
      513 DUPTABLE                         R26 K179 [{"Image", "Color", "AnchorPoint", "Size", "Position"}]
      514 GETTABLEKS                       R27 R4 K74 ["PreviewAreaNext"]
      516 SETTABLEKS                       R27 R26 K16 ["Image"]
      518 GETTABLEKS                       R27 R4 K176 ["TextPrimary"]
      520 SETTABLEKS                       R27 R26 K52 ["Color"]
      522 GETIMPORT                        R27 K32 [Vector2.new]
      524 LOADK                            R28 K33 [0.5]
      525 LOADK                            R29 K33 [0.5]
      526 CALL                             R27 2 1
      527 SETTABLEKS                       R27 R26 K41 ["AnchorPoint"]
      529 GETIMPORT                        R27 K35 [UDim2.fromOffset]
      531 LOADN                            R28 16
      532 LOADN                            R29 16
      533 CALL                             R27 2 1
      534 SETTABLEKS                       R27 R26 K54 ["Size"]
      536 GETIMPORT                        R27 K181 [UDim2.fromScale]
      538 LOADK                            R28 K33 [0.5]
      539 LOADK                            R29 K33 [0.5]
      540 CALL                             R27 2 1
      541 SETTABLEKS                       R27 R26 K44 ["Position"]
      543 SETTABLEKS                       R26 R25 K182 ["&PreviewAreaNext"]
      545 DUPTABLE                         R26 K179 [{"Image", "Color", "AnchorPoint", "Size", "Position"}]
      546 GETTABLEKS                       R27 R4 K73 ["PreviewAreaPrevious"]
      548 SETTABLEKS                       R27 R26 K16 ["Image"]
      550 GETTABLEKS                       R27 R4 K176 ["TextPrimary"]
      552 SETTABLEKS                       R27 R26 K52 ["Color"]
      554 GETIMPORT                        R27 K32 [Vector2.new]
      556 LOADK                            R28 K33 [0.5]
      557 LOADK                            R29 K33 [0.5]
      558 CALL                             R27 2 1
      559 SETTABLEKS                       R27 R26 K41 ["AnchorPoint"]
      561 GETIMPORT                        R27 K35 [UDim2.fromOffset]
      563 LOADN                            R28 16
      564 LOADN                            R29 16
      565 CALL                             R27 2 1
      566 SETTABLEKS                       R27 R26 K54 ["Size"]
      568 GETIMPORT                        R27 K181 [UDim2.fromScale]
      570 LOADK                            R28 K33 [0.5]
      571 LOADK                            R29 K33 [0.5]
      572 CALL                             R27 2 1
      573 SETTABLEKS                       R27 R26 K44 ["Position"]
      575 SETTABLEKS                       R26 R25 K183 ["&PreviewAreaPrevious"]
      577 CALL                             R23 2 1
      578 SETTABLE                         R23 R12 R22
      579 GETTABLEKS                       R22 R5 K15 ["IconButton"]
      581 GETTABLEKS                       R23 R1 K169 ["Dictionary"]
      583 GETTABLEKS                       R23 R23 K170 ["join"]
      585 MOVE                             R24 R8
      586 NEWTABLE                         R25 2 0
      588 DUPTABLE                         R26 K191 [{["BackgroundColor"], ["BorderColor"], ["Color"], ["Cursor"] = "PointingHand", ["HoverColor"], ["IconScaleType"], ["IconSize"] = 24, ["ImageTransparency"] = 1, ["Size"]}]
      589 GETIMPORT                        R27 K121 [Color3.new]
      591 LOADN                            R28 0
      592 LOADN                            R29 0
      593 LOADN                            R30 0
      594 CALL                             R27 3 1
      595 SETTABLEKS                       R27 R26 K37 ["BackgroundColor"]
      597 GETIMPORT                        R27 K121 [Color3.new]
      599 LOADN                            R28 0
      600 LOADN                            R29 0
      601 LOADN                            R30 0
      602 CALL                             R27 3 1
      603 SETTABLEKS                       R27 R26 K184 ["BorderColor"]
      605 GETIMPORT                        R27 K121 [Color3.new]
      607 LOADN                            R28 1
      608 LOADN                            R29 1
      609 LOADN                            R30 1
      610 CALL                             R27 3 1
      611 SETTABLEKS                       R27 R26 K52 ["Color"]
      613 GETTABLEKS                       R27 R4 K192 ["PrimaryStatesHoverBackground"]
      615 SETTABLEKS                       R27 R26 K187 ["HoverColor"]
      617 GETIMPORT                        R27 K196 [Enum.ScaleType.Fit]
      619 SETTABLEKS                       R27 R26 K188 ["IconScaleType"]
      621 GETIMPORT                        R27 K35 [UDim2.fromOffset]
      623 LOADN                            R28 24
      624 LOADN                            R29 24
      625 CALL                             R27 2 1
      626 SETTABLEKS                       R27 R26 K54 ["Size"]
      628 SETTABLEKS                       R26 R25 K197 ["&PreviewAreaImageRotateButton"]
      630 DUPTABLE                         R26 K198 [{"BackgroundColor", "Color", "HoverColor"}]
      631 GETTABLEKS                       R27 R4 K199 ["SecondaryMain"]
      633 SETTABLEKS                       R27 R26 K37 ["BackgroundColor"]
      635 GETTABLEKS                       R27 R4 K200 ["SecondaryMuted"]
      637 SETTABLEKS                       R27 R26 K52 ["Color"]
      639 GETTABLEKS                       R27 R4 K201 ["SecondaryStatesHoverBackground"]
      641 SETTABLEKS                       R27 R26 K187 ["HoverColor"]
      643 SETTABLEKS                       R26 R25 K202 ["&EntryAreaCancelAngleButton"]
      645 CALL                             R23 2 1
      646 SETTABLE                         R23 R12 R22
      647 GETTABLEKS                       R22 R5 K17 ["Shimmer"]
      649 GETTABLEKS                       R23 R1 K169 ["Dictionary"]
      651 GETTABLEKS                       R23 R23 K170 ["join"]
      653 MOVE                             R24 R10
      654 DUPTABLE                         R25 K209 [{["ColorStart"], ["ColorEnd"], ["ColorEndTintPercent"] = 0.6, ["CornerRadius"] = 3, ["Time"] = 2}]
      655 GETTABLEKS                       R26 R4 K210 ["DialogMainButtonSelected"]
      657 SETTABLEKS                       R26 R25 K203 ["ColorStart"]
      659 GETIMPORT                        R26 K121 [Color3.new]
      661 LOADN                            R27 1
      662 LOADN                            R28 1
      663 LOADN                            R29 1
      664 CALL                             R26 3 1
      665 SETTABLEKS                       R26 R25 K204 ["ColorEnd"]
      667 CALL                             R23 2 1
      668 SETTABLE                         R23 R12 R22
      669 RETURN                           R12 1
