PROTO_0:
        0 NEWTABLE                         R0 0 19
        2 GETUPVAL                         R1 0
        3 LOADK                            R2 K0 ["Frame"]
        4 DUPTABLE                         R3 K5 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 0
        7 LOADK                            R3 K6 ["ImageLabel"]
        8 DUPTABLE                         R4 K7 [{["BackgroundTransparency"] = 1}]
        9 CALL                             R2 2 1
       10 GETUPVAL                         R3 0
       11 LOADK                            R4 K8 ["UIListLayout"]
       12 DUPTABLE                         R5 K10 [{"SortOrder"}]
       13 GETIMPORT                        R6 K13 [Enum.SortOrder.LayoutOrder]
       15 SETTABLEKS                       R6 R5 K9 ["SortOrder"]
       17 CALL                             R3 2 1
       18 GETUPVAL                         R4 0
       19 LOADK                            R5 K14 ["TextButton"]
       20 DUPTABLE                         R6 K20 [{["AutoButtonColor"] = False, ["BorderSizePixel"] = 0, ["Font"], ["Text"] = ""}]
       21 GETIMPORT                        R7 K22 [Enum.Font.SourceSans]
       23 SETTABLEKS                       R7 R6 K17 ["Font"]
       25 CALL                             R4 2 1
       26 GETUPVAL                         R5 0
       27 LOADK                            R6 K23 ["TextLabel"]
       28 DUPTABLE                         R7 K30 [{["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"] = "$TextPrimary", ["TextSize"] = 16, ["TextXAlignment"], ["TextYAlignment"]}]
       29 GETIMPORT                        R8 K22 [Enum.Font.SourceSans]
       31 SETTABLEKS                       R8 R7 K17 ["Font"]
       33 GETIMPORT                        R8 K32 [Enum.TextXAlignment.Left]
       35 SETTABLEKS                       R8 R7 K28 ["TextXAlignment"]
       37 GETIMPORT                        R8 K34 [Enum.TextYAlignment.Top]
       39 SETTABLEKS                       R8 R7 K29 ["TextYAlignment"]
       41 CALL                             R5 2 1
       42 GETUPVAL                         R6 0
       43 LOADK                            R7 K35 [".VPF-Button"]
       44 DUPTABLE                         R8 K37 [{["BackgroundTransparency"] = 1, ["Size"]}]
       45 GETIMPORT                        R9 K40 [UDim2.fromOffset]
       47 LOADN                            R10 32
       48 LOADN                            R11 32
       49 CALL                             R9 2 1
       50 SETTABLEKS                       R9 R8 K36 ["Size"]
       52 NEWTABLE                         R9 0 4
       54 GETUPVAL                         R10 0
       55 LOADK                            R11 K41 ["::UICorner"]
       56 DUPTABLE                         R12 K43 [{"CornerRadius"}]
       57 GETIMPORT                        R13 K46 [UDim.new]
       59 LOADN                            R14 0
       60 LOADN                            R15 4
       61 CALL                             R13 2 1
       62 SETTABLEKS                       R13 R12 K42 ["CornerRadius"]
       64 CALL                             R10 2 1
       65 GETUPVAL                         R11 0
       66 LOADK                            R12 K47 [".VPF-Button--Selected"]
       67 DUPTABLE                         R13 K50 [{["BackgroundTransparency"] = 0, ["BackgroundColor3"] = "$ActionActivated"}]
       68 CALL                             R11 2 1
       69 GETUPVAL                         R12 0
       70 LOADK                            R13 K51 [".VPF-Button--Disabled"]
       71 DUPTABLE                         R14 K7 [{["BackgroundTransparency"] = 1}]
       72 NEWTABLE                         R15 0 1
       74 GETUPVAL                         R16 0
       75 LOADK                            R17 K52 [">> .VPF-Icon"]
       76 DUPTABLE                         R18 K55 [{["ImageTransparency"] = 0.5}]
       77 CALL                             R16 2 -1
       78 SETLIST                          R15 R16 -1 [1]
       80 CALL                             R12 3 1
       81 GETUPVAL                         R13 0
       82 LOADK                            R14 K56 [".VPF-Button--Unselected"]
       83 NEWTABLE                         R15 0 0
       85 NEWTABLE                         R16 0 2
       87 GETUPVAL                         R17 0
       88 LOADK                            R18 K57 [":hover"]
       89 DUPTABLE                         R19 K59 [{["BackgroundTransparency"] = 0, ["BackgroundColor3"] = "$ActionHover"}]
       90 CALL                             R17 2 1
       91 GETUPVAL                         R18 0
       92 LOADK                            R19 K60 [":press"]
       93 DUPTABLE                         R20 K50 [{["BackgroundTransparency"] = 0, ["BackgroundColor3"] = "$ActionActivated"}]
       94 CALL                             R18 2 -1
       95 SETLIST                          R16 R17 -1 [1]
       97 CALL                             R13 3 -1
       98 SETLIST                          R9 R10 -1 [1]
      100 CALL                             R6 3 1
      101 GETUPVAL                         R7 0
      102 LOADK                            R8 K61 [".VPF-Icon"]
      103 DUPTABLE                         R9 K63 [{["ImageColor3"] = "$TextPrimary", ["Size"]}]
      104 GETIMPORT                        R10 K65 [UDim2.fromScale]
      106 LOADN                            R11 1
      107 LOADN                            R12 1
      108 CALL                             R10 2 1
      109 SETTABLEKS                       R10 R9 K36 ["Size"]
      111 NEWTABLE                         R10 0 1
      113 GETUPVAL                         R11 0
      114 LOADK                            R12 K66 ["::UIAspectRatioConstraint"]
      115 CALL                             R11 1 -1
      116 SETLIST                          R10 R11 -1 [1]
      118 CALL                             R7 3 1
      119 GETUPVAL                         R8 0
      120 LOADK                            R9 K67 [".VPF-Label"]
      121 DUPTABLE                         R10 K70 [{["AutomaticSize"], ["Size"], ["TextYAlignment"], ["TextSize"] = 18, ["TextColor3"] = "$TextPrimary"}]
      122 GETIMPORT                        R11 K72 [Enum.AutomaticSize.X]
      124 SETTABLEKS                       R11 R10 K68 ["AutomaticSize"]
      126 GETIMPORT                        R11 K65 [UDim2.fromScale]
      128 LOADN                            R12 0
      129 LOADN                            R13 1
      130 CALL                             R11 2 1
      131 SETTABLEKS                       R11 R10 K36 ["Size"]
      133 GETIMPORT                        R11 K74 [Enum.TextYAlignment.Center]
      135 SETTABLEKS                       R11 R10 K29 ["TextYAlignment"]
      137 CALL                             R8 2 1
      138 GETUPVAL                         R9 0
      139 LOADK                            R10 K75 [".VPF-SeparatorBar"]
      140 DUPTABLE                         R11 K77 [{["BackgroundColor3"] = "$Divider", ["BackgroundTransparency"] = 0}]
      141 CALL                             R9 2 1
      142 GETUPVAL                         R10 0
      143 LOADK                            R11 K78 [".VPF-Slider"]
      144 DUPTABLE                         R12 K79 [{"AutomaticSize", "Size"}]
      145 GETIMPORT                        R13 K72 [Enum.AutomaticSize.X]
      147 SETTABLEKS                       R13 R12 K68 ["AutomaticSize"]
      149 GETIMPORT                        R13 K40 [UDim2.fromOffset]
      151 LOADN                            R14 0
      152 LOADN                            R15 24
      153 CALL                             R13 2 1
      154 SETTABLEKS                       R13 R12 K36 ["Size"]
      156 NEWTABLE                         R13 0 7
      158 GETUPVAL                         R14 0
      159 LOADK                            R15 K80 ["::UIPadding"]
      160 DUPTABLE                         R16 K82 [{"PaddingRight"}]
      161 GETIMPORT                        R17 K46 [UDim.new]
      163 LOADN                            R18 0
      164 LOADN                            R19 5
      165 CALL                             R17 2 1
      166 SETTABLEKS                       R17 R16 K81 ["PaddingRight"]
      168 CALL                             R14 2 1
      169 GETUPVAL                         R15 0
      170 LOADK                            R16 K83 ["::UIListLayout"]
      171 DUPTABLE                         R17 K86 [{"FillDirection", "Padding"}]
      172 GETIMPORT                        R18 K88 [Enum.FillDirection.Horizontal]
      174 SETTABLEKS                       R18 R17 K84 ["FillDirection"]
      176 GETIMPORT                        R18 K46 [UDim.new]
      178 LOADN                            R19 0
      179 LOADN                            R20 12
      180 CALL                             R18 2 1
      181 SETTABLEKS                       R18 R17 K85 ["Padding"]
      183 CALL                             R15 2 1
      184 GETUPVAL                         R16 0
      185 LOADK                            R17 K89 [">> .VPF-Slider__BarSegment"]
      186 DUPTABLE                         R18 K90 [{["BackgroundColor3"] = "$TextPrimary", ["BackgroundTransparency"] = 0, ["Size"]}]
      187 GETIMPORT                        R19 K40 [UDim2.fromOffset]
      189 LOADN                            R20 8
      190 LOADN                            R21 2
      191 CALL                             R19 2 1
      192 SETTABLEKS                       R19 R18 K36 ["Size"]
      194 NEWTABLE                         R19 0 1
      196 GETUPVAL                         R20 0
      197 LOADK                            R21 K41 ["::UICorner"]
      198 DUPTABLE                         R22 K43 [{"CornerRadius"}]
      199 GETIMPORT                        R23 K46 [UDim.new]
      201 LOADN                            R24 0
      202 LOADN                            R25 4
      203 CALL                             R23 2 1
      204 SETTABLEKS                       R23 R22 K42 ["CornerRadius"]
      206 CALL                             R20 2 -1
      207 SETLIST                          R19 R20 -1 [1]
      209 CALL                             R16 3 1
      210 GETUPVAL                         R17 0
      211 LOADK                            R18 K91 [">> .VPF-Slider__Input"]
      212 DUPTABLE                         R19 K93 [{["BackgroundColor3"] = "$ActionActivated", ["BorderSizePixel"] = 0, ["ClearTextOnFocus"] = False, ["Font"], ["TextColor3"] = "$TextPrimary", ["TextSize"] = 18}]
      213 GETIMPORT                        R20 K22 [Enum.Font.SourceSans]
      215 SETTABLEKS                       R20 R19 K17 ["Font"]
      217 NEWTABLE                         R20 0 1
      219 GETUPVAL                         R21 0
      220 LOADK                            R22 K94 ["::UIStroke"]
      221 DUPTABLE                         R23 K98 [{["ApplyStrokeMode"], ["Color"] = "$ActionActivated", ["Thickness"] = 1}]
      222 GETIMPORT                        R24 K100 [Enum.ApplyStrokeMode.Border]
      224 SETTABLEKS                       R24 R23 K95 ["ApplyStrokeMode"]
      226 CALL                             R21 2 -1
      227 SETLIST                          R20 R21 -1 [1]
      229 CALL                             R17 3 1
      230 GETUPVAL                         R18 0
      231 LOADK                            R19 K101 [">> .VPF-Slider__StepButton"]
      232 DUPTABLE                         R20 K103 [{["BackgroundColor3"] = "$SecondaryMain", ["Size"]}]
      233 GETIMPORT                        R21 K104 [UDim2.new]
      235 LOADN                            R22 0
      236 LOADN                            R23 20
      237 LOADN                            R24 1
      238 LOADN                            R25 0
      239 CALL                             R21 4 1
      240 SETTABLEKS                       R21 R20 K36 ["Size"]
      242 NEWTABLE                         R21 0 2
      244 GETUPVAL                         R22 0
      245 LOADK                            R23 K41 ["::UICorner"]
      246 DUPTABLE                         R24 K43 [{"CornerRadius"}]
      247 GETIMPORT                        R25 K46 [UDim.new]
      249 LOADN                            R26 0
      250 LOADN                            R27 4
      251 CALL                             R25 2 1
      252 SETTABLEKS                       R25 R24 K42 ["CornerRadius"]
      254 CALL                             R22 2 1
      255 GETUPVAL                         R23 0
      256 LOADK                            R24 K94 ["::UIStroke"]
      257 DUPTABLE                         R25 K98 [{["ApplyStrokeMode"], ["Color"] = "$ActionActivated", ["Thickness"] = 1}]
      258 GETIMPORT                        R26 K100 [Enum.ApplyStrokeMode.Border]
      260 SETTABLEKS                       R26 R25 K95 ["ApplyStrokeMode"]
      262 CALL                             R23 2 -1
      263 SETLIST                          R21 R22 -1 [1]
      265 CALL                             R18 3 1
      266 GETUPVAL                         R19 0
      267 LOADK                            R20 K105 [".VPF-Slider--Disabled >> .VPF-Slider__StepButton"]
      268 DUPTABLE                         R21 K107 [{["BackgroundColor3"] = "$SecondaryMuted"}]
      269 CALL                             R19 2 1
      270 GETUPVAL                         R20 0
      271 LOADK                            R21 K108 [".VPF-Slider--Enabled >> .VPF-Slider__StepButton"]
      272 NEWTABLE                         R22 0 0
      274 NEWTABLE                         R23 0 1
      276 GETUPVAL                         R24 0
      277 LOADK                            R25 K57 [":hover"]
      278 DUPTABLE                         R26 K110 [{["BackgroundColor3"] = "$SecondaryContrast"}]
      279 CALL                             R24 2 -1
      280 SETLIST                          R23 R24 -1 [1]
      282 CALL                             R20 3 -1
      283 SETLIST                          R13 R14 -1 [1]
      285 CALL                             R10 3 1
      286 GETUPVAL                         R11 0
      287 LOADK                            R12 K111 [".VPF-TextButton"]
      288 DUPTABLE                         R13 K115 [{["AutomaticSize"], ["BackgroundColor3"] = "$PrimaryMain", ["Font"], ["Size"], ["TextColor3"] = "$TextContrast", ["TextSize"] = 20}]
      289 GETIMPORT                        R14 K72 [Enum.AutomaticSize.X]
      291 SETTABLEKS                       R14 R13 K68 ["AutomaticSize"]
      293 GETIMPORT                        R14 K22 [Enum.Font.SourceSans]
      295 SETTABLEKS                       R14 R13 K17 ["Font"]
      297 GETIMPORT                        R14 K65 [UDim2.fromScale]
      299 LOADN                            R15 0
      300 LOADN                            R16 1
      301 CALL                             R14 2 1
      302 SETTABLEKS                       R14 R13 K36 ["Size"]
      304 NEWTABLE                         R14 0 4
      306 GETUPVAL                         R15 0
      307 LOADK                            R16 K41 ["::UICorner"]
      308 DUPTABLE                         R17 K43 [{"CornerRadius"}]
      309 GETIMPORT                        R18 K46 [UDim.new]
      311 LOADN                            R19 0
      312 LOADN                            R20 4
      313 CALL                             R18 2 1
      314 SETTABLEKS                       R18 R17 K42 ["CornerRadius"]
      316 CALL                             R15 2 1
      317 GETUPVAL                         R16 0
      318 LOADK                            R17 K80 ["::UIPadding"]
      319 DUPTABLE                         R18 K119 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      320 GETIMPORT                        R19 K46 [UDim.new]
      322 LOADN                            R20 0
      323 LOADN                            R21 14
      324 CALL                             R19 2 1
      325 SETTABLEKS                       R19 R18 K116 ["PaddingLeft"]
      327 GETIMPORT                        R19 K46 [UDim.new]
      329 LOADN                            R20 0
      330 LOADN                            R21 14
      331 CALL                             R19 2 1
      332 SETTABLEKS                       R19 R18 K81 ["PaddingRight"]
      334 GETIMPORT                        R19 K46 [UDim.new]
      336 LOADN                            R20 0
      337 LOADN                            R21 5
      338 CALL                             R19 2 1
      339 SETTABLEKS                       R19 R18 K117 ["PaddingTop"]
      341 GETIMPORT                        R19 K46 [UDim.new]
      343 LOADN                            R20 0
      344 LOADN                            R21 5
      345 CALL                             R19 2 1
      346 SETTABLEKS                       R19 R18 K118 ["PaddingBottom"]
      348 CALL                             R16 2 1
      349 GETUPVAL                         R17 0
      350 LOADK                            R18 K57 [":hover"]
      351 DUPTABLE                         R19 K121 [{["BackgroundColor3"] = "$PrimaryHoverBackground"}]
      352 CALL                             R17 2 1
      353 GETUPVAL                         R18 0
      354 LOADK                            R19 K122 [".VPF-TextButton--Disabled"]
      355 DUPTABLE                         R20 K123 [{["BackgroundColor3"] = "$SecondaryContrast", ["TextColor3"] = "$SecondaryMuted"}]
      356 NEWTABLE                         R21 0 1
      358 GETUPVAL                         R22 0
      359 LOADK                            R23 K57 [":hover"]
      360 DUPTABLE                         R24 K110 [{["BackgroundColor3"] = "$SecondaryContrast"}]
      361 CALL                             R22 2 -1
      362 SETLIST                          R21 R22 -1 [1]
      364 CALL                             R18 3 -1
      365 SETLIST                          R14 R15 -1 [1]
      367 CALL                             R11 3 1
      368 GETUPVAL                         R12 0
      369 LOADK                            R13 K124 [".VPF-Toolbar"]
      370 DUPTABLE                         R14 K125 [{"AutomaticSize"}]
      371 GETIMPORT                        R15 K127 [Enum.AutomaticSize.XY]
      373 SETTABLEKS                       R15 R14 K68 ["AutomaticSize"]
      375 NEWTABLE                         R15 0 2
      377 GETUPVAL                         R16 0
      378 LOADK                            R17 K128 [".VPF-Toolbar--Horizontal"]
      379 NEWTABLE                         R18 0 0
      381 NEWTABLE                         R19 0 2
      383 GETUPVAL                         R20 0
      384 LOADK                            R21 K129 [".VPF-Toolbar--Center"]
      385 DUPTABLE                         R22 K132 [{"AnchorPoint", "Position"}]
      386 GETIMPORT                        R23 K134 [Vector2.new]
      388 LOADK                            R24 K54 [0.5]
      389 LOADN                            R25 0
      390 CALL                             R23 2 1
      391 SETTABLEKS                       R23 R22 K130 ["AnchorPoint"]
      393 GETIMPORT                        R23 K104 [UDim2.new]
      395 LOADK                            R24 K54 [0.5]
      396 LOADN                            R25 0
      397 LOADN                            R26 0
      398 LOADN                            R27 18
      399 CALL                             R23 4 1
      400 SETTABLEKS                       R23 R22 K131 ["Position"]
      402 CALL                             R20 2 1
      403 GETUPVAL                         R21 0
      404 LOADK                            R22 K135 [".VPF-Toolbar--Left"]
      405 DUPTABLE                         R23 K132 [{"AnchorPoint", "Position"}]
      406 GETIMPORT                        R24 K134 [Vector2.new]
      408 LOADN                            R25 0
      409 LOADN                            R26 0
      410 CALL                             R24 2 1
      411 SETTABLEKS                       R24 R23 K130 ["AnchorPoint"]
      413 GETIMPORT                        R24 K40 [UDim2.fromOffset]
      415 LOADN                            R25 18
      416 LOADN                            R26 18
      417 CALL                             R24 2 1
      418 SETTABLEKS                       R24 R23 K131 ["Position"]
      420 CALL                             R21 2 -1
      421 SETLIST                          R19 R20 -1 [1]
      423 CALL                             R16 3 1
      424 GETUPVAL                         R17 0
      425 LOADK                            R18 K136 [".VPF-Toolbar--Vertical"]
      426 NEWTABLE                         R19 0 0
      428 NEWTABLE                         R20 0 3
      430 GETUPVAL                         R21 0
      431 LOADK                            R22 K129 [".VPF-Toolbar--Center"]
      432 DUPTABLE                         R23 K132 [{"AnchorPoint", "Position"}]
      433 GETIMPORT                        R24 K134 [Vector2.new]
      435 LOADN                            R25 0
      436 LOADK                            R26 K54 [0.5]
      437 CALL                             R24 2 1
      438 SETTABLEKS                       R24 R23 K130 ["AnchorPoint"]
      440 GETIMPORT                        R24 K104 [UDim2.new]
      442 LOADN                            R25 0
      443 LOADN                            R26 18
      444 LOADK                            R27 K54 [0.5]
      445 LOADN                            R28 0
      446 CALL                             R24 4 1
      447 SETTABLEKS                       R24 R23 K131 ["Position"]
      449 CALL                             R21 2 1
      450 GETUPVAL                         R22 0
      451 LOADK                            R23 K137 [".VPF-Toolbar--Top"]
      452 DUPTABLE                         R24 K132 [{"AnchorPoint", "Position"}]
      453 GETIMPORT                        R25 K134 [Vector2.new]
      455 LOADN                            R26 0
      456 LOADN                            R27 0
      457 CALL                             R25 2 1
      458 SETTABLEKS                       R25 R24 K130 ["AnchorPoint"]
      460 GETIMPORT                        R25 K40 [UDim2.fromOffset]
      462 LOADN                            R26 18
      463 LOADN                            R27 66
      464 CALL                             R25 2 1
      465 SETTABLEKS                       R25 R24 K131 ["Position"]
      467 CALL                             R22 2 1
      468 GETUPVAL                         R23 0
      469 LOADK                            R24 K138 [".VPF-Toolbar--Bottom"]
      470 DUPTABLE                         R25 K132 [{"AnchorPoint", "Position"}]
      471 GETIMPORT                        R26 K134 [Vector2.new]
      473 LOADN                            R27 0
      474 LOADN                            R28 1
      475 CALL                             R26 2 1
      476 SETTABLEKS                       R26 R25 K130 ["AnchorPoint"]
      478 GETIMPORT                        R26 K104 [UDim2.new]
      480 LOADN                            R27 0
      481 LOADN                            R28 18
      482 LOADN                            R29 1
      483 LOADN                            R30 -44
      484 CALL                             R26 4 1
      485 SETTABLEKS                       R26 R25 K131 ["Position"]
      487 CALL                             R23 2 -1
      488 SETLIST                          R20 R21 -1 [1]
      490 CALL                             R17 3 -1
      491 SETLIST                          R15 R16 -1 [1]
      493 CALL                             R12 3 1
      494 GETUPVAL                         R13 0
      495 LOADK                            R14 K139 [".VPF-ToolbarBase"]
      496 DUPTABLE                         R15 K141 [{["BackgroundColor3"] = "$ForegroundMain", ["BackgroundTransparency"] = 0}]
      497 NEWTABLE                         R16 0 5
      499 GETUPVAL                         R17 0
      500 LOADK                            R18 K41 ["::UICorner"]
      501 DUPTABLE                         R19 K43 [{"CornerRadius"}]
      502 GETIMPORT                        R20 K46 [UDim.new]
      504 LOADN                            R21 0
      505 LOADN                            R22 5
      506 CALL                             R20 2 1
      507 SETTABLEKS                       R20 R19 K42 ["CornerRadius"]
      509 CALL                             R17 2 1
      510 GETUPVAL                         R18 0
      511 LOADK                            R19 K80 ["::UIPadding"]
      512 DUPTABLE                         R20 K119 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      513 GETIMPORT                        R21 K46 [UDim.new]
      515 LOADN                            R22 0
      516 LOADN                            R23 4
      517 CALL                             R21 2 1
      518 SETTABLEKS                       R21 R20 K116 ["PaddingLeft"]
      520 GETIMPORT                        R21 K46 [UDim.new]
      522 LOADN                            R22 0
      523 LOADN                            R23 4
      524 CALL                             R21 2 1
      525 SETTABLEKS                       R21 R20 K81 ["PaddingRight"]
      527 GETIMPORT                        R21 K46 [UDim.new]
      529 LOADN                            R22 0
      530 LOADN                            R23 4
      531 CALL                             R21 2 1
      532 SETTABLEKS                       R21 R20 K117 ["PaddingTop"]
      534 GETIMPORT                        R21 K46 [UDim.new]
      536 LOADN                            R22 0
      537 LOADN                            R23 4
      538 CALL                             R21 2 1
      539 SETTABLEKS                       R21 R20 K118 ["PaddingBottom"]
      541 CALL                             R18 2 1
      542 GETUPVAL                         R19 0
      543 LOADK                            R20 K94 ["::UIStroke"]
      544 DUPTABLE                         R21 K144 [{["Color"] = "$BackgroundDefault", ["Thickness"] = 2}]
      545 CALL                             R19 2 1
      546 GETUPVAL                         R20 0
      547 LOADK                            R21 K145 [".VPF-ToolbarBase--Horizontal"]
      548 DUPTABLE                         R22 K79 [{"AutomaticSize", "Size"}]
      549 GETIMPORT                        R23 K72 [Enum.AutomaticSize.X]
      551 SETTABLEKS                       R23 R22 K68 ["AutomaticSize"]
      553 GETIMPORT                        R23 K40 [UDim2.fromOffset]
      555 LOADN                            R24 0
      556 LOADN                            R25 40
      557 CALL                             R23 2 1
      558 SETTABLEKS                       R23 R22 K36 ["Size"]
      560 NEWTABLE                         R23 0 2
      562 GETUPVAL                         R24 0
      563 LOADK                            R25 K83 ["::UIListLayout"]
      564 DUPTABLE                         R26 K147 [{["FillDirection"], ["Padding"] = "$ButtonSpacing"}]
      565 GETIMPORT                        R27 K88 [Enum.FillDirection.Horizontal]
      567 SETTABLEKS                       R27 R26 K84 ["FillDirection"]
      569 CALL                             R24 2 1
      570 GETUPVAL                         R25 0
      571 LOADK                            R26 K148 ["> .VPF-Separator"]
      572 DUPTABLE                         R27 K149 [{"Size"}]
      573 GETIMPORT                        R28 K104 [UDim2.new]
      575 LOADN                            R29 0
      576 LOADN                            R30 8
      577 LOADN                            R31 1
      578 LOADN                            R32 0
      579 CALL                             R28 4 1
      580 SETTABLEKS                       R28 R27 K36 ["Size"]
      582 NEWTABLE                         R28 0 1
      584 GETUPVAL                         R29 0
      585 LOADK                            R30 K150 ["> .VPF-SeparatorBar"]
      586 DUPTABLE                         R31 K151 [{"AnchorPoint", "Position", "Size"}]
      587 GETIMPORT                        R32 K134 [Vector2.new]
      589 LOADK                            R33 K54 [0.5]
      590 LOADN                            R34 0
      591 CALL                             R32 2 1
      592 SETTABLEKS                       R32 R31 K130 ["AnchorPoint"]
      594 GETIMPORT                        R32 K65 [UDim2.fromScale]
      596 LOADK                            R33 K54 [0.5]
      597 LOADN                            R34 0
      598 CALL                             R32 2 1
      599 SETTABLEKS                       R32 R31 K131 ["Position"]
      601 GETIMPORT                        R32 K104 [UDim2.new]
      603 LOADN                            R33 0
      604 LOADN                            R34 2
      605 LOADN                            R35 1
      606 LOADN                            R36 0
      607 CALL                             R32 4 1
      608 SETTABLEKS                       R32 R31 K36 ["Size"]
      610 CALL                             R29 2 -1
      611 SETLIST                          R28 R29 -1 [1]
      613 CALL                             R25 3 -1
      614 SETLIST                          R23 R24 -1 [1]
      616 CALL                             R20 3 1
      617 GETUPVAL                         R21 0
      618 LOADK                            R22 K152 [".VPF-ToolbarBase--Vertical"]
      619 DUPTABLE                         R23 K79 [{"AutomaticSize", "Size"}]
      620 GETIMPORT                        R24 K154 [Enum.AutomaticSize.Y]
      622 SETTABLEKS                       R24 R23 K68 ["AutomaticSize"]
      624 GETIMPORT                        R24 K40 [UDim2.fromOffset]
      626 LOADN                            R25 40
      627 LOADN                            R26 0
      628 CALL                             R24 2 1
      629 SETTABLEKS                       R24 R23 K36 ["Size"]
      631 NEWTABLE                         R24 0 2
      633 GETUPVAL                         R25 0
      634 LOADK                            R26 K83 ["::UIListLayout"]
      635 DUPTABLE                         R27 K147 [{["FillDirection"], ["Padding"] = "$ButtonSpacing"}]
      636 GETIMPORT                        R28 K156 [Enum.FillDirection.Vertical]
      638 SETTABLEKS                       R28 R27 K84 ["FillDirection"]
      640 CALL                             R25 2 1
      641 GETUPVAL                         R26 0
      642 LOADK                            R27 K148 ["> .VPF-Separator"]
      643 DUPTABLE                         R28 K149 [{"Size"}]
      644 GETIMPORT                        R29 K104 [UDim2.new]
      646 LOADN                            R30 1
      647 LOADN                            R31 0
      648 LOADN                            R32 0
      649 LOADN                            R33 8
      650 CALL                             R29 4 1
      651 SETTABLEKS                       R29 R28 K36 ["Size"]
      653 NEWTABLE                         R29 0 1
      655 GETUPVAL                         R30 0
      656 LOADK                            R31 K150 ["> .VPF-SeparatorBar"]
      657 DUPTABLE                         R32 K151 [{"AnchorPoint", "Position", "Size"}]
      658 GETIMPORT                        R33 K134 [Vector2.new]
      660 LOADN                            R34 0
      661 LOADK                            R35 K54 [0.5]
      662 CALL                             R33 2 1
      663 SETTABLEKS                       R33 R32 K130 ["AnchorPoint"]
      665 GETIMPORT                        R33 K65 [UDim2.fromScale]
      667 LOADN                            R34 0
      668 LOADK                            R35 K54 [0.5]
      669 CALL                             R33 2 1
      670 SETTABLEKS                       R33 R32 K131 ["Position"]
      672 GETIMPORT                        R33 K104 [UDim2.new]
      674 LOADN                            R34 1
      675 LOADN                            R35 0
      676 LOADN                            R36 0
      677 LOADN                            R37 2
      678 CALL                             R33 4 1
      679 SETTABLEKS                       R33 R32 K36 ["Size"]
      681 CALL                             R30 2 -1
      682 SETLIST                          R29 R30 -1 [1]
      684 CALL                             R26 3 -1
      685 SETLIST                          R24 R25 -1 [1]
      687 CALL                             R21 3 -1
      688 SETLIST                          R16 R17 -1 [1]
      690 DUPTABLE                         R17 K158 [{"ButtonSpacing"}]
      691 GETIMPORT                        R18 K46 [UDim.new]
      693 LOADN                            R19 0
      694 LOADN                            R20 4
      695 CALL                             R18 2 1
      696 SETTABLEKS                       R18 R17 K157 ["ButtonSpacing"]
      698 CALL                             R13 4 1
      699 GETUPVAL                         R14 0
      700 LOADK                            R15 K159 [".VPF-Tooltip"]
      701 DUPTABLE                         R16 K161 [{["AutomaticSize"], ["BackgroundColor3"] = "$White", ["BackgroundTransparency"] = 0}]
      702 GETIMPORT                        R17 K127 [Enum.AutomaticSize.XY]
      704 SETTABLEKS                       R17 R16 K68 ["AutomaticSize"]
      706 NEWTABLE                         R17 0 5
      708 GETUPVAL                         R18 0
      709 LOADK                            R19 K94 ["::UIStroke"]
      710 DUPTABLE                         R20 K164 [{["Thickness"] = 1, ["Color"] = "$Gray80", ["LineJoinMode"]}]
      711 GETIMPORT                        R21 K166 [Enum.LineJoinMode.Round]
      713 SETTABLEKS                       R21 R20 K163 ["LineJoinMode"]
      715 CALL                             R18 2 1
      716 GETUPVAL                         R19 0
      717 LOADK                            R20 K167 [">> .VPF-Tooltip__Title"]
      718 DUPTABLE                         R21 K170 [{["AutomaticSize"], ["Font"], ["TextColor3"] = "$Gray120", ["TextSize"] = 14}]
      719 GETIMPORT                        R22 K127 [Enum.AutomaticSize.XY]
      721 SETTABLEKS                       R22 R21 K68 ["AutomaticSize"]
      723 GETIMPORT                        R22 K172 [Enum.Font.SourceSansBold]
      725 SETTABLEKS                       R22 R21 K17 ["Font"]
      727 CALL                             R19 2 1
      728 GETUPVAL                         R20 0
      729 LOADK                            R21 K173 [">> .VPF-Tooltip__Description"]
      730 DUPTABLE                         R22 K176 [{["TextColor3"] = "$Gray120", ["TextWrapped"] = True}]
      731 CALL                             R20 2 1
      732 GETUPVAL                         R21 0
      733 LOADK                            R22 K177 [".VPF-Tooltip--Horizontal"]
      734 DUPTABLE                         R23 K178 [{"Position"}]
      735 GETIMPORT                        R24 K104 [UDim2.new]
      737 LOADN                            R25 0
      738 LOADN                            R26 0
      739 LOADN                            R27 1
      740 LOADN                            R28 12
      741 CALL                             R24 4 1
      742 SETTABLEKS                       R24 R23 K131 ["Position"]
      744 CALL                             R21 2 1
      745 GETUPVAL                         R22 0
      746 LOADK                            R23 K179 [".VPF-Tooltip--Vertical"]
      747 DUPTABLE                         R24 K178 [{"Position"}]
      748 GETIMPORT                        R25 K104 [UDim2.new]
      750 LOADN                            R26 1
      751 LOADN                            R27 8
      752 LOADN                            R28 0
      753 LOADN                            R29 0
      754 CALL                             R25 4 1
      755 SETTABLEKS                       R25 R24 K131 ["Position"]
      757 CALL                             R22 2 -1
      758 SETLIST                          R17 R18 -1 [1]
      760 CALL                             R14 3 1
      761 GETUPVAL                         R15 0
      762 LOADK                            R16 K180 [".VPF-X-ContrastBg"]
      763 DUPTABLE                         R17 K182 [{["BackgroundColor3"] = "$ForegroundContrast", ["BackgroundTransparency"] = 0}]
      764 CALL                             R15 2 1
      765 GETUPVAL                         R16 0
      766 LOADK                            R17 K183 [".VPF-X-DebugPink"]
      767 DUPTABLE                         R18 K184 [{["BackgroundTransparency"] = 0, ["BackgroundColor3"]}]
      768 GETIMPORT                        R19 K186 [Color3.new]
      770 LOADN                            R20 1
      771 LOADN                            R21 0
      772 LOADN                            R22 1
      773 CALL                             R19 3 1
      774 SETTABLEKS                       R19 R18 K48 ["BackgroundColor3"]
      776 CALL                             R16 2 1
      777 SETLIST                          R0 R1 16 [1]
      779 GETUPVAL                         R1 0
      780 LOADK                            R2 K187 [".VPF-X-MainBg"]
      781 DUPTABLE                         R3 K141 [{["BackgroundColor3"] = "$ForegroundMain", ["BackgroundTransparency"] = 0}]
      782 CALL                             R1 2 1
      783 GETUPVAL                         R2 0
      784 LOADK                            R3 K188 [".VPF-X-Primary"]
      785 DUPTABLE                         R4 K189 [{["ImageColor3"] = "$TextPrimary"}]
      786 CALL                             R2 2 1
      787 GETUPVAL                         R3 0
      788 LOADK                            R4 K190 [".VPF-X-Square"]
      789 NEWTABLE                         R5 0 0
      791 NEWTABLE                         R6 0 1
      793 GETUPVAL                         R7 0
      794 LOADK                            R8 K66 ["::UIAspectRatioConstraint"]
      795 CALL                             R7 1 -1
      796 SETLIST                          R6 R7 -1 [1]
      798 CALL                             R3 3 -1
      799 SETLIST                          R0 R1 -1 [17]
      801 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ViewportToolingFramework"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Styling"]
       16 GETTABLEKS                       R2 R2 K9 ["createStyleRule"]
       18 DUPCLOSURE                       R3 K10 [PROTO_0]
       19 CAPTURE                          VAL R2
       20 RETURN                           R3 1
