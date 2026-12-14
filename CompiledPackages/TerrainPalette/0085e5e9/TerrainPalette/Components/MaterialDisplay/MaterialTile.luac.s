PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["Hover"]
        4 JUMPIFEQ                         R0 R3 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        3 JUMPIFNOT                        R0 ; [+7]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K1 ["slotIndex"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 3
       13 CALL                             R3 0 1
       14 GETUPVAL                         R4 4
       15 GETTABLEKS                       R4 R4 K2 ["Hooks"]
       17 GETTABLEKS                       R4 R4 K3 ["useTokens"]
       19 CALL                             R4 0 1
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K4 ["useState"]
       23 LOADB                            R6 0
       24 CALL                             R5 1 2
       25 GETUPVAL                         R7 0
       26 GETTABLEKS                       R7 R7 K5 ["useRef"]
       28 LOADNIL                          R8
       29 CALL                             R7 1 1
       30 GETUPVAL                         R8 0
       31 GETTABLEKS                       R8 R8 K6 ["useCallback"]
       33 NEWCLOSURE                       R9 P0
       34 CAPTURE                          VAL R6
       35 CAPTURE                          UPVAL U5
       36 NEWTABLE                         R10 0 0
       38 CALL                             R8 2 1
       39 GETUPVAL                         R9 0
       40 GETTABLEKS                       R9 R9 K6 ["useCallback"]
       42 NEWCLOSURE                       R10 P1
       43 CAPTURE                          VAL R0
       44 NEWTABLE                         R11 0 2
       46 GETTABLEKS                       R12 R0 K7 ["onActivated"]
       48 GETTABLEKS                       R13 R0 K8 ["slotIndex"]
       50 SETLIST                          R11 R12 2 [1]
       52 CALL                             R9 2 1
       53 GETUPVAL                         R11 6
       54 CALL                             R11 0 1
       55 JUMPIFNOT                        R11 ; [+7]
       56 GETUPVAL                         R10 7
       57 GETTABLEKS                       R11 R0 K9 ["material"]
       59 GETTABLEKS                       R12 R0 K8 ["slotIndex"]
       61 CALL                             R10 2 1
       62 JUMP                             ; [+4]
       63 GETUPVAL                         R10 7
       64 GETTABLEKS                       R11 R0 K9 ["material"]
       66 CALL                             R10 1 1
       67 GETUPVAL                         R12 6
       68 CALL                             R12 0 1
       69 JUMPIFNOT                        R12 ; [+9]
       70 GETUPVAL                         R11 8
       71 GETTABLEKS                       R11 R11 K10 ["isReadOnlyEntry"]
       73 GETTABLEKS                       R12 R0 K8 ["slotIndex"]
       75 GETTABLEKS                       R13 R0 K9 ["material"]
       77 CALL                             R11 2 1
       78 JUMP                             ; [+15]
       79 LOADB                            R11 1
       80 GETTABLEKS                       R12 R0 K9 ["material"]
       82 GETIMPORT                        R13 K14 [Enum.Material.Air]
       84 JUMPIFEQ                         R12 R13 ; [+9]
       86 GETTABLEKS                       R12 R0 K9 ["material"]
       88 GETIMPORT                        R13 K16 [Enum.Material.Water]
       90 JUMPIFEQ                         R12 R13 ; [+2]
       92 LOADB                            R11 0 +1
       93 LOADB                            R11 1
       94 GETTABLEKS                       R12 R0 K17 ["onContextMenuClosed"]
       96 GETTABLEKS                       R13 R0 K18 ["onContextMenuOpened"]
       98 GETTABLEKS                       R14 R0 K19 ["onDelete"]
      100 GETTABLEKS                       R15 R0 K20 ["onDuplicate"]
      102 LOADNIL                          R16
      103 JUMPIF                           R11 ; [+49]
      104 JUMPIFEQKNIL                     R12 ; [+48]
      106 JUMPIFEQKNIL                     R13 ; [+46]
      108 JUMPIFEQKNIL                     R14 ; [+44]
      110 JUMPIFEQKNIL                     R15 ; [+42]
      112 GETUPVAL                         R17 0
      113 GETTABLEKS                       R17 R17 K21 ["createElement"]
      115 GETUPVAL                         R18 9
      116 DUPTABLE                         R19 K28 [{"anchorRef", "canDuplicate", "isOpen", "onClose", "onDelete", "onDuplicate", "onOpen", "slotIndex", "viewType"}]
      117 SETTABLEKS                       R7 R19 K22 ["anchorRef"]
      119 GETTABLEKS                       R21 R0 K23 ["canDuplicate"]
      121 JUMPIFEQKB                       R21 TRUE ; [+2]
      123 LOADB                            R20 0 +1
      124 LOADB                            R20 1
      125 SETTABLEKS                       R20 R19 K23 ["canDuplicate"]
      127 GETTABLEKS                       R21 R0 K29 ["isContextMenuOpen"]
      129 JUMPIFEQKB                       R21 TRUE ; [+2]
      131 LOADB                            R20 0 +1
      132 LOADB                            R20 1
      133 SETTABLEKS                       R20 R19 K24 ["isOpen"]
      135 SETTABLEKS                       R12 R19 K25 ["onClose"]
      137 SETTABLEKS                       R14 R19 K19 ["onDelete"]
      139 SETTABLEKS                       R15 R19 K20 ["onDuplicate"]
      141 SETTABLEKS                       R13 R19 K26 ["onOpen"]
      143 GETTABLEKS                       R20 R0 K8 ["slotIndex"]
      145 SETTABLEKS                       R20 R19 K8 ["slotIndex"]
      147 GETTABLEKS                       R20 R0 K27 ["viewType"]
      149 SETTABLEKS                       R20 R19 K27 ["viewType"]
      151 CALL                             R17 2 1
      152 MOVE                             R16 R17
      153 GETTABLEKS                       R18 R0 K27 ["viewType"]
      155 JUMPIFNOTEQKS                    R18 K30 ["grid"] ; [+11]
      157 GETTABLEKS                       R18 R0 K31 ["isSelected"]
      159 JUMPIFNOT                        R18 ; [+7]
      160 GETTABLEKS                       R17 R4 K32 ["Color"]
      162 GETTABLEKS                       R17 R17 K33 ["ActionEmphasis"]
      164 GETTABLEKS                       R17 R17 K34 ["Background"]
      166 JUMP                             ; [+15]
      167 JUMPIFNOT                        R5 ; [+8]
      168 JUMPIF                           R2 ; [+7]
      169 GETTABLEKS                       R17 R4 K32 ["Color"]
      171 GETTABLEKS                       R17 R17 K35 ["Stroke"]
      173 GETTABLEKS                       R17 R17 K36 ["Emphasis"]
      175 JUMP                             ; [+6]
      176 GETTABLEKS                       R17 R4 K32 ["Color"]
      178 GETTABLEKS                       R17 R17 K35 ["Stroke"]
      180 GETTABLEKS                       R17 R17 K37 ["Default"]
      182 GETTABLEKS                       R19 R0 K27 ["viewType"]
      184 JUMPIFNOTEQKS                    R19 K30 ["grid"] ; [+9]
      186 GETTABLEKS                       R19 R0 K31 ["isSelected"]
      188 JUMPIFNOT                        R19 ; [+5]
      189 GETTABLEKS                       R18 R4 K35 ["Stroke"]
      191 GETTABLEKS                       R18 R18 K38 ["Thick"]
      193 JUMP                             ; [+4]
      194 GETTABLEKS                       R18 R4 K35 ["Stroke"]
      196 GETTABLEKS                       R18 R18 K39 ["Standard"]
      198 GETUPVAL                         R20 10
      199 CALL                             R20 0 1
      200 JUMPIFNOT                        R20 ; [+45]
      201 GETUPVAL                         R19 0
      202 GETTABLEKS                       R19 R19 K21 ["createElement"]
      204 GETUPVAL                         R20 11
      205 DUPTABLE                         R21 K46 [{"material", "variant", "color", "previewOverride", "backgroundColor", "cornerRadius", "Size"}]
      206 GETTABLEKS                       R22 R0 K9 ["material"]
      208 SETTABLEKS                       R22 R21 K9 ["material"]
      210 GETTABLEKS                       R22 R0 K40 ["variant"]
      212 SETTABLEKS                       R22 R21 K40 ["variant"]
      214 GETTABLEKS                       R22 R0 K41 ["color"]
      216 SETTABLEKS                       R22 R21 K41 ["color"]
      218 SETTABLEKS                       R10 R21 K42 ["previewOverride"]
      220 GETIMPORT                        R24 K49 [Enum.StudioStyleGuideColor.ViewPortBackground]
      222 NAMECALL                         R22 R3 K50 ["GetColor"]
      224 CALL                             R22 2 1
      225 SETTABLEKS                       R22 R21 K43 ["backgroundColor"]
      227 GETIMPORT                        R22 K53 [UDim.new]
      229 LOADN                            R23 0
      230 GETTABLEKS                       R24 R4 K54 ["Radius"]
      232 GETTABLEKS                       R24 R24 K55 ["Medium"]
      234 CALL                             R22 2 1
      235 SETTABLEKS                       R22 R21 K44 ["cornerRadius"]
      237 GETIMPORT                        R22 K58 [UDim2.fromScale]
      239 LOADN                            R23 1
      240 LOADN                            R24 1
      241 CALL                             R22 2 1
      242 SETTABLEKS                       R22 R21 K45 ["Size"]
      244 CALL                             R19 2 1
      245 JUMP                             ; [+64]
      246 GETUPVAL                         R19 0
      247 GETTABLEKS                       R19 R19 K21 ["createElement"]
      249 GETUPVAL                         R20 12
      250 DUPTABLE                         R21 K66 [{["Material"], ["OverrideColor"], ["OverrideTransparency"], ["MaterialPreviewGeometryType"], ["BackgroundColor"], ["Size"], ["CornerRadius"], ["Static"] = True}]
      251 JUMPIFNOT                        R10 ; [+3]
      252 GETTABLEKS                       R22 R10 K9 ["material"]
      254 JUMP                             ; [+8]
      255 GETTABLEKS                       R23 R0 K40 ["variant"]
      257 JUMPIFNOT                        R23 ; [+3]
      258 GETTABLEKS                       R22 R0 K40 ["variant"]
      260 JUMP                             ; [+2]
      261 GETTABLEKS                       R22 R0 K9 ["material"]
      263 SETTABLEKS                       R22 R21 K12 ["Material"]
      265 JUMPIFNOT                        R10 ; [+3]
      266 GETTABLEKS                       R22 R10 K41 ["color"]
      268 JUMP                             ; [+2]
      269 GETTABLEKS                       R22 R0 K41 ["color"]
      271 SETTABLEKS                       R22 R21 K59 ["OverrideColor"]
      273 JUMPIFNOT                        R10 ; [+3]
      274 GETTABLEKS                       R22 R10 K67 ["transparency"]
      276 JUMP                             ; [+1]
      277 LOADNIL                          R22
      278 SETTABLEKS                       R22 R21 K60 ["OverrideTransparency"]
      280 GETUPVAL                         R22 13
      281 GETTABLEKS                       R22 R22 K68 ["CubeCornerOn"]
      283 SETTABLEKS                       R22 R21 K61 ["MaterialPreviewGeometryType"]
      285 GETIMPORT                        R24 K49 [Enum.StudioStyleGuideColor.ViewPortBackground]
      287 NAMECALL                         R22 R3 K50 ["GetColor"]
      289 CALL                             R22 2 1
      290 SETTABLEKS                       R22 R21 K62 ["BackgroundColor"]
      292 GETIMPORT                        R22 K58 [UDim2.fromScale]
      294 LOADN                            R23 1
      295 LOADN                            R24 1
      296 CALL                             R22 2 1
      297 SETTABLEKS                       R22 R21 K45 ["Size"]
      299 GETIMPORT                        R22 K53 [UDim.new]
      301 LOADN                            R23 0
      302 GETTABLEKS                       R24 R4 K54 ["Radius"]
      304 GETTABLEKS                       R24 R24 K55 ["Medium"]
      306 CALL                             R22 2 1
      307 SETTABLEKS                       R22 R21 K63 ["CornerRadius"]
      309 CALL                             R19 2 1
      310 GETUPVAL                         R20 0
      311 GETTABLEKS                       R20 R20 K21 ["createElement"]
      313 GETUPVAL                         R21 14
      314 DUPTABLE                         R22 K74 [{["LayoutOrder"] = 2, ["Text"], ["tag"] = "size-full-400 text-title-small text-align-x-left text-truncate-end content-emphasis"}]
      315 GETTABLEKS                       R23 R0 K75 ["name"]
      317 SETTABLEKS                       R23 R22 K71 ["Text"]
      319 CALL                             R20 2 1
      320 LOADK                            R21 K76 ["%* %*"]
      321 LOADK                            R25 K77 ["Plugin"]
      322 LOADK                            R26 K78 ["SlotLabel"]
      323 NAMECALL                         R23 R1 K79 ["getText"]
      325 CALL                             R23 3 1
      326 GETTABLEKS                       R24 R0 K8 ["slotIndex"]
      328 NAMECALL                         R21 R21 K80 ["format"]
      330 CALL                             R21 3 1
      331 JUMPIFNOT                        R11 ; [+11]
      332 LOADK                            R22 K81 ["%* (%*)"]
      333 MOVE                             R24 R21
      334 LOADK                            R27 K77 ["Plugin"]
      335 LOADK                            R28 K82 ["ReadOnlyLabel"]
      336 NAMECALL                         R25 R1 K79 ["getText"]
      338 CALL                             R25 3 1
      339 NAMECALL                         R22 R22 K80 ["format"]
      341 CALL                             R22 3 1
      342 MOVE                             R21 R22
      343 GETUPVAL                         R22 0
      344 GETTABLEKS                       R22 R22 K21 ["createElement"]
      346 GETUPVAL                         R23 14
      347 DUPTABLE                         R24 K86 [{["LayoutOrder"] = 3, ["Text"], ["tag"] = "size-full-350 text-body-small text-align-x-left content-default", ["testId"] = "SlotLabel"}]
      348 SETTABLEKS                       R21 R24 K71 ["Text"]
      350 CALL                             R22 2 1
      351 GETTABLEKS                       R23 R0 K27 ["viewType"]
      353 JUMPIFNOTEQKS                    R23 K30 ["grid"] ; [+81]
      355 GETUPVAL                         R23 0
      356 GETTABLEKS                       R23 R23 K21 ["createElement"]
      358 GETUPVAL                         R24 15
      359 DUPTABLE                         R25 K91 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1, ["tag"] = "radius-medium", ["testId"], ["stroke"]}]
      360 GETIMPORT                        R26 K93 [UDim2.fromOffset]
      362 LOADN                            R27 120
      363 LOADN                            R28 120
      364 CALL                             R26 2 1
      365 SETTABLEKS                       R26 R25 K45 ["Size"]
      367 LOADK                            R27 K94 ["MaterialTilePreview_"]
      368 GETTABLEKS                       R28 R0 K8 ["slotIndex"]
      370 CONCAT                           R26 R27 R28
      371 SETTABLEKS                       R26 R25 K85 ["testId"]
      373 DUPTABLE                         R26 K97 [{"Color", "Transparency", "Thickness"}]
      374 GETTABLEKS                       R27 R17 K98 ["Color3"]
      376 SETTABLEKS                       R27 R26 K32 ["Color"]
      378 GETTABLEKS                       R27 R17 K95 ["Transparency"]
      380 SETTABLEKS                       R27 R26 K95 ["Transparency"]
      382 SETTABLEKS                       R18 R26 K96 ["Thickness"]
      384 SETTABLEKS                       R26 R25 K90 ["stroke"]
      386 DUPTABLE                         R26 K100 [{"Preview"}]
      387 SETTABLEKS                       R19 R26 K99 ["Preview"]
      389 CALL                             R23 3 1
      390 DUPTABLE                         R24 K105 [{["Size"], ["LayoutOrder"], ["BackgroundTransparency"] = 1, ["ref"], ["isDisabled"], ["testId"], ["tag"] = "col gap-xsmall", ["onStateChanged"]}]
      391 GETIMPORT                        R25 K93 [UDim2.fromOffset]
      393 LOADN                            R26 120
      394 LOADN                            R27 168
      395 CALL                             R25 2 1
      396 SETTABLEKS                       R25 R24 K45 ["Size"]
      398 GETTABLEKS                       R25 R0 K106 ["layoutOrder"]
      400 SETTABLEKS                       R25 R24 K69 ["LayoutOrder"]
      402 SETTABLEKS                       R7 R24 K101 ["ref"]
      404 SETTABLEKS                       R2 R24 K102 ["isDisabled"]
      406 LOADK                            R26 K107 ["MaterialTile_"]
      407 GETTABLEKS                       R27 R0 K8 ["slotIndex"]
      409 CONCAT                           R25 R26 R27
      410 SETTABLEKS                       R25 R24 K85 ["testId"]
      412 SETTABLEKS                       R8 R24 K104 ["onStateChanged"]
      414 GETTABLEKS                       R25 R0 K7 ["onActivated"]
      416 JUMPIFNOT                        R25 ; [+2]
      417 SETTABLEKS                       R9 R24 K7 ["onActivated"]
      419 GETUPVAL                         R25 0
      420 GETTABLEKS                       R25 R25 K21 ["createElement"]
      422 GETUPVAL                         R26 15
      423 MOVE                             R27 R24
      424 DUPTABLE                         R28 K111 [{"Preview", "Name", "Slot", "ContextMenu"}]
      425 SETTABLEKS                       R23 R28 K99 ["Preview"]
      427 SETTABLEKS                       R20 R28 K108 ["Name"]
      429 SETTABLEKS                       R22 R28 K109 ["Slot"]
      431 SETTABLEKS                       R16 R28 K110 ["ContextMenu"]
      433 CALL                             R25 3 -1
      434 RETURN                           R25 -1
      435 GETUPVAL                         R23 0
      436 GETTABLEKS                       R23 R23 K21 ["createElement"]
      438 GETUPVAL                         R24 15
      439 DUPTABLE                         R25 K113 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1, ["tag"] = "size-1200 radius-small", ["testId"], ["stroke"]}]
      440 LOADK                            R27 K94 ["MaterialTilePreview_"]
      441 GETTABLEKS                       R28 R0 K8 ["slotIndex"]
      443 CONCAT                           R26 R27 R28
      444 SETTABLEKS                       R26 R25 K85 ["testId"]
      446 DUPTABLE                         R26 K97 [{"Color", "Transparency", "Thickness"}]
      447 GETTABLEKS                       R27 R17 K98 ["Color3"]
      449 SETTABLEKS                       R27 R26 K32 ["Color"]
      451 GETTABLEKS                       R27 R17 K95 ["Transparency"]
      453 SETTABLEKS                       R27 R26 K95 ["Transparency"]
      455 SETTABLEKS                       R18 R26 K96 ["Thickness"]
      457 SETTABLEKS                       R26 R25 K90 ["stroke"]
      459 DUPTABLE                         R26 K100 [{"Preview"}]
      460 SETTABLEKS                       R19 R26 K99 ["Preview"]
      462 CALL                             R23 3 1
      463 DUPTABLE                         R24 K118 [{["LayoutOrder"], ["backgroundStyle"], ["ref"], ["isDisabled"], ["testId"], ["tag"] = "row align-y-center gap-small size-full-1500 radius-medium", ["padding"] = 6, ["stroke"], ["onStateChanged"]}]
      464 GETTABLEKS                       R25 R0 K106 ["layoutOrder"]
      466 SETTABLEKS                       R25 R24 K69 ["LayoutOrder"]
      468 GETTABLEKS                       R26 R0 K31 ["isSelected"]
      470 JUMPIFNOT                        R26 ; [+11]
      471 DUPTABLE                         R25 K120 [{["Color3"], ["Transparency"] = 0}]
      472 GETIMPORT                        R28 K122 [Enum.StudioStyleGuideColor.Item]
      474 GETIMPORT                        R29 K125 [Enum.StudioStyleGuideModifier.Selected]
      476 NAMECALL                         R26 R3 K50 ["GetColor"]
      478 CALL                             R26 3 1
      479 SETTABLEKS                       R26 R25 K98 ["Color3"]
      481 JUMP                             ; [+1]
      482 LOADNIL                          R25
      483 SETTABLEKS                       R25 R24 K114 ["backgroundStyle"]
      485 SETTABLEKS                       R7 R24 K101 ["ref"]
      487 SETTABLEKS                       R2 R24 K102 ["isDisabled"]
      489 LOADK                            R26 K107 ["MaterialTile_"]
      490 GETTABLEKS                       R27 R0 K8 ["slotIndex"]
      492 CONCAT                           R25 R26 R27
      493 SETTABLEKS                       R25 R24 K85 ["testId"]
      495 GETTABLEKS                       R26 R0 K31 ["isSelected"]
      497 JUMPIFNOT                        R26 ; [+32]
      498 DUPTABLE                         R25 K127 [{"Color", "Transparency", "Thickness", "BorderStrokePosition"}]
      499 GETTABLEKS                       R26 R4 K32 ["Color"]
      501 GETTABLEKS                       R26 R26 K33 ["ActionEmphasis"]
      503 GETTABLEKS                       R26 R26 K34 ["Background"]
      505 GETTABLEKS                       R26 R26 K98 ["Color3"]
      507 SETTABLEKS                       R26 R25 K32 ["Color"]
      509 GETTABLEKS                       R26 R4 K32 ["Color"]
      511 GETTABLEKS                       R26 R26 K33 ["ActionEmphasis"]
      513 GETTABLEKS                       R26 R26 K34 ["Background"]
      515 GETTABLEKS                       R26 R26 K95 ["Transparency"]
      517 SETTABLEKS                       R26 R25 K95 ["Transparency"]
      519 GETTABLEKS                       R26 R4 K35 ["Stroke"]
      521 GETTABLEKS                       R26 R26 K39 ["Standard"]
      523 SETTABLEKS                       R26 R25 K96 ["Thickness"]
      525 GETIMPORT                        R26 K129 [Enum.BorderStrokePosition.Inner]
      527 SETTABLEKS                       R26 R25 K126 ["BorderStrokePosition"]
      529 JUMP                             ; [+1]
      530 LOADNIL                          R25
      531 SETTABLEKS                       R25 R24 K90 ["stroke"]
      533 SETTABLEKS                       R8 R24 K104 ["onStateChanged"]
      535 GETTABLEKS                       R25 R0 K7 ["onActivated"]
      537 JUMPIFNOT                        R25 ; [+2]
      538 SETTABLEKS                       R9 R24 K7 ["onActivated"]
      540 GETUPVAL                         R25 0
      541 GETTABLEKS                       R25 R25 K21 ["createElement"]
      543 GETUPVAL                         R26 15
      544 MOVE                             R27 R24
      545 DUPTABLE                         R28 K131 [{"Preview", "TextColumn", "ContextMenu"}]
      546 SETTABLEKS                       R23 R28 K99 ["Preview"]
      548 GETUPVAL                         R29 0
      549 GETTABLEKS                       R29 R29 K21 ["createElement"]
      551 GETUPVAL                         R30 15
      552 DUPTABLE                         R31 K133 [{["Size"], ["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1, ["tag"] = "col align-y-center gap-xxsmall"}]
      553 GETIMPORT                        R32 K134 [UDim2.new]
      555 LOADN                            R33 1
      556 LOADN                            R34 -56
      557 LOADN                            R35 1
      558 LOADN                            R36 0
      559 CALL                             R32 4 1
      560 SETTABLEKS                       R32 R31 K45 ["Size"]
      562 DUPTABLE                         R32 K135 [{"Name", "Slot"}]
      563 SETTABLEKS                       R20 R32 K108 ["Name"]
      565 SETTABLEKS                       R22 R32 K109 ["Slot"]
      567 CALL                             R29 3 1
      568 SETTABLEKS                       R29 R28 K130 ["TextColumn"]
      570 SETTABLEKS                       R16 R28 K110 ["ContextMenu"]
      572 CALL                             R25 3 -1
      573 RETURN                           R25 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K6 ["Parent"]
       20 GETTABLEKS                       R3 R3 K8 ["MaterialTileContextMenu"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K9 ["Contexts"]
       27 GETTABLEKS                       R4 R4 K10 ["MaterialTileInteractionContext"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K11 ["Types"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K12 ["Domain"]
       39 GETTABLEKS                       R6 R6 K13 ["SlotCollection"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K14 ["Hooks"]
       46 GETTABLEKS                       R7 R7 K15 ["useStudioTheme"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K16 ["Flags"]
       53 GETTABLEKS                       R8 R8 K17 ["getFFlagTerrainPaletteUseMaterialFrameworkPreview"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K16 ["Flags"]
       60 GETTABLEKS                       R9 R9 K18 ["getFFlagTerrainPaletteRemoveWaterMaterial"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETTABLEKS                       R10 R0 K6 ["Parent"]
       67 GETTABLEKS                       R10 R10 K19 ["Foundation"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K5 [require]
       72 GETTABLEKS                       R11 R0 K6 ["Parent"]
       74 GETTABLEKS                       R11 R11 K20 ["StudioFoundation"]
       76 CALL                             R10 1 1
       77 GETTABLEKS                       R11 R9 K21 ["View"]
       79 GETTABLEKS                       R12 R9 K22 ["Text"]
       81 GETTABLEKS                       R13 R9 K23 ["Enums"]
       83 GETTABLEKS                       R13 R13 K24 ["ControlState"]
       85 GETTABLEKS                       R14 R10 K9 ["Contexts"]
       87 GETTABLEKS                       R14 R14 K25 ["Localization"]
       89 GETIMPORT                        R15 K5 [require]
       91 GETTABLEKS                       R16 R0 K6 ["Parent"]
       93 GETTABLEKS                       R16 R16 K26 ["MaterialFrameworkDeprecated"]
       95 CALL                             R15 1 1
       96 GETTABLEKS                       R16 R15 K27 ["Components"]
       98 GETTABLEKS                       R16 R16 K28 ["MaterialPreview"]
      100 GETTABLEKS                       R17 R15 K23 ["Enums"]
      102 GETTABLEKS                       R17 R17 K29 ["MaterialPreviewGeometryType"]
      104 GETIMPORT                        R18 K5 [require]
      106 GETTABLEKS                       R19 R0 K27 ["Components"]
      108 GETTABLEKS                       R19 R19 K28 ["MaterialPreview"]
      110 CALL                             R18 1 1
      111 GETIMPORT                        R19 K5 [require]
      113 GETTABLEKS                       R20 R0 K30 ["Util"]
      115 GETTABLEKS                       R20 R20 K31 ["airWaterOverride"]
      117 CALL                             R19 1 1
      118 DUPCLOSURE                       R20 K32 [PROTO_2]
      119 CAPTURE                          VAL R1
      120 CAPTURE                          VAL R14
      121 CAPTURE                          VAL R3
      122 CAPTURE                          VAL R6
      123 CAPTURE                          VAL R9
      124 CAPTURE                          VAL R13
      125 CAPTURE                          VAL R8
      126 CAPTURE                          VAL R19
      127 CAPTURE                          VAL R5
      128 CAPTURE                          VAL R2
      129 CAPTURE                          VAL R7
      130 CAPTURE                          VAL R18
      131 CAPTURE                          VAL R16
      132 CAPTURE                          VAL R17
      133 CAPTURE                          VAL R12
      134 CAPTURE                          VAL R11
      135 RETURN                           R20 1
