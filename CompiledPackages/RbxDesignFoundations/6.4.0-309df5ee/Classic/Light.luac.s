PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Tokens"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 DUPTABLE                         R2 K25 [{"Assets", "Color", "Config", "DarkMode", "Ease", "FontSize", "FontWeight", "Gap", "Gutter", "IconSize", "InputSize", "Inverse", "LetterSpacing", "LightMode", "LineHeight", "Margin", "Padding", "Platform", "Radius", "Size", "Stroke", "Time", "ToggleSize", "Typography"}]
        6 DUPTABLE                         R3 K29 [{"App", "TopBar", "Wordmark"}]
        7 DUPTABLE                         R4 K32 [{["BackgroundImage"] = }]
        8 SETTABLEKS                       R4 R3 K26 ["App"]
       10 DUPTABLE                         R4 K35 [{["CenterImage"] = "themes/classic_top_bar_center_light"}]
       11 SETTABLEKS                       R4 R3 K27 ["TopBar"]
       13 DUPTABLE                         R4 K41 [{["Height"], ["Image"] = "themes/classic_top_bar_wordmark", ["Tinted"] = False}]
       14 LOADN                            R6 30
       15 MUL                              R5 R6 R0
       16 SETTABLEKS                       R5 R4 K36 ["Height"]
       18 SETTABLEKS                       R4 R3 K28 ["Wordmark"]
       20 SETTABLEKS                       R3 R2 K1 ["Assets"]
       22 GETUPVAL                         R3 0
       23 GETTABLEKS                       R3 R3 K42 ["withExtended"]
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K43 ["Light"]
       28 CALL                             R4 0 -1
       29 CALL                             R3 -1 1
       30 SETTABLEKS                       R3 R2 K2 ["Color"]
       32 DUPTABLE                         R3 K48 [{"ColorMode", "Text", "Theme", "UI"}]
       33 DUPTABLE                         R4 K54 [{["Name"] = "Light", ["IsDark"] = "false", ["IsLight"] = "true"}]
       34 SETTABLEKS                       R4 R3 K44 ["ColorMode"]
       36 DUPTABLE                         R4 K63 [{["Font"] = "rbxassetid://127896232205472", ["Interval"], ["InverseScale"] = 0.8271298593879238, ["NominalScale"] = 1.209, ["Scale"]}]
       37 LOADK                            R6 K64 [4.836]
       38 MUL                              R5 R6 R0
       39 SETTABLEKS                       R5 R4 K57 ["Interval"]
       41 SETTABLEKS                       R0 R4 K62 ["Scale"]
       43 SETTABLEKS                       R4 R3 K45 ["Text"]
       45 DUPTABLE                         R4 K71 [{["Name"] = "Classic", ["Text"], ["IsClassic"] = "true", ["IsDefault"] = "false", ["IsFoundation"] = "false", ["IsKids"] = "false", ["IsUIBlox"] = "false"}]
       46 DUPTABLE                         R5 K72 [{["Font"] = "rbxassetid://127896232205472", ["FontWeight"], ["NominalScale"] = 1.209}]
       47 DUPTABLE                         R6 K81 [{["FontWeight_300"] = "Regular", ["FontWeight_400"] = "Regular", ["FontWeight_500"] = "Regular", ["FontWeight_600"] = "Bold", ["FontWeight_700"] = "Bold", ["FontWeight_800"] = "Bold"}]
       48 SETTABLEKS                       R6 R5 K7 ["FontWeight"]
       50 SETTABLEKS                       R5 R4 K45 ["Text"]
       52 SETTABLEKS                       R4 R3 K46 ["Theme"]
       54 DUPTABLE                         R4 K85 [{["Interval"] = 4, ["Scale"], ["StrokeBase"] = 1}]
       55 SETTABLEKS                       R0 R4 K62 ["Scale"]
       57 SETTABLEKS                       R4 R3 K47 ["UI"]
       59 SETTABLEKS                       R3 R2 K3 ["Config"]
       61 GETUPVAL                         R3 1
       62 GETTABLEKS                       R3 R3 K86 ["Dark"]
       64 CALL                             R3 0 1
       65 SETTABLEKS                       R3 R2 K4 ["DarkMode"]
       67 GETTABLEKS                       R3 R1 K5 ["Ease"]
       69 SETTABLEKS                       R3 R2 K5 ["Ease"]
       71 DUPTABLE                         R3 K118 [{"FontSize_200", "FontSize_250", "FontSize_300", "FontSize_350", "FontSize_400", "FontSize_500", "FontSize_600", "FontSize_700", "FontSize_800", "FontSize_900", "FontSize_1000", "FontSize_1100", "FontSize_1200", "FontSize_1300", "FontSize_1400", "FontSize_1500", "FontSize_1600", "FontSize_1700", "FontSize_1800", "FontSize_1900", "FontSize_2000", "FontSize_2100", "FontSize_2200", "FontSize_2300", "FontSize_2400", "FontSize_2500", "FontSize_2600", "FontSize_2700", "FontSize_2800", "FontSize_2900", "FontSize_3000"}]
       72 LOADN                            R5 10
       73 MUL                              R4 R5 R0
       74 SETTABLEKS                       R4 R3 K87 ["FontSize_200"]
       76 LOADN                            R5 12
       77 MUL                              R4 R5 R0
       78 SETTABLEKS                       R4 R3 K88 ["FontSize_250"]
       80 LOADN                            R5 15
       81 MUL                              R4 R5 R0
       82 SETTABLEKS                       R4 R3 K89 ["FontSize_300"]
       84 LOADN                            R5 17
       85 MUL                              R4 R5 R0
       86 SETTABLEKS                       R4 R3 K90 ["FontSize_350"]
       88 LOADN                            R5 19
       89 MUL                              R4 R5 R0
       90 SETTABLEKS                       R4 R3 K91 ["FontSize_400"]
       92 LOADN                            R5 24
       93 MUL                              R4 R5 R0
       94 SETTABLEKS                       R4 R3 K92 ["FontSize_500"]
       96 LOADN                            R5 29
       97 MUL                              R4 R5 R0
       98 SETTABLEKS                       R4 R3 K93 ["FontSize_600"]
      100 LOADN                            R5 34
      101 MUL                              R4 R5 R0
      102 SETTABLEKS                       R4 R3 K94 ["FontSize_700"]
      104 LOADN                            R5 39
      105 MUL                              R4 R5 R0
      106 SETTABLEKS                       R4 R3 K95 ["FontSize_800"]
      108 LOADN                            R5 44
      109 MUL                              R4 R5 R0
      110 SETTABLEKS                       R4 R3 K96 ["FontSize_900"]
      112 LOADN                            R5 48
      113 MUL                              R4 R5 R0
      114 SETTABLEKS                       R4 R3 K97 ["FontSize_1000"]
      116 LOADN                            R5 53
      117 MUL                              R4 R5 R0
      118 SETTABLEKS                       R4 R3 K98 ["FontSize_1100"]
      120 LOADN                            R5 58
      121 MUL                              R4 R5 R0
      122 SETTABLEKS                       R4 R3 K99 ["FontSize_1200"]
      124 LOADN                            R5 63
      125 MUL                              R4 R5 R0
      126 SETTABLEKS                       R4 R3 K100 ["FontSize_1300"]
      128 LOADN                            R5 68
      129 MUL                              R4 R5 R0
      130 SETTABLEKS                       R4 R3 K101 ["FontSize_1400"]
      132 LOADN                            R5 73
      133 MUL                              R4 R5 R0
      134 SETTABLEKS                       R4 R3 K102 ["FontSize_1500"]
      136 LOADN                            R5 77
      137 MUL                              R4 R5 R0
      138 SETTABLEKS                       R4 R3 K103 ["FontSize_1600"]
      140 LOADN                            R5 82
      141 MUL                              R4 R5 R0
      142 SETTABLEKS                       R4 R3 K104 ["FontSize_1700"]
      144 LOADN                            R5 87
      145 MUL                              R4 R5 R0
      146 SETTABLEKS                       R4 R3 K105 ["FontSize_1800"]
      148 LOADN                            R5 92
      149 MUL                              R4 R5 R0
      150 SETTABLEKS                       R4 R3 K106 ["FontSize_1900"]
      152 LOADN                            R5 97
      153 MUL                              R4 R5 R0
      154 SETTABLEKS                       R4 R3 K107 ["FontSize_2000"]
      156 LOADN                            R5 102
      157 MUL                              R4 R5 R0
      158 SETTABLEKS                       R4 R3 K108 ["FontSize_2100"]
      160 LOADN                            R5 106
      161 MUL                              R4 R5 R0
      162 SETTABLEKS                       R4 R3 K109 ["FontSize_2200"]
      164 LOADN                            R5 111
      165 MUL                              R4 R5 R0
      166 SETTABLEKS                       R4 R3 K110 ["FontSize_2300"]
      168 LOADN                            R5 116
      169 MUL                              R4 R5 R0
      170 SETTABLEKS                       R4 R3 K111 ["FontSize_2400"]
      172 LOADN                            R5 121
      173 MUL                              R4 R5 R0
      174 SETTABLEKS                       R4 R3 K112 ["FontSize_2500"]
      176 LOADN                            R5 126
      177 MUL                              R4 R5 R0
      178 SETTABLEKS                       R4 R3 K113 ["FontSize_2600"]
      180 LOADN                            R5 131
      181 MUL                              R4 R5 R0
      182 SETTABLEKS                       R4 R3 K114 ["FontSize_2700"]
      184 LOADN                            R5 135
      185 MUL                              R4 R5 R0
      186 SETTABLEKS                       R4 R3 K115 ["FontSize_2800"]
      188 LOADN                            R5 140
      189 MUL                              R4 R5 R0
      190 SETTABLEKS                       R4 R3 K116 ["FontSize_2900"]
      192 LOADN                            R5 145
      193 MUL                              R4 R5 R0
      194 SETTABLEKS                       R4 R3 K117 ["FontSize_3000"]
      196 SETTABLEKS                       R3 R2 K6 ["FontSize"]
      198 DUPTABLE                         R3 K81 [{["FontWeight_300"] = "Regular", ["FontWeight_400"] = "Regular", ["FontWeight_500"] = "Regular", ["FontWeight_600"] = "Bold", ["FontWeight_700"] = "Bold", ["FontWeight_800"] = "Bold"}]
      199 SETTABLEKS                       R3 R2 K7 ["FontWeight"]
      201 GETTABLEKS                       R3 R1 K8 ["Gap"]
      203 SETTABLEKS                       R3 R2 K8 ["Gap"]
      205 GETTABLEKS                       R3 R1 K9 ["Gutter"]
      207 SETTABLEKS                       R3 R2 K9 ["Gutter"]
      209 GETTABLEKS                       R3 R1 K10 ["IconSize"]
      211 SETTABLEKS                       R3 R2 K10 ["IconSize"]
      213 GETTABLEKS                       R3 R1 K11 ["InputSize"]
      215 SETTABLEKS                       R3 R2 K11 ["InputSize"]
      217 GETUPVAL                         R3 1
      218 GETTABLEKS                       R3 R3 K86 ["Dark"]
      220 CALL                             R3 0 1
      221 SETTABLEKS                       R3 R2 K12 ["Inverse"]
      223 GETTABLEKS                       R3 R1 K13 ["LetterSpacing"]
      225 SETTABLEKS                       R3 R2 K13 ["LetterSpacing"]
      227 GETUPVAL                         R3 1
      228 GETTABLEKS                       R3 R3 K43 ["Light"]
      230 CALL                             R3 0 1
      231 SETTABLEKS                       R3 R2 K14 ["LightMode"]
      233 DUPTABLE                         R3 K127 [{["LineHeight_100"] = 0.827, ["LineHeight_120"] = 0.993, ["LineHeight_130"] = 1.075, ["LineHeight_140"] = 1.158}]
      234 SETTABLEKS                       R3 R2 K15 ["LineHeight"]
      236 GETTABLEKS                       R3 R1 K16 ["Margin"]
      238 SETTABLEKS                       R3 R2 K16 ["Margin"]
      240 GETTABLEKS                       R3 R1 K17 ["Padding"]
      242 SETTABLEKS                       R3 R2 K17 ["Padding"]
      244 GETTABLEKS                       R3 R1 K18 ["Platform"]
      246 SETTABLEKS                       R3 R2 K18 ["Platform"]
      248 GETTABLEKS                       R3 R1 K19 ["Radius"]
      250 SETTABLEKS                       R3 R2 K19 ["Radius"]
      252 GETTABLEKS                       R3 R1 K20 ["Size"]
      254 SETTABLEKS                       R3 R2 K20 ["Size"]
      256 GETTABLEKS                       R3 R1 K21 ["Stroke"]
      258 SETTABLEKS                       R3 R2 K21 ["Stroke"]
      260 GETTABLEKS                       R3 R1 K22 ["Time"]
      262 SETTABLEKS                       R3 R2 K22 ["Time"]
      264 GETTABLEKS                       R3 R1 K23 ["ToggleSize"]
      266 SETTABLEKS                       R3 R2 K23 ["ToggleSize"]
      268 DUPTABLE                         R3 K146 [{"BodyLarge", "BodyMedium", "BodySmall", "CaptionLarge", "CaptionMedium", "CaptionSmall", "DisplayLarge", "DisplayMedium", "DisplaySmall", "HeadingLarge", "HeadingMedium", "HeadingSmall", "LabelLarge", "LabelMedium", "LabelSmall", "TitleLarge", "TitleMedium", "TitleSmall"}]
      269 DUPTABLE                         R4 K148 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.158}]
      270 GETIMPORT                        R5 K150 [Font.new]
      272 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      273 GETIMPORT                        R7 K152 [Enum.FontWeight.Regular]
      275 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      277 CALL                             R5 3 1
      278 SETTABLEKS                       R5 R4 K55 ["Font"]
      280 LOADN                            R6 19
      281 MUL                              R5 R6 R0
      282 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      284 SETTABLEKS                       R4 R3 K128 ["BodyLarge"]
      286 DUPTABLE                         R4 K157 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.177}]
      287 GETIMPORT                        R5 K150 [Font.new]
      289 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      290 GETIMPORT                        R7 K152 [Enum.FontWeight.Regular]
      292 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      294 CALL                             R5 3 1
      295 SETTABLEKS                       R5 R4 K55 ["Font"]
      297 LOADN                            R6 17
      298 MUL                              R5 R6 R0
      299 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      301 SETTABLEKS                       R4 R3 K129 ["BodyMedium"]
      303 DUPTABLE                         R4 K159 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.2}]
      304 GETIMPORT                        R5 K150 [Font.new]
      306 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      307 GETIMPORT                        R7 K152 [Enum.FontWeight.Regular]
      309 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      311 CALL                             R5 3 1
      312 SETTABLEKS                       R5 R4 K55 ["Font"]
      314 LOADN                            R6 15
      315 MUL                              R5 R6 R0
      316 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      318 SETTABLEKS                       R4 R3 K130 ["BodySmall"]
      320 DUPTABLE                         R4 K157 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.177}]
      321 GETIMPORT                        R5 K150 [Font.new]
      323 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      324 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      326 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      328 CALL                             R5 3 1
      329 SETTABLEKS                       R5 R4 K55 ["Font"]
      331 LOADN                            R6 17
      332 MUL                              R5 R6 R0
      333 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      335 SETTABLEKS                       R4 R3 K131 ["CaptionLarge"]
      337 DUPTABLE                         R4 K159 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.2}]
      338 GETIMPORT                        R5 K150 [Font.new]
      340 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      341 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      343 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      345 CALL                             R5 3 1
      346 SETTABLEKS                       R5 R4 K55 ["Font"]
      348 LOADN                            R6 15
      349 MUL                              R5 R6 R0
      350 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      352 SETTABLEKS                       R4 R3 K132 ["CaptionMedium"]
      354 DUPTABLE                         R4 K162 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.167}]
      355 GETIMPORT                        R5 K150 [Font.new]
      357 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      358 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      360 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      362 CALL                             R5 3 1
      363 SETTABLEKS                       R5 R4 K55 ["Font"]
      365 LOADN                            R6 12
      366 MUL                              R5 R6 R0
      367 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      369 SETTABLEKS                       R4 R3 K133 ["CaptionSmall"]
      371 DUPTABLE                         R4 K165 [{["Font"], ["FontSize"], ["LetterSpacing"] = -0.01, ["LineHeight"] = 0.99}]
      372 GETIMPORT                        R5 K150 [Font.new]
      374 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      375 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      377 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      379 CALL                             R5 3 1
      380 SETTABLEKS                       R5 R4 K55 ["Font"]
      382 LOADN                            R6 97
      383 MUL                              R5 R6 R0
      384 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      386 SETTABLEKS                       R4 R3 K134 ["DisplayLarge"]
      388 DUPTABLE                         R4 K166 [{["Font"], ["FontSize"], ["LetterSpacing"] = -0.01, ["LineHeight"] = 1}]
      389 GETIMPORT                        R5 K150 [Font.new]
      391 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      392 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      394 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      396 CALL                             R5 3 1
      397 SETTABLEKS                       R5 R4 K55 ["Font"]
      399 LOADN                            R6 68
      400 MUL                              R5 R6 R0
      401 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      403 SETTABLEKS                       R4 R3 K135 ["DisplayMedium"]
      405 DUPTABLE                         R4 K166 [{["Font"], ["FontSize"], ["LetterSpacing"] = -0.01, ["LineHeight"] = 1}]
      406 GETIMPORT                        R5 K150 [Font.new]
      408 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      409 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      411 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      413 CALL                             R5 3 1
      414 SETTABLEKS                       R5 R4 K55 ["Font"]
      416 LOADN                            R6 48
      417 MUL                              R5 R6 R0
      418 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      420 SETTABLEKS                       R4 R3 K136 ["DisplaySmall"]
      422 DUPTABLE                         R4 K166 [{["Font"], ["FontSize"], ["LetterSpacing"] = -0.01, ["LineHeight"] = 1}]
      423 GETIMPORT                        R5 K150 [Font.new]
      425 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      426 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      428 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      430 CALL                             R5 3 1
      431 SETTABLEKS                       R5 R4 K55 ["Font"]
      433 LOADN                            R6 34
      434 MUL                              R5 R6 R0
      435 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      437 SETTABLEKS                       R4 R3 K137 ["HeadingLarge"]
      439 DUPTABLE                         R4 K168 [{["Font"], ["FontSize"], ["LetterSpacing"] = -0.01, ["LineHeight"] = 1.103}]
      440 GETIMPORT                        R5 K150 [Font.new]
      442 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      443 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      445 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      447 CALL                             R5 3 1
      448 SETTABLEKS                       R5 R4 K55 ["Font"]
      450 LOADN                            R6 29
      451 MUL                              R5 R6 R0
      452 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      454 SETTABLEKS                       R4 R3 K138 ["HeadingMedium"]
      456 DUPTABLE                         R4 K166 [{["Font"], ["FontSize"], ["LetterSpacing"] = -0.01, ["LineHeight"] = 1}]
      457 GETIMPORT                        R5 K150 [Font.new]
      459 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      460 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      462 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      464 CALL                             R5 3 1
      465 SETTABLEKS                       R5 R4 K55 ["Font"]
      467 LOADN                            R6 24
      468 MUL                              R5 R6 R0
      469 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      471 SETTABLEKS                       R4 R3 K139 ["HeadingSmall"]
      473 DUPTABLE                         R4 K170 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 0.842}]
      474 GETIMPORT                        R5 K150 [Font.new]
      476 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      477 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      479 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      481 CALL                             R5 3 1
      482 SETTABLEKS                       R5 R4 K55 ["Font"]
      484 LOADN                            R6 19
      485 MUL                              R5 R6 R0
      486 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      488 SETTABLEKS                       R4 R3 K140 ["LabelLarge"]
      490 DUPTABLE                         R4 K172 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 0.824}]
      491 GETIMPORT                        R5 K150 [Font.new]
      493 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      494 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      496 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      498 CALL                             R5 3 1
      499 SETTABLEKS                       R5 R4 K55 ["Font"]
      501 LOADN                            R6 17
      502 MUL                              R5 R6 R0
      503 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      505 SETTABLEKS                       R4 R3 K141 ["LabelMedium"]
      507 DUPTABLE                         R4 K174 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 0.8}]
      508 GETIMPORT                        R5 K150 [Font.new]
      510 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      511 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      513 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      515 CALL                             R5 3 1
      516 SETTABLEKS                       R5 R4 K55 ["Font"]
      518 LOADN                            R6 15
      519 MUL                              R5 R6 R0
      520 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      522 SETTABLEKS                       R4 R3 K142 ["LabelSmall"]
      524 DUPTABLE                         R4 K148 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.158}]
      525 GETIMPORT                        R5 K150 [Font.new]
      527 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      528 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      530 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      532 CALL                             R5 3 1
      533 SETTABLEKS                       R5 R4 K55 ["Font"]
      535 LOADN                            R6 19
      536 MUL                              R5 R6 R0
      537 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      539 SETTABLEKS                       R4 R3 K143 ["TitleLarge"]
      541 DUPTABLE                         R4 K157 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.177}]
      542 GETIMPORT                        R5 K150 [Font.new]
      544 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      545 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      547 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      549 CALL                             R5 3 1
      550 SETTABLEKS                       R5 R4 K55 ["Font"]
      552 LOADN                            R6 17
      553 MUL                              R5 R6 R0
      554 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      556 SETTABLEKS                       R4 R3 K144 ["TitleMedium"]
      558 DUPTABLE                         R4 K159 [{["Font"], ["FontSize"], ["LetterSpacing"] = 0, ["LineHeight"] = 1.2}]
      559 GETIMPORT                        R5 K150 [Font.new]
      561 LOADK                            R6 K56 ["rbxassetid://127896232205472"]
      562 GETIMPORT                        R7 K160 [Enum.FontWeight.Bold]
      564 GETIMPORT                        R8 K155 [Enum.FontStyle.Normal]
      566 CALL                             R5 3 1
      567 SETTABLEKS                       R5 R4 K55 ["Font"]
      569 LOADN                            R6 15
      570 MUL                              R5 R6 R0
      571 SETTABLEKS                       R5 R4 K6 ["FontSize"]
      573 SETTABLEKS                       R4 R3 K145 ["TitleSmall"]
      575 SETTABLEKS                       R3 R2 K24 ["Typography"]
      577 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K4 ["Parent"]
        9 GETTABLEKS                       R1 R1 K5 ["Shared"]
       11 CALL                             R0 1 1
       12 GETIMPORT                        R1 K1 [require]
       14 GETIMPORT                        R2 K3 [script]
       16 GETTABLEKS                       R2 R2 K4 ["Parent"]
       18 GETTABLEKS                       R2 R2 K6 ["Colors"]
       20 CALL                             R1 1 1
       21 DUPCLOSURE                       R2 K7 [PROTO_0]
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R1
       24 RETURN                           R2 1
