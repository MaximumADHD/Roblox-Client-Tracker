PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["trackFlag"]
        3 MOVE                             R4 R1
        4 CALL                             R3 1 0
        5 FASTCALL3                        RAWSET R0 R1 R2
        7 MOVE                             R4 R0
        8 MOVE                             R5 R1
        9 MOVE                             R6 R2
       10 GETIMPORT                        R3 K2 [rawset]
       12 CALL                             R3 3 0
       13 RETURN                           R0 0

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
       14 GETTABLEKS                       R2 R1 K8 ["FlagUtils"]
       16 GETTABLEKS                       R2 R2 K9 ["TestableFlags"]
       18 NEWTABLE                         R4 128 0
       20 DUPTABLE                         R5 K11 [{"__newindex"}]
       21 DUPCLOSURE                       R6 K12 [PROTO_0]
       22 CAPTURE                          VAL R2
       23 SETTABLEKS                       R6 R5 K10 ["__newindex"]
       25 FASTCALL2                        SETMETATABLE R4 R5 ; [+3]
       27 GETIMPORT                        R3 K14 [setmetatable]
       29 CALL                             R3 2 1
       30 GETTABLEKS                       R4 R2 K15 ["createGetEngineFeature"]
       32 LOADK                            R5 K16 ["StudioAssetUploadAndInsertEnabled"]
       33 CALL                             R4 1 1
       34 CALL                             R4 0 1
       35 SETTABLEKS                       R4 R3 K17 ["EngineFeatureStudioAssetUploadAndInsertEnabled"]
       37 GETTABLEKS                       R4 R2 K15 ["createGetEngineFeature"]
       39 LOADK                            R5 K18 ["StudioAssistantPermissions"]
       40 CALL                             R4 1 1
       41 CALL                             R4 0 1
       42 SETTABLEKS                       R4 R3 K19 ["EngineFeatureStudioAssistantPermissions"]
       44 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       46 LOADK                            R5 K21 ["AssistantAnimationGenEnableExternalMCP"]
       47 CALL                             R4 1 1
       48 CALL                             R4 0 1
       49 SETTABLEKS                       R4 R3 K22 ["FFlagAssistantAnimationGenEnableExternalMCP"]
       51 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       53 LOADK                            R5 K23 ["AssistantAttachTeamCreateFieldForCAS"]
       54 CALL                             R4 1 1
       55 CALL                             R4 0 1
       56 SETTABLEKS                       R4 R3 K24 ["FFlagAssistantAttachTeamCreateFieldForCAS"]
       58 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       60 LOADK                            R5 K25 ["AssistantBuildName"]
       61 CALL                             R4 1 1
       62 CALL                             R4 0 1
       63 SETTABLEKS                       R4 R3 K26 ["FFlagAssistantBuildName"]
       65 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       67 LOADK                            R5 K27 ["AssistantDisableSafeEmptyTableJsonEncode"]
       68 CALL                             R4 1 1
       69 CALL                             R4 0 1
       70 SETTABLEKS                       R4 R3 K28 ["FFlagAssistantDisableSafeEmptyTableJsonEncode"]
       72 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       74 LOADK                            R5 K29 ["AssistantExternalMCPRetryOnStartFailure"]
       75 CALL                             R4 1 1
       76 CALL                             R4 0 1
       77 SETTABLEKS                       R4 R3 K30 ["FFlagAssistantExternalMCPRetryOnStartFailure"]
       79 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       81 LOADK                            R5 K31 ["AssistantFixToolDisappear2"]
       82 CALL                             R4 1 1
       83 CALL                             R4 0 1
       84 SETTABLEKS                       R4 R3 K32 ["FFlagAssistantFixToolDisappear"]
       86 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       88 LOADK                            R5 K33 ["AssistantInventorySearchRawBodyFallback"]
       89 CALL                             R4 1 1
       90 CALL                             R4 0 1
       91 SETTABLEKS                       R4 R3 K34 ["FFlagAssistantInventorySearchRawBodyFallback"]
       93 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       95 LOADK                            R5 K35 ["AssistantLLMNotificationGapRecovery"]
       96 CALL                             R4 1 1
       97 CALL                             R4 0 1
       98 SETTABLEKS                       R4 R3 K36 ["FFlagAssistantLLMNotificationGapRecovery"]
      100 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      102 LOADK                            R5 K37 ["AssistantLogStudioSessionId"]
      103 CALL                             R4 1 1
      104 CALL                             R4 0 1
      105 SETTABLEKS                       R4 R3 K38 ["FFlagAssistantLogStudioSessionId"]
      107 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      109 LOADK                            R5 K39 ["AssistantLogUnifiedActivitySessionId"]
      110 CALL                             R4 1 1
      111 CALL                             R4 0 1
      112 SETTABLEKS                       R4 R3 K40 ["FFlagAssistantLogUnifiedActivitySessionId"]
      114 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      116 LOADK                            R5 K41 ["AssistantGen3dAsyncAssetUpload"]
      117 CALL                             R4 1 1
      118 CALL                             R4 0 1
      119 SETTABLEKS                       R4 R3 K42 ["FFlagAssistantGen3dAsyncAssetUpload"]
      121 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      123 LOADK                            R5 K43 ["AssistantMcpCaptureAllToolCalls"]
      124 CALL                             R4 1 1
      125 CALL                             R4 0 1
      126 SETTABLEKS                       R4 R3 K44 ["FFlagAssistantMcpCaptureAllToolCalls"]
      128 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      130 LOADK                            R5 K45 ["AssistantMcpCaptureUpload"]
      131 CALL                             R4 1 1
      132 CALL                             R4 0 1
      133 SETTABLEKS                       R4 R3 K46 ["FFlagAssistantMcpCaptureUpload"]
      135 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      137 LOADK                            R5 K47 ["AssistantMcpPinSkillTools"]
      138 CALL                             R4 1 1
      139 CALL                             R4 0 1
      140 SETTABLEKS                       R4 R3 K48 ["FFlagAssistantMcpPinSkillTools"]
      142 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      144 LOADK                            R5 K49 ["AssistantMcpRobloxSkillToolNames"]
      145 CALL                             R4 1 1
      146 CALL                             R4 0 1
      147 SETTABLEKS                       R4 R3 K50 ["FFlagAssistantMcpRobloxSkillToolNames"]
      149 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      151 LOADK                            R5 K51 ["AssistantMcpSkillToolDescriptions"]
      152 CALL                             R4 1 1
      153 CALL                             R4 0 1
      154 SETTABLEKS                       R4 R3 K52 ["FFlagAssistantMcpSkillToolDescriptions"]
      156 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      158 LOADK                            R5 K53 ["AssistantMcpStudioIdRouting"]
      159 CALL                             R4 1 1
      160 CALL                             R4 0 1
      161 SETTABLEKS                       R4 R3 K54 ["FFlagAssistantMcpStudioIdRouting"]
      163 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      165 LOADK                            R5 K55 ["AssistantQualityChangeWidgetTitle"]
      166 CALL                             R4 1 1
      167 CALL                             R4 0 1
      168 SETTABLEKS                       R4 R3 K56 ["FFlagAssistantQualityChangeWidgetTitle"]
      170 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      172 LOADK                            R5 K57 ["AssistantResetMcpSessionOnPlaceClose"]
      173 CALL                             R4 1 1
      174 CALL                             R4 0 1
      175 SETTABLEKS                       R4 R3 K58 ["FFlagAssistantResetMcpSessionOnPlaceClose"]
      177 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      179 LOADK                            R5 K59 ["AssistantRetryMessageLoadWithSmallerLimit"]
      180 CALL                             R4 1 1
      181 CALL                             R4 0 1
      182 SETTABLEKS                       R4 R3 K60 ["FFlagAssistantRetryMessageLoadWithSmallerLimit"]
      184 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      186 LOADK                            R5 K61 ["AssistantStartMcpServerWithoutUI"]
      187 CALL                             R4 1 1
      188 CALL                             R4 0 1
      189 SETTABLEKS                       R4 R3 K62 ["FFlagAssistantStartMcpServerWithoutUI"]
      191 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      193 LOADK                            R5 K63 ["AssistantUseNewOpenAPIClients2"]
      194 CALL                             R4 1 1
      195 CALL                             R4 0 1
      196 SETTABLEKS                       R4 R3 K64 ["FFlagAssistantUseNewOpenAPIClients"]
      198 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      200 LOADK                            R5 K65 ["DebugAssistantCreditMeteringLogging"]
      201 CALL                             R4 1 1
      202 CALL                             R4 0 1
      203 SETTABLEKS                       R4 R3 K66 ["FFlagDebugAssistantCreditMeteringLogging"]
      205 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      207 LOADK                            R5 K67 ["DebugAssistantForceCloseTooltip"]
      208 CALL                             R4 1 1
      209 CALL                             R4 0 1
      210 SETTABLEKS                       R4 R3 K68 ["FFlagDebugAssistantForceCloseTooltip"]
      212 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      214 LOADK                            R5 K69 ["EnableBuildPlugin"]
      215 CALL                             R4 1 1
      216 CALL                             R4 0 1
      217 SETTABLEKS                       R4 R3 K70 ["FFlagEnableBuildPlugin"]
      219 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      221 LOADK                            R5 K71 ["FixTargetIsNotReachable"]
      222 CALL                             R4 1 1
      223 CALL                             R4 0 1
      224 SETTABLEKS                       R4 R3 K72 ["FFlagFixTargetIsNotReachable"]
      226 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      228 LOADK                            R5 K73 ["IsLuobuBuild"]
      229 CALL                             R4 1 1
      230 CALL                             R4 0 1
      231 SETTABLEKS                       R4 R3 K74 ["FFlagIsLuobuBuild"]
      233 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      235 LOADK                            R5 K75 ["MaterialGeneratorCounterEnabled"]
      236 CALL                             R4 1 1
      237 CALL                             R4 0 1
      238 SETTABLEKS                       R4 R3 K76 ["FFlagMaterialGeneratorCounterEnabled"]
      240 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      242 LOADK                            R5 K77 ["MCPAssistantPlaceID"]
      243 CALL                             R4 1 1
      244 CALL                             R4 0 1
      245 SETTABLEKS                       R4 R3 K78 ["FFlagMCPAssistantPlaceID"]
      247 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      249 LOADK                            R5 K79 ["MCPAssistantTooManyRequestLog"]
      250 CALL                             R4 1 1
      251 CALL                             R4 0 1
      252 SETTABLEKS                       R4 R3 K80 ["FFlagMCPAssistantTooManyRequestLog"]
      254 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      256 LOADK                            R5 K81 ["MCPReportServerMemory"]
      257 CALL                             R4 1 1
      258 CALL                             R4 0 1
      259 SETTABLEKS                       R4 R3 K82 ["FFlagMCPReportServerMemory"]
      261 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      263 LOADK                            R5 K83 ["SendApplicationFieldFromAssistant"]
      264 CALL                             R4 1 1
      265 CALL                             R4 0 1
      266 SETTABLEKS                       R4 R3 K84 ["FFlagSendApplicationFieldFromAssistant"]
      268 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      270 LOADK                            R5 K85 ["SkipExternalToolsNoDebugMode"]
      271 CALL                             R4 1 1
      272 CALL                             R4 0 1
      273 SETTABLEKS                       R4 R3 K86 ["FFlagSkipExternalToolsNoDebugMode"]
      275 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      277 LOADK                            R5 K87 ["StudioAssistantCloseTooltip"]
      278 CALL                             R4 1 1
      279 CALL                             R4 0 1
      280 SETTABLEKS                       R4 R3 K88 ["FFlagStudioAssistantCloseTooltip"]
      282 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      284 LOADK                            R5 K89 ["StudioDialogManagerSuppression"]
      285 CALL                             R4 1 1
      286 CALL                             R4 0 1
      287 SETTABLEKS                       R4 R3 K90 ["FFlagStudioDialogManagerSuppression"]
      289 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      291 LOADK                            R5 K92 ["AssistantAvatarAutoSetupIdleTimeoutMs"]
      292 LOADK                            R6 K93 [300000]
      293 CALL                             R4 2 1
      294 CALL                             R4 0 1
      295 SETTABLEKS                       R4 R3 K94 ["FIntAssistantAvatarAutoSetupIdleTimeoutMs"]
      297 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      299 LOADK                            R5 K95 ["AssistantAvatarAutoSetupMaxSerializedModelToSendBytes"]
      300 LOADK                            R6 K96 [25000000]
      301 CALL                             R4 2 1
      302 CALL                             R4 0 1
      303 SETTABLEKS                       R4 R3 K97 ["FIntAssistantAvatarAutoSetupMaxSerializedModelToSendBytes"]
      305 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      307 LOADK                            R5 K98 ["AssistantCreditMeteringPostCheckoutPollDelaySeconds"]
      308 LOADN                            R6 30
      309 CALL                             R4 2 1
      310 CALL                             R4 0 1
      311 SETTABLEKS                       R4 R3 K99 ["FIntAssistantCreditMeteringPostCheckoutPollDelaySeconds"]
      313 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      315 LOADK                            R5 K100 ["AssistantCreditMeteringPostCheckoutPollIntervalSeconds"]
      316 LOADN                            R6 3
      317 CALL                             R4 2 1
      318 CALL                             R4 0 1
      319 SETTABLEKS                       R4 R3 K101 ["FIntAssistantCreditMeteringPostCheckoutPollIntervalSeconds"]
      321 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      323 LOADK                            R5 K102 ["AssistantCreditMeteringPostCheckoutPollMaxAttempts"]
      324 LOADN                            R6 8
      325 CALL                             R4 2 1
      326 CALL                             R4 0 1
      327 SETTABLEKS                       R4 R3 K103 ["FIntAssistantCreditMeteringPostCheckoutPollMaxAttempts"]
      329 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      331 LOADK                            R5 K104 ["AssistantCreditResetRefreshBufferSeconds"]
      332 LOADN                            R6 5
      333 CALL                             R4 2 1
      334 CALL                             R4 0 1
      335 SETTABLEKS                       R4 R3 K105 ["FIntAssistantCreditResetRefreshBufferSeconds"]
      337 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      339 LOADK                            R5 K106 ["AssistantDisconnectDelaySeconds"]
      340 LOADN                            R6 3
      341 CALL                             R4 2 1
      342 CALL                             R4 0 1
      343 SETTABLEKS                       R4 R3 K107 ["FIntAssistantDisconnectDelaySeconds"]
      345 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      347 LOADK                            R5 K108 ["AssistantExperimentReadyTimeoutSeconds"]
      348 LOADN                            R6 2
      349 CALL                             R4 2 1
      350 CALL                             R4 0 1
      351 SETTABLEKS                       R4 R3 K109 ["FIntAssistantExperimentReadyTimeoutSeconds"]
      353 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      355 LOADK                            R5 K110 ["AssistantLLMNotificationGapRecoverySeconds"]
      356 LOADN                            R6 20
      357 CALL                             R4 2 1
      358 CALL                             R4 0 1
      359 SETTABLEKS                       R4 R3 K111 ["FIntAssistantLLMNotificationGapRecoverySeconds"]
      361 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      363 LOADK                            R5 K112 ["AssistantMcpCaptureBufferMinutes"]
      364 LOADN                            R6 30
      365 CALL                             R4 2 1
      366 CALL                             R4 0 1
      367 SETTABLEKS                       R4 R3 K113 ["FIntAssistantMcpCaptureBufferMinutes"]
      369 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      371 LOADK                            R5 K114 ["AssistantMcpCaptureIntervalSeconds"]
      372 LOADN                            R6 5
      373 CALL                             R4 2 1
      374 CALL                             R4 0 1
      375 SETTABLEKS                       R4 R3 K115 ["FIntAssistantMcpCaptureIntervalSeconds"]
      377 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      379 LOADK                            R5 K116 ["AssistantServerMemoryStaleTimeoutSeconds"]
      380 LOADN                            R6 10
      381 CALL                             R4 2 1
      382 CALL                             R4 0 1
      383 SETTABLEKS                       R4 R3 K117 ["FIntAssistantServerMemoryStaleTimeoutSeconds"]
      385 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      387 LOADK                            R5 K118 ["AssistantStudioNameCheckInterval"]
      388 LOADN                            R6 10
      389 CALL                             R4 2 1
      390 CALL                             R4 0 1
      391 SETTABLEKS                       R4 R3 K119 ["FIntAssistantStudioNameCheckInterval"]
      393 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      395 LOADK                            R5 K120 ["ConvAIAssistantMaxTokens"]
      396 LOADN                            R6 16000
      397 CALL                             R4 2 1
      398 CALL                             R4 0 1
      399 SETTABLEKS                       R4 R3 K121 ["FIntConvAIAssistantMaxTokens"]
      401 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      403 LOADK                            R5 K122 ["MarkdownErrorEventThrottlingHundredthPercent"]
      404 LOADN                            R6 10000
      405 CALL                             R4 2 1
      406 CALL                             R4 0 1
      407 SETTABLEKS                       R4 R3 K123 ["FIntMarkdownErrorEventThrottlingHundredthPercent"]
      409 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      411 LOADK                            R5 K124 ["MaterialGenerationServicePollLimit"]
      412 LOADN                            R6 5
      413 CALL                             R4 2 1
      414 CALL                             R4 0 1
      415 SETTABLEKS                       R4 R3 K125 ["FIntMaterialGenerationServicePollLimit"]
      417 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      419 LOADK                            R5 K126 ["MaterialGenerationServiceRePollDelaySeconds"]
      420 LOADN                            R6 10
      421 CALL                             R4 2 1
      422 CALL                             R4 0 1
      423 SETTABLEKS                       R4 R3 K127 ["FIntMaterialGenerationServiceRePollDelaySeconds"]
      425 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      427 LOADK                            R5 K128 ["MaterialGenerationServiceUploadHttpTimeoutMs"]
      428 LOADN                            R6 15000
      429 CALL                             R4 2 1
      430 CALL                             R4 0 1
      431 SETTABLEKS                       R4 R3 K129 ["FIntMaterialGenerationServiceUploadHttpTimeoutMs"]
      433 GETTABLEKS                       R4 R2 K91 ["createGetFInt"]
      435 LOADK                            R5 K130 ["UserMessageSentEventThrottlingHundredthPercent"]
      436 LOADN                            R6 10000
      437 CALL                             R4 2 1
      438 CALL                             R4 0 1
      439 SETTABLEKS                       R4 R3 K131 ["FIntUserMessageSentEventThrottlingHundredthPercent"]
      441 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      443 LOADK                            R5 K133 ["AssistantDisableContextCompactionKey"]
      444 LOADK                            R6 K134 ["DisableContextCompaction"]
      445 CALL                             R4 2 1
      446 CALL                             R4 0 1
      447 SETTABLEKS                       R4 R3 K135 ["FStringAssistantDisableContextCompactionKey"]
      449 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      451 LOADK                            R5 K136 ["AssistantDisabledToolsKey"]
      452 LOADK                            R6 K137 ["disabledTools"]
      453 CALL                             R4 2 1
      454 CALL                             R4 0 1
      455 SETTABLEKS                       R4 R3 K138 ["FStringAssistantDisabledToolsKey"]
      457 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      459 LOADK                            R5 K139 ["AssistantGroupNameKey"]
      460 LOADK                            R6 K140 ["GROUP_NAME"]
      461 CALL                             R4 2 1
      462 CALL                             R4 0 1
      463 SETTABLEKS                       R4 R3 K141 ["FStringAssistantGroupNameKey"]
      465 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      467 LOADK                            R5 K142 ["CubeGenerationGatewayApiKey"]
      468 LOADK                            R6 K143 [""]
      469 CALL                             R4 2 1
      470 CALL                             R4 0 1
      471 SETTABLEKS                       R4 R3 K144 ["FStringCubeGenerationGatewayApiKey"]
      473 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      475 LOADK                            R5 K145 ["CubeGenerationGatewayBaseUrlOverride"]
      476 LOADK                            R6 K143 [""]
      477 CALL                             R4 2 1
      478 CALL                             R4 0 1
      479 SETTABLEKS                       R4 R3 K146 ["FStringCubeGenerationGatewayBaseUrlOverride"]
      481 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      483 LOADK                            R5 K147 ["CubeGenerationGatewaySceneAdminOptions"]
      484 LOADK                            R6 K143 [""]
      485 CALL                             R4 2 1
      486 CALL                             R4 0 1
      487 SETTABLEKS                       R4 R3 K148 ["FStringCubeGenerationGatewaySceneAdminOptions"]
      489 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      491 LOADK                            R5 K149 ["DebugAssistantStudioSystemMessage"]
      492 LOADK                            R6 K143 [""]
      493 CALL                             R4 2 1
      494 CALL                             R4 0 1
      495 SETTABLEKS                       R4 R3 K150 ["FStringDebugAssistantStudioSystemMessage"]
      497 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      499 LOADK                            R5 K151 ["DebugAssistantMcpCaptureUrlOverride"]
      500 LOADK                            R6 K143 [""]
      501 CALL                             R4 2 1
      502 CALL                             R4 0 1
      503 SETTABLEKS                       R4 R3 K152 ["FStringDebugAssistantMcpCaptureUrlOverride"]
      505 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      507 LOADK                            R5 K153 ["DebugCASBaseUrlOverride"]
      508 LOADK                            R6 K143 [""]
      509 CALL                             R4 2 1
      510 CALL                             R4 0 1
      511 SETTABLEKS                       R4 R3 K154 ["FStringDebugCASBaseUrlOverride"]
      513 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      515 LOADK                            R5 K155 ["DebugLogAssistantUILogLevel"]
      516 LOADK                            R6 K156 ["Debug"]
      517 CALL                             R4 2 1
      518 CALL                             R4 0 1
      519 SETTABLEKS                       R4 R3 K157 ["FStringDebugLogAssistantUILogLevel"]
      521 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      523 LOADK                            R5 K158 ["DebugRemoteACPExperimentSpecVersion"]
      524 LOADK                            R6 K143 [""]
      525 CALL                             R4 2 1
      526 CALL                             R4 0 1
      527 SETTABLEKS                       R4 R3 K159 ["FStringDebugRemoteACPExperimentSpecVersion"]
      529 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      531 LOADK                            R5 K160 ["DebugRemoteACPPlaceId"]
      532 LOADK                            R6 K143 [""]
      533 CALL                             R4 2 1
      534 CALL                             R4 0 1
      535 SETTABLEKS                       R4 R3 K161 ["FStringDebugRemoteACPPlaceId"]
      537 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      539 LOADK                            R5 K162 ["DebugRemoteACPUniverseId"]
      540 LOADK                            R6 K143 [""]
      541 CALL                             R4 2 1
      542 CALL                             R4 0 1
      543 SETTABLEKS                       R4 R3 K163 ["FStringDebugRemoteACPUniverseId"]
      545 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      547 LOADK                            R5 K164 ["MCPAssistantThinkingMode"]
      548 LOADK                            R6 K143 [""]
      549 CALL                             R4 2 1
      550 CALL                             R4 0 1
      551 SETTABLEKS                       R4 R3 K165 ["FStringMCPAssistantThinkingMode"]
      553 GETTABLEKS                       R4 R2 K132 ["createGetFString"]
      555 LOADK                            R5 K166 ["NewAssistantExperimentLayer"]
      556 LOADK                            R6 K167 ["Creator.Assistant.MCPAssistant.CreatorId"]
      557 CALL                             R4 2 1
      558 CALL                             R4 0 1
      559 SETTABLEKS                       R4 R3 K168 ["FStringNewAssistantExperimentLayer"]
      561 DUPTABLE                         R6 K170 [{"__index", "__newindex"}]
      562 GETTABLEKS                       R7 R1 K171 ["Flags"]
      564 SETTABLEKS                       R7 R6 K169 ["__index"]
      566 GETTABLEKS                       R7 R1 K171 ["Flags"]
      568 SETTABLEKS                       R7 R6 K10 ["__newindex"]
      570 FASTCALL2                        SETMETATABLE R3 R6 ; [+4]
      572 MOVE                             R5 R3
      573 GETIMPORT                        R4 K14 [setmetatable]
      575 CALL                             R4 2 1
      576 RETURN                           R4 1
