PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 JUMPIFNOT                        R0 ; [+5]
        6 GETUPVAL                         R0 0
        7 LOADB                            R2 1
        8 NAMECALL                         R0 R0 K2 ["mouseHoverChanged"]
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 JUMPIFNOT                        R0 ; [+5]
        6 GETUPVAL                         R0 0
        7 LOADB                            R2 0
        8 NAMECALL                         R0 R0 K2 ["mouseHoverChanged"]
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R2 R0 K0 ["mouseEnter"]
        4 NEWCLOSURE                       R2 P1
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R2 R0 K1 ["mouseLeave"]
        8 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETTABLEKS                       R3 R2 K1 ["Mouse"]
        5 LOADK                            R5 K2 ["PointingHand"]
        6 NAMECALL                         R3 R3 K3 ["__pushCursor"]
        8 CALL                             R3 2 0
        9 RETURN                           R0 0
       10 GETTABLEKS                       R3 R2 K1 ["Mouse"]
       12 NAMECALL                         R3 R3 K4 ["__resetCursor"]
       14 CALL                             R3 1 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K2 ["OnClicked"]
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K2 ["OnClicked"]
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Enabled"]
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K2 ["OnClicked"]
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R3 K2 ["Title"]
        8 GETTABLEKS                       R5 R1 K3 ["Description"]
       10 JUMPIFNOT                        R5 ; [+3]
       11 GETTABLEKS                       R4 R1 K3 ["Description"]
       13 JUMPIF                           R4 ; [+1]
       14 LOADNIL                          R4
       15 GETUPVAL                         R5 0
       16 MOVE                             R7 R3
       17 GETTABLEKS                       R8 R2 K4 ["fontStyle"]
       19 GETTABLEKS                       R8 R8 K5 ["Subtext"]
       21 GETTABLEKS                       R8 R8 K6 ["TextSize"]
       23 GETTABLEKS                       R9 R2 K4 ["fontStyle"]
       25 GETTABLEKS                       R9 R9 K5 ["Subtext"]
       27 GETTABLEKS                       R9 R9 K7 ["Font"]
       29 GETIMPORT                        R10 K10 [Vector2.new]
       31 CALL                             R10 0 -1
       32 NAMECALL                         R5 R5 K11 ["GetTextSize"]
       34 CALL                             R5 -1 1
       35 GETTABLEKS                       R6 R1 K3 ["Description"]
       37 JUMPIFNOT                        R6 ; [+25]
       38 GETUPVAL                         R6 0
       39 MOVE                             R8 R4
       40 GETTABLEKS                       R9 R2 K4 ["fontStyle"]
       42 GETTABLEKS                       R9 R9 K5 ["Subtext"]
       44 GETTABLEKS                       R9 R9 K6 ["TextSize"]
       46 GETTABLEKS                       R10 R2 K4 ["fontStyle"]
       48 GETTABLEKS                       R10 R10 K5 ["Subtext"]
       50 GETTABLEKS                       R10 R10 K7 ["Font"]
       52 GETIMPORT                        R11 K10 [Vector2.new]
       54 GETTABLEKS                       R12 R2 K12 ["radioButton"]
       56 GETTABLEKS                       R12 R12 K13 ["descriptionWidth"]
       58 LOADK                            R13 K14 [Infinity]
       59 CALL                             R11 2 -1
       60 NAMECALL                         R6 R6 K11 ["GetTextSize"]
       62 CALL                             R6 -1 1
       63 GETTABLEKS                       R8 R1 K15 ["Children"]
       65 JUMPIFNOT                        R8 ; [+3]
       66 GETTABLEKS                       R7 R1 K15 ["Children"]
       68 JUMPIF                           R7 ; [+2]
       69 NEWTABLE                         R7 0 0
       71 GETTABLEKS                       R9 R5 K16 ["X"]
       73 JUMPIFNOT                        R6 ; [+3]
       74 GETTABLEKS                       R10 R6 K16 ["X"]
       76 JUMPIF                           R10 ; [+1]
       77 LOADN                            R10 0
       78 FASTCALL2                        MATH_MAX R9 R10 ; [+3]
       80 GETIMPORT                        R8 K19 [math.max]
       82 CALL                             R8 2 1
       83 GETTABLEKS                       R10 R2 K12 ["radioButton"]
       85 GETTABLEKS                       R10 R10 K20 ["size"]
       87 ADD                              R9 R8 R10
       88 GETUPVAL                         R10 1
       89 GETTABLEKS                       R10 R10 K21 ["createElement"]
       91 GETUPVAL                         R12 2
       92 JUMPIFNOT                        R12 ; [+2]
       93 GETUPVAL                         R11 3
       94 JUMP                             ; [+1]
       95 GETUPVAL                         R11 4
       96 GETUPVAL                         R13 2
       97 JUMPIFNOT                        R13 ; [+25]
       98 DUPTABLE                         R12 K27 [{"AutomaticSize", "Layout", "LayoutOrder", "Spacing", "VerticalAlignment"}]
       99 GETIMPORT                        R13 K30 [Enum.AutomaticSize.XY]
      101 SETTABLEKS                       R13 R12 K22 ["AutomaticSize"]
      103 GETIMPORT                        R13 K33 [Enum.FillDirection.Horizontal]
      105 SETTABLEKS                       R13 R12 K23 ["Layout"]
      107 GETTABLEKS                       R14 R1 K24 ["LayoutOrder"]
      109 ORK                              R13 R14 K34 [1]
      110 SETTABLEKS                       R13 R12 K24 ["LayoutOrder"]
      112 GETTABLEKS                       R13 R2 K12 ["radioButton"]
      114 GETTABLEKS                       R13 R13 K35 ["spacing"]
      116 SETTABLEKS                       R13 R12 K25 ["Spacing"]
      118 GETIMPORT                        R13 K37 [Enum.VerticalAlignment.Top]
      120 SETTABLEKS                       R13 R12 K26 ["VerticalAlignment"]
      122 JUMP                             ; [+24]
      123 DUPTABLE                         R12 K41 [{["axis"], ["minimumSize"], ["BackgroundTransparency"] = 1, ["FillDirection"], ["LayoutOrder"]}]
      124 GETUPVAL                         R13 4
      125 GETTABLEKS                       R13 R13 K42 ["Axis"]
      127 GETTABLEKS                       R13 R13 K43 ["Vertical"]
      129 SETTABLEKS                       R13 R12 K38 ["axis"]
      131 GETIMPORT                        R13 K46 [UDim2.fromOffset]
      133 MOVE                             R14 R9
      134 LOADN                            R15 0
      135 CALL                             R13 2 1
      136 SETTABLEKS                       R13 R12 K39 ["minimumSize"]
      138 GETIMPORT                        R13 K33 [Enum.FillDirection.Horizontal]
      140 SETTABLEKS                       R13 R12 K31 ["FillDirection"]
      142 GETTABLEKS                       R14 R1 K24 ["LayoutOrder"]
      144 ORK                              R13 R14 K34 [1]
      145 SETTABLEKS                       R13 R12 K24 ["LayoutOrder"]
      147 DUPTABLE                         R13 K49 [{"Button", "ContentAndChildren"}]
      148 GETUPVAL                         R14 1
      149 GETTABLEKS                       R14 R14 K21 ["createElement"]
      151 LOADK                            R15 K50 ["ImageButton"]
      152 NEWTABLE                         R16 8 0
      154 GETIMPORT                        R17 K46 [UDim2.fromOffset]
      156 GETTABLEKS                       R18 R2 K12 ["radioButton"]
      158 GETTABLEKS                       R18 R18 K20 ["size"]
      160 GETTABLEKS                       R19 R2 K12 ["radioButton"]
      162 GETTABLEKS                       R19 R19 K20 ["size"]
      164 CALL                             R17 2 1
      165 SETTABLEKS                       R17 R16 K51 ["Size"]
      167 LOADN                            R17 1
      168 SETTABLEKS                       R17 R16 K40 ["BackgroundTransparency"]
      170 GETTABLEKS                       R18 R0 K0 ["props"]
      172 GETTABLEKS                       R18 R18 K52 ["Enabled"]
      174 JUMPIFNOT                        R18 ; [+2]
      175 LOADN                            R17 0
      176 JUMP                             ; [+1]
      177 LOADK                            R17 K53 [0.4]
      178 SETTABLEKS                       R17 R16 K54 ["ImageTransparency"]
      180 GETTABLEKS                       R18 R0 K0 ["props"]
      182 GETTABLEKS                       R18 R18 K55 ["Selected"]
      184 JUMPIFNOT                        R18 ; [+5]
      185 GETTABLEKS                       R17 R2 K12 ["radioButton"]
      187 GETTABLEKS                       R17 R17 K56 ["onImage"]
      189 JUMP                             ; [+4]
      190 GETTABLEKS                       R17 R2 K12 ["radioButton"]
      192 GETTABLEKS                       R17 R17 K57 ["offImage"]
      194 SETTABLEKS                       R17 R16 K58 ["Image"]
      196 LOADN                            R17 1
      197 SETTABLEKS                       R17 R16 K24 ["LayoutOrder"]
      199 GETUPVAL                         R17 1
      200 GETTABLEKS                       R17 R17 K59 ["Event"]
      202 GETTABLEKS                       R17 R17 K60 ["MouseEnter"]
      204 GETTABLEKS                       R18 R0 K61 ["mouseEnter"]
      206 SETTABLE                         R18 R16 R17
      207 GETUPVAL                         R17 1
      208 GETTABLEKS                       R17 R17 K59 ["Event"]
      210 GETTABLEKS                       R17 R17 K62 ["MouseLeave"]
      212 GETTABLEKS                       R18 R0 K63 ["mouseLeave"]
      214 SETTABLE                         R18 R16 R17
      215 GETUPVAL                         R17 1
      216 GETTABLEKS                       R17 R17 K59 ["Event"]
      218 GETTABLEKS                       R17 R17 K64 ["Activated"]
      220 NEWCLOSURE                       R18 P0
      221 CAPTURE                          VAL R0
      222 SETTABLE                         R18 R16 R17
      223 CALL                             R14 2 1
      224 SETTABLEKS                       R14 R13 K47 ["Button"]
      226 GETUPVAL                         R14 1
      227 GETTABLEKS                       R14 R14 K21 ["createElement"]
      229 GETUPVAL                         R16 2
      230 JUMPIFNOT                        R16 ; [+2]
      231 GETUPVAL                         R15 3
      232 JUMP                             ; [+1]
      233 GETUPVAL                         R15 4
      234 GETUPVAL                         R17 2
      235 JUMPIFNOT                        R17 ; [+20]
      236 DUPTABLE                         R16 K67 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"] = 2, ["Spacing"]}]
      237 GETIMPORT                        R17 K30 [Enum.AutomaticSize.XY]
      239 SETTABLEKS                       R17 R16 K22 ["AutomaticSize"]
      241 GETIMPORT                        R17 K69 [Enum.HorizontalAlignment.Left]
      243 SETTABLEKS                       R17 R16 K65 ["HorizontalAlignment"]
      245 GETIMPORT                        R17 K70 [Enum.FillDirection.Vertical]
      247 SETTABLEKS                       R17 R16 K23 ["Layout"]
      249 GETTABLEKS                       R17 R2 K12 ["radioButton"]
      251 GETTABLEKS                       R17 R17 K35 ["spacing"]
      253 SETTABLEKS                       R17 R16 K25 ["Spacing"]
      255 JUMP                             ; [+29]
      256 DUPTABLE                         R16 K72 [{["axis"], ["minimumSize"], ["contentPadding"], ["BackgroundTransparency"] = 1, ["FillDirection"], ["LayoutOrder"] = 2}]
      257 GETUPVAL                         R17 4
      258 GETTABLEKS                       R17 R17 K42 ["Axis"]
      260 GETTABLEKS                       R17 R17 K43 ["Vertical"]
      262 SETTABLEKS                       R17 R16 K38 ["axis"]
      264 GETIMPORT                        R17 K46 [UDim2.fromOffset]
      266 MOVE                             R18 R8
      267 LOADN                            R19 0
      268 CALL                             R17 2 1
      269 SETTABLEKS                       R17 R16 K39 ["minimumSize"]
      271 GETIMPORT                        R17 K74 [UDim.new]
      273 LOADN                            R18 0
      274 GETTABLEKS                       R19 R2 K12 ["radioButton"]
      276 GETTABLEKS                       R19 R19 K75 ["padding"]
      278 CALL                             R17 2 1
      279 SETTABLEKS                       R17 R16 K71 ["contentPadding"]
      281 GETIMPORT                        R17 K70 [Enum.FillDirection.Vertical]
      283 SETTABLEKS                       R17 R16 K31 ["FillDirection"]
      285 GETUPVAL                         R17 5
      286 GETTABLEKS                       R17 R17 K76 ["Dictionary"]
      288 GETTABLEKS                       R17 R17 K77 ["join"]
      290 DUPTABLE                         R18 K80 [{"TitleLabel", "DescriptionLabel"}]
      291 GETUPVAL                         R19 1
      292 GETTABLEKS                       R19 R19 K21 ["createElement"]
      294 LOADK                            R20 K81 ["TextButton"]
      295 GETUPVAL                         R21 5
      296 GETTABLEKS                       R21 R21 K76 ["Dictionary"]
      298 GETTABLEKS                       R21 R21 K77 ["join"]
      300 GETTABLEKS                       R22 R2 K4 ["fontStyle"]
      302 GETTABLEKS                       R22 R22 K82 ["Normal"]
      304 NEWTABLE                         R23 16 0
      306 LOADN                            R24 1
      307 SETTABLEKS                       R24 R23 K40 ["BackgroundTransparency"]
      309 LOADN                            R24 0
      310 SETTABLEKS                       R24 R23 K83 ["BorderSizePixel"]
      312 GETIMPORT                        R24 K46 [UDim2.fromOffset]
      314 GETTABLEKS                       R25 R5 K16 ["X"]
      316 GETTABLEKS                       R26 R5 K84 ["Y"]
      318 CALL                             R24 2 1
      319 SETTABLEKS                       R24 R23 K51 ["Size"]
      321 GETIMPORT                        R24 K86 [Enum.TextXAlignment.Left]
      323 SETTABLEKS                       R24 R23 K85 ["TextXAlignment"]
      325 GETIMPORT                        R24 K89 [Enum.TextYAlignment.Center]
      327 SETTABLEKS                       R24 R23 K87 ["TextYAlignment"]
      329 GETTABLEKS                       R25 R0 K0 ["props"]
      331 GETTABLEKS                       R25 R25 K52 ["Enabled"]
      333 JUMPIFNOT                        R25 ; [+2]
      334 LOADN                            R24 0
      335 JUMP                             ; [+1]
      336 LOADK                            R24 K90 [0.5]
      337 SETTABLEKS                       R24 R23 K91 ["TextTransparency"]
      339 SETTABLEKS                       R3 R23 K92 ["Text"]
      341 GETUPVAL                         R24 1
      342 GETTABLEKS                       R24 R24 K59 ["Event"]
      344 GETTABLEKS                       R24 R24 K60 ["MouseEnter"]
      346 GETTABLEKS                       R25 R0 K61 ["mouseEnter"]
      348 SETTABLE                         R25 R23 R24
      349 GETUPVAL                         R24 1
      350 GETTABLEKS                       R24 R24 K59 ["Event"]
      352 GETTABLEKS                       R24 R24 K62 ["MouseLeave"]
      354 GETTABLEKS                       R25 R0 K63 ["mouseLeave"]
      356 SETTABLE                         R25 R23 R24
      357 GETUPVAL                         R24 1
      358 GETTABLEKS                       R24 R24 K59 ["Event"]
      360 GETTABLEKS                       R24 R24 K64 ["Activated"]
      362 NEWCLOSURE                       R25 P1
      363 CAPTURE                          VAL R0
      364 SETTABLE                         R25 R23 R24
      365 LOADN                            R24 -2
      366 SETTABLEKS                       R24 R23 K24 ["LayoutOrder"]
      368 CALL                             R21 2 -1
      369 CALL                             R19 -1 1
      370 SETTABLEKS                       R19 R18 K78 ["TitleLabel"]
      372 GETTABLEKS                       R19 R1 K3 ["Description"]
      374 JUMPIFNOT                        R19 ; [+72]
      375 GETUPVAL                         R19 1
      376 GETTABLEKS                       R19 R19 K21 ["createElement"]
      378 LOADK                            R20 K81 ["TextButton"]
      379 GETUPVAL                         R21 5
      380 GETTABLEKS                       R21 R21 K76 ["Dictionary"]
      382 GETTABLEKS                       R21 R21 K77 ["join"]
      384 GETTABLEKS                       R22 R2 K4 ["fontStyle"]
      386 GETTABLEKS                       R22 R22 K5 ["Subtext"]
      388 NEWTABLE                         R23 16 0
      390 LOADN                            R24 1
      391 SETTABLEKS                       R24 R23 K40 ["BackgroundTransparency"]
      393 LOADN                            R24 0
      394 SETTABLEKS                       R24 R23 K83 ["BorderSizePixel"]
      396 GETIMPORT                        R24 K46 [UDim2.fromOffset]
      398 GETTABLEKS                       R25 R6 K16 ["X"]
      400 GETTABLEKS                       R26 R6 K84 ["Y"]
      402 CALL                             R24 2 1
      403 SETTABLEKS                       R24 R23 K51 ["Size"]
      405 GETIMPORT                        R24 K86 [Enum.TextXAlignment.Left]
      407 SETTABLEKS                       R24 R23 K85 ["TextXAlignment"]
      409 GETIMPORT                        R24 K93 [Enum.TextYAlignment.Top]
      411 SETTABLEKS                       R24 R23 K87 ["TextYAlignment"]
      413 SETTABLEKS                       R4 R23 K92 ["Text"]
      415 LOADB                            R24 1
      416 SETTABLEKS                       R24 R23 K94 ["TextWrapped"]
      418 GETUPVAL                         R24 1
      419 GETTABLEKS                       R24 R24 K59 ["Event"]
      421 GETTABLEKS                       R24 R24 K60 ["MouseEnter"]
      423 GETTABLEKS                       R25 R0 K61 ["mouseEnter"]
      425 SETTABLE                         R25 R23 R24
      426 GETUPVAL                         R24 1
      427 GETTABLEKS                       R24 R24 K59 ["Event"]
      429 GETTABLEKS                       R24 R24 K62 ["MouseLeave"]
      431 GETTABLEKS                       R25 R0 K63 ["mouseLeave"]
      433 SETTABLE                         R25 R23 R24
      434 GETUPVAL                         R24 1
      435 GETTABLEKS                       R24 R24 K59 ["Event"]
      437 GETTABLEKS                       R24 R24 K64 ["Activated"]
      439 NEWCLOSURE                       R25 P2
      440 CAPTURE                          VAL R0
      441 SETTABLE                         R25 R23 R24
      442 LOADN                            R24 -1
      443 SETTABLEKS                       R24 R23 K24 ["LayoutOrder"]
      445 CALL                             R21 2 -1
      446 CALL                             R19 -1 1
      447 SETTABLEKS                       R19 R18 K79 ["DescriptionLabel"]
      449 MOVE                             R19 R7
      450 CALL                             R17 2 -1
      451 CALL                             R14 -1 1
      452 SETTABLEKS                       R14 R13 K48 ["ContentAndChildren"]
      454 CALL                             R10 3 -1
      455 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["GameSettingsPlugin"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 GETTABLEKS                       R2 R2 K8 ["getFFlagGameSettingsFixMoreLayoutIssues"]
       15 CALL                             R1 1 1
       16 CALL                             R1 0 1
       17 GETIMPORT                        R2 K10 [game]
       19 LOADK                            R4 K11 ["TextService"]
       20 NAMECALL                         R2 R2 K12 ["GetService"]
       22 CALL                             R2 2 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K13 ["Packages"]
       27 GETTABLEKS                       R4 R4 K14 ["FitFrame"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K13 ["Packages"]
       34 GETTABLEKS                       R5 R5 K15 ["Roact"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K13 ["Packages"]
       41 GETTABLEKS                       R6 R6 K16 ["Cryo"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K13 ["Packages"]
       48 GETTABLEKS                       R7 R7 K17 ["Framework"]
       50 CALL                             R6 1 1
       51 JUMPIFNOT                        R1 ; [+2]
       52 LOADNIL                          R7
       53 JUMP                             ; [+2]
       54 GETTABLEKS                       R7 R3 K18 ["FitFrameOnAxis"]
       56 GETTABLEKS                       R8 R6 K19 ["ContextServices"]
       58 GETTABLEKS                       R9 R8 K20 ["withContext"]
       60 GETTABLEKS                       R10 R6 K21 ["UI"]
       62 GETTABLEKS                       R11 R10 K22 ["Pane"]
       64 GETTABLEKS                       R12 R4 K23 ["PureComponent"]
       66 LOADK                            R14 K24 ["RadioButton"]
       67 NAMECALL                         R12 R12 K25 ["extend"]
       69 CALL                             R12 2 1
       70 DUPCLOSURE                       R13 K26 [PROTO_2]
       71 SETTABLEKS                       R13 R12 K27 ["init"]
       73 DUPCLOSURE                       R13 K28 [PROTO_3]
       74 SETTABLEKS                       R13 R12 K29 ["mouseHoverChanged"]
       76 DUPCLOSURE                       R13 K30 [PROTO_7]
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R4
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R11
       81 CAPTURE                          VAL R7
       82 CAPTURE                          VAL R5
       83 SETTABLEKS                       R13 R12 K31 ["render"]
       85 MOVE                             R13 R9
       86 DUPTABLE                         R14 K34 [{"Stylizer", "Mouse"}]
       87 GETTABLEKS                       R15 R8 K32 ["Stylizer"]
       89 SETTABLEKS                       R15 R14 K32 ["Stylizer"]
       91 GETTABLEKS                       R15 R8 K33 ["Mouse"]
       93 SETTABLEKS                       R15 R14 K33 ["Mouse"]
       95 CALL                             R13 1 1
       96 MOVE                             R14 R12
       97 CALL                             R13 1 1
       98 MOVE                             R12 R13
       99 RETURN                           R12 1
