PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R2 R0 K1 ["destroying"]
        6 JUMPIF                           R2 ; [+2]
        7 GETTABLEKS                       R2 R1 K2 ["Destroying"]
        9 NEWTABLE                         R3 0 0
       11 GETTABLEKS                       R4 R0 K3 ["tools"]
       13 LOADNIL                          R5
       14 LOADNIL                          R6
       15 FORGPREP                         R4
       16 MOVE                             R9 R8
       17 DUPTABLE                         R10 K7 [{"net", "environment", "destroying", "getPersistentPlanRuntime"}]
       18 GETTABLEKS                       R11 R0 K4 ["net"]
       20 SETTABLEKS                       R11 R10 K4 ["net"]
       22 SETTABLEKS                       R1 R10 K5 ["environment"]
       24 SETTABLEKS                       R2 R10 K1 ["destroying"]
       26 GETUPVAL                         R11 1
       27 SETTABLEKS                       R11 R10 K6 ["getPersistentPlanRuntime"]
       29 CALL                             R9 1 1
       30 GETTABLE                         R12 R3 R7
       31 NOT                              R11 R12
       32 LOADK                            R12 K8 ["Tool with name %* already exists"]
       33 MOVE                             R14 R7
       34 NAMECALL                         R12 R12 K9 ["format"]
       36 CALL                             R12 2 1
       37 FASTCALL2                        ASSERT R11 R12 ; [+3]
       39 GETIMPORT                        R10 K11 [assert]
       41 CALL                             R10 2 0
       42 SETTABLE                         R9 R3 R7
       43 FORGLOOP                         R4 2 ; [-28]
       45 RETURN                           R3 1

PROTO_1:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETUPVAL                         R6 0
        5 GETTABLEKS                       R6 R6 K0 ["registerTool"]
        7 MOVE                             R7 R5
        8 CALL                             R6 1 0
        9 FORGLOOP                         R1 2 ; [-6]
       11 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["DMNetworking"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Guest"]
       18 GETTABLEKS                       R3 R3 K9 ["Environment"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Flags"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K11 ["PersistentPlanRuntime"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K5 [require]
       33 GETTABLEKS                       R6 R0 K6 ["Parent"]
       35 GETTABLEKS                       R6 R6 K12 ["Signal"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K5 [require]
       40 GETIMPORT                        R7 K1 [script]
       42 GETTABLEKS                       R7 R7 K13 ["ToolTypes"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R0 K14 ["Components"]
       49 GETTABLEKS                       R8 R8 K15 ["UIToolRegistry"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K5 [require]
       54 GETTABLEKS                       R9 R0 K16 ["FlagUtils"]
       56 GETTABLEKS                       R9 R9 K17 ["getIsAnimationGenEnabled"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K5 [require]
       61 GETIMPORT                        R10 K1 [script]
       63 GETTABLEKS                       R10 R10 K18 ["AnimationGenTool"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K5 [require]
       68 GETIMPORT                        R11 K1 [script]
       70 GETTABLEKS                       R11 R11 K19 ["AskInputTool"]
       72 CALL                             R10 1 1
       73 GETIMPORT                        R11 K5 [require]
       75 GETIMPORT                        R12 K1 [script]
       77 GETTABLEKS                       R12 R12 K20 ["AssetInsertTool"]
       79 CALL                             R11 1 1
       80 GETIMPORT                        R12 K5 [require]
       82 GETIMPORT                        R13 K1 [script]
       84 GETTABLEKS                       R13 R13 K21 ["AssetSearchTool"]
       86 CALL                             R12 1 1
       87 GETIMPORT                        R13 K5 [require]
       89 GETIMPORT                        R14 K1 [script]
       91 GETTABLEKS                       R14 R14 K22 ["AvatarAutoSetupTool"]
       93 CALL                             R13 1 1
       94 GETIMPORT                        R14 K5 [require]
       96 GETIMPORT                        R15 K1 [script]
       98 GETTABLEKS                       R15 R15 K23 ["AvatarGenTool"]
      100 CALL                             R14 1 1
      101 GETIMPORT                        R15 K5 [require]
      103 GETIMPORT                        R16 K1 [script]
      105 GETTABLEKS                       R16 R16 K24 ["BestPracticesTool"]
      107 CALL                             R15 1 1
      108 GETIMPORT                        R16 K5 [require]
      110 GETIMPORT                        R17 K1 [script]
      112 GETTABLEKS                       R17 R17 K25 ["CapturePluginGuiTool"]
      114 CALL                             R16 1 1
      115 GETIMPORT                        R17 K5 [require]
      117 GETIMPORT                        R18 K1 [script]
      119 GETTABLEKS                       R18 R18 K26 ["CharacterNavigationTool"]
      121 CALL                             R17 1 1
      122 GETIMPORT                        R18 K5 [require]
      124 GETIMPORT                        R19 K1 [script]
      126 GETTABLEKS                       R19 R19 K27 ["ClosePlaceTool"]
      128 CALL                             R18 1 1
      129 GETIMPORT                        R19 K5 [require]
      131 GETIMPORT                        R20 K1 [script]
      133 GETTABLEKS                       R20 R20 K28 ["CompleteTodoItemsTool"]
      135 CALL                             R19 1 1
      136 GETIMPORT                        R20 K5 [require]
      138 GETIMPORT                        R21 K1 [script]
      140 GETTABLEKS                       R21 R21 K29 ["CreateSkillTool"]
      142 CALL                             R20 1 1
      143 GETIMPORT                        R21 K5 [require]
      145 GETIMPORT                        R22 K1 [script]
      147 GETTABLEKS                       R22 R22 K30 ["EditSkillTool"]
      149 CALL                             R21 1 1
      150 GETIMPORT                        R22 K5 [require]
      152 GETIMPORT                        R23 K1 [script]
      154 GETTABLEKS                       R23 R23 K31 ["ExecuteLuauTool"]
      156 CALL                             R22 1 1
      157 GETIMPORT                        R23 K5 [require]
      159 GETIMPORT                        R24 K1 [script]
      161 GETTABLEKS                       R24 R24 K32 ["FileSearchTool"]
      163 CALL                             R23 1 1
      164 GETIMPORT                        R24 K5 [require]
      166 GETIMPORT                        R25 K1 [script]
      168 GETTABLEKS                       R25 R25 K33 ["FinalizePlanTool"]
      170 CALL                             R24 1 1
      171 GETIMPORT                        R25 K5 [require]
      173 GETIMPORT                        R26 K1 [script]
      175 GETTABLEKS                       R26 R26 K34 ["FromHistoryTool"]
      177 CALL                             R25 1 1
      178 GETIMPORT                        R26 K5 [require]
      180 GETIMPORT                        R27 K1 [script]
      182 GETTABLEKS                       R27 R27 K35 ["GameTreeTool"]
      184 CALL                             R26 1 1
      185 GETIMPORT                        R27 K5 [require]
      187 GETIMPORT                        R28 K1 [script]
      189 GETTABLEKS                       R28 R28 K36 ["GenerateSceneTool"]
      191 CALL                             R27 1 1
      192 GETIMPORT                        R28 K5 [require]
      194 GETIMPORT                        R29 K1 [script]
      196 GETTABLEKS                       R29 R29 K37 ["GetConsoleOutputTool"]
      198 CALL                             R28 1 1
      199 GETIMPORT                        R29 K5 [require]
      201 GETIMPORT                        R30 K1 [script]
      203 GETTABLEKS                       R30 R30 K38 ["GetStudioStateTool"]
      205 CALL                             R29 1 1
      206 GETIMPORT                        R30 K5 [require]
      208 GETIMPORT                        R31 K1 [script]
      210 GETTABLEKS                       R31 R31 K39 ["GrepSearchTool"]
      212 CALL                             R30 1 1
      213 GETIMPORT                        R31 K5 [require]
      215 GETIMPORT                        R32 K1 [script]
      217 GETTABLEKS                       R32 R32 K40 ["HttpGetTool"]
      219 CALL                             R31 1 1
      220 GETIMPORT                        R32 K5 [require]
      222 GETIMPORT                        R33 K1 [script]
      224 GETTABLEKS                       R33 R33 K41 ["InspectInstanceTool"]
      226 CALL                             R32 1 1
      227 GETIMPORT                        R33 K5 [require]
      229 GETIMPORT                        R34 K1 [script]
      231 GETTABLEKS                       R34 R34 K42 ["JobWaitTool"]
      233 CALL                             R33 1 1
      234 GETIMPORT                        R34 K5 [require]
      236 GETIMPORT                        R35 K1 [script]
      238 GETTABLEKS                       R35 R35 K43 ["ListPlaceTool"]
      240 CALL                             R34 1 1
      241 GETIMPORT                        R35 K5 [require]
      243 GETIMPORT                        R36 K1 [script]
      245 GETTABLEKS                       R36 R36 K44 ["ListPluginActionsTool"]
      247 CALL                             R35 1 1
      248 GETIMPORT                        R36 K5 [require]
      250 GETIMPORT                        R37 K1 [script]
      252 GETTABLEKS                       R37 R37 K45 ["ListPluginGuisTool"]
      254 CALL                             R36 1 1
      255 GETIMPORT                        R37 K5 [require]
      257 GETIMPORT                        R38 K1 [script]
      259 GETTABLEKS                       R38 R38 K46 ["ListRobloxStudiosTool"]
      261 CALL                             R37 1 1
      262 GETIMPORT                        R38 K5 [require]
      264 GETIMPORT                        R39 K1 [script]
      266 GETTABLEKS                       R39 R39 K47 ["ListSkillsTool"]
      268 CALL                             R38 1 1
      269 GETIMPORT                        R39 K5 [require]
      271 GETIMPORT                        R40 K1 [script]
      273 GETTABLEKS                       R40 R40 K48 ["MaterialGenTool"]
      275 CALL                             R39 1 1
      276 GETIMPORT                        R40 K5 [require]
      278 GETIMPORT                        R41 K1 [script]
      280 GETTABLEKS                       R41 R41 K49 ["MeshGenTool"]
      282 CALL                             R40 1 1
      283 GETIMPORT                        R41 K5 [require]
      285 GETIMPORT                        R42 K1 [script]
      287 GETTABLEKS                       R42 R42 K50 ["MultiEditTool"]
      289 CALL                             R41 1 1
      290 GETIMPORT                        R42 K5 [require]
      292 GETIMPORT                        R43 K1 [script]
      294 GETTABLEKS                       R43 R43 K51 ["MultiPlayerAgentsCommunicationTool"]
      296 CALL                             R42 1 1
      297 GETIMPORT                        R43 K5 [require]
      299 GETIMPORT                        R44 K1 [script]
      301 GETTABLEKS                       R44 R44 K52 ["OpenCloudInvokeTool"]
      303 CALL                             R43 1 1
      304 GETIMPORT                        R44 K5 [require]
      306 GETIMPORT                        R45 K1 [script]
      308 GETTABLEKS                       R45 R45 K53 ["OpenPlaceTool"]
      310 CALL                             R44 1 1
      311 GETIMPORT                        R45 K5 [require]
      313 GETIMPORT                        R46 K1 [script]
      315 GETTABLEKS                       R46 R46 K54 ["OpenPluginTool"]
      317 CALL                             R45 1 1
      318 GETIMPORT                        R46 K5 [require]
      320 GETIMPORT                        R47 K1 [script]
      322 GETTABLEKS                       R47 R47 K55 ["PlaytestLookTool"]
      324 CALL                             R46 1 1
      325 GETIMPORT                        R47 K5 [require]
      327 GETIMPORT                        R48 K1 [script]
      329 GETTABLEKS                       R48 R48 K56 ["PrimitiveGenTool"]
      331 CALL                             R47 1 1
      332 GETIMPORT                        R48 K5 [require]
      334 GETIMPORT                        R49 K1 [script]
      336 GETTABLEKS                       R49 R49 K57 ["QuestionAnswerTool"]
      338 CALL                             R48 1 1
      339 GETIMPORT                        R49 K5 [require]
      341 GETIMPORT                        R50 K1 [script]
      343 GETTABLEKS                       R50 R50 K58 ["ReadFileTool"]
      345 CALL                             R49 1 1
      346 GETIMPORT                        R50 K5 [require]
      348 GETIMPORT                        R51 K1 [script]
      350 GETTABLEKS                       R51 R51 K59 ["SavePlaceTool"]
      352 CALL                             R50 1 1
      353 GETIMPORT                        R51 K5 [require]
      355 GETIMPORT                        R52 K1 [script]
      357 GETTABLEKS                       R52 R52 K60 ["ScreenCaptureTool"]
      359 CALL                             R51 1 1
      360 GETIMPORT                        R52 K5 [require]
      362 GETIMPORT                        R53 K1 [script]
      364 GETTABLEKS                       R53 R53 K61 ["SegmentMeshTool"]
      366 CALL                             R52 1 1
      367 GETIMPORT                        R53 K5 [require]
      369 GETIMPORT                        R54 K1 [script]
      371 GETTABLEKS                       R54 R54 K62 ["SkillTool"]
      373 CALL                             R53 1 1
      374 GETIMPORT                        R54 K5 [require]
      376 GETIMPORT                        R55 K1 [script]
      378 GETTABLEKS                       R55 R55 K63 ["StartMultiPlayerAgentsTool"]
      380 CALL                             R54 1 1
      381 GETIMPORT                        R55 K5 [require]
      383 GETIMPORT                        R56 K1 [script]
      385 GETTABLEKS                       R56 R56 K64 ["StartStopPlayTool"]
      387 CALL                             R55 1 1
      388 GETIMPORT                        R56 K5 [require]
      390 GETIMPORT                        R57 K1 [script]
      392 GETTABLEKS                       R57 R57 K65 ["StopMultiPlayerAgentsTool"]
      394 CALL                             R56 1 1
      395 GETIMPORT                        R57 K5 [require]
      397 GETIMPORT                        R58 K1 [script]
      399 GETTABLEKS                       R58 R58 K66 ["StoreImageTool"]
      401 CALL                             R57 1 1
      402 GETIMPORT                        R58 K5 [require]
      404 GETIMPORT                        R59 K1 [script]
      406 GETTABLEKS                       R59 R59 K67 ["SubagentTool"]
      408 CALL                             R58 1 1
      409 GETIMPORT                        R59 K5 [require]
      411 GETIMPORT                        R60 K1 [script]
      413 GETTABLEKS                       R60 R60 K68 ["SubmitFeedbackTool"]
      415 CALL                             R59 1 1
      416 GETIMPORT                        R60 K5 [require]
      418 GETIMPORT                        R61 K1 [script]
      420 GETTABLEKS                       R61 R61 K69 ["TextureGenTool"]
      422 CALL                             R60 1 1
      423 GETIMPORT                        R61 K5 [require]
      425 GETIMPORT                        R62 K1 [script]
      427 GETTABLEKS                       R62 R62 K70 ["UploadImageTool"]
      429 CALL                             R61 1 1
      430 GETIMPORT                        R62 K5 [require]
      432 GETIMPORT                        R63 K1 [script]
      434 GETTABLEKS                       R63 R63 K71 ["UserKeyboardInputTool"]
      436 CALL                             R62 1 1
      437 GETIMPORT                        R63 K5 [require]
      439 GETIMPORT                        R64 K1 [script]
      441 GETTABLEKS                       R64 R64 K72 ["UserMouseInputTool"]
      443 CALL                             R63 1 1
      444 GETIMPORT                        R64 K5 [require]
      446 GETIMPORT                        R65 K1 [script]
      448 GETTABLEKS                       R65 R65 K73 ["VideoCaptureTool"]
      450 CALL                             R64 1 1
      451 GETIMPORT                        R65 K5 [require]
      453 GETIMPORT                        R66 K1 [script]
      455 GETTABLEKS                       R66 R66 K74 ["WaitForMultiPlayerAgentsCommunicationTool"]
      457 CALL                             R65 1 1
      458 GETTABLEKS                       R66 R4 K75 ["getRuntimeForMeta"]
      460 GETTABLEKS                       R67 R6 K76 ["ToolNames"]
      462 NEWTABLE                         R68 32 0
      464 GETTABLEKS                       R69 R67 K77 ["AskInput"]
      466 SETTABLE                         R10 R68 R69
      467 GETTABLEKS                       R69 R67 K78 ["AssetInsert"]
      469 SETTABLE                         R11 R68 R69
      470 GETTABLEKS                       R69 R67 K79 ["AssetSearch"]
      472 SETTABLE                         R12 R68 R69
      473 GETTABLEKS                       R69 R67 K80 ["CharacterNavigation"]
      475 SETTABLE                         R17 R68 R69
      476 GETTABLEKS                       R69 R67 K81 ["CompleteTodoItems"]
      478 SETTABLE                         R19 R68 R69
      479 GETTABLEKS                       R69 R67 K82 ["CreateSkill"]
      481 SETTABLE                         R20 R68 R69
      482 GETTABLEKS                       R69 R67 K83 ["EditSkill"]
      484 SETTABLE                         R21 R68 R69
      485 GETTABLEKS                       R69 R67 K84 ["ExecuteLuau"]
      487 SETTABLE                         R22 R68 R69
      488 GETTABLEKS                       R69 R67 K85 ["FileSearch"]
      490 SETTABLE                         R23 R68 R69
      491 GETTABLEKS                       R69 R67 K86 ["FinalizePlan"]
      493 SETTABLE                         R24 R68 R69
      494 GETTABLEKS                       R69 R67 K87 ["FromHistory"]
      496 SETTABLE                         R25 R68 R69
      497 GETTABLEKS                       R69 R67 K88 ["GameTree"]
      499 SETTABLE                         R26 R68 R69
      500 GETTABLEKS                       R69 R67 K89 ["GetConsoleOutput"]
      502 SETTABLE                         R28 R68 R69
      503 GETTABLEKS                       R69 R67 K90 ["GetStudioState"]
      505 SETTABLE                         R29 R68 R69
      506 GETTABLEKS                       R69 R67 K91 ["GrepSearch"]
      508 SETTABLE                         R30 R68 R69
      509 GETTABLEKS                       R69 R67 K92 ["HttpGet"]
      511 SETTABLE                         R31 R68 R69
      512 GETTABLEKS                       R69 R67 K93 ["InspectInstance"]
      514 SETTABLE                         R32 R68 R69
      515 GETTABLEKS                       R69 R67 K94 ["JobWait"]
      517 SETTABLE                         R33 R68 R69
      518 GETTABLEKS                       R69 R67 K95 ["MaterialGen"]
      520 SETTABLE                         R39 R68 R69
      521 GETTABLEKS                       R69 R67 K96 ["MeshGen"]
      523 SETTABLE                         R40 R68 R69
      524 GETTABLEKS                       R69 R67 K97 ["MultiEdit"]
      526 SETTABLE                         R41 R68 R69
      527 GETTABLEKS                       R69 R67 K98 ["PrimitiveGen"]
      529 SETTABLE                         R47 R68 R69
      530 GETTABLEKS                       R69 R67 K99 ["QuestionAnswer"]
      532 SETTABLE                         R48 R68 R69
      533 GETTABLEKS                       R69 R67 K100 ["ReadFile"]
      535 SETTABLE                         R49 R68 R69
      536 GETTABLEKS                       R69 R67 K101 ["ScreenCapture"]
      538 SETTABLE                         R51 R68 R69
      539 GETTABLEKS                       R69 R67 K102 ["Skill"]
      541 SETTABLE                         R53 R68 R69
      542 GETTABLEKS                       R69 R67 K103 ["StartStopPlay"]
      544 SETTABLE                         R55 R68 R69
      545 GETTABLEKS                       R69 R67 K104 ["StoreImage"]
      547 SETTABLE                         R57 R68 R69
      548 GETTABLEKS                       R69 R67 K105 ["Subagent"]
      550 SETTABLE                         R58 R68 R69
      551 GETTABLEKS                       R69 R67 K106 ["UploadImage"]
      553 SETTABLE                         R61 R68 R69
      554 GETTABLEKS                       R69 R67 K107 ["UserKeyboardInput"]
      556 SETTABLE                         R62 R68 R69
      557 GETTABLEKS                       R69 R67 K108 ["UserMouseInput"]
      559 SETTABLE                         R63 R68 R69
      560 GETTABLEKS                       R69 R3 K109 ["FFlagPlaytestVision"]
      562 JUMPIFNOT                        R69 ; [+3]
      563 GETTABLEKS                       R69 R67 K110 ["PlaytestLook"]
      565 SETTABLE                         R46 R68 R69
      566 GETTABLEKS                       R69 R3 K111 ["FFlagAssistantMultiPlayerAgents"]
      568 JUMPIFNOT                        R69 ; [+12]
      569 GETTABLEKS                       R69 R67 K112 ["StartMultiPlayerAgents"]
      571 SETTABLE                         R54 R68 R69
      572 GETTABLEKS                       R69 R67 K113 ["StopMultiPlayerAgents"]
      574 SETTABLE                         R56 R68 R69
      575 GETTABLEKS                       R69 R67 K114 ["MultiPlayerAgentsCommunication"]
      577 SETTABLE                         R42 R68 R69
      578 GETTABLEKS                       R69 R67 K115 ["WaitForMultiPlayerAgentsCommunication"]
      580 SETTABLE                         R65 R68 R69
      581 GETTABLEKS                       R69 R3 K116 ["FFlagAssistantVideoCaptureTool"]
      583 JUMPIFNOT                        R69 ; [+3]
      584 GETTABLEKS                       R69 R67 K117 ["VideoCapture"]
      586 SETTABLE                         R64 R68 R69
      587 GETTABLEKS                       R69 R3 K118 ["FFlagAssistantListPluginGuisTool"]
      589 JUMPIFNOT                        R69 ; [+9]
      590 GETTABLEKS                       R69 R67 K119 ["ListPluginGuis"]
      592 SETTABLE                         R36 R68 R69
      593 GETTABLEKS                       R69 R3 K120 ["FFlagAssistantCapturePluginGuiTool"]
      595 JUMPIFNOT                        R69 ; [+3]
      596 GETTABLEKS                       R69 R67 K121 ["CapturePluginGui"]
      598 SETTABLE                         R16 R68 R69
      599 GETTABLEKS                       R69 R3 K122 ["FFlagAssistantActivatePluginTool"]
      601 JUMPIFNOT                        R69 ; [+6]
      602 GETTABLEKS                       R69 R67 K123 ["ListPluginActions"]
      604 SETTABLE                         R35 R68 R69
      605 GETTABLEKS                       R69 R67 K124 ["OpenPlugin"]
      607 SETTABLE                         R45 R68 R69
      608 GETTABLEKS                       R69 R3 K125 ["FFlagAssistantOpenCloudInvokeTool"]
      610 JUMPIFNOT                        R69 ; [+6]
      611 GETTABLEKS                       R69 R3 K126 ["EngineFeatureAssistantExecuteLuauArguments"]
      613 JUMPIFNOT                        R69 ; [+3]
      614 GETTABLEKS                       R69 R67 K127 ["OpenCloudInvoke"]
      616 SETTABLE                         R43 R68 R69
      617 MOVE                             R69 R8
      618 CALL                             R69 0 1
      619 JUMPIFNOT                        R69 ; [+3]
      620 GETTABLEKS                       R69 R67 K128 ["AnimationGen"]
      622 SETTABLE                         R9 R68 R69
      623 GETTABLEKS                       R69 R3 K129 ["FFlagAssistantAvatarAutoSetupTool"]
      625 JUMPIFNOT                        R69 ; [+3]
      626 GETTABLEKS                       R69 R67 K130 ["AvatarAutoSetup"]
      628 SETTABLE                         R13 R68 R69
      629 GETTABLEKS                       R69 R3 K131 ["FFlagAssistantAvatarGenTool"]
      631 JUMPIFNOT                        R69 ; [+3]
      632 GETTABLEKS                       R69 R67 K132 ["AvatarGen"]
      634 SETTABLE                         R14 R68 R69
      635 GETTABLEKS                       R69 R67 K133 ["UpdatePlan"]
      637 GETIMPORT                        R70 K5 [require]
      639 GETIMPORT                        R71 K1 [script]
      641 GETTABLEKS                       R71 R71 K134 ["UpdatePlanTool"]
      643 CALL                             R70 1 1
      644 SETTABLE                         R70 R68 R69
      645 GETTABLEKS                       R69 R3 K135 ["FFlagAssistantSegmentMeshTool"]
      647 JUMPIFNOT                        R69 ; [+3]
      648 GETTABLEKS                       R69 R67 K136 ["SegmentMesh"]
      650 SETTABLE                         R52 R68 R69
      651 GETTABLEKS                       R69 R3 K137 ["FFlagAssistantGenerateLayoutTool"]
      653 JUMPIFNOT                        R69 ; [+3]
      654 GETTABLEKS                       R69 R67 K138 ["GenerateScene"]
      656 SETTABLE                         R27 R68 R69
      657 GETTABLEKS                       R69 R3 K139 ["FFlagAssistantBestPracticesTool"]
      659 JUMPIFNOT                        R69 ; [+3]
      660 GETTABLEKS                       R69 R67 K140 ["BestPractices"]
      662 SETTABLE                         R15 R68 R69
      663 GETTABLEKS                       R69 R3 K141 ["FFlagAssistantTextureGenTool"]
      665 JUMPIFNOT                        R69 ; [+3]
      666 GETTABLEKS                       R69 R67 K142 ["TextureGen"]
      668 SETTABLE                         R60 R68 R69
      669 GETTABLEKS                       R69 R3 K143 ["FFlagAssistantSavePlaceTool"]
      671 JUMPIFNOT                        R69 ; [+6]
      672 GETTABLEKS                       R69 R3 K144 ["EngineFeatureStudioPlaceSaver"]
      674 JUMPIFNOT                        R69 ; [+3]
      675 GETTABLEKS                       R69 R67 K145 ["SavePlace"]
      677 SETTABLE                         R50 R68 R69
      678 GETTABLEKS                       R69 R3 K146 ["FFlagAssistantMcpListStudiosTool"]
      680 JUMPIFNOT                        R69 ; [+3]
      681 GETTABLEKS                       R69 R67 K147 ["ListRobloxStudios"]
      683 SETTABLE                         R37 R68 R69
      684 GETTABLEKS                       R69 R3 K148 ["FFlagAssistantMcpListSkillsTool"]
      686 JUMPIFNOT                        R69 ; [+3]
      687 GETTABLEKS                       R69 R67 K149 ["ListSkills"]
      689 SETTABLE                         R38 R68 R69
      690 GETTABLEKS                       R69 R3 K150 ["FFlagAssistantMcpListPlaceTool"]
      692 JUMPIFNOT                        R69 ; [+3]
      693 GETTABLEKS                       R69 R67 K151 ["ListPlace"]
      695 SETTABLE                         R34 R68 R69
      696 GETTABLEKS                       R69 R3 K152 ["FFlagAssistantMcpOpenPlaceTool"]
      698 JUMPIFNOT                        R69 ; [+6]
      699 GETTABLEKS                       R69 R67 K153 ["OpenPlace"]
      701 SETTABLE                         R44 R68 R69
      702 GETTABLEKS                       R69 R67 K154 ["ClosePlace"]
      704 SETTABLE                         R18 R68 R69
      705 GETTABLEKS                       R69 R3 K155 ["FFlagAssistantMcpSubmitFeedbackTool"]
      707 JUMPIFNOT                        R69 ; [+3]
      708 GETTABLEKS                       R69 R67 K156 ["SubmitFeedback"]
      710 SETTABLE                         R59 R68 R69
      711 DUPCLOSURE                       R69 K157 [PROTO_0]
      712 CAPTURE                          VAL R2
      713 CAPTURE                          VAL R66
      714 DUPCLOSURE                       R70 K158 [PROTO_1]
      715 CAPTURE                          VAL R7
      716 DUPTABLE                         R71 K163 [{"ToolTypes", "BestPracticesHint", "BuiltinTools", "createTools", "registerTools"}]
      717 SETTABLEKS                       R6 R71 K13 ["ToolTypes"]
      719 GETIMPORT                        R72 K5 [require]
      721 GETIMPORT                        R73 K1 [script]
      723 GETTABLEKS                       R73 R73 K24 ["BestPracticesTool"]
      725 GETTABLEKS                       R73 R73 K159 ["BestPracticesHint"]
      727 CALL                             R72 1 1
      728 SETTABLEKS                       R72 R71 K159 ["BestPracticesHint"]
      730 SETTABLEKS                       R68 R71 K160 ["BuiltinTools"]
      732 SETTABLEKS                       R69 R71 K161 ["createTools"]
      734 SETTABLEKS                       R70 R71 K162 ["registerTools"]
      736 RETURN                           R71 1
