MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K7 ["Style"]
       13 GETTABLEKS                       R2 R2 K8 ["StyleKey"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K2 ["UI"]
       20 GETTABLEKS                       R3 R3 K9 ["Components"]
       22 GETTABLEKS                       R3 R3 K10 ["Image"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K6 [require]
       27 GETTABLEKS                       R4 R0 K2 ["UI"]
       29 GETTABLEKS                       R4 R4 K9 ["Components"]
       31 GETTABLEKS                       R4 R4 K11 ["Box"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K6 [require]
       36 GETTABLEKS                       R5 R0 K12 ["Util"]
       38 GETTABLEKS                       R5 R5 K13 ["deepCopy"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K6 [require]
       43 GETTABLEKS                       R6 R0 K4 ["Parent"]
       45 GETTABLEKS                       R6 R6 K14 ["Cryo"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K6 [require]
       50 GETTABLEKS                       R7 R0 K2 ["UI"]
       52 GETTABLEKS                       R7 R7 K9 ["Components"]
       54 GETTABLEKS                       R7 R7 K15 ["UIFolderData"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K6 [require]
       59 GETTABLEKS                       R8 R6 K16 ["RoundBox"]
       61 GETTABLEKS                       R8 R8 K17 ["style"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K6 [require]
       66 GETTABLEKS                       R9 R6 K18 ["DEPRECATED_Button"]
       68 GETTABLEKS                       R9 R9 K17 ["style"]
       70 CALL                             R8 1 1
       71 MOVE                             R9 R4
       72 MOVE                             R10 R7
       73 CALL                             R9 1 1
       74 MOVE                             R10 R4
       75 MOVE                             R11 R8
       76 CALL                             R10 1 1
       77 DUPTABLE                         R11 K25 [{"BackgroundColor", "BackgroundStyle", "CloseButton", "ScrollingFrame", "AssetRenderMargin", "ButtonArea"}]
       78 GETTABLEKS                       R12 R1 K26 ["MainBackground"]
       80 SETTABLEKS                       R12 R11 K19 ["BackgroundColor"]
       82 SETTABLEKS                       R9 R11 K20 ["BackgroundStyle"]
       84 DUPTABLE                         R12 K31 [{["Position"], ["AnchorPoint"], ["Image"] = "rbxasset://textures/DeveloperFramework/AssetPreview/close_button.png", ["Size"]}]
       85 GETIMPORT                        R13 K34 [UDim2.fromScale]
       87 LOADN                            R14 1
       88 LOADN                            R15 0
       89 CALL                             R13 2 1
       90 SETTABLEKS                       R13 R12 K27 ["Position"]
       92 GETIMPORT                        R13 K37 [Vector2.new]
       94 LOADN                            R14 0
       95 LOADN                            R15 1
       96 CALL                             R13 2 1
       97 SETTABLEKS                       R13 R12 K28 ["AnchorPoint"]
       99 GETIMPORT                        R13 K39 [UDim2.fromOffset]
      101 LOADN                            R14 28
      102 LOADN                            R15 28
      103 CALL                             R13 2 1
      104 SETTABLEKS                       R13 R12 K30 ["Size"]
      106 SETTABLEKS                       R12 R11 K21 ["CloseButton"]
      108 DUPTABLE                         R12 K50 [{["ElementPadding"] = 10, ["Padding"], ["AssetHeader"], ["AssetName"], ["AssetDescription"], ["CreatorName"], ["FlagAsset"], ["InfoRow"], ["SuggestionsSection"]}]
      109 DUPTABLE                         R13 K55 [{"PaddingTop", "PaddingRight", "PaddingBottom", "PaddingLeft"}]
      110 GETIMPORT                        R14 K57 [UDim.new]
      112 LOADN                            R15 0
      113 LOADN                            R16 5
      114 CALL                             R14 2 1
      115 SETTABLEKS                       R14 R13 K51 ["PaddingTop"]
      117 GETIMPORT                        R14 K57 [UDim.new]
      119 LOADN                            R15 0
      120 LOADN                            R16 10
      121 CALL                             R14 2 1
      122 SETTABLEKS                       R14 R13 K52 ["PaddingRight"]
      124 GETIMPORT                        R14 K57 [UDim.new]
      126 LOADN                            R15 0
      127 LOADN                            R16 25
      128 CALL                             R14 2 1
      129 SETTABLEKS                       R14 R13 K53 ["PaddingBottom"]
      131 GETIMPORT                        R14 K57 [UDim.new]
      133 LOADN                            R15 0
      134 LOADN                            R16 15
      135 CALL                             R14 2 1
      136 SETTABLEKS                       R14 R13 K54 ["PaddingLeft"]
      138 SETTABLEKS                       R13 R12 K42 ["Padding"]
      140 DUPTABLE                         R13 K62 [{["Spacing"] = 5, ["VoteSpacing"] = 4}]
      141 SETTABLEKS                       R13 R12 K43 ["AssetHeader"]
      143 DUPTABLE                         R13 K68 [{["Font"], ["TextColor"], ["TextSize"] = 24, ["TextXAlignment"]}]
      144 GETIMPORT                        R14 K71 [Enum.Font.SourceSansBold]
      146 SETTABLEKS                       R14 R13 K63 ["Font"]
      148 GETTABLEKS                       R14 R1 K72 ["MainText"]
      150 SETTABLEKS                       R14 R13 K64 ["TextColor"]
      152 GETIMPORT                        R14 K74 [Enum.TextXAlignment.Left]
      154 SETTABLEKS                       R14 R13 K67 ["TextXAlignment"]
      156 SETTABLEKS                       R13 R12 K44 ["AssetName"]
      158 DUPTABLE                         R13 K76 [{["Font"], ["TextColor"], ["TextSize"] = 18, ["TextXAlignment"]}]
      159 GETIMPORT                        R14 K78 [Enum.Font.SourceSans]
      161 SETTABLEKS                       R14 R13 K63 ["Font"]
      163 GETTABLEKS                       R14 R1 K72 ["MainText"]
      165 SETTABLEKS                       R14 R13 K64 ["TextColor"]
      167 GETIMPORT                        R14 K74 [Enum.TextXAlignment.Left]
      169 SETTABLEKS                       R14 R13 K67 ["TextXAlignment"]
      171 SETTABLEKS                       R13 R12 K45 ["AssetDescription"]
      173 DUPTABLE                         R13 K76 [{["Font"], ["TextColor"], ["TextSize"] = 18, ["TextXAlignment"]}]
      174 GETIMPORT                        R14 K78 [Enum.Font.SourceSans]
      176 SETTABLEKS                       R14 R13 K63 ["Font"]
      178 GETTABLEKS                       R14 R1 K72 ["MainText"]
      180 SETTABLEKS                       R14 R13 K64 ["TextColor"]
      182 GETIMPORT                        R14 K74 [Enum.TextXAlignment.Left]
      184 SETTABLEKS                       R14 R13 K67 ["TextXAlignment"]
      186 SETTABLEKS                       R13 R12 K46 ["CreatorName"]
      188 DUPTABLE                         R13 K81 [{["Image"] = "rbxasset://textures/DeveloperFramework/AssetPreview/flag_rounded.png", ["ImageColor3"], ["Size"]}]
      189 GETTABLEKS                       R14 R1 K82 ["Icon"]
      191 SETTABLEKS                       R14 R13 K80 ["ImageColor3"]
      193 GETIMPORT                        R14 K39 [UDim2.fromOffset]
      195 LOADN                            R15 24
      196 LOADN                            R16 24
      197 CALL                             R14 2 1
      198 SETTABLEKS                       R14 R13 K30 ["Size"]
      200 SETTABLEKS                       R13 R12 K47 ["FlagAsset"]
      202 DUPTABLE                         R13 K87 [{"CodeSummary", "Text", "LeftText", "RightText"}]
      203 DUPTABLE                         R14 K90 [{["BackgroundColor"], ["Padding"] = 12, ["DisclaimerText"]}]
      204 GETTABLEKS                       R15 R1 K91 ["BackgroundPaper"]
      206 SETTABLEKS                       R15 R14 K19 ["BackgroundColor"]
      208 DUPTABLE                         R15 K93 [{["Font"], ["TextColor"], ["TextSize"] = 16, ["TextXAlignment"]}]
      209 GETIMPORT                        R16 K78 [Enum.Font.SourceSans]
      211 SETTABLEKS                       R16 R15 K63 ["Font"]
      213 GETTABLEKS                       R16 R1 K94 ["DimmedText"]
      215 SETTABLEKS                       R16 R15 K64 ["TextColor"]
      217 GETIMPORT                        R16 K74 [Enum.TextXAlignment.Left]
      219 SETTABLEKS                       R16 R15 K67 ["TextXAlignment"]
      221 SETTABLEKS                       R15 R14 K89 ["DisclaimerText"]
      223 SETTABLEKS                       R14 R13 K83 ["CodeSummary"]
      225 DUPTABLE                         R14 K95 [{["Font"], ["TextColor"], ["TextSize"] = 18}]
      226 GETIMPORT                        R15 K78 [Enum.Font.SourceSans]
      228 SETTABLEKS                       R15 R14 K63 ["Font"]
      230 GETTABLEKS                       R15 R1 K72 ["MainText"]
      232 SETTABLEKS                       R15 R14 K64 ["TextColor"]
      234 SETTABLEKS                       R14 R13 K84 ["Text"]
      236 DUPTABLE                         R14 K98 [{["Font"], ["TextColor"], ["TextSize"] = 18, ["TextTransparency"] = 0.5, ["TextXAlignment"]}]
      237 GETIMPORT                        R15 K78 [Enum.Font.SourceSans]
      239 SETTABLEKS                       R15 R14 K63 ["Font"]
      241 GETTABLEKS                       R15 R1 K72 ["MainText"]
      243 SETTABLEKS                       R15 R14 K64 ["TextColor"]
      245 GETIMPORT                        R15 K74 [Enum.TextXAlignment.Left]
      247 SETTABLEKS                       R15 R14 K67 ["TextXAlignment"]
      249 SETTABLEKS                       R14 R13 K85 ["LeftText"]
      251 DUPTABLE                         R14 K100 [{["Font"], ["TextColor"], ["TextSize"] = 18, ["TextTruncate"], ["TextXAlignment"]}]
      252 GETIMPORT                        R15 K78 [Enum.Font.SourceSans]
      254 SETTABLEKS                       R15 R14 K63 ["Font"]
      256 GETTABLEKS                       R15 R1 K72 ["MainText"]
      258 SETTABLEKS                       R15 R14 K64 ["TextColor"]
      260 GETIMPORT                        R15 K102 [Enum.TextTruncate.AtEnd]
      262 SETTABLEKS                       R15 R14 K99 ["TextTruncate"]
      264 GETIMPORT                        R15 K104 [Enum.TextXAlignment.Right]
      266 SETTABLEKS                       R15 R14 K67 ["TextXAlignment"]
      268 SETTABLEKS                       R14 R13 K86 ["RightText"]
      270 SETTABLEKS                       R13 R12 K48 ["InfoRow"]
      272 DUPTABLE                         R13 K105 [{"Padding"}]
      273 DUPTABLE                         R14 K109 [{["Top"] = 5, ["Bottom"] = 20}]
      274 SETTABLEKS                       R14 R13 K42 ["Padding"]
      276 SETTABLEKS                       R13 R12 K49 ["SuggestionsSection"]
      278 SETTABLEKS                       R12 R11 K22 ["ScrollingFrame"]
      280 DUPTABLE                         R12 K113 [{["Top"] = 0, ["Right"] = -10, ["Bottom"] = 0, ["Left"] = -15}]
      281 SETTABLEKS                       R12 R11 K23 ["AssetRenderMargin"]
      283 DUPTABLE                         R12 K121 [{["ActionButtonHeight"] = 30, ["ElementPadding"], ["Padding"], ["Size"], ["Context"], ["Action"] = "RoundPrimary", ["ActionBuy"], ["ActionSubText"]}]
      284 GETIMPORT                        R13 K57 [UDim.new]
      286 LOADN                            R14 0
      287 LOADN                            R15 10
      288 CALL                             R13 2 1
      289 SETTABLEKS                       R13 R12 K40 ["ElementPadding"]
      291 DUPTABLE                         R13 K55 [{"PaddingTop", "PaddingRight", "PaddingBottom", "PaddingLeft"}]
      292 GETIMPORT                        R14 K57 [UDim.new]
      294 LOADN                            R15 0
      295 LOADN                            R16 12
      296 CALL                             R14 2 1
      297 SETTABLEKS                       R14 R13 K51 ["PaddingTop"]
      299 GETIMPORT                        R14 K57 [UDim.new]
      301 LOADN                            R15 0
      302 LOADN                            R16 10
      303 CALL                             R14 2 1
      304 SETTABLEKS                       R14 R13 K52 ["PaddingRight"]
      306 GETIMPORT                        R14 K57 [UDim.new]
      308 LOADN                            R15 0
      309 LOADN                            R16 15
      310 CALL                             R14 2 1
      311 SETTABLEKS                       R14 R13 K53 ["PaddingBottom"]
      313 GETIMPORT                        R14 K57 [UDim.new]
      315 LOADN                            R15 0
      316 LOADN                            R16 12
      317 CALL                             R14 2 1
      318 SETTABLEKS                       R14 R13 K54 ["PaddingLeft"]
      320 SETTABLEKS                       R13 R12 K42 ["Padding"]
      322 GETIMPORT                        R13 K122 [UDim2.new]
      324 LOADN                            R14 1
      325 LOADN                            R15 0
      326 LOADN                            R16 0
      327 LOADN                            R17 52
      328 CALL                             R13 4 1
      329 SETTABLEKS                       R13 R12 K30 ["Size"]
      331 DUPTABLE                         R13 K126 [{"Size", "Background", "BackgroundStyle", "Foreground", "ForegroundStyle"}]
      332 GETIMPORT                        R14 K39 [UDim2.fromOffset]
      334 LOADN                            R15 28
      335 LOADN                            R16 28
      336 CALL                             R14 2 1
      337 SETTABLEKS                       R14 R13 K30 ["Size"]
      339 SETTABLEKS                       R3 R13 K123 ["Background"]
      341 DUPTABLE                         R14 K129 [{["Color"], ["Transparency"] = 0}]
      342 GETTABLEKS                       R15 R1 K130 ["ImageButtonBackground"]
      344 SETTABLEKS                       R15 R14 K127 ["Color"]
      346 SETTABLEKS                       R14 R13 K20 ["BackgroundStyle"]
      348 SETTABLEKS                       R2 R13 K124 ["Foreground"]
      350 DUPTABLE                         R14 K133 [{["AnchorPoint"], ["Image"] = "rbxasset://textures/DeveloperFramework/AssetPreview/more.png", ["Position"], ["Size"], ["ScaleType"]}]
      351 GETIMPORT                        R15 K37 [Vector2.new]
      353 LOADK                            R16 K97 [0.5]
      354 LOADK                            R17 K97 [0.5]
      355 CALL                             R15 2 1
      356 SETTABLEKS                       R15 R14 K28 ["AnchorPoint"]
      358 GETIMPORT                        R15 K34 [UDim2.fromScale]
      360 LOADK                            R16 K97 [0.5]
      361 LOADK                            R17 K97 [0.5]
      362 CALL                             R15 2 1
      363 SETTABLEKS                       R15 R14 K27 ["Position"]
      365 GETIMPORT                        R15 K34 [UDim2.fromScale]
      367 LOADK                            R16 K134 [0.6]
      368 LOADK                            R17 K134 [0.6]
      369 CALL                             R15 2 1
      370 SETTABLEKS                       R15 R14 K30 ["Size"]
      372 GETIMPORT                        R15 K136 [Enum.ScaleType.Stretch]
      374 SETTABLEKS                       R15 R14 K132 ["ScaleType"]
      376 SETTABLEKS                       R14 R13 K125 ["ForegroundStyle"]
      378 SETTABLEKS                       R13 R12 K116 ["Context"]
      380 GETTABLEKS                       R13 R5 K137 ["Dictionary"]
      382 GETTABLEKS                       R13 R13 K138 ["join"]
      384 GETTABLEKS                       R14 R10 K139 ["&RoundPrimary"]
      386 DUPTABLE                         R15 K140 [{["Foreground"], ["ForegroundStyle"], ["TextSize"] = 18}]
      387 SETTABLEKS                       R2 R15 K124 ["Foreground"]
      389 DUPTABLE                         R16 K142 [{["AnchorPoint"], ["Image"] = "rbxasset://textures/ui/common/robux_small.png", ["Position"], ["Size"], ["ScaleType"]}]
      390 GETIMPORT                        R17 K37 [Vector2.new]
      392 LOADK                            R18 K97 [0.5]
      393 LOADK                            R19 K97 [0.5]
      394 CALL                             R17 2 1
      395 SETTABLEKS                       R17 R16 K28 ["AnchorPoint"]
      397 GETIMPORT                        R17 K34 [UDim2.fromScale]
      399 LOADK                            R18 K143 [0.05]
      400 LOADK                            R19 K97 [0.5]
      401 CALL                             R17 2 1
      402 SETTABLEKS                       R17 R16 K27 ["Position"]
      404 GETIMPORT                        R17 K122 [UDim2.new]
      406 LOADN                            R18 0
      407 LOADN                            R19 16
      408 LOADK                            R20 K134 [0.6]
      409 LOADN                            R21 0
      410 CALL                             R17 4 1
      411 SETTABLEKS                       R17 R16 K30 ["Size"]
      413 GETIMPORT                        R17 K145 [Enum.ScaleType.Fit]
      415 SETTABLEKS                       R17 R16 K132 ["ScaleType"]
      417 SETTABLEKS                       R16 R15 K125 ["ForegroundStyle"]
      419 CALL                             R13 2 1
      420 SETTABLEKS                       R13 R12 K119 ["ActionBuy"]
      422 DUPTABLE                         R13 K148 [{["SpacingTop"] = 4, ["TextSize"] = 14, ["TextColor"]}]
      423 GETTABLEKS                       R14 R1 K149 ["ErrorText"]
      425 SETTABLEKS                       R14 R13 K64 ["TextColor"]
      427 SETTABLEKS                       R13 R12 K120 ["ActionSubText"]
      429 SETTABLEKS                       R12 R11 K24 ["ButtonArea"]
      431 RETURN                           R11 1
