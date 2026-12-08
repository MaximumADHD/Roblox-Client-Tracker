MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Framework"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K7 ["Styling"]
       20 GETTABLEKS                       R2 R2 K8 ["createStyleRule"]
       22 GETIMPORT                        R3 K4 [require]
       24 GETTABLEKS                       R4 R0 K9 ["Src"]
       26 GETTABLEKS                       R4 R4 K10 ["Resources"]
       28 GETTABLEKS                       R4 R4 K11 ["StyleTips"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K13 [game]
       33 LOADK                            R6 K14 ["ActivityHistoryCompactUI"]
       34 NAMECALL                         R4 R4 K15 ["GetFastFlag"]
       36 CALL                             R4 2 1
       37 GETTABLEKS                       R5 R3 K16 ["defaultPadding"]
       39 JUMPIFNOT                        R4 ; [+3]
       40 GETTABLEKS                       R6 R3 K17 ["filterHeaderHeight"]
       42 JUMPIF                           R6 ; [+4]
       43 GETTABLEKS                       R7 R3 K18 ["normalFontSize"]
       45 MULK                             R8 R5 K19 [2]
       46 ADD                              R6 R7 R8
       47 GETTABLEKS                       R7 R3 K20 ["smallPadding"]
       49 GETTABLEKS                       R8 R3 K21 ["defaultIconSize"]
       51 MOVE                             R9 R2
       52 LOADK                            R10 K22 [".Component-ActivityHistoryMain"]
       53 DUPTABLE                         R11 K25 [{"Size", "BackgroundColor3"}]
       54 GETIMPORT                        R12 K28 [UDim2.fromScale]
       56 LOADN                            R13 1
       57 LOADN                            R14 1
       58 CALL                             R12 2 1
       59 SETTABLEKS                       R12 R11 K23 ["Size"]
       61 JUMPIFNOT                        R4 ; [+2]
       62 LOADK                            R12 K29 ["$FoundationColorsBackgroundPaper"]
       63 JUMP                             ; [+1]
       64 LOADK                            R12 K30 ["$BackgroundPaper"]
       65 SETTABLEKS                       R12 R11 K24 ["BackgroundColor3"]
       67 NEWTABLE                         R12 0 2
       69 MOVE                             R13 R2
       70 LOADK                            R14 K31 ["> #EventList"]
       71 DUPTABLE                         R15 K32 [{"Size"}]
       72 GETIMPORT                        R16 K34 [UDim2.new]
       74 LOADN                            R17 1
       75 LOADN                            R18 0
       76 LOADN                            R19 1
       77 LOADK                            R20 K35 [-0]
       78 CALL                             R16 4 1
       79 SETTABLEKS                       R16 R15 K23 ["Size"]
       81 NEWTABLE                         R16 0 5
       83 MOVE                             R17 R2
       84 LOADK                            R18 K36 ["::UIPadding"]
       85 DUPTABLE                         R19 K41 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       86 GETIMPORT                        R20 K43 [UDim.new]
       88 LOADN                            R21 0
       89 JUMPIFNOT                        R4 ; [+2]
       90 LOADN                            R22 1
       91 JUMP                             ; [+1]
       92 MOVE                             R22 R7
       93 CALL                             R20 2 1
       94 SETTABLEKS                       R20 R19 K37 ["PaddingTop"]
       96 GETIMPORT                        R20 K43 [UDim.new]
       98 LOADN                            R21 0
       99 JUMPIFNOT                        R4 ; [+2]
      100 LOADN                            R22 1
      101 JUMP                             ; [+1]
      102 MOVE                             R22 R7
      103 CALL                             R20 2 1
      104 SETTABLEKS                       R20 R19 K38 ["PaddingBottom"]
      106 GETIMPORT                        R20 K43 [UDim.new]
      108 LOADN                            R21 0
      109 JUMPIFNOT                        R4 ; [+2]
      110 LOADN                            R22 1
      111 JUMP                             ; [+1]
      112 MOVE                             R22 R7
      113 CALL                             R20 2 1
      114 SETTABLEKS                       R20 R19 K39 ["PaddingLeft"]
      116 GETIMPORT                        R20 K43 [UDim.new]
      118 LOADN                            R21 0
      119 JUMPIFNOT                        R4 ; [+2]
      120 LOADN                            R22 1
      121 JUMP                             ; [+1]
      122 MOVE                             R22 R7
      123 CALL                             R20 2 1
      124 SETTABLEKS                       R20 R19 K40 ["PaddingRight"]
      126 CALL                             R17 2 1
      127 MOVE                             R18 R2
      128 LOADK                            R19 K44 ["> #Header"]
      129 DUPTABLE                         R20 K25 [{"Size", "BackgroundColor3"}]
      130 GETIMPORT                        R21 K34 [UDim2.new]
      132 LOADN                            R22 1
      133 LOADN                            R23 0
      134 LOADN                            R24 0
      135 MOVE                             R25 R6
      136 CALL                             R21 4 1
      137 SETTABLEKS                       R21 R20 K23 ["Size"]
      139 JUMPIFNOT                        R4 ; [+2]
      140 LOADK                            R21 K45 ["$FoundationColorsShift100"]
      141 JUMP                             ; [+1]
      142 LOADK                            R21 K30 ["$BackgroundPaper"]
      143 SETTABLEKS                       R21 R20 K24 ["BackgroundColor3"]
      145 NEWTABLE                         R21 0 3
      147 MOVE                             R22 R2
      148 LOADK                            R23 K46 ["::UICorner"]
      149 DUPTABLE                         R24 K48 [{"CornerRadius"}]
      150 GETIMPORT                        R25 K43 [UDim.new]
      152 LOADN                            R26 0
      153 GETTABLEKS                       R27 R3 K49 ["bubbleCornerRadius"]
      155 CALL                             R25 2 1
      156 SETTABLEKS                       R25 R24 K47 ["CornerRadius"]
      158 CALL                             R22 2 1
      159 MOVE                             R23 R2
      160 LOADK                            R24 K50 ["::UIStroke"]
      161 DUPTABLE                         R25 K54 [{["Color"], ["Thickness"] = 1}]
      162 JUMPIFNOT                        R4 ; [+2]
      163 LOADK                            R26 K55 ["$FoundationColorsShift300"]
      164 JUMP                             ; [+1]
      165 LOADK                            R26 K56 ["$Divider"]
      166 SETTABLEKS                       R26 R25 K51 ["Color"]
      168 CALL                             R23 2 1
      169 MOVE                             R24 R2
      170 LOADK                            R25 K57 ["> #FilterHeader"]
      171 DUPTABLE                         R26 K32 [{"Size"}]
      172 GETIMPORT                        R27 K28 [UDim2.fromScale]
      174 LOADN                            R28 1
      175 LOADN                            R29 1
      176 CALL                             R27 2 1
      177 SETTABLEKS                       R27 R26 K23 ["Size"]
      179 NEWTABLE                         R27 0 3
      181 MOVE                             R28 R2
      182 LOADK                            R29 K58 ["::UIListLayout"]
      183 DUPTABLE                         R30 K60 [{"HorizontalFlex"}]
      184 GETIMPORT                        R31 K64 [Enum.UIFlexAlignment.SpaceBetween]
      186 SETTABLEKS                       R31 R30 K59 ["HorizontalFlex"]
      188 CALL                             R28 2 1
      189 MOVE                             R29 R2
      190 LOADK                            R30 K65 ["> #FilterHeaderText"]
      191 DUPTABLE                         R31 K72 [{["TextColor3"], ["TextSize"], ["TextXAlignment"], ["RichText"] = True, ["TextTruncate"]}]
      192 JUMPIFNOT                        R4 ; [+2]
      193 LOADK                            R32 K73 ["$FoundationColorsContentEmphasis"]
      194 JUMP                             ; [+1]
      195 LOADK                            R32 K74 ["$TextPrimary"]
      196 SETTABLEKS                       R32 R31 K66 ["TextColor3"]
      198 GETTABLEKS                       R32 R3 K18 ["normalFontSize"]
      200 SETTABLEKS                       R32 R31 K67 ["TextSize"]
      202 GETIMPORT                        R32 K76 [Enum.TextXAlignment.Left]
      204 SETTABLEKS                       R32 R31 K68 ["TextXAlignment"]
      206 GETIMPORT                        R32 K78 [Enum.TextTruncate.AtEnd]
      208 SETTABLEKS                       R32 R31 K71 ["TextTruncate"]
      210 NEWTABLE                         R32 0 2
      212 MOVE                             R33 R2
      213 LOADK                            R34 K36 ["::UIPadding"]
      214 DUPTABLE                         R35 K79 [{"PaddingLeft", "PaddingTop", "PaddingBottom", "PaddingRight"}]
      215 GETIMPORT                        R36 K43 [UDim.new]
      217 LOADN                            R37 0
      218 MOVE                             R38 R5
      219 CALL                             R36 2 1
      220 SETTABLEKS                       R36 R35 K39 ["PaddingLeft"]
      222 GETIMPORT                        R36 K43 [UDim.new]
      224 LOADN                            R37 0
      225 JUMPIFNOT                        R4 ; [+2]
      226 LOADN                            R38 1
      227 JUMP                             ; [+1]
      228 MOVE                             R38 R5
      229 CALL                             R36 2 1
      230 SETTABLEKS                       R36 R35 K37 ["PaddingTop"]
      232 GETIMPORT                        R36 K43 [UDim.new]
      234 LOADN                            R37 0
      235 JUMPIFNOT                        R4 ; [+2]
      236 LOADN                            R38 2
      237 JUMP                             ; [+1]
      238 MOVE                             R38 R5
      239 CALL                             R36 2 1
      240 SETTABLEKS                       R36 R35 K38 ["PaddingBottom"]
      242 GETIMPORT                        R36 K43 [UDim.new]
      244 LOADN                            R37 0
      245 LOADN                            R38 0
      246 CALL                             R36 2 1
      247 SETTABLEKS                       R36 R35 K40 ["PaddingRight"]
      249 CALL                             R33 2 1
      250 MOVE                             R34 R2
      251 LOADK                            R35 K80 ["::UIFlexItem"]
      252 DUPTABLE                         R36 K82 [{"FlexMode"}]
      253 GETIMPORT                        R37 K85 [Enum.UIFlexMode.Shrink]
      255 SETTABLEKS                       R37 R36 K81 ["FlexMode"]
      257 CALL                             R34 2 -1
      258 SETLIST                          R32 R33 -1 [1]
      260 CALL                             R29 3 1
      261 MOVE                             R30 R2
      262 LOADK                            R31 K86 ["> #HeaderIcons"]
      263 DUPTABLE                         R32 K88 [{"AutomaticSize"}]
      264 GETIMPORT                        R33 K90 [Enum.AutomaticSize.XY]
      266 SETTABLEKS                       R33 R32 K87 ["AutomaticSize"]
      268 NEWTABLE                         R33 0 4
      270 MOVE                             R34 R2
      271 LOADK                            R35 K58 ["::UIListLayout"]
      272 DUPTABLE                         R36 K60 [{"HorizontalFlex"}]
      273 GETIMPORT                        R37 K92 [Enum.UIFlexAlignment.Fill]
      275 SETTABLEKS                       R37 R36 K59 ["HorizontalFlex"]
      277 CALL                             R34 2 1
      278 MOVE                             R35 R2
      279 LOADK                            R36 K93 ["> .HeaderIcon"]
      280 DUPTABLE                         R37 K94 [{"Size", "AutomaticSize"}]
      281 GETIMPORT                        R38 K28 [UDim2.fromScale]
      283 LOADN                            R39 0
      284 LOADN                            R40 1
      285 CALL                             R38 2 1
      286 SETTABLEKS                       R38 R37 K23 ["Size"]
      288 GETIMPORT                        R38 K96 [Enum.AutomaticSize.X]
      290 SETTABLEKS                       R38 R37 K87 ["AutomaticSize"]
      292 NEWTABLE                         R38 0 3
      294 MOVE                             R39 R2
      295 LOADK                            R40 K58 ["::UIListLayout"]
      296 DUPTABLE                         R41 K98 [{"VerticalAlignment"}]
      297 GETIMPORT                        R42 K100 [Enum.VerticalAlignment.Center]
      299 SETTABLEKS                       R42 R41 K97 ["VerticalAlignment"]
      301 CALL                             R39 2 1
      302 MOVE                             R40 R2
      303 LOADK                            R41 K36 ["::UIPadding"]
      304 DUPTABLE                         R42 K101 [{"PaddingLeft", "PaddingRight"}]
      305 GETIMPORT                        R43 K43 [UDim.new]
      307 LOADN                            R44 0
      308 JUMPIFNOT                        R4 ; [+2]
      309 LOADN                            R45 2
      310 JUMP                             ; [+1]
      311 MOVE                             R45 R7
      312 CALL                             R43 2 1
      313 SETTABLEKS                       R43 R42 K39 ["PaddingLeft"]
      315 GETIMPORT                        R43 K43 [UDim.new]
      317 LOADN                            R44 0
      318 JUMPIFNOT                        R4 ; [+2]
      319 LOADN                            R45 2
      320 JUMP                             ; [+1]
      321 MOVE                             R45 R7
      322 CALL                             R43 2 1
      323 SETTABLEKS                       R43 R42 K40 ["PaddingRight"]
      325 CALL                             R40 2 1
      326 MOVE                             R41 R2
      327 LOADK                            R42 K102 ["> ImageLabel, > ImageButton"]
      328 DUPTABLE                         R43 K106 [{["Size"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1}]
      329 GETIMPORT                        R44 K108 [UDim2.fromOffset]
      331 JUMPIFNOT                        R4 ; [+2]
      332 LOADN                            R45 14
      333 JUMP                             ; [+1]
      334 MOVE                             R45 R8
      335 JUMPIFNOT                        R4 ; [+2]
      336 LOADN                            R46 14
      337 JUMP                             ; [+1]
      338 MOVE                             R46 R8
      339 CALL                             R44 2 1
      340 SETTABLEKS                       R44 R43 K23 ["Size"]
      342 CALL                             R41 2 -1
      343 SETLIST                          R38 R39 -1 [1]
      345 CALL                             R35 3 1
      346 MOVE                             R36 R2
      347 LOADK                            R37 K109 [">> #ClearFiltersIcon"]
      348 DUPTABLE                         R38 K112 [{["Image"] = "$close"}]
      349 CALL                             R36 2 1
      350 MOVE                             R37 R2
      351 LOADK                            R38 K113 [">> #FilterHeaderIcon"]
      352 DUPTABLE                         R39 K115 [{["Image"] = "$filter"}]
      353 CALL                             R37 2 -1
      354 SETLIST                          R33 R34 -1 [1]
      356 CALL                             R30 3 -1
      357 SETLIST                          R27 R28 -1 [1]
      359 CALL                             R24 3 -1
      360 SETLIST                          R21 R22 -1 [1]
      362 CALL                             R18 3 1
      363 MOVE                             R19 R2
      364 LOADK                            R20 K116 ["> .HeaderHovered #Header"]
      365 NEWTABLE                         R21 0 0
      367 NEWTABLE                         R22 0 2
      369 MOVE                             R23 R2
      370 LOADK                            R24 K50 ["::UIStroke"]
      371 DUPTABLE                         R25 K117 [{"Color"}]
      372 JUMPIFNOT                        R4 ; [+2]
      373 LOADK                            R26 K118 ["$FoundationColorsShift200"]
      374 JUMP                             ; [+1]
      375 LOADK                            R26 K119 ["$ActionHover"]
      376 SETTABLEKS                       R26 R25 K51 ["Color"]
      378 CALL                             R23 2 1
      379 MOVE                             R24 R2
      380 LOADK                            R25 K120 [">> #FilterHeaderIconContainer"]
      381 DUPTABLE                         R26 K121 [{["BackgroundTransparency"] = 0, ["BackgroundColor3"]}]
      382 JUMPIFNOT                        R4 ; [+2]
      383 LOADK                            R27 K118 ["$FoundationColorsShift200"]
      384 JUMP                             ; [+1]
      385 LOADK                            R27 K119 ["$ActionHover"]
      386 SETTABLEKS                       R27 R26 K24 ["BackgroundColor3"]
      388 CALL                             R24 2 -1
      389 SETLIST                          R22 R23 -1 [1]
      391 CALL                             R19 3 1
      392 MOVE                             R20 R2
      393 LOADK                            R21 K122 ["> .HeaderDisabled #Header"]
      394 DUPTABLE                         R22 K125 [{["Interactable"] = False}]
      395 NEWTABLE                         R23 0 2
      397 MOVE                             R24 R2
      398 LOADK                            R25 K126 [">> #FilterHeaderText"]
      399 DUPTABLE                         R26 K127 [{"TextColor3"}]
      400 JUMPIFNOT                        R4 ; [+2]
      401 LOADK                            R27 K128 ["$FoundationColorsContentMuted"]
      402 JUMP                             ; [+1]
      403 LOADK                            R27 K129 ["$TextSecondary"]
      404 SETTABLEKS                       R27 R26 K66 ["TextColor3"]
      406 CALL                             R24 2 1
      407 MOVE                             R25 R2
      408 LOADK                            R26 K120 [">> #FilterHeaderIconContainer"]
      409 NEWTABLE                         R27 0 0
      411 NEWTABLE                         R28 0 1
      413 MOVE                             R29 R2
      414 LOADK                            R30 K130 ["> #FilterHeaderIcon"]
      415 DUPTABLE                         R31 K132 [{["Image"] = "$filterdisabled"}]
      416 CALL                             R29 2 -1
      417 SETLIST                          R28 R29 -1 [1]
      419 CALL                             R25 3 -1
      420 SETLIST                          R23 R24 -1 [1]
      422 CALL                             R20 3 1
      423 MOVE                             R21 R2
      424 LOADK                            R22 K133 ["> #ActivityHistoryBubbleListContainer"]
      425 DUPTABLE                         R23 K135 [{["Size"], ["ZIndex"] = 0}]
      426 GETIMPORT                        R24 K34 [UDim2.new]
      428 LOADN                            R25 1
      429 LOADN                            R26 0
      430 LOADN                            R27 1
      431 MINUS                            R28 R6
      432 CALL                             R24 4 1
      433 SETTABLEKS                       R24 R23 K23 ["Size"]
      435 CALL                             R21 2 -1
      436 SETLIST                          R16 R17 -1 [1]
      438 CALL                             R13 3 1
      439 MOVE                             R14 R2
      440 LOADK                            R15 K136 ["> #FilterMenu"]
      441 DUPTABLE                         R16 K32 [{"Size"}]
      442 GETIMPORT                        R17 K28 [UDim2.fromScale]
      444 LOADN                            R18 1
      445 LOADN                            R19 1
      446 CALL                             R17 2 1
      447 SETTABLEKS                       R17 R16 K23 ["Size"]
      449 CALL                             R14 2 -1
      450 SETLIST                          R12 R13 -1 [1]
      452 CALL                             R9 3 -1
      453 RETURN                           R9 -1
