MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["PlaceAnnotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Styling"]
       16 GETTABLEKS                       R2 R2 K9 ["createStyleRule"]
       18 MOVE                             R3 R2
       19 LOADK                            R4 K10 [".Component-AnnotationListView"]
       20 NEWTABLE                         R5 0 0
       22 NEWTABLE                         R6 0 5
       24 MOVE                             R7 R2
       25 LOADK                            R8 K11 ["::UISizeConstraint"]
       26 DUPTABLE                         R9 K13 [{"MinSize"}]
       27 GETIMPORT                        R10 K16 [Vector2.new]
       29 LOADN                            R11 200
       30 LOADN                            R12 0
       31 CALL                             R10 2 1
       32 SETTABLEKS                       R10 R9 K12 ["MinSize"]
       34 CALL                             R7 2 1
       35 MOVE                             R8 R2
       36 LOADK                            R9 K17 ["> #Header"]
       37 DUPTABLE                         R10 K22 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
       38 GETIMPORT                        R11 K25 [UDim2.fromScale]
       40 LOADN                            R12 1
       41 LOADN                            R13 0
       42 CALL                             R11 2 1
       43 SETTABLEKS                       R11 R10 K18 ["Size"]
       45 GETIMPORT                        R11 K28 [Enum.AutomaticSize.Y]
       47 SETTABLEKS                       R11 R10 K19 ["AutomaticSize"]
       49 NEWTABLE                         R11 0 2
       51 MOVE                             R12 R2
       52 LOADK                            R13 K29 ["::UIPadding"]
       53 DUPTABLE                         R14 K34 [{"PaddingTop", "PaddingLeft", "PaddingRight", "PaddingBottom"}]
       54 GETIMPORT                        R15 K36 [UDim.new]
       56 LOADN                            R16 0
       57 LOADN                            R17 16
       58 CALL                             R15 2 1
       59 SETTABLEKS                       R15 R14 K30 ["PaddingTop"]
       61 GETIMPORT                        R15 K36 [UDim.new]
       63 LOADN                            R16 0
       64 LOADN                            R17 8
       65 CALL                             R15 2 1
       66 SETTABLEKS                       R15 R14 K31 ["PaddingLeft"]
       68 GETIMPORT                        R15 K36 [UDim.new]
       70 LOADN                            R16 0
       71 LOADN                            R17 8
       72 CALL                             R15 2 1
       73 SETTABLEKS                       R15 R14 K32 ["PaddingRight"]
       75 GETIMPORT                        R15 K36 [UDim.new]
       77 LOADN                            R16 0
       78 LOADN                            R17 16
       79 CALL                             R15 2 1
       80 SETTABLEKS                       R15 R14 K33 ["PaddingBottom"]
       82 CALL                             R12 2 1
       83 MOVE                             R13 R2
       84 LOADK                            R14 K37 ["> #ButtonGroup"]
       85 DUPTABLE                         R15 K40 [{["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["AutomaticSize"]}]
       86 GETIMPORT                        R16 K25 [UDim2.fromScale]
       88 LOADN                            R17 1
       89 LOADK                            R18 K41 [0.5]
       90 CALL                             R16 2 1
       91 SETTABLEKS                       R16 R15 K38 ["Position"]
       93 GETIMPORT                        R16 K16 [Vector2.new]
       95 LOADN                            R17 1
       96 LOADK                            R18 K41 [0.5]
       97 CALL                             R16 2 1
       98 SETTABLEKS                       R16 R15 K39 ["AnchorPoint"]
      100 GETIMPORT                        R16 K43 [Enum.AutomaticSize.XY]
      102 SETTABLEKS                       R16 R15 K19 ["AutomaticSize"]
      104 NEWTABLE                         R16 0 2
      106 MOVE                             R17 R2
      107 LOADK                            R18 K44 ["> #AddButton"]
      108 DUPTABLE                         R19 K50 [{["Size"], ["Position"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = "$Shift200Transparency", ["BackgroundColor3"] = "$Shift200Color"}]
      109 GETIMPORT                        R20 K52 [UDim2.fromOffset]
      111 LOADN                            R21 20
      112 LOADN                            R22 20
      113 CALL                             R20 2 1
      114 SETTABLEKS                       R20 R19 K18 ["Size"]
      116 GETIMPORT                        R20 K52 [UDim2.fromOffset]
      118 LOADN                            R21 20
      119 LOADN                            R22 0
      120 CALL                             R20 2 1
      121 SETTABLEKS                       R20 R19 K38 ["Position"]
      123 NEWTABLE                         R20 0 4
      125 MOVE                             R21 R2
      126 LOADK                            R22 K29 ["::UIPadding"]
      127 DUPTABLE                         R23 K34 [{"PaddingTop", "PaddingLeft", "PaddingRight", "PaddingBottom"}]
      128 GETIMPORT                        R24 K36 [UDim.new]
      130 LOADN                            R25 0
      131 LOADN                            R26 2
      132 CALL                             R24 2 1
      133 SETTABLEKS                       R24 R23 K30 ["PaddingTop"]
      135 GETIMPORT                        R24 K36 [UDim.new]
      137 LOADN                            R25 0
      138 LOADN                            R26 2
      139 CALL                             R24 2 1
      140 SETTABLEKS                       R24 R23 K31 ["PaddingLeft"]
      142 GETIMPORT                        R24 K36 [UDim.new]
      144 LOADN                            R25 0
      145 LOADN                            R26 2
      146 CALL                             R24 2 1
      147 SETTABLEKS                       R24 R23 K32 ["PaddingRight"]
      149 GETIMPORT                        R24 K36 [UDim.new]
      151 LOADN                            R25 0
      152 LOADN                            R26 2
      153 CALL                             R24 2 1
      154 SETTABLEKS                       R24 R23 K33 ["PaddingBottom"]
      156 CALL                             R21 2 1
      157 MOVE                             R22 R2
      158 LOADK                            R23 K53 ["::UICorner"]
      159 DUPTABLE                         R24 K55 [{"CornerRadius"}]
      160 GETIMPORT                        R25 K36 [UDim.new]
      162 LOADN                            R26 0
      163 LOADN                            R27 4
      164 CALL                             R25 2 1
      165 SETTABLEKS                       R25 R24 K54 ["CornerRadius"]
      167 CALL                             R22 2 1
      168 MOVE                             R23 R2
      169 LOADK                            R24 K56 [":hover"]
      170 DUPTABLE                         R25 K58 [{["BackgroundColor3"] = "$Shift200Color", ["BackgroundTransparency"] = "$Shift100Transparency"}]
      171 CALL                             R23 2 1
      172 MOVE                             R24 R2
      173 LOADK                            R25 K59 [":press"]
      174 DUPTABLE                         R26 K60 [{["BackgroundColor3"] = "$Shift200Color", ["BackgroundTransparency"] = "$Shift200Transparency"}]
      175 CALL                             R24 2 -1
      176 SETLIST                          R20 R21 -1 [1]
      178 CALL                             R17 3 1
      179 MOVE                             R18 R2
      180 LOADK                            R19 K61 ["> #SettingsWrapper"]
      181 DUPTABLE                         R20 K62 [{["Size"], ["Position"], ["BackgroundTransparency"] = "$Shift200Transparency", ["BorderSizePixel"] = 0, ["BackgroundColor3"] = "$Shift200Color"}]
      182 GETIMPORT                        R21 K52 [UDim2.fromOffset]
      184 LOADN                            R22 20
      185 LOADN                            R23 20
      186 CALL                             R21 2 1
      187 SETTABLEKS                       R21 R20 K18 ["Size"]
      189 GETIMPORT                        R21 K52 [UDim2.fromOffset]
      191 LOADN                            R22 46
      192 LOADN                            R23 0
      193 CALL                             R21 2 1
      194 SETTABLEKS                       R21 R20 K38 ["Position"]
      196 NEWTABLE                         R21 0 4
      198 MOVE                             R22 R2
      199 LOADK                            R23 K53 ["::UICorner"]
      200 DUPTABLE                         R24 K55 [{"CornerRadius"}]
      201 GETIMPORT                        R25 K36 [UDim.new]
      203 LOADN                            R26 0
      204 LOADN                            R27 4
      205 CALL                             R25 2 1
      206 SETTABLEKS                       R25 R24 K54 ["CornerRadius"]
      208 CALL                             R22 2 1
      209 MOVE                             R23 R2
      210 LOADK                            R24 K63 ["> .Dropdown"]
      211 DUPTABLE                         R25 K64 [{["BackgroundTransparency"] = 1, ["AnchorPoint"], ["Position"]}]
      212 GETIMPORT                        R26 K16 [Vector2.new]
      214 LOADK                            R27 K41 [0.5]
      215 LOADK                            R28 K41 [0.5]
      216 CALL                             R26 2 1
      217 SETTABLEKS                       R26 R25 K39 ["AnchorPoint"]
      219 GETIMPORT                        R26 K65 [UDim2.new]
      221 LOADK                            R27 K41 [0.5]
      222 LOADK                            R28 K66 [-0.5]
      223 LOADK                            R29 K41 [0.5]
      224 LOADN                            R30 0
      225 CALL                             R26 4 1
      226 SETTABLEKS                       R26 R25 K38 ["Position"]
      228 CALL                             R23 2 1
      229 MOVE                             R24 R2
      230 LOADK                            R25 K56 [":hover"]
      231 DUPTABLE                         R26 K58 [{["BackgroundColor3"] = "$Shift200Color", ["BackgroundTransparency"] = "$Shift100Transparency"}]
      232 CALL                             R24 2 1
      233 MOVE                             R25 R2
      234 LOADK                            R26 K59 [":press"]
      235 DUPTABLE                         R27 K60 [{["BackgroundColor3"] = "$Shift200Color", ["BackgroundTransparency"] = "$Shift200Transparency"}]
      236 CALL                             R25 2 -1
      237 SETLIST                          R21 R22 -1 [1]
      239 CALL                             R18 3 -1
      240 SETLIST                          R16 R17 -1 [1]
      242 CALL                             R13 3 -1
      243 SETLIST                          R11 R12 -1 [1]
      245 CALL                             R8 3 1
      246 MOVE                             R9 R2
      247 LOADK                            R10 K67 ["> #AnnotationList"]
      248 DUPTABLE                         R11 K68 [{["BackgroundTransparency"] = 1, ["Size"]}]
      249 GETIMPORT                        R12 K25 [UDim2.fromScale]
      251 LOADN                            R13 1
      252 LOADN                            R14 0
      253 CALL                             R12 2 1
      254 SETTABLEKS                       R12 R11 K18 ["Size"]
      256 NEWTABLE                         R12 0 2
      258 MOVE                             R13 R2
      259 LOADK                            R14 K69 ["::UIFlexItem"]
      260 DUPTABLE                         R15 K71 [{"FlexMode"}]
      261 GETIMPORT                        R16 K74 [Enum.UIFlexMode.Grow]
      263 SETTABLEKS                       R16 R15 K70 ["FlexMode"]
      265 CALL                             R13 2 1
      266 MOVE                             R14 R2
      267 LOADK                            R15 K75 [">> ScrollingFrame"]
      268 DUPTABLE                         R16 K80 [{["ScrollBarThickness"] = 8, ["ScrollBarImageColor3"] = "$BackgroundDefault"}]
      269 CALL                             R14 2 -1
      270 SETLIST                          R12 R13 -1 [1]
      272 CALL                             R9 3 1
      273 MOVE                             R10 R2
      274 LOADK                            R11 K81 [">> #EmptyState"]
      275 DUPTABLE                         R12 K82 [{"Size"}]
      276 GETIMPORT                        R13 K25 [UDim2.fromScale]
      278 LOADN                            R14 1
      279 LOADN                            R15 0
      280 CALL                             R13 2 1
      281 SETTABLEKS                       R13 R12 K18 ["Size"]
      283 NEWTABLE                         R13 0 5
      285 MOVE                             R14 R2
      286 LOADK                            R15 K69 ["::UIFlexItem"]
      287 DUPTABLE                         R16 K71 [{"FlexMode"}]
      288 GETIMPORT                        R17 K74 [Enum.UIFlexMode.Grow]
      290 SETTABLEKS                       R17 R16 K70 ["FlexMode"]
      292 CALL                             R14 2 1
      293 MOVE                             R15 R2
      294 LOADK                            R16 K83 ["> #AnnotationIcon"]
      295 DUPTABLE                         R17 K88 [{["Image"] = "$AnnotationLarge", ["ImageTransparency"] = 0.4, ["Size"]}]
      296 GETIMPORT                        R18 K52 [UDim2.fromOffset]
      298 LOADN                            R19 40
      299 LOADN                            R20 40
      300 CALL                             R18 2 1
      301 SETTABLEKS                       R18 R17 K18 ["Size"]
      303 CALL                             R15 2 1
      304 MOVE                             R16 R2
      305 LOADK                            R17 K89 ["> #NoCommentsYet"]
      306 DUPTABLE                         R18 K92 [{["Font"] = "$FontBold", ["Size"]}]
      307 GETIMPORT                        R19 K65 [UDim2.new]
      309 LOADN                            R20 1
      310 LOADN                            R21 -40
      311 LOADN                            R22 0
      312 LOADN                            R23 0
      313 CALL                             R19 4 1
      314 SETTABLEKS                       R19 R18 K18 ["Size"]
      316 CALL                             R16 2 1
      317 MOVE                             R17 R2
      318 LOADK                            R18 K93 ["> #ToAdd"]
      319 DUPTABLE                         R19 K99 [{["TextTransparency"] = 0.4, ["TextSize"] = "$FontSizeS", ["TextWrapped"] = True, ["AutomaticSize"], ["Size"]}]
      320 GETIMPORT                        R20 K28 [Enum.AutomaticSize.Y]
      322 SETTABLEKS                       R20 R19 K19 ["AutomaticSize"]
      324 GETIMPORT                        R20 K65 [UDim2.new]
      326 LOADN                            R21 1
      327 LOADN                            R22 -40
      328 LOADN                            R23 0
      329 LOADN                            R24 0
      330 CALL                             R20 4 1
      331 SETTABLEKS                       R20 R19 K18 ["Size"]
      333 CALL                             R17 2 1
      334 MOVE                             R18 R2
      335 LOADK                            R19 K100 ["> TextButton"]
      336 DUPTABLE                         R20 K105 [{["TextColor3"] = "$SemanticColorContentStaticLight", ["TextSize"] = "$FontSizeM", ["Font"] = "$FontBold", ["AutomaticSize"], ["BackgroundColor3"] = "$EmptyStateButtonFill"}]
      337 GETIMPORT                        R21 K43 [Enum.AutomaticSize.XY]
      339 SETTABLEKS                       R21 R20 K19 ["AutomaticSize"]
      341 NEWTABLE                         R21 0 4
      343 MOVE                             R22 R2
      344 LOADK                            R23 K53 ["::UICorner"]
      345 DUPTABLE                         R24 K55 [{"CornerRadius"}]
      346 GETIMPORT                        R25 K36 [UDim.new]
      348 LOADK                            R26 K106 [0.3]
      349 LOADN                            R27 0
      350 CALL                             R25 2 1
      351 SETTABLEKS                       R25 R24 K54 ["CornerRadius"]
      353 CALL                             R22 2 1
      354 MOVE                             R23 R2
      355 LOADK                            R24 K56 [":hover"]
      356 DUPTABLE                         R25 K108 [{["BackgroundColor3"] = "$EmptyStateButtonHovered"}]
      357 CALL                             R23 2 1
      358 MOVE                             R24 R2
      359 LOADK                            R25 K59 [":press"]
      360 DUPTABLE                         R26 K110 [{["BackgroundColor3"] = "$EmptyStateButtonSelected"}]
      361 CALL                             R24 2 1
      362 MOVE                             R25 R2
      363 LOADK                            R26 K29 ["::UIPadding"]
      364 DUPTABLE                         R27 K34 [{"PaddingTop", "PaddingLeft", "PaddingRight", "PaddingBottom"}]
      365 GETIMPORT                        R28 K36 [UDim.new]
      367 LOADN                            R29 0
      368 LOADN                            R30 4
      369 CALL                             R28 2 1
      370 SETTABLEKS                       R28 R27 K30 ["PaddingTop"]
      372 GETIMPORT                        R28 K36 [UDim.new]
      374 LOADN                            R29 0
      375 LOADN                            R30 10
      376 CALL                             R28 2 1
      377 SETTABLEKS                       R28 R27 K31 ["PaddingLeft"]
      379 GETIMPORT                        R28 K36 [UDim.new]
      381 LOADN                            R29 0
      382 LOADN                            R30 10
      383 CALL                             R28 2 1
      384 SETTABLEKS                       R28 R27 K32 ["PaddingRight"]
      386 GETIMPORT                        R28 K36 [UDim.new]
      388 LOADN                            R29 0
      389 LOADN                            R30 4
      390 CALL                             R28 2 1
      391 SETTABLEKS                       R28 R27 K33 ["PaddingBottom"]
      393 CALL                             R25 2 -1
      394 SETLIST                          R21 R22 -1 [1]
      396 CALL                             R18 3 -1
      397 SETLIST                          R13 R14 -1 [1]
      399 CALL                             R10 3 1
      400 MOVE                             R11 R2
      401 LOADK                            R12 K111 ["> #ErrorWrapper >> #ErrorAlert"]
      402 DUPTABLE                         R13 K113 [{["BackgroundColor3"] = "$BackgroundPaper"}]
      403 NEWTABLE                         R14 0 1
      405 MOVE                             R15 R2
      406 LOADK                            R16 K114 [">> TextButton"]
      407 DUPTABLE                         R17 K115 [{["AutomaticSize"], ["BackgroundColor3"] = "$EmptyStateButtonFill", ["TextColor3"] = "$SemanticColorContentStaticLight", ["TextSize"] = "$FontSizeS", ["Font"] = "$FontBold", ["BackgroundTransparency"] = 0}]
      408 GETIMPORT                        R18 K43 [Enum.AutomaticSize.XY]
      410 SETTABLEKS                       R18 R17 K19 ["AutomaticSize"]
      412 NEWTABLE                         R18 0 4
      414 MOVE                             R19 R2
      415 LOADK                            R20 K53 ["::UICorner"]
      416 DUPTABLE                         R21 K55 [{"CornerRadius"}]
      417 GETIMPORT                        R22 K36 [UDim.new]
      419 LOADN                            R23 0
      420 LOADN                            R24 4
      421 CALL                             R22 2 1
      422 SETTABLEKS                       R22 R21 K54 ["CornerRadius"]
      424 CALL                             R19 2 1
      425 MOVE                             R20 R2
      426 LOADK                            R21 K29 ["::UIPadding"]
      427 DUPTABLE                         R22 K34 [{"PaddingTop", "PaddingLeft", "PaddingRight", "PaddingBottom"}]
      428 GETIMPORT                        R23 K36 [UDim.new]
      430 LOADN                            R24 0
      431 LOADN                            R25 4
      432 CALL                             R23 2 1
      433 SETTABLEKS                       R23 R22 K30 ["PaddingTop"]
      435 GETIMPORT                        R23 K36 [UDim.new]
      437 LOADN                            R24 0
      438 LOADN                            R25 10
      439 CALL                             R23 2 1
      440 SETTABLEKS                       R23 R22 K31 ["PaddingLeft"]
      442 GETIMPORT                        R23 K36 [UDim.new]
      444 LOADN                            R24 0
      445 LOADN                            R25 10
      446 CALL                             R23 2 1
      447 SETTABLEKS                       R23 R22 K32 ["PaddingRight"]
      449 GETIMPORT                        R23 K36 [UDim.new]
      451 LOADN                            R24 0
      452 LOADN                            R25 4
      453 CALL                             R23 2 1
      454 SETTABLEKS                       R23 R22 K33 ["PaddingBottom"]
      456 CALL                             R20 2 1
      457 MOVE                             R21 R2
      458 LOADK                            R22 K56 [":hover"]
      459 DUPTABLE                         R23 K108 [{["BackgroundColor3"] = "$EmptyStateButtonHovered"}]
      460 CALL                             R21 2 1
      461 MOVE                             R22 R2
      462 LOADK                            R23 K59 [":press"]
      463 DUPTABLE                         R24 K110 [{["BackgroundColor3"] = "$EmptyStateButtonSelected"}]
      464 CALL                             R22 2 -1
      465 SETLIST                          R18 R19 -1 [1]
      467 CALL                             R15 3 -1
      468 SETLIST                          R14 R15 -1 [1]
      470 CALL                             R11 3 -1
      471 SETLIST                          R6 R7 -1 [1]
      473 CALL                             R3 3 -1
      474 RETURN                           R3 -1
