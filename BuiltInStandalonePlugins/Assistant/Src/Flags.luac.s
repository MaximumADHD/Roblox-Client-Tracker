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
       32 LOADK                            R5 K16 ["AvatarAutosetupNonHumanoidRiggingOption"]
       33 CALL                             R4 1 1
       34 CALL                             R4 0 1
       35 SETTABLEKS                       R4 R3 K17 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       37 GETTABLEKS                       R4 R2 K15 ["createGetEngineFeature"]
       39 LOADK                            R5 K18 ["StudioAssetUploadAndInsertEnabled"]
       40 CALL                             R4 1 1
       41 CALL                             R4 0 1
       42 SETTABLEKS                       R4 R3 K19 ["EngineFeatureStudioAssetUploadAndInsertEnabled"]
       44 GETTABLEKS                       R4 R2 K15 ["createGetEngineFeature"]
       46 LOADK                            R5 K20 ["StudioAssistantPermissions"]
       47 CALL                             R4 1 1
       48 CALL                             R4 0 1
       49 SETTABLEKS                       R4 R3 K21 ["EngineFeatureStudioAssistantPermissions"]
       51 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
       53 LOADK                            R5 K23 ["AssistantAnimationGenEnableExternalMCP"]
       54 CALL                             R4 1 1
       55 CALL                             R4 0 1
       56 SETTABLEKS                       R4 R3 K24 ["FFlagAssistantAnimationGenEnableExternalMCP"]
       58 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
       60 LOADK                            R5 K25 ["AssistantAnimationFromVideoEnableExternalMCP"]
       61 CALL                             R4 1 1
       62 CALL                             R4 0 1
       63 SETTABLEKS                       R4 R3 K26 ["FFlagAssistantAnimationFromVideoEnableExternalMCP"]
       65 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
       67 LOADK                            R5 K27 ["AssistantAttachTeamCreateFieldForCAS"]
       68 CALL                             R4 1 1
       69 CALL                             R4 0 1
       70 SETTABLEKS                       R4 R3 K28 ["FFlagAssistantAttachTeamCreateFieldForCAS"]
       72 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
       74 LOADK                            R5 K29 ["AssistantBuildName"]
       75 CALL                             R4 1 1
       76 CALL                             R4 0 1
       77 SETTABLEKS                       R4 R3 K30 ["FFlagAssistantBuildName"]
       79 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
       81 LOADK                            R5 K31 ["AssistantDisableSafeEmptyTableJsonEncode"]
       82 CALL                             R4 1 1
       83 CALL                             R4 0 1
       84 SETTABLEKS                       R4 R3 K32 ["FFlagAssistantDisableSafeEmptyTableJsonEncode"]
       86 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
       88 LOADK                            R5 K33 ["AssistantExternalMCPRetryOnStartFailure"]
       89 CALL                             R4 1 1
       90 CALL                             R4 0 1
       91 SETTABLEKS                       R4 R3 K34 ["FFlagAssistantExternalMCPRetryOnStartFailure"]
       93 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
       95 LOADK                            R5 K35 ["AssistantFixToolDisappear2"]
       96 CALL                             R4 1 1
       97 CALL                             R4 0 1
       98 SETTABLEKS                       R4 R3 K36 ["FFlagAssistantFixToolDisappear"]
      100 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      102 LOADK                            R5 K37 ["AssistantInventorySearchRawBodyFallback"]
      103 CALL                             R4 1 1
      104 CALL                             R4 0 1
      105 SETTABLEKS                       R4 R3 K38 ["FFlagAssistantInventorySearchRawBodyFallback"]
      107 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      109 LOADK                            R5 K39 ["AssistantLLMNotificationGapRecovery"]
      110 CALL                             R4 1 1
      111 CALL                             R4 0 1
      112 SETTABLEKS                       R4 R3 K40 ["FFlagAssistantLLMNotificationGapRecovery"]
      114 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      116 LOADK                            R5 K41 ["AssistantLogStudioSessionId"]
      117 CALL                             R4 1 1
      118 CALL                             R4 0 1
      119 SETTABLEKS                       R4 R3 K42 ["FFlagAssistantLogStudioSessionId"]
      121 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      123 LOADK                            R5 K43 ["AssistantLogUnifiedActivitySessionId"]
      124 CALL                             R4 1 1
      125 CALL                             R4 0 1
      126 SETTABLEKS                       R4 R3 K44 ["FFlagAssistantLogUnifiedActivitySessionId"]
      128 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      130 LOADK                            R5 K45 ["AssistantGen3dAsyncAssetUpload"]
      131 CALL                             R4 1 1
      132 CALL                             R4 0 1
      133 SETTABLEKS                       R4 R3 K46 ["FFlagAssistantGen3dAsyncAssetUpload"]
      135 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      137 LOADK                            R5 K47 ["AssistantMcpCaptureAllToolCalls"]
      138 CALL                             R4 1 1
      139 CALL                             R4 0 1
      140 SETTABLEKS                       R4 R3 K48 ["FFlagAssistantMcpCaptureAllToolCalls"]
      142 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      144 LOADK                            R5 K49 ["AssistantMcpCaptureUpload"]
      145 CALL                             R4 1 1
      146 CALL                             R4 0 1
      147 SETTABLEKS                       R4 R3 K50 ["FFlagAssistantMcpCaptureUpload"]
      149 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      151 LOADK                            R5 K51 ["AssistantMcpEnabledSetting"]
      152 CALL                             R4 1 1
      153 CALL                             R4 0 1
      154 SETTABLEKS                       R4 R3 K52 ["FFlagAssistantMcpEnabledSetting"]
      156 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      158 LOADK                            R5 K53 ["AssistantMcpPinSkillTools"]
      159 CALL                             R4 1 1
      160 CALL                             R4 0 1
      161 SETTABLEKS                       R4 R3 K54 ["FFlagAssistantMcpPinSkillTools"]
      163 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      165 LOADK                            R5 K55 ["AssistantMcpRobloxSkillToolNames"]
      166 CALL                             R4 1 1
      167 CALL                             R4 0 1
      168 SETTABLEKS                       R4 R3 K56 ["FFlagAssistantMcpRobloxSkillToolNames"]
      170 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      172 LOADK                            R5 K57 ["AssistantMcpSkillToolDescriptions"]
      173 CALL                             R4 1 1
      174 CALL                             R4 0 1
      175 SETTABLEKS                       R4 R3 K58 ["FFlagAssistantMcpSkillToolDescriptions"]
      177 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      179 LOADK                            R5 K59 ["AssistantMcpStudioIdRouting"]
      180 CALL                             R4 1 1
      181 CALL                             R4 0 1
      182 SETTABLEKS                       R4 R3 K60 ["FFlagAssistantMcpStudioIdRouting"]
      184 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      186 LOADK                            R5 K61 ["AssistantQualityChangeWidgetTitle"]
      187 CALL                             R4 1 1
      188 CALL                             R4 0 1
      189 SETTABLEKS                       R4 R3 K62 ["FFlagAssistantQualityChangeWidgetTitle"]
      191 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      193 LOADK                            R5 K63 ["AssistantResetMcpSessionOnPlaceClose"]
      194 CALL                             R4 1 1
      195 CALL                             R4 0 1
      196 SETTABLEKS                       R4 R3 K64 ["FFlagAssistantResetMcpSessionOnPlaceClose"]
      198 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      200 LOADK                            R5 K65 ["AssistantRetryMessageLoadWithSmallerLimit"]
      201 CALL                             R4 1 1
      202 CALL                             R4 0 1
      203 SETTABLEKS                       R4 R3 K66 ["FFlagAssistantRetryMessageLoadWithSmallerLimit"]
      205 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      207 LOADK                            R5 K67 ["AssistantStartMcpServerWithoutUI"]
      208 CALL                             R4 1 1
      209 CALL                             R4 0 1
      210 SETTABLEKS                       R4 R3 K68 ["FFlagAssistantStartMcpServerWithoutUI"]
      212 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      214 LOADK                            R5 K69 ["AssistantUseNewOpenAPIClients2"]
      215 CALL                             R4 1 1
      216 CALL                             R4 0 1
      217 SETTABLEKS                       R4 R3 K70 ["FFlagAssistantUseNewOpenAPIClients"]
      219 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      221 LOADK                            R5 K71 ["DebugAssistantCreditMeteringLogging"]
      222 CALL                             R4 1 1
      223 CALL                             R4 0 1
      224 SETTABLEKS                       R4 R3 K72 ["FFlagDebugAssistantCreditMeteringLogging"]
      226 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      228 LOADK                            R5 K73 ["DebugAssistantForceCloseTooltip"]
      229 CALL                             R4 1 1
      230 CALL                             R4 0 1
      231 SETTABLEKS                       R4 R3 K74 ["FFlagDebugAssistantForceCloseTooltip"]
      233 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      235 LOADK                            R5 K75 ["EnableBuildPlugin"]
      236 CALL                             R4 1 1
      237 CALL                             R4 0 1
      238 SETTABLEKS                       R4 R3 K76 ["FFlagEnableBuildPlugin"]
      240 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      242 LOADK                            R5 K77 ["FixTargetIsNotReachable"]
      243 CALL                             R4 1 1
      244 CALL                             R4 0 1
      245 SETTABLEKS                       R4 R3 K78 ["FFlagFixTargetIsNotReachable"]
      247 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      249 LOADK                            R5 K79 ["IsLuobuBuild"]
      250 CALL                             R4 1 1
      251 CALL                             R4 0 1
      252 SETTABLEKS                       R4 R3 K80 ["FFlagIsLuobuBuild"]
      254 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      256 LOADK                            R5 K81 ["MaterialGeneratorCounterEnabled"]
      257 CALL                             R4 1 1
      258 CALL                             R4 0 1
      259 SETTABLEKS                       R4 R3 K82 ["FFlagMaterialGeneratorCounterEnabled"]
      261 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      263 LOADK                            R5 K83 ["MCPAssistantPlaceID"]
      264 CALL                             R4 1 1
      265 CALL                             R4 0 1
      266 SETTABLEKS                       R4 R3 K84 ["FFlagMCPAssistantPlaceID"]
      268 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      270 LOADK                            R5 K85 ["MCPAssistantTooManyRequestLog"]
      271 CALL                             R4 1 1
      272 CALL                             R4 0 1
      273 SETTABLEKS                       R4 R3 K86 ["FFlagMCPAssistantTooManyRequestLog"]
      275 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      277 LOADK                            R5 K87 ["MCPReportServerMemory"]
      278 CALL                             R4 1 1
      279 CALL                             R4 0 1
      280 SETTABLEKS                       R4 R3 K88 ["FFlagMCPReportServerMemory"]
      282 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      284 LOADK                            R5 K89 ["SendApplicationFieldFromAssistant"]
      285 CALL                             R4 1 1
      286 CALL                             R4 0 1
      287 SETTABLEKS                       R4 R3 K90 ["FFlagSendApplicationFieldFromAssistant"]
      289 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      291 LOADK                            R5 K91 ["SkipExternalToolsNoDebugMode"]
      292 CALL                             R4 1 1
      293 CALL                             R4 0 1
      294 SETTABLEKS                       R4 R3 K92 ["FFlagSkipExternalToolsNoDebugMode"]
      296 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      298 LOADK                            R5 K93 ["StudioAssistantCloseTooltip"]
      299 CALL                             R4 1 1
      300 CALL                             R4 0 1
      301 SETTABLEKS                       R4 R3 K94 ["FFlagStudioAssistantCloseTooltip"]
      303 GETTABLEKS                       R4 R2 K22 ["createGetFFlag"]
      305 LOADK                            R5 K95 ["StudioDialogManagerSuppression"]
      306 CALL                             R4 1 1
      307 CALL                             R4 0 1
      308 SETTABLEKS                       R4 R3 K96 ["FFlagStudioDialogManagerSuppression"]
      310 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      312 LOADK                            R5 K98 ["AssistantAvatarAutoSetupIdleTimeoutMs"]
      313 LOADK                            R6 K99 [300000]
      314 CALL                             R4 2 1
      315 CALL                             R4 0 1
      316 SETTABLEKS                       R4 R3 K100 ["FIntAssistantAvatarAutoSetupIdleTimeoutMs"]
      318 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      320 LOADK                            R5 K101 ["AssistantAvatarAutoSetupMaxSerializedModelToSendBytes"]
      321 LOADK                            R6 K102 [25000000]
      322 CALL                             R4 2 1
      323 CALL                             R4 0 1
      324 SETTABLEKS                       R4 R3 K103 ["FIntAssistantAvatarAutoSetupMaxSerializedModelToSendBytes"]
      326 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      328 LOADK                            R5 K104 ["AssistantCreditMeteringPostCheckoutPollDelaySeconds"]
      329 LOADN                            R6 30
      330 CALL                             R4 2 1
      331 CALL                             R4 0 1
      332 SETTABLEKS                       R4 R3 K105 ["FIntAssistantCreditMeteringPostCheckoutPollDelaySeconds"]
      334 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      336 LOADK                            R5 K106 ["AssistantCreditMeteringPostCheckoutPollIntervalSeconds"]
      337 LOADN                            R6 3
      338 CALL                             R4 2 1
      339 CALL                             R4 0 1
      340 SETTABLEKS                       R4 R3 K107 ["FIntAssistantCreditMeteringPostCheckoutPollIntervalSeconds"]
      342 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      344 LOADK                            R5 K108 ["AssistantCreditMeteringPostCheckoutPollMaxAttempts"]
      345 LOADN                            R6 8
      346 CALL                             R4 2 1
      347 CALL                             R4 0 1
      348 SETTABLEKS                       R4 R3 K109 ["FIntAssistantCreditMeteringPostCheckoutPollMaxAttempts"]
      350 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      352 LOADK                            R5 K110 ["AssistantCreditResetRefreshBufferSeconds"]
      353 LOADN                            R6 5
      354 CALL                             R4 2 1
      355 CALL                             R4 0 1
      356 SETTABLEKS                       R4 R3 K111 ["FIntAssistantCreditResetRefreshBufferSeconds"]
      358 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      360 LOADK                            R5 K112 ["AssistantDisconnectDelaySeconds"]
      361 LOADN                            R6 3
      362 CALL                             R4 2 1
      363 CALL                             R4 0 1
      364 SETTABLEKS                       R4 R3 K113 ["FIntAssistantDisconnectDelaySeconds"]
      366 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      368 LOADK                            R5 K114 ["AssistantExperimentReadyTimeoutSeconds"]
      369 LOADN                            R6 2
      370 CALL                             R4 2 1
      371 CALL                             R4 0 1
      372 SETTABLEKS                       R4 R3 K115 ["FIntAssistantExperimentReadyTimeoutSeconds"]
      374 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      376 LOADK                            R5 K116 ["AssistantLLMNotificationGapRecoverySeconds"]
      377 LOADN                            R6 20
      378 CALL                             R4 2 1
      379 CALL                             R4 0 1
      380 SETTABLEKS                       R4 R3 K117 ["FIntAssistantLLMNotificationGapRecoverySeconds"]
      382 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      384 LOADK                            R5 K118 ["AssistantMcpCaptureBufferMinutes"]
      385 LOADN                            R6 30
      386 CALL                             R4 2 1
      387 CALL                             R4 0 1
      388 SETTABLEKS                       R4 R3 K119 ["FIntAssistantMcpCaptureBufferMinutes"]
      390 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      392 LOADK                            R5 K120 ["AssistantMcpCaptureIntervalSeconds"]
      393 LOADN                            R6 5
      394 CALL                             R4 2 1
      395 CALL                             R4 0 1
      396 SETTABLEKS                       R4 R3 K121 ["FIntAssistantMcpCaptureIntervalSeconds"]
      398 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      400 LOADK                            R5 K122 ["AssistantServerMemoryStaleTimeoutSeconds"]
      401 LOADN                            R6 10
      402 CALL                             R4 2 1
      403 CALL                             R4 0 1
      404 SETTABLEKS                       R4 R3 K123 ["FIntAssistantServerMemoryStaleTimeoutSeconds"]
      406 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      408 LOADK                            R5 K124 ["AssistantStudioNameCheckInterval"]
      409 LOADN                            R6 10
      410 CALL                             R4 2 1
      411 CALL                             R4 0 1
      412 SETTABLEKS                       R4 R3 K125 ["FIntAssistantStudioNameCheckInterval"]
      414 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      416 LOADK                            R5 K126 ["ConvAIAssistantMaxTokens"]
      417 LOADN                            R6 16000
      418 CALL                             R4 2 1
      419 CALL                             R4 0 1
      420 SETTABLEKS                       R4 R3 K127 ["FIntConvAIAssistantMaxTokens"]
      422 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      424 LOADK                            R5 K128 ["MarkdownErrorEventThrottlingHundredthPercent"]
      425 LOADN                            R6 10000
      426 CALL                             R4 2 1
      427 CALL                             R4 0 1
      428 SETTABLEKS                       R4 R3 K129 ["FIntMarkdownErrorEventThrottlingHundredthPercent"]
      430 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      432 LOADK                            R5 K130 ["MaterialGenerationServicePollLimit"]
      433 LOADN                            R6 5
      434 CALL                             R4 2 1
      435 CALL                             R4 0 1
      436 SETTABLEKS                       R4 R3 K131 ["FIntMaterialGenerationServicePollLimit"]
      438 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      440 LOADK                            R5 K132 ["MaterialGenerationServiceRePollDelaySeconds"]
      441 LOADN                            R6 10
      442 CALL                             R4 2 1
      443 CALL                             R4 0 1
      444 SETTABLEKS                       R4 R3 K133 ["FIntMaterialGenerationServiceRePollDelaySeconds"]
      446 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      448 LOADK                            R5 K134 ["MaterialGenerationServiceUploadHttpTimeoutMs"]
      449 LOADN                            R6 15000
      450 CALL                             R4 2 1
      451 CALL                             R4 0 1
      452 SETTABLEKS                       R4 R3 K135 ["FIntMaterialGenerationServiceUploadHttpTimeoutMs"]
      454 GETTABLEKS                       R4 R2 K97 ["createGetFInt"]
      456 LOADK                            R5 K136 ["UserMessageSentEventThrottlingHundredthPercent"]
      457 LOADN                            R6 10000
      458 CALL                             R4 2 1
      459 CALL                             R4 0 1
      460 SETTABLEKS                       R4 R3 K137 ["FIntUserMessageSentEventThrottlingHundredthPercent"]
      462 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      464 LOADK                            R5 K139 ["AssistantDisableContextCompactionKey"]
      465 LOADK                            R6 K140 ["DisableContextCompaction"]
      466 CALL                             R4 2 1
      467 CALL                             R4 0 1
      468 SETTABLEKS                       R4 R3 K141 ["FStringAssistantDisableContextCompactionKey"]
      470 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      472 LOADK                            R5 K142 ["AssistantDisabledToolsKey"]
      473 LOADK                            R6 K143 ["disabledTools"]
      474 CALL                             R4 2 1
      475 CALL                             R4 0 1
      476 SETTABLEKS                       R4 R3 K144 ["FStringAssistantDisabledToolsKey"]
      478 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      480 LOADK                            R5 K145 ["AssistantGroupNameKey"]
      481 LOADK                            R6 K146 ["GROUP_NAME"]
      482 CALL                             R4 2 1
      483 CALL                             R4 0 1
      484 SETTABLEKS                       R4 R3 K147 ["FStringAssistantGroupNameKey"]
      486 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      488 LOADK                            R5 K148 ["CubeGenerationGatewayApiKey"]
      489 LOADK                            R6 K149 [""]
      490 CALL                             R4 2 1
      491 CALL                             R4 0 1
      492 SETTABLEKS                       R4 R3 K150 ["FStringCubeGenerationGatewayApiKey"]
      494 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      496 LOADK                            R5 K151 ["CubeGenerationGatewayBaseUrlOverride"]
      497 LOADK                            R6 K149 [""]
      498 CALL                             R4 2 1
      499 CALL                             R4 0 1
      500 SETTABLEKS                       R4 R3 K152 ["FStringCubeGenerationGatewayBaseUrlOverride"]
      502 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      504 LOADK                            R5 K153 ["CubeGenerationGatewaySceneAdminOptions"]
      505 LOADK                            R6 K149 [""]
      506 CALL                             R4 2 1
      507 CALL                             R4 0 1
      508 SETTABLEKS                       R4 R3 K154 ["FStringCubeGenerationGatewaySceneAdminOptions"]
      510 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      512 LOADK                            R5 K155 ["DebugAssistantStudioSystemMessage"]
      513 LOADK                            R6 K149 [""]
      514 CALL                             R4 2 1
      515 CALL                             R4 0 1
      516 SETTABLEKS                       R4 R3 K156 ["FStringDebugAssistantStudioSystemMessage"]
      518 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      520 LOADK                            R5 K157 ["DebugAssistantMcpCaptureUrlOverride"]
      521 LOADK                            R6 K149 [""]
      522 CALL                             R4 2 1
      523 CALL                             R4 0 1
      524 SETTABLEKS                       R4 R3 K158 ["FStringDebugAssistantMcpCaptureUrlOverride"]
      526 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      528 LOADK                            R5 K159 ["DebugCASBaseUrlOverride"]
      529 LOADK                            R6 K149 [""]
      530 CALL                             R4 2 1
      531 CALL                             R4 0 1
      532 SETTABLEKS                       R4 R3 K160 ["FStringDebugCASBaseUrlOverride"]
      534 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      536 LOADK                            R5 K161 ["DebugLogAssistantUILogLevel"]
      537 LOADK                            R6 K162 ["Debug"]
      538 CALL                             R4 2 1
      539 CALL                             R4 0 1
      540 SETTABLEKS                       R4 R3 K163 ["FStringDebugLogAssistantUILogLevel"]
      542 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      544 LOADK                            R5 K164 ["DebugRemoteACPExperimentSpecVersion"]
      545 LOADK                            R6 K149 [""]
      546 CALL                             R4 2 1
      547 CALL                             R4 0 1
      548 SETTABLEKS                       R4 R3 K165 ["FStringDebugRemoteACPExperimentSpecVersion"]
      550 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      552 LOADK                            R5 K166 ["DebugRemoteACPPlaceId"]
      553 LOADK                            R6 K149 [""]
      554 CALL                             R4 2 1
      555 CALL                             R4 0 1
      556 SETTABLEKS                       R4 R3 K167 ["FStringDebugRemoteACPPlaceId"]
      558 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      560 LOADK                            R5 K168 ["DebugRemoteACPUniverseId"]
      561 LOADK                            R6 K149 [""]
      562 CALL                             R4 2 1
      563 CALL                             R4 0 1
      564 SETTABLEKS                       R4 R3 K169 ["FStringDebugRemoteACPUniverseId"]
      566 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      568 LOADK                            R5 K170 ["MCPAssistantThinkingMode"]
      569 LOADK                            R6 K149 [""]
      570 CALL                             R4 2 1
      571 CALL                             R4 0 1
      572 SETTABLEKS                       R4 R3 K171 ["FStringMCPAssistantThinkingMode"]
      574 GETTABLEKS                       R4 R2 K138 ["createGetFString"]
      576 LOADK                            R5 K172 ["NewAssistantExperimentLayer"]
      577 LOADK                            R6 K173 ["Creator.Assistant.MCPAssistant.CreatorId"]
      578 CALL                             R4 2 1
      579 CALL                             R4 0 1
      580 SETTABLEKS                       R4 R3 K174 ["FStringNewAssistantExperimentLayer"]
      582 DUPTABLE                         R6 K176 [{"__index", "__newindex"}]
      583 GETTABLEKS                       R7 R1 K177 ["Flags"]
      585 SETTABLEKS                       R7 R6 K175 ["__index"]
      587 GETTABLEKS                       R7 R1 K177 ["Flags"]
      589 SETTABLEKS                       R7 R6 K10 ["__newindex"]
      591 FASTCALL2                        SETMETATABLE R3 R6 ; [+4]
      593 MOVE                             R5 R3
      594 GETIMPORT                        R4 K14 [setmetatable]
      596 CALL                             R4 2 1
      597 RETURN                           R4 1
