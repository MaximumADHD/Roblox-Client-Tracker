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
      331 GETTABLEKS                       R8 R2 K67 ["FFlagAssistantBranchServiceTool"]
      333 JUMPIFNOT                        R8 ; [+9]
      334 GETTABLEKS                       R8 R2 K68 ["EngineFeatureBranchServiceTeamCreateMergeLuau"]
      336 JUMPIFNOT                        R8 ; [+6]
      337 GETTABLEKS                       R8 R4 K69 ["BranchService"]
      339 GETTABLEKS                       R10 R4 K69 ["BranchService"]
      341 GETTABLE                         R9 R5 R10
      342 SETTABLE                         R9 R7 R8
      343 GETTABLEKS                       R8 R2 K70 ["FFlagAssistantVideoCaptureTool"]
      345 JUMPIFNOT                        R8 ; [+6]
      346 GETTABLEKS                       R8 R4 K71 ["VideoCapture"]
      348 GETTABLEKS                       R10 R4 K71 ["VideoCapture"]
      350 GETTABLE                         R9 R5 R10
      351 SETTABLE                         R9 R7 R8
      352 GETTABLEKS                       R8 R2 K72 ["FFlagAssistantAnimationFromVideoTool"]
      354 JUMPIFNOT                        R8 ; [+6]
      355 GETTABLEKS                       R8 R4 K73 ["AnimationFromVideo"]
      357 GETTABLEKS                       R10 R4 K73 ["AnimationFromVideo"]
      359 GETTABLE                         R9 R5 R10
      360 SETTABLE                         R9 R7 R8
      361 GETTABLEKS                       R8 R2 K74 ["FFlagAssistantListPluginGuisTool"]
      363 JUMPIFNOT                        R8 ; [+15]
      364 GETTABLEKS                       R8 R4 K75 ["ListPluginGuis"]
      366 GETTABLEKS                       R10 R4 K75 ["ListPluginGuis"]
      368 GETTABLE                         R9 R5 R10
      369 SETTABLE                         R9 R7 R8
      370 GETTABLEKS                       R8 R2 K76 ["FFlagAssistantCapturePluginGuiTool"]
      372 JUMPIFNOT                        R8 ; [+6]
      373 GETTABLEKS                       R8 R4 K77 ["CapturePluginGui"]
      375 GETTABLEKS                       R10 R4 K77 ["CapturePluginGui"]
      377 GETTABLE                         R9 R5 R10
      378 SETTABLE                         R9 R7 R8
      379 GETTABLEKS                       R8 R2 K78 ["FFlagAssistantActivatePluginTool"]
      381 JUMPIFNOT                        R8 ; [+12]
      382 GETTABLEKS                       R8 R4 K79 ["ListPluginActions"]
      384 GETTABLEKS                       R10 R4 K79 ["ListPluginActions"]
      386 GETTABLE                         R9 R5 R10
      387 SETTABLE                         R9 R7 R8
      388 GETTABLEKS                       R8 R4 K80 ["OpenPlugin"]
      390 GETTABLEKS                       R10 R4 K80 ["OpenPlugin"]
      392 GETTABLE                         R9 R5 R10
      393 SETTABLE                         R9 R7 R8
      394 GETTABLEKS                       R8 R2 K81 ["FFlagAssistantOpenCloudInvokeTool"]
      396 JUMPIFNOT                        R8 ; [+9]
      397 GETTABLEKS                       R8 R2 K82 ["EngineFeatureAssistantExecuteLuauArguments"]
      399 JUMPIFNOT                        R8 ; [+6]
      400 GETTABLEKS                       R8 R4 K83 ["OpenCloudInvoke"]
      402 GETTABLEKS                       R10 R4 K83 ["OpenCloudInvoke"]
      404 GETTABLE                         R9 R5 R10
      405 SETTABLE                         R9 R7 R8
      406 GETTABLEKS                       R8 R2 K84 ["FFlagAssistantMcpListStudiosTool"]
      408 JUMPIFNOT                        R8 ; [+6]
      409 GETTABLEKS                       R8 R4 K85 ["ListRobloxStudios"]
      411 GETTABLEKS                       R10 R4 K85 ["ListRobloxStudios"]
      413 GETTABLE                         R9 R5 R10
      414 SETTABLE                         R9 R7 R8
      415 GETTABLEKS                       R8 R2 K86 ["FFlagAssistantMcpListSkillsTool"]
      417 JUMPIFNOT                        R8 ; [+6]
      418 GETTABLEKS                       R8 R4 K87 ["ListSkills"]
      420 GETTABLEKS                       R10 R4 K87 ["ListSkills"]
      422 GETTABLE                         R9 R5 R10
      423 SETTABLE                         R9 R7 R8
      424 GETTABLEKS                       R8 R2 K88 ["FFlagAssistantMcpListPlaceTool"]
      426 JUMPIFNOT                        R8 ; [+6]
      427 GETTABLEKS                       R8 R4 K89 ["ListPlace"]
      429 GETTABLEKS                       R10 R4 K89 ["ListPlace"]
      431 GETTABLE                         R9 R5 R10
      432 SETTABLE                         R9 R7 R8
      433 GETTABLEKS                       R8 R2 K90 ["FFlagAssistantMcpPermissionTools"]
      435 JUMPIFNOT                        R8 ; [+12]
      436 GETTABLEKS                       R8 R4 K91 ["GetPermissions"]
      438 GETTABLEKS                       R10 R4 K91 ["GetPermissions"]
      440 GETTABLE                         R9 R5 R10
      441 SETTABLE                         R9 R7 R8
      442 GETTABLEKS                       R8 R4 K92 ["RequestPermissionChange"]
      444 GETTABLEKS                       R10 R4 K92 ["RequestPermissionChange"]
      446 GETTABLE                         R9 R5 R10
      447 SETTABLE                         R9 R7 R8
      448 GETTABLEKS                       R8 R2 K93 ["FFlagAssistantMcpOpenPlaceTool"]
      450 JUMPIFNOT                        R8 ; [+12]
      451 GETTABLEKS                       R8 R4 K94 ["OpenPlace"]
      453 GETTABLEKS                       R10 R4 K94 ["OpenPlace"]
      455 GETTABLE                         R9 R5 R10
      456 SETTABLE                         R9 R7 R8
      457 GETTABLEKS                       R8 R4 K95 ["ClosePlace"]
      459 GETTABLEKS                       R10 R4 K95 ["ClosePlace"]
      461 GETTABLE                         R9 R5 R10
      462 SETTABLE                         R9 R7 R8
      463 GETTABLEKS                       R8 R2 K96 ["FFlagAssistantMcpSubmitFeedbackTool"]
      465 JUMPIFNOT                        R8 ; [+6]
      466 GETTABLEKS                       R8 R4 K97 ["SubmitFeedback"]
      468 GETTABLEKS                       R10 R4 K97 ["SubmitFeedback"]
      470 GETTABLE                         R9 R5 R10
      471 SETTABLE                         R9 R7 R8
      472 GETTABLEKS                       R8 R2 K98 ["FFlagPlaytestVision"]
      474 JUMPIFNOT                        R8 ; [+6]
      475 GETTABLEKS                       R8 R4 K99 ["PlaytestLook"]
      477 GETTABLEKS                       R10 R4 K99 ["PlaytestLook"]
      479 GETTABLE                         R9 R5 R10
      480 SETTABLE                         R9 R7 R8
      481 GETTABLEKS                       R8 R2 K100 ["FFlagAssistantBestPracticesTool"]
      483 JUMPIFNOT                        R8 ; [+6]
      484 GETTABLEKS                       R8 R4 K101 ["BestPractices"]
      486 GETTABLEKS                       R10 R4 K101 ["BestPractices"]
      488 GETTABLE                         R9 R5 R10
      489 SETTABLE                         R9 R7 R8
      490 NEWTABLE                         R8 2 0
      492 GETTABLEKS                       R9 R4 K102 ["ScreenCapture"]
      494 GETTABLEKS                       R11 R4 K102 ["ScreenCapture"]
      496 GETTABLE                         R10 R5 R11
      497 SETTABLE                         R10 R8 R9
      498 GETTABLEKS                       R9 R4 K103 ["UploadImage"]
      500 GETTABLEKS                       R11 R2 K104 ["FFlagEnableAssistantImageUpload"]
      502 JUMPIFNOT                        R11 ; [+4]
      503 GETTABLEKS                       R11 R4 K103 ["UploadImage"]
      505 GETTABLE                         R10 R5 R11
      506 JUMP                             ; [+1]
      507 LOADNIL                          R10
      508 SETTABLE                         R10 R8 R9
      509 NEWTABLE                         R9 0 0
      511 NEWTABLE                         R10 1 0
      513 GETTABLEKS                       R11 R3 K105 ["Agent"]
      515 NEWTABLE                         R12 0 32
      517 GETTABLEKS                       R13 R4 K30 ["ExecuteLuau"]
      519 GETTABLEKS                       R14 R4 K31 ["FileSearch"]
      521 GETTABLEKS                       R15 R4 K34 ["GameTree"]
      523 GETTABLEKS                       R16 R4 K39 ["GrepSearch"]
      525 GETTABLEKS                       R17 R4 K20 ["AssetInsert"]
      527 GETTABLEKS                       R18 R4 K21 ["AssetSearch"]
      529 GETTABLEKS                       R19 R4 K41 ["InspectInstance"]
      531 GETTABLEKS                       R20 R4 K43 ["MaterialGen"]
      533 GETTABLEKS                       R21 R4 K44 ["MeshGen"]
      535 GETTABLEKS                       R22 R4 K45 ["MultiEdit"]
      537 GETTABLEKS                       R23 R4 K48 ["ReadFile"]
      539 GETTABLEKS                       R24 R4 K46 ["PrimitiveGen"]
      541 GETTABLEKS                       R25 R4 K53 ["Skill"]
      543 GETTABLEKS                       R26 R4 K56 ["Subagent"]
      545 GETTABLEKS                       R27 R4 K102 ["ScreenCapture"]
      547 GETTABLEKS                       R28 R4 K103 ["UploadImage"]
      549 SETLIST                          R12 R13 16 [1]
      551 GETTABLEKS                       R13 R4 K63 ["StartMultiPlayerAgents"]
      553 GETTABLEKS                       R14 R4 K64 ["StopMultiPlayerAgents"]
      555 GETTABLEKS                       R15 R4 K65 ["MultiPlayerAgentsCommunication"]
      557 GETTABLEKS                       R16 R4 K66 ["WaitForMultiPlayerAgentsCommunication"]
      559 GETTABLEKS                       R17 R4 K40 ["HttpGet"]
      561 GETTABLEKS                       R18 R4 K33 ["FromHistory"]
      563 GETTABLEKS                       R19 R4 K54 ["StartStopPlay"]
      565 GETTABLEKS                       R20 R4 K37 ["GetConsoleOutput"]
      567 GETTABLEKS                       R21 R4 K60 ["UserKeyboardInput"]
      569 GETTABLEKS                       R22 R4 K61 ["UserMouseInput"]
      571 GETTABLEKS                       R23 R4 K26 ["CharacterNavigation"]
      573 GETTABLEKS                       R24 R4 K71 ["VideoCapture"]
      575 GETTABLEKS                       R25 R4 K47 ["QuestionAnswer"]
      577 GETTABLEKS                       R26 R4 K27 ["CompleteTodoItems"]
      579 GETTABLEKS                       R27 R4 K42 ["JobWait"]
      581 GETTABLEKS                       R28 R4 K38 ["GetStudioState"]
      583 SETLIST                          R12 R13 16 [17]
      585 SETTABLE                         R12 R10 R11
      586 GETTABLEKS                       R11 R2 K67 ["FFlagAssistantBranchServiceTool"]
      588 JUMPIFNOT                        R11 ; [+13]
      589 GETTABLEKS                       R11 R2 K68 ["EngineFeatureBranchServiceTeamCreateMergeLuau"]
      591 JUMPIFNOT                        R11 ; [+10]
      592 GETTABLEKS                       R13 R3 K105 ["Agent"]
      594 GETTABLE                         R12 R10 R13
      595 GETTABLEKS                       R13 R4 K69 ["BranchService"]
      597 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      599 GETIMPORT                        R11 K108 [table.insert]
      601 CALL                             R11 2 0
      602 GETTABLEKS                       R13 R3 K105 ["Agent"]
      604 GETTABLE                         R12 R10 R13
      605 GETTABLEKS                       R13 R4 K55 ["StoreImage"]
      607 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      609 GETIMPORT                        R11 K108 [table.insert]
      611 CALL                             R11 2 0
      612 MOVE                             R11 R6
      613 CALL                             R11 0 1
      614 JUMPIFNOT                        R11 ; [+10]
      615 GETTABLEKS                       R13 R3 K105 ["Agent"]
      617 GETTABLE                         R12 R10 R13
      618 GETTABLEKS                       R13 R4 K18 ["AnimationGen"]
      620 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      622 GETIMPORT                        R11 K108 [table.insert]
      624 CALL                             R11 2 0
      625 GETTABLEKS                       R11 R2 K72 ["FFlagAssistantAnimationFromVideoTool"]
      627 JUMPIFNOT                        R11 ; [+10]
      628 GETTABLEKS                       R13 R3 K105 ["Agent"]
      630 GETTABLE                         R12 R10 R13
      631 GETTABLEKS                       R13 R4 K73 ["AnimationFromVideo"]
      633 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      635 GETIMPORT                        R11 K108 [table.insert]
      637 CALL                             R11 2 0
      638 GETTABLEKS                       R11 R2 K23 ["FFlagAssistantAvatarAutoSetupTool"]
      640 JUMPIFNOT                        R11 ; [+10]
      641 GETTABLEKS                       R13 R3 K105 ["Agent"]
      643 GETTABLE                         R12 R10 R13
      644 GETTABLEKS                       R13 R4 K22 ["AvatarAutoSetup"]
      646 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      648 GETIMPORT                        R11 K108 [table.insert]
      650 CALL                             R11 2 0
      651 GETTABLEKS                       R11 R2 K25 ["FFlagAssistantAvatarGenTool"]
      653 JUMPIFNOT                        R11 ; [+10]
      654 GETTABLEKS                       R13 R3 K105 ["Agent"]
      656 GETTABLE                         R12 R10 R13
      657 GETTABLEKS                       R13 R4 K24 ["AvatarGen"]
      659 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      661 GETIMPORT                        R11 K108 [table.insert]
      663 CALL                             R11 2 0
      664 GETTABLEKS                       R13 R3 K105 ["Agent"]
      666 GETTABLE                         R12 R10 R13
      667 GETTABLEKS                       R13 R4 K59 ["UpdatePlan"]
      669 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      671 GETIMPORT                        R11 K108 [table.insert]
      673 CALL                             R11 2 0
      674 GETTABLEKS                       R13 R3 K105 ["Agent"]
      676 GETTABLE                         R12 R10 R13
      677 GETTABLEKS                       R13 R4 K28 ["CreateSkill"]
      679 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      681 GETIMPORT                        R11 K108 [table.insert]
      683 CALL                             R11 2 0
      684 GETTABLEKS                       R13 R3 K105 ["Agent"]
      686 GETTABLE                         R12 R10 R13
      687 GETTABLEKS                       R13 R4 K29 ["EditSkill"]
      689 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      691 GETIMPORT                        R11 K108 [table.insert]
      693 CALL                             R11 2 0
      694 GETTABLEKS                       R11 R2 K52 ["FFlagAssistantSegmentMeshTool"]
      696 JUMPIFNOT                        R11 ; [+10]
      697 GETTABLEKS                       R13 R3 K105 ["Agent"]
      699 GETTABLE                         R12 R10 R13
      700 GETTABLEKS                       R13 R4 K51 ["SegmentMesh"]
      702 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      704 GETIMPORT                        R11 K108 [table.insert]
      706 CALL                             R11 2 0
      707 GETTABLEKS                       R11 R2 K58 ["FFlagAssistantTextureGenTool"]
      709 JUMPIFNOT                        R11 ; [+10]
      710 GETTABLEKS                       R13 R3 K105 ["Agent"]
      712 GETTABLE                         R12 R10 R13
      713 GETTABLEKS                       R13 R4 K57 ["TextureGen"]
      715 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      717 GETIMPORT                        R11 K108 [table.insert]
      719 CALL                             R11 2 0
      720 GETTABLEKS                       R11 R2 K74 ["FFlagAssistantListPluginGuisTool"]
      722 JUMPIFNOT                        R11 ; [+23]
      723 GETTABLEKS                       R13 R3 K105 ["Agent"]
      725 GETTABLE                         R12 R10 R13
      726 GETTABLEKS                       R13 R4 K75 ["ListPluginGuis"]
      728 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      730 GETIMPORT                        R11 K108 [table.insert]
      732 CALL                             R11 2 0
      733 GETTABLEKS                       R11 R2 K76 ["FFlagAssistantCapturePluginGuiTool"]
      735 JUMPIFNOT                        R11 ; [+10]
      736 GETTABLEKS                       R13 R3 K105 ["Agent"]
      738 GETTABLE                         R12 R10 R13
      739 GETTABLEKS                       R13 R4 K77 ["CapturePluginGui"]
      741 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      743 GETIMPORT                        R11 K108 [table.insert]
      745 CALL                             R11 2 0
      746 GETTABLEKS                       R11 R2 K78 ["FFlagAssistantActivatePluginTool"]
      748 JUMPIFNOT                        R11 ; [+20]
      749 GETTABLEKS                       R13 R3 K105 ["Agent"]
      751 GETTABLE                         R12 R10 R13
      752 GETTABLEKS                       R13 R4 K79 ["ListPluginActions"]
      754 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      756 GETIMPORT                        R11 K108 [table.insert]
      758 CALL                             R11 2 0
      759 GETTABLEKS                       R13 R3 K105 ["Agent"]
      761 GETTABLE                         R12 R10 R13
      762 GETTABLEKS                       R13 R4 K80 ["OpenPlugin"]
      764 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      766 GETIMPORT                        R11 K108 [table.insert]
      768 CALL                             R11 2 0
      769 GETTABLEKS                       R11 R2 K36 ["FFlagAssistantGenerateLayoutTool"]
      771 JUMPIFNOT                        R11 ; [+10]
      772 GETTABLEKS                       R13 R3 K105 ["Agent"]
      774 GETTABLE                         R12 R10 R13
      775 GETTABLEKS                       R13 R4 K35 ["GenerateScene"]
      777 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      779 GETIMPORT                        R11 K108 [table.insert]
      781 CALL                             R11 2 0
      782 GETTABLEKS                       R11 R2 K50 ["FFlagAssistantSavePlaceTool"]
      784 JUMPIFNOT                        R11 ; [+10]
      785 GETTABLEKS                       R13 R3 K105 ["Agent"]
      787 GETTABLE                         R12 R10 R13
      788 GETTABLEKS                       R13 R4 K49 ["SavePlace"]
      790 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      792 GETIMPORT                        R11 K108 [table.insert]
      794 CALL                             R11 2 0
      795 GETTABLEKS                       R11 R2 K109 ["FFlagAssistantAskInputToolLLM"]
      797 JUMPIFNOT                        R11 ; [+10]
      798 GETTABLEKS                       R13 R3 K105 ["Agent"]
      800 GETTABLE                         R12 R10 R13
      801 GETTABLEKS                       R13 R4 K19 ["AskInput"]
      803 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      805 GETIMPORT                        R11 K108 [table.insert]
      807 CALL                             R11 2 0
      808 GETTABLEKS                       R11 R3 K110 ["Plan"]
      810 NEWTABLE                         R12 0 9
      812 GETTABLEKS                       R13 R4 K48 ["ReadFile"]
      814 GETTABLEKS                       R14 R4 K31 ["FileSearch"]
      816 GETTABLEKS                       R15 R4 K39 ["GrepSearch"]
      818 GETTABLEKS                       R16 R4 K34 ["GameTree"]
      820 GETTABLEKS                       R17 R4 K41 ["InspectInstance"]
      822 GETTABLEKS                       R18 R4 K102 ["ScreenCapture"]
      824 GETTABLEKS                       R19 R4 K47 ["QuestionAnswer"]
      826 GETTABLEKS                       R20 R4 K32 ["FinalizePlan"]
      828 GETTABLEKS                       R21 R4 K59 ["UpdatePlan"]
      830 SETLIST                          R12 R13 9 [1]
      832 SETTABLE                         R12 R10 R11
      833 GETTABLEKS                       R11 R2 K109 ["FFlagAssistantAskInputToolLLM"]
      835 JUMPIFNOT                        R11 ; [+10]
      836 GETTABLEKS                       R13 R3 K110 ["Plan"]
      838 GETTABLE                         R12 R10 R13
      839 GETTABLEKS                       R13 R4 K19 ["AskInput"]
      841 FASTCALL2                        TABLE_INSERT R12 R13 ; [+3]
      843 GETIMPORT                        R11 K108 [table.insert]
      845 CALL                             R11 2 0
      846 NEWTABLE                         R11 0 16
      848 GETTABLEKS                       R12 R4 K30 ["ExecuteLuau"]
      850 GETTABLEKS                       R13 R4 K31 ["FileSearch"]
      852 GETTABLEKS                       R14 R4 K34 ["GameTree"]
      854 GETTABLEKS                       R15 R4 K39 ["GrepSearch"]
      856 GETTABLEKS                       R16 R4 K41 ["InspectInstance"]
      858 GETTABLEKS                       R17 R4 K48 ["ReadFile"]
      860 GETTABLEKS                       R18 R4 K53 ["Skill"]
      862 GETTABLEKS                       R19 R4 K56 ["Subagent"]
      864 GETTABLEKS                       R20 R4 K102 ["ScreenCapture"]
      866 GETTABLEKS                       R21 R4 K37 ["GetConsoleOutput"]
      868 GETTABLEKS                       R22 R4 K60 ["UserKeyboardInput"]
      870 GETTABLEKS                       R23 R4 K61 ["UserMouseInput"]
      872 GETTABLEKS                       R24 R4 K26 ["CharacterNavigation"]
      874 GETTABLEKS                       R25 R4 K65 ["MultiPlayerAgentsCommunication"]
      876 GETTABLEKS                       R26 R4 K66 ["WaitForMultiPlayerAgentsCommunication"]
      878 GETTABLEKS                       R27 R4 K38 ["GetStudioState"]
      880 SETLIST                          R11 R12 16 [1]
      882 NEWTABLE                         R12 0 0
      884 GETTABLEKS                       R13 R2 K98 ["FFlagPlaytestVision"]
      886 JUMPIFNOT                        R13 ; [+8]
      887 GETTABLEKS                       R15 R4 K99 ["PlaytestLook"]
      889 FASTCALL2                        TABLE_INSERT R12 R15 ; [+4]
      891 MOVE                             R14 R12
      892 GETIMPORT                        R13 K108 [table.insert]
      894 CALL                             R13 2 0
      895 GETTABLEKS                       R14 R3 K105 ["Agent"]
      897 GETTABLE                         R13 R10 R14
      898 GETTABLEKS                       R15 R3 K110 ["Plan"]
      900 GETTABLE                         R14 R10 R15
      901 DUPCLOSURE                       R15 K111 [PROTO_0]
      902 CAPTURE                          VAL R10
      903 CAPTURE                          VAL R13
      904 CAPTURE                          VAL R14
      905 CAPTURE                          VAL R2
      906 CAPTURE                          VAL R4
      907 DUPTABLE                         R16 K119 [{"DefaultTools", "ExperimentalTools", "ExperimentFeatureTools", "AssistantModeToolsAllowlist", "modeAllowlist", "MultiPlayerTestTools", "SubagentOnlyTools"}]
      908 SETTABLEKS                       R7 R16 K112 ["DefaultTools"]
      910 SETTABLEKS                       R8 R16 K113 ["ExperimentalTools"]
      912 SETTABLEKS                       R9 R16 K114 ["ExperimentFeatureTools"]
      914 SETTABLEKS                       R10 R16 K115 ["AssistantModeToolsAllowlist"]
      916 SETTABLEKS                       R15 R16 K116 ["modeAllowlist"]
      918 SETTABLEKS                       R11 R16 K117 ["MultiPlayerTestTools"]
      920 SETTABLEKS                       R12 R16 K118 ["SubagentOnlyTools"]
      922 RETURN                           R16 1
