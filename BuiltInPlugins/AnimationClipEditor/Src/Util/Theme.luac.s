PROTO_0:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["mock"]
        4 GETUPVAL                         R2 1
        5 GETUPVAL                         R3 2
        6 CALL                             R1 2 1
        7 JUMP                             ; [+6]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K1 ["new"]
       11 GETUPVAL                         R2 1
       12 GETUPVAL                         R3 2
       13 CALL                             R1 2 1
       14 GETUPVAL                         R4 3
       15 NAMECALL                         R2 R1 K2 ["extend"]
       17 CALL                             R2 2 1
       18 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Cryo"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Util"]
       23 GETTABLEKS                       R4 R3 K10 ["StyleModifier"]
       25 GETTABLEKS                       R5 R2 K11 ["Style"]
       27 GETTABLEKS                       R6 R5 K12 ["Themes"]
       29 GETTABLEKS                       R6 R6 K13 ["StudioTheme"]
       31 GETTABLEKS                       R7 R5 K14 ["StyleKey"]
       33 GETTABLEKS                       R8 R5 K15 ["Colors"]
       35 GETTABLEKS                       R9 R2 K16 ["UI"]
       37 GETTABLEKS                       R10 R9 K17 ["Box"]
       39 GETTABLEKS                       R11 R9 K18 ["RoundBox"]
       41 GETTABLEKS                       R12 R9 K19 ["Image"]
       43 GETTABLEKS                       R13 R5 K12 ["Themes"]
       45 GETTABLEKS                       R13 R13 K20 ["LightTheme"]
       47 GETTABLEKS                       R14 R5 K12 ["Themes"]
       49 GETTABLEKS                       R14 R14 K21 ["DarkTheme"]
       51 GETTABLEKS                       R15 R5 K22 ["getRawComponentStyle"]
       53 GETTABLEKS                       R16 R5 K23 ["ComponentSymbols"]
       55 GETTABLEKS                       R17 R2 K24 ["Dash"]
       57 GETTABLEKS                       R18 R17 K25 ["join"]
       59 GETTABLEKS                       R19 R1 K26 ["Dictionary"]
       61 GETTABLEKS                       R19 R19 K25 ["join"]
       63 MOVE                             R20 R13
       64 NEWTABLE                         R21 64 0
       66 GETTABLEKS                       R22 R7 K27 ["DialogButtonTextDisabled"]
       68 GETIMPORT                        R23 K30 [Color3.fromRGB]
       70 LOADN                            R24 184
       71 LOADN                            R25 184
       72 LOADN                            R26 184
       73 CALL                             R23 3 1
       74 SETTABLE                         R23 R21 R22
       75 GETTABLEKS                       R22 R7 K31 ["TrackShadedBackgroundColor"]
       77 GETIMPORT                        R23 K30 [Color3.fromRGB]
       79 LOADN                            R24 243
       80 LOADN                            R25 243
       81 LOADN                            R26 243
       82 CALL                             R23 3 1
       83 SETTABLE                         R23 R21 R22
       84 GETTABLEKS                       R22 R7 K32 ["TrackTitleBackgroundColor"]
       86 GETIMPORT                        R23 K30 [Color3.fromRGB]
       88 LOADN                            R24 227
       89 LOADN                            R25 227
       90 LOADN                            R26 227
       91 CALL                             R23 3 1
       92 SETTABLE                         R23 R21 R22
       93 GETTABLEKS                       R22 R7 K33 ["TrackPrimaryBackgroundColor"]
       95 GETIMPORT                        R23 K30 [Color3.fromRGB]
       97 LOADN                            R24 243
       98 LOADN                            R25 243
       99 LOADN                            R26 243
      100 CALL                             R23 3 1
      101 SETTABLE                         R23 R21 R22
      102 GETTABLEKS                       R22 R7 K34 ["TrackButtonColor"]
      104 GETIMPORT                        R23 K30 [Color3.fromRGB]
      106 LOADN                            R24 136
      107 LOADN                            R25 136
      108 LOADN                            R26 136
      109 CALL                             R23 3 1
      110 SETTABLE                         R23 R21 R22
      111 GETTABLEKS                       R22 R7 K35 ["TrackHoveredButtonColor"]
      113 GETTABLEKS                       R23 R8 K36 ["Blue"]
      115 SETTABLE                         R23 R21 R22
      116 GETTABLEKS                       R22 R7 K37 ["TrackAddButtonColor"]
      118 GETTABLEKS                       R23 R8 K38 ["Gray_Light"]
      120 SETTABLE                         R23 R21 R22
      121 GETTABLEKS                       R22 R7 K39 ["TrackHoveredAddButtonColor"]
      123 GETTABLEKS                       R23 R8 K36 ["Blue"]
      125 SETTABLE                         R23 R21 R22
      126 GETTABLEKS                       R22 R7 K40 ["TrackPlusIconColor"]
      128 GETIMPORT                        R23 K30 [Color3.fromRGB]
      130 LOADN                            R24 82
      131 LOADN                            R25 82
      132 LOADN                            R26 82
      133 CALL                             R23 3 1
      134 SETTABLE                         R23 R21 R22
      135 GETTABLEKS                       R22 R7 K41 ["TimelineDimmedColor"]
      137 GETTABLEKS                       R23 R8 K38 ["Gray_Light"]
      139 SETTABLE                         R23 R21 R22
      140 GETTABLEKS                       R22 R7 K42 ["TimelineBackgroundColor"]
      142 GETIMPORT                        R23 K30 [Color3.fromRGB]
      144 LOADN                            R24 243
      145 LOADN                            R25 243
      146 LOADN                            R26 243
      147 CALL                             R23 3 1
      148 SETTABLE                         R23 R21 R22
      149 GETTABLEKS                       R22 R7 K43 ["KeyframePrimaryClusterColor"]
      151 GETIMPORT                        R23 K30 [Color3.fromRGB]
      153 LOADN                            R24 136
      154 LOADN                            R25 136
      155 LOADN                            R26 136
      156 CALL                             R23 3 1
      157 SETTABLE                         R23 R21 R22
      158 GETTABLEKS                       R22 R7 K44 ["EventMarkerImageColor"]
      160 GETIMPORT                        R23 K30 [Color3.fromRGB]
      162 LOADN                            R24 184
      163 LOADN                            R25 184
      164 LOADN                            R26 184
      165 CALL                             R23 3 1
      166 SETTABLE                         R23 R21 R22
      167 GETTABLEKS                       R22 R7 K45 ["EventMarkerBorderColor"]
      169 GETIMPORT                        R23 K30 [Color3.fromRGB]
      171 LOADN                            R24 136
      172 LOADN                            R25 136
      173 LOADN                            R26 136
      174 CALL                             R23 3 1
      175 SETTABLE                         R23 R21 R22
      176 GETTABLEKS                       R22 R7 K46 ["ScrollBarControl"]
      178 GETTABLEKS                       R23 R8 K47 ["White"]
      180 SETTABLE                         R23 R21 R22
      181 GETTABLEKS                       R22 R7 K48 ["ScrollBarHover"]
      183 GETIMPORT                        R23 K30 [Color3.fromRGB]
      185 LOADN                            R24 231
      186 LOADN                            R25 240
      187 LOADN                            R26 250
      188 CALL                             R23 3 1
      189 SETTABLE                         R23 R21 R22
      190 GETTABLEKS                       R22 R7 K49 ["ScrollBarPressed"]
      192 GETIMPORT                        R23 K30 [Color3.fromRGB]
      194 LOADN                            R24 224
      195 LOADN                            R25 224
      196 LOADN                            R26 224
      197 CALL                             R23 3 1
      198 SETTABLE                         R23 R21 R22
      199 GETTABLEKS                       R22 R7 K50 ["StartScreenDarkTextColor"]
      201 GETTABLEKS                       R23 R8 K47 ["White"]
      203 SETTABLE                         R23 R21 R22
      204 GETTABLEKS                       R22 R7 K51 ["IKHeaderColor"]
      206 GETIMPORT                        R23 K30 [Color3.fromRGB]
      208 LOADN                            R24 243
      209 LOADN                            R25 243
      210 LOADN                            R26 243
      211 CALL                             R23 3 1
      212 SETTABLE                         R23 R21 R22
      213 GETTABLEKS                       R22 R7 K52 ["IKHeaderBorder"]
      215 GETIMPORT                        R23 K30 [Color3.fromRGB]
      217 LOADN                            R24 243
      218 LOADN                            R25 243
      219 LOADN                            R26 243
      220 CALL                             R23 3 1
      221 SETTABLE                         R23 R21 R22
      222 GETTABLEKS                       R22 R7 K53 ["KeyframePrimaryBackgroundColor"]
      224 GETTABLEKS                       R23 R8 K47 ["White"]
      226 SETTABLE                         R23 R21 R22
      227 GETTABLEKS                       R22 R7 K54 ["KeyframePrimaryBackgroundColorSelected"]
      229 GETTABLEKS                       R23 R8 K47 ["White"]
      231 SETTABLE                         R23 R21 R22
      232 GETTABLEKS                       R22 R7 K55 ["KeyframeErrorBackgroundColor"]
      234 GETIMPORT                        R23 K30 [Color3.fromRGB]
      236 LOADN                            R24 255
      237 LOADN                            R25 161
      238 LOADN                            R26 161
      239 CALL                             R23 3 1
      240 SETTABLE                         R23 R21 R22
      241 GETTABLEKS                       R22 R7 K56 ["KeyframeErrorBorderColor"]
      243 GETIMPORT                        R23 K30 [Color3.fromRGB]
      245 LOADN                            R24 168
      246 LOADN                            R25 132
      247 LOADN                            R26 132
      248 CALL                             R23 3 1
      249 SETTABLE                         R23 R21 R22
      250 GETTABLEKS                       R22 R7 K57 ["KeyframeErrorBackgroundColorSelected"]
      252 GETIMPORT                        R23 K30 [Color3.fromRGB]
      254 LOADN                            R24 255
      255 LOADN                            R25 161
      256 LOADN                            R26 161
      257 CALL                             R23 3 1
      258 SETTABLE                         R23 R21 R22
      259 GETTABLEKS                       R22 R7 K58 ["KeyframeErrorBorderColorSelected"]
      261 GETTABLEKS                       R23 R8 K59 ["Red"]
      263 SETTABLE                         R23 R21 R22
      264 GETTABLEKS                       R22 R7 K60 ["KeyframePrimaryErrorBackgroundColor"]
      266 GETIMPORT                        R23 K30 [Color3.fromRGB]
      268 LOADN                            R24 255
      269 LOADN                            R25 161
      270 LOADN                            R26 161
      271 CALL                             R23 3 1
      272 SETTABLE                         R23 R21 R22
      273 GETTABLEKS                       R22 R7 K61 ["KeyframePrimaryErrorBorderColor"]
      275 GETIMPORT                        R23 K30 [Color3.fromRGB]
      277 LOADN                            R24 168
      278 LOADN                            R25 132
      279 LOADN                            R26 132
      280 CALL                             R23 3 1
      281 SETTABLE                         R23 R21 R22
      282 GETTABLEKS                       R22 R7 K62 ["KeyframePrimaryErrorBackgroundColorSelected"]
      284 GETIMPORT                        R23 K30 [Color3.fromRGB]
      286 LOADN                            R24 255
      287 LOADN                            R25 161
      288 LOADN                            R26 161
      289 CALL                             R23 3 1
      290 SETTABLE                         R23 R21 R22
      291 GETTABLEKS                       R22 R7 K63 ["KeyframePrimaryErrorBorderColorSelected"]
      293 GETTABLEKS                       R23 R8 K59 ["Red"]
      295 SETTABLE                         R23 R21 R22
      296 GETTABLEKS                       R22 R7 K64 ["CurvePositionX"]
      298 GETIMPORT                        R23 K30 [Color3.fromRGB]
      300 LOADN                            R24 255
      301 LOADN                            R25 0
      302 LOADN                            R26 0
      303 CALL                             R23 3 1
      304 SETTABLE                         R23 R21 R22
      305 GETTABLEKS                       R22 R7 K65 ["CurvePositionY"]
      307 GETIMPORT                        R23 K30 [Color3.fromRGB]
      309 LOADN                            R24 3
      310 LOADN                            R25 201
      311 LOADN                            R26 3
      312 CALL                             R23 3 1
      313 SETTABLE                         R23 R21 R22
      314 GETTABLEKS                       R22 R7 K66 ["CurvePositionZ"]
      316 GETIMPORT                        R23 K30 [Color3.fromRGB]
      318 LOADN                            R24 0
      319 LOADN                            R25 0
      320 LOADN                            R26 255
      321 CALL                             R23 3 1
      322 SETTABLE                         R23 R21 R22
      323 GETTABLEKS                       R22 R7 K67 ["CurveRotationX"]
      325 GETIMPORT                        R23 K30 [Color3.fromRGB]
      327 LOADN                            R24 47
      328 LOADN                            R25 128
      329 LOADN                            R26 123
      330 CALL                             R23 3 1
      331 SETTABLE                         R23 R21 R22
      332 GETTABLEKS                       R22 R7 K68 ["CurveRotationY"]
      334 GETIMPORT                        R23 K30 [Color3.fromRGB]
      336 LOADN                            R24 255
      337 LOADN                            R25 0
      338 LOADN                            R26 255
      339 CALL                             R23 3 1
      340 SETTABLE                         R23 R21 R22
      341 GETTABLEKS                       R22 R7 K69 ["CurveRotationZ"]
      343 GETIMPORT                        R23 K30 [Color3.fromRGB]
      345 LOADN                            R24 255
      346 LOADN                            R25 165
      347 LOADN                            R26 0
      348 CALL                             R23 3 1
      349 SETTABLE                         R23 R21 R22
      350 GETTABLEKS                       R22 R7 K70 ["CurveEditorButton"]
      352 LOADK                            R23 K71 ["rbxasset://textures/AnimationEditor/Button_Curve_Lightmode.png"]
      353 SETTABLE                         R23 R21 R22
      354 GETTABLEKS                       R22 R7 K72 ["DopeSheetButton"]
      356 LOADK                            R23 K73 ["rbxasset://textures/AnimationEditor/Button_Dopesheet_Lightmode.png"]
      357 SETTABLE                         R23 R21 R22
      358 GETTABLEKS                       R22 R7 K74 ["StopRecordingButtonImage"]
      360 LOADK                            R23 K75 ["rbxasset://textures/AnimationEditor/FaceCaptureUI/StopRecordButton_lightTheme.png"]
      361 SETTABLE                         R23 R21 R22
      362 GETTABLEKS                       R22 R7 K76 ["FaceCaptureDefaultButtonIconColor"]
      364 GETIMPORT                        R23 K30 [Color3.fromRGB]
      366 LOADN                            R24 82
      367 LOADN                            R25 82
      368 LOADN                            R26 82
      369 CALL                             R23 3 1
      370 SETTABLE                         R23 R21 R22
      371 GETTABLEKS                       R22 R7 K77 ["FaceSliderKnob"]
      373 GETTABLEKS                       R23 R8 K36 ["Blue"]
      375 SETTABLE                         R23 R21 R22
      376 CALL                             R19 2 1
      377 GETTABLEKS                       R20 R1 K26 ["Dictionary"]
      379 GETTABLEKS                       R20 R20 K25 ["join"]
      381 MOVE                             R21 R14
      382 NEWTABLE                         R22 64 0
      384 GETTABLEKS                       R23 R7 K27 ["DialogButtonTextDisabled"]
      386 GETIMPORT                        R24 K30 [Color3.fromRGB]
      388 LOADN                            R25 92
      389 LOADN                            R26 92
      390 LOADN                            R27 92
      391 CALL                             R24 3 1
      392 SETTABLE                         R24 R22 R23
      393 GETTABLEKS                       R23 R7 K31 ["TrackShadedBackgroundColor"]
      395 GETIMPORT                        R24 K30 [Color3.fromRGB]
      397 LOADN                            R25 54
      398 LOADN                            R26 54
      399 LOADN                            R27 54
      400 CALL                             R24 3 1
      401 SETTABLE                         R24 R22 R23
      402 GETTABLEKS                       R23 R7 K32 ["TrackTitleBackgroundColor"]
      404 GETIMPORT                        R24 K30 [Color3.fromRGB]
      406 LOADN                            R25 54
      407 LOADN                            R26 54
      408 LOADN                            R27 54
      409 CALL                             R24 3 1
      410 SETTABLE                         R24 R22 R23
      411 GETTABLEKS                       R23 R7 K33 ["TrackPrimaryBackgroundColor"]
      413 GETIMPORT                        R24 K30 [Color3.fromRGB]
      415 LOADN                            R25 37
      416 LOADN                            R26 37
      417 LOADN                            R27 37
      418 CALL                             R24 3 1
      419 SETTABLE                         R24 R22 R23
      420 GETTABLEKS                       R23 R7 K34 ["TrackButtonColor"]
      422 GETTABLEKS                       R24 R8 K38 ["Gray_Light"]
      424 SETTABLE                         R24 R22 R23
      425 GETTABLEKS                       R23 R7 K35 ["TrackHoveredButtonColor"]
      427 GETTABLEKS                       R24 R8 K47 ["White"]
      429 SETTABLE                         R24 R22 R23
      430 GETTABLEKS                       R23 R7 K37 ["TrackAddButtonColor"]
      432 GETTABLEKS                       R24 R8 K78 ["Gray"]
      434 SETTABLE                         R24 R22 R23
      435 GETTABLEKS                       R23 R7 K39 ["TrackHoveredAddButtonColor"]
      437 GETTABLEKS                       R24 R8 K79 ["lighter"]
      439 GETTABLEKS                       R25 R8 K78 ["Gray"]
      441 LOADK                            R26 K80 [0.26]
      442 CALL                             R24 2 1
      443 SETTABLE                         R24 R22 R23
      444 GETTABLEKS                       R23 R7 K40 ["TrackPlusIconColor"]
      446 GETTABLEKS                       R24 R8 K38 ["Gray_Light"]
      448 SETTABLE                         R24 R22 R23
      449 GETTABLEKS                       R23 R7 K41 ["TimelineDimmedColor"]
      451 GETIMPORT                        R24 K30 [Color3.fromRGB]
      453 LOADN                            R25 102
      454 LOADN                            R26 102
      455 LOADN                            R27 102
      456 CALL                             R24 3 1
      457 SETTABLE                         R24 R22 R23
      458 GETTABLEKS                       R23 R7 K42 ["TimelineBackgroundColor"]
      460 GETIMPORT                        R24 K30 [Color3.fromRGB]
      462 LOADN                            R25 56
      463 LOADN                            R26 56
      464 LOADN                            R27 56
      465 CALL                             R24 3 1
      466 SETTABLE                         R24 R22 R23
      467 GETTABLEKS                       R23 R7 K43 ["KeyframePrimaryClusterColor"]
      469 GETIMPORT                        R24 K30 [Color3.fromRGB]
      471 LOADN                            R25 170
      472 LOADN                            R26 170
      473 LOADN                            R27 170
      474 CALL                             R24 3 1
      475 SETTABLE                         R24 R22 R23
      476 GETTABLEKS                       R23 R7 K44 ["EventMarkerImageColor"]
      478 GETTABLEKS                       R24 R8 K38 ["Gray_Light"]
      480 SETTABLE                         R24 R22 R23
      481 GETTABLEKS                       R23 R7 K45 ["EventMarkerBorderColor"]
      483 GETTABLEKS                       R24 R8 K47 ["White"]
      485 SETTABLE                         R24 R22 R23
      486 GETTABLEKS                       R23 R7 K46 ["ScrollBarControl"]
      488 GETIMPORT                        R24 K30 [Color3.fromRGB]
      490 LOADN                            R25 64
      491 LOADN                            R26 64
      492 LOADN                            R27 64
      493 CALL                             R24 3 1
      494 SETTABLE                         R24 R22 R23
      495 GETTABLEKS                       R23 R7 K48 ["ScrollBarHover"]
      497 GETIMPORT                        R24 K30 [Color3.fromRGB]
      499 LOADN                            R25 80
      500 LOADN                            R26 80
      501 LOADN                            R27 80
      502 CALL                             R24 3 1
      503 SETTABLE                         R24 R22 R23
      504 GETTABLEKS                       R23 R7 K49 ["ScrollBarPressed"]
      506 GETIMPORT                        R24 K30 [Color3.fromRGB]
      508 LOADN                            R25 80
      509 LOADN                            R26 80
      510 LOADN                            R27 80
      511 CALL                             R24 3 1
      512 SETTABLE                         R24 R22 R23
      513 GETTABLEKS                       R23 R7 K50 ["StartScreenDarkTextColor"]
      515 GETTABLEKS                       R24 R8 K38 ["Gray_Light"]
      517 SETTABLE                         R24 R22 R23
      518 GETTABLEKS                       R23 R7 K51 ["IKHeaderColor"]
      520 GETTABLEKS                       R24 R8 K81 ["Slate"]
      522 SETTABLE                         R24 R22 R23
      523 GETTABLEKS                       R23 R7 K52 ["IKHeaderBorder"]
      525 GETIMPORT                        R24 K30 [Color3.fromRGB]
      527 LOADN                            R25 26
      528 LOADN                            R26 26
      529 LOADN                            R27 26
      530 CALL                             R24 3 1
      531 SETTABLE                         R24 R22 R23
      532 GETTABLEKS                       R23 R7 K53 ["KeyframePrimaryBackgroundColor"]
      534 GETTABLEKS                       R24 R8 K38 ["Gray_Light"]
      536 SETTABLE                         R24 R22 R23
      537 GETTABLEKS                       R23 R7 K54 ["KeyframePrimaryBackgroundColorSelected"]
      539 GETTABLEKS                       R24 R8 K38 ["Gray_Light"]
      541 SETTABLE                         R24 R22 R23
      542 GETTABLEKS                       R23 R7 K55 ["KeyframeErrorBackgroundColor"]
      544 GETTABLEKS                       R24 R8 K79 ["lighter"]
      546 GETTABLEKS                       R25 R8 K82 ["Black"]
      548 LOADK                            R26 K83 [0.4]
      549 CALL                             R24 2 1
      550 SETTABLE                         R24 R22 R23
      551 GETTABLEKS                       R23 R7 K56 ["KeyframeErrorBorderColor"]
      553 GETIMPORT                        R24 K30 [Color3.fromRGB]
      555 LOADN                            R25 255
      556 LOADN                            R26 68
      557 LOADN                            R27 68
      558 CALL                             R24 3 1
      559 SETTABLE                         R24 R22 R23
      560 GETTABLEKS                       R23 R7 K57 ["KeyframeErrorBackgroundColorSelected"]
      562 GETIMPORT                        R24 K30 [Color3.fromRGB]
      564 LOADN                            R25 170
      565 LOADN                            R26 170
      566 LOADN                            R27 170
      567 CALL                             R24 3 1
      568 SETTABLE                         R24 R22 R23
      569 GETTABLEKS                       R23 R7 K58 ["KeyframeErrorBorderColorSelected"]
      571 GETIMPORT                        R24 K30 [Color3.fromRGB]
      573 LOADN                            R25 255
      574 LOADN                            R26 68
      575 LOADN                            R27 68
      576 CALL                             R24 3 1
      577 SETTABLE                         R24 R22 R23
      578 GETTABLEKS                       R23 R7 K60 ["KeyframePrimaryErrorBackgroundColor"]
      580 GETTABLEKS                       R24 R8 K38 ["Gray_Light"]
      582 SETTABLE                         R24 R22 R23
      583 GETTABLEKS                       R23 R7 K61 ["KeyframePrimaryErrorBorderColor"]
      585 GETIMPORT                        R24 K30 [Color3.fromRGB]
      587 LOADN                            R25 255
      588 LOADN                            R26 68
      589 LOADN                            R27 68
      590 CALL                             R24 3 1
      591 SETTABLE                         R24 R22 R23
      592 GETTABLEKS                       R23 R7 K62 ["KeyframePrimaryErrorBackgroundColorSelected"]
      594 GETTABLEKS                       R24 R8 K38 ["Gray_Light"]
      596 SETTABLE                         R24 R22 R23
      597 GETTABLEKS                       R23 R7 K63 ["KeyframePrimaryErrorBorderColorSelected"]
      599 GETIMPORT                        R24 K30 [Color3.fromRGB]
      601 LOADN                            R25 255
      602 LOADN                            R26 68
      603 LOADN                            R27 68
      604 CALL                             R24 3 1
      605 SETTABLE                         R24 R22 R23
      606 GETTABLEKS                       R23 R7 K64 ["CurvePositionX"]
      608 GETIMPORT                        R24 K30 [Color3.fromRGB]
      610 LOADN                            R25 255
      611 LOADN                            R26 0
      612 LOADN                            R27 0
      613 CALL                             R24 3 1
      614 SETTABLE                         R24 R22 R23
      615 GETTABLEKS                       R23 R7 K65 ["CurvePositionY"]
      617 GETIMPORT                        R24 K30 [Color3.fromRGB]
      619 LOADN                            R25 3
      620 LOADN                            R26 201
      621 LOADN                            R27 3
      622 CALL                             R24 3 1
      623 SETTABLE                         R24 R22 R23
      624 GETTABLEKS                       R23 R7 K66 ["CurvePositionZ"]
      626 GETIMPORT                        R24 K30 [Color3.fromRGB]
      628 LOADN                            R25 0
      629 LOADN                            R26 0
      630 LOADN                            R27 255
      631 CALL                             R24 3 1
      632 SETTABLE                         R24 R22 R23
      633 GETTABLEKS                       R23 R7 K67 ["CurveRotationX"]
      635 GETIMPORT                        R24 K30 [Color3.fromRGB]
      637 LOADN                            R25 47
      638 LOADN                            R26 128
      639 LOADN                            R27 123
      640 CALL                             R24 3 1
      641 SETTABLE                         R24 R22 R23
      642 GETTABLEKS                       R23 R7 K68 ["CurveRotationY"]
      644 GETIMPORT                        R24 K30 [Color3.fromRGB]
      646 LOADN                            R25 255
      647 LOADN                            R26 0
      648 LOADN                            R27 255
      649 CALL                             R24 3 1
      650 SETTABLE                         R24 R22 R23
      651 GETTABLEKS                       R23 R7 K69 ["CurveRotationZ"]
      653 GETIMPORT                        R24 K30 [Color3.fromRGB]
      655 LOADN                            R25 255
      656 LOADN                            R26 165
      657 LOADN                            R27 0
      658 CALL                             R24 3 1
      659 SETTABLE                         R24 R22 R23
      660 GETTABLEKS                       R23 R7 K70 ["CurveEditorButton"]
      662 LOADK                            R24 K84 ["rbxasset://textures/AnimationEditor/Button_Curve_Darkmode.png"]
      663 SETTABLE                         R24 R22 R23
      664 GETTABLEKS                       R23 R7 K72 ["DopeSheetButton"]
      666 LOADK                            R24 K85 ["rbxasset://textures/AnimationEditor/Button_Dopesheet_Darkmode.png"]
      667 SETTABLE                         R24 R22 R23
      668 GETTABLEKS                       R23 R7 K74 ["StopRecordingButtonImage"]
      670 LOADK                            R24 K86 ["rbxasset://textures/AnimationEditor/FaceCaptureUI/StopRecordButton.png"]
      671 SETTABLE                         R24 R22 R23
      672 GETTABLEKS                       R23 R7 K76 ["FaceCaptureDefaultButtonIconColor"]
      674 GETIMPORT                        R24 K30 [Color3.fromRGB]
      676 LOADN                            R25 255
      677 LOADN                            R26 255
      678 LOADN                            R27 255
      679 CALL                             R24 3 1
      680 SETTABLE                         R24 R22 R23
      681 GETTABLEKS                       R23 R7 K77 ["FaceSliderKnob"]
      683 GETTABLEKS                       R24 R8 K47 ["White"]
      685 SETTABLE                         R24 R22 R23
      686 CALL                             R20 2 1
      687 DUPTABLE                         R21 K113 [{["autokeyOn"] = "", ["autokeyOff"] = "", ["skipBackward"] = "rbxasset://textures/AnimationEditor/button_control_previous.png", ["skipForward"] = "rbxasset://textures/AnimationEditor/button_control_next.png", ["play"] = "rbxasset://textures/AnimationEditor/button_control_play.png", ["pause"] = "rbxasset://textures/AnimationEditor/button_pause_white@2x.png", ["loop"] = "rbxasset://textures/AnimationEditor/button_loop.png", ["reverse"] = "rbxasset://textures/AnimationEditor/button_control_reverseplay.png", ["goToFirstFrame"] = "rbxasset://textures/AnimationEditor/button_control_firstframe.png", ["goToLastFrame"] = "rbxasset://textures/AnimationEditor/button_control_lastframe.png", ["selectClipDropdownIcon"] = "rbxasset://textures/AnimationEditor/btn_expand.png", ["iconColor"], ["iconHighlightColor"], ["timeInputBackground"], ["borderColor"], ["inputBorderColor"]}]
      688 GETTABLEKS                       R22 R7 K114 ["MainText"]
      690 SETTABLEKS                       R22 R21 K108 ["iconColor"]
      692 GETTABLEKS                       R22 R7 K115 ["DialogMainButtonText"]
      694 SETTABLEKS                       R22 R21 K109 ["iconHighlightColor"]
      696 GETTABLEKS                       R22 R7 K116 ["InputFieldBackground"]
      698 SETTABLEKS                       R22 R21 K110 ["timeInputBackground"]
      700 GETTABLEKS                       R22 R7 K117 ["Border"]
      702 SETTABLEKS                       R22 R21 K111 ["borderColor"]
      704 GETTABLEKS                       R22 R7 K118 ["InputFieldBorder"]
      706 SETTABLEKS                       R22 R21 K112 ["inputBorderColor"]
      708 DUPTABLE                         R22 K126 [{["itemColor"], ["hoveredItemColor"], ["textColor"], ["itemHeight"] = 22, ["textSize"] = 15}]
      709 GETTABLEKS                       R23 R7 K127 ["Item"]
      711 SETTABLEKS                       R23 R22 K119 ["itemColor"]
      713 GETTABLEKS                       R23 R7 K128 ["ItemHovered"]
      715 SETTABLEKS                       R23 R22 K120 ["hoveredItemColor"]
      717 GETTABLEKS                       R23 R7 K114 ["MainText"]
      719 SETTABLEKS                       R23 R22 K121 ["textColor"]
      721 DUPTABLE                         R23 K155 [{["backgroundColor"], ["shadedBackgroundColor"], ["titleBackgroundColor"], ["selectedBackgroundColor"], ["primaryBackgroundColor"], ["textColor"], ["primaryTextColor"], ["selectedTextColor"], ["textSize"] = 15, ["arrow"], ["contextMenu"] = "rbxasset://textures/AnimationEditor/icon_showmore.png", ["addButtonBackground"] = "rbxasset://textures/AnimationEditor/Circle.png", ["addEventBackground"] = "rbxasset://textures/AnimationEditor/addEvent_inner.png", ["addEventBorder"] = "rbxasset://textures/AnimationEditor/addEvent_border.png", ["plusIcon"] = "rbxasset://textures/AnimationEditor/icon_add.png", ["errorImage"] = "rbxasset://textures/AnimationEditor/icon_error.png", ["buttonColor"], ["hoveredButtonColor"], ["addButtonColor"], ["hoveredAddButtonColor"], ["plusIconColor"], ["hoveredPlusIconColor"]}]
      722 GETTABLEKS                       R24 R7 K156 ["MainBackground"]
      724 SETTABLEKS                       R24 R23 K129 ["backgroundColor"]
      726 GETTABLEKS                       R24 R7 K31 ["TrackShadedBackgroundColor"]
      728 SETTABLEKS                       R24 R23 K130 ["shadedBackgroundColor"]
      730 GETTABLEKS                       R24 R7 K32 ["TrackTitleBackgroundColor"]
      732 SETTABLEKS                       R24 R23 K131 ["titleBackgroundColor"]
      734 GETTABLEKS                       R24 R7 K157 ["ItemSelected"]
      736 SETTABLEKS                       R24 R23 K132 ["selectedBackgroundColor"]
      738 GETTABLEKS                       R24 R7 K33 ["TrackPrimaryBackgroundColor"]
      740 SETTABLEKS                       R24 R23 K133 ["primaryBackgroundColor"]
      742 GETTABLEKS                       R24 R7 K114 ["MainText"]
      744 SETTABLEKS                       R24 R23 K121 ["textColor"]
      746 GETTABLEKS                       R24 R7 K158 ["BrightText"]
      748 SETTABLEKS                       R24 R23 K134 ["primaryTextColor"]
      750 GETTABLEKS                       R24 R7 K159 ["MainTextSelected"]
      752 SETTABLEKS                       R24 R23 K135 ["selectedTextColor"]
      754 DUPTABLE                         R24 K164 [{["collapsed"] = "rbxasset://textures/StudioToolbox/ArrowCollapsed.png", ["expanded"] = "rbxasset://textures/StudioToolbox/ArrowExpanded.png"}]
      755 SETTABLEKS                       R24 R23 K136 ["arrow"]
      757 GETTABLEKS                       R24 R7 K34 ["TrackButtonColor"]
      759 SETTABLEKS                       R24 R23 K149 ["buttonColor"]
      761 GETTABLEKS                       R24 R7 K35 ["TrackHoveredButtonColor"]
      763 SETTABLEKS                       R24 R23 K150 ["hoveredButtonColor"]
      765 GETTABLEKS                       R24 R7 K37 ["TrackAddButtonColor"]
      767 SETTABLEKS                       R24 R23 K151 ["addButtonColor"]
      769 GETTABLEKS                       R24 R7 K39 ["TrackHoveredAddButtonColor"]
      771 SETTABLEKS                       R24 R23 K152 ["hoveredAddButtonColor"]
      773 GETTABLEKS                       R24 R7 K40 ["TrackPlusIconColor"]
      775 SETTABLEKS                       R24 R23 K153 ["plusIconColor"]
      777 GETTABLEKS                       R24 R7 K115 ["DialogMainButtonText"]
      779 SETTABLEKS                       R24 R23 K154 ["hoveredPlusIconColor"]
      781 DUPTABLE                         R24 K166 [{["mainColor"], ["textColor"], ["textSize"] = 15}]
      782 GETTABLEKS                       R25 R7 K167 ["DialogMainButton"]
      784 SETTABLEKS                       R25 R24 K165 ["mainColor"]
      786 GETTABLEKS                       R25 R7 K115 ["DialogMainButtonText"]
      788 SETTABLEKS                       R25 R24 K121 ["textColor"]
      790 DUPTABLE                         R25 K172 [{["textSize"] = 16, ["textColor"], ["backgroundColor"], ["errorBorder"], ["focusedBorder"], ["defaultBorder"]}]
      791 GETTABLEKS                       R26 R7 K114 ["MainText"]
      793 SETTABLEKS                       R26 R25 K121 ["textColor"]
      795 GETTABLEKS                       R26 R7 K116 ["InputFieldBackground"]
      797 SETTABLEKS                       R26 R25 K129 ["backgroundColor"]
      799 GETTABLEKS                       R26 R7 K173 ["ErrorText"]
      801 SETTABLEKS                       R26 R25 K169 ["errorBorder"]
      803 GETTABLEKS                       R26 R7 K167 ["DialogMainButton"]
      805 SETTABLEKS                       R26 R25 K170 ["focusedBorder"]
      807 GETTABLEKS                       R26 R7 K117 ["Border"]
      809 SETTABLEKS                       R26 R25 K171 ["defaultBorder"]
      811 DUPTABLE                         R26 K177 [{["image"] = "rbxasset://textures/AnimationEditor/btn_manage.png", ["imageColor"]}]
      812 GETTABLEKS                       R27 R7 K114 ["MainText"]
      814 SETTABLEKS                       R27 R26 K176 ["imageColor"]
      816 DUPTABLE                         R27 K180 [{"clusterColor", "primaryClusterColor"}]
      817 GETTABLEKS                       R28 R7 K27 ["DialogButtonTextDisabled"]
      819 SETTABLEKS                       R28 R27 K178 ["clusterColor"]
      821 GETTABLEKS                       R28 R7 K43 ["KeyframePrimaryClusterColor"]
      823 SETTABLEKS                       R28 R27 K179 ["primaryClusterColor"]
      825 DUPTABLE                         R28 K188 [{["backgroundColor"], ["titleColor"], ["font"], ["textSize"] = 8, ["backgroundImage"] = "rbxasset://textures/GameSettings/UncheckedBox.png", ["selectedImage"] = "rbxasset://textures/GameSettings/CheckedBoxLight.png"}]
      826 GETIMPORT                        R29 K30 [Color3.fromRGB]
      828 LOADN                            R30 182
      829 LOADN                            R31 182
      830 LOADN                            R32 182
      831 CALL                             R29 3 1
      832 SETTABLEKS                       R29 R28 K129 ["backgroundColor"]
      834 GETTABLEKS                       R29 R7 K114 ["MainText"]
      836 SETTABLEKS                       R29 R28 K181 ["titleColor"]
      838 GETIMPORT                        R29 K192 [Enum.Font.Legacy]
      840 SETTABLEKS                       R29 R28 K182 ["font"]
      842 GETIMPORT                        R29 K195 [Rect.new]
      844 LOADN                            R30 3
      845 LOADN                            R31 0
      846 LOADN                            R32 4
      847 LOADN                            R33 6
      848 CALL                             R29 4 1
      849 GETTABLEKS                       R30 R7 K77 ["FaceSliderKnob"]
      851 NEWTABLE                         R31 8 0
      853 GETIMPORT                        R32 K197 [Vector2.new]
      855 LOADK                            R33 K198 [0.5]
      856 LOADK                            R34 K198 [0.5]
      857 CALL                             R32 2 1
      858 SETTABLEKS                       R32 R31 K199 ["AnchorPoint"]
      860 SETTABLEKS                       R30 R31 K200 ["Color"]
      862 GETTABLEKS                       R32 R7 K201 ["SliderKnobImage"]
      864 SETTABLEKS                       R32 R31 K19 ["Image"]
      866 GETIMPORT                        R32 K204 [UDim2.fromOffset]
      868 LOADK                            R33 K205 [6.5]
      869 LOADK                            R34 K205 [6.5]
      870 CALL                             R32 2 1
      871 SETTABLEKS                       R32 R31 K206 ["Size"]
      873 GETTABLEKS                       R32 R4 K207 ["Disabled"]
      875 DUPTABLE                         R33 K208 [{"Color"}]
      876 GETTABLEKS                       R34 R7 K209 ["Button"]
      878 SETTABLEKS                       R34 R33 K200 ["Color"]
      880 SETTABLE                         R33 R31 R32
      881 NEWTABLE                         R32 8 0
      883 GETIMPORT                        R33 K197 [Vector2.new]
      885 LOADK                            R34 K198 [0.5]
      886 LOADK                            R35 K198 [0.5]
      887 CALL                             R33 2 1
      888 SETTABLEKS                       R33 R32 K199 ["AnchorPoint"]
      890 SETTABLEKS                       R30 R32 K200 ["Color"]
      892 GETTABLEKS                       R33 R7 K201 ["SliderKnobImage"]
      894 SETTABLEKS                       R33 R32 K19 ["Image"]
      896 GETIMPORT                        R33 K204 [UDim2.fromOffset]
      898 LOADN                            R34 9
      899 LOADN                            R35 9
      900 CALL                             R33 2 1
      901 SETTABLEKS                       R33 R32 K206 ["Size"]
      903 GETTABLEKS                       R33 R4 K207 ["Disabled"]
      905 DUPTABLE                         R34 K208 [{"Color"}]
      906 GETTABLEKS                       R35 R7 K209 ["Button"]
      908 SETTABLEKS                       R35 R34 K200 ["Color"]
      910 SETTABLE                         R34 R32 R33
      911 DUPTABLE                         R33 K221 [{"KnobSize", "Background", "BackgroundStyle", "Foreground", "ForegroundStyle", "LowerKnobBackground", "LowerKnobBackgroundStyle", "UpperKnobBackground", "UpperKnobBackgroundStyle", "BackgroundStyleHorizontal", "BackgroundStyleVertical"}]
      912 GETIMPORT                        R34 K197 [Vector2.new]
      914 LOADN                            R35 18
      915 LOADN                            R36 18
      916 CALL                             R34 2 1
      917 SETTABLEKS                       R34 R33 K210 ["KnobSize"]
      919 SETTABLEKS                       R12 R33 K211 ["Background"]
      921 DUPTABLE                         R34 K222 [{"Background", "Size"}]
      922 GETIMPORT                        R35 K30 [Color3.fromRGB]
      924 LOADN                            R36 87
      925 LOADN                            R37 87
      926 LOADN                            R38 87
      927 CALL                             R35 3 1
      928 SETTABLEKS                       R35 R34 K211 ["Background"]
      930 GETIMPORT                        R35 K223 [UDim2.new]
      932 LOADN                            R36 1
      933 LOADN                            R37 0
      934 LOADN                            R38 0
      935 LOADN                            R39 1
      936 CALL                             R35 4 1
      937 SETTABLEKS                       R35 R34 K206 ["Size"]
      939 SETTABLEKS                       R34 R33 K212 ["BackgroundStyle"]
      941 SETTABLEKS                       R12 R33 K213 ["Foreground"]
      943 NEWTABLE                         R34 4 0
      945 GETTABLEKS                       R35 R7 K167 ["DialogMainButton"]
      947 SETTABLEKS                       R35 R34 K211 ["Background"]
      949 GETIMPORT                        R35 K223 [UDim2.new]
      951 LOADN                            R36 1
      952 LOADN                            R37 0
      953 LOADN                            R38 0
      954 LOADN                            R39 1
      955 CALL                             R35 4 1
      956 SETTABLEKS                       R35 R34 K206 ["Size"]
      958 GETTABLEKS                       R35 R4 K207 ["Disabled"]
      960 DUPTABLE                         R36 K224 [{"Background"}]
      961 GETTABLEKS                       R37 R7 K209 ["Button"]
      963 SETTABLEKS                       R37 R36 K211 ["Background"]
      965 SETTABLE                         R36 R34 R35
      966 SETTABLEKS                       R34 R33 K214 ["ForegroundStyle"]
      968 SETTABLEKS                       R12 R33 K215 ["LowerKnobBackground"]
      970 SETTABLEKS                       R31 R33 K216 ["LowerKnobBackgroundStyle"]
      972 SETTABLEKS                       R12 R33 K217 ["UpperKnobBackground"]
      974 SETTABLEKS                       R31 R33 K218 ["UpperKnobBackgroundStyle"]
      976 DUPTABLE                         R34 K222 [{"Background", "Size"}]
      977 GETIMPORT                        R35 K30 [Color3.fromRGB]
      979 LOADN                            R36 87
      980 LOADN                            R37 87
      981 LOADN                            R38 87
      982 CALL                             R35 3 1
      983 SETTABLEKS                       R35 R34 K211 ["Background"]
      985 GETIMPORT                        R35 K223 [UDim2.new]
      987 LOADN                            R36 1
      988 LOADN                            R37 0
      989 LOADN                            R38 0
      990 LOADN                            R39 1
      991 CALL                             R35 4 1
      992 SETTABLEKS                       R35 R34 K206 ["Size"]
      994 SETTABLEKS                       R34 R33 K219 ["BackgroundStyleHorizontal"]
      996 DUPTABLE                         R34 K222 [{"Background", "Size"}]
      997 GETIMPORT                        R35 K30 [Color3.fromRGB]
      999 LOADN                            R36 87
     1000 LOADN                            R37 87
     1001 LOADN                            R38 87
     1002 CALL                             R35 3 1
     1003 SETTABLEKS                       R35 R34 K211 ["Background"]
     1005 GETIMPORT                        R35 K223 [UDim2.new]
     1007 LOADN                            R36 1
     1008 LOADN                            R37 0
     1009 LOADN                            R38 0
     1010 LOADN                            R39 1
     1011 CALL                             R35 4 1
     1012 SETTABLEKS                       R35 R34 K206 ["Size"]
     1014 SETTABLEKS                       R34 R33 K220 ["BackgroundStyleVertical"]
     1016 DUPTABLE                         R34 K221 [{"KnobSize", "Background", "BackgroundStyle", "Foreground", "ForegroundStyle", "LowerKnobBackground", "LowerKnobBackgroundStyle", "UpperKnobBackground", "UpperKnobBackgroundStyle", "BackgroundStyleHorizontal", "BackgroundStyleVertical"}]
     1017 GETIMPORT                        R35 K197 [Vector2.new]
     1019 LOADN                            R36 18
     1020 LOADN                            R37 18
     1021 CALL                             R35 2 1
     1022 SETTABLEKS                       R35 R34 K210 ["KnobSize"]
     1024 SETTABLEKS                       R12 R34 K211 ["Background"]
     1026 DUPTABLE                         R35 K222 [{"Background", "Size"}]
     1027 GETIMPORT                        R36 K30 [Color3.fromRGB]
     1029 LOADN                            R37 87
     1030 LOADN                            R38 87
     1031 LOADN                            R39 87
     1032 CALL                             R36 3 1
     1033 SETTABLEKS                       R36 R35 K211 ["Background"]
     1035 GETIMPORT                        R36 K223 [UDim2.new]
     1037 LOADN                            R37 1
     1038 LOADN                            R38 0
     1039 LOADN                            R39 0
     1040 LOADN                            R40 1
     1041 CALL                             R36 4 1
     1042 SETTABLEKS                       R36 R35 K206 ["Size"]
     1044 SETTABLEKS                       R35 R34 K212 ["BackgroundStyle"]
     1046 SETTABLEKS                       R12 R34 K213 ["Foreground"]
     1048 NEWTABLE                         R35 4 0
     1050 GETTABLEKS                       R36 R7 K167 ["DialogMainButton"]
     1052 SETTABLEKS                       R36 R35 K211 ["Background"]
     1054 GETIMPORT                        R36 K223 [UDim2.new]
     1056 LOADN                            R37 1
     1057 LOADN                            R38 0
     1058 LOADN                            R39 0
     1059 LOADN                            R40 1
     1060 CALL                             R36 4 1
     1061 SETTABLEKS                       R36 R35 K206 ["Size"]
     1063 GETTABLEKS                       R36 R4 K207 ["Disabled"]
     1065 DUPTABLE                         R37 K224 [{"Background"}]
     1066 GETTABLEKS                       R38 R7 K209 ["Button"]
     1068 SETTABLEKS                       R38 R37 K211 ["Background"]
     1070 SETTABLE                         R37 R35 R36
     1071 SETTABLEKS                       R35 R34 K214 ["ForegroundStyle"]
     1073 SETTABLEKS                       R12 R34 K215 ["LowerKnobBackground"]
     1075 SETTABLEKS                       R32 R34 K216 ["LowerKnobBackgroundStyle"]
     1077 SETTABLEKS                       R12 R34 K217 ["UpperKnobBackground"]
     1079 SETTABLEKS                       R32 R34 K218 ["UpperKnobBackgroundStyle"]
     1081 DUPTABLE                         R35 K222 [{"Background", "Size"}]
     1082 GETIMPORT                        R36 K30 [Color3.fromRGB]
     1084 LOADN                            R37 87
     1085 LOADN                            R38 87
     1086 LOADN                            R39 87
     1087 CALL                             R36 3 1
     1088 SETTABLEKS                       R36 R35 K211 ["Background"]
     1090 GETIMPORT                        R36 K223 [UDim2.new]
     1092 LOADN                            R37 1
     1093 LOADN                            R38 0
     1094 LOADN                            R39 0
     1095 LOADN                            R40 1
     1096 CALL                             R36 4 1
     1097 SETTABLEKS                       R36 R35 K206 ["Size"]
     1099 SETTABLEKS                       R35 R34 K219 ["BackgroundStyleHorizontal"]
     1101 DUPTABLE                         R35 K222 [{"Background", "Size"}]
     1102 GETIMPORT                        R36 K30 [Color3.fromRGB]
     1104 LOADN                            R37 87
     1105 LOADN                            R38 87
     1106 LOADN                            R39 87
     1107 CALL                             R36 3 1
     1108 SETTABLEKS                       R36 R35 K211 ["Background"]
     1110 GETIMPORT                        R36 K223 [UDim2.new]
     1112 LOADN                            R37 1
     1113 LOADN                            R38 0
     1114 LOADN                            R39 0
     1115 LOADN                            R40 1
     1116 CALL                             R36 4 1
     1117 SETTABLEKS                       R36 R35 K206 ["Size"]
     1119 SETTABLEKS                       R35 R34 K220 ["BackgroundStyleVertical"]
     1121 DUPTABLE                         R35 K228 [{"KnobSize", "Background", "BackgroundStyle", "ForegroundStyle", "OutlineStyle", "KnobBackground", "KnobBackgroundStyle"}]
     1122 GETIMPORT                        R36 K197 [Vector2.new]
     1124 LOADN                            R37 18
     1125 LOADN                            R38 18
     1126 CALL                             R36 2 1
     1127 SETTABLEKS                       R36 R35 K210 ["KnobSize"]
     1129 SETTABLEKS                       R12 R35 K211 ["Background"]
     1131 DUPTABLE                         R36 K235 [{["AnchorPoint"], ["Color"], ["Position"], ["ScaleType"], ["Size"], ["SliceCenter"], ["BackgroundTransparency"] = 1, ["ImageTransparency"] = 1}]
     1132 GETIMPORT                        R37 K197 [Vector2.new]
     1134 LOADN                            R38 0
     1135 LOADK                            R39 K198 [0.5]
     1136 CALL                             R37 2 1
     1137 SETTABLEKS                       R37 R36 K199 ["AnchorPoint"]
     1139 GETIMPORT                        R37 K30 [Color3.fromRGB]
     1141 LOADN                            R38 87
     1142 LOADN                            R39 87
     1143 LOADN                            R40 87
     1144 CALL                             R37 3 1
     1145 SETTABLEKS                       R37 R36 K200 ["Color"]
     1147 GETIMPORT                        R37 K237 [UDim2.fromScale]
     1149 LOADN                            R38 0
     1150 LOADK                            R39 K198 [0.5]
     1151 CALL                             R37 2 1
     1152 SETTABLEKS                       R37 R36 K229 ["Position"]
     1154 GETIMPORT                        R37 K239 [Enum.ScaleType.Slice]
     1156 SETTABLEKS                       R37 R36 K230 ["ScaleType"]
     1158 GETIMPORT                        R37 K223 [UDim2.new]
     1160 GETIMPORT                        R38 K241 [UDim.new]
     1162 LOADN                            R39 1
     1163 LOADN                            R40 0
     1164 CALL                             R38 2 1
     1165 GETIMPORT                        R39 K241 [UDim.new]
     1167 LOADN                            R40 1
     1168 LOADN                            R41 0
     1169 CALL                             R39 2 -1
     1170 CALL                             R37 -1 1
     1171 SETTABLEKS                       R37 R36 K206 ["Size"]
     1173 SETTABLEKS                       R29 R36 K231 ["SliceCenter"]
     1175 SETTABLEKS                       R36 R35 K212 ["BackgroundStyle"]
     1177 NEWTABLE                         R36 8 0
     1179 GETIMPORT                        R37 K197 [Vector2.new]
     1181 LOADN                            R38 0
     1182 LOADK                            R39 K198 [0.5]
     1183 CALL                             R37 2 1
     1184 SETTABLEKS                       R37 R36 K199 ["AnchorPoint"]
     1186 LOADK                            R37 K242 ["rbxasset://textures/DeveloperFramework/slider_bg.png"]
     1187 SETTABLEKS                       R37 R36 K19 ["Image"]
     1189 GETTABLEKS                       R37 R7 K167 ["DialogMainButton"]
     1191 SETTABLEKS                       R37 R36 K200 ["Color"]
     1193 GETIMPORT                        R37 K239 [Enum.ScaleType.Slice]
     1195 SETTABLEKS                       R37 R36 K230 ["ScaleType"]
     1197 GETIMPORT                        R37 K223 [UDim2.new]
     1199 GETIMPORT                        R38 K241 [UDim.new]
     1201 LOADN                            R39 1
     1202 LOADN                            R40 0
     1203 CALL                             R38 2 1
     1204 GETIMPORT                        R39 K241 [UDim.new]
     1206 LOADN                            R40 0
     1207 LOADN                            R41 1
     1208 CALL                             R39 2 -1
     1209 CALL                             R37 -1 1
     1210 SETTABLEKS                       R37 R36 K206 ["Size"]
     1212 SETTABLEKS                       R29 R36 K231 ["SliceCenter"]
     1214 GETTABLEKS                       R37 R4 K207 ["Disabled"]
     1216 DUPTABLE                         R38 K208 [{"Color"}]
     1217 GETTABLEKS                       R39 R7 K209 ["Button"]
     1219 SETTABLEKS                       R39 R38 K200 ["Color"]
     1221 SETTABLE                         R38 R36 R37
     1222 SETTABLEKS                       R36 R35 K214 ["ForegroundStyle"]
     1224 DUPTABLE                         R36 K208 [{"Color"}]
     1225 GETIMPORT                        R37 K30 [Color3.fromRGB]
     1227 LOADN                            R38 87
     1228 LOADN                            R39 87
     1229 LOADN                            R40 87
     1230 CALL                             R37 3 1
     1231 SETTABLEKS                       R37 R36 K200 ["Color"]
     1233 SETTABLEKS                       R36 R35 K225 ["OutlineStyle"]
     1235 SETTABLEKS                       R12 R35 K226 ["KnobBackground"]
     1237 SETTABLEKS                       R31 R35 K227 ["KnobBackgroundStyle"]
     1239 DUPTABLE                         R36 K228 [{"KnobSize", "Background", "BackgroundStyle", "ForegroundStyle", "OutlineStyle", "KnobBackground", "KnobBackgroundStyle"}]
     1240 GETIMPORT                        R37 K197 [Vector2.new]
     1242 LOADN                            R38 18
     1243 LOADN                            R39 18
     1244 CALL                             R37 2 1
     1245 SETTABLEKS                       R37 R36 K210 ["KnobSize"]
     1247 SETTABLEKS                       R12 R36 K211 ["Background"]
     1249 DUPTABLE                         R37 K235 [{["AnchorPoint"], ["Color"], ["Position"], ["ScaleType"], ["Size"], ["SliceCenter"], ["BackgroundTransparency"] = 1, ["ImageTransparency"] = 1}]
     1250 GETIMPORT                        R38 K197 [Vector2.new]
     1252 LOADN                            R39 0
     1253 LOADK                            R40 K198 [0.5]
     1254 CALL                             R38 2 1
     1255 SETTABLEKS                       R38 R37 K199 ["AnchorPoint"]
     1257 GETIMPORT                        R38 K30 [Color3.fromRGB]
     1259 LOADN                            R39 87
     1260 LOADN                            R40 87
     1261 LOADN                            R41 87
     1262 CALL                             R38 3 1
     1263 SETTABLEKS                       R38 R37 K200 ["Color"]
     1265 GETIMPORT                        R38 K237 [UDim2.fromScale]
     1267 LOADN                            R39 0
     1268 LOADK                            R40 K198 [0.5]
     1269 CALL                             R38 2 1
     1270 SETTABLEKS                       R38 R37 K229 ["Position"]
     1272 GETIMPORT                        R38 K239 [Enum.ScaleType.Slice]
     1274 SETTABLEKS                       R38 R37 K230 ["ScaleType"]
     1276 GETIMPORT                        R38 K223 [UDim2.new]
     1278 GETIMPORT                        R39 K241 [UDim.new]
     1280 LOADN                            R40 1
     1281 LOADN                            R41 0
     1282 CALL                             R39 2 1
     1283 GETIMPORT                        R40 K241 [UDim.new]
     1285 LOADN                            R41 1
     1286 LOADN                            R42 0
     1287 CALL                             R40 2 -1
     1288 CALL                             R38 -1 1
     1289 SETTABLEKS                       R38 R37 K206 ["Size"]
     1291 SETTABLEKS                       R29 R37 K231 ["SliceCenter"]
     1293 SETTABLEKS                       R37 R36 K212 ["BackgroundStyle"]
     1295 NEWTABLE                         R37 8 0
     1297 GETIMPORT                        R38 K197 [Vector2.new]
     1299 LOADN                            R39 0
     1300 LOADK                            R40 K198 [0.5]
     1301 CALL                             R38 2 1
     1302 SETTABLEKS                       R38 R37 K199 ["AnchorPoint"]
     1304 LOADK                            R38 K242 ["rbxasset://textures/DeveloperFramework/slider_bg.png"]
     1305 SETTABLEKS                       R38 R37 K19 ["Image"]
     1307 GETTABLEKS                       R38 R7 K167 ["DialogMainButton"]
     1309 SETTABLEKS                       R38 R37 K200 ["Color"]
     1311 GETIMPORT                        R38 K239 [Enum.ScaleType.Slice]
     1313 SETTABLEKS                       R38 R37 K230 ["ScaleType"]
     1315 GETIMPORT                        R38 K223 [UDim2.new]
     1317 GETIMPORT                        R39 K241 [UDim.new]
     1319 LOADN                            R40 1
     1320 LOADN                            R41 0
     1321 CALL                             R39 2 1
     1322 GETIMPORT                        R40 K241 [UDim.new]
     1324 LOADN                            R41 0
     1325 LOADN                            R42 1
     1326 CALL                             R40 2 -1
     1327 CALL                             R38 -1 1
     1328 SETTABLEKS                       R38 R37 K206 ["Size"]
     1330 SETTABLEKS                       R29 R37 K231 ["SliceCenter"]
     1332 GETTABLEKS                       R38 R4 K207 ["Disabled"]
     1334 DUPTABLE                         R39 K208 [{"Color"}]
     1335 GETTABLEKS                       R40 R7 K209 ["Button"]
     1337 SETTABLEKS                       R40 R39 K200 ["Color"]
     1339 SETTABLE                         R39 R37 R38
     1340 SETTABLEKS                       R37 R36 K214 ["ForegroundStyle"]
     1342 DUPTABLE                         R37 K208 [{"Color"}]
     1343 GETIMPORT                        R38 K30 [Color3.fromRGB]
     1345 LOADN                            R39 87
     1346 LOADN                            R40 87
     1347 LOADN                            R41 87
     1348 CALL                             R38 3 1
     1349 SETTABLEKS                       R38 R37 K200 ["Color"]
     1351 SETTABLEKS                       R37 R36 K225 ["OutlineStyle"]
     1353 SETTABLEKS                       R12 R36 K226 ["KnobBackground"]
     1355 SETTABLEKS                       R32 R36 K227 ["KnobBackgroundStyle"]
     1357 DUPTABLE                         R37 K247 [{["slice"], ["backgroundImage"] = "rbxasset://textures/StudioToolbox/RoundedBackground.png", ["borderImage"] = "rbxasset://textures/StudioToolbox/RoundedBorder.png"}]
     1358 GETIMPORT                        R38 K195 [Rect.new]
     1360 LOADN                            R39 3
     1361 LOADN                            R40 3
     1362 LOADN                            R41 13
     1363 LOADN                            R42 13
     1364 CALL                             R38 4 1
     1365 SETTABLEKS                       R38 R37 K243 ["slice"]
     1367 DUPTABLE                         R38 K255 [{"MediaControl", "EventFilter", "ActiveControl", "IKDefault", "IKActive", "FaceControlsEditorActive", "FaceControlsEditorDefault"}]
     1368 NEWTABLE                         R39 4 0
     1370 SETTABLEKS                       R10 R39 K211 ["Background"]
     1372 DUPTABLE                         R40 K258 [{["Color"], ["BorderColor"], ["BorderSize"] = 1}]
     1373 GETTABLEKS                       R41 R7 K156 ["MainBackground"]
     1375 SETTABLEKS                       R41 R40 K200 ["Color"]
     1377 GETTABLEKS                       R41 R7 K117 ["Border"]
     1379 SETTABLEKS                       R41 R40 K256 ["BorderColor"]
     1381 SETTABLEKS                       R40 R39 K212 ["BackgroundStyle"]
     1383 GETTABLEKS                       R40 R4 K259 ["Hover"]
     1385 DUPTABLE                         R41 K260 [{"BackgroundStyle"}]
     1386 DUPTABLE                         R42 K258 [{["Color"], ["BorderColor"], ["BorderSize"] = 1}]
     1387 GETTABLEKS                       R43 R7 K261 ["ButtonHover"]
     1389 SETTABLEKS                       R43 R42 K200 ["Color"]
     1391 GETTABLEKS                       R43 R7 K117 ["Border"]
     1393 SETTABLEKS                       R43 R42 K256 ["BorderColor"]
     1395 SETTABLEKS                       R42 R41 K212 ["BackgroundStyle"]
     1397 SETTABLE                         R41 R39 R40
     1398 SETTABLEKS                       R39 R38 K248 ["MediaControl"]
     1400 NEWTABLE                         R39 4 0
     1402 SETTABLEKS                       R10 R39 K211 ["Background"]
     1404 DUPTABLE                         R40 K208 [{"Color"}]
     1405 GETTABLEKS                       R41 R7 K32 ["TrackTitleBackgroundColor"]
     1407 SETTABLEKS                       R41 R40 K200 ["Color"]
     1409 SETTABLEKS                       R40 R39 K212 ["BackgroundStyle"]
     1411 GETTABLEKS                       R40 R4 K259 ["Hover"]
     1413 DUPTABLE                         R41 K260 [{"BackgroundStyle"}]
     1414 DUPTABLE                         R42 K208 [{"Color"}]
     1415 GETTABLEKS                       R43 R7 K261 ["ButtonHover"]
     1417 SETTABLEKS                       R43 R42 K200 ["Color"]
     1419 SETTABLEKS                       R42 R41 K212 ["BackgroundStyle"]
     1421 SETTABLE                         R41 R39 R40
     1422 SETTABLEKS                       R39 R38 K249 ["EventFilter"]
     1424 NEWTABLE                         R39 4 0
     1426 SETTABLEKS                       R10 R39 K211 ["Background"]
     1428 DUPTABLE                         R40 K258 [{["Color"], ["BorderColor"], ["BorderSize"] = 1}]
     1429 GETTABLEKS                       R41 R7 K167 ["DialogMainButton"]
     1431 SETTABLEKS                       R41 R40 K200 ["Color"]
     1433 GETTABLEKS                       R41 R7 K167 ["DialogMainButton"]
     1435 SETTABLEKS                       R41 R40 K256 ["BorderColor"]
     1437 SETTABLEKS                       R40 R39 K212 ["BackgroundStyle"]
     1439 GETTABLEKS                       R40 R4 K259 ["Hover"]
     1441 DUPTABLE                         R41 K260 [{"BackgroundStyle"}]
     1442 DUPTABLE                         R42 K258 [{["Color"], ["BorderColor"], ["BorderSize"] = 1}]
     1443 GETTABLEKS                       R43 R7 K262 ["DialogMainButtonHover"]
     1445 SETTABLEKS                       R43 R42 K200 ["Color"]
     1447 GETTABLEKS                       R43 R7 K262 ["DialogMainButtonHover"]
     1449 SETTABLEKS                       R43 R42 K256 ["BorderColor"]
     1451 SETTABLEKS                       R42 R41 K212 ["BackgroundStyle"]
     1453 SETTABLE                         R41 R39 R40
     1454 SETTABLEKS                       R39 R38 K250 ["ActiveControl"]
     1456 DUPTABLE                         R39 K224 [{"Background"}]
     1457 SETTABLEKS                       R11 R39 K211 ["Background"]
     1459 SETTABLEKS                       R39 R38 K251 ["IKDefault"]
     1461 DUPTABLE                         R39 K224 [{"Background"}]
     1462 SETTABLEKS                       R11 R39 K211 ["Background"]
     1464 SETTABLEKS                       R39 R38 K252 ["IKActive"]
     1466 DUPTABLE                         R39 K224 [{"Background"}]
     1467 SETTABLEKS                       R11 R39 K211 ["Background"]
     1469 SETTABLEKS                       R39 R38 K253 ["FaceControlsEditorActive"]
     1471 DUPTABLE                         R39 K224 [{"Background"}]
     1472 SETTABLEKS                       R11 R39 K211 ["Background"]
     1474 SETTABLEKS                       R39 R38 K254 ["FaceControlsEditorDefault"]
     1476 MOVE                             R39 R15
     1477 LOADK                            R40 K209 ["Button"]
     1478 CALL                             R39 1 1
     1479 MOVE                             R40 R18
     1480 MOVE                             R41 R39
     1481 NEWTABLE                         R42 2 0
     1483 MOVE                             R43 R18
     1484 GETTABLEKS                       R44 R39 K263 ["&Round"]
     1486 DUPTABLE                         R45 K224 [{"Background"}]
     1487 SETTABLEKS                       R11 R45 K211 ["Background"]
     1489 CALL                             R43 2 1
     1490 SETTABLEKS                       R43 R42 K264 ["&ACEHeaderButtonDefault"]
     1492 MOVE                             R43 R18
     1493 GETTABLEKS                       R44 R39 K265 ["&RoundPrimary"]
     1495 NEWTABLE                         R45 0 0
     1497 CALL                             R43 2 1
     1498 SETTABLEKS                       R43 R42 K266 ["&ACEHeaderButtonActive"]
     1500 CALL                             R40 2 1
     1501 DUPTABLE                         R41 K273 [{["imageColor"], ["borderColor"], ["selectionBorderColor"], ["mainImage"] = "rbxasset://textures/AnimationEditor/eventMarker_inner.png", ["borderImage"] = "rbxasset://textures/AnimationEditor/eventMarker_border.png", ["selectionBorderImage"] = "rbxasset://textures/AnimationEditor/eventMarker_border_selected.png", ["textSize"] = 15}]
     1502 GETTABLEKS                       R42 R7 K44 ["EventMarkerImageColor"]
     1504 SETTABLEKS                       R42 R41 K176 ["imageColor"]
     1506 GETTABLEKS                       R42 R7 K45 ["EventMarkerBorderColor"]
     1508 SETTABLEKS                       R42 R41 K111 ["borderColor"]
     1510 GETTABLEKS                       R42 R7 K167 ["DialogMainButton"]
     1512 SETTABLEKS                       R42 R41 K267 ["selectionBorderColor"]
     1514 DUPTABLE                         R42 K282 [{["controlImage"] = "rbxasset://textures/AnimationEditor/button_zoom.png", ["arrowImage"] = "rbxasset://textures/AnimationEditor/img_triangle.png", ["imageColor"], ["controlColor"], ["hoverColor"], ["pressedColor"], ["backgroundColor"], ["borderColor"], ["borderSize"] = 1}]
     1515 GETTABLEKS                       R43 R7 K114 ["MainText"]
     1517 SETTABLEKS                       R43 R42 K176 ["imageColor"]
     1519 GETTABLEKS                       R43 R7 K46 ["ScrollBarControl"]
     1521 SETTABLEKS                       R43 R42 K278 ["controlColor"]
     1523 GETTABLEKS                       R43 R7 K48 ["ScrollBarHover"]
     1525 SETTABLEKS                       R43 R42 K279 ["hoverColor"]
     1527 GETTABLEKS                       R43 R7 K49 ["ScrollBarPressed"]
     1529 SETTABLEKS                       R43 R42 K280 ["pressedColor"]
     1531 GETTABLEKS                       R43 R7 K283 ["ScrollBarBackground"]
     1533 SETTABLEKS                       R43 R42 K129 ["backgroundColor"]
     1535 GETTABLEKS                       R43 R7 K118 ["InputFieldBorder"]
     1537 SETTABLEKS                       R43 R42 K111 ["borderColor"]
     1539 DUPTABLE                         R43 K291 [{["lineColor"], ["textColor"], ["dimmedColor"], ["barColor"], ["backgroundColor"], ["lowerTransparency"] = 0.85, ["lowerBrightTransparency"] = 0.7, ["textSize"] = 15}]
     1540 GETTABLEKS                       R44 R7 K292 ["DimmedText"]
     1542 SETTABLEKS                       R44 R43 K284 ["lineColor"]
     1544 GETTABLEKS                       R44 R7 K292 ["DimmedText"]
     1546 SETTABLEKS                       R44 R43 K121 ["textColor"]
     1548 GETTABLEKS                       R44 R7 K41 ["TimelineDimmedColor"]
     1550 SETTABLEKS                       R44 R43 K285 ["dimmedColor"]
     1552 GETTABLEKS                       R44 R7 K156 ["MainBackground"]
     1554 SETTABLEKS                       R44 R43 K286 ["barColor"]
     1556 GETTABLEKS                       R44 R7 K42 ["TimelineBackgroundColor"]
     1558 SETTABLEKS                       R44 R43 K129 ["backgroundColor"]
     1560 DUPTABLE                         R44 K304 [{["textSize"] = 16, ["subTextSize"] = 15, ["headerFont"], ["textColor"], ["subTextColor"], ["errorTextColor"], ["deleteImage"] = "rbxasset://textures/AnimationEditor/icon_close.png", ["addImage"] = "rbxasset://textures/AnimationEditor/icon_add.png", ["errorImage"] = "rbxasset://textures/AnimationEditor/icon_error.png", ["warningImage"] = "rbxasset://textures/AnimationEditor/icon_warning.png", ["headerTextSize"] = 18}]
     1561 GETIMPORT                        R45 K306 [Enum.Font.SourceSansSemibold]
     1563 SETTABLEKS                       R45 R44 K294 ["headerFont"]
     1565 GETTABLEKS                       R45 R7 K114 ["MainText"]
     1567 SETTABLEKS                       R45 R44 K121 ["textColor"]
     1569 GETTABLEKS                       R45 R7 K292 ["DimmedText"]
     1571 SETTABLEKS                       R45 R44 K295 ["subTextColor"]
     1573 GETTABLEKS                       R45 R7 K173 ["ErrorText"]
     1575 SETTABLEKS                       R45 R44 K296 ["errorTextColor"]
     1577 DUPTABLE                         R45 K312 [{["textSize"] = 16, ["textColor"], ["shadowTransparency"] = 0.75, ["shadowColor"], ["shadowSize"] = 35}]
     1578 GETTABLEKS                       R46 R7 K114 ["MainText"]
     1580 SETTABLEKS                       R46 R45 K121 ["textColor"]
     1582 GETIMPORT                        R46 K313 [Color3.new]
     1584 CALL                             R46 0 1
     1585 SETTABLEKS                       R46 R45 K309 ["shadowColor"]
     1587 DUPTABLE                         R46 K315 [{["textSize"] = 16, ["textColor"], ["darkTextColor"]}]
     1588 GETTABLEKS                       R47 R7 K114 ["MainText"]
     1590 SETTABLEKS                       R47 R46 K121 ["textColor"]
     1592 GETTABLEKS                       R47 R7 K50 ["StartScreenDarkTextColor"]
     1594 SETTABLEKS                       R47 R46 K314 ["darkTextColor"]
     1596 DUPTABLE                         R47 K316 [{"lineColor"}]
     1597 GETIMPORT                        R48 K318 [BrickColor.new]
     1599 GETIMPORT                        R49 K313 [Color3.new]
     1601 LOADN                            R50 1
     1602 LOADN                            R51 1
     1603 LOADN                            R52 1
     1604 CALL                             R49 3 -1
     1605 CALL                             R48 -1 1
     1606 SETTABLEKS                       R48 R47 K284 ["lineColor"]
     1608 DUPTABLE                         R48 K334 [{["textColor"], ["primaryTextColor"], ["textSize"] = 15, ["lineColor"], ["ikLineColor"], ["transparency"] = 0.6, ["leafNodeImage"] = "rbxasset://textures/AnimationEditor/icon_hierarchy_end_white.png", ["expandImage"] = "rbxasset://textures/AnimationEditor/button_expand.png", ["collapseImage"] = "rbxasset://textures/AnimationEditor/button_collapse.png", ["pinImage"] = "rbxasset://textures/AnimationEditor/Pin.png", ["iconColor"], ["iconHighlightColor"], ["selected"], ["headerColor"], ["headerBorder"], ["pinHover"]}]
     1609 GETTABLEKS                       R49 R7 K114 ["MainText"]
     1611 SETTABLEKS                       R49 R48 K121 ["textColor"]
     1613 GETTABLEKS                       R49 R7 K159 ["MainTextSelected"]
     1615 SETTABLEKS                       R49 R48 K134 ["primaryTextColor"]
     1617 GETTABLEKS                       R49 R7 K292 ["DimmedText"]
     1619 SETTABLEKS                       R49 R48 K284 ["lineColor"]
     1621 GETIMPORT                        R49 K30 [Color3.fromRGB]
     1623 LOADN                            R50 182
     1624 LOADN                            R51 80
     1625 LOADN                            R52 203
     1626 CALL                             R49 3 1
     1627 SETTABLEKS                       R49 R48 K319 ["ikLineColor"]
     1629 GETTABLEKS                       R49 R7 K292 ["DimmedText"]
     1631 SETTABLEKS                       R49 R48 K108 ["iconColor"]
     1633 GETTABLEKS                       R49 R7 K158 ["BrightText"]
     1635 SETTABLEKS                       R49 R48 K109 ["iconHighlightColor"]
     1637 GETTABLEKS                       R49 R7 K157 ["ItemSelected"]
     1639 SETTABLEKS                       R49 R48 K330 ["selected"]
     1641 GETTABLEKS                       R49 R7 K51 ["IKHeaderColor"]
     1643 SETTABLEKS                       R49 R48 K331 ["headerColor"]
     1645 GETTABLEKS                       R49 R7 K52 ["IKHeaderBorder"]
     1647 SETTABLEKS                       R49 R48 K332 ["headerBorder"]
     1649 GETTABLEKS                       R49 R7 K262 ["DialogMainButtonHover"]
     1651 SETTABLEKS                       R49 R48 K333 ["pinHover"]
     1653 DUPTABLE                         R49 K343 [{"Default", "Primary", "Error", "PrimaryError", "Bounce", "Constant", "Cubic", "Elastic"}]
     1654 DUPTABLE                         R50 K344 [{"backgroundColor", "borderColor", "selected"}]
     1655 GETTABLEKS                       R51 R7 K27 ["DialogButtonTextDisabled"]
     1657 SETTABLEKS                       R51 R50 K129 ["backgroundColor"]
     1659 GETTABLEKS                       R51 R7 K292 ["DimmedText"]
     1661 SETTABLEKS                       R51 R50 K111 ["borderColor"]
     1663 DUPTABLE                         R51 K345 [{"backgroundColor", "borderColor"}]
     1664 GETTABLEKS                       R52 R7 K27 ["DialogButtonTextDisabled"]
     1666 SETTABLEKS                       R52 R51 K129 ["backgroundColor"]
     1668 GETTABLEKS                       R52 R7 K167 ["DialogMainButton"]
     1670 SETTABLEKS                       R52 R51 K111 ["borderColor"]
     1672 SETTABLEKS                       R51 R50 K330 ["selected"]
     1674 SETTABLEKS                       R50 R49 K335 ["Default"]
     1676 DUPTABLE                         R50 K344 [{"backgroundColor", "borderColor", "selected"}]
     1677 GETTABLEKS                       R51 R7 K53 ["KeyframePrimaryBackgroundColor"]
     1679 SETTABLEKS                       R51 R50 K129 ["backgroundColor"]
     1681 GETTABLEKS                       R51 R7 K117 ["Border"]
     1683 SETTABLEKS                       R51 R50 K111 ["borderColor"]
     1685 DUPTABLE                         R51 K345 [{"backgroundColor", "borderColor"}]
     1686 GETTABLEKS                       R52 R7 K54 ["KeyframePrimaryBackgroundColorSelected"]
     1688 SETTABLEKS                       R52 R51 K129 ["backgroundColor"]
     1690 GETTABLEKS                       R52 R8 K36 ["Blue"]
     1692 SETTABLEKS                       R52 R51 K111 ["borderColor"]
     1694 SETTABLEKS                       R51 R50 K330 ["selected"]
     1696 SETTABLEKS                       R50 R49 K336 ["Primary"]
     1698 DUPTABLE                         R50 K344 [{"backgroundColor", "borderColor", "selected"}]
     1699 GETTABLEKS                       R51 R7 K55 ["KeyframeErrorBackgroundColor"]
     1701 SETTABLEKS                       R51 R50 K129 ["backgroundColor"]
     1703 GETTABLEKS                       R51 R7 K56 ["KeyframeErrorBorderColor"]
     1705 SETTABLEKS                       R51 R50 K111 ["borderColor"]
     1707 DUPTABLE                         R51 K345 [{"backgroundColor", "borderColor"}]
     1708 GETTABLEKS                       R52 R7 K57 ["KeyframeErrorBackgroundColorSelected"]
     1710 SETTABLEKS                       R52 R51 K129 ["backgroundColor"]
     1712 GETTABLEKS                       R52 R7 K58 ["KeyframeErrorBorderColorSelected"]
     1714 SETTABLEKS                       R52 R51 K111 ["borderColor"]
     1716 SETTABLEKS                       R51 R50 K330 ["selected"]
     1718 SETTABLEKS                       R50 R49 K337 ["Error"]
     1720 DUPTABLE                         R50 K344 [{"backgroundColor", "borderColor", "selected"}]
     1721 GETTABLEKS                       R51 R7 K60 ["KeyframePrimaryErrorBackgroundColor"]
     1723 SETTABLEKS                       R51 R50 K129 ["backgroundColor"]
     1725 GETTABLEKS                       R51 R7 K61 ["KeyframePrimaryErrorBorderColor"]
     1727 SETTABLEKS                       R51 R50 K111 ["borderColor"]
     1729 DUPTABLE                         R51 K345 [{"backgroundColor", "borderColor"}]
     1730 GETTABLEKS                       R52 R7 K62 ["KeyframePrimaryErrorBackgroundColorSelected"]
     1732 SETTABLEKS                       R52 R51 K129 ["backgroundColor"]
     1734 GETTABLEKS                       R52 R7 K63 ["KeyframePrimaryErrorBorderColorSelected"]
     1736 SETTABLEKS                       R52 R51 K111 ["borderColor"]
     1738 SETTABLEKS                       R51 R50 K330 ["selected"]
     1740 SETTABLEKS                       R50 R49 K338 ["PrimaryError"]
     1742 DUPTABLE                         R50 K344 [{"backgroundColor", "borderColor", "selected"}]
     1743 GETIMPORT                        R51 K30 [Color3.fromRGB]
     1745 LOADN                            R52 155
     1746 LOADN                            R53 198
     1747 LOADN                            R54 204
     1748 CALL                             R51 3 1
     1749 SETTABLEKS                       R51 R50 K129 ["backgroundColor"]
     1751 GETIMPORT                        R51 K30 [Color3.fromRGB]
     1753 LOADN                            R52 56
     1754 LOADN                            R53 56
     1755 LOADN                            R54 56
     1756 CALL                             R51 3 1
     1757 SETTABLEKS                       R51 R50 K111 ["borderColor"]
     1759 DUPTABLE                         R51 K345 [{"backgroundColor", "borderColor"}]
     1760 GETIMPORT                        R52 K30 [Color3.fromRGB]
     1762 LOADN                            R53 155
     1763 LOADN                            R54 198
     1764 LOADN                            R55 204
     1765 CALL                             R52 3 1
     1766 SETTABLEKS                       R52 R51 K129 ["backgroundColor"]
     1768 GETTABLEKS                       R52 R7 K167 ["DialogMainButton"]
     1770 SETTABLEKS                       R52 R51 K111 ["borderColor"]
     1772 SETTABLEKS                       R51 R50 K330 ["selected"]
     1774 SETTABLEKS                       R50 R49 K339 ["Bounce"]
     1776 DUPTABLE                         R50 K344 [{"backgroundColor", "borderColor", "selected"}]
     1777 GETIMPORT                        R51 K30 [Color3.fromRGB]
     1779 LOADN                            R52 156
     1780 LOADN                            R53 147
     1781 LOADN                            R54 226
     1782 CALL                             R51 3 1
     1783 SETTABLEKS                       R51 R50 K129 ["backgroundColor"]
     1785 GETIMPORT                        R51 K30 [Color3.fromRGB]
     1787 LOADN                            R52 56
     1788 LOADN                            R53 56
     1789 LOADN                            R54 56
     1790 CALL                             R51 3 1
     1791 SETTABLEKS                       R51 R50 K111 ["borderColor"]
     1793 DUPTABLE                         R51 K345 [{"backgroundColor", "borderColor"}]
     1794 GETIMPORT                        R52 K30 [Color3.fromRGB]
     1796 LOADN                            R53 156
     1797 LOADN                            R54 147
     1798 LOADN                            R55 226
     1799 CALL                             R52 3 1
     1800 SETTABLEKS                       R52 R51 K129 ["backgroundColor"]
     1802 GETTABLEKS                       R52 R7 K167 ["DialogMainButton"]
     1804 SETTABLEKS                       R52 R51 K111 ["borderColor"]
     1806 SETTABLEKS                       R51 R50 K330 ["selected"]
     1808 SETTABLEKS                       R50 R49 K340 ["Constant"]
     1810 DUPTABLE                         R50 K344 [{"backgroundColor", "borderColor", "selected"}]
     1811 GETIMPORT                        R51 K30 [Color3.fromRGB]
     1813 LOADN                            R52 254
     1814 LOADN                            R53 189
     1815 LOADN                            R54 81
     1816 CALL                             R51 3 1
     1817 SETTABLEKS                       R51 R50 K129 ["backgroundColor"]
     1819 GETIMPORT                        R51 K30 [Color3.fromRGB]
     1821 LOADN                            R52 56
     1822 LOADN                            R53 56
     1823 LOADN                            R54 56
     1824 CALL                             R51 3 1
     1825 SETTABLEKS                       R51 R50 K111 ["borderColor"]
     1827 DUPTABLE                         R51 K345 [{"backgroundColor", "borderColor"}]
     1828 GETIMPORT                        R52 K30 [Color3.fromRGB]
     1830 LOADN                            R53 254
     1831 LOADN                            R54 189
     1832 LOADN                            R55 81
     1833 CALL                             R52 3 1
     1834 SETTABLEKS                       R52 R51 K129 ["backgroundColor"]
     1836 GETTABLEKS                       R52 R7 K167 ["DialogMainButton"]
     1838 SETTABLEKS                       R52 R51 K111 ["borderColor"]
     1840 SETTABLEKS                       R51 R50 K330 ["selected"]
     1842 SETTABLEKS                       R50 R49 K341 ["Cubic"]
     1844 DUPTABLE                         R50 K344 [{"backgroundColor", "borderColor", "selected"}]
     1845 GETIMPORT                        R51 K30 [Color3.fromRGB]
     1847 LOADN                            R52 137
     1848 LOADN                            R53 187
     1849 LOADN                            R54 77
     1850 CALL                             R51 3 1
     1851 SETTABLEKS                       R51 R50 K129 ["backgroundColor"]
     1853 GETIMPORT                        R51 K30 [Color3.fromRGB]
     1855 LOADN                            R52 56
     1856 LOADN                            R53 56
     1857 LOADN                            R54 56
     1858 CALL                             R51 3 1
     1859 SETTABLEKS                       R51 R50 K111 ["borderColor"]
     1861 DUPTABLE                         R51 K345 [{"backgroundColor", "borderColor"}]
     1862 GETIMPORT                        R52 K30 [Color3.fromRGB]
     1864 LOADN                            R53 137
     1865 LOADN                            R54 187
     1866 LOADN                            R55 77
     1867 CALL                             R52 3 1
     1868 SETTABLEKS                       R52 R51 K129 ["backgroundColor"]
     1870 GETTABLEKS                       R52 R7 K167 ["DialogMainButton"]
     1872 SETTABLEKS                       R52 R51 K111 ["borderColor"]
     1874 SETTABLEKS                       R51 R50 K330 ["selected"]
     1876 SETTABLEKS                       R50 R49 K342 ["Elastic"]
     1878 DUPTABLE                         R50 K361 [{["default"], ["positionX"], ["positionY"], ["positionZ"], ["rotationX"], ["rotationY"], ["rotationZ"], ["selected"], ["xAxis"], ["curveEditorButton"], ["dopesheetButton"], ["tangentControlColor"], ["tangentAutoButton"] = "rbxasset://textures/AnimationEditor/TangentHandle_Automatic_9x9.png", ["tangentDefinedButton"] = "rbxasset://textures/AnimationEditor/TangentHandle_SelfDefined_9x9.png"}]
     1879 GETTABLEKS                       R51 R7 K114 ["MainText"]
     1881 SETTABLEKS                       R51 R50 K346 ["default"]
     1883 GETTABLEKS                       R51 R7 K64 ["CurvePositionX"]
     1885 SETTABLEKS                       R51 R50 K347 ["positionX"]
     1887 GETTABLEKS                       R51 R7 K65 ["CurvePositionY"]
     1889 SETTABLEKS                       R51 R50 K348 ["positionY"]
     1891 GETTABLEKS                       R51 R7 K66 ["CurvePositionZ"]
     1893 SETTABLEKS                       R51 R50 K349 ["positionZ"]
     1895 GETTABLEKS                       R51 R7 K67 ["CurveRotationX"]
     1897 SETTABLEKS                       R51 R50 K350 ["rotationX"]
     1899 GETTABLEKS                       R51 R7 K68 ["CurveRotationY"]
     1901 SETTABLEKS                       R51 R50 K351 ["rotationY"]
     1903 GETTABLEKS                       R51 R7 K69 ["CurveRotationZ"]
     1905 SETTABLEKS                       R51 R50 K352 ["rotationZ"]
     1907 GETTABLEKS                       R51 R7 K167 ["DialogMainButton"]
     1909 SETTABLEKS                       R51 R50 K330 ["selected"]
     1911 GETTABLEKS                       R51 R7 K158 ["BrightText"]
     1913 SETTABLEKS                       R51 R50 K353 ["xAxis"]
     1915 GETTABLEKS                       R51 R7 K70 ["CurveEditorButton"]
     1917 SETTABLEKS                       R51 R50 K354 ["curveEditorButton"]
     1919 GETTABLEKS                       R51 R7 K72 ["DopeSheetButton"]
     1921 SETTABLEKS                       R51 R50 K355 ["dopesheetButton"]
     1923 GETTABLEKS                       R51 R7 K158 ["BrightText"]
     1925 SETTABLEKS                       R51 R50 K356 ["tangentControlColor"]
     1927 DUPTABLE                         R51 K366 [{["faceCaptureDefaultButtonIconColor"], ["stopRecordingButtonImage"], ["errorIcon"] = "rbxasset://textures/AnimationEditor/icon_error.png", ["warningIcon"] = "rbxasset://textures/AnimationEditor/icon_warning.png"}]
     1928 GETTABLEKS                       R52 R7 K76 ["FaceCaptureDefaultButtonIconColor"]
     1930 SETTABLEKS                       R52 R51 K362 ["faceCaptureDefaultButtonIconColor"]
     1932 GETTABLEKS                       R52 R7 K74 ["StopRecordingButtonImage"]
     1934 SETTABLEKS                       R52 R51 K363 ["stopRecordingButtonImage"]
     1936 DUPTABLE                         R52 K368 [{["backgroundColor"], ["image"] = "rbxasset://textures/AnimationEditor/img_scrubberhead.png"}]
     1937 GETTABLEKS                       R53 R7 K167 ["DialogMainButton"]
     1939 SETTABLEKS                       R53 R52 K129 ["backgroundColor"]
     1941 DUPTABLE                         R53 K369 [{"backgroundColor"}]
     1942 GETTABLEKS                       R54 R8 K36 ["Blue"]
     1944 SETTABLEKS                       R54 R53 K129 ["backgroundColor"]
     1946 DUPTABLE                         R54 K371 [{"filterButton"}]
     1947 DUPTABLE                         R55 K374 [{["image"] = "rbxasset://textures/StudioSharedUI/filter.png", ["size"]}]
     1948 GETIMPORT                        R56 K204 [UDim2.fromOffset]
     1950 LOADN                            R57 16
     1951 LOADN                            R58 16
     1952 CALL                             R56 2 1
     1953 SETTABLEKS                       R56 R55 K373 ["size"]
     1955 SETTABLEKS                       R55 R54 K370 ["filterButton"]
     1957 DUPTABLE                         R55 K384 [{["font"], ["textColor"], ["textSize"] = 15, ["buttonHeight"] = 20, ["radioButtonBackground"] = "rbxasset://textures/GameSettings/RadioButton.png", ["radioButtonSelected"] = "rbxasset://textures/ui/LuaApp/icons/ic-blue-dot.png", ["contentPadding"] = 16, ["buttonPadding"] = 6}]
     1958 GETIMPORT                        R56 K386 [Enum.Font.SourceSans]
     1960 SETTABLEKS                       R56 R55 K182 ["font"]
     1962 GETTABLEKS                       R56 R7 K114 ["MainText"]
     1964 SETTABLEKS                       R56 R55 K121 ["textColor"]
     1966 NEWTABLE                         R56 64 0
     1968 GETIMPORT                        R57 K386 [Enum.Font.SourceSans]
     1970 SETTABLEKS                       R57 R56 K182 ["font"]
     1972 GETTABLEKS                       R57 R7 K156 ["MainBackground"]
     1974 SETTABLEKS                       R57 R56 K129 ["backgroundColor"]
     1976 GETTABLEKS                       R57 R7 K117 ["Border"]
     1978 SETTABLEKS                       R57 R56 K111 ["borderColor"]
     1980 SETTABLEKS                       R21 R56 K387 ["playbackTheme"]
     1982 SETTABLEKS                       R22 R56 K388 ["dropdownTheme"]
     1984 SETTABLEKS                       R23 R56 K389 ["trackTheme"]
     1986 SETTABLEKS                       R54 R56 K390 ["eventTheme"]
     1988 SETTABLEKS                       R27 R56 K391 ["keyframeTheme"]
     1990 SETTABLEKS                       R41 R56 K392 ["eventMarker"]
     1992 GETTABLEKS                       R57 R7 K167 ["DialogMainButton"]
     1994 SETTABLEKS                       R57 R56 K393 ["selectionBox"]
     1996 SETTABLEKS                       R42 R56 K394 ["zoomBarTheme"]
     1998 SETTABLEKS                       R42 R56 K395 ["scrollBarTheme"]
     2000 SETTABLEKS                       R43 R56 K396 ["timelineTheme"]
     2002 SETTABLEKS                       R24 R56 K397 ["scaleControlsTheme"]
     2004 SETTABLEKS                       R25 R56 K398 ["textBox"]
     2006 SETTABLEKS                       R26 R56 K399 ["settingsButtonTheme"]
     2008 SETTABLEKS                       R44 R56 K400 ["dialogTheme"]
     2010 SETTABLEKS                       R45 R56 K401 ["toastTheme"]
     2012 SETTABLEKS                       R46 R56 K402 ["startScreenTheme"]
     2014 SETTABLEKS                       R47 R56 K403 ["gridTheme"]
     2016 SETTABLEKS                       R48 R56 K404 ["ikTheme"]
     2018 SETTABLEKS                       R28 R56 K405 ["checkBox"]
     2020 SETTABLEKS                       R33 R56 K406 ["faceSliderTheme"]
     2022 SETTABLEKS                       R34 R56 K407 ["faceSliderMaxValueTheme"]
     2024 SETTABLEKS                       R35 R56 K408 ["faceDragBoxTheme"]
     2026 SETTABLEKS                       R36 R56 K409 ["faceDragBoxMaxValueTheme"]
     2028 SETTABLEKS                       R37 R56 K410 ["roundFrame"]
     2030 SETTABLEKS                       R38 R56 K411 ["button"]
     2032 SETTABLEKS                       R49 R56 K412 ["keyframe"]
     2034 SETTABLEKS                       R52 R56 K413 ["scrubberTheme"]
     2036 SETTABLEKS                       R51 R56 K414 ["faceCaptureTheme"]
     2038 SETTABLEKS                       R50 R56 K415 ["curveTheme"]
     2040 SETTABLEKS                       R53 R56 K416 ["progressBarTheme"]
     2042 GETTABLEKS                       R57 R16 K209 ["Button"]
     2044 SETTABLE                         R40 R56 R57
     2045 SETTABLEKS                       R55 R56 K417 ["radioButton"]
     2047 DUPCLOSURE                       R57 K418 [PROTO_0]
     2048 CAPTURE                          VAL R6
     2049 CAPTURE                          VAL R20
     2050 CAPTURE                          VAL R19
     2051 CAPTURE                          VAL R56
     2052 RETURN                           R57 1
