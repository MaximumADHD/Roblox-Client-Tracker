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
       88 LOADK                            R5 K33 ["AssistantLLMNotificationGapRecovery"]
       89 CALL                             R4 1 1
       90 CALL                             R4 0 1
       91 SETTABLEKS                       R4 R3 K34 ["FFlagAssistantLLMNotificationGapRecovery"]
       93 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
       95 LOADK                            R5 K35 ["AssistantLogStudioSessionId"]
       96 CALL                             R4 1 1
       97 CALL                             R4 0 1
       98 SETTABLEKS                       R4 R3 K36 ["FFlagAssistantLogStudioSessionId"]
      100 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      102 LOADK                            R5 K37 ["AssistantLogUnifiedActivitySessionId"]
      103 CALL                             R4 1 1
      104 CALL                             R4 0 1
      105 SETTABLEKS                       R4 R3 K38 ["FFlagAssistantLogUnifiedActivitySessionId"]
      107 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      109 LOADK                            R5 K39 ["AssistantGen3dAsyncAssetUpload"]
      110 CALL                             R4 1 1
      111 CALL                             R4 0 1
      112 SETTABLEKS                       R4 R3 K40 ["FFlagAssistantGen3dAsyncAssetUpload"]
      114 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      116 LOADK                            R5 K41 ["AssistantMcpCaptureAllToolCalls"]
      117 CALL                             R4 1 1
      118 CALL                             R4 0 1
      119 SETTABLEKS                       R4 R3 K42 ["FFlagAssistantMcpCaptureAllToolCalls"]
      121 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      123 LOADK                            R5 K43 ["AssistantMcpCaptureUpload"]
      124 CALL                             R4 1 1
      125 CALL                             R4 0 1
      126 SETTABLEKS                       R4 R3 K44 ["FFlagAssistantMcpCaptureUpload"]
      128 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      130 LOADK                            R5 K45 ["AssistantMcpPinSkillTools"]
      131 CALL                             R4 1 1
      132 CALL                             R4 0 1
      133 SETTABLEKS                       R4 R3 K46 ["FFlagAssistantMcpPinSkillTools"]
      135 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      137 LOADK                            R5 K47 ["AssistantMcpRobloxSkillToolNames"]
      138 CALL                             R4 1 1
      139 CALL                             R4 0 1
      140 SETTABLEKS                       R4 R3 K48 ["FFlagAssistantMcpRobloxSkillToolNames"]
      142 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      144 LOADK                            R5 K49 ["AssistantMcpSkillToolDescriptions"]
      145 CALL                             R4 1 1
      146 CALL                             R4 0 1
      147 SETTABLEKS                       R4 R3 K50 ["FFlagAssistantMcpSkillToolDescriptions"]
      149 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      151 LOADK                            R5 K51 ["AssistantMcpStudioIdRouting"]
      152 CALL                             R4 1 1
      153 CALL                             R4 0 1
      154 SETTABLEKS                       R4 R3 K52 ["FFlagAssistantMcpStudioIdRouting"]
      156 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      158 LOADK                            R5 K53 ["AssistantQualityChangeWidgetTitle"]
      159 CALL                             R4 1 1
      160 CALL                             R4 0 1
      161 SETTABLEKS                       R4 R3 K54 ["FFlagAssistantQualityChangeWidgetTitle"]
      163 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      165 LOADK                            R5 K55 ["AssistantResetMcpSessionOnPlaceClose"]
      166 CALL                             R4 1 1
      167 CALL                             R4 0 1
      168 SETTABLEKS                       R4 R3 K56 ["FFlagAssistantResetMcpSessionOnPlaceClose"]
      170 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      172 LOADK                            R5 K57 ["AssistantRetryMessageLoadWithSmallerLimit"]
      173 CALL                             R4 1 1
      174 CALL                             R4 0 1
      175 SETTABLEKS                       R4 R3 K58 ["FFlagAssistantRetryMessageLoadWithSmallerLimit"]
      177 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      179 LOADK                            R5 K59 ["AssistantStartMcpServerWithoutUI"]
      180 CALL                             R4 1 1
      181 CALL                             R4 0 1
      182 SETTABLEKS                       R4 R3 K60 ["FFlagAssistantStartMcpServerWithoutUI"]
      184 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      186 LOADK                            R5 K61 ["AssistantUseNewOpenAPIClients2"]
      187 CALL                             R4 1 1
      188 CALL                             R4 0 1
      189 SETTABLEKS                       R4 R3 K62 ["FFlagAssistantUseNewOpenAPIClients"]
      191 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      193 LOADK                            R5 K63 ["DebugAssistantCreditMeteringLogging"]
      194 CALL                             R4 1 1
      195 CALL                             R4 0 1
      196 SETTABLEKS                       R4 R3 K64 ["FFlagDebugAssistantCreditMeteringLogging"]
      198 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      200 LOADK                            R5 K65 ["DebugAssistantForceCloseTooltip"]
      201 CALL                             R4 1 1
      202 CALL                             R4 0 1
      203 SETTABLEKS                       R4 R3 K66 ["FFlagDebugAssistantForceCloseTooltip"]
      205 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      207 LOADK                            R5 K67 ["EnableBuildPlugin"]
      208 CALL                             R4 1 1
      209 CALL                             R4 0 1
      210 SETTABLEKS                       R4 R3 K68 ["FFlagEnableBuildPlugin"]
      212 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      214 LOADK                            R5 K69 ["FixTargetIsNotReachable"]
      215 CALL                             R4 1 1
      216 CALL                             R4 0 1
      217 SETTABLEKS                       R4 R3 K70 ["FFlagFixTargetIsNotReachable"]
      219 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      221 LOADK                            R5 K71 ["IsLuobuBuild"]
      222 CALL                             R4 1 1
      223 CALL                             R4 0 1
      224 SETTABLEKS                       R4 R3 K72 ["FFlagIsLuobuBuild"]
      226 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      228 LOADK                            R5 K73 ["MaterialGeneratorCounterEnabled"]
      229 CALL                             R4 1 1
      230 CALL                             R4 0 1
      231 SETTABLEKS                       R4 R3 K74 ["FFlagMaterialGeneratorCounterEnabled"]
      233 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      235 LOADK                            R5 K75 ["MCPAssistantPlaceID"]
      236 CALL                             R4 1 1
      237 CALL                             R4 0 1
      238 SETTABLEKS                       R4 R3 K76 ["FFlagMCPAssistantPlaceID"]
      240 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      242 LOADK                            R5 K77 ["MCPAssistantTooManyRequestLog"]
      243 CALL                             R4 1 1
      244 CALL                             R4 0 1
      245 SETTABLEKS                       R4 R3 K78 ["FFlagMCPAssistantTooManyRequestLog"]
      247 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      249 LOADK                            R5 K79 ["MCPReportServerMemory"]
      250 CALL                             R4 1 1
      251 CALL                             R4 0 1
      252 SETTABLEKS                       R4 R3 K80 ["FFlagMCPReportServerMemory"]
      254 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      256 LOADK                            R5 K81 ["SendApplicationFieldFromAssistant"]
      257 CALL                             R4 1 1
      258 CALL                             R4 0 1
      259 SETTABLEKS                       R4 R3 K82 ["FFlagSendApplicationFieldFromAssistant"]
      261 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      263 LOADK                            R5 K83 ["SkipExternalToolsNoDebugMode"]
      264 CALL                             R4 1 1
      265 CALL                             R4 0 1
      266 SETTABLEKS                       R4 R3 K84 ["FFlagSkipExternalToolsNoDebugMode"]
      268 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      270 LOADK                            R5 K85 ["StudioAssistantCloseTooltip"]
      271 CALL                             R4 1 1
      272 CALL                             R4 0 1
      273 SETTABLEKS                       R4 R3 K86 ["FFlagStudioAssistantCloseTooltip"]
      275 GETTABLEKS                       R4 R2 K20 ["createGetFFlag"]
      277 LOADK                            R5 K87 ["StudioDialogManagerSuppression"]
      278 CALL                             R4 1 1
      279 CALL                             R4 0 1
      280 SETTABLEKS                       R4 R3 K88 ["FFlagStudioDialogManagerSuppression"]
      282 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      284 LOADK                            R5 K90 ["AssistantAvatarAutoSetupIdleTimeoutMs"]
      285 LOADK                            R6 K91 [300000]
      286 CALL                             R4 2 1
      287 CALL                             R4 0 1
      288 SETTABLEKS                       R4 R3 K92 ["FIntAssistantAvatarAutoSetupIdleTimeoutMs"]
      290 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      292 LOADK                            R5 K93 ["AssistantAvatarAutoSetupMaxSerializedModelToSendBytes"]
      293 LOADK                            R6 K94 [25000000]
      294 CALL                             R4 2 1
      295 CALL                             R4 0 1
      296 SETTABLEKS                       R4 R3 K95 ["FIntAssistantAvatarAutoSetupMaxSerializedModelToSendBytes"]
      298 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      300 LOADK                            R5 K96 ["AssistantCreditMeteringPostCheckoutPollDelaySeconds"]
      301 LOADN                            R6 30
      302 CALL                             R4 2 1
      303 CALL                             R4 0 1
      304 SETTABLEKS                       R4 R3 K97 ["FIntAssistantCreditMeteringPostCheckoutPollDelaySeconds"]
      306 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      308 LOADK                            R5 K98 ["AssistantCreditMeteringPostCheckoutPollIntervalSeconds"]
      309 LOADN                            R6 3
      310 CALL                             R4 2 1
      311 CALL                             R4 0 1
      312 SETTABLEKS                       R4 R3 K99 ["FIntAssistantCreditMeteringPostCheckoutPollIntervalSeconds"]
      314 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      316 LOADK                            R5 K100 ["AssistantCreditMeteringPostCheckoutPollMaxAttempts"]
      317 LOADN                            R6 8
      318 CALL                             R4 2 1
      319 CALL                             R4 0 1
      320 SETTABLEKS                       R4 R3 K101 ["FIntAssistantCreditMeteringPostCheckoutPollMaxAttempts"]
      322 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      324 LOADK                            R5 K102 ["AssistantCreditResetRefreshBufferSeconds"]
      325 LOADN                            R6 5
      326 CALL                             R4 2 1
      327 CALL                             R4 0 1
      328 SETTABLEKS                       R4 R3 K103 ["FIntAssistantCreditResetRefreshBufferSeconds"]
      330 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      332 LOADK                            R5 K104 ["AssistantDisconnectDelaySeconds"]
      333 LOADN                            R6 3
      334 CALL                             R4 2 1
      335 CALL                             R4 0 1
      336 SETTABLEKS                       R4 R3 K105 ["FIntAssistantDisconnectDelaySeconds"]
      338 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      340 LOADK                            R5 K106 ["AssistantExperimentReadyTimeoutSeconds"]
      341 LOADN                            R6 2
      342 CALL                             R4 2 1
      343 CALL                             R4 0 1
      344 SETTABLEKS                       R4 R3 K107 ["FIntAssistantExperimentReadyTimeoutSeconds"]
      346 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      348 LOADK                            R5 K108 ["AssistantLLMNotificationGapRecoverySeconds"]
      349 LOADN                            R6 20
      350 CALL                             R4 2 1
      351 CALL                             R4 0 1
      352 SETTABLEKS                       R4 R3 K109 ["FIntAssistantLLMNotificationGapRecoverySeconds"]
      354 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      356 LOADK                            R5 K110 ["AssistantMcpCaptureBufferMinutes"]
      357 LOADN                            R6 30
      358 CALL                             R4 2 1
      359 CALL                             R4 0 1
      360 SETTABLEKS                       R4 R3 K111 ["FIntAssistantMcpCaptureBufferMinutes"]
      362 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      364 LOADK                            R5 K112 ["AssistantMcpCaptureIntervalSeconds"]
      365 LOADN                            R6 5
      366 CALL                             R4 2 1
      367 CALL                             R4 0 1
      368 SETTABLEKS                       R4 R3 K113 ["FIntAssistantMcpCaptureIntervalSeconds"]
      370 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      372 LOADK                            R5 K114 ["AssistantServerMemoryStaleTimeoutSeconds"]
      373 LOADN                            R6 10
      374 CALL                             R4 2 1
      375 CALL                             R4 0 1
      376 SETTABLEKS                       R4 R3 K115 ["FIntAssistantServerMemoryStaleTimeoutSeconds"]
      378 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      380 LOADK                            R5 K116 ["AssistantStudioNameCheckInterval"]
      381 LOADN                            R6 10
      382 CALL                             R4 2 1
      383 CALL                             R4 0 1
      384 SETTABLEKS                       R4 R3 K117 ["FIntAssistantStudioNameCheckInterval"]
      386 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      388 LOADK                            R5 K118 ["ConvAIAssistantMaxTokens"]
      389 LOADN                            R6 16000
      390 CALL                             R4 2 1
      391 CALL                             R4 0 1
      392 SETTABLEKS                       R4 R3 K119 ["FIntConvAIAssistantMaxTokens"]
      394 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      396 LOADK                            R5 K120 ["MarkdownErrorEventThrottlingHundredthPercent"]
      397 LOADN                            R6 10000
      398 CALL                             R4 2 1
      399 CALL                             R4 0 1
      400 SETTABLEKS                       R4 R3 K121 ["FIntMarkdownErrorEventThrottlingHundredthPercent"]
      402 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      404 LOADK                            R5 K122 ["MaterialGenerationServicePollLimit"]
      405 LOADN                            R6 5
      406 CALL                             R4 2 1
      407 CALL                             R4 0 1
      408 SETTABLEKS                       R4 R3 K123 ["FIntMaterialGenerationServicePollLimit"]
      410 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      412 LOADK                            R5 K124 ["MaterialGenerationServiceRePollDelaySeconds"]
      413 LOADN                            R6 10
      414 CALL                             R4 2 1
      415 CALL                             R4 0 1
      416 SETTABLEKS                       R4 R3 K125 ["FIntMaterialGenerationServiceRePollDelaySeconds"]
      418 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      420 LOADK                            R5 K126 ["MaterialGenerationServiceUploadHttpTimeoutMs"]
      421 LOADN                            R6 15000
      422 CALL                             R4 2 1
      423 CALL                             R4 0 1
      424 SETTABLEKS                       R4 R3 K127 ["FIntMaterialGenerationServiceUploadHttpTimeoutMs"]
      426 GETTABLEKS                       R4 R2 K89 ["createGetFInt"]
      428 LOADK                            R5 K128 ["UserMessageSentEventThrottlingHundredthPercent"]
      429 LOADN                            R6 10000
      430 CALL                             R4 2 1
      431 CALL                             R4 0 1
      432 SETTABLEKS                       R4 R3 K129 ["FIntUserMessageSentEventThrottlingHundredthPercent"]
      434 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      436 LOADK                            R5 K131 ["AssistantDisableContextCompactionKey"]
      437 LOADK                            R6 K132 ["DisableContextCompaction"]
      438 CALL                             R4 2 1
      439 CALL                             R4 0 1
      440 SETTABLEKS                       R4 R3 K133 ["FStringAssistantDisableContextCompactionKey"]
      442 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      444 LOADK                            R5 K134 ["AssistantDisabledToolsKey"]
      445 LOADK                            R6 K135 ["disabledTools"]
      446 CALL                             R4 2 1
      447 CALL                             R4 0 1
      448 SETTABLEKS                       R4 R3 K136 ["FStringAssistantDisabledToolsKey"]
      450 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      452 LOADK                            R5 K137 ["AssistantGroupNameKey"]
      453 LOADK                            R6 K138 ["GROUP_NAME"]
      454 CALL                             R4 2 1
      455 CALL                             R4 0 1
      456 SETTABLEKS                       R4 R3 K139 ["FStringAssistantGroupNameKey"]
      458 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      460 LOADK                            R5 K140 ["CubeGenerationGatewayApiKey"]
      461 LOADK                            R6 K141 [""]
      462 CALL                             R4 2 1
      463 CALL                             R4 0 1
      464 SETTABLEKS                       R4 R3 K142 ["FStringCubeGenerationGatewayApiKey"]
      466 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      468 LOADK                            R5 K143 ["CubeGenerationGatewayBaseUrlOverride"]
      469 LOADK                            R6 K141 [""]
      470 CALL                             R4 2 1
      471 CALL                             R4 0 1
      472 SETTABLEKS                       R4 R3 K144 ["FStringCubeGenerationGatewayBaseUrlOverride"]
      474 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      476 LOADK                            R5 K145 ["CubeGenerationGatewaySceneAdminOptions"]
      477 LOADK                            R6 K141 [""]
      478 CALL                             R4 2 1
      479 CALL                             R4 0 1
      480 SETTABLEKS                       R4 R3 K146 ["FStringCubeGenerationGatewaySceneAdminOptions"]
      482 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      484 LOADK                            R5 K147 ["DebugAssistantStudioSystemMessage"]
      485 LOADK                            R6 K141 [""]
      486 CALL                             R4 2 1
      487 CALL                             R4 0 1
      488 SETTABLEKS                       R4 R3 K148 ["FStringDebugAssistantStudioSystemMessage"]
      490 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      492 LOADK                            R5 K149 ["DebugAssistantMcpCaptureUrlOverride"]
      493 LOADK                            R6 K141 [""]
      494 CALL                             R4 2 1
      495 CALL                             R4 0 1
      496 SETTABLEKS                       R4 R3 K150 ["FStringDebugAssistantMcpCaptureUrlOverride"]
      498 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      500 LOADK                            R5 K151 ["DebugCASBaseUrlOverride"]
      501 LOADK                            R6 K141 [""]
      502 CALL                             R4 2 1
      503 CALL                             R4 0 1
      504 SETTABLEKS                       R4 R3 K152 ["FStringDebugCASBaseUrlOverride"]
      506 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      508 LOADK                            R5 K153 ["DebugLogAssistantUILogLevel"]
      509 LOADK                            R6 K154 ["Debug"]
      510 CALL                             R4 2 1
      511 CALL                             R4 0 1
      512 SETTABLEKS                       R4 R3 K155 ["FStringDebugLogAssistantUILogLevel"]
      514 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      516 LOADK                            R5 K156 ["DebugRemoteACPExperimentSpecVersion"]
      517 LOADK                            R6 K141 [""]
      518 CALL                             R4 2 1
      519 CALL                             R4 0 1
      520 SETTABLEKS                       R4 R3 K157 ["FStringDebugRemoteACPExperimentSpecVersion"]
      522 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      524 LOADK                            R5 K158 ["DebugRemoteACPPlaceId"]
      525 LOADK                            R6 K141 [""]
      526 CALL                             R4 2 1
      527 CALL                             R4 0 1
      528 SETTABLEKS                       R4 R3 K159 ["FStringDebugRemoteACPPlaceId"]
      530 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      532 LOADK                            R5 K160 ["DebugRemoteACPUniverseId"]
      533 LOADK                            R6 K141 [""]
      534 CALL                             R4 2 1
      535 CALL                             R4 0 1
      536 SETTABLEKS                       R4 R3 K161 ["FStringDebugRemoteACPUniverseId"]
      538 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      540 LOADK                            R5 K162 ["MCPAssistantThinkingMode"]
      541 LOADK                            R6 K141 [""]
      542 CALL                             R4 2 1
      543 CALL                             R4 0 1
      544 SETTABLEKS                       R4 R3 K163 ["FStringMCPAssistantThinkingMode"]
      546 GETTABLEKS                       R4 R2 K130 ["createGetFString"]
      548 LOADK                            R5 K164 ["NewAssistantExperimentLayer"]
      549 LOADK                            R6 K165 ["Creator.Assistant.MCPAssistant.CreatorId"]
      550 CALL                             R4 2 1
      551 CALL                             R4 0 1
      552 SETTABLEKS                       R4 R3 K166 ["FStringNewAssistantExperimentLayer"]
      554 DUPTABLE                         R6 K168 [{"__index", "__newindex"}]
      555 GETTABLEKS                       R7 R1 K169 ["Flags"]
      557 SETTABLEKS                       R7 R6 K167 ["__index"]
      559 GETTABLEKS                       R7 R1 K169 ["Flags"]
      561 SETTABLEKS                       R7 R6 K10 ["__newindex"]
      563 FASTCALL2                        SETMETATABLE R3 R6 ; [+4]
      565 MOVE                             R5 R3
      566 GETIMPORT                        R4 K14 [setmetatable]
      568 CALL                             R4 2 1
      569 RETURN                           R4 1
