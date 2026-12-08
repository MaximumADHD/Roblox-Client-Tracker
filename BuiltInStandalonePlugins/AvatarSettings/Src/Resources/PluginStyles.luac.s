MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Styling"]
       16 GETTABLEKS                       R2 R2 K9 ["createStyleRule"]
       18 GETTABLEKS                       R3 R1 K8 ["Styling"]
       20 GETTABLEKS                       R3 R3 K10 ["createStyleSheet"]
       22 GETIMPORT                        R4 K5 [require]
       24 GETTABLEKS                       R5 R0 K11 ["Src"]
       26 GETTABLEKS                       R5 R5 K12 ["Flags"]
       28 GETTABLEKS                       R5 R5 K13 ["getFFlagAvatarSettingsRemoveMouseDownNavbarColor"]
       30 CALL                             R4 1 1
       31 NEWTABLE                         R5 0 43
       33 MOVE                             R6 R2
       34 LOADK                            R7 K14 [".Component-CategoryList"]
       35 DUPTABLE                         R8 K21 [{["Size"], ["BackgroundColor3"] = "$BackgroundPaper", ["BackgroundTransparency"] = 0, ["AutomaticSize"]}]
       36 GETIMPORT                        R9 K24 [UDim2.fromScale]
       38 LOADN                            R10 0
       39 LOADN                            R11 1
       40 CALL                             R9 2 1
       41 SETTABLEKS                       R9 R8 K15 ["Size"]
       43 GETIMPORT                        R9 K27 [Enum.AutomaticSize.X]
       45 SETTABLEKS                       R9 R8 K20 ["AutomaticSize"]
       47 CALL                             R6 2 1
       48 MOVE                             R7 R2
       49 LOADK                            R8 K28 [".Component-CategoryListItem"]
       50 NEWTABLE                         R9 0 0
       52 NEWTABLE                         R10 0 1
       54 MOVE                             R11 R2
       55 LOADK                            R12 K29 [">> TextButton"]
       56 DUPTABLE                         R13 K33 [{["TextXAlignment"], ["AutomaticSize"], ["BorderSizePixel"] = 0, ["AutoButtonColor"]}]
       57 GETIMPORT                        R14 K35 [Enum.TextXAlignment.Left]
       59 SETTABLEKS                       R14 R13 K30 ["TextXAlignment"]
       61 GETIMPORT                        R14 K27 [Enum.AutomaticSize.X]
       63 SETTABLEKS                       R14 R13 K20 ["AutomaticSize"]
       65 MOVE                             R15 R4
       66 CALL                             R15 0 1
       67 JUMPIFNOT                        R15 ; [+2]
       68 LOADB                            R14 0
       69 JUMP                             ; [+1]
       70 LOADB                            R14 1
       71 SETTABLEKS                       R14 R13 K32 ["AutoButtonColor"]
       73 NEWTABLE                         R14 0 4
       75 MOVE                             R15 R2
       76 LOADK                            R16 K36 [":hover"]
       77 DUPTABLE                         R17 K38 [{"BackgroundColor3", "TextColor3"}]
       78 MOVE                             R19 R4
       79 CALL                             R19 0 1
       80 JUMPIFNOT                        R19 ; [+2]
       81 LOADNIL                          R18
       82 JUMP                             ; [+1]
       83 LOADK                            R18 K39 ["$ActionSelected"]
       84 SETTABLEKS                       R18 R17 K16 ["BackgroundColor3"]
       86 MOVE                             R19 R4
       87 CALL                             R19 0 1
       88 JUMPIFNOT                        R19 ; [+2]
       89 LOADNIL                          R18
       90 JUMP                             ; [+1]
       91 LOADK                            R18 K40 ["$CategoryListTextContrast"]
       92 SETTABLEKS                       R18 R17 K37 ["TextColor3"]
       94 CALL                             R15 2 1
       95 MOVE                             R16 R2
       96 LOADK                            R17 K41 [":press"]
       97 DUPTABLE                         R18 K38 [{"BackgroundColor3", "TextColor3"}]
       98 MOVE                             R20 R4
       99 CALL                             R20 0 1
      100 JUMPIFNOT                        R20 ; [+2]
      101 LOADNIL                          R19
      102 JUMP                             ; [+1]
      103 LOADK                            R19 K39 ["$ActionSelected"]
      104 SETTABLEKS                       R19 R18 K16 ["BackgroundColor3"]
      106 MOVE                             R20 R4
      107 CALL                             R20 0 1
      108 JUMPIFNOT                        R20 ; [+2]
      109 LOADNIL                          R19
      110 JUMP                             ; [+1]
      111 LOADK                            R19 K40 ["$CategoryListTextContrast"]
      112 SETTABLEKS                       R19 R18 K37 ["TextColor3"]
      114 CALL                             R16 2 1
      115 MOVE                             R17 R2
      116 LOADK                            R18 K42 [".Selected"]
      117 DUPTABLE                         R19 K43 [{["BackgroundColor3"] = "$ActionSelected", ["TextColor3"] = "$CategoryListTextContrast"}]
      118 CALL                             R17 2 1
      119 MOVE                             R18 R2
      120 LOADK                            R19 K44 [".Unselected"]
      121 DUPTABLE                         R20 K46 [{["BackgroundColor3"] = "$BackgroundPaper", ["TextColor3"] = "$TextSecondary"}]
      122 CALL                             R18 2 -1
      123 SETLIST                          R14 R15 -1 [1]
      125 CALL                             R11 3 -1
      126 SETLIST                          R10 R11 -1 [1]
      128 CALL                             R7 3 1
      129 MOVE                             R8 R2
      130 LOADK                            R9 K47 [".GeneralCategoryImage"]
      131 DUPTABLE                         R10 K50 [{["Image"] = "$GeneralCategoryImage"}]
      132 CALL                             R8 2 1
      133 MOVE                             R9 R2
      134 LOADK                            R10 K51 [".BodyCategoryImage"]
      135 DUPTABLE                         R11 K53 [{["Image"] = "$BodyCategoryImage"}]
      136 CALL                             R9 2 1
      137 MOVE                             R10 R2
      138 LOADK                            R11 K54 [".MovementCategoryImage"]
      139 DUPTABLE                         R12 K56 [{["Image"] = "$MovementCategoryImage"}]
      140 CALL                             R10 2 1
      141 MOVE                             R11 R2
      142 LOADK                            R12 K57 [".AccessoriesCategoryImage"]
      143 DUPTABLE                         R13 K59 [{["Image"] = "$AccessoriesCategoryImage"}]
      144 CALL                             R11 2 1
      145 MOVE                             R12 R2
      146 LOADK                            R13 K60 [".ClothingCategoryImage"]
      147 DUPTABLE                         R14 K62 [{["Image"] = "$ClothingCategoryImage"}]
      148 CALL                             R12 2 1
      149 MOVE                             R13 R2
      150 LOADK                            R14 K63 [".ToggleSidebarExpandImage"]
      151 NEWTABLE                         R15 0 0
      153 NEWTABLE                         R16 0 2
      155 MOVE                             R17 R2
      156 LOADK                            R18 K64 [".Expanded"]
      157 DUPTABLE                         R19 K66 [{["Image"] = "$CollapseSidebarImage"}]
      158 CALL                             R17 2 1
      159 MOVE                             R18 R2
      160 LOADK                            R19 K67 [".Collapsed"]
      161 DUPTABLE                         R20 K69 [{["Image"] = "$ExpandSidebarImage"}]
      162 CALL                             R18 2 -1
      163 SETLIST                          R16 R17 -1 [1]
      165 CALL                             R13 3 1
      166 MOVE                             R14 R2
      167 LOADK                            R15 K70 [".Component-NavigationBar"]
      168 DUPTABLE                         R16 K74 [{["Size"], ["BackgroundColor3"] = "$ForegroundContrast", ["BackgroundTransparency"] = 0, ["BorderColor3"] = "$Divider"}]
      169 GETIMPORT                        R17 K76 [UDim2.new]
      171 LOADN                            R18 1
      172 LOADN                            R19 0
      173 LOADN                            R20 0
      174 LOADN                            R21 44
      175 CALL                             R17 4 1
      176 SETTABLEKS                       R17 R16 K15 ["Size"]
      178 NEWTABLE                         R17 0 2
      180 MOVE                             R18 R2
      181 LOADK                            R19 K77 ["::UIPadding"]
      182 DUPTABLE                         R20 K80 [{"PaddingTop", "PaddingBottom"}]
      183 GETIMPORT                        R21 K82 [UDim.new]
      185 LOADN                            R22 0
      186 LOADN                            R23 8
      187 CALL                             R21 2 1
      188 SETTABLEKS                       R21 R20 K78 ["PaddingTop"]
      190 GETIMPORT                        R21 K82 [UDim.new]
      192 LOADN                            R22 0
      193 LOADN                            R23 8
      194 CALL                             R21 2 1
      195 SETTABLEKS                       R21 R20 K79 ["PaddingBottom"]
      197 CALL                             R18 2 1
      198 MOVE                             R19 R2
      199 LOADK                            R20 K83 ["::UISizeConstraint"]
      200 DUPTABLE                         R21 K85 [{"MinSize"}]
      201 GETIMPORT                        R22 K87 [Vector2.new]
      203 LOADN                            R23 395
      204 LOADN                            R24 0
      205 CALL                             R22 2 1
      206 SETTABLEKS                       R22 R21 K84 ["MinSize"]
      208 CALL                             R19 2 -1
      209 SETLIST                          R17 R18 -1 [1]
      211 CALL                             R14 3 1
      212 MOVE                             R15 R2
      213 LOADK                            R16 K88 [".AvatarTypeDropdownItem"]
      214 DUPTABLE                         R17 K90 [{["Size"], ["BackgroundColor3"] = "$ForegroundMain", ["AutomaticSize"]}]
      215 GETIMPORT                        R18 K92 [UDim2.fromOffset]
      217 LOADN                            R19 200
      218 LOADN                            R20 66
      219 CALL                             R18 2 1
      220 SETTABLEKS                       R18 R17 K15 ["Size"]
      222 GETIMPORT                        R18 K94 [Enum.AutomaticSize.XY]
      224 SETTABLEKS                       R18 R17 K20 ["AutomaticSize"]
      226 NEWTABLE                         R18 0 2
      228 MOVE                             R19 R2
      229 LOADK                            R20 K95 ["::UIStroke"]
      230 DUPTABLE                         R21 K99 [{["Color"] = "$Divider", ["Thickness"] = 1}]
      231 CALL                             R19 2 1
      232 MOVE                             R20 R2
      233 LOADK                            R21 K36 [":hover"]
      234 DUPTABLE                         R22 K100 [{["BackgroundColor3"] = "$ForegroundContrast"}]
      235 CALL                             R20 2 -1
      236 SETLIST                          R18 R19 -1 [1]
      238 CALL                             R15 3 1
      239 MOVE                             R16 R2
      240 LOADK                            R17 K101 [".AvatarTypeDropdownToggleButton"]
      241 DUPTABLE                         R18 K103 [{["Image"] = "$AvatarTypeDropdownToggleImage", ["BackgroundTransparency"] = 1}]
      242 NEWTABLE                         R19 0 2
      244 MOVE                             R20 R2
      245 LOADK                            R21 K104 [".Enabled"]
      246 DUPTABLE                         R22 K106 [{["BackgroundColor3"] = "$ActionActivated", ["BackgroundTransparency"] = 0}]
      247 CALL                             R20 2 1
      248 MOVE                             R21 R2
      249 LOADK                            R22 K107 ["::UICorner"]
      250 DUPTABLE                         R23 K109 [{"CornerRadius"}]
      251 GETIMPORT                        R24 K82 [UDim.new]
      253 LOADN                            R25 0
      254 LOADN                            R26 3
      255 CALL                             R24 2 1
      256 SETTABLEKS                       R24 R23 K108 ["CornerRadius"]
      258 CALL                             R21 2 -1
      259 SETLIST                          R19 R20 -1 [1]
      261 CALL                             R16 3 1
      262 MOVE                             R17 R2
      263 LOADK                            R18 K110 [".DropdownItem"]
      264 DUPTABLE                         R19 K90 [{["Size"], ["BackgroundColor3"] = "$ForegroundMain", ["AutomaticSize"]}]
      265 GETIMPORT                        R20 K92 [UDim2.fromOffset]
      267 LOADN                            R21 200
      268 LOADN                            R22 66
      269 CALL                             R20 2 1
      270 SETTABLEKS                       R20 R19 K15 ["Size"]
      272 GETIMPORT                        R20 K94 [Enum.AutomaticSize.XY]
      274 SETTABLEKS                       R20 R19 K20 ["AutomaticSize"]
      276 NEWTABLE                         R20 0 1
      278 MOVE                             R21 R2
      279 LOADK                            R22 K36 [":hover"]
      280 DUPTABLE                         R23 K100 [{["BackgroundColor3"] = "$ForegroundContrast"}]
      281 CALL                             R21 2 -1
      282 SETLIST                          R20 R21 -1 [1]
      284 CALL                             R17 3 1
      285 MOVE                             R18 R2
      286 LOADK                            R19 K111 [".AvatarSettings-LeftTextPrimary"]
      287 DUPTABLE                         R20 K113 [{["TextColor3"] = "$TextPrimary", ["TextXAlignment"]}]
      288 GETIMPORT                        R21 K35 [Enum.TextXAlignment.Left]
      290 SETTABLEKS                       R21 R20 K30 ["TextXAlignment"]
      292 CALL                             R18 2 1
      293 MOVE                             R19 R2
      294 LOADK                            R20 K114 [".AvatarSettings-SettingsPage"]
      295 DUPTABLE                         R21 K90 [{["Size"], ["BackgroundColor3"] = "$ForegroundMain", ["AutomaticSize"]}]
      296 GETIMPORT                        R22 K24 [UDim2.fromScale]
      298 LOADN                            R23 1
      299 LOADN                            R24 0
      300 CALL                             R22 2 1
      301 SETTABLEKS                       R22 R21 K15 ["Size"]
      303 GETIMPORT                        R22 K94 [Enum.AutomaticSize.XY]
      305 SETTABLEKS                       R22 R21 K20 ["AutomaticSize"]
      307 NEWTABLE                         R22 0 1
      309 MOVE                             R23 R2
      310 LOADK                            R24 K115 ["::UIListLayout"]
      311 DUPTABLE                         R25 K117 [{"Padding"}]
      312 GETIMPORT                        R26 K82 [UDim.new]
      314 LOADN                            R27 0
      315 LOADN                            R28 1
      316 CALL                             R26 2 1
      317 SETTABLEKS                       R26 R25 K116 ["Padding"]
      319 CALL                             R23 2 -1
      320 SETLIST                          R22 R23 -1 [1]
      322 CALL                             R19 3 1
      323 MOVE                             R20 R2
      324 LOADK                            R21 K118 [".AvatarSettings-SettingsContent"]
      325 DUPTABLE                         R22 K119 [{["BackgroundColor3"] = "$ForegroundMain"}]
      326 NEWTABLE                         R23 0 1
      328 MOVE                             R24 R2
      329 LOADK                            R25 K77 ["::UIPadding"]
      330 DUPTABLE                         R26 K120 [{"PaddingTop"}]
      331 GETIMPORT                        R27 K82 [UDim.new]
      333 LOADN                            R28 0
      334 LOADN                            R29 1
      335 CALL                             R27 2 1
      336 SETTABLEKS                       R27 R26 K78 ["PaddingTop"]
      338 CALL                             R24 2 -1
      339 SETLIST                          R23 R24 -1 [1]
      341 CALL                             R20 3 1
      342 MOVE                             R21 R2
      343 LOADK                            R22 K121 [".Component-ExpandableSection"]
      344 DUPTABLE                         R23 K122 [{["BackgroundTransparency"] = 1, ["Size"], ["AutomaticSize"]}]
      345 GETIMPORT                        R24 K24 [UDim2.fromScale]
      347 LOADN                            R25 1
      348 LOADN                            R26 0
      349 CALL                             R24 2 1
      350 SETTABLEKS                       R24 R23 K15 ["Size"]
      352 GETIMPORT                        R24 K124 [Enum.AutomaticSize.Y]
      354 SETTABLEKS                       R24 R23 K20 ["AutomaticSize"]
      356 CALL                             R21 2 1
      357 SETLIST                          R5 R6 16 [1]
      359 MOVE                             R6 R2
      360 LOADK                            R7 K125 [".Component-ExpandableSection-Header"]
      361 DUPTABLE                         R8 K126 [{["BorderColor3"] = "$Divider", ["BackgroundColor3"] = "$ForegroundContrast", ["Size"], ["BackgroundTransparency"] = 0, ["BorderSizePixel"] = 1}]
      362 GETIMPORT                        R9 K76 [UDim2.new]
      364 LOADN                            R10 1
      365 LOADN                            R11 0
      366 LOADN                            R12 0
      367 LOADN                            R13 24
      368 CALL                             R9 4 1
      369 SETTABLEKS                       R9 R8 K15 ["Size"]
      371 NEWTABLE                         R9 0 2
      373 MOVE                             R10 R2
      374 LOADK                            R11 K77 ["::UIPadding"]
      375 DUPTABLE                         R12 K128 [{"PaddingLeft"}]
      376 GETIMPORT                        R13 K82 [UDim.new]
      378 LOADN                            R14 0
      379 LOADN                            R15 5
      380 CALL                             R13 2 1
      381 SETTABLEKS                       R13 R12 K127 ["PaddingLeft"]
      383 CALL                             R10 2 1
      384 MOVE                             R11 R2
      385 LOADK                            R12 K115 ["::UIListLayout"]
      386 DUPTABLE                         R13 K117 [{"Padding"}]
      387 GETIMPORT                        R14 K82 [UDim.new]
      389 LOADN                            R15 0
      390 LOADN                            R16 10
      391 CALL                             R14 2 1
      392 SETTABLEKS                       R14 R13 K116 ["Padding"]
      394 CALL                             R11 2 -1
      395 SETLIST                          R9 R10 -1 [1]
      397 CALL                             R6 3 1
      398 MOVE                             R7 R2
      399 LOADK                            R8 K129 [".Component-ExpandableSection-Content"]
      400 DUPTABLE                         R9 K131 [{"AutomaticSize", "Position", "Size"}]
      401 GETIMPORT                        R10 K94 [Enum.AutomaticSize.XY]
      403 SETTABLEKS                       R10 R9 K20 ["AutomaticSize"]
      405 GETIMPORT                        R10 K92 [UDim2.fromOffset]
      407 LOADN                            R11 0
      408 LOADN                            R12 24
      409 CALL                             R10 2 1
      410 SETTABLEKS                       R10 R9 K130 ["Position"]
      412 GETIMPORT                        R10 K24 [UDim2.fromScale]
      414 LOADN                            R11 1
      415 LOADN                            R12 0
      416 CALL                             R10 2 1
      417 SETTABLEKS                       R10 R9 K15 ["Size"]
      419 NEWTABLE                         R10 0 2
      421 MOVE                             R11 R2
      422 LOADK                            R12 K77 ["::UIPadding"]
      423 DUPTABLE                         R13 K132 [{"PaddingLeft", "PaddingTop", "PaddingBottom"}]
      424 GETIMPORT                        R14 K82 [UDim.new]
      426 LOADN                            R15 0
      427 LOADN                            R16 24
      428 CALL                             R14 2 1
      429 SETTABLEKS                       R14 R13 K127 ["PaddingLeft"]
      431 GETIMPORT                        R14 K82 [UDim.new]
      433 LOADN                            R15 0
      434 LOADN                            R16 16
      435 CALL                             R14 2 1
      436 SETTABLEKS                       R14 R13 K78 ["PaddingTop"]
      438 GETIMPORT                        R14 K82 [UDim.new]
      440 LOADN                            R15 0
      441 LOADN                            R16 16
      442 CALL                             R14 2 1
      443 SETTABLEKS                       R14 R13 K79 ["PaddingBottom"]
      445 CALL                             R11 2 1
      446 MOVE                             R12 R2
      447 LOADK                            R13 K115 ["::UIListLayout"]
      448 DUPTABLE                         R14 K117 [{"Padding"}]
      449 GETIMPORT                        R15 K82 [UDim.new]
      451 LOADN                            R16 0
      452 LOADN                            R17 8
      453 CALL                             R15 2 1
      454 SETTABLEKS                       R15 R14 K116 ["Padding"]
      456 CALL                             R12 2 -1
      457 SETLIST                          R10 R11 -1 [1]
      459 CALL                             R7 3 1
      460 MOVE                             R8 R2
      461 LOADK                            R9 K133 [".Component-ExpandableSection-Arrow"]
      462 DUPTABLE                         R10 K136 [{["Image"] = "$ArrowRightImage", ["ImageRectSize"], ["Size"]}]
      463 GETIMPORT                        R11 K87 [Vector2.new]
      465 LOADN                            R12 16
      466 LOADN                            R13 16
      467 CALL                             R11 2 1
      468 SETTABLEKS                       R11 R10 K135 ["ImageRectSize"]
      470 GETIMPORT                        R11 K92 [UDim2.fromOffset]
      472 LOADN                            R12 16
      473 LOADN                            R13 16
      474 CALL                             R11 2 1
      475 SETTABLEKS                       R11 R10 K15 ["Size"]
      477 NEWTABLE                         R11 0 2
      479 MOVE                             R12 R2
      480 LOADK                            R13 K64 [".Expanded"]
      481 DUPTABLE                         R14 K138 [{["Image"] = "$ArrowDownImage"}]
      482 CALL                             R12 2 1
      483 MOVE                             R13 R2
      484 LOADK                            R14 K139 [".Invisible"]
      485 DUPTABLE                         R15 K141 [{["BackgroundTransparency"] = 1, ["ImageTransparency"] = 1}]
      486 CALL                             R13 2 -1
      487 SETLIST                          R11 R12 -1 [1]
      489 CALL                             R8 3 1
      490 MOVE                             R9 R2
      491 LOADK                            R10 K142 [".Component-WarningIcon"]
      492 DUPTABLE                         R11 K145 [{["BackgroundTransparency"] = 1, ["Image"] = "$WarningLargeImage", ["Size"], ["SizeConstraint"]}]
      493 GETIMPORT                        R12 K24 [UDim2.fromScale]
      495 LOADK                            R13 K146 [0.8]
      496 LOADK                            R14 K146 [0.8]
      497 CALL                             R12 2 1
      498 SETTABLEKS                       R12 R11 K15 ["Size"]
      500 GETIMPORT                        R12 K148 [Enum.SizeConstraint.RelativeYY]
      502 SETTABLEKS                       R12 R11 K144 ["SizeConstraint"]
      504 NEWTABLE                         R12 0 2
      506 MOVE                             R13 R2
      507 LOADK                            R14 K149 [".AssetIdSelector"]
      508 DUPTABLE                         R15 K150 [{"Size"}]
      509 GETIMPORT                        R16 K92 [UDim2.fromOffset]
      511 LOADN                            R17 20
      512 LOADN                            R18 20
      513 CALL                             R16 2 1
      514 SETTABLEKS                       R16 R15 K15 ["Size"]
      516 CALL                             R13 2 1
      517 MOVE                             R14 R2
      518 LOADK                            R15 K151 [".ConsistentGameplayOff"]
      519 DUPTABLE                         R16 K150 [{"Size"}]
      520 GETIMPORT                        R17 K92 [UDim2.fromOffset]
      522 LOADN                            R18 16
      523 LOADN                            R19 16
      524 CALL                             R17 2 1
      525 SETTABLEKS                       R17 R16 K15 ["Size"]
      527 CALL                             R14 2 -1
      528 SETLIST                          R12 R13 -1 [1]
      530 CALL                             R9 3 1
      531 MOVE                             R10 R2
      532 LOADK                            R11 K152 [".Component-HoverTextBox"]
      533 DUPTABLE                         R12 K157 [{["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"], ["AutomaticSize"], ["BackgroundColor3"] = "$ActionEnabled"}]
      534 GETIMPORT                        R13 K159 [Enum.TextXAlignment.Center]
      536 SETTABLEKS                       R13 R12 K30 ["TextXAlignment"]
      538 GETIMPORT                        R13 K160 [Enum.TextYAlignment.Center]
      540 SETTABLEKS                       R13 R12 K155 ["TextYAlignment"]
      542 GETIMPORT                        R13 K94 [Enum.AutomaticSize.XY]
      544 SETTABLEKS                       R13 R12 K20 ["AutomaticSize"]
      546 NEWTABLE                         R13 0 2
      548 MOVE                             R14 R2
      549 LOADK                            R15 K107 ["::UICorner"]
      550 CALL                             R14 1 1
      551 MOVE                             R15 R2
      552 LOADK                            R16 K77 ["::UIPadding"]
      553 DUPTABLE                         R17 K162 [{"PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop"}]
      554 GETIMPORT                        R18 K82 [UDim.new]
      556 LOADN                            R19 0
      557 LOADN                            R20 4
      558 CALL                             R18 2 1
      559 SETTABLEKS                       R18 R17 K79 ["PaddingBottom"]
      561 GETIMPORT                        R18 K82 [UDim.new]
      563 LOADN                            R19 0
      564 LOADN                            R20 8
      565 CALL                             R18 2 1
      566 SETTABLEKS                       R18 R17 K127 ["PaddingLeft"]
      568 GETIMPORT                        R18 K82 [UDim.new]
      570 LOADN                            R19 0
      571 LOADN                            R20 8
      572 CALL                             R18 2 1
      573 SETTABLEKS                       R18 R17 K161 ["PaddingRight"]
      575 GETIMPORT                        R18 K82 [UDim.new]
      577 LOADN                            R19 0
      578 LOADN                            R20 4
      579 CALL                             R18 2 1
      580 SETTABLEKS                       R18 R17 K78 ["PaddingTop"]
      582 CALL                             R15 2 -1
      583 SETLIST                          R13 R14 -1 [1]
      585 CALL                             R10 3 1
      586 MOVE                             R11 R2
      587 LOADK                            R12 K163 [".GenericModeSelector-Subtext"]
      588 DUPTABLE                         R13 K166 [{["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True, ["AutomaticSize"], ["TextColor3"] = "$TextSecondary", ["TextSize"] = 18}]
      589 GETIMPORT                        R14 K35 [Enum.TextXAlignment.Left]
      591 SETTABLEKS                       R14 R13 K30 ["TextXAlignment"]
      593 GETIMPORT                        R14 K168 [Enum.TextYAlignment.Top]
      595 SETTABLEKS                       R14 R13 K155 ["TextYAlignment"]
      597 GETIMPORT                        R14 K124 [Enum.AutomaticSize.Y]
      599 SETTABLEKS                       R14 R13 K20 ["AutomaticSize"]
      601 CALL                             R11 2 1
      602 MOVE                             R12 R2
      603 LOADK                            R13 K169 [".AvatarSettings-DeathCollisionCheckbox >> TextLabel"]
      604 DUPTABLE                         R14 K170 [{["TextSize"] = 18}]
      605 CALL                             R12 2 1
      606 MOVE                             R13 R2
      607 LOADK                            R14 K171 [".AvatarSettings-ConsistentGameplayOffWarning"]
      608 DUPTABLE                         R15 K173 [{["TextSize"] = 16, ["TextColor3"] = "$TextSecondary", ["TextXAlignment"], ["TextWrapped"] = True, ["AutomaticSize"]}]
      609 GETIMPORT                        R16 K35 [Enum.TextXAlignment.Left]
      611 SETTABLEKS                       R16 R15 K30 ["TextXAlignment"]
      613 GETIMPORT                        R16 K94 [Enum.AutomaticSize.XY]
      615 SETTABLEKS                       R16 R15 K20 ["AutomaticSize"]
      617 CALL                             R13 2 1
      618 MOVE                             R14 R2
      619 LOADK                            R15 K174 [".AvatarSettings-DeathCollisionDescription"]
      620 DUPTABLE                         R16 K175 [{["TextSize"] = 16, ["TextColor3"] = "$TextSecondary", ["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True, ["AutomaticSize"]}]
      621 GETIMPORT                        R17 K35 [Enum.TextXAlignment.Left]
      623 SETTABLEKS                       R17 R16 K30 ["TextXAlignment"]
      625 GETIMPORT                        R17 K168 [Enum.TextYAlignment.Top]
      627 SETTABLEKS                       R17 R16 K155 ["TextYAlignment"]
      629 GETIMPORT                        R17 K124 [Enum.AutomaticSize.Y]
      631 SETTABLEKS                       R17 R16 K20 ["AutomaticSize"]
      633 NEWTABLE                         R17 0 1
      635 MOVE                             R18 R2
      636 LOADK                            R19 K77 ["::UIPadding"]
      637 DUPTABLE                         R20 K128 [{"PaddingLeft"}]
      638 GETIMPORT                        R21 K82 [UDim.new]
      640 LOADN                            R22 0
      641 LOADN                            R23 24
      642 CALL                             R21 2 1
      643 SETTABLEKS                       R21 R20 K127 ["PaddingLeft"]
      645 CALL                             R18 2 -1
      646 SETLIST                          R17 R18 -1 [1]
      648 CALL                             R14 3 1
      649 MOVE                             R15 R2
      650 LOADK                            R16 K176 [".RadioButtonContainer >> TextLabel #DescriptionTextLabel"]
      651 DUPTABLE                         R17 K177 [{["TextSize"] = 16, ["TextColor3"] = "$TextSecondary"}]
      652 CALL                             R15 2 1
      653 MOVE                             R16 R2
      654 LOADK                            R17 K178 [".PresetHoverTooltipDivider"]
      655 DUPTABLE                         R18 K179 [{["Size"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"] = "$TextPrimary"}]
      656 GETIMPORT                        R19 K76 [UDim2.new]
      658 LOADN                            R20 1
      659 LOADN                            R21 0
      660 LOADN                            R22 0
      661 LOADN                            R23 1
      662 CALL                             R19 4 1
      663 SETTABLEKS                       R19 R18 K15 ["Size"]
      665 CALL                             R16 2 1
      666 MOVE                             R17 R2
      667 LOADK                            R18 K180 [".Separator"]
      668 DUPTABLE                         R19 K182 [{["Size"], ["BackgroundTransparency"] = 0, ["BackgroundColor3"] = "$OtherDivider"}]
      669 GETIMPORT                        R20 K76 [UDim2.new]
      671 LOADN                            R21 1
      672 LOADN                            R22 0
      673 LOADN                            R23 0
      674 LOADN                            R24 1
      675 CALL                             R20 4 1
      676 SETTABLEKS                       R20 R19 K15 ["Size"]
      678 CALL                             R17 2 1
      679 MOVE                             R18 R2
      680 LOADK                            R19 K183 [".PresetHoverTooltip"]
      681 NEWTABLE                         R20 0 0
      683 NEWTABLE                         R21 0 2
      685 MOVE                             R22 R2
      686 LOADK                            R23 K184 [">> Frame #ContentPane"]
      687 DUPTABLE                         R24 K185 [{"AutomaticSize"}]
      688 GETIMPORT                        R25 K94 [Enum.AutomaticSize.XY]
      690 SETTABLEKS                       R25 R24 K20 ["AutomaticSize"]
      692 CALL                             R22 2 1
      693 MOVE                             R23 R2
      694 LOADK                            R24 K186 [">> ImageLabel #DropShadow"]
      695 DUPTABLE                         R25 K185 [{"AutomaticSize"}]
      696 GETIMPORT                        R26 K94 [Enum.AutomaticSize.XY]
      698 SETTABLEKS                       R26 R25 K20 ["AutomaticSize"]
      700 CALL                             R23 2 -1
      701 SETLIST                          R21 R22 -1 [1]
      703 CALL                             R18 3 1
      704 MOVE                             R19 R2
      705 LOADK                            R20 K187 [".PresetHoverTooltipCheckImage"]
      706 DUPTABLE                         R21 K189 [{["Image"] = "$PresetTooltipCheckImage"}]
      707 CALL                             R19 2 1
      708 MOVE                             R20 R2
      709 LOADK                            R21 K190 [".PresetHoverTooltipXImage"]
      710 DUPTABLE                         R22 K192 [{["Image"] = "$PresetTooltipXImage"}]
      711 CALL                             R20 2 1
      712 MOVE                             R21 R2
      713 LOADK                            R22 K193 [".GeneralSettingsGameplayDescriptionImage"]
      714 DUPTABLE                         R23 K195 [{["Image"] = "$PresetInfoImage"}]
      715 CALL                             R21 2 1
      716 SETLIST                          R5 R6 16 [17]
      718 MOVE                             R6 R2
      719 LOADK                            R7 K196 [".ColumnSpacing-Standard ::UIListLayout"]
      720 DUPTABLE                         R8 K117 [{"Padding"}]
      721 GETIMPORT                        R9 K82 [UDim.new]
      723 LOADN                            R10 0
      724 LOADN                            R11 8
      725 CALL                             R9 2 1
      726 SETTABLEKS                       R9 R8 K116 ["Padding"]
      728 CALL                             R6 2 1
      729 MOVE                             R7 R2
      730 LOADK                            R8 K197 [".VerticalFlex-Fill ::UIListLayout"]
      731 DUPTABLE                         R9 K199 [{"VerficalFlex"}]
      732 GETIMPORT                        R10 K202 [Enum.UIFlexAlignment.Fill]
      734 SETTABLEKS                       R10 R9 K198 ["VerficalFlex"]
      736 CALL                             R7 2 1
      737 MOVE                             R8 R2
      738 LOADK                            R9 K203 [".AvatarSettings-BodyOnlyDialog >> TextLabel #Heading"]
      739 DUPTABLE                         R10 K206 [{["Visible"] = False}]
      740 CALL                             R8 2 1
      741 MOVE                             R9 R2
      742 LOADK                            R10 K207 [".PublishBar"]
      743 DUPTABLE                         R11 K208 [{["BackgroundTransparency"] = 1}]
      744 NEWTABLE                         R12 0 3
      746 MOVE                             R13 R2
      747 LOADK                            R14 K95 ["::UIStroke"]
      748 DUPTABLE                         R15 K209 [{["Color"] = "$Divider"}]
      749 CALL                             R13 2 1
      750 MOVE                             R14 R2
      751 LOADK                            R15 K77 ["::UIPadding"]
      752 DUPTABLE                         R16 K210 [{"PaddingRight"}]
      753 GETIMPORT                        R17 K82 [UDim.new]
      755 LOADN                            R18 0
      756 LOADN                            R19 8
      757 CALL                             R17 2 1
      758 SETTABLEKS                       R17 R16 K161 ["PaddingRight"]
      760 CALL                             R14 2 1
      761 MOVE                             R15 R2
      762 LOADK                            R16 K115 ["::UIListLayout"]
      763 DUPTABLE                         R17 K117 [{"Padding"}]
      764 GETIMPORT                        R18 K82 [UDim.new]
      766 LOADN                            R19 0
      767 LOADN                            R20 8
      768 CALL                             R18 2 1
      769 SETTABLEKS                       R18 R17 K116 ["Padding"]
      771 CALL                             R15 2 -1
      772 SETLIST                          R12 R13 -1 [1]
      774 CALL                             R9 3 1
      775 MOVE                             R10 R2
      776 LOADK                            R11 K211 [".TitledComponentLabel"]
      777 DUPTABLE                         R12 K213 [{"FontFace"}]
      778 GETIMPORT                        R13 K215 [Font.new]
      780 LOADK                            R14 K216 ["rbxasset://fonts/families/SourceSansPro.json"]
      781 GETIMPORT                        R15 K219 [Enum.FontWeight.Regular]
      783 GETIMPORT                        R16 K222 [Enum.FontStyle.Normal]
      785 CALL                             R13 3 1
      786 SETTABLEKS                       R13 R12 K212 ["FontFace"]
      788 CALL                             R10 2 1
      789 MOVE                             R11 R2
      790 LOADK                            R12 K223 [".PresetImage"]
      791 NEWTABLE                         R13 0 0
      793 NEWTABLE                         R14 0 3
      795 MOVE                             R15 R2
      796 LOADK                            R16 K77 ["::UIPadding"]
      797 DUPTABLE                         R17 K80 [{"PaddingTop", "PaddingBottom"}]
      798 GETIMPORT                        R18 K82 [UDim.new]
      800 LOADN                            R19 0
      801 LOADN                            R20 8
      802 CALL                             R18 2 1
      803 SETTABLEKS                       R18 R17 K78 ["PaddingTop"]
      805 GETIMPORT                        R18 K82 [UDim.new]
      807 LOADN                            R19 0
      808 LOADN                            R20 8
      809 CALL                             R18 2 1
      810 SETTABLEKS                       R18 R17 K79 ["PaddingBottom"]
      812 CALL                             R15 2 1
      813 MOVE                             R16 R2
      814 LOADK                            R17 K224 [".PlayerChoice"]
      815 DUPTABLE                         R18 K226 [{["Image"] = "$PlayerChoicePresetImage"}]
      816 CALL                             R16 2 1
      817 MOVE                             R17 R2
      818 LOADK                            R18 K227 [".Consistent"]
      819 DUPTABLE                         R19 K229 [{["Image"] = "$ConsistentPresetImage"}]
      820 CALL                             R17 2 -1
      821 SETLIST                          R14 R15 -1 [1]
      823 CALL                             R11 3 1
      824 MOVE                             R12 R2
      825 LOADK                            R13 K230 [".HoverTooltipPresetImage"]
      826 NEWTABLE                         R14 0 0
      828 NEWTABLE                         R15 0 2
      830 MOVE                             R16 R2
      831 LOADK                            R17 K224 [".PlayerChoice"]
      832 DUPTABLE                         R18 K226 [{["Image"] = "$PlayerChoicePresetImage"}]
      833 CALL                             R16 2 1
      834 MOVE                             R17 R2
      835 LOADK                            R18 K227 [".Consistent"]
      836 DUPTABLE                         R19 K229 [{["Image"] = "$ConsistentPresetImage"}]
      837 CALL                             R17 2 -1
      838 SETLIST                          R15 R16 -1 [1]
      840 CALL                             R12 3 1
      841 MOVE                             R13 R2
      842 LOADK                            R14 K231 [".SaveToRobloxButton"]
      843 NEWTABLE                         R15 0 0
      845 NEWTABLE                         R16 0 1
      847 MOVE                             R17 R2
      848 LOADK                            R18 K232 [">> TextLabel"]
      849 DUPTABLE                         R19 K234 [{["TextSize"] = 20, ["FontFace"]}]
      850 GETIMPORT                        R20 K215 [Font.new]
      852 LOADK                            R21 K216 ["rbxasset://fonts/families/SourceSansPro.json"]
      853 GETIMPORT                        R22 K236 [Enum.FontWeight.Bold]
      855 GETIMPORT                        R23 K222 [Enum.FontStyle.Normal]
      857 CALL                             R20 3 1
      858 SETTABLEKS                       R20 R19 K212 ["FontFace"]
      860 NEWTABLE                         R20 0 1
      862 MOVE                             R21 R2
      863 LOADK                            R22 K237 ["UIPadding"]
      864 DUPTABLE                         R23 K80 [{"PaddingTop", "PaddingBottom"}]
      865 GETIMPORT                        R24 K82 [UDim.new]
      867 LOADN                            R25 0
      868 LOADN                            R26 4
      869 CALL                             R24 2 1
      870 SETTABLEKS                       R24 R23 K78 ["PaddingTop"]
      872 GETIMPORT                        R24 K82 [UDim.new]
      874 LOADN                            R25 0
      875 LOADN                            R26 4
      876 CALL                             R24 2 1
      877 SETTABLEKS                       R24 R23 K79 ["PaddingBottom"]
      879 CALL                             R21 2 -1
      880 SETLIST                          R20 R21 -1 [1]
      882 CALL                             R17 3 -1
      883 SETLIST                          R16 R17 -1 [1]
      885 CALL                             R13 3 1
      886 MOVE                             R14 R2
      887 LOADK                            R15 K238 ["TextLabel"]
      888 NEWTABLE                         R16 0 0
      890 NEWTABLE                         R17 0 1
      892 MOVE                             R18 R2
      893 LOADK                            R19 K239 [".Bold"]
      894 DUPTABLE                         R20 K213 [{"FontFace"}]
      895 GETIMPORT                        R21 K215 [Font.new]
      897 LOADK                            R22 K216 ["rbxasset://fonts/families/SourceSansPro.json"]
      898 GETIMPORT                        R23 K236 [Enum.FontWeight.Bold]
      900 GETIMPORT                        R24 K222 [Enum.FontStyle.Normal]
      902 CALL                             R21 3 1
      903 SETTABLEKS                       R21 R20 K212 ["FontFace"]
      905 CALL                             R18 2 -1
      906 SETLIST                          R17 R18 -1 [1]
      908 CALL                             R14 3 1
      909 MOVE                             R15 R2
      910 LOADK                            R16 K240 ["TextButton"]
      911 DUPTABLE                         R17 K241 [{["FontFace"], ["TextSize"] = 18}]
      912 GETIMPORT                        R18 K215 [Font.new]
      914 LOADK                            R19 K216 ["rbxasset://fonts/families/SourceSansPro.json"]
      915 GETIMPORT                        R20 K243 [Enum.FontWeight.Medium]
      917 GETIMPORT                        R21 K222 [Enum.FontStyle.Normal]
      919 CALL                             R18 3 1
      920 SETTABLEKS                       R18 R17 K212 ["FontFace"]
      922 CALL                             R15 2 1
      923 MOVE                             R16 R2
      924 LOADK                            R17 K244 ["UIListLayout"]
      925 DUPTABLE                         R18 K246 [{"SortOrder"}]
      926 GETIMPORT                        R19 K248 [Enum.SortOrder.LayoutOrder]
      928 SETTABLEKS                       R19 R18 K245 ["SortOrder"]
      930 CALL                             R16 2 -1
      931 SETLIST                          R5 R6 -1 [33]
      933 NEWTABLE                         R6 0 0
      935 MOVE                             R7 R3
      936 LOADK                            R8 K2 ["AvatarSettings"]
      937 MOVE                             R9 R5
      938 MOVE                             R10 R6
      939 CALL                             R7 3 -1
      940 RETURN                           R7 -1
