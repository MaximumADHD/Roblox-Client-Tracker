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
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+9]
        2 JUMPIFNOT                        R0 ; [+2]
        3 LOADK                            R1 K0 ["Selected"]
        4 JUMP                             ; [+1]
        5 LOADK                            R1 K1 ["Deselected"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["onRowStateChanged"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 NAMECALL                         R2 R2 K0 ["use"]
        5 CALL                             R2 1 1
        6 GETUPVAL                         R4 2
        7 CALL                             R4 0 1
        8 JUMPIFNOT                        R4 ; [+5]
        9 GETUPVAL                         R3 3
       10 GETTABLEKS                       R4 R0 K1 ["priceInfo"]
       12 CALL                             R3 1 1
       13 JUMP                             ; [+1]
       14 LOADNIL                          R3
       15 GETUPVAL                         R5 2
       16 CALL                             R5 0 1
       17 JUMPIFNOT                        R5 ; [+2]
       18 ORK                              R4 R3 K2 [""]
       19 JUMP                             ; [+6]
       20 GETTABLEKS                       R5 R0 K3 ["price"]
       22 FASTCALL1                        TOSTRING R5 ; [+2]
       23 GETIMPORT                        R4 K5 [tostring]
       25 CALL                             R4 1 1
       26 GETTABLEKS                       R6 R0 K6 ["rowState"]
       28 JUMPIFEQKS                       R6 K7 ["Disabled"] ; [+2]
       30 LOADB                            R5 0 +1
       31 LOADB                            R5 1
       32 GETTABLEKS                       R7 R0 K6 ["rowState"]
       34 JUMPIFEQKS                       R7 K8 ["Selected"] ; [+2]
       36 LOADB                            R6 0 +1
       37 LOADB                            R6 1
       38 GETUPVAL                         R7 4
       39 GETTABLEKS                       R7 R7 K9 ["useRef"]
       41 LOADNIL                          R8
       42 CALL                             R7 1 1
       43 GETUPVAL                         R8 4
       44 GETTABLEKS                       R8 R8 K10 ["useState"]
       46 LOADB                            R9 0
       47 CALL                             R8 1 2
       48 GETUPVAL                         R10 4
       49 GETTABLEKS                       R10 R10 K11 ["useCallback"]
       51 NEWCLOSURE                       R11 P0
       52 CAPTURE                          VAL R9
       53 CAPTURE                          UPVAL U5
       54 NEWTABLE                         R12 0 0
       56 CALL                             R10 2 1
       57 GETUPVAL                         R11 4
       58 GETTABLEKS                       R11 R11 K11 ["useCallback"]
       60 NEWCLOSURE                       R12 P1
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R0
       63 NEWTABLE                         R13 0 2
       65 MOVE                             R14 R5
       66 GETTABLEKS                       R15 R0 K12 ["onRowStateChanged"]
       68 SETLIST                          R13 R14 2 [1]
       70 CALL                             R11 2 1
       71 LOADNIL                          R12
       72 GETTABLEKS                       R13 R1 K13 ["Color"]
       74 GETTABLEKS                       R13 R13 K14 ["Content"]
       76 GETTABLEKS                       R13 R13 K15 ["Emphasis"]
       78 GETTABLEKS                       R13 R13 K16 ["Color3"]
       80 GETUPVAL                         R14 6
       81 CALL                             R14 0 1
       82 JUMPIFNOT                        R14 ; [+7]
       83 GETTABLEKS                       R14 R1 K13 ["Color"]
       85 GETTABLEKS                       R14 R14 K14 ["Content"]
       87 GETTABLEKS                       R12 R14 K15 ["Emphasis"]
       89 LOADNIL                          R13
       90 GETUPVAL                         R15 7
       91 CALL                             R15 0 1
       92 JUMPIFNOT                        R15 ; [+15]
       93 JUMPIFNOT                        R5 ; [+14]
       94 DUPTABLE                         R14 K24 [{["tag"] = "col gap-xsmall auto-xy", ["LayoutOrder"] = 2, ["ref"], ["onStateChanged"], ["stateLayer"]}]
       95 SETTABLEKS                       R7 R14 K21 ["ref"]
       97 SETTABLEKS                       R10 R14 K22 ["onStateChanged"]
       99 DUPTABLE                         R15 K26 [{"affordance"}]
      100 GETUPVAL                         R16 8
      101 GETTABLEKS                       R16 R16 K27 ["None"]
      103 SETTABLEKS                       R16 R15 K25 ["affordance"]
      105 SETTABLEKS                       R15 R14 K23 ["stateLayer"]
      107 JUMP                             ; [+1]
      108 DUPTABLE                         R14 K29 [{["tag"] = "col grow gap-xsmall auto-y", ["LayoutOrder"] = 2}]
      109 GETUPVAL                         R15 4
      110 GETTABLEKS                       R15 R15 K30 ["createElement"]
      112 GETUPVAL                         R16 9
      113 DUPTABLE                         R17 K35 [{["tag"] = "row align-y-top gap-medium padding-y-small", ["Size"], ["AutomaticSize"], ["LayoutOrder"], ["GroupTransparency"]}]
      114 GETIMPORT                        R18 K38 [UDim2.fromScale]
      116 LOADN                            R19 1
      117 LOADN                            R20 0
      118 CALL                             R18 2 1
      119 SETTABLEKS                       R18 R17 K32 ["Size"]
      121 GETIMPORT                        R18 K41 [Enum.AutomaticSize.Y]
      123 SETTABLEKS                       R18 R17 K33 ["AutomaticSize"]
      125 GETTABLEKS                       R18 R0 K19 ["LayoutOrder"]
      127 SETTABLEKS                       R18 R17 K19 ["LayoutOrder"]
      129 JUMPIFNOT                        R5 ; [+2]
      130 LOADK                            R18 K42 [0.5]
      131 JUMP                             ; [+1]
      132 LOADN                            R18 0
      133 SETTABLEKS                       R18 R17 K34 ["GroupTransparency"]
      135 NEWTABLE                         R18 4 1
      137 GETUPVAL                         R19 4
      138 GETTABLEKS                       R19 R19 K30 ["createElement"]
      140 GETUPVAL                         R20 10
      141 DUPTABLE                         R21 K46 [{["Image"], ["tag"] = "position-center-center anchor-center-center size-1000-1000 radius-medium", ["LayoutOrder"] = 1}]
      142 GETUPVAL                         R23 11
      143 CALL                             R23 0 1
      144 JUMPIFNOT                        R23 ; [+9]
      145 GETTABLEKS                       R23 R0 K47 ["rowType"]
      147 JUMPIFNOTEQKS                    R23 K48 ["Bundle"] ; [+6]
      149 GETUPVAL                         R22 12
      150 GETTABLEKS                       R23 R0 K49 ["id"]
      152 CALL                             R22 1 1
      153 JUMP                             ; [+4]
      154 GETUPVAL                         R22 13
      155 GETTABLEKS                       R23 R0 K49 ["id"]
      157 CALL                             R22 1 1
      158 SETTABLEKS                       R22 R21 K43 ["Image"]
      160 CALL                             R19 2 1
      161 SETLIST                          R18 R19 1 [1]
      163 GETUPVAL                         R20 4
      164 GETTABLEKS                       R20 R20 K30 ["createElement"]
      166 GETUPVAL                         R21 9
      167 MOVE                             R22 R14
      168 DUPTABLE                         R23 K53 [{"Name", "CreatorRow", "PriceContainer"}]
      169 GETUPVAL                         R24 4
      170 GETTABLEKS                       R24 R24 K30 ["createElement"]
      172 GETUPVAL                         R25 14
      173 DUPTABLE                         R26 K56 [{["Text"], ["tag"] = "auto-xy text-label-medium content-emphasis", ["LayoutOrder"] = 1}]
      174 GETTABLEKS                       R27 R0 K57 ["name"]
      176 SETTABLEKS                       R27 R26 K54 ["Text"]
      178 CALL                             R24 2 1
      179 SETTABLEKS                       R24 R23 K50 ["Name"]
      181 GETUPVAL                         R24 4
      182 GETTABLEKS                       R24 R24 K30 ["createElement"]
      184 GETUPVAL                         R25 9
      185 DUPTABLE                         R26 K59 [{["tag"] = "row align-y-center gap-xsmall auto-xy", ["LayoutOrder"] = 2}]
      186 DUPTABLE                         R27 K62 [{"CreatorText", "VerifiedIcon"}]
      187 GETUPVAL                         R28 4
      188 GETTABLEKS                       R28 R28 K30 ["createElement"]
      190 GETUPVAL                         R29 14
      191 DUPTABLE                         R30 K64 [{["Text"], ["tag"] = "auto-xy text-label-medium content-default", ["LayoutOrder"] = 1}]
      192 GETTABLEKS                       R31 R0 K65 ["creator"]
      194 SETTABLEKS                       R31 R30 K54 ["Text"]
      196 CALL                             R28 2 1
      197 SETTABLEKS                       R28 R27 K60 ["CreatorText"]
      199 GETTABLEKS                       R28 R0 K66 ["creatorHasVerifiedBadge"]
      201 JUMPIFNOT                        R28 ; [+35]
      202 GETUPVAL                         R28 4
      203 GETTABLEKS                       R28 R28 K30 ["createElement"]
      205 GETUPVAL                         R29 15
      206 GETTABLEKS                       R29 R29 K67 ["Icon"]
      208 DUPTABLE                         R30 K70 [{["name"], ["size"], ["variant"], ["LayoutOrder"] = 2}]
      209 GETUPVAL                         R31 15
      210 GETTABLEKS                       R31 R31 K71 ["Enums"]
      212 GETTABLEKS                       R31 R31 K72 ["IconName"]
      214 GETTABLEKS                       R31 R31 K73 ["VerifiedMono"]
      216 SETTABLEKS                       R31 R30 K57 ["name"]
      218 GETUPVAL                         R31 15
      219 GETTABLEKS                       R31 R31 K71 ["Enums"]
      221 GETTABLEKS                       R31 R31 K74 ["IconSize"]
      223 GETTABLEKS                       R31 R31 K75 ["XSmall"]
      225 SETTABLEKS                       R31 R30 K68 ["size"]
      227 GETUPVAL                         R31 15
      228 GETTABLEKS                       R31 R31 K71 ["Enums"]
      230 GETTABLEKS                       R31 R31 K76 ["IconVariant"]
      232 GETTABLEKS                       R31 R31 K77 ["Filled"]
      234 SETTABLEKS                       R31 R30 K69 ["variant"]
      236 CALL                             R28 2 1
      237 SETTABLEKS                       R28 R27 K61 ["VerifiedIcon"]
      239 CALL                             R24 3 1
      240 SETTABLEKS                       R24 R23 K51 ["CreatorRow"]
      242 GETUPVAL                         R24 4
      243 GETTABLEKS                       R24 R24 K30 ["createElement"]
      245 GETUPVAL                         R25 9
      246 DUPTABLE                         R26 K79 [{["tag"] = "row align-y-center gap-xsmall auto-xy", ["LayoutOrder"] = 3}]
      247 DUPTABLE                         R27 K82 [{"RobuxIcon", "Price"}]
      248 GETUPVAL                         R29 2
      249 CALL                             R29 0 1
      250 JUMPIFNOT                        R29 ; [+2]
      251 LOADNIL                          R28
      252 JUMP                             ; [+17]
      253 GETUPVAL                         R28 4
      254 GETTABLEKS                       R28 R28 K30 ["createElement"]
      256 GETUPVAL                         R29 10
      257 DUPTABLE                         R30 K86 [{["Image"] = "rbxasset://textures/ui/common/robux_small.png", ["Size"], ["imageStyle"], ["ImageColor3"], ["LayoutOrder"] = 1}]
      258 GETIMPORT                        R31 K88 [UDim2.fromOffset]
      260 LOADN                            R32 16
      261 LOADN                            R33 16
      262 CALL                             R31 2 1
      263 SETTABLEKS                       R31 R30 K32 ["Size"]
      265 SETTABLEKS                       R12 R30 K84 ["imageStyle"]
      267 SETTABLEKS                       R13 R30 K85 ["ImageColor3"]
      269 CALL                             R28 2 1
      270 SETTABLEKS                       R28 R27 K80 ["RobuxIcon"]
      272 GETUPVAL                         R28 4
      273 GETTABLEKS                       R28 R28 K30 ["createElement"]
      275 GETUPVAL                         R29 14
      276 DUPTABLE                         R30 K90 [{["Text"], ["testId"], ["tag"] = "auto-xy text-label-medium content-default", ["LayoutOrder"] = 2}]
      277 SETTABLEKS                       R4 R30 K54 ["Text"]
      279 LOADK                            R31 K91 ["look-item-price-%*"]
      280 GETTABLEKS                       R33 R0 K49 ["id"]
      282 NAMECALL                         R31 R31 K92 ["format"]
      284 CALL                             R31 2 1
      285 SETTABLEKS                       R31 R30 K89 ["testId"]
      287 CALL                             R28 2 1
      288 SETTABLEKS                       R28 R27 K81 ["Price"]
      290 CALL                             R24 3 1
      291 SETTABLEKS                       R24 R23 K52 ["PriceContainer"]
      293 CALL                             R20 3 1
      294 SETTABLEKS                       R20 R18 K93 ["Details"]
      296 GETUPVAL                         R21 7
      297 CALL                             R21 0 1
      298 JUMPIFNOT                        R21 ; [+7]
      299 GETUPVAL                         R20 4
      300 GETTABLEKS                       R20 R20 K30 ["createElement"]
      302 GETUPVAL                         R21 9
      303 DUPTABLE                         R22 K95 [{["tag"] = "grow", ["LayoutOrder"] = 3}]
      304 CALL                             R20 2 1
      305 JUMP                             ; [+1]
      306 LOADNIL                          R20
      307 SETTABLEKS                       R20 R18 K96 ["RowSpacer"]
      309 GETUPVAL                         R21 7
      310 CALL                             R21 0 1
      311 JUMPIFNOT                        R21 ; [+97]
      312 JUMPIFNOT                        R5 ; [+96]
      313 GETUPVAL                         R20 4
      314 GETTABLEKS                       R20 R20 K30 ["createElement"]
      316 GETUPVAL                         R21 16
      317 GETTABLEKS                       R21 R21 K97 ["Root"]
      319 DUPTABLE                         R22 K99 [{"isOpen"}]
      320 SETTABLEKS                       R8 R22 K98 ["isOpen"]
      322 DUPTABLE                         R23 K101 [{"Anchor", "Content"}]
      323 GETUPVAL                         R24 4
      324 GETTABLEKS                       R24 R24 K30 ["createElement"]
      326 GETUPVAL                         R25 16
      327 GETTABLEKS                       R25 R25 K100 ["Anchor"]
      329 DUPTABLE                         R26 K103 [{"anchorRef"}]
      330 SETTABLEKS                       R7 R26 K102 ["anchorRef"]
      332 CALL                             R24 2 1
      333 SETTABLEKS                       R24 R23 K100 ["Anchor"]
      335 GETUPVAL                         R24 4
      336 GETTABLEKS                       R24 R24 K30 ["createElement"]
      338 GETUPVAL                         R25 16
      339 GETTABLEKS                       R25 R25 K14 ["Content"]
      341 DUPTABLE                         R26 K110 [{["hasArrow"] = False, ["side"], ["align"], ["selectionGroup"] = False, ["backgroundStyle"]}]
      342 DUPTABLE                         R27 K113 [{"position", "offset"}]
      343 GETUPVAL                         R28 17
      344 GETTABLEKS                       R28 R28 K114 ["Right"]
      346 SETTABLEKS                       R28 R27 K111 ["position"]
      348 GETTABLEKS                       R28 R1 K32 ["Size"]
      350 GETTABLEKS                       R28 R28 K115 ["Size_200"]
      352 SETTABLEKS                       R28 R27 K112 ["offset"]
      354 SETTABLEKS                       R27 R26 K106 ["side"]
      356 GETUPVAL                         R27 18
      357 GETTABLEKS                       R27 R27 K116 ["Start"]
      359 SETTABLEKS                       R27 R26 K107 ["align"]
      361 GETTABLEKS                       R27 R1 K117 ["Inverse"]
      363 GETTABLEKS                       R27 R27 K118 ["Surface"]
      365 GETTABLEKS                       R27 R27 K119 ["Surface_0"]
      367 SETTABLEKS                       R27 R26 K109 ["backgroundStyle"]
      369 DUPTABLE                         R27 K121 [{"TooltipContent"}]
      370 GETUPVAL                         R28 4
      371 GETTABLEKS                       R28 R28 K30 ["createElement"]
      373 GETUPVAL                         R29 9
      374 DUPTABLE                         R30 K124 [{["tag"] = "col auto-xy padding-x-medium padding-y-small radius-small", ["sizeConstraint"]}]
      375 DUPTABLE                         R31 K126 [{"MaxSize"}]
      376 GETIMPORT                        R32 K129 [Vector2.new]
      378 LOADN                            R33 320
      379 LOADK                            R34 K130 [Infinity]
      380 CALL                             R32 2 1
      381 SETTABLEKS                       R32 R31 K125 ["MaxSize"]
      383 SETTABLEKS                       R31 R30 K123 ["sizeConstraint"]
      385 DUPTABLE                         R31 K132 [{"TooltipText"}]
      386 GETUPVAL                         R32 4
      387 GETTABLEKS                       R32 R32 K30 ["createElement"]
      389 GETUPVAL                         R33 14
      390 DUPTABLE                         R34 K134 [{["Text"], ["tag"] = "auto-xy text-body-small text-wrap text-align-x-left content-inverse-default"}]
      391 LOADK                            R37 K135 ["LookComposerDialog"]
      392 LOADK                            R38 K136 ["TooltipItemCreatorMismatch"]
      393 NAMECALL                         R35 R2 K137 ["getText"]
      395 CALL                             R35 3 1
      396 SETTABLEKS                       R35 R34 K54 ["Text"]
      398 CALL                             R32 2 1
      399 SETTABLEKS                       R32 R31 K131 ["TooltipText"]
      401 CALL                             R28 3 1
      402 SETTABLEKS                       R28 R27 K120 ["TooltipContent"]
      404 CALL                             R24 3 1
      405 SETTABLEKS                       R24 R23 K14 ["Content"]
      407 CALL                             R20 3 1
      408 JUMP                             ; [+1]
      409 LOADNIL                          R20
      410 SETTABLEKS                       R20 R18 K138 ["CreatorMismatchTooltip"]
      412 GETUPVAL                         R20 4
      413 GETTABLEKS                       R20 R20 K30 ["createElement"]
      415 GETUPVAL                         R21 9
      416 DUPTABLE                         R22 K140 [{["tag"] = "auto-xy padding-left-medium", ["LayoutOrder"]}]
      417 GETUPVAL                         R24 7
      418 CALL                             R24 0 1
      419 JUMPIFNOT                        R24 ; [+2]
      420 LOADN                            R23 4
      421 JUMP                             ; [+1]
      422 LOADN                            R23 3
      423 SETTABLEKS                       R23 R22 K19 ["LayoutOrder"]
      425 DUPTABLE                         R23 K142 [{"Checkbox"}]
      426 GETUPVAL                         R24 4
      427 GETTABLEKS                       R24 R24 K30 ["createElement"]
      429 GETUPVAL                         R25 19
      430 DUPTABLE                         R26 K148 [{["isChecked"], ["isDisabled"], ["label"] = "", ["onActivated"], ["size"] = "Small"}]
      431 SETTABLEKS                       R6 R26 K143 ["isChecked"]
      433 SETTABLEKS                       R5 R26 K144 ["isDisabled"]
      435 SETTABLEKS                       R11 R26 K146 ["onActivated"]
      437 CALL                             R24 2 1
      438 SETTABLEKS                       R24 R23 K141 ["Checkbox"]
      440 CALL                             R20 3 1
      441 SETTABLEKS                       R20 R18 K149 ["CheckboxContainer"]
      443 CALL                             R15 3 -1
      444 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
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
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETTABLEKS                       R5 R2 K11 ["Checkbox"]
       27 GETTABLEKS                       R6 R2 K12 ["Popover"]
       29 GETTABLEKS                       R7 R2 K13 ["Enums"]
       31 GETTABLEKS                       R7 R7 K14 ["PopoverSide"]
       33 GETTABLEKS                       R8 R2 K13 ["Enums"]
       35 GETTABLEKS                       R8 R8 K15 ["PopoverAlign"]
       37 GETTABLEKS                       R9 R2 K13 ["Enums"]
       39 GETTABLEKS                       R9 R9 K16 ["ControlState"]
       41 GETTABLEKS                       R10 R2 K13 ["Enums"]
       43 GETTABLEKS                       R10 R10 K17 ["StateLayerAffordance"]
       45 GETIMPORT                        R11 K5 [require]
       47 GETTABLEKS                       R12 R0 K18 ["Src"]
       49 GETTABLEKS                       R12 R12 K19 ["Flags"]
       51 GETTABLEKS                       R12 R12 K20 ["getFFlagAvatarPreviewerRobuxLightTheme"]
       53 CALL                             R11 1 1
       54 GETIMPORT                        R12 K5 [require]
       56 GETTABLEKS                       R13 R0 K18 ["Src"]
       58 GETTABLEKS                       R13 R13 K19 ["Flags"]
       60 GETTABLEKS                       R13 R13 K21 ["getFFlagAvatarPreviewerAvatarLooksEnabled"]
       62 CALL                             R12 1 1
       63 GETIMPORT                        R13 K5 [require]
       65 GETTABLEKS                       R14 R0 K18 ["Src"]
       67 GETTABLEKS                       R14 R14 K19 ["Flags"]
       69 GETTABLEKS                       R14 R14 K22 ["getFFlagAvatarPreviewerLookDismissableErrors"]
       71 CALL                             R13 1 1
       72 GETIMPORT                        R14 K5 [require]
       74 GETTABLEKS                       R15 R0 K18 ["Src"]
       76 GETTABLEKS                       R15 R15 K19 ["Flags"]
       78 GETTABLEKS                       R15 R15 K23 ["getFFlagAvatarPreviewerLookComposerPriceText"]
       80 CALL                             R14 1 1
       81 GETIMPORT                        R15 K5 [require]
       83 GETTABLEKS                       R16 R0 K6 ["Packages"]
       85 GETTABLEKS                       R16 R16 K24 ["Framework"]
       87 CALL                             R15 1 1
       88 GETTABLEKS                       R16 R15 K25 ["ContextServices"]
       90 GETTABLEKS                       R16 R16 K26 ["Localization"]
       92 GETIMPORT                        R17 K5 [require]
       94 GETTABLEKS                       R18 R0 K18 ["Src"]
       96 GETTABLEKS                       R18 R18 K27 ["Util"]
       98 GETTABLEKS                       R18 R18 K28 ["getAssetThumbnail"]
      100 CALL                             R17 1 1
      101 GETIMPORT                        R18 K5 [require]
      103 GETTABLEKS                       R19 R0 K18 ["Src"]
      105 GETTABLEKS                       R19 R19 K27 ["Util"]
      107 GETTABLEKS                       R19 R19 K29 ["getBundleThumbnail"]
      109 CALL                             R18 1 1
      110 GETIMPORT                        R19 K5 [require]
      112 GETTABLEKS                       R20 R0 K18 ["Src"]
      114 GETTABLEKS                       R20 R20 K30 ["Hooks"]
      116 GETTABLEKS                       R20 R20 K31 ["usePriceText"]
      118 CALL                             R19 1 1
      119 GETTABLEKS                       R20 R2 K32 ["Image"]
      121 GETIMPORT                        R21 K5 [require]
      123 GETTABLEKS                       R22 R0 K18 ["Src"]
      125 GETTABLEKS                       R22 R22 K33 ["Types"]
      127 CALL                             R21 1 1
      128 GETTABLEKS                       R22 R2 K30 ["Hooks"]
      130 GETTABLEKS                       R22 R22 K34 ["useTokens"]
      132 DUPCLOSURE                       R23 K35 [PROTO_2]
      133 CAPTURE                          VAL R22
      134 CAPTURE                          VAL R16
      135 CAPTURE                          VAL R14
      136 CAPTURE                          VAL R19
      137 CAPTURE                          VAL R1
      138 CAPTURE                          VAL R9
      139 CAPTURE                          VAL R11
      140 CAPTURE                          VAL R13
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R3
      143 CAPTURE                          VAL R20
      144 CAPTURE                          VAL R12
      145 CAPTURE                          VAL R18
      146 CAPTURE                          VAL R17
      147 CAPTURE                          VAL R4
      148 CAPTURE                          VAL R2
      149 CAPTURE                          VAL R6
      150 CAPTURE                          VAL R7
      151 CAPTURE                          VAL R8
      152 CAPTURE                          VAL R5
      153 RETURN                           R23 1
