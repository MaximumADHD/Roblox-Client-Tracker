PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["set"]
        3 JUMPIFEQKS                       R0 K1 ["ChooseStages"] ; [+2]
        5 LOADB                            R2 0 +1
        6 LOADB                            R2 1
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["set"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["AdditionalJoints"]
        6 JUMPIFEQ                         R0 R3 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R1 R1 K0 ["set"]
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K2 ["NonHumanoid"]
       17 JUMPIFEQ                         R0 R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_2:
        0 JUMPIFNOTEQKS                    R0 K0 ["Body"] ; [+6]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["increment"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0
        7 JUMPIFNOTEQKS                    R0 K2 ["Layered"] ; [+6]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["increment"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0
       14 JUMPIFNOTEQKS                    R0 K3 ["EyeLayered"] ; [+6]
       16 GETUPVAL                         R1 2
       17 GETTABLEKS                       R1 R1 K1 ["increment"]
       19 CALL                             R1 0 0
       20 RETURN                           R0 0
       21 JUMPIFNOTEQKS                    R0 K4 ["Rigid"] ; [+6]
       23 GETUPVAL                         R1 3
       24 GETTABLEKS                       R1 R1 K1 ["increment"]
       26 CALL                             R1 0 0
       27 RETURN                           R0 0
       28 JUMPIFNOTEQKS                    R0 K5 ["Avatar"] ; [+6]
       30 GETUPVAL                         R1 4
       31 GETTABLEKS                       R1 R1 K1 ["increment"]
       33 CALL                             R1 0 0
       34 RETURN                           R0 0
       35 GETUPVAL                         R1 5
       36 GETTABLEKS                       R1 R1 K1 ["increment"]
       38 CALL                             R1 0 0
       39 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOTEQKS                    R0 K0 ["Body"] ; [+6]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["decrement"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0
        7 JUMPIFNOTEQKS                    R0 K2 ["Layered"] ; [+6]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["decrement"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0
       14 JUMPIFNOTEQKS                    R0 K3 ["EyeLayered"] ; [+6]
       16 GETUPVAL                         R1 2
       17 GETTABLEKS                       R1 R1 K1 ["decrement"]
       19 CALL                             R1 0 0
       20 RETURN                           R0 0
       21 JUMPIFNOTEQKS                    R0 K4 ["Rigid"] ; [+6]
       23 GETUPVAL                         R1 3
       24 GETTABLEKS                       R1 R1 K1 ["decrement"]
       26 CALL                             R1 0 0
       27 RETURN                           R0 0
       28 JUMPIFNOTEQKS                    R0 K5 ["Avatar"] ; [+6]
       30 GETUPVAL                         R1 4
       31 GETTABLEKS                       R1 R1 K1 ["decrement"]
       33 CALL                             R1 0 0
       34 RETURN                           R0 0
       35 GETUPVAL                         R1 5
       36 GETTABLEKS                       R1 R1 K1 ["decrement"]
       38 CALL                             R1 0 0
       39 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["AvatarPreviewer_SetupType"]
        2 LOADN                            R3 1
        3 CALL                             R1 2 2
        4 GETUPVAL                         R3 1
        5 LOADK                            R4 K1 ["AvatarPreviewer_AutoSetupChooseStages"]
        6 LOADB                            R5 0
        7 CALL                             R3 2 1
        8 GETTABLEKS                       R5 R3 K2 ["enabled"]
       10 JUMPIFNOT                        R5 ; [+2]
       11 LOADK                            R4 K3 ["ChooseStages"]
       12 JUMP                             ; [+1]
       13 LOADK                            R4 K4 ["FullSetup"]
       14 GETUPVAL                         R5 2
       15 GETTABLEKS                       R5 R5 K5 ["useCallback"]
       17 NEWCLOSURE                       R6 P0
       18 CAPTURE                          VAL R3
       19 NEWTABLE                         R7 0 1
       21 GETTABLEKS                       R8 R3 K6 ["set"]
       23 SETLIST                          R7 R8 1 [1]
       25 CALL                             R5 2 1
       26 GETUPVAL                         R6 1
       27 LOADK                            R7 K7 ["AvatarPreviewer_AutoSetupEnableCaging"]
       28 LOADB                            R8 1
       29 CALL                             R6 2 1
       30 GETUPVAL                         R7 1
       31 LOADK                            R8 K8 ["AvatarPreviewer_AutoSetupEnableR15Split"]
       32 LOADB                            R9 1
       33 CALL                             R7 2 1
       34 GETUPVAL                         R8 1
       35 LOADK                            R9 K9 ["AvatarPreviewer_AutoSetupEnableFACSShim"]
       36 LOADB                            R10 1
       37 CALL                             R8 2 1
       38 GETUPVAL                         R9 1
       39 LOADK                            R10 K10 ["AvatarPreviewer_AutoSetupEnableImproveFacialCaging"]
       40 LOADB                            R11 1
       41 CALL                             R9 2 1
       42 GETUPVAL                         R10 1
       43 LOADK                            R11 K11 ["AvatarPreviewer_AlignFrontAngle"]
       44 LOADB                            R12 0
       45 CALL                             R10 2 1
       46 GETUPVAL                         R11 1
       47 LOADK                            R12 K12 ["AvatarPreviewer_EnableAdditionalHeadProcessing2"]
       48 LOADB                            R13 1
       49 CALL                             R11 2 1
       50 GETUPVAL                         R12 1
       51 LOADK                            R13 K13 ["AvatarPreviewer_CustomHumanoid"]
       52 LOADB                            R14 0
       53 CALL                             R12 2 1
       54 GETUPVAL                         R13 1
       55 LOADK                            R14 K14 ["AvatarPreviewer_ReduceTriangles"]
       56 LOADB                            R15 0
       57 CALL                             R13 2 1
       58 GETUPVAL                         R14 1
       59 LOADK                            R15 K15 ["AvatarPreviewer_DecalToDynamicHead"]
       60 LOADB                            R16 0
       61 CALL                             R14 2 1
       62 GETUPVAL                         R15 1
       63 LOADK                            R16 K16 ["AvatarPreviewer_NonHumanoidRigging"]
       64 LOADB                            R17 0
       65 CALL                             R15 2 1
       66 GETUPVAL                         R16 2
       67 GETTABLEKS                       R16 R16 K5 ["useCallback"]
       69 NEWCLOSURE                       R17 P1
       70 CAPTURE                          VAL R12
       71 CAPTURE                          UPVAL U3
       72 CAPTURE                          VAL R15
       73 NEWTABLE                         R18 0 2
       75 GETTABLEKS                       R19 R12 K6 ["set"]
       77 GETTABLEKS                       R20 R15 K6 ["set"]
       79 SETLIST                          R18 R19 2 [1]
       81 CALL                             R16 2 1
       82 GETUPVAL                         R17 4
       83 CALL                             R17 0 1
       84 GETUPVAL                         R18 4
       85 CALL                             R18 0 1
       86 GETUPVAL                         R19 4
       87 CALL                             R19 0 1
       88 GETUPVAL                         R20 4
       89 CALL                             R20 0 1
       90 GETUPVAL                         R21 4
       91 CALL                             R21 0 1
       92 GETUPVAL                         R22 4
       93 CALL                             R22 0 1
       94 GETUPVAL                         R23 2
       95 GETTABLEKS                       R23 R23 K5 ["useCallback"]
       97 NEWCLOSURE                       R24 P2
       98 CAPTURE                          VAL R19
       99 CAPTURE                          VAL R20
      100 CAPTURE                          VAL R21
      101 CAPTURE                          VAL R22
      102 CAPTURE                          VAL R18
      103 CAPTURE                          VAL R17
      104 NEWTABLE                         R25 0 5
      106 GETTABLEKS                       R26 R19 K17 ["increment"]
      108 GETTABLEKS                       R27 R20 K17 ["increment"]
      110 GETTABLEKS                       R28 R21 K17 ["increment"]
      112 GETTABLEKS                       R29 R22 K17 ["increment"]
      114 GETTABLEKS                       R30 R17 K17 ["increment"]
      116 SETLIST                          R25 R26 5 [1]
      118 CALL                             R23 2 1
      119 GETUPVAL                         R24 2
      120 GETTABLEKS                       R24 R24 K5 ["useCallback"]
      122 NEWCLOSURE                       R25 P3
      123 CAPTURE                          VAL R19
      124 CAPTURE                          VAL R20
      125 CAPTURE                          VAL R21
      126 CAPTURE                          VAL R22
      127 CAPTURE                          VAL R18
      128 CAPTURE                          VAL R17
      129 NEWTABLE                         R26 0 5
      131 GETTABLEKS                       R27 R19 K18 ["decrement"]
      133 GETTABLEKS                       R28 R20 K18 ["decrement"]
      135 GETTABLEKS                       R29 R21 K18 ["decrement"]
      137 GETTABLEKS                       R30 R22 K18 ["decrement"]
      139 GETTABLEKS                       R31 R17 K18 ["decrement"]
      141 SETLIST                          R26 R27 5 [1]
      143 CALL                             R24 2 1
      144 LOADB                            R25 0
      145 GETTABLEKS                       R26 R19 K19 ["amount"]
      147 JUMPIFNOTEQKN                    R26 K20 [0] ; [+14]
      149 GETTABLEKS                       R28 R20 K19 ["amount"]
      151 GETTABLEKS                       R29 R21 K19 ["amount"]
      153 ADD                              R27 R28 R29
      154 GETTABLEKS                       R28 R22 K19 ["amount"]
      156 ADD                              R26 R27 R28
      157 LOADN                            R27 0
      158 JUMPIFLT                         R27 R26 ; [+2]
      160 LOADB                            R25 0 +1
      161 LOADB                            R25 1
      162 MOVE                             R26 R25
      163 JUMPIFNOT                        R26 ; [+6]
      164 GETTABLEKS                       R27 R18 K19 ["amount"]
      166 JUMPIFEQKN                       R27 K20 [0] ; [+2]
      168 LOADB                            R26 0 +1
      169 LOADB                            R26 1
      170 LOADB                            R27 0
      171 GETTABLEKS                       R28 R19 K19 ["amount"]
      173 JUMPIFNOTEQKN                    R28 K20 [0] ; [+23]
      175 LOADB                            R27 0
      176 GETTABLEKS                       R28 R18 K19 ["amount"]
      178 JUMPIFNOTEQKN                    R28 K20 [0] ; [+18]
      180 LOADB                            R27 0
      181 GETTABLEKS                       R28 R20 K19 ["amount"]
      183 JUMPIFNOTEQKN                    R28 K20 [0] ; [+13]
      185 LOADB                            R27 0
      186 GETTABLEKS                       R28 R21 K19 ["amount"]
      188 JUMPIFNOTEQKN                    R28 K20 [0] ; [+8]
      190 GETTABLEKS                       R28 R22 K19 ["amount"]
      192 LOADN                            R29 0
      193 JUMPIFLT                         R29 R28 ; [+2]
      195 LOADB                            R27 0 +1
      196 LOADB                            R27 1
      197 DUPTABLE                         R28 K25 [{"clothingOnly", "shouldCreateTemplateBody", "shouldProcessAttachmentPoint", "assetClassification"}]
      198 SETTABLEKS                       R25 R28 K21 ["clothingOnly"]
      200 SETTABLEKS                       R26 R28 K22 ["shouldCreateTemplateBody"]
      202 SETTABLEKS                       R27 R28 K23 ["shouldProcessAttachmentPoint"]
      204 DUPTABLE                         R29 K32 [{"bodyCount", "layeredCount", "eyeLayeredCount", "rigidCount", "avatarCount", "unselectedCount"}]
      205 GETTABLEKS                       R30 R19 K19 ["amount"]
      207 SETTABLEKS                       R30 R29 K26 ["bodyCount"]
      209 GETTABLEKS                       R30 R20 K19 ["amount"]
      211 SETTABLEKS                       R30 R29 K27 ["layeredCount"]
      213 GETTABLEKS                       R30 R21 K19 ["amount"]
      215 SETTABLEKS                       R30 R29 K28 ["eyeLayeredCount"]
      217 GETTABLEKS                       R30 R22 K19 ["amount"]
      219 SETTABLEKS                       R30 R29 K29 ["rigidCount"]
      221 GETTABLEKS                       R30 R18 K19 ["amount"]
      223 SETTABLEKS                       R30 R29 K30 ["avatarCount"]
      225 GETTABLEKS                       R30 R17 K19 ["amount"]
      227 SETTABLEKS                       R30 R29 K31 ["unselectedCount"]
      229 SETTABLEKS                       R29 R28 K24 ["assetClassification"]
      231 GETUPVAL                         R29 5
      232 CALL                             R29 0 1
      233 JUMPIFNOT                        R29 ; [+7]
      234 GETTABLEKS                       R31 R15 K2 ["enabled"]
      236 JUMPIFNOT                        R31 ; [+4]
      237 GETUPVAL                         R30 3
      238 GETTABLEKS                       R30 R30 K33 ["NonHumanoid"]
      240 JUMP                             ; [+16]
      241 JUMPIF                           R29 ; [+3]
      242 GETUPVAL                         R31 6
      243 CALL                             R31 0 1
      244 JUMPIFNOT                        R31 ; [+11]
      245 GETTABLEKS                       R31 R12 K2 ["enabled"]
      247 JUMPIFNOT                        R31 ; [+4]
      248 GETUPVAL                         R30 3
      249 GETTABLEKS                       R30 R30 K34 ["AdditionalJoints"]
      251 JUMP                             ; [+5]
      252 GETUPVAL                         R30 3
      253 GETTABLEKS                       R30 R30 K35 ["Standard"]
      255 JUMP                             ; [+1]
      256 LOADNIL                          R30
      257 GETUPVAL                         R31 7
      258 CALL                             R31 0 1
      259 JUMPIFNOT                        R31 ; [+7]
      260 GETTABLEKS                       R32 R19 K19 ["amount"]
      262 LOADN                            R33 0
      263 JUMPIFLT                         R33 R32 ; [+2]
      265 LOADB                            R31 0 +1
      266 LOADB                            R31 1
      267 DUPTABLE                         R32 K40 [{"EnableCaging", "EnableR15Split", "EnableFACSShim", "EnableImproveFacialCaging"}]
      268 GETTABLEKS                       R33 R6 K2 ["enabled"]
      270 SETTABLEKS                       R33 R32 K36 ["EnableCaging"]
      272 GETTABLEKS                       R33 R7 K2 ["enabled"]
      274 SETTABLEKS                       R33 R32 K37 ["EnableR15Split"]
      276 GETTABLEKS                       R33 R8 K2 ["enabled"]
      278 SETTABLEKS                       R33 R32 K38 ["EnableFACSShim"]
      280 GETTABLEKS                       R33 R9 K2 ["enabled"]
      282 SETTABLEKS                       R33 R32 K39 ["EnableImproveFacialCaging"]
      284 GETUPVAL                         R34 3
      285 GETTABLEKS                       R34 R34 K33 ["NonHumanoid"]
      287 JUMPIFNOTEQ                      R30 R34 ; [+7]
      289 GETUPVAL                         R33 8
      290 GETTABLEKS                       R33 R33 K41 ["withoutHumanoidOnlyStages"]
      292 MOVE                             R34 R32
      293 CALL                             R33 1 1
      294 JUMP                             ; [+1]
      295 MOVE                             R33 R32
      296 LOADB                            R34 0
      297 JUMPIFNOTEQKS                    R4 K3 ["ChooseStages"] ; [+2]
      299 MOVE                             R34 R31
      300 LOADNIL                          R35
      301 GETUPVAL                         R36 6
      302 CALL                             R36 0 1
      303 JUMPIFNOT                        R36 ; [+67]
      304 JUMPIFNOTEQKN                    R1 K42 [1] ; [+31]
      306 DUPTABLE                         R36 K48 [{["SetupType"] = "Platform", ["R15Plus"], ["NonHumanoidRigging"], ["PipelineStageSelect"]}]
      307 GETUPVAL                         R38 3
      308 GETTABLEKS                       R38 R38 K34 ["AdditionalJoints"]
      310 JUMPIFEQ                         R30 R38 ; [+2]
      312 LOADB                            R37 0 +1
      313 LOADB                            R37 1
      314 SETTABLEKS                       R37 R36 K45 ["R15Plus"]
      316 JUMPIFNOT                        R29 ; [+8]
      317 GETUPVAL                         R38 3
      318 GETTABLEKS                       R38 R38 K33 ["NonHumanoid"]
      320 JUMPIFEQ                         R30 R38 ; [+2]
      322 LOADB                            R37 0 +1
      323 LOADB                            R37 1
      324 JUMP                             ; [+1]
      325 LOADNIL                          R37
      326 SETTABLEKS                       R37 R36 K46 ["NonHumanoidRigging"]
      328 JUMPIFNOT                        R34 ; [+2]
      329 MOVE                             R37 R33
      330 JUMP                             ; [+1]
      331 LOADNIL                          R37
      332 SETTABLEKS                       R37 R36 K47 ["PipelineStageSelect"]
      334 MOVE                             R35 R36
      335 JUMP                             ; [+133]
      336 JUMPIFNOTEQKN                    R1 K49 [2] ; [+31]
      338 DUPTABLE                         R36 K51 [{["SetupType"] = "Development", ["R15Plus"], ["NonHumanoidRigging"], ["PipelineStageSelect"]}]
      339 GETUPVAL                         R38 3
      340 GETTABLEKS                       R38 R38 K34 ["AdditionalJoints"]
      342 JUMPIFEQ                         R30 R38 ; [+2]
      344 LOADB                            R37 0 +1
      345 LOADB                            R37 1
      346 SETTABLEKS                       R37 R36 K45 ["R15Plus"]
      348 JUMPIFNOT                        R29 ; [+8]
      349 GETUPVAL                         R38 3
      350 GETTABLEKS                       R38 R38 K33 ["NonHumanoid"]
      352 JUMPIFEQ                         R30 R38 ; [+2]
      354 LOADB                            R37 0 +1
      355 LOADB                            R37 1
      356 JUMP                             ; [+1]
      357 LOADNIL                          R37
      358 SETTABLEKS                       R37 R36 K46 ["NonHumanoidRigging"]
      360 JUMPIFNOT                        R34 ; [+2]
      361 MOVE                             R37 R33
      362 JUMP                             ; [+1]
      363 LOADNIL                          R37
      364 SETTABLEKS                       R37 R36 K47 ["PipelineStageSelect"]
      366 MOVE                             R35 R36
      367 JUMP                             ; [+101]
      368 DUPTABLE                         R36 K53 [{["SetupType"] = "Unspecified"}]
      369 MOVE                             R35 R36
      370 JUMP                             ; [+98]
      371 JUMPIFNOTEQKN                    R1 K42 [1] ; [+43]
      373 DUPTABLE                         R36 K58 [{["SetupType"] = "Platform", ["AlignFrontAngle"], ["R15Plus"], ["ClothingOnly"], ["EnableAdditionalHeadProcessing"], ["DecalToDynamicHead"], ["NonHumanoidRigging"], ["shouldCreateTemplateBody"]}]
      374 GETTABLEKS                       R37 R10 K2 ["enabled"]
      376 SETTABLEKS                       R37 R36 K54 ["AlignFrontAngle"]
      378 GETUPVAL                         R38 5
      379 CALL                             R38 0 1
      380 JUMPIFNOT                        R38 ; [+7]
      381 GETTABLEKS                       R37 R12 K2 ["enabled"]
      383 JUMPIFNOT                        R37 ; [+6]
      384 GETTABLEKS                       R38 R15 K2 ["enabled"]
      386 NOT                              R37 R38
      387 JUMP                             ; [+2]
      388 GETTABLEKS                       R37 R12 K2 ["enabled"]
      390 SETTABLEKS                       R37 R36 K45 ["R15Plus"]
      392 SETTABLEKS                       R25 R36 K55 ["ClothingOnly"]
      394 GETTABLEKS                       R37 R11 K2 ["enabled"]
      396 SETTABLEKS                       R37 R36 K56 ["EnableAdditionalHeadProcessing"]
      398 GETTABLEKS                       R37 R14 K2 ["enabled"]
      400 SETTABLEKS                       R37 R36 K57 ["DecalToDynamicHead"]
      402 GETUPVAL                         R38 5
      403 CALL                             R38 0 1
      404 JUMPIFNOT                        R38 ; [+3]
      405 GETTABLEKS                       R37 R15 K2 ["enabled"]
      407 JUMP                             ; [+1]
      408 LOADNIL                          R37
      409 SETTABLEKS                       R37 R36 K46 ["NonHumanoidRigging"]
      411 SETTABLEKS                       R26 R36 K22 ["shouldCreateTemplateBody"]
      413 MOVE                             R35 R36
      414 JUMP                             ; [+54]
      415 JUMPIFNOTEQKN                    R1 K49 [2] ; [+51]
      417 DUPTABLE                         R36 K60 [{["SetupType"] = "Development", ["AlignFrontAngle"], ["R15Plus"], ["DecimationOptions"], ["ClothingOnly"], ["EnableAdditionalHeadProcessing"], ["DecalToDynamicHead"], ["NonHumanoidRigging"], ["shouldCreateTemplateBody"]}]
      418 GETTABLEKS                       R37 R10 K2 ["enabled"]
      420 SETTABLEKS                       R37 R36 K54 ["AlignFrontAngle"]
      422 GETUPVAL                         R38 5
      423 CALL                             R38 0 1
      424 JUMPIFNOT                        R38 ; [+7]
      425 GETTABLEKS                       R37 R12 K2 ["enabled"]
      427 JUMPIFNOT                        R37 ; [+6]
      428 GETTABLEKS                       R38 R15 K2 ["enabled"]
      430 NOT                              R37 R38
      431 JUMP                             ; [+2]
      432 GETTABLEKS                       R37 R12 K2 ["enabled"]
      434 SETTABLEKS                       R37 R36 K45 ["R15Plus"]
      436 GETTABLEKS                       R38 R13 K2 ["enabled"]
      438 JUMPIFNOT                        R38 ; [+2]
      439 LOADK                            R37 K61 ["EverythingEnabled"]
      440 JUMP                             ; [+1]
      441 LOADK                            R37 K52 ["Unspecified"]
      442 SETTABLEKS                       R37 R36 K59 ["DecimationOptions"]
      444 SETTABLEKS                       R25 R36 K55 ["ClothingOnly"]
      446 GETTABLEKS                       R37 R11 K2 ["enabled"]
      448 SETTABLEKS                       R37 R36 K56 ["EnableAdditionalHeadProcessing"]
      450 GETTABLEKS                       R37 R14 K2 ["enabled"]
      452 SETTABLEKS                       R37 R36 K57 ["DecalToDynamicHead"]
      454 GETUPVAL                         R38 5
      455 CALL                             R38 0 1
      456 JUMPIFNOT                        R38 ; [+3]
      457 GETTABLEKS                       R37 R15 K2 ["enabled"]
      459 JUMP                             ; [+1]
      460 LOADNIL                          R37
      461 SETTABLEKS                       R37 R36 K46 ["NonHumanoidRigging"]
      463 SETTABLEKS                       R26 R36 K22 ["shouldCreateTemplateBody"]
      465 MOVE                             R35 R36
      466 JUMP                             ; [+2]
      467 DUPTABLE                         R36 K53 [{["SetupType"] = "Unspecified"}]
      468 MOVE                             R35 R36
      469 DUPTABLE                         R36 K67 [{"value", "set", "toggle", "options", "incrementCount", "decrementCount"}]
      470 GETUPVAL                         R38 6
      471 CALL                             R38 0 1
      472 JUMPIFNOT                        R38 ; [+14]
      473 DUPTABLE                         R37 K74 [{"setupType", "pipelineMode", "canChooseStages", "pipelineStageSelect", "savedPipelineStageSelect", "rigType"}]
      474 SETTABLEKS                       R1 R37 K68 ["setupType"]
      476 SETTABLEKS                       R4 R37 K69 ["pipelineMode"]
      478 SETTABLEKS                       R31 R37 K70 ["canChooseStages"]
      480 SETTABLEKS                       R33 R37 K71 ["pipelineStageSelect"]
      482 SETTABLEKS                       R32 R37 K72 ["savedPipelineStageSelect"]
      484 SETTABLEKS                       R30 R37 K73 ["rigType"]
      486 JUMP                             ; [+33]
      487 DUPTABLE                         R37 K80 [{"setupType", "pipelineMode", "canChooseStages", "pipelineStageSelect", "savedPipelineStageSelect", "alignFrontAngle", "enableAdditionalHeadProcessing", "customHumanoid", "reduceTriangles", "decalToDynamicHead", "rigType"}]
      488 SETTABLEKS                       R1 R37 K68 ["setupType"]
      490 SETTABLEKS                       R4 R37 K69 ["pipelineMode"]
      492 SETTABLEKS                       R31 R37 K70 ["canChooseStages"]
      494 SETTABLEKS                       R33 R37 K71 ["pipelineStageSelect"]
      496 SETTABLEKS                       R32 R37 K72 ["savedPipelineStageSelect"]
      498 GETTABLEKS                       R38 R10 K2 ["enabled"]
      500 SETTABLEKS                       R38 R37 K75 ["alignFrontAngle"]
      502 GETTABLEKS                       R38 R11 K2 ["enabled"]
      504 SETTABLEKS                       R38 R37 K76 ["enableAdditionalHeadProcessing"]
      506 GETTABLEKS                       R38 R12 K2 ["enabled"]
      508 SETTABLEKS                       R38 R37 K77 ["customHumanoid"]
      510 GETTABLEKS                       R38 R13 K2 ["enabled"]
      512 SETTABLEKS                       R38 R37 K78 ["reduceTriangles"]
      514 GETTABLEKS                       R38 R14 K2 ["enabled"]
      516 SETTABLEKS                       R38 R37 K79 ["decalToDynamicHead"]
      518 SETTABLEKS                       R30 R37 K73 ["rigType"]
      520 SETTABLEKS                       R37 R36 K62 ["value"]
      522 DUPTABLE                         R37 K81 [{"setupType", "pipelineMode", "rigType"}]
      523 SETTABLEKS                       R2 R37 K68 ["setupType"]
      525 SETTABLEKS                       R5 R37 K69 ["pipelineMode"]
      527 JUMPIFEQKNIL                     R30 ; [+3]
      529 MOVE                             R38 R16
      530 JUMP                             ; [+1]
      531 LOADNIL                          R38
      532 SETTABLEKS                       R38 R37 K73 ["rigType"]
      534 SETTABLEKS                       R37 R36 K6 ["set"]
      536 DUPTABLE                         R37 K86 [{"enableCaging", "enableR15Split", "enableFACSShim", "enableImproveFacialCaging", "alignFrontAngle", "enableAdditionalHeadProcessing", "customHumanoid", "reduceTriangles", "decalToDynamicHead"}]
      537 GETTABLEKS                       R38 R6 K63 ["toggle"]
      539 SETTABLEKS                       R38 R37 K82 ["enableCaging"]
      541 GETTABLEKS                       R38 R7 K63 ["toggle"]
      543 SETTABLEKS                       R38 R37 K83 ["enableR15Split"]
      545 GETTABLEKS                       R38 R8 K63 ["toggle"]
      547 SETTABLEKS                       R38 R37 K84 ["enableFACSShim"]
      549 GETTABLEKS                       R38 R9 K63 ["toggle"]
      551 SETTABLEKS                       R38 R37 K85 ["enableImproveFacialCaging"]
      553 GETTABLEKS                       R38 R10 K63 ["toggle"]
      555 SETTABLEKS                       R38 R37 K75 ["alignFrontAngle"]
      557 GETTABLEKS                       R38 R11 K63 ["toggle"]
      559 SETTABLEKS                       R38 R37 K76 ["enableAdditionalHeadProcessing"]
      561 GETTABLEKS                       R38 R12 K63 ["toggle"]
      563 SETTABLEKS                       R38 R37 K77 ["customHumanoid"]
      565 GETTABLEKS                       R38 R13 K63 ["toggle"]
      567 SETTABLEKS                       R38 R37 K78 ["reduceTriangles"]
      569 GETTABLEKS                       R38 R14 K63 ["toggle"]
      571 SETTABLEKS                       R38 R37 K79 ["decalToDynamicHead"]
      573 SETTABLEKS                       R37 R36 K63 ["toggle"]
      575 DUPTABLE                         R37 K89 [{"settings", "info"}]
      576 SETTABLEKS                       R35 R37 K87 ["settings"]
      578 SETTABLEKS                       R28 R37 K88 ["info"]
      580 SETTABLEKS                       R37 R36 K64 ["options"]
      582 SETTABLEKS                       R23 R36 K65 ["incrementCount"]
      584 SETTABLEKS                       R24 R36 K66 ["decrementCount"]
      586 GETUPVAL                         R37 2
      587 GETTABLEKS                       R37 R37 K90 ["createElement"]
      589 GETUPVAL                         R38 9
      590 GETTABLEKS                       R38 R38 K91 ["Provider"]
      592 DUPTABLE                         R39 K92 [{"value"}]
      593 SETTABLEKS                       R36 R39 K62 ["value"]
      595 GETTABLEKS                       R40 R0 K93 ["children"]
      597 CALL                             R37 3 -1
      598 RETURN                           R37 -1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["AssetClassificationUtils"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K8 ["Src"]
       34 GETTABLEKS                       R5 R5 K10 ["Util"]
       36 GETTABLEKS                       R5 R5 K12 ["AutoSetupStageSelection"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K8 ["Src"]
       43 GETTABLEKS                       R6 R6 K10 ["Util"]
       45 GETTABLEKS                       R6 R6 K13 ["createUnimplemented"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K8 ["Src"]
       52 GETTABLEKS                       R7 R7 K14 ["Flags"]
       54 GETTABLEKS                       R7 R7 K15 ["getEngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K8 ["Src"]
       61 GETTABLEKS                       R8 R8 K14 ["Flags"]
       63 GETTABLEKS                       R8 R8 K16 ["getEngineFeatureAvatarAutosetupPipelineStageSelectOption"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K8 ["Src"]
       70 GETTABLEKS                       R9 R9 K14 ["Flags"]
       72 GETTABLEKS                       R9 R9 K17 ["getFFlagAvatarPreviewerModularAutoSetup"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K8 ["Src"]
       79 GETTABLEKS                       R10 R10 K18 ["Hooks"]
       81 GETTABLEKS                       R10 R10 K19 ["useIncrementedState"]
       83 CALL                             R9 1 1
       84 GETIMPORT                        R10 K5 [require]
       86 GETTABLEKS                       R11 R0 K8 ["Src"]
       88 GETTABLEKS                       R11 R11 K18 ["Hooks"]
       90 GETTABLEKS                       R11 R11 K20 ["usePluginSetting"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K5 [require]
       95 GETTABLEKS                       R12 R0 K8 ["Src"]
       97 GETTABLEKS                       R12 R12 K18 ["Hooks"]
       99 GETTABLEKS                       R12 R12 K21 ["useTogglePluginSetting"]
      101 CALL                             R11 1 1
      102 GETIMPORT                        R12 K24 [table.freeze]
      104 DUPTABLE                         R13 K31 [{["Standard"] = 1, ["AdditionalJoints"] = 2, ["NonHumanoid"] = 3}]
      105 CALL                             R12 1 1
      106 DUPTABLE                         R13 K38 [{"value", "set", "toggle", "options", "incrementCount", "decrementCount"}]
      107 DUPTABLE                         R14 K47 [{["setupType"] = 0, ["pipelineMode"] = "FullSetup", ["canChooseStages"] = False, ["pipelineStageSelect"], ["savedPipelineStageSelect"]}]
      108 DUPTABLE                         R15 K53 [{["EnableCaging"] = True, ["EnableR15Split"] = True, ["EnableFACSShim"] = True, ["EnableImproveFacialCaging"] = True}]
      109 SETTABLEKS                       R15 R14 K45 ["pipelineStageSelect"]
      111 DUPTABLE                         R15 K53 [{["EnableCaging"] = True, ["EnableR15Split"] = True, ["EnableFACSShim"] = True, ["EnableImproveFacialCaging"] = True}]
      112 SETTABLEKS                       R15 R14 K46 ["savedPipelineStageSelect"]
      114 SETTABLEKS                       R14 R13 K32 ["value"]
      116 DUPTABLE                         R14 K54 [{"setupType", "pipelineMode"}]
      117 MOVE                             R15 R5
      118 LOADK                            R16 K55 ["setSetupType"]
      119 CALL                             R15 1 1
      120 SETTABLEKS                       R15 R14 K39 ["setupType"]
      122 MOVE                             R15 R5
      123 LOADK                            R16 K56 ["setPipelineMode"]
      124 CALL                             R15 1 1
      125 SETTABLEKS                       R15 R14 K41 ["pipelineMode"]
      127 SETTABLEKS                       R14 R13 K33 ["set"]
      129 DUPTABLE                         R14 K66 [{"enableCaging", "enableR15Split", "enableFACSShim", "enableImproveFacialCaging", "alignFrontAngle", "enableAdditionalHeadProcessing", "customHumanoid", "reduceTriangles", "decalToDynamicHead"}]
      130 MOVE                             R15 R5
      131 LOADK                            R16 K67 ["toggleEnableCaging"]
      132 CALL                             R15 1 1
      133 SETTABLEKS                       R15 R14 K57 ["enableCaging"]
      135 MOVE                             R15 R5
      136 LOADK                            R16 K68 ["toggleEnableR15Split"]
      137 CALL                             R15 1 1
      138 SETTABLEKS                       R15 R14 K58 ["enableR15Split"]
      140 MOVE                             R15 R5
      141 LOADK                            R16 K69 ["toggleEnableFACSShim"]
      142 CALL                             R15 1 1
      143 SETTABLEKS                       R15 R14 K59 ["enableFACSShim"]
      145 MOVE                             R15 R5
      146 LOADK                            R16 K70 ["toggleEnableImproveFacialCaging"]
      147 CALL                             R15 1 1
      148 SETTABLEKS                       R15 R14 K60 ["enableImproveFacialCaging"]
      150 MOVE                             R15 R5
      151 LOADK                            R16 K61 ["alignFrontAngle"]
      152 CALL                             R15 1 1
      153 SETTABLEKS                       R15 R14 K61 ["alignFrontAngle"]
      155 MOVE                             R15 R5
      156 LOADK                            R16 K62 ["enableAdditionalHeadProcessing"]
      157 CALL                             R15 1 1
      158 SETTABLEKS                       R15 R14 K62 ["enableAdditionalHeadProcessing"]
      160 MOVE                             R15 R5
      161 LOADK                            R16 K71 ["toggleCustomHumanoid"]
      162 CALL                             R15 1 1
      163 SETTABLEKS                       R15 R14 K63 ["customHumanoid"]
      165 MOVE                             R15 R5
      166 LOADK                            R16 K72 ["toggleReduceTriangles"]
      167 CALL                             R15 1 1
      168 SETTABLEKS                       R15 R14 K64 ["reduceTriangles"]
      170 MOVE                             R15 R5
      171 LOADK                            R16 K65 ["decalToDynamicHead"]
      172 CALL                             R15 1 1
      173 SETTABLEKS                       R15 R14 K65 ["decalToDynamicHead"]
      175 SETTABLEKS                       R14 R13 K34 ["toggle"]
      177 DUPTABLE                         R14 K75 [{"settings", "info"}]
      178 DUPTABLE                         R15 K78 [{["SetupType"] = "Unspecified"}]
      179 SETTABLEKS                       R15 R14 K73 ["settings"]
      181 DUPTABLE                         R15 K80 [{"assetClassification"}]
      182 DUPTABLE                         R16 K87 [{["bodyCount"] = 0, ["layeredCount"] = 0, ["eyeLayeredCount"] = 0, ["rigidCount"] = 0, ["avatarCount"] = 0, ["unselectedCount"] = 0}]
      183 SETTABLEKS                       R16 R15 K79 ["assetClassification"]
      185 SETTABLEKS                       R15 R14 K74 ["info"]
      187 SETTABLEKS                       R14 R13 K35 ["options"]
      189 MOVE                             R14 R5
      190 LOADK                            R15 K36 ["incrementCount"]
      191 CALL                             R14 1 1
      192 SETTABLEKS                       R14 R13 K36 ["incrementCount"]
      194 MOVE                             R14 R5
      195 LOADK                            R15 K37 ["decrementCount"]
      196 CALL                             R14 1 1
      197 SETTABLEKS                       R14 R13 K37 ["decrementCount"]
      199 GETTABLEKS                       R14 R1 K88 ["createContext"]
      201 MOVE                             R15 R13
      202 CALL                             R14 1 1
      203 DUPCLOSURE                       R15 K89 [PROTO_4]
      204 CAPTURE                          VAL R10
      205 CAPTURE                          VAL R11
      206 CAPTURE                          VAL R1
      207 CAPTURE                          VAL R12
      208 CAPTURE                          VAL R9
      209 CAPTURE                          VAL R6
      210 CAPTURE                          VAL R8
      211 CAPTURE                          VAL R7
      212 CAPTURE                          VAL R4
      213 CAPTURE                          VAL R14
      214 DUPTABLE                         R16 K93 [{"Context", "Provider", "RIG_TYPE"}]
      215 SETTABLEKS                       R14 R16 K90 ["Context"]
      217 SETTABLEKS                       R15 R16 K91 ["Provider"]
      219 SETTABLEKS                       R12 R16 K92 ["RIG_TYPE"]
      221 RETURN                           R16 1
