PROTO_0:
        0 GETIMPORT                        R1 K2 [string.match]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["^%s*([^=]+)%s*=%s*([^=]+)%s*$"]
        4 CALL                             R1 2 2
        5 JUMPIFNOT                        R1 ; [+30]
        6 JUMPIFNOT                        R2 ; [+29]
        7 GETIMPORT                        R3 K2 [string.match]
        9 MOVE                             R4 R1
       10 LOADK                            R5 K4 ["^%s*(.-)%s*$"]
       11 CALL                             R3 2 1
       12 MOVE                             R1 R3
       13 GETIMPORT                        R3 K2 [string.match]
       15 MOVE                             R4 R2
       16 LOADK                            R5 K4 ["^%s*(.-)%s*$"]
       17 CALL                             R3 2 1
       18 MOVE                             R2 R3
       19 JUMPIFEQKS                       R1 K5 [""] ; [+16]
       21 JUMPIFEQKS                       R2 K5 [""] ; [+14]
       23 GETUPVAL                         R4 0
       24 DUPTABLE                         R5 K8 [{"toolName", "widgetType"}]
       25 SETTABLEKS                       R1 R5 K6 ["toolName"]
       27 SETTABLEKS                       R2 R5 K7 ["widgetType"]
       29 FASTCALL2                        TABLE_INSERT R4 R5 ; [+3]
       31 GETIMPORT                        R3 K11 [table.insert]
       33 CALL                             R3 2 0
       34 LOADB                            R3 1
       35 RETURN                           R3 1
       36 LOADB                            R3 0
       37 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FStringAssistantToolWidgetMappings"]
        3 NEWTABLE                         R1 0 0
        5 JUMPIFNOTEQKS                    R0 K1 [""] ; [+2]
        7 RETURN                           R1 1
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          VAL R1
       10 GETIMPORT                        R3 K4 [string.gmatch]
       12 MOVE                             R4 R0
       13 LOADK                            R5 K5 ["[^,]+"]
       14 CALL                             R3 2 3
       15 FORGPREP                         R3
       16 MOVE                             R8 R2
       17 MOVE                             R9 R6
       18 CALL                             R8 1 1
       19 JUMPIF                           R8 ; [+12]
       20 GETUPVAL                         R9 0
       21 GETTABLEKS                       R9 R9 K6 ["FFlagDebugLogAssistantUI"]
       23 JUMPIFNOT                        R9 ; [+8]
       24 GETIMPORT                        R9 K8 [warn]
       26 LOADK                            R10 K9 ["[registerToolWidgetMappings] Invalid FString mapping format: \"%*\""]
       27 MOVE                             R12 R6
       28 NAMECALL                         R10 R10 K10 ["format"]
       30 CALL                             R10 2 1
       31 CALL                             R9 1 0
       32 FORGLOOP                         R3 1 ; [-17]
       34 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["add"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["OpenPlugin"]
        6 LOADNIL                          R2
        7 GETUPVAL                         R3 2
        8 CALL                             R0 3 0
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K0 ["add"]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K2 ["AnimationFromVideo"]
       15 LOADNIL                          R2
       16 GETUPVAL                         R3 2
       17 CALL                             R0 3 0
       18 GETUPVAL                         R0 0
       19 GETTABLEKS                       R0 R0 K0 ["add"]
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K3 ["AnimationGen"]
       24 GETUPVAL                         R2 3
       25 GETTABLEKS                       R2 R2 K4 ["Type"]
       27 GETUPVAL                         R3 2
       28 CALL                             R0 3 0
       29 GETUPVAL                         R0 0
       30 GETTABLEKS                       R0 R0 K0 ["add"]
       32 GETUPVAL                         R1 1
       33 GETTABLEKS                       R1 R1 K5 ["AskInput"]
       35 GETUPVAL                         R2 4
       36 GETTABLEKS                       R2 R2 K4 ["Type"]
       38 GETUPVAL                         R3 2
       39 CALL                             R0 3 0
       40 GETUPVAL                         R0 0
       41 GETTABLEKS                       R0 R0 K0 ["add"]
       43 GETUPVAL                         R1 1
       44 GETTABLEKS                       R1 R1 K6 ["AssetInsert"]
       46 GETUPVAL                         R2 5
       47 GETTABLEKS                       R2 R2 K4 ["Type"]
       49 GETUPVAL                         R3 2
       50 CALL                             R0 3 0
       51 GETUPVAL                         R0 0
       52 GETTABLEKS                       R0 R0 K0 ["add"]
       54 GETUPVAL                         R1 1
       55 GETTABLEKS                       R1 R1 K7 ["AssetSearch"]
       57 GETUPVAL                         R2 6
       58 GETTABLEKS                       R2 R2 K4 ["Type"]
       60 GETUPVAL                         R3 2
       61 CALL                             R0 3 0
       62 GETUPVAL                         R0 0
       63 GETTABLEKS                       R0 R0 K0 ["add"]
       65 GETUPVAL                         R1 1
       66 GETTABLEKS                       R1 R1 K8 ["AvatarAutoSetup"]
       68 GETUPVAL                         R2 7
       69 GETTABLEKS                       R2 R2 K4 ["Type"]
       71 GETUPVAL                         R3 2
       72 CALL                             R0 3 0
       73 GETUPVAL                         R0 0
       74 GETTABLEKS                       R0 R0 K0 ["add"]
       76 GETUPVAL                         R1 1
       77 GETTABLEKS                       R1 R1 K9 ["AvatarGen"]
       79 LOADNIL                          R2
       80 GETUPVAL                         R3 2
       81 CALL                             R0 3 0
       82 GETUPVAL                         R0 0
       83 GETTABLEKS                       R0 R0 K0 ["add"]
       85 GETUPVAL                         R1 1
       86 GETTABLEKS                       R1 R1 K10 ["BestPractices"]
       88 LOADNIL                          R2
       89 GETUPVAL                         R3 2
       90 CALL                             R0 3 0
       91 GETUPVAL                         R0 0
       92 GETTABLEKS                       R0 R0 K0 ["add"]
       94 GETUPVAL                         R1 1
       95 GETTABLEKS                       R1 R1 K11 ["BranchService"]
       97 LOADNIL                          R2
       98 GETUPVAL                         R3 2
       99 CALL                             R0 3 0
      100 GETUPVAL                         R0 0
      101 GETTABLEKS                       R0 R0 K0 ["add"]
      103 GETUPVAL                         R1 1
      104 GETTABLEKS                       R1 R1 K12 ["CapturePluginGui"]
      106 GETUPVAL                         R3 8
      107 GETTABLEKS                       R3 R3 K13 ["FFlagAssistantCapturePluginGuiTool"]
      109 JUMPIFNOT                        R3 ; [+4]
      110 GETUPVAL                         R2 9
      111 GETTABLEKS                       R2 R2 K4 ["Type"]
      113 JUMP                             ; [+1]
      114 LOADNIL                          R2
      115 GETUPVAL                         R3 2
      116 CALL                             R0 3 0
      117 GETUPVAL                         R0 0
      118 GETTABLEKS                       R0 R0 K0 ["add"]
      120 GETUPVAL                         R1 1
      121 GETTABLEKS                       R1 R1 K14 ["CharacterNavigation"]
      123 LOADNIL                          R2
      124 GETUPVAL                         R3 2
      125 CALL                             R0 3 0
      126 GETUPVAL                         R0 0
      127 GETTABLEKS                       R0 R0 K0 ["add"]
      129 GETUPVAL                         R1 1
      130 GETTABLEKS                       R1 R1 K15 ["CompleteTodoItems"]
      132 GETUPVAL                         R2 10
      133 GETUPVAL                         R3 2
      134 CALL                             R0 3 0
      135 GETUPVAL                         R0 0
      136 GETTABLEKS                       R0 R0 K0 ["add"]
      138 GETUPVAL                         R1 1
      139 GETTABLEKS                       R1 R1 K16 ["CreateSkill"]
      141 GETUPVAL                         R2 11
      142 GETTABLEKS                       R2 R2 K4 ["Type"]
      144 GETUPVAL                         R3 2
      145 CALL                             R0 3 0
      146 GETUPVAL                         R0 0
      147 GETTABLEKS                       R0 R0 K0 ["add"]
      149 GETUPVAL                         R1 1
      150 GETTABLEKS                       R1 R1 K17 ["EditSkill"]
      152 GETUPVAL                         R2 11
      153 GETTABLEKS                       R2 R2 K4 ["Type"]
      155 GETUPVAL                         R3 2
      156 CALL                             R0 3 0
      157 GETUPVAL                         R0 0
      158 GETTABLEKS                       R0 R0 K0 ["add"]
      160 GETUPVAL                         R1 1
      161 GETTABLEKS                       R1 R1 K18 ["ExecuteLuau"]
      163 GETUPVAL                         R2 12
      164 GETTABLEKS                       R2 R2 K4 ["Type"]
      166 GETUPVAL                         R3 2
      167 CALL                             R0 3 0
      168 GETUPVAL                         R0 0
      169 GETTABLEKS                       R0 R0 K0 ["add"]
      171 GETUPVAL                         R1 1
      172 GETTABLEKS                       R1 R1 K19 ["FileSearch"]
      174 GETUPVAL                         R2 13
      175 GETTABLEKS                       R2 R2 K4 ["Type"]
      177 GETUPVAL                         R3 2
      178 CALL                             R0 3 0
      179 GETUPVAL                         R0 0
      180 GETTABLEKS                       R0 R0 K0 ["add"]
      182 GETUPVAL                         R1 1
      183 GETTABLEKS                       R1 R1 K20 ["FinalizePlan"]
      185 GETUPVAL                         R2 14
      186 GETTABLEKS                       R2 R2 K4 ["Type"]
      188 GETUPVAL                         R3 2
      189 CALL                             R0 3 0
      190 GETUPVAL                         R0 0
      191 GETTABLEKS                       R0 R0 K0 ["add"]
      193 GETUPVAL                         R1 1
      194 GETTABLEKS                       R1 R1 K21 ["FromHistory"]
      196 GETUPVAL                         R2 15
      197 GETTABLEKS                       R2 R2 K4 ["Type"]
      199 GETUPVAL                         R3 2
      200 CALL                             R0 3 0
      201 GETUPVAL                         R0 0
      202 GETTABLEKS                       R0 R0 K0 ["add"]
      204 GETUPVAL                         R1 1
      205 GETTABLEKS                       R1 R1 K22 ["GameTree"]
      207 GETUPVAL                         R2 16
      208 GETTABLEKS                       R2 R2 K4 ["Type"]
      210 GETUPVAL                         R3 2
      211 CALL                             R0 3 0
      212 GETUPVAL                         R0 0
      213 GETTABLEKS                       R0 R0 K0 ["add"]
      215 GETUPVAL                         R1 1
      216 GETTABLEKS                       R1 R1 K23 ["GenerateScene"]
      218 LOADNIL                          R2
      219 GETUPVAL                         R3 2
      220 CALL                             R0 3 0
      221 GETUPVAL                         R0 0
      222 GETTABLEKS                       R0 R0 K0 ["add"]
      224 GETUPVAL                         R1 1
      225 GETTABLEKS                       R1 R1 K24 ["GetConsoleOutput"]
      227 LOADNIL                          R2
      228 GETUPVAL                         R3 2
      229 CALL                             R0 3 0
      230 GETUPVAL                         R0 0
      231 GETTABLEKS                       R0 R0 K0 ["add"]
      233 GETUPVAL                         R1 1
      234 GETTABLEKS                       R1 R1 K25 ["GetStudioState"]
      236 LOADNIL                          R2
      237 GETUPVAL                         R3 2
      238 CALL                             R0 3 0
      239 GETUPVAL                         R0 0
      240 GETTABLEKS                       R0 R0 K0 ["add"]
      242 GETUPVAL                         R1 1
      243 GETTABLEKS                       R1 R1 K26 ["GrepSearch"]
      245 GETUPVAL                         R2 17
      246 GETTABLEKS                       R2 R2 K4 ["Type"]
      248 GETUPVAL                         R3 2
      249 CALL                             R0 3 0
      250 GETUPVAL                         R0 0
      251 GETTABLEKS                       R0 R0 K0 ["add"]
      253 GETUPVAL                         R1 1
      254 GETTABLEKS                       R1 R1 K27 ["HttpGet"]
      256 GETUPVAL                         R2 18
      257 GETTABLEKS                       R2 R2 K4 ["Type"]
      259 GETUPVAL                         R3 2
      260 CALL                             R0 3 0
      261 GETUPVAL                         R0 0
      262 GETTABLEKS                       R0 R0 K0 ["add"]
      264 GETUPVAL                         R1 1
      265 GETTABLEKS                       R1 R1 K28 ["InspectInstance"]
      267 GETUPVAL                         R2 19
      268 GETTABLEKS                       R2 R2 K4 ["Type"]
      270 GETUPVAL                         R3 2
      271 CALL                             R0 3 0
      272 GETUPVAL                         R0 0
      273 GETTABLEKS                       R0 R0 K0 ["add"]
      275 GETUPVAL                         R1 1
      276 GETTABLEKS                       R1 R1 K29 ["JobWait"]
      278 GETUPVAL                         R2 20
      279 GETTABLEKS                       R2 R2 K4 ["Type"]
      281 GETUPVAL                         R3 2
      282 CALL                             R0 3 0
      283 GETUPVAL                         R0 0
      284 GETTABLEKS                       R0 R0 K0 ["add"]
      286 GETUPVAL                         R1 1
      287 GETTABLEKS                       R1 R1 K30 ["MaterialGen"]
      289 GETUPVAL                         R2 21
      290 GETTABLEKS                       R2 R2 K4 ["Type"]
      292 GETUPVAL                         R3 2
      293 CALL                             R0 3 0
      294 GETUPVAL                         R0 0
      295 GETTABLEKS                       R0 R0 K0 ["add"]
      297 GETUPVAL                         R1 1
      298 GETTABLEKS                       R1 R1 K31 ["MeshGen"]
      300 GETUPVAL                         R2 22
      301 GETTABLEKS                       R2 R2 K4 ["Type"]
      303 GETUPVAL                         R3 2
      304 CALL                             R0 3 0
      305 GETUPVAL                         R0 0
      306 GETTABLEKS                       R0 R0 K0 ["add"]
      308 GETUPVAL                         R1 1
      309 GETTABLEKS                       R1 R1 K32 ["SegmentMesh"]
      311 GETUPVAL                         R3 8
      312 GETTABLEKS                       R3 R3 K33 ["FFlagAssistantSegmentMeshTool"]
      314 JUMPIFNOT                        R3 ; [+4]
      315 GETUPVAL                         R2 23
      316 GETTABLEKS                       R2 R2 K4 ["Type"]
      318 JUMP                             ; [+1]
      319 LOADNIL                          R2
      320 GETUPVAL                         R3 2
      321 CALL                             R0 3 0
      322 GETUPVAL                         R0 0
      323 GETTABLEKS                       R0 R0 K0 ["add"]
      325 GETUPVAL                         R1 1
      326 GETTABLEKS                       R1 R1 K34 ["TextureGen"]
      328 GETUPVAL                         R3 8
      329 GETTABLEKS                       R3 R3 K35 ["FFlagAssistantTextureGenTool"]
      331 JUMPIFNOT                        R3 ; [+4]
      332 GETUPVAL                         R2 24
      333 GETTABLEKS                       R2 R2 K4 ["Type"]
      335 JUMP                             ; [+1]
      336 LOADNIL                          R2
      337 GETUPVAL                         R3 2
      338 CALL                             R0 3 0
      339 GETUPVAL                         R0 0
      340 GETTABLEKS                       R0 R0 K0 ["add"]
      342 GETUPVAL                         R1 1
      343 GETTABLEKS                       R1 R1 K36 ["MultiEdit"]
      345 LOADNIL                          R2
      346 GETUPVAL                         R3 2
      347 CALL                             R0 3 0
      348 GETUPVAL                         R0 0
      349 GETTABLEKS                       R0 R0 K0 ["add"]
      351 GETUPVAL                         R1 1
      352 GETTABLEKS                       R1 R1 K37 ["MultiPlayerAgentsCommunication"]
      354 LOADNIL                          R2
      355 GETUPVAL                         R3 2
      356 CALL                             R0 3 0
      357 GETUPVAL                         R0 0
      358 GETTABLEKS                       R0 R0 K0 ["add"]
      360 GETUPVAL                         R1 1
      361 GETTABLEKS                       R1 R1 K38 ["OpenCloudInvoke"]
      363 LOADNIL                          R2
      364 GETUPVAL                         R3 2
      365 CALL                             R0 3 0
      366 GETUPVAL                         R0 0
      367 GETTABLEKS                       R0 R0 K0 ["add"]
      369 GETUPVAL                         R1 1
      370 GETTABLEKS                       R1 R1 K39 ["PlaytestLook"]
      372 LOADNIL                          R2
      373 GETUPVAL                         R3 2
      374 CALL                             R0 3 0
      375 GETUPVAL                         R0 0
      376 GETTABLEKS                       R0 R0 K0 ["add"]
      378 GETUPVAL                         R1 1
      379 GETTABLEKS                       R1 R1 K40 ["PrimitiveGen"]
      381 GETUPVAL                         R2 25
      382 GETTABLEKS                       R2 R2 K4 ["Type"]
      384 GETUPVAL                         R3 2
      385 CALL                             R0 3 0
      386 GETUPVAL                         R0 0
      387 GETTABLEKS                       R0 R0 K0 ["add"]
      389 GETUPVAL                         R1 1
      390 GETTABLEKS                       R1 R1 K41 ["QuestionAnswer"]
      392 GETUPVAL                         R2 26
      393 GETTABLEKS                       R2 R2 K4 ["Type"]
      395 GETUPVAL                         R3 2
      396 CALL                             R0 3 0
      397 GETUPVAL                         R0 0
      398 GETTABLEKS                       R0 R0 K0 ["add"]
      400 GETUPVAL                         R1 1
      401 GETTABLEKS                       R1 R1 K42 ["ReadFile"]
      403 GETUPVAL                         R2 27
      404 GETTABLEKS                       R2 R2 K4 ["Type"]
      406 GETUPVAL                         R3 2
      407 CALL                             R0 3 0
      408 GETUPVAL                         R0 0
      409 GETTABLEKS                       R0 R0 K0 ["add"]
      411 GETUPVAL                         R1 1
      412 GETTABLEKS                       R1 R1 K43 ["SavePlace"]
      414 LOADNIL                          R2
      415 GETUPVAL                         R3 2
      416 CALL                             R0 3 0
      417 GETUPVAL                         R0 0
      418 GETTABLEKS                       R0 R0 K0 ["add"]
      420 GETUPVAL                         R1 1
      421 GETTABLEKS                       R1 R1 K44 ["ScreenCapture"]
      423 GETUPVAL                         R2 9
      424 GETTABLEKS                       R2 R2 K4 ["Type"]
      426 GETUPVAL                         R3 2
      427 CALL                             R0 3 0
      428 GETUPVAL                         R0 0
      429 GETTABLEKS                       R0 R0 K0 ["add"]
      431 GETUPVAL                         R1 1
      432 GETTABLEKS                       R1 R1 K45 ["Skill"]
      434 GETUPVAL                         R2 28
      435 GETTABLEKS                       R2 R2 K4 ["Type"]
      437 GETUPVAL                         R3 2
      438 CALL                             R0 3 0
      439 GETUPVAL                         R0 0
      440 GETTABLEKS                       R0 R0 K0 ["add"]
      442 GETUPVAL                         R1 1
      443 GETTABLEKS                       R1 R1 K46 ["StartMultiPlayerAgents"]
      445 LOADNIL                          R2
      446 GETUPVAL                         R3 2
      447 CALL                             R0 3 0
      448 GETUPVAL                         R0 0
      449 GETTABLEKS                       R0 R0 K0 ["add"]
      451 GETUPVAL                         R1 1
      452 GETTABLEKS                       R1 R1 K47 ["StartStopPlay"]
      454 LOADNIL                          R2
      455 GETUPVAL                         R3 2
      456 CALL                             R0 3 0
      457 GETUPVAL                         R0 0
      458 GETTABLEKS                       R0 R0 K0 ["add"]
      460 GETUPVAL                         R1 1
      461 GETTABLEKS                       R1 R1 K48 ["StopMultiPlayerAgents"]
      463 LOADNIL                          R2
      464 GETUPVAL                         R3 2
      465 CALL                             R0 3 0
      466 GETUPVAL                         R0 0
      467 GETTABLEKS                       R0 R0 K0 ["add"]
      469 GETUPVAL                         R1 1
      470 GETTABLEKS                       R1 R1 K49 ["StoreImage"]
      472 LOADNIL                          R2
      473 GETUPVAL                         R3 2
      474 CALL                             R0 3 0
      475 GETUPVAL                         R0 0
      476 GETTABLEKS                       R0 R0 K0 ["add"]
      478 GETUPVAL                         R1 1
      479 GETTABLEKS                       R1 R1 K50 ["Subagent"]
      481 GETUPVAL                         R2 29
      482 GETTABLEKS                       R2 R2 K4 ["Type"]
      484 GETUPVAL                         R3 2
      485 CALL                             R0 3 0
      486 GETUPVAL                         R0 0
      487 GETTABLEKS                       R0 R0 K0 ["add"]
      489 GETUPVAL                         R1 1
      490 GETTABLEKS                       R1 R1 K51 ["UpdatePlan"]
      492 GETUPVAL                         R2 10
      493 GETUPVAL                         R3 2
      494 CALL                             R0 3 0
      495 GETUPVAL                         R0 0
      496 GETTABLEKS                       R0 R0 K0 ["add"]
      498 GETUPVAL                         R1 1
      499 GETTABLEKS                       R1 R1 K52 ["UploadImage"]
      501 LOADNIL                          R2
      502 GETUPVAL                         R3 2
      503 CALL                             R0 3 0
      504 GETUPVAL                         R0 0
      505 GETTABLEKS                       R0 R0 K0 ["add"]
      507 GETUPVAL                         R1 1
      508 GETTABLEKS                       R1 R1 K53 ["UserKeyboardInput"]
      510 LOADNIL                          R2
      511 GETUPVAL                         R3 2
      512 CALL                             R0 3 0
      513 GETUPVAL                         R0 0
      514 GETTABLEKS                       R0 R0 K0 ["add"]
      516 GETUPVAL                         R1 1
      517 GETTABLEKS                       R1 R1 K54 ["UserMouseInput"]
      519 LOADNIL                          R2
      520 GETUPVAL                         R3 2
      521 CALL                             R0 3 0
      522 GETUPVAL                         R0 0
      523 GETTABLEKS                       R0 R0 K0 ["add"]
      525 GETUPVAL                         R1 1
      526 GETTABLEKS                       R1 R1 K55 ["VideoCapture"]
      528 LOADNIL                          R2
      529 GETUPVAL                         R3 2
      530 CALL                             R0 3 0
      531 GETUPVAL                         R0 0
      532 GETTABLEKS                       R0 R0 K0 ["add"]
      534 GETUPVAL                         R1 1
      535 GETTABLEKS                       R1 R1 K56 ["WaitForMultiPlayerAgentsCommunication"]
      537 LOADNIL                          R2
      538 GETUPVAL                         R3 2
      539 CALL                             R0 3 0
      540 GETUPVAL                         R0 0
      541 GETTABLEKS                       R0 R0 K0 ["add"]
      543 GETUPVAL                         R1 1
      544 GETTABLEKS                       R1 R1 K57 ["ListPluginActions"]
      546 LOADNIL                          R2
      547 GETUPVAL                         R3 2
      548 CALL                             R0 3 0
      549 GETUPVAL                         R0 0
      550 GETTABLEKS                       R0 R0 K0 ["add"]
      552 GETUPVAL                         R1 1
      553 GETTABLEKS                       R1 R1 K58 ["ListPluginGuis"]
      555 LOADNIL                          R2
      556 GETUPVAL                         R3 2
      557 CALL                             R0 3 0
      558 GETUPVAL                         R0 0
      559 GETTABLEKS                       R0 R0 K0 ["add"]
      561 GETUPVAL                         R1 1
      562 GETTABLEKS                       R1 R1 K59 ["ListRobloxStudios"]
      564 GETUPVAL                         R2 10
      565 GETUPVAL                         R3 2
      566 CALL                             R0 3 0
      567 GETUPVAL                         R0 0
      568 GETTABLEKS                       R0 R0 K0 ["add"]
      570 GETUPVAL                         R1 1
      571 GETTABLEKS                       R1 R1 K60 ["ListSkills"]
      573 GETUPVAL                         R2 10
      574 GETUPVAL                         R3 2
      575 CALL                             R0 3 0
      576 GETUPVAL                         R0 0
      577 GETTABLEKS                       R0 R0 K0 ["add"]
      579 GETUPVAL                         R1 1
      580 GETTABLEKS                       R1 R1 K61 ["ListPlace"]
      582 GETUPVAL                         R2 10
      583 GETUPVAL                         R3 2
      584 CALL                             R0 3 0
      585 GETUPVAL                         R0 0
      586 GETTABLEKS                       R0 R0 K0 ["add"]
      588 GETUPVAL                         R1 1
      589 GETTABLEKS                       R1 R1 K62 ["GetPermissions"]
      591 GETUPVAL                         R2 10
      592 GETUPVAL                         R3 2
      593 CALL                             R0 3 0
      594 GETUPVAL                         R0 0
      595 GETTABLEKS                       R0 R0 K0 ["add"]
      597 GETUPVAL                         R1 1
      598 GETTABLEKS                       R1 R1 K63 ["RequestPermissionChange"]
      600 GETUPVAL                         R2 10
      601 GETUPVAL                         R3 2
      602 CALL                             R0 3 0
      603 GETUPVAL                         R0 0
      604 GETTABLEKS                       R0 R0 K0 ["add"]
      606 GETUPVAL                         R1 1
      607 GETTABLEKS                       R1 R1 K64 ["OpenPlace"]
      609 GETUPVAL                         R2 10
      610 GETUPVAL                         R3 2
      611 CALL                             R0 3 0
      612 GETUPVAL                         R0 0
      613 GETTABLEKS                       R0 R0 K0 ["add"]
      615 GETUPVAL                         R1 1
      616 GETTABLEKS                       R1 R1 K65 ["ClosePlace"]
      618 GETUPVAL                         R2 10
      619 GETUPVAL                         R3 2
      620 CALL                             R0 3 0
      621 GETUPVAL                         R0 0
      622 GETTABLEKS                       R0 R0 K0 ["add"]
      624 GETUPVAL                         R1 1
      625 GETTABLEKS                       R1 R1 K66 ["SubmitFeedback"]
      627 GETUPVAL                         R2 10
      628 GETUPVAL                         R3 2
      629 CALL                             R0 3 0
      630 GETUPVAL                         R0 30
      631 CALL                             R0 0 1
      632 JUMPIFNOT                        R0 ; [+11]
      633 GETUPVAL                         R0 0
      634 GETTABLEKS                       R0 R0 K0 ["add"]
      636 GETUPVAL                         R1 1
      637 GETTABLEKS                       R1 R1 K67 ["CloudExecuteLuau"]
      639 GETUPVAL                         R2 12
      640 GETTABLEKS                       R2 R2 K4 ["Type"]
      642 GETUPVAL                         R3 2
      643 CALL                             R0 3 0
      644 GETUPVAL                         R0 31
      645 CALL                             R0 0 1
      646 LENGTH                           R1 R0
      647 LOADN                            R2 0
      648 JUMPIFNOTLT                      R2 R1 ; [+13]
      650 GETUPVAL                         R1 8
      651 GETTABLEKS                       R1 R1 K68 ["FFlagDebugLogAssistantUI"]
      653 JUMPIFNOT                        R1 ; [+8]
      654 GETIMPORT                        R1 K70 [print]
      656 LOADK                            R2 K71 ["[registerToolWidgetMappings] Applying %* FString mapping(s)"]
      657 LENGTH                           R4 R0
      658 NAMECALL                         R2 R2 K72 ["format"]
      660 CALL                             R2 2 1
      661 CALL                             R1 1 0
      662 MOVE                             R1 R0
      663 LOADNIL                          R2
      664 LOADNIL                          R3
      665 FORGPREP                         R1
      666 GETUPVAL                         R6 0
      667 GETTABLEKS                       R6 R6 K0 ["add"]
      669 GETTABLEKS                       R7 R5 K73 ["toolName"]
      671 GETTABLEKS                       R8 R5 K74 ["widgetType"]
      673 GETUPVAL                         R9 32
      674 GETTABLEKS                       R9 R9 K75 ["FString"]
      676 CALL                             R6 3 0
      677 FORGLOOP                         R1 2 ; [-12]
      679 GETUPVAL                         R1 8
      680 GETTABLEKS                       R1 R1 K68 ["FFlagDebugLogAssistantUI"]
      682 JUMPIFNOT                        R1 ; [+37]
      683 GETUPVAL                         R1 1
      684 LOADNIL                          R2
      685 LOADNIL                          R3
      686 FORGPREP                         R1
      687 FASTCALL1                        TYPEOF R5 ; [+3]
      688 MOVE                             R7 R5
      689 GETIMPORT                        R6 K77 [typeof]
      691 CALL                             R6 1 1
      692 JUMPIFNOTEQKS                    R6 K78 ["string"] ; [+25]
      694 GETUPVAL                         R6 30
      695 CALL                             R6 0 1
      696 JUMPIF                           R6 ; [+6]
      697 GETUPVAL                         R6 33
      698 GETTABLEKS                       R6 R6 K79 ["isCloudTool"]
      700 MOVE                             R7 R5
      701 CALL                             R6 1 1
      702 JUMPIF                           R6 ; [+15]
      703 GETUPVAL                         R6 0
      704 GETTABLEKS                       R6 R6 K80 ["get"]
      706 MOVE                             R7 R5
      707 CALL                             R6 1 1
      708 JUMPIF                           R6 ; [+9]
      709 GETIMPORT                        R6 K82 [error]
      711 LOADK                            R7 K83 ["[registerToolWidgetMappings] No widget mapping found for tool \"%*\""]
      712 MOVE                             R9 R5
      713 NAMECALL                         R7 R7 K72 ["format"]
      715 CALL                             R7 2 1
      716 LOADN                            R8 0
      717 CALL                             R6 2 0
      718 FORGLOOP                         R1 2 ; [-32]
      720 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["AssistantHarness"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 CALL                             R2 1 1
       19 GETTABLEKS                       R3 R1 K9 ["Engine"]
       21 GETTABLEKS                       R3 R3 K10 ["Providers"]
       23 GETTABLEKS                       R3 R3 K11 ["ToolNames"]
       25 GETTABLEKS                       R4 R1 K12 ["ToolNaming"]
       27 GETIMPORT                        R5 K5 [require]
       29 GETTABLEKS                       R6 R0 K13 ["Util"]
       31 GETTABLEKS                       R6 R6 K14 ["ContentWidgets"]
       33 GETTABLEKS                       R6 R6 K15 ["ToolWidgetMappingRegistry"]
       35 CALL                             R5 1 1
       36 GETIMPORT                        R6 K5 [require]
       38 GETTABLEKS                       R7 R0 K16 ["FlagUtils"]
       40 GETTABLEKS                       R7 R7 K17 ["getIsAssistantUseRemoteService"]
       42 CALL                             R6 1 1
       43 GETTABLEKS                       R6 R6 K18 ["get"]
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R0 K19 ["Components"]
       49 GETTABLEKS                       R8 R8 K14 ["ContentWidgets"]
       51 GETTABLEKS                       R8 R8 K20 ["AnimationGenContentWidget"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K19 ["Components"]
       58 GETTABLEKS                       R9 R9 K14 ["ContentWidgets"]
       60 GETTABLEKS                       R9 R9 K21 ["AskInputContentWidget"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETTABLEKS                       R10 R0 K19 ["Components"]
       67 GETTABLEKS                       R10 R10 K14 ["ContentWidgets"]
       69 GETTABLEKS                       R10 R10 K22 ["AssetInsertContentWidget"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K5 [require]
       74 GETTABLEKS                       R11 R0 K19 ["Components"]
       76 GETTABLEKS                       R11 R11 K14 ["ContentWidgets"]
       78 GETTABLEKS                       R11 R11 K23 ["AssetSearchContentWidget"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K19 ["Components"]
       85 GETTABLEKS                       R12 R12 K14 ["ContentWidgets"]
       87 GETTABLEKS                       R12 R12 K24 ["AvatarAutoSetupContentWidget"]
       89 CALL                             R11 1 1
       90 GETIMPORT                        R12 K5 [require]
       92 GETTABLEKS                       R13 R0 K19 ["Components"]
       94 GETTABLEKS                       R13 R13 K14 ["ContentWidgets"]
       96 GETTABLEKS                       R13 R13 K25 ["CreateSkillContentWidget"]
       98 CALL                             R12 1 1
       99 GETIMPORT                        R13 K5 [require]
      101 GETTABLEKS                       R14 R0 K19 ["Components"]
      103 GETTABLEKS                       R14 R14 K14 ["ContentWidgets"]
      105 GETTABLEKS                       R14 R14 K26 ["FileSearchContentWidget"]
      107 CALL                             R13 1 1
      108 GETIMPORT                        R14 K5 [require]
      110 GETTABLEKS                       R15 R0 K19 ["Components"]
      112 GETTABLEKS                       R15 R15 K14 ["ContentWidgets"]
      114 GETTABLEKS                       R15 R15 K27 ["FinalizePlanContentWidget"]
      116 CALL                             R14 1 1
      117 GETIMPORT                        R15 K5 [require]
      119 GETTABLEKS                       R16 R0 K19 ["Components"]
      121 GETTABLEKS                       R16 R16 K14 ["ContentWidgets"]
      123 GETTABLEKS                       R16 R16 K28 ["FromHistoryContentWidget"]
      125 CALL                             R15 1 1
      126 GETIMPORT                        R16 K5 [require]
      128 GETTABLEKS                       R17 R0 K19 ["Components"]
      130 GETTABLEKS                       R17 R17 K14 ["ContentWidgets"]
      132 GETTABLEKS                       R17 R17 K29 ["GameTreeContentWidget"]
      134 CALL                             R16 1 1
      135 GETIMPORT                        R17 K5 [require]
      137 GETTABLEKS                       R18 R0 K19 ["Components"]
      139 GETTABLEKS                       R18 R18 K14 ["ContentWidgets"]
      141 GETTABLEKS                       R18 R18 K30 ["GrepSearchContentWidget"]
      143 CALL                             R17 1 1
      144 GETIMPORT                        R18 K5 [require]
      146 GETTABLEKS                       R19 R0 K19 ["Components"]
      148 GETTABLEKS                       R19 R19 K14 ["ContentWidgets"]
      150 GETTABLEKS                       R19 R19 K31 ["HttpGetContentWidget"]
      152 CALL                             R18 1 1
      153 GETIMPORT                        R19 K5 [require]
      155 GETTABLEKS                       R20 R0 K19 ["Components"]
      157 GETTABLEKS                       R20 R20 K14 ["ContentWidgets"]
      159 GETTABLEKS                       R20 R20 K32 ["InspectInstanceContentWidget"]
      161 CALL                             R19 1 1
      162 GETIMPORT                        R20 K5 [require]
      164 GETTABLEKS                       R21 R0 K19 ["Components"]
      166 GETTABLEKS                       R21 R21 K14 ["ContentWidgets"]
      168 GETTABLEKS                       R21 R21 K33 ["JobWaitContentWidget"]
      170 CALL                             R20 1 1
      171 GETIMPORT                        R21 K5 [require]
      173 GETTABLEKS                       R22 R0 K19 ["Components"]
      175 GETTABLEKS                       R22 R22 K14 ["ContentWidgets"]
      177 GETTABLEKS                       R22 R22 K34 ["MaterialGenContentWidget"]
      179 CALL                             R21 1 1
      180 GETIMPORT                        R22 K5 [require]
      182 GETTABLEKS                       R23 R0 K19 ["Components"]
      184 GETTABLEKS                       R23 R23 K14 ["ContentWidgets"]
      186 GETTABLEKS                       R23 R23 K35 ["MeshGenContentWidget"]
      188 CALL                             R22 1 1
      189 GETIMPORT                        R23 K5 [require]
      191 GETTABLEKS                       R24 R0 K19 ["Components"]
      193 GETTABLEKS                       R24 R24 K14 ["ContentWidgets"]
      195 GETTABLEKS                       R24 R24 K36 ["PrimitiveGenContentWidget"]
      197 CALL                             R23 1 1
      198 GETIMPORT                        R24 K5 [require]
      200 GETTABLEKS                       R25 R0 K19 ["Components"]
      202 GETTABLEKS                       R25 R25 K14 ["ContentWidgets"]
      204 GETTABLEKS                       R25 R25 K37 ["QuestionAnswerContentWidget"]
      206 CALL                             R24 1 1
      207 GETIMPORT                        R25 K5 [require]
      209 GETTABLEKS                       R26 R0 K19 ["Components"]
      211 GETTABLEKS                       R26 R26 K14 ["ContentWidgets"]
      213 GETTABLEKS                       R26 R26 K38 ["ReadFileContentWidget"]
      215 CALL                             R25 1 1
      216 GETIMPORT                        R26 K5 [require]
      218 GETTABLEKS                       R27 R0 K19 ["Components"]
      220 GETTABLEKS                       R27 R27 K14 ["ContentWidgets"]
      222 GETTABLEKS                       R27 R27 K39 ["RunCodeContentWidget"]
      224 CALL                             R26 1 1
      225 GETIMPORT                        R27 K5 [require]
      227 GETTABLEKS                       R28 R0 K19 ["Components"]
      229 GETTABLEKS                       R28 R28 K14 ["ContentWidgets"]
      231 GETTABLEKS                       R28 R28 K40 ["ScreenCaptureContentWidget"]
      233 CALL                             R27 1 1
      234 GETIMPORT                        R28 K5 [require]
      236 GETTABLEKS                       R29 R0 K19 ["Components"]
      238 GETTABLEKS                       R29 R29 K14 ["ContentWidgets"]
      240 GETTABLEKS                       R29 R29 K41 ["SegmentMeshContentWidget"]
      242 CALL                             R28 1 1
      243 GETIMPORT                        R29 K5 [require]
      245 GETTABLEKS                       R30 R0 K19 ["Components"]
      247 GETTABLEKS                       R30 R30 K14 ["ContentWidgets"]
      249 GETTABLEKS                       R30 R30 K42 ["SkillContentWidget"]
      251 CALL                             R29 1 1
      252 GETIMPORT                        R30 K5 [require]
      254 GETTABLEKS                       R31 R0 K19 ["Components"]
      256 GETTABLEKS                       R31 R31 K14 ["ContentWidgets"]
      258 GETTABLEKS                       R31 R31 K43 ["SubagentContentWidget"]
      260 CALL                             R30 1 1
      261 GETIMPORT                        R31 K5 [require]
      263 GETTABLEKS                       R32 R0 K19 ["Components"]
      265 GETTABLEKS                       R32 R32 K14 ["ContentWidgets"]
      267 GETTABLEKS                       R32 R32 K44 ["TextureGenContentWidget"]
      269 CALL                             R31 1 1
      270 GETTABLEKS                       R32 R5 K45 ["MappingSource"]
      272 GETTABLEKS                       R33 R32 K46 ["Hardcoded"]
      274 GETTABLEKS                       R34 R5 K47 ["None"]
      276 DUPCLOSURE                       R35 K48 [PROTO_1]
      277 CAPTURE                          VAL R2
      278 DUPCLOSURE                       R36 K49 [PROTO_2]
      279 CAPTURE                          VAL R5
      280 CAPTURE                          VAL R3
      281 CAPTURE                          VAL R33
      282 CAPTURE                          VAL R7
      283 CAPTURE                          VAL R8
      284 CAPTURE                          VAL R9
      285 CAPTURE                          VAL R10
      286 CAPTURE                          VAL R11
      287 CAPTURE                          VAL R2
      288 CAPTURE                          VAL R27
      289 CAPTURE                          VAL R34
      290 CAPTURE                          VAL R12
      291 CAPTURE                          VAL R26
      292 CAPTURE                          VAL R13
      293 CAPTURE                          VAL R14
      294 CAPTURE                          VAL R15
      295 CAPTURE                          VAL R16
      296 CAPTURE                          VAL R17
      297 CAPTURE                          VAL R18
      298 CAPTURE                          VAL R19
      299 CAPTURE                          VAL R20
      300 CAPTURE                          VAL R21
      301 CAPTURE                          VAL R22
      302 CAPTURE                          VAL R28
      303 CAPTURE                          VAL R31
      304 CAPTURE                          VAL R23
      305 CAPTURE                          VAL R24
      306 CAPTURE                          VAL R25
      307 CAPTURE                          VAL R29
      308 CAPTURE                          VAL R30
      309 CAPTURE                          VAL R6
      310 CAPTURE                          VAL R35
      311 CAPTURE                          VAL R32
      312 CAPTURE                          VAL R4
      313 RETURN                           R36 1
