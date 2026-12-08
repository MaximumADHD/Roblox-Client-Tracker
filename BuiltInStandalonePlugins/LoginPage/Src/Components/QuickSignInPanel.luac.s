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
        5 JUMPIFNOT                        R8 ; [+6]
        6 GETIMPORT                        R12 K11 [UDim2.fromScale]
        8 LOADN                            R13 1
        9 LOADN                            R14 0
       10 CALL                             R12 2 1
       11 JUMP                             ; [+5]
       12 GETIMPORT                        R12 K11 [UDim2.fromScale]
       14 LOADN                            R13 1
       15 LOADN                            R14 1
       16 CALL                             R12 2 1
       17 SETTABLEKS                       R12 R11 K2 ["Size"]
       19 JUMPIFNOT                        R8 ; [+3]
       20 GETIMPORT                        R12 K14 [Enum.AutomaticSize.Y]
       22 JUMP                             ; [+1]
       23 LOADNIL                          R12
       24 SETTABLEKS                       R12 R11 K3 ["AutomaticSize"]
       26 DUPTABLE                         R12 K21 [{"Corner", "Stroke", "ContentPadding", "Layout", "HeadingBody", "QRSection"}]
       27 GETUPVAL                         R13 0
       28 GETTABLEKS                       R13 R13 K0 ["createElement"]
       30 LOADK                            R14 K22 ["UICorner"]
       31 DUPTABLE                         R15 K24 [{"CornerRadius"}]
       32 GETIMPORT                        R16 K27 [UDim.new]
       34 LOADN                            R17 0
       35 GETTABLEKS                       R18 R1 K28 ["Radius"]
       37 GETTABLEKS                       R18 R18 K29 ["Medium"]
       39 CALL                             R16 2 1
       40 SETTABLEKS                       R16 R15 K23 ["CornerRadius"]
       42 CALL                             R13 2 1
       43 SETTABLEKS                       R13 R12 K15 ["Corner"]
       45 GETUPVAL                         R13 0
       46 GETTABLEKS                       R13 R13 K0 ["createElement"]
       48 LOADK                            R14 K30 ["UIStroke"]
       49 DUPTABLE                         R15 K34 [{"Color", "Thickness", "Transparency"}]
       50 GETTABLEKS                       R16 R1 K35 ["DarkMode"]
       52 GETTABLEKS                       R16 R16 K16 ["Stroke"]
       54 GETTABLEKS                       R16 R16 K36 ["Default"]
       56 GETTABLEKS                       R16 R16 K37 ["Color3"]
       58 SETTABLEKS                       R16 R15 K31 ["Color"]
       60 GETTABLEKS                       R16 R1 K16 ["Stroke"]
       62 GETTABLEKS                       R16 R16 K38 ["Standard"]
       64 SETTABLEKS                       R16 R15 K32 ["Thickness"]
       66 GETTABLEKS                       R16 R1 K35 ["DarkMode"]
       68 GETTABLEKS                       R16 R16 K16 ["Stroke"]
       70 GETTABLEKS                       R16 R16 K36 ["Default"]
       72 GETTABLEKS                       R16 R16 K33 ["Transparency"]
       74 SETTABLEKS                       R16 R15 K33 ["Transparency"]
       76 CALL                             R13 2 1
       77 SETTABLEKS                       R13 R12 K16 ["Stroke"]
       79 GETUPVAL                         R13 0
       80 GETTABLEKS                       R13 R13 K0 ["createElement"]
       82 LOADK                            R14 K39 ["UIPadding"]
       83 DUPTABLE                         R15 K42 [{"PaddingTop", "PaddingBottom"}]
       84 GETIMPORT                        R16 K27 [UDim.new]
       86 LOADN                            R17 0
       87 MOVE                             R18 R3
       88 CALL                             R16 2 1
       89 SETTABLEKS                       R16 R15 K40 ["PaddingTop"]
       91 GETIMPORT                        R16 K27 [UDim.new]
       93 LOADN                            R17 0
       94 MOVE                             R18 R3
       95 CALL                             R16 2 1
       96 SETTABLEKS                       R16 R15 K41 ["PaddingBottom"]
       98 CALL                             R13 2 1
       99 SETTABLEKS                       R13 R12 K17 ["ContentPadding"]
      101 GETUPVAL                         R13 0
      102 GETTABLEKS                       R13 R13 K0 ["createElement"]
      104 LOADK                            R14 K43 ["UIListLayout"]
      105 NEWTABLE                         R15 4 0
      107 GETIMPORT                        R16 K46 [Enum.SortOrder.LayoutOrder]
      109 SETTABLEKS                       R16 R15 K44 ["SortOrder"]
      111 GETIMPORT                        R16 K49 [Enum.FillDirection.Vertical]
      113 SETTABLEKS                       R16 R15 K47 ["FillDirection"]
      115 GETIMPORT                        R16 K27 [UDim.new]
      117 LOADN                            R17 0
      118 MOVE                             R18 R4
      119 CALL                             R16 2 1
      120 SETTABLEKS                       R16 R15 K50 ["Padding"]
      122 GETUPVAL                         R16 0
      123 GETTABLEKS                       R16 R16 K51 ["Change"]
      125 GETTABLEKS                       R16 R16 K52 ["AbsoluteContentSize"]
      127 JUMPIFNOT                        R8 ; [+2]
      128 LOADNIL                          R17
      129 JUMP                             ; [+4]
      130 NEWCLOSURE                       R17 P0
      131 CAPTURE                          VAL R0
      132 CAPTURE                          VAL R3
      133 CAPTURE                          VAL R6
      134 SETTABLE                         R17 R15 R16
      135 CALL                             R13 2 1
      136 SETTABLEKS                       R13 R12 K18 ["Layout"]
      138 GETUPVAL                         R13 0
      139 GETTABLEKS                       R13 R13 K0 ["createElement"]
      141 LOADK                            R14 K1 ["Frame"]
      142 DUPTABLE                         R15 K53 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"] = 1}]
      143 GETIMPORT                        R16 K11 [UDim2.fromScale]
      145 LOADN                            R17 1
      146 LOADN                            R18 0
      147 CALL                             R16 2 1
      148 SETTABLEKS                       R16 R15 K2 ["Size"]
      150 GETIMPORT                        R16 K14 [Enum.AutomaticSize.Y]
      152 SETTABLEKS                       R16 R15 K3 ["AutomaticSize"]
      154 DUPTABLE                         R16 K58 [{"HeadingBodyPadding", "HeadingBodyLayout", "Heading", "Body"}]
      155 GETUPVAL                         R17 0
      156 GETTABLEKS                       R17 R17 K0 ["createElement"]
      158 LOADK                            R18 K39 ["UIPadding"]
      159 DUPTABLE                         R19 K61 [{"PaddingLeft", "PaddingRight"}]
      160 GETIMPORT                        R20 K27 [UDim.new]
      162 LOADN                            R21 0
      163 MOVE                             R22 R3
      164 CALL                             R20 2 1
      165 SETTABLEKS                       R20 R19 K59 ["PaddingLeft"]
      167 GETIMPORT                        R20 K27 [UDim.new]
      169 LOADN                            R21 0
      170 MOVE                             R22 R3
      171 CALL                             R20 2 1
      172 SETTABLEKS                       R20 R19 K60 ["PaddingRight"]
      174 CALL                             R17 2 1
      175 SETTABLEKS                       R17 R16 K54 ["HeadingBodyPadding"]
      177 GETUPVAL                         R17 0
      178 GETTABLEKS                       R17 R17 K0 ["createElement"]
      180 LOADK                            R18 K43 ["UIListLayout"]
      181 DUPTABLE                         R19 K62 [{"SortOrder", "FillDirection", "Padding"}]
      182 GETIMPORT                        R20 K46 [Enum.SortOrder.LayoutOrder]
      184 SETTABLEKS                       R20 R19 K44 ["SortOrder"]
      186 GETIMPORT                        R20 K49 [Enum.FillDirection.Vertical]
      188 SETTABLEKS                       R20 R19 K47 ["FillDirection"]
      190 GETIMPORT                        R20 K27 [UDim.new]
      192 LOADN                            R21 0
      193 GETTABLEKS                       R22 R1 K50 ["Padding"]
      195 GETTABLEKS                       R22 R22 K63 ["XSmall"]
      197 CALL                             R20 2 1
      198 SETTABLEKS                       R20 R19 K50 ["Padding"]
      200 CALL                             R17 2 1
      201 SETTABLEKS                       R17 R16 K55 ["HeadingBodyLayout"]
      203 GETUPVAL                         R17 0
      204 GETTABLEKS                       R17 R17 K0 ["createElement"]
      206 LOADK                            R18 K64 ["TextLabel"]
      207 DUPTABLE                         R19 K72 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["TextWrapped"] = True, ["LayoutOrder"] = 1}]
      208 GETIMPORT                        R20 K11 [UDim2.fromScale]
      210 LOADN                            R21 1
      211 LOADN                            R22 0
      212 CALL                             R20 2 1
      213 SETTABLEKS                       R20 R19 K2 ["Size"]
      215 GETIMPORT                        R20 K14 [Enum.AutomaticSize.Y]
      217 SETTABLEKS                       R20 R19 K3 ["AutomaticSize"]
      219 LOADK                            R22 K56 ["Heading"]
      220 LOADK                            R23 K73 ["QuickSignIn"]
      221 NAMECALL                         R20 R2 K74 ["getText"]
      223 CALL                             R20 3 1
      224 SETTABLEKS                       R20 R19 K65 ["Text"]
      226 GETTABLEKS                       R20 R1 K35 ["DarkMode"]
      228 GETTABLEKS                       R20 R20 K75 ["Content"]
      230 GETTABLEKS                       R20 R20 K76 ["Emphasis"]
      232 GETTABLEKS                       R20 R20 K37 ["Color3"]
      234 SETTABLEKS                       R20 R19 K66 ["TextColor3"]
      236 GETIMPORT                        R20 K78 [Enum.Font.BuilderSansBold]
      238 SETTABLEKS                       R20 R19 K67 ["Font"]
      240 GETTABLEKS                       R20 R1 K79 ["Typography"]
      242 GETTABLEKS                       R20 R20 K80 ["HeadingSmall"]
      244 GETTABLEKS                       R20 R20 K81 ["FontSize"]
      246 SETTABLEKS                       R20 R19 K68 ["TextSize"]
      248 GETIMPORT                        R20 K83 [Enum.TextXAlignment.Left]
      250 SETTABLEKS                       R20 R19 K69 ["TextXAlignment"]
      252 CALL                             R17 2 1
      253 SETTABLEKS                       R17 R16 K56 ["Heading"]
      255 GETUPVAL                         R17 0
      256 GETTABLEKS                       R17 R17 K0 ["createElement"]
      258 LOADK                            R18 K64 ["TextLabel"]
      259 DUPTABLE                         R19 K86 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextColor3"], ["FontFace"], ["TextSize"], ["TextXAlignment"], ["TextWrapped"] = True, ["LayoutOrder"] = 2}]
      260 GETIMPORT                        R20 K11 [UDim2.fromScale]
      262 LOADN                            R21 1
      263 LOADN                            R22 0
      264 CALL                             R20 2 1
      265 SETTABLEKS                       R20 R19 K2 ["Size"]
      267 GETIMPORT                        R20 K14 [Enum.AutomaticSize.Y]
      269 SETTABLEKS                       R20 R19 K3 ["AutomaticSize"]
      271 LOADK                            R22 K87 ["Label"]
      272 LOADK                            R23 K88 ["QuickSignInInstructions"]
      273 NAMECALL                         R20 R2 K74 ["getText"]
      275 CALL                             R20 3 1
      276 SETTABLEKS                       R20 R19 K65 ["Text"]
      278 GETTABLEKS                       R20 R1 K35 ["DarkMode"]
      280 GETTABLEKS                       R20 R20 K75 ["Content"]
      282 GETTABLEKS                       R20 R20 K36 ["Default"]
      284 GETTABLEKS                       R20 R20 K37 ["Color3"]
      286 SETTABLEKS                       R20 R19 K66 ["TextColor3"]
      288 GETUPVAL                         R20 1
      289 GETTABLEKS                       R21 R1 K79 ["Typography"]
      291 GETTABLEKS                       R21 R21 K89 ["BodyLarge"]
      293 GETTABLEKS                       R21 R21 K67 ["Font"]
      295 CALL                             R20 1 1
      296 SETTABLEKS                       R20 R19 K84 ["FontFace"]
      298 GETTABLEKS                       R20 R1 K79 ["Typography"]
      300 GETTABLEKS                       R20 R20 K89 ["BodyLarge"]
      302 GETTABLEKS                       R20 R20 K81 ["FontSize"]
      304 SETTABLEKS                       R20 R19 K68 ["TextSize"]
      306 GETIMPORT                        R20 K83 [Enum.TextXAlignment.Left]
      308 SETTABLEKS                       R20 R19 K69 ["TextXAlignment"]
      310 CALL                             R17 2 1
      311 SETTABLEKS                       R17 R16 K57 ["Body"]
      313 CALL                             R13 3 1
      314 SETTABLEKS                       R13 R12 K19 ["HeadingBody"]
      316 GETUPVAL                         R13 0
      317 GETTABLEKS                       R13 R13 K0 ["createElement"]
      319 LOADK                            R14 K1 ["Frame"]
      320 DUPTABLE                         R15 K90 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"] = 2}]
      321 GETIMPORT                        R16 K11 [UDim2.fromScale]
      323 LOADN                            R17 1
      324 LOADN                            R18 0
      325 CALL                             R16 2 1
      326 SETTABLEKS                       R16 R15 K2 ["Size"]
      328 GETIMPORT                        R16 K14 [Enum.AutomaticSize.Y]
      330 SETTABLEKS                       R16 R15 K3 ["AutomaticSize"]
      332 DUPTABLE                         R16 K93 [{"QRSectionPadding", "QRContainer"}]
      333 GETUPVAL                         R17 0
      334 GETTABLEKS                       R17 R17 K0 ["createElement"]
      336 LOADK                            R18 K39 ["UIPadding"]
      337 DUPTABLE                         R19 K61 [{"PaddingLeft", "PaddingRight"}]
      338 GETIMPORT                        R20 K27 [UDim.new]
      340 LOADN                            R21 0
      341 MOVE                             R22 R3
      342 CALL                             R20 2 1
      343 SETTABLEKS                       R20 R19 K59 ["PaddingLeft"]
      345 GETIMPORT                        R20 K27 [UDim.new]
      347 LOADN                            R21 0
      348 MOVE                             R22 R3
      349 CALL                             R20 2 1
      350 SETTABLEKS                       R20 R19 K60 ["PaddingRight"]
      352 CALL                             R17 2 1
      353 SETTABLEKS                       R17 R16 K91 ["QRSectionPadding"]
      355 GETUPVAL                         R17 0
      356 GETTABLEKS                       R17 R17 K0 ["createElement"]
      358 LOADK                            R18 K1 ["Frame"]
      359 DUPTABLE                         R19 K95 [{["Size"], ["AutomaticSize"], ["BackgroundColor3"], ["BackgroundTransparency"], ["BorderSizePixel"] = 0}]
      360 GETIMPORT                        R20 K11 [UDim2.fromScale]
      362 LOADN                            R21 1
      363 LOADN                            R22 0
      364 CALL                             R20 2 1
      365 SETTABLEKS                       R20 R19 K2 ["Size"]
      367 GETIMPORT                        R20 K14 [Enum.AutomaticSize.Y]
      369 SETTABLEKS                       R20 R19 K3 ["AutomaticSize"]
      371 GETTABLEKS                       R20 R1 K35 ["DarkMode"]
      373 GETTABLEKS                       R20 R20 K96 ["Shift"]
      375 GETTABLEKS                       R20 R20 K97 ["Shift_100"]
      377 GETTABLEKS                       R20 R20 K37 ["Color3"]
      379 SETTABLEKS                       R20 R19 K94 ["BackgroundColor3"]
      381 GETTABLEKS                       R20 R1 K35 ["DarkMode"]
      383 GETTABLEKS                       R20 R20 K96 ["Shift"]
      385 GETTABLEKS                       R20 R20 K97 ["Shift_100"]
      387 GETTABLEKS                       R20 R20 K33 ["Transparency"]
      389 SETTABLEKS                       R20 R19 K4 ["BackgroundTransparency"]
      391 DUPTABLE                         R20 K104 [{"ContainerCorner", "ContainerPadding", "ContainerLayout", "QRImageContainer", "Divider", "CodeLabel"}]
      392 GETUPVAL                         R21 0
      393 GETTABLEKS                       R21 R21 K0 ["createElement"]
      395 LOADK                            R22 K22 ["UICorner"]
      396 DUPTABLE                         R23 K24 [{"CornerRadius"}]
      397 GETIMPORT                        R24 K27 [UDim.new]
      399 LOADN                            R25 0
      400 GETTABLEKS                       R26 R1 K28 ["Radius"]
      402 GETTABLEKS                       R26 R26 K29 ["Medium"]
      404 CALL                             R24 2 1
      405 SETTABLEKS                       R24 R23 K23 ["CornerRadius"]
      407 CALL                             R21 2 1
      408 SETTABLEKS                       R21 R20 K98 ["ContainerCorner"]
      410 GETUPVAL                         R21 0
      411 GETTABLEKS                       R21 R21 K0 ["createElement"]
      413 LOADK                            R22 K39 ["UIPadding"]
      414 DUPTABLE                         R23 K105 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      415 GETIMPORT                        R24 K27 [UDim.new]
      417 LOADN                            R25 0
      418 MOVE                             R26 R5
      419 CALL                             R24 2 1
      420 SETTABLEKS                       R24 R23 K40 ["PaddingTop"]
      422 GETIMPORT                        R24 K27 [UDim.new]
      424 LOADN                            R25 0
      425 MOVE                             R26 R5
      426 CALL                             R24 2 1
      427 SETTABLEKS                       R24 R23 K41 ["PaddingBottom"]
      429 GETIMPORT                        R24 K27 [UDim.new]
      431 LOADN                            R25 0
      432 MOVE                             R26 R5
      433 CALL                             R24 2 1
      434 SETTABLEKS                       R24 R23 K59 ["PaddingLeft"]
      436 GETIMPORT                        R24 K27 [UDim.new]
      438 LOADN                            R25 0
      439 MOVE                             R26 R5
      440 CALL                             R24 2 1
      441 SETTABLEKS                       R24 R23 K60 ["PaddingRight"]
      443 CALL                             R21 2 1
      444 SETTABLEKS                       R21 R20 K99 ["ContainerPadding"]
      446 GETUPVAL                         R21 0
      447 GETTABLEKS                       R21 R21 K0 ["createElement"]
      449 LOADK                            R22 K43 ["UIListLayout"]
      450 DUPTABLE                         R23 K107 [{"SortOrder", "FillDirection", "HorizontalAlignment", "Padding"}]
      451 GETIMPORT                        R24 K46 [Enum.SortOrder.LayoutOrder]
      453 SETTABLEKS                       R24 R23 K44 ["SortOrder"]
      455 GETIMPORT                        R24 K49 [Enum.FillDirection.Vertical]
      457 SETTABLEKS                       R24 R23 K47 ["FillDirection"]
      459 GETIMPORT                        R24 K109 [Enum.HorizontalAlignment.Center]
      461 SETTABLEKS                       R24 R23 K106 ["HorizontalAlignment"]
      463 GETIMPORT                        R24 K27 [UDim.new]
      465 LOADN                            R25 0
      466 MOVE                             R26 R3
      467 CALL                             R24 2 1
      468 SETTABLEKS                       R24 R23 K50 ["Padding"]
      470 CALL                             R21 2 1
      471 SETTABLEKS                       R21 R20 K100 ["ContainerLayout"]
      473 GETUPVAL                         R21 0
      474 GETTABLEKS                       R21 R21 K0 ["createElement"]
      476 LOADK                            R22 K1 ["Frame"]
      477 DUPTABLE                         R23 K110 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"] = 1}]
      478 GETIMPORT                        R24 K112 [UDim2.fromOffset]
      480 LOADN                            R25 120
      481 LOADN                            R26 120
      482 CALL                             R24 2 1
      483 SETTABLEKS                       R24 R23 K2 ["Size"]
      485 GETIMPORT                        R24 K113 [Color3.new]
      487 LOADN                            R25 1
      488 LOADN                            R26 1
      489 LOADN                            R27 1
      490 CALL                             R24 3 1
      491 SETTABLEKS                       R24 R23 K94 ["BackgroundColor3"]
      493 DUPTABLE                         R24 K117 [{"QRContainerCorner", "QRContainerPadding", "QRImage"}]
      494 GETUPVAL                         R25 0
      495 GETTABLEKS                       R25 R25 K0 ["createElement"]
      497 LOADK                            R26 K22 ["UICorner"]
      498 DUPTABLE                         R27 K24 [{"CornerRadius"}]
      499 GETIMPORT                        R28 K27 [UDim.new]
      501 LOADN                            R29 0
      502 GETTABLEKS                       R30 R1 K28 ["Radius"]
      504 GETTABLEKS                       R30 R30 K118 ["Large"]
      506 CALL                             R28 2 1
      507 SETTABLEKS                       R28 R27 K23 ["CornerRadius"]
      509 CALL                             R25 2 1
      510 SETTABLEKS                       R25 R24 K114 ["QRContainerCorner"]
      512 GETUPVAL                         R25 0
      513 GETTABLEKS                       R25 R25 K0 ["createElement"]
      515 LOADK                            R26 K39 ["UIPadding"]
      516 DUPTABLE                         R27 K105 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      517 GETIMPORT                        R28 K27 [UDim.new]
      519 LOADN                            R29 0
      520 GETTABLEKS                       R30 R1 K50 ["Padding"]
      522 GETTABLEKS                       R30 R30 K29 ["Medium"]
      524 CALL                             R28 2 1
      525 SETTABLEKS                       R28 R27 K40 ["PaddingTop"]
      527 GETIMPORT                        R28 K27 [UDim.new]
      529 LOADN                            R29 0
      530 GETTABLEKS                       R30 R1 K50 ["Padding"]
      532 GETTABLEKS                       R30 R30 K29 ["Medium"]
      534 CALL                             R28 2 1
      535 SETTABLEKS                       R28 R27 K41 ["PaddingBottom"]
      537 GETIMPORT                        R28 K27 [UDim.new]
      539 LOADN                            R29 0
      540 GETTABLEKS                       R30 R1 K50 ["Padding"]
      542 GETTABLEKS                       R30 R30 K29 ["Medium"]
      544 CALL                             R28 2 1
      545 SETTABLEKS                       R28 R27 K59 ["PaddingLeft"]
      547 GETIMPORT                        R28 K27 [UDim.new]
      549 LOADN                            R29 0
      550 GETTABLEKS                       R30 R1 K50 ["Padding"]
      552 GETTABLEKS                       R30 R30 K29 ["Medium"]
      554 CALL                             R28 2 1
      555 SETTABLEKS                       R28 R27 K60 ["PaddingRight"]
      557 CALL                             R25 2 1
      558 SETTABLEKS                       R25 R24 K115 ["QRContainerPadding"]
      560 GETUPVAL                         R25 0
      561 GETTABLEKS                       R25 R25 K0 ["createElement"]
      563 LOADK                            R26 K119 ["ImageLabel"]
      564 DUPTABLE                         R27 K122 [{["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ScaleType"]}]
      565 GETIMPORT                        R28 K11 [UDim2.fromScale]
      567 LOADN                            R29 1
      568 LOADN                            R30 1
      569 CALL                             R28 2 1
      570 SETTABLEKS                       R28 R27 K2 ["Size"]
      572 SETTABLEKS                       R7 R27 K120 ["Image"]
      574 GETIMPORT                        R28 K124 [Enum.ScaleType.Fit]
      576 SETTABLEKS                       R28 R27 K121 ["ScaleType"]
      578 CALL                             R25 2 1
      579 SETTABLEKS                       R25 R24 K116 ["QRImage"]
      581 CALL                             R21 3 1
      582 SETTABLEKS                       R21 R20 K101 ["QRImageContainer"]
      584 GETUPVAL                         R21 0
      585 GETTABLEKS                       R21 R21 K0 ["createElement"]
      587 LOADK                            R22 K1 ["Frame"]
      588 DUPTABLE                         R23 K125 [{["Size"], ["BackgroundColor3"], ["BackgroundTransparency"], ["BorderSizePixel"] = 0, ["LayoutOrder"] = 2}]
      589 GETIMPORT                        R24 K126 [UDim2.new]
      591 LOADN                            R25 1
      592 LOADN                            R26 0
      593 LOADN                            R27 0
      594 GETTABLEKS                       R28 R1 K16 ["Stroke"]
      596 GETTABLEKS                       R28 R28 K38 ["Standard"]
      598 CALL                             R24 4 1
      599 SETTABLEKS                       R24 R23 K2 ["Size"]
      601 GETTABLEKS                       R24 R1 K35 ["DarkMode"]
      603 GETTABLEKS                       R24 R24 K16 ["Stroke"]
      605 GETTABLEKS                       R24 R24 K36 ["Default"]
      607 GETTABLEKS                       R24 R24 K37 ["Color3"]
      609 SETTABLEKS                       R24 R23 K94 ["BackgroundColor3"]
      611 GETTABLEKS                       R24 R1 K35 ["DarkMode"]
      613 GETTABLEKS                       R24 R24 K16 ["Stroke"]
      615 GETTABLEKS                       R24 R24 K36 ["Default"]
      617 GETTABLEKS                       R24 R24 K33 ["Transparency"]
      619 SETTABLEKS                       R24 R23 K4 ["BackgroundTransparency"]
      621 CALL                             R21 2 1
      622 SETTABLEKS                       R21 R20 K102 ["Divider"]
      624 GETUPVAL                         R21 0
      625 GETTABLEKS                       R21 R21 K0 ["createElement"]
      627 GETUPVAL                         R23 2
      628 JUMPIFNOT                        R23 ; [+2]
      629 LOADK                            R22 K127 ["TextBox"]
      630 JUMP                             ; [+1]
      631 LOADK                            R22 K64 ["TextLabel"]
      632 DUPTABLE                         R23 K130 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextEditable"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["LayoutOrder"] = 3}]
      633 GETIMPORT                        R24 K11 [UDim2.fromScale]
      635 LOADN                            R25 1
      636 LOADN                            R26 0
      637 CALL                             R24 2 1
      638 SETTABLEKS                       R24 R23 K2 ["Size"]
      640 GETIMPORT                        R24 K14 [Enum.AutomaticSize.Y]
      642 SETTABLEKS                       R24 R23 K3 ["AutomaticSize"]
      644 GETTABLEKS                       R24 R0 K131 ["code"]
      646 SETTABLEKS                       R24 R23 K65 ["Text"]
      648 GETUPVAL                         R25 2
      649 JUMPIFNOT                        R25 ; [+2]
      650 LOADB                            R24 0
      651 JUMP                             ; [+1]
      652 LOADNIL                          R24
      653 SETTABLEKS                       R24 R23 K128 ["TextEditable"]
      655 GETTABLEKS                       R24 R1 K35 ["DarkMode"]
      657 GETTABLEKS                       R24 R24 K75 ["Content"]
      659 GETTABLEKS                       R24 R24 K76 ["Emphasis"]
      661 GETTABLEKS                       R24 R24 K37 ["Color3"]
      663 SETTABLEKS                       R24 R23 K66 ["TextColor3"]
      665 GETIMPORT                        R24 K78 [Enum.Font.BuilderSansBold]
      667 SETTABLEKS                       R24 R23 K67 ["Font"]
      669 GETTABLEKS                       R24 R1 K79 ["Typography"]
      671 GETTABLEKS                       R24 R24 K132 ["HeadingLarge"]
      673 GETTABLEKS                       R24 R24 K81 ["FontSize"]
      675 SETTABLEKS                       R24 R23 K68 ["TextSize"]
      677 GETIMPORT                        R24 K133 [Enum.TextXAlignment.Center]
      679 SETTABLEKS                       R24 R23 K69 ["TextXAlignment"]
      681 CALL                             R21 2 1
      682 SETTABLEKS                       R21 R20 K103 ["CodeLabel"]
      684 CALL                             R17 3 1
      685 SETTABLEKS                       R17 R16 K92 ["QRContainer"]
      687 CALL                             R13 3 1
      688 SETTABLEKS                       R13 R12 K20 ["QRSection"]
      690 CALL                             R9 3 -1
      691 RETURN                           R9 -1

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
       29 JUMPIFNOT                        R8 ; [+127]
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
       80 GETIMPORT                        R16 K34 [UDim2.fromScale]
       82 LOADN                            R17 1
       83 LOADN                            R18 0
       84 CALL                             R16 2 1
       85 SETTABLEKS                       R16 R15 K13 ["Size"]
       87 GETIMPORT                        R16 K37 [Enum.AutomaticSize.Y]
       89 SETTABLEKS                       R16 R15 K30 ["AutomaticSize"]
       91 DUPTABLE                         R16 K41 [{"ColumnLayout", "QuickSignInCard", "Terms"}]
       92 GETUPVAL                         R17 1
       93 GETTABLEKS                       R17 R17 K10 ["createElement"]
       95 LOADK                            R18 K42 ["UIListLayout"]
       96 NEWTABLE                         R19 4 0
       98 GETIMPORT                        R20 K45 [Enum.SortOrder.LayoutOrder]
      100 SETTABLEKS                       R20 R19 K43 ["SortOrder"]
      102 GETIMPORT                        R20 K48 [Enum.FillDirection.Vertical]
      104 SETTABLEKS                       R20 R19 K46 ["FillDirection"]
      106 GETIMPORT                        R20 K29 [UDim.new]
      108 LOADN                            R21 0
      109 GETTABLEKS                       R22 R1 K5 ["Padding"]
      111 GETTABLEKS                       R22 R22 K7 ["XXLarge"]
      113 CALL                             R20 2 1
      114 SETTABLEKS                       R20 R19 K5 ["Padding"]
      116 GETUPVAL                         R20 1
      117 GETTABLEKS                       R20 R20 K49 ["Change"]
      119 GETTABLEKS                       R20 R20 K50 ["AbsoluteContentSize"]
      121 JUMPIFNOT                        R8 ; [+4]
      122 NEWCLOSURE                       R21 P0
      123 CAPTURE                          VAL R8
      124 CAPTURE                          VAL R4
      125 JUMP                             ; [+1]
      126 LOADNIL                          R21
      127 SETTABLE                         R21 R19 R20
      128 CALL                             R17 2 1
      129 SETTABLEKS                       R17 R16 K38 ["ColumnLayout"]
      131 GETUPVAL                         R17 3
      132 MOVE                             R18 R0
      133 MOVE                             R19 R1
      134 MOVE                             R20 R2
      135 MOVE                             R21 R5
      136 MOVE                             R22 R6
      137 MOVE                             R23 R7
      138 MOVE                             R24 R4
      139 MOVE                             R25 R3
      140 LOADB                            R26 1
      141 CALL                             R17 9 1
      142 SETTABLEKS                       R17 R16 K39 ["QuickSignInCard"]
      144 GETUPVAL                         R17 1
      145 GETTABLEKS                       R17 R17 K10 ["createElement"]
      147 GETUPVAL                         R18 4
      148 DUPTABLE                         R19 K53 [{["layout"] = "inline"}]
      149 CALL                             R17 2 1
      150 SETTABLEKS                       R17 R16 K40 ["Terms"]
      152 CALL                             R13 3 1
      153 SETTABLEKS                       R13 R12 K20 ["Column"]
      155 CALL                             R9 3 -1
      156 RETURN                           R9 -1
      157 GETUPVAL                         R8 1
      158 GETTABLEKS                       R8 R8 K10 ["createElement"]
      160 LOADK                            R9 K11 ["Frame"]
      161 DUPTABLE                         R10 K18 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      162 GETTABLEKS                       R11 R0 K12 ["Position"]
      164 SETTABLEKS                       R11 R10 K12 ["Position"]
      166 GETTABLEKS                       R11 R0 K13 ["Size"]
      168 SETTABLEKS                       R11 R10 K13 ["Size"]
      170 DUPTABLE                         R11 K54 [{"OuterPadding", "QuickSignInCard"}]
      171 GETUPVAL                         R12 1
      172 GETTABLEKS                       R12 R12 K10 ["createElement"]
      174 LOADK                            R13 K22 ["UIPadding"]
      175 DUPTABLE                         R14 K56 [{"PaddingTop", "PaddingBottom"}]
      176 GETIMPORT                        R15 K29 [UDim.new]
      178 LOADN                            R16 0
      179 MOVE                             R17 R4
      180 CALL                             R15 2 1
      181 SETTABLEKS                       R15 R14 K55 ["PaddingTop"]
      183 GETIMPORT                        R15 K29 [UDim.new]
      185 LOADN                            R16 0
      186 MOVE                             R17 R4
      187 CALL                             R15 2 1
      188 SETTABLEKS                       R15 R14 K23 ["PaddingBottom"]
      190 CALL                             R12 2 1
      191 SETTABLEKS                       R12 R11 K19 ["OuterPadding"]
      193 GETUPVAL                         R12 3
      194 MOVE                             R13 R0
      195 MOVE                             R14 R1
      196 MOVE                             R15 R2
      197 MOVE                             R16 R5
      198 MOVE                             R17 R6
      199 MOVE                             R18 R7
      200 MOVE                             R19 R4
      201 MOVE                             R20 R3
      202 LOADB                            R21 0
      203 CALL                             R12 9 1
      204 SETTABLEKS                       R12 R11 K39 ["QuickSignInCard"]
      206 CALL                             R8 3 -1
      207 RETURN                           R8 -1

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
