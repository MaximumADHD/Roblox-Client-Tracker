PROTO_0:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["createElement"]
        3 GETUPVAL                         R5 1
        4 GETTABLEKS                       R5 R5 K1 ["View"]
        6 DUPTABLE                         R6 K10 [{["tag"] = "auto-xy", ["LayoutOrder"], ["onStateChanged"], ["stateLayer"], ["ref"], ["testId"] = "transition-property-toggle"}]
        7 SETTABLEKS                       R0 R6 K4 ["LayoutOrder"]
        9 SETTABLEKS                       R1 R6 K5 ["onStateChanged"]
       11 DUPTABLE                         R7 K12 [{"affordance"}]
       12 GETUPVAL                         R8 1
       13 GETTABLEKS                       R8 R8 K13 ["Enums"]
       15 GETTABLEKS                       R8 R8 K14 ["StateLayerAffordance"]
       17 GETTABLEKS                       R8 R8 K15 ["None"]
       19 SETTABLEKS                       R8 R7 K11 ["affordance"]
       21 SETTABLEKS                       R7 R6 K6 ["stateLayer"]
       23 SETTABLEKS                       R2 R6 K7 ["ref"]
       25 DUPTABLE                         R7 K17 [{"Icon"}]
       26 GETUPVAL                         R8 0
       27 GETTABLEKS                       R8 R8 K0 ["createElement"]
       29 GETUPVAL                         R9 1
       30 GETTABLEKS                       R9 R9 K16 ["Icon"]
       32 DUPTABLE                         R10 K23 [{["name"] = "arrow-small-right", ["size"], ["variant"], ["style"]}]
       33 GETUPVAL                         R11 1
       34 GETTABLEKS                       R11 R11 K13 ["Enums"]
       36 GETTABLEKS                       R11 R11 K24 ["IconSize"]
       38 GETTABLEKS                       R11 R11 K25 ["XSmall"]
       40 SETTABLEKS                       R11 R10 K20 ["size"]
       42 GETUPVAL                         R11 1
       43 GETTABLEKS                       R11 R11 K13 ["Enums"]
       45 GETTABLEKS                       R11 R11 K26 ["IconVariant"]
       47 GETTABLEKS                       R11 R11 K27 ["Regular"]
       49 SETTABLEKS                       R11 R10 K21 ["variant"]
       51 SETTABLEKS                       R3 R10 K22 ["style"]
       53 CALL                             R8 2 1
       54 SETTABLEKS                       R8 R7 K16 ["Icon"]
       56 CALL                             R4 3 -1
       57 RETURN                           R4 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Enums"]
        3 GETTABLEKS                       R1 R1 K1 ["ControlState"]
        5 GETTABLEKS                       R1 R1 K2 ["Pressed"]
        7 JUMPIFNOTEQ                      R0 R1 ; [+5]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["toggle"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R0 K1 [{"Transparency"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K2 ["enabled"]
        4 JUMPIF                           R2 ; [+6]
        5 GETUPVAL                         R2 1
        6 JUMPIFNOT                        R2 ; [+4]
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K3 ["IsDefaultValue"]
       10 JUMPIF                           R2 ; [+2]
       11 LOADN                            R1 0
       12 JUMP                             ; [+7]
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K4 ["IsHovered"]
       16 JUMPIFNOT                        R2 ; [+2]
       17 LOADK                            R1 K5 [0.5]
       18 JUMP                             ; [+1]
       19 LOADN                            R1 1
       20 SETTABLEKS                       R1 R0 K0 ["Transparency"]
       22 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeGraphNodeById"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["NodeId"]
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeNodeRenderInfoById"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["NodeId"]
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Localization"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["useContext"]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K4 ["Context"]
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 3
       16 GETTABLEKS                       R3 R3 K5 ["useToggleState"]
       18 LOADB                            R4 0
       19 CALL                             R3 1 1
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K6 ["useRef"]
       23 LOADNIL                          R5
       24 CALL                             R4 1 1
       25 GETUPVAL                         R5 3
       26 GETTABLEKS                       R5 R5 K7 ["createNextOrder"]
       28 CALL                             R5 0 1
       29 GETUPVAL                         R6 1
       30 GETTABLEKS                       R6 R6 K8 ["useCallback"]
       32 NEWCLOSURE                       R7 P0
       33 CAPTURE                          UPVAL U4
       34 CAPTURE                          VAL R3
       35 NEWTABLE                         R8 0 1
       37 GETTABLEKS                       R9 R3 K9 ["toggle"]
       39 SETLIST                          R8 R9 1 [1]
       41 CALL                             R6 2 1
       42 GETTABLEKS                       R8 R0 K10 ["AllowReset"]
       44 JUMPIFNOTEQKB                    R8 FALSE ; [+2]
       46 LOADB                            R7 0 +1
       47 LOADB                            R7 1
       48 GETUPVAL                         R8 1
       49 GETTABLEKS                       R8 R8 K11 ["useMemo"]
       51 NEWCLOSURE                       R9 P1
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R7
       54 CAPTURE                          VAL R0
       55 NEWTABLE                         R10 0 4
       57 GETTABLEKS                       R11 R3 K12 ["enabled"]
       59 MOVE                             R12 R7
       60 GETTABLEKS                       R13 R0 K13 ["IsDefaultValue"]
       62 GETTABLEKS                       R14 R0 K14 ["IsHovered"]
       64 SETLIST                          R10 R11 4 [1]
       66 CALL                             R8 2 1
       67 GETUPVAL                         R9 5
       68 GETTABLEKS                       R9 R9 K15 ["useSignalState"]
       70 GETUPVAL                         R10 1
       71 GETTABLEKS                       R10 R10 K11 ["useMemo"]
       73 NEWCLOSURE                       R11 P2
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R0
       76 NEWTABLE                         R12 0 2
       78 GETTABLEKS                       R13 R2 K16 ["observeGraphNodeById"]
       80 GETTABLEKS                       R14 R0 K17 ["NodeId"]
       82 SETLIST                          R12 R13 2 [1]
       84 CALL                             R10 2 -1
       85 CALL                             R9 -1 1
       86 GETUPVAL                         R10 5
       87 GETTABLEKS                       R10 R10 K15 ["useSignalState"]
       89 GETUPVAL                         R11 1
       90 GETTABLEKS                       R11 R11 K11 ["useMemo"]
       92 NEWCLOSURE                       R12 P3
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R0
       95 NEWTABLE                         R13 0 2
       97 GETTABLEKS                       R14 R2 K18 ["observeNodeRenderInfoById"]
       99 GETTABLEKS                       R15 R0 K17 ["NodeId"]
      101 SETLIST                          R13 R14 2 [1]
      103 CALL                             R11 2 -1
      104 CALL                             R10 -1 1
      105 GETUPVAL                         R11 6
      106 GETTABLEKS                       R12 R0 K19 ["Weight"]
      108 CALL                             R11 1 1
      109 GETTABLEKS                       R13 R0 K20 ["HideWeight"]
      111 NOT                              R12 R13
      112 JUMPIFNOT                        R12 ; [+4]
      113 JUMPIFNOTEQKNIL                  R11 ; [+2]
      115 LOADB                            R12 0 +1
      116 LOADB                            R12 1
      117 GETTABLEKS                       R13 R0 K21 ["OnDelete"]
      119 JUMPIFNOT                        R13 ; [+2]
      120 GETTABLEKS                       R13 R0 K14 ["IsHovered"]
      122 NOT                              R14 R12
      123 JUMPIFNOT                        R14 ; [+1]
      124 NOT                              R14 R13
      125 GETUPVAL                         R15 7
      126 GETTABLEKS                       R15 R15 K22 ["translateLabel"]
      128 MOVE                             R16 R1
      129 GETTABLEKS                       R17 R0 K23 ["Label"]
      131 CALL                             R15 2 1
      132 GETTABLEKS                       R18 R0 K23 ["Label"]
      134 FASTCALL1                        TYPE R18 ; [+2]
      135 GETIMPORT                        R17 K25 [type]
      137 CALL                             R17 1 1
      138 JUMPIFNOTEQKS                    R17 K26 ["string"] ; [+2]
      140 LOADB                            R16 0 +1
      141 LOADB                            R16 1
      142 GETUPVAL                         R17 8
      143 CALL                             R17 0 1
      144 JUMPIFNOT                        R17 ; [+11]
      145 LOADB                            R17 0
      146 GETTABLEKS                       R18 R0 K27 ["OnRename"]
      148 JUMPIFEQKNIL                     R18 ; [+7]
      150 GETTABLEKS                       R18 R0 K28 ["InputName"]
      152 JUMPIFNOTEQKNIL                  R18 ; [+2]
      154 LOADB                            R17 0 +1
      155 LOADB                            R17 1
      156 GETUPVAL                         R18 1
      157 GETTABLEKS                       R18 R18 K29 ["createElement"]
      159 GETUPVAL                         R19 4
      160 GETTABLEKS                       R19 R19 K30 ["View"]
      162 DUPTABLE                         R20 K34 [{"tag", "LayoutOrder", "testId"}]
      163 GETUPVAL                         R21 4
      164 GETTABLEKS                       R21 R21 K35 ["Hooks"]
      166 GETTABLEKS                       R21 R21 K36 ["useDefaultTags"]
      168 GETTABLEKS                       R22 R0 K37 ["tags"]
      170 LOADK                            R23 K38 ["row auto-y gap-small size-full-700 align-y-center"]
      171 CALL                             R21 2 1
      172 SETTABLEKS                       R21 R20 K31 ["tag"]
      174 GETTABLEKS                       R21 R0 K32 ["LayoutOrder"]
      176 SETTABLEKS                       R21 R20 K32 ["LayoutOrder"]
      178 GETTABLEKS                       R21 R0 K33 ["testId"]
      180 SETTABLEKS                       R21 R20 K33 ["testId"]
      182 DUPTABLE                         R21 K48 [{"PinChildren", "InputLabel", "DuplicateWarning", "InputDelete", "InputDeleteSpacer", "InputWeight", "TrailingControls", "TransitionButton", "Popover"}]
      183 GETUPVAL                         R22 1
      184 GETTABLEKS                       R22 R22 K29 ["createElement"]
      186 LOADK                            R23 K49 ["Folder"]
      187 NEWTABLE                         R24 0 0
      189 GETTABLEKS                       R25 R0 K50 ["children"]
      191 CALL                             R22 3 1
      192 SETTABLEKS                       R22 R21 K39 ["PinChildren"]
      194 JUMPIFNOT                        R17 ; [+23]
      195 GETUPVAL                         R22 1
      196 GETTABLEKS                       R22 R22 K29 ["createElement"]
      198 GETUPVAL                         R23 9
      199 DUPTABLE                         R24 K53 [{"Name", "OnRename", "HasDuplicateName", "LayoutOrder"}]
      200 GETTABLEKS                       R25 R0 K28 ["InputName"]
      202 SETTABLEKS                       R25 R24 K51 ["Name"]
      204 GETTABLEKS                       R25 R0 K27 ["OnRename"]
      206 SETTABLEKS                       R25 R24 K27 ["OnRename"]
      208 GETTABLEKS                       R25 R0 K52 ["HasDuplicateName"]
      210 SETTABLEKS                       R25 R24 K52 ["HasDuplicateName"]
      212 MOVE                             R25 R5
      213 CALL                             R25 0 1
      214 SETTABLEKS                       R25 R24 K32 ["LayoutOrder"]
      216 CALL                             R22 2 1
      217 JUMP                             ; [+30]
      218 GETUPVAL                         R22 1
      219 GETTABLEKS                       R22 R22 K29 ["createElement"]
      221 GETUPVAL                         R23 10
      222 DUPTABLE                         R24 K57 [{"tag", "Text", "TextTruncate", "LayoutOrder", "isDisabled"}]
      223 NEWTABLE                         R25 4 0
      225 LOADB                            R26 1
      226 SETTABLEKS                       R26 R25 K58 ["content-emphasis text-body-small text-align-x-left auto-xy"]
      228 SETTABLEKS                       R14 R25 K59 ["fill"]
      230 NOT                              R26 R14
      231 SETTABLEKS                       R26 R25 K60 ["shrink"]
      233 SETTABLEKS                       R25 R24 K31 ["tag"]
      235 SETTABLEKS                       R15 R24 K54 ["Text"]
      237 GETIMPORT                        R25 K63 [Enum.TextTruncate.SplitWord]
      239 SETTABLEKS                       R25 R24 K55 ["TextTruncate"]
      241 MOVE                             R25 R5
      242 CALL                             R25 0 1
      243 SETTABLEKS                       R25 R24 K32 ["LayoutOrder"]
      245 SETTABLEKS                       R16 R24 K56 ["isDisabled"]
      247 CALL                             R22 2 1
      248 SETTABLEKS                       R22 R21 K40 ["InputLabel"]
      250 JUMPIF                           R17 ; [+84]
      251 JUMPIF                           R13 ; [+83]
      252 GETTABLEKS                       R23 R0 K52 ["HasDuplicateName"]
      254 JUMPIFNOT                        R23 ; [+80]
      255 GETUPVAL                         R22 1
      256 GETTABLEKS                       R22 R22 K29 ["createElement"]
      258 GETUPVAL                         R23 4
      259 GETTABLEKS                       R23 R23 K64 ["Tooltip"]
      261 DUPTABLE                         R24 K68 [{"title", "side", "align", "LayoutOrder"}]
      262 LOADK                            R27 K69 ["Common"]
      263 LOADK                            R28 K70 ["AnimationEditor"]
      264 LOADK                            R29 K71 ["InputPanel"]
      265 LOADK                            R30 K72 ["DuplicateName"]
      266 DUPTABLE                         R31 K74 [{"name"}]
      267 SETTABLEKS                       R15 R31 K73 ["name"]
      269 NAMECALL                         R25 R1 K75 ["getExternalText"]
      271 CALL                             R25 6 1
      272 SETTABLEKS                       R25 R24 K65 ["title"]
      274 GETUPVAL                         R25 4
      275 GETTABLEKS                       R25 R25 K76 ["Enums"]
      277 GETTABLEKS                       R25 R25 K77 ["PopoverSide"]
      279 GETTABLEKS                       R25 R25 K78 ["Bottom"]
      281 SETTABLEKS                       R25 R24 K66 ["side"]
      283 GETUPVAL                         R25 4
      284 GETTABLEKS                       R25 R25 K76 ["Enums"]
      286 GETTABLEKS                       R25 R25 K79 ["PopoverAlign"]
      288 GETTABLEKS                       R25 R25 K80 ["Start"]
      290 SETTABLEKS                       R25 R24 K67 ["align"]
      292 MOVE                             R25 R5
      293 CALL                             R25 0 1
      294 SETTABLEKS                       R25 R24 K32 ["LayoutOrder"]
      296 GETUPVAL                         R25 1
      297 GETTABLEKS                       R25 R25 K29 ["createElement"]
      299 GETUPVAL                         R26 4
      300 GETTABLEKS                       R26 R26 K30 ["View"]
      302 DUPTABLE                         R27 K83 [{["tag"] = "auto-xy", ["testId"] = "input-duplicate-warning"}]
      303 DUPTABLE                         R28 K85 [{"Icon"}]
      304 GETUPVAL                         R29 1
      305 GETTABLEKS                       R29 R29 K29 ["createElement"]
      307 GETUPVAL                         R30 4
      308 GETTABLEKS                       R30 R30 K84 ["Icon"]
      310 DUPTABLE                         R31 K89 [{["name"] = "triangle-exclamation", ["size"], ["variant"]}]
      311 GETUPVAL                         R32 4
      312 GETTABLEKS                       R32 R32 K76 ["Enums"]
      314 GETTABLEKS                       R32 R32 K90 ["IconSize"]
      316 GETTABLEKS                       R32 R32 K91 ["XSmall"]
      318 SETTABLEKS                       R32 R31 K87 ["size"]
      320 GETUPVAL                         R32 4
      321 GETTABLEKS                       R32 R32 K76 ["Enums"]
      323 GETTABLEKS                       R32 R32 K92 ["IconVariant"]
      325 GETTABLEKS                       R32 R32 K93 ["Regular"]
      327 SETTABLEKS                       R32 R31 K88 ["variant"]
      329 CALL                             R29 2 1
      330 SETTABLEKS                       R29 R28 K84 ["Icon"]
      332 CALL                             R25 3 -1
      333 CALL                             R22 -1 1
      334 JUMP                             ; [+1]
      335 LOADNIL                          R22
      336 SETTABLEKS                       R22 R21 K41 ["DuplicateWarning"]
      338 JUMPIF                           R17 ; [+16]
      339 JUMPIFNOT                        R13 ; [+15]
      340 GETUPVAL                         R22 1
      341 GETTABLEKS                       R22 R22 K29 ["createElement"]
      343 GETUPVAL                         R23 11
      344 DUPTABLE                         R24 K94 [{"LayoutOrder", "OnDelete"}]
      345 MOVE                             R25 R5
      346 CALL                             R25 0 1
      347 SETTABLEKS                       R25 R24 K32 ["LayoutOrder"]
      349 GETTABLEKS                       R25 R0 K21 ["OnDelete"]
      351 SETTABLEKS                       R25 R24 K21 ["OnDelete"]
      353 CALL                             R22 2 1
      354 JUMP                             ; [+1]
      355 LOADNIL                          R22
      356 SETTABLEKS                       R22 R21 K42 ["InputDelete"]
      358 JUMPIF                           R17 ; [+14]
      359 JUMPIFNOT                        R13 ; [+13]
      360 GETUPVAL                         R22 1
      361 GETTABLEKS                       R22 R22 K29 ["createElement"]
      363 GETUPVAL                         R23 4
      364 GETTABLEKS                       R23 R23 K30 ["View"]
      366 DUPTABLE                         R24 K96 [{["tag"] = "fill auto-y", ["LayoutOrder"]}]
      367 MOVE                             R25 R5
      368 CALL                             R25 0 1
      369 SETTABLEKS                       R25 R24 K32 ["LayoutOrder"]
      371 CALL                             R22 2 1
      372 JUMP                             ; [+1]
      373 LOADNIL                          R22
      374 SETTABLEKS                       R22 R21 K43 ["InputDeleteSpacer"]
      376 JUMPIF                           R17 ; [+24]
      377 JUMPIFNOT                        R12 ; [+23]
      378 JUMPIF                           R13 ; [+22]
      379 GETUPVAL                         R22 1
      380 GETTABLEKS                       R22 R22 K29 ["createElement"]
      382 GETUPVAL                         R23 4
      383 GETTABLEKS                       R23 R23 K54 ["Text"]
      385 DUPTABLE                         R24 K100 [{["tag"] = "auto-y text-body-small text-align-x-left content-muted grow", ["Size"], ["Text"], ["LayoutOrder"], ["testId"] = "input-weight"}]
      386 GETIMPORT                        R25 K103 [UDim2.fromOffset]
      388 LOADN                            R26 30
      389 LOADN                            R27 0
      390 CALL                             R25 2 1
      391 SETTABLEKS                       R25 R24 K98 ["Size"]
      393 SETTABLEKS                       R11 R24 K54 ["Text"]
      395 MOVE                             R25 R5
      396 CALL                             R25 0 1
      397 SETTABLEKS                       R25 R24 K32 ["LayoutOrder"]
      399 CALL                             R22 2 1
      400 JUMP                             ; [+1]
      401 LOADNIL                          R22
      402 SETTABLEKS                       R22 R21 K44 ["InputWeight"]
      404 JUMPIFNOT                        R17 ; [+108]
      405 GETUPVAL                         R22 1
      406 GETTABLEKS                       R22 R22 K29 ["createElement"]
      408 GETUPVAL                         R23 4
      409 GETTABLEKS                       R23 R23 K30 ["View"]
      411 DUPTABLE                         R24 K104 [{"tag", "Size", "LayoutOrder"}]
      412 NEWTABLE                         R25 2 0
      414 LOADB                            R26 1
      415 SETTABLEKS                       R26 R25 K105 ["row align-y-center auto-y"]
      417 GETUPVAL                         R26 12
      418 CALL                             R26 0 1
      419 SETTABLEKS                       R26 R25 K59 ["fill"]
      421 SETTABLEKS                       R25 R24 K31 ["tag"]
      423 GETUPVAL                         R26 12
      424 CALL                             R26 0 1
      425 JUMPIFNOT                        R26 ; [+2]
      426 LOADNIL                          R25
      427 JUMP                             ; [+7]
      428 GETIMPORT                        R25 K103 [UDim2.fromOffset]
      430 GETUPVAL                         R26 13
      431 GETTABLEKS                       R26 R26 K106 ["PROPERTY_WIDTH"]
      433 LOADN                            R27 0
      434 CALL                             R25 2 1
      435 SETTABLEKS                       R25 R24 K98 ["Size"]
      437 MOVE                             R25 R5
      438 CALL                             R25 0 1
      439 SETTABLEKS                       R25 R24 K32 ["LayoutOrder"]
      441 DUPTABLE                         R25 K110 [{"WeightOrDelete", "Spacer", "Arrow"}]
      442 GETUPVAL                         R26 1
      443 GETTABLEKS                       R26 R26 K29 ["createElement"]
      445 GETUPVAL                         R27 4
      446 GETTABLEKS                       R27 R27 K30 ["View"]
      448 DUPTABLE                         R28 K112 [{["tag"] = "row align-y-center auto-y", ["Size"], ["LayoutOrder"] = 1}]
      449 GETIMPORT                        R29 K103 [UDim2.fromOffset]
      451 GETUPVAL                         R30 13
      452 GETTABLEKS                       R30 R30 K113 ["WEIGHT_WIDTH"]
      454 LOADN                            R31 0
      455 CALL                             R29 2 1
      456 SETTABLEKS                       R29 R28 K98 ["Size"]
      458 DUPTABLE                         R29 K115 [{"Delete", "Weight"}]
      459 JUMPIFNOT                        R13 ; [+11]
      460 GETUPVAL                         R30 1
      461 GETTABLEKS                       R30 R30 K29 ["createElement"]
      463 GETUPVAL                         R31 11
      464 DUPTABLE                         R32 K116 [{"OnDelete"}]
      465 GETTABLEKS                       R33 R0 K21 ["OnDelete"]
      467 SETTABLEKS                       R33 R32 K21 ["OnDelete"]
      469 CALL                             R30 2 1
      470 JUMP                             ; [+1]
      471 LOADNIL                          R30
      472 SETTABLEKS                       R30 R29 K114 ["Delete"]
      474 JUMPIF                           R13 ; [+12]
      475 JUMPIFNOT                        R12 ; [+11]
      476 GETUPVAL                         R30 1
      477 GETTABLEKS                       R30 R30 K29 ["createElement"]
      479 GETUPVAL                         R31 4
      480 GETTABLEKS                       R31 R31 K54 ["Text"]
      482 DUPTABLE                         R32 K118 [{["tag"] = "auto-y text-body-small text-align-x-left content-muted fill", ["Text"], ["testId"] = "input-weight"}]
      483 SETTABLEKS                       R11 R32 K54 ["Text"]
      485 CALL                             R30 2 1
      486 JUMP                             ; [+1]
      487 LOADNIL                          R30
      488 SETTABLEKS                       R30 R29 K19 ["Weight"]
      490 CALL                             R26 3 1
      491 SETTABLEKS                       R26 R25 K107 ["WeightOrDelete"]
      493 GETUPVAL                         R26 1
      494 GETTABLEKS                       R26 R26 K29 ["createElement"]
      496 GETUPVAL                         R27 4
      497 GETTABLEKS                       R27 R27 K30 ["View"]
      499 DUPTABLE                         R28 K120 [{["tag"] = "fill auto-y", ["LayoutOrder"] = 2}]
      500 CALL                             R26 2 1
      501 SETTABLEKS                       R26 R25 K108 ["Spacer"]
      503 GETUPVAL                         R26 14
      504 LOADN                            R27 3
      505 MOVE                             R28 R6
      506 MOVE                             R29 R4
      507 MOVE                             R30 R8
      508 CALL                             R26 4 1
      509 SETTABLEKS                       R26 R25 K109 ["Arrow"]
      511 CALL                             R22 3 1
      512 JUMP                             ; [+1]
      513 LOADNIL                          R22
      514 SETTABLEKS                       R22 R21 K45 ["TrailingControls"]
      516 JUMPIF                           R17 ; [+8]
      517 GETUPVAL                         R22 14
      518 MOVE                             R23 R5
      519 CALL                             R23 0 1
      520 MOVE                             R24 R6
      521 MOVE                             R25 R4
      522 MOVE                             R26 R8
      523 CALL                             R22 4 1
      524 JUMP                             ; [+1]
      525 LOADNIL                          R22
      526 SETTABLEKS                       R22 R21 K46 ["TransitionButton"]
      528 GETUPVAL                         R22 1
      529 GETTABLEKS                       R22 R22 K29 ["createElement"]
      531 GETUPVAL                         R23 4
      532 GETTABLEKS                       R23 R23 K47 ["Popover"]
      534 GETTABLEKS                       R23 R23 K121 ["Root"]
      536 DUPTABLE                         R24 K123 [{"isOpen"}]
      537 GETTABLEKS                       R25 R3 K12 ["enabled"]
      539 SETTABLEKS                       R25 R24 K122 ["isOpen"]
      541 DUPTABLE                         R25 K126 [{"Anchor", "Content"}]
      542 GETUPVAL                         R26 1
      543 GETTABLEKS                       R26 R26 K29 ["createElement"]
      545 GETUPVAL                         R27 4
      546 GETTABLEKS                       R27 R27 K47 ["Popover"]
      548 GETTABLEKS                       R27 R27 K124 ["Anchor"]
      550 DUPTABLE                         R28 K128 [{"anchorRef"}]
      551 SETTABLEKS                       R4 R28 K127 ["anchorRef"]
      553 CALL                             R26 2 1
      554 SETTABLEKS                       R26 R25 K124 ["Anchor"]
      556 GETUPVAL                         R26 1
      557 GETTABLEKS                       R26 R26 K29 ["createElement"]
      559 GETUPVAL                         R27 4
      560 GETTABLEKS                       R27 R27 K47 ["Popover"]
      562 GETTABLEKS                       R27 R27 K125 ["Content"]
      564 DUPTABLE                         R28 K130 [{"align", "side", "onPressedOutside"}]
      565 GETUPVAL                         R29 4
      566 GETTABLEKS                       R29 R29 K76 ["Enums"]
      568 GETTABLEKS                       R29 R29 K79 ["PopoverAlign"]
      570 GETTABLEKS                       R29 R29 K80 ["Start"]
      572 SETTABLEKS                       R29 R28 K67 ["align"]
      574 GETUPVAL                         R29 4
      575 GETTABLEKS                       R29 R29 K76 ["Enums"]
      577 GETTABLEKS                       R29 R29 K77 ["PopoverSide"]
      579 GETTABLEKS                       R29 R29 K131 ["Right"]
      581 SETTABLEKS                       R29 R28 K66 ["side"]
      583 GETTABLEKS                       R29 R3 K132 ["disable"]
      585 SETTABLEKS                       R29 R28 K129 ["onPressedOutside"]
      587 JUMPIFNOT                        R9 ; [+63]
      588 GETUPVAL                         R29 1
      589 GETTABLEKS                       R29 R29 K29 ["createElement"]
      591 GETUPVAL                         R30 15
      592 DUPTABLE                         R31 K146 [{["AllowReset"], ["Name"], ["Expanded"] = True, ["IsDefaultValue"], ["TransitionBuilder"], ["Transition"], ["OnChanged"], ["OnClosed"], ["GraphPayload"], ["PropertyLookup"], ["Position"], ["Size"], ["StateLookup"], ["text"] = "", ["editName"] = ""}]
      593 SETTABLEKS                       R7 R31 K10 ["AllowReset"]
      595 GETTABLEKS                       R33 R0 K23 ["Label"]
      597 ORK                              R32 R33 K144 [""]
      598 SETTABLEKS                       R32 R31 K51 ["Name"]
      600 GETTABLEKS                       R32 R0 K13 ["IsDefaultValue"]
      602 SETTABLEKS                       R32 R31 K13 ["IsDefaultValue"]
      604 GETTABLEKS                       R32 R0 K135 ["TransitionBuilder"]
      606 SETTABLEKS                       R32 R31 K135 ["TransitionBuilder"]
      608 GETTABLEKS                       R32 R0 K147 ["Value"]
      610 JUMPIF                           R32 ; [+2]
      611 GETTABLEKS                       R32 R0 K148 ["DefaultValue"]
      613 SETTABLEKS                       R32 R31 K136 ["Transition"]
      615 GETTABLEKS                       R32 R0 K137 ["OnChanged"]
      617 SETTABLEKS                       R32 R31 K137 ["OnChanged"]
      619 GETTABLEKS                       R32 R3 K132 ["disable"]
      621 SETTABLEKS                       R32 R31 K138 ["OnClosed"]
      623 SETTABLEKS                       R9 R31 K139 ["GraphPayload"]
      625 NEWTABLE                         R32 0 0
      627 SETTABLEKS                       R32 R31 K140 ["PropertyLookup"]
      629 JUMPIFNOT                        R10 ; [+3]
      630 GETTABLEKS                       R32 R10 K149 ["position"]
      632 JUMP                             ; [+2]
      633 GETIMPORT                        R32 K152 [Vector2.zero]
      635 SETTABLEKS                       R32 R31 K141 ["Position"]
      637 JUMPIFNOT                        R10 ; [+3]
      638 GETTABLEKS                       R32 R10 K87 ["size"]
      640 JUMP                             ; [+2]
      641 GETIMPORT                        R32 K152 [Vector2.zero]
      643 SETTABLEKS                       R32 R31 K98 ["Size"]
      645 NEWTABLE                         R32 0 0
      647 SETTABLEKS                       R32 R31 K142 ["StateLookup"]
      649 CALL                             R29 2 1
      650 JUMP                             ; [+1]
      651 LOADNIL                          R29
      652 CALL                             R26 3 1
      653 SETTABLEKS                       R26 R25 K125 ["Content"]
      655 CALL                             R22 3 1
      656 SETTABLEKS                       R22 R21 K47 ["Popover"]
      658 CALL                             R18 3 -1
      659 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeView"]
       13 GETTABLEKS                       R2 R2 K8 ["CompositorNodeInput"]
       15 GETTABLEKS                       R2 R2 K9 ["DeleteInputButton"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K10 ["Parent"]
       22 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K10 ["Parent"]
       29 GETTABLEKS                       R4 R4 K12 ["Framework"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Components"]
       36 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       38 GETTABLEKS                       R5 R5 K8 ["CompositorNodeInput"]
       40 GETTABLEKS                       R5 R5 K13 ["InputNameField"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K14 ["Contexts"]
       47 GETTABLEKS                       R6 R6 K15 ["NativeGraphContext"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K10 ["Parent"]
       54 GETTABLEKS                       R7 R7 K16 ["NodeGraphing"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K17 ["Util"]
       61 GETTABLEKS                       R8 R8 K18 ["Nodes"]
       63 GETTABLEKS                       R8 R8 K19 ["NodeNameFormattingUtils"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K6 ["Components"]
       70 GETTABLEKS                       R9 R9 K7 ["NodeView"]
       72 GETTABLEKS                       R9 R9 K20 ["CompositorNodeProperty"]
       74 GETTABLEKS                       R9 R9 K21 ["PropertyConstants"]
       76 CALL                             R8 1 1
       77 GETIMPORT                        R9 K5 [require]
       79 GETTABLEKS                       R10 R0 K6 ["Components"]
       81 GETTABLEKS                       R10 R10 K7 ["NodeView"]
       83 GETTABLEKS                       R10 R10 K20 ["CompositorNodeProperty"]
       85 GETTABLEKS                       R10 R10 K22 ["PropertyLabel"]
       87 CALL                             R9 1 1
       88 GETIMPORT                        R10 K5 [require]
       90 GETTABLEKS                       R11 R0 K10 ["Parent"]
       92 GETTABLEKS                       R11 R11 K23 ["React"]
       94 CALL                             R10 1 1
       95 GETIMPORT                        R11 K5 [require]
       97 GETTABLEKS                       R12 R0 K10 ["Parent"]
       99 GETTABLEKS                       R12 R12 K24 ["ReactUtils"]
      101 CALL                             R11 1 1
      102 GETIMPORT                        R12 K5 [require]
      104 GETTABLEKS                       R13 R0 K10 ["Parent"]
      106 GETTABLEKS                       R13 R13 K25 ["SignalsReact"]
      108 CALL                             R12 1 1
      109 GETIMPORT                        R13 K5 [require]
      111 GETTABLEKS                       R14 R0 K6 ["Components"]
      113 GETTABLEKS                       R14 R14 K7 ["NodeView"]
      115 GETTABLEKS                       R14 R14 K26 ["CompositorNodeTransition"]
      117 GETTABLEKS                       R14 R14 K27 ["TransitionPanel"]
      119 CALL                             R13 1 1
      120 GETIMPORT                        R14 K5 [require]
      122 GETTABLEKS                       R15 R0 K6 ["Components"]
      124 GETTABLEKS                       R15 R15 K7 ["NodeView"]
      126 GETTABLEKS                       R15 R15 K8 ["CompositorNodeInput"]
      128 GETTABLEKS                       R15 R15 K28 ["formatInputWeight"]
      130 CALL                             R14 1 1
      131 GETIMPORT                        R15 K5 [require]
      133 GETTABLEKS                       R16 R0 K29 ["Flags"]
      135 GETTABLEKS                       R16 R16 K30 ["getFFlagAnimGraphUIInputIds"]
      137 CALL                             R15 1 1
      138 GETTABLEKS                       R16 R6 K31 ["getFFlagAnimGraphUINodeFieldLayout"]
      140 DUPCLOSURE                       R17 K32 [PROTO_0]
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R2
      143 DUPCLOSURE                       R18 K33 [PROTO_5]
      144 CAPTURE                          VAL R3
      145 CAPTURE                          VAL R10
      146 CAPTURE                          VAL R5
      147 CAPTURE                          VAL R11
      148 CAPTURE                          VAL R2
      149 CAPTURE                          VAL R12
      150 CAPTURE                          VAL R14
      151 CAPTURE                          VAL R7
      152 CAPTURE                          VAL R15
      153 CAPTURE                          VAL R4
      154 CAPTURE                          VAL R9
      155 CAPTURE                          VAL R1
      156 CAPTURE                          VAL R16
      157 CAPTURE                          VAL R8
      158 CAPTURE                          VAL R17
      159 CAPTURE                          VAL R13
      160 RETURN                           R18 1
