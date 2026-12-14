PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["step"]
        6 JUMPIFEQ                         R0 R1 ; [+16]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K1 ["step"]
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R1 R1 K2 ["Steps"]
       14 GETTABLEKS                       R1 R1 K3 ["Prompt"]
       16 JUMPIFNOTEQ                      R0 R1 ; [+6]
       18 GETUPVAL                         R0 3
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K4 ["prompt"]
       22 CALL                             R0 1 0
       23 GETUPVAL                         R0 0
       24 GETUPVAL                         R1 1
       25 GETTABLEKS                       R1 R1 K1 ["step"]
       27 SETTABLEKS                       R1 R0 K0 ["current"]
       29 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["setPrompt"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["SceneGen"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["getText"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["removeImage"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_4:
        0 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["viewModel"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useContext"]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K2 ["Context"]
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K3 ["useState"]
       12 GETTABLEKS                       R4 R1 K4 ["prompt"]
       14 CALL                             R3 1 2
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K5 ["useRef"]
       18 GETTABLEKS                       R6 R1 K6 ["step"]
       20 CALL                             R5 1 1
       21 GETUPVAL                         R6 0
       22 GETTABLEKS                       R6 R6 K7 ["useEffect"]
       24 NEWCLOSURE                       R7 P0
       25 CAPTURE                          VAL R5
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U2
       28 CAPTURE                          VAL R4
       29 NEWTABLE                         R8 0 2
       31 GETTABLEKS                       R9 R1 K6 ["step"]
       33 GETTABLEKS                       R10 R1 K4 ["prompt"]
       35 SETLIST                          R8 R9 2 [1]
       37 CALL                             R6 2 0
       38 GETUPVAL                         R6 3
       39 GETTABLEKS                       R6 R6 K8 ["createNextOrder"]
       41 CALL                             R6 0 1
       42 NEWCLOSURE                       R7 P1
       43 CAPTURE                          VAL R4
       44 CAPTURE                          VAL R1
       45 NEWCLOSURE                       R8 P2
       46 CAPTURE                          VAL R2
       47 GETTABLEKS                       R10 R1 K9 ["imageIds"]
       49 LENGTH                           R9 R10
       50 LOADB                            R10 0
       51 GETUPVAL                         R11 2
       52 GETTABLEKS                       R11 R11 K10 ["MAX_IMAGES"]
       54 JUMPIFNOTLT                      R9 R11 ; [+4]
       56 GETTABLEKS                       R11 R1 K11 ["imageLoading"]
       58 NOT                              R10 R11
       59 GETTABLEKS                       R12 R1 K12 ["activeRunCount"]
       61 GETTABLEKS                       R13 R1 K13 ["maxRuns"]
       63 JUMPIFLE                         R13 R12 ; [+2]
       65 LOADB                            R11 0 +1
       66 LOADB                            R11 1
       67 GETTABLEKS                       R12 R1 K11 ["imageLoading"]
       69 JUMPIF                           R12 ; [+9]
       70 MOVE                             R12 R11
       71 JUMPIF                           R12 ; [+7]
       72 LOADB                            R12 0
       73 JUMPIFNOTEQKS                    R3 K14 [""] ; [+5]
       75 JUMPIFEQKN                       R9 K15 [0] ; [+2]
       77 LOADB                            R12 0 +1
       78 LOADB                            R12 1
       79 LOADNIL                          R13
       80 NEWTABLE                         R14 1 0
       82 GETTABLEKS                       R15 R1 K9 ["imageIds"]
       84 LOADNIL                          R16
       85 LOADNIL                          R17
       86 FORGPREP                         R15
       87 LOADK                            R20 K16 ["Image%*"]
       88 MOVE                             R22 R18
       89 NAMECALL                         R20 R20 K17 ["format"]
       91 CALL                             R20 2 1
       92 GETUPVAL                         R21 0
       93 GETTABLEKS                       R21 R21 K18 ["createElement"]
       95 GETUPVAL                         R22 4
       96 DUPTABLE                         R23 K24 [{"imageId", "onRemove", "size", "testId", "LayoutOrder"}]
       97 SETTABLEKS                       R19 R23 K19 ["imageId"]
       99 NEWCLOSURE                       R24 P3
      100 CAPTURE                          VAL R1
      101 CAPTURE                          VAL R18
      102 SETTABLEKS                       R24 R23 K20 ["onRemove"]
      104 GETUPVAL                         R24 5
      105 SETTABLEKS                       R24 R23 K21 ["size"]
      107 LOADK                            R24 K25 ["SceneGenImage%*"]
      108 MOVE                             R26 R18
      109 NAMECALL                         R24 R24 K17 ["format"]
      111 CALL                             R24 2 1
      112 SETTABLEKS                       R24 R23 K22 ["testId"]
      114 SETTABLEKS                       R18 R23 K23 ["LayoutOrder"]
      116 CALL                             R21 2 1
      117 SETTABLE                         R21 R14 R20
      118 FORGLOOP                         R15 2 ; [-32]
      120 GETTABLEKS                       R15 R1 K11 ["imageLoading"]
      122 JUMPIFNOT                        R15 ; [+17]
      123 GETUPVAL                         R15 0
      124 GETTABLEKS                       R15 R15 K18 ["createElement"]
      126 GETUPVAL                         R16 4
      127 DUPTABLE                         R17 K29 [{["isLoading"] = True, ["onRemove"], ["size"], ["testId"] = "SceneGenImageLoading", ["LayoutOrder"]}]
      128 DUPCLOSURE                       R18 K30 [PROTO_4]
      129 SETTABLEKS                       R18 R17 K20 ["onRemove"]
      131 GETUPVAL                         R18 5
      132 SETTABLEKS                       R18 R17 K21 ["size"]
      134 ADDK                             R18 R9 K31 [1]
      135 SETTABLEKS                       R18 R17 K23 ["LayoutOrder"]
      137 CALL                             R15 2 1
      138 SETTABLEKS                       R15 R14 K32 ["Loading"]
      140 GETTABLEKS                       R15 R1 K33 ["imageError"]
      142 GETUPVAL                         R16 0
      143 GETTABLEKS                       R16 R16 K18 ["createElement"]
      145 GETUPVAL                         R17 6
      146 GETTABLEKS                       R17 R17 K34 ["View"]
      148 DUPTABLE                         R18 K37 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      149 MOVE                             R19 R6
      150 CALL                             R19 0 1
      151 SETTABLEKS                       R19 R18 K23 ["LayoutOrder"]
      153 DUPTABLE                         R19 K42 [{"Prompt", "Images", "Error", "Actions"}]
      154 GETUPVAL                         R20 0
      155 GETTABLEKS                       R20 R20 K18 ["createElement"]
      157 GETUPVAL                         R21 7
      158 GETTABLEKS                       R21 R21 K43 ["Component"]
      160 DUPTABLE                         R22 K54 [{["LayoutOrder"], ["label"] = "", ["text"], ["placeholder"], ["onChanged"], ["onSubmit"], ["numLines"] = 3, ["size"], ["variant"], ["width"], ["testId"] = "SceneGenPrompt"}]
      161 MOVE                             R23 R6
      162 CALL                             R23 0 1
      163 SETTABLEKS                       R23 R22 K23 ["LayoutOrder"]
      165 SETTABLEKS                       R3 R22 K45 ["text"]
      167 LOADK                            R25 K55 ["SceneGen"]
      168 LOADK                            R26 K56 ["InputPrompt"]
      169 NAMECALL                         R23 R2 K57 ["getText"]
      171 CALL                             R23 3 1
      172 SETTABLEKS                       R23 R22 K46 ["placeholder"]
      174 SETTABLEKS                       R7 R22 K47 ["onChanged"]
      176 JUMPIFNOT                        R12 ; [+2]
      177 LOADNIL                          R23
      178 JUMP                             ; [+2]
      179 GETTABLEKS                       R23 R1 K58 ["next"]
      181 SETTABLEKS                       R23 R22 K48 ["onSubmit"]
      183 GETUPVAL                         R23 6
      184 GETTABLEKS                       R23 R23 K59 ["Enums"]
      186 GETTABLEKS                       R23 R23 K60 ["InputSize"]
      188 GETTABLEKS                       R23 R23 K61 ["XSmall"]
      190 SETTABLEKS                       R23 R22 K21 ["size"]
      192 GETUPVAL                         R23 6
      193 GETTABLEKS                       R23 R23 K59 ["Enums"]
      195 GETTABLEKS                       R23 R23 K62 ["InputVariant"]
      197 GETTABLEKS                       R23 R23 K63 ["Utility"]
      199 SETTABLEKS                       R23 R22 K51 ["variant"]
      201 GETIMPORT                        R23 K66 [UDim.new]
      203 LOADN                            R24 1
      204 LOADN                            R25 -32
      205 CALL                             R23 2 1
      206 SETTABLEKS                       R23 R22 K52 ["width"]
      208 CALL                             R20 2 1
      209 SETTABLEKS                       R20 R19 K38 ["Prompt"]
      211 LOADN                            R21 0
      212 JUMPIFLT                         R21 R9 ; [+4]
      214 GETTABLEKS                       R21 R1 K11 ["imageLoading"]
      216 JUMPIFNOT                        R21 ; [+14]
      217 GETUPVAL                         R20 0
      218 GETTABLEKS                       R20 R20 K18 ["createElement"]
      220 GETUPVAL                         R21 6
      221 GETTABLEKS                       R21 R21 K34 ["View"]
      223 DUPTABLE                         R22 K68 [{["LayoutOrder"], ["tag"] = "row gap-xsmall size-full-0 auto-y"}]
      224 MOVE                             R23 R6
      225 CALL                             R23 0 1
      226 SETTABLEKS                       R23 R22 K23 ["LayoutOrder"]
      228 MOVE                             R23 R14
      229 CALL                             R20 3 1
      230 JUMP                             ; [+1]
      231 LOADNIL                          R20
      232 SETTABLEKS                       R20 R19 K39 ["Images"]
      234 JUMPIFNOT                        R15 ; [+15]
      235 GETUPVAL                         R20 0
      236 GETTABLEKS                       R20 R20 K18 ["createElement"]
      238 GETUPVAL                         R21 6
      239 GETTABLEKS                       R21 R21 K69 ["Text"]
      241 DUPTABLE                         R22 K72 [{["LayoutOrder"], ["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["testId"] = "SceneGenError"}]
      242 MOVE                             R23 R6
      243 CALL                             R23 0 1
      244 SETTABLEKS                       R23 R22 K23 ["LayoutOrder"]
      246 SETTABLEKS                       R15 R22 K69 ["Text"]
      248 CALL                             R20 2 1
      249 JUMP                             ; [+1]
      250 LOADNIL                          R20
      251 SETTABLEKS                       R20 R19 K40 ["Error"]
      253 GETUPVAL                         R20 0
      254 GETTABLEKS                       R20 R20 K18 ["createElement"]
      256 GETUPVAL                         R21 6
      257 GETTABLEKS                       R21 R21 K34 ["View"]
      259 DUPTABLE                         R22 K74 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-small size-full-0 auto-y"}]
      260 MOVE                             R23 R6
      261 CALL                             R23 0 1
      262 SETTABLEKS                       R23 R22 K23 ["LayoutOrder"]
      264 DUPTABLE                         R23 K78 [{"Add", "Spacer", "Next"}]
      265 GETUPVAL                         R24 0
      266 GETTABLEKS                       R24 R24 K18 ["createElement"]
      268 GETUPVAL                         R25 6
      269 GETTABLEKS                       R25 R25 K79 ["IconButton"]
      271 DUPTABLE                         R26 K84 [{["LayoutOrder"] = 1, ["icon"], ["onActivated"], ["isDisabled"], ["size"], ["variant"], ["testId"] = "SceneGenAddImage"}]
      272 DUPTABLE                         R27 K86 [{"name"}]
      273 GETUPVAL                         R28 6
      274 GETTABLEKS                       R28 R28 K59 ["Enums"]
      276 GETTABLEKS                       R28 R28 K87 ["IconName"]
      278 GETTABLEKS                       R28 R28 K88 ["PlusLarge"]
      280 SETTABLEKS                       R28 R27 K85 ["name"]
      282 SETTABLEKS                       R27 R26 K80 ["icon"]
      284 GETTABLEKS                       R27 R1 K89 ["pickImage"]
      286 SETTABLEKS                       R27 R26 K81 ["onActivated"]
      288 NOT                              R27 R10
      289 SETTABLEKS                       R27 R26 K82 ["isDisabled"]
      291 GETUPVAL                         R27 6
      292 GETTABLEKS                       R27 R27 K59 ["Enums"]
      294 GETTABLEKS                       R27 R27 K60 ["InputSize"]
      296 GETTABLEKS                       R27 R27 K90 ["Small"]
      298 SETTABLEKS                       R27 R26 K21 ["size"]
      300 GETUPVAL                         R27 6
      301 GETTABLEKS                       R27 R27 K59 ["Enums"]
      303 GETTABLEKS                       R27 R27 K91 ["ButtonVariant"]
      305 GETTABLEKS                       R27 R27 K63 ["Utility"]
      307 SETTABLEKS                       R27 R26 K51 ["variant"]
      309 CALL                             R24 2 1
      310 SETTABLEKS                       R24 R23 K75 ["Add"]
      312 GETUPVAL                         R24 0
      313 GETTABLEKS                       R24 R24 K18 ["createElement"]
      315 GETUPVAL                         R25 6
      316 GETTABLEKS                       R25 R25 K34 ["View"]
      318 DUPTABLE                         R26 K94 [{["LayoutOrder"] = 2, ["tag"] = "fill"}]
      319 CALL                             R24 2 1
      320 SETTABLEKS                       R24 R23 K76 ["Spacer"]
      322 GETUPVAL                         R24 0
      323 GETTABLEKS                       R24 R24 K18 ["createElement"]
      325 GETUPVAL                         R25 6
      326 GETTABLEKS                       R25 R25 K95 ["Button"]
      328 DUPTABLE                         R26 K98 [{["LayoutOrder"] = 4, ["text"], ["onActivated"], ["isDisabled"], ["variant"], ["size"], ["testId"] = "SceneGenNext"}]
      329 LOADK                            R29 K55 ["SceneGen"]
      330 LOADK                            R30 K77 ["Next"]
      331 NAMECALL                         R27 R2 K57 ["getText"]
      333 CALL                             R27 3 1
      334 SETTABLEKS                       R27 R26 K45 ["text"]
      336 GETTABLEKS                       R27 R1 K58 ["next"]
      338 SETTABLEKS                       R27 R26 K81 ["onActivated"]
      340 SETTABLEKS                       R12 R26 K82 ["isDisabled"]
      342 GETUPVAL                         R27 6
      343 GETTABLEKS                       R27 R27 K59 ["Enums"]
      345 GETTABLEKS                       R27 R27 K91 ["ButtonVariant"]
      347 GETTABLEKS                       R27 R27 K99 ["Emphasis"]
      349 SETTABLEKS                       R27 R26 K51 ["variant"]
      351 GETUPVAL                         R27 6
      352 GETTABLEKS                       R27 R27 K59 ["Enums"]
      354 GETTABLEKS                       R27 R27 K60 ["InputSize"]
      356 GETTABLEKS                       R27 R27 K61 ["XSmall"]
      358 SETTABLEKS                       R27 R26 K21 ["size"]
      360 CALL                             R24 2 1
      361 SETTABLEKS                       R24 R23 K77 ["Next"]
      363 CALL                             R20 3 1
      364 SETTABLEKS                       R20 R19 K41 ["Actions"]
      366 CALL                             R16 3 1
      367 MOVE                             R13 R16
      368 GETTABLEKS                       R14 R1 K6 ["step"]
      370 GETUPVAL                         R15 2
      371 GETTABLEKS                       R15 R15 K100 ["Steps"]
      373 GETTABLEKS                       R15 R15 K101 ["Settings"]
      375 JUMPIFNOTEQ                      R14 R15 ; [+10]
      377 GETUPVAL                         R14 0
      378 GETTABLEKS                       R14 R14 K18 ["createElement"]
      380 GETUPVAL                         R15 8
      381 DUPTABLE                         R16 K102 [{"viewModel"}]
      382 SETTABLEKS                       R1 R16 K0 ["viewModel"]
      384 CALL                             R14 2 1
      385 MOVE                             R13 R14
      386 GETUPVAL                         R14 0
      387 GETTABLEKS                       R14 R14 K18 ["createElement"]
      389 GETUPVAL                         R15 6
      390 GETTABLEKS                       R15 R15 K34 ["View"]
      392 DUPTABLE                         R16 K104 [{["tag"] = "size-full-0 auto-y"}]
      393 DUPTABLE                         R17 K107 [{"Card", "Close"}]
      394 GETUPVAL                         R18 0
      395 GETTABLEKS                       R18 R18 K18 ["createElement"]
      397 GETUPVAL                         R19 6
      398 GETTABLEKS                       R19 R19 K34 ["View"]
      400 DUPTABLE                         R20 K109 [{["tag"] = "col align-y-top gap-medium size-full-0 auto-y padding-medium stroke-standard stroke-emphasis radius-large bg-surface-100"}]
      401 DUPTABLE                         R21 K111 [{"Body"}]
      402 SETTABLEKS                       R13 R21 K110 ["Body"]
      404 CALL                             R18 3 1
      405 SETTABLEKS                       R18 R17 K105 ["Card"]
      407 GETTABLEKS                       R19 R1 K6 ["step"]
      409 GETUPVAL                         R20 2
      410 GETTABLEKS                       R20 R20 K100 ["Steps"]
      412 GETTABLEKS                       R20 R20 K101 ["Settings"]
      414 JUMPIFEQ                         R19 R20 ; [+64]
      416 GETUPVAL                         R18 0
      417 GETTABLEKS                       R18 R18 K18 ["createElement"]
      419 GETUPVAL                         R19 6
      420 GETTABLEKS                       R19 R19 K34 ["View"]
      422 DUPTABLE                         R20 K115 [{["tag"] = "anchor-top-right auto-xy", ["Position"], ["ZIndex"] = 2}]
      423 GETIMPORT                        R21 K117 [UDim2.new]
      425 LOADN                            R22 1
      426 LOADN                            R23 -8
      427 LOADN                            R24 0
      428 LOADN                            R25 8
      429 CALL                             R21 4 1
      430 SETTABLEKS                       R21 R20 K113 ["Position"]
      432 DUPTABLE                         R21 K118 [{"Button"}]
      433 GETUPVAL                         R22 0
      434 GETTABLEKS                       R22 R22 K18 ["createElement"]
      436 GETUPVAL                         R23 6
      437 GETTABLEKS                       R23 R23 K79 ["IconButton"]
      439 DUPTABLE                         R24 K121 [{["icon"], ["onActivated"], ["size"], ["variant"], ["isCircular"] = True, ["testId"] = "SceneGenPanelClose"}]
      440 DUPTABLE                         R25 K86 [{"name"}]
      441 GETUPVAL                         R26 6
      442 GETTABLEKS                       R26 R26 K59 ["Enums"]
      444 GETTABLEKS                       R26 R26 K87 ["IconName"]
      446 GETTABLEKS                       R26 R26 K122 ["X"]
      448 SETTABLEKS                       R26 R25 K85 ["name"]
      450 SETTABLEKS                       R25 R24 K80 ["icon"]
      452 GETTABLEKS                       R25 R1 K123 ["close"]
      454 SETTABLEKS                       R25 R24 K81 ["onActivated"]
      456 GETUPVAL                         R25 6
      457 GETTABLEKS                       R25 R25 K59 ["Enums"]
      459 GETTABLEKS                       R25 R25 K60 ["InputSize"]
      461 GETTABLEKS                       R25 R25 K90 ["Small"]
      463 SETTABLEKS                       R25 R24 K21 ["size"]
      465 GETUPVAL                         R25 6
      466 GETTABLEKS                       R25 R25 K59 ["Enums"]
      468 GETTABLEKS                       R25 R25 K91 ["ButtonVariant"]
      470 GETTABLEKS                       R25 R25 K63 ["Utility"]
      472 SETTABLEKS                       R25 R24 K51 ["variant"]
      474 CALL                             R22 2 1
      475 SETTABLEKS                       R22 R21 K95 ["Button"]
      477 CALL                             R18 3 1
      478 JUMP                             ; [+1]
      479 LOADNIL                          R18
      480 SETTABLEKS                       R18 R17 K106 ["Close"]
      482 CALL                             R14 3 -1
      483 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       37 GETTABLEKS                       R4 R4 K12 ["Localization"]
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K13 ["Src"]
       43 GETTABLEKS                       R6 R6 K14 ["Components"]
       45 GETTABLEKS                       R6 R6 K15 ["PromptTextArea"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K13 ["Src"]
       52 GETTABLEKS                       R7 R7 K14 ["Components"]
       54 GETTABLEKS                       R7 R7 K16 ["TextureGenPanel"]
       56 GETTABLEKS                       R7 R7 K17 ["ReferenceImageThumbnail"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K13 ["Src"]
       63 GETTABLEKS                       R8 R8 K18 ["Util"]
       65 GETTABLEKS                       R8 R8 K19 ["SceneGenViewModel"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETIMPORT                        R9 K1 [script]
       72 GETTABLEKS                       R9 R9 K20 ["SceneGenSettings"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K23 [UDim2.fromOffset]
       77 LOADN                            R10 60
       78 LOADN                            R11 40
       79 CALL                             R9 2 1
       80 DUPCLOSURE                       R10 K24 [PROTO_5]
       81 CAPTURE                          VAL R1
       82 CAPTURE                          VAL R4
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R2
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R9
       87 CAPTURE                          VAL R3
       88 CAPTURE                          VAL R5
       89 CAPTURE                          VAL R8
       90 RETURN                           R10 1
