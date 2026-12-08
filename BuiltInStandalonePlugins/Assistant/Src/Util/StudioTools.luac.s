PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+3]
        4 LOADNIL                          R2
        5 RETURN                           R2 1
        6 GETUPVAL                         R2 1
        7 JUMPIFEQ                         R1 R2 ; [+5]
        9 GETUPVAL                         R2 2
       10 JUMPIFEQ                         R1 R2 ; [+2]
       12 RETURN                           R1 1
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantBestPracticesTool"]
       16 JUMPIFNOT                        R2 ; [+4]
       17 GETUPVAL                         R2 3
       18 GETTABLEKS                       R2 R2 K1 ["FFlagAssistantBestPracticesToolInternal"]
       20 JUMPIF                           R2 ; [+1]
       21 RETURN                           R1 1
       22 GETIMPORT                        R2 K4 [table.clone]
       24 MOVE                             R3 R1
       25 CALL                             R2 1 1
       26 GETUPVAL                         R5 4
       27 GETTABLEKS                       R5 R5 K5 ["BestPractices"]
       29 FASTCALL2                        TABLE_INSERT R2 R5 ; [+4]
       31 MOVE                             R4 R2
       32 GETIMPORT                        R3 K7 [table.insert]
       34 CALL                             R3 2 0
       35 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssistantUI"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Flags"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R1 K10 ["Types"]
       23 GETTABLEKS                       R3 R3 K11 ["AssistantMode"]
       25 GETTABLEKS                       R4 R1 K12 ["Tools"]
       27 GETTABLEKS                       R4 R4 K13 ["ToolTypes"]
       29 GETTABLEKS                       R4 R4 K14 ["ToolNames"]
       31 GETTABLEKS                       R5 R1 K12 ["Tools"]
       33 GETTABLEKS                       R5 R5 K15 ["BuiltinTools"]
       35 GETTABLEKS                       R6 R1 K16 ["FlagUtils"]
       37 GETTABLEKS                       R6 R6 K17 ["getIsAnimationGenEnabled"]
       39 NEWTABLE                         R7 64 0
       41 GETTABLEKS                       R8 R4 K18 ["AnimationGen"]
       43 MOVE                             R10 R6
       44 CALL                             R10 0 1
       45 JUMPIFNOT                        R10 ; [+4]
       46 GETTABLEKS                       R10 R4 K18 ["AnimationGen"]
       48 GETTABLE                         R9 R5 R10
       49 JUMP                             ; [+1]
       50 LOADNIL                          R9
       51 SETTABLE                         R9 R7 R8
       52 GETTABLEKS                       R8 R4 K19 ["AskInput"]
       54 GETTABLEKS                       R10 R4 K19 ["AskInput"]
       56 GETTABLE                         R9 R5 R10
       57 SETTABLE                         R9 R7 R8
       58 GETTABLEKS                       R8 R4 K20 ["AssetInsert"]
       60 GETTABLEKS                       R10 R4 K20 ["AssetInsert"]
       62 GETTABLE                         R9 R5 R10
       63 SETTABLE                         R9 R7 R8
       64 GETTABLEKS                       R8 R4 K21 ["AssetSearch"]
       66 GETTABLEKS                       R10 R4 K21 ["AssetSearch"]
       68 GETTABLE                         R9 R5 R10
       69 SETTABLE                         R9 R7 R8
       70 GETTABLEKS                       R8 R4 K22 ["AvatarAutoSetup"]
       72 GETTABLEKS                       R10 R2 K23 ["FFlagAssistantAvatarAutoSetupTool"]
       74 JUMPIFNOT                        R10 ; [+4]
       75 GETTABLEKS                       R10 R4 K22 ["AvatarAutoSetup"]
       77 GETTABLE                         R9 R5 R10
       78 JUMP                             ; [+1]
       79 LOADNIL                          R9
       80 SETTABLE                         R9 R7 R8
       81 GETTABLEKS                       R8 R4 K24 ["AvatarGen"]
       83 GETTABLEKS                       R10 R2 K25 ["FFlagAssistantAvatarGenTool"]
       85 JUMPIFNOT                        R10 ; [+4]
       86 GETTABLEKS                       R10 R4 K24 ["AvatarGen"]
       88 GETTABLE                         R9 R5 R10
       89 JUMP                             ; [+1]
       90 LOADNIL                          R9
       91 SETTABLE                         R9 R7 R8
       92 GETTABLEKS                       R8 R4 K26 ["CharacterNavigation"]
       94 GETTABLEKS                       R10 R4 K26 ["CharacterNavigation"]
       96 GETTABLE                         R9 R5 R10
       97 SETTABLE                         R9 R7 R8
       98 GETTABLEKS                       R8 R4 K27 ["CompleteTodoItems"]
      100 GETTABLEKS                       R10 R4 K27 ["CompleteTodoItems"]
      102 GETTABLE                         R9 R5 R10
      103 SETTABLE                         R9 R7 R8
      104 GETTABLEKS                       R8 R4 K28 ["CreateSkill"]
      106 GETTABLEKS                       R10 R4 K28 ["CreateSkill"]
      108 GETTABLE                         R9 R5 R10
      109 SETTABLE                         R9 R7 R8
      110 GETTABLEKS                       R8 R4 K29 ["EditSkill"]
      112 GETTABLEKS                       R10 R4 K29 ["EditSkill"]
      114 GETTABLE                         R9 R5 R10
      115 SETTABLE                         R9 R7 R8
      116 GETTABLEKS                       R8 R4 K30 ["ExecuteLuau"]
      118 GETTABLEKS                       R10 R4 K30 ["ExecuteLuau"]
      120 GETTABLE                         R9 R5 R10
      121 SETTABLE                         R9 R7 R8
      122 GETTABLEKS                       R8 R4 K31 ["FileSearch"]
      124 GETTABLEKS                       R10 R4 K31 ["FileSearch"]
      126 GETTABLE                         R9 R5 R10
      127 SETTABLE                         R9 R7 R8
      128 GETTABLEKS                       R8 R4 K32 ["FinalizePlan"]
      130 GETTABLEKS                       R10 R4 K32 ["FinalizePlan"]
      132 GETTABLE                         R9 R5 R10
      133 SETTABLE                         R9 R7 R8
      134 GETTABLEKS                       R8 R4 K33 ["FromHistory"]
      136 GETTABLEKS                       R10 R4 K33 ["FromHistory"]
      138 GETTABLE                         R9 R5 R10
      139 SETTABLE                         R9 R7 R8
      140 GETTABLEKS                       R8 R4 K34 ["GameTree"]
      142 GETTABLEKS                       R10 R4 K34 ["GameTree"]
      144 GETTABLE                         R9 R5 R10
      145 SETTABLE                         R9 R7 R8
      146 GETTABLEKS                       R8 R4 K35 ["GenerateScene"]
      148 GETTABLEKS                       R10 R2 K36 ["FFlagAssistantGenerateLayoutTool"]
      150 JUMPIFNOT                        R10 ; [+4]
      151 GETTABLEKS                       R10 R4 K35 ["GenerateScene"]
      153 GETTABLE                         R9 R5 R10
      154 JUMP                             ; [+1]
      155 LOADNIL                          R9
      156 SETTABLE                         R9 R7 R8
      157 GETTABLEKS                       R8 R4 K37 ["GetConsoleOutput"]
      159 GETTABLEKS                       R10 R4 K37 ["GetConsoleOutput"]
      161 GETTABLE                         R9 R5 R10
      162 SETTABLE                         R9 R7 R8
      163 GETTABLEKS                       R8 R4 K38 ["GetStudioState"]
      165 GETTABLEKS                       R10 R4 K38 ["GetStudioState"]
      167 GETTABLE                         R9 R5 R10
      168 SETTABLE                         R9 R7 R8
      169 GETTABLEKS                       R8 R4 K39 ["GrepSearch"]
      171 GETTABLEKS                       R10 R4 K39 ["GrepSearch"]
      173 GETTABLE                         R9 R5 R10
      174 SETTABLE                         R9 R7 R8
      175 GETTABLEKS                       R8 R4 K40 ["HttpGet"]
      177 GETTABLEKS                       R10 R4 K40 ["HttpGet"]
      179 GETTABLE                         R9 R5 R10
      180 SETTABLE                         R9 R7 R8
      181 GETTABLEKS                       R8 R4 K41 ["InspectInstance"]
      183 GETTABLEKS                       R10 R4 K41 ["InspectInstance"]
      185 GETTABLE                         R9 R5 R10
      186 SETTABLE                         R9 R7 R8
      187 GETTABLEKS                       R8 R4 K42 ["JobWait"]
      189 GETTABLEKS                       R10 R4 K42 ["JobWait"]
      191 GETTABLE                         R9 R5 R10
      192 SETTABLE                         R9 R7 R8
      193 GETTABLEKS                       R8 R4 K43 ["MaterialGen"]
      195 GETTABLEKS                       R10 R4 K43 ["MaterialGen"]
      197 GETTABLE                         R9 R5 R10
      198 SETTABLE                         R9 R7 R8
      199 GETTABLEKS                       R8 R4 K44 ["MeshGen"]
      201 GETTABLEKS                       R10 R4 K44 ["MeshGen"]
      203 GETTABLE                         R9 R5 R10
      204 SETTABLE                         R9 R7 R8
      205 GETTABLEKS                       R8 R4 K45 ["MultiEdit"]
      207 GETTABLEKS                       R10 R4 K45 ["MultiEdit"]
      209 GETTABLE                         R9 R5 R10
      210 SETTABLE                         R9 R7 R8
      211 GETTABLEKS                       R8 R4 K46 ["PrimitiveGen"]
      213 GETTABLEKS                       R10 R4 K46 ["PrimitiveGen"]
      215 GETTABLE                         R9 R5 R10
      216 SETTABLE                         R9 R7 R8
      217 GETTABLEKS                       R8 R4 K47 ["QuestionAnswer"]
      219 GETTABLEKS                       R10 R4 K47 ["QuestionAnswer"]
      221 GETTABLE                         R9 R5 R10
      222 SETTABLE                         R9 R7 R8
      223 GETTABLEKS                       R8 R4 K48 ["ReadFile"]
      225 GETTABLEKS                       R10 R4 K48 ["ReadFile"]
      227 GETTABLE                         R9 R5 R10
      228 SETTABLE                         R9 R7 R8
      229 GETTABLEKS                       R8 R4 K49 ["SavePlace"]
      231 GETTABLEKS                       R10 R2 K50 ["FFlagAssistantSavePlaceTool"]
      233 JUMPIFNOT                        R10 ; [+4]
      234 GETTABLEKS                       R10 R4 K49 ["SavePlace"]
      236 GETTABLE                         R9 R5 R10
      237 JUMP                             ; [+1]
      238 LOADNIL                          R9
      239 SETTABLE                         R9 R7 R8
      240 GETTABLEKS                       R8 R4 K51 ["SegmentMesh"]
      242 GETTABLEKS                       R10 R2 K52 ["FFlagAssistantSegmentMeshTool"]
      244 JUMPIFNOT                        R10 ; [+4]
      245 GETTABLEKS                       R10 R4 K51 ["SegmentMesh"]
      247 GETTABLE                         R9 R5 R10
      248 JUMP                             ; [+1]
      249 LOADNIL                          R9
      250 SETTABLE                         R9 R7 R8
      251 GETTABLEKS                       R8 R4 K53 ["Skill"]
      253 GETTABLEKS                       R10 R4 K53 ["Skill"]
      255 GETTABLE                         R9 R5 R10
      256 SETTABLE                         R9 R7 R8
      257 GETTABLEKS                       R8 R4 K54 ["StartStopPlay"]
      259 GETTABLEKS                       R10 R4 K54 ["StartStopPlay"]
      261 GETTABLE                         R9 R5 R10
      262 SETTABLE                         R9 R7 R8
      263 GETTABLEKS                       R8 R4 K55 ["StoreImage"]
      265 GETTABLEKS                       R10 R4 K55 ["StoreImage"]
      267 GETTABLE                         R9 R5 R10
      268 SETTABLE                         R9 R7 R8
      269 GETTABLEKS                       R8 R4 K56 ["Subagent"]
      271 GETTABLEKS                       R10 R4 K56 ["Subagent"]
      273 GETTABLE                         R9 R5 R10
      274 SETTABLE                         R9 R7 R8
      275 GETTABLEKS                       R8 R4 K57 ["TextureGen"]
      277 GETTABLEKS                       R10 R2 K58 ["FFlagAssistantTextureGenTool"]
      279 JUMPIFNOT                        R10 ; [+4]
      280 GETTABLEKS                       R10 R4 K57 ["TextureGen"]
      282 GETTABLE                         R9 R5 R10
      283 JUMP                             ; [+1]
      284 LOADNIL                          R9
      285 SETTABLE                         R9 R7 R8
      286 GETTABLEKS                       R8 R4 K59 ["UpdatePlan"]
      288 GETTABLEKS                       R10 R4 K59 ["UpdatePlan"]
      290 GETTABLE                         R9 R5 R10
      291 SETTABLE                         R9 R7 R8
      292 GETTABLEKS                       R8 R4 K60 ["UserKeyboardInput"]
      294 GETTABLEKS                       R10 R4 K60 ["UserKeyboardInput"]
      296 GETTABLE                         R9 R5 R10
      297 SETTABLE                         R9 R7 R8
      298 GETTABLEKS                       R8 R4 K61 ["UserMouseInput"]
      300 GETTABLEKS                       R10 R4 K61 ["UserMouseInput"]
      302 GETTABLE                         R9 R5 R10
      303 SETTABLE                         R9 R7 R8
      304 GETTABLEKS                       R8 R2 K62 ["FFlagAssistantMultiPlayerAgents"]
      306 JUMPIFNOT                        R8 ; [+24]
      307 GETTABLEKS                       R8 R4 K63 ["StartMultiPlayerAgents"]
      309 GETTABLEKS                       R10 R4 K63 ["StartMultiPlayerAgents"]
      311 GETTABLE                         R9 R5 R10
      312 SETTABLE                         R9 R7 R8
      313 GETTABLEKS                       R8 R4 K64 ["StopMultiPlayerAgents"]
      315 GETTABLEKS                       R10 R4 K64 ["StopMultiPlayerAgents"]
      317 GETTABLE                         R9 R5 R10
      318 SETTABLE                         R9 R7 R8
      319 GETTABLEKS                       R8 R4 K65 ["MultiPlayerAgentsCommunication"]
      321 GETTABLEKS                       R10 R4 K65 ["MultiPlayerAgentsCommunication"]
      323 GETTABLE                         R9 R5 R10
      324 SETTABLE                         R9 R7 R8
      325 GETTABLEKS                       R8 R4 K66 ["WaitForMultiPlayerAgentsCommunication"]
      327 GETTABLEKS                       R10 R4 K66 ["WaitForMultiPlayerAgentsCommunication"]
      329 GETTABLE                         R9 R5 R10
      330 SETTABLE                         R9 R7 R8
      331 GETTABLEKS                       R8 R2 K67 ["FFlagAssistantVideoCaptureTool"]
      333 JUMPIFNOT                        R8 ; [+6]
      334 GETTABLEKS                       R8 R4 K68 ["VideoCapture"]
      336 GETTABLEKS                       R10 R4 K68 ["VideoCapture"]
      338 GETTABLE                         R9 R5 R10
      339 SETTABLE                         R9 R7 R8
      340 GETTABLEKS                       R8 R2 K69 ["FFlagAssistantListPluginGuisTool"]
      342 JUMPIFNOT                        R8 ; [+15]
      343 GETTABLEKS                       R8 R4 K70 ["ListPluginGuis"]
      345 GETTABLEKS                       R10 R4 K70 ["ListPluginGuis"]
      347 GETTABLE                         R9 R5 R10
      348 SETTABLE                         R9 R7 R8
      349 GETTABLEKS                       R8 R2 K71 ["FFlagAssistantCapturePluginGuiTool"]
      351 JUMPIFNOT                        R8 ; [+6]
      352 GETTABLEKS                       R8 R4 K72 ["CapturePluginGui"]
      354 GETTABLEKS                       R10 R4 K72 ["CapturePluginGui"]
      356 GETTABLE                         R9 R5 R10
      357 SETTABLE                         R9 R7 R8
      358 GETTABLEKS                       R8 R2 K73 ["FFlagAssistantActivatePluginTool"]
      360 JUMPIFNOT                        R8 ; [+12]
      361 GETTABLEKS                       R8 R4 K74 ["ListPluginActions"]
      363 GETTABLEKS                       R10 R4 K74 ["ListPluginActions"]
      365 GETTABLE                         R9 R5 R10
      366 SETTABLE                         R9 R7 R8
      367 GETTABLEKS                       R8 R4 K75 ["OpenPlugin"]
      369 GETTABLEKS                       R10 R4 K75 ["OpenPlugin"]
      371 GETTABLE                         R9 R5 R10
      372 SETTABLE                         R9 R7 R8
      373 GETTABLEKS                       R8 R2 K76 ["FFlagAssistantOpenCloudInvokeTool"]
      375 JUMPIFNOT                        R8 ; [+9]
      376 GETTABLEKS                       R8 R2 K77 ["EngineFeatureAssistantExecuteLuauArguments"]
      378 JUMPIFNOT                        R8 ; [+6]
      379 GETTABLEKS                       R8 R4 K78 ["OpenCloudInvoke"]
      381 GETTABLEKS                       R10 R4 K78 ["OpenCloudInvoke"]
      383 GETTABLE                         R9 R5 R10
      384 SETTABLE                         R9 R7 R8
      385 GETTABLEKS                       R8 R2 K79 ["FFlagAssistantMcpListStudiosTool"]
      387 JUMPIFNOT                        R8 ; [+6]
      388 GETTABLEKS                       R8 R4 K80 ["ListRobloxStudios"]
      390 GETTABLEKS                       R10 R4 K80 ["ListRobloxStudios"]
      392 GETTABLE                         R9 R5 R10
      393 SETTABLE                         R9 R7 R8
      394 GETTABLEKS                       R8 R2 K81 ["FFlagAssistantMcpListSkillsTool"]
      396 JUMPIFNOT                        R8 ; [+6]
      397 GETTABLEKS                       R8 R4 K82 ["ListSkills"]
      399 GETTABLEKS                       R10 R4 K82 ["ListSkills"]
      401 GETTABLE                         R9 R5 R10
      402 SETTABLE                         R9 R7 R8
      403 GETTABLEKS                       R8 R2 K83 ["FFlagAssistantMcpListPlaceTool"]
      405 JUMPIFNOT                        R8 ; [+6]
      406 GETTABLEKS                       R8 R4 K84 ["ListPlace"]
      408 GETTABLEKS                       R10 R4 K84 ["ListPlace"]
      410 GETTABLE                         R9 R5 R10
      411 SETTABLE                         R9 R7 R8
      412 GETTABLEKS                       R8 R2 K85 ["FFlagAssistantMcpOpenPlaceTool"]
      414 JUMPIFNOT                        R8 ; [+12]
      415 GETTABLEKS                       R8 R4 K86 ["OpenPlace"]
      417 GETTABLEKS                       R10 R4 K86 ["OpenPlace"]
      419 GETTABLE                         R9 R5 R10
      420 SETTABLE                         R9 R7 R8
      421 GETTABLEKS                       R8 R4 K87 ["ClosePlace"]
      423 GETTABLEKS                       R10 R4 K87 ["ClosePlace"]
      425 GETTABLE                         R9 R5 R10
      426 SETTABLE                         R9 R7 R8
      427 GETTABLEKS                       R8 R2 K88 ["FFlagAssistantMcpSubmitFeedbackTool"]
      429 JUMPIFNOT                        R8 ; [+6]
      430 GETTABLEKS                       R8 R4 K89 ["SubmitFeedback"]
      432 GETTABLEKS                       R10 R4 K89 ["SubmitFeedback"]
      434 GETTABLE                         R9 R5 R10
      435 SETTABLE                         R9 R7 R8
      436 GETTABLEKS                       R8 R2 K90 ["FFlagPlaytestVision"]
      438 JUMPIFNOT                        R8 ; [+6]
      439 GETTABLEKS                       R8 R4 K91 ["PlaytestLook"]
      441 GETTABLEKS                       R10 R4 K91 ["PlaytestLook"]
      443 GETTABLE                         R9 R5 R10
      444 SETTABLE                         R9 R7 R8
      445 GETTABLEKS                       R8 R2 K92 ["FFlagAssistantBestPracticesTool"]
      447 JUMPIFNOT                        R8 ; [+6]
      448 GETTABLEKS                       R8 R4 K93 ["BestPractices"]
      450 GETTABLEKS                       R10 R4 K93 ["BestPractices"]
      452 GETTABLE                         R9 R5 R10
      453 SETTABLE                         R9 R7 R8
      454 NEWTABLE                         R8 2 0
      456 GETTABLEKS                       R9 R4 K94 ["ScreenCapture"]
      458 GETTABLEKS                       R11 R4 K94 ["ScreenCapture"]
      460 GETTABLE                         R10 R5 R11
      461 SETTABLE                         R10 R8 R9
      462 GETTABLEKS                       R9 R4 K95 ["UploadImage"]
      464 GETTABLEKS                       R11 R2 K96 ["FFlagEnableAssistantImageUpload"]
      466 JUMPIFNOT                        R11 ; [+4]
      467 GETTABLEKS                       R11 R4 K95 ["UploadImage"]
      469 GETTABLE                         R10 R5 R11
      470 JUMP                             ; [+1]
      471 LOADNIL                          R10
      472 SETTABLE                         R10 R8 R9
      473 NEWTABLE                         R9 0 0
      475 NEWTABLE                         R10 1 0
      477 GETTABLEKS                       R11 R3 K97 ["Agent"]
      479 NEWTABLE                         R12 0 32
      481 GETTABLEKS                       R13 R4 K30 ["ExecuteLuau"]
      483 GETTABLEKS                       R14 R4 K31 ["FileSearch"]
      485 GETTABLEKS                       R15 R4 K34 ["GameTree"]
      487 GETTABLEKS                       R16 R4 K39 ["GrepSearch"]
      489 GETTABLEKS                       R17 R4 K20 ["AssetInsert"]
      491 GETTABLEKS                       R18 R4 K21 ["AssetSearch"]
      493 GETTABLEKS                       R19 R4 K41 ["InspectInstance"]
      495 GETTABLEKS                       R20 R4 K43 ["MaterialGen"]
      497 GETTABLEKS                       R21 R4 K44 ["MeshGen"]
      499 GETTABLEKS                       R22 R4 K45 ["MultiEdit"]
      501 GETTABLEKS                       R23 R4 K48 ["ReadFile"]
      503 GETTABLEKS                       R24 R4 K46 ["PrimitiveGen"]
      505 GETTABLEKS                       R25 R4 K53 ["Skill"]
      507 GETTABLEKS                       R26 R4 K56 ["Subagent"]
      509 GETTABLEKS                       R27 R4 K94 ["ScreenCapture"]
      511 GETTABLEKS                       R28 R4 K95 ["UploadImage"]
      513 SETLIST                          R12 R13 16 [1]
      515 GETTABLEKS                       R13 R4 K63 ["StartMultiPlayerAgents"]
      517 GETTABLEKS                       R14 R4 K64 ["StopMultiPlayerAgents"]
      519 GETTABLEKS                       R15 R4 K65 ["MultiPlayerAgentsCommunication"]
      521 GETTABLEKS                       R16 R4 K66 ["WaitForMultiPlayerAgentsCommunication"]
      523 GETTABLEKS                       R17 R4 K40 ["HttpGet"]
      525 GETTABLEKS                       R18 R4 K33 ["FromHistory"]
      527 GETTABLEKS                       R19 R4 K54 ["StartStopPlay"]
      529 GETTABLEKS                       R20 R4 K37 ["GetConsoleOutput"]
      531 GETTABLEKS                       R21 R4 K60 ["UserKeyboardInput"]
      533 GETTABLEKS                       R22 R4 K61 ["UserMouseInput"]
      535 GETTABLEKS                       R23 R4 K26 ["CharacterNavigation"]
      537 GETTABLEKS                       R24 R4 K68 ["VideoCapture"]
      539 GETTABLEKS                       R25 R4 K47 ["QuestionAnswer"]
      541 GETTABLEKS                       R26 R4 K27 ["CompleteTodoItems"]
      543 GETTABLEKS                       R27 R4 K42 ["JobWait"]
      545 GETTABLEKS                       R28 R4 K38 ["GetStudioState"]
      547 SETLIST                          R12 R13 16 [17]
      549 SETTABLE                         R12 R10 R11
      550 GETTABLEKS                       R13 R3 K97 ["Agent"]
      552 GETTABLE                         R12 R10 R13
      553 GETTABLEKS                       R13 R4 K55 ["StoreImage"]
      555 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      557 GETIMPORT                        R11 K100 [table.insert]
      559 CALL                             R11 2 0
      560 MOVE                             R11 R6
      561 CALL                             R11 0 1
      562 JUMPIFNOT                        R11 ; [+10]
      563 GETTABLEKS                       R13 R3 K97 ["Agent"]
      565 GETTABLE                         R12 R10 R13
      566 GETTABLEKS                       R13 R4 K18 ["AnimationGen"]
      568 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      570 GETIMPORT                        R11 K100 [table.insert]
      572 CALL                             R11 2 0
      573 GETTABLEKS                       R11 R2 K23 ["FFlagAssistantAvatarAutoSetupTool"]
      575 JUMPIFNOT                        R11 ; [+10]
      576 GETTABLEKS                       R13 R3 K97 ["Agent"]
      578 GETTABLE                         R12 R10 R13
      579 GETTABLEKS                       R13 R4 K22 ["AvatarAutoSetup"]
      581 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      583 GETIMPORT                        R11 K100 [table.insert]
      585 CALL                             R11 2 0
      586 GETTABLEKS                       R11 R2 K25 ["FFlagAssistantAvatarGenTool"]
      588 JUMPIFNOT                        R11 ; [+10]
      589 GETTABLEKS                       R13 R3 K97 ["Agent"]
      591 GETTABLE                         R12 R10 R13
      592 GETTABLEKS                       R13 R4 K24 ["AvatarGen"]
      594 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      596 GETIMPORT                        R11 K100 [table.insert]
      598 CALL                             R11 2 0
      599 GETTABLEKS                       R13 R3 K97 ["Agent"]
      601 GETTABLE                         R12 R10 R13
      602 GETTABLEKS                       R13 R4 K59 ["UpdatePlan"]
      604 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      606 GETIMPORT                        R11 K100 [table.insert]
      608 CALL                             R11 2 0
      609 GETTABLEKS                       R13 R3 K97 ["Agent"]
      611 GETTABLE                         R12 R10 R13
      612 GETTABLEKS                       R13 R4 K28 ["CreateSkill"]
      614 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      616 GETIMPORT                        R11 K100 [table.insert]
      618 CALL                             R11 2 0
      619 GETTABLEKS                       R13 R3 K97 ["Agent"]
      621 GETTABLE                         R12 R10 R13
      622 GETTABLEKS                       R13 R4 K29 ["EditSkill"]
      624 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      626 GETIMPORT                        R11 K100 [table.insert]
      628 CALL                             R11 2 0
      629 GETTABLEKS                       R11 R2 K52 ["FFlagAssistantSegmentMeshTool"]
      631 JUMPIFNOT                        R11 ; [+10]
      632 GETTABLEKS                       R13 R3 K97 ["Agent"]
      634 GETTABLE                         R12 R10 R13
      635 GETTABLEKS                       R13 R4 K51 ["SegmentMesh"]
      637 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      639 GETIMPORT                        R11 K100 [table.insert]
      641 CALL                             R11 2 0
      642 GETTABLEKS                       R11 R2 K58 ["FFlagAssistantTextureGenTool"]
      644 JUMPIFNOT                        R11 ; [+10]
      645 GETTABLEKS                       R13 R3 K97 ["Agent"]
      647 GETTABLE                         R12 R10 R13
      648 GETTABLEKS                       R13 R4 K57 ["TextureGen"]
      650 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      652 GETIMPORT                        R11 K100 [table.insert]
      654 CALL                             R11 2 0
      655 GETTABLEKS                       R11 R2 K69 ["FFlagAssistantListPluginGuisTool"]
      657 JUMPIFNOT                        R11 ; [+23]
      658 GETTABLEKS                       R13 R3 K97 ["Agent"]
      660 GETTABLE                         R12 R10 R13
      661 GETTABLEKS                       R13 R4 K70 ["ListPluginGuis"]
      663 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      665 GETIMPORT                        R11 K100 [table.insert]
      667 CALL                             R11 2 0
      668 GETTABLEKS                       R11 R2 K71 ["FFlagAssistantCapturePluginGuiTool"]
      670 JUMPIFNOT                        R11 ; [+10]
      671 GETTABLEKS                       R13 R3 K97 ["Agent"]
      673 GETTABLE                         R12 R10 R13
      674 GETTABLEKS                       R13 R4 K72 ["CapturePluginGui"]
      676 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      678 GETIMPORT                        R11 K100 [table.insert]
      680 CALL                             R11 2 0
      681 GETTABLEKS                       R11 R2 K73 ["FFlagAssistantActivatePluginTool"]
      683 JUMPIFNOT                        R11 ; [+20]
      684 GETTABLEKS                       R13 R3 K97 ["Agent"]
      686 GETTABLE                         R12 R10 R13
      687 GETTABLEKS                       R13 R4 K74 ["ListPluginActions"]
      689 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      691 GETIMPORT                        R11 K100 [table.insert]
      693 CALL                             R11 2 0
      694 GETTABLEKS                       R13 R3 K97 ["Agent"]
      696 GETTABLE                         R12 R10 R13
      697 GETTABLEKS                       R13 R4 K75 ["OpenPlugin"]
      699 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      701 GETIMPORT                        R11 K100 [table.insert]
      703 CALL                             R11 2 0
      704 GETTABLEKS                       R11 R2 K36 ["FFlagAssistantGenerateLayoutTool"]
      706 JUMPIFNOT                        R11 ; [+10]
      707 GETTABLEKS                       R13 R3 K97 ["Agent"]
      709 GETTABLE                         R12 R10 R13
      710 GETTABLEKS                       R13 R4 K35 ["GenerateScene"]
      712 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      714 GETIMPORT                        R11 K100 [table.insert]
      716 CALL                             R11 2 0
      717 GETTABLEKS                       R11 R2 K50 ["FFlagAssistantSavePlaceTool"]
      719 JUMPIFNOT                        R11 ; [+10]
      720 GETTABLEKS                       R13 R3 K97 ["Agent"]
      722 GETTABLE                         R12 R10 R13
      723 GETTABLEKS                       R13 R4 K49 ["SavePlace"]
      725 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      727 GETIMPORT                        R11 K100 [table.insert]
      729 CALL                             R11 2 0
      730 GETTABLEKS                       R11 R2 K101 ["FFlagAssistantAskInputToolLLM"]
      732 JUMPIFNOT                        R11 ; [+10]
      733 GETTABLEKS                       R13 R3 K97 ["Agent"]
      735 GETTABLE                         R12 R10 R13
      736 GETTABLEKS                       R13 R4 K19 ["AskInput"]
      738 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      740 GETIMPORT                        R11 K100 [table.insert]
      742 CALL                             R11 2 0
      743 GETTABLEKS                       R11 R3 K102 ["Plan"]
      745 NEWTABLE                         R12 0 9
      747 GETTABLEKS                       R13 R4 K48 ["ReadFile"]
      749 GETTABLEKS                       R14 R4 K31 ["FileSearch"]
      751 GETTABLEKS                       R15 R4 K39 ["GrepSearch"]
      753 GETTABLEKS                       R16 R4 K34 ["GameTree"]
      755 GETTABLEKS                       R17 R4 K41 ["InspectInstance"]
      757 GETTABLEKS                       R18 R4 K94 ["ScreenCapture"]
      759 GETTABLEKS                       R19 R4 K47 ["QuestionAnswer"]
      761 GETTABLEKS                       R20 R4 K32 ["FinalizePlan"]
      763 GETTABLEKS                       R21 R4 K59 ["UpdatePlan"]
      765 SETLIST                          R12 R13 9 [1]
      767 SETTABLE                         R12 R10 R11
      768 GETTABLEKS                       R11 R2 K101 ["FFlagAssistantAskInputToolLLM"]
      770 JUMPIFNOT                        R11 ; [+10]
      771 GETTABLEKS                       R13 R3 K102 ["Plan"]
      773 GETTABLE                         R12 R10 R13
      774 GETTABLEKS                       R13 R4 K19 ["AskInput"]
      776 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      778 GETIMPORT                        R11 K100 [table.insert]
      780 CALL                             R11 2 0
      781 NEWTABLE                         R11 0 16
      783 GETTABLEKS                       R12 R4 K30 ["ExecuteLuau"]
      785 GETTABLEKS                       R13 R4 K31 ["FileSearch"]
      787 GETTABLEKS                       R14 R4 K34 ["GameTree"]
      789 GETTABLEKS                       R15 R4 K39 ["GrepSearch"]
      791 GETTABLEKS                       R16 R4 K41 ["InspectInstance"]
      793 GETTABLEKS                       R17 R4 K48 ["ReadFile"]
      795 GETTABLEKS                       R18 R4 K53 ["Skill"]
      797 GETTABLEKS                       R19 R4 K56 ["Subagent"]
      799 GETTABLEKS                       R20 R4 K94 ["ScreenCapture"]
      801 GETTABLEKS                       R21 R4 K37 ["GetConsoleOutput"]
      803 GETTABLEKS                       R22 R4 K60 ["UserKeyboardInput"]
      805 GETTABLEKS                       R23 R4 K61 ["UserMouseInput"]
      807 GETTABLEKS                       R24 R4 K26 ["CharacterNavigation"]
      809 GETTABLEKS                       R25 R4 K65 ["MultiPlayerAgentsCommunication"]
      811 GETTABLEKS                       R26 R4 K66 ["WaitForMultiPlayerAgentsCommunication"]
      813 GETTABLEKS                       R27 R4 K38 ["GetStudioState"]
      815 SETLIST                          R11 R12 16 [1]
      817 NEWTABLE                         R12 0 0
      819 GETTABLEKS                       R13 R2 K90 ["FFlagPlaytestVision"]
      821 JUMPIFNOT                        R13 ; [+8]
      822 GETTABLEKS                       R15 R4 K91 ["PlaytestLook"]
      824 FASTCALL2                        TABLE_INSERT R12 R15 ; [+4]
      826 MOVE                             R14 R12
      827 GETIMPORT                        R13 K100 [table.insert]
      829 CALL                             R13 2 0
      830 GETTABLEKS                       R14 R3 K97 ["Agent"]
      832 GETTABLE                         R13 R10 R14
      833 GETTABLEKS                       R15 R3 K102 ["Plan"]
      835 GETTABLE                         R14 R10 R15
      836 DUPCLOSURE                       R15 K103 [PROTO_0]
      837 CAPTURE                          VAL R10
      838 CAPTURE                          VAL R13
      839 CAPTURE                          VAL R14
      840 CAPTURE                          VAL R2
      841 CAPTURE                          VAL R4
      842 DUPTABLE                         R16 K111 [{"DefaultTools", "ExperimentalTools", "ExperimentFeatureTools", "AssistantModeToolsAllowlist", "modeAllowlist", "MultiPlayerTestTools", "SubagentOnlyTools"}]
      843 SETTABLEKS                       R7 R16 K104 ["DefaultTools"]
      845 SETTABLEKS                       R8 R16 K105 ["ExperimentalTools"]
      847 SETTABLEKS                       R9 R16 K106 ["ExperimentFeatureTools"]
      849 SETTABLEKS                       R10 R16 K107 ["AssistantModeToolsAllowlist"]
      851 SETTABLEKS                       R15 R16 K108 ["modeAllowlist"]
      853 SETTABLEKS                       R11 R16 K109 ["MultiPlayerTestTools"]
      855 SETTABLEKS                       R12 R16 K110 ["SubagentOnlyTools"]
      857 RETURN                           R16 1
