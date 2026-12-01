PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setVersionMismatch"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQ                      R0 R2 ; [+2]
        3 LOADB                            R1 0 +1
        4 LOADB                            R1 1
        5 JUMPIFNOT                        R1 ; [+9]
        6 GETIMPORT                        R2 K1 [warn]
        8 LOADK                            R3 K2 ["Assistant plugin version changed from %* to %*. This may cause instability when using Assistant or the MCP server. Please restart Roblox Studio to fix."]
        9 MOVE                             R5 R0
       10 GETUPVAL                         R6 0
       11 NAMECALL                         R3 R3 K3 ["format"]
       13 CALL                             R3 3 1
       14 CALL                             R2 1 0
       15 GETUPVAL                         R2 1
       16 LOADK                            R4 K4 ["AssistantVersionMismatch"]
       17 MOVE                             R5 R1
       18 NAMECALL                         R2 R2 K5 ["SetItem"]
       20 CALL                             R2 3 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+27]
        2 DUPCLOSURE                       R0 K0 [PROTO_0]
        3 CAPTURE                          UPVAL U1
        4 GETUPVAL                         R1 2
        5 LOADK                            R3 K1 ["AssistantVersionMismatch"]
        6 MOVE                             R4 R0
        7 NAMECALL                         R1 R1 K2 ["OnSetItem"]
        9 CALL                             R1 3 0
       10 GETUPVAL                         R1 2
       11 LOADK                            R3 K1 ["AssistantVersionMismatch"]
       12 LOADB                            R4 0
       13 NAMECALL                         R1 R1 K3 ["GetItem"]
       15 CALL                             R1 3 1
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K4 ["setVersionMismatch"]
       19 MOVE                             R3 R1
       20 CALL                             R2 1 0
       21 GETUPVAL                         R1 2
       22 LOADK                            R3 K5 ["AssistantVersion"]
       23 GETUPVAL                         R4 3
       24 NAMECALL                         R1 R1 K6 ["SetItem"]
       26 CALL                             R1 3 0
       27 LOADNIL                          R1
       28 RETURN                           R1 1
       29 NEWCLOSURE                       R0 P1
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          UPVAL U2
       32 GETUPVAL                         R1 2
       33 LOADK                            R3 K5 ["AssistantVersion"]
       34 MOVE                             R4 R0
       35 NAMECALL                         R1 R1 K2 ["OnSetItem"]
       37 CALL                             R1 3 0
       38 GETUPVAL                         R1 2
       39 LOADK                            R3 K5 ["AssistantVersion"]
       40 LOADNIL                          R4
       41 NAMECALL                         R1 R1 K3 ["GetItem"]
       43 CALL                             R1 3 1
       44 GETUPVAL                         R3 3
       45 JUMPIFNOTEQ                      R1 R3 ; [+2]
       47 LOADB                            R2 0 +1
       48 LOADB                            R2 1
       49 JUMPIFNOT                        R2 ; [+9]
       50 GETIMPORT                        R3 K8 [warn]
       52 LOADK                            R4 K9 ["Assistant plugin version changed from %* to %*. This may cause instability when using Assistant or the MCP server. Please restart Roblox Studio to fix."]
       53 MOVE                             R6 R1
       54 GETUPVAL                         R7 3
       55 NAMECALL                         R4 R4 K10 ["format"]
       57 CALL                             R4 3 1
       58 CALL                             R3 1 0
       59 GETUPVAL                         R3 2
       60 LOADK                            R5 K1 ["AssistantVersionMismatch"]
       61 MOVE                             R6 R2
       62 NAMECALL                         R3 R3 K6 ["SetItem"]
       64 CALL                             R3 3 0
       65 LOADNIL                          R1
       66 RETURN                           R1 1

PROTO_3:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          VAL R1
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R2
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R3 K1 [pcall]
        8 CALL                             R3 1 2
        9 JUMPIF                           R3 ; [+8]
       10 GETIMPORT                        R5 K3 [warn]
       12 LOADK                            R6 K4 ["Failed to track Assistant plugin version mismatch: %*"]
       13 MOVE                             R8 R4
       14 NAMECALL                         R6 R6 K5 ["format"]
       16 CALL                             R6 2 1
       17 CALL                             R5 1 0
       18 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["SlashCommandDescriptions"]
        2 LOADK                            R4 K1 ["%*Mode"]
        3 MOVE                             R6 R0
        4 NAMECALL                         R4 R4 K2 ["format"]
        6 CALL                             R4 2 1
        7 NAMECALL                         R1 R1 K3 ["getText"]
        9 CALL                             R1 3 -1
       10 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["destroy"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["destroy"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+18]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["Types"]
        6 GETTABLEKS                       R1 R1 K1 ["Edit"]
        8 JUMPIFNOTEQ                      R0 R1 ; [+11]
       10 GETUPVAL                         R0 3
       11 GETUPVAL                         R2 4
       12 GETTABLEKS                       R2 R2 K2 ["Identity"]
       14 GETTABLEKS                       R2 R2 K3 ["Standalone"]
       16 LOADB                            R3 0
       17 NAMECALL                         R0 R0 K4 ["Fire"]
       19 CALL                             R0 3 0
       20 GETUPVAL                         R0 5
       21 NAMECALL                         R0 R0 K5 ["Destroy"]
       23 CALL                             R0 1 0
       24 GETUPVAL                         R0 6
       25 GETTABLEKS                       R0 R0 K6 ["Guest"]
       27 GETTABLEKS                       R0 R0 K7 ["Environment"]
       29 GETTABLEKS                       R0 R0 K8 ["destroy"]
       31 GETUPVAL                         R1 7
       32 CALL                             R0 1 0
       33 GETUPVAL                         R0 8
       34 GETTABLEKS                       R0 R0 K8 ["destroy"]
       36 CALL                             R0 0 0
       37 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["printToStudioLogAsync"]
        3 LOADK                            R1 K1 ["AssistantVersion: %*"]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K2 ["getVersion"]
        7 CALL                             R3 0 1
        8 NAMECALL                         R1 R1 K3 ["format"]
       10 CALL                             R1 2 1
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R3 0
        1 JUMPIFEQKS                       R3 K0 ["<dev>"] ; [+6]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["setVersionOverride"]
        6 GETUPVAL                         R4 0
        7 CALL                             R3 1 0
        8 JUMPIFNOT                        R2 ; [+10]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["create"]
       12 GETUPVAL                         R4 3
       13 CALL                             R3 1 1
       14 GETUPVAL                         R4 4
       15 GETTABLEKS                       R4 R4 K3 ["set"]
       17 MOVE                             R5 R3
       18 CALL                             R4 1 0
       19 GETUPVAL                         R3 5
       20 MOVE                             R4 R0
       21 MOVE                             R5 R1
       22 MOVE                             R6 R2
       23 CALL                             R3 3 1
       24 GETUPVAL                         R4 6
       25 GETTABLEKS                       R4 R4 K4 ["FFlagAssistantVersionMismatchWarning"]
       27 JUMPIFNOT                        R4 ; [+22]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K5 ["getVersion"]
       31 CALL                             R4 0 1
       32 NEWCLOSURE                       R6 P0
       33 CAPTURE                          VAL R2
       34 CAPTURE                          UPVAL U1
       35 CAPTURE                          VAL R0
       36 CAPTURE                          VAL R4
       37 FASTPCALL                        pcall 1 ; [+2]
       38 GETIMPORT                        R5 K7 [pcall]
       40 CALL                             R5 1 2
       41 JUMPIF                           R5 ; [+8]
       42 GETIMPORT                        R7 K9 [warn]
       44 LOADK                            R8 K10 ["Failed to track Assistant plugin version mismatch: %*"]
       45 MOVE                             R10 R6
       46 NAMECALL                         R8 R8 K11 ["format"]
       48 CALL                             R8 2 1
       49 CALL                             R7 1 0
       50 GETUPVAL                         R4 7
       51 MOVE                             R5 R1
       52 MOVE                             R6 R2
       53 MOVE                             R7 R3
       54 CALL                             R4 3 1
       55 GETUPVAL                         R5 8
       56 MOVE                             R6 R1
       57 MOVE                             R7 R3
       58 CALL                             R5 2 0
       59 GETUPVAL                         R5 9
       60 MOVE                             R6 R1
       61 MOVE                             R7 R3
       62 CALL                             R5 2 0
       63 GETUPVAL                         R5 10
       64 MOVE                             R6 R1
       65 MOVE                             R7 R3
       66 CALL                             R5 2 0
       67 JUMPIFNOT                        R2 ; [+9]
       68 GETUPVAL                         R5 11
       69 GETTABLEKS                       R5 R5 K12 ["Utils"]
       71 GETTABLEKS                       R5 R5 K13 ["BuildParityChatStart"]
       73 GETTABLEKS                       R5 R5 K14 ["initializeAsync"]
       75 MOVE                             R6 R3
       76 CALL                             R5 1 0
       77 GETUPVAL                         R5 12
       78 GETTABLEKS                       R5 R5 K15 ["initialize"]
       80 MOVE                             R6 R1
       81 MOVE                             R7 R3
       82 CALL                             R5 2 0
       83 GETUPVAL                         R5 13
       84 GETTABLEKS                       R5 R5 K15 ["initialize"]
       86 MOVE                             R6 R1
       87 MOVE                             R7 R3
       88 CALL                             R5 2 0
       89 GETUPVAL                         R5 14
       90 CALL                             R5 0 1
       91 JUMPIFNOT                        R5 ; [+6]
       92 GETUPVAL                         R5 15
       93 GETTABLEKS                       R5 R5 K15 ["initialize"]
       95 MOVE                             R6 R1
       96 MOVE                             R7 R3
       97 CALL                             R5 2 0
       98 GETUPVAL                         R5 16
       99 GETTABLEKS                       R5 R5 K16 ["getDataModelType"]
      101 CALL                             R5 0 1
      102 GETUPVAL                         R6 14
      103 CALL                             R6 0 1
      104 JUMPIF                           R6 ; [+4]
      105 GETUPVAL                         R7 6
      106 GETTABLEKS                       R7 R7 K17 ["FFlagAssistantDisableApplyEditDataModelAvailability"]
      108 NOT                              R6 R7
      109 GETUPVAL                         R7 17
      110 GETTABLEKS                       R7 R7 K18 ["event"]
      112 MOVE                             R8 R1
      113 GETUPVAL                         R9 18
      114 GETTABLEKS                       R9 R9 K19 ["EditDataModelAvailabilityChangedEventKey"]
      116 CALL                             R7 2 1
      117 JUMPIFNOT                        R6 ; [+16]
      118 GETUPVAL                         R8 16
      119 GETTABLEKS                       R8 R8 K20 ["Types"]
      121 GETTABLEKS                       R8 R8 K21 ["Edit"]
      123 JUMPIFNOTEQ                      R5 R8 ; [+10]
      125 GETUPVAL                         R10 19
      126 GETTABLEKS                       R10 R10 K22 ["Identity"]
      128 GETTABLEKS                       R10 R10 K23 ["Standalone"]
      130 LOADB                            R11 1
      131 NAMECALL                         R8 R7 K24 ["Fire"]
      133 CALL                             R8 3 0
      134 GETUPVAL                         R8 11
      135 GETTABLEKS                       R8 R8 K25 ["Guest"]
      137 GETTABLEKS                       R8 R8 K26 ["startGuest"]
      139 DUPTABLE                         R9 K31 [{"clientIdentifier", "net", "llmNet", "EnvironmentOverride"}]
      140 GETUPVAL                         R10 20
      141 GETTABLEKS                       R10 R10 K32 ["MCP_CLIENT_IDENTIFIER"]
      143 SETTABLEKS                       R10 R9 K27 ["clientIdentifier"]
      145 SETTABLEKS                       R1 R9 K28 ["net"]
      147 GETUPVAL                         R11 6
      148 GETTABLEKS                       R11 R11 K33 ["FFlagAssistantMultiPlayerAgents"]
      150 JUMPIFNOT                        R11 ; [+19]
      151 GETUPVAL                         R10 19
      152 GETTABLEKS                       R10 R10 K34 ["new"]
      154 DUPTABLE                         R11 K37 [{"implementation", "identity"}]
      155 GETUPVAL                         R12 19
      156 GETTABLEKS                       R12 R12 K38 ["ImplementationKind"]
      158 GETTABLEKS                       R12 R12 K39 ["Callback"]
      160 SETTABLEKS                       R12 R11 K35 ["implementation"]
      162 GETUPVAL                         R12 21
      163 GETTABLEKS                       R12 R12 K40 ["getSelfIdentity"]
      165 CALL                             R12 0 1
      166 SETTABLEKS                       R12 R11 K36 ["identity"]
      168 CALL                             R10 1 1
      169 JUMP                             ; [+1]
      170 MOVE                             R10 R1
      171 SETTABLEKS                       R10 R9 K29 ["llmNet"]
      173 SETTABLEKS                       R3 R9 K30 ["EnvironmentOverride"]
      175 CALL                             R8 1 0
      176 GETUPVAL                         R8 22
      177 GETTABLEKS                       R8 R8 K41 ["configureModelContextProtocol"]
      179 CALL                             R8 0 0
      180 JUMPIFNOT                        R2 ; [+29]
      181 GETUPVAL                         R8 11
      182 GETTABLEKS                       R8 R8 K42 ["Skills"]
      184 GETTABLEKS                       R8 R8 K43 ["getDisabledSetAsync"]
      186 MOVE                             R9 R3
      187 CALL                             R8 1 1
      188 GETUPVAL                         R9 11
      189 GETTABLEKS                       R9 R9 K42 ["Skills"]
      191 GETTABLEKS                       R9 R9 K44 ["getEnabledSetAsync"]
      193 MOVE                             R10 R3
      194 CALL                             R9 1 1
      195 GETUPVAL                         R10 11
      196 GETTABLEKS                       R10 R10 K42 ["Skills"]
      198 GETTABLEKS                       R10 R10 K45 ["registerAll"]
      200 MOVE                             R11 R8
      201 MOVE                             R12 R9
      202 CALL                             R10 2 0
      203 GETUPVAL                         R10 11
      204 GETTABLEKS                       R10 R10 K42 ["Skills"]
      206 GETTABLEKS                       R10 R10 K46 ["loadUserSkillsAsync"]
      208 MOVE                             R11 R3
      209 CALL                             R10 1 0
      210 GETUPVAL                         R8 11
      211 GETTABLEKS                       R8 R8 K47 ["Subagents"]
      213 GETTABLEKS                       R8 R8 K45 ["registerAll"]
      215 CALL                             R8 0 0
      216 GETUPVAL                         R8 11
      217 GETTABLEKS                       R8 R8 K47 ["Subagents"]
      219 GETTABLEKS                       R8 R8 K48 ["setRequestHandler"]
      221 GETUPVAL                         R10 6
      222 GETTABLEKS                       R10 R10 K49 ["FFlagDebugEnableTestLLMAdapter"]
      224 JUMPIFNOT                        R10 ; [+4]
      225 GETUPVAL                         R9 23
      226 GETTABLEKS                       R9 R9 K50 ["requestHandler"]
      228 JUMP                             ; [+5]
      229 GETUPVAL                         R9 24
      230 GETTABLEKS                       R9 R9 K51 ["createRequestHandler"]
      232 MOVE                             R10 R0
      233 CALL                             R9 1 1
      234 CALL                             R8 1 0
      235 GETUPVAL                         R8 11
      236 GETTABLEKS                       R8 R8 K52 ["Tools"]
      238 GETTABLEKS                       R8 R8 K53 ["createTools"]
      240 DUPTABLE                         R9 K55 [{"tools", "net"}]
      241 GETUPVAL                         R10 25
      242 GETTABLEKS                       R10 R10 K56 ["DefaultTools"]
      244 SETTABLEKS                       R10 R9 K54 ["tools"]
      246 SETTABLEKS                       R1 R9 K28 ["net"]
      248 CALL                             R8 1 1
      249 JUMPIFNOT                        R2 ; [+7]
      250 GETUPVAL                         R9 11
      251 GETTABLEKS                       R9 R9 K52 ["Tools"]
      253 GETTABLEKS                       R9 R9 K57 ["registerTools"]
      255 MOVE                             R10 R8
      256 CALL                             R9 1 0
      257 GETUPVAL                         R9 11
      258 GETTABLEKS                       R9 R9 K58 ["UIToolRegistry"]
      260 GETTABLEKS                       R9 R9 K59 ["registerModeCommands"]
      262 GETUPVAL                         R10 11
      263 GETTABLEKS                       R10 R10 K20 ["Types"]
      265 GETTABLEKS                       R10 R10 K60 ["getAssistantModeOrdered"]
      267 CALL                             R10 0 1
      268 DUPCLOSURE                       R11 K61 [PROTO_4]
      269 CAPTURE                          UPVAL U26
      270 CALL                             R9 2 0
      271 GETUPVAL                         R9 27
      272 GETTABLEKS                       R9 R9 K34 ["new"]
      274 GETUPVAL                         R10 28
      275 MOVE                             R11 R1
      276 GETUPVAL                         R12 25
      277 GETTABLEKS                       R12 R12 K62 ["ExperimentalTools"]
      279 GETUPVAL                         R13 25
      280 GETTABLEKS                       R13 R13 K63 ["ExperimentFeatureTools"]
      282 MOVE                             R14 R2
      283 CALL                             R9 5 1
      284 GETTABLEKS                       R10 R9 K64 ["trackUserLoggedIn"]
      286 CALL                             R10 0 0
      287 GETUPVAL                         R10 29
      288 GETTABLEKS                       R10 R10 K65 ["connect"]
      290 MOVE                             R11 R0
      291 MOVE                             R12 R1
      292 MOVE                             R13 R3
      293 CALL                             R10 3 0
      294 LOADNIL                          R10
      295 GETUPVAL                         R11 6
      296 GETTABLEKS                       R11 R11 K66 ["FFlagAssistantStartMcpServerWithoutUI"]
      298 JUMPIFNOT                        R11 ; [+67]
      299 JUMPIFNOT                        R2 ; [+66]
      300 GETUPVAL                         R11 6
      301 GETTABLEKS                       R11 R11 K67 ["FFlagMCPClientCountAsASetting"]
      303 JUMPIFNOT                        R11 ; [+7]
      304 GETUPVAL                         R11 30
      305 GETTABLEKS                       R11 R11 K34 ["new"]
      307 MOVE                             R12 R0
      308 CALL                             R11 1 1
      309 MOVE                             R10 R11
      310 JUMP                             ; [+5]
      311 GETUPVAL                         R11 30
      312 GETTABLEKS                       R11 R11 K34 ["new"]
      314 CALL                             R11 0 1
      315 MOVE                             R10 R11
      316 FASTCALL2K                       ASSERT R10 K68 ; [+5]
      318 MOVE                             R12 R10
      319 LOADK                            R13 K68 ["Failed to create external server controller"]
      320 GETIMPORT                        R11 K70 [assert]
      322 CALL                             R11 2 0
      323 GETTABLEKS                       R11 R10 K71 ["init"]
      325 CALL                             R11 0 0
      326 GETTABLEKS                       R11 R0 K72 ["Unloading"]
      328 NEWCLOSURE                       R13 P2
      329 CAPTURE                          REF R10
      330 NAMECALL                         R11 R11 K73 ["Connect"]
      332 CALL                             R11 2 0
      333 GETUPVAL                         R11 6
      334 GETTABLEKS                       R11 R11 K74 ["FFlagAssistantMcpCapturePerTurn"]
      336 JUMPIFNOT                        R11 ; [+29]
      337 GETUPVAL                         R11 31
      338 GETTABLEKS                       R11 R11 K34 ["new"]
      340 DUPTABLE                         R12 K79 [{"setupInstructionsObservable", "serverStateObservable", "isServerEnabledAsync", "plugin"}]
      341 GETTABLEKS                       R13 R10 K75 ["setupInstructionsObservable"]
      343 SETTABLEKS                       R13 R12 K75 ["setupInstructionsObservable"]
      345 GETTABLEKS                       R13 R10 K80 ["stateObservable"]
      347 SETTABLEKS                       R13 R12 K76 ["serverStateObservable"]
      349 GETTABLEKS                       R13 R10 K81 ["readIsEnabledAsync"]
      351 SETTABLEKS                       R13 R12 K77 ["isServerEnabledAsync"]
      353 SETTABLEKS                       R0 R12 K78 ["plugin"]
      355 CALL                             R11 1 1
      356 GETTABLEKS                       R12 R11 K71 ["init"]
      358 CALL                             R12 0 0
      359 GETTABLEKS                       R12 R0 K72 ["Unloading"]
      361 NEWCLOSURE                       R14 P3
      362 CAPTURE                          VAL R11
      363 NAMECALL                         R12 R12 K73 ["Connect"]
      365 CALL                             R12 2 0
      366 JUMPIFNOT                        R2 ; [+15]
      367 GETUPVAL                         R11 6
      368 GETTABLEKS                       R11 R11 K74 ["FFlagAssistantMcpCapturePerTurn"]
      370 JUMPIF                           R11 ; [+11]
      371 GETIMPORT                        R11 K84 [task.spawn]
      373 GETUPVAL                         R12 11
      374 GETTABLEKS                       R12 R12 K85 ["IntegrationManagement"]
      376 GETTABLEKS                       R12 R12 K86 ["McpCaptureHooks"]
      378 GETTABLEKS                       R12 R12 K87 ["cleanUpIfInstalledAsync"]
      380 MOVE                             R13 R3
      381 CALL                             R11 2 0
      382 GETTABLEKS                       R11 R0 K72 ["Unloading"]
      384 NEWCLOSURE                       R13 P4
      385 CAPTURE                          VAL R6
      386 CAPTURE                          VAL R5
      387 CAPTURE                          UPVAL U16
      388 CAPTURE                          VAL R7
      389 CAPTURE                          UPVAL U19
      390 CAPTURE                          VAL R1
      391 CAPTURE                          UPVAL U11
      392 CAPTURE                          VAL R3
      393 CAPTURE                          UPVAL U4
      394 NAMECALL                         R11 R11 K73 ["Connect"]
      396 CALL                             R11 2 0
      397 NEWCLOSURE                       R12 P5
      398 CAPTURE                          VAL R3
      399 CAPTURE                          UPVAL U1
      400 FASTPCALL                        pcall 1 ; [+2]
      401 GETIMPORT                        R11 K7 [pcall]
      403 CALL                             R11 1 0
      404 MOVE                             R11 R4
      405 CALL                             R11 0 0
      406 DUPTABLE                         R11 K89 [{"net", "externalServerController"}]
      407 SETTABLEKS                       R1 R11 K28 ["net"]
      409 SETTABLEKS                       R10 R11 K88 ["externalServerController"]
      411 CLOSEUPVALS                      R10
      412 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["IXPService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["NotificationService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R0 K11 ["Src"]
       23 GETTABLEKS                       R4 R4 K12 ["Version"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R0 K13 ["Packages"]
       30 GETTABLEKS                       R5 R5 K14 ["AssistantUI"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K10 [require]
       35 GETTABLEKS                       R6 R0 K11 ["Src"]
       37 GETTABLEKS                       R6 R6 K15 ["Constants"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K10 [require]
       42 GETTABLEKS                       R7 R0 K13 ["Packages"]
       44 GETTABLEKS                       R7 R7 K16 ["DMNetworking"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K10 [require]
       49 GETTABLEKS                       R8 R0 K11 ["Src"]
       51 GETTABLEKS                       R8 R8 K17 ["Host"]
       53 GETTABLEKS                       R8 R8 K18 ["ExternalServerController"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K10 [require]
       58 GETTABLEKS                       R9 R0 K11 ["Src"]
       60 GETTABLEKS                       R9 R9 K19 ["Flags"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K10 [require]
       65 GETTABLEKS                       R10 R0 K11 ["Src"]
       67 GETTABLEKS                       R10 R10 K17 ["Host"]
       69 GETTABLEKS                       R10 R10 K20 ["McpCapture"]
       71 GETTABLEKS                       R10 R10 K21 ["McpCaptureController"]
       73 CALL                             R9 1 1
       74 GETTABLEKS                       R10 R4 K22 ["Utils"]
       76 GETTABLEKS                       R10 R10 K23 ["DataModelType"]
       78 GETIMPORT                        R11 K10 [require]
       80 GETTABLEKS                       R12 R0 K11 ["Src"]
       82 GETTABLEKS                       R12 R12 K24 ["Util"]
       84 GETTABLEKS                       R12 R12 K25 ["NotificationManagerStore"]
       86 CALL                             R11 1 1
       87 GETIMPORT                        R12 K10 [require]
       89 GETTABLEKS                       R13 R0 K11 ["Src"]
       91 GETTABLEKS                       R13 R13 K24 ["Util"]
       93 GETTABLEKS                       R13 R13 K26 ["StudioExperimentalToolsListener"]
       95 CALL                             R12 1 1
       96 GETIMPORT                        R13 K10 [require]
       98 GETTABLEKS                       R14 R0 K11 ["Src"]
      100 GETTABLEKS                       R14 R14 K24 ["Util"]
      102 GETTABLEKS                       R14 R14 K27 ["StudioGameMetadata"]
      104 CALL                             R13 1 1
      105 GETIMPORT                        R14 K10 [require]
      107 GETTABLEKS                       R15 R0 K11 ["Src"]
      109 GETTABLEKS                       R15 R15 K24 ["Util"]
      111 GETTABLEKS                       R15 R15 K28 ["StudioIdentification"]
      113 CALL                             R14 1 1
      114 GETIMPORT                        R15 K10 [require]
      116 GETTABLEKS                       R16 R0 K11 ["Src"]
      118 GETTABLEKS                       R16 R16 K29 ["Components"]
      120 GETTABLEKS                       R16 R16 K30 ["Contexts"]
      122 GETTABLEKS                       R16 R16 K31 ["StudioLLM"]
      124 GETTABLEKS                       R16 R16 K32 ["StudioLLMRequest"]
      126 CALL                             R15 1 1
      127 GETIMPORT                        R16 K10 [require]
      129 GETTABLEKS                       R17 R0 K11 ["Src"]
      131 GETTABLEKS                       R17 R17 K24 ["Util"]
      133 GETTABLEKS                       R17 R17 K33 ["StudioNotificationManager"]
      135 CALL                             R16 1 1
      136 GETIMPORT                        R17 K10 [require]
      138 GETTABLEKS                       R18 R0 K11 ["Src"]
      140 GETTABLEKS                       R18 R18 K24 ["Util"]
      142 GETTABLEKS                       R18 R18 K34 ["StudioPersistence"]
      144 CALL                             R17 1 1
      145 GETIMPORT                        R18 K10 [require]
      147 GETTABLEKS                       R19 R0 K11 ["Src"]
      149 GETTABLEKS                       R19 R19 K24 ["Util"]
      151 GETTABLEKS                       R19 R19 K35 ["StudioScriptHelper"]
      153 CALL                             R18 1 1
      154 GETIMPORT                        R19 K10 [require]
      156 GETTABLEKS                       R20 R0 K11 ["Src"]
      158 GETTABLEKS                       R20 R20 K24 ["Util"]
      160 GETTABLEKS                       R20 R20 K36 ["StudioTools"]
      162 CALL                             R19 1 1
      163 GETIMPORT                        R20 K10 [require]
      165 GETTABLEKS                       R21 R0 K11 ["Src"]
      167 GETTABLEKS                       R21 R21 K37 ["Types"]
      169 CALL                             R20 1 1
      170 GETIMPORT                        R21 K10 [require]
      172 GETTABLEKS                       R22 R0 K11 ["Src"]
      174 GETTABLEKS                       R22 R22 K24 ["Util"]
      176 GETTABLEKS                       R22 R22 K38 ["Resources"]
      178 GETTABLEKS                       R22 R22 K39 ["StudioEnvironment"]
      180 CALL                             R21 1 1
      181 GETIMPORT                        R22 K10 [require]
      183 GETTABLEKS                       R23 R0 K11 ["Src"]
      185 GETTABLEKS                       R23 R23 K17 ["Host"]
      187 GETTABLEKS                       R23 R23 K40 ["startMcpHost"]
      189 CALL                             R22 1 1
      190 GETIMPORT                        R23 K10 [require]
      192 GETTABLEKS                       R24 R0 K11 ["Src"]
      194 GETTABLEKS                       R24 R24 K24 ["Util"]
      196 GETTABLEKS                       R24 R24 K41 ["waitForGuestReady"]
      198 CALL                             R23 1 1
      199 GETTABLEKS                       R24 R6 K42 ["Remote"]
      201 GETTABLEKS                       R25 R4 K22 ["Utils"]
      203 GETTABLEKS                       R25 R25 K43 ["NetworkingIdentity"]
      205 GETTABLEKS                       R26 R4 K29 ["Components"]
      207 GETTABLEKS                       R26 R26 K44 ["TestLLM"]
      209 GETTABLEKS                       R26 R26 K45 ["TestLLMRequest"]
      211 GETTABLEKS                       R27 R4 K38 ["Resources"]
      213 GETTABLEKS                       R27 R27 K46 ["Localization"]
      215 GETTABLEKS                       R27 R27 K47 ["Translator"]
      217 GETTABLEKS                       R28 R4 K22 ["Utils"]
      219 GETTABLEKS                       R28 R28 K48 ["VersionResolver"]
      221 GETTABLEKS                       R29 R4 K49 ["FlagUtils"]
      223 GETTABLEKS                       R29 R29 K50 ["getIsAssistantUseRemoteService"]
      225 GETTABLEKS                       R29 R29 K51 ["get"]
      227 GETTABLEKS                       R30 R4 K49 ["FlagUtils"]
      229 GETTABLEKS                       R30 R30 K50 ["getIsAssistantUseRemoteService"]
      231 GETTABLEKS                       R30 R30 K52 ["resolveAcrossDataModels"]
      233 GETTABLEKS                       R31 R4 K49 ["FlagUtils"]
      235 GETTABLEKS                       R31 R31 K53 ["getIsAssistantBuildParityUX"]
      237 GETTABLEKS                       R31 R31 K52 ["resolveAcrossDataModels"]
      239 GETTABLEKS                       R32 R4 K49 ["FlagUtils"]
      241 GETTABLEKS                       R32 R32 K54 ["getIsCreditMeteringLocalBackend"]
      243 GETTABLEKS                       R32 R32 K52 ["resolveAcrossDataModels"]
      245 DUPCLOSURE                       R33 K55 [PROTO_3]
      246 CAPTURE                          VAL R28
      247 DUPCLOSURE                       R34 K56 [PROTO_9]
      248 CAPTURE                          VAL R3
      249 CAPTURE                          VAL R28
      250 CAPTURE                          VAL R16
      251 CAPTURE                          VAL R2
      252 CAPTURE                          VAL R11
      253 CAPTURE                          VAL R21
      254 CAPTURE                          VAL R8
      255 CAPTURE                          VAL R23
      256 CAPTURE                          VAL R30
      257 CAPTURE                          VAL R32
      258 CAPTURE                          VAL R31
      259 CAPTURE                          VAL R4
      260 CAPTURE                          VAL R14
      261 CAPTURE                          VAL R18
      262 CAPTURE                          VAL R29
      263 CAPTURE                          VAL R13
      264 CAPTURE                          VAL R10
      265 CAPTURE                          VAL R24
      266 CAPTURE                          VAL R5
      267 CAPTURE                          VAL R6
      268 CAPTURE                          VAL R20
      269 CAPTURE                          VAL R25
      270 CAPTURE                          VAL R22
      271 CAPTURE                          VAL R26
      272 CAPTURE                          VAL R15
      273 CAPTURE                          VAL R19
      274 CAPTURE                          VAL R27
      275 CAPTURE                          VAL R12
      276 CAPTURE                          VAL R1
      277 CAPTURE                          VAL R17
      278 CAPTURE                          VAL R7
      279 CAPTURE                          VAL R9
      280 RETURN                           R34 1
