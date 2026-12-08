PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onMinHeightChanged"]
        3 JUMPIFNOT                        R1 ; [+15]
        4 GETTABLEKS                       R1 R0 K1 ["AbsoluteContentSize"]
        6 GETTABLEKS                       R1 R1 K2 ["Y"]
        8 GETUPVAL                         R5 1
        9 MULK                             R4 R5 K3 [2]
       10 ADD                              R3 R1 R4
       11 GETUPVAL                         R5 2
       12 MULK                             R4 R5 K3 [2]
       13 ADD                              R2 R3 R4
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K0 ["onMinHeightChanged"]
       17 MOVE                             R4 R2
       18 CALL                             R3 1 0
       19 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R9 0
        1 GETTABLEKS                       R9 R9 K0 ["createElement"]
        3 LOADK                            R10 K1 ["Frame"]
        4 DUPTABLE                         R11 K8 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
        5 JUMPIFNOT                        R8 ; [+8]
        6 GETIMPORT                        R12 K11 [UDim2.new]
        8 LOADN                            R13 1
        9 LOADN                            R14 0
       10 LOADN                            R15 0
       11 LOADN                            R16 0
       12 CALL                             R12 4 1
       13 JUMP                             ; [+7]
       14 GETIMPORT                        R12 K11 [UDim2.new]
       16 LOADN                            R13 1
       17 LOADN                            R14 0
       18 LOADN                            R15 1
       19 LOADN                            R16 0
       20 CALL                             R12 4 1
       21 SETTABLEKS                       R12 R11 K2 ["Size"]
       23 JUMPIFNOT                        R8 ; [+3]
       24 GETIMPORT                        R12 K14 [Enum.AutomaticSize.Y]
       26 JUMP                             ; [+1]
       27 LOADNIL                          R12
       28 SETTABLEKS                       R12 R11 K3 ["AutomaticSize"]
       30 DUPTABLE                         R12 K21 [{"Corner", "Stroke", "ContentPadding", "Layout", "HeadingBody", "QRSection"}]
       31 GETUPVAL                         R13 0
       32 GETTABLEKS                       R13 R13 K0 ["createElement"]
       34 LOADK                            R14 K22 ["UICorner"]
       35 DUPTABLE                         R15 K24 [{"CornerRadius"}]
       36 GETIMPORT                        R16 K26 [UDim.new]
       38 LOADN                            R17 0
       39 GETTABLEKS                       R18 R1 K27 ["Radius"]
       41 GETTABLEKS                       R18 R18 K28 ["Medium"]
       43 CALL                             R16 2 1
       44 SETTABLEKS                       R16 R15 K23 ["CornerRadius"]
       46 CALL                             R13 2 1
       47 SETTABLEKS                       R13 R12 K15 ["Corner"]
       49 GETUPVAL                         R13 0
       50 GETTABLEKS                       R13 R13 K0 ["createElement"]
       52 LOADK                            R14 K29 ["UIStroke"]
       53 DUPTABLE                         R15 K33 [{"Color", "Thickness", "Transparency"}]
       54 GETTABLEKS                       R16 R1 K34 ["DarkMode"]
       56 GETTABLEKS                       R16 R16 K16 ["Stroke"]
       58 GETTABLEKS                       R16 R16 K35 ["Default"]
       60 GETTABLEKS                       R16 R16 K36 ["Color3"]
       62 SETTABLEKS                       R16 R15 K30 ["Color"]
       64 GETTABLEKS                       R16 R1 K16 ["Stroke"]
       66 GETTABLEKS                       R16 R16 K37 ["Standard"]
       68 SETTABLEKS                       R16 R15 K31 ["Thickness"]
       70 GETTABLEKS                       R16 R1 K34 ["DarkMode"]
       72 GETTABLEKS                       R16 R16 K16 ["Stroke"]
       74 GETTABLEKS                       R16 R16 K35 ["Default"]
       76 GETTABLEKS                       R16 R16 K32 ["Transparency"]
       78 SETTABLEKS                       R16 R15 K32 ["Transparency"]
       80 CALL                             R13 2 1
       81 SETTABLEKS                       R13 R12 K16 ["Stroke"]
       83 GETUPVAL                         R13 0
       84 GETTABLEKS                       R13 R13 K0 ["createElement"]
       86 LOADK                            R14 K38 ["UIPadding"]
       87 DUPTABLE                         R15 K41 [{"PaddingTop", "PaddingBottom"}]
       88 GETIMPORT                        R16 K26 [UDim.new]
       90 LOADN                            R17 0
       91 MOVE                             R18 R3
       92 CALL                             R16 2 1
       93 SETTABLEKS                       R16 R15 K39 ["PaddingTop"]
       95 GETIMPORT                        R16 K26 [UDim.new]
       97 LOADN                            R17 0
       98 MOVE                             R18 R3
       99 CALL                             R16 2 1
      100 SETTABLEKS                       R16 R15 K40 ["PaddingBottom"]
      102 CALL                             R13 2 1
      103 SETTABLEKS                       R13 R12 K17 ["ContentPadding"]
      105 GETUPVAL                         R13 0
      106 GETTABLEKS                       R13 R13 K0 ["createElement"]
      108 LOADK                            R14 K42 ["UIListLayout"]
      109 NEWTABLE                         R15 4 0
      111 GETIMPORT                        R16 K45 [Enum.SortOrder.LayoutOrder]
      113 SETTABLEKS                       R16 R15 K43 ["SortOrder"]
      115 GETIMPORT                        R16 K48 [Enum.FillDirection.Vertical]
      117 SETTABLEKS                       R16 R15 K46 ["FillDirection"]
      119 GETIMPORT                        R16 K26 [UDim.new]
      121 LOADN                            R17 0
      122 MOVE                             R18 R4
      123 CALL                             R16 2 1
      124 SETTABLEKS                       R16 R15 K49 ["Padding"]
      126 GETUPVAL                         R16 0
      127 GETTABLEKS                       R16 R16 K50 ["Change"]
      129 GETTABLEKS                       R16 R16 K51 ["AbsoluteContentSize"]
      131 JUMPIFNOT                        R8 ; [+2]
      132 LOADNIL                          R17
      133 JUMP                             ; [+4]
      134 NEWCLOSURE                       R17 P0
      135 CAPTURE                          VAL R0
      136 CAPTURE                          VAL R3
      137 CAPTURE                          VAL R6
      138 SETTABLE                         R17 R15 R16
      139 CALL                             R13 2 1
      140 SETTABLEKS                       R13 R12 K18 ["Layout"]
      142 GETUPVAL                         R13 0
      143 GETTABLEKS                       R13 R13 K0 ["createElement"]
      145 LOADK                            R14 K1 ["Frame"]
      146 DUPTABLE                         R15 K52 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"] = 1}]
      147 GETIMPORT                        R16 K11 [UDim2.new]
      149 LOADN                            R17 1
      150 LOADN                            R18 0
      151 LOADN                            R19 0
      152 LOADN                            R20 0
      153 CALL                             R16 4 1
      154 SETTABLEKS                       R16 R15 K2 ["Size"]
      156 GETIMPORT                        R16 K14 [Enum.AutomaticSize.Y]
      158 SETTABLEKS                       R16 R15 K3 ["AutomaticSize"]
      160 DUPTABLE                         R16 K57 [{"HeadingBodyPadding", "HeadingBodyLayout", "Heading", "Body"}]
      161 GETUPVAL                         R17 0
      162 GETTABLEKS                       R17 R17 K0 ["createElement"]
      164 LOADK                            R18 K38 ["UIPadding"]
      165 DUPTABLE                         R19 K60 [{"PaddingLeft", "PaddingRight"}]
      166 GETIMPORT                        R20 K26 [UDim.new]
      168 LOADN                            R21 0
      169 MOVE                             R22 R3
      170 CALL                             R20 2 1
      171 SETTABLEKS                       R20 R19 K58 ["PaddingLeft"]
      173 GETIMPORT                        R20 K26 [UDim.new]
      175 LOADN                            R21 0
      176 MOVE                             R22 R3
      177 CALL                             R20 2 1
      178 SETTABLEKS                       R20 R19 K59 ["PaddingRight"]
      180 CALL                             R17 2 1
      181 SETTABLEKS                       R17 R16 K53 ["HeadingBodyPadding"]
      183 GETUPVAL                         R17 0
      184 GETTABLEKS                       R17 R17 K0 ["createElement"]
      186 LOADK                            R18 K42 ["UIListLayout"]
      187 DUPTABLE                         R19 K61 [{"SortOrder", "FillDirection", "Padding"}]
      188 GETIMPORT                        R20 K45 [Enum.SortOrder.LayoutOrder]
      190 SETTABLEKS                       R20 R19 K43 ["SortOrder"]
      192 GETIMPORT                        R20 K48 [Enum.FillDirection.Vertical]
      194 SETTABLEKS                       R20 R19 K46 ["FillDirection"]
      196 GETIMPORT                        R20 K26 [UDim.new]
      198 LOADN                            R21 0
      199 GETTABLEKS                       R22 R1 K49 ["Padding"]
      201 GETTABLEKS                       R22 R22 K62 ["XSmall"]
      203 CALL                             R20 2 1
      204 SETTABLEKS                       R20 R19 K49 ["Padding"]
      206 CALL                             R17 2 1
      207 SETTABLEKS                       R17 R16 K54 ["HeadingBodyLayout"]
      209 GETUPVAL                         R17 0
      210 GETTABLEKS                       R17 R17 K0 ["createElement"]
      212 LOADK                            R18 K63 ["TextLabel"]
      213 DUPTABLE                         R19 K71 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["TextWrapped"] = True, ["LayoutOrder"] = 1}]
      214 GETIMPORT                        R20 K11 [UDim2.new]
      216 LOADN                            R21 1
      217 LOADN                            R22 0
      218 LOADN                            R23 0
      219 LOADN                            R24 0
      220 CALL                             R20 4 1
      221 SETTABLEKS                       R20 R19 K2 ["Size"]
      223 GETIMPORT                        R20 K14 [Enum.AutomaticSize.Y]
      225 SETTABLEKS                       R20 R19 K3 ["AutomaticSize"]
      227 LOADK                            R22 K55 ["Heading"]
      228 LOADK                            R23 K72 ["QuickSignIn"]
      229 NAMECALL                         R20 R2 K73 ["getText"]
      231 CALL                             R20 3 1
      232 SETTABLEKS                       R20 R19 K64 ["Text"]
      234 GETTABLEKS                       R20 R1 K34 ["DarkMode"]
      236 GETTABLEKS                       R20 R20 K74 ["Content"]
      238 GETTABLEKS                       R20 R20 K75 ["Emphasis"]
      240 GETTABLEKS                       R20 R20 K36 ["Color3"]
      242 SETTABLEKS                       R20 R19 K65 ["TextColor3"]
      244 GETIMPORT                        R20 K77 [Enum.Font.BuilderSansBold]
      246 SETTABLEKS                       R20 R19 K66 ["Font"]
      248 GETTABLEKS                       R20 R1 K78 ["Typography"]
      250 GETTABLEKS                       R20 R20 K79 ["HeadingSmall"]
      252 GETTABLEKS                       R20 R20 K80 ["FontSize"]
      254 SETTABLEKS                       R20 R19 K67 ["TextSize"]
      256 GETIMPORT                        R20 K82 [Enum.TextXAlignment.Left]
      258 SETTABLEKS                       R20 R19 K68 ["TextXAlignment"]
      260 CALL                             R17 2 1
      261 SETTABLEKS                       R17 R16 K55 ["Heading"]
      263 GETUPVAL                         R17 0
      264 GETTABLEKS                       R17 R17 K0 ["createElement"]
      266 LOADK                            R18 K63 ["TextLabel"]
      267 DUPTABLE                         R19 K85 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextColor3"], ["FontFace"], ["TextSize"], ["TextXAlignment"], ["TextWrapped"] = True, ["LayoutOrder"] = 2}]
      268 GETIMPORT                        R20 K11 [UDim2.new]
      270 LOADN                            R21 1
      271 LOADN                            R22 0
      272 LOADN                            R23 0
      273 LOADN                            R24 0
      274 CALL                             R20 4 1
      275 SETTABLEKS                       R20 R19 K2 ["Size"]
      277 GETIMPORT                        R20 K14 [Enum.AutomaticSize.Y]
      279 SETTABLEKS                       R20 R19 K3 ["AutomaticSize"]
      281 LOADK                            R22 K86 ["Label"]
      282 LOADK                            R23 K87 ["QuickSignInInstructions"]
      283 NAMECALL                         R20 R2 K73 ["getText"]
      285 CALL                             R20 3 1
      286 SETTABLEKS                       R20 R19 K64 ["Text"]
      288 GETTABLEKS                       R20 R1 K34 ["DarkMode"]
      290 GETTABLEKS                       R20 R20 K74 ["Content"]
      292 GETTABLEKS                       R20 R20 K35 ["Default"]
      294 GETTABLEKS                       R20 R20 K36 ["Color3"]
      296 SETTABLEKS                       R20 R19 K65 ["TextColor3"]
      298 GETUPVAL                         R20 1
      299 GETTABLEKS                       R21 R1 K78 ["Typography"]
      301 GETTABLEKS                       R21 R21 K88 ["BodyLarge"]
      303 GETTABLEKS                       R21 R21 K66 ["Font"]
      305 CALL                             R20 1 1
      306 SETTABLEKS                       R20 R19 K83 ["FontFace"]
      308 GETTABLEKS                       R20 R1 K78 ["Typography"]
      310 GETTABLEKS                       R20 R20 K88 ["BodyLarge"]
      312 GETTABLEKS                       R20 R20 K80 ["FontSize"]
      314 SETTABLEKS                       R20 R19 K67 ["TextSize"]
      316 GETIMPORT                        R20 K82 [Enum.TextXAlignment.Left]
      318 SETTABLEKS                       R20 R19 K68 ["TextXAlignment"]
      320 CALL                             R17 2 1
      321 SETTABLEKS                       R17 R16 K56 ["Body"]
      323 CALL                             R13 3 1
      324 SETTABLEKS                       R13 R12 K19 ["HeadingBody"]
      326 GETUPVAL                         R13 0
      327 GETTABLEKS                       R13 R13 K0 ["createElement"]
      329 LOADK                            R14 K1 ["Frame"]
      330 DUPTABLE                         R15 K89 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"] = 2}]
      331 GETIMPORT                        R16 K11 [UDim2.new]
      333 LOADN                            R17 1
      334 LOADN                            R18 0
      335 LOADN                            R19 0
      336 LOADN                            R20 0
      337 CALL                             R16 4 1
      338 SETTABLEKS                       R16 R15 K2 ["Size"]
      340 GETIMPORT                        R16 K14 [Enum.AutomaticSize.Y]
      342 SETTABLEKS                       R16 R15 K3 ["AutomaticSize"]
      344 DUPTABLE                         R16 K92 [{"QRSectionPadding", "QRContainer"}]
      345 GETUPVAL                         R17 0
      346 GETTABLEKS                       R17 R17 K0 ["createElement"]
      348 LOADK                            R18 K38 ["UIPadding"]
      349 DUPTABLE                         R19 K60 [{"PaddingLeft", "PaddingRight"}]
      350 GETIMPORT                        R20 K26 [UDim.new]
      352 LOADN                            R21 0
      353 MOVE                             R22 R3
      354 CALL                             R20 2 1
      355 SETTABLEKS                       R20 R19 K58 ["PaddingLeft"]
      357 GETIMPORT                        R20 K26 [UDim.new]
      359 LOADN                            R21 0
      360 MOVE                             R22 R3
      361 CALL                             R20 2 1
      362 SETTABLEKS                       R20 R19 K59 ["PaddingRight"]
      364 CALL                             R17 2 1
      365 SETTABLEKS                       R17 R16 K90 ["QRSectionPadding"]
      367 GETUPVAL                         R17 0
      368 GETTABLEKS                       R17 R17 K0 ["createElement"]
      370 LOADK                            R18 K1 ["Frame"]
      371 DUPTABLE                         R19 K94 [{["Size"], ["AutomaticSize"], ["BackgroundColor3"], ["BackgroundTransparency"], ["BorderSizePixel"] = 0}]
      372 GETIMPORT                        R20 K11 [UDim2.new]
      374 LOADN                            R21 1
      375 LOADN                            R22 0
      376 LOADN                            R23 0
      377 LOADN                            R24 0
      378 CALL                             R20 4 1
      379 SETTABLEKS                       R20 R19 K2 ["Size"]
      381 GETIMPORT                        R20 K14 [Enum.AutomaticSize.Y]
      383 SETTABLEKS                       R20 R19 K3 ["AutomaticSize"]
      385 GETTABLEKS                       R20 R1 K34 ["DarkMode"]
      387 GETTABLEKS                       R20 R20 K95 ["Shift"]
      389 GETTABLEKS                       R20 R20 K96 ["Shift_100"]
      391 GETTABLEKS                       R20 R20 K36 ["Color3"]
      393 SETTABLEKS                       R20 R19 K93 ["BackgroundColor3"]
      395 GETTABLEKS                       R20 R1 K34 ["DarkMode"]
      397 GETTABLEKS                       R20 R20 K95 ["Shift"]
      399 GETTABLEKS                       R20 R20 K96 ["Shift_100"]
      401 GETTABLEKS                       R20 R20 K32 ["Transparency"]
      403 SETTABLEKS                       R20 R19 K4 ["BackgroundTransparency"]
      405 DUPTABLE                         R20 K103 [{"ContainerCorner", "ContainerPadding", "ContainerLayout", "QRImageContainer", "Divider", "CodeLabel"}]
      406 GETUPVAL                         R21 0
      407 GETTABLEKS                       R21 R21 K0 ["createElement"]
      409 LOADK                            R22 K22 ["UICorner"]
      410 DUPTABLE                         R23 K24 [{"CornerRadius"}]
      411 GETIMPORT                        R24 K26 [UDim.new]
      413 LOADN                            R25 0
      414 GETTABLEKS                       R26 R1 K27 ["Radius"]
      416 GETTABLEKS                       R26 R26 K28 ["Medium"]
      418 CALL                             R24 2 1
      419 SETTABLEKS                       R24 R23 K23 ["CornerRadius"]
      421 CALL                             R21 2 1
      422 SETTABLEKS                       R21 R20 K97 ["ContainerCorner"]
      424 GETUPVAL                         R21 0
      425 GETTABLEKS                       R21 R21 K0 ["createElement"]
      427 LOADK                            R22 K38 ["UIPadding"]
      428 DUPTABLE                         R23 K104 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      429 GETIMPORT                        R24 K26 [UDim.new]
      431 LOADN                            R25 0
      432 MOVE                             R26 R5
      433 CALL                             R24 2 1
      434 SETTABLEKS                       R24 R23 K39 ["PaddingTop"]
      436 GETIMPORT                        R24 K26 [UDim.new]
      438 LOADN                            R25 0
      439 MOVE                             R26 R5
      440 CALL                             R24 2 1
      441 SETTABLEKS                       R24 R23 K40 ["PaddingBottom"]
      443 GETIMPORT                        R24 K26 [UDim.new]
      445 LOADN                            R25 0
      446 MOVE                             R26 R5
      447 CALL                             R24 2 1
      448 SETTABLEKS                       R24 R23 K58 ["PaddingLeft"]
      450 GETIMPORT                        R24 K26 [UDim.new]
      452 LOADN                            R25 0
      453 MOVE                             R26 R5
      454 CALL                             R24 2 1
      455 SETTABLEKS                       R24 R23 K59 ["PaddingRight"]
      457 CALL                             R21 2 1
      458 SETTABLEKS                       R21 R20 K98 ["ContainerPadding"]
      460 GETUPVAL                         R21 0
      461 GETTABLEKS                       R21 R21 K0 ["createElement"]
      463 LOADK                            R22 K42 ["UIListLayout"]
      464 DUPTABLE                         R23 K106 [{"SortOrder", "FillDirection", "HorizontalAlignment", "Padding"}]
      465 GETIMPORT                        R24 K45 [Enum.SortOrder.LayoutOrder]
      467 SETTABLEKS                       R24 R23 K43 ["SortOrder"]
      469 GETIMPORT                        R24 K48 [Enum.FillDirection.Vertical]
      471 SETTABLEKS                       R24 R23 K46 ["FillDirection"]
      473 GETIMPORT                        R24 K108 [Enum.HorizontalAlignment.Center]
      475 SETTABLEKS                       R24 R23 K105 ["HorizontalAlignment"]
      477 GETIMPORT                        R24 K26 [UDim.new]
      479 LOADN                            R25 0
      480 MOVE                             R26 R3
      481 CALL                             R24 2 1
      482 SETTABLEKS                       R24 R23 K49 ["Padding"]
      484 CALL                             R21 2 1
      485 SETTABLEKS                       R21 R20 K99 ["ContainerLayout"]
      487 GETUPVAL                         R21 0
      488 GETTABLEKS                       R21 R21 K0 ["createElement"]
      490 LOADK                            R22 K1 ["Frame"]
      491 DUPTABLE                         R23 K109 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"] = 1}]
      492 GETIMPORT                        R24 K111 [UDim2.fromOffset]
      494 LOADN                            R25 120
      495 LOADN                            R26 120
      496 CALL                             R24 2 1
      497 SETTABLEKS                       R24 R23 K2 ["Size"]
      499 GETIMPORT                        R24 K112 [Color3.new]
      501 LOADN                            R25 1
      502 LOADN                            R26 1
      503 LOADN                            R27 1
      504 CALL                             R24 3 1
      505 SETTABLEKS                       R24 R23 K93 ["BackgroundColor3"]
      507 DUPTABLE                         R24 K116 [{"QRContainerCorner", "QRContainerPadding", "QRImage"}]
      508 GETUPVAL                         R25 0
      509 GETTABLEKS                       R25 R25 K0 ["createElement"]
      511 LOADK                            R26 K22 ["UICorner"]
      512 DUPTABLE                         R27 K24 [{"CornerRadius"}]
      513 GETIMPORT                        R28 K26 [UDim.new]
      515 LOADN                            R29 0
      516 GETTABLEKS                       R30 R1 K27 ["Radius"]
      518 GETTABLEKS                       R30 R30 K117 ["Large"]
      520 CALL                             R28 2 1
      521 SETTABLEKS                       R28 R27 K23 ["CornerRadius"]
      523 CALL                             R25 2 1
      524 SETTABLEKS                       R25 R24 K113 ["QRContainerCorner"]
      526 GETUPVAL                         R25 0
      527 GETTABLEKS                       R25 R25 K0 ["createElement"]
      529 LOADK                            R26 K38 ["UIPadding"]
      530 DUPTABLE                         R27 K104 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      531 GETIMPORT                        R28 K26 [UDim.new]
      533 LOADN                            R29 0
      534 GETTABLEKS                       R30 R1 K49 ["Padding"]
      536 GETTABLEKS                       R30 R30 K28 ["Medium"]
      538 CALL                             R28 2 1
      539 SETTABLEKS                       R28 R27 K39 ["PaddingTop"]
      541 GETIMPORT                        R28 K26 [UDim.new]
      543 LOADN                            R29 0
      544 GETTABLEKS                       R30 R1 K49 ["Padding"]
      546 GETTABLEKS                       R30 R30 K28 ["Medium"]
      548 CALL                             R28 2 1
      549 SETTABLEKS                       R28 R27 K40 ["PaddingBottom"]
      551 GETIMPORT                        R28 K26 [UDim.new]
      553 LOADN                            R29 0
      554 GETTABLEKS                       R30 R1 K49 ["Padding"]
      556 GETTABLEKS                       R30 R30 K28 ["Medium"]
      558 CALL                             R28 2 1
      559 SETTABLEKS                       R28 R27 K58 ["PaddingLeft"]
      561 GETIMPORT                        R28 K26 [UDim.new]
      563 LOADN                            R29 0
      564 GETTABLEKS                       R30 R1 K49 ["Padding"]
      566 GETTABLEKS                       R30 R30 K28 ["Medium"]
      568 CALL                             R28 2 1
      569 SETTABLEKS                       R28 R27 K59 ["PaddingRight"]
      571 CALL                             R25 2 1
      572 SETTABLEKS                       R25 R24 K114 ["QRContainerPadding"]
      574 GETUPVAL                         R25 0
      575 GETTABLEKS                       R25 R25 K0 ["createElement"]
      577 LOADK                            R26 K118 ["ImageLabel"]
      578 DUPTABLE                         R27 K121 [{["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ScaleType"]}]
      579 GETIMPORT                        R28 K123 [UDim2.fromScale]
      581 LOADN                            R29 1
      582 LOADN                            R30 1
      583 CALL                             R28 2 1
      584 SETTABLEKS                       R28 R27 K2 ["Size"]
      586 SETTABLEKS                       R7 R27 K119 ["Image"]
      588 GETIMPORT                        R28 K125 [Enum.ScaleType.Fit]
      590 SETTABLEKS                       R28 R27 K120 ["ScaleType"]
      592 CALL                             R25 2 1
      593 SETTABLEKS                       R25 R24 K115 ["QRImage"]
      595 CALL                             R21 3 1
      596 SETTABLEKS                       R21 R20 K100 ["QRImageContainer"]
      598 GETUPVAL                         R21 0
      599 GETTABLEKS                       R21 R21 K0 ["createElement"]
      601 LOADK                            R22 K1 ["Frame"]
      602 DUPTABLE                         R23 K126 [{["Size"], ["BackgroundColor3"], ["BackgroundTransparency"], ["BorderSizePixel"] = 0, ["LayoutOrder"] = 2}]
      603 GETIMPORT                        R24 K11 [UDim2.new]
      605 LOADN                            R25 1
      606 LOADN                            R26 0
      607 LOADN                            R27 0
      608 GETTABLEKS                       R28 R1 K16 ["Stroke"]
      610 GETTABLEKS                       R28 R28 K37 ["Standard"]
      612 CALL                             R24 4 1
      613 SETTABLEKS                       R24 R23 K2 ["Size"]
      615 GETTABLEKS                       R24 R1 K34 ["DarkMode"]
      617 GETTABLEKS                       R24 R24 K16 ["Stroke"]
      619 GETTABLEKS                       R24 R24 K35 ["Default"]
      621 GETTABLEKS                       R24 R24 K36 ["Color3"]
      623 SETTABLEKS                       R24 R23 K93 ["BackgroundColor3"]
      625 GETTABLEKS                       R24 R1 K34 ["DarkMode"]
      627 GETTABLEKS                       R24 R24 K16 ["Stroke"]
      629 GETTABLEKS                       R24 R24 K35 ["Default"]
      631 GETTABLEKS                       R24 R24 K32 ["Transparency"]
      633 SETTABLEKS                       R24 R23 K4 ["BackgroundTransparency"]
      635 CALL                             R21 2 1
      636 SETTABLEKS                       R21 R20 K101 ["Divider"]
      638 GETUPVAL                         R21 0
      639 GETTABLEKS                       R21 R21 K0 ["createElement"]
      641 GETUPVAL                         R23 2
      642 JUMPIFNOT                        R23 ; [+2]
      643 LOADK                            R22 K127 ["TextBox"]
      644 JUMP                             ; [+1]
      645 LOADK                            R22 K63 ["TextLabel"]
      646 DUPTABLE                         R23 K130 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextEditable"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["LayoutOrder"] = 3}]
      647 GETIMPORT                        R24 K11 [UDim2.new]
      649 LOADN                            R25 1
      650 LOADN                            R26 0
      651 LOADN                            R27 0
      652 LOADN                            R28 0
      653 CALL                             R24 4 1
      654 SETTABLEKS                       R24 R23 K2 ["Size"]
      656 GETIMPORT                        R24 K14 [Enum.AutomaticSize.Y]
      658 SETTABLEKS                       R24 R23 K3 ["AutomaticSize"]
      660 GETTABLEKS                       R24 R0 K131 ["code"]
      662 SETTABLEKS                       R24 R23 K64 ["Text"]
      664 GETUPVAL                         R25 2
      665 JUMPIFNOT                        R25 ; [+2]
      666 LOADB                            R24 0
      667 JUMP                             ; [+1]
      668 LOADNIL                          R24
      669 SETTABLEKS                       R24 R23 K128 ["TextEditable"]
      671 GETTABLEKS                       R24 R1 K34 ["DarkMode"]
      673 GETTABLEKS                       R24 R24 K74 ["Content"]
      675 GETTABLEKS                       R24 R24 K75 ["Emphasis"]
      677 GETTABLEKS                       R24 R24 K36 ["Color3"]
      679 SETTABLEKS                       R24 R23 K65 ["TextColor3"]
      681 GETIMPORT                        R24 K77 [Enum.Font.BuilderSansBold]
      683 SETTABLEKS                       R24 R23 K66 ["Font"]
      685 GETTABLEKS                       R24 R1 K78 ["Typography"]
      687 GETTABLEKS                       R24 R24 K132 ["HeadingLarge"]
      689 GETTABLEKS                       R24 R24 K80 ["FontSize"]
      691 SETTABLEKS                       R24 R23 K67 ["TextSize"]
      693 GETIMPORT                        R24 K133 [Enum.TextXAlignment.Center]
      695 SETTABLEKS                       R24 R23 K68 ["TextXAlignment"]
      697 CALL                             R21 2 1
      698 SETTABLEKS                       R21 R20 K102 ["CodeLabel"]
      700 CALL                             R17 3 1
      701 SETTABLEKS                       R17 R16 K91 ["QRContainer"]
      703 CALL                             R13 3 1
      704 SETTABLEKS                       R13 R12 K20 ["QRSection"]
      706 CALL                             R9 3 -1
      707 RETURN                           R9 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["AbsoluteContentSize"]
        3 GETTABLEKS                       R3 R3 K1 ["Y"]
        5 GETUPVAL                         R4 1
        6 ADD                              R2 R3 R4
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useContext"]
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K1 ["Context"]
        8 CALL                             R2 1 1
        9 GETTABLEKS                       R3 R0 K2 ["resolvedQrImage"]
       11 GETTABLEKS                       R4 R1 K3 ["Margin"]
       13 GETTABLEKS                       R4 R4 K4 ["Large"]
       15 GETTABLEKS                       R5 R1 K5 ["Padding"]
       17 GETTABLEKS                       R5 R5 K6 ["XLarge"]
       19 GETTABLEKS                       R6 R1 K5 ["Padding"]
       21 GETTABLEKS                       R6 R6 K6 ["XLarge"]
       23 GETTABLEKS                       R7 R1 K5 ["Padding"]
       25 GETTABLEKS                       R7 R7 K7 ["XXLarge"]
       27 GETTABLEKS                       R8 R0 K8 ["isNarrow"]
       29 JUMPIFNOT                        R8 ; [+129]
       30 GETTABLEKS                       R8 R0 K9 ["onMinHeightChanged"]
       32 GETUPVAL                         R9 1
       33 GETTABLEKS                       R9 R9 K10 ["createElement"]
       35 LOADK                            R10 K11 ["Frame"]
       36 DUPTABLE                         R11 K18 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
       37 GETTABLEKS                       R12 R0 K12 ["Position"]
       39 SETTABLEKS                       R12 R11 K12 ["Position"]
       41 GETTABLEKS                       R12 R0 K13 ["Size"]
       43 SETTABLEKS                       R12 R11 K13 ["Size"]
       45 DUPTABLE                         R12 K21 [{"OuterPadding", "Column"}]
       46 GETUPVAL                         R13 1
       47 GETTABLEKS                       R13 R13 K10 ["createElement"]
       49 LOADK                            R14 K22 ["UIPadding"]
       50 DUPTABLE                         R15 K26 [{"PaddingBottom", "PaddingLeft", "PaddingRight"}]
       51 GETIMPORT                        R16 K29 [UDim.new]
       53 LOADN                            R17 0
       54 MOVE                             R18 R4
       55 CALL                             R16 2 1
       56 SETTABLEKS                       R16 R15 K23 ["PaddingBottom"]
       58 GETIMPORT                        R16 K29 [UDim.new]
       60 LOADN                            R17 0
       61 MOVE                             R18 R4
       62 CALL                             R16 2 1
       63 SETTABLEKS                       R16 R15 K24 ["PaddingLeft"]
       65 GETIMPORT                        R16 K29 [UDim.new]
       67 LOADN                            R17 0
       68 MOVE                             R18 R4
       69 CALL                             R16 2 1
       70 SETTABLEKS                       R16 R15 K25 ["PaddingRight"]
       72 CALL                             R13 2 1
       73 SETTABLEKS                       R13 R12 K19 ["OuterPadding"]
       75 GETUPVAL                         R13 1
       76 GETTABLEKS                       R13 R13 K10 ["createElement"]
       78 LOADK                            R14 K11 ["Frame"]
       79 DUPTABLE                         R15 K31 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
       80 GETIMPORT                        R16 K33 [UDim2.new]
       82 LOADN                            R17 1
       83 LOADN                            R18 0
       84 LOADN                            R19 0
       85 LOADN                            R20 0
       86 CALL                             R16 4 1
       87 SETTABLEKS                       R16 R15 K13 ["Size"]
       89 GETIMPORT                        R16 K36 [Enum.AutomaticSize.Y]
       91 SETTABLEKS                       R16 R15 K30 ["AutomaticSize"]
       93 DUPTABLE                         R16 K40 [{"ColumnLayout", "QuickSignInCard", "Terms"}]
       94 GETUPVAL                         R17 1
       95 GETTABLEKS                       R17 R17 K10 ["createElement"]
       97 LOADK                            R18 K41 ["UIListLayout"]
       98 NEWTABLE                         R19 4 0
      100 GETIMPORT                        R20 K44 [Enum.SortOrder.LayoutOrder]
      102 SETTABLEKS                       R20 R19 K42 ["SortOrder"]
      104 GETIMPORT                        R20 K47 [Enum.FillDirection.Vertical]
      106 SETTABLEKS                       R20 R19 K45 ["FillDirection"]
      108 GETIMPORT                        R20 K29 [UDim.new]
      110 LOADN                            R21 0
      111 GETTABLEKS                       R22 R1 K5 ["Padding"]
      113 GETTABLEKS                       R22 R22 K7 ["XXLarge"]
      115 CALL                             R20 2 1
      116 SETTABLEKS                       R20 R19 K5 ["Padding"]
      118 GETUPVAL                         R20 1
      119 GETTABLEKS                       R20 R20 K48 ["Change"]
      121 GETTABLEKS                       R20 R20 K49 ["AbsoluteContentSize"]
      123 JUMPIFNOT                        R8 ; [+4]
      124 NEWCLOSURE                       R21 P0
      125 CAPTURE                          VAL R8
      126 CAPTURE                          VAL R4
      127 JUMP                             ; [+1]
      128 LOADNIL                          R21
      129 SETTABLE                         R21 R19 R20
      130 CALL                             R17 2 1
      131 SETTABLEKS                       R17 R16 K37 ["ColumnLayout"]
      133 GETUPVAL                         R17 3
      134 MOVE                             R18 R0
      135 MOVE                             R19 R1
      136 MOVE                             R20 R2
      137 MOVE                             R21 R5
      138 MOVE                             R22 R6
      139 MOVE                             R23 R7
      140 MOVE                             R24 R4
      141 MOVE                             R25 R3
      142 LOADB                            R26 1
      143 CALL                             R17 9 1
      144 SETTABLEKS                       R17 R16 K38 ["QuickSignInCard"]
      146 GETUPVAL                         R17 1
      147 GETTABLEKS                       R17 R17 K10 ["createElement"]
      149 GETUPVAL                         R18 4
      150 DUPTABLE                         R19 K52 [{["layout"] = "inline"}]
      151 CALL                             R17 2 1
      152 SETTABLEKS                       R17 R16 K39 ["Terms"]
      154 CALL                             R13 3 1
      155 SETTABLEKS                       R13 R12 K20 ["Column"]
      157 CALL                             R9 3 -1
      158 RETURN                           R9 -1
      159 GETUPVAL                         R8 1
      160 GETTABLEKS                       R8 R8 K10 ["createElement"]
      162 LOADK                            R9 K11 ["Frame"]
      163 DUPTABLE                         R10 K18 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      164 GETTABLEKS                       R11 R0 K12 ["Position"]
      166 SETTABLEKS                       R11 R10 K12 ["Position"]
      168 GETTABLEKS                       R11 R0 K13 ["Size"]
      170 SETTABLEKS                       R11 R10 K13 ["Size"]
      172 DUPTABLE                         R11 K53 [{"OuterPadding", "QuickSignInCard"}]
      173 GETUPVAL                         R12 1
      174 GETTABLEKS                       R12 R12 K10 ["createElement"]
      176 LOADK                            R13 K22 ["UIPadding"]
      177 DUPTABLE                         R14 K55 [{"PaddingTop", "PaddingBottom"}]
      178 GETIMPORT                        R15 K29 [UDim.new]
      180 LOADN                            R16 0
      181 MOVE                             R17 R4
      182 CALL                             R15 2 1
      183 SETTABLEKS                       R15 R14 K54 ["PaddingTop"]
      185 GETIMPORT                        R15 K29 [UDim.new]
      187 LOADN                            R16 0
      188 MOVE                             R17 R4
      189 CALL                             R15 2 1
      190 SETTABLEKS                       R15 R14 K23 ["PaddingBottom"]
      192 CALL                             R12 2 1
      193 SETTABLEKS                       R12 R11 K19 ["OuterPadding"]
      195 GETUPVAL                         R12 3
      196 MOVE                             R13 R0
      197 MOVE                             R14 R1
      198 MOVE                             R15 R2
      199 MOVE                             R16 R5
      200 MOVE                             R17 R6
      201 MOVE                             R18 R7
      202 MOVE                             R19 R4
      203 MOVE                             R20 R3
      204 LOADB                            R21 0
      205 CALL                             R12 9 1
      206 SETTABLEKS                       R12 R11 K38 ["QuickSignInCard"]
      208 CALL                             R8 3 -1
      209 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["LoginPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Hooks"]
       23 GETTABLEKS                       R3 R3 K10 ["useTokens"]
       25 GETTABLEKS                       R4 R2 K11 ["Utility"]
       27 GETTABLEKS                       R4 R4 K12 ["normalizeFontFace"]
       29 GETIMPORT                        R5 K5 [require]
       31 GETTABLEKS                       R6 R0 K6 ["Packages"]
       33 GETTABLEKS                       R6 R6 K13 ["StudioFoundation"]
       35 CALL                             R5 1 1
       36 GETTABLEKS                       R6 R5 K14 ["Contexts"]
       38 GETTABLEKS                       R6 R6 K15 ["Localization"]
       40 GETIMPORT                        R7 K5 [require]
       42 GETIMPORT                        R8 K1 [script]
       44 GETTABLEKS                       R8 R8 K16 ["Parent"]
       46 GETTABLEKS                       R8 R8 K17 ["TermsPrivacyLinks"]
       48 CALL                             R7 1 1
       49 GETIMPORT                        R8 K19 [game]
       51 LOADK                            R10 K20 ["StudioLoginPageQuickSignInCodeCopiable"]
       52 LOADB                            R11 0
       53 NAMECALL                         R8 R8 K21 ["DefineFastFlag"]
       55 CALL                             R8 3 1
       56 DUPCLOSURE                       R9 K22 [PROTO_1]
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R4
       59 CAPTURE                          VAL R8
       60 DUPCLOSURE                       R10 K23 [PROTO_3]
       61 CAPTURE                          VAL R3
       62 CAPTURE                          VAL R1
       63 CAPTURE                          VAL R6
       64 CAPTURE                          VAL R9
       65 CAPTURE                          VAL R7
       66 RETURN                           R10 1
