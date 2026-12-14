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
       63 GETTABLEKS                       R10 R10 K18 ["AnimationFromVideoTool"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K5 [require]
       68 GETIMPORT                        R11 K1 [script]
       70 GETTABLEKS                       R11 R11 K19 ["AnimationGenTool"]
       72 CALL                             R10 1 1
       73 GETIMPORT                        R11 K5 [require]
       75 GETIMPORT                        R12 K1 [script]
       77 GETTABLEKS                       R12 R12 K20 ["AskInputTool"]
       79 CALL                             R11 1 1
       80 GETIMPORT                        R12 K5 [require]
       82 GETIMPORT                        R13 K1 [script]
       84 GETTABLEKS                       R13 R13 K21 ["AssetInsertTool"]
       86 CALL                             R12 1 1
       87 GETIMPORT                        R13 K5 [require]
       89 GETIMPORT                        R14 K1 [script]
       91 GETTABLEKS                       R14 R14 K22 ["AssetSearchTool"]
       93 CALL                             R13 1 1
       94 GETIMPORT                        R14 K5 [require]
       96 GETIMPORT                        R15 K1 [script]
       98 GETTABLEKS                       R15 R15 K23 ["AvatarAutoSetupTool"]
      100 CALL                             R14 1 1
      101 GETIMPORT                        R15 K5 [require]
      103 GETIMPORT                        R16 K1 [script]
      105 GETTABLEKS                       R16 R16 K24 ["AvatarGenTool"]
      107 CALL                             R15 1 1
      108 GETIMPORT                        R16 K5 [require]
      110 GETIMPORT                        R17 K1 [script]
      112 GETTABLEKS                       R17 R17 K25 ["BestPracticesTool"]
      114 CALL                             R16 1 1
      115 GETIMPORT                        R17 K5 [require]
      117 GETIMPORT                        R18 K1 [script]
      119 GETTABLEKS                       R18 R18 K26 ["CapturePluginGuiTool"]
      121 CALL                             R17 1 1
      122 GETIMPORT                        R18 K5 [require]
      124 GETIMPORT                        R19 K1 [script]
      126 GETTABLEKS                       R19 R19 K27 ["CharacterNavigationTool"]
      128 CALL                             R18 1 1
      129 GETIMPORT                        R19 K5 [require]
      131 GETIMPORT                        R20 K1 [script]
      133 GETTABLEKS                       R20 R20 K28 ["ClosePlaceTool"]
      135 CALL                             R19 1 1
      136 GETIMPORT                        R20 K5 [require]
      138 GETIMPORT                        R21 K1 [script]
      140 GETTABLEKS                       R21 R21 K29 ["CompleteTodoItemsTool"]
      142 CALL                             R20 1 1
      143 GETIMPORT                        R21 K5 [require]
      145 GETIMPORT                        R22 K1 [script]
      147 GETTABLEKS                       R22 R22 K30 ["CreateSkillTool"]
      149 CALL                             R21 1 1
      150 GETIMPORT                        R22 K5 [require]
      152 GETIMPORT                        R23 K1 [script]
      154 GETTABLEKS                       R23 R23 K31 ["EditSkillTool"]
      156 CALL                             R22 1 1
      157 GETIMPORT                        R23 K5 [require]
      159 GETIMPORT                        R24 K1 [script]
      161 GETTABLEKS                       R24 R24 K32 ["ExecuteLuauTool"]
      163 CALL                             R23 1 1
      164 GETIMPORT                        R24 K5 [require]
      166 GETIMPORT                        R25 K1 [script]
      168 GETTABLEKS                       R25 R25 K33 ["FileSearchTool"]
      170 CALL                             R24 1 1
      171 GETIMPORT                        R25 K5 [require]
      173 GETIMPORT                        R26 K1 [script]
      175 GETTABLEKS                       R26 R26 K34 ["FinalizePlanTool"]
      177 CALL                             R25 1 1
      178 GETIMPORT                        R26 K5 [require]
      180 GETIMPORT                        R27 K1 [script]
      182 GETTABLEKS                       R27 R27 K35 ["FromHistoryTool"]
      184 CALL                             R26 1 1
      185 GETIMPORT                        R27 K5 [require]
      187 GETIMPORT                        R28 K1 [script]
      189 GETTABLEKS                       R28 R28 K36 ["GameTreeTool"]
      191 CALL                             R27 1 1
      192 GETIMPORT                        R28 K5 [require]
      194 GETIMPORT                        R29 K1 [script]
      196 GETTABLEKS                       R29 R29 K37 ["GenerateSceneTool"]
      198 CALL                             R28 1 1
      199 GETIMPORT                        R29 K5 [require]
      201 GETIMPORT                        R30 K1 [script]
      203 GETTABLEKS                       R30 R30 K38 ["GetConsoleOutputTool"]
      205 CALL                             R29 1 1
      206 GETIMPORT                        R30 K5 [require]
      208 GETIMPORT                        R31 K1 [script]
      210 GETTABLEKS                       R31 R31 K39 ["GetPermissionsTool"]
      212 CALL                             R30 1 1
      213 GETIMPORT                        R31 K5 [require]
      215 GETIMPORT                        R32 K1 [script]
      217 GETTABLEKS                       R32 R32 K40 ["GetStudioStateTool"]
      219 CALL                             R31 1 1
      220 GETIMPORT                        R32 K5 [require]
      222 GETIMPORT                        R33 K1 [script]
      224 GETTABLEKS                       R33 R33 K41 ["GrepSearchTool"]
      226 CALL                             R32 1 1
      227 GETIMPORT                        R33 K5 [require]
      229 GETIMPORT                        R34 K1 [script]
      231 GETTABLEKS                       R34 R34 K42 ["HttpGetTool"]
      233 CALL                             R33 1 1
      234 GETIMPORT                        R34 K5 [require]
      236 GETIMPORT                        R35 K1 [script]
      238 GETTABLEKS                       R35 R35 K43 ["InspectInstanceTool"]
      240 CALL                             R34 1 1
      241 GETIMPORT                        R35 K5 [require]
      243 GETIMPORT                        R36 K1 [script]
      245 GETTABLEKS                       R36 R36 K44 ["JobWaitTool"]
      247 CALL                             R35 1 1
      248 GETIMPORT                        R36 K5 [require]
      250 GETIMPORT                        R37 K1 [script]
      252 GETTABLEKS                       R37 R37 K45 ["ListPlaceTool"]
      254 CALL                             R36 1 1
      255 GETIMPORT                        R37 K5 [require]
      257 GETIMPORT                        R38 K1 [script]
      259 GETTABLEKS                       R38 R38 K46 ["ListPluginActionsTool"]
      261 CALL                             R37 1 1
      262 GETIMPORT                        R38 K5 [require]
      264 GETIMPORT                        R39 K1 [script]
      266 GETTABLEKS                       R39 R39 K47 ["ListPluginGuisTool"]
      268 CALL                             R38 1 1
      269 GETIMPORT                        R39 K5 [require]
      271 GETIMPORT                        R40 K1 [script]
      273 GETTABLEKS                       R40 R40 K48 ["ListRobloxStudiosTool"]
      275 CALL                             R39 1 1
      276 GETIMPORT                        R40 K5 [require]
      278 GETIMPORT                        R41 K1 [script]
      280 GETTABLEKS                       R41 R41 K49 ["ListSkillsTool"]
      282 CALL                             R40 1 1
      283 GETIMPORT                        R41 K5 [require]
      285 GETIMPORT                        R42 K1 [script]
      287 GETTABLEKS                       R42 R42 K50 ["MaterialGenTool"]
      289 CALL                             R41 1 1
      290 GETIMPORT                        R42 K5 [require]
      292 GETIMPORT                        R43 K1 [script]
      294 GETTABLEKS                       R43 R43 K51 ["MeshGenTool"]
      296 CALL                             R42 1 1
      297 GETIMPORT                        R43 K5 [require]
      299 GETIMPORT                        R44 K1 [script]
      301 GETTABLEKS                       R44 R44 K52 ["MultiEditTool"]
      303 CALL                             R43 1 1
      304 GETIMPORT                        R44 K5 [require]
      306 GETIMPORT                        R45 K1 [script]
      308 GETTABLEKS                       R45 R45 K53 ["MultiPlayerAgentsCommunicationTool"]
      310 CALL                             R44 1 1
      311 GETIMPORT                        R45 K5 [require]
      313 GETIMPORT                        R46 K1 [script]
      315 GETTABLEKS                       R46 R46 K54 ["OpenCloudInvokeTool"]
      317 CALL                             R45 1 1
      318 GETIMPORT                        R46 K5 [require]
      320 GETIMPORT                        R47 K1 [script]
      322 GETTABLEKS                       R47 R47 K55 ["OpenPlaceTool"]
      324 CALL                             R46 1 1
      325 GETIMPORT                        R47 K5 [require]
      327 GETIMPORT                        R48 K1 [script]
      329 GETTABLEKS                       R48 R48 K56 ["OpenPluginTool"]
      331 CALL                             R47 1 1
      332 GETIMPORT                        R48 K5 [require]
      334 GETIMPORT                        R49 K1 [script]
      336 GETTABLEKS                       R49 R49 K57 ["PlaytestLookTool"]
      338 CALL                             R48 1 1
      339 GETIMPORT                        R49 K5 [require]
      341 GETIMPORT                        R50 K1 [script]
      343 GETTABLEKS                       R50 R50 K58 ["PrimitiveGenTool"]
      345 CALL                             R49 1 1
      346 GETIMPORT                        R50 K5 [require]
      348 GETIMPORT                        R51 K1 [script]
      350 GETTABLEKS                       R51 R51 K59 ["QuestionAnswerTool"]
      352 CALL                             R50 1 1
      353 GETIMPORT                        R51 K5 [require]
      355 GETIMPORT                        R52 K1 [script]
      357 GETTABLEKS                       R52 R52 K60 ["ReadFileTool"]
      359 CALL                             R51 1 1
      360 GETIMPORT                        R52 K5 [require]
      362 GETIMPORT                        R53 K1 [script]
      364 GETTABLEKS                       R53 R53 K61 ["RequestPermissionChangeTool"]
      366 CALL                             R52 1 1
      367 GETIMPORT                        R53 K5 [require]
      369 GETIMPORT                        R54 K1 [script]
      371 GETTABLEKS                       R54 R54 K62 ["SavePlaceTool"]
      373 CALL                             R53 1 1
      374 GETIMPORT                        R54 K5 [require]
      376 GETIMPORT                        R55 K1 [script]
      378 GETTABLEKS                       R55 R55 K63 ["ScreenCaptureTool"]
      380 CALL                             R54 1 1
      381 GETIMPORT                        R55 K5 [require]
      383 GETIMPORT                        R56 K1 [script]
      385 GETTABLEKS                       R56 R56 K64 ["SegmentMeshTool"]
      387 CALL                             R55 1 1
      388 GETIMPORT                        R56 K5 [require]
      390 GETIMPORT                        R57 K1 [script]
      392 GETTABLEKS                       R57 R57 K65 ["SkillTool"]
      394 CALL                             R56 1 1
      395 GETIMPORT                        R57 K5 [require]
      397 GETIMPORT                        R58 K1 [script]
      399 GETTABLEKS                       R58 R58 K66 ["StartMultiPlayerAgentsTool"]
      401 CALL                             R57 1 1
      402 GETIMPORT                        R58 K5 [require]
      404 GETIMPORT                        R59 K1 [script]
      406 GETTABLEKS                       R59 R59 K67 ["StartStopPlayTool"]
      408 CALL                             R58 1 1
      409 GETIMPORT                        R59 K5 [require]
      411 GETIMPORT                        R60 K1 [script]
      413 GETTABLEKS                       R60 R60 K68 ["StopMultiPlayerAgentsTool"]
      415 CALL                             R59 1 1
      416 GETIMPORT                        R60 K5 [require]
      418 GETIMPORT                        R61 K1 [script]
      420 GETTABLEKS                       R61 R61 K69 ["StoreImageTool"]
      422 CALL                             R60 1 1
      423 GETIMPORT                        R61 K5 [require]
      425 GETIMPORT                        R62 K1 [script]
      427 GETTABLEKS                       R62 R62 K70 ["SubagentTool"]
      429 CALL                             R61 1 1
      430 GETIMPORT                        R62 K5 [require]
      432 GETIMPORT                        R63 K1 [script]
      434 GETTABLEKS                       R63 R63 K71 ["SubmitFeedbackTool"]
      436 CALL                             R62 1 1
      437 GETIMPORT                        R63 K5 [require]
      439 GETIMPORT                        R64 K1 [script]
      441 GETTABLEKS                       R64 R64 K72 ["TextureGenTool"]
      443 CALL                             R63 1 1
      444 GETIMPORT                        R64 K5 [require]
      446 GETIMPORT                        R65 K1 [script]
      448 GETTABLEKS                       R65 R65 K73 ["UploadImageTool"]
      450 CALL                             R64 1 1
      451 GETIMPORT                        R65 K5 [require]
      453 GETIMPORT                        R66 K1 [script]
      455 GETTABLEKS                       R66 R66 K74 ["UserKeyboardInputTool"]
      457 CALL                             R65 1 1
      458 GETIMPORT                        R66 K5 [require]
      460 GETIMPORT                        R67 K1 [script]
      462 GETTABLEKS                       R67 R67 K75 ["UserMouseInputTool"]
      464 CALL                             R66 1 1
      465 GETIMPORT                        R67 K5 [require]
      467 GETIMPORT                        R68 K1 [script]
      469 GETTABLEKS                       R68 R68 K76 ["VideoCaptureTool"]
      471 CALL                             R67 1 1
      472 GETIMPORT                        R68 K5 [require]
      474 GETIMPORT                        R69 K1 [script]
      476 GETTABLEKS                       R69 R69 K77 ["WaitForMultiPlayerAgentsCommunicationTool"]
      478 CALL                             R68 1 1
      479 GETTABLEKS                       R69 R4 K78 ["getRuntimeForMeta"]
      481 GETTABLEKS                       R70 R6 K79 ["ToolNames"]
      483 NEWTABLE                         R71 32 0
      485 GETTABLEKS                       R72 R70 K80 ["AskInput"]
      487 SETTABLE                         R11 R71 R72
      488 GETTABLEKS                       R72 R70 K81 ["AssetInsert"]
      490 SETTABLE                         R12 R71 R72
      491 GETTABLEKS                       R72 R70 K82 ["AssetSearch"]
      493 SETTABLE                         R13 R71 R72
      494 GETTABLEKS                       R72 R70 K83 ["CharacterNavigation"]
      496 SETTABLE                         R18 R71 R72
      497 GETTABLEKS                       R72 R70 K84 ["CompleteTodoItems"]
      499 SETTABLE                         R20 R71 R72
      500 GETTABLEKS                       R72 R70 K85 ["CreateSkill"]
      502 SETTABLE                         R21 R71 R72
      503 GETTABLEKS                       R72 R70 K86 ["EditSkill"]
      505 SETTABLE                         R22 R71 R72
      506 GETTABLEKS                       R72 R70 K87 ["ExecuteLuau"]
      508 SETTABLE                         R23 R71 R72
      509 GETTABLEKS                       R72 R70 K88 ["FileSearch"]
      511 SETTABLE                         R24 R71 R72
      512 GETTABLEKS                       R72 R70 K89 ["FinalizePlan"]
      514 SETTABLE                         R25 R71 R72
      515 GETTABLEKS                       R72 R70 K90 ["FromHistory"]
      517 SETTABLE                         R26 R71 R72
      518 GETTABLEKS                       R72 R70 K91 ["GameTree"]
      520 SETTABLE                         R27 R71 R72
      521 GETTABLEKS                       R72 R70 K92 ["GetConsoleOutput"]
      523 SETTABLE                         R29 R71 R72
      524 GETTABLEKS                       R72 R70 K93 ["GetStudioState"]
      526 SETTABLE                         R31 R71 R72
      527 GETTABLEKS                       R72 R70 K94 ["GrepSearch"]
      529 SETTABLE                         R32 R71 R72
      530 GETTABLEKS                       R72 R70 K95 ["HttpGet"]
      532 SETTABLE                         R33 R71 R72
      533 GETTABLEKS                       R72 R70 K96 ["InspectInstance"]
      535 SETTABLE                         R34 R71 R72
      536 GETTABLEKS                       R72 R70 K97 ["JobWait"]
      538 SETTABLE                         R35 R71 R72
      539 GETTABLEKS                       R72 R70 K98 ["MaterialGen"]
      541 SETTABLE                         R41 R71 R72
      542 GETTABLEKS                       R72 R70 K99 ["MeshGen"]
      544 SETTABLE                         R42 R71 R72
      545 GETTABLEKS                       R72 R70 K100 ["MultiEdit"]
      547 SETTABLE                         R43 R71 R72
      548 GETTABLEKS                       R72 R70 K101 ["PrimitiveGen"]
      550 SETTABLE                         R49 R71 R72
      551 GETTABLEKS                       R72 R70 K102 ["QuestionAnswer"]
      553 SETTABLE                         R50 R71 R72
      554 GETTABLEKS                       R72 R70 K103 ["ReadFile"]
      556 SETTABLE                         R51 R71 R72
      557 GETTABLEKS                       R72 R70 K104 ["ScreenCapture"]
      559 SETTABLE                         R54 R71 R72
      560 GETTABLEKS                       R72 R70 K105 ["Skill"]
      562 SETTABLE                         R56 R71 R72
      563 GETTABLEKS                       R72 R70 K106 ["StartStopPlay"]
      565 SETTABLE                         R58 R71 R72
      566 GETTABLEKS                       R72 R70 K107 ["StoreImage"]
      568 SETTABLE                         R60 R71 R72
      569 GETTABLEKS                       R72 R70 K108 ["Subagent"]
      571 SETTABLE                         R61 R71 R72
      572 GETTABLEKS                       R72 R70 K109 ["UploadImage"]
      574 SETTABLE                         R64 R71 R72
      575 GETTABLEKS                       R72 R70 K110 ["UserKeyboardInput"]
      577 SETTABLE                         R65 R71 R72
      578 GETTABLEKS                       R72 R70 K111 ["UserMouseInput"]
      580 SETTABLE                         R66 R71 R72
      581 GETTABLEKS                       R72 R3 K112 ["FFlagAssistantBranchServiceTool"]
      583 JUMPIFNOT                        R72 ; [+13]
      584 GETTABLEKS                       R72 R3 K113 ["EngineFeatureBranchServiceTeamCreateMergeLuau"]
      586 JUMPIFNOT                        R72 ; [+10]
      587 GETTABLEKS                       R72 R70 K114 ["BranchService"]
      589 GETIMPORT                        R73 K5 [require]
      591 GETIMPORT                        R74 K1 [script]
      593 GETTABLEKS                       R74 R74 K115 ["BranchServiceTool"]
      595 CALL                             R73 1 1
      596 SETTABLE                         R73 R71 R72
      597 GETTABLEKS                       R72 R3 K116 ["FFlagPlaytestVision"]
      599 JUMPIFNOT                        R72 ; [+3]
      600 GETTABLEKS                       R72 R70 K117 ["PlaytestLook"]
      602 SETTABLE                         R48 R71 R72
      603 GETTABLEKS                       R72 R3 K118 ["FFlagAssistantMultiPlayerAgents"]
      605 JUMPIFNOT                        R72 ; [+12]
      606 GETTABLEKS                       R72 R70 K119 ["StartMultiPlayerAgents"]
      608 SETTABLE                         R57 R71 R72
      609 GETTABLEKS                       R72 R70 K120 ["StopMultiPlayerAgents"]
      611 SETTABLE                         R59 R71 R72
      612 GETTABLEKS                       R72 R70 K121 ["MultiPlayerAgentsCommunication"]
      614 SETTABLE                         R44 R71 R72
      615 GETTABLEKS                       R72 R70 K122 ["WaitForMultiPlayerAgentsCommunication"]
      617 SETTABLE                         R68 R71 R72
      618 GETTABLEKS                       R72 R3 K123 ["FFlagAssistantVideoCaptureTool"]
      620 JUMPIFNOT                        R72 ; [+3]
      621 GETTABLEKS                       R72 R70 K124 ["VideoCapture"]
      623 SETTABLE                         R67 R71 R72
      624 GETTABLEKS                       R72 R3 K125 ["FFlagAssistantListPluginGuisTool"]
      626 JUMPIFNOT                        R72 ; [+9]
      627 GETTABLEKS                       R72 R70 K126 ["ListPluginGuis"]
      629 SETTABLE                         R38 R71 R72
      630 GETTABLEKS                       R72 R3 K127 ["FFlagAssistantCapturePluginGuiTool"]
      632 JUMPIFNOT                        R72 ; [+3]
      633 GETTABLEKS                       R72 R70 K128 ["CapturePluginGui"]
      635 SETTABLE                         R17 R71 R72
      636 GETTABLEKS                       R72 R3 K129 ["FFlagAssistantActivatePluginTool"]
      638 JUMPIFNOT                        R72 ; [+6]
      639 GETTABLEKS                       R72 R70 K130 ["ListPluginActions"]
      641 SETTABLE                         R37 R71 R72
      642 GETTABLEKS                       R72 R70 K131 ["OpenPlugin"]
      644 SETTABLE                         R47 R71 R72
      645 GETTABLEKS                       R72 R3 K132 ["FFlagAssistantOpenCloudInvokeTool"]
      647 JUMPIFNOT                        R72 ; [+6]
      648 GETTABLEKS                       R72 R3 K133 ["EngineFeatureAssistantExecuteLuauArguments"]
      650 JUMPIFNOT                        R72 ; [+3]
      651 GETTABLEKS                       R72 R70 K134 ["OpenCloudInvoke"]
      653 SETTABLE                         R45 R71 R72
      654 MOVE                             R72 R8
      655 CALL                             R72 0 1
      656 JUMPIFNOT                        R72 ; [+3]
      657 GETTABLEKS                       R72 R70 K135 ["AnimationGen"]
      659 SETTABLE                         R10 R71 R72
      660 GETTABLEKS                       R72 R3 K136 ["FFlagAssistantAnimationFromVideoTool"]
      662 JUMPIF                           R72 ; [+3]
      663 GETTABLEKS                       R72 R3 K137 ["FFlagAssistantAnimationFromVideoEnableExternalMCP"]
      665 JUMPIFNOT                        R72 ; [+3]
      666 GETTABLEKS                       R72 R70 K138 ["AnimationFromVideo"]
      668 SETTABLE                         R9 R71 R72
      669 GETTABLEKS                       R72 R3 K139 ["FFlagAssistantAvatarAutoSetupTool"]
      671 JUMPIFNOT                        R72 ; [+3]
      672 GETTABLEKS                       R72 R70 K140 ["AvatarAutoSetup"]
      674 SETTABLE                         R14 R71 R72
      675 GETTABLEKS                       R72 R3 K141 ["FFlagAssistantAvatarGenTool"]
      677 JUMPIFNOT                        R72 ; [+3]
      678 GETTABLEKS                       R72 R70 K142 ["AvatarGen"]
      680 SETTABLE                         R15 R71 R72
      681 GETTABLEKS                       R72 R70 K143 ["UpdatePlan"]
      683 GETIMPORT                        R73 K5 [require]
      685 GETIMPORT                        R74 K1 [script]
      687 GETTABLEKS                       R74 R74 K144 ["UpdatePlanTool"]
      689 CALL                             R73 1 1
      690 SETTABLE                         R73 R71 R72
      691 GETTABLEKS                       R72 R3 K145 ["FFlagAssistantSegmentMeshTool"]
      693 JUMPIFNOT                        R72 ; [+3]
      694 GETTABLEKS                       R72 R70 K146 ["SegmentMesh"]
      696 SETTABLE                         R55 R71 R72
      697 GETTABLEKS                       R72 R3 K147 ["FFlagAssistantGenerateLayoutTool"]
      699 JUMPIFNOT                        R72 ; [+3]
      700 GETTABLEKS                       R72 R70 K148 ["GenerateScene"]
      702 SETTABLE                         R28 R71 R72
      703 GETTABLEKS                       R72 R3 K149 ["FFlagAssistantBestPracticesTool"]
      705 JUMPIFNOT                        R72 ; [+3]
      706 GETTABLEKS                       R72 R70 K150 ["BestPractices"]
      708 SETTABLE                         R16 R71 R72
      709 GETTABLEKS                       R72 R3 K151 ["FFlagAssistantTextureGenTool"]
      711 JUMPIFNOT                        R72 ; [+3]
      712 GETTABLEKS                       R72 R70 K152 ["TextureGen"]
      714 SETTABLE                         R63 R71 R72
      715 GETTABLEKS                       R72 R3 K153 ["FFlagAssistantSavePlaceTool"]
      717 JUMPIFNOT                        R72 ; [+6]
      718 GETTABLEKS                       R72 R3 K154 ["EngineFeatureStudioPlaceSaver"]
      720 JUMPIFNOT                        R72 ; [+3]
      721 GETTABLEKS                       R72 R70 K155 ["SavePlace"]
      723 SETTABLE                         R53 R71 R72
      724 GETTABLEKS                       R72 R3 K156 ["FFlagAssistantMcpListStudiosTool"]
      726 JUMPIFNOT                        R72 ; [+3]
      727 GETTABLEKS                       R72 R70 K157 ["ListRobloxStudios"]
      729 SETTABLE                         R39 R71 R72
      730 GETTABLEKS                       R72 R3 K158 ["FFlagAssistantMcpListSkillsTool"]
      732 JUMPIFNOT                        R72 ; [+3]
      733 GETTABLEKS                       R72 R70 K159 ["ListSkills"]
      735 SETTABLE                         R40 R71 R72
      736 GETTABLEKS                       R72 R3 K160 ["FFlagAssistantMcpListPlaceTool"]
      738 JUMPIFNOT                        R72 ; [+3]
      739 GETTABLEKS                       R72 R70 K161 ["ListPlace"]
      741 SETTABLE                         R36 R71 R72
      742 GETTABLEKS                       R72 R3 K162 ["FFlagAssistantMcpPermissionTools"]
      744 JUMPIFNOT                        R72 ; [+6]
      745 GETTABLEKS                       R72 R70 K163 ["GetPermissions"]
      747 SETTABLE                         R30 R71 R72
      748 GETTABLEKS                       R72 R70 K164 ["RequestPermissionChange"]
      750 SETTABLE                         R52 R71 R72
      751 GETTABLEKS                       R72 R3 K165 ["FFlagAssistantMcpOpenPlaceTool"]
      753 JUMPIFNOT                        R72 ; [+6]
      754 GETTABLEKS                       R72 R70 K166 ["OpenPlace"]
      756 SETTABLE                         R46 R71 R72
      757 GETTABLEKS                       R72 R70 K167 ["ClosePlace"]
      759 SETTABLE                         R19 R71 R72
      760 GETTABLEKS                       R72 R3 K168 ["FFlagAssistantMcpSubmitFeedbackTool"]
      762 JUMPIFNOT                        R72 ; [+3]
      763 GETTABLEKS                       R72 R70 K169 ["SubmitFeedback"]
      765 SETTABLE                         R62 R71 R72
      766 DUPCLOSURE                       R72 K170 [PROTO_0]
      767 CAPTURE                          VAL R2
      768 CAPTURE                          VAL R69
      769 DUPCLOSURE                       R73 K171 [PROTO_1]
      770 CAPTURE                          VAL R7
      771 DUPTABLE                         R74 K176 [{"ToolTypes", "BestPracticesHint", "BuiltinTools", "createTools", "registerTools"}]
      772 SETTABLEKS                       R6 R74 K13 ["ToolTypes"]
      774 GETIMPORT                        R75 K5 [require]
      776 GETIMPORT                        R76 K1 [script]
      778 GETTABLEKS                       R76 R76 K25 ["BestPracticesTool"]
      780 GETTABLEKS                       R76 R76 K172 ["BestPracticesHint"]
      782 CALL                             R75 1 1
      783 SETTABLEKS                       R75 R74 K172 ["BestPracticesHint"]
      785 SETTABLEKS                       R71 R74 K173 ["BuiltinTools"]
      787 SETTABLEKS                       R72 R74 K174 ["createTools"]
      789 SETTABLEKS                       R73 R74 K175 ["registerTools"]
      791 RETURN                           R74 1
