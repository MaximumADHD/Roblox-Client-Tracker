PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getByBaseMaterial"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["entry"]
        6 GETTABLEKS                       R1 R1 K2 ["material"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 NEWTABLE                         R0 0 1
        2 DUPTABLE                         R1 K3 [{[1] = "__none__", ["text"]}]
        3 GETUPVAL                         R2 0
        4 LOADK                            R4 K4 ["Plugin"]
        5 LOADK                            R5 K5 ["NoVariantDefault"]
        6 NAMECALL                         R2 R2 K6 ["getText"]
        8 CALL                             R2 3 1
        9 SETTABLEKS                       R2 R1 K2 ["text"]
       11 SETLIST                          R0 R1 1 [1]
       13 GETUPVAL                         R1 1
       14 LOADNIL                          R2
       15 LOADNIL                          R3
       16 FORGPREP                         R1
       17 DUPTABLE                         R8 K7 [{"id", "text"}]
       18 GETTABLEKS                       R9 R5 K8 ["Name"]
       20 SETTABLEKS                       R9 R8 K0 ["id"]
       22 GETTABLEKS                       R9 R5 K8 ["Name"]
       24 SETTABLEKS                       R9 R8 K2 ["text"]
       26 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       28 MOVE                             R7 R0
       29 GETIMPORT                        R6 K11 [table.insert]
       31 CALL                             R6 2 0
       32 FORGLOOP                         R1 2 ; [-16]
       34 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["X"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["entry"]
        5 CALL                             R1 1 1
        6 SETTABLEKS                       R0 R1 K4 ["name"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K5 ["onEntryChanged"]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 FASTCALL1                        TOSTRING R0 ; [+3]
        2 MOVE                             R4 R0
        3 GETIMPORT                        R3 K1 [tostring]
        5 CALL                             R3 1 1
        6 GETTABLE                         R1 R2 R3
        7 JUMPIFNOTEQKNIL                  R1 ; [+2]
        9 RETURN                           R0 0
       10 GETIMPORT                        R2 K4 [table.clone]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K5 ["entry"]
       15 CALL                             R2 1 1
       16 SETTABLEKS                       R1 R2 K6 ["material"]
       18 LOADNIL                          R3
       19 SETTABLEKS                       R3 R2 K7 ["variant"]
       21 GETUPVAL                         R3 2
       22 GETTABLEKS                       R3 R3 K8 ["getColor"]
       24 MOVE                             R4 R1
       25 CALL                             R3 1 1
       26 SETTABLEKS                       R3 R2 K9 ["color"]
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K10 ["onEntryChanged"]
       31 MOVE                             R4 R2
       32 CALL                             R3 1 0
       33 GETUPVAL                         R3 1
       34 GETTABLEKS                       R3 R3 K11 ["onEntryChangeCommitted"]
       36 CALL                             R3 0 0
       37 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["entry"]
        5 CALL                             R1 1 1
        6 FASTCALL1                        TOSTRING R0 ; [+3]
        7 MOVE                             R3 R0
        8 GETIMPORT                        R2 K5 [tostring]
       10 CALL                             R2 1 1
       11 JUMPIFNOTEQKS                    R2 K6 ["__none__"] ; [+14]
       13 LOADNIL                          R2
       14 SETTABLEKS                       R2 R1 K7 ["variant"]
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K8 ["onEntryChanged"]
       19 MOVE                             R3 R1
       20 CALL                             R2 1 0
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K9 ["onEntryChangeCommitted"]
       24 CALL                             R2 0 0
       25 RETURN                           R0 0
       26 GETUPVAL                         R2 1
       27 LOADNIL                          R3
       28 LOADNIL                          R4
       29 FORGPREP                         R2
       30 GETTABLEKS                       R7 R6 K10 ["Name"]
       32 FASTCALL1                        TOSTRING R0 ; [+3]
       33 MOVE                             R9 R0
       34 GETIMPORT                        R8 K5 [tostring]
       36 CALL                             R8 1 1
       37 JUMPIFNOTEQ                      R7 R8 ; [+13]
       39 SETTABLEKS                       R6 R1 K7 ["variant"]
       41 GETUPVAL                         R7 0
       42 GETTABLEKS                       R7 R7 K8 ["onEntryChanged"]
       44 MOVE                             R8 R1
       45 CALL                             R7 1 0
       46 GETUPVAL                         R7 0
       47 GETTABLEKS                       R7 R7 K9 ["onEntryChangeCommitted"]
       49 CALL                             R7 0 0
       50 RETURN                           R0 0
       51 FORGLOOP                         R2 2 ; [-22]
       53 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["entry"]
        5 CALL                             R1 1 1
        6 SETTABLEKS                       R0 R1 K4 ["color"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K5 ["onEntryChanged"]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 CALL                             R2 0 1
        9 GETUPVAL                         R3 3
       10 CALL                             R3 0 1
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K2 ["useState"]
       14 LOADN                            R5 300
       15 CALL                             R4 1 2
       16 LOADN                            R7 360
       17 JUMPIFLE                         R7 R4 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 GETUPVAL                         R8 4
       22 CALL                             R8 0 1
       23 JUMPIFNOT                        R8 ; [+13]
       24 GETUPVAL                         R7 5
       25 GETTABLEKS                       R7 R7 K3 ["isReadOnlyEntry"]
       27 GETTABLEKS                       R8 R0 K4 ["entry"]
       29 GETTABLEKS                       R8 R8 K5 ["slotIndex"]
       31 GETTABLEKS                       R9 R0 K4 ["entry"]
       33 GETTABLEKS                       R9 R9 K6 ["material"]
       35 CALL                             R7 2 1
       36 JUMP                             ; [+19]
       37 LOADB                            R7 1
       38 GETTABLEKS                       R8 R0 K4 ["entry"]
       40 GETTABLEKS                       R8 R8 K6 ["material"]
       42 GETIMPORT                        R9 K10 [Enum.Material.Air]
       44 JUMPIFEQ                         R8 R9 ; [+11]
       46 GETTABLEKS                       R8 R0 K4 ["entry"]
       48 GETTABLEKS                       R8 R8 K6 ["material"]
       50 GETIMPORT                        R9 K12 [Enum.Material.Water]
       52 JUMPIFEQ                         R8 R9 ; [+2]
       54 LOADB                            R7 0 +1
       55 LOADB                            R7 1
       56 GETTABLEKS                       R8 R0 K4 ["entry"]
       58 GETTABLEKS                       R8 R8 K13 ["color"]
       60 JUMPIF                           R8 ; [+8]
       61 GETUPVAL                         R8 6
       62 GETTABLEKS                       R8 R8 K14 ["getColor"]
       64 GETTABLEKS                       R9 R0 K4 ["entry"]
       66 GETTABLEKS                       R9 R9 K6 ["material"]
       68 CALL                             R8 1 1
       69 GETUPVAL                         R9 0
       70 GETTABLEKS                       R9 R9 K15 ["useMemo"]
       72 NEWCLOSURE                       R10 P0
       73 CAPTURE                          UPVAL U7
       74 CAPTURE                          VAL R0
       75 NEWTABLE                         R11 0 1
       77 GETTABLEKS                       R12 R0 K4 ["entry"]
       79 GETTABLEKS                       R12 R12 K6 ["material"]
       81 SETLIST                          R11 R12 1 [1]
       83 CALL                             R9 2 1
       84 GETUPVAL                         R10 0
       85 GETTABLEKS                       R10 R10 K15 ["useMemo"]
       87 NEWCLOSURE                       R11 P1
       88 CAPTURE                          VAL R1
       89 CAPTURE                          VAL R9
       90 NEWTABLE                         R12 0 2
       92 MOVE                             R13 R9
       93 MOVE                             R14 R1
       94 SETLIST                          R12 R13 2 [1]
       96 CALL                             R10 2 1
       97 GETUPVAL                         R11 8
       98 NEWCLOSURE                       R12 P2
       99 CAPTURE                          VAL R5
      100 CALL                             R11 1 1
      101 GETUPVAL                         R12 8
      102 NEWCLOSURE                       R13 P3
      103 CAPTURE                          VAL R0
      104 CALL                             R12 1 1
      105 GETUPVAL                         R13 8
      106 NEWCLOSURE                       R14 P4
      107 CAPTURE                          UPVAL U9
      108 CAPTURE                          VAL R0
      109 CAPTURE                          UPVAL U6
      110 CALL                             R13 1 1
      111 GETUPVAL                         R14 8
      112 NEWCLOSURE                       R15 P5
      113 CAPTURE                          VAL R0
      114 CAPTURE                          VAL R9
      115 CALL                             R14 1 1
      116 GETUPVAL                         R15 8
      117 NEWCLOSURE                       R16 P6
      118 CAPTURE                          VAL R0
      119 CALL                             R15 1 1
      120 GETUPVAL                         R17 4
      121 CALL                             R17 0 1
      122 JUMPIFNOT                        R17 ; [+11]
      123 GETUPVAL                         R16 10
      124 GETTABLEKS                       R17 R0 K4 ["entry"]
      126 GETTABLEKS                       R17 R17 K6 ["material"]
      128 GETTABLEKS                       R18 R0 K4 ["entry"]
      130 GETTABLEKS                       R18 R18 K5 ["slotIndex"]
      132 CALL                             R16 2 1
      133 JUMP                             ; [+6]
      134 GETUPVAL                         R16 10
      135 GETTABLEKS                       R17 R0 K4 ["entry"]
      137 GETTABLEKS                       R17 R17 K6 ["material"]
      139 CALL                             R16 1 1
      140 GETUPVAL                         R17 11
      141 CALL                             R17 0 1
      142 GETUPVAL                         R18 11
      143 CALL                             R18 0 1
      144 GETUPVAL                         R19 11
      145 CALL                             R19 0 1
      146 GETUPVAL                         R20 11
      147 CALL                             R20 0 1
      148 GETUPVAL                         R21 0
      149 GETTABLEKS                       R21 R21 K16 ["createElement"]
      151 GETUPVAL                         R22 12
      152 DUPTABLE                         R23 K23 [{["tag"] = "size-full", ["backgroundStyle"], ["testId"] = "DetailsPanel", ["onAbsoluteSizeChanged"]}]
      153 GETTABLEKS                       R24 R3 K24 ["Color"]
      155 GETTABLEKS                       R24 R24 K25 ["Surface"]
      157 GETTABLEKS                       R24 R24 K26 ["Surface_100"]
      159 SETTABLEKS                       R24 R23 K19 ["backgroundStyle"]
      161 SETTABLEKS                       R11 R23 K22 ["onAbsoluteSizeChanged"]
      163 DUPTABLE                         R24 K28 [{"Scroll"}]
      164 GETUPVAL                         R25 0
      165 GETTABLEKS                       R25 R25 K16 ["createElement"]
      167 GETUPVAL                         R26 13
      168 DUPTABLE                         R27 K32 [{["tag"] = "size-full", ["testId"] = "DetailsScrollView", ["layout"], ["scroll"]}]
      169 DUPTABLE                         R28 K35 [{"FillDirection", "Padding"}]
      170 GETIMPORT                        R29 K37 [Enum.FillDirection.Vertical]
      172 SETTABLEKS                       R29 R28 K33 ["FillDirection"]
      174 GETIMPORT                        R29 K40 [UDim.new]
      176 LOADN                            R30 0
      177 GETTABLEKS                       R31 R3 K41 ["Gap"]
      179 GETTABLEKS                       R31 R31 K42 ["Medium"]
      181 CALL                             R29 2 1
      182 SETTABLEKS                       R29 R28 K34 ["Padding"]
      184 SETTABLEKS                       R28 R27 K30 ["layout"]
      186 DUPTABLE                         R28 K47 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection", "scrollBarVisibility"}]
      187 GETIMPORT                        R29 K50 [Enum.AutomaticSize.Y]
      189 SETTABLEKS                       R29 R28 K43 ["AutomaticCanvasSize"]
      191 GETIMPORT                        R29 K52 [UDim2.new]
      193 CALL                             R29 0 1
      194 SETTABLEKS                       R29 R28 K44 ["CanvasSize"]
      196 GETIMPORT                        R29 K53 [Enum.ScrollingDirection.Y]
      198 SETTABLEKS                       R29 R28 K45 ["ScrollingDirection"]
      200 GETUPVAL                         R29 14
      201 GETTABLEKS                       R29 R29 K54 ["Always"]
      203 SETTABLEKS                       R29 R28 K46 ["scrollBarVisibility"]
      205 SETTABLEKS                       R28 R27 K31 ["scroll"]
      207 DUPTABLE                         R28 K58 [{"Padding", "Preview", "Title", "Settings"}]
      208 GETUPVAL                         R29 0
      209 GETTABLEKS                       R29 R29 K16 ["createElement"]
      211 LOADK                            R30 K59 ["UIPadding"]
      212 DUPTABLE                         R31 K64 [{"PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop"}]
      213 GETIMPORT                        R32 K40 [UDim.new]
      215 LOADN                            R33 0
      216 GETTABLEKS                       R34 R3 K34 ["Padding"]
      218 GETTABLEKS                       R34 R34 K42 ["Medium"]
      220 CALL                             R32 2 1
      221 SETTABLEKS                       R32 R31 K60 ["PaddingBottom"]
      223 GETIMPORT                        R32 K40 [UDim.new]
      225 LOADN                            R33 0
      226 GETTABLEKS                       R34 R3 K34 ["Padding"]
      228 GETTABLEKS                       R34 R34 K42 ["Medium"]
      230 CALL                             R32 2 1
      231 SETTABLEKS                       R32 R31 K61 ["PaddingLeft"]
      233 GETIMPORT                        R32 K40 [UDim.new]
      235 LOADN                            R33 0
      236 GETTABLEKS                       R34 R3 K34 ["Padding"]
      238 GETTABLEKS                       R34 R34 K42 ["Medium"]
      240 CALL                             R32 2 1
      241 SETTABLEKS                       R32 R31 K62 ["PaddingRight"]
      243 GETIMPORT                        R32 K40 [UDim.new]
      245 LOADN                            R33 0
      246 GETTABLEKS                       R34 R3 K34 ["Padding"]
      248 GETTABLEKS                       R34 R34 K42 ["Medium"]
      250 CALL                             R32 2 1
      251 SETTABLEKS                       R32 R31 K63 ["PaddingTop"]
      253 CALL                             R29 2 1
      254 SETTABLEKS                       R29 R28 K34 ["Padding"]
      256 GETUPVAL                         R29 0
      257 GETTABLEKS                       R29 R29 K16 ["createElement"]
      259 GETUPVAL                         R30 12
      260 DUPTABLE                         R31 K69 [{["tag"] = "size-full-0 radius-large clip bg-surface-200", ["LayoutOrder"], ["testId"] = "DetailsPreview", ["aspectRatio"]}]
      261 MOVE                             R32 R17
      262 CALL                             R32 0 1
      263 SETTABLEKS                       R32 R31 K66 ["LayoutOrder"]
      265 DUPTABLE                         R32 K74 [{["AspectRatio"] = 1, ["AspectType"], ["DominantAxis"]}]
      266 GETIMPORT                        R33 K76 [Enum.AspectType.ScaleWithParentSize]
      268 SETTABLEKS                       R33 R32 K72 ["AspectType"]
      270 GETIMPORT                        R33 K78 [Enum.DominantAxis.Width]
      272 SETTABLEKS                       R33 R32 K73 ["DominantAxis"]
      274 SETTABLEKS                       R32 R31 K68 ["aspectRatio"]
      276 DUPTABLE                         R32 K81 [{"CloseBar", "MaterialPreview"}]
      277 GETUPVAL                         R33 0
      278 GETTABLEKS                       R33 R33 K16 ["createElement"]
      280 GETUPVAL                         R34 12
      281 DUPTABLE                         R35 K85 [{["tag"] = "row align-x-right align-y-center size-full-600 padding-right-small padding-top-small", ["ZIndex"] = 2}]
      282 DUPTABLE                         R36 K87 [{"CloseButton"}]
      283 GETUPVAL                         R37 0
      284 GETTABLEKS                       R37 R37 K16 ["createElement"]
      286 GETUPVAL                         R38 15
      287 DUPTABLE                         R39 K92 [{["icon"], ["variant"], ["onActivated"], ["size"], ["testId"] = "CloseButton"}]
      288 GETUPVAL                         R40 16
      289 GETTABLEKS                       R40 R40 K93 ["Icon"]
      291 GETTABLEKS                       R40 R40 K94 ["X"]
      293 SETTABLEKS                       R40 R39 K88 ["icon"]
      295 GETUPVAL                         R40 17
      296 GETTABLEKS                       R40 R40 K95 ["OverMedia"]
      298 SETTABLEKS                       R40 R39 K89 ["variant"]
      300 GETTABLEKS                       R40 R0 K96 ["onClose"]
      302 SETTABLEKS                       R40 R39 K90 ["onActivated"]
      304 GETUPVAL                         R40 18
      305 GETTABLEKS                       R40 R40 K97 ["XSmall"]
      307 SETTABLEKS                       R40 R39 K91 ["size"]
      309 CALL                             R37 2 1
      310 SETTABLEKS                       R37 R36 K86 ["CloseButton"]
      312 CALL                             R33 3 1
      313 SETTABLEKS                       R33 R32 K79 ["CloseBar"]
      315 GETUPVAL                         R34 19
      316 CALL                             R34 0 1
      317 JUMPIFNOT                        R34 ; [+47]
      318 GETUPVAL                         R33 0
      319 GETTABLEKS                       R33 R33 K16 ["createElement"]
      321 GETUPVAL                         R34 20
      322 DUPTABLE                         R35 K102 [{"material", "variant", "color", "previewOverride", "backgroundColor", "cornerRadius", "Size"}]
      323 GETTABLEKS                       R36 R0 K4 ["entry"]
      325 GETTABLEKS                       R36 R36 K6 ["material"]
      327 SETTABLEKS                       R36 R35 K6 ["material"]
      329 GETTABLEKS                       R36 R0 K4 ["entry"]
      331 GETTABLEKS                       R36 R36 K89 ["variant"]
      333 SETTABLEKS                       R36 R35 K89 ["variant"]
      335 SETTABLEKS                       R8 R35 K13 ["color"]
      337 SETTABLEKS                       R16 R35 K98 ["previewOverride"]
      339 GETIMPORT                        R38 K105 [Enum.StudioStyleGuideColor.ViewPortBackground]
      341 NAMECALL                         R36 R2 K106 ["GetColor"]
      343 CALL                             R36 2 1
      344 SETTABLEKS                       R36 R35 K99 ["backgroundColor"]
      346 GETIMPORT                        R36 K40 [UDim.new]
      348 LOADN                            R37 0
      349 GETTABLEKS                       R38 R3 K107 ["Radius"]
      351 GETTABLEKS                       R38 R38 K108 ["Large"]
      353 CALL                             R36 2 1
      354 SETTABLEKS                       R36 R35 K100 ["cornerRadius"]
      356 GETIMPORT                        R36 K110 [UDim2.fromScale]
      358 LOADN                            R37 1
      359 LOADN                            R38 1
      360 CALL                             R36 2 1
      361 SETTABLEKS                       R36 R35 K101 ["Size"]
      363 CALL                             R33 2 1
      364 JUMP                             ; [+69]
      365 GETUPVAL                         R33 0
      366 GETTABLEKS                       R33 R33 K16 ["createElement"]
      368 GETUPVAL                         R34 21
      369 DUPTABLE                         R35 K118 [{["Material"], ["OverrideColor"], ["OverrideTransparency"], ["MaterialPreviewGeometryType"], ["BackgroundColor"], ["Size"], ["CornerRadius"], ["Static"] = True}]
      370 JUMPIFNOT                        R16 ; [+3]
      371 GETTABLEKS                       R36 R16 K6 ["material"]
      373 JUMP                             ; [+14]
      374 GETTABLEKS                       R37 R0 K4 ["entry"]
      376 GETTABLEKS                       R37 R37 K89 ["variant"]
      378 JUMPIFNOT                        R37 ; [+5]
      379 GETTABLEKS                       R36 R0 K4 ["entry"]
      381 GETTABLEKS                       R36 R36 K89 ["variant"]
      383 JUMP                             ; [+4]
      384 GETTABLEKS                       R36 R0 K4 ["entry"]
      386 GETTABLEKS                       R36 R36 K6 ["material"]
      388 SETTABLEKS                       R36 R35 K8 ["Material"]
      390 JUMPIFNOT                        R16 ; [+3]
      391 GETTABLEKS                       R36 R16 K13 ["color"]
      393 JUMP                             ; [+1]
      394 MOVE                             R36 R8
      395 SETTABLEKS                       R36 R35 K111 ["OverrideColor"]
      397 JUMPIFNOT                        R16 ; [+3]
      398 GETTABLEKS                       R36 R16 K119 ["transparency"]
      400 JUMP                             ; [+1]
      401 LOADNIL                          R36
      402 SETTABLEKS                       R36 R35 K112 ["OverrideTransparency"]
      404 GETUPVAL                         R36 22
      405 GETTABLEKS                       R36 R36 K120 ["CubeCornerOn"]
      407 SETTABLEKS                       R36 R35 K113 ["MaterialPreviewGeometryType"]
      409 GETIMPORT                        R38 K105 [Enum.StudioStyleGuideColor.ViewPortBackground]
      411 NAMECALL                         R36 R2 K106 ["GetColor"]
      413 CALL                             R36 2 1
      414 SETTABLEKS                       R36 R35 K114 ["BackgroundColor"]
      416 GETIMPORT                        R36 K110 [UDim2.fromScale]
      418 LOADN                            R37 1
      419 LOADN                            R38 1
      420 CALL                             R36 2 1
      421 SETTABLEKS                       R36 R35 K101 ["Size"]
      423 GETIMPORT                        R36 K40 [UDim.new]
      425 LOADN                            R37 0
      426 GETTABLEKS                       R38 R3 K107 ["Radius"]
      428 GETTABLEKS                       R38 R38 K108 ["Large"]
      430 CALL                             R36 2 1
      431 SETTABLEKS                       R36 R35 K115 ["CornerRadius"]
      433 CALL                             R33 2 1
      434 SETTABLEKS                       R33 R32 K80 ["MaterialPreview"]
      436 CALL                             R29 3 1
      437 SETTABLEKS                       R29 R28 K55 ["Preview"]
      439 GETUPVAL                         R29 0
      440 GETTABLEKS                       R29 R29 K16 ["createElement"]
      442 GETUPVAL                         R30 12
      443 DUPTABLE                         R31 K122 [{["tag"] = "col gap-xsmall size-full-0 auto-y", ["LayoutOrder"]}]
      444 MOVE                             R32 R17
      445 CALL                             R32 0 1
      446 SETTABLEKS                       R32 R31 K66 ["LayoutOrder"]
      448 DUPTABLE                         R32 K125 [{"Row", "Divider"}]
      449 GETUPVAL                         R33 0
      450 GETTABLEKS                       R33 R33 K16 ["createElement"]
      452 GETUPVAL                         R34 12
      453 DUPTABLE                         R35 K127 [{["tag"] = "row align-y-center gap-xsmall size-full-800", ["LayoutOrder"]}]
      454 MOVE                             R36 R19
      455 CALL                             R36 0 1
      456 SETTABLEKS                       R36 R35 K66 ["LayoutOrder"]
      458 DUPTABLE                         R36 K131 [{"Name", "DuplicateButton", "DeleteButton"}]
      459 JUMPIFNOT                        R7 ; [+17]
      460 GETUPVAL                         R37 0
      461 GETTABLEKS                       R37 R37 K16 ["createElement"]
      463 GETUPVAL                         R38 23
      464 DUPTABLE                         R39 K135 [{["tag"] = "grow size-0-full text-title-medium text-align-x-left content-emphasis", ["LayoutOrder"], ["Text"], ["testId"] = "MaterialName"}]
      465 MOVE                             R40 R20
      466 CALL                             R40 0 1
      467 SETTABLEKS                       R40 R39 K66 ["LayoutOrder"]
      469 GETTABLEKS                       R40 R0 K4 ["entry"]
      471 GETTABLEKS                       R40 R40 K136 ["name"]
      473 SETTABLEKS                       R40 R39 K133 ["Text"]
      475 CALL                             R37 2 1
      476 JUMP                             ; [+43]
      477 GETUPVAL                         R37 0
      478 GETTABLEKS                       R37 R37 K16 ["createElement"]
      480 GETUPVAL                         R38 12
      481 DUPTABLE                         R39 K138 [{["tag"] = "grow size-0-full", ["LayoutOrder"]}]
      482 MOVE                             R40 R20
      483 CALL                             R40 0 1
      484 SETTABLEKS                       R40 R39 K66 ["LayoutOrder"]
      486 DUPTABLE                         R40 K140 [{"Input"}]
      487 GETUPVAL                         R41 0
      488 GETTABLEKS                       R41 R41 K16 ["createElement"]
      490 GETUPVAL                         R42 24
      491 DUPTABLE                         R43 K148 [{["label"] = "", ["onChanged"], ["onFocusLost"], ["size"], ["text"], ["testId"] = "MaterialNameInput", ["width"]}]
      492 SETTABLEKS                       R12 R43 K143 ["onChanged"]
      494 GETTABLEKS                       R44 R0 K149 ["onEntryChangeCommitted"]
      496 SETTABLEKS                       R44 R43 K144 ["onFocusLost"]
      498 GETUPVAL                         R44 18
      499 GETTABLEKS                       R44 R44 K150 ["Small"]
      501 SETTABLEKS                       R44 R43 K91 ["size"]
      503 GETTABLEKS                       R44 R0 K4 ["entry"]
      505 GETTABLEKS                       R44 R44 K136 ["name"]
      507 SETTABLEKS                       R44 R43 K145 ["text"]
      509 GETIMPORT                        R44 K40 [UDim.new]
      511 LOADN                            R45 1
      512 LOADN                            R46 0
      513 CALL                             R44 2 1
      514 SETTABLEKS                       R44 R43 K147 ["width"]
      516 CALL                             R41 2 1
      517 SETTABLEKS                       R41 R40 K139 ["Input"]
      519 CALL                             R37 3 1
      520 SETTABLEKS                       R37 R36 K128 ["Name"]
      522 JUMPIFNOT                        R7 ; [+2]
      523 LOADNIL                          R37
      524 JUMP                             ; [+44]
      525 GETUPVAL                         R37 0
      526 GETTABLEKS                       R37 R37 K16 ["createElement"]
      528 GETUPVAL                         R38 25
      529 DUPTABLE                         R39 K153 [{["LayoutOrder"], ["title"], ["testId"] = "DuplicateTooltip"}]
      530 MOVE                             R40 R20
      531 CALL                             R40 0 1
      532 SETTABLEKS                       R40 R39 K66 ["LayoutOrder"]
      534 LOADK                            R42 K154 ["Plugin"]
      535 LOADK                            R43 K152 ["DuplicateTooltip"]
      536 NAMECALL                         R40 R1 K155 ["getText"]
      538 CALL                             R40 3 1
      539 SETTABLEKS                       R40 R39 K151 ["title"]
      541 GETUPVAL                         R40 0
      542 GETTABLEKS                       R40 R40 K16 ["createElement"]
      544 GETUPVAL                         R41 15
      545 DUPTABLE                         R42 K157 [{["icon"], ["isDisabled"], ["onActivated"], ["size"], ["testId"] = "DuplicateButton"}]
      546 GETUPVAL                         R43 16
      547 GETTABLEKS                       R43 R43 K93 ["Icon"]
      549 GETTABLEKS                       R43 R43 K158 ["TwoStackedSquares"]
      551 SETTABLEKS                       R43 R42 K88 ["icon"]
      553 GETTABLEKS                       R44 R0 K159 ["canDuplicate"]
      555 NOT                              R43 R44
      556 SETTABLEKS                       R43 R42 K156 ["isDisabled"]
      558 GETTABLEKS                       R43 R0 K160 ["onDuplicate"]
      560 SETTABLEKS                       R43 R42 K90 ["onActivated"]
      562 GETUPVAL                         R43 18
      563 GETTABLEKS                       R43 R43 K97 ["XSmall"]
      565 SETTABLEKS                       R43 R42 K91 ["size"]
      567 CALL                             R40 2 -1
      568 CALL                             R37 -1 1
      569 SETTABLEKS                       R37 R36 K129 ["DuplicateButton"]
      571 JUMPIFNOT                        R7 ; [+2]
      572 LOADNIL                          R37
      573 JUMP                             ; [+39]
      574 GETUPVAL                         R37 0
      575 GETTABLEKS                       R37 R37 K16 ["createElement"]
      577 GETUPVAL                         R38 25
      578 DUPTABLE                         R39 K162 [{["LayoutOrder"], ["title"], ["testId"] = "DeleteTooltip"}]
      579 MOVE                             R40 R20
      580 CALL                             R40 0 1
      581 SETTABLEKS                       R40 R39 K66 ["LayoutOrder"]
      583 LOADK                            R42 K154 ["Plugin"]
      584 LOADK                            R43 K161 ["DeleteTooltip"]
      585 NAMECALL                         R40 R1 K155 ["getText"]
      587 CALL                             R40 3 1
      588 SETTABLEKS                       R40 R39 K151 ["title"]
      590 GETUPVAL                         R40 0
      591 GETTABLEKS                       R40 R40 K16 ["createElement"]
      593 GETUPVAL                         R41 15
      594 DUPTABLE                         R42 K163 [{["icon"], ["onActivated"], ["size"], ["testId"] = "DeleteButton"}]
      595 GETUPVAL                         R43 16
      596 GETTABLEKS                       R43 R43 K93 ["Icon"]
      598 GETTABLEKS                       R43 R43 K164 ["TrashCan"]
      600 SETTABLEKS                       R43 R42 K88 ["icon"]
      602 GETTABLEKS                       R43 R0 K165 ["onDelete"]
      604 SETTABLEKS                       R43 R42 K90 ["onActivated"]
      606 GETUPVAL                         R43 18
      607 GETTABLEKS                       R43 R43 K97 ["XSmall"]
      609 SETTABLEKS                       R43 R42 K91 ["size"]
      611 CALL                             R40 2 -1
      612 CALL                             R37 -1 1
      613 SETTABLEKS                       R37 R36 K130 ["DeleteButton"]
      615 CALL                             R33 3 1
      616 SETTABLEKS                       R33 R32 K123 ["Row"]
      618 GETUPVAL                         R33 0
      619 GETTABLEKS                       R33 R33 K16 ["createElement"]
      621 GETUPVAL                         R34 26
      622 DUPTABLE                         R35 K166 [{"LayoutOrder"}]
      623 MOVE                             R36 R19
      624 CALL                             R36 0 1
      625 SETTABLEKS                       R36 R35 K66 ["LayoutOrder"]
      627 CALL                             R33 2 1
      628 SETTABLEKS                       R33 R32 K124 ["Divider"]
      630 CALL                             R29 3 1
      631 SETTABLEKS                       R29 R28 K56 ["Title"]
      633 JUMPIFNOT                        R7 ; [+2]
      634 LOADNIL                          R29
      635 JUMP                             ; [+176]
      636 GETUPVAL                         R29 0
      637 GETTABLEKS                       R29 R29 K16 ["createElement"]
      639 GETUPVAL                         R30 12
      640 DUPTABLE                         R31 K168 [{["tag"] = "col gap-medium size-full-0 auto-y", ["LayoutOrder"], ["testId"] = "Settings"}]
      641 MOVE                             R32 R17
      642 CALL                             R32 0 1
      643 SETTABLEKS                       R32 R31 K66 ["LayoutOrder"]
      645 DUPTABLE                         R32 K172 [{"Header", "BaseMaterial", "Variant", "Color"}]
      646 GETUPVAL                         R33 0
      647 GETTABLEKS                       R33 R33 K16 ["createElement"]
      649 GETUPVAL                         R34 23
      650 DUPTABLE                         R35 K174 [{["tag"] = "size-full-600 text-title-small text-align-x-left content-emphasis", ["LayoutOrder"], ["Text"]}]
      651 MOVE                             R36 R18
      652 CALL                             R36 0 1
      653 SETTABLEKS                       R36 R35 K66 ["LayoutOrder"]
      655 LOADK                            R38 K154 ["Plugin"]
      656 LOADK                            R39 K175 ["SettingsLabel"]
      657 NAMECALL                         R36 R1 K155 ["getText"]
      659 CALL                             R36 3 1
      660 SETTABLEKS                       R36 R35 K133 ["Text"]
      662 CALL                             R33 2 1
      663 SETTABLEKS                       R33 R32 K169 ["Header"]
      665 GETUPVAL                         R33 0
      666 GETTABLEKS                       R33 R33 K16 ["createElement"]
      668 GETUPVAL                         R34 27
      669 DUPTABLE                         R35 K181 [{["layoutOrder"], ["label"], ["isWide"], ["controlWidth"] = 140, ["control"]}]
      670 MOVE                             R36 R18
      671 CALL                             R36 0 1
      672 SETTABLEKS                       R36 R35 K176 ["layoutOrder"]
      674 LOADK                            R38 K154 ["Plugin"]
      675 LOADK                            R39 K182 ["BaseMaterialLabel"]
      676 NAMECALL                         R36 R1 K155 ["getText"]
      678 CALL                             R36 3 1
      679 SETTABLEKS                       R36 R35 K141 ["label"]
      681 SETTABLEKS                       R6 R35 K177 ["isWide"]
      683 GETUPVAL                         R36 0
      684 GETTABLEKS                       R36 R36 K16 ["createElement"]
      686 GETUPVAL                         R37 28
      687 DUPTABLE                         R38 K186 [{["items"], ["label"] = "", ["onItemChanged"], ["size"], ["variant"], ["value"], ["width"]}]
      688 GETUPVAL                         R39 29
      689 SETTABLEKS                       R39 R38 K183 ["items"]
      691 SETTABLEKS                       R13 R38 K184 ["onItemChanged"]
      693 GETUPVAL                         R39 18
      694 GETTABLEKS                       R39 R39 K150 ["Small"]
      696 SETTABLEKS                       R39 R38 K91 ["size"]
      698 GETUPVAL                         R39 30
      699 GETTABLEKS                       R39 R39 K187 ["Contrast"]
      701 SETTABLEKS                       R39 R38 K89 ["variant"]
      703 GETTABLEKS                       R39 R0 K4 ["entry"]
      705 GETTABLEKS                       R39 R39 K6 ["material"]
      707 GETTABLEKS                       R39 R39 K128 ["Name"]
      709 SETTABLEKS                       R39 R38 K185 ["value"]
      711 GETIMPORT                        R39 K40 [UDim.new]
      713 LOADN                            R40 1
      714 LOADN                            R41 0
      715 CALL                             R39 2 1
      716 SETTABLEKS                       R39 R38 K147 ["width"]
      718 CALL                             R36 2 1
      719 SETTABLEKS                       R36 R35 K180 ["control"]
      721 CALL                             R33 2 1
      722 SETTABLEKS                       R33 R32 K170 ["BaseMaterial"]
      724 GETUPVAL                         R33 0
      725 GETTABLEKS                       R33 R33 K16 ["createElement"]
      727 GETUPVAL                         R34 27
      728 DUPTABLE                         R35 K181 [{["layoutOrder"], ["label"], ["isWide"], ["controlWidth"] = 140, ["control"]}]
      729 MOVE                             R36 R18
      730 CALL                             R36 0 1
      731 SETTABLEKS                       R36 R35 K176 ["layoutOrder"]
      733 LOADK                            R38 K154 ["Plugin"]
      734 LOADK                            R39 K188 ["MaterialVariantLabel"]
      735 NAMECALL                         R36 R1 K155 ["getText"]
      737 CALL                             R36 3 1
      738 SETTABLEKS                       R36 R35 K141 ["label"]
      740 SETTABLEKS                       R6 R35 K177 ["isWide"]
      742 GETUPVAL                         R36 0
      743 GETTABLEKS                       R36 R36 K16 ["createElement"]
      745 GETUPVAL                         R37 28
      746 DUPTABLE                         R38 K186 [{["items"], ["label"] = "", ["onItemChanged"], ["size"], ["variant"], ["value"], ["width"]}]
      747 SETTABLEKS                       R10 R38 K183 ["items"]
      749 SETTABLEKS                       R14 R38 K184 ["onItemChanged"]
      751 GETUPVAL                         R39 18
      752 GETTABLEKS                       R39 R39 K150 ["Small"]
      754 SETTABLEKS                       R39 R38 K91 ["size"]
      756 GETUPVAL                         R39 30
      757 GETTABLEKS                       R39 R39 K187 ["Contrast"]
      759 SETTABLEKS                       R39 R38 K89 ["variant"]
      761 GETTABLEKS                       R40 R0 K4 ["entry"]
      763 GETTABLEKS                       R40 R40 K89 ["variant"]
      765 JUMPIFNOT                        R40 ; [+7]
      766 GETTABLEKS                       R39 R0 K4 ["entry"]
      768 GETTABLEKS                       R39 R39 K89 ["variant"]
      770 GETTABLEKS                       R39 R39 K128 ["Name"]
      772 JUMP                             ; [+1]
      773 LOADK                            R39 K189 ["__none__"]
      774 SETTABLEKS                       R39 R38 K185 ["value"]
      776 GETIMPORT                        R39 K40 [UDim.new]
      778 LOADN                            R40 1
      779 LOADN                            R41 0
      780 CALL                             R39 2 1
      781 SETTABLEKS                       R39 R38 K147 ["width"]
      783 CALL                             R36 2 1
      784 SETTABLEKS                       R36 R35 K180 ["control"]
      786 CALL                             R33 2 1
      787 SETTABLEKS                       R33 R32 K171 ["Variant"]
      789 GETUPVAL                         R33 0
      790 GETTABLEKS                       R33 R33 K16 ["createElement"]
      792 GETUPVAL                         R34 31
      793 DUPTABLE                         R35 K192 [{"layoutOrder", "color", "isWide", "onColorChangeCommitted", "onColorChanged"}]
      794 MOVE                             R36 R18
      795 CALL                             R36 0 1
      796 SETTABLEKS                       R36 R35 K176 ["layoutOrder"]
      798 SETTABLEKS                       R8 R35 K13 ["color"]
      800 SETTABLEKS                       R6 R35 K177 ["isWide"]
      802 GETTABLEKS                       R36 R0 K149 ["onEntryChangeCommitted"]
      804 SETTABLEKS                       R36 R35 K190 ["onColorChangeCommitted"]
      806 SETTABLEKS                       R15 R35 K191 ["onColorChanged"]
      808 CALL                             R33 2 1
      809 SETTABLEKS                       R33 R32 K24 ["Color"]
      811 CALL                             R29 3 1
      812 SETTABLEKS                       R29 R28 K57 ["Settings"]
      814 CALL                             R25 3 1
      815 SETTABLEKS                       R25 R24 K27 ["Scroll"]
      817 CALL                             R21 3 -1
      818 RETURN                           R21 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["BuilderIcons"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Components"]
       18 GETTABLEKS                       R3 R3 K9 ["DetailsPanel"]
       20 GETTABLEKS                       R3 R3 K10 ["ColorControl"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Parent"]
       27 GETTABLEKS                       R4 R4 K11 ["Foundation"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K8 ["Components"]
       34 GETTABLEKS                       R5 R5 K9 ["DetailsPanel"]
       36 GETTABLEKS                       R5 R5 K12 ["LabeledControl"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Parent"]
       43 GETTABLEKS                       R6 R6 K13 ["MaterialFrameworkDeprecated"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K8 ["Components"]
       50 GETTABLEKS                       R7 R7 K14 ["MaterialPreview"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K15 ["Libraries"]
       57 GETTABLEKS                       R8 R8 K16 ["MaterialVariants"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K6 ["Parent"]
       64 GETTABLEKS                       R9 R9 K17 ["React"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K6 ["Parent"]
       71 GETTABLEKS                       R10 R10 K18 ["ReactUtils"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K5 [require]
       76 GETTABLEKS                       R11 R0 K6 ["Parent"]
       78 GETTABLEKS                       R11 R11 K19 ["StudioFoundation"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K20 ["Domain"]
       85 GETTABLEKS                       R12 R12 K21 ["TerrainMaterials"]
       87 CALL                             R11 1 1
       88 GETIMPORT                        R12 K5 [require]
       90 GETTABLEKS                       R13 R0 K20 ["Domain"]
       92 GETTABLEKS                       R13 R13 K22 ["SlotCollection"]
       94 CALL                             R12 1 1
       95 GETIMPORT                        R13 K5 [require]
       97 GETTABLEKS                       R14 R0 K20 ["Domain"]
       99 GETTABLEKS                       R14 R14 K23 ["TerrainMaterialTypes"]
      101 CALL                             R13 1 1
      102 GETIMPORT                        R14 K5 [require]
      104 GETTABLEKS                       R15 R0 K24 ["Util"]
      106 GETTABLEKS                       R15 R15 K25 ["airWaterOverride"]
      108 CALL                             R14 1 1
      109 GETIMPORT                        R15 K5 [require]
      111 GETTABLEKS                       R16 R0 K26 ["Hooks"]
      113 GETTABLEKS                       R16 R16 K27 ["useStudioTheme"]
      115 CALL                             R15 1 1
      116 GETIMPORT                        R16 K5 [require]
      118 GETTABLEKS                       R17 R0 K28 ["Flags"]
      120 GETTABLEKS                       R17 R17 K29 ["getFFlagTerrainPaletteUseMaterialFrameworkPreview"]
      122 CALL                             R16 1 1
      123 GETIMPORT                        R17 K5 [require]
      125 GETTABLEKS                       R18 R0 K28 ["Flags"]
      127 GETTABLEKS                       R18 R18 K30 ["getFFlagTerrainPaletteRemoveWaterMaterial"]
      129 CALL                             R17 1 1
      130 GETTABLEKS                       R18 R3 K31 ["Divider"]
      132 GETTABLEKS                       R19 R3 K32 ["Dropdown"]
      134 GETTABLEKS                       R19 R19 K33 ["Root"]
      136 GETTABLEKS                       R20 R3 K34 ["IconButton"]
      138 GETTABLEKS                       R21 R3 K35 ["Enums"]
      140 GETTABLEKS                       R21 R21 K36 ["ButtonVariant"]
      142 GETTABLEKS                       R22 R3 K35 ["Enums"]
      144 GETTABLEKS                       R22 R22 K37 ["InputSize"]
      146 GETTABLEKS                       R23 R3 K35 ["Enums"]
      148 GETTABLEKS                       R23 R23 K38 ["InputVariant"]
      150 GETTABLEKS                       R24 R10 K39 ["Contexts"]
      152 GETTABLEKS                       R24 R24 K40 ["Localization"]
      154 GETTABLEKS                       R25 R5 K8 ["Components"]
      156 GETTABLEKS                       R25 R25 K14 ["MaterialPreview"]
      158 GETTABLEKS                       R26 R5 K35 ["Enums"]
      160 GETTABLEKS                       R26 R26 K41 ["MaterialPreviewGeometryType"]
      162 GETTABLEKS                       R27 R3 K42 ["ScrollView"]
      164 GETTABLEKS                       R28 R3 K43 ["Text"]
      166 GETTABLEKS                       R29 R3 K44 ["TextInput"]
      168 GETTABLEKS                       R30 R3 K45 ["Tooltip"]
      170 GETTABLEKS                       R31 R3 K46 ["View"]
      172 GETTABLEKS                       R32 R3 K35 ["Enums"]
      174 GETTABLEKS                       R32 R32 K47 ["Visibility"]
      176 GETTABLEKS                       R33 R9 K48 ["createNextOrder"]
      178 GETTABLEKS                       R34 R9 K49 ["useEventCallback"]
      180 GETTABLEKS                       R35 R3 K26 ["Hooks"]
      182 GETTABLEKS                       R35 R35 K50 ["useTokens"]
      184 NEWTABLE                         R36 0 0
      186 NEWTABLE                         R37 0 0
      188 GETTABLEKS                       R38 R11 K51 ["materials"]
      190 LOADNIL                          R39
      191 LOADNIL                          R40
      192 FORGPREP                         R38
      193 GETIMPORT                        R43 K55 [Enum.Material.Air]
      195 JUMPIFEQ                         R42 R43 ; [+23]
      197 GETIMPORT                        R43 K57 [Enum.Material.Water]
      199 JUMPIFEQ                         R42 R43 ; [+19]
      201 DUPTABLE                         R45 K60 [{"id", "text"}]
      202 GETTABLEKS                       R46 R42 K61 ["Name"]
      204 SETTABLEKS                       R46 R45 K58 ["id"]
      206 GETTABLEKS                       R46 R42 K61 ["Name"]
      208 SETTABLEKS                       R46 R45 K59 ["text"]
      210 FASTCALL2                        TABLE_INSERT R36 R45 ; [+4]
      212 MOVE                             R44 R36
      213 GETIMPORT                        R43 K64 [table.insert]
      215 CALL                             R43 2 0
      216 GETTABLEKS                       R43 R42 K61 ["Name"]
      218 SETTABLE                         R42 R37 R43
      219 FORGLOOP                         R38 2 ; [-27]
      221 DUPCLOSURE                       R38 K65 [PROTO_7]
      222 CAPTURE                          VAL R8
      223 CAPTURE                          VAL R24
      224 CAPTURE                          VAL R15
      225 CAPTURE                          VAL R35
      226 CAPTURE                          VAL R17
      227 CAPTURE                          VAL R12
      228 CAPTURE                          VAL R11
      229 CAPTURE                          VAL R7
      230 CAPTURE                          VAL R34
      231 CAPTURE                          VAL R37
      232 CAPTURE                          VAL R14
      233 CAPTURE                          VAL R33
      234 CAPTURE                          VAL R31
      235 CAPTURE                          VAL R27
      236 CAPTURE                          VAL R32
      237 CAPTURE                          VAL R20
      238 CAPTURE                          VAL R1
      239 CAPTURE                          VAL R21
      240 CAPTURE                          VAL R22
      241 CAPTURE                          VAL R16
      242 CAPTURE                          VAL R6
      243 CAPTURE                          VAL R25
      244 CAPTURE                          VAL R26
      245 CAPTURE                          VAL R28
      246 CAPTURE                          VAL R29
      247 CAPTURE                          VAL R30
      248 CAPTURE                          VAL R18
      249 CAPTURE                          VAL R4
      250 CAPTURE                          VAL R19
      251 CAPTURE                          VAL R36
      252 CAPTURE                          VAL R23
      253 CAPTURE                          VAL R2
      254 RETURN                           R38 1
