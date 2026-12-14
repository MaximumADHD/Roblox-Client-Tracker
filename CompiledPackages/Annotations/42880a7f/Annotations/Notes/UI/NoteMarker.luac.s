PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["Enums"]
        4 GETTABLEKS                       R3 R3 K1 ["ControlState"]
        6 GETTABLEKS                       R3 R3 K2 ["Hover"]
        8 JUMPIFEQ                         R0 R3 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useState"]
        9 LOADB                            R3 0
       10 CALL                             R2 1 2
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K3 ["useCallback"]
       14 NEWCLOSURE                       R5 P0
       15 CAPTURE                          VAL R3
       16 CAPTURE                          UPVAL U0
       17 NEWTABLE                         R6 0 0
       19 CALL                             R4 2 1
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K3 ["useCallback"]
       23 NEWCLOSURE                       R6 P1
       24 CAPTURE                          VAL R3
       25 NEWTABLE                         R7 0 0
       27 CALL                             R5 2 1
       28 DUPTABLE                         R6 K8 [{"topLeft", "topRight", "bottomRight", "bottomLeft"}]
       29 GETIMPORT                        R7 K11 [UDim.new]
       31 LOADK                            R8 K12 [0.5]
       32 LOADN                            R9 0
       33 CALL                             R7 2 1
       34 SETTABLEKS                       R7 R6 K4 ["topLeft"]
       36 GETIMPORT                        R7 K11 [UDim.new]
       38 LOADK                            R8 K12 [0.5]
       39 LOADN                            R9 0
       40 CALL                             R7 2 1
       41 SETTABLEKS                       R7 R6 K5 ["topRight"]
       43 GETIMPORT                        R7 K11 [UDim.new]
       45 LOADK                            R8 K12 [0.5]
       46 LOADN                            R9 0
       47 CALL                             R7 2 1
       48 SETTABLEKS                       R7 R6 K6 ["bottomRight"]
       50 GETTABLEKS                       R7 R1 K13 ["Radius"]
       52 GETTABLEKS                       R7 R7 K14 ["Small"]
       54 SETTABLEKS                       R7 R6 K7 ["bottomLeft"]
       56 GETUPVAL                         R7 2
       57 GETUPVAL                         R8 0
       58 GETTABLEKS                       R8 R8 K15 ["View"]
       60 DUPTABLE                         R9 K22 [{["tag"] = "size-800", ["cornerRadius"], ["onActivated"], ["onStateChanged"], ["testId"]}]
       61 SETTABLEKS                       R6 R9 K18 ["cornerRadius"]
       63 GETTABLEKS                       R10 R0 K19 ["onActivated"]
       65 JUMPIF                           R10 ; [+1]
       66 GETUPVAL                         R10 3
       67 SETTABLEKS                       R10 R9 K19 ["onActivated"]
       69 SETTABLEKS                       R4 R9 K20 ["onStateChanged"]
       71 GETTABLEKS                       R10 R0 K21 ["testId"]
       73 SETTABLEKS                       R10 R9 K21 ["testId"]
       75 DUPTABLE                         R10 K26 [{"Face", "FocusRing", "ResolvedBadge"}]
       76 GETUPVAL                         R11 2
       77 GETUPVAL                         R12 0
       78 GETTABLEKS                       R12 R12 K15 ["View"]
       80 DUPTABLE                         R13 K30 [{["tag"] = "size-full", ["cornerRadius"], ["backgroundStyle"], ["GroupTransparency"]}]
       81 SETTABLEKS                       R6 R13 K18 ["cornerRadius"]
       83 GETTABLEKS                       R14 R1 K31 ["Color"]
       85 GETTABLEKS                       R14 R14 K32 ["Extended"]
       87 GETTABLEKS                       R14 R14 K33 ["White"]
       89 GETTABLEKS                       R14 R14 K34 ["White_100"]
       91 SETTABLEKS                       R14 R13 K28 ["backgroundStyle"]
       93 GETTABLEKS                       R15 R0 K35 ["isResolved"]
       95 JUMPIFNOT                        R15 ; [+2]
       96 LOADK                            R14 K36 [0.45]
       97 JUMP                             ; [+1]
       98 LOADN                            R14 0
       99 SETTABLEKS                       R14 R13 K29 ["GroupTransparency"]
      101 DUPTABLE                         R14 K38 [{"Avatar"}]
      102 GETUPVAL                         R15 2
      103 GETUPVAL                         R16 0
      104 GETTABLEKS                       R16 R16 K15 ["View"]
      106 DUPTABLE                         R17 K42 [{["tag"] = "anchor-center-center", ["Position"], ["Size"]}]
      107 GETIMPORT                        R18 K45 [UDim2.fromScale]
      109 LOADK                            R19 K12 [0.5]
      110 LOADK                            R20 K12 [0.5]
      111 CALL                             R18 2 1
      112 SETTABLEKS                       R18 R17 K40 ["Position"]
      114 GETIMPORT                        R18 K45 [UDim2.fromScale]
      116 LOADK                            R19 K46 [0.72]
      117 LOADK                            R20 K46 [0.72]
      118 CALL                             R18 2 1
      119 SETTABLEKS                       R18 R17 K41 ["Size"]
      121 DUPTABLE                         R18 K47 [{"Face"}]
      122 GETUPVAL                         R19 2
      123 GETUPVAL                         R20 4
      124 CALL                             R19 1 1
      125 SETTABLEKS                       R19 R18 K23 ["Face"]
      127 CALL                             R15 3 1
      128 SETTABLEKS                       R15 R14 K37 ["Avatar"]
      130 CALL                             R11 3 1
      131 SETTABLEKS                       R11 R10 K23 ["Face"]
      133 GETTABLEKS                       R12 R0 K48 ["isFocused"]
      135 JUMPIFNOT                        R12 ; [+60]
      136 GETUPVAL                         R11 2
      137 GETUPVAL                         R12 0
      138 GETTABLEKS                       R12 R12 K15 ["View"]
      140 DUPTABLE                         R13 K50 [{"Position", "Size", "cornerRadius", "stroke"}]
      141 GETIMPORT                        R14 K52 [UDim2.fromOffset]
      143 GETTABLEKS                       R16 R1 K53 ["Stroke"]
      145 GETTABLEKS                       R16 R16 K54 ["Thick"]
      147 MINUS                            R15 R16
      148 GETTABLEKS                       R17 R1 K53 ["Stroke"]
      150 GETTABLEKS                       R17 R17 K54 ["Thick"]
      152 MINUS                            R16 R17
      153 CALL                             R14 2 1
      154 SETTABLEKS                       R14 R13 K40 ["Position"]
      156 GETIMPORT                        R14 K55 [UDim2.new]
      158 LOADN                            R15 1
      159 GETTABLEKS                       R17 R1 K53 ["Stroke"]
      161 GETTABLEKS                       R17 R17 K54 ["Thick"]
      163 MULK                             R16 R17 K56 [2]
      164 LOADN                            R17 1
      165 GETTABLEKS                       R19 R1 K53 ["Stroke"]
      167 GETTABLEKS                       R19 R19 K54 ["Thick"]
      169 MULK                             R18 R19 K56 [2]
      170 CALL                             R14 4 1
      171 SETTABLEKS                       R14 R13 K41 ["Size"]
      173 SETTABLEKS                       R6 R13 K18 ["cornerRadius"]
      175 DUPTABLE                         R14 K58 [{"Color", "Thickness"}]
      176 GETTABLEKS                       R15 R1 K31 ["Color"]
      178 GETTABLEKS                       R15 R15 K59 ["ActionEmphasis"]
      180 GETTABLEKS                       R15 R15 K60 ["Background"]
      182 GETTABLEKS                       R15 R15 K61 ["Color3"]
      184 SETTABLEKS                       R15 R14 K31 ["Color"]
      186 GETTABLEKS                       R15 R1 K53 ["Stroke"]
      188 GETTABLEKS                       R15 R15 K54 ["Thick"]
      190 SETTABLEKS                       R15 R14 K57 ["Thickness"]
      192 SETTABLEKS                       R14 R13 K49 ["stroke"]
      194 CALL                             R11 2 1
      195 JUMP                             ; [+1]
      196 LOADNIL                          R11
      197 SETTABLEKS                       R11 R10 K24 ["FocusRing"]
      199 GETTABLEKS                       R12 R0 K35 ["isResolved"]
      201 JUMPIFNOT                        R12 ; [+105]
      202 GETUPVAL                         R11 2
      203 GETUPVAL                         R12 0
      204 GETTABLEKS                       R12 R12 K15 ["View"]
      206 DUPTABLE                         R13 K66 [{["tag"] = "anchor-center-center radius-circle", ["Position"], ["Size"], ["backgroundStyle"], ["stroke"], ["ZIndex"] = 3, ["testId"] = "AnnotationsResolvedBadge"}]
      207 GETIMPORT                        R14 K45 [UDim2.fromScale]
      209 LOADK                            R15 K67 [0.9]
      210 LOADK                            R16 K68 [0.1]
      211 CALL                             R14 2 1
      212 SETTABLEKS                       R14 R13 K40 ["Position"]
      214 GETIMPORT                        R14 K52 [UDim2.fromOffset]
      216 GETTABLEKS                       R15 R1 K41 ["Size"]
      218 GETTABLEKS                       R15 R15 K69 ["Size_400"]
      220 GETTABLEKS                       R16 R1 K41 ["Size"]
      222 GETTABLEKS                       R16 R16 K69 ["Size_400"]
      224 CALL                             R14 2 1
      225 SETTABLEKS                       R14 R13 K41 ["Size"]
      227 GETTABLEKS                       R14 R1 K31 ["Color"]
      229 GETTABLEKS                       R14 R14 K70 ["System"]
      231 GETTABLEKS                       R14 R14 K71 ["Success"]
      233 SETTABLEKS                       R14 R13 K28 ["backgroundStyle"]
      235 DUPTABLE                         R14 K58 [{"Color", "Thickness"}]
      236 GETTABLEKS                       R15 R1 K31 ["Color"]
      238 GETTABLEKS                       R15 R15 K32 ["Extended"]
      240 GETTABLEKS                       R15 R15 K33 ["White"]
      242 GETTABLEKS                       R15 R15 K34 ["White_100"]
      244 GETTABLEKS                       R15 R15 K61 ["Color3"]
      246 SETTABLEKS                       R15 R14 K31 ["Color"]
      248 GETTABLEKS                       R15 R1 K53 ["Stroke"]
      250 GETTABLEKS                       R15 R15 K54 ["Thick"]
      252 SETTABLEKS                       R15 R14 K57 ["Thickness"]
      254 SETTABLEKS                       R14 R13 K49 ["stroke"]
      256 DUPTABLE                         R14 K73 [{"Check"}]
      257 GETUPVAL                         R15 2
      258 GETUPVAL                         R16 0
      259 GETTABLEKS                       R16 R16 K74 ["Icon"]
      261 DUPTABLE                         R17 K79 [{"name", "size", "style", "AnchorPoint", "Position"}]
      262 GETUPVAL                         R18 0
      263 GETTABLEKS                       R18 R18 K80 ["Enums"]
      265 GETTABLEKS                       R18 R18 K81 ["IconName"]
      267 GETTABLEKS                       R18 R18 K82 ["CheckSmall"]
      269 SETTABLEKS                       R18 R17 K75 ["name"]
      271 GETUPVAL                         R18 0
      272 GETTABLEKS                       R18 R18 K80 ["Enums"]
      274 GETTABLEKS                       R18 R18 K83 ["IconSize"]
      276 GETTABLEKS                       R18 R18 K84 ["XSmall"]
      278 SETTABLEKS                       R18 R17 K76 ["size"]
      280 GETTABLEKS                       R18 R1 K31 ["Color"]
      282 GETTABLEKS                       R18 R18 K85 ["Content"]
      284 GETTABLEKS                       R18 R18 K86 ["Emphasis"]
      286 SETTABLEKS                       R18 R17 K77 ["style"]
      288 GETIMPORT                        R18 K88 [Vector2.new]
      290 LOADK                            R19 K12 [0.5]
      291 LOADK                            R20 K12 [0.5]
      292 CALL                             R18 2 1
      293 SETTABLEKS                       R18 R17 K78 ["AnchorPoint"]
      295 GETIMPORT                        R18 K45 [UDim2.fromScale]
      297 LOADK                            R19 K12 [0.5]
      298 LOADK                            R20 K12 [0.5]
      299 CALL                             R18 2 1
      300 SETTABLEKS                       R18 R17 K40 ["Position"]
      302 CALL                             R15 2 1
      303 SETTABLEKS                       R15 R14 K72 ["Check"]
      305 CALL                             R11 3 1
      306 JUMP                             ; [+1]
      307 LOADNIL                          R11
      308 SETTABLEKS                       R11 R10 K25 ["ResolvedBadge"]
      310 CALL                             R7 3 1
      311 GETTABLEKS                       R8 R0 K89 ["hideTooltip"]
      313 JUMPIFNOT                        R8 ; [+1]
      314 RETURN                           R7 1
      315 GETUPVAL                         R8 5
      316 GETTABLEKS                       R8 R8 K90 ["createNextOrder"]
      318 CALL                             R8 0 1
      319 GETUPVAL                         R9 2
      320 GETUPVAL                         R10 0
      321 GETTABLEKS                       R10 R10 K91 ["Popover"]
      323 GETTABLEKS                       R10 R10 K92 ["Root"]
      325 DUPTABLE                         R11 K94 [{"isOpen"}]
      326 SETTABLEKS                       R2 R11 K93 ["isOpen"]
      328 DUPTABLE                         R12 K96 [{"Anchor", "Content"}]
      329 GETUPVAL                         R13 2
      330 GETUPVAL                         R14 0
      331 GETTABLEKS                       R14 R14 K91 ["Popover"]
      333 GETTABLEKS                       R14 R14 K95 ["Anchor"]
      335 LOADNIL                          R15
      336 DUPTABLE                         R16 K98 [{"Pin"}]
      337 SETTABLEKS                       R7 R16 K97 ["Pin"]
      339 CALL                             R13 3 1
      340 SETTABLEKS                       R13 R12 K95 ["Anchor"]
      342 GETUPVAL                         R13 2
      343 GETUPVAL                         R14 0
      344 GETTABLEKS                       R14 R14 K91 ["Popover"]
      346 GETTABLEKS                       R14 R14 K85 ["Content"]
      348 DUPTABLE                         R15 K107 [{["side"], ["align"], ["hasArrow"] = False, ["isFocusable"] = False, ["selectionGroup"] = False, ["onPressedOutside"], ["backgroundStyle"], ["radius"]}]
      349 DUPTABLE                         R16 K110 [{"position", "offset"}]
      350 GETUPVAL                         R17 0
      351 GETTABLEKS                       R17 R17 K80 ["Enums"]
      353 GETTABLEKS                       R17 R17 K111 ["PopoverSide"]
      355 GETTABLEKS                       R17 R17 K112 ["Right"]
      357 SETTABLEKS                       R17 R16 K108 ["position"]
      359 GETTABLEKS                       R17 R1 K113 ["Gap"]
      361 GETTABLEKS                       R17 R17 K14 ["Small"]
      363 SETTABLEKS                       R17 R16 K109 ["offset"]
      365 SETTABLEKS                       R16 R15 K99 ["side"]
      367 GETUPVAL                         R16 0
      368 GETTABLEKS                       R16 R16 K80 ["Enums"]
      370 GETTABLEKS                       R16 R16 K114 ["PopoverAlign"]
      372 GETTABLEKS                       R16 R16 K115 ["Center"]
      374 SETTABLEKS                       R16 R15 K100 ["align"]
      376 SETTABLEKS                       R5 R15 K105 ["onPressedOutside"]
      378 GETTABLEKS                       R16 R1 K31 ["Color"]
      380 GETTABLEKS                       R16 R16 K116 ["Surface"]
      382 GETTABLEKS                       R16 R16 K117 ["Surface_100"]
      384 SETTABLEKS                       R16 R15 K28 ["backgroundStyle"]
      386 GETUPVAL                         R16 0
      387 GETTABLEKS                       R16 R16 K80 ["Enums"]
      389 GETTABLEKS                       R16 R16 K13 ["Radius"]
      391 GETTABLEKS                       R16 R16 K14 ["Small"]
      393 SETTABLEKS                       R16 R15 K106 ["radius"]
      395 DUPTABLE                         R16 K119 [{"Label"}]
      396 GETUPVAL                         R17 2
      397 GETUPVAL                         R18 0
      398 GETTABLEKS                       R18 R18 K15 ["View"]
      400 DUPTABLE                         R19 K121 [{["tag"] = "row align-y-center gap-small auto-xy padding-x-small padding-y-xsmall"}]
      401 DUPTABLE                         R20 K124 [{"Resolved", "Text"}]
      402 GETTABLEKS                       R22 R0 K35 ["isResolved"]
      404 JUMPIFNOT                        R22 ; [+37]
      405 GETUPVAL                         R21 2
      406 GETUPVAL                         R22 0
      407 GETTABLEKS                       R22 R22 K74 ["Icon"]
      409 DUPTABLE                         R23 K126 [{"name", "size", "style", "LayoutOrder"}]
      410 GETUPVAL                         R24 0
      411 GETTABLEKS                       R24 R24 K80 ["Enums"]
      413 GETTABLEKS                       R24 R24 K81 ["IconName"]
      415 GETTABLEKS                       R24 R24 K82 ["CheckSmall"]
      417 SETTABLEKS                       R24 R23 K75 ["name"]
      419 GETUPVAL                         R24 0
      420 GETTABLEKS                       R24 R24 K80 ["Enums"]
      422 GETTABLEKS                       R24 R24 K83 ["IconSize"]
      424 GETTABLEKS                       R24 R24 K14 ["Small"]
      426 SETTABLEKS                       R24 R23 K76 ["size"]
      428 GETTABLEKS                       R24 R1 K31 ["Color"]
      430 GETTABLEKS                       R24 R24 K70 ["System"]
      432 GETTABLEKS                       R24 R24 K71 ["Success"]
      434 SETTABLEKS                       R24 R23 K77 ["style"]
      436 MOVE                             R24 R8
      437 CALL                             R24 0 1
      438 SETTABLEKS                       R24 R23 K125 ["LayoutOrder"]
      440 CALL                             R21 2 1
      441 JUMP                             ; [+1]
      442 LOADNIL                          R21
      443 SETTABLEKS                       R21 R20 K122 ["Resolved"]
      445 GETUPVAL                         R21 2
      446 GETUPVAL                         R22 0
      447 GETTABLEKS                       R22 R22 K123 ["Text"]
      449 DUPTABLE                         R23 K129 [{["Text"], ["tag"] = "auto-xy text-body-small text-wrap text-align-x-left content-emphasis", ["sizeConstraint"], ["LayoutOrder"]}]
      450 GETIMPORT                        R24 K132 [string.gsub]
      452 GETTABLEKS                       R25 R0 K133 ["text"]
      454 LOADK                            R26 K134 ["%s*[\r\n]+%s*"]
      455 LOADK                            R27 K135 [" "]
      456 CALL                             R24 3 1
      457 SETTABLEKS                       R24 R23 K123 ["Text"]
      459 DUPTABLE                         R24 K137 [{"MaxSize"}]
      460 GETIMPORT                        R25 K88 [Vector2.new]
      462 LOADN                            R26 320
      463 LOADK                            R27 K138 [Infinity]
      464 CALL                             R25 2 1
      465 SETTABLEKS                       R25 R24 K136 ["MaxSize"]
      467 SETTABLEKS                       R24 R23 K128 ["sizeConstraint"]
      469 MOVE                             R24 R8
      470 CALL                             R24 0 1
      471 SETTABLEKS                       R24 R23 K125 ["LayoutOrder"]
      473 CALL                             R21 2 1
      474 SETTABLEKS                       R21 R20 K123 ["Text"]
      476 CALL                             R17 3 1
      477 SETTABLEKS                       R17 R16 K118 ["Label"]
      479 CALL                             R13 3 1
      480 SETTABLEKS                       R13 R12 K85 ["Content"]
      482 CALL                             R9 3 -1
      483 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Notes"]
       32 GETTABLEKS                       R5 R5 K11 ["UI"]
       34 GETTABLEKS                       R5 R5 K12 ["MarkerFace"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R2 K13 ["createElement"]
       39 DUPCLOSURE                       R6 K14 [PROTO_0]
       40 DUPCLOSURE                       R7 K15 [PROTO_3]
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R5
       44 CAPTURE                          VAL R6
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R3
       47 RETURN                           R7 1
