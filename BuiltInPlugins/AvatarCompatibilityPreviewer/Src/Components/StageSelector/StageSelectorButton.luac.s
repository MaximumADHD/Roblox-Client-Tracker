PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["StageSelector"]
        2 NAMECALL                         R1 R1 K1 ["use"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 NAMECALL                         R2 R2 K1 ["use"]
        8 CALL                             R2 1 1
        9 GETTABLEKS                       R4 R0 K2 ["Enabled"]
       11 JUMPIFNOTEQKB                    R4 FALSE ; [+2]
       13 LOADB                            R3 0 +1
       14 LOADB                            R3 1
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R5 R0 K3 ["Icon"]
       18 CALL                             R4 1 1
       19 GETTABLEKS                       R5 R0 K4 ["Tooltip"]
       21 JUMPIF                           R5 ; [+6]
       22 LOADK                            R7 K5 ["Stages"]
       23 GETTABLEKS                       R8 R0 K6 ["StageText"]
       25 NAMECALL                         R5 R2 K7 ["getText"]
       27 CALL                             R5 3 1
       28 GETTABLEKS                       R7 R0 K8 ["ShowMenuIndicator"]
       30 JUMPIF                           R7 ; [+1]
       31 JUMPIFNOT                        R4 ; [+2]
       32 LOADNIL                          R6
       33 JUMP                             ; [+2]
       34 GETTABLEKS                       R6 R0 K9 ["AnchorPoint"]
       36 GETTABLEKS                       R8 R0 K8 ["ShowMenuIndicator"]
       38 JUMPIF                           R8 ; [+1]
       39 JUMPIFNOT                        R4 ; [+2]
       40 LOADNIL                          R7
       41 JUMP                             ; [+2]
       42 GETTABLEKS                       R7 R0 K10 ["LayoutOrder"]
       44 GETTABLEKS                       R9 R0 K8 ["ShowMenuIndicator"]
       46 JUMPIF                           R9 ; [+1]
       47 JUMPIFNOT                        R4 ; [+2]
       48 LOADNIL                          R8
       49 JUMP                             ; [+2]
       50 GETTABLEKS                       R8 R0 K11 ["Position"]
       52 GETUPVAL                         R9 3
       53 GETTABLEKS                       R9 R9 K12 ["createElement"]
       55 GETUPVAL                         R10 4
       56 DUPTABLE                         R11 K28 [{["AnchorPoint"], ["BackgroundColor"], ["BackgroundStyle"] = "SubtleBox", ["IconColor"], ["IconScaleType"], ["IconSize"], ["LeftIcon"], ["Text"], ["LayoutOrder"], ["Size"], ["Padding"] = 0, ["Position"], ["TooltipStyle"] = "NoDelay", ["TooltipText"], ["OnClick"]}]
       57 GETTABLEKS                       R13 R0 K8 ["ShowMenuIndicator"]
       59 JUMPIFNOT                        R13 ; [+6]
       60 GETIMPORT                        R12 K31 [Vector2.new]
       62 LOADN                            R13 0
       63 LOADN                            R14 0
       64 CALL                             R12 2 1
       65 JUMP                             ; [+1]
       66 MOVE                             R12 R6
       67 SETTABLEKS                       R12 R11 K9 ["AnchorPoint"]
       69 GETTABLEKS                       R13 R0 K32 ["IsSelected"]
       71 JUMPIFNOT                        R13 ; [+3]
       72 GETTABLEKS                       R12 R1 K33 ["ButtonSelectedBackgroundColor"]
       74 JUMP                             ; [+2]
       75 GETTABLEKS                       R12 R1 K13 ["BackgroundColor"]
       77 SETTABLEKS                       R12 R11 K13 ["BackgroundColor"]
       79 JUMPIFNOT                        R3 ; [+3]
       80 GETTABLEKS                       R12 R1 K16 ["IconColor"]
       82 JUMP                             ; [+2]
       83 GETTABLEKS                       R12 R1 K34 ["IconColorDisabled"]
       85 SETTABLEKS                       R12 R11 K16 ["IconColor"]
       87 GETIMPORT                        R12 K38 [Enum.ScaleType.Stretch]
       89 SETTABLEKS                       R12 R11 K17 ["IconScaleType"]
       91 GETTABLEKS                       R12 R1 K18 ["IconSize"]
       93 SETTABLEKS                       R12 R11 K18 ["IconSize"]
       95 JUMPIFNOT                        R4 ; [+2]
       96 LOADNIL                          R12
       97 JUMP                             ; [+2]
       98 GETTABLEKS                       R12 R0 K3 ["Icon"]
      100 SETTABLEKS                       R12 R11 K19 ["LeftIcon"]
      102 JUMPIFNOT                        R4 ; [+2]
      103 LOADK                            R12 K39 [""]
      104 JUMP                             ; [+1]
      105 LOADNIL                          R12
      106 SETTABLEKS                       R12 R11 K20 ["Text"]
      108 SETTABLEKS                       R7 R11 K10 ["LayoutOrder"]
      110 GETIMPORT                        R12 K41 [UDim2.new]
      112 LOADN                            R13 1
      113 LOADN                            R14 0
      114 LOADN                            R15 0
      115 GETTABLEKS                       R16 R1 K42 ["ButtonHeight"]
      117 CALL                             R12 4 1
      118 SETTABLEKS                       R12 R11 K21 ["Size"]
      120 GETTABLEKS                       R13 R0 K8 ["ShowMenuIndicator"]
      122 JUMPIFNOT                        R13 ; [+4]
      123 GETIMPORT                        R12 K41 [UDim2.new]
      125 CALL                             R12 0 1
      126 JUMP                             ; [+1]
      127 MOVE                             R12 R8
      128 SETTABLEKS                       R12 R11 K11 ["Position"]
      130 SETTABLEKS                       R5 R11 K26 ["TooltipText"]
      132 JUMPIFNOT                        R3 ; [+3]
      133 GETTABLEKS                       R12 R0 K27 ["OnClick"]
      135 JUMP                             ; [+1]
      136 LOADNIL                          R12
      137 SETTABLEKS                       R12 R11 K27 ["OnClick"]
      139 CALL                             R9 2 1
      140 JUMPIFNOT                        R4 ; [+90]
      141 GETUPVAL                         R10 3
      142 GETTABLEKS                       R10 R10 K12 ["createElement"]
      144 LOADK                            R11 K43 ["Frame"]
      145 DUPTABLE                         R12 K46 [{["AnchorPoint"], ["LayoutOrder"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      146 GETTABLEKS                       R14 R0 K8 ["ShowMenuIndicator"]
      148 JUMPIFNOT                        R14 ; [+6]
      149 GETIMPORT                        R13 K31 [Vector2.new]
      151 LOADN                            R14 0
      152 LOADN                            R15 0
      153 CALL                             R13 2 1
      154 JUMP                             ; [+2]
      155 GETTABLEKS                       R13 R0 K9 ["AnchorPoint"]
      157 SETTABLEKS                       R13 R12 K9 ["AnchorPoint"]
      159 GETTABLEKS                       R14 R0 K8 ["ShowMenuIndicator"]
      161 JUMPIFNOT                        R14 ; [+2]
      162 LOADNIL                          R13
      163 JUMP                             ; [+2]
      164 GETTABLEKS                       R13 R0 K10 ["LayoutOrder"]
      166 SETTABLEKS                       R13 R12 K10 ["LayoutOrder"]
      168 GETTABLEKS                       R14 R0 K8 ["ShowMenuIndicator"]
      170 JUMPIFNOT                        R14 ; [+4]
      171 GETIMPORT                        R13 K41 [UDim2.new]
      173 CALL                             R13 0 1
      174 JUMP                             ; [+2]
      175 GETTABLEKS                       R13 R0 K11 ["Position"]
      177 SETTABLEKS                       R13 R12 K11 ["Position"]
      179 GETIMPORT                        R13 K41 [UDim2.new]
      181 LOADN                            R14 1
      182 LOADN                            R15 0
      183 LOADN                            R16 0
      184 GETTABLEKS                       R17 R1 K42 ["ButtonHeight"]
      186 CALL                             R13 4 1
      187 SETTABLEKS                       R13 R12 K21 ["Size"]
      189 DUPTABLE                         R13 K49 [{"Button", "Glyph"}]
      190 SETTABLEKS                       R9 R13 K47 ["Button"]
      192 GETUPVAL                         R14 3
      193 GETTABLEKS                       R14 R14 K12 ["createElement"]
      195 GETUPVAL                         R15 5
      196 GETTABLEKS                       R15 R15 K3 ["Icon"]
      198 DUPTABLE                         R16 K54 [{["name"], ["size"], ["AnchorPoint"], ["Position"], ["ZIndex"] = 2}]
      199 GETTABLEKS                       R17 R0 K3 ["Icon"]
      201 SETTABLEKS                       R17 R16 K50 ["name"]
      203 GETUPVAL                         R17 5
      204 GETTABLEKS                       R17 R17 K55 ["Enums"]
      206 GETTABLEKS                       R17 R17 K18 ["IconSize"]
      208 GETTABLEKS                       R17 R17 K56 ["Medium"]
      210 SETTABLEKS                       R17 R16 K51 ["size"]
      212 GETIMPORT                        R17 K31 [Vector2.new]
      214 LOADK                            R18 K57 [0.5]
      215 LOADK                            R19 K57 [0.5]
      216 CALL                             R17 2 1
      217 SETTABLEKS                       R17 R16 K9 ["AnchorPoint"]
      219 GETIMPORT                        R17 K59 [UDim2.fromScale]
      221 LOADK                            R18 K57 [0.5]
      222 LOADK                            R19 K57 [0.5]
      223 CALL                             R17 2 1
      224 SETTABLEKS                       R17 R16 K11 ["Position"]
      226 CALL                             R14 2 1
      227 SETTABLEKS                       R14 R13 K48 ["Glyph"]
      229 CALL                             R10 3 1
      230 MOVE                             R9 R10
      231 JUMPIF                           R3 ; [+26]
      232 GETUPVAL                         R10 3
      233 GETTABLEKS                       R10 R10 K12 ["createElement"]
      235 GETUPVAL                         R11 3
      236 GETTABLEKS                       R11 R11 K60 ["Fragment"]
      238 NEWTABLE                         R12 0 0
      240 NEWTABLE                         R13 2 0
      242 SETTABLEKS                       R9 R13 K61 ["IconButton"]
      244 LOADK                            R14 K62 ["%*_Disabled"]
      245 GETTABLEKS                       R16 R0 K6 ["StageText"]
      247 NAMECALL                         R14 R14 K63 ["format"]
      249 CALL                             R14 2 1
      250 GETUPVAL                         R15 3
      251 GETTABLEKS                       R15 R15 K12 ["createElement"]
      253 LOADK                            R16 K64 ["Folder"]
      254 CALL                             R15 1 1
      255 SETTABLE                         R15 R13 R14
      256 CALL                             R10 3 -1
      257 RETURN                           R10 -1
      258 GETTABLEKS                       R10 R0 K8 ["ShowMenuIndicator"]
      260 JUMPIFNOT                        R10 ; [+108]
      261 GETTABLEKS                       R10 R1 K65 ["MenuIndicatorSize"]
      263 DUPTABLE                         R11 K67 [{"IconButton", "MenuIndicator"}]
      264 SETTABLEKS                       R9 R11 K61 ["IconButton"]
      266 GETUPVAL                         R12 3
      267 GETTABLEKS                       R12 R12 K12 ["createElement"]
      269 GETUPVAL                         R13 5
      270 GETTABLEKS                       R13 R13 K68 ["View"]
      272 DUPTABLE                         R14 K71 [{["BackgroundTransparency"] = 1, ["AnchorPoint"], ["Position"], ["Size"], ["Rotation"] = -45, ["ZIndex"] = 2}]
      273 GETIMPORT                        R15 K31 [Vector2.new]
      275 LOADN                            R16 1
      276 LOADN                            R17 1
      277 CALL                             R15 2 1
      278 SETTABLEKS                       R15 R14 K9 ["AnchorPoint"]
      280 GETIMPORT                        R15 K41 [UDim2.new]
      282 LOADN                            R16 1
      283 LOADN                            R17 0
      284 LOADN                            R18 1
      285 LOADN                            R19 5
      286 CALL                             R15 4 1
      287 SETTABLEKS                       R15 R14 K11 ["Position"]
      289 GETIMPORT                        R15 K73 [UDim2.fromOffset]
      291 MOVE                             R16 R10
      292 MOVE                             R17 R10
      293 CALL                             R15 2 1
      294 SETTABLEKS                       R15 R14 K21 ["Size"]
      296 DUPTABLE                         R15 K74 [{"Icon"}]
      297 GETUPVAL                         R16 3
      298 GETTABLEKS                       R16 R16 K12 ["createElement"]
      300 GETUPVAL                         R17 5
      301 GETTABLEKS                       R17 R17 K3 ["Icon"]
      303 DUPTABLE                         R18 K78 [{["name"], ["variant"], ["size"], ["tag"] = "size-full-full content-system-contrast"}]
      304 GETUPVAL                         R19 5
      305 GETTABLEKS                       R19 R19 K55 ["Enums"]
      307 GETTABLEKS                       R19 R19 K79 ["IconName"]
      309 GETTABLEKS                       R19 R19 K80 ["CaretSmallDown"]
      311 SETTABLEKS                       R19 R18 K50 ["name"]
      313 GETUPVAL                         R19 5
      314 GETTABLEKS                       R19 R19 K55 ["Enums"]
      316 GETTABLEKS                       R19 R19 K81 ["IconVariant"]
      318 GETTABLEKS                       R19 R19 K82 ["Filled"]
      320 SETTABLEKS                       R19 R18 K75 ["variant"]
      322 GETUPVAL                         R19 5
      323 GETTABLEKS                       R19 R19 K55 ["Enums"]
      325 GETTABLEKS                       R19 R19 K18 ["IconSize"]
      327 GETTABLEKS                       R19 R19 K83 ["XSmall"]
      329 SETTABLEKS                       R19 R18 K51 ["size"]
      331 CALL                             R16 2 1
      332 SETTABLEKS                       R16 R15 K3 ["Icon"]
      334 CALL                             R12 3 1
      335 SETTABLEKS                       R12 R11 K66 ["MenuIndicator"]
      337 GETUPVAL                         R12 3
      338 GETTABLEKS                       R12 R12 K12 ["createElement"]
      340 GETUPVAL                         R13 5
      341 GETTABLEKS                       R13 R13 K68 ["View"]
      343 DUPTABLE                         R14 K84 [{["LayoutOrder"], ["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
      344 GETTABLEKS                       R15 R0 K10 ["LayoutOrder"]
      346 SETTABLEKS                       R15 R14 K10 ["LayoutOrder"]
      348 GETIMPORT                        R15 K41 [UDim2.new]
      350 LOADN                            R16 1
      351 LOADN                            R17 0
      352 LOADN                            R18 0
      353 GETTABLEKS                       R19 R1 K42 ["ButtonHeight"]
      355 CALL                             R15 4 1
      356 SETTABLEKS                       R15 R14 K21 ["Size"]
      358 GETTABLEKS                       R15 R0 K9 ["AnchorPoint"]
      360 SETTABLEKS                       R15 R14 K9 ["AnchorPoint"]
      362 GETTABLEKS                       R15 R0 K11 ["Position"]
      364 SETTABLEKS                       R15 R14 K11 ["Position"]
      366 MOVE                             R15 R11
      367 CALL                             R12 3 -1
      368 RETURN                           R12 -1
      369 RETURN                           R9 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Resources"]
       34 GETTABLEKS                       R5 R5 K12 ["Theme"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R1 K13 ["UI"]
       39 GETTABLEKS                       R6 R5 K14 ["IconButton"]
       41 GETTABLEKS                       R7 R2 K15 ["Utility"]
       43 GETTABLEKS                       R7 R7 K16 ["isBuilderIcon"]
       45 GETTABLEKS                       R8 R1 K17 ["ContextServices"]
       47 GETTABLEKS                       R8 R8 K18 ["Localization"]
       49 GETTABLEKS                       R9 R1 K17 ["ContextServices"]
       51 GETTABLEKS                       R9 R9 K19 ["Stylizer"]
       53 DUPCLOSURE                       R10 K20 [PROTO_0]
       54 CAPTURE                          VAL R9
       55 CAPTURE                          VAL R8
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R3
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R2
       60 RETURN                           R10 1
